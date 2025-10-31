from django.shortcuts import render, redirect
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.http import HttpResponseForbidden
from django.db.models import Sum, Count
from django.urls import reverse
from django.contrib import messages
from .models import User
from django import forms
from .forms import UserRegistrationForm


class LoginForm(forms.Form):
    email = forms.EmailField()
    password = forms.CharField(widget=forms.PasswordInput)


def login_view(request):
    if request.method == 'POST':
        form = LoginForm(request.POST)
        if form.is_valid():
            email = form.cleaned_data['email']
            password = form.cleaned_data['password']
            user = authenticate(request, username=email, password=password)
            if user:
                login(request, user)
                if user.role == 'ADMIN':
                    return redirect('accounts:admin_dashboard')
                return redirect('accounts:user_dashboard')
            else:
                form.add_error(None, 'Invalid credentials')
    else:
        form = LoginForm()
    return render(request, 'login.html', {'form': form})


def logout_view(request):
    logout(request)
    return redirect('login')

def register_view(request):
    if request.method == 'POST':
        form = UserRegistrationForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            messages.success(request, 'Registration successful!')
            return redirect('accounts:dashboard_redirect')
    else:
        form = UserRegistrationForm()
    return render(request, 'register.html', {'form': form})


@login_required
def dashboard_redirect(request):
    if request.user.role == 'ADMIN':
        return redirect('accounts:admin_dashboard')
    return redirect('accounts:user_dashboard')


@login_required
def user_dashboard(request):
    return render(request, 'user_dashboard.html')


def _user_is_admin(user):
    return getattr(user, 'role', None) == 'ADMIN'


@login_required
def admin_dashboard(request):
    if not _user_is_admin(request.user):
        return HttpResponseForbidden('Forbidden: admin only')
    
    try:
        # Import models
        from products.models import Product
        from orders.models import Order
        
        # Count metrics
        total_products = Product.objects.count()
        total_orders = Order.objects.count()
        total_users = User.objects.count()
        allergy_risk_count = User.objects.filter(is_profile_allergy_risk=True).count()
        
        # Get recent orders
        recent_orders = Order.objects.select_related('user').order_by('-created_at')[:5]
        
        # Get order status counts
        orders_by_status = {
            'Completed': Order.objects.filter(status='completed').count(),
            'Pending': Order.objects.filter(status='pending').count(),
            'Processing': Order.objects.filter(status='processing').count(),
        }
        
        # Clear any corrupted session data
        request.session.clear()
        request.session.cycle_key()
        
        return render(request, 'admin_dashboard.html', {
            'total_products': total_products,
            'total_orders': total_orders,
            'total_users': total_users,
            'allergy_risk_count': allergy_risk_count,
            'recent_orders': recent_orders,
            'orders_by_status': orders_by_status,
        })
        
    except Exception as e:
        messages.error(request, f"Error loading dashboard: {str(e)}")
        return redirect('products:list')


@login_required
def allergy_report(request):
    # Only admins allowed
    if not _user_is_admin(request.user):
        return HttpResponseForbidden('Forbidden: admin only')
    from products.models import ProductFeedback, Product

    # Group reported allergy incidents by product
    grouped = ProductFeedback.objects.filter(reported_allergy_incident=True).values(
        'product__product_id', 'product__name'
    ).annotate(incidents=Count('feedback_id')).order_by('-incidents')

    # Recent incident details (last 50)
    recent_incidents = ProductFeedback.objects.filter(reported_allergy_incident=True).select_related('product', 'user').order_by('-feedback_date')[:50]

    return render(request, 'admin_allergy_report.html', {'grouped': grouped, 'recent_incidents': recent_incidents})


class ProfileForm(forms.ModelForm):
    class Meta:
        model = User
        fields = ('full_name', 'is_profile_allergy_risk')


@login_required
def profile_view(request):
    if request.method == 'POST':
        form = ProfileForm(request.POST, instance=request.user)
        if form.is_valid():
            form.save()
            return redirect('accounts:profile')
    else:
        form = ProfileForm(instance=request.user)
    return render(request, 'user_profile.html', {'form': form})

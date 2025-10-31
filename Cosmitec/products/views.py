from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django import forms
from .models import Product, ProductFeedback
from orders.models import OrderItem


def product_list(request):
    products = Product.objects.filter(product_id__isnull=False)
    return render(request, 'products/list.html', {'products': products})


class FeedbackForm(forms.ModelForm):
    class Meta:
        model = ProductFeedback
        fields = ('rating', 'comment', 'reported_allergy_incident')


@login_required
def product_detail(request, pk):
    product = get_object_or_404(Product, pk=pk)
    
    # Check if user has purchased this product
    has_purchased = OrderItem.objects.filter(
        order__user=request.user,
        product=product,
        order__status='DELIVERED'
    ).exists()
    
    # Get existing feedback if any
    existing_feedback = None
    if request.user.is_authenticated:
        try:
            existing_feedback = ProductFeedback.objects.get(user=request.user, product=product)
        except ProductFeedback.DoesNotExist:
            existing_feedback = None

    if request.method == 'POST':
        # Only allow feedback if user has purchased the product
        if not has_purchased:
            messages.error(request, "You can only leave feedback for products you have purchased.")
            return redirect('products:detail', pk=product.pk)
            
        form = FeedbackForm(request.POST)
        if form.is_valid():
            feedback = form.save(commit=False)
            feedback.user = request.user
            feedback.product = product
            feedback.save()
            messages.success(request, "Thank you for your feedback!")
            return redirect('products:detail', pk=product.pk)
    else:
        form = FeedbackForm(instance=existing_feedback)

    # Get all feedbacks for this product
    feedbacks = ProductFeedback.objects.select_related('user').filter(product=product).order_by('-feedback_date')
    
    # Get purchase history for this product
    purchase_history = OrderItem.objects.filter(
        order__user=request.user,
        product=product,
        order__status='DELIVERED'
    ).select_related('order').order_by('-order__order_date')

    return render(request, 'products/detail.html', {
        'product': product,
        'form': form,
        'feedbacks': feedbacks,
        'has_purchased': has_purchased,
        'purchase_history': purchase_history,
        'can_review': has_purchased and not existing_feedback
    })

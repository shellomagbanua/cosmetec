from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth.decorators import login_required
from accounts.decorators import admin_required
from .models import Product
from .forms import ProductForm
from django.contrib import messages


@login_required
@admin_required
def admin_product_list(request):
    products = Product.objects.all()
    return render(request, 'admin/products/list.html', {'products': products})


@login_required
@admin_required
def admin_product_create(request):
    if request.method == 'POST':
        form = ProductForm(request.POST, request.FILES)
        if form.is_valid():
            product = form.save()
            messages.success(request, 'Product created successfully!')
            return redirect('admin_products:list')
    else:
        form = ProductForm()
    return render(request, 'admin/products/form.html', {'form': form, 'create': True})


@login_required
@admin_required
def admin_product_edit(request, pk):
    product = get_object_or_404(Product, pk=pk)
    if request.method == 'POST':
        form = ProductForm(request.POST, request.FILES, instance=product)
        if form.is_valid():
            product = form.save()
            messages.success(request, 'Product updated successfully!')
            return redirect('admin_products:list')
    else:
        form = ProductForm(instance=product)
    return render(request, 'admin/products/form.html', {'form': form, 'create': False, 'product': product})


@login_required
@admin_required
def admin_product_delete(request, pk):
    product = get_object_or_404(Product, pk=pk)
    if request.method == 'POST':
        product.delete()
        return redirect('admin_products:list')
    return render(request, 'admin/products/confirm_delete.html', {'product': product})


@login_required
@admin_required
def admin_feedback_list(request):
    # Import ProductFeedback here to avoid circular imports
    from .models import ProductFeedback
    feedbacks = ProductFeedback.objects.select_related('product', 'user').all().order_by('-feedback_date')
    return render(request, 'admin/products/feedback_list.html', {'feedbacks': feedbacks})


@login_required
@admin_required
def admin_feedback_detail(request, feedback_id):
    from .models import ProductFeedback
    feedback = get_object_or_404(ProductFeedback, pk=feedback_id)
    
    # Calculate remaining stars for the rating display
    remaining_stars = 5 - feedback.rating
    
    return render(request, 'admin/products/feedback_detail.html', {
        'feedback': feedback,
        'remaining_stars': remaining_stars
    })


@login_required
@admin_required
def admin_feedback_delete(request, feedback_id):
    from .models import ProductFeedback
    feedback = get_object_or_404(ProductFeedback, pk=feedback_id)
    
    if request.method == 'POST':
        feedback.delete()
        messages.success(request, 'Feedback has been deleted successfully.')
        return redirect('admin_products:feedback_list')
        
    return redirect('admin_products:feedback_detail', feedback_id=feedback_id)

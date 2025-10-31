from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.db import transaction
from django.http import JsonResponse
from django.views.decorators.http import require_POST
from .models import Order, OrderItem
from products.models import Product
from django import forms
import logging
import traceback

logger = logging.getLogger(__name__)

def log_order_error(error_type, details, exc=None):
    if exc:
        logger.error(f"{error_type}: {details}\n{traceback.format_exc()}")
    else:
        logger.error(f"{error_type}: {details}")


class CheckoutForm(forms.Form):
    full_name = forms.CharField(max_length=255)
    address = forms.CharField(max_length=255)
    city = forms.CharField(max_length=100)
    state = forms.CharField(max_length=100)
    zip_code = forms.CharField(max_length=20)


class ProductFeedbackForm(forms.Form):
    rating = forms.IntegerField(min_value=1, max_value=5)
    comment = forms.CharField(widget=forms.Textarea, required=False)
    reported_allergy_incident = forms.BooleanField(required=False)


@login_required
@require_POST
def add_to_cart(request, product_id):
    product = get_object_or_404(Product, pk=product_id)
    
    if not product.in_stock:
        messages.error(request, "Sorry, this product is out of stock.")
        return redirect('products:detail', pk=product_id)
    
    # Get or create cart session
    cart = request.session.get('cart', {})
    
    # Update quantity
    quantity = int(request.POST.get('quantity', 1))
    current_quantity = cart.get(str(product_id), 0)
    cart[str(product_id)] = current_quantity + quantity
    
    # Save cart
    request.session['cart'] = cart
    messages.success(request, f"{product.name} has been added to your cart.")
    
    # If AJAX request, return JSON response
    if request.headers.get('X-Requested-With') == 'XMLHttpRequest':
        return JsonResponse({
            'status': 'success',
            'cart_count': sum(cart.values())
        })
    
    return redirect('products:detail', pk=product_id)


@login_required
def view_cart(request):
    cart = request.session.get('cart', {})
    cart_items = []
    total = 0
    
    for product_id, quantity in cart.items():
        product = get_object_or_404(Product, pk=product_id)
        subtotal = product.price * quantity
        total += subtotal
        cart_items.append({
            'product': product,
            'quantity': quantity,
            'subtotal': subtotal
        })
    
    return render(request, 'orders/cart.html', {
        'cart_items': cart_items,
        'total': total
    })


@login_required
def checkout(request):
    try:
        # Step 1: Validate cart
        cart = request.session.get('cart', {})
        if not cart:
            messages.error(request, "Your cart is empty.")
            return redirect('products:list')
        
        # Step 2: Validate cart items exist in database
        invalid_items = []
        for product_id in cart.keys():
            try:
                Product.objects.get(pk=product_id)
            except Product.DoesNotExist:
                invalid_items.append(product_id)
        
        if invalid_items:
            for item in invalid_items:
                cart.pop(str(item), None)
            request.session['cart'] = cart
            messages.error(request, "Some items in your cart are no longer available and have been removed.")

        # Step 3: Process checkout
        if request.method == 'POST':
            form = CheckoutForm(request.POST)
            if not form.is_valid():
                messages.error(request, "Please check your shipping information and try again.")
                return redirect('orders:checkout')

            try:
                with transaction.atomic():
                    shipping_data = form.cleaned_data
                    total_amount = 0
                    stock_errors = []
                    items_to_process = []

                    # Pre-validate all products and stock
                    for product_id, quantity in cart.items():
                        try:
                            product = Product.objects.select_for_update().get(pk=product_id)
                            if product.stock_quantity < quantity:
                                stock_errors.append(f"Not enough stock for {product.name} (only {product.stock_quantity} available)")
                            else:
                                item_price = product.price
                                total_amount += item_price * quantity
                                items_to_process.append((product, quantity, item_price))
                        except Product.DoesNotExist:
                            stock_errors.append(f"Product not found (ID: {product_id})")

                    if stock_errors:
                        raise ValueError("\n".join(stock_errors))

                    # Create order
                    try:
                        order = Order.objects.create(
                            user=request.user,
                            total_amount=total_amount,
                            status='PENDING'
                        )
                        
                        # Update shipping info
                        order.shipping_full_name = shipping_data['full_name']
                        order.shipping_address = shipping_data['address']
                        order.shipping_city = shipping_data['city']
                        order.shipping_state = shipping_data['state']
                        order.shipping_zip_code = shipping_data['zip_code']
                        order.save()
                    except Exception as e:
                        raise ValueError("Failed to create order. Please try again.")

                    # Process items
                    try:
                        for product, quantity, item_price in items_to_process:
                            # Double-check stock
                            if product.stock_quantity < quantity:
                                raise ValueError(f"Stock changed for {product.name}. Please try again.")
                            
                            # Create order item
                            order_item = OrderItem.objects.create(
                                order=order,
                                product=product,
                                quantity=quantity,
                                unit_price=item_price
                            )
                            
                            # Update stock
                            product.stock_quantity -= quantity
                            product.save()
                    except Exception as e:
                        raise ValueError("Failed to process order items. Please try again.")

                    # Clear cart and redirect
                    request.session['cart'] = {}
                    messages.success(request, "Order placed successfully!")
                    return redirect('orders:history')

            except ValueError as e:
                messages.error(request, str(e))
                return redirect('orders:view_cart')
            except Exception as e:
                messages.error(request, "There was an error processing your order. Please try again.")
                return redirect('orders:view_cart')

        # Step 4: Display checkout form (GET request)
        cart_items = []
        total = 0
        
        try:
            for product_id, quantity in cart.items():
                product = get_object_or_404(Product, pk=product_id)
                subtotal = product.price * quantity
                total += subtotal
                cart_items.append({
                    'product': product,
                    'quantity': quantity,
                    'subtotal': subtotal
                })
        except Exception as e:
            messages.error(request, "Error displaying cart items. Please try again.")
            return redirect('products:list')

        # Initialize form
        initial_data = {}
        if hasattr(request.user, 'full_name'):
            initial_data['full_name'] = request.user.full_name
        
        form = CheckoutForm(initial=initial_data)
        
        return render(request, 'orders/checkout.html', {
            'cart_items': cart_items,
            'total': total,
            'form': form
        })
        
    except Exception as e:
        messages.error(request, "An unexpected error occurred. Please try again.")
        return redirect('products:list')


@login_required
@require_POST
def update_cart(request, product_id):
    cart = request.session.get('cart', {})
    quantity = int(request.POST.get('quantity', 1))
    
    if quantity > 0:
        cart[str(product_id)] = quantity
    else:
        cart.pop(str(product_id), None)
    
    request.session['cart'] = cart
    messages.success(request, "Cart updated successfully.")
    return redirect('orders:view_cart')


@login_required
@require_POST
def remove_from_cart(request, product_id):
    cart = request.session.get('cart', {})
    cart.pop(str(product_id), None)
    request.session['cart'] = cart
    messages.success(request, "Item removed from cart.")
    return redirect('orders:view_cart')


@login_required
def order_history(request):
    # Get orders with related items and products
    orders = Order.objects.filter(user=request.user).order_by('-order_date')
    
    return render(request, 'orders/history.html', {
        'orders': orders
    })

@login_required
def order_detail(request, order_id):
    order = get_object_or_404(Order.objects.prefetch_related(
        'items',
        'items__product',
        'items__product__productfeedback_set'
    ), pk=order_id, user=request.user)
    
    # Get all feedback for this user's products
    from products.models import ProductFeedback
    user_feedback = ProductFeedback.objects.filter(user=request.user).values_list('product_id', flat=True)
    
    # Add feedback status to items
    for item in order.items.all():
        item.has_feedback = item.product.pk in user_feedback
    
    return render(request, 'orders/order_detail.html', {
        'order': order
    })


@login_required
def leave_feedback(request, product_id):
    # Verify user has purchased this product
    has_purchased = OrderItem.objects.filter(
        order__user=request.user,
        product_id=product_id
    ).exists()
    
    if not has_purchased:
        messages.error(request, "You can only review products you've purchased.")
        return redirect('orders:history')
    
    # Check if user already left feedback
    from products.models import ProductFeedback
    existing_feedback = ProductFeedback.objects.filter(
        user=request.user,
        product_id=product_id
    ).exists()
    
    if existing_feedback:
        messages.error(request, "You have already reviewed this product.")
        return redirect('orders:history')
        
    product = get_object_or_404(Product, pk=product_id)
    
    rating_choices = [
        (5, 'Excellent', '★★★★★'),
        (4, 'Good', '★★★★☆'),
        (3, 'Average', '★★★☆☆'),
        (2, 'Poor', '★★☆☆☆'),
        (1, 'Very Poor', '★☆☆☆☆'),
    ]
    
    if request.method == 'POST':
        form = ProductFeedbackForm(request.POST)
        if form.is_valid():
            ProductFeedback.objects.create(
                user=request.user,
                product=product,
                rating=form.cleaned_data['rating'],
                comment=form.cleaned_data['comment'],
                reported_allergy_incident=form.cleaned_data['reported_allergy_incident']
            )
            messages.success(request, "Thank you for your feedback!")
            return redirect('orders:history')
        else:
            messages.error(request, "Please check your feedback form and try again.")
    
    return render(request, 'orders/feedback_form.html', {
        'product': product,
        'rating_choices': rating_choices,
    })

@login_required
@require_POST
def submit_feedback(request, product_id):
    try:
        # Verify user has purchased this product
        has_purchased = OrderItem.objects.filter(
            order__user=request.user,
            product_id=product_id
        ).exists()
        
        if not has_purchased:
            messages.error(request, "You can only review products you've purchased.")
            return redirect('orders:history')
        
        # Check if user already left feedback
        from products.models import ProductFeedback
        existing_feedback = ProductFeedback.objects.filter(
            user=request.user,
            product_id=product_id
        ).exists()
        
        if existing_feedback:
            messages.error(request, "You have already reviewed this product.")
            return redirect('orders:history')
        
        # Process feedback
        form = ProductFeedbackForm(request.POST)
        if form.is_valid():
            ProductFeedback.objects.create(
                user=request.user,
                product_id=product_id,
                rating=form.cleaned_data['rating'],
                comment=form.cleaned_data['comment'],
                reported_allergy_incident=form.cleaned_data['reported_allergy_incident']
            )
            messages.success(request, "Thank you for your feedback!")
        else:
            messages.error(request, "Please check your feedback form and try again.")
    
    except Exception as e:
        messages.error(request, "There was an error submitting your feedback. Please try again.")
    
    return redirect('orders:history')

from django.urls import path
from . import views

app_name = 'orders'

urlpatterns = [
    path('checkout/', views.checkout, name='checkout'),
    path('add-to-cart/<int:product_id>/', views.add_to_cart, name='add_to_cart'),
    path('update-cart/<int:product_id>/', views.update_cart, name='update_cart'),
    path('remove-from-cart/<int:product_id>/', views.remove_from_cart, name='remove_from_cart'),
    path('history/', views.order_history, name='history'),
    path('cart/', views.view_cart, name='view_cart'),
    path('<int:order_id>/', views.order_detail, name='detail'),
    path('feedback/<int:product_id>/', views.leave_feedback, name='leave_feedback'),
    path('feedback/<int:product_id>/submit/', views.submit_feedback, name='submit_feedback'),
]

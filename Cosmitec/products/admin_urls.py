from django.urls import path
from . import admin_views

app_name = 'admin_products'

urlpatterns = [
    path('', admin_views.admin_product_list, name='list'),
    path('create/', admin_views.admin_product_create, name='create'),
    path('<int:pk>/edit/', admin_views.admin_product_edit, name='edit'),
    path('<int:pk>/delete/', admin_views.admin_product_delete, name='delete'),
    path('feedback/', admin_views.admin_feedback_list, name='feedback_list'),
    path('feedback/<int:feedback_id>/', admin_views.admin_feedback_detail, name='feedback_detail'),
    path('feedback/<int:feedback_id>/delete/', admin_views.admin_feedback_delete, name='delete_feedback'),
]

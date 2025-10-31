from django.urls import path
from . import admin_views

app_name = 'admin_users'

urlpatterns = [
    path('', admin_views.admin_user_list, name='list'),
    path('<int:pk>/edit/', admin_views.admin_user_edit, name='edit'),
]

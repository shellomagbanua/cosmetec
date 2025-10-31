from django.contrib import admin
from django.urls import path, include
from django.conf import settings
from django.conf.urls.static import static
from accounts import views as accounts_views

urlpatterns = [
    path('admin-site/', admin.site.urls),
    path('', accounts_views.login_view, name='login'),
    path('accounts/', include('accounts.urls', namespace='accounts')),
    path('products/', include('products.urls', namespace='products')),
    path('orders/', include('orders.urls', namespace='orders')),
    # Top-level admin routes for the custom admin pages
    path('admin/products/', include('products.admin_urls', namespace='admin_products')),
    path('admin/users/', include('accounts.admin_urls', namespace='admin_accounts')),
    path('admin/allergies/report/', accounts_views.allergy_report, name='admin_allergy_report_top'),
] + static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT) if settings.DEBUG else []

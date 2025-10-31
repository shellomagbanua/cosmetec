from functools import wraps
from django.shortcuts import redirect
from django.http import HttpResponseForbidden


def admin_required(view_func):
    """Decorator to ensure the user is logged in and has role ADMIN.

    If the user isn't admin return HTTP 403. Assumes AuthenticationMiddleware
    and user attribute are available.
    """

    @wraps(view_func)
    def _wrapped(request, *args, **kwargs):
        user = getattr(request, 'user', None)
        if not user or not user.is_authenticated:
            # Let login_required handle redirect when applied together.
            return redirect('login')
        if getattr(user, 'role', None) != 'ADMIN':
            return HttpResponseForbidden('Forbidden: admin only')
        return view_func(request, *args, **kwargs)

    return _wrapped

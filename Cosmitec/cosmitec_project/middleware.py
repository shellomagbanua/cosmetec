import logging
from django.contrib import messages
from django.contrib.auth import logout
from django.db import transaction

logger = logging.getLogger(__name__)

class SessionCleanupMiddleware:
    def __init__(self, get_response):
        self.get_response = get_response

    def __call__(self, request):
        try:
            # First try to load the session data
            _ = request.session.load()
        except Exception as e:
            logger.warning(f"Session load failed: {str(e)}")
            self._handle_corrupt_session(request)
            
        try:
            response = self.get_response(request)
            return response
        except Exception as e:
            logger.error(f"Error in response: {str(e)}")
            self._handle_corrupt_session(request)
            return self.get_response(request)

    def _handle_corrupt_session(self, request):
        with transaction.atomic():
            try:
                # Try to properly logout the user
                if hasattr(request, 'user') and request.user.is_authenticated:
                    logout(request)
            except Exception as e:
                logger.error(f"Error during logout: {str(e)}")

            try:
                # Clear and regenerate session
                request.session.flush()
                request.session.cycle_key()
                request.session.create()
                messages.warning(request, "Your session has been reset due to technical issues. Please log in again if needed.")
                logger.info("Session successfully regenerated")
            except Exception as e:
                logger.error(f"Failed to regenerate session: {str(e)}")
                # Last resort - create completely new session
                request.session = request.session.__class__()

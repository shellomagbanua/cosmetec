from django.core.management.base import BaseCommand, CommandError
from django.contrib.auth import get_user_model
import getpass


class Command(BaseCommand):
    help = 'Create an ADMIN user for the application.'

    def add_arguments(self, parser):
        parser.add_argument('--email', type=str, help='Email for the new admin user')
        parser.add_argument('--password', type=str, help='Password for the new admin user (optional; will prompt if omitted)')

    def handle(self, *args, **options):
        User = get_user_model()
        email = options.get('email')
        password = options.get('password')

        if not email:
            email = input('Email: ').strip()

        if not email:
            raise CommandError('Email is required')

        if User.objects.filter(email=email).exists():
            raise CommandError(f'User with email {email} already exists')

        if not password:
            password = getpass.getpass('Password: ')
            password2 = getpass.getpass('Password (again): ')
            if password != password2:
                raise CommandError('Passwords do not match')

        # Use manager's create_superuser to ensure proper flags are set
        try:
            user = User.objects.create_superuser(email=email, password=password)
        except TypeError:
            # Fallback if create_superuser signature differs
            user = User.objects.create_user(email=email, password=password, role='ADMIN', is_staff=True, is_superuser=True)

        self.stdout.write(self.style.SUCCESS(f'Admin user created: {user.email}'))

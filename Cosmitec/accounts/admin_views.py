from django.shortcuts import render, get_object_or_404, redirect
from django.contrib.auth.decorators import login_required
from accounts.decorators import admin_required
from .models import User
from django import forms


class AdminUserForm(forms.ModelForm):
    class Meta:
        model = User
        fields = ('email', 'full_name', 'role', 'is_profile_allergy_risk', 'is_active')


@login_required
@admin_required
def admin_user_list(request):
    users = User.objects.all()
    return render(request, 'admin/users/list.html', {'users': users})


@login_required
@admin_required
def admin_user_edit(request, pk):
    user = get_object_or_404(User, pk=pk)
    if request.method == 'POST':
        form = AdminUserForm(request.POST, instance=user)
        if form.is_valid():
            form.save()
            return redirect('admin_users:list')
    else:
        form = AdminUserForm(instance=user)
    return render(request, 'admin/users/form.html', {'form': form, 'user': user})

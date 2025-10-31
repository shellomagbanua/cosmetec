from django import forms
from .models import Product


class ProductForm(forms.ModelForm):
    image_url = forms.ImageField(
        required=False,
        label='Product Image',
        widget=forms.FileInput(attrs={
            'class': 'form-control',
            'accept': 'image/*'
        })
    )

    class Meta:
        model = Product
        fields = ('name', 'description', 'price', 'stock_quantity', 'image_url')

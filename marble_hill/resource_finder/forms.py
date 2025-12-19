from django import forms
from django.forms import ModelForm, Form, IntegerField, DecimalField, CharField, EmailField, ChoiceField
from .models import Resource

class ResourceForm(ModelForm):
    class Meta:
        model = Resource
        fields = ['name', 'description', 'eligibility_requirements']

class ClientEligibilityForm(Form):
    first_name = CharField(
        max_length=100,
        required=True,
        widget=forms.TextInput(attrs={'placeholder': 'Enter your first name'})
    )
    last_name = CharField(
        max_length=100,
        required=True,
        widget=forms.TextInput(attrs={'placeholder': 'Enter your last name'})
    )
    email = EmailField(
        required=True,
        widget=forms.EmailInput(attrs={'placeholder': 'your.email@example.com'})
    )
    phone_number = CharField(
        max_length=20,
        required=True,
        widget=forms.TextInput(attrs={'placeholder': '(555) 123-4567'})
    )
    age = IntegerField(
        required=True,
        widget=forms.NumberInput(attrs={'placeholder': 'Your age', 'min': '0', 'max': '120'})
    )
    family_size = IntegerField(
        required=True,
        widget=forms.NumberInput(attrs={'placeholder': 'Number of household members', 'min': '1'})
    )
    annual_income = DecimalField(
        max_digits=10,
        decimal_places=2,
        required=True,
        widget=forms.NumberInput(attrs={'placeholder': '50000.00', 'step': '0.01'})
    )
    education_level = ChoiceField(
        required=True,
        choices=[
            ('', 'Select your education level'),
            ('less_than_hs', 'Less than High School'),
            ('hs_diploma', 'High School Diploma/GED'),
            ('some_college', 'Some College'),
            ('associate', 'Associate Degree'),
            ('bachelor', 'Bachelor\'s Degree'),
            ('master', 'Master\'s Degree'),
            ('doctorate', 'Doctorate/Professional Degree'),
        ],
        widget=forms.Select()
    )
    employment_status = ChoiceField(
        required=True,
        choices=[
            ('', 'Select your employment status'),
            ('employed_full', 'Employed Full-Time'),
            ('employed_part', 'Employed Part-Time'),
            ('self_employed', 'Self-Employed'),
            ('unemployed', 'Unemployed'),
            ('student', 'Student'),
            ('retired', 'Retired'),
            ('disabled', 'Disabled'),
            ('homemaker', 'Homemaker'),
        ],
        widget=forms.Select()
    )
    location = CharField(
        max_length=100,
        required=True,
        widget=forms.TextInput(attrs={'placeholder': 'Enter your zip code'})
    )
    additional_info = CharField(
        required=False,
        widget=forms.Textarea(attrs={
            'placeholder': 'Share any additional information that might help us serve you better...',
            'rows': 4
        })
    )
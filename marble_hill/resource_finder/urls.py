from django.urls import path
from . import views

urlpatterns = [
    path('apply/', views.client_eligibility_form_view, name='client_eligibility_form'),
    path('success/', views.eligibility_success_view, name='eligibility_success'),
    path('resources/', views.resource_list_view, name='resource_list'),
]

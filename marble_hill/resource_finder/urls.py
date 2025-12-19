from django.urls import path, re_path
from . import views

urlpatterns = [
    re_path(r'^$/?', views.client_eligibility_form_view, name='client_eligibility_form'),
    path('success/', views.eligibility_success_view, name='eligibility_success'),
    path('resources/', views.resource_list_view, name='resource_list'),
    path('resources/<int:resource_id>/', views.resource_detail_view, name='resource_detail'),
]

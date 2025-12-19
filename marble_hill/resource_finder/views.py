from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from .forms import ClientEligibilityForm, ResourceForm
from .models import Resource, EligibilityRequirements


def client_eligibility_form_view(request):
    """
    View to display and process the ClientEligibilityForm.

    GET: Displays the empty form
    POST: Processes the submitted form and redirects to success page
    """
    if request.method == 'POST':
        form = ClientEligibilityForm(request.POST)
        if form.is_valid():
            # Extract cleaned data
            data = form.cleaned_data

            # Here you could save the data to a database, send an email, etc.
            # For now, we'll just add a success message and redirect

            # Store form data in session for success page
            request.session['applicant_name'] = f"{data['first_name']} {data['last_name']}"
            request.session['applicant_email'] = data['email']

            # Find matching resources based on eligibility
            matching_resources = find_matching_resources(data)
            request.session['matching_resources_count'] = len(matching_resources)

            # Store all matching resources for display on success page
            request.session['matching_resources'] = [
                {
                    'id': resource.id,
                    'name': resource.name,
                    'description': resource.description,
                    'phone_number': resource.phone_number,
                    'email': resource.email,
                    'street_address': resource.street_address,
                    'city': resource.city,
                    'state': resource.state,
                    'zip_code': resource.zip_code,
                }
                for resource in matching_resources
            ]

            messages.success(
                request,
                f"Thank you, {data['first_name']}! Your application has been submitted successfully."
            )

            return redirect('eligibility_success')
    else:
        form = ClientEligibilityForm()

    return render(request, 'client_eligibility_form.html', {'form': form})


def eligibility_success_view(request):
    """
    Success page displayed after successful form submission.
    """
    applicant_name = request.session.get('applicant_name', 'Applicant')
    applicant_email = request.session.get('applicant_email', '')
    matching_count = request.session.get('matching_resources_count', 0)
    matching_resources = request.session.get('matching_resources', [])

    context = {
        'applicant_name': applicant_name,
        'applicant_email': applicant_email,
        'matching_count': matching_count,
        'matching_resources': matching_resources,
    }

    return render(request, 'eligibility_success.html', context)


def find_matching_resources(applicant_data):
    """
    Helper function to find resources that match the applicant's eligibility criteria.

    Args:
        applicant_data: Dictionary containing the applicant's information

    Returns:
        QuerySet of matching Resource objects
    """
    matching_resources = []

    # Get all resources
    resources = Resource.objects.select_related('eligibility_requirements').all()

    for resource in resources:
        eligibility = resource.eligibility_requirements

        # Check age eligibility
        if eligibility.age_min and applicant_data['age'] < eligibility.age_min:
            continue
        if eligibility.age_max and applicant_data['age'] > eligibility.age_max:
            continue

        # Check income eligibility
        if eligibility.income_limit_min and applicant_data['annual_income'] < eligibility.income_limit_min:
            continue
        if eligibility.income_limit_max and applicant_data['annual_income'] > eligibility.income_limit_max:
            continue

        # Check family size eligibility
        if eligibility.family_size_min and applicant_data['family_size'] < eligibility.family_size_min:
            continue
        if eligibility.family_size_max and applicant_data['family_size'] > eligibility.family_size_max:
            continue

        # If all checks pass, add to matching resources
        matching_resources.append(resource)

    return matching_resources


def resource_list_view(request):
    """
    View to display all available resources.
    """
    resources = Resource.objects.select_related('eligibility_requirements').all()

    context = {
        'resources': resources,
    }

    return render(request, 'resource_list.html', context)


def resource_detail_view(request, resource_id):
    """
    View to display detailed information about a specific resource.

    Args:
        resource_id: The ID of the resource to display
    """
    resource = get_object_or_404(
        Resource.objects.select_related('eligibility_requirements').prefetch_related('categories'),
        id=resource_id
    )

    context = {
        'resource': resource,
    }

    return render(request, 'resource_detail.html', context)

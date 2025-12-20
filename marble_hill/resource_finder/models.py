from django.db import models

class EligibilityRequirements(models.Model):
    name = models.CharField(max_length=100)
    age_min = models.IntegerField(null=True, blank=True)
    age_max = models.IntegerField(null=True, blank=True)
    income_limit_max = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    income_limit_min = models.DecimalField(max_digits=10, decimal_places=2, null=True, blank=True)
    education_level = models.CharField(max_length=100)
    employment_status = models.CharField(max_length=100)
    family_size_max = models.IntegerField(null=True, blank=True)
    family_size_min = models.IntegerField(null=True, blank=True)
    location = models.CharField(max_length=100)
    additional_criteria = models.TextField(null=True, blank=True)  
    
    def __str__(self) -> str:
        return str(self.name)

class Resource(models.Model):
    name = models.CharField(max_length=200)
    description = models.TextField()
    street_address = models.CharField(max_length=200)
    street_address2 = models.CharField(max_length=200, null=True, blank=True)
    city = models.CharField(max_length=100)
    state = models.CharField(max_length=100)
    zip_code = models.CharField(max_length=20)
    phone_number = models.CharField(max_length=20)
    email = models.EmailField()
    website = models.URLField(null=True, blank=True)
    contact_person = models.CharField(max_length=100, null=True, blank=True)
    monday_hours = models.CharField(max_length=100, null=True, blank=True)
    tuesday_hours = models.CharField(max_length=100, null=True, blank=True)
    wednesday_hours = models.CharField(max_length=100, null=True, blank=True)
    thursday_hours = models.CharField(max_length=100, null=True, blank=True)
    friday_hours = models.CharField(max_length=100, null=True, blank=True)
    saturday_hours = models.CharField(max_length=100, null=True, blank=True)
    sunday_hours = models.CharField(max_length=100, null=True, blank=True)
    eligibility_requirements = models.ForeignKey(EligibilityRequirements, on_delete=models.CASCADE, related_name='resources')

    def __str__(self) -> str:
        return str(self.name)
    
    def is_eligible(self, user_profile) -> bool:
        # Placeholder for eligibility logic
        return True
    
class ResourceCategory(models.Model):
    name = models.CharField(max_length=100)
    resources = models.ManyToManyField(Resource, related_name='categories')
    color = models.CharField(max_length=12)  # Assuming hex color codes

    def __str__(self) -> str:
        return str(self.name)
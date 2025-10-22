import os
import random
import string

def create_random_view_file():
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Django view content
    view_content = '''from django.shortcuts import render
from django.http import HttpResponse

def sample_template_view(request):
    """
    A Django view that renders a template
    """
    # Sample context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to the sample page rendered by Django!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)'''
    
    # Write to the random filename
    filepath = f'/workspace/{random_filename}'
    with open(filepath, 'w') as f:
        f.write(view_content)
    
    print(f"Django view saved to {filepath}")
    return filepath

if __name__ == "__main__":
    create_random_view_file()
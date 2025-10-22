import os
import random
import string

# Django view that renders a template
from django.shortcuts import render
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
    return render(request, 'sample_template.html', context)

# Generate a random filename and save this view to that file
def save_to_random_file():
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Read the current file content
    with open(__file__, 'r') as f:
        content = f.read()
    
    # Extract just the view function part (not this function)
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
    with open(f'/workspace/{random_filename}', 'w') as f:
        f.write(view_content)
    
    print(f"View saved to {random_filename}")
    return random_filename

if __name__ == "__main__":
    save_to_random_file()
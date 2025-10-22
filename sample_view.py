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
from django.shortcuts import render
from django.http import HttpResponse


def home_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Welcome to My Site',
        'message': 'This is a Django view rendering a template!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'home.html', context)


def about_view(request):
    """
    Another Django view that renders a different template.
    """
    context = {
        'title': 'About Us',
        'about_content': 'This is the about page rendered by Django view.'
    }
    return render(request, 'about.html', context)


def contact_view(request):
    """
    A third Django view for demonstration.
    """
    if request.method == 'POST':
        # Handle form submission
        name = request.POST.get('name', '')
        email = request.POST.get('email', '')
        context = {
            'title': 'Contact Submitted',
            'message': f'Thank you {name} for contacting us!',
            'submitted': True
        }
    else:
        # Render contact form
        context = {
            'title': 'Contact Us',
            'message': 'Please fill out the contact form below.',
            'submitted': False
        }
    
    return render(request, 'contact.html', context)
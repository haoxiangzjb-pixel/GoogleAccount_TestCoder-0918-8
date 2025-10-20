from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template.
    """
    # Context data to pass to the template
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    # Render the template with context
    return render(request, 'sample_template.html', context)

# Alternative view example with additional logic
def another_view(request):
    """
    Another example Django view with more complex logic.
    """
    if request.method == 'POST':
        # Handle POST request
        pass
    
    # Prepare context
    context = {
        'page_title': 'Dynamic Page',
        'user': request.user if request.user.is_authenticated else None,
        'data': {'key1': 'value1', 'key2': 'value2'}
    }
    
    return render(request, 'another_template.html', context)
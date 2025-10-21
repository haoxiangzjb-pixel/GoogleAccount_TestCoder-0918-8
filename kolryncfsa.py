from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with more functionality
def another_view(request):
    """
    Another Django view with additional functionality
    """
    if request.method == 'GET':
        context = {
            'page_title': 'Welcome',
            'content': 'This is a sample page rendered by a Django view.'
        }
        return render(request, 'another_template.html', context)
    else:
        return HttpResponse('Method not allowed', status=405)
import json


def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Parameters:
    event (dict): The event dict that contains information about the triggering event
    context (object): The context object that provides information about the invocation, 
                     function, and execution environment
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': json.dumps({
            'message': 'Success! Lambda function executed successfully.',
            'status': 'OK'
        }),
        'headers': {
            'Content-Type': 'application/json',
        }
    }
    
    return response


# Example invocation (for testing purposes)
if __name__ == "__main__":
    # Simulate an event and context for local testing
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_lambda',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test_lambda'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(json.dumps(result, indent=2))
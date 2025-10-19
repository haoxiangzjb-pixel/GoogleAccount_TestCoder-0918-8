def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event data passed to the Lambda function.
        context: The runtime information of the Lambda function.
        
    Returns:
        A dictionary containing a success message and status code.
    """
    return {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.'
        }
    }


# Example usage for testing (optional)
if __name__ == "__main__":
    # Simulate a Lambda event and context
    test_event = {}
    test_context = type('Context', (object,), {
        'function_name': 'test_function',
        'memory_limit_in_mb': 128,
        'invoked_function_arn': 'arn:aws:lambda:us-east-1:123456789012:function:test'
    })()
    
    result = lambda_handler(test_event, test_context)
    print(result)
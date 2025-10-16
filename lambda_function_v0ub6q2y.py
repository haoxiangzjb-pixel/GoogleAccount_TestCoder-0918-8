def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event: The event object containing information about the triggering event
        context: The context object containing runtime information
        
    Returns:
        dict: A response object with a success message
    """
    # Create a success response
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'success'
        }
    }
    
    return response

# Example usage (this would be handled by AWS Lambda runtime):
# event = {}
# context = None
# print(lambda_handler(event, context))
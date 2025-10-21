def lambda_handler(event, context):
    """
    AWS Lambda function that returns a success message.
    
    Args:
        event (dict): Event data passed to the Lambda function
        context (object): Runtime information of the Lambda function
    
    Returns:
        dict: Response object with success message
    """
    # Create a response with a success message
    response = {
        'statusCode': 200,
        'body': {
            'message': 'Success! The Lambda function executed successfully.',
            'status': 'ok'
        }
    }
    
    return response

# Example usage (optional):
# if __name__ == "__main__":
#     # Simulate a Lambda invocation
#     print(lambda_handler({}, {}))
#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs provided by the user.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        # Send GET request to the URL
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the page: {str(e)}"
    except Exception as e:
        return f"Error parsing the page: {str(e)}"

def generate_random_filename():
    """
    Generate a random Python filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraper_{random_string}.py"

def main():
    print("Page Title Scraper")
    print("==================")
    
    # Get URL from user
    url = input("Enter the URL to scrape title from: ").strip()
    
    if not url:
        print("No URL provided!")
        return
    
    # Ensure URL has protocol
    if not url.startswith(('http://', 'https://')):
        url = 'https://' + url
    
    # Scrape the title
    title = scrape_page_title(url)
    
    print(f"\nTitle of the page: {title}")
    
    # Optionally save results to a file
    save_to_file = input("\nDo you want to save the result to a file? (y/n): ").lower().strip()
    
    if save_to_file == 'y':
        filename = generate_random_filename()
        with open(filename, 'w') as f:
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
        print(f"Results saved to {filename}")

if __name__ == "__main__":
    main()
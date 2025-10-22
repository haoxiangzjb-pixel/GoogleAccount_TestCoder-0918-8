#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs using BeautifulSoup
"""

import requests
from bs4 import BeautifulSoup
import random
import string
import os


def scrape_page_title(url):
    """
    Scrape the title from a given URL
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return None
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return None


def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"scraped_titles_{random_chars}{extension}"


def main():
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This might not have a title
    ]
    
    print("Scraping page titles...")
    titles = {}
    
    for url in urls:
        title = scrape_page_title(url)
        if title:
            titles[url] = title
            print(f"{url} -> {title}")
    
    # Generate a random filename for results
    results_filename = generate_random_filename(".txt")
    
    # Save the results to a file
    with open(results_filename, 'w', encoding='utf-8') as f:
        f.write("Scraped Page Titles:\n")
        f.write("="*50 + "\n")
        for url, title in titles.items():
            f.write(f"URL: {url}\n")
            f.write(f"Title: {title}\n")
            f.write("-"*50 + "\n")
    
    print(f"\nResults saved to {results_filename}")
    
    # Also save this script with a random filename as requested
    script_random_filename = generate_random_filename(".py")
    
    # Read the current script content
    with open(__file__, 'r', encoding='utf-8') as source_file:
        script_content = source_file.read()
    
    # Write the script content to the new randomly named file
    with open(script_random_filename, 'w', encoding='utf-8') as dest_file:
        dest_file.write(script_content)
    
    print(f"This script has also been saved with a random name: {script_random_filename}")


if __name__ == "__main__":
    main()
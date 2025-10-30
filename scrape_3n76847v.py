#!/usr/bin/env python3
"""
Web Scraper - Page Title Extractor

This script uses BeautifulSoup to scrape page titles from URLs.
It can scrape a single URL or multiple URLs from a list.
"""

import requests
from bs4 import BeautifulSoup
import time
import random


def scrape_page_title(url):
    """
    Scrape the title from a single webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary with URLs as keys and titles as values
    """
    results = {}
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results[url] = title
        
        # Add a small delay between requests to be respectful to the servers
        if i < len(urls) - 1:  # Don't sleep after the last request
            time.sleep(random.uniform(1, 3))
    
    return results


def main():
    """
    Main function to demonstrate the web scraper.
    """
    print("Page Title Scraper using BeautifulSoup")
    print("=" * 40)
    
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Simple test page
        "https://example.com",       # Common example site
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    # Scrape multiple pages
    results = scrape_multiple_pages(urls)
    
    print("\nScraping Results:")
    print("-" * 40)
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 40)
    
    # Example of scraping a single page
    print("\nScraping a single page:")
    single_result = scrape_page_title("https://httpbin.org/html")
    print(f"Title: {single_result}")


if __name__ == "__main__":
    main()
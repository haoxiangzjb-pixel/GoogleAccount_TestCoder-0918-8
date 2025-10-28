#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs using BeautifulSoup.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
import random
from urllib.parse import urljoin, urlparse

def scrape_page_title(url):
    """
    Scrape the title from a single webpage.
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error: {str(e)}"
    except Exception as e:
        return f"Error: {str(e)}"

def scrape_multiple_pages(urls, delay_range=(1, 3)):
    """
    Scrape titles from multiple web pages.
    
    Args:
        urls (list): List of URLs to scrape
        delay_range (tuple): Min and max delay between requests to be respectful
    
    Returns:
        list: List of tuples containing (url, title)
    """
    results = []
    
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append((url, title))
        
        # Add a random delay between requests to be respectful to the server
        if i < len(urls) - 1:  # Don't delay after the last request
            delay = random.uniform(*delay_range)
            time.sleep(delay)
    
    return results

def save_results_to_csv(results, filename='scraped_titles.csv'):
    """
    Save the scraping results to a CSV file.
    
    Args:
        results (list): List of (url, title) tuples
        filename (str): Name of the output CSV file
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['URL', 'Title'])  # Header row
        
        for url, title in results:
            writer.writerow([url, title])
    
    print(f"Results saved to {filename}")

def main():
    # Example URLs to scrape - replace with your target URLs
    urls = [
        'https://httpbin.org/html',  # Test page
        'https://example.com',
        'https://httpbin.org/headers',  # Another test page
    ]
    
    print("Starting web scraping for page titles...")
    results = scrape_multiple_pages(urls)
    
    # Print results to console
    print("\nScraping Results:")
    print("-" * 50)
    for url, title in results:
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Save results to CSV
    save_results_to_csv(results)
    
    print("\nScraping completed!")

if __name__ == "__main__":
    main()
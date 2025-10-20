#!/usr/bin/env python3
import requests
from bs4 import BeautifulSoup
import sys

def scrape_page_titles(urls):
    """
    Scrapes page titles from a list of URLs
    """
    headers = {
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
    }
    
    titles = []
    for url in urls:
        try:
            response = requests.get(url, headers=headers)
            response.raise_for_status()  # Raise an exception for bad status codes
            
            soup = BeautifulSoup(response.content, 'html.parser')
            title_tag = soup.find('title')
            
            if title_tag:
                title = title_tag.get_text().strip()
                titles.append({'url': url, 'title': title})
            else:
                titles.append({'url': url, 'title': 'No title found'})
                
        except requests.RequestException as e:
            print(f'Error fetching {url}: {{e}}')
            titles.append({'url': url, 'title': f'Error: {{e}}'})
    
    return titles

def main():
    # Example URLs to scrape
    urls = [
        'https://httpbin.org/html',
        'https://example.com',
        'https://httpbin.org/robots.txt'  # This one will likely not have a title
    ]
    
    print('Scraping page titles...')
    results = scrape_page_titles(urls)
    
    print('')
    for item in results:
        print(f'URL: {{item["url"]}}')
        print(f'Title: {{item["title"]}}')
        print('-' * 50)

if __name__ == '__main__':
    main()

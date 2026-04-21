#!/usr/bin/env python3
import urllib.request
import xml.etree.ElementTree as ET
import time
import os
import sys
import html

# Configuration
CACHE_FILE = "/tmp/waybar_news_cache.txt"
CACHE_DURATION = 3600  # 1 hour
DISPLAY_WIDTH = 45  # Characters to show at once
SCROLL_SPEED = 0.25  # Seconds between shifts
PADDING = " " * 15

def fetch_json(url, headers=None):
    if headers is None:
        headers = {'User-Agent': 'Mozilla/5.0 (Waybar News Script)'}
    try:
        req = urllib.request.Request(url, headers=headers)
        with urllib.request.urlopen(req) as response:
            return json.loads(response.read().decode('utf-8'))
    except Exception:
        return None

def fetch_hn_news():
    # Fetch top stories from Hacker News
    data = fetch_json("https://hn.algolia.com/api/v1/search?tags=front_page&hitsPerPage=5")
    if data and 'hits' in data:
        return [hit['title'] for hit in data['hits']]
    return []

def fetch_reddit_news(subreddit):
    # Fetch hot stories from a subreddit
    data = fetch_json(f"https://www.reddit.com/r/{subreddit}/hot.json?limit=5")
    if data and 'data' in data and 'children' in data['data']:
        return [post['data']['title'] for post in data['data']['children'] if not post['data']['stickied']]
    return []

def fetch_news():
    titles = []
    
    # 1. Hacker News Front Page
    titles.extend(fetch_hn_news())
    
    # 2. Reddit Linux
    titles.extend(fetch_reddit_news("linux"))
    
    # 3. Reddit AI / Artificial
    titles.extend(fetch_reddit_news("artificial"))
    
    if not titles:
        # Fallback to a single entry if all fail
        return "Tech News Currently Unavailable"
    
    # Unique titles only and limit to 15
    seen = set()
    unique_titles = []
    for t in titles:
        clean_t = html.unescape(t).strip()
        if clean_t not in seen:
            unique_titles.append(clean_t)
            seen.add(clean_t)
    
    news_text = "  󰄾  ".join(unique_titles[:15])
    try:
        with open(CACHE_FILE, "w") as f:
            f.write(news_text)
    except Exception:
        pass
    return news_text

import json

def get_news():
    if os.path.exists(CACHE_FILE):
        mtime = os.path.getmtime(CACHE_FILE)
        if time.time() - mtime < CACHE_DURATION:
            with open(CACHE_FILE, "r") as f:
                content = f.read()
                if content:
                    return content
    return fetch_news()

def main():
    news = get_news()
    # Add padding to make the loop look natural
    display_text = news + PADDING
    length = len(display_text)
    
    i = 0
    last_fetch = time.time()
    
    # Format tooltip once or update on fetch
    tooltip_text = "󰙮 Latest AI & Linux News\n\n• " + news.replace("  󰄾  ", "\n• ")
    
    while True:
        # Re-fetch news every hour
        if time.time() - last_fetch > CACHE_DURATION:
            news = fetch_news()
            display_text = news + PADDING
            length = len(display_text)
            last_fetch = time.time()
            i = 0 # Reset scroll on new news
            tooltip_text = "󰙮 Latest AI & Linux News\n\n• " + news.replace("  󰄾  ", "\n• ")
        
        # Ensure i doesn't grow indefinitely
        if length > 0:
            start = i % length
            if start + DISPLAY_WIDTH <= length:
                marquee = display_text[start:start + DISPLAY_WIDTH]
            else:
                marquee = display_text[start:] + display_text[:(start + DISPLAY_WIDTH) % length]
        else:
            marquee = "No news available"

        # Output JSON to Waybar
        data = {
            "text": f"󰙮 {marquee}",
            "tooltip": tooltip_text
        }
        sys.stdout.write(json.dumps(data) + "\n")
        sys.stdout.flush()
        
        i += 1
        time.sleep(SCROLL_SPEED)

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass

#!/usr/bin/env python3
"""Fetch a sample post from JSONPlaceholder and save its JSON response."""
import json
import sys
from pathlib import Path
from urllib.error import URLError, HTTPError
from urllib.request import Request, urlopen

URL = "https://jsonplaceholder.typicode.com/posts/1"
OUTPUT = Path(__file__).with_name("response.json")

def main():
    request = Request(URL, headers={"User-Agent": "DeveloperPortfolio/1.0"})
    try:
        with urlopen(request, timeout=15) as response:
            if response.status != 200:
                print(f"HTTP error: {response.status}", file=sys.stderr)
                return 1
            data = json.loads(response.read().decode("utf-8"))
        OUTPUT.write_text(json.dumps(data, indent=4), encoding="utf-8")
        print(f"Saved API response to {OUTPUT}")
        print("Post title:", data.get("title", "(missing)"))
        return 0
    except (HTTPError, URLError, TimeoutError, json.JSONDecodeError) as exc:
        print(f"Request failed: {exc}", file=sys.stderr)
        print("Check your connection and try again.", file=sys.stderr)
        return 1

if __name__ == "__main__":
    raise SystemExit(main())

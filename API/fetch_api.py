"""Fetch GitHub user profile and JSONPlaceholder posts and print a concise summary."""

import json
import urllib.error
import urllib.request
from pathlib import Path

API_DIR = Path(__file__).resolve().parent
GITHUB_USER_URL = "https://api.github.com/users/daizygoyal18"
POSTS_URL = "https://jsonplaceholder.typicode.com/posts"


def fetch_json(url: str) -> tuple[int, object]:
    """Fetch JSON data from a URL and return (status_code, parsed_payload)."""
    req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-API-Client"})
    with urllib.request.urlopen(req, timeout=15) as resp:
        return resp.status, json.loads(resp.read().decode("utf-8"))


def main() -> None:
    gh_status, gh_data = fetch_json(GITHUB_USER_URL)
    (API_DIR / "github_profile.json").write_text(
        json.dumps(gh_data, indent=2) + "\n", encoding="utf-8"
    )
    extracted = {
        "name": gh_data.get("name"),
        "repos": gh_data.get("public_repos"),
        "followers": gh_data.get("followers"),
        "joined": gh_data.get("created_at"),
    }
    print(f"GitHub API Status: {gh_status}")
    print("Extracted Profile Fields:", json.dumps(extracted, indent=2))

    posts_status, posts_data = fetch_json(POSTS_URL)
    (API_DIR / "sample_posts.json").write_text(
        json.dumps(posts_data, indent=2) + "\n", encoding="utf-8"
    )
    print(f"JSONPlaceholder API Status: {posts_status}")
    print(f"Total Posts Fetched: {len(posts_data)}")


if __name__ == "__main__":
    main()

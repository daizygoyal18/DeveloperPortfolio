# REST API Interaction Summary

**Student:** Daizy Goyal  
**Roll Number:** 2601010168  
**GitHub Username:** `daizygoyal18`

---

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) is a web-based interface that lets client applications communicate with a server using standard HTTP methods such as `GET`, `POST`, `PUT`, and `DELETE`. Each piece of data is exposed as a resource at a specific URL endpoint, and responses are typically returned in lightweight formats like JSON. This allows different software systems and scripts to exchange data cleanly without needing to know each other's internal implementation.

---

## 2. HTTP Status Codes Observed

| Status Code | Meaning | Observation |
|---|---|---|
| `200 OK` | The request succeeded and the server returned the requested resource in the response body. | Observed when running `curl` on `https://api.github.com/users/daizygoyal18` and `https://jsonplaceholder.typicode.com/posts`. |
| `404 Not Found` | The server could not find the requested resource at the given URL (for example, a nonexistent username or wrong endpoint path). | Observed when requesting a nonexistent GitHub username (`https://api.github.com/users/this_user_does_not_exist_999999`). |

---

## 3. `jq` Filters Used and Breakdown

### A. Extracting GitHub Profile Fields

Command:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

**How each part works:**
- `{ ... }` constructs a brand-new JSON object containing only the selected keys instead of printing the entire API payload.
- `name:.name` creates a key `"name"` mapped to the `.name` field from `github_profile.json`.
- `repos:.public_repos` renames `.public_repos` to `"repos"` for readability.
- `followers:.followers` extracts the `.followers` count under the `"followers"` key.
- `joined:.created_at` extracts the account creation timestamp `.created_at` under the `"joined"` key.

**Observed Output (`daizygoyal18`):**

```json
{
  "name": "Daizy Goyal",
  "repos": 7,
  "followers": 1,
  "joined": "2026-09-21T06:34:56Z"
}
```

### B. Counting JSONPlaceholder Posts

Command:

```bash
cat API/sample_posts.json | jq length
```

**How it works:**
- `length` is a built-in `jq` function that returns the number of elements in the top-level JSON array (`100` posts in `sample_posts.json`).

---

## 4. Files in `API/`

- `github_profile.json` — Raw JSON response from `https://api.github.com/users/daizygoyal18`
- `sample_posts.json` — Raw JSON array (100 posts) from `https://jsonplaceholder.typicode.com/posts`
- `fetch_api.py` — Python automation script that fetches both endpoints and prints the extracted summary
- `api_summary.md` — Documentation of REST API concepts, status codes, and `jq` filters

# API — REST API Interaction

This folder contains the Question 3 API work: real responses fetched from two
public APIs with `curl`, inspected with `jq`, and a short written summary.

| File | What it contains |
|---|---|
| `github_profile.json` | The raw response from `https://api.github.com/users/shivamsbisht` |
| `sample_posts.json` | The raw response from `https://jsonplaceholder.typicode.com/posts` |
| `http_status_checks.txt` | The HTTP status codes observed for a valid and an invalid request |
| `api_summary.md` | Explanation of REST, status codes and the `jq` filter used |

## Commands used

The files were created on the Ubuntu lab machine with the commands from the
brief:

```bash
curl https://api.github.com/users/shivamsbisht > API/github_profile.json

jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  API/github_profile.json

curl https://jsonplaceholder.typicode.com/posts > API/sample_posts.json

jq length API/sample_posts.json
```

The GitHub API allows a small number of requests per hour without signing in.
If the limit is reached, the response contains a `message` field explaining
the limit and the request should be retried later.

No API key, token or password is needed for either endpoint, and none is stored
in this repository.

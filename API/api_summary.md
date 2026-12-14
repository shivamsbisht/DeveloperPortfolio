# API Summary

This summary explains the Question 3 work: what a REST API is, what the
HTTP status codes in `http_status_checks.txt` mean, and what the `jq` filter
used on the GitHub response does. Every value quoted below comes from the
files saved in this folder — nothing was typed in by hand.

## What REST is

REST (Representational State Transfer) is a way of designing a web API so
that everything the API knows about is treated as a **resource** with its own
URL. The client asks for a resource with an HTTP method (`GET` to read it)
and the server answers with a representation of that resource, almost always
JSON in modern APIs.

Two properties make REST useful here:

- **Stateless** — each request carries everything the server needs. The
  request `GET https://api.github.com/users/shivamsbisht` worked on its own,
  without a login or a previous request, and returned the same public profile
  data every time.
- **Uniform interface** — the same shape of request works for different
  services. Both endpoints below are plain `GET` calls that return JSON, even
  though one is GitHub and the other is a placeholder service.

The two endpoints used:

| Endpoint | Resource returned |
|---|---|
| `https://api.github.com/users/shivamsbisht` | One resource: my public GitHub profile |
| `https://jsonplaceholder.typicode.com/posts` | A collection: 100 sample blog posts |

## What the responses contained

From `github_profile.json`, filtered with the `jq` command below:

```text
login:     shivamsbisht
name:      Shivam Singh Bisht
repos:     6
followers: 0
joined:    2026-10-05T02:59:11Z
```

From `sample_posts.json`, `jq length` returned **100**, which is the number
of post objects in the collection. The first object has the keys `userId`,
`id`, `title` and `body`, so each item in the collection has the same
structure — a normal way for a REST collection to be returned.

## HTTP status codes: 200 vs 404

Every HTTP response starts with a status code that tells the client what
happened, separately from the body. The three checks recorded in
`http_status_checks.txt` were made with
`curl -s -o /dev/null -w '%{http_code}'`, which throws the body away and
prints only the code.

| Request | Code | Meaning |
|---|---|---|
| `GET https://api.github.com/users/shivamsbisht` | `200` | OK — the resource exists and was returned |
| `GET https://jsonplaceholder.typicode.com/posts` | `200` | OK — the collection was returned |
| `GET https://api.github.com/users/this-user-does-not-exist-2601060041` | `404` | Not Found — no resource lives at that URL |

**200** is in the `2xx` family, which means the request was understood and
completed successfully. The body that arrives with a 200 is the resource the
client asked for.

**404** is in the `4xx` family, which means the client asked for something
that cannot be served. Here the username in the URL does not exist, so GitHub
has nothing to return. A 404 is a normal, expected answer — not a crash — and
a program should check the status code before trusting the body, because an
error response usually contains a JSON `message` field instead of the
resource that was requested.

The difference matters in practice: the first two requests returned data that
can be parsed, while the third returned an error. Treating all three as
"success" would mean trying to read profile fields out of an error message.

## The `jq` filter explained

The raw GitHub response is more than 30 fields long and each URL in it is
repeated many times. The brief asked for only four facts, so the response was
filtered with:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' \
  API/github_profile.json
```

Reading it piece by piece:

- `jq '...'` runs `jq` on the JSON file and prints the result as new JSON.
- `{ ... }` builds a **new object** — only the keys listed inside are kept.
- `name:.name` creates an output key `name` and fills it with the value of
  the input field `.name`. The part before the colon is the label I chose;
  the part after it is the path in the original document.
- `.public_repos`, `.followers` and `.created_at` are paths to the other
  three fields, and each is renamed on the left (`repos`, `followers`,
  `joined`) so the output is short and readable.

So the filter does two things at once: it **selects** four fields out of the
whole response and it **renames** them. The output is still valid JSON, which
means it can be piped into another command, and `jq length` on the posts file
shows the other common use — asking a question about the data (how many items
are in this array) instead of printing it.

## Notes

- No API key, token or password is needed for either endpoint, and none is
  stored in this repository.
- The unauthenticated GitHub API allows a limited number of requests per hour.
  If that limit is reached, the response arrives with a `message` field
  explaining it, and the request should simply be retried later.
- The responses are saved exactly as returned so the data can be inspected
  again without making new requests.

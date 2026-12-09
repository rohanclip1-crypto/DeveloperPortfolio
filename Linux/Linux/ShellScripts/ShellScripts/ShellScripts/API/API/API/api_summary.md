# REST API Summary

## What is a REST API?
A REST API (Representational State Transfer Application Programming Interface) is a set of rules that allows software applications to communicate over the internet using standard HTTP methods like GET and POST. It treats data as resources accessible via specific URLs and exchanges information in lightweight JSON format.

## HTTP Status Codes Observed
* **200 OK:** Indicates that the request was successful and the server returned the requested data properly.
* **404 Not Found:** Indicates that the server could not find the requested resource or endpoint URL.

## jq Filter Explanation
The filter `'{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'` builds a clean custom JSON object from the raw GitHub API response:
* `name:.name` extracts the display name.
* `repos:.public_repos` extracts the total number of public repositories.
* `followers:.followers` extracts the follower count.
* `joined:.created_at` extracts the account creation timestamp.

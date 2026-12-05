# Q3 – Git and API Interaction

Endpoint: `https://jsonplaceholder.typicode.com/posts/1` (public test API).

Run from repository root:
```bash
python API/api_fetch.py
```
The script sends an HTTP GET request, checks the response, parses JSON, and writes formatted output to `response.json`. It uses Python's standard library; no pip installation is needed.

Git evidence:
```bash
git status
git add API/
git commit -m "Add Python API interaction"
git log --oneline -5
```

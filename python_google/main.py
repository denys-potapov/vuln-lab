"""Fetch a public Google Books volume search with google-api-python-client."""

from googleapiclient.discovery import build


def main() -> None:
    service = build("books", "v1", developerKey="YOUR_API_KEY")
    response = service.volumes().list(q="python", maxResults=3).execute()
    for item in response.get("items", []):
        print(item["volumeInfo"]["title"])


if __name__ == "__main__":
    main()

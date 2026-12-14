# Burp HTTP history browser (BHHB)

View HTTP history exported from Burp Suite Community Edition(CE).

➡️ **https://adityatelange.github.io/bhhb/**

## What problem does this solve?
- `Burp Suite Community Edition` has one BIG feature paywalled - Disk-based projects 💾.
- Because of which Community Edition users cannot save their `HTTP history` and Sitemap info, which are destroyed after the temporary session is closed 🗑️.
- Although this is a thing, users can export their Burp CE's HTTP history by *selecting the records* (Ctrl+A) and using **`Save items`** 💾 option in context menu of `Proxy->HTTP history` or `Target->Sitemap` or `Logger`.
- Using that Burp will export the HTTP history along with Requests and Responses into a *XML file*.
- **`BHHB`** can open these exported items, parse it and display them in a well-formatted manner. 📋
- This application is a [`PWA`](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps), which can be installed in any chromium based browser and could run offline, with all of the processing done on device itself ⚙️.
- Linked Forum thread - [How do I view items export from Burp's proxy's history?](https://forum.portswigger.net/thread/how-do-i-view-items-export-from-burp-s-proxy-s-history-0ae0f99e)

<kbd>[![](src/assets/bhhb.png)](https://raw.githubusercontent.com/adityatelange/bhhb/main/src/assets/bhhb.png)</kbd>

## Run with Docker

Build the Docker image from the repository root:

```sh
docker build -t bhhb .
```

Start the container and open [http://localhost:8080](http://localhost:8080):

```sh
docker run --rm -p 8080:80 bhhb
```

The container logs the access URL on startup. If you publish a different host
port, set `APP_URL` to match it (for example, `-p 9000:80 -e
APP_URL=http://localhost:9000`).

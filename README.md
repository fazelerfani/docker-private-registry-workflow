# Docker Private Registry Workflow Lab

This project demonstrates an enterprise workflow for managing internal container images using a private Docker registry. It simulates isolated enterprise environments where production or staging instances retrieve approved images strictly from private infrastructure.

## Scenario Architecture & Objectives
1. **Private Registry Setup:** Stand up an internal registry container (`registry:2`) exposed on port `5001`.
2. **Upstream Ingestion:** Pull public images (`memcached:latest`) from upstream Docker Hub.
3. **Internal Tagging & Distribution:** Re-tag and push the image into the local corporate registry.
4. **Local Cache Invalidation:** Purge local images to verify pulling integrity without local cache dependency.
5. **Deployment:** Consume and run containerized workloads directly from the private registry.

## Quickstart

Run the automated workflow:
```bash
chmod +x deploy.sh
./deploy.sh

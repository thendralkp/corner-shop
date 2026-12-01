# Learning log
- Day 1: Set up Ubuntu (WSL) with Java 21, Maven and Git. Built and ran the shop app, pushed it to GitHub.
- Day 2: Wrote my first GitHub Actions workflow (ci.yml) that builds and tests the app with Maven on every pull request.
- Day 3: Added a ruleset to protect main. A direct push to main was rejected, so changes now need a pull request and a passing build.
- Day 4: Broke a test on purpose to see CI fail. Learned git revert, why to revert by commit ID, how -m 1 works for merge commits, and how to close a PR and delete a branch.
- Day 5: Installed Docker in WSL, wrote my first Dockerfile, built the corner-shop image and ran the app in a container on port 8080.
- Day 6: Built and ran the app with Docker. Learned image vs container, port mapping, options before the image name, rm vs rmi, and .dockerignore. Next: multi-stage build.


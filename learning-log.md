# Learning log
- Day 1: Set up Ubuntu (WSL) with Java 21, Maven and Git. Built and ran the shop app, pushed it to GitHub.
- Day 2: Wrote my first GitHub Actions workflow (ci.yml) that builds and tests the app with Maven on every pull request.
- Day 3: Added a ruleset to protect main. A direct push to main was rejected, so changes now need a pull request and a passing build.
- Day 4: Broke a test on purpose to see CI fail. Learned git revert, why to revert by commit ID, how -m 1 works for merge commits, and how to close a PR and delete a branch.
- Day 5: Installed Docker in WSL, wrote my first Dockerfile, built the corner-shop image and ran the app in a container on port 8080.
- Day 6: Built and ran the app with Docker. Learned image vs container, port mapping, options before the image name, rm vs rmi, and .dockerignore. Next: multi-stage build.


- Day 7: Rewrote the Dockerfile as a multi-stage build (Maven build stage + JRE run stage); learned layer caching (copy pom.xml first) and how to choose base images; compared image sizes.
- Day 8: Added Docker build, a curl smoke test and failure logs to CI; fixed a flaky smoke test with --retry-all-errors; ran an incident drill tracing an image tag to its commit; used reset, reflog and cherry-pick.
- Day 9: Slimmed the image from 577MB to 382MB (Alpine 415MB, then distroless); learned the security vs debugging trade-off (no shell in distroless); added dev (Alpine) and prod (distroless) targets with prod as the default; cleaned up old images and containers.

## Day 10 – Registry push & rollback
- CI pushes image to GHCR on merge to main, tagged :<commit-sha> and :latest
- PRs build/test only, no push (if: github.ref == 'refs/heads/main')
- Verified: pulled :e151f97… (merge commit of PR #19) and ran it locally
- Learned: tag = merge commit SHA, not PR branch SHA; git fetch vs pull




hi after long time
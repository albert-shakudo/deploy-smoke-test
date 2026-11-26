# deploy-smoke-test

Minimal static site used to prove the full path:

1. code in git
2. Shakudo microservice clones that git repo
3. `run.sh` serves it on port 8787
4. the platform exposes it on a `*.shakudo.hyperplane.dev` host behind organisation SSO

`run.sh` is the deploy contract. Nothing here stores data or calls other services.

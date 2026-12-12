#!/bin/bash
# Refuses to continue if anything outside the allowlist is staged, or if private details appear.
cd "$(dirname "$0")"
allow="index.html 00-plan-map.html 01-python.html 02-git-github.html 03-rest-apis.html 04-sql.html 05-docker.html 06-django.html 07-django-relationships.html 08-drf-swagger.html 09-cloud.html 10-data-warehouses.html 11-final-project.html README.md .nojekyll .gitignore check-before-push.sh"
bad=0
for f in $(git diff --cached --name-only); do
  case " $allow " in *" $f "*) ;; *) echo "NOT ALLOWED: $f"; bad=1;; esac
done
if git diff --cached -z --name-only -- . ":!check-before-push.sh" | xargs -0 grep -l -i -E "rajbarasara8045|92655|morbi|snaggletooth|lichtboxx|techiessales|@gmail\.com" 2>/dev/null; then
  echo "PRIVATE TEXT FOUND in the files above"; bad=1
fi
[ $bad -eq 0 ] && echo "OK: $(git diff --cached --name-only | wc -l | tr -d ' ') files, allowlist and privacy check passed"
exit $bad

#!/usr/bin/env bash
# GymRat: hands this persona its throwaway production login, if the GYMRAT_LOGINS secret is set.
# GYMRAT_LOGINS is JSON: {"<persona>": "email:password", ...}. The file lands in results/<persona>/,
# which is encrypted before upload, so the login never appears in public logs or artifacts.
[ -n "${GYMRAT_LOGINS:-}" ] || exit 0
python3 -I -c 'import json,os,sys; v=json.loads(os.environ["GYMRAT_LOGINS"]).get(sys.argv[1]); v and open(sys.argv[2],"w").write(v+"\n")' \
  "$PERSONA" "results/$PERSONA/login.txt" || echo "GYMRAT_LOGINS is not valid JSON; no login handed over"

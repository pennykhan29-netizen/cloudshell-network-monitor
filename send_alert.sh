#!/bin/bash

SENDGRID_API_KEY="YOUR_SENDGRID_API_KEY"
TO_EMAIL="your@email.com"
FROM_EMAIL="verified@sender.com"

SUBJECT="$1"
BODY="$2"

curl -s --request POST \
  --url https://api.sendgrid.com/v3/mail/send \
  --header "Authorization: Bearer $SENDGRID_API_KEY" \
  --header 'Content-Type: application/json' \
  --data '{
    "personalizations": [{
      "to": [{"email": "'"$TO_EMAIL"'"}]
    }],
    "from": {"email": "'"$FROM_EMAIL"'"},
    "subject": "'"$SUBJECT"'",
    "content": [{
      "type": "text/plain",
      "value": "'"$BODY"'"
    }]
  }'

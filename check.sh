#!/bin/sh
# every link to a page must lead to a file
result=0
for page in *.html; do
  for link in $(grep -o 'href="[^":#]*"' "$page" | cut -d '"' -f 2); do
    if [ ! -e "$link" ]; then
      echo "$page: $link does not exist"
      result=1
    fi
  done
done
exit $result

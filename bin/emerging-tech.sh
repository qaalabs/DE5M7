#!/bin/bash

PROJECT="/mnt/ssd/projects/labs-ingwane/emerging-tech"
MARKDOWN="${PROJECT}/markdown"

# See if directory exists
directory="${MARKDOWN}"
if [[ ! -d ${directory} ]]; then
  echo "$0 ERROR: Directory not found - ${directory}"
  exit 1
fi

MKDOCS_DAY="/mnt/ssd/projects/qaalabs/DE5M7/docs/day2"

# See if directory exists
directory="${MKDOCS_DAY}"
if [[ ! -d ${directory} ]]; then
  echo "$0 ERROR: Directory not found - ${directory}"
  exit 2
fi

# Copy the markdown files of the notebooks
find ${MARKDOWN} -type f -name "*.md" | while read -r file; do
  echo "$file"
  cp $file ${MKDOCS_DAY}
done



#EOF

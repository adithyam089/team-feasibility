#!/bin/bash
set -e

#!/bin/bash
export PGPASSWORD="ofbiz"

find /root/project/dbdumps -iname '*.dump' -type f | sort | tail -1 | while read dumpfile; do
    echo "Dump file name: $dumpfile"
    psql -v ON_ERROR_STOP=1 --username "ofbiz" --dbname ofbiz -f "$dumpfile"
done


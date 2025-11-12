#!/bin/bash
set -e

# Ensure directory exists
mkdir -p centrifuge

# Download the database (note the quotes to preserve + signs exactly)
wget -nv -O "centrifuge/p_compressed.tar.gz" \
  "https://genome-idx.s3.amazonaws.com/centrifuge/p_compressed_2018_4_15.tar.gz"

# Extract into directory
tar -xzf "centrifuge/p_compressed.tar.gz" -C centrifuge

echo "Done. Database extracted to centrifuge/."

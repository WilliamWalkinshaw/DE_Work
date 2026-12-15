# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {}
# META }

# MARKDOWN ********************

# Notebook Structure:
# 1. Imports and Configuration
# 2. Extract & Land Data

# CELL ********************

#1. Imports & Configuration

#Imports
import requests
import json
import time
import os
from datetime import datetime, timezone
from pyspark.sql import functions as F

#Parameters
source_name = ""
source_url = ""
records_path = ""
target_schema = ""
target_table = ""
load_type = ""
watermark_column = ""
last_watermak = ""
page_size = ""
batch_id = ""

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#2. Extract & Land Data

#Get Variables
run_ts = datetime.now(timezone.utc)
batch_id = batch_id or run_ts.strftime("%Y%m%dT%H%M%SZ")
landing = f"Files/landing/{source_name}/{batch_id}"
os.makedirs(f"lakehouse/default/{landing}", exist_ok = True)

skip, total = 0, None
while total is None  or skip < total:
    params = {"limit": page_size, "Skip": skip}
    if load_type == "Incremental" and last_watermak:
        params["modififed_since"] = last_watermak

#Requests
r = requests.get(source_url, params=params, timeout = 30)
r.raise_for_status()
body = r.json()
total = body["total"]

with open(f"/lakehouse/default/{landing}/skip_{skip:06d}.json", "W") as f:
    json.dump(body, f)
skip += page_size

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#3. Load to Bronze

raw = spark.read.option("multiline", "true").json(f"{landing}")

df = (raw.select(F.explode(records_path).alias("r")).select("r.*")
         .withColumn("_ingested_at", F.lit(run_ts))
         .withColumn("_source_url", F.lit(source_url))
         .withColumn("_batch_id", F.lit(batch_id)))
    
(df.write.format("delta").mode("append")
   .option("mergeSchema", "true")
   .saveAsTable(f"{target_schema}.{target_table}"))

#Watermark
new_wm = last_watermak
if load_type == "Incremental" and watermark_column:
    new_wm = str(df.agg(F.max(watermark_column)).first()[0 or last_watermak)

from notebookutils import mssparkutils
mssparkutils.notebook.exit(json.dumps({
"batch_id": batch_id, "rows:" df.count(), "new_watermark": new_wm}))



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

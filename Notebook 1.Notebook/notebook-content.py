# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "ff0b70c9-f15d-45a2-bf0c-0c8216806148",
# META       "default_lakehouse_name": "DP700MyLH",
# META       "default_lakehouse_workspace_id": "5f4f269f-2437-4e95-99b8-d8d47460449a",
# META       "known_lakehouses": [
# META         {
# META           "id": "ff0b70c9-f15d-45a2-bf0c-0c8216806148"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Welcome to your new notebook
# Type here in the cell editor to add code!


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df = spark.sql("SELECT * FROM DP700MyLH.year_2022.green_tripdata_2022 LIMIT 1000")
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

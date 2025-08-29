# Databricks Starter Notebook

# COMMAND ----------
# MAGIC %python
from notebooks.utils.version_display import show_version_badge
show_version_badge()

# COMMAND ----------
# MAGIC %md
# MAGIC ## Welcome to Azure Databricks Learning
# MAGIC - Run the cell above to see the project version badge.
# MAGIC - Next, try creating a Spark DataFrame.

# COMMAND ----------
# MAGIC %python
from pyspark.sql import SparkSession
spark = SparkSession.builder.getOrCreate()
df = spark.createDataFrame([(1, 'alpha'), (2, 'beta')], ['id', 'label'])
display(df)

FROM python:3.11-slim

# Install dependencies including Git
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Install dbt and Snowflake adapter
RUN pip install --no-cache-dir dbt-core dbt-snowflake

# Set working directory to your dbt project
WORKDIR /usr/app/dbt

# Default command
CMD ["bash"]
FROM python:3.11-slim

# Dependências do sistema necessárias para psycopg2 e compilação
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    git \
    curl \
  && rm -rf /var/lib/apt/lists/*

# Instala dbt Core e adaptador Postgres (versões estáveis)
RUN pip install --no-cache-dir dbt-core==1.7.0 dbt-postgres==1.7.0

# pin protobuf to a version compatible with dbt 1.7.0
RUN pip install --no-cache-dir "protobuf==4.21.12"

WORKDIR /usr/app

# Mantém o container vivo para que possas entrar com bash
CMD ["tail", "-f", "/dev/null"]

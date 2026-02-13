#!/bin/bash

# Secrets Manager から各接続情報を個別取得
DB_HOST=$(aws secretsmanager get-secret-value --secret-id "/mydatabase/host" --query "SecretString" --output text)

DB_USER=$(aws secretsmanager get-secret-value --secret-id "/mydatabase/user" --query "SecretString" --output text)

DB_PASS=$(aws secretsmanager get-secret-value --secret-id "/mydatabase/password" --query "SecretString" --output text)

DB_NAME=$(aws secretsmanager get-secret-value --secret-id "/mydatabase/database" --query "SecretString" --output text)

# MySQLデータベース に接続
mysql -h $DB_HOST -u $DB_USER -p$DB_PASS $DB_NAME

# * 本来は1つのSecretにJSONで全情報をまとめて保存し、1回のAPI呼び出しで取得した方が、API呼び出し回数とコストの観点から望ましい

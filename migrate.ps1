$env:MYSQL_PWD = "Hadil@A06_()"

# Dump complet
mysqldump -u root --single-transaction universite_dev -r dump.sql

# Import en prod
cmd /c "mysql -u root universite_prod < dump.sql"

# Export CSV
mysql -u root -e "SELECT * INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ins_auto.csv' FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '\"' LINES TERMINATED BY '\n' FROM universite_dev.INSCRIPTION;"

Write-Host "Migration et export CSV termines."

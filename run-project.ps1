$env:JAVA_HOME="C:\Program Files\Java\jdk-17"
$env:Path="$env:JAVA_HOME\bin;$env:Path"

Write-Host "Using Java:"
java -version

Write-Host "`nUsing Maven:"
mvn -version

Write-Host "`nStarting Complaint Portal..."
mvn spring-boot:run
FROM mcr.microsoft.com/windows/servercore:ltsc2022

ENV ACCEPT_EULA=Y
ENV SA_PASSWORD=Admin@123

WORKDIR C:\\install
COPY SQL2019-SSEI-Expr.exe .

# Cài SQL Server engine + Tools
RUN powershell -Command "Start-Process .\SQL2019-SSEI-Expr.exe -ArgumentList '/Q /IACCEPTSQLSERVERLICENSETERMS /ACTION=Install /FEATURES=SQLEngine,Tools /INSTANCENAME=MSSQLSERVER /SAPWD=Admin@123' -Wait"

# Tạo thư mục backup
RUN powershell -Command "New-Item -Path 'C:\backup' -ItemType Directory -Force"

WORKDIR C:\\backup
COPY FashionShop.bak .
COPY restore.ps1 .

# Khi container start, chạy SQL Server và restore DB
CMD ["powershell", "-Command", "& 'C:\\Program Files\\Microsoft SQL Server\\MSSQL15.MSSQLSERVER\\MSSQL\\Binn\\sqlservr.exe' -s MSSQLSERVER; Start-Sleep -Seconds 30; & 'C:\\backup\\restore.ps1'; while ($true) { Start-Sleep -Seconds 3600 }"]

# =========================
# Stage 1: Build project
# =========================
FROM mcr.microsoft.com/dotnet/framework/sdk:4.8-windowsservercore-ltsc2022 AS build

SHELL ["powershell", "-Command", "$ErrorActionPreference = 'Stop';"]

WORKDIR C:/src

# Copy solution + project source
COPY Web_Fashion.sln ./
COPY Web_Fashion/ ./Web_Fashion/

# NuGet restore
ADD https://dist.nuget.org/win-x86-commandline/latest/nuget.exe C:/nuget.exe
RUN C:/nuget.exe restore Web_Fashion.sln

# Build project, output DLL + dependencies vào C:/out
RUN msbuild C:\src\Web_Fashion\Web_Fashion.csproj /p:Configuration=Release /p:OutDir=C:\out

# =========================
# Stage 2: Runtime IIS
# =========================
FROM mcr.microsoft.com/dotnet/framework/aspnet:4.8-windowsservercore-ltsc2022

WORKDIR C:/inetpub/wwwroot

# Copy toàn bộ website content (aspx, cshtml, css, js, images)
COPY Web_Fashion/ ./

# Copy DLL + dependencies từ stage build vào bin
COPY --from=build C:/out/ ./bin/

# Copy web.config (nếu msbuild không copy)
COPY Web_Fashion/Web.config ./Web.config

# Fix quyền cho IIS
RUN icacls "C:\inetpub\wwwroot" /grant "IIS_IUSRS:(OI)(CI)RX" /T

# Expose port 80
EXPOSE 80

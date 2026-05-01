# ── Stage 1: Build ────────────────────────────────────────────
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy project files first for layer caching
COPY ["src/TaigaArsenal.Domain/TaigaArsenal.Domain.csproj",   "src/TaigaArsenal.Domain/"]
COPY ["src/TaigaArsenal.Data/TaigaArsenal.Data.csproj",       "src/TaigaArsenal.Data/"]
COPY ["src/TaigaArsenal.Services/TaigaArsenal.Services.csproj","src/TaigaArsenal.Services/"]
COPY ["src/TaigaArsenal.Web/TaigaArsenal.Web.csproj",         "src/TaigaArsenal.Web/"]

RUN dotnet restore "src/TaigaArsenal.Web/TaigaArsenal.Web.csproj"

# Copy everything else and publish
COPY . .
WORKDIR "/src/src/TaigaArsenal.Web"
RUN dotnet publish "TaigaArsenal.Web.csproj" -c Release -o /app/publish

# ── Stage 2: Runtime ───────────────────────────────────────────
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

# Create uploads directory
RUN mkdir -p /app/wwwroot/uploads/licenses

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:80
ENV ASPNETCORE_ENVIRONMENT=Production

EXPOSE 80

ENTRYPOINT ["dotnet", "TaigaArsenal.Web.dll"]

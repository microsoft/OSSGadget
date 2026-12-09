FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY . .
# Depending on your environment, you may need to change or omit this COPY
# and the corresponding RestoreConfigFile property below.
COPY ../msft-nuget.config .
RUN dotnet publish src/oss-gadget-cli/oss-gadget-cli.csproj \
    -c Release -f net8.0 --self-contained false \
    -p:RestoreConfigFile=msft-nuget.config \
    -p:UseAppHost=false -o /app/publish

FROM mcr.microsoft.com/dotnet/runtime:8.0
COPY --from=build /app/publish /app
WORKDIR /root
ENTRYPOINT ["dotnet", "/app/ossgadget.dll"]
CMD ["--help"]

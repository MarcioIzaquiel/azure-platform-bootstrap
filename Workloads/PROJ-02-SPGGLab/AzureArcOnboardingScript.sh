
export subscriptionId="648516db-b4cc-4b09-8ee0-bde2c80ccd36";
export resourceGroup="rg-spgg-dev";
export tenantId="1f2a2423-d5f2-4a59-908f-c9189962f533";
export location="brazilsouth";
export authType="token";
export correlationId="8e6d0cae-da89-4f0f-a30c-d841bad46346";
export cloud="AzureCloud";


# Download the installation package
LINUX_INSTALL_SCRIPT="/tmp/install_linux_azcmagent.sh"
if [ -f "$LINUX_INSTALL_SCRIPT" ]; then rm -f "$LINUX_INSTALL_SCRIPT"; fi;
output=$(wget https://gbl.his.arc.azure.com/azcmagent-linux -O "$LINUX_INSTALL_SCRIPT" 2>&1);
if [ $? != 0 ]; then wget -qO- --method=PUT --body-data="{\"subscriptionId\":\"$subscriptionId\",\"resourceGroup\":\"$resourceGroup\",\"tenantId\":\"$tenantId\",\"location\":\"$location\",\"correlationId\":\"$correlationId\",\"authType\":\"$authType\",\"operation\":\"onboarding\",\"messageType\":\"DownloadScriptFailed\",\"message\":\"$output\"}" "https://gbl.his.arc.azure.com/log" &> /dev/null || true; fi;
echo "$output";

# Install the hybrid agent
bash "$LINUX_INSTALL_SCRIPT";
sleep 5;

# Run connect command
sudo azcmagent connect --resource-group "$resourceGroup" --tenant-id "$tenantId" --location "$location" --subscription-id "$subscriptionId" --cloud "$cloud" --tags 'Owner=Marcio,Environment=dev,Project=SPGG,ManagedBy=manual,Lifecycle=Temporary,CostCenter=learning,ArcSQLServerExtensionDeployment=Disabled' --enable-automatic-upgrade --correlation-id "$correlationId";

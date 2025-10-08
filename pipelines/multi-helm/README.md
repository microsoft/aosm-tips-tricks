# Sample NF onboarding steps for a NF to AOSM

This document oulines the tools and steps to onboard a NF to AOSM. is a companion for the NF installation demo using AOSM. The scope of the document will be to cover the end-end flow for a simple single helm chart CNF application. We will cover AOSM publisher resources, artifact upload & operator instantiation. The files in the package is for demonstration purposes, are real world application has many other complexities. 

## Prerequisites 

- Before an operator can initiate the NF, there are a set of prerequisites to be setup by NF publishers and tenant infrastructure ops teams. 

- Publishers need to provide all the NF artifacts which need to be setup the artifacts - NFDV, CGS, NSDV, NF templates, helm charts and images.  

- Tenant infrastructure ops team need to create a tenant K8s tenant cluster and install NF extension and custom location on Azure Operator Nexus instance. 

- Azure subscription with whitelisting to AODS and HybridNetwork

## Steps  

- Unpack package bicep and parameter files and prepare for the execution environments

- HybridNetwork RP (AOSM) registration and whitelisting 

    Ensure you can This is already completed on subscription - <subscripton_id>

- Setup necessary tools 

    Install Azure cli - https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-windows?tabs=azure-cli
    Install bicep extension for azure cli - run command az bicep install
    Install oras - https://oras.land/cli/
   

- Use operator command to install NF using the existing publisher resources. To install the NF service, run the below commands 

        az login 

        az account set --subscription <subscripton_id>

        az group create --location eastus --resource-group aosm-demo-nf-publisher

        az deployment group create --name aosmnfOperatorDeployment03014214601 --resource-group aosm-demo-nf-publisher --template-file .\aosm_publisher_part1.bicep --parameters .\aosm_publisher_part1.parameters.json

        Get the credentials to upload the artifacts 
        az 
        POST /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.HybridNetwork/publishers/{publisherName}/artifactStores/{artifactStoreName}/artifactManifests/{artifactManifestName}/listCredential

        Push chart
        helm registry login
        helm push nginx-0.1.0.tgz oci://aosmnfdemopublisheraosmnfdemoartifactstorec8ae0c98.azurecr.io

        docker tag nginx:1.23.3 aosmnfdemopublisheraosmnfdemoartifactstorec8ae0c98.azurecr.io/nginx:1.23.3
        
        Push image
        Upload the artifacts
        oras.exe 

        az deployment group create --name aosmnfOperatorDeployment03014222101 --resource-group aosm-demo-nf-publisher --template-file .\aosm_publisher_part2.bicep --parameters .\aosm_publisher_part2.parameters.json

        
        az deployment group create --name aosmnfOperatorDeployment03014214601 --resource-group aosm-demo-nf-operator --template-file .\aosm_operator.bicep --parameters .\aosm_operator.parameters.json 

Document how to annotate the deployParameters for the nfdvvalues


## HAKS Cluster login instructions 

To debug installation failures on the tenant k8s cluster, you can use the hybridaks proxy and run the following k8s commands.  

        az account set --subscription <subscripton_id>

        az hybridaks proxy --name demo-nf2-aosm -g aosm-demo-nf-operator 

once the proxy connection is up then you can launch a command prompt & run kubectl commands, assuming kubectl is installed on your client 

## How to change deployment target (tenant cluster) to point to new cluster before triggering operator bicep? 

Go to aosm_operator.parameters.json and update 
- siteName, 
- snsName, and 
- customlocationId to reflect the new target location. 

## Files 

The NF demo recording has a walk through for each of the following files: 

- aosm_operator.bicep – file that creates all the operator resources for the NF deployment.  

- aosm_operator.parameters.json – companion parameters file for the above operator bicep file 

- siteSpecificCGSchema.json – file to capture the schema for the site specific configurations for the NF. Typically the ipaddress and fqdn 

- siteSpecificCGV – file to input the values for the site specific configurations.  

- nfCGSchema.json – file to capture the schema for the non-default configuration that needs to be provided prior to the NF deployment.  

- siteSpecificCGV – file to input the values for the NF non-default configurations.  

- aosm_publisher_part1.bicep – file that creates all the AOSM publisher artifact stores, manifests and groups for the NF deployment.  

- aosm_ publisher_part1.parameters.json – companion parameters file for the above publisher bicep file 

- aosm_publisher_part2.bicep – primary file that creates all the AOSM publisher artifacts for the NF deployment. Specifically the NFDV, NSDV, CGS’s. NFDV references the helm values from the nfdvHelmValues file. 

- aosm_ publisher_part2.parameters.json – companion parameters file for the above publisher bicep file 

- nfdvHelmValues.json  - File to capture the helm values for each of the NF charts 

- nf_nf_template_artifact.json – file to capture NF deployment template, used by AOSM to deploy the NF.  

- nfDeployParameters.json – File to capture the deployment parameters for the NF Network Function deployment 

 
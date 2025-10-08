
param location string = resourceGroup().location
param ExistingPublisherName string
param ExistingPublisherResourceGroup string
param ExistingnfCGSchemaName string
param ExistingSiteSpecificCGSchemaName string
param ExistingNsdgName string
param ExistingNsdVersion string
param siteSpecificCGVName string
param nfCGVName string
param siteName string
param nfviName string
param customlocationId string
param snsName string

/*
  **********************************************
  Reference to AOSM existing publisher resources

  To reference existing publisher resources that isn't deployed in the current Bicep file, we have to declare the resources with the existing keyword. 
  You access the existing resource's properties through its symbolic name.
  refer to https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/existing-resource
  **********************************************
*/
resource publisher 'Microsoft.HybridNetwork/publishers@2022-09-01-preview' existing = {
  name: ExistingPublisherName
  scope: resourceGroup(ExistingPublisherResourceGroup)
}

resource nfCGSchema 'Microsoft.Hybridnetwork/publishers/configurationGroupSchemas@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingnfCGSchemaName
}

resource siteSpecificCGSchema 'Microsoft.Hybridnetwork/publishers/configurationGroupSchemas@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingSiteSpecificCGSchemaName
}

resource nsdg 'Microsoft.Hybridnetwork/publishers/networkservicedesigngroups@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingNsdgName
}

resource nsdv 'Microsoft.Hybridnetwork/publishers/networkservicedesigngroups/networkservicedesignversions@2022-09-01-preview' existing = {
  parent: nsdg
  name: ExistingNsdVersion
}

/********************************************
  Operator resources creation
    AOSM NF configuration group values
*/
resource nfCGV 'Microsoft.HybridNetwork/configurationGroupValues@2022-09-01-preview' = {
  name: nfCGVName
  location: location
  properties: {
    configurationGroupValueSchemaReference: {
      id: nfCGSchema.id
    }
    configurationValue: string(loadJsonContent('nsd/values/nfCGV.json'))
  }
}

/*
  AOSM site specific configuration group values
*/
resource siteSpecificCGV 'Microsoft.HybridNetwork/configurationGroupValues@2022-09-01-preview' = {
  name: siteSpecificCGVName
  location: location
  properties: {
    configurationGroupValueSchemaReference: {
      id: siteSpecificCGSchema.id
    }
    configurationValue: string(loadJsonContent('nsd/values/siteSpecificCGV.json'))
  }
}

/*
  AOSM site creation 
  The site resource contains details about the target custom locations.
*/
resource site 'Microsoft.HybridNetwork/sites@2022-09-01-preview' = {
  name: siteName
  location: location
  properties: {
    nfvis : [
      {
        name: nfviName
        nfviType: 'AzureArcKubernetes'
        customLocationReference: {
          id: customlocationId
        }
      }
    ]
  }
}

/*
  Site network service creation 
  The site network service resource is where the actual deployment of the NF happens.
*/
resource sns 'Microsoft.HybridNetwork/sitenetworkservices@2022-09-01-preview' = {
  name: snsName
  location: location
  properties: {
    siteReference: {
      id: site.id
    }
    networkServiceDesignVersionReference: {
      id: nsdv.id
    }
    desiredStateConfigurationGroupsValueReferences: {
      nfConfiguration: {
        id: nfCGV.id
      }
      SiteSpecificConfiguration: {
        id: siteSpecificCGV.id
      }
    }
  }
}

// This file creates the configuration group schemas, network function definition version, and network service design version resources
// using the pre-created publisher resources. The artifacts are expected to be uploaded prior to executing this script.

param location string = resourceGroup().location
param ExistingPublisherName string
param ExistingAcrArtifactStoreName string
param ExistingNfdGroupName string
param ExistingNsdgName string
param nfdVersion string
param nsdVersion string
param nfTemplateName string
param nfTemplateVersion string
param nfCGSchemaName string
param siteSpecificCGSchemaName string
param nfviFromSite string


/* nfdvHelmValues contains helm package values of all NF helm charts.
*/
var nfdvHelmValues = loadJsonContent('nf/schemas/nfdvHelmValues.json')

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
  scope: resourceGroup()
}

resource acrArtifactStore 'Microsoft.HybridNetwork/publishers/artifactStores@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingAcrArtifactStoreName
}

resource nfdg 'Microsoft.Hybridnetwork/publishers/networkfunctiondefinitiongroups@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingNfdGroupName
}

resource nsdg 'Microsoft.Hybridnetwork/publishers/networkservicedesigngroups@2022-09-01-preview' existing = {
  parent: publisher
  name: ExistingNsdgName
}

/********************************************
/* AOSM network function definition version creation
*/
resource nfdv 'Microsoft.Hybridnetwork/publishers/networkfunctiondefinitiongroups/networkfunctiondefinitionversions@2022-09-01-preview' = {
  parent: nfdg
  name: nfdVersion
  location: location
  properties: {
    description: 'Network function definition version.'
    versionState: 'Preview'
    deployParameters: string(loadJsonContent('nf/schemas/nfDeployParameters.json'))
    networkFunctionType: 'ContainerizedNetworkFunction'
    networkFunctionTemplate: {
      nfviType: 'AzureArcKubernetes'
      networkFunctionApplications: [
        {
          artifactType: 'HelmPackage'
          name: 'chart1'
          dependsOnProfile: null
          artifactProfile: {
            artifactStore: {
              id: acrArtifactStore.id
            }
            helmArtifactProfile: {
              helmPackageName: 'chart1'
              helmPackageVersionRange: '~0.1.0'
              registryValuesPaths: [
                'image.registry'
              ]
              imagePullSecretsValuesPaths: [
                'imagePullSecrets'
              ]
            }
          }
          deployParametersMappingRuleProfile: {
            applicationEnablement: 'Enabled'
            helmMappingRuleProfile: {
              releaseNamespace: 'nginx'
              releaseName: 'nginx'
              helmPackageVersion: '0.1.0'
              values: string(nfdvHelmValues['chart1Values'])
            }
          }
        }        
      ]
    }
  }
}

/* AOSM NF configuration group schema creation
*/
resource nfCGSchema 'Microsoft.Hybridnetwork/publishers/configurationGroupSchemas@2022-09-01-preview' = {
  parent: publisher
  name: nfCGSchemaName
  location: location
  properties: {
    schemaDefinition: string(loadJsonContent('nsd/schemas/nfCGSchema.json'))
  }
}

/* AOSM site specific configuration group schema creation
*/
resource siteSpecificCGSchema 'Microsoft.Hybridnetwork/publishers/configurationGroupSchemas@2022-09-01-preview' = {
  parent: publisher
  name: siteSpecificCGSchemaName
  location: location
  properties: {
    schemaDefinition: string(loadJsonContent('nsd/schemas/siteSpecificCGSchema.json'))
  }
}

/* AOSM network service design version sreation
*/
resource nsdv 'Microsoft.Hybridnetwork/publishers/networkservicedesigngroups/networkservicedesignversions@2022-09-01-preview' = {
  parent: nsdg
  name: nsdVersion
  location: location
  properties: {
    description: 'NF network service design version.'
    versionState: 'Preview'
    configurationgroupsSchemaReferences: {
      nfConfiguration: {
        id: nfCGSchema.id
      }
      SiteSpecificConfiguration: {
        id: siteSpecificCGSchema.id
      }
    }
    nfvisFromSite: {
      nfvi1: {
        type: 'AzureArcKubernetes'
        name: nfviFromSite
      }
    }
    resourceElementsTemplates: [
      {
        name: 'nf'
        type: 'NetworkFunctionDefinition'
        dependsOnProfile: {
          installDependsOn: []
        }
        configuration: {
          templateType: 'ArmTemplate'
          parameterValues: '{"SiteSpecificValues":"{configurationparameters(\'SiteSpecificConfiguration\').siteSpecificValues}","nfValues":"{configurationparameters(\'nfConfiguration\').nfValues}","nfviIdValue":"{nfvis(\'nfvi1\').customLocationReference.id}"}'
          artifactProfile: {
            artifactStoreReference: {
              id: acrArtifactStore.id
            }
            artifactName: nfTemplateName
            artifactVersion: nfTemplateVersion
          }
        }
      }
    ]
  }
}

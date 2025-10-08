
param location string = resourceGroup().location
param publisherName string
param acrArtifactStoreName string
param artifactManifestName string
param nfdGroupName string
param nsdGroupName string
param nfTemplateName string


/* AOSM publisher resource creation
*/
resource publisher 'Microsoft.HybridNetwork/publishers@2022-09-01-preview' = {
  name: publisherName
  location: location
  properties: {
    scope: 'Private'
  }
}

/* AOSM artifact store resource creation
*/
resource acrArtifactStore 'Microsoft.HybridNetwork/publishers/artifactStores@2022-09-01-preview' = {
  parent: publisher
  name: acrArtifactStoreName
  location: location
  properties: {
    storeType: 'AzureContainerRegistry'
  }
}

/* AOSM artifact manifest resource creation
 ToDo: to parameterize the artifactName and artifactVersion based on NF artifacts.
*/
resource acrArtifactManifest 'Microsoft.Hybridnetwork/publishers/artifactStores/artifactManifests@2022-09-01-preview' = {
  parent: acrArtifactStore
  name: artifactManifestName
  location: location
  properties: {
    artifacts: [
      {
        artifactName: nfTemplateName
        artifactType: 'OCIArtifact'
        artifactVersion: '1.0.0'
      }
      {
        artifactName: 'chart1'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image1'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart2'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image2'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart3'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image3'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart4'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image4'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart5'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image5'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart6'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image6'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart7'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image7'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart8'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image8'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart9'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image9'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart10'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image10'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart11'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image11'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart12'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image12'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart13'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image13'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart14'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image14'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart15'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image15'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart16'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image16'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart17'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image17'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart18'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image18'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart19'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image19'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
      {
        artifactName: 'chart20'
        artifactType: 'OCIArtifact'
        artifactVersion: '0.1.0'
      }
      {
        artifactName: 'image20'
        artifactType: 'OCIArtifact'
        artifactVersion: '1.23.3'
      }
    ]
  }
}

/* AOSM network function definition group creation
*/
resource nfdg 'Microsoft.Hybridnetwork/publishers/networkfunctiondefinitiongroups@2022-09-01-preview' = {
  parent: publisher
  name: nfdGroupName
  location: location
  properties: {
    description: 'NF network function definition group.'
  }
}

/* AOSM network service design group creation
*/
resource nsdg 'Microsoft.Hybridnetwork/publishers/networkservicedesigngroups@2022-09-01-preview' = {
  parent: publisher
  location: location
  name: nsdGroupName
  properties: {
    description: 'NF network service design group.'
  }
}

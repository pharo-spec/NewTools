"
I store metadata for this package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestNewToolsSpotter',
	#superclass : 'PackageManifest',
	#category : 'NewTools-Spotter-Manifest',
	#package : 'NewTools-Spotter',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestNewToolsSpotter class >> ruleReClassNotReferencedRuleV1FalsePositive [
	^ #(#(#(#RGPackageDefinition #(#'NewTools-Spotter')) #'2020-03-26T18:37:51.234976+01:00') )
]

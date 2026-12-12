"
I store metadata for this package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestNewToolsPulse',
	#superclass : 'PackageManifest',
	#category : 'NewTools-Pulse-Manifest',
	#package : 'NewTools-Pulse',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestNewToolsPulse class >> ruleReClassNotReferencedRuleV1FalsePositive [
	^ #(#(#(#RGPackageDefinition #(#'NewTools-Pulse')) #'2020-03-26T18:37:51.234976+01:00') )
]

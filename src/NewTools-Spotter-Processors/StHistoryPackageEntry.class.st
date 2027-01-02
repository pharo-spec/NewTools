"
I wrap a StPackageEntry entry name, then later use PackageOrganizer to look for the package (look for self >> content to see the implementation)
"
Class {
	#name : 'StHistoryPackageEntry',
	#superclass : 'StHistoryEntry',
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'accessing' }
StHistoryPackageEntry >> content [

	^ PackageOrganizer default packageNamed: contentString ifAbsent: [ nil ]
]

{ #category : 'accessing' }
StHistoryPackageEntry >> content: aPackage [

	contentString := aPackage name
]

{ #category : 'printing' }
StHistoryPackageEntry >> displayStringOn: aStream [

	aStream nextPutAll: contentString
]

{ #category : 'accessing' }
StHistoryPackageEntry >> iconName [

	^ #package
]

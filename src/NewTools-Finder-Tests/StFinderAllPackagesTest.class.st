"
I test that a search in all packages also finds the methods of a package created after all packages were selected, for example while a Finder is open.
"
Class {
	#name : 'StFinderAllPackagesTest',
	#superclass : 'StFinderTest',
	#instVars : [
		'newPackage'
	],
	#category : 'NewTools-Finder-Tests-Core',
	#package : 'NewTools-Finder-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
StFinderAllPackagesTest >> setUp [

	super setUp.
	presenterModel selectAllPackages.

	newPackage := self packageOrganizer ensurePackage: 'StFinderPackageCreatedLater'.
	StFinderMockB
		compile: 'extensionCreatedLater <pragmaCreatedLater>'
		classified: '*' , newPackage name
]

{ #category : 'running' }
StFinderAllPackagesTest >> tearDown [

	newPackage ifNotNil: [ newPackage removeFromSystem ].
	super tearDown
]

{ #category : 'tests' }
StFinderAllPackagesTest >> testClassSearchShowsMethodsOfNewPackage [

	| results |
	presenterModel currentSearch: StFinderClassSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'StFinderMockB'.

	results := presenter resultTree roots.
	self assert: results size equals: 1.
	self
		assertCollection: (results first children collect: #content)
		hasSameElements: #( #extensionCreatedLater )
]

{ #category : 'tests' }
StFinderAllPackagesTest >> testPragmaSearchFindsMethodsOfNewPackage [

	presenterModel currentSearch: StFinderPragmaSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'pragmaCreatedLater'.

	self assert: presenter resultTree roots size equals: 1
]

{ #category : 'tests' }
StFinderAllPackagesTest >> testSelectedPackagesIncludeNewPackage [

	self assert: (presenterModel selectedPackages includes: newPackage name)
]

{ #category : 'tests' }
StFinderAllPackagesTest >> testSelectorSearchFindsMethodsOfNewPackage [

	presenterModel currentSearch: StFinderSelectorSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'extensionCreatedLater'.

	self
		assertCollection: (presenter resultTree roots collect: #content)
		hasSameElements: #( #extensionCreatedLater )
]

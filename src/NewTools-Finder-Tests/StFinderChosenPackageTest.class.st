"
I test that a search in a chosen package finds only the methods of that package.

The chosen package, NewTools-Finder, extends CompiledMethod with one method, #selectorForFinder. The other methods of CompiledMethod, such as #isFromTrait, must not be found.
"
Class {
	#name : 'StFinderChosenPackageTest',
	#superclass : 'StFinderTest',
	#category : 'NewTools-Finder-Tests-Core',
	#package : 'NewTools-Finder-Tests',
	#tag : 'Core'
}

{ #category : 'running' }
StFinderChosenPackageTest >> finderPackagesForTests [

	^ #( 'NewTools-Finder' )
]

{ #category : 'tests' }
StFinderChosenPackageTest >> testClassSearchShowsOnlyMethodsOfChosenPackage [

	| results |
	presenterModel currentSearch: StFinderClassSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'CompiledMethod'.

	results := presenter resultTree roots.
	self assert: results size equals: 1.
	self
		assertCollection: (results first children collect: #content)
		hasSameElements: #( #selectorForFinder )
]

{ #category : 'tests' }
StFinderChosenPackageTest >> testPragmaSearchFindsOnlyMethodsOfChosenPackage [

	presenterModel currentSearch: StFinderPragmaSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'worldMenu'.
	self assert: presenter resultTree roots size equals: 1.

	"CompiledMethod>>#isFromTrait has this pragma"
	self doSearch: 'reflection:'.
	self assertEmpty: presenter resultTree roots
]

{ #category : 'tests' }
StFinderChosenPackageTest >> testSelectorSearchFindsOnlyMethodsOfChosenPackage [

	| results |
	presenterModel currentSearch: StFinderSelectorSearch new.
	self openInstance.
	self setExactAndCaseSensitive.
	self doSearch: 'selectorForFinder'.

	results := presenter resultTree roots.
	self assert: results size equals: 1.
	self
		assertCollection: (results first children collect: #content)
		hasSameElements: { CompiledMethod. StMethodFinderSend }.

	self doSearch: 'isFromTrait'.
	self assertEmpty: presenter resultTree roots
]

{ #category : 'tests' }
StFinderChosenPackageTest >> testSourceSearchFindsOnlyMethodsOfChosenPackage [

	presenterModel currentSearch: StFinderSourceSearch new.
	self openInstance.
	self doSearch: 'receiver''s selector for the Finder'.
	self
		assertCollection: (presenter resultTree roots collect: #content)
		hasSameElements: #( #selectorForFinder ).

	"The source of CompiledMethod>>#isFromTrait"
	self doSearch: 'hasProperty: #traitSource'.
	self assertEmpty: presenter resultTree roots
]

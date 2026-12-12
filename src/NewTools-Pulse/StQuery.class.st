"
I am the reification of a Pulse query.
I know how to parse the search string and returns the categories selected (#Classes, #Implementors, etc) and the look up string.
I also handle how to return the results to Pulse and how to update the searching morph when a category change.

I am updated from a `StPulseContext` (updateFromContext:), and I update the search bar with #updateSearchingMorph.

The processors talk with me to add results to the query, and later show them (#addResult: #informAllResultAmount:).

I am also configurable to filter classes, implementors or add another modified.
"
Class {
	#name : 'StQuery',
	#superclass : 'Object',
	#instVars : [
		'query',
		'processor',
		'modifiers',
		'context'
	],
	#category : 'NewTools-Pulse-Query',
	#package : 'NewTools-Pulse',
	#tag : 'Query'
}

{ #category : 'results' }
StQuery >> addResult: anEntry [

	context stream
		performSymbol: #addCandidate:in:
		withArguments: { anEntry. processor }
]

{ #category : 'accessing' }
StQuery >> categoriesSelected [

	^ modifiers copy
]

{ #category : 'testing' }
StQuery >> hasAnyCategory [

	^ self categoriesSelected isNotEmpty
]

{ #category : 'testing' }
StQuery >> hasCategoryMatching: aSymbol [

	^ self categoriesSelected anySatisfy: [ :each | each asLowercase beginsWith: aSymbol ]
]

{ #category : 'results' }
StQuery >> informAllResultAmount: anInteger [ 

	context stream
		performSymbol: #onAmountChanged:in:
		withArguments: { anInteger. processor }.
	
]

{ #category : 'initialization' }
StQuery >> initialize [

	super initialize.
	modifiers := OrderedCollection new.
	query:= ''.
]

{ #category : 'testing' }
StQuery >> isSearchEmpty [

	^ query isEmpty
]

{ #category : 'accessing' }
StQuery >> processor [

	^ processor
]

{ #category : 'accessing' }
StQuery >> processor: aProcessor [

	processor := aProcessor
]

{ #category : 'accessing' }
StQuery >> searchingText [
	
	^ query
]

{ #category : 'accessing' }
StQuery >> textInSearchBar [

	^ String streamContents: [ :stream | 
		modifiers do: [ :each | stream print:each; space ].
		stream nextPutAll: query ]
]

{ #category : 'configuring' }
StQuery >> toggleFilter: filterTag [

	(modifiers includes: filterTag) 
		ifTrue: [ modifiers remove: filterTag ]
		ifFalse: [ modifiers add: filterTag ]
]

{ #category : 'updating' }
StQuery >> updateFromContext: aSearchContext [
	| textParts texts |

	modifiers removeAll.
	texts := (aSearchContext search ifNil:[ '' ]) trimBoth.
	textParts := texts asString substrings: { Character space. Character tab }.
	query := ''.
	
	textParts do: [ :aPart | 
		((aPart beginsWith: '#') 
			and: [ ((texts copyWithout: Character space) includesSubstring: '>>#') not ])
			ifTrue: [ modifiers add: aPart allButFirst asSymbol ]
			ifFalse: [ query := (query, ' ', aPart) trimBoth ] ].

	context := aSearchContext
]

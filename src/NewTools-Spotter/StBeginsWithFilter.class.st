"
I implement a simple beginsWith: string filter.
"
Class {
	#name : 'StBeginsWithFilter',
	#superclass : 'StAbstractStringFilter',
	#category : 'NewTools-Spotter-Iterators',
	#package : 'NewTools-Spotter',
	#tag : 'Iterators'
}

{ #category : 'filtering' }
StBeginsWithFilter >> beginsWithFilter: aString [

	self filteringText: aString
]

{ #category : 'protected' }
StBeginsWithFilter >> criterium: aValue [

	^ aValue displayString beginsWith: filteringText caseSensitive: false
]

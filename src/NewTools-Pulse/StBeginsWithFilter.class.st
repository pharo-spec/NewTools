"
I implement a simple beginsWith: string filter.
"
Class {
	#name : 'StBeginsWithFilter',
	#superclass : 'StAbstractStringFilter',
	#category : 'NewTools-Pulse-Iterators',
	#package : 'NewTools-Pulse',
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

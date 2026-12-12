"
I implement a simple substring string filter using includesSubstring:.
"
Class {
	#name : 'StSubStringFilter',
	#superclass : 'StAbstractStringFilter',
	#category : 'NewTools-Pulse-Iterators',
	#package : 'NewTools-Pulse',
	#tag : 'Iterators'
}

{ #category : 'protected' }
StSubStringFilter >> criterium: aValue [

	^ aValue displayString includesSubstring: filteringText caseSensitive: false
]

{ #category : 'filtering' }
StSubStringFilter >> substringFilter: aString [
	
	self filteringText: aString
]

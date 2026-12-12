"
I implement a simple substring string filter using includesSubstring:.
"
Class {
	#name : 'StSubStringFilter',
	#superclass : 'StAbstractStringFilter',
	#category : 'NewTools-Spotter-Iterators',
	#package : 'NewTools-Spotter',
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

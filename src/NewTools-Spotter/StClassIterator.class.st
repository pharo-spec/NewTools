"
I implement an iteration over all the classes in the system.

"
Class {
	#name : 'StClassIterator',
	#superclass : 'StGenericGenerator',
	#category : 'NewTools-Spotter-Iterators',
	#package : 'NewTools-Spotter',
	#tag : 'Iterators'
}

{ #category : 'enumerating' }
StClassIterator >> elementsDo: aValuable [

	SystemNavigation default allBehaviorsDo: aValuable
]

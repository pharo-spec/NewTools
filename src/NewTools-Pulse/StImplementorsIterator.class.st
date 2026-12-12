"
I implement an iterator over all the implementors in the system
"
Class {
	#name : 'StImplementorsIterator',
	#superclass : 'StGenericGenerator',
	#category : 'NewTools-Pulse-Iterators',
	#package : 'NewTools-Pulse',
	#tag : 'Iterators'
}

{ #category : 'enumerating' }
StImplementorsIterator >> elementsDo: aValuable [

	SystemNavigation default
		allBehaviorsDo: [ :aClass | aClass methodsDo: aValuable ]
]

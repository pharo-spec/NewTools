"
I implement an iterator over all the packages in the system
"
Class {
	#name : 'StPackageIterator',
	#superclass : 'StGenericGenerator',
	#category : 'NewTools-Spotter-Iterators',
	#package : 'NewTools-Spotter',
	#tag : 'Iterators'
}

{ #category : 'enumerating' }
StPackageIterator >> elementsDo: aValuable [
	"Maybe we should check other environments than the global one?"

	self class packageOrganizer packagesDo: aValuable
]

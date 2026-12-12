"
I wrap a block and expose it as an iterator
"
Class {
	#name : 'StGeneratorBlockIterator',
	#superclass : 'StGenericGenerator',
	#instVars : [
		'block'
	],
	#category : 'NewTools-Spotter-Iterators',
	#package : 'NewTools-Spotter',
	#tag : 'Iterators'
}

{ #category : 'instance creation' }
StGeneratorBlockIterator class >> on: aBlock [

	^ self basicNew
		block: aBlock;
		initialize;
		yourself
]

{ #category : 'accessing' }
StGeneratorBlockIterator >> block [
	^ block
]

{ #category : 'accessing' }
StGeneratorBlockIterator >> block: anObject [
	block := anObject
]

{ #category : 'enumerating' }
StGeneratorBlockIterator >> elementsDo: aValuable [

	block value: aValuable
]

"
I am an abstract source that is used when the results collection already exists or this is really cheap to calculate.
"
Class {
	#name : 'StCollectionBasedSource',
	#superclass : 'StSpotterSource',
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'testing' }
StCollectionBasedSource class >> isAbstract [ 

	^ self = StCollectionBasedSource 
]

{ #category : 'filtering' }
StCollectionBasedSource >> collection [

	^ self subclassResponsibility 
]

{ #category : 'filtering' }
StCollectionBasedSource >> newEntryOn: anElement [

	^ self subclassResponsibility 
]

{ #category : 'spotter-api' }
StCollectionBasedSource >> resultSetFor: aQuery [
	"Copy the entries: collection can be weak."

	^ StSpotterResultSet
		  on: (self collection collect: [ :each | self newEntryOn: each ] as: OrderedCollection)
		  matching: aQuery searchingText
]

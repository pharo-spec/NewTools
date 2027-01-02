"
I am a source that shows all the entries in the spotter history.
"
Class {
	#name : 'StHistorySource',
	#superclass : 'StCollectionBasedSource',
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'default-settings' }
StHistorySource class >> defaultEnabled [

	^ true
]

{ #category : 'accessing' }
StHistorySource class >> order [

	^ 50
]

{ #category : 'accessing' }
StHistorySource class >> title [

	^ 'History'
]

{ #category : 'filtering' }
StHistorySource >> collection [

	^ StSpotter history reject: [ :each | each isNil ]
]

{ #category : 'filtering' }
StHistorySource >> newEntryOn: anElement [

	^ anElement
]

{ #category : 'configuration' }
StHistorySource >> showForEmptyQuery [

	^ true
]

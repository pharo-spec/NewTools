"
I implement the lookup of #Senders and the Meta + n binding.

"
Class {
	#name : 'StSendersSource',
	#superclass : 'StSpotterSource',
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'default-settings' }
StSendersSource class >> defaultEnabled [

	^ true
]

{ #category : 'accessing' }
StSendersSource class >> order [
	
	^ 130
]

{ #category : 'accessing' }
StSendersSource class >> title [
	
	^ 'Senders'
]

{ #category : 'testing' }
StSendersSource >> askingForSenders [

	^ query hasCategoryMatching: #s
]

{ #category : 'testing' }
StSendersSource >> categoriesIncludes: aCategory [

	^ aCategory asLowercase beginsWith: #s
]

{ #category : 'filtering' }
StSendersSource >> executeSearch [

	self askingForSenders ifFalse: [ ^ self ].
	^ super executeSearch
]

{ #category : 'key-bindings' }
StSendersSource >> installKeymappingsOn: aPresenter onExecution: aBlock [

	aPresenter addShortcutWith: [ :action |
		action
			shortcutKey: self keyBinding;
			action: [
				self toggleCategory: self sendersTag.
				aBlock cull: self ] ]
]

{ #category : 'spotter-api' }
StSendersSource >> isRelevantForQuery: aQuery [

	^ true
]

{ #category : 'key-bindings' }
StSendersSource >> keyBinding [

	^ $n meta
]

{ #category : 'filtering' }
StSendersSource >> newTextFilteringIterator [

	^ StSendersIterator new 
]

{ #category : 'key-bindings' }
StSendersSource >> sendersTag [
		
	^ #Senders
]

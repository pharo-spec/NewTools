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

{ #category : 'key-bindings' }
StSendersSource >> installKeymappingsOn: aPresenter onExecution: aBlock [

	aPresenter addShortcutWith: [ :action |
		action
			shortcutKey: self keyBinding;
			action: [ aBlock value: self sendersTag ] ]
]

{ #category : 'spotter-api' }
StSendersSource >> isRelevantForQuery: aQuery [
	"Senders are searched only when they are asked for."

	^ aQuery hasAnyCategory and: [ super isRelevantForQuery: aQuery ]
]

{ #category : 'key-bindings' }
StSendersSource >> keyBinding [

	^ $n meta
]

{ #category : 'spotter-api' }
StSendersSource >> resultSetFor: aQuery [

	^ StSpotterResultSet on: (aQuery searchingText asSymbol senders collect: [ :each | StMethodEntry on: each ])
]

{ #category : 'key-bindings' }
StSendersSource >> sendersTag [
		
	^ #Senders
]

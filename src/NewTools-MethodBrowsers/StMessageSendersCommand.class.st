"
Browse senders of selected method from a message browser list
"
Class {
	#name : 'StMessageSendersCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Commands',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Commands'
}

{ #category : 'default' }
StMessageSendersCommand class >> defaultDescription [

	^ 'Browse all methods sending messages with the selector of the current method'
]

{ #category : 'accessing' }
StMessageSendersCommand class >> defaultIconName [

	^ #search
]

{ #category : 'accessing' }
StMessageSendersCommand class >> defaultName [

	^ 'Senders'
]

{ #category : 'accessing' }
StMessageSendersCommand class >> defaultShortcut [

	^ $n actionModifier
]

{ #category : 'testing' }
StMessageSendersCommand >> canBeExecuted [

	^ context selectionIncludesClassComment not
]

{ #category : 'executing' }
StMessageSendersCommand >> execute [
	
	context doBrowseSenders
]

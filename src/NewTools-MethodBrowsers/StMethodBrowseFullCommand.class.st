"
Browse full method from a message browser list
"
Class {
	#name : 'StMethodBrowseFullCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Commands',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Commands'
}

{ #category : 'defaults' }
StMethodBrowseFullCommand class >> defaultDescription [

	^ 'Open full browser on selected method'
]

{ #category : 'accessing' }
StMethodBrowseFullCommand class >> defaultIconName [

	^ #smallSystemBrowser
]

{ #category : 'accessing' }
StMethodBrowseFullCommand class >> defaultName [

	^ 'Browse full'
]

{ #category : 'accessing' }
StMethodBrowseFullCommand class >> defaultShortcut [

	^ $b actionModifier
]

{ #category : 'executing' }
StMethodBrowseFullCommand >> execute [
	
	context doBrowseMethod
]

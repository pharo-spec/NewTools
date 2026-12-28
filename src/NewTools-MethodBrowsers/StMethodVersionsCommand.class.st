"
Browse method versions from a message browser list
"
Class {
	#name : 'StMethodVersionsCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Commands',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Commands'
}

{ #category : 'defaults' }
StMethodVersionsCommand class >> defaultDescription [

	^ 'Show all versions of the selected method'
]

{ #category : 'accessing' }
StMethodVersionsCommand class >> defaultIconName [

	^ #history
]

{ #category : 'accessing' }
StMethodVersionsCommand class >> defaultName [

	^ 'Versions'
]

{ #category : 'accessing' }
StMethodVersionsCommand class >> defaultShortcut [

	^ $v actionModifier
]

{ #category : 'testing' }
StMethodVersionsCommand >> canBeExecuted [

	^ context selectionIncludesClassComment not
]

{ #category : 'executing' }
StMethodVersionsCommand >> execute [
	
	context doBrowseVersions
]

"
Browse references to class containing method from a message browser list
"
Class {
	#name : 'StClassReferencesCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Commands',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Commands'
}

{ #category : 'defaults' }
StClassReferencesCommand class >> defaultDescription [

	^ 'Browse all references to the class of the selected method'
]

{ #category : 'defaults' }
StClassReferencesCommand class >> defaultName [

	^ 'Class References'
]

{ #category : 'accessing' }
StClassReferencesCommand class >> defaultShortcut [

	^ $n shift actionModifier
]

{ #category : 'executing' }
StClassReferencesCommand >> execute [
	
	context doBrowseUsers
]

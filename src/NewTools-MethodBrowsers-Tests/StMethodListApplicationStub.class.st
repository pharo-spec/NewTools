"
I am an application with my own tools, so that tests do not depend on the tools of the image. I remember the last message, and open no window for it.
"
Class {
	#name : 'StMethodListApplicationStub',
	#superclass : 'StPharoApplication',
	#instVars : [
		'tools',
		'informedMessage'
	],
	#category : 'NewTools-MethodBrowsers-Tests',
	#package : 'NewTools-MethodBrowsers-Tests'
}

{ #category : 'ui - dialogs' }
StMethodListApplicationStub >> inform: aString [

	informedMessage := aString
]

{ #category : 'accessing' }
StMethodListApplicationStub >> informedMessage [

	^ informedMessage
]

{ #category : 'tool management' }
StMethodListApplicationStub >> tools [

	^ tools ifNil: [ tools := ToolRegistry new ]
]

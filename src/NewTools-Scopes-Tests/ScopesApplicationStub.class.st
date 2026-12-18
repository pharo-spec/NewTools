"
I am an application with my own tools, so that tests do not depend on the tools registered in the image.
"
Class {
	#name : 'ScopesApplicationStub',
	#superclass : 'StPharoApplication',
	#instVars : [
		'tools'
	],
	#category : 'NewTools-Scopes-Tests',
	#package : 'NewTools-Scopes-Tests'
}

{ #category : 'tool management' }
ScopesApplicationStub >> tools [

	^ tools ifNil: [ tools := ToolRegistry new ]
]

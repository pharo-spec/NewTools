"
I keep the actions that I am asked to execute later in the process of the user interface, so that a test can check them and execute them itself.
"
Class {
	#name : 'StDeferringApplicationForTests',
	#superclass : 'StPharoApplication',
	#instVars : [
		'deferredActions'
	],
	#category : 'NewTools-Debugger-Tests-Utils',
	#package : 'NewTools-Debugger-Tests',
	#tag : 'Utils'
}

{ #category : 'ui' }
StDeferringApplicationForTests >> defer: aBlock [

	deferredActions add: aBlock
]

{ #category : 'ui' }
StDeferringApplicationForTests >> executeDeferredActions [

	deferredActions do: #value.
	deferredActions removeAll
]

{ #category : 'initialization' }
StDeferringApplicationForTests >> initialize [

	super initialize.
	deferredActions := OrderedCollection new
]

"
I am a tool #commitHistory that only remembers the method it has to browse.
"
Class {
	#name : 'StCommitHistoryToolStub',
	#superclass : 'Object',
	#instVars : [
		'browsedMethod'
	],
	#category : 'NewTools-MethodBrowsers-Tests',
	#package : 'NewTools-MethodBrowsers-Tests'
}

{ #category : 'opening' }
StCommitHistoryToolStub >> browseHistoryOf: aMethod application: anApplication [

	browsedMethod := aMethod
]

{ #category : 'accessing' }
StCommitHistoryToolStub >> browsedMethod [

	^ browsedMethod
]

Extension { #name : 'DebugSession' }

{ #category : '*NewTools-Debugger' }
DebugSession >> application [

	^ nil
]

{ #category : '*NewTools-Debugger' }
DebugSession >> application: anApplication [

]

{ #category : '*NewTools-Debugger' }
DebugSession >> deferDebuggerOpeningToBackend: aStDebugger [
	"The active process can be the one to debug, which is going to be suspended, so the process of the user interface must open the debugger."

	aStDebugger defer: [ aStDebugger openWithFullView ]
]

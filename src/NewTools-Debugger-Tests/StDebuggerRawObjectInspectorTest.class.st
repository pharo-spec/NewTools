Class {
	#name : 'StDebuggerRawObjectInspectorTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Debugger-Tests-Presenters',
	#package : 'NewTools-Debugger-Tests',
	#tag : 'Presenters'
}

{ #category : 'tests' }
StDebuggerRawObjectInspectorTest >> testSelectedObject [

	| context debuggerContext inspector |
	context := Context
		           sender: thisContext
		           receiver: Object new
		           method: Object >> #yourself
		           arguments: #(  ).
	debuggerContext := StDebuggerContext context: context.
	inspector := StDebuggerRawObjectInspector onObject: debuggerContext.
	self assert: inspector selectedObject identicalTo: context receiver
]

{ #category : 'tests' }
StDebuggerRawObjectInspectorTest >> testSelectedObjectReturnsHomeReceiverForCleanBlock [

	| block blockCtx dCtx insp |
	block := [ :a | a + 1 ].
	blockCtx := block asContextWithSender: thisContext.
	self assert: blockCtx receiver isNil.
	dCtx := StDebuggerContext new context: blockCtx.
	insp := StDebuggerRawObjectInspector on: (StDebuggerInspectorModel on: dCtx).
	self assert: insp selectedObject identicalTo: self
]

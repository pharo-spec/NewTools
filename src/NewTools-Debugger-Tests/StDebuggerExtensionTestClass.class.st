Class {
	#name : 'StDebuggerExtensionTestClass',
	#superclass : 'SpPresenter',
	#traits : 'TStDebuggerExtension',
	#classTraits : 'TStDebuggerExtension classTrait',
	#category : 'NewTools-Debugger-Tests-Model',
	#package : 'NewTools-Debugger-Tests',
	#tag : 'Model'
}

{ #category : 'layout' }
StDebuggerExtensionTestClass class >> defaultLayout [

	^ SpBoxLayout newVertical
]

{ #category : 'testing' }
StDebuggerExtensionTestClass class >> isOnlyForTests [

	^ true
]

{ #category : 'debugger extension' }
StDebuggerExtensionTestClass >> debuggerExtensionToolName [
	
	^ 'TStDebuggerExtensionTestClass'
]

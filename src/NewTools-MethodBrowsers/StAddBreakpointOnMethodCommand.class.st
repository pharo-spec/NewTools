"
I add a breakpoint to the selected method.
The breakpoint activates on method entry.
"
Class {
	#name : 'StAddBreakpointOnMethodCommand',
	#superclass : 'StCommand',
	#category : 'NewTools-MethodBrowsers-Base',
	#package : 'NewTools-MethodBrowsers',
	#tag : 'Base'
}

{ #category : 'defaults' }
StAddBreakpointOnMethodCommand class >> defaultDescription [

	^ 'Break on method entry'
]

{ #category : 'accessing' }
StAddBreakpointOnMethodCommand class >> defaultIconName [

	^ #smallDebug
]

{ #category : 'defaults' }
StAddBreakpointOnMethodCommand class >> defaultName [

	^ 'Breakpoint'
]

{ #category : 'testing' }
StAddBreakpointOnMethodCommand >> canBeExecuted [

	^ context selectedMethod isNotNil and: [ context selectionIncludesClassComment not ]
]

{ #category : 'executing' }
StAddBreakpointOnMethodCommand >> execute [

	DebugPointManager installNew: BreakDebugPoint on: context selectedMethod ast
]

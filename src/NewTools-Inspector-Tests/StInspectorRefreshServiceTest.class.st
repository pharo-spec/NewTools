Class {
	#name : 'StInspectorRefreshServiceTest',
	#superclass : 'TestCase',
	#instVars : [
		'service',
		'stepped'
	],
	#category : 'NewTools-Inspector-Tests',
	#package : 'NewTools-Inspector-Tests'
}

{ #category : 'running' }
StInspectorRefreshServiceTest >> setUp [

	super setUp.
	service := StInspectorRefreshService basicNew initialize.
	stepped := false
]

{ #category : 'stepping' }
StInspectorRefreshServiceTest >> step [

	service unregister: self.
	stepped := true
]

{ #category : 'tests' }
StInspectorRefreshServiceTest >> testStepServiceHandlesUnregisterDuringStep [

	service inspectors add: self.
	service stepService.
	self assert: stepped.
	self assert: service inspectors isEmpty.
	self deny: service isRunning
]

{ #category : 'tests' }
StInspectorRefreshServiceTest >> testUnregisterWhenNotRunningDoesNotFail [

	self shouldnt: [ service unregister: self ] raise: Error.
	self deny: service isRunning
]

"
I test that only the last request of `StSearchDelay` runs. Its use by the windows is covered by `StSpotterModelTest`.
"
Class {
	#name : 'StSearchDelayTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSearchDelayTest >> testCancelledRequestDoesNotRun [

	| delay count |
	count := 0.
	delay := StSearchDelay new.
	delay afterPauseDo: [ count := count + 1 ].

	delay cancel.

	(StSearchDelay duration * 2) wait.
	self assert: count equals: 0
]

{ #category : 'tests' }
StSearchDelayTest >> testOnlyTheLastRequestRuns [

	| delay ran |
	ran := OrderedCollection new.
	delay := StSearchDelay new.

	#( 'p' 'pr' 'pri' ) do: [ :each | delay afterPauseDo: [ ran add: each ] ].

	(StSearchDelay duration * 2) wait.
	self assert: ran asArray equals: #( 'pri' )
]

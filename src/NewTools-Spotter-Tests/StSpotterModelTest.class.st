Class {
	#name : 'StSpotterModelTest',
	#superclass : 'StSpotterBaseTest',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSpotterModelTest >> testAnnounceQueryEndedIsSentOnce [
	| model count |

	self skipOnPharoCITestingEnvironment.

	count := 0.
	(model := StSpotterModel new)
		whenQueryEndedDo: [ count := count + 1 ].

	[ 
		model processSearch: 'Object' on: StSpotter new.
	] fork.
	
	self waitUntilEnded: model.
	
	self assert: count equals: 1.
]

{ #category : 'tests' }
StSpotterModelTest >> testSpotterModelShouldWaitToPerformActualSearch [

	| model started semaphore |
	model := StSpotterModel new.
	started := false.
	semaphore := Semaphore new.

	[
		model whenQueryStartedDo: [
			started := true.
			semaphore signal ].

		model processSearch: 'Object' on: StSpotter new.

		self deny: started.
		self assert: (semaphore waitTimeoutMilliseconds: 100).
		self deny: started.

		self deny: (semaphore waitTimeoutSeconds: 5).
		self assert: started ]
		ensure: [ model stopProcessing ]
]

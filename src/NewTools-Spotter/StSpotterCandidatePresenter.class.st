"
A presenter to show a candidate (an option that can be choosen). 

"
Class {
	#name : 'StSpotterCandidatePresenter',
	#superclass : 'StSpotterBasePresenter',
	#instVars : [
		'iconPresenter',
		'labelPresenter',
		'model'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'actions' }
StSpotterCandidatePresenter >> activateOn: spotterPresenter [

	spotterPresenter activateCandidate: self model
]

{ #category : 'accessing' }
StSpotterCandidatePresenter >> entry [

	^ self model entry
]

{ #category : 'initialization' }
StSpotterCandidatePresenter >> initializePresenters [

	self layout: (SpBoxLayout newLeftToRight
		borderWidth: 2;
		spacing: 5;
		vAlignCenter;
		add: (iconPresenter := self newImage) expand: false;
		add: (labelPresenter := self newLabel);
		yourself).
		
	self addStyle: 'stSpotterLink'
]

{ #category : 'testing' }
StSpotterCandidatePresenter >> matchesText: aString [

	^ self model 
		ifNotNil: [ self model matchesText: aString ]
		ifNil: [ false ]
]

{ #category : 'accessing - model' }
StSpotterCandidatePresenter >> model [

	^ model
]

{ #category : 'accessing - model' }
StSpotterCandidatePresenter >> setModelBeforeInitialization: aCandidate [

	model := aCandidate
]

{ #category : 'initialization' }
StSpotterCandidatePresenter >> updatePresenter [

	self entry ifNil: [ ^ self ]. 
	
	iconPresenter image: (self entry iconOn: self application).
	labelPresenter label: self entry label
]

"
This is the loading widget that appears when a search is in process. It will only disappear when the full search has been completed
"
Class {
	#name : 'StSpotterLoadingPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'scales'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'class initialization' }
StSpotterLoadingPresenter class >> initialize [
	"StPulseLoadingPresenter is the former name of this class."

	self deprecatedAliases: #( #StPulseLoadingPresenter )
]

{ #category : 'layout' }
StSpotterLoadingPresenter >> defaultLayout [
	
	^ SpBoxLayout newLeftToRight
		vAlignCenter;
		yourself
]

{ #category : 'initialization' }
StSpotterLoadingPresenter >> iconAt: aNumber [ 

	scales ifNil: [
		scales := ((self iconNamed: #protocolPrivate) 
			"contentsOfArea: (4@4 corner: 12@12)") 
			asGrayScaleWithAlpha 
			scaledToSize: 12@12 ].
	
	^ scales
]

{ #category : 'initialization' }
StSpotterLoadingPresenter >> newStepImage: step [

	^ self newImage 
		image: (self iconAt: step + 1);
		yourself
]

{ #category : 'initialization' }
StSpotterLoadingPresenter >> reset [

	self layout removeAll
]

{ #category : 'updating' }
StSpotterLoadingPresenter >> updateStep [
	| step |

	step := self layout children size.
	step < 5 
		ifTrue: [ self layout add: (self newStepImage: step) expand: false ]
		ifFalse: [ self reset ]
]

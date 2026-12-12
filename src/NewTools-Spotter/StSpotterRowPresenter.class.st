"
Row presenter for StSpotter list presenter.
"
Class {
	#name : 'StSpotterRowPresenter',
	#superclass : 'SpEasyAbstractRowPresenter',
	#instVars : [
		'iconPresenter',
		'namePresenter',
		'contextPresenter'
	],
	#category : 'NewTools-Spotter-View',
	#package : 'NewTools-Spotter',
	#tag : 'View'
}

{ #category : 'class initialization' }
StSpotterRowPresenter class >> initialize [
	"StPulseRowPresenter is the former name of this class."

	self deprecatedAliases: #( #StPulseRowPresenter )
]

{ #category : 'layout' }
StSpotterRowPresenter >> defaultLayout [

	^ SpBoxLayout newLeftToRight
		spacing: 5;
		borderWidth: 2;
		add: iconPresenter expand: false;
		add: namePresenter;
		add: contextPresenter expand: false;
		yourself
]

{ #category : 'initialization' }
StSpotterRowPresenter >> initializePresenters [

"	self addStyle: 'stRow'.
	self addStyle: 'stSpotterRow'."
	
	iconPresenter := self newImage.
	namePresenter := self newLabel
		addStyle: 'stSpotterRowText';
		yourself.
	contextPresenter := self newLabel
		addStyle: 'dim';
		addStyle: 'tinyFont';
		yourself
	
]

{ #category : 'initialization' }
StSpotterRowPresenter >> updatePresenter [

	self model ifNil: [ ^ self ].
	
	iconPresenter image: (self model iconOn: self application).
	namePresenter label: self model label.
	contextPresenter label: self model categoryLabel
]

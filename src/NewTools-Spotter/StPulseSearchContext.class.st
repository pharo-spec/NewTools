"
I describe a page of Pulse: the placeholder of its search field, and the sources it searches. All my sources fill the single list of the page.

My `model` is the one of Spotter (`StSpotterModel`), with my sources only. It is created when the page is first searched, because it starts a process: `stopProcessing` must be sent when the window closes.
"
Class {
	#name : 'StPulseSearchContext',
	#superclass : 'Object',
	#instVars : [
		'browser',
		'model'
	],
	#category : 'NewTools-Spotter-Pulse',
	#package : 'NewTools-Spotter',
	#tag : 'Pulse'
}

{ #category : 'accessing' }
StPulseSearchContext class >> searchEditors [

	^ StPulseSearchWindowsContext new
]

{ #category : 'private' }
StPulseSearchContext class >> searchEnvironment [

	^ StPulseSearchEnvironmentContext new
]

{ #category : 'accessing' }
StPulseSearchContext class >> searchTools [

	^ StPulseSearchToolsContext new
]

{ #category : 'visiting' }
StPulseSearchContext >> accept: aVisitor [

	self subclassResponsibility
]

{ #category : 'accessing' }
StPulseSearchContext >> associatedSources [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
StPulseSearchContext >> browser [

	^ browser
]

{ #category : 'accessing' }
StPulseSearchContext >> browser: aDockBrowser [

	browser := aDockBrowser
]

{ #category : 'searching' }
StPulseSearchContext >> isCurrentSearch: aSearch [

	^ model isNotNil and: [ aSearch == model activeSearch ]
]

{ #category : 'searching' }
StPulseSearchContext >> model [

	^ model ifNil: [
		  model := StSpotterModel new
			           sources: self newSources;
			           yourself ]
]

{ #category : 'searching' }
StPulseSearchContext >> newSources [
	"All the sources of Pulse give pages of the same size."

	^ self associatedSources collect: [ :each |
		  each new
			  maxResults: StPulse pageSize;
			  yourself ]
]

{ #category : 'accessing' }
StPulseSearchContext >> searchPlaceholder [

	^ self subclassResponsibility
]

{ #category : 'searching' }
StPulseSearchContext >> stopProcessing [
	"The next search creates another model."

	model ifNil: [ ^ self ].
	model stopProcessing.
	model := nil
]

{ #category : 'searching' }
StPulseSearchContext >> stopSearch [

	model ifNotNil: [ model stopSearch ]
]

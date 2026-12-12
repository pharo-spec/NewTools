Class {
	#name : 'StSpotterSearchContext',
	#superclass : 'Object',
	#instVars : [
		'browser'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'class initialization' }
StSpotterSearchContext class >> initialize [
	"StPulseSearchContext is the former name of this class."

	self deprecatedAliases: #( #StPulseSearchContext )
]

{ #category : 'accessing' }
StSpotterSearchContext class >> searchEditors [

	^ StSpotterSearchWindowsContext new
]

{ #category : 'private' }
StSpotterSearchContext class >> searchEnvironment [

	^ StSpotterSearchEnvironmentContext new
]

{ #category : 'accessing' }
StSpotterSearchContext class >> searchTools [

	^ StSpotterSearchToolsContext new
]

{ #category : 'visiting' }
StSpotterSearchContext >> accept: aVisitor [

	self subclassResponsibility
]

{ #category : 'accessing' }
StSpotterSearchContext >> associatedProcessors [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
StSpotterSearchContext >> browser [

	^ browser
]

{ #category : 'accessing' }
StSpotterSearchContext >> browser: aDockBrowser [

	browser := aDockBrowser
]

{ #category : 'accessing' }
StSpotterSearchContext >> searchPlaceholder [

	^ self subclassResponsibility
]

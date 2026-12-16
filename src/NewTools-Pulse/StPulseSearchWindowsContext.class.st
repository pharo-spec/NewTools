Class {
	#name : 'StPulseSearchWindowsContext',
	#superclass : 'StPulseSearchContext',
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'accessing' }
StPulseSearchWindowsContext >> associatedSources [

	^ { StWindowsSource }
]

{ #category : 'accessing' }
StPulseSearchWindowsContext >> searchPlaceholder [

	^ 'Search for open windows...'
]

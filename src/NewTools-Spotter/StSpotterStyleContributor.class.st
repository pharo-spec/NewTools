"
A style contributor with welcome browser specifics
"
Class {
	#name : 'StSpotterStyleContributor',
	#superclass : 'StPharoStyleContributor',
	#category : 'NewTools-Spotter-Style',
	#package : 'NewTools-Spotter',
	#tag : 'Style'
}

{ #category : 'class initialization' }
StSpotterStyleContributor class >> initialize [
	"StPulseStyleContributor is the former name of this class."

	self deprecatedAliases: #( #StPulseStyleContributor )
]

{ #category : 'styles' }
StSpotterStyleContributor >> styleSheetContribution [

	^ SpStyleVariableSTONReader fromString: '
.application [
	.stSpotter [ 
		Container { #borderWidth: 5, #borderColor: EnvironmentColor(#background) },
		Draw { #backgroundColor: EnvironmentColor(#background) } ],
	.stSpotterSearch [
		Draw { #backgroundColor: EnvironmentColor(#lightBackground) },
		Font { #size: 12 },
		Geometry { #minHeight: 35, #vResizing: false },
		Text { #drawKeyboardFocus: false } ],
	.stSpotterList [
		Container { #intercellSpacing: 1, #rowHeight: 26  },
		Draw { #color: #transparent },
		Geometry { #hResizing: false } ],
	.stSpotterPreview [ 
		Draw { #color: #transparent } ],
	.stSpotterLabel [ 
		Geometry { #height: 25},
		Font { #size: 11, #name: EnvironmentFont(#default) } ],
	.stSpotterRow [  
		Container { #borderWidth: 0 } ],	
	.stSpotterRowText [ ],
	.stSpotterButton [ 
		Draw { #backgroundColor: EnvironmentColor(#background), #color: EnvironmentColor(#background) },
		Container { #borderWidth: 0 } ],
	.stSpotterHelp [  
		Geometry { #height: 308, #width: 380 },
		Draw { #backgroundColor: EnvironmentColor(#background), #color: EnvironmentColor(#background) } ],
	.stSpotterInvisibleLabel [ 
		Geometry { #width: 150 } ],
	.stSpotterToolbar [ 
		Geometry { #height: 50, #width: 50 } ],
	.stSpotterSpinner [ 
		Geometry { #height: 40, #width: 150 } ],
	.stSpotterPaginator [ 
		Geometry { #height: 22 } ],
	.stSpotterPaginatorLayout [ 
		Geometry { #height: 40 },
		Container { #borderWidth: 3 } ]
]'
]

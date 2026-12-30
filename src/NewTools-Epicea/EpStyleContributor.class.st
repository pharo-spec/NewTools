"
I add to the stylesheet of the Pharo application the styles of the Epicea browsers.
"
Class {
	#name : 'EpStyleContributor',
	#superclass : 'StPharoStyleContributor',
	#category : 'NewTools-Epicea-UI-Log',
	#package : 'NewTools-Epicea',
	#tag : 'UI-Log'
}

{ #category : 'styles' }
EpStyleContributor >> styleSheetContribution [

	^ SpStyleVariableSTONReader fromString: '.application [
	.epiceaComment [ Draw { #backgroundColor: Color { #red: 0.5, #green: 0.5, #blue: 0.5, #alpha: 0.4 } } ]
]'
]

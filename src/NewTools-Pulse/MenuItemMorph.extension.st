Extension { #name : 'MenuItemMorph' }

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> spotterPreview: aBuilder [

	^ self balloonText spotterPreview: aBuilder
]

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> stActDefault [
	self doButtonAction
]

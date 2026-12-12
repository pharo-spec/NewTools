Extension { #name : 'MenuItemMorph' }

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> pulsePreview: aBuilder [

	^ self balloonText pulsePreview: aBuilder
]

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> stActDefault [
	self doButtonAction
]

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> withAllLeafItemsDo: aBlockClosure [

	self subMenu ifNil: [ ^ aBlockClosure cull: self ].
	self subMenu items do: [ :anItem | anItem withAllLeafItemsDo: aBlockClosure ]
]

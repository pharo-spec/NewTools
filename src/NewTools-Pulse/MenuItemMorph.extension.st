Extension { #name : 'MenuItemMorph' }

{ #category : '*NewTools-Pulse' }
MenuItemMorph >> spotterPreview: aBuilder [

	^ self balloonText spotterPreview: aBuilder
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

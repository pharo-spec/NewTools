Extension { #name : 'MenuItemMorph' }

{ #category : '*NewTools-Spotter' }
MenuItemMorph >> spotterPreview: aBuilder [

	^ self balloonText spotterPreview: aBuilder
]

{ #category : '*NewTools-Spotter' }
MenuItemMorph >> stActDefault [
	self doButtonAction
]

{ #category : '*NewTools-Spotter' }
MenuItemMorph >> withAllLeafItemsDo: aBlockClosure [

	self subMenu ifNil: [ ^ aBlockClosure cull: self ].
	self subMenu items do: [ :anItem | anItem withAllLeafItemsDo: aBlockClosure ]
]

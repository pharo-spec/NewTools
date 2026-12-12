Extension { #name : 'MenuMorph' }

{ #category : '*NewTools-Spotter' }
MenuMorph >> withAllLeafItemsDo: aBlockClosure [ 
	
	self items do: [:anItem | anItem withAllLeafItemsDo: aBlockClosure]
]

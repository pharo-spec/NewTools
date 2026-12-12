Extension { #name : 'MenuMorph' }

{ #category : '*NewTools-Pulse' }
MenuMorph >> withAllLeafItemsDo: aBlockClosure [ 
	
	self items do: [:anItem | anItem withAllLeafItemsDo: aBlockClosure]
]

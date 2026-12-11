Extension { #name : 'Morph' }

{ #category : '*NewTools-Pulse' }
Morph >> spotterPreview: aBuilder [

	^ aBuilder newImage 
		image: (self asFormOfSize: 300@300);
		yourself
]

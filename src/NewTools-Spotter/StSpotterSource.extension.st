Extension { #name : 'StSpotterSource' }

{ #category : '*NewTools-Spotter' }
StSpotterSource >> headerCategoryFor: aCandidate on: aSpotterPresenter [

	^ aSpotterPresenter headerCategoryFor: aCandidate
]

{ #category : '*NewTools-Spotter' }
StSpotterSource >> labelForClasses [

	^ '#Classes'
]

{ #category : '*NewTools-Spotter' }
StSpotterSource >> labelForImplementors [

	^ '#Implementors'
]

{ #category : '*NewTools-Spotter' }
StSpotterSource >> labelForPackages [

	^ '#Packages'
]

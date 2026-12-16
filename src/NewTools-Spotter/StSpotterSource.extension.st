Extension { #name : 'StSpotterSource' }

{ #category : '*NewTools-Spotter' }
StSpotterSource >> headerCategoryFor: aLink on: aSpotterPresenter [

	^ aSpotterPresenter headerCategoryFor: aLink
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

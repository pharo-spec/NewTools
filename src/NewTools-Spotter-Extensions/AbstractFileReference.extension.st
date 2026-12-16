Extension { #name : 'AbstractFileReference' }

{ #category : '*NewTools-Spotter-Extensions' }
AbstractFileReference >> isZipFile [

	^ self isFile and: [ #('zip' 'jar' 'ear' 'war') includes: self extension ]
]

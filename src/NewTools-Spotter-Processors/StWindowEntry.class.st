"
I wrap a Window, to modify its behavior if required for the spotter
"
Class {
	#name : 'StWindowEntry',
	#superclass : 'StEntry',
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'accessing' }
StWindowEntry >> categoryLabel [

	^ 'window'
]

{ #category : 'printing' }
StWindowEntry >> displayStringOn: aStream [

	aStream nextPutAll: ('{1} [{2}]' format: { content label. content className })
]

{ #category : 'evaluating' }
StWindowEntry >> doEvaluate [

	content stActDefault
]

{ #category : 'accessing' }
StWindowEntry >> iconName [
	
	^ content systemIconName
]

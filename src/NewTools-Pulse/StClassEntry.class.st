"
I wrap a Class or Trait entry, to modify its behavior if required for the class
"
Class {
	#name : 'StClassEntry',
	#superclass : 'StEntry',
	#category : 'NewTools-Pulse-Entries',
	#package : 'NewTools-Pulse',
	#tag : 'Entries'
}

{ #category : 'spotter-extensions' }
StClassEntry class >> prepareUnifiedHeaderDescriptionFor: aHeaderPresenter [

	^ aHeaderPresenter prepareAsClasses
]

{ #category : 'accessing' }
StClassEntry >> accept: aVisitor [

	aVisitor visitClassEntry: self
]

{ #category : 'converting' }
StClassEntry >> asHistoryEntry [ 

	^ StHistoryClassEntry new: self
]

{ #category : 'accessing' }
StClassEntry >> categoryLabel [

	^ 'class'
]

{ #category : 'printing' }
StClassEntry >> displayStringOn: aStream [

	aStream nextPutAll: content name
]

{ #category : 'evaluating' }
StClassEntry >> doEvaluate [

	content browse
]

{ #category : 'accessing' }
StClassEntry >> iconName [

	^ content systemIconName
]

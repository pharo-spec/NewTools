"
I wrap a Class or Trait entry, to modify its behavior if required for the class
"
Class {
	#name : 'StClassEntry',
	#superclass : 'StEntry',
	#category : 'NewTools-Spotter-Entries',
	#package : 'NewTools-Spotter',
	#tag : 'Entries'
}

{ #category : 'spotter-extensions' }
StClassEntry class >> prepareUnifiedHeaderDescriptionFor: aHeaderPresenter [

	^ aHeaderPresenter prepareAsClasses
]

{ #category : 'accessing' }
StClassEntry >> accept: aSpotter [

	aSpotter visitClassEntry: self
]

{ #category : 'converting' }
StClassEntry >> asHistoryEntry [

	^ StHistoryClassEntry on: content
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

{ #category : 'filtering' }
StClassEntry >> filterTerms [

	^ super filterTerms copyWith: content package name
]

{ #category : 'spotter-extensions' }
StClassEntry >> headerCategoryForUnifiedSource: aCandidate on: aSpotterPresenter [

	^ aSpotterPresenter headerCategoryUnifiedFor: aCandidate
]

{ #category : 'accessing' }
StClassEntry >> iconName [

	^ content systemIconName
]

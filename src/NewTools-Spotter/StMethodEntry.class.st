"
I wrap a CompiledMethod, to modify its behavior if required for the class
"
Class {
	#name : 'StMethodEntry',
	#superclass : 'StEntry',
	#category : 'NewTools-Spotter-Entries',
	#package : 'NewTools-Spotter',
	#tag : 'Entries'
}

{ #category : 'spotter-extensions' }
StMethodEntry class >> prepareUnifiedHeaderDescriptionFor: aHeaderPresenter [

	^ aHeaderPresenter prepareAsImplementors
]

{ #category : 'accessing' }
StMethodEntry >> accept: aSpotter [

	aSpotter visitMethodEntry: self
]

{ #category : 'converting' }
StMethodEntry >> asHistoryEntry [

	^ StHistoryMethodEntry on: content
]

{ #category : 'accessing' }
StMethodEntry >> categoryLabel [

	^ 'method'
]

{ #category : 'printing' }
StMethodEntry >> displayStringOn: aStream [

	aStream nextPutAll: content selector asString
]

{ #category : 'evaluating' }
StMethodEntry >> doEvaluate [

	content browse
]

{ #category : 'filtering' }
StMethodEntry >> filterTerms [
	"My label already has my class and my selector."

	^ super filterTerms copyWith: content package name
]

{ #category : 'spotter-extensions' }
StMethodEntry >> headerCategoryForUnifiedSource: aCandidate on: aSpotterPresenter [

	^ aSpotterPresenter headerCategoryUnifiedFor: aCandidate
]

{ #category : 'accessing' }
StMethodEntry >> iconName [

	^ content systemIconName
]

{ #category : 'accessing' }
StMethodEntry >> label [

	^ content printString
]

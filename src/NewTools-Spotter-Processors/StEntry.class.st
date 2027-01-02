"
I wrap the return elements from the spotter source. 
As the source returns different elements I add the behaviour required to show the element. 

Also, I redirect the messages that should be answer by my content

The filter of Pulse asks me `matchesFilter:`: I match when each word of the filter is in one of my `filterTerms`, whatever the case. They are my label, my kind and my package (`packageName`, nil when I have none). Pulse shows my package on the right of my row (`contextLabel`), as [Kernel].
"
Class {
	#name : 'StEntry',
	#superclass : 'Object',
	#instVars : [
		'content'
	],
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'testing' }
StEntry class >> isAbstract [ 

	^ self == StEntry
]

{ #category : 'wrapping' }
StEntry class >> on: aValue [
	
	^ self new
		content: aValue;
		yourself
]

{ #category : 'spotter-extensions' }
StEntry class >> prepareUnifiedHeaderDescriptionFor: aHeaderPresenter [
	"do nothing"
]

{ #category : 'comparing' }
StEntry >> = anEntry [

	^ self species = anEntry species
		and: [ anEntry content = self content ]
]

{ #category : 'accessing' }
StEntry >> accept: aSpotter [

	aSpotter visitWindowEntry: self
]

{ #category : 'converting' }
StEntry >> asHistoryEntry [

	^ nil
]

{ #category : 'accessing' }
StEntry >> categoryLabel [

	^ self subclassResponsibility
]

{ #category : 'accessing' }
StEntry >> content [

	^ content
]

{ #category : 'accessing' }
StEntry >> content: anObject [

	content := anObject
]

{ #category : 'accessing' }
StEntry >> contentString [

	^ content displayString
]

{ #category : 'accessing' }
StEntry >> contextLabel [
	"What Pulse shows on the right of my row: my package, between brackets."

	^ self packageName ifNil: [ '' ] ifNotNil: [ :name | '[{1}]' format: { name } ]
]

{ #category : 'evaluating' }
StEntry >> doEvaluate [ 

	self subclassResponsibility 
]

{ #category : 'evaluating' }
StEntry >> evaluateFor: aSpotter [ 

	self doEvaluate
]

{ #category : 'filtering' }
StEntry >> filterTerms [
	"The texts that the filter of Pulse looks in: what my row shows, my kind and my package."

	^ {
		  self label.
		  self categoryLabel.
		  self packageName } reject: [ :each | each isNil ]
]

{ #category : 'comparing' }
StEntry >> hash [

	^ self content hash
]

{ #category : 'spotter-extensions' }
StEntry >> headerCategoryForUnifiedSource: aCandidate on: aSpotterPresenter [

	^ aSpotterPresenter headerCategoryFor: aCandidate
]

{ #category : 'accessing' }
StEntry >> iconName [
	
	^ self subclassResponsibility
]

{ #category : 'accessing' }
StEntry >> iconOn: anIconProvider [

	^ anIconProvider iconNamed: self iconName
]

{ #category : 'accessing' }
StEntry >> label [

	^ self displayString
]

{ #category : 'filtering' }
StEntry >> matchesFilter: aString [
	"Answer whether each word of aString is in one of my terms, whatever the case."

	| terms |
	terms := self filterTerms.
	^ aString substrings allSatisfy: [ :word | terms anySatisfy: [ :each | each includesSubstring: word caseSensitive: false ] ]
]

{ #category : 'testing' }
StEntry >> matchesText: aString [

	^ self displayString = aString
]

{ #category : 'accessing' }
StEntry >> packageName [
	"The name of the package I belong to, or nil when I belong to none."

	^ nil
]

{ #category : 'printing' }
StEntry >> printOn: aStream [

	super printOn: aStream.	
	aStream
		<< '( ';
		print: self content;
		<< ' )'
]

{ #category : 'accessing' }
StEntry >> spotterPreview [

	^ (self content spotterPreview: SpPresenterBuilder new)
		addStyle: 'stSpotterPreview';
		yourself
]

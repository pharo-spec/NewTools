"
Maintains a list of candidates (results of a `StSpotterSearch`).
"
Class {
	#name : 'StSpotterCandidatesList',
	#superclass : 'Object',
	#instVars : [
		'categories',
		'candidates',
		'announcer',
		'count',
		'sourceLinksMap'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'adding/removing' }
StSpotterCandidatesList >> addCandidate: anObjectOrLink in: aSource [
	"before adding candidates we need to define all categories, because their order is important"
	| sourceLink candidateLink |
	
	sourceLink := self getSourceLink: aSource.
	candidateLink := anObjectOrLink asStSpotterCandidateLink sourceLink: sourceLink.
	
	"if head is nil, it means there are no candidates yet"
	candidateLink := sourceLink isEmpty
		ifTrue: [ self privateAddCandidate: candidateLink inEmpty: sourceLink ]
		ifFalse: [ self privateAddCandidate: candidateLink inNotEmpty: sourceLink ].
		
	count := count + 1.
	candidateLink weight: count.
		
	self notifyCandidateAdded: candidateLink in: aSource.
	
	^ candidateLink
]

{ #category : 'adding/removing' }
StSpotterCandidatesList >> addSource: aSource [

	| sourceLink |
	sourceLink := aSource asStSpotterSourceLink.
	self sourceLinksMap add: aSource -> sourceLink.
	self sources addLast: sourceLink.
	^ sourceLink
]

{ #category : 'accessing' }
StSpotterCandidatesList >> announcer [
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : 'accessing' }
StSpotterCandidatesList >> candidates [

	^ candidates ifNil: [ candidates := DoubleLinkedList new ]
]

{ #category : 'accessing' }
StSpotterCandidatesList >> getSourceLink: aSource [

	^ self sourceLinksMap at: aSource ifAbsentPut: [ self addSource: aSource ]
]

{ #category : 'candidates' }
StSpotterCandidatesList >> head [

	^ self candidates head
]

{ #category : 'initialization' }
StSpotterCandidatesList >> initialize [

	super initialize.
	count := 0
]

{ #category : 'testing' }
StSpotterCandidatesList >> isEmpty [
	"Return true if there are no candidates in the list, false otherwise"
	^ self candidates isEmpty
]

{ #category : 'testing' }
StSpotterCandidatesList >> isNotEmpty [
	"Return true if there is at least one candidate in the list, false otherwise"

	^ self candidates isNotEmpty
]

{ #category : 'notifying' }
StSpotterCandidatesList >> notifyCandidateAdded: aCandidateLink in: aSource [

	self announcer announce: (StSpotterCandidateAdded new 
		candidateLink: aCandidateLink; 
		category: aSource; 
		yourself).
]

{ #category : 'stream handling' }
StSpotterCandidatesList >> onAmountChanged: anInteger in: aSource [
	"Amount must be non-negative"
	"If amount is not positive there is no need to do anything"
	
	anInteger <= 0 ifTrue: [ ^ self ].
	self announcer announce: (StSpotterCandidatesAmountChanged new 
		amount: anInteger; 
		category: aSource; 
		yourself)
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink inEmpty: aSourceLink [
	| head current |
	current := aSourceLink.	"not nil"
	head := nil.	"nil"
	[ head isNil and: [ current isNotNil ] ]
		whileTrue: [ current := current nextLink.	"next category"
			"head of next category if not nil break loop"
			current ifNotNil: [ head := current headLink ] ].

	"means all next categories are empty, just add to the end"
	current
		ifNil: [ self candidates addLast: aCandidateLink ]
		ifNotNil: [ self candidates add: aCandidateLink beforeLink: head ].
	aSourceLink
		headLink: aCandidateLink;
		tailLink: aCandidateLink.

	aSourceLink incrementSize.

	^ aCandidateLink
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink inNotEmpty: aSourceLink [

	self candidates add: aCandidateLink afterLink: aSourceLink tailLink.
	aSourceLink incrementSize.
	"updating category tail"
	aSourceLink tailLink: aCandidateLink.
	^ aCandidateLink
]

{ #category : 'adding/removing' }
StSpotterCandidatesList >> removeAllCandidatesOf: aSource [
	| sourceLink head tail current |
	
	sourceLink := self getSourceLink: aSource.
	sourceLink isEmpty ifTrue: [ ^ self ].
	
	head := sourceLink headLink.
	tail := sourceLink tailLink.
		
	(head = tail) ifTrue: [
		self candidates stRemoveCycledLink: head.
		sourceLink clear. ].
	
	current := head.
	[ current = tail ] whileFalse: [ | nextCurrent |
		nextCurrent := current nextLink.
		self candidates stRemoveCycledLink: current.
		current := nextCurrent ].
	
	self candidates stRemoveCycledLink: current.
	
	sourceLink clear.
	
	
	
	
	
	
]

{ #category : 'accessing' }
StSpotterCandidatesList >> sourceLinksMap [

	^ sourceLinksMap ifNil: [ sourceLinksMap := Dictionary new ]
	
]

{ #category : 'accessing' }
StSpotterCandidatesList >> sources [

	^ categories ifNil: [ categories := DoubleLinkedList new ].
]

"
Maintains a list of candidates (results of a `StSpotterQuery`).
"
Class {
	#name : 'StSpotterCandidatesList',
	#superclass : 'Object',
	#instVars : [
		'categories',
		'candidates',
		'announcer',
		'processorLinksMap',
		'count'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'adding/removing' }
StSpotterCandidatesList >> addAllCandidates: aCollection in: aProcessor [
	| allLinks |
	
	allLinks := aCollection collect: [ :each | 
		| processorLink candidateLink |
		processorLink := self getProcessorLink: aProcessor.
		candidateLink := each asStSpotterCandidateLink processorLink: processorLink.	"if head is nil, it means there are no candidates yet"
		candidateLink := processorLink isEmpty
			ifTrue: [ self privateAddCandidate: candidateLink inEmpty: processorLink ]
			ifFalse: [ self privateAddCandidate: candidateLink inNotEmpty: processorLink ].
		candidateLink ].

	self announcer announce: (StSpotterAllCandidatesAdded new
		candidateLinks: allLinks;
		category: aProcessor;
		yourself)
]

{ #category : 'adding/removing' }
StSpotterCandidatesList >> addCandidate: anObjectOrLink in: aProcessor [
	"before adding candidates we need to define all categories, because their order is important"
	| processorLink candidateLink |
	
	"processorLink is DoubleLink"
	processorLink := self getProcessorLink: aProcessor.
	candidateLink := anObjectOrLink asStSpotterCandidateLink processorLink: processorLink.
	
	"if head is nil, it means there are no candidates yet"
	candidateLink := processorLink isEmpty
		ifTrue: [ self privateAddCandidate: candidateLink inEmpty: processorLink ]
		ifFalse: [ self privateAddCandidate: candidateLink inNotEmpty: processorLink ].
		
	count := count + 1.
	candidateLink weight: count.
		
	self notifyCandidateAdded: candidateLink in: aProcessor.
	
	^ candidateLink
]

{ #category : 'adding/removing' }
StSpotterCandidatesList >> addProcessor: aProcessor [
	| processorLink |
	
	processorLink := aProcessor asStSpotterProcessorLink.
	"linking processor with it's link"
	self processorLinksMap add: (aProcessor -> processorLink).
	self processors addLast: processorLink.
	
	^ processorLink
]

{ #category : 'accessing' }
StSpotterCandidatesList >> announcer [
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : 'accessing' }
StSpotterCandidatesList >> candidates [

	^ candidates ifNil: [ candidates := DoubleLinkedList new ]
]

{ #category : 'candidates' }
StSpotterCandidatesList >> getCandidateLinks: aProcessorLink [
	"returns all candidate links that belongs to a processor link"
	| list head tail current |
	
	head := aProcessorLink headLink.
	tail := aProcessorLink tailLink.
	
	list := OrderedCollection new.
	head ifNil: [ ^ list ].
	(head = tail) ifTrue: [ list add: head. ^ list ].
	
	current := head.
	
	[ current = tail ] whileFalse: [
		list add: current.
		current := current nextLink ].
	"adding last one"
	list add: current.
	
	^ list
]

{ #category : 'processors' }
StSpotterCandidatesList >> getProcessorLink: aProcessor [

	^ self processorLinksMap at: aProcessor ifAbsentPut: [ self addProcessor: aProcessor ]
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
StSpotterCandidatesList >> notifyAllCandidatesRemoved [

	"self announcer announce: (GTSpotterAllCandidatesRemoved new)"
]

{ #category : 'notifying' }
StSpotterCandidatesList >> notifyCandidateAdded: aCandidateLink in: aProcessor [

	self announcer announce: (StSpotterCandidateAdded new 
		candidateLink: aCandidateLink; 
		category: aProcessor; 
		yourself).
]

{ #category : 'stream handling' }
StSpotterCandidatesList >> onAmountChanged: anInteger in: aProcessor [
	"Amount must be non-negative"
	"If amount is not positive there is no need to do anything"
	
	anInteger <= 0 ifTrue: [ ^ self ].
	self announcer announce: (StSpotterCandidatesAmountChanged new 
		amount: anInteger; 
		category: aProcessor; 
		yourself)
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink inEmpty: aProcessorLink [
	| head current |
	current := aProcessorLink.	"not nil"
	head := nil.	"nil"
	[ head isNil and: [ current isNotNil ] ]
		whileTrue: [ current := current nextLink.	"next category"
			"head of next category if not nil break loop"
			current ifNotNil: [ head := current headLink ] ].

	"means all next categories are empty, just add to the end"
	current
		ifNil: [ self candidates addLast: aCandidateLink ]
		ifNotNil: [ self candidates add: aCandidateLink beforeLink: head ].
	aProcessorLink
		headLink: aCandidateLink;
		tailLink: aCandidateLink.

	aProcessorLink incrementSize.

	^ aCandidateLink
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink inNotEmpty: aProcessorLink [
	
	"aCandidateLink weight
		ifNotNil: [ ^ self privateAddCandidate: aCandidateLink weightedIn: aProcessorLink ]."
	
	self candidates add: aCandidateLink afterLink: (aProcessorLink tailLink).
	aProcessorLink incrementSize.
	"updating category tail"
	aProcessorLink tailLink: aCandidateLink.
	^ aCandidateLink
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink weightedInFull: aProcessorLink [

	
]

{ #category : 'private' }
StSpotterCandidatesList >> privateAddCandidate: aCandidateLink weightedInNotFull: aProcessorLink [
	| head tail |
	
	head := aProcessorLink headLink.
	tail := aProcessorLink tailLink.

	"fast check if we need to add it before first"
	(aCandidateLink weight > head weight)
		ifTrue: [ head := self candidates add: aCandidateLink beforeLink: head ]
		ifFalse: [
			"fast check if we need to add it after the last"
			(aCandidateLink weight > tail weight)
				ifFalse: [ tail := self candidates add: aCandidateLink afterLink: tail ]
				ifTrue: [  ] ]
]

{ #category : 'notifying' }
StSpotterCandidatesList >> processorEnded: aProcessor [

	self announcer announce: (StSpotterProcessorEnded newProcessor: self)
]

{ #category : 'accessing' }
StSpotterCandidatesList >> processorLinksMap [

	^ processorLinksMap ifNil: [ processorLinksMap := Dictionary new ]
	
]

{ #category : 'notifying' }
StSpotterCandidatesList >> processorStarted: aProcessor [

	self announcer announce: (StSpotterProcessorStarted newProcessor: self)
]

{ #category : 'accessing' }
StSpotterCandidatesList >> processors [

	^ categories ifNil: [ categories := DoubleLinkedList new ].
]

{ #category : 'adding/removing' }
StSpotterCandidatesList >> removeAllCandidates [

	self processors linksDo: [ :each | each clear ].
	self candidates removeAll.
	self notifyAllCandidatesRemoved
]

{ #category : 'candidates' }
StSpotterCandidatesList >> stTail [

	^ self candidates stTail
]

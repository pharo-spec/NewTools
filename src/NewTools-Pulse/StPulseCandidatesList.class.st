"
I maintain the list of candidates, the results of a Pulse search, and announce when candidates are added.
"
Class {
	#name : 'StPulseCandidatesList',
	#superclass : 'Object',
	#instVars : [
		'categories',
		'candidates',
		'announcer',
		'processorLinksMap',
		'count'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'adding/removing' }
StPulseCandidatesList >> addAllCandidates: aCollection in: aProcessor [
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
StPulseCandidatesList >> addCandidate: anObjectOrLink in: aProcessor [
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
StPulseCandidatesList >> addProcessor: aProcessor [
	| processorLink |
	
	processorLink := aProcessor asStSpotterProcessorLink.
	"linking processor with it's link"
	self processorLinksMap add: (aProcessor -> processorLink).
	self processors addLast: processorLink.
	
	^ processorLink
]

{ #category : 'accessing' }
StPulseCandidatesList >> announcer [
	^ announcer ifNil: [ announcer := Announcer new ]
]

{ #category : 'accessing' }
StPulseCandidatesList >> candidates [

	^ candidates ifNil: [ candidates := DoubleLinkedList new ]
]

{ #category : 'processors' }
StPulseCandidatesList >> getProcessorLink: aProcessor [

	^ self processorLinksMap at: aProcessor ifAbsentPut: [ self addProcessor: aProcessor ]
]

{ #category : 'candidates' }
StPulseCandidatesList >> head [

	^ self candidates head
]

{ #category : 'initialization' }
StPulseCandidatesList >> initialize [

	super initialize.
	count := 0
]

{ #category : 'testing' }
StPulseCandidatesList >> isEmpty [
	"Return true if there are no candidates in the list, false otherwise"
	^ self candidates isEmpty
]

{ #category : 'testing' }
StPulseCandidatesList >> isNotEmpty [
	"Return true if there is at least one candidate in the list, false otherwise"

	^ self candidates isNotEmpty
]

{ #category : 'notifying' }
StPulseCandidatesList >> notifyAllCandidatesRemoved [

	"self announcer announce: (GTSpotterAllCandidatesRemoved new)"
]

{ #category : 'notifying' }
StPulseCandidatesList >> notifyCandidateAdded: aCandidateLink in: aProcessor [

	self announcer announce: (StSpotterCandidateAdded new 
		candidateLink: aCandidateLink; 
		category: aProcessor; 
		yourself).
]

{ #category : 'stream handling' }
StPulseCandidatesList >> onAmountChanged: anInteger in: aProcessor [
	"Amount must be non-negative"
	"If amount is not positive there is no need to do anything"
	
	anInteger <= 0 ifTrue: [ ^ self ].
	self announcer announce: (StSpotterCandidatesAmountChanged new 
		amount: anInteger; 
		category: aProcessor; 
		yourself)
]

{ #category : 'private' }
StPulseCandidatesList >> privateAddCandidate: aCandidateLink inEmpty: aProcessorLink [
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
StPulseCandidatesList >> privateAddCandidate: aCandidateLink inNotEmpty: aProcessorLink [
	
	"aCandidateLink weight
		ifNotNil: [ ^ self privateAddCandidate: aCandidateLink weightedIn: aProcessorLink ]."
	
	self candidates add: aCandidateLink afterLink: (aProcessorLink tailLink).
	aProcessorLink incrementSize.
	"updating category tail"
	aProcessorLink tailLink: aCandidateLink.
	^ aCandidateLink
]

{ #category : 'notifying' }
StPulseCandidatesList >> processorEnded: aProcessor [

	self announcer announce: (StSpotterProcessorEnded newProcessor: self)
]

{ #category : 'accessing' }
StPulseCandidatesList >> processorLinksMap [

	^ processorLinksMap ifNil: [ processorLinksMap := Dictionary new ]
	
]

{ #category : 'notifying' }
StPulseCandidatesList >> processorStarted: aProcessor [

	self announcer announce: (StSpotterProcessorStarted newProcessor: self)
]

{ #category : 'accessing' }
StPulseCandidatesList >> processors [

	^ categories ifNil: [ categories := DoubleLinkedList new ].
]

{ #category : 'adding/removing' }
StPulseCandidatesList >> removeAllCandidates [

	self processors linksDo: [ :each | each clear ].
	self candidates removeAll.
	self notifyAllCandidatesRemoved
]

{ #category : 'candidates' }
StPulseCandidatesList >> stTail [

	^ self candidates stTail
]

Class {
	#name : 'EpEntryRowPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'builder',
		'browser'
	],
	#category : 'NewTools-Epicea-Tests-UI',
	#package : 'NewTools-Epicea-Tests',
	#tag : 'UI'
}

{ #category : 'accessing' }
EpEntryRowPresenterTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'accessing' }
EpEntryRowPresenterTest >> headRow [
	"Answer the row of the last logged event."

	^ (browser instantiate: EpEntryRowPresenter)
		  model: (browser itemForEntryReference: builder logHeadReference);
		  yourself
]

{ #category : 'accessing' }
EpEntryRowPresenterTest >> iconsOf: aRow [

	^ aRow layout children select: [ :presenter | presenter class = SpImagePresenter ]
]

{ #category : 'running' }
EpEntryRowPresenterTest >> setUp [

	super setUp.
	builder := EpTestLogBuilder new.
	browser := EpLogBrowserPresenter newWithLog: builder log.
	browser commentsLog: builder log
]

{ #category : 'running' }
EpEntryRowPresenterTest >> tearDown [

	builder cleanUp.
	super tearDown
]

{ #category : 'tests' }
EpEntryRowPresenterTest >> testBehaviorNameIsBold [

	| row nameLabel selectorLabel |
	builder logEvent: (EpMethodAddition method: Object >> #printString).
	row := self headRow.
	nameLabel := row layout children detect: [ :presenter | presenter class = SpLabelPresenter and: [ presenter label = 'Object' ] ].
	selectorLabel := row layout children detect: [ :presenter | presenter class = SpLabelPresenter and: [ presenter label = 'printString' ] ].
	self assert: (nameLabel displayBold cull: nameLabel label).
	self assert: selectorLabel displayBold isNil
]

{ #category : 'tests' }
EpEntryRowPresenterTest >> testMethodAddition [

	| row |
	builder logEvent: (EpMethodAddition method: Object >> #printString).
	row := self headRow.
	self assert: (self textsOf: row) asArray equals: #( 'Object' '»' 'printString' ).
	self assert: (self iconsOf: row) size equals: 1
]

{ #category : 'tests' }
EpEntryRowPresenterTest >> testMissingEntryShowsTheError [

	| row |
	row := browser instantiate: EpEntryRowPresenter.
	browser bindRow: row to: (OmReference globalName: 'missing' localName: '1').
	self assert: row layout children size equals: 1.
	self deny: row layout children first label isEmpty
]

{ #category : 'tests' }
EpEntryRowPresenterTest >> testTimeIsShown [

	| row |
	builder log addEntryWith: (EpClassAddition class: Object) tags: [ :tags | tags at: EpLog timeKey put: DateAndTime now ].
	builder log store flush.
	row := self headRow.
	self assert: (self textsOf: row) asArray equals: {
		'Object'.
		row model timeString }
]

{ #category : 'tests' }
EpEntryRowPresenterTest >> testTriggersAddFadedIcons [

	| row icons |
	builder logInitial.
	builder logEvent: (EpClassAddition class: Object) triggerReference: builder logHeadReference.
	builder logEvent: (EpMethodAddition method: Object >> #printString) triggerReference: builder logHeadReference.
	row := self headRow.
	icons := self iconsOf: row.
	self assert: icons size equals: 3.
	self assert: icons last image identicalTo: (row iconNamed: row model iconName).
	self deny: icons second image bits equals: icons last image bits
]

{ #category : 'accessing' }
EpEntryRowPresenterTest >> textsOf: aRow [

	^ (aRow layout children select: [ :presenter | presenter class = SpLabelPresenter ] thenCollect: [ :presenter | presenter label asString ]) reject: [ :text | text isEmpty ]
]

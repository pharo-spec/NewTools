"
I am the source of Spotter results built on the code completion engine. I answer, the best first, the entries of the classes, packages and implementors whose name matches the text (`filteringText:`, `next`, `atEnd`).

## Examples

```
StCompleshionSource instanceOnMistypedCollection
```

## Design Rationale

- I rank all the candidates before answering the first one: results already shown in Spotter cannot be reordered.
- Classes, packages and selectors share one `StCompleshionResultSet`, so an exact package name comes before a misspelled class.
- A text such as `Point>>#x` names a method: I look it up directly instead of ranking names.

## Usage

1. `StCompleshionProcessor>>newSource` creates me with the selected categories.
2. The processor gives me the text with `filteringText:`, which restarts me, then reads me.

I am mutable and belong to one processor.

## Implementation Notes

- Candidates become Spotter entries (`spotterEntriesIn:`) only when they are read, because looking for the implementors of a selector scans all the classes.
"
Class {
	#name : 'StCompleshionSource',
	#superclass : 'StIterator',
	#instVars : [
		'filteringText',
		'withClasses',
		'withImplementors',
		'withPackages',
		'candidates',
		'pendingEntries',
		'lookupCount',
		'implementorsIndex'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'accessing' }
StCompleshionSource class >> directLookupLimit [
	"Building the index costs about as much as 30 direct lookups."

	^ 30
]

{ #category : 'instances' }
StCompleshionSource class >> instanceOnMistypedCollection [

	<sampleInstance>
	^ self new
		  filteringText: 'OrderdCollection';
		  yourself
]

{ #category : 'testing' }
StCompleshionSource >> atEnd [

	self ensurePendingEntries.
	^ pendingEntries isEmpty
]

{ #category : 'private' }
StCompleshionSource >> behaviorNamed: aString [
	"Answer the class or trait named aString ('Point', 'Point class'), or nil."

	| behavior |
	behavior := self class environment at: (aString withoutSuffix: ' class') asSymbol ifAbsent: [ ^ nil ].
	behavior isClassOrTrait ifFalse: [ ^ nil ].
	^ (aString endsWith: ' class')
		  ifTrue: [ behavior classSide ]
		  ifFalse: [ behavior ]
]

{ #category : 'private' }
StCompleshionSource >> classCandidates [

	^ self class environment keys collect: [ :each | CoGlobalEntry contents: each node: nil ]
]

{ #category : 'protected' }
StCompleshionSource >> doReset [

	candidates := nil.
	pendingEntries := OrderedCollection new.
	lookupCount := 0.
	implementorsIndex := nil
]

{ #category : 'private' }
StCompleshionSource >> ensurePendingEntries [
	"Candidates are turned into Spotter entries one by one, because looking for the implementors of a selector is slow."

	candidates ifNil: [
		candidates := OrderedCollection new.
		self isMethodReference
			ifTrue: [ pendingEntries addAll: self referencedMethodEntries ]
			ifFalse: [ candidates := self rankedCandidates ] ].
	[ pendingEntries isEmpty and: [ candidates isNotEmpty ] ] whileTrue: [
		pendingEntries addAll: (candidates removeFirst spotterEntriesIn: self) ]
]

{ #category : 'accessing' }
StCompleshionSource >> filteringText: aString [
	"Search aString from the start, the next time an entry is asked for."

	filteringText := aString.
	self doReset
]

{ #category : 'accessing' }
StCompleshionSource >> implementorsOf: aSelector [
	"Each direct lookup scans all the classes: after a few of them (Fetch all in Pulse asks for thousands), index all the methods once."

	lookupCount := lookupCount + 1.
	lookupCount <= self class directLookupLimit ifTrue: [
		^ (SystemNavigation default allImplementorsOf: aSelector) collect: [ :each | each compiledMethod ] ].
	implementorsIndex ifNil: [ implementorsIndex := self newImplementorsIndex ].
	^ (implementorsIndex at: aSelector ifAbsent: [ #(  ) ]) sorted: [ :a :b | a methodClass name <= b methodClass name ]
]

{ #category : 'initialization' }
StCompleshionSource >> initialize [

	super initialize.
	filteringText := ''.
	withClasses := withImplementors := withPackages := true.
	self doReset
]

{ #category : 'testing' }
StCompleshionSource >> isMethodReference [
	"Whether the text has the form Class>>#selector."

	^ filteringText includesSubstring: '>>'
]

{ #category : 'private' }
StCompleshionSource >> newFetcher [
	"All the names, since the text may be in the middle of them: the bins of the result set choose among them."

	| fetcher |
	fetcher := CoFetcherSequence new.
	withClasses ifTrue: [ fetcher add: (CoCollectionFetcher onCollection: self classCandidates) ].
	withPackages ifTrue: [ fetcher add: (CoCollectionFetcher onCollection: self packageCandidates) ].
	withImplementors ifTrue: [ fetcher add: (CoCollectionFetcher onCollection: self selectorCandidates) ].
	^ fetcher
]

{ #category : 'private' }
StCompleshionSource >> newImplementorsIndex [

	| index |
	index := IdentityDictionary new.
	SystemNavigation default allBehaviorsDo: [ :behavior |
		behavior methodsDo: [ :method | (index at: method selector ifAbsentPut: [ OrderedCollection new ]) add: method ] ].
	^ index
]

{ #category : 'accessing' }
StCompleshionSource >> next [

	self ensurePendingEntries.
	^ pendingEntries ifEmpty: [ nil ] ifNotEmpty: [ pendingEntries removeFirst ]
]

{ #category : 'private' }
StCompleshionSource >> packageCandidates [

	^ self class packageOrganizer packageNames collect: [ :each | StCompleshionPackageEntry contents: each node: nil ]
]

{ #category : 'private' }
StCompleshionSource >> rankedCandidates [
	"Answer the completion entries matching the text, the best first."

	| resultSet |
	filteringText ifEmpty: [ ^ OrderedCollection new ].
	resultSet := StCompleshionResultSet fetcher: self newFetcher.
	resultSet filter: (CoCaseInsensitiveBeginsWithFilter filterString: filteringText).
	resultSet fetchAll.
	^ resultSet results asOrderedCollection
]

{ #category : 'private' }
StCompleshionSource >> referencedMethodEntries [
	"The methods of the class named before >> whose selector begins with the text after it."

	| parts behavior selectorStart |
	withImplementors ifFalse: [ ^ #(  ) ].
	parts := filteringText splitOn: '>>'.
	behavior := self behaviorNamed: parts first trimBoth.
	behavior ifNil: [ ^ #(  ) ].
	selectorStart := parts second trimBoth trimLeft: [ :each | each = $# ].
	^ ((behavior methods select: [ :each | each selector beginsWith: selectorStart ]) sorted: [ :a :b | a selector <= b selector ])
		  collect: [ :each | StMethodEntry on: each ]
]

{ #category : 'private' }
StCompleshionSource >> selectorCandidates [

	^ OrderedCollection streamContents: [ :stream |
		  SystemNavigation default
			  allSelectorsStartingWith: ''
			  do: [ :each | stream nextPut: (CoSelectorEntry contents: each node: nil) ] ]
]

{ #category : 'accessing' }
StCompleshionSource >> withClasses: aBoolean [

	withClasses := aBoolean
]

{ #category : 'accessing' }
StCompleshionSource >> withImplementors: aBoolean [

	withImplementors := aBoolean
]

{ #category : 'accessing' }
StCompleshionSource >> withPackages: aBoolean [

	withPackages := aBoolean
]

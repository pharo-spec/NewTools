"
I am the source of Spotter results built on the fetchers of the code completion. I answer, the best first, the entries of the classes, packages and implementors matching the text, a page at a time (`nextEntries`).

## Examples

```
StCompleshionSource instanceOnMistypedCollection
```

## Design Rationale

- The order of the results is the one of my fetchers: for each kind of match (prefix, typos, abbreviations, words), one for each kind of name. A fetcher starts only when the previous ones are exhausted.
- No bin sorts the results, so the entries of a new page always come after the ones already shown.
- A text such as `Point>>#x` names a method: I look it up directly.

## Usage

1. `StCompleshionProcessor>>newTextFilteringSource` creates me with the selected categories.
2. The processor gives me the text with `filteringText:`, which restarts me, then reads me with `next` and `atEnd`.

I am mutable and belong to one processor. Only one process can read me: my entries come from a `Generator`.

## Implementation Notes

- The implementors of a selector are looked up only when its entry is reached, because it scans all the classes.
"
Class {
	#name : 'StCompleshionSource',
	#superclass : 'StIterator',
	#instVars : [
		'filteringText',
		'withClasses',
		'withImplementors',
		'withPackages',
		'lookupCount',
		'implementorsIndex',
		'entries',
		'seen'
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

{ #category : 'accessing' }
StCompleshionSource class >> pageSize [
	"The number of entries a window asks for at once."

	^ 20
]

{ #category : 'private - fetchers' }
StCompleshionSource >> addClassesAndPackagesTo: aFetcher filter: aFilter [

	withClasses ifTrue: [
		aFetcher add: (StCompleshionNamesFetcher names: [ self class environment keys ] entryClass: CoGlobalEntry filter: aFilter) ].
	withPackages ifTrue: [
		aFetcher add: (StCompleshionNamesFetcher
			 names: [ self class packageOrganizer packageNames ]
			 entryClass: StCompleshionPackageEntry
			 filter: aFilter) ]
]

{ #category : 'private - fetchers' }
StCompleshionSource >> addSelectorsTo: aFetcher filter: aFilter [

	withImplementors ifTrue: [
		aFetcher add: (StCompleshionNamesFetcher names: [ Symbol selectorTable ] entryClass: CoSelectorEntry filter: aFilter) ]
]

{ #category : 'testing' }
StCompleshionSource >> atEnd [

	^ self entries atEnd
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

{ #category : 'protected' }
StCompleshionSource >> doReset [

	entries := nil.
	seen := Set new.
	lookupCount := 0.
	implementorsIndex := nil
]

{ #category : 'private' }
StCompleshionSource >> entries [

	^ entries ifNil: [ entries := Generator on: [ :generator | self entriesDo: [ :each | generator yield: each ] ] ]
]

{ #category : 'private' }
StCompleshionSource >> entriesDo: aBlock [
	"A name can be accepted by several filters: show it once."

	filteringText ifEmpty: [ ^ self ].
	self isMethodReference ifTrue: [ ^ self referencedMethodEntries do: aBlock ].
	self newFetcher filteredEntriesDo: [ :candidate |
		| key |
		key := candidate class -> candidate contents asSymbol.
		(seen includes: key) ifFalse: [
			seen add: key.
			(candidate spotterEntriesIn: self) do: aBlock ] ]
]

{ #category : 'accessing' }
StCompleshionSource >> filteringText: aString [
	"Search aString from the start, the next time an entry is asked for."

	filteringText := aString.
	self doReset
]

{ #category : 'private - fetchers' }
StCompleshionSource >> filters [
	"The kinds of match, the best first: prefix, typos, abbreviations (when enabled in the Code Completion settings), then the words anywhere in the name, which the code completion does not look for."

	| prefix |
	prefix := CoCaseInsensitiveBeginsWithFilter filterString: filteringText.
	^ {
		  prefix.
		  (CoBinsFilter bins: { CoToleranceBin new } decoree: prefix).
		  (CoBinsFilter bins: { CoSubsequenceBin new } decoree: prefix).
		  (StCompleshionWordsFilter filterString: filteringText) }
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

{ #category : 'private - fetchers' }
StCompleshionSource >> newFetcher [
	"The order of the fetchers is the one of the results, and each one starts only when the previous ones are exhausted. For each kind of match, a lowercase letter asks for selectors first, a capital for classes and packages."

	| fetcher |
	fetcher := CoFetcherSequence new.
	self filters do: [ :filter |
		filteringText first isLowercase
			ifTrue: [
				self addSelectorsTo: fetcher filter: filter.
				self addClassesAndPackagesTo: fetcher filter: filter ]
			ifFalse: [
				self addClassesAndPackagesTo: fetcher filter: filter.
				self addSelectorsTo: fetcher filter: filter ] ].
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

	^ self entries next
]

{ #category : 'accessing' }
StCompleshionSource >> nextEntries [
	"Answer the next page of entries, empty at the end. The search resumes where it stopped. Only one process can ask: the entries come from a generator."

	^ self next: self class pageSize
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

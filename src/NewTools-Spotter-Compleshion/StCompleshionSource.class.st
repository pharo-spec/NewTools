"
I am the source of Spotter results: the code completion engine applied to a text. I answer the entries of the classes, packages and implementors matching it, a page at a time (`nextEntries`).

## Examples

```
StCompleshionSource instanceOnMistypedCollection
```

## Design Rationale

- A `CoBinnedResultSet` finds and orders the names, as in the code editor: I do not match nor sort them. What is missing must be added to the code completion, not here.
- Its bins only accept names starting with the first letter of the text. The names containing the text in the middle come after, from `StCompleshionNamesFetcher`.
- When the result set gets more entries, its bins insert them among the previous ones. I answer only the new ones, so that nothing already shown moves.
- A text such as `Point>>#x` names a method: I look it up directly.

## Usage

1. `StCompleshionProcessor>>newTextFilteringSource` creates me with the selected categories.
2. The processor gives me the text with `filteringText:`, which restarts me, then asks me for entries.

I am mutable and belong to one processor. Only one process can read me: the fetchers are generators.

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
		'seen',
		'resultSet',
		'middleFetcher',
		'candidates',
		'pending'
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

{ #category : 'testing' }
StCompleshionSource >> atEnd [

	| candidate |
	pending ifNil: [ pending := self referencedMethodEntries asOrderedCollection ].
	[ pending isEmpty ] whileTrue: [
		candidate := self nextCandidate ifNil: [ ^ true ].
		pending addAll: (candidate spotterEntriesIn: self) ].
	^ false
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

	resultSet := nil.
	middleFetcher := nil.
	candidates := OrderedCollection new.
	pending := nil.
	seen := Set new.
	lookupCount := 0.
	implementorsIndex := nil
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

{ #category : 'private - fetchers' }
StCompleshionSource >> middleFetcher [
	"The names containing the words of the text anywhere, which the bins of the code completion refuse."

	| filter |
	^ middleFetcher ifNil: [
		  filter := StCompleshionWordsFilter filterString: filteringText.
		  middleFetcher := CoFetcherSequence new.
		  withClasses ifTrue: [ middleFetcher add: (StCompleshionNamesFetcher globalsWith: filter) ].
		  withPackages ifTrue: [ middleFetcher add: (StCompleshionNamesFetcher packagesWith: filter) ].
		  withImplementors ifTrue: [ middleFetcher add: (StCompleshionNamesFetcher selectorsWith: filter) ].
		  middleFetcher ]
]

{ #category : 'private - fetchers' }
StCompleshionSource >> newFetcher [
	"A capital asks for classes and packages first, a lowercase letter for selectors."

	| fetcher |
	fetcher := CoFetcherSequence new.
	(withImplementors and: [ filteringText first isLowercase ]) ifTrue: [ fetcher add: CoGlobalSelectorFetcher new ].
	withClasses ifTrue: [ fetcher add: CoGlobalVariableFetcher new ].
	withPackages ifTrue: [ fetcher add: (StCompleshionNamesFetcher packagesWith: CoFilter empty) ].
	(withImplementors and: [ filteringText first isLowercase not ]) ifTrue: [ fetcher add: CoGlobalSelectorFetcher new ].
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

	^ self atEnd ifFalse: [ pending removeFirst ]
]

{ #category : 'private' }
StCompleshionSource >> nextCandidate [

	candidates ifEmpty: [ candidates addAll: self nextCandidates ].
	^ candidates ifNotEmpty: [ candidates removeFirst ] ifEmpty: [ nil ]
]

{ #category : 'private' }
StCompleshionSource >> nextCandidates [
	"The result set stops fetching when it has many approximate matches, even if names beginning with the text remain: fetch them all then."

	| fresh |
	(filteringText isEmpty or: [ self isMethodReference ]) ifTrue: [ ^ #(  ) ].
	fresh := self notSeen: (self resultSet first: seen size + self class pageSize).
	(fresh isEmpty and: [ self resultSet hasMoreElements ]) ifTrue: [
		self resultSet fetchAll.
		fresh := self notSeen: self resultSet results ].
	[ fresh isEmpty and: [ self middleFetcher atEnd not ] ] whileTrue: [
		fresh := self notSeen: (self middleFetcher next: self class pageSize) ].
	^ fresh
]

{ #category : 'accessing' }
StCompleshionSource >> nextEntries [
	"Answer the next page of entries, empty at the end. The search resumes where it stopped. Only one process can ask: the fetchers are generators."

	^ self next: self class pageSize
]

{ #category : 'private' }
StCompleshionSource >> notSeen: entries [
	"The bins insert the new entries among the previous ones: keep those that are not answered yet, so that nothing already shown moves."

	^ entries select: [ :each |
		  | key |
		  key := each class -> each contents asSymbol.
		  (seen includes: key)
			  ifTrue: [ false ]
			  ifFalse: [
				  seen add: key.
				  true ] ]
]

{ #category : 'private' }
StCompleshionSource >> referencedMethodEntries [
	"The methods of the class named before >> whose selector begins with the text after it."

	| parts behavior selectorStart |
	(withImplementors and: [ self isMethodReference ]) ifFalse: [ ^ #(  ) ].
	parts := filteringText splitOn: '>>'.
	behavior := self behaviorNamed: parts first trimBoth.
	behavior ifNil: [ ^ #(  ) ].
	selectorStart := parts second trimBoth trimLeft: [ :each | each = $# ].
	^ ((behavior methods select: [ :each | each selector beginsWith: selectorStart ]) sorted: [ :a :b | a selector <= b selector ])
		  collect: [ :each | StMethodEntry on: each ]
]

{ #category : 'private - fetchers' }
StCompleshionSource >> resultSet [

	^ resultSet ifNil: [
		  resultSet := (CoBinnedResultSet fetcher: self newFetcher)
			               filter: (CoCaseInsensitiveBeginsWithFilter filterString: filteringText);
			               yourself ]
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

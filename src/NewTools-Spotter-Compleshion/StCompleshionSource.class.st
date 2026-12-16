"
I am the source of Spotter results: the code completion engine applied to a text. I answer the entries of the classes, packages and implementors matching it, a page at a time (`nextEntries`).

## Examples

```
StCompleshionSource instanceOnMistypedCollection
```

## Design Rationale

- A `CoBinnedResultSet` finds the names, as in the code editor: I do not match them. What is missing must be added to the code completion, not here.
- The fetchers answer names in the order of the system, so the exact name may come late: I look it up directly and answer it first. Then I take a page from the result set and sort its names beginning with the text. I do not read all the names to sort them: the order is alphabetical in a page, not across pages.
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
	seen := Dictionary new.
	lookupCount := 0.
	implementorsIndex := nil
]

{ #category : 'private' }
StCompleshionSource >> exactEntries [
	"The names equal to the text, without fetching anything: the fetchers may reach them after many others. The entry of a name that does not exist shows nothing. For collect, collect: is also exact."

	| selectors names |
	selectors := withImplementors
		             ifTrue: [ { filteringText. (filteringText copyWith: $:) } collect: [ :each | CoSelectorEntry contents: each node: nil ] ]
		             ifFalse: [ #(  ) ].
	names := OrderedCollection new.
	withClasses ifTrue: [ names add: (CoGlobalEntry contents: filteringText node: nil) ].
	withPackages ifTrue: [ names add: (StCompleshionPackageEntry contents: filteringText node: nil) ].
	^ filteringText first isLowercase
		  ifTrue: [ selectors , names ]
		  ifFalse: [ names asArray , selectors ]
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

{ #category : 'private' }
StCompleshionSource >> is: aName before: anotherName [
	"The names with the case of the text come first, then the alphabetical order: for value, value is before ValueHolder."

	| sameCase |
	sameCase := aName beginsWith: filteringText.
	^ sameCase = (anotherName beginsWith: filteringText)
		  ifTrue: [ aName <= anotherName ]
		  ifFalse: [ sameCase ]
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
	"The exact name first, then the pages of the result set. The result set stops fetching when it has many approximate matches, even if names beginning with the text remain: fetch them all then."

	| exact fresh |
	(filteringText isEmpty or: [ self isMethodReference ]) ifTrue: [ ^ #(  ) ].
	exact := resultSet
		         ifNil: [ self notSeen: self exactEntries ]
		         ifNotNil: [ #(  ) ].
	fresh := self notSeen: (self resultSet first: self seenCount + self class pageSize).
	(fresh isEmpty and: [ self resultSet hasMoreElements ]) ifTrue: [
		self resultSet fetchAll.
		fresh := self notSeen: self resultSet results ].
	[ fresh isEmpty and: [ self middleFetcher atEnd not ] ] whileTrue: [
		fresh := self notSeen: (self middleFetcher next: self class pageSize) ].
	^ exact , (self sorted: fresh)
]

{ #category : 'accessing' }
StCompleshionSource >> nextEntries [
	"Answer the next page of entries, empty at the end. The search resumes where it stopped. Only one process can ask: the fetchers are generators."

	^ self next: self class pageSize
]

{ #category : 'private' }
StCompleshionSource >> notSeen: entries [
	"Keep the entries that are not answered yet: several fetchers can find the same name. There is one set of names per kind of entry: a set of class -> name associations would be slow, because an association only hashes its key."

	^ entries select: [ :each |
		  | names name |
		  names := seen at: each class ifAbsentPut: [ Set new ].
		  name := each contents asSymbol.
		  (names includes: name)
			  ifTrue: [ false ]
			  ifFalse: [
				  names add: name.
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

{ #category : 'private' }
StCompleshionSource >> seenCount [

	^ seen inject: 0 into: [ :sum :names | sum + names size ]
]

{ #category : 'private' }
StCompleshionSource >> sorted: entries [
	"Sort the entries beginning with the text. The others, abbreviations and typos, follow in the order of their bins."

	| beginning |
	beginning := entries select: [ :each | each contents asString beginsWith: filteringText caseSensitive: false ].
	^ (beginning asArray sorted: [ :a :b | self is: a contents asString before: b contents asString ])
	  , (entries reject: [ :each | beginning includes: each ])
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

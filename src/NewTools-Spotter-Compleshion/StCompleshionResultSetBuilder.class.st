"
I build the results of `StCompleshionSource` for a text, among classes, implementors and packages.

I answer three result sets that follow each other: the names equal to the text, the ones the bins of the code completion accept, and the ones containing the words of the text anywhere. A text such as `Point>>#x` names a method: I look it up directly.

## Examples

```
StCompleshionResultSetBuilder instanceOnMistypedCollection
```

## Design Rationale

- Spotter does not match names itself: what is missing must be added to the code completion, not here.
- The fetchers may reach the exact name late, so it has its own result set, without any search.
- The fetchers of the code completion only read names starting with the first letter of the text. The names with the text in the middle come from `StCompleshionNamesFetcher`, last, because it has to look at every name until a page is full.

## Usage

`StCompleshionSource>>resultSetFor:` creates me, gives me the text and the categories, and sends me `build`. I am used once.
"
Class {
	#name : 'StCompleshionResultSetBuilder',
	#superclass : 'Object',
	#instVars : [
		'text',
		'withClasses',
		'withImplementors',
		'withPackages',
		'converter'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'instances' }
StCompleshionResultSetBuilder class >> instanceOnMistypedCollection [

	<sampleInstance>
	^ self new
		  text: 'OrderdCollection';
		  yourself
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> behaviorNamed: aString [
	"Answer the class or trait named aString ('Point', 'Point class'), or nil."

	| behavior |
	behavior := self class environment at: (aString withoutSuffix: ' class') asSymbol ifAbsent: [ ^ nil ].
	behavior isClassOrTrait ifFalse: [ ^ nil ].
	^ (aString endsWith: ' class')
		  ifTrue: [ behavior classSide ]
		  ifFalse: [ behavior ]
]

{ #category : 'building' }
StCompleshionResultSetBuilder >> build [

	text isEmpty ifTrue: [ ^ StSpotterResultSet on: #(  ) ].
	self isMethodReference ifTrue: [ ^ StSpotterResultSet on: self referencedMethodEntries ].
	^ self exactResultSet following: (self namesResultSet following: self wordsResultSet)
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> exactResultSet [
	"The names equal to the text, without searching: the fetchers may reach them after many others. The entry of a name that does not exist shows nothing. For collect, collect: is also exact."

	| selectors names |
	selectors := withImplementors
		             ifTrue: [
			             {
				             text.
				             (text copyWith: $:) } collect: [ :each | CoSelectorEntry contents: each node: nil ] ]
		             ifFalse: [ #(  ) ].
	names := OrderedCollection new.
	withClasses ifTrue: [ names add: (CoGlobalEntry contents: text node: nil) ].
	withPackages ifTrue: [ names add: (StCompleshionPackageEntry contents: text node: nil) ].
	^ (StSpotterResultSet on: (self favoursSelectors
		    ifTrue: [ selectors , names ]
		    ifFalse: [ names asArray , selectors ]))
		  converter: converter;
		  yourself
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> favoursSelectors [
	"A lowercase letter asks for selectors first, a capital for classes and packages."

	^ text first isLowercase
]

{ #category : 'initialization' }
StCompleshionResultSetBuilder >> initialize [

	super initialize.
	text := ''.
	withClasses := withImplementors := withPackages := true.
	converter := StCompleshionConverter new
]

{ #category : 'testing' }
StCompleshionResultSetBuilder >> isMethodReference [
	"Whether the text has the form Class>>#selector."

	^ text includesSubstring: '>>'
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> namesFetcher [

	| fetcher |
	fetcher := CoFetcherSequence new.
	(withImplementors and: [ self favoursSelectors ]) ifTrue: [ fetcher add: CoGlobalSelectorFetcher new ].
	withClasses ifTrue: [ fetcher add: CoGlobalVariableFetcher new ].
	withPackages ifTrue: [ fetcher add: (StCompleshionNamesFetcher packagesWith: CoFilter empty) ].
	(withImplementors and: [ self favoursSelectors not ]) ifTrue: [ fetcher add: CoGlobalSelectorFetcher new ].
	^ fetcher
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> namesResultSet [
	"The names that the bins of the code completion accept."

	^ (StCompleshionResultSet fetcher: self namesFetcher)
		  filter: (CoCaseInsensitiveBeginsWithFilter filterString: text);
		  converter: converter;
		  yourself
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> referencedMethodEntries [
	"The methods of the class named before >> whose selector begins with the text after it."

	| parts behavior selectorStart |
	withImplementors ifFalse: [ ^ #(  ) ].
	parts := text splitOn: '>>'.
	behavior := self behaviorNamed: parts first trimBoth.
	behavior ifNil: [ ^ #(  ) ].
	selectorStart := parts second trimBoth trimLeft: [ :each | each = $# ].
	^ ((behavior methods select: [ :each | each selector beginsWith: selectorStart ]) sorted: [ :a :b | a selector <= b selector ])
		  collect: [ :each | StMethodEntry on: each ]
]

{ #category : 'accessing' }
StCompleshionResultSetBuilder >> text: aString [

	text := aString
]

{ #category : 'accessing' }
StCompleshionResultSetBuilder >> withClasses: aBoolean [

	withClasses := aBoolean
]

{ #category : 'accessing' }
StCompleshionResultSetBuilder >> withImplementors: aBoolean [

	withImplementors := aBoolean
]

{ #category : 'accessing' }
StCompleshionResultSetBuilder >> withPackages: aBoolean [

	withPackages := aBoolean
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> wordsFetcher [

	| fetcher |
	fetcher := CoFetcherSequence new.
	withClasses ifTrue: [ fetcher add: (StCompleshionNamesFetcher globalsWith: CoFilter empty) ].
	withPackages ifTrue: [ fetcher add: (StCompleshionNamesFetcher packagesWith: CoFilter empty) ].
	withImplementors ifTrue: [ fetcher add: (StCompleshionNamesFetcher selectorsWith: CoFilter empty) ].
	^ fetcher
]

{ #category : 'private' }
StCompleshionResultSetBuilder >> wordsResultSet [
	"The names containing the words of the text anywhere, which the bins of the code completion refuse. They are sorted in each page."

	^ (StSpotterResultSet fetcher: self wordsFetcher)
		  bins: { StAlphabeticalBin new };
		  filter: (StCompleshionWordsFilter text: text);
		  converter: converter;
		  yourself
]

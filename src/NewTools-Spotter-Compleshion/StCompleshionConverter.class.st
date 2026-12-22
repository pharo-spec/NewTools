"
I turn the names found by the code completion into Spotter entries: a class, a package, or the implementors of a selector.

## Examples

```
StCompleshionConverter instanceDefault
```

## Design Rationale

- Several fetchers can find the same name, in result sets that follow each other: I remember the names I converted, and give their entries once.

## Usage

1. `StCompleshionResultSetBuilder` creates me, and gives me to all the result sets of a query.
2. They ask me for `entriesFor:`. I let the `CoEntry` answer (`spotterEntriesIn:`), and a selector asks me for its implementors.

I am mutable and belong to one search.

## Implementation Notes

- A direct lookup of implementors scans all the classes. After `directLookupLimit` of them, I index all the methods once.
"
Class {
	#name : 'StCompleshionConverter',
	#superclass : 'Object',
	#instVars : [
		'seen',
		'lookupCount',
		'implementorsIndex'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'accessing' }
StCompleshionConverter class >> directLookupLimit [
	"Building the index costs about as much as 30 direct lookups."

	^ 30
]

{ #category : 'instances' }
StCompleshionConverter class >> instanceDefault [

	<sampleInstance>
	^ self new
]

{ #category : 'converting' }
StCompleshionConverter >> entriesFor: aCompletionEntry [
	"Several fetchers can find the same name: it has entries only the first time."

	^ (self isNew: aCompletionEntry)
		  ifTrue: [ aCompletionEntry spotterEntriesIn: self ]
		  ifFalse: [ #(  ) ]
]

{ #category : 'converting' }
StCompleshionConverter >> implementorsOf: aSelector [
	"Each direct lookup scans all the classes: after a few of them (Find all in Pulse asks for thousands), index all the methods once."

	lookupCount := lookupCount + 1.
	lookupCount <= self class directLookupLimit ifTrue: [
		^ (SystemNavigation default allImplementorsOf: aSelector) collect: [ :each | each compiledMethod ] ].
	implementorsIndex ifNil: [ implementorsIndex := self newImplementorsIndex ].
	^ (implementorsIndex at: aSelector ifAbsent: [ #(  ) ]) sorted: [ :a :b | a methodClass name <= b methodClass name ]
]

{ #category : 'initialization' }
StCompleshionConverter >> initialize [

	super initialize.
	seen := Dictionary new.
	lookupCount := 0
]

{ #category : 'private' }
StCompleshionConverter >> isNew: aCompletionEntry [
	"There is one set of names per kind of entry: a set of class -> name associations would be slow, because an association only hashes its key."

	| names name |
	names := seen at: aCompletionEntry class ifAbsentPut: [ Set new ].
	name := aCompletionEntry contents asSymbol.
	(names includes: name) ifTrue: [ ^ false ].
	names add: name.
	^ true
]

{ #category : 'private' }
StCompleshionConverter >> newImplementorsIndex [

	| index |
	index := IdentityDictionary new.
	SystemNavigation default allBehaviorsDo: [ :behavior |
		behavior methodsDo: [ :method | (index at: method selector ifAbsentPut: [ OrderedCollection new ]) add: method ] ].
	^ index
]

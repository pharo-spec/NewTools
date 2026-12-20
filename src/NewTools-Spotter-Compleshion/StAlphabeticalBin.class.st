"
I am a `CoBeginsWithBin` that keeps its entries sorted: the names with the case of the text first, then in alphabetical order. The fetchers answer the names in the order of the system, which means nothing to a reader.

## Examples

```
StAlphabeticalBin instanceOnMistypedDegree
```

## Design Rationale

- I only sort what was fetched. Reading all the names to sort them would be slow, so the order is alphabetical in each page, not across pages.

## Usage

`StCompleshionResultSet>>addDefaultBins` creates me. See `CoResultBin` for my life cycle.
"
Class {
	#name : 'StAlphabeticalBin',
	#superclass : 'CoBeginsWithBin',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'adding' }
StAlphabeticalBin >> add: anEntry for: aFilter [
	"After the entries of the same name, so that they keep the order of the fetchers."

	| name text |
	name := anEntry contents asString.
	text := aFilter completionString.
	results add: anEntry beforeIndex: (self firstIndexSuchThat: [ :each | self is: name before: each contents asString for: text ])
]

{ #category : 'private' }
StAlphabeticalBin >> firstIndexSuchThat: aBlock [
	"My results are sorted: look for the place by halves. A short text can have thousands of results."

	| low high middle |
	low := 1.
	high := results size + 1.
	[ low < high ] whileTrue: [
		middle := low + high // 2.
		(aBlock value: (results at: middle))
			ifTrue: [ high := middle ]
			ifFalse: [ low := middle + 1 ] ].
	^ low
]

{ #category : 'private' }
StAlphabeticalBin >> is: aName before: anotherName for: aString [
	"The names with the case of the text come first, then the alphabetical order: for value, value is before ValueHolder."

	| sameCase |
	sameCase := aName beginsWith: aString.
	^ sameCase = (anotherName beginsWith: aString)
		  ifTrue: [ aName < anotherName ]
		  ifFalse: [ sameCase ]
]

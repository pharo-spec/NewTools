"
I accept the names containing all the words of the text, anywhere and in any order, ignoring case: `Store Disk` for `DiskStore`, `Presenter` for `SpPresenter`.

## Examples

```
StCompleshionWordsFilter instanceOnOrderedCollection
```

## Design Rationale

- The bins of the code completion only accept the names starting with the first letter of the text. In Spotter one also types a piece from the middle of a name: I am there for that.
- Spaces and capitals both separate words, so `DiskStore` and `disk store` search the same words.

## Usage

1. `StCompleshionResultSetBuilder>>wordsResultSet` creates me.
2. The result set gives me to its `StCompleshionNamesFetcher`, inside a `CoBinsFilter`.

I do not change once created.
"
Class {
	#name : 'StCompleshionWordsFilter',
	#superclass : 'StTextFilter',
	#instVars : [
		'words'
	],
	#category : 'NewTools-Spotter-Compleshion-Fetchers',
	#package : 'NewTools-Spotter-Compleshion',
	#tag : 'Fetchers'
}

{ #category : 'instances' }
StCompleshionWordsFilter class >> instanceOnOrderedCollection [

	<sampleInstance>
	^ self text: 'OrderedCollection'
]

{ #category : 'testing' }
StCompleshionWordsFilter >> accepts: aCandidate [

	| name |
	name := aCandidate contents asString.
	^ words allSatisfy: [ :word | name includesSubstring: word caseSensitive: false ]
]

{ #category : 'accessing' }
StCompleshionWordsFilter >> text: aString [
	"The words are separated by spaces or capitals."

	super text: aString.
	words := aString substrings flatCollect: [ :each | each splitCamelCase ]
]

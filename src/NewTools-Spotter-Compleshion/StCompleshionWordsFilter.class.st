"
I accept the names containing all the words of the text, anywhere and in any order, ignoring case: `Store Disk` for `DiskStore`, `Presenter` for `SpPresenter`.

## Examples

```
StCompleshionWordsFilter instanceOnOrderedCollection
```

## Design Rationale

- The bins of the code completion only accept the names starting with the first letter of the text. In Spotter one also types a piece from the middle of a name: I am there for that.
- Spaces and capitals both separate words, so `DiskStore` and `disk store` search the same words.
- I answer false to `isMoreNarrowThan:`: a result set must not narrow what another filter accepted, because I do not only accept the names beginning with the text.

## Usage

1. `StCompleshionSource>>filters` creates me, as the last kind of match.
2. A `StCompleshionNamesFetcher` keeps me and asks me which names to answer.

I do not change once created.
"
Class {
	#name : 'StCompleshionWordsFilter',
	#superclass : 'CoFilter',
	#instVars : [
		'words'
	],
	#category : 'NewTools-Spotter-Compleshion-Fetchers',
	#package : 'NewTools-Spotter-Compleshion',
	#tag : 'Fetchers'
}

{ #category : 'instance creation' }
StCompleshionWordsFilter class >> filterString: aString [

	^ self new
		  wordsOf: aString;
		  yourself
]

{ #category : 'instances' }
StCompleshionWordsFilter class >> instanceOnOrderedCollection [

	<sampleInstance>
	^ self filterString: 'OrderedCollection'
]

{ #category : 'testing' }
StCompleshionWordsFilter >> accepts: aCandidate [

	| name |
	name := aCandidate contents asString.
	^ words allSatisfy: [ :word | name includesSubstring: word caseSensitive: false ]
]

{ #category : 'testing' }
StCompleshionWordsFilter >> isLessNarrowThanCaseInsensitive: anotherFilter [

	^ false
]

{ #category : 'testing' }
StCompleshionWordsFilter >> isLessNarrowThanCaseSensitive: anotherFilter [

	^ false
]

{ #category : 'testing' }
StCompleshionWordsFilter >> isLessNarrowThanNegation: anotherFilter [

	^ false
]

{ #category : 'testing' }
StCompleshionWordsFilter >> isMoreNarrowThan: anotherFilter [
	"Never reuse what another filter let through: I do not only accept the names beginning with the text."

	^ false
]

{ #category : 'accessing' }
StCompleshionWordsFilter >> wordsOf: aString [
	"The words are separated by spaces or capitals."

	words := aString substrings flatCollect: [ :each | each splitCamelCase ]
]

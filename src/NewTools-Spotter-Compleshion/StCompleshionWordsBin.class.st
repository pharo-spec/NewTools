"
I hold the names containing all the words of the text, in any order and ignoring case: `DiskStore` for `store disk`. A text of one word is searched as a substring.

## Examples

```
StCompleshionWordsBin instanceOnMistypedDegree
```

## Usage

`StCompleshionResultSet>>addDefaultBins` creates me. See `CoResultBin` for the rest.
"
Class {
	#name : 'StCompleshionWordsBin',
	#superclass : 'CoResultBin',
	#instVars : [
		'text',
		'words'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'instances' }
StCompleshionWordsBin class >> instanceOnMistypedDegree [

	<sampleInstance>
	| bin |
	bin := self new.
	self addDemoEntriesTo: bin.
	^ bin
]

{ #category : 'testing' }
StCompleshionWordsBin >> accepts: anEntry for: aFilter [

	| name |
	name := anEntry contents asString.
	^ (self wordsOf: aFilter completionString) allSatisfy: [ :word | name includesSubstring: word caseSensitive: false ]
]

{ #category : 'adding' }
StCompleshionWordsBin >> add: anEntry for: aFilter [
	"Keep the shortest names first, the ones containing the text as typed coming before the ones containing only its words."

	| name rank |
	name := anEntry contents asString.
	rank := (name includesSubstring: aFilter completionString caseSensitive: false)
		        ifTrue: [ name size ]
		        ifFalse: [ name size + StCompleshionPrefixBin otherCasePenalty ].
	self insert: anEntry score: rank before: [ :score :other | score < other ]
]

{ #category : 'private' }
StCompleshionWordsBin >> wordsOf: aString [
	"Answer the words of aString, separated by spaces or capitals. The last answer is kept, because a query asks for the same words for each name."

	aString = text ifFalse: [
		text := aString.
		words := aString substrings flatCollect: [ :each | each splitCamelCase ] ].
	^ words
]

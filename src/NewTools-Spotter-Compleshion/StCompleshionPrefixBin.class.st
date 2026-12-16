"
I hold the names that begin with the text typed in Spotter, ignoring case. Unlike `CoBeginsWithBin`, which keeps the order of the fetchers, I put the shortest names first, so an exact name is the first result, and the names written in the same case before the others.

## Examples

```
StCompleshionPrefixBin instanceOnMistypedDegree
```

## Usage

`StCompleshionResultSet>>addDefaultBins` creates me. See `CoResultBin` for the rest.
"
Class {
	#name : 'StCompleshionPrefixBin',
	#superclass : 'CoBeginsWithBin',
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'accessing' }
StCompleshionPrefixBin class >> otherCasePenalty [
	"Larger than the size of any name, so that the names in another case come last."

	^ 10000
]

{ #category : 'adding' }
StCompleshionPrefixBin >> add: anEntry for: aFilter [
	"Keep the shortest names first, the names beginning with the token in the same case coming before all the others: capitals favour classes and packages, lowercase letters favour selectors."

	self insert: anEntry score: (self rankOf: anEntry for: aFilter) before: [ :rank :other | rank < other ]
]

{ #category : 'private' }
StCompleshionPrefixBin >> rankOf: anEntry for: aFilter [

	| name |
	name := anEntry contents asString.
	^ (name beginsWith: aFilter completionString)
		  ifTrue: [ name size ]
		  ifFalse: [ name size + self class otherCasePenalty ]
]

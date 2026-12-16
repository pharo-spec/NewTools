"
I hold the names close to the text typed in Spotter, such as `OrderedCollection` for `OrderdCollection`. Unlike `CoToleranceBin`, I always ignore case and I can be limited to the closest names with `farthestDistance:`.

## Examples

```
StCompleshionTypoBin instanceOnMistypedDegree
```

## Usage

`StCompleshionResultSet>>addDefaultBins` creates two of me: one for close typos, before the abbreviations, and one for the others, after them.

## Implementation Notes

- The tolerance rate is the one of `CoToleranceBin`: when it is disabled, I accept nothing.
"
Class {
	#name : 'StCompleshionTypoBin',
	#superclass : 'CoToleranceBin',
	#instVars : [
		'farthestDistance'
	],
	#category : 'NewTools-Spotter-Compleshion',
	#package : 'NewTools-Spotter-Compleshion'
}

{ #category : 'accessing' }
StCompleshionTypoBin >> farthestDistance: aNumber [
	"Reject the names with more than aNumber edits per typed letter (1 / 6: one typo in six letters)."

	farthestDistance := aNumber
]

{ #category : 'initialization' }
StCompleshionTypoBin >> initialize [

	super initialize.
	farthestDistance := 1
]

{ #category : 'private' }
StCompleshionTypoBin >> scoreOf: anEntry for: aFilter [
	"Case is always ignored, whatever the setting of the code editor."

	| distance |
	distance := self class scoreForCandidate: anEntry contents token: aFilter completionString caseSensitive: false.
	^ (distance isNil or: [ distance > farthestDistance ])
		  ifTrue: [ nil ]
		  ifFalse: [ distance ]
]

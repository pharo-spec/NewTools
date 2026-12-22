"
I accept the entries displayed with a text somewhere, ignoring case.

## Examples

```
StTextFilter instanceOnWindow
```

## Design Rationale

- I answer false to `isMoreNarrowThan:`: a fetcher must not narrow what another filter accepted, because I do not only accept the names beginning with the text.

## Usage

1. `StSpotterResultSet class>>on:matching:` creates me for the windows, the history and the menu.
2. The result set gives me to its fetcher inside a `CoBinsFilter`.

I do not change once created.
"
Class {
	#name : 'StTextFilter',
	#superclass : 'CoFilter',
	#instVars : [
		'text'
	],
	#category : 'NewTools-Spotter-Processors-Processors',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Processors'
}

{ #category : 'instances' }
StTextFilter class >> instanceOnWindow [

	<sampleInstance>
	^ self text: 'window'
]

{ #category : 'instance creation' }
StTextFilter class >> text: aString [

	^ self new
		  text: aString;
		  yourself
]

{ #category : 'testing' }
StTextFilter >> accepts: anEntry [

	^ anEntry displayString includesSubstring: text caseSensitive: false
]

{ #category : 'accessing' }
StTextFilter >> completionString [

	^ text
]

{ #category : 'testing' }
StTextFilter >> isLessNarrowThanCaseInsensitive: anotherFilter [

	^ false
]

{ #category : 'testing' }
StTextFilter >> isLessNarrowThanCaseSensitive: anotherFilter [

	^ false
]

{ #category : 'testing' }
StTextFilter >> isLessNarrowThanNegation: anotherFilter [

	^ false
]

{ #category : 'testing' }
StTextFilter >> isMoreNarrowThan: anotherFilter [
	"Never reuse what another filter let through: I do not only accept the names beginning with the text."

	^ false
]

{ #category : 'accessing' }
StTextFilter >> text: aString [

	text := aString
]

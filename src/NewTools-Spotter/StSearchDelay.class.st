"
I am the short pause between a letter typed in a search window and the search. `StSpotter` and `StPulse` share me, so that both wait the same way and for the same time.

## Examples

```
StSearchDelay instanceDefault
```

## Design Rationale

- A search for each letter would be lost work: only the last text of a burst of typing matters. Each request replaces the previous one, and only the last one runs.
- The duration is defined once, in `StSearchDelay class>>duration`.

## Usage

1. `StSpotterModel` and `StPulse` each create an instance, for one window.
2. They send me `afterPauseDo:` each time the text changes.
3. They send me `cancel` when a search must start at once (opening the window, changing page) or when the window closes.

I only wait. The block I run must itself schedule the search in the process of the window.
"
Class {
	#name : 'StSearchDelay',
	#superclass : 'Object',
	#instVars : [
		'lastRequest'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'accessing' }
StSearchDelay class >> duration [

	^ 200 milliSeconds
]

{ #category : 'instances' }
StSearchDelay class >> instanceDefault [

	<sampleInstance>
	^ self new
]

{ #category : 'scheduling' }
StSearchDelay >> afterPauseDo: aBlock [
	"Run aBlock after the pause, unless another request or a cancel comes in the meantime."

	| request |
	request := Object new.
	lastRequest := request.
	[
	self class duration wait.
	request == lastRequest ifTrue: [ aBlock value ] ] fork
]

{ #category : 'scheduling' }
StSearchDelay >> cancel [

	lastRequest := nil
]

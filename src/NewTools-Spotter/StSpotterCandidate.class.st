"
I am one result of a search: an entry (a `StEntry`, such as a class or a window), and the source that found it.

## Examples

```
StSpotterCandidate instanceOnObjectClass
```

## Design Rationale

- An entry does not know its source, because the same entry can come from several sources (the history and the code completion). Spotter needs the source to put the result under its header and to ask for the following ones.

## Usage

1. `StSpotterCandidatesList>>addCandidate:in:` creates me when a source finds an entry.
2. `StSpotter` receives me with `updateResultList:`, and shows me with a `StSpotterCandidatePresenter`. Pulse only uses the entries of the list.

I never change.
"
Class {
	#name : 'StSpotterCandidate',
	#superclass : 'Object',
	#instVars : [
		'entry',
		'source'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instance creation' }
StSpotterCandidate class >> entry: anEntry source: aSource [

	^ self new
		  setEntry: anEntry source: aSource;
		  yourself
]

{ #category : 'instances' }
StSpotterCandidate class >> instanceOnObjectClass [

	<sampleInstance>
	^ self entry: (StClassEntry on: Object) source: StHistorySource new
]

{ #category : 'accessing' }
StSpotterCandidate >> entry [

	^ entry
]

{ #category : 'testing' }
StSpotterCandidate >> matchesText: aString [

	^ entry isNotNil and: [ entry matchesText: aString ]
]

{ #category : 'printing' }
StSpotterCandidate >> printOn: aStream [

	super printOn: aStream.
	aStream
		nextPut: $(;
		print: entry;
		nextPut: $)
]

{ #category : 'initialization' }
StSpotterCandidate >> setEntry: anEntry source: aSource [

	entry := anEntry.
	source := aSource
]

{ #category : 'accessing' }
StSpotterCandidate >> source [

	^ source
]

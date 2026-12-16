"
This is the model used in StPulse. It searches the candidates with the sources of a page, and keeps these sources to answer the following candidates.
"
Class {
	#name : 'StPulseModel',
	#superclass : 'Object',
	#instVars : [
		'candidateList',
		'sources'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'private' }
StPulseModel >> allCandidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"

	^ self search: text in: aDockSpotterContext using: [ :source :context | source filterAllInContext: context ]
]

{ #category : 'private' }
StPulseModel >> candidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"

	^ self search: text in: aDockSpotterContext using: [ :source :context | source filterInContext: context ]
]

{ #category : 'private' }
StPulseModel >> newContextFor: text on: aCandidatesList [

	| stream |
	stream := StSpotterStream new
		          onAddedSelector: #addCandidate:in:;
		          receiver: aCandidatesList;
		          yourself.
	^ StSpotterContext new
		  stream: stream;
		  text: text;
		  search: text;
		  yourself
]

{ #category : 'accessing' }
StPulseModel >> nextCandidates [
	"Answer the candidates following the ones of the last search, empty at the end. Send it from the process that searches."

	| count |
	sources ifNil: [ ^ #(  ) ].
	count := candidateList candidates size.
	sources do: [ :each | each addNextEntries ].
	^ candidateList candidates asArray allButFirst: count
]

{ #category : 'private' }
StPulseModel >> search: text in: aDockSpotterContext using: aBlock [
	"Keep the sources and their list for stopSearch and nextCandidates."

	| list newSources context |
	list := candidateList := StSpotterCandidatesList new.
	newSources := sources := (self sourcesForContext: aDockSpotterContext) collect: [ :each | each new ].
	context := self newContextFor: text on: list.
	newSources do: [ :each | aBlock value: each value: context ].
	^ list candidates asArray
]

{ #category : 'private' }
StPulseModel >> sourcesForContext: aContext [

	^ aContext associatedSources
]

{ #category : 'searching' }
StPulseModel >> stopSearch [
	"Fetching all the candidates can take long: let the next search start."

	sources ifNotNil: [ sources do: [ :each | each stop ] ]
]

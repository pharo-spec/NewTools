"
This is the model used in StPulse. It searches the candidates with the processors of a page, and keeps these processors to answer the following candidates.
"
Class {
	#name : 'StPulseModel',
	#superclass : 'Object',
	#instVars : [
		'processors',
		'candidateList'
	],
	#category : 'NewTools-Pulse-Model',
	#package : 'NewTools-Pulse',
	#tag : 'Model'
}

{ #category : 'private' }
StPulseModel >> allCandidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"

	^ self search: text in: aDockSpotterContext using: [ :processor :context | processor filterAllInContext: context ]
]

{ #category : 'private' }
StPulseModel >> candidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"

	^ self search: text in: aDockSpotterContext using: [ :processor :context | processor filterInContext: context ]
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
	processors ifNil: [ ^ #(  ) ].
	count := candidateList candidates size.
	processors do: [ :each | each addNextEntries ].
	^ candidateList candidates asArray allButFirst: count
]

{ #category : 'private' }
StPulseModel >> processorsForContext: aContext [

	^ aContext associatedProcessors
]

{ #category : 'private' }
StPulseModel >> search: text in: aDockSpotterContext using: aBlock [
	"Keep the processors and their list for stopSearch and nextCandidates."

	| list newProcessors context |
	list := candidateList := StSpotterCandidatesList new.
	newProcessors := processors := (self processorsForContext: aDockSpotterContext) collect: [ :each | each new ].
	context := self newContextFor: text on: list.
	newProcessors do: [ :each | aBlock value: each value: context ].
	^ list candidates asArray
]

{ #category : 'searching' }
StPulseModel >> stopSearch [
	"Fetching all the candidates can take long: let the next search start."

	processors ifNotNil: [ processors do: [ :each | each stop ] ]
]

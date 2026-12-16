"
This is the model used in StPulse. 

whenCandidateAddedDo event is to give access to the added candidates to StPulse. See StPulse >> initialize for more info.
"
Class {
	#name : 'StPulseModel',
	#superclass : 'Object',
	#instVars : [
		'candidateAddedAction',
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
StPulseModel >> candidateAdded: ann [

	candidateAddedAction ifNil: [ ^ self ].
	candidateAddedAction value: ann candidate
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
		  step: self;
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
	"Keep the processors and their list for nextCandidates."

	| list context newProcessors |
	list := StSpotterCandidatesList new.
	list announcer when: StSpotterCandidateAdded send: #candidateAdded: to: self.
	context := self newContextFor: text on: list.
	newProcessors := (self processorsForContext: aDockSpotterContext) collect: [ :each | each new ].
	newProcessors do: [ :each | aBlock value: each value: context ].
	candidateList := list.
	processors := newProcessors.
	^ list candidates asArray
]

{ #category : 'private' }
StPulseModel >> whenCandidateAddedDo: aBlock [

	candidateAddedAction := aBlock
]

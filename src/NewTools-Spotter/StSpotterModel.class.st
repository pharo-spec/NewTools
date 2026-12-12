"
This is the model used in StSpotter. 

whenCandidateAddedDo event is to give access to the added candidates to StSpotter. See StSpotter >> initialize for more info.
"
Class {
	#name : 'StSpotterModel',
	#superclass : 'Object',
	#instVars : [
		'candidateAddedAction'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'class initialization' }
StSpotterModel class >> initialize [
	"StPulseModel is the former name of this class."

	self deprecatedAliases: #( #StPulseModel )
]

{ #category : 'private' }
StSpotterModel >> allCandidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"
	| candidateList stream context processor |
	
	candidateList := StSpotterCandidatesList new.
	candidateList announcer when: StSpotterCandidateAdded send: #candidateAdded: to: self.
	stream := StSpotterStream new 
		onAddedSelector: #addCandidate:in:;
		receiver: candidateList;
		yourself.

	context:= StSpotterContext new 
		stream: stream;
		text: text;
		search: text;
		yourself.

	(self processorsForContext: aDockSpotterContext) do: [ :each |
		processor := each new.
		processor filterAllInContext: context ].
	^ candidateList candidates asArray
]

{ #category : 'private' }
StSpotterModel >> candidateAdded: ann [

	candidateAddedAction ifNil: [ ^ self ].
	candidateAddedAction value: ann candidate
]

{ #category : 'private' }
StSpotterModel >> candidatesFor: text inContext: aDockSpotterContext [
	"contextSymbol can be #environment, #editors, #tools"
	| candidateList stream context processor |
	
	candidateList := StSpotterCandidatesList new.
	candidateList announcer when: StSpotterCandidateAdded send: #candidateAdded: to: self.
	stream := StSpotterStream new 
		onAddedSelector: #addCandidate:in:;
		receiver: candidateList;
		yourself.

	context:= StSpotterContext new 
		stream: stream;
		text: text;
		search: text;
		yourself.

	(self processorsForContext: aDockSpotterContext) do: [ :each |
		processor := each new.
		processor filterInContext: context ].
	^ candidateList candidates asArray
]

{ #category : 'private' }
StSpotterModel >> processorsForContext: aContext [

	^ aContext associatedProcessors
]

{ #category : 'private' }
StSpotterModel >> whenCandidateAddedDo: aBlock [

	candidateAddedAction := aBlock
]

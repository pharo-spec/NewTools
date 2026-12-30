"
Extends `MethodFinderSend` to support Finder UI operations for searching examples.

- Timeout execution.
- Logging errors.

"
Class {
	#name : 'StMethodFinderSend',
	#superclass : 'Message',
	#instVars : [
		'receiver'
	],
	#category : 'NewTools-Finder-Search',
	#package : 'NewTools-Finder',
	#tag : 'Search'
}

{ #category : 'accessing' }
StMethodFinderSend class >> receiver: r selector: s1 withArguments: args [

	^ self new
		receiver: r;
		selector: s1;
		arguments: args;
		yourself
]

{ #category : 'comparing' }
StMethodFinderSend >> = aStMethodFinderSend [

	^ self species == aStMethodFinderSend species
		and: [ receiver == aStMethodFinderSend receiver
		and: [ selector == aStMethodFinderSend selector
		and: [ arguments = aStMethodFinderSend arguments ] ] ]
]

{ #category : 'accessing' }
StMethodFinderSend >> children [
	^ Array empty
]

{ #category : 'copying' }
StMethodFinderSend >> copyTo: aWriteStream [ 

	aWriteStream << self selector
]

{ #category : 'comparing' }
StMethodFinderSend >> debug [

	| process suspendedContext debugSession |
	
	process := [ receiver perform: selector withArguments: arguments ] newProcess.
	suspendedContext := process suspendedContext.
	
	debugSession := (OupsDebugRequest newForContext: suspendedContext)
		process: process;
		label: 'debug it';
		submit;
		debugSession.
	3 timesRepeat: [ debugSession stepInto ]
]

{ #category : 'accessing' }
StMethodFinderSend >> displayIcon [

	^ self iconNamed: #page
]

{ #category : 'accessing' }
StMethodFinderSend >> evaluate [

	^ receiver perform: selector withArguments: arguments
]

{ #category : 'accessing' }
StMethodFinderSend >> evaluateWithTimeOut: anInteger [ 

	| runner result |

	"pay attention that this logic looks related to the error mentioned in
	StMethodFinderSend>>resultIn: expectedResult timeout: anInteger "
	runner := TKTLocalProcessTaskRunner new.
	runner 
		schedule: [ result := [ self evaluate ] 
			onErrorDo: [ :e | self handleError: e ] ] asTask
		timeout: anInteger milliSeconds.
	^ result

]

{ #category : 'accessing' }
StMethodFinderSend >> forFinderPreview: aSpCodePresenter [ 

	self flag: #toRemove.
	aSpCodePresenter 
		beForScripting;
		text: self previewText
]

{ #category : 'accessing' }
StMethodFinderSend >> handleError: e [

	StFinderSettings logErrorsToTranscript
		ifTrue: [ (self logInfo: e) traceNewLine ].
	StFinderSettings logErrorsToFile
		ifTrue: [ StFinderSettings logErrorFileReference 
			writeStreamDo: [ : stream | stream nextPutAll: (self logInfo: e) ] ].

]

{ #category : 'accessing' }
StMethodFinderSend >> hasBrowseAction [

	^ false
]

{ #category : 'testing' }
StMethodFinderSend >> hasChildren [

	^ false
]

{ #category : 'accessing' }
StMethodFinderSend >> hasHierarchyAction [

	^ false
]

{ #category : 'accessing' }
StMethodFinderSend >> hasImplementersAction [

	^ true
]

{ #category : 'accessing' }
StMethodFinderSend >> hasInheritanceAction [

	^ false
]

{ #category : 'accessing' }
StMethodFinderSend >> hasSendersAction [

	^ true
]

{ #category : 'accessing' }
StMethodFinderSend >> hasVersionsAction [

	^ false
]

{ #category : 'comparing' }
StMethodFinderSend >> hash [

	^ receiver hash bitXor: selector hash

]

{ #category : 'accessing' }
StMethodFinderSend >> implementersAction [

	SystemNavigation default browseAllImplementorsOf: self selector
]

{ #category : 'testing' }
StMethodFinderSend >> isClassResult [

	^ false
]

{ #category : 'testing' }
StMethodFinderSend >> isSelectorResult [

	^ true
]

{ #category : 'accessing' }
StMethodFinderSend >> logInfo: e [
	"Answer a <String> representing the error e to be logged"
	
	^ String streamContents: [ : stream |
		stream
			<< e class name;
			<< '[';
			<< e messageText;
			<< ']';
			space.
			self printOn: stream ]
]

{ #category : 'testing' }
StMethodFinderSend >> matches: aString [ 

	^ false
]

{ #category : 'accessing' }
StMethodFinderSend >> previewText [

	self flag: #toRemove.
	^ StFinderPresenter methodFinderExplanation
]

{ #category : 'printing' }
StMethodFinderSend >> printOn: aStream [

	aStream print: receiver.
	aStream space.
	arguments ifEmpty: [^ aStream nextPutAll: selector].
	arguments
		with: selector keywords
		do: [:arg :word |
				aStream nextPutAll: word asString.
				aStream space.
				aStream print: arg.
				aStream space ].
	aStream skip: -1
]

{ #category : 'accessing' }
StMethodFinderSend >> profile [

	^ self class environment
		at: #StProfilerPresenter
		ifPresent: [ :profilerClass |
			profilerClass new
				open;
				profileBlock: [ self evaluate ] displayCode: self printString ]
		ifAbsent: [ TimeProfiler spyOn: [ self evaluate ] ]
]

{ #category : 'accessing' }
StMethodFinderSend >> receiver [

	^ receiver
]

{ #category : 'accessing' }
StMethodFinderSend >> receiver: anObject [

	receiver := anObject
]

{ #category : 'accessing' }
StMethodFinderSend >> resultIn: expectedResult [

	[ [ ^ expectedResult = self evaluate ]
		onErrorDo: [ :anError | ^ false ] ]
			on: Deprecation
			do: [ :depr | ^ false ]
]

{ #category : 'accessing' }
StMethodFinderSend >> resultIn: expectedResult timeout: anInteger [

		[ ^ expectedResult = (self evaluateWithTimeOut: anInteger) ]
		onErrorDo: [ :anError | ^ false ] 

	"The following definition shows a bug in taskit related to task termination.
	It leads to a debugger opening after the search is done and presented to the user. 
	So I keep the comment here for further investigation. 
	self flag: #bug.
	https://github.com/pharo-project/pharo/issues/19656
	
	[ [ ^ expectedResult = (self evaluateWithTimeOut: anInteger) ]
		onErrorDo: [ :anError | ^ false ] ]
			on: Deprecation
			do: [ :depr | ^ false ]"
]

{ #category : 'accessing' }
StMethodFinderSend >> selectorForFinder [
	"Answer a <Symbol> with the receiver's selector for the Finder tool"

	^ self selector
]

{ #category : 'accessing' }
StMethodFinderSend >> sendersAction [

	self flag: #review. "StFinderSelectorResult>>sendersAction"
	SystemNavigation default
		browseSendersOf: self selector
		name: 'Senders of ' , self selector
		autoSelect: self selector
]

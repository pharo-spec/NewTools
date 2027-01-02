"
I wrap a CompiledMethod entry, and store its content printString, then later using OpalCompiler to compile it into an object when needed.
"
Class {
	#name : 'StHistoryMethodEntry',
	#superclass : 'StHistoryEntry',
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'visiting' }
StHistoryMethodEntry >> accept: aSpotter [

	aSpotter visitMethodEntry: self
]

{ #category : 'printing' }
StHistoryMethodEntry >> displayStringOn: aStream [

	aStream nextPutAll: self content selector
]

{ #category : 'accessing' }
StHistoryMethodEntry >> label [

	^ contentString 
]

{ #category : 'accessing' }
StHistoryMethodEntry >> packageName [
	"Nil when the method does not exist anymore."

	^ self content ifNotNil: [ :method | method package name ]
]

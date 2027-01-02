"
I wrap a Class or Trait entry, and store its content printString, then later using OpalCompiler to compile it into an object when needed.
"
Class {
	#name : 'StHistoryClassEntry',
	#superclass : 'StHistoryEntry',
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'visiting' }
StHistoryClassEntry >> accept: aSpotter [

	aSpotter visitClassEntry: self
]

{ #category : 'printing' }
StHistoryClassEntry >> displayStringOn: aStream [

	aStream nextPutAll: self content name
]

{ #category : 'accessing' }
StHistoryClassEntry >> packageName [
	"Nil when the class does not exist anymore."

	^ self content ifNotNil: [ :class | class package name ]
]

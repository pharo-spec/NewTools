"
I wrap a Class or Trait entry, and store its content printString, then later using OpalCompiler to compile it into an object when needed.
"
Class {
	#name : 'StHistoryClassEntry',
	#superclass : 'StHistoryEntry',
	#category : 'NewTools-Spotter-Entries',
	#package : 'NewTools-Spotter',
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

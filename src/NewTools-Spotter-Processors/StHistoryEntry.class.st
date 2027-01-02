"
I am an entry of the history of Pulse (`StPulseHistoryCollection`), made from the entry of a class, a method or a package.

I do not keep the content of that entry, only a string from which `content` finds it again. So the history does not keep alive a class or a method that was removed: `content` answers nil, and the history forgets me.

By default the string is the code that answers the content, such as `OrderedCollection` or `Object>>#printOn:`. A subclass can store something else by defining both `content:` and `content`.

The entries create me with `on:` in their `asHistoryEntry`.
"
Class {
	#name : 'StHistoryEntry',
	#superclass : 'StEntry',
	#instVars : [
		'contentString'
	],
	#category : 'NewTools-Spotter-Processors-Entries',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Entries'
}

{ #category : 'testing' }
StHistoryEntry class >> isAbstract [

	^ self == StHistoryEntry
]

{ #category : 'converting' }
StHistoryEntry >> asHistoryEntry [

	^ self
]

{ #category : 'accessing' }
StHistoryEntry >> categoryLabel [

	^ 'history'
]

{ #category : 'accessing' }
StHistoryEntry >> content [
	"Nil when the content does not exist anymore."

	^ [ OpalCompiler new evaluate: contentString ] onErrorDo: [ nil ]
]

{ #category : 'accessing' }
StHistoryEntry >> content: anObject [

	contentString := anObject printString
]

{ #category : 'accessing' }
StHistoryEntry >> contentString [

	^ contentString
]

{ #category : 'evaluating' }
StHistoryEntry >> doEvaluate [

	self content browse
]

{ #category : 'accessing' }
StHistoryEntry >> iconName [

	^ self content systemIconName
]

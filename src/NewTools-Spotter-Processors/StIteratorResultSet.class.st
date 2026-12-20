"
I am the results of an iterator, found when they are asked for. I understand the messages that `StSpotterSearch` sends to a `CoBinnedResultSet`, so that it handles every source in the same way.

## Examples

```
StIteratorResultSet instanceOnThreeNames
```

## Design Rationale

- The messages are the ones of `CoBinnedResultSet`: Spotter follows the API of the code completion.
- I only keep the iterators of Spotter usable behind these messages. A source that answers a `CoBinnedResultSet` does not need me.

## Usage

1. `StSpotterSource>>resultSetFor:` creates me for a query.
2. `StSpotterSearch` keeps me, and asks me for more results with `first:` while `hasMoreElements`.

I am mutable and belong to one search. Only one process can read me: most iterators are generators.
"
Class {
	#name : 'StIteratorResultSet',
	#superclass : 'Object',
	#instVars : [
		'iterator',
		'results'
	],
	#category : 'NewTools-Spotter-Processors-Iterators',
	#package : 'NewTools-Spotter-Processors',
	#tag : 'Iterators'
}

{ #category : 'instances' }
StIteratorResultSet class >> instanceOnThreeNames [

	<sampleInstance>
	^ self on: (StCollectionIterator on: #( 'Bag' 'Set' 'Array' ))
]

{ #category : 'instance creation' }
StIteratorResultSet class >> on: anIterator [

	^ self new
		  iterator: anIterator;
		  yourself
]

{ #category : 'fetching' }
StIteratorResultSet >> fetchAll [

	[ self hasMoreElements ] whileTrue: [ self fetchNext ]
]

{ #category : 'private' }
StIteratorResultSet >> fetchNext [
	"An iterator may answer nil although it was not at its end."

	iterator next ifNotNil: [ :element | results add: element ]
]

{ #category : 'accessing' }
StIteratorResultSet >> first: anInteger [
	"Answer the first anInteger results, or all of them when there are fewer. The ones already answered come first, in the same order."

	[ results size < anInteger and: [ self hasMoreElements ] ] whileTrue: [ self fetchNext ].
	^ results first: (anInteger min: results size)
]

{ #category : 'testing' }
StIteratorResultSet >> hasMoreElements [

	^ iterator atEnd not
]

{ #category : 'initialization' }
StIteratorResultSet >> initialize [

	super initialize.
	results := OrderedCollection new
]

{ #category : 'accessing' }
StIteratorResultSet >> iterator: anIterator [

	iterator := anIterator
]

{ #category : 'accessing' }
StIteratorResultSet >> results [

	^ results
]

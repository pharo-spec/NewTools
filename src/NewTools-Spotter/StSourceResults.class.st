"
I am what a search found in one source. I read a `StSpotterResultSet` and answer its Spotter entries page by page (`next:`), each one once. `entries` answers all the ones given so far.

## Examples

```
StSourceResults instanceOnThreeNames
```

## Design Rationale

- A result set can put a new result before others already shown. I only answer the new ones, so that nothing moves in the window.
- A result can have several entries, as a selector and its implementors: I keep the ones that do not fit in the page for the next one.

## Usage

`StSpotterSearch>>process` creates me for each source that the query concerns, and keeps me to continue the search.

I am mutable and belong to one search. Only one process can read me.

## Implementation Notes

- `CoBinnedResultSet>>first:` gives nothing new when its bins of approximate matches are full, even if names remain. I then send `fetchNext:`: otherwise a search of all the results would never end.

## Invariants and Assumptions

- The results are paginated: a page reads only the names it needs. Never read all the names to answer a page, not even to sort them: the order can only be the one of each page.
"
Class {
	#name : 'StSourceResults',
	#superclass : 'Object',
	#instVars : [
		'resultSet',
		'shown',
		'candidates',
		'pending',
		'entries'
	],
	#category : 'NewTools-Spotter-Model',
	#package : 'NewTools-Spotter',
	#tag : 'Model'
}

{ #category : 'instances' }
StSourceResults class >> instanceOnThreeNames [

	<sampleInstance>
	^ self on: StSpotterResultSet instanceOnThreeNames
]

{ #category : 'instance creation' }
StSourceResults class >> on: aResultSet [

	^ self new
		  resultSet: aResultSet;
		  yourself
]

{ #category : 'testing' }
StSourceResults >> atEnd [
	"A result can have no entry, such as a symbol that is not implemented: go on until there is one."

	[ pending isEmpty ] whileTrue: [
		candidates ifEmpty: [ self fetchCandidates ].
		candidates ifEmpty: [ ^ true ].
		pending addAll: (resultSet entriesFor: candidates removeFirst) ].
	^ false
]

{ #category : 'accessing' }
StSourceResults >> entries [
	"All the entries answered so far."

	^ entries
]

{ #category : 'private' }
StSourceResults >> fetchCandidates [
	"Read one page, never all the results. A result set stops fetching when it has many approximate matches, even if names remain: ask for the following ones when it gives nothing new. When it has no more, go on with the one that follows it."

	| new |
	[
		new := self notShown: (resultSet first: shown size + self pageSize).
		(new isEmpty and: [ resultSet hasMoreElements ]) ifTrue: [
			resultSet fetchNext: self pageSize.
			new := self notShown: resultSet results ].
		new isEmpty and: [ resultSet following isNotNil ] ] whileTrue: [ self resultSet: resultSet following ].
	shown addAll: new.
	candidates addAll: new
]

{ #category : 'initialization' }
StSourceResults >> initialize [

	super initialize.
	candidates := OrderedCollection new.
	pending := OrderedCollection new.
	entries := OrderedCollection new
]

{ #category : 'accessing' }
StSourceResults >> next: anInteger [
	"Answer the following entries, anInteger at most, without the ones already answered."

	| page |
	page := OrderedCollection new: anInteger.
	[ page size < anInteger and: [ self atEnd not ] ] whileTrue: [ page add: pending removeFirst ].
	entries addAll: page.
	^ page
]

{ #category : 'private' }
StSourceResults >> notShown: aCollection [
	"A result set can put a new result before others already answered."

	^ aCollection reject: [ :each | shown includes: each ]
]

{ #category : 'private' }
StSourceResults >> pageSize [
	"How many results to ask for at once. It is not the size of a page in the window: a result can have several entries."

	^ 20
]

{ #category : 'accessing' }
StSourceResults >> resultSet: aResultSet [

	resultSet := aResultSet.
	shown := IdentitySet new
]

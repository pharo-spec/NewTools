Class {
	#name : 'StSourceResultsTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StSourceResultsTest >> testEachPageReadsOnlyWhatItNeeds [
	"Also after the limit where a CoBinnedResultSet stops fetching: its bins after the first one have many results. Here the first bin accepts nothing, because the text is too short for it."

	| results limit read |
	limit := StSpotterResultSet approximateMatchesLimit.
	read := 0.
	results := StSourceResults on: ((StSpotterResultSet fetcher: (CoCollectionFetcher onCollection: (Generator on: [ :generator |
		               1 to: limit * 10 do: [ :each |
			               read := read + 1.
			               generator yield: (CoEntry contents: each printString node: nil) ] ])))
			            bins: {
				            CoToleranceBin new.
				            CoBeginsWithBin new };
			            filter: (CoCaseInsensitiveBeginsWithFilter filterString: '');
			            yourself).
	self assert: (results next: limit) size equals: limit.
	10 timesRepeat: [ self assert: (results next: 20) size equals: 20 ].
	self assert: read <= (limit + (12 * 20))
]

{ #category : 'tests' }
StSourceResultsTest >> testFollowingResultSetIsReadOnlyWhenNeeded [

	| following results |
	following := StSpotterResultSet on: #( 3 4 ).
	results := StSourceResults on: ((StSpotterResultSet on: #( 1 2 ))
		            following: following;
		            yourself).
	self assert: (results next: 2) asArray equals: #( 1 2 ).
	self assertEmpty: following results.
	self assert: (results next: 10) asArray equals: #( 3 4 ).
	self assert: results atEnd
]

{ #category : 'tests' }
StSourceResultsTest >> testNextResumesWhereItStopped [

	| results |
	results := StSourceResults on: (StSpotterResultSet on: (1 to: 50)).
	self assert: (results next: 30) asArray equals: (1 to: 30) asArray.
	self assert: (results next: 30) asArray equals: (31 to: 50) asArray.
	self assertEmpty: (results next: 30).
	self assert: results entries asArray equals: (1 to: 50) asArray
]

{ #category : 'tests' }
StSourceResultsTest >> testResultSetStoppingAtItsLimitGivesAllItsResults [
	"A CoBinnedResultSet stops fetching when its bins after the first one have many results. Here the first bin accepts nothing, because the text is too short for it."

	| resultSet count |
	count := StSpotterResultSet approximateMatchesLimit + 100.
	resultSet := (StSpotterResultSet fetcher:
		              (CoCollectionFetcher onCollection:
			               ((1 to: count) collect: [ :each | CoEntry contents: each printString node: nil ])))
		             bins: {
			             CoToleranceBin new.
			             CoBeginsWithBin new };
		             filter: (CoCaseInsensitiveBeginsWithFilter filterString: '');
		             yourself.
	self assert: ((StSourceResults on: resultSet) next: count * 2) size equals: count
]

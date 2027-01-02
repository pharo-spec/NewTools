Class {
	#name : 'StInspectionTest',
	#superclass : 'SpBaseTest',
	#instVars : [
		'inspectionClass',
		'presenter'
	],
	#category : 'NewTools-Inspector-Tests',
	#package : 'NewTools-Inspector-Tests'
}

{ #category : 'private' }
StInspectionTest >> itemsTableOf: anObject [

	^ anObject inspectionItems: (SpPresenterBuilder new
			   application: StPharoApplication current;
			   yourself)
]

{ #category : 'tests' }
StInspectionTest >> testItemsOfIntervalAreNotCopied [
	"A copy of a large interval can use all the memory."

	| interval |
	interval := 1 to: 10.
	self assert: (self itemsTableOf: interval) items identicalTo: interval
]

{ #category : 'tests' }
StInspectionTest >> testItemsOfIntervalCanBeSorted [
	"An interval cannot be sorted in place."

	| interval window |
	interval := 10 to: 1 by: -3.
	presenter := self itemsTableOf: interval.
	window := presenter open.
	[
	self assert: ((1 to: 4) collect: [ :index | presenter itemAt: index ]) equals: #( 10 7 4 1 ).
	"The Value column sorts by the text it shows."
	presenter clickOnColumnHeaderAt: 2.
	self assert: ((1 to: 4) collect: [ :index | presenter itemAt: index ]) equals: #( 1 10 4 7 ).
	self assert: presenter items identicalTo: interval ] ensure: [ window close ]
]

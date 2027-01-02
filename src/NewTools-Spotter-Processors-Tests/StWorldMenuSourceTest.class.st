Class {
	#name : 'StWorldMenuSourceTest',
	#superclass : 'StAbstractSourceTest',
	#category : 'NewTools-Spotter-Processors-Tests',
	#package : 'NewTools-Spotter-Processors-Tests'
}

{ #category : 'accessing' }
StWorldMenuSourceTest class >> resources [

	^ { SpWorldResource }
]

{ #category : 'asserting' }
StWorldMenuSourceTest >> assertResultsIncludesMenuEntry: aString [ 
	
	self assert: (candidates results anySatisfy: [:each | each content contents = aString ])
]

{ #category : 'asserting' }
StWorldMenuSourceTest >> denyResultsIncludesMenuEntry: aString [ 
	
	self assert: (candidates results noneSatisfy: [:each | each content contents = aString ])
]

{ #category : 'tests' }
StWorldMenuSourceTest >> source [

	^ StWorldMenuSource new
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testAnotherCategoryGivesNoMenuEntry [

	self runForText: '#win Save'.
	self assertQuantityOfResults: 0
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testEmptyQueryShowsResults [

	self runForText: ''.
	self assertResultsIncludesMenuEntry: 'Spotter'.

]

{ #category : 'tests' }
StWorldMenuSourceTest >> testFindAllInAnotherCategoryGivesNoMenuEntry [

	self runAllForText: '#win Save'.
	self assertQuantityOfResults: 0
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testMenuCategoryGivesMenuEntries [

	self runForText: '#menu Save'.
	self assertResultsIncludesMenuEntry: 'Save'
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testSearchingSaDoesNotIncludeIceberg [

	self runForText: 'sa'.
	self denyResultsIncludesMenuEntry: 'Iceberg'.

]

{ #category : 'tests' }
StWorldMenuSourceTest >> testSearchingSaIncludesSaveAndSaveAs [

	self runForText: 'sa'.
	self assertResultsIncludesMenuEntry: 'Save'.
	self assertResultsIncludesMenuEntry: 'Save as...'	
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testSearchingSpotterFindsTheCorrectEntry [

	self runForText: 'spotter'.
	self assertResultsIncludesMenuEntry: 'Spotter'
]

{ #category : 'tests' }
StWorldMenuSourceTest >> testSearchingVeDoesNotIncludeIceberg [

	self runForText: 've'.
	self denyResultsIncludesMenuEntry: 'Iceberg'.

]

{ #category : 'tests' }
StWorldMenuSourceTest >> testSearchingVeIncludesSaveAndSaveAs [

	self runForText: 'Ve'.
	self assertResultsIncludesMenuEntry: 'Save'.
	self assertResultsIncludesMenuEntry: 'Save as...'	
]

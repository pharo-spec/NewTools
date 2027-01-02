Class {
	#name : 'StRewriterRenrakuApplierTest',
	#superclass : 'TestCase',
	#instVars : [
		'factory'
	],
	#category : 'NewTools-RewriterTools-Tests-Backend',
	#package : 'NewTools-RewriterTools-Tests',
	#tag : 'Backend'
}

{ #category : 'running' }
StRewriterRenrakuApplierTest >> setUp [

	super setUp.
	factory := ClassFactoryForTestCase environment: self class environment
]

{ #category : 'running' }
StRewriterRenrakuApplierTest >> tearDown [

	factory ifNotNil: [ factory cleanUp ].
	super tearDown
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testCalculateChangesForClassesCombinesMultipleMatchesInOneMethod [

	| cls rule changes |
	cls := factory newClass.
	cls compile: 'doubleFoo: x x foo: 1. ^ x foo: 2'.
	rule := StRewriterRuleHolder new
		lhs: '`@x foo: `@arg';
		rhs: '`@x bar: `@arg';
		isRuleForMethod: false;
		yourself.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { cls }
		transformationRules: { rule }.

	self assert: changes size equals: 1.
	self assert: (changes first source includesSubstring: 'x bar: 1').
	self assert: (changes first source includesSubstring: 'x bar: 2')
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testCalculateChangesForClassesIgnoresTraitMethodsOnUsers [

	| trait cls rule changes |
	trait := factory newTrait.
	trait compile: 'fromTrait: x ^ x foo: 1'.
	cls := factory make: [ :aBuilder | aBuilder traitComposition: trait ].
	rule := StRewriterRuleHolder new
		lhs: '`@x foo: `@arg';
		rhs: '`@x bar: `@arg';
		isRuleForMethod: false;
		yourself.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { cls }
		transformationRules: { rule }.

	self assertEmpty: changes
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testCalculateChangesForClassesReturnsChangesForMatchingMethods [

	| rule changes |
	rule := StRewriterRuleHolder new
		lhs: '`@a + 1';
		rhs: '`@a + 2';
		isRuleForMethod: false;
		yourself.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { WriteStream }
		transformationRules: { rule }.

	self denyEmpty: changes.
	self assert: (changes allSatisfy: [ :each | each isKindOf: RBRefactoryChange ])
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testDefaultEngineApplierFindsClassSideMatchForSelectedClasses [

	| cls rule changes |
	cls := factory newClass.
	cls classSide compile: 'classOnlyMatch: x ^ x foo: 1'.
	rule := StRewriterRuleHolder new
		lhs: '`@x foo: `@arg';
		rhs: '`@x bar: `@arg';
		isRuleForMethod: false;
		yourself.

	changes := StRewriterAbstractApplier defaultEngineApplier
		calculateChangesForClasses: { cls }
		transformationRules: { rule }.

	self denyEmpty: changes.
	self assert: (changes allSatisfy: [ :each | each changeClass = cls classSide and: [ each selector = #classOnlyMatch: ] ])
]

Class {
	#name : 'StRewriterRenrakuApplierTest',
	#superclass : 'TestCase',
	#category : 'NewTools-RewriterTools-Tests-Backend',
	#package : 'NewTools-RewriterTools-Tests',
	#tag : 'Backend'
}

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

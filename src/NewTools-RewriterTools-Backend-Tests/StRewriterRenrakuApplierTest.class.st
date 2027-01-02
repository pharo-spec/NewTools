Class {
	#name : 'StRewriterRenrakuApplierTest',
	#superclass : 'TestCase',
	#category : 'NewTools-RewriterTools-Backend-Tests',
	#package : 'NewTools-RewriterTools-Backend-Tests'
}

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testExpressionRewriteRuleStillMatchesSubnodes [

	| ruleHolder changes |
	ruleHolder := StRewriterRuleHolder
		lhs: 'x'
		rhs: 'self x'
		isForMethod: false.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { Point >> #x }
		transformationRules: { ruleHolder }.

	self assert: changes size equals: 1.
	self assert: changes first selector equals: #x
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testGeneralExpressionRuleDoesNotMatchRootMethodNode [

	| ruleHolder changes |
	ruleHolder := StRewriterRuleHolder
		lhs: '`@x'
		rhs: '`@x'
		isForMethod: false.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { Point >> #x }
		transformationRules: { ruleHolder }.

	self assert: changes isNotEmpty
]

{ #category : 'tests' }
StRewriterRenrakuApplierTest >> testMethodRewriteRuleMatchesRootMethodNode [

	| ruleHolder changes |
	ruleHolder := StRewriterRuleHolder
		lhs: 'x ^ x'
		rhs: 'x ^ self x'
		isForMethod: true.

	changes := StRewriterRenrakuApplier
		calculateChangesForClasses: { Point >> #x }
		transformationRules: { ruleHolder }.

	self assert: changes size equals: 1.
	self assert: changes first selector equals: #x.
	self assert: (changes first source includesSubstring: '^ self x')
]

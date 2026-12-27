"
I test `stDisplayString`, the text that the inspector shows for an object.
"
Class {
	#name : 'StDisplayStringTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Inspector-Tests',
	#package : 'NewTools-Inspector-Tests'
}

{ #category : 'tests' }
StDisplayStringTest >> testString [

	| largeString expectedPrintString |
	largeString := String loremIpsum: 1001.
	expectedPrintString :=  '''' , (largeString truncateTo: 995) , '[..]'.

	self assert: 'test' stDisplayString equals: '''test'''.
	self assert: largeString stDisplayString equals: expectedPrintString
]

{ #category : 'tests' }
StDisplayStringTest >> testSymbol [

	| largeString largeSymbol expectedPrintSymbol |
	largeString := String loremIpsum: 1001.
	largeSymbol := largeString asSymbol.
	expectedPrintSymbol :=  '#''' , (largeString truncateTo: 994) , '[..]'.

	self assert: #test stDisplayString equals: '#test'.
	self assert: #'#test' stDisplayString equals: '#''#test'''.
	self assert: largeSymbol stDisplayString equals: expectedPrintSymbol
]

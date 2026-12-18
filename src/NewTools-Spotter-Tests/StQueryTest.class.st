Class {
	#name : 'StQueryTest',
	#superclass : 'TestCase',
	#category : 'NewTools-Spotter-Tests',
	#package : 'NewTools-Spotter-Tests'
}

{ #category : 'tests' }
StQueryTest >> testCategoriesAreSeparatedFromTheText [

	| query |
	query := StQuery from: ' #pack  Kernel  Model '.
	self assert: query searchingText equals: 'Kernel Model'.
	self assertCollection: query categoriesSelected equals: #( #pack )
]

{ #category : 'tests' }
StQueryTest >> testCategoryIsSelectedByItsFirstLetters [

	| query |
	query := StQuery from: '#pack Kernel'.
	self assert: (query selectsCategory: #Packages).
	self deny: (query selectsCategory: #Classes)
]

{ #category : 'tests' }
StQueryTest >> testMethodNameIsNotACategory [

	| query |
	query := StQuery from: 'Point >> #x'.
	self assert: query searchingText equals: 'Point >> #x'.
	self deny: query hasAnyCategory
]

{ #category : 'tests' }
StQueryTest >> testTogglingKeepsTheQueryAndItsText [

	| query toggled |
	query := StQuery from: 'Kernel'.
	toggled := query toggling: #Packages.
	self deny: query hasAnyCategory.
	self assert: toggled textInSearchBar equals: '#Packages Kernel'.
	self deny: (toggled toggling: #Packages) hasAnyCategory
]

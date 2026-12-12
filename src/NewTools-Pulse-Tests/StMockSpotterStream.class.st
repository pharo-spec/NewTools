Class {
	#name : 'StMockSpotterStream',
	#superclass : 'StSpotterStream',
	#category : 'NewTools-Pulse-Tests-Scripting-Mocks',
	#package : 'NewTools-Pulse-Tests',
	#tag : 'Scripting-Mocks'
}

{ #category : 'performing' }
StMockSpotterStream >> performSymbol: aSymbol withArguments: aCollection [
	self receiver perform: aSymbol withEnoughArguments: aCollection
]

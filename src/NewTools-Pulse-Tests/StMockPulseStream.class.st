Class {
	#name : 'StMockPulseStream',
	#superclass : 'StPulseStream',
	#category : 'NewTools-Pulse-Tests-Scripting-Mocks',
	#package : 'NewTools-Pulse-Tests',
	#tag : 'Scripting-Mocks'
}

{ #category : 'performing' }
StMockPulseStream >> performSymbol: aSymbol withArguments: aCollection [
	self receiver perform: aSymbol withEnoughArguments: aCollection
]

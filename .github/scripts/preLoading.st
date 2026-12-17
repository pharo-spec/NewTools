"Pulse moved to NewTools-Spotter. The image of the CI still has the old packages, and the old methods of the moved classes would stay after loading. Remove this script once the Pharo image has the new packages."
(Smalltalk tools hasToolNamed: #pulse) ifTrue: [ Smalltalk tools unregisterToolWithRole: #pulse ].
#( 'NewTools-Pulse-Tests' 'NewTools-Pulse' ) do: [ :name |
	PackageOrganizer default packageNamed: name ifPresent: [ :package | package removeFromSystem ] ]

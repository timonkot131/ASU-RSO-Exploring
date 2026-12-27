accessing
groups
	|items|
	client
		path: '/services/journal/gradebook/student-groups'.
	items := client withStreaming: [ | znStream |
			znStream := ZnCharacterReadStream on: client get.
			(NeoJSONReader on: znStream)
				mapInstVarsFor: AsuStudentGroup;
				nextListAs: AsuStudentGroup].
	^items collect: [:x | x connection: self].
as yet unclassified
= anObject
^((anObject isKindOf: AsuStudentGroup) or: [ (anObject isKindOf: StudentGroup) ]) ifTrue: [
	anObject name = self name
]
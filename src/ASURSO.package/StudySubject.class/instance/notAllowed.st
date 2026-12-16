as yet unclassified
notAllowed
|tbl|
tbl := self subjectTable.
    ^tbl students flatCollect: [ :st |
      tbl lessons flatCollect: [ :l | (l marks select: [ :m | m student id = st id ]) collect: [ :m | (Dictionary new at: #group put: subjectGrade studentGroup; at: #student put: m student; at: #lesson put: l; at: #mark put: m grade; yourself) ] thenSelect: [ :gr2 | (gr2 at: #mark) = 'Two' ] ] ]
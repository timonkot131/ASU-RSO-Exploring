connection
connect
	client 
		path: '/services/security/login';
		entity: ((ZnStringEntity type: 'application/json' asZnMimeType)
string: credentials asJson).
	client post.
connection
connect
	client 
		path: '/services/security/login';
		entity: ((ZnStringEntity type: (ZnMimeType applicationJson charSet: 'utf-8'))
string: credentials asJson).
	client post.
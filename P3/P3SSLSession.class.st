"
I am P3SSLSession.

I am an SSL session that knows in which run of the image it was created.

My handle is only valid during that run. After a saved image starts again, a new session can get the same handle. If I then destroyed my old handle, during finalization for example, I would break the connection of the new session.

See P3SecureSocketStream, that uses me.

  (P3Client url: 'psql://sven@localhost?sslmode=require') in: [ :client |
	  [ client isWorking ] ensure: [ client close ] ].
"
Class {
	#name : 'P3SSLSession',
	#superclass : 'ZdcPluginSSLSession',
	#instVars : [
		'imageSession'
	],
	#category : 'P3-Support',
	#package : 'P3',
	#tag : 'Support'
}

{ #category : 'initialization' }
P3SSLSession >> destroy [
	"Forget a handle from an earlier run of the image, it can belong to another session by now"
	
	imageSession == Smalltalk session
		ifFalse: [ handle := nil ].
	super destroy
]

{ #category : 'initialization' }
P3SSLSession >> initialize [
	super initialize.
	imageSession := Smalltalk session
]

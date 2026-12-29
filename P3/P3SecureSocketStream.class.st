"
I am P3SecureSocketStream.

I am the stream that P3Client uses for an SSL connection. My SSL session is a P3SSLSession, so that an image can be saved while I am connected.

  (P3Client url: 'psql://sven@localhost?sslmode=require') in: [ :client |
	  [ client isWorking. client connection ] ensure: [ client close ] ].
"
Class {
	#name : 'P3SecureSocketStream',
	#superclass : 'ZdcSecureSocketStream',
	#category : 'P3-Support',
	#package : 'P3',
	#tag : 'Support'
}

{ #category : 'accessing' }
P3SecureSocketStream >> sslSessionClass [
	^ P3SSLSession
]

#INCLUDE "PROTHEUS.CH"

Class LogRecord
	Data nIdentifier
	Data aTags
	Data nLevel
	Data nType
	Data cMessage
	Data aVars
	Data dDate
	Data cTime
	Data cUserId
	Data nThread
	Data nSeconds 
	
	Method New()
EndClass

Method New( aTags, nLevel, nType, cMessage, aVars, dDate, cTime, cUserId, nThread, nSeconds ) Class LogRecord
	Self:aTags			:= aTags
	Self:nLevel			:= nLevel
	Self:nType			:= nType
	Self:cMessage		:= cMessage
	Self:aVars			:= aVars
	Self:dDate			:= dDate
	Self:cTime			:= cTime
	Self:cUserId		:= cUserId
	Self:nThread		:= nThread
	Self:nSeconds		:= nSeconds
	Self:nIdentifier	:= -1
Return Self
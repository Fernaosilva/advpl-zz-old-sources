#include 'totvs.ch'

Class LogDBF
	Data cPath
	Data nHandle
	Data cDBF
	
	Method New()
	Method CreateTableStruct()
	Method Log()
	Method HasParValue()
	Method GetParValue()
	Method OpenDBF()
	Method WriteLog()
	Method CloseDBF()
	Method Import()
	Method IsFisical()
EndClass

Method New(cPath) Class LogDBF
	Self:cPath		:= cPath
	Self:nHandle	:= 0
	Self:cDBF		:= GetPvProfString("LOGMANAGER", "PATH", "LOG_LOJA"+GetDBExtension(), GetAdv97())
Return

Method CreateTableStruct() Class LogDBF
	Local aTableStruct := {}    // Array com a estrutura da tabela temporaria
	
	Aadd(aTableStruct,{"DLOG_LEVEL"	,"C",20	,0})
	Aadd(aTableStruct,{"DLOG_TYPE"	,"C",20	,0})
	Aadd(aTableStruct,{"DLOG_DATE"	,"D",8	,0})
	Aadd(aTableStruct,{"DLOG_HOUR"	,"C",8	,0})
	Aadd(aTableStruct,{"DLOG_USER"	,"C",20	,0})
	Aadd(aTableStruct,{"DLOG_THRD"	,"C",6	,0})
	Aadd(aTableStruct,{"DLOG_SECS"	,"C",8	,0})
	Aadd(aTableStruct,{"DLOG_MSG"	,"C",250,0})
	Aadd(aTableStruct,{"DLOG_TAGS"	,"C",250,0})
	Aadd(aTableStruct,{"DLOG_VARS"	,"C",250,0})
	Aadd(aTableStruct,{"DLOG_MARK"	,"C",2	,0})
	
Return aTableStruct

Method Log( oLogRecord ) Class LogDBF
	While !GlbLock("LogDBF")
	End
	Self:OpenDBF()
	Self:WriteLog( oLogRecord )
	Self:CloseDBF()
	GlbUnLock("LogDBF")
Return

Method OpenDBF() Class LogDBF
	Local aTableStruct 	:= {}                                        // Array com a estrutura da tabela
	Local cFileName		:= SubStr(Self:cDBF,1,At(".",Self:cDBF)-1)   // Nome do arquivo                                                     `
	
	/*
		Se não existir o arquivo ou o tamanho dele for zero, inicia com o conteúdo básico
	 */
	If !File(Self:cPath)
		While At("\" , cFileName) > 0
			cFileName := SubStr(cFileName,At("\" , cFileName)+1)
		End
		aTableStruct := Self:CreateTableStruct()
		DbCreate(cFileName,aTableStruct,__LOCALDRIVER)
		DbUseArea(.T.,__LOCALDRIVER,Self:cDBF,"DLOG",.T.,.F.)
		DbCreateIndex(cFileName, "Dtos(DLOG_DATE)+DLOG_HOUR+DLOG_SECS+DLOG_USER",{||DLOG_DATE+DLOG_HOUR+DLOG_SECS+DLOG_USER})
		DbSetIndex(cFileName)
	Else
		DbUseArea(.T.,__LOCALDRIVER,Self:cDBF,"DLOG",.T.,.F.)
	EndIf
	
Return

Method WriteLog( oLogRecord ) Class LogDBF
	Local nCount	:= 0      // Contador
	Local cTags		:= ""     // Tags que serao gravadas
	Local cVars		:= ""     // Variaveis que serao gravadas
	
	RecLock("DLOG",.T.)
	Replace DLOG_DATE 	with oLogRecord:dDate
	Replace DLOG_HOUR 	with oLogRecord:cTime
	Replace DLOG_LEVEL	with oLogLevels:GetName( oLogRecord:nLevel )
	Replace DLOG_TYPE 	with oLogTypes:GetName( oLogRecord:nType )
	Replace DLOG_MSG  	with oLogRecord:cMessage
	Replace DLOG_SECS 	with AllTrim(Str(oLogRecord:nSeconds))
	Replace DLOG_USER 	with oLogRecord:cUserID
	Replace DLOG_THRD 	with AllTrim(Str(oLogRecord:nThread))
		
	If Len(oLogRecord:aTags) > 0
		For nCount := 1 To Len(oLogRecord:aTags)
			If nCount > 1
				cTags += ","
			EndIf
			cTags += oLogRecord:aTags[nCount]
		Next
	EndIf
	
	Replace DLOG_TAGS 	with cTags
	
	If ValType(oLogRecord:aVars) <> "U"
		If Len(oLogRecord:aVars) > 0   			
			For nCount := 1 To Len(oLogRecord:aVars)
				If nCount > 1
					cVars += ","
				EndIf
				cVars += oLogRecord:aVars[nCount]
			Next
		EndIf
	EndIf	
	
	Replace DLOG_VARS 	with cVars
	DLOG->(MsUnLock())	
		
Return

Method CloseDBF() Class LogDBF
	DbCloseArea("DLOG")
Return             

Method IsFisical() Class LogDBF
Return .T. 

Method HasParValue() Class LogDBF
Return .T.

Method GetParValue() Class LogDBF
Return Self:cPath
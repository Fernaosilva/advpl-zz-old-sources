#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ__WSACA730บAutor  ณFernando Salvatori  บ Data ณ 14/01/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizado na compilacao e geracao do patch do produtoบฑฑ
ฑฑบ          ณpois nao ้h possivel gerar patch sem ter uma funcao no PRW  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function __WSACA730()
Return Nil

/* ===============================================================================
WSDL Location    http://10.113.0.16:83/ws/ACAA730.apw?WSDL
Gerado em        06/06/05 18:18:02
Observa็๕es      C๓digo-Fonte gerado por ADVPL WSDL Client 1.031203
                 Altera็๕es neste arquivo podem causar funcionamento incorreto
                 e serใo perdidas caso o c๓digo-fonte seja gerado novamente.
=============================================================================== */

/* -------------------------------------------------------------------------------
WSDL Service WSACAA730
------------------------------------------------------------------------------- */

#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://henrique/ws/ACAA730.apw?WSDL
Gerado em        06/15/05 19:41:29
Observa็๕es      C๓digo-Fonte gerado por ADVPL WSDL Client 1.041104
                 Altera็๕es neste arquivo podem causar funcionamento incorreto
                 e serใo perdidas caso o c๓digo-fonte seja gerado novamente.
=============================================================================== */

/* -------------------------------------------------------------------------------
WSDL Service WSACAA730
------------------------------------------------------------------------------- */

WSCLIENT WSACAA730

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD PUTFINISHGRADE

	WSDATA   _URL                      AS String
	WSDATA   cRANUMBER                 AS string
	WSDATA   cCOURSECODE               AS string
	WSDATA   cSUBJECTCODE              AS string
	WSDATA   cCLASSCODE                AS string
	WSDATA   cPUTFINISHGRADERESULT     AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSACAA730
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O C๓digo-Fonte Client atual requer os executแveis do Protheus Build [7.00.050228P] ou superior. Atualize o Protheus ou gere o C๓digo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSACAA730
Return

WSMETHOD RESET WSCLIENT WSACAA730
	::cRANUMBER          := NIL 
	::cCOURSECODE        := NIL 
	::cSUBJECTCODE       := NIL 
	::cCLASSCODE         := NIL 
	::cPUTFINISHGRADERESULT := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSACAA730
Local oClone := WSACAA730():New()
	oClone:_URL          := ::_URL 
	oClone:cRANUMBER     := ::cRANUMBER
	oClone:cCOURSECODE   := ::cCOURSECODE
	oClone:cSUBJECTCODE  := ::cSUBJECTCODE
	oClone:cCLASSCODE    := ::cCLASSCODE
	oClone:cPUTFINISHGRADERESULT := ::cPUTFINISHGRADERESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method PUTFINISHGRADE of Service WSACAA730
------------------------------------------------------------------------------- */

WSMETHOD PUTFINISHGRADE WSSEND cRANUMBER,cCOURSECODE,cSUBJECTCODE,cCLASSCODE WSRECEIVE cPUTFINISHGRADERESULT WSCLIENT WSACAA730
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<PUTFINISHGRADE xmlns="http://henrique/WS/">'
cSoap += WSSoapValue("RANUMBER", ::cRANUMBER, cRANUMBER , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("COURSECODE", ::cCOURSECODE, cCOURSECODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SUBJECTCODE", ::cSUBJECTCODE, cSUBJECTCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLASSCODE", ::cCLASSCODE, cCLASSCODE , "string", .T. , .F., 0 ) 
cSoap += "</PUTFINISHGRADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://henrique/WS/PUTFINISHGRADE",; 
	"DOCUMENT","http://henrique/WS/",,"1.031217",; 
	"http://henrique/WS/ACAA730.apw")

::Init()
::cPUTFINISHGRADERESULT :=  WSAdvValue( oXmlRet,"_PUTFINISHGRADERESPONSE:_PUTFINISHGRADERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

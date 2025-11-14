#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSTIMEKEEP.apw?WSDL
Gerado em        10/16/08 10:19:52
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _KOOPXMN ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSTIMEKEEP
------------------------------------------------------------------------------- */

WSCLIENT WSWSTIMEKEEP

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ALTTIMEK
	WSMETHOD EXCTIMEK
	WSMETHOD INCTIMEK

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cCODIGO                   AS string
	WSDATA   cNOME                     AS string
	WSDATA   cSOBRENOME                AS string
	WSDATA   cNMADOTADO                AS string
	WSDATA   cEMAIL                    AS string
	WSDATA   cSIGLA                    AS string
	WSDATA   cCLASSE                   AS string
	WSDATA   cLOCALIDADE               AS string
	WSDATA   cCATEGORIA                AS string
	WSDATA   cDEPTO                    AS string
	WSDATA   cPRATICA                  AS string
	WSDATA   cPERMCUSTO                AS string
	WSDATA   cDTENTRADA                AS string
	WSDATA   cDTSAIDA                  AS string
	WSDATA   cDTINICIAL                AS string
	WSDATA   nVLRTETO                  AS float
	WSDATA   nQTDADIANT                AS integer
	WSDATA   lALTTIMEKRESULT           AS boolean
	WSDATA   lEXCTIMEKRESULT           AS boolean
	WSDATA   lINCTIMEKRESULT           AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSTIMEKEEP
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070309A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSTIMEKEEP
Return

WSMETHOD RESET WSCLIENT WSWSTIMEKEEP
	::cUSERCODE          := NIL 
	::cCODIGO            := NIL 
	::cNOME              := NIL 
	::cSOBRENOME         := NIL 
	::cNMADOTADO         := NIL 
	::cEMAIL             := NIL 
	::cSIGLA             := NIL 
	::cCLASSE            := NIL 
	::cLOCALIDADE        := NIL 
	::cCATEGORIA         := NIL 
	::cDEPTO             := NIL 
	::cPRATICA           := NIL 
	::cPERMCUSTO         := NIL 
	::cDTENTRADA         := NIL 
	::cDTSAIDA           := NIL 
	::cDTINICIAL         := NIL 
	::nVLRTETO           := NIL 
	::nQTDADIANT         := NIL 
	::lALTTIMEKRESULT    := NIL 
	::lEXCTIMEKRESULT    := NIL 
	::lINCTIMEKRESULT    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSTIMEKEEP
Local oClone := WSWSTIMEKEEP():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cCODIGO       := ::cCODIGO
	oClone:cNOME         := ::cNOME
	oClone:cSOBRENOME    := ::cSOBRENOME
	oClone:cNMADOTADO    := ::cNMADOTADO
	oClone:cEMAIL        := ::cEMAIL
	oClone:cSIGLA        := ::cSIGLA
	oClone:cCLASSE       := ::cCLASSE
	oClone:cLOCALIDADE   := ::cLOCALIDADE
	oClone:cCATEGORIA    := ::cCATEGORIA
	oClone:cDEPTO        := ::cDEPTO
	oClone:cPRATICA      := ::cPRATICA
	oClone:cPERMCUSTO    := ::cPERMCUSTO
	oClone:cDTENTRADA    := ::cDTENTRADA
	oClone:cDTSAIDA      := ::cDTSAIDA
	oClone:cDTINICIAL    := ::cDTINICIAL
	oClone:nVLRTETO      := ::nVLRTETO
	oClone:nQTDADIANT    := ::nQTDADIANT
	oClone:lALTTIMEKRESULT := ::lALTTIMEKRESULT
	oClone:lEXCTIMEKRESULT := ::lEXCTIMEKRESULT
	oClone:lINCTIMEKRESULT := ::lINCTIMEKRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ALTTIMEK of Service WSWSTIMEKEEP
------------------------------------------------------------------------------- */

WSMETHOD ALTTIMEK WSSEND cUSERCODE,cCODIGO,cNOME,cSOBRENOME,cNMADOTADO,cEMAIL,cSIGLA,cCLASSE,cLOCALIDADE,cCATEGORIA,cDEPTO,cPRATICA,cPERMCUSTO,cDTENTRADA,cDTSAIDA,cDTINICIAL,nVLRTETO,nQTDADIANT WSRECEIVE lALTTIMEKRESULT WSCLIENT WSWSTIMEKEEP
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ALTTIMEK xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NOME", ::cNOME, cNOME , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SOBRENOME", ::cSOBRENOME, cSOBRENOME , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NMADOTADO", ::cNMADOTADO, cNMADOTADO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("EMAIL", ::cEMAIL, cEMAIL , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SIGLA", ::cSIGLA, cSIGLA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLASSE", ::cCLASSE, cCLASSE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOCALIDADE", ::cLOCALIDADE, cLOCALIDADE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CATEGORIA", ::cCATEGORIA, cCATEGORIA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DEPTO", ::cDEPTO, cDEPTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PRATICA", ::cPRATICA, cPRATICA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PERMCUSTO", ::cPERMCUSTO, cPERMCUSTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTENTRADA", ::cDTENTRADA, cDTENTRADA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTSAIDA", ::cDTSAIDA, cDTSAIDA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTINICIAL", ::cDTINICIAL, cDTINICIAL , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRTETO", ::nVLRTETO, nVLRTETO , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("QTDADIANT", ::nQTDADIANT, nQTDADIANT , "integer", .T. , .F., 0 ) 
cSoap += "</ALTTIMEK>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/ALTTIMEK",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTIMEKEEP.apw")

::Init()
::lALTTIMEKRESULT    :=  WSAdvValue( oXmlRet,"_ALTTIMEKRESPONSE:_ALTTIMEKRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCTIMEK of Service WSWSTIMEKEEP
------------------------------------------------------------------------------- */

WSMETHOD EXCTIMEK WSSEND cUSERCODE,cCODIGO WSRECEIVE lEXCTIMEKRESULT WSCLIENT WSWSTIMEKEEP
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCTIMEK xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += "</EXCTIMEK>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCTIMEK",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTIMEKEEP.apw")

::Init()
::lEXCTIMEKRESULT    :=  WSAdvValue( oXmlRet,"_EXCTIMEKRESPONSE:_EXCTIMEKRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method INCTIMEK of Service WSWSTIMEKEEP
------------------------------------------------------------------------------- */

WSMETHOD INCTIMEK WSSEND cUSERCODE,cCODIGO,cNOME,cSOBRENOME,cNMADOTADO,cEMAIL,cSIGLA,cCLASSE,cLOCALIDADE,cCATEGORIA,cDEPTO,cPRATICA,cPERMCUSTO,cDTENTRADA,cDTSAIDA,cDTINICIAL,nVLRTETO,nQTDADIANT WSRECEIVE lINCTIMEKRESULT WSCLIENT WSWSTIMEKEEP
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCTIMEK xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NOME", ::cNOME, cNOME , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SOBRENOME", ::cSOBRENOME, cSOBRENOME , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NMADOTADO", ::cNMADOTADO, cNMADOTADO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("EMAIL", ::cEMAIL, cEMAIL , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SIGLA", ::cSIGLA, cSIGLA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLASSE", ::cCLASSE, cCLASSE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOCALIDADE", ::cLOCALIDADE, cLOCALIDADE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CATEGORIA", ::cCATEGORIA, cCATEGORIA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DEPTO", ::cDEPTO, cDEPTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PRATICA", ::cPRATICA, cPRATICA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PERMCUSTO", ::cPERMCUSTO, cPERMCUSTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTENTRADA", ::cDTENTRADA, cDTENTRADA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTSAIDA", ::cDTSAIDA, cDTSAIDA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTINICIAL", ::cDTINICIAL, cDTINICIAL , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRTETO", ::nVLRTETO, nVLRTETO , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("QTDADIANT", ::nQTDADIANT, nQTDADIANT , "integer", .T. , .F., 0 ) 
cSoap += "</INCTIMEK>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/INCTIMEK",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTIMEKEEP.apw")

::Init()
::lINCTIMEKRESULT    :=  WSAdvValue( oXmlRet,"_INCTIMEKRESPONSE:_INCTIMEKRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL

Return .T.




#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSTIMEKEEP| Autor ³Roberto Vagner	        ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela inclusao,alteracao e exclusao   ³±±
±±³          ³ dos Timekeepers.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

WSSERVICE WSTIMEKEEP  DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode   	AS String //(Aguardando definicao)
	WSDATA Codigo			As String
	WSDATA Nome				As String
	WSDATA Sobrenome		As String	
	WSDATA NmAdotado		As String
	WSDATA Email			As String	
	WSDATA Sigla			As String		
	WSDATA Classe			As String			
	WSDATA Localidade		As String			
	WSDATA Categoria		As String			
	WSDATA Depto			As String						
	WSDATA Pratica			As String						
	WSDATA PermCusto		As String							
	WSDATA DtEntrada		As String							
	WSDATA DtSaida			As String							
	WSDATA DtInicial		As String									
	WSDATA VlrTeto			As Float			
	WSDATA QtdAdiant		As Integer 				
	WSDATA lInclui			As Boolean
	WSDATA lAltera			As Boolean
	WSDATA lExclui			As Boolean
	
	
	WSMETHOD INCTIMEK  	DESCRIPTION 'Inclusão dos Timekeepers.'
	WSMETHOD ALTTIMEK  	DESCRIPTION 'Alteracao dos Timekeepers.'
	WSMETHOD EXCTIMEK  	DESCRIPTION 'Exclusão dos Timekeepers.'

ENDWSSERVICE 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCTIMEK  |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao dos Tipos Timekeepers                               ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                             .               ³±±
±±³          ³.T.-Atualizado .F.-Nao atualizado                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD INCTIMEK WSRECEIVE UserCode,Codigo,Nome,Sobrenome,NmAdotado,Email,Sigla,Classe,Localidade,Categoria,Depto,Pratica,PermCusto,DtEntrada,DtSaida,DtInicial,VlrTeto,QtdAdiant WSSEND lInclui WSSERVICE WSTIMEKEEP  //(Definicao referente a autenticacao do usuario)

// Local nSaveSx8	:= GetSx8Len()
Local aArea		:= GetArea()
Local lRet		:=.T.
Local nX		:= 0
Local nI		:= 0
Local aTimek	:= {}
Local aBusque	:= {}
Local aErros		:= {}
Local cCODTMK	:= ""
Local nAux		:= 0
Local cLoc, cDep, cPra, cCat

dbSelectArea("FSA")

If PrtChkUser(UserCode,"WSTIMEKEEP","INCTIMEK") //Verificar com Denis a publicacao para associar ao usuario 

    dbSelectArea("FSA")
	FSA->(DbSetOrder(1))
	cCODTMK := PadR(Codigo,Len(FSA->FSA_CODIGO))

	If !FSA->(DbSeek(xFilial("FSA") + cCODTMK  ))

        cLoc := iif( empty(Localidade) , "0001",   strzero( val(Localidade),TamSx3("FSA_LOCAL")[1]  )   )
        cDep := iif( empty(Depto)      , "0001",   strzero( val(Depto),     TamSx3("FSA_DEPTO")[1]  )   )
        cPra := iif( empty(Pratica)    , "0001",   strzero( val(Pratica),   TamSx3("FSA_ARPRPR")[1] )   )
        cCat := iif( empty(Categoria)  , "0001",   strzero( val(Categoria), TamSx3("FSA_CATEG")[1]  )   )

		aadd(aTimek,{"FSA_CODIGO" ,cCODTMK	,})					
		aadd(aTimek,{"FSA_NOME"   ,PadR(Nome      ,  Len(FSA->FSA_NOME))  , })					
		aadd(aTimek,{"FSA_SOBREN" ,PadR(Sobrenome ,  Len(FSA->FSA_SOBREN)), })					
		aadd(aTimek,{"FSA_APELID" ,PadR(NmAdotado ,  Len(FSA->FSA_APELID)), })					
		aadd(aTimek,{"FSA_EMAIL"  ,PadR(Email     ,  Len(FSA->FSA_EMAIL)) , })													
		aadd(aTimek,{"FSA_SIGLA"  ,PadR(Sigla     ,  Len(FSA->FSA_SIGLA)) , })													
		aadd(aTimek,{"FSA_CLASSE" ,alltrim(Classe),		})													
		aadd(aTimek,{"FSA_LOCAL"  ,cLoc		,})													
		aadd(aTimek,{"FSA_CATEG"  ,cCat		,})													
		aadd(aTimek,{"FSA_DEPTO"  ,cDep		,})													
		aadd(aTimek,{"FSA_ARPRPR" ,cPra		,})													
		aadd(aTimek,{"FSA_PERCUS" ,alltrim(PermCusto)	,})													
		aadd(aTimek,{"FSA_DTENTR" ,DtEntrada	,})													
		aadd(aTimek,{"FSA_DTSAI"  ,DtSaida		,})													
		aadd(aTimek,{"FSA_VIGINI" ,DtInicial	,})													
		aadd(aTimek,{"FSA_TETOAD" ,VlrTeto		,})													
		aadd(aTimek,{"FSA_QTDEAD" ,QtdAdiant	,})																																			
	
/*Aadd(aTimek,{	{"FSA_CODIGO"	        ,PadR(cCODTMK,Len(FSA->FSA_CODIGO))	,Nil},;
					{"FSA_NOME"    	    ,PadR(Nome,Len(FSA->FSA_NOME))			,Nil},;
					{"FSA_SOBREN"		,PadR(Sobrenome,Len(FSA->FSA_SOBREN))	,Nil},;
					{"FSA_APELID"   	,PadR(NmAdotado,Len(FSA->FSA_APELID))	,Nil},;
					{"FSA_EMAIL"		,PadR(Email,Len(FSA->FSA_EMAIL))		,Nil},;
					{"FSA_SIGLA"   		,PadR(Sigla,Len(FSA->FSA_SIGLA))		,Nil},;
					{"FSA_CLASSE"   	,PadR(Classe,Len(FSA->FSA_CLASSE))		,Nil},;
					{"FSA_LOCAL"   		,PadR(Localidade,Len(FSA->FSA_LOCAL))	,Nil},;
					{"FSA_CATEG"   		,PadR(Categoria,Len(FSA->FSA_CATEG))	,Nil},;															
					{"FSA_DEPTO"   		,PadR(Depto,Len(FSA->FSA_DEPTO))		,Nil},;																				
					{"FSA_ARPRPR"   	,PadR(Pratica,Len(FSA->FSA_ARPRPR))		,Nil},;																				
					{"FSA_PERCUS"   	,PadR(PermCusto,Len(FSA->FSA_PERCUS))	,Nil},;																				
					{"FSA_DTENTR"		,AtDateFormat(DtEntrada)				,Nil},;
					{"FSA_DTSAI"  		,AtDateFormat(DtSaida)					,Nil},;
					{"FSA_VIGINI" 		,AtDateFormat(DtInicial )				,Nil},;
					{"FSA_TETOAD"  	,VlrTeto									,Nil},;
					{"FSA_QTDEAD"  	,QtdAdiant									,Nil}})	*/
/*	Aadd(aTimek,{"FSA_CODIGO"	,"00001023"				,Nil},;
					{"FSA_NOME"    	,"Roberto"			,Nil},;
					{"FSA_SOBREN"		,"Gomes"		,Nil},;
					{"FSA_APELID"   	,"Vagner"		,Nil},;
					{"FSA_EMAIL"		,"teste@"		,Nil},;
					{"FSA_SIGLA"   	,"RVG"				,Nil},;
					{"FSA_CLASSE"   	,"1"			,Nil},;
					{"FSA_LOCAL"   	,"0001"				,Nil},;
					{"FSA_CATEG"   	,"6002"				,Nil},;															
					{"FSA_DEPTO"   	,"0001"				,Nil},;																				
					{"FSA_ARPRPR"   	,"0101"			,Nil},;																				
					{"FSA_PERCUS"   	,"1"			,Nil},;																				
					{"FSA_DTENTR"		,AtDateFormat("20080506")		,Nil},;
					{"FSA_VIGINI" 		,AtDateFormat("20080506" )		,Nil},;
					{"FSA_TETOAD"  	,100.00								,Nil},;
					{"FSA_QTDEAD"  	,5									,Nil})		 */
					
			lMsErroAuto := .F. 	
	
//		aTimek := WsAutoOpc(aTimek)
//		Mata030(aCustomer,5)
//		GAVA005(aTimek,3)
//		MSExecAuto({|x,y| GAVA005(x,y)},aTimek,3) // 3 = incluir;4=Altera;5=Exclui

//		Tabelas envolvidas com o codigo TimeKeeper        
			AAdd(aBusque,{"FSE", 1  , xFilial("FSE")+ aTimek[8][2] , "Localidade"   })  // Localidade
			AAdd(aBusque,{"FSJ", 1  , xFilial("FSJ")+ aTimek[9][2] , "Categoria"    })  // Categoria
			AAdd(aBusque,{"FSV", 1  , xFilial("FSV")+ aTimek[10][2], "Departamento" })  // Departamento
			AAdd(aBusque,{"FSF", 1  , xFilial("FSF")+ aTimek[11][2], "Area Pratica" })  // Area pratica
	
			aAreaAux := GetArea()

			For nI := 1 To Len(aBusque)
				dbSelectArea(aBusque[nI][01])
				dbSetOrder(aBusque[nI][02])
				iif(dbSeek(aBusque[nI][03]), "", aadd(aErros,"Verifique tabela " + aBusque[nI][4] ) )					
		    next nI


//		Nome
    	If empty( Nome )
			aadd(aErros, "Nome obrigatório." )    
    	endif

//		Sobrenome
    	If empty( Sobrenome )
			aadd(aErros, "Sobrenome obrigarório." )    
    	endif

	        // Retorna a area do alias pesquisado
			RestArea(aAreaAux)

//		Classe
			nAux = val(aTimeK[7][2])
            
	        IF nAux < 1 .or. nAux > 2
         		if !empty(aTimeK[12][2]) 
			       aadd(aErros, "Classe inválida diferente de 1-Interno, 2-Externo" )    
                Endif
		    Endif
         
//		Permissao Custo
			nAux = val(aTimeK[12][2])
	        if nAux < 1 .or. nAux > 4
         		if !empty(aTimeK[12][2]) 
		           aadd(aErros, "Permis Custo não válido. 1-Honor, 2-Desp, 3-Ambos, 4-Suspenso" )    
                Endif
		    Endif


//		Data de abertura. Se o campo for vazio serah considerado data do dia
    	If len( alltrim(Dtentrada) ) <> 8 .and. !empty( Dtentrada )
			aadd(aErros, "Data de Entrada inválida: " + aTimeK[13][2] )    
    	endif

//		Data de Saida. Se o campo for vazio não haverá gravacao
    	If len( alltrim(Dtsaida) )  <> 8 .and. !empty( Dtsaida )
			aadd(aErros, "Data de Saida inválida" + aTimeK[14][2] )    
	    endif

//		Data de Vigencia Inicial. Se o campo for vazio serah considerado data do dia
    	If len( alltrim(Dtinicial) ) <> 8 .and. !empty( Dtinicial )
			aadd(aErros, "Data de abertura inválida: " + aTimeK[15][2] )    
    	endif


	        IF  len(aErros)=0

	  			FSA->(Reclock("FSA",.T.))
FSA->FSA_FILIAL	:= xFilial("FSA")
FSA->FSA_CODIGO	:= cCODTMK
FSA->FSA_NOME	:= PadR(Nome,Len(FSA->FSA_NOME))
FSA->FSA_SOBREN	:= PadR(Sobrenome,Len(FSA->FSA_SOBREN))					
FSA->FSA_APELID := PadR(NmAdotado,Len(FSA->FSA_APELID))
FSA->FSA_EMAIL	:= PadR(Email,Len(FSA->FSA_EMAIL))
FSA->FSA_SIGLA	:= iif( empty(sigla), cCODTMK, PadR(Sigla,Len(FSA->FSA_SIGLA))  )
FSA->FSA_CLASSE	:= iif( empty(Classe), "1", PadR(Classe,Len(FSA->FSA_CLASSE)) )
FSA->FSA_LOCAL	:= cLoc
FSA->FSA_CATEG	:= cCat
FSA->FSA_DEPTO	:= cDep
FSA->FSA_ARPRPR	:= cPra
FSA->FSA_PERCUS	:= iif( empty(PermCusto), "3", PadR(PermCusto,Len(FSA->FSA_PERCUS)) )
FSA->FSA_DTENTR	:= u_AtDateFormat(DtEntrada)
     if empty( DtSaida )
FSA->FSA_DTSAI	:= ctod(DtSaida)
	else
FSA->FSA_DTSAI	:= u_AtDateFormat(DtSaida)
     endif
FSA->FSA_VIGINI	:= u_AtDateFormat(DtInicial)
FSA->FSA_TETOAD	:= VlrTeto
FSA->FSA_QTDEAD	:= QtdAdiant
				FSA->(MsUnlock())
        	   ELSE

				cErros := ""
				For nX := 1 To Len(aErros)
					cErros += aErros[nX] + Chr(13)+Chr(10)
				Next nX
			
   				lRet := .F.
				SetSoapFault("INCTIMEK", "Timekeeper não pode ser incluido" + Chr(13)+Chr(10) + cErros)
        	ENDIF
    Else
   		lRet := .F.       	   
		SetSoapFault("INCTIMEK", "Codigo do Timekeeper existente no cadastro.")		
    ENDIF
Else 
   	lRet := .F.
	SetSoapFault("INCTIMEK", "Usuário sem permissao de acesso.")		
ENDIF	

::lInclui:= lRet
RestArea(aArea)

Return (lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALTTIMEK  |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Alteracao dos tipos de despesass                             ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                             .               ³±±
±±³          ³.T.-Atualizado .F.-Nao atualizado                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD ALTTIMEK  WSRECEIVE UserCode,Codigo,Nome,Sobrenome,NmAdotado,Email,Sigla,Classe,Localidade,Categoria,Depto,Pratica,PermCusto,DtEntrada,DtSaida,DtInicial,VlrTeto,QtdAdiant WSSEND lALTERA WSSERVICE WSTIMEKEEP  //(Definicao referente a autenticacao do usuario)


Local aArea		:= GetArea()
Local lRet		:= .T.
Local nX		:= 0
Local nI		:= 0
Local aTimek	:= {}
Local aBusque	:= {}
Local aErros		:= {}
Local cCODTMK  := ""
Local cLoc,cDep,cPra,cCat

// Local nSaveSx8 := GetSx8Len()

If PrtChkUser(UserCode,"WSTIMEKEEP","ALTTIMEK") //Verificar com Denis a publicacao para associar ao usuario 

    dbSelectArea("FSA")
	FSA->(DbSetOrder(1))
  
//  retirado o tratamento - o codigo serah uma sigla
    cCODTMK := PadR(Codigo,Len(FSA->FSA_CODIGO))
    
    If  FSA->(DbSeek(xFilial("FSA")+ cCODTMK ))

        cLoc := iif( empty(Localidade) , "0001",   strzero( val(Localidade),TamSx3("FSA_LOCAL")[1]  )   )
        cDep := iif( empty(Depto)      , "0001",   strzero( val(Depto),     TamSx3("FSA_DEPTO")[1]  )   )
        cPra := iif( empty(Pratica)    , "0001",   strzero( val(Pratica),   TamSx3("FSA_ARPRPR")[1] )   )
        cCat := iif( empty(Categoria)  , "0001",   strzero( val(Categoria), TamSx3("FSA_CATEG")[1]  )   )

		aadd(aTimek,{"FSA_CODIGO" ,cCODTMK	,})					
		aadd(aTimek,{"FSA_NOME"   ,PadR(Nome,Len(FSA->FSA_NOME))		,})					
		aadd(aTimek,{"FSA_SOBREN" ,PadR(Sobrenome,Len(FSA->FSA_SOBREN)),})					
		aadd(aTimek,{"FSA_APELID" ,PadR(NmAdotado,Len(FSA->FSA_APELID)),})					
		aadd(aTimek,{"FSA_EMAIL"  ,PadR(Email,Len(FSA->FSA_EMAIL))		,})													
		aadd(aTimek,{"FSA_SIGLA"  ,PadR(Sigla,Len(FSA->FSA_SIGLA))		,})														
		aadd(aTimek,{"FSA_CLASSE" ,alltrim(Classe)						,})													
		aadd(aTimek,{"FSA_LOCAL"  ,cLoc		,})													
		aadd(aTimek,{"FSA_CATEG"  ,cCat		,})
		aadd(aTimek,{"FSA_DEPTO"  ,cDep		,})
		aadd(aTimek,{"FSA_ARPRPR" ,cPra		,})
		aadd(aTimek,{"FSA_PERCUS" ,alltrim(PermCusto)		,})													
		aadd(aTimek,{"FSA_DTENTR" ,u_AtDateFormat(DtEntrada)	,})													
		aadd(aTimek,{"FSA_DTSAI"  ,u_AtDateFormat(DtSaida)	,})													
		aadd(aTimek,{"FSA_VIGINI" ,u_AtDateFormat(DtInicial)	,})													
		aadd(aTimek,{"FSA_TETOAD" ,VlrTeto	,})													
		aadd(aTimek,{"FSA_QTDEAD" ,QtdAdiant,})																																			
 
//		aTimek := WsAutoOpc(aTimek)
//		Mata030(aCustomer,5)
//		GAVA005(aTimek,4)
//		MSExecAuto({|x,y| GAVA005(x,y)},aTimek,3) // 3 = incluir;4=Altera;5=Exclui
		
//		Tabelas envolvidas com o codigo TimeKeeper        
		AAdd(aBusque,{"FSE", 1  , xFilial("FSE")+ aTimek[8][2] , "Localidade"   })  // Localidade
		AAdd(aBusque,{"FSJ", 1  , xFilial("FSJ")+ aTimek[9][2] , "Categoria"    }) // Categoria
		AAdd(aBusque,{"FSV", 1  , xFilial("FSV")+ aTimek[10][2], "Departamento" })  // Departamento
		AAdd(aBusque,{"FSF", 1  , xFilial("FSF")+ aTimek[11][2], "Area Pratica" }) // Area pratica
	
		aAreaAux := GetArea()

		For nI := 1 To Len(aBusque)
			dbSelectArea(aBusque[nI][01])
			dbSetOrder(aBusque[nI][02])
			iif(dbSeek(aBusque[nI][03]), "", aadd(aErros,"Verifique tabela " + aBusque[nI][4] ) )					
	    next

        // Retorna a area do alias pesquisado
		RestArea(aAreaAux)

//		Nome
    	If empty( Nome )
			aadd(aErros, "Nome obrigatório." )    
    	endif

//		Sobrenome
    	If empty( Sobrenome )
			aadd(aErros, "Sobrenome obrigarório." )    
    	endif

//		Classe
			nAux = val(aTimeK[7][2])
	        IF nAux < 1 .or. nAux > 2
		       aadd(aErros, "Classe inválida diferente de 1-Interno, 2-Externo" )    
		    Endif

// 		Permissao de Custo
		nAux = val(aTimeK[12][2])
	    if nAux < 1 .or. nAux > 4
        	if empty(aTimeK[12][2]) 
        	   aTimek[12][2] = "3"  // Ambos
        	  else
		       aadd(aErros, "Permis Custo inválida diferente de 1-Honor, 2-Desp, 3-Ambos, 4-Suspenso" )    
            Endif
		Endif

//		Data de abertura
    	If len( alltrim(Dtentrada) ) <> 8 .and. !empty( Dtentrada )
			aadd(aErros, "Data de Entrada inválida: " + aTimeK[13][2] )    
    	endif

//		Data de Saida
    	If len( alltrim(Dtsaida) )  <> 8 .and. !empty( Dtsaida )
			aadd(aErros, "Data de Saida inválida" + aTimeK[14][2] )    
	    endif

//		Data de Vigencia Inicial
    	If len( alltrim(Dtinicial) ) <> 8 .and. !empty( Dtinicial )
			aadd(aErros, "Data de vigencia inicial inválida: " + aTimeK[15][2] )    
    	endif


        if  len(aErros)=0

  			FSA->(Reclock("FSA",.F.))
FSA->FSA_NOME	:= PadR(Nome,Len(FSA->FSA_NOME))
FSA->FSA_SOBREN	:= PadR(Sobrenome,Len(FSA->FSA_SOBREN))					
FSA->FSA_APELID := PadR(NmAdotado,Len(FSA->FSA_APELID))
FSA->FSA_EMAIL	:= PadR(Email,Len(FSA->FSA_EMAIL))
FSA->FSA_SIGLA	:= PadR(Sigla,Len(FSA->FSA_SIGLA))
FSA->FSA_CLASSE	:= iif( empty(Classe), "1", PadR(Classe,Len(FSA->FSA_CLASSE)) )
FSA->FSA_LOCAL	:= cLoc
FSA->FSA_CATEG	:= cCat
FSA->FSA_DEPTO	:= cDep
FSA->FSA_ARPRPR	:= cPra
FSA->FSA_PERCUS	:= iif( empty(PermCusto), "3", PadR(PermCusto,Len(FSA->FSA_PERCUS)) )
FSA->FSA_DTENTR	:= u_AtDateFormat(DtEntrada)
     if empty( DtSaida )
FSA->FSA_DTSAI	:= ctod(DtSaida)
	else
FSA->FSA_DTSAI	:= u_AtDateFormat(DtSaida)
     endif
FSA->FSA_VIGINI	:= u_AtDateFormat(DtInicial)
FSA->FSA_TETOAD	:= VlrTeto
FSA->FSA_QTDEAD	:= QtdAdiant
			FSA->(MsUnlock())

           else

			cErros := ""
	
			For nX := 1 To Len(aErros)
				cErros += aErros[nX] + Chr(13)+Chr(10)
			Next nX

   			lRet := .F.
			SetSoapFault("ALTTIMEK", "Dados do Timekeeper inválido" + Chr(13)+Chr(10) + cErros)

        endif
	Else
	    lRet := .F.
		SetSoapFault("ALTTIMEK", "Codgo do Timekeeper inexistente: " + cCODTMK)		
	Endif

ELSE

	lRet := .F.
	SetSoapFault("ALTTIMEK", "Usuário sem permissão de acesso.")		
Endif


::lAltera:= lRet
RestArea(aArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCTIMEK   Autor  ³ Microsiga             ³ Data ³29.05.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de exclusao  dos dados de clientes                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo do usuario                                     ³±±
±±³          ³ExpC2: Codigo de identificacao do cliente                    ³±±
±±³          ³ExpO3: Estrutura a ser gravada                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica que o metodo foi avaliado com sucesso          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Este metodo atualiza os dados de um cliente                  ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ WEB SERVICES                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

WSMETHOD EXCTIMEK WSRECEIVE UserCode,Codigo WSSEND lExclui WSSERVICE WSTIMEKEEP  //(Definicao referente a autenticacao do usuario)


Local aArea		:= GetArea()
Local lRet	:= .T.
Local nX		:= 0
Local nI		:= 0
Local aErros		:= {}							
Local cErros		:= ""
Local aBusque	:= {}
Local cCODTMK  := ""


lMsErroAuto := .F.

// Forca a Ordem do SX5 para tratamento dentro da rotina automatica

If PrtChkUser(UserCode,"WSTIMEKEEP","EXCTIMEK") //Verificar com Denis a publicacao para associar ao usuario 
  
//  retirado o tratamento - o codigo serah um sigla
    cCODTMK := PadR(Codigo,Len(FSA->FSA_CODIGO))

    dbSelectArea("FSA")
	FSA->(dbSetOrder(1))  // cliente 1 - filial + cod Timekeeper
	If  FSA->(DbSeek(xFilial("FSA") + cCODTMK ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclusão do cadastro de Timekeeper                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//		lMsErroAuto := .F. 	
//		atimek := { {"FSA_CODIGO", Codigo, Nil} }
//		aTimek := WsAutoOpc(aTimek)
//	 	GAVA005(atimek,5) // não foi possível
//		MSExecAuto({|x,y| GAVA005(x,y)},aTimek,3) // 3 = incluir;4=Altera;5=Exclui
	

//		Tabelas envolvidas com o codigo TimeKeeper        
//		AAdd(aBusque,{"FS3",  4  , xFilial("FS3")+FSA->FSA_CODIGO})
		AAdd(aBusque,{"FSB", 5  , xFilial("FSB")+FSA->FSA_CODIGO}) 
		AAdd(aBusque,{"FSB", 7  , xFilial("FSB")+FSA->FSA_CODIGO})
		AAdd(aBusque,{"FSB", 8  , xFilial("FSB")+FSA->FSA_CODIGO})
		AAdd(aBusque,{"FSC", 5  , xFilial("FSC")+FSA->FSA_CODIGO})

		aAreaAux := GetArea()

        for nI := 1 to len(aBusque)
			dbSelectArea(aBusque[nI][01])
			dbSetOrder(aBusque[nI][02])
			if dbSeek(aBusque[nI][03])
			   aadd(aErros,"Verifique tabela " + aBusque[nI][01])
			endif					
	    next nI

		// Retorna a area do alias pesquisado
		RestArea(aAreaAux)
	
        if len(aErros)=0
  			FSA->(Reclock("FSA",.F.))
 			FSA->(DbDelete())
			FSA->(MsUnlock())

           else

			cErros := ""
			For nX := 1 To Len(aErros)
				cErros += aErros[nX] + Chr(13)+Chr(10)
			Next nX
		
   			lRet := .F.
			SetSoapFault("EXCTIMEK","Timekeeper não pode ser excluido" + cErros)
        endif

	ELSE
	    lRet := .F.
		SetSoapFault("EXCTIMEK","Não encontrado Timekeeper " + Codigo ) //"Timekeeper nao encontrado"
	EndIf

ELSE
    lRet := .F.
	SetSoapFault("EXCTIMEK","Usuário Inválido.") //"Timekeeper nao encontrado"
Endif	

::lExclui := lRet

RestArea(aArea)

Return (lRet)


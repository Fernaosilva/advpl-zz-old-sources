#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSASSUNTOS.apw?WSDL
Gerado em        07/07/08 21:56:36
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _UGOPJLQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSASSUNTOS
------------------------------------------------------------------------------- */

WSCLIENT WSWSASSUNTOS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ALTASSUNT
	WSMETHOD EXCASSUNT
	WSMETHOD INCASSUNT

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cASSUNTO                  AS string
	WSDATA   cDESCRICAO                AS string
	WSDATA   cCLIENTE                  AS string
	WSDATA   cLOJA                     AS string
	WSDATA   cTIMEK                    AS string
	WSDATA   cSITUACAO                 AS string
	WSDATA   cLOCALI                   AS string
	WSDATA   cDEPTO                    AS string
	WSDATA   cAREA                     AS string
	WSDATA   cIDIOMA                   AS string
	WSDATA   cDTABERT                  AS string
	WSDATA   cLIMITEAP                 AS string
	WSDATA   lALTASSUNTRESULT          AS boolean
	WSDATA   lEXCASSUNTRESULT          AS boolean
	WSDATA   lINCASSUNTRESULT          AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSASSUNTOS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070309A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSASSUNTOS
Return

WSMETHOD RESET WSCLIENT WSWSASSUNTOS
	::cUSERCODE          := NIL 
	::cASSUNTO           := NIL 
	::cDESCRICAO         := NIL 
	::cCLIENTE           := NIL 
	::cLOJA              := NIL 
	::cTIMEK             := NIL 
	::cSITUACAO          := NIL 
	::cLOCALI            := NIL 
	::cDEPTO             := NIL 
	::cAREA              := NIL 
	::cIDIOMA            := NIL 
	::cDTABERT           := NIL 
	::cLIMITEAP          := NIL 
	::lALTASSUNTRESULT   := NIL 
	::lEXCASSUNTRESULT   := NIL 
	::lINCASSUNTRESULT   := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSASSUNTOS
Local oClone := WSWSASSUNTOS():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cASSUNTO      := ::cASSUNTO
	oClone:cDESCRICAO    := ::cDESCRICAO
	oClone:cCLIENTE      := ::cCLIENTE
	oClone:cLOJA         := ::cLOJA
	oClone:cTIMEK        := ::cTIMEK
	oClone:cSITUACAO     := ::cSITUACAO
	oClone:cLOCALI       := ::cLOCALI
	oClone:cDEPTO        := ::cDEPTO
	oClone:cAREA         := ::cAREA
	oClone:cIDIOMA       := ::cIDIOMA
	oClone:cDTABERT      := ::cDTABERT
	oClone:cLIMITEAP     := ::cLIMITEAP
	oClone:lALTASSUNTRESULT := ::lALTASSUNTRESULT
	oClone:lEXCASSUNTRESULT := ::lEXCASSUNTRESULT
	oClone:lINCASSUNTRESULT := ::lINCASSUNTRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ALTASSUNT of Service WSWSASSUNTOS
------------------------------------------------------------------------------- */

WSMETHOD ALTASSUNT WSSEND cUSERCODE,cASSUNTO,cDESCRICAO,cCLIENTE,cLOJA,cTIMEK,cSITUACAO,cLOCALI,cDEPTO,cAREA,cIDIOMA,cDTABERT,cLIMITEAP WSRECEIVE lALTASSUNTRESULT WSCLIENT WSWSASSUNTOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ALTASSUNT xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ASSUNTO", ::cASSUNTO, cASSUNTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, cCLIENTE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOJA", ::cLOJA, cLOJA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("TIMEK", ::cTIMEK, cTIMEK , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SITUACAO", ::cSITUACAO, cSITUACAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOCALI", ::cLOCALI, cLOCALI , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DEPTO", ::cDEPTO, cDEPTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("AREA", ::cAREA, cAREA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDIOMA", ::cIDIOMA, cIDIOMA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTABERT", ::cDTABERT, cDTABERT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LIMITEAP", ::cLIMITEAP, cLIMITEAP , "string", .T. , .F., 0 ) 
cSoap += "</ALTASSUNT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/ALTASSUNT",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSASSUNTOS.apw")

::Init()
::lALTASSUNTRESULT   :=  WSAdvValue( oXmlRet,"_ALTASSUNTRESPONSE:_ALTASSUNTRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCASSUNT of Service WSWSASSUNTOS
------------------------------------------------------------------------------- */

WSMETHOD EXCASSUNT WSSEND cUSERCODE,cASSUNTO,cDESCRICAO,cCLIENTE,cLOJA,cTIMEK,cSITUACAO,cLOCALI,cDEPTO,cAREA,cIDIOMA,cDTABERT,cLIMITEAP WSRECEIVE lEXCASSUNTRESULT WSCLIENT WSWSASSUNTOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCASSUNT xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ASSUNTO", ::cASSUNTO, cASSUNTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, cCLIENTE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOJA", ::cLOJA, cLOJA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("TIMEK", ::cTIMEK, cTIMEK , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SITUACAO", ::cSITUACAO, cSITUACAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOCALI", ::cLOCALI, cLOCALI , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DEPTO", ::cDEPTO, cDEPTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("AREA", ::cAREA, cAREA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDIOMA", ::cIDIOMA, cIDIOMA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTABERT", ::cDTABERT, cDTABERT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LIMITEAP", ::cLIMITEAP, cLIMITEAP , "string", .T. , .F., 0 ) 
cSoap += "</EXCASSUNT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCASSUNT",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSASSUNTOS.apw")

::Init()
::lEXCASSUNTRESULT   :=  WSAdvValue( oXmlRet,"_EXCASSUNTRESPONSE:_EXCASSUNTRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method INCASSUNT of Service WSWSASSUNTOS
------------------------------------------------------------------------------- */

WSMETHOD INCASSUNT WSSEND cUSERCODE,cASSUNTO,cDESCRICAO,cCLIENTE,cLOJA,cTIMEK,cSITUACAO,cLOCALI,cDEPTO,cAREA,cIDIOMA,cDTABERT,cLIMITEAP WSRECEIVE lINCASSUNTRESULT WSCLIENT WSWSASSUNTOS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCASSUNT xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ASSUNTO", ::cASSUNTO, cASSUNTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CLIENTE", ::cCLIENTE, cCLIENTE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOJA", ::cLOJA, cLOJA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("TIMEK", ::cTIMEK, cTIMEK , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SITUACAO", ::cSITUACAO, cSITUACAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LOCALI", ::cLOCALI, cLOCALI , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DEPTO", ::cDEPTO, cDEPTO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("AREA", ::cAREA, cAREA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDIOMA", ::cIDIOMA, cIDIOMA , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DTABERT", ::cDTABERT, cDTABERT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("LIMITEAP", ::cLIMITEAP, cLIMITEAP , "string", .T. , .F., 0 ) 
cSoap += "</INCASSUNT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/INCASSUNT",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSASSUNTOS.apw")

::Init()
::lINCASSUNTRESULT   :=  WSAdvValue( oXmlRet,"_INCASSUNTRESPONSE:_INCASSUNTRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.






           


#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WASSUNTOS ³ Autor ³Roberto Vagner	        ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela inclusao,alteracao e exclusao   ³±±
±±³          ³ dos assuntos                                                 ³±±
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

WSSERVICE WSASSUNTOS   DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode			AS String //(Aguardando definicao)
	WSDATA Assunto			As String
	WSDATA Descricao		As String
	WSDATA Cliente			As String
	WSDATA Loja				As String			
	WSDATA Timek			As String				
	WSDATA Situacao			As String					
	WSDATA Locali			As String					
	WSDATA Depto			As String						
	WSDATA Area				As String							
	WSDATA Idioma			As String								
	WSDATA DtAbert			As String								
	WSDATA LimiteAp			As String										
	WSDATA lInclui			As Boolean
	WSDATA lAltera			As Boolean
	WSDATA lExclui			As Boolean
	
	
	WSMETHOD INCASSUNT		DESCRIPTION 'Inclusão de Assunto'
	WSMETHOD ALTASSUNT		DESCRIPTION 'Alteracao de Assunto'
	WSMETHOD EXCASSUNT		DESCRIPTION 'Exclusão de Assunto'

ENDWSSERVICE 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCASSUNT |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao de Assuntos                                         ³±±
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
WSMETHOD INCASSUNT  WSRECEIVE UserCode,Assunto,Descricao,Cliente,Loja,Timek,Situacao,Locali,Depto,Area,Idioma,DtAbert,LimiteAp WSSEND lInclui WSSERVICE WSASSUNTOS //(Definicao referente a autenticacao do usuario)
Local aArea	    := GetArea()
Local lRet		:= .T.
Local nSaveSx8	:= GetSx8Len()

Local nSlice    := 5 // Serah utilizado os 5 ultimos caractes do codigo Assunto no tramento do codigo chave 
Local nSliceAPos:= 1 // Posicao no campo Assunto
Local nSliceCPos:= 1 // Posicao no campo Cliente
Local cSliceASS := ""
Local cSliceCLI := ""
Local cDoubleCOD:= ""

Local cCODCLI	:= ""
Local cLOJA		:= ""
Local cASSUNTO	:= ""
Local aDados	:= {}
Local aErros	:= {}
Local cErros	:= ""
Local nX		:=	0
Local cLocal, cDepto, cArea, cIdioma, cSituacao

//	OPCAO DE VALIDACAO NOS DADOS USANDO O DICIONARIO
//  SERAH NECESSARIO IDENTIFICAR OS DADOS INVALIDOS
//
//  Local nOpcAuto			:= 3
//	Private aRotina
//	Private aRotAuto		:= Nil
//  Private lMsErroAuto		:= .F.
//  Private lAutoErrNoFile	:= .T.
//
//	MBrowseAuto(nOpcAuto,aDados,"FSB")	
//	MsRotAuto(nOpcAuto,aDados,"FSB")
//  If lMsErroAuto
//	    conout( "Horas "+Time() )
//	endif

If PrtChkUser(UserCode,"WSASSUNTOS","INCASSUNT") //Verificar com Denis a publicacao para associar ao usuario 

	cCODCLI  := strzero( val(Cliente),TamSx3( "FSB_CODCLI")[1] )
    cLOJA    := strzero( val(Loja),   TamSx3( "FSB_LOJA")[1]   )
                                                                                 
//  Truncar nas 5 ultimas casas - Clientes utilizam assunto sequencial ou assunto=00010-00001 ("codClient-nroSeq")
//  cASSUNTO := subs(cCODCLI, 2, 5) + "-" + strzero( val(Assunto), 5 )
//  Este tratamento ocorrerah atraves da variavel nSlice logo abaixo
//  SLICE = Fatia -> serah retirado uma fatia (pedaco) da informacao cASSUNTO e cCODCLI

	cASSUNTO := strzero( val(Assunto), TamSx3( "FSB_CODIGO")[1] )

//                a(tamanho original)        + b(hum) - c(slice ->5 ultimos caracteres
	nSliceAPOS := (TamSx3( "FSB_CODIGO")[1]) +  (1)  - ( nSlice )
	nSliceCPOS := (TamSx3( "FSB_CODCLI")[1]) +  (1)  - ( nSlice )
	cSliceASS :=  subs( cAssunto, nSliceAPOS, nSlice ) 
	cSliceCLI :=  subs( cCODCLI,  nSliceCPOS, nSlice )
	cDoubleCOD:=  cSliceCLI + "-" + cSliceASS

	FSB->(DbSetOrder(1))
    If ! FSB->( DbSeek(xFilial("FSB") + cDoubleCOD ))

        cLocal   := iif( empty(Locali)  , "0001",   strzero( val(Locali),TamSx3("FSB_LOCAL")[1]  )   )
        cDepto   := iif( empty(Depto)   , "0001",   strzero( val(Depto), TamSx3("FSB_DEPTO")[1]  )   )
        cArea    := iif( empty(Area)    , "0001",   strzero( val(Area),  TamSx3("FSB_AREAPR")[1] )   )
        cIdioma  := iif( empty(Idioma)  ,  "POR",   Idioma )
        cSituacao:= iif( empty(Situacao),    "1",   Situacao )
        
		aadd(aDados,{"FSB_CODIGO", cDoubleCOD, })
		aadd(aDados,{"FSB_CODCLI", cCODCLI  , })
		aadd(aDados,{"FSB_LOJA",   cLOJA    , })		
		aadd(aDados,{"FSB_DESCRI", Descricao, })				
		aadd(aDados,{"FSB_TMKRES", Timek    , })
		aadd(aDados,{"FSB_STATUS", cSituacao, })
		aadd(aDados,{"FSB_LOCAL",  cLocal   , })
		aadd(aDados,{"FSB_DEPTO",  cDepto   , })
		aadd(aDados,{"FSB_AREAPR", cArea    , })
		aadd(aDados,{"FSB_LINGUA", cIdioma  , })
		aadd(aDados,{"FSB_DTABER", DtAbert  , })
		aadd(aDados,{"FSB_DLIMAP", LimiteAp , })

//		Cliente
		dbSelectArea("SA1")
		SA1->(DbSetOrder(1))
    
	    If ! SA1->(DbSeek(xFilial("SA1")+ aDados[2][2]))
			aadd(aErros, "Codigo do cliente inexistente: " + aDados[2][2] )    
           else

//		Cliente + Loja
		    If ! SA1->(DbSeek(xFilial("SA1")+ aDados[2][2] + aDados[3][2] ) )
				aadd(aErros, "Filial do cliente inexistente: " + aDados[3][2] )    
	    	endif
        endif
        
//  	Descricao do Assunto
	    if empty( aDados[4][2])
			aadd(aErros, "Falta descricao do assunto" )    
	    endif

//		Timekeeper
		dbSelectArea("FSA")
		FSA->(DbSetOrder(1))
    
	    If ! FSA->(DbSeek(xFilial("FSA")+ aDados[5][2]))
			aadd(aErros, "Codigo do Timekeeper nao cadastrado: " + aDados[5][2] )    
		endif

//		Situacao do assunto
		if  val(aDados[6][2]) < 1 .or. val(aDados[6][2]) > 6    
			if !empty( aDados[6][2] )
     	  		aadd(aErros, "Situacao inválida diferente de (1,2,3,4,5,6): " + aDados[6][2] )
			endif      
		endif              

//		Local
		dbSelectArea("FSE")
		FSE->(DbSetOrder(1))
    
    	If ! FSE->(DbSeek(xFilial("FSE")+ aDados[7][2]))
			aadd(aErros, "Localidade inexistente: " + aDados[7][2] )    
	    endif

//		Departamento
		dbSelectArea("FSV")
		FSE->(DbSetOrder(1))
    
  	  	If ! FSE->(DbSeek(xFilial("FSV")+ aDados[8][2]))
			aadd(aErros, "Departamento inexistente: " + aDados[8][2] )    
	    endif

//		Areas Praticas
		dbSelectArea("FSF")
		FSF->(DbSetOrder(1))
    
    	If ! FSF->(DbSeek(xFilial("FSF")+ aDados[9][2]))
			aadd(aErros, "Áreas práticas inexistente: " + aDados[9][2] )    
	    endif

//		Idioma
	    If ! FS2->(DbSeek(xFilial("FS2")+ aDados[10][2]))
			aadd(aErros, "Idioma inexistente: " + aDados[10][2] )    
	    endif

//		Data de abertura
    	If len( alltrim(aDados[11][2]) ) <> 8 .and. !empty( aDados[11][2] )
			aadd(aErros, "Data de abertura inválida: " + aDados[11][2] )    
    	endif

//		Data Limite de apontamento
    	If len( alltrim(aDados[12][2]) ) <> 8 .and. !empty( aDados[12][2] )
			aadd(aErros, "Data Limite de apontamento inválida" + aDados[12][2] )    
	    endif


   		IF len(aErros)=0
    
	 		FSC->(DbSetOrder(2))
//			A regra deverah ter um contrato para cada cliente
            
 	  		If ! FSC->(Dbseek(xFilial("FSC")+ cCodCLI + cLoja ))

 	  	    	FSC->(Reclock("FSC",.T.))
				FSC->FSC_FILIAL	:=	xFilial("FSC")
				FSC->FSC_CODIGO	:=	GetSx8Num("FSC","FSC_CODIGO")   	   
   		     	FSC->FSC_DESCRI	:=	"Contrato Padrao"
	        	FSC->FSC_CODCLI	:=	cCodCLI
	 	       	FSC->FSC_LOJA	:=	cLoja
    	    	FSC->FSC_TMKRES	:=	Timek
        		FSC->FSC_STATUS	:=	"2"
				FSC->FSC_DTVIG	:=	dDataBase
				FSC->FSC_CONDFI	:=	"01"
    	    	FSC->FSC_MOEDA	:=	"1"
	        	FSC->FSC_MOEDDE	:=	"1"
		       	FSC->FSC_TABHON	:=	"0001"
   		     	FSC->FSC_CNDPAG	:=	"030"
	        	FSC->FSC_IDIOMA	:=	"POR"
  		      	FSC->FSC_PERFAT	:=	30
  		      	FSC->FSC_DIACOR	:=	"01"
   			   	FSC->(MsUnlock())   
   	   
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Confirma o numero do lancamento³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If __lSX8
					Do While ( GetSX8Len() > nSaveSX8 )
						ConfirmSX8()
					EndDo
				Else           
					RollBackSX8()
				Endif						
   	   
			Endif

			FSB->(Reclock("FSB",.T.))
			FSB->FSB_FILIAL	:=	xFilial("FSB")			      	
			FSB->FSB_CONTRA	:=	FSC->FSC_CODIGO
	 		FSB->FSB_CODIGO	:=	cDoubleCOD
    	    FSB->FSB_SJCASO :=  Assunto
        	FSB->FSB_SJCLIE :=  Cliente
			FSB->FSB_CODCLI	:=	cCODCLI
			FSB->FSB_LOJA	:=	cLOJA
			FSB->FSB_DESCRI	:=	Descricao
			FSB->FSB_TMKRES	:=	Timek
			FSB->FSB_STATUS	:=	cSituacao
			FSB->FSB_LOCAL	:=	cLocal
			FSB->FSB_DEPTO	:=	cDepto
			FSB->FSB_AREAPR	:=	cArea	      
			FSB->FSB_LINGUA	:=	cIdioma
			FSB->FSB_DTABER	:=	u_AtDateFormat(DtAbert)
			FSB->FSB_DLIMAP	:=	u_AtDateFormat(LimiteAp)
	    	FSB->(MsUnlock())

		 Else
			cErros := ""
			For nX := 1 To Len(aErros)
				cErros += aErros[nX] + Chr(13)+Chr(10)
			Next nX
			
			lRet := .F.
			SetSoapFault("INCTIMEK", "Assunto não pode ser incluso." + Chr(13)+Chr(10) + cErros)
		Endif
	Else

		lRet := .F.
		SetSoapFault("INCASSUNT","Assunto já existe.")		
   	Endif
Else 

	lRet := .F.	
	SetSoapFault("INCASSUNT","Usuário sem permissao de acesso.")		
Endif	

::lInclui:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALTASSUNT |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao de Assuntos                                         ³±±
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
WSMETHOD ALTASSUNT  WSRECEIVE UserCode,Assunto,Descricao,Cliente,Loja,Timek,Situacao,Locali,Depto,Area,Idioma,DtAbert,LimiteAp WSSEND lAltera WSSERVICE WSASSUNTOS //(Definicao referente a autenticacao do usuario)


Local aArea	:= GetArea()
Local lRet	:= .T.
Local cCODCLI	:= ""
Local cLOJA		:= ""
Local cASSUNTO	:= ""
Local aDados	:= {}
Local aErros	:= {}
Local cErros	:= ""
Local nX		:=	0
Local cLocal, cDepto, cArea, cIdioma, cSituacao

Local nSlice    := 5 // Serah utilizado os 5 ultimos caractes do codigo Assunto no tramento do codigo chave 
Local nSliceAPos:= 1 // Posicao no campo Assunto
Local nSliceCPos:= 1 // Posicao no campo Cliente
Local cSliceASS := ""
Local cSliceCLI := ""
Local cDoubleCOD:= ""

lMsErroAuto	:= .F.


cCODCLI  := strzero( val(Cliente),TamSx3( "FSB_CODCLI")[1] )
cLOJA    := strzero( val(Loja),   TamSx3( "FSB_LOJA")[1]   )
                                                                                 
//  Truncar nas 5 ultimas casas do campo Codigo Cliente
//  FORMA 1 - Assunto sequencial para qualquer cliente ou 
//  FORMA 2 - Cliente 1 + nAssuntos -> 00010-00001, 00010-00002, 00010-00003 ... ("codClient-nroSeq")
//  cASSUNTO := subs(cCODCLI, 2, 5) + "-" + strzero( val(Assunto), 5 )
	cASSUNTO := strzero( val(Assunto), TamSx3( "FSB_CODIGO")[1] )

//             a(tamanho original)        + b(hum) - c(slice ->5 ultimos caracteres
nSliceAPOS := (TamSx3( "FSB_CODIGO")[1]) +  (1)  - ( nSlice )
nSliceCPOS := (TamSx3( "FSB_CODCLI")[1]) +  (1)  - ( nSlice )
cSliceASS  :=  subs( cAssunto, nSliceAPOS, nSlice ) 
cSliceCLI  :=  subs( cCODCLI,  nSliceCPOS, nSlice )
cDoubleCOD :=  cSliceCLI + "-" + cSliceASS

If PrtChkUser(UserCode,"WSASSUNTOS","ALTASSUNT") //Verificar com Denis a publicacao para associar ao usuario 
	FSB->(DbSetOrder(1))
	If FSB->(DbSeek(xFilial("FSB") + cDoubleCod ))		

        cLocal   := iif( empty(Locali)  , "0001",   strzero( val(Locali),TamSx3("FSB_LOCAL")[1]  )   )
        cDepto   := iif( empty(Depto)   , "0001",   strzero( val(Depto), TamSx3("FSB_DEPTO")[1]  )   )
        cArea    := iif( empty(Area)    , "0001",   strzero( val(Area),  TamSx3("FSB_AREAPR")[1] )   )
        cIdioma  := iif( empty(Idioma)  ,  "POR",   Idioma )
        cSituacao:= iif( empty(Situacao),    "1",   Situacao )
        
		aadd(aDados,{"FSB_CODIGO", cDoubleCOD , })
		aadd(aDados,{"FSB_CODCLI", cCODCLI  , })
		aadd(aDados,{"FSB_LOJA",   cLOJA    , })		
		aadd(aDados,{"FSB_DESCRI", Descricao, })				
		aadd(aDados,{"FSB_TMKRES", Timek    , })
		aadd(aDados,{"FSB_STATUS", cSituacao, })
		aadd(aDados,{"FSB_LOCAL",  cLocal   , })
		aadd(aDados,{"FSB_DEPTO",  cDepto   , })
		aadd(aDados,{"FSB_AREAPR", cArea    , })
		aadd(aDados,{"FSB_LINGUA", cIdioma  , })
		aadd(aDados,{"FSB_DTABER", DtAbert  , })
		aadd(aDados,{"FSB_DLIMAP", LimiteAp , })
        
//  	Descricao do Assunto
	    if empty( aDados[4][2])
			aadd(aErros, "Falta descricao do assunto" )    
	    endif

//		Timekeeper
		dbSelectArea("FSA")
		FSA->(DbSetOrder(1))
    
	    If ! FSA->(DbSeek(xFilial("FSA")+ aDados[5][2]))
			aadd(aErros, "Codigo do Timekeeper nao cadastrado: " + aDados[5][2] )    
		endif

//		Situacao do assunto
		if  val(aDados[6][2]) < 1 .or. val(aDados[6][2]) > 6    
			if empty( aDados[6][2] )
          		Situacao = "1"
         	  else
     	  		aadd(aErros, "Situacao inválida diferente de (1,2,3,4,5,6): " + aDados[6][2] )
			endif      
		endif              

//		Local
		dbSelectArea("FSE")
		FSE->(DbSetOrder(1))
    
    	If ! FSE->(DbSeek(xFilial("FSE")+ aDados[7][2]))
			aadd(aErros, "Localidade inexistente: " + aDados[7][2] )    
	    endif

//		Departamento
		dbSelectArea("FSV")
		FSE->(DbSetOrder(1))
    
  	  	If ! FSE->(DbSeek(xFilial("FSV")+ aDados[8][2]))
			aadd(aErros, "Departamento inexistente: " + aDados[8][2] )    
	    endif

//		Areas Praticas
		dbSelectArea("FSF")
		FSF->(DbSetOrder(1))
    
    	If ! FSF->(DbSeek(xFilial("FSF")+ aDados[9][2]))
			aadd(aErros, "Áreas práticas inexistente: " + aDados[9][2] )    
	    endif

//		Idioma
	    If ! FS2->(DbSeek(xFilial("FS2")+ aDados[10][2]))
			aadd(aErros, "Idioma inexistente: " + aDados[10][2] )    
	    endif

//		Data de abertura
    	If len( alltrim(aDados[11][2]) ) <> 8 .and. !empty( aDados[11][2] )
			aadd(aErros, "Data de abertura inválida: " + aDados[11][2] )    
    	endif

//		Data Limite de apontamento
    	If len( alltrim(aDados[12][2]) ) <> 8 .and. !empty( aDados[12][2] )
			aadd(aErros, "Data Limite de apontamento inválida" + aDados[12][2] )    
	    endif


   		IF len(aErros)=0
			FSB->(Reclock("FSB",.F.))
//			FSB->FSB_FILIAL	:= xFilial("FSB")			      	
//			FSB->FSB_CONTRA	:= FSC->FSC_CODIGO
//			FSB->FSB_CODIGO	:= cDoubleCOD
//			FSB->FSB_CODCLI	:= Cliente
//			FSB->FSB_LOJA	:= Loja
			FSB->FSB_DESCRI	:= Descricao
			FSB->FSB_TMKRES	:= Timek
			FSB->FSB_STATUS	:= cSituacao
			FSB->FSB_LOCAL	:= cLocal
			FSB->FSB_DEPTO	:= cDepto
			FSB->FSB_AREAPR	:= cArea	      
			FSB->FSB_LINGUA	:= cIdioma
			FSB->FSB_DTABER	:= u_AtDateFormat(DtAbert)
			FSB->FSB_DLIMAP	:= u_AtDateFormat(LimiteAp)
			FSB->(MsUnlock())

		Else
			cErros := ""
			For nX := 1 To Len(aErros)
				cErros += aErros[nX] + Chr(13)+Chr(10)
			Next nX
			
			lRet := .F.
			SetSoapFault("INCTIMEK", "Assunto não pode ser incluso." + Chr(13)+Chr(10) + cErros)
		Endif

    Else
		lRet := .F.
		SetSoapFault("ALTASSUNT","Assunto para o Cliente/Loja inexistente.")			   
	Endif

Else 
	lRet := .F.	
	SetSoapFault("ALTASSUNT","Usuário sem permissao de acesso.")		
Endif	

::lAltera:= lRet
RestArea(aArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCASSUNT |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exclusao de Assuntos                                         ³±±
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
WSMETHOD EXCASSUNT  WSRECEIVE UserCode,Assunto,Descricao,Cliente,Loja,Timek,Situacao,Locali,Depto,Area,Idioma,DtAbert,LimiteAp WSSEND lExclui WSSERVICE WSASSUNTOS //(Definicao referente a autenticacao do usuario)


Local aArea		:= GetArea()
Local lRet		:= .T.
Local cCODCLI	:= ""
Local cLOJA		:= ""
Local cASSUNTO	:= ""
Local aErros	:= {}
Local cErros	:= ""
Local nX		:= 0

Local nSlice    := 5 // Serah utilizado os 5 ultimos caractes do codigo Assunto no tramento do codigo chave 
Local nSliceAPos:= 1 // Posicao no campo Assunto
Local nSliceCPos:= 1 // Posicao no campo Cliente
Local cSliceASS := ""
Local cSliceCLI := ""
Local cDoubleCOD:= ""


cCODCLI  := strzero( val(Cliente),TamSx3("FSB_CODCLI")[1] )
cLOJA  :=   strzero( val(Loja),    TamSx3("FSB_LOJA")[1]  )

//  Truncar nas 5 ultimas casas do campo Codigo Cliente
//  FORMA 1 - Assunto sequencial para qualquer cliente ou 
//  FORMA 2 - Cliente 1 + nAssuntos -> 00010-00001, 00010-00002, 00010-00003 ... ("codClient-nroSeq")
//  cASSUNTO := subs(cCODCLI, 2, 5) + "-" + strzero( val(Assunto), 5 )
	cASSUNTO := strzero( val(Assunto), TamSx3( "FSB_CODIGO")[1] )

//             a(tamanho original)        + b(hum) - c(slice ->5 ultimos caracteres
nSliceAPOS := (TamSx3( "FSB_CODIGO")[1]) +  (1)  - ( nSlice )
nSliceCPOS := (TamSx3( "FSB_CODCLI")[1]) +  (1)  - ( nSlice )
cSliceASS  :=  subs( cAssunto, nSliceAPOS, nSlice ) 
cSliceCLI  :=  subs( cCODCLI,  nSliceCPOS, nSlice )
cDoubleCOD :=  cSliceCLI + "-" + cSliceASS

If PrtChkUser(UserCode,"WSASSUNTOS","EXCASSUNT") //Verificar com Denis a publicacao para associar ao usuario 
	FSB->(DbSetOrder(1))
	If FSB->(DbSeek(xFilial("FSB") + cDoubleCOD ))		

		FSI->(DbSetOrder(3))  // Despesa -indice 3 = filial + Assunto + Timekeeper + tipo de despesa
	    If  FSI->(DbSeek(xFilial("FSI")+ cDoubleCOD ))
	        aadd(aErros,"Cod. Assunto encontrado no movimento aponta/o de Despesas (FSI)" )    
		Endif		     	

		FSL->(DbSetOrder(2))  // Despesa -indice 2 = filial + Assunto + Contrato + Timekeeper
	    If  FSL->(DbSeek(xFilial("FSL")+ cDoubleCOD ))
	        aadd(aErros,"Cod. Assunto encontrado no movimento aponta/o de Horas (FSL)" )    
		Endif		     	
	
		If len(aErros)=0
		   	FSB->(Reclock("FSB",.F.))
   		 	FSB->(DbDelete())
			FSB->(MsUnlock())

		Else
			cErros := ""
			For nX := 1 To Len(aErros)
				cErros += aErros[nX] + Chr(13)+Chr(10)
			Next
		
			SetSoapFault("EXCASSUNT","Assunto não pode ser excluído " + Chr(13)+Chr(10) + cErros )
   			lRet := .F.
    	Endif
	      
	Else	      
		lRet := .F.
		SetSoapFault("EXCASSUNT","Assunto não existe: " + cCODCLI + ", " + cLOJA + ", " + cASSUNTO )			   
	Endif

Else 
	lRet := .F.	
	SetSoapFault("EXCASSUNT","Usuário sem permissao de acesso.")		
Endif	

::lExclui := lRet
RestArea(aArea)

Return lRet

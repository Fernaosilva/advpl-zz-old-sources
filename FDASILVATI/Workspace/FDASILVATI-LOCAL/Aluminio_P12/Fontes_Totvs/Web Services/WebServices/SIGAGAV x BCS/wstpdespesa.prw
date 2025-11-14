#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSTPDESPESA.apw?WSDL
Gerado em        07/16/08 18:06:47
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _GQNLNQQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSTPDESPESA
------------------------------------------------------------------------------- */

WSCLIENT WSWSTPDESPESA

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ALTTPDESP
	WSMETHOD EXCTPDESP
	WSMETHOD INCTPDESP

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cCODIGO                   AS string
	WSDATA   cDESCRICAO                AS string
	WSDATA   nVLRUNI                   AS float
	WSDATA   nTXADM                    AS float
	WSDATA   nVLRMAX                   AS float
	WSDATA   lALTTPDESPRESULT          AS boolean
	WSDATA   lEXCTPDESPRESULT          AS boolean
	WSDATA   lINCTPDESPRESULT          AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSTPDESPESA
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070309A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSTPDESPESA
Return

WSMETHOD RESET WSCLIENT WSWSTPDESPESA
	::cUSERCODE          := NIL 
	::cCODIGO            := NIL 
	::cDESCRICAO         := NIL 
	::nVLRUNI            := NIL 
	::nTXADM             := NIL 
	::nVLRMAX            := NIL 
	::lALTTPDESPRESULT   := NIL 
	::lEXCTPDESPRESULT   := NIL 
	::lINCTPDESPRESULT   := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSTPDESPESA
Local oClone := WSWSTPDESPESA():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cCODIGO       := ::cCODIGO
	oClone:cDESCRICAO    := ::cDESCRICAO
	oClone:nVLRUNI       := ::nVLRUNI
	oClone:nTXADM        := ::nTXADM
	oClone:nVLRMAX       := ::nVLRMAX
	oClone:lALTTPDESPRESULT := ::lALTTPDESPRESULT
	oClone:lEXCTPDESPRESULT := ::lEXCTPDESPRESULT
	oClone:lINCTPDESPRESULT := ::lINCTPDESPRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ALTTPDESP of Service WSWSTPDESPESA
------------------------------------------------------------------------------- */

WSMETHOD ALTTPDESP WSSEND cUSERCODE,cCODIGO,cDESCRICAO,nVLRUNI,nTXADM,nVLRMAX WSRECEIVE lALTTPDESPRESULT WSCLIENT WSWSTPDESPESA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ALTTPDESP xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRUNI", ::nVLRUNI, nVLRUNI , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("TXADM", ::nTXADM, nTXADM , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRMAX", ::nVLRMAX, nVLRMAX , "float", .T. , .F., 0 ) 
cSoap += "</ALTTPDESP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/ALTTPDESP",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTPDESPESA.apw")

::Init()
::lALTTPDESPRESULT   :=  WSAdvValue( oXmlRet,"_ALTTPDESPRESPONSE:_ALTTPDESPRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCTPDESP of Service WSWSTPDESPESA
------------------------------------------------------------------------------- */

WSMETHOD EXCTPDESP WSSEND cUSERCODE,cCODIGO,cDESCRICAO,nVLRUNI,nTXADM,nVLRMAX WSRECEIVE lEXCTPDESPRESULT WSCLIENT WSWSTPDESPESA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCTPDESP xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRUNI", ::nVLRUNI, nVLRUNI , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("TXADM", ::nTXADM, nTXADM , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRMAX", ::nVLRMAX, nVLRMAX , "float", .T. , .F., 0 ) 
cSoap += "</EXCTPDESP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCTPDESP",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTPDESPESA.apw")

::Init()
::lEXCTPDESPRESULT   :=  WSAdvValue( oXmlRet,"_EXCTPDESPRESPONSE:_EXCTPDESPRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method INCTPDESP of Service WSWSTPDESPESA
------------------------------------------------------------------------------- */

WSMETHOD INCTPDESP WSSEND cUSERCODE,cCODIGO,cDESCRICAO,nVLRUNI,nTXADM,nVLRMAX WSRECEIVE lINCTPDESPRESULT WSCLIENT WSWSTPDESPESA
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCTPDESP xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CODIGO", ::cCODIGO, cCODIGO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRUNI", ::nVLRUNI, nVLRUNI , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("TXADM", ::nTXADM, nTXADM , "float", .T. , .F., 0 ) 
cSoap += WSSoapValue("VLRMAX", ::nVLRMAX, nVLRMAX , "float", .T. , .F., 0 ) 
cSoap += "</INCTPDESP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/INCTPDESP",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTPDESPESA.apw")

::Init()
::lINCTPDESPRESULT   :=  WSAdvValue( oXmlRet,"_INCTPDESPRESPONSE:_INCTPDESPRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.




#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSTPDESPESA Autor ³Roberto Vagner	        ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela inclusao,alteracao e exclusao   ³±±
±±³          ³ dos tipos de despesas.                                       ³±±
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

WSSERVICE WSTPDESPESA  DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode   	AS String //(Aguardando definicao)
	WSDATA Codigo			As String
	WSDATA Descricao		As String
	WSDATA VlrUni			As Float
	WSDATA TxAdm			As Float			
	WSDATA VlrMax			As Float				
	WSDATA lInclui			As Boolean
	WSDATA lAltera			As Boolean
	WSDATA lExclui			As Boolean
	
	
	WSMETHOD INCTPDESP 		DESCRIPTION 'Inclusão dos Tipos de Despesas'
	WSMETHOD ALTTPDESP  	DESCRIPTION 'Alteracao dos Tipos de Despesas'
	WSMETHOD EXCTPDESP  	DESCRIPTION 'Exclusão dos Tipos de Despesas'

ENDWSSERVICE 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCTPDESP |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao dos Tipos de Despesas                               ³±±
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
WSMETHOD INCTPDESP  WSRECEIVE UserCode,Codigo,Descricao,VlrUni,TxAdm,VlrMax WSSEND lInclui WSSERVICE WSTPDESPESA //(Definicao referente a autenticacao do usuario)


Local aArea		:= GetArea()
Local lRet		:= .T.
Local nSaveSx8	:= GetSx8Len()
Local cNum		:= ""
Local  nx		:= 0

//	cNum:= GetSx8Num("FSG","FSG_CODIGO")		


If PrtChkUser(UserCode,"WSTPDESPESA","INCTPDESP") //Verificar com Denis a publicacao para associar ao usuario 
    cNum := strzero( val(Codigo), TamSx3("FSG_CODIGO")[1]) 

	FSG->(DbSetOrder(1))
	If ! FSG->(DbSeek(xFilial("FSB") + cNum ))
		
		FSG->(RecLock("FSG",.T.))	
		FSG->FSG_FILIAL	:= xFILIAL("FSG")
		FSG->FSG_CODIGO	:= cNum
		FSG->FSG_VLRUNI	:= iif( VlrUni > 0, VlrUni, 0.01)
		FSG->FSG_TXADM	:= TxAdm
		FSG->FSG_VLMAXD	:= VlrMax                        
		FSG->(MsUnlock())

		For nx:= 1 to 3
			FT8->(RecLock("FT8",.T.))
			FT8->FT8_FILIAL 	:= xFilial("FT8")
			FT8->FT8_TIPDES 	:= cNum
			FT8->FT8_TIPDOC	:= Alltrim(Str(nx))
			FT8->(MsUnLock())
		Next nx   
	
		FT2->(RecLock("FT2",.T.))
		FT2->FT2_FILIAL 	:=xFilial("FT2")
		FT2->FT2_ENTIDA	:= "FSG"
		FT2->FT2_CODENT	:= cNum
		FT2->FT2_SEQUEN	:= "001"
		FT2->FT2_IDIOMA	:= "POR"
		FT2->FT2_DESCRI	:= Descricao
		FT2->(MsUnLock())
 	   
   	   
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
    Else
		lRet := .F.	
		SetSoapFault("ALTTPDESP","Codigo de despesa já cadastrado.")		
    Endif

Else 
	lRet := .F.	
	SetSoapFault("INCTPDESP","Usuário sem permissao de acesso.")		
Endif	

::lInclui:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALTTPDESP |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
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
WSMETHOD ALTTPDESP  WSRECEIVE UserCode,Codigo,Descricao,VlrUni,TxAdm,VlrMax WSSEND lAltera WSSERVICE WSTPDESPESA //(Definicao referente a autenticacao do usuario)


Local aArea			:= GetArea()
Local lRet			:= .T.
// Local nSaveSx8	:= GetSx8Len()
// Local cNum		:= ""
// Local  nx		:= 0



If PrtChkUser(UserCode,"WSTPDESPESA","ALTTPDESP") //Verificar com Denis a publicacao para associar ao usuario 
	FSG->(DbSetOrder(1))
	If FSG->(DbSeek(xFilial("FSG")+ strzero(val(Codigo),TamSx3("FSG_CODIGO")[1]) )) 
		
		FSG->(RecLock("FSG",.F.))	
		FSG->FSG_VLRUNI	:= iif( VlrUni > 0, VlrUni, 0.01)
		FSG->FSG_TXADM	:= TxAdm
		FSG->FSG_VLMAXD	:= VlrMax                        
		FSG->(MsUnlock())
      
		FT2->(DbSetOrder(1))
		If FT2->(DbSeek(XFilial("FT2")+"FSG"+ strzero( val(Codigo), TamSx3("FT2_CODENT")[1])+ " " )) 
	
			FT2->(RecLock("FT2",.F.))
			FT2->FT2_DESCRI	:= Descricao 
			FT2->(MsUnlock())			
		Else
			lRet := .F.	
			SetSoapFault("ALTTPDESP","Nao  existe descricao.")		

		Endif	

    Else
		lRet := .F.	
		SetSoapFault("ALTTPDESP","Nao  existe tipo de  despesa.")		
    Endif

Else 
	lRet := .F.	
	SetSoapFault("ALTTPDESP","Usuário sem permissao de acesso.")		
Endif	

::lAltera:= lRet
RestArea(aArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCTPDESP |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³EXCLUSAO DE TIPOS DE DESPESAS                                ³±±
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
WSMETHOD EXCTPDESP  WSRECEIVE UserCode,Codigo,Descricao,VlrUni,TxAdm,VlrMax WSSEND lEXclui WSSERVICE WSTPDESPESA //(Definicao referente a autenticacao do usuario)


Local aArea	:= GetArea()
Local lRet	:= .T.



If PrtChkUser(UserCode,"WSTPDESPESA","EXCTPDESP") //Verificar com Denis a publicacao para associar ao usuario 
	FSI->(DbSetorder(12))
	If ! FSI->(Dbseek(xFilial("FSI")+strzero( val(Codigo), TamSx3("FSI_IDPFAT")[1] ) )) 
   
   		FSG->(DBSetOrder(1))
		If FSG->(DbSeek(xFilial("FSG")+ strzero( val(Codigo),TamSx3("FSG_CODIGO")[1]) )) 
			FSG->(Reclock("FSG",.F.))
			FSG->(DbDelete())
			FSG->(MsUnlock())

			FT2->(DbSetOrder(1))
			If FT2->(DbSeek(XFilial("FT2")+"FSG"+ strzero( val(Codigo),TamSx3("FT2_CODENT")[1])+" " ))
            	While ! FT2->(EOF()) .And. FT2->FT2_FILIAL == xFilial("FT2") .And. FT2->FT2_ENTIDA =="FSG" .And. FT2->FT2_CODENT == strzero( val(Codigo) ,TamSx3("FT2_CODENT")[1]) + " " 
					FT2->(RecLock("FT2",.F.))
					FT2->(DbDelete())
					FT2->(MsUnlock())            	
					FT2->(DbSkip())            	
            	Enddo
			Endif                                                    

			FT8->(DbSetOrder(1))
			If FT8->(DbSeek(xFilial("FT8")+ strzero( val(Codigo),TamSx3("FT8_TIPDES")[1]) )) 
				While ! FT8->(EOF()) .And. FT8->FT8_FILIAL == xFilial("FT8") .And. FT8->FT8_TIPDES == strzero( val(Codigo),TamSX3("FT8_TIPDES")[1] )
	               	FT8->(RecLock("FT8",.F.))
    	           	FT8->(DbDelete())
        	       	FT8->(MsUnlock())
            	   	FT8->(DbSkip())
				Enddo               	
				
			Endif	

   		Else
   			lRet := .F.	
			SetSoapFault("EXCTPDESP","Tipo de despesa nao existe.")		
		Endif

	Else
   		lRet := .F.	
		SetSoapFault("EXCTPDESP","Código existente no Apont.de Despesas/FSI.")		
	Endif

Else 
	lRet := .F.	
	SetSoapFault("EXCTPDESP","Usuário sem permissao de acesso.")		
Endif	

::lExclui:= lRet
RestArea(aArea)

Return lRet






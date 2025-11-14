#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSGRUPOCLI.apw?WSDL
Gerado em        07/20/08 17:02:33
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _NOMQULX ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSGRUPOCLI
------------------------------------------------------------------------------- */

WSCLIENT WSWSGRUPOCLI

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ALTGRPCLI
	WSMETHOD EXCGRPCLI
	WSMETHOD INCGRPCLI

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cGRUPO                    AS string
	WSDATA   cDESCRICAO                AS string
	WSDATA   lALTGRPCLIRESULT          AS boolean
	WSDATA   lEXCGRPCLIRESULT          AS boolean
	WSDATA   lINCGRPCLIRESULT          AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSGRUPOCLI
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.070309A] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSGRUPOCLI
Return

WSMETHOD RESET WSCLIENT WSWSGRUPOCLI
	::cUSERCODE          := NIL 
	::cGRUPO             := NIL 
	::cDESCRICAO         := NIL 
	::lALTGRPCLIRESULT   := NIL 
	::lEXCGRPCLIRESULT   := NIL 
	::lINCGRPCLIRESULT   := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSGRUPOCLI
Local oClone := WSWSGRUPOCLI():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cGRUPO        := ::cGRUPO
	oClone:cDESCRICAO    := ::cDESCRICAO
	oClone:lALTGRPCLIRESULT := ::lALTGRPCLIRESULT
	oClone:lEXCGRPCLIRESULT := ::lEXCGRPCLIRESULT
	oClone:lINCGRPCLIRESULT := ::lINCGRPCLIRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ALTGRPCLI of Service WSWSGRUPOCLI
------------------------------------------------------------------------------- */

WSMETHOD ALTGRPCLI WSSEND cUSERCODE,cGRUPO,cDESCRICAO WSRECEIVE lALTGRPCLIRESULT WSCLIENT WSWSGRUPOCLI
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ALTGRPCLI xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("GRUPO", ::cGRUPO, cGRUPO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += "</ALTGRPCLI>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/ALTGRPCLI",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSGRUPOCLI.apw")

::Init()
::lALTGRPCLIRESULT   :=  WSAdvValue( oXmlRet,"_ALTGRPCLIRESPONSE:_ALTGRPCLIRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCGRPCLI of Service WSWSGRUPOCLI
------------------------------------------------------------------------------- */

WSMETHOD EXCGRPCLI WSSEND cUSERCODE,cGRUPO,cDESCRICAO WSRECEIVE lEXCGRPCLIRESULT WSCLIENT WSWSGRUPOCLI
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCGRPCLI xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("GRUPO", ::cGRUPO, cGRUPO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += "</EXCGRPCLI>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCGRPCLI",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSGRUPOCLI.apw")

::Init()
::lEXCGRPCLIRESULT   :=  WSAdvValue( oXmlRet,"_EXCGRPCLIRESPONSE:_EXCGRPCLIRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method INCGRPCLI of Service WSWSGRUPOCLI
------------------------------------------------------------------------------- */

WSMETHOD INCGRPCLI WSSEND cUSERCODE,cGRUPO,cDESCRICAO WSRECEIVE lINCGRPCLIRESULT WSCLIENT WSWSGRUPOCLI
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCGRPCLI xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("GRUPO", ::cGRUPO, cGRUPO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("DESCRICAO", ::cDESCRICAO, cDESCRICAO , "string", .T. , .F., 0 ) 
cSoap += "</INCGRPCLI>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/INCGRPCLI",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSGRUPOCLI.apw")

::Init()
::lINCGRPCLIRESULT   :=  WSAdvValue( oXmlRet,"_INCGRPCLIRESPONSE:_INCGRPCLIRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.





#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSGRUPOCLI| Autor ³Roberto Vagner	        ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela inclusao,alteracao e exclusao   ³±±
±±³          ³ dos grupos de clientes                                       ³±±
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

WSSERVICE WSGRUPOCLI   DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode   	AS String //(Aguardando definicao)
	WSDATA Grupo 			As String
	WSDATA Descricao		As String
	WSDATA lInclui			As Boolean
	WSDATA lAltera			As Boolean
	WSDATA lExclui			As Boolean
	
	
	WSMETHOD INCGRPCLI 	DESCRIPTION 'Inclusão dos Grupos de Clietnes'
	WSMETHOD ALTGRPCLI  DESCRIPTION 'Alteracao dos Grupos de Clientes'
	WSMETHOD EXCGRPCLI  DESCRIPTION 'Exclusão dos Grupos de Clientes'

ENDWSSERVICE 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCGRPCLI |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao dos Grupos de Clientes                              ³±±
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
WSMETHOD INCGRPCLI  WSRECEIVE UserCode,Grupo,Descricao WSSEND lInclui WSSERVICE WSGRUPOCLI  //(Definicao referente a autenticacao do usuario)

Local aArea		:= GetArea()
Local nSaveSx8	:= GetSx8Len()
Local cNum		:= ""
Local lRet		:= .T.

dbselectArea("ACY")

If PrtChkUser(UserCode,"WSGRUPOCLI","INCGRPCLI") //Verificar com Denis a publicacao para associar ao usuario 

    cNum := iif( empty(Grupo), GetSx8Num("ACY","ACY_GRPVEN"), strzero( val(Grupo),TamSX3("ACY_GRPVEN")[1])  ) 

	ACY->(DbSetOrder(1))
 
    If !ACY->(DbSeek( xFilial("ACY")+ cNum ))
		ACY->(RecLock("ACY",.T.))	
		ACY->ACY_FILIAL	:= xFILIAL("ACY")
		ACY->ACY_GRPVEN	:= cNum
		ACY->ACY_DESCRI	:= Descricao
		ACY->(MsUnlock())
  	   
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
		SetSoapFault("INCGRPCLI","Codigo do grupo ja cadastrado")		
	Endif
Else 
	lRet := .F.	
	SetSoapFault("INCGRPCLI","Usuário sem permissao de acesso.")		
Endif	

::lInclui:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALTGRPCLI |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Alteracao dos Grupos de Clientes                             ³±±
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
WSMETHOD ALTGRPCLI  WSRECEIVE UserCode,Grupo,Descricao WSSEND lAltera WSSERVICE WSGRUPOCLI  //(Definicao referente a autenticacao do usuario)

Local aArea 	:= GetArea()
Local cNum		:= ""
Local lRet		:= .T.

dbselectArea("ACY")

If PrtChkUser(UserCode,"WSGRUPOCLI","ALTGRPCLI") //Verificar com Denis a publicacao para associar ao usuario 
    cNum:= strzero( val(Grupo), TamSX3("ACY_GRPVEN")[1] )
	ACY->(DbSetOrder(1))
	If ACY->(DbSeek(xFilial("ACY")+ cNum ) )
		ACY->(RecLock("ACY",.F.))	
		ACY->ACY_DESCRI	:= Descricao            
		ACY->(MsUnlock())
      
   Else
		lRet := .F.	
		SetSoapFault("ALTGRPCLI","Nao  existe o Grupo de Cliente.")
   Endif

Else 
	lRet := .F.	
	SetSoapFault("ALTGRPCLI","Usuário sem permissao de acesso.")		
Endif	

::lAltera:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCGRPCLI |Autor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exclusao de Grupo de cliente                                 ³±±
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

WSMETHOD EXCGRPCLI  WSRECEIVE UserCode,Grupo,Descricao WSSEND lExclui WSSERVICE WSGRUPOCLI  //(Definicao referente a autenticacao do usuario)

Local aArea	:= GetArea()
Local lValid:= .T.
Local cNum	:= ""
Local lRet	:= .T.

If PrtChkUser(UserCode,"WSGRUPOCLI","EXCGRPCLI") //Verificar com Denis a publicacao para associar ao usuario 

    cNum:= strzero( val(Grupo), TamSX3("ACY_GRPVEN")[1] )
	ACY->(DbSetorder(1))
	If ACY->(DbSeek(xFilial("ACY")+ cNum ))   
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o grupo foi usado numa estrutura                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !( Empty( ACY->ACY_GRPSUP ) )
			lValid := .F.
			Help(" ",1,"FT110VLDEL")                  
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o grupo foi usado numa bonificacao financeira         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/
		
		If lValid
			AI1->( dbSetOrder( 3 ) ) 
			If AI1->( dbSeek( xFilial( "AI1" ) + ACY->ACY_GRPVEN ) ) 
				lValid := .F. 
				Help(" ",1,"FT110DBNF")                  
			EndIf  
		EndIf 	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o grupo foi usado numa regra de entrega               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lValid
			DAD->(dbSetOrder(2))
			If DAD->(MsSeek(xFilial("DAD")+ACY->ACY_GRPVEN))
				Help(" ",1,"NODELETA")
				lValid := .F. 
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o grupo foi usado numa time service                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lValid
			DAF->(dbSetOrder(2))
			If DAF->(MsSeek(xFilial("DAF")+ACY->ACY_GRPVEN))
				Help(" ",1,"NODELETA")
				lValid := .F. 
			Endif
		Endif
			
	
      If lValid
			ACY->(Reclock("ACY",.F.))
  			ACY->(DbDelete())			
			ACY->(MsUnlock())      
      Else

   		lRet := .F.	
		SetSoapFault("EXCGRPCLI","Registro não pode ser excluído.Existe(m) relacionamento(s).")		
	   Endif

	Else
		lRet := .F.	
		SetSoapFault("EXCGRPCLI","Não existe Grupo de Cliente.")		
	Endif	   
Else 
	lRet := .F.	
	SetSoapFault("EXCGRPCLI","Usuário sem permissao de acesso.")		
Endif	

::lExclui:= lRet
RestArea(aArea)

Return lRet

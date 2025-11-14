#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSFATDELBCS.apw?WSDL
Gerado em        12/18/08 16:42:17
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _XUUPSOQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSFATDELBCS
------------------------------------------------------------------------------- */

WSCLIENT WSWSFATDELBCS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DELFATBCS

	WSDATA   _URL                      AS String
	WSDATA   oWSSTRUCTDELNFS           AS WSFATDELBCS_DELNFSSTRUCT
	WSDATA   oWSDELFATBCSRESULT        AS WSFATDELBCS_STRUCTSUCESSVIEW

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSDELNFSSTRUCT           AS WSFATDELBCS_DELNFSSTRUCT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSFATDELBCS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSFATDELBCS
	::oWSSTRUCTDELNFS    := WSFATDELBCS_DELNFSSTRUCT():New()
	::oWSDELFATBCSRESULT := WSFATDELBCS_STRUCTSUCESSVIEW():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDELNFSSTRUCT    := ::oWSSTRUCTDELNFS
Return

WSMETHOD RESET WSCLIENT WSWSFATDELBCS
	::oWSSTRUCTDELNFS    := NIL 
	::oWSDELFATBCSRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDELNFSSTRUCT    := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSFATDELBCS
Local oClone := WSWSFATDELBCS():New()
	oClone:_URL          := ::_URL 
	oClone:oWSSTRUCTDELNFS :=  IIF(::oWSSTRUCTDELNFS = NIL , NIL ,::oWSSTRUCTDELNFS:Clone() )
	oClone:oWSDELFATBCSRESULT :=  IIF(::oWSDELFATBCSRESULT = NIL , NIL ,::oWSDELFATBCSRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSDELNFSSTRUCT := oClone:oWSSTRUCTDELNFS
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method DELFATBCS of Service WSWSFATDELBCS
------------------------------------------------------------------------------- */

WSMETHOD DELFATBCS WSSEND oWSSTRUCTDELNFS WSRECEIVE oWSDELFATBCSRESULT WSCLIENT WSWSFATDELBCS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DELFATBCS xmlns="http://187.94.58.10:11213/ws/">'
cSoap += WSSoapValue("STRUCTDELNFS", ::oWSSTRUCTDELNFS, oWSSTRUCTDELNFS , "DELNFSSTRUCT", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DELFATBCS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://187.94.58.10:11213/ws/DELFATBCS",; 
	"DOCUMENT","http://187.94.58.10:11213/ws/",,"1.031217",; 
	"http://187.94.58.10:11213/ws/WSFATDELBCS.apw")

::Init()
::oWSDELFATBCSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DELFATBCSRESPONSE:_DELFATBCSRESULT","STRUCTSUCESSVIEW",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure DELNFSSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSFATDELBCS_DELNFSSTRUCT
	WSDATA   cAUSERCODE                AS string
	WSDATA   cBNRONFS                  AS string
	WSDATA   cBSERIENFS                AS string
	WSDATA   cCFILIALBCS               AS string
	WSDATA   cDCLIENFS                 AS string
	WSDATA   cDLOJANFS                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFATDELBCS_DELNFSSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFATDELBCS_DELNFSSTRUCT
Return

WSMETHOD CLONE WSCLIENT WSFATDELBCS_DELNFSSTRUCT
	Local oClone := WSFATDELBCS_DELNFSSTRUCT():NEW()
	oClone:cAUSERCODE           := ::cAUSERCODE
	oClone:cBNRONFS             := ::cBNRONFS
	oClone:cBSERIENFS           := ::cBSERIENFS
	oClone:cCFILIALBCS          := ::cCFILIALBCS
	oClone:cDCLIENFS            := ::cDCLIENFS
	oClone:cDLOJANFS            := ::cDLOJANFS
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSFATDELBCS_DELNFSSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("AUSERCODE", ::cAUSERCODE, ::cAUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BNRONFS", ::cBNRONFS, ::cBNRONFS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BSERIENFS", ::cBSERIENFS, ::cBSERIENFS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CFILIALBCS", ::cCFILIALBCS, ::cCFILIALBCS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DCLIENFS", ::cDCLIENFS, ::cDCLIENFS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DLOJANFS", ::cDLOJANFS, ::cDLOJANFS , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure STRUCTSUCESSVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSFATDELBCS_STRUCTSUCESSVIEW
	WSDATA   cMESSAGETEXT              AS string OPTIONAL
	WSDATA   lOK                       AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFATDELBCS_STRUCTSUCESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFATDELBCS_STRUCTSUCESSVIEW
Return

WSMETHOD CLONE WSCLIENT WSFATDELBCS_STRUCTSUCESSVIEW
	Local oClone := WSFATDELBCS_STRUCTSUCESSVIEW():NEW()
	oClone:cMESSAGETEXT         := ::cMESSAGETEXT
	oClone:lOK                  := ::lOK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFATDELBCS_STRUCTSUCESSVIEW
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMESSAGETEXT       :=  WSAdvValue( oResponse,"_MESSAGETEXT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::lOK                :=  WSAdvValue( oResponse,"_OK","boolean",NIL,"Property lOK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return





#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSFATDELBCS ³ Autor ³Adilson Soeiro       ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela exclusao NFS de saida faturadas ³±±
±±³          ³                                                              ³±±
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

WSSTRUCT DELNFSStruct
	WSDATA	 AUserCode		AS String  
	WSDATA	 BNroNfs		As String  //Numero do documento 
	WSDATA	 BSerieNfs		As String  //Serie do documento
	WSDATA	 CFilialBcs		As String  //Filial
	WSDATA	 DClieNfs		As String  //Cliente/Fornecedor
	WSDATA	 DLojaNfs		As String  //Loja Documento
ENDWSSTRUCT 

WSSERVICE WSFATDELBCS   	DESCRIPTION 'Integração Protheus com SisJuri'
	WSDATA	 SucessView		As StructSucessView	 OPTIONAL	// Retorno de erro
	WSDATA	 StructDELNFS	As DELNFSStruct      			// Exclusao de NFS        
	WSDATA	 Header         As Array Of BrwHeader
	WSDATA	 HeaderType     As String
	WSMETHOD DELFATBCS		DESCRIPTION 'Exclusao de NFS'
ENDWSSERVICE 	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³DELFATBCS      ³                          ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Exclusão de FATURA-NFS BCS                                   ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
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
WSMETHOD DELFATBCS WSRECEIVE StructDELNFS WSSEND SucessView WSSERVICE WSFATDELBCS  // WSSEND SucessView

LOCAL aArea		:= GetArea()
LOCAL lRet		:= .T.
LOCAL cSvFilAnt	:= cFilAnt
LOCAL lFilBCS	:= .F.
LOCAL cFilBCS	:= ""
LOCAL cDoc		:= ""		
LOCAL cSerie	:= ""
LOCAL cCodCli	:= ""
LOCAL cLojaCli	:= ""            

LOCAL aRegSD2	:= {}
LOCAL aRegSE1	:= {}
LOCAL aRegSE2	:= {}
LOCAL aErros	:= {}
LOCAL cErros	:= ""
LOCAL nX        := 0

lMsErroAuto		:= .F.

If PrtChkUser(::StructDELNFS:AUserCode,"WSFATDELBCS","DELFATBCS") //Verificar com Denis a publicacao para associar ao usuario 

	cDoc	:= PadR(::StructDELNFS:BNroNfs,TamSx3("D2_DOC")[1] )
	cSerie	:= PadR(::StructDELNFS:BSerieNfs,TamSx3("D2_SERIE")[1] )
    cFilBCS	:= strzero( val(::StructDELNFS:CFilialBcs),TamSx3("D2_FILIAL")[1]) 
    
	cCodCli	:= strzero( val(::StructDELNFS:DClieNfs),TamSx3("FSB_CODCLI")[1] )
	cLojaCli:= strzero( val(::StructDELNFS:DLojaNfs),TamSx3("FSB_LOJA")[1]   )

    If  cFilAnt <> cFilBCS
		dbselectArea("SM0")
		cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
  		cAche		:= SM0->M0_CODIGO + cFilBCS
		dbseek( cAche )
  		if !eof()
   		   cFilAnt	:= cFilBCS
   		   lFilBcs	:= .T.
  		Else
  			dbseek( cSvEmpFil )
			aadd(aErros, "Codigo da filial invalido" )
			::SucessView:OK := .F.
			::SucessView:MessageText := "Codigo da filial invalido"
		Endif
	Else
		lFilBcs		:= .F.
    Endif

    dbselectArea("SD2")
    SD2->(DbSetOrder(3))

	cAche	:= xFILIAL("SD2")+ cDOC + cSERIE + cCodCli + cLojaCli
	dbseek( cAche )
  	if eof()
		aadd(aErros, "NFS/Itens inexistente no cadastro " + trim(cDOC) + " serie " + trim(cSERIE)  )    
	Endif

	dbselectArea("SF2")
    SF2->(DbSetOrder(1))
	
	dbseek( cAche )
  	if eof()
		aadd(aErros, "NFS inexistente no cadastro " + trim(cDOC) + " serie " + trim(cSERIE)  )    
	Endif

	If len(aErros) = 0 .and. MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2) 


//      If SF2->(DbSeek(xFilial("SF2")+SE1->(E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA))) .And. ;
//          MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estorna o documento de saida                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                           
//			lAnulaSF3 := GetNewPar("MV_PLSCSF3","1") == "1" 

		MaDelNFS(aRegSD2, aRegSE1, aRegSE2, .F., .F., .F., .F.)
		::SucessView:OK := .T.
		::SucessView:MessageText := "NFS " + trim(cDOC) + " serie " + trim(cSERIE) + " excluida!"

	Else
		cErros := ""
		For nX := 1 To Len(aErros)
			cErros += aErros[nX] + Chr(13)+Chr(10)
		Next nX
	
//		lRet := .F.
//		SetSoapFault("DELFATBCS", "Dados da NFS com erros " + Chr(13)+Chr(10) + cErros)
		::SucessView:OK := .F.
		::SucessView:MessageText := "Dados da NFS com erros " + Chr(13)+Chr(10) + cErros
	Endif

Else 
//	lRet := .F.	
//	SetSoapFault("DELFATBCS","Usuário sem permissao de acesso.")		
	::SucessView:OK := .F.
	::SucessView:MessageText := "Usuario sem permissao de acesso."
Endif	

If lFilBCS
	cFilAnt := cSvFilAnt
	dbselectArea("SM0")
	dbseek( cSvFilAnt )
Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura area                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da funcao                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return lRet



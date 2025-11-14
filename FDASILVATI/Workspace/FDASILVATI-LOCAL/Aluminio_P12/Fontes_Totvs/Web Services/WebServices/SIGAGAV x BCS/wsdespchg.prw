#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSDESPCHG.apw?WSDL
Gerado em        01/20/09 11:51:30
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MNINOGF ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSDESPCHG
------------------------------------------------------------------------------- */

WSCLIENT WSWSDESPCHG

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD DESPCHGBCS

	WSDATA   _URL                      AS String
	WSDATA   oWSSTRUCTDESPCHG          AS WSDESPCHG_DESPCHGSTRUCT
	WSDATA   oWSDESPCHGBCSRESULT       AS WSDESPCHG_STRUCTSUCESSVIEW

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSDESPCHGSTRUCT          AS WSDESPCHG_DESPCHGSTRUCT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSDESPCHG
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSDESPCHG
	::oWSSTRUCTDESPCHG   := WSDESPCHG_DESPCHGSTRUCT():New()
	::oWSDESPCHGBCSRESULT := WSDESPCHG_STRUCTSUCESSVIEW():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDESPCHGSTRUCT   := ::oWSSTRUCTDESPCHG
Return

WSMETHOD RESET WSCLIENT WSWSDESPCHG
	::oWSSTRUCTDESPCHG   := NIL 
	::oWSDESPCHGBCSRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSDESPCHGSTRUCT   := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSDESPCHG
Local oClone := WSWSDESPCHG():New()
	oClone:_URL          := ::_URL 
	oClone:oWSSTRUCTDESPCHG :=  IIF(::oWSSTRUCTDESPCHG = NIL , NIL ,::oWSSTRUCTDESPCHG:Clone() )
	oClone:oWSDESPCHGBCSRESULT :=  IIF(::oWSDESPCHGBCSRESULT = NIL , NIL ,::oWSDESPCHGBCSRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSDESPCHGSTRUCT := oClone:oWSSTRUCTDESPCHG
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method DESPCHGBCS of Service WSWSDESPCHG
------------------------------------------------------------------------------- */

WSMETHOD DESPCHGBCS WSSEND oWSSTRUCTDESPCHG WSRECEIVE oWSDESPCHGBCSRESULT WSCLIENT WSWSDESPCHG
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DESPCHGBCS xmlns="http://187.94.58.10:11213/ws/">'
cSoap += WSSoapValue("STRUCTDESPCHG", ::oWSSTRUCTDESPCHG, oWSSTRUCTDESPCHG , "DESPCHGSTRUCT", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DESPCHGBCS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://187.94.58.10:11213/ws/DESPCHGBCS",; 
	"DOCUMENT","http://187.94.58.10:11213/ws/",,"1.031217",; 
	"http://187.94.58.10:11213/ws/WSDESPCHG.apw")

::Init()
::oWSDESPCHGBCSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_DESPCHGBCSRESPONSE:_DESPCHGBCSRESULT","STRUCTSUCESSVIEW",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure DESPCHGSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT WSDESPCHG_DESPCHGSTRUCT
	WSDATA   cAUSERCODE                AS string
	WSDATA   cBDESPCODDOC              AS string
	WSDATA   cBDESPGRUPO               AS string
	WSDATA   cBDESPID                  AS string
	WSDATA   cDDESPCODIGO              AS string
	WSDATA   cEDESPCASO                AS string
	WSDATA   cEDESPCLIE                AS string
	WSDATA   cEDESPLOJA                AS string
	WSDATA   cFDESPDESCR               AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSDESPCHG_DESPCHGSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSDESPCHG_DESPCHGSTRUCT
Return

WSMETHOD CLONE WSCLIENT WSDESPCHG_DESPCHGSTRUCT
	Local oClone := WSDESPCHG_DESPCHGSTRUCT():NEW()
	oClone:cAUSERCODE           := ::cAUSERCODE
	oClone:cBDESPCODDOC         := ::cBDESPCODDOC
	oClone:cBDESPGRUPO          := ::cBDESPGRUPO
	oClone:cBDESPID             := ::cBDESPID
	oClone:cDDESPCODIGO         := ::cDDESPCODIGO
	oClone:cEDESPCASO           := ::cEDESPCASO
	oClone:cEDESPCLIE           := ::cEDESPCLIE
	oClone:cEDESPLOJA           := ::cEDESPLOJA
	oClone:cFDESPDESCR          := ::cFDESPDESCR
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSDESPCHG_DESPCHGSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("AUSERCODE", ::cAUSERCODE, ::cAUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BDESPCODDOC", ::cBDESPCODDOC, ::cBDESPCODDOC , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BDESPGRUPO", ::cBDESPGRUPO, ::cBDESPGRUPO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BDESPID", ::cBDESPID, ::cBDESPID , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DDESPCODIGO", ::cDDESPCODIGO, ::cDDESPCODIGO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EDESPCASO", ::cEDESPCASO, ::cEDESPCASO , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EDESPCLIE", ::cEDESPCLIE, ::cEDESPCLIE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EDESPLOJA", ::cEDESPLOJA, ::cEDESPLOJA , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FDESPDESCR", ::cFDESPDESCR, ::cFDESPDESCR , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure STRUCTSUCESSVIEW
------------------------------------------------------------------------------- */

WSSTRUCT WSDESPCHG_STRUCTSUCESSVIEW
	WSDATA   cMESSAGETEXT              AS string OPTIONAL
	WSDATA   lOK                       AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSDESPCHG_STRUCTSUCESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSDESPCHG_STRUCTSUCESSVIEW
Return

WSMETHOD CLONE WSCLIENT WSDESPCHG_STRUCTSUCESSVIEW
	Local oClone := WSDESPCHG_STRUCTSUCESSVIEW():NEW()
	oClone:cMESSAGETEXT         := ::cMESSAGETEXT
	oClone:lOK                  := ::lOK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSDESPCHG_STRUCTSUCESSVIEW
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
±±³Fun‡…o    ³WSDESPCHG   ³ Autor ³Adilson Soeiro       ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela alteração da despesas           ³±±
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

WSSTRUCT DESPCHGStruct
	WSDATA	 AUserCode		As String  //codigo do usuario
    WSDATA	 BDespCodDoc	As String  //Codigo do doc Desp (10X)
	WSDATA	 BDespGrupo		As String  //Grupo  do doc       (6X)
    WSDATA	 BDespID		As String  //Codigo subitem ID   (8X)
    WSDATA	 DDespCodigo	As String  //Codigo da Despesa   (3X)
    WSDATA	 EDespCaso		As String  //Codigo do Caso     (11X)
    WSDATA	 EDespClie		As String  //Codigo do Cliente   (6X)
	WSDATA	 EDespLoja		As String  //Codigo do Loja      (2X)
    WSDATA	 FDespDescr		As String  //Descricao         (MEMO)
ENDWSSTRUCT 


WSSERVICE WSDESPCHG   	DESCRIPTION 'Integração Protheus com SisJuri'
	WSDATA	 SucessView		As StructSucessView	 OPTIONAL	// Retorno de erro
	WSDATA	 StructDESPCHG	As DESPCHGStruct      			        
	WSDATA	 Header         As Array Of BrwHeader
	WSDATA	 HeaderType     As String
	WSMETHOD DESPCHGBCS		DESCRIPTION 'Alteracao no Apontamento de Despesa pelo Sisjuri'
ENDWSSERVICE


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Method    ³DESPCHGBCS     ³                          ³ Data ³29.12.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Alteracao de Despesa realizada pela Sisjuri/BCS              ³±±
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
WSMETHOD DESPCHGBCS WSRECEIVE StructDESPCHG WSSEND SucessView WSSERVICE WSDESPCHG  // WSSEND SucessView

LOCAL aArea		:= GetArea()
LOCAL lRet		:= .T.

LOCAL aErros    := {}
LOCAL cErros    := ""
LOCAL cAcheItem	:= ""              
LOCAL cCodId	:= ""
LOCAL cCodDoc   := ""
LOCAL nX        := 0
LOCAL cCodDesp  := ""
LOCAL cAssunto  := ""
LOCAL cTEXTO    := ""
LOCAL cCodCli   := ""
LOCAL cLoja     := ""
LOCAL nThisOneFSI:= 1
LOCAL cDBASSUNTO := ""
LOCAL cDBTIPODES := ""
LOCAL lNenhumITEM:=.T.

dbselectArea("FSI")
FSI->(DbOrderNickName('FSI_MSIDEN')) 

If PrtChkUser(::StructDESPCHG:AUserCode,"WSDESPCHG","DESPCHGBCS") //Verificar com Denis a publicacao para associar ao usuario 

	cCodId	:= ::StructDESPCHG:BDespID
    cCodDoc := ::StructDESPCHG:BDespCodDoc

	cAcheItem = xFILIAL("FSI")+ cCodId
	dbseek( cAcheItem )

  	if eof()
		::SucessView:OK := .F.
		::SucessView:MessageText := "Codigo-ID de despesas inexistente no movimento de despesa " + cCodId

    Else
        nThisOneFSI := recno()
		cCodDesp	:= ::StructDESPCHG:DDespCodigo
        cTCodDesp   := strzero( val(cCodDesp), TamSx3("FSI_TIPOD")[1] ) 
		cAssunto	:= ::StructDESPCHG:EDespCaso
	    cCodCli		:= ::StructDESPCHG:EDespClie
        cTCodCli    := strzero( val(cCodCli), TamSx3("FSI_CODCLI")[1] )
        cTAssunto	:= strzero( val(cCodCli),5 ) + "-" + strzero( val(cAssunto),5 )
        cLoja		:= ::StructDESPCHG:EDespLoja
        cTLoja      := strzero( val(cLoja), TamSx3("FSI_LOJA")[1] )
		cTEXTO		:= ::StructDESPCHG:FDespDescr
      
        cDBASSUNTO	:= FSI_ASSUNT
        cDBTIPODES  := FSI_TIPOD

		aErros := {}
		dbselectArea("FSG")
		if !dbseek( xFilial("FSG")+cTCodDesp ) .and. !empty(cCodDesp)
			::SucessView:OK := .F.
			::SucessView:MessageText := "Codigo de despesa nao cadastrado: "+cCodDesp +"."
            aadd(aErros, "Codigo de despesa nao cadastrado: "+cCodDesp +".")
		endif

		dbselectArea("FSB")
		if !dbseek(xFilial("FSB")+cTAssunto) .and. !empty(cCodCli) .and. !empty(cAssunto) 
			::SucessView:OK := .F.
			::SucessView:MessageText := "Codigo do assunto nao cadastrado: "+cAssunto+ "."
            aadd(aErros,"Codigo do assunto nao cadastrado: "+cAssunto+ ".")
		endif

		dbselectArea("SA1")
		SA1->(DbSetOrder(1))

		if !dbseek(xFilial("SA1") + cTCodCli + cTLoja ) .and. !empty(cCodCli) .and. !empty(cLoja) 
			::SucessView:OK := .F.
			::SucessView:MessageText := "Codigo do cliente e loja nao cadastrados: "+ trim(cCodCli) + " e " + trim(cLoja) + "."
            aadd(aErros,"Codigo do cliente e loja nao cadastrados: " + trim(cCodCli) + " e " + trim(cLoja) + "." )
		endif

		if  empty(cCodDesp) .or.;
			empty(cAssunto) .or.;
			empty(cCodCli)  .or.;
			empty(cLoja)
		//	nQtdeItem = 0  // cTEXTO -> No campo memo nao tera criterio para o campo vazio
			::SucessView:OK := .F.
			::SucessView:MessageText := "Campos nulos! Verifique os dados de entrada."
            aadd(aErros, "Campos nulos! Verifique os dados de entrada.")
		endif

		dbselectArea("FSI")
		if FSI->FSI_FFATU=="1"
			::SucessView:OK := .F.
			::SucessView:MessageText := "Item ja faturado! Nao e permitido alteracao nos dados."
            aadd(aErros, "Item ja faturado! Nao e permitido alteracao nos dados.")
        endif

        if cDBTIPODES <> cTCodDesp .or. ;
		   cDBASSUNTO <> cTAssunto  // Client-Assunto xxxxx-xxxxx (11X)

            // Verifique se ha algum item no documento
            // Caso tenha alteracao no codigo do cliente ou no assunto ou  tipo de despesa
            // serah visto se ha algun item existente no documento
            
			FSI->(DbOrderNickName('FSI_CODDOC'))
			dbseek( xFILIAL("FSI")+cCodDoc )

			lNenhumITEM := .T.
			FSI->(DbEval( 	{ || lNenhumITEM := .F. }, ;
							{ || FSI->FSI_ASSUNT == cTAssunto .and. FSI_TIPOD == cTCodDesp } , ;
							{ || FSI->FSI_FILIAL == xFilial("FSI") .and. FSI->FSI_CODDOC == cCodDoc .and. lNenhumITEM }, ;
							Nil, Nil, .T.) )  // Avalia se ha alguma despesa do documento foi faturada

	       	if !lNenhumITEM
				::SucessView:OK := .F.
				::SucessView:MessageText := "Codigo do Assunto/GAV com o tipo de despesa ja existente no doc. despesa."
            	aadd(aErros, "Codigo do Assunto/GAV com o tipo de despesa ja existente no doc. despesa.")
	        endif

			FSI->(DbOrderNickName('FSI_MSIDEN')) 
	        dbgoto( nThisOneFSI )
		endif

		If len(aErros) = 0

		FSI->(Reclock("FSI",.F.))
		FSI->FSI_TIPOD	:= cTCodDesp
		FSI->FSI_CODCLI	:= cTCodCli
		FSI->FSI_LOJA	:= cTLoja
		FSI->FSI_ASSUNT	:= cTAssunto
		FSI->(MsUnlock())          

		//MSMM(FSI->FSI_CODRAT,len(cTEXTO),,cTEXTO,1,,,"FSI","FSI_CODRAT","FTZ" )
		MSMM(FSI->FSI_CODRAT,,,cTEXTO,1,,,"FSI","FSI_CODRAT","FTZ" )

		::SucessView:OK := .T.
		::SucessView:MessageText := "Gravacao no documento de despesa " + cCodDoc + " com sucesso."

		Else
		cErros := ""
		For nX := 1 To Len(aErros)
			cErros += aErros[nX] + Chr(13)+Chr(10)
		Next nX
	
//		lRet := .F.
//		SetSoapFault("DELFATBCS", "Dados da NFS com erros " + Chr(13)+Chr(10) + cErros)
		::SucessView:OK := .F.
		::SucessView:MessageText := "Dados inconsistentes na alteracao de Despesas" + Chr(13)+Chr(10) + cErros
		Endif

	Endif
	
Else 
//	lRet := .F.	
//	SetSoapFault("DELFATBCS","Usuário sem permissao de acesso.")		
	::SucessView:OK := .F.
	::SucessView:MessageText := "Usuario sem permissao de acesso."
Endif	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura area                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da funcao                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return lRet

//	cDESCRI  := "Teste"			// (48X)
//	cTIMEK  := "RCR"			// (8X) deve ser utilizado a funcao TRIM
//	cGrpDESP:= "000001"			// (6X)
//	cSeqDESP:= "0000 0000 02"	// (10X)
//  cRATEIO := "0000 0009"      // (8X)
//	ncCodDESP:= 1 - 5			// (3X) 005 - Refeicao
// 	cMoeda  := "1"              // "1" Real
//	nValor  := 100.50
//	cDataApon	:= "2008-11-14" // yyyy-mm-aa
//	nCodCli	:= 34               // (6X) 0000 34
//	nCodCASO:= 1 - 10           // (11X)0000 0000 004 
//	nqtde	:= 10

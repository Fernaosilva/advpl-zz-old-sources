#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/BILL.apw?WSDL
Gerado em        06/19/09 18:47:09
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _CMKJGLG ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSBILL
------------------------------------------------------------------------------- */

WSCLIENT WSBILL

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD BCSPREPAYMENT

	WSDATA   _URL                      AS String
	WSDATA   oWSBCSSTRUCTPREPAYMENT    AS BILL_BCSPREPAYMENTSTRUCT
	WSDATA   lBDELETE                  AS boolean
	WSDATA   lBINSERT                  AS boolean
	WSDATA   lBUPDATE                  AS boolean
	WSDATA   oWSBCSPREPAYMENTRESULT    AS BILL_BCSSTRUCTSUCESSVIEW

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSBCSPREPAYMENTSTRUCT    AS BILL_BCSPREPAYMENTSTRUCT

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSBILL
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.081215P-20090220] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSBILL
	::oWSBCSSTRUCTPREPAYMENT := BILL_BCSPREPAYMENTSTRUCT():New()
	::oWSBCSPREPAYMENTRESULT := BILL_BCSSTRUCTSUCESSVIEW():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSBCSPREPAYMENTSTRUCT := ::oWSBCSSTRUCTPREPAYMENT
Return

WSMETHOD RESET WSCLIENT WSBILL
	::oWSBCSSTRUCTPREPAYMENT := NIL 
	::lBDELETE           := NIL 
	::lBINSERT           := NIL 
	::lBUPDATE           := NIL 
	::oWSBCSPREPAYMENTRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSBCSPREPAYMENTSTRUCT := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSBILL
Local oClone := WSBILL():New()
	oClone:_URL          := ::_URL 
	oClone:oWSBCSSTRUCTPREPAYMENT :=  IIF(::oWSBCSSTRUCTPREPAYMENT = NIL , NIL ,::oWSBCSSTRUCTPREPAYMENT:Clone() )
	oClone:lBDELETE      := ::lBDELETE
	oClone:lBINSERT      := ::lBINSERT
	oClone:lBUPDATE      := ::lBUPDATE
	oClone:oWSBCSPREPAYMENTRESULT :=  IIF(::oWSBCSPREPAYMENTRESULT = NIL , NIL ,::oWSBCSPREPAYMENTRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSBCSPREPAYMENTSTRUCT := oClone:oWSBCSSTRUCTPREPAYMENT
Return oClone

// WSDL Method BCSPREPAYMENT of Service WSBILL

WSMETHOD BCSPREPAYMENT WSSEND oWSBCSSTRUCTPREPAYMENT,lBDELETE,lBINSERT,lBUPDATE WSRECEIVE oWSBCSPREPAYMENTRESULT WSCLIENT WSBILL
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<BCSPREPAYMENT xmlns="http://187.94.58.10:11213/ws/">'
cSoap += WSSoapValue("BCSSTRUCTPREPAYMENT", ::oWSBCSSTRUCTPREPAYMENT, oWSBCSSTRUCTPREPAYMENT , "BCSPREPAYMENTSTRUCT", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BDELETE", ::lBDELETE, lBDELETE , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BINSERT", ::lBINSERT, lBINSERT , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("BUPDATE", ::lBUPDATE, lBUPDATE , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += "</BCSPREPAYMENT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://187.94.58.10:11213/ws/",; 
	"DOCUMENT","http://187.94.58.10:11213/ws/",,"1.031217",; 
	"http://187.94.58.10:11213/ws/BILL.apw")

::Init()
::oWSBCSPREPAYMENTRESULT:SoapRecv( WSAdvValue( oXmlRet,"_BCSPREPAYMENTRESPONSE:_BCSPREPAYMENTRESULT","BCSSTRUCTSUCESSVIEW",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure BCSPREPAYMENTSTRUCT

WSSTRUCT BILL_BCSPREPAYMENTSTRUCT
	WSDATA   cAUSERCODE                AS string
	WSDATA   cBANKACCOUNT              AS string
	WSDATA   cBANKBRANCH               AS string
	WSDATA   cBANKCODE                 AS string
	WSDATA   cBILLALLOTMENT            AS string
	WSDATA   cBILLNUMBER               AS string
	WSDATA   cBILLPREFIX               AS string
	WSDATA   nBILLTXCOFINS             AS float
	WSDATA   nBILLTXCSLL               AS float
	WSDATA   nBILLTXINSS               AS float
	WSDATA   nBILLTXIRRF               AS float
	WSDATA   nBILLTXISS                AS float
	WSDATA   nBILLTXPIS                AS float
	WSDATA   cBILLTYPE                 AS string
	WSDATA   nBILLVLRD                 AS float
	WSDATA   nBILLVLRH                 AS float
	WSDATA   cBILLXFILIAL              AS string
	WSDATA   nCURRENCY                 AS integer
	WSDATA   cCUSTOMERCODE             AS string
	WSDATA   cCUSTOMERUNIT             AS string
	WSDATA   cEMISSIONDATE             AS string
	WSDATA   cFINANCIALNATURE          AS string
	WSDATA   nNATIONALCURRENCYVALUE    AS float
	WSDATA   cOVERCOMINGDATE           AS string
	WSDATA   cREALOVERCOMINGDATE       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT BILL_BCSPREPAYMENTSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT BILL_BCSPREPAYMENTSTRUCT
Return

WSMETHOD CLONE WSCLIENT BILL_BCSPREPAYMENTSTRUCT
	Local oClone := BILL_BCSPREPAYMENTSTRUCT():NEW()
	oClone:cAUSERCODE           := ::cAUSERCODE
	oClone:cBANKACCOUNT         := ::cBANKACCOUNT
	oClone:cBANKBRANCH          := ::cBANKBRANCH
	oClone:cBANKCODE            := ::cBANKCODE
	oClone:cBILLALLOTMENT       := ::cBILLALLOTMENT
	oClone:cBILLNUMBER          := ::cBILLNUMBER
	oClone:cBILLPREFIX          := ::cBILLPREFIX
	oClone:nBILLTXCOFINS        := ::nBILLTXCOFINS
	oClone:nBILLTXCSLL          := ::nBILLTXCSLL
	oClone:nBILLTXINSS          := ::nBILLTXINSS
	oClone:nBILLTXIRRF          := ::nBILLTXIRRF
	oClone:nBILLTXISS           := ::nBILLTXISS
	oClone:nBILLTXPIS           := ::nBILLTXPIS
	oClone:cBILLTYPE            := ::cBILLTYPE
	oClone:nBILLVLRD            := ::nBILLVLRD
	oClone:nBILLVLRH            := ::nBILLVLRH
	oClone:cBILLXFILIAL         := ::cBILLXFILIAL
	oClone:nCURRENCY            := ::nCURRENCY
	oClone:cCUSTOMERCODE        := ::cCUSTOMERCODE
	oClone:cCUSTOMERUNIT        := ::cCUSTOMERUNIT
	oClone:cEMISSIONDATE        := ::cEMISSIONDATE
	oClone:cFINANCIALNATURE     := ::cFINANCIALNATURE
	oClone:nNATIONALCURRENCYVALUE := ::nNATIONALCURRENCYVALUE
	oClone:cOVERCOMINGDATE      := ::cOVERCOMINGDATE
	oClone:cREALOVERCOMINGDATE  := ::cREALOVERCOMINGDATE
Return oClone

WSMETHOD SOAPSEND WSCLIENT BILL_BCSPREPAYMENTSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("AUSERCODE", ::cAUSERCODE, ::cAUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BANKACCOUNT", ::cBANKACCOUNT, ::cBANKACCOUNT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BANKBRANCH", ::cBANKBRANCH, ::cBANKBRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BANKCODE", ::cBANKCODE, ::cBANKCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLALLOTMENT", ::cBILLALLOTMENT, ::cBILLALLOTMENT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLNUMBER", ::cBILLNUMBER, ::cBILLNUMBER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLPREFIX", ::cBILLPREFIX, ::cBILLPREFIX , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXCOFINS", ::nBILLTXCOFINS, ::nBILLTXCOFINS , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXCSLL", ::nBILLTXCSLL, ::nBILLTXCSLL , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXINSS", ::nBILLTXINSS, ::nBILLTXINSS , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXIRRF", ::nBILLTXIRRF, ::nBILLTXIRRF , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXISS", ::nBILLTXISS, ::nBILLTXISS , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTXPIS", ::nBILLTXPIS, ::nBILLTXPIS , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLTYPE", ::cBILLTYPE, ::cBILLTYPE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLVLRD", ::nBILLVLRD, ::nBILLVLRD , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLVLRH", ::nBILLVLRH, ::nBILLVLRH , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BILLXFILIAL", ::cBILLXFILIAL, ::cBILLXFILIAL , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CURRENCY", ::nCURRENCY, ::nCURRENCY , "integer", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMERCODE", ::cCUSTOMERCODE, ::cCUSTOMERCODE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMERUNIT", ::cCUSTOMERUNIT, ::cCUSTOMERUNIT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EMISSIONDATE", ::cEMISSIONDATE, ::cEMISSIONDATE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINANCIALNATURE", ::cFINANCIALNATURE, ::cFINANCIALNATURE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NATIONALCURRENCYVALUE", ::nNATIONALCURRENCYVALUE, ::nNATIONALCURRENCYVALUE , "float", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("OVERCOMINGDATE", ::cOVERCOMINGDATE, ::cOVERCOMINGDATE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("REALOVERCOMINGDATE", ::cREALOVERCOMINGDATE, ::cREALOVERCOMINGDATE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure BCSSTRUCTSUCESSVIEW

WSSTRUCT BILL_BCSSTRUCTSUCESSVIEW
	WSDATA   cMESSAGETEXT              AS string OPTIONAL
	WSDATA   lOK                       AS boolean
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT BILL_BCSSTRUCTSUCESSVIEW
	::Init()
Return Self

WSMETHOD INIT WSCLIENT BILL_BCSSTRUCTSUCESSVIEW
Return

WSMETHOD CLONE WSCLIENT BILL_BCSSTRUCTSUCESSVIEW
	Local oClone := BILL_BCSSTRUCTSUCESSVIEW():NEW()
	oClone:cMESSAGETEXT         := ::cMESSAGETEXT
	oClone:lOK                  := ::lOK
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT BILL_BCSSTRUCTSUCESSVIEW
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMESSAGETEXT       :=  WSAdvValue( oResponse,"_MESSAGETEXT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::lOK                :=  WSAdvValue( oResponse,"_OK","boolean",NIL,"Property lOK as s:boolean on SOAP Response not found.",NIL,"L",NIL,NIL) 
Return






#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posições dos elementos do array com os dados de impostos	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

#define _IIRRF			1 // Elemento com o valor do IRRF
#define _IISS			2 // Elemento com o valor do ISS
#define _IINSS			3 // Elemento com o valor do INSS
#define _ICSLL			4 // Elemento com o valor do CSLL
#define _IPIS			5 // Elemento com o valor do PIS
#define _ICOFINS		6 // Elemento com o valor do COFINS

///////////////////////////////////////////////////////
// ESTRUTURA CONTENDO RETORNO DO WS (T OU F) E MENSAGEM
WSSTRUCT BCSstructSucessView
	WSDATA OK						AS Boolean 							// F ou T caso o webservice funcione ou de algum erro
	WSDATA MessageText				AS String				OPTIONAL	// Msg de erro caso ocorra
ENDWSSTRUCT                   


WSSTRUCT BCSprepaymentStruct
	WSDATA AUserCode				AS String
	WSDATA BillPrefix				As String				// Prefixo do titulo
	WSDATA BillNumber				As String				// Numero do titulo
	WSDATA BillAllotment			As String				// Parcela do titulo
	WSDATA BillType					As String				// Tipo do titulo 
	WSDATA FinancialNature			As String				// Natureza
	WSDATA CustomerCode				As String				// Cliente relacionado ao titulo
	WSDATA CustomerUnit				As String				// Loja do cliente
	WSDATA EmissionDate				As String				// Data de emissao (20080530)
	WSDATA OverComingDate			As String				// Vencimento do titulo
	WSDATA RealOverComingDate		As String				// Vencimento real do titulo
	WSDATA BillVlrH					As Float	            // Integer			// Valor do titulo Hnonorario
	WSDATA BillVlrD					As Float	            // Integer			// Valor do titulo Despesa
	WSDATA NationalCurrencyValue	As Float				// Valor do titulo na moeda nacional
	WSDATA Currency					As Integer				// Moeda do titulo
	WSDATA BankCode					As String				// Numero do banco para o qual o titulo deve ser transferido no microsiga
	WSDATA BankBranch				As String				// agencia bancaria
	WSDATA BankAccount				As String				// conta bancaria
	WSDATA BillxFilial				As String	            // Filial/Escritorio
    WSDATA BillTxIRRF				As Float 		        // TAXA IMPOSTO IRRF
    WSDATA BillTxISS				As Float 		        // TAXA IMPOSTO ISS
    WSDATA BillTxINSS				As Float 		        // TAXA IMPOSTO INSS
    WSDATA BillTxCSLL				As Float 		        // TAXA IMPOSTO CSLL
    WSDATA BillTxCOFINS				As Float 		        // TAXA IMPOSTO COFINS
    WSDATA BillTxPIS				As Float 		        // TAXA IMPOSTP PIS
ENDWSSTRUCT 

WSSERVICE BILL DESCRIPTION "Integracao entre SisJuri e Microsiga-Protheus"

	////////////////
	// Dados simples
	WSDATA bDelete					As Boolean	OPTIONAL	// Indica se o registro devera ser excluído
	WSDATA bInsert					As Boolean	OPTIONAL	// Indica se o registro devera ser incluído
	WSDATA bUpdate					As Boolean	OPTIONAL	// Indica se o registro devera ser alterado


	/////////////
	// Estruturas
	WSDATA BCSsucessView			As BCSstructSucessView	OPTIONAL	// Retorno de erro
	WSDATA BCSstructPrepayment		As BCSprepaymentStruct				// Inclui Titulo a Receber        

	//////////
	// Métodos
	WSMETHOD BCSPrepayment			DESCRIPTION "Método que inclui o título a receber no sistema Microsiga Protheus"			

ENDWSSERVICE


/*----------------------------------------------------------------/
Nome.: SetPrepayment
Data.: 29.08.2007
Autor: Juliana Barros Mariano
Autor: Adilson Soeiro de Oliveira / Integracao Sisjuro, criacao de log, etc 

Uso..: Integração com Gtracs/Bilhetagem

DESCRICAO
---------
Inclui titulo a receber                               
/----------------------------------------------------------------*/
WSMETHOD BCSPrepayment WSRECEIVE BCSstructPrepayment, bDelete, bInsert, bUpdate WSSEND BCSsucessView WSSERVICE BILL

Local aArea		:= GetArea()
Local cSvFilAnt	:= cFilAnt
Local cFilBCS	:= ""
Local lFilBCS	:= .F.
Local lErrorFil	:= .F.

Local cNatHon	:= SuperGetMv("MV_GAVNTHO",.F.,"") // Natureza padrão para honorários
Local cNatDes	:= SuperGetMv("MV_GAVNTDE",.F.,"") // Natureza padrão para despesas
// Local nVlrMinIR := SuperGetMv("MV_VLRETIR",.F., 0) // Valor minimo Retido para o IRRF - Impostos calculado no Sisjuri

Local aFin040	:= {}
Local aFin040D	:= {}
Local aBKPFin040:= {}
Local aErro		:= {}
Local cErro		:= ""
Local cKey		:= ""
Local cNatureza	:= ""
Local nX		:= 0		
Local nTipo		:= 0
Local nBillVlrHon:= 0
Local nBillVlrDes:= 0
Local nBillVlrS	:= 0
Local nBillTotal:= 0
Local lRet		:= .T.  
Local lachei	:= .F.

Local cCodClie	:= ""
Local cLoja		:= ""
Local cPrefx    := PadR(::BCSstructPrepayment:BillPrefix,    Len(SE1->E1_PREFIXO))
Local cTit		:= PadR(::BCSstructPrepayment:BillNumber,    Len(SE1->E1_NUM))
Local cParcela  := PadR(::BCSstructPrepayment:BillAllotment, Len(SE1->E1_PARCELA))
Local cTip      := PadR(::BCSstructPrepayment:BillType,      Len(SE1->E1_TIPO))

// Local aImpostos	:= {}  // Os impostos serao calculados pelo sistema SISJURI
// Ativa o recurso LOG de escrevendo os Titulos recebidos/WEB
Local cLogTitulo:= GetNewPar('MV_GAVLOGT','2')
// Define o tamanho de digitos na numeração do documento de entrada na tabela "SE1"
Local nTamSE1   := GetNewPar("MV_MGV40D",6)

Private lMsErroAuto		:= .F. // variavel interna da rotina automatica	   	
Private lAutoErrNoFile	:= .T.
Private lMsHelpAuto		:= .T. // se .t. direciona as mensagens de help para o arq. de log  
Private WS_EMIS1


//////////////////////////////////
// Validacao de parametros de acao
// If !VldAction( ::bDelete, ::bInsert, ::bUpdate, @::BCSSucessView )
// 		Return lRet
// EndIf


// Sessao A - POSICIONAMENTO DA FILIAL
cFilBCS := strzero( val(::BCSstructPrepayment:BillXFilial),TamSx3("M0_FILIAL")[1] ) 

If	cFilAnt <> cFilBCS
	dbselectArea("SM0")
	cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
	cAche		:= SM0->M0_CODIGO + cFilBCS
	dbseek( cAche )
	If !eof()
		cFilAnt :=cFilBCS
		lFilBcs := .T.
	Else
        // Cod. Filial BCS inexistente, retorno da filial do sistema
		dbseek( cSvEmpFil )
        lErrorFil := .T.
	Endif
Else
	lFilBcs := .F.
Endif


// Sessao B - TRATAMENTO NOS DADOS - NUMERACAO DO DOCUMENTO SE1, Cliente, Loja
	// Tratamento na numeracao do documento SE1
	// O cliente Siqueira Castro trata com 6 digitos e as demais casas (3) sao conpletadas com brancos
	// O tamanho no campo "E1_NUM" no dicionario eh 9.
	// O cliente trata o dado com a) 6 digitos, b)com zeros a esquerda c) 3 ultima casas com brancos

//If TamSX3("E1_NUM")[1] < nTamSE1+1 
//	cTit := strzero( val(cTit), TamSX3("E1_NUM")[1] )
//Else
	cTit := strzero( val(cTit), nTamSE1) + space( TamSX3("E1_NUM")[1] - nTamSE1 )
	ALERT(CTIT)
//Endif

cCodClie	:= strzero( val(::BCSstructPrepayment:CustomerCode),TamSx3("E1_CLIENTE")[1] )

// Alterado em 06/08/14 por Rodrigo e Cristiano // Adequacao do Campo Loja

cLoja		:= strzero( val(::BCSstructPrepayment:CustomerUnit), TamSx3("E1_LOJA")[1] ) 
   
cFilBCS 	:= strzero( val(::BCSstructPrepayment:BillXFilial),TamSx3("E1_FILIAL")[1] ) 

// definicao logo abaixo
// ::BCSstructPrepayment:CustomerCode := cCodClie
// ::BCSstructPrepayment:CustomerUnit := cLoja

nBillVlrHon	:= ( ::BCSstructPrepayment:BillVlrH )
nBillVlrDes	:= ( ::BCSstructPrepayment:BillVlrD )
nBillTotal  := ( ::BCSstructPrepayment:NationalCurrencyValue )
nBillVlrS   := ( nBillVlrHon + nBillVlrDes)
WS_EMIS1	:= u_AtDateFormat( ::BCSstructPrepayment:EmissionDate )
nTipo       := TipoRetorno( ::bInsert, ::bUpdate, ::bDelete )



// Sessao C - Tratamento de dados - Posicionamento no cadastro de clientes

dbselectArea("SA1")
SA1->( DbSetOrder(1) )
SA1->( DbSeek(xFilial("SA1")+ cCodClie + cLOJA ) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Definindo variaveis de natureza ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// SISJURI nao trabalha com NATUREZA. O campo sera vazio.
		// ::BCSstructPrepayment:FinancialNature := cNatureza

   		If nBillVlrHon > 0
			cNatHon	:= If(!Empty(SA1->A1_NATUREZ),SA1->A1_NATUREZ, cNatHon )
			cNatureza := cNatHon  // Natureza Padrao "311102" ou 1010001 (1010001 a 1010005)
   		Else      
			cNatureza := cNatDes  // Natureza Padrao "412454" ou 1010004 (1010001 a 1010005)
		Endif

alert(::BCSstructPrepayment:BillNumber)

// Sessao D - Dados de entrada para validacao do EXECAUTO
aadd(aFIN040, {"E1_PREFIXO", PadR(::BCSstructPrepayment:BillPrefix,Len(SE1->E1_PREFIXO)), Nil} )
//aadd(aFIN040, {"E1_NUM"    , PadR(::BCSstructPrepayment:BillNumber,Len(SE1->E1_NUM)) , Nil} )
alert("xx" + ctit )
aadd(aFIN040, {"E1_NUM"    , cTit , Nil} )
aadd(aFIN040, {"E1_PARCELA", PadR(::BCSstructPrepayment:BillAllotment,Len(SE1->E1_PARCELA)) ,Nil} )
aadd(aFIN040, {"E1_TIPO"   , PadR(::BCSstructPrepayment:BillType,Len(SE1->E1_TIPO)) ,Nil} )
aadd(aFIN040, {"E1_NATUREZ", ::BCSstructPrepayment:FinancialNature ,Nil} )
aadd(aFIN040, {"E1_CLIENTE", PadR(::BCSstructPrepayment:CustomerCode,Len(SE1->E1_CLIENTE)) ,Nil} )
aadd(aFIN040, {"E1_LOJA"   , PadR(::BCSstructPrepayment:CustomerUnit,Len(SE1->E1_LOJA)) ,Nil} )
aadd(aFIN040, {"E1_EMISSAO", u_AtDateFormat( ::BCSstructPrepayment:EmissionDate ) ,Nil} )
aadd(aFIN040, {"E1_EMIS1"  , u_AtDateFormat( ::BCSstructPrepayment:EmissionDate ) ,Nil} )
aadd(aFIN040, {"E1_VENCTO" , u_AtDateFormat( ::BCSstructPrepayment:OverComingDate ) ,Nil} )
aadd(aFIN040, {"E1_VALOR"  , nBillVlrS ,Nil} )
aadd(aFIN040, {"E1_E_BCS"  , "1" ,Nil} )
aadd(aFIN040, {"E1_VLCRUZ" , ::BCSstructPrepayment:NationalCurrencyValue ,Nil} )
aadd(aFIN040, {"E1_MOEDA"  , iif(Empty(::BCSstructPrepayment:Currency), 1, ::BCSstructPrepayment:Currency)	,Nil} )
aadd(aFIN040, {"CBCOAUTO"  , PadR(::BCSstructPrepayment:BankCode   ,TamSx3("E1_PORTADO")[1]) ,Nil} )
aadd(aFIN040, {"CAGEAUTO"  , PadR(::BCSstructPrepayment:BankBranch ,TamSx3("E1_AGEDEP" )[1]) ,Nil} )
aadd(aFIN040, {"CCTAAUTO"  , PadR(::BCSstructPrepayment:BankAccount,TamSx3("E1_CONTA"  )[1]) 	,Nil} )
aadd(aFIN040, {"E1_FILIAL" , ::BCSstructPrepayment:BillXFilial, Nil} )
aadd(aFIN040, {"E1_ORIGEM", "WSBCS" , Nil} )
aadd(aFIN040, {"E1_IRRF"  , ::BCSstructPrepayment:BillTXIRRF,   Nil} ) // aFIN040[22]
aadd(aFIN040, {"E1_ISS"   , ::BCSstructPrepayment:BillTXISS,    Nil} ) // aFIN040[23]
aadd(aFIN040, {"E1_INSS"  , ::BCSstructPrepayment:BillTXINSS,   Nil} ) // aFIN040[24]
aadd(aFIN040, {"E1_CSLL"  , ::BCSstructPrepayment:BillTXCSLL,   Nil} ) // aFIN040[25]
aadd(aFIN040, {"E1_COFINS", ::BCSstructPrepayment:BillTXCOFINS, Nil} ) // aFIN040[26]
aadd(aFIN040, {"E1_PIS"   , ::BCSstructPrepayment:BillTXPIS,    Nil} ) // aFIN040[27]
			
If !Empty( ::BCSstructPrepayment:RealOverComingDate )
	// aadd(aFIN040, {"E1_VENCREA", AtDateFormat( ::BCSstructPrepayment:RealOverComingDate ) ,Nil} )
	aadd(aFIN040, {"E1_VENCREA", Datavalida( u_AtDateFormat( ::BCSstructPrepayment:OverComingDate ),.T.) , Nil} )
EndIf

	// usado na escrita do log
aBkpFIN040 := aClone( aFIN040 )  
	// a finalidade de exibir NIL no LOG caso nao sejam calculado qualquer imposto fora da funcao EXECAUTO  

	// aadd(aBkpFIN040, {"E1_IRRF"  ,, Nil} ) // aFIN040[22]
	// aadd(aBkpFIN040, {"E1_ISS"   ,, Nil} ) // aFIN040[23]
	// aadd(aBkpFIN040, {"E1_INSS"  ,, Nil} ) // aFIN040[24]
	// aadd(aBkpFIN040, {"E1_CSLL"  ,, Nil} ) // aFIN040[25]
	// aadd(aBkpFIN040, {"E1_COFINS",, Nil} ) // aFIN040[26]
	// aadd(aBkpFIN040, {"E1_PIS"   ,, Nil} ) // aFIN040[27]

	// Tratamento do input de dados para serem validados pela funcao <EXECAUTO>
aFIN040[5][2] := cNatureza
aFIN040[6][2] := cCodClie
aFIN040[7][2] := cLoja
aFIN040[18][2]:= xFilial("SE1")


If  PrtChkUser(::BCSstructPrepayment:AUserCode,"WSBILL","SETPREPAYMENT","SE1")

	If	!Empty(::BCSstructPrepayment:BillPrefix)		.and.;
		!Empty(::BCSstructPrepayment:BillNumber)		.and.;
		!Empty(::BCSstructPrepayment:CustomerCode)		.and.;
		!Empty(::BCSstructPrepayment:CustomerUnit)		.and.;
		!Empty(::BCSstructPrepayment:EmissionDate)		.and.;
		!Empty(::BCSstructPrepayment:OverComingDate)	.and.;
		!Empty(::BCSstructPrepayment:NationalCurrencyValue) .and.;
		!Empty(::BCSstructPrepayment:BillType).and.;
		!Empty(::BCSstructPrepayment:BillXFilial)		
		// parcela unica do titulo o campo de "parcela" sera gravado brancos. - consistencia abaixo excluida. 
		// !Empty(::BCSstructPrepayment:BillAllotment)	.and.;

        Do Case
			Case !u_VldAction( ::bDelete, ::bInsert, ::bUpdate, @::BCSsucessView )
                cErro := ( ::BCSsucessView:MessageText ) + chr(13) + chr(10)
			Case nTipo == 0 
				::BCSsucessView:OK := .F.
				cErro := "Informe a funcao desejada (inclusao, alteracao, exclusao) do titulo a receber." + chr(13) + chr(10) 
				::BCSsucessView:MessageText := "Informe a funcao desejada (inclusao, alteracao, exclusao) do titulo a receber."
            Case lErrorFil
				::BCSsucessView:OK	:= .F.
                cErro := "Codigo de Filial invalido" + chr(13) + chr(10)
				::BCSsucessView:MessageText := "Codigo de Filial invalido"					
			Case cNatureza <> cNatHon .and. cNatureza <> cNatDes
				::BCSsucessView:OK	:= .F.
				cErro := "Codigo da Natureza nao e 311102(Honorario) ou 412454 (Despesa)" + chr(13) + chr(10)
				::BCSsucessView:MessageText := "Codigo da Natureza nao e 311102(Honorario) ou 412454 (Despesa)"					
            Case nBillVlrHon = 0 .and. nBillVlrDes = 0
				::BCSsucessView:OK	:= .F.
				cErro := "Sem valor para a fatura" + chr(13) + chr(10)
				::BCSsucessView:MessageText := "Sem valor para a fatura"
            Case nBillVlrS <> nBillTotal
				::BCSsucessView:OK	:= .F.
				cErro := "Valores incorretos no total da fatura" + chr(13) + chr(10)
				::BCSsucessView:MessageText := "Valores incorretos no total da fatura"

        	Otherwise
				// 	Os impostos calculado separamente para o valor honorario e valor de despesa
				//	Nao sera calculado os impostos pelo PROTHEUS. O calculo sera pelo SISJURI.
				// 	If nBillVlrHon > 0 .and. nBillVlrDes > 0
				//
				// 		nX = len( aFIN040 )
				// 		aadd(aFIN040, {"E1_IRRF"  ,, Nil} ) // aFIN040[22]
				// 		aadd(aFIN040, {"E1_ISS"   ,, Nil} ) // aFIN040[23]
				// 		aadd(aFIN040, {"E1_INSS"  ,, Nil} ) // aFIN040[24]
				// 		aadd(aFIN040, {"E1_CSLL"  ,, Nil} ) // aFIN040[25]
				// 		aadd(aFIN040, {"E1_COFINS",, Nil} ) // aFIN040[26]
				// 		aadd(aFIN040, {"E1_PIS"   ,, Nil} ) // aFIN040[27]
				// 	
				// 		aImpostos := {}
				// 		// Parametros: Valor, Natureza, Cliente, Loja, Dt venci/o (caso não tenha a Data trabalha com o Default
				// 		aAdd(aImpostos,GavCalcImp( nBillVlrHon, cNatHon, cCodClie, cLoja, ))
				// 		aAdd(aImpostos,GavCalcImp( nBillVlrDes, cNatDes, cCodClie, cLoja, ))
				//
				// 		// IRRF - Verificacao do valor minimo a ser retido. Exemplo: Valor calculado menor que R$ 10,00 nao deve ser retido
				//		aFIN040[nX+1,2] := iif( nVlrMinIR > aImpostos[1,_IIRRF], 0, aImpostos[1,_IIRRF]) +;
				//		iif( nVlrMinIR > aImpostos[2,_IIRRF], 0, aImpostos[2,_IIRRF])
				//			aFIN040[nX+2,2] := aImpostos[1,_IISS]	+	aImpostos[2,_IISS]		// E1_ISS
				//			aFIN040[nX+3,2] := aImpostos[1,_IINSS]	+	aImpostos[2,_IINSS]		// E1_INSS
				//			aFIN040[nX+4,2] := aImpostos[1,_ICSLL]	+	aImpostos[2,_ICSLL]		// E1_CSLL
				//			aFIN040[nX+5,2] := aImpostos[1,_ICOFINS]+	aImpostos[2,_ICOFINS]	// E1_COFINS
				//			aFIN040[nX+6,2] := aImpostos[1,_IPIS]	+	aImpostos[2,_IPIS]		// E1_PIS
				//
				//		atualizar o bkp
				//		aBkpFIN040[nX+1,2] := aFIN040[nX+1,2]
				//		aBkpFIN040[nX+2,2] := aFIN040[nX+2,2]
				//		aBkpFIN040[nX+3,2] := aFIN040[nX+3,2]
				//		aBkpFIN040[nX+4,2] := aFIN040[nX+4,2]
				//		aBkpFIN040[nX+5,2] := aFIN040[nX+5,2]
				//		aBkpFIN040[nX+6,2] := aFIN040[nX+6,2]
				//	Endif
					                
				dbSelectArea("SE1")
				SE1->( dbSetOrder(1) )	//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
				cKEY :=	(xFilial("SE1") + cPrefx + cTit + cParcela + cTip) 
				alert(cKEY)

				//Encontre o registro para a execucao da funcao
				lachei := SE1->( msSeek( cKEY ) )

				lMsErroAuto 	:= .F.
				::BCSsucessView:OK	:= .T.

				do	case
            		case nTipo = 3 // inclusao

                		if !lAchei
 			            	alert ("FINA040")
 			            	FINA040(aFIN040,3)
                       	else
							::BCSsucessView:OK := .F.
			                cErro := "Registro existente. Inclusao cancelada" + chr(13) + chr(10)
							::BCSsucessView:MessageText := "Registro existente. Inclusao cancelada"	
                		endif                     

            		case nTipo = 4  // alteracao

                		if lAchei
 			            	FINA040(aFIN040,4)   // alteracao
                       	else
							::BCSsucessView:OK := .F.
			                cErro := "Registro nao encontrado. Confirme os dados de alteracao" + chr(13) + chr(10)
							::BCSsucessView:MessageText := "Registro nao encontrado. Confirme os dados de alteracao"
                		endif                     

					case nTipo = 5 // exclusao

                		if lAchei
							aadd(aFIN040D, {"E1_PREFIXO",PadR(::BCSstructPrepayment:BillPrefix,	Len(SE1->E1_PREFIXO))	,Nil} )
							aadd(aFIN040D, {"E1_NUM"    ,PadR(::BCSstructPrepayment:BillNumber,	Len(SE1->E1_NUM))		,Nil} )
							aadd(aFIN040D, {"E1_PARCELA",PadR(::BCSstructPrepayment:BillAllotment,Len(SE1->E1_PARCELA))	,Nil} )
							aadd(aFIN040D, {"E1_TIPO"   ,PadR(::BCSstructPrepayment:BillType,		Len(SE1->E1_TIPO))		,Nil} )

 			            	FINA040(aFIN040D ,5)   // excluir
                       	else
							::BCSsucessView:OK := .F.
			                cErro := "Registro não encontrado. Exclusao cancelada" + chr(13) + chr(10)
							::BCSsucessView:MessageText := "Registro não encontrado. Exclusao cancelada"
                		endif                     
				Endcase

				If LMsErroAuto               
					::BCSsucessView:OK	 := .F.

					aErro := GetAutoGRLog()
					cErro := ""
					For nX := 1 To Len(aErro)
						cErro += aErro[nX] + Chr(13)+Chr(10)
					Next nX	
					::BCSsucessView:MessageText := cErro							
				Endif
	    Endcase
	Else
		::BCSsucessView:OK := .F.
		cErro := "Campos obrigatorios nao preenchidos." + chr(13) + chr(10)
		::BCSsucessView:MessageText := "Campos obrigatorios nao preenchidos."
	Endif

Else
	lRet  := .F.
	::BCSsucessView:OK	 := .F.
	cErro := "Usuario sem acesso."  + chr(13) + chr(10)
	::BCSsucessView:MessageText:=	"Usuario sem acesso."
	SetSoapFault("INCCUSTOMER",	"Usuario sem acesso." )
Endif	

If lFilBCS
   cFilAnt := cSvFilAnt
Endif

If cLOGTITULO = "1" 
	aadd(aBkpFIN040, {"Opcao (3,4,5)", "<"+ str(nTipo,1) +">", Nil} ) // acrescentado a opcao com a finalizade de existir no LOG
	u_LapisLOG( aBkpFIN040,cErro )
	u_LapisLOG( aFIN040 )
Endif

RestArea(aArea)		
Return lRet  

/*---------------------------------/
Nome.: VldAction
Data.: 10.09.2007
Autor: Cristiano Denardi
Uso..: Integração com Gtracs/Bilhetagem

DESCRICAO
---------
Inclui cliente na base do Protheus
---------------------------------- */
User Function VldAction( oDelete, oInsert, oUpdate, oRet )

Local lRet := .T.

Do Case
	Case !oDelete .And. !oInsert .And. !oUpdate
		lRet			:= .F.
		oRet:OK			:= .F.
		oRet:MessageText:= "Obrigatório informar uma ação: ( Incluir, Alterar ou Excluir )"
		
	Case oDelete .And. oInsert .And. oUpdate
		lRet			:= .F.
		oRet:OK			:= .F.
		oRet:MessageText:= "Informar somente uma ação: ( Incluir, Alterar ou Excluir )"		

	Case oDelete .And. oInsert .And. !oUpdate
		lRet			:= .F.
		oRet:OK			:= .F.
		oRet:MessageText:= "Informar somente uma ação: ( Incluir ou Excluir )"

	Case oDelete .And. oUpdate .And. !oInsert
		lRet			:= .F.
		oRet:OK			:= .F.
		oRet:MessageText:= "Informar somente uma ação: ( Alterar ou Excluir )"

	Case oInsert .And. oUpdate .And. !oDelete
		lRet			:= .F.
		oRet:OK			:= .F.
		oRet:MessageText:= "Informar somente uma ação: ( Incluir ou Alterar )"

	Otherwise
		oRet:OK			:= .T.
		oRet:MessageText:= ""

EndCase

Return( lRet )


/*----------------------------------/
Nome.: FormatDate
Data.: 14.12.2007
Autor: Cristiano Denardi
Uso..: Integração com Gtracs/Bilhetagem

DESCRICAO
---------
Recebe string com o formato YyyyMmDd
e retorna em formato data do Protheus
/----------------------------------*/
User Function AtDateFormat( cData, cNomeVarWS )

Local   dDate 		:= Date()
Local   cDataAux	:= ""
Local	lOK			:= .T.
Default cData 		:= ""
Default cNomeVarWS	:= ""

If !Empty( cData )

	//////
	// DIA
	If lOk .And. !Empty(SubStr( cData, 7, 2 ))
		cDataAux 	:= SubStr( cData, 7, 2 )
		lOK			:= .T.
	Else
		lOK			:= .F.
	EndIf
	
	////////////
	// separador
	If lOk
		cDataAux += "/"
	EndIf
	
	//////
	// MES
	If lOk .And. !Empty(SubStr( cData, 5, 2 ))
		cDataAux 	+= SubStr( cData, 5, 2 )
		lOK			:= .T.
	Else
		lOK			:= .F.
	EndIf
	
	////////////
	// separador
	If lOk
		cDataAux += "/"
	EndIf
	
	If lOk .And. !Empty(SubStr( cData, 7, 2 ))
		cDataAux 	+= SubStr( cData, 1, 4 )
		lOK			:= .T.
	Else
		lOK			:= .F.
	EndIf
	
	If lOk
		dDate := CtoD( cDataAux )
	EndIf
			
EndIf
Return dDate


Static Function TipoRetorno(lInc, lAlt, lExc)

Local nTipo := 0 //3=Inclusao;4=Alteracao;5=Exclusao;Em branco=retorno incorreto

iif( Empty(lInc), lInc := .F., "" ) 

iif( Empty(lAlt), lAlt := .F., "" ) 

iif( Empty(lExc), lExc := .F., "" ) 

If (lInc .And. !lAlt .And. !lExc) .Or. (!lInc .And. !lAlt .And. !lExc)
          nTipo := 3     //SE FOR INCLUSAO (SE ESTIVER TUDO EM BRANCO, ENTENDE COMO INCLUSAO)
ElseIf !lInc .And. lAlt .And. !lExc 
          nTipo := 4     //SE FOR ALTERACAO
ElseIf !lInc .And. !lAlt .And. lExc 
          nTipo := 5     //SE FOR EXCLUSAO
EndIf

Return nTipo          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LapisLog ³ Autor ³ Adilson Soeiro s      ³ Data ³ 24/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de escreve em um arquivo Log atraves de um array  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LapisLog                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function LapisLog(aLOG,cTemErros)
Local n
Local nH
Local nTamBuffer
Local nbytesSalvo
Local cBuffer
Local nElem
Default cTemErros := ""
 
aLOGFile := Directory("LogSISJU.txt")
nMESLOG := IIf(len(aLOGFile)= 0, 0 ,Month(aLOGFILE[1][3]) )

if nMESLOG > 0 .and. nMESLOG <> Month( dDataBase )
	cBAKFILE := "LogBCS" + strzero(nMESLOG,2)+ ".txt"

	if file( cBAKFILE )
		FERASE("LogBCSJ01.txt")
	endif

	if file( "LogSISJU.txt" )
		FRENAME("LogSISJU.txt", cBAKFILE )
	Endif
endif

if !file("logSISJU.txt")
    cBuffer :=;
    'PRF   NUM P    TIP   NATURE CLIENT LJ DT-EMISS DT-CONTA DT-VENCI         VALOR BCS    VALOR-R$         MOEDA BAN AGE   C/C ' +;
    'FIL ORIGEM VENC-REAL       IRRF           ISS          INSS          CSLL        COFINS           PIS OPCAO' + CHR(13)+CHR(10)
	nH := fcreate("logSISJU.txt", FC_NORMAL ) // FC_NORMAL 0
    nTamBuffer	:= len(cBuffer)
    nbytesSalvo	:= fwrite(nH,cBuffer, nTamBuffer)
	if nbytesSalvo < nTamBuffer
	   MsgStop("Erro de gravacao do log " + Str(nTamBuffer,4)+ "bytes a salvar, " +;
				Str(nbytesSalvo,4) + "bytes gravados." +; 
				"Ferror: "+ Str(ferror(),4)+ " Erro" )
	endif
 	fclose(nH)
endif

nH := fopen("logSISJU.txt",FO_READWRITE + FO_SHARED)
If nH =1 
	MsgStop('Erro de abertura: FERROR '+ str(ferror(),4))
    return .T.
Endif

nTamArquivo := fseek(nH,0,2)

nElem = len(aLOG)
cBuffer = ""

For n:=1 to nElem
    If ValType(aLog[n][2]) = "N"
        cBuffer := cBuffer + str( aLog[n][2],13,2)+ " "
    Elseif ValType(aLog[n][2]) = "D"
	    cBuffer := cBuffer + Dtoc(aLog[n][2])+ " "
    Elseif ValType(aLog[n][2]) = "C"
	    cBuffer := cBuffer + aLog[n][2]+ " "
    Else
		cBuffer := cBuffer + "NIL" + " "     
    Endif
//	Conout( n )
Next n

cBuffer := cBuffer + chr(13) + chr(10)
nTamBuffer = len( cBuffer)

nbytesSalvo := fwrite(nH,cBuffer,nTamBuffer)
if nbytesSalvo < nTamBuffer
   MsgTop("Erro de gravacao do log " + Str(nTamBuffer,4)+ "bytes a salvar, " +;
									Str(nbytesSalvo,4) + "bytes gravados." +; 
									"Ferror: "+ Str(ferror(),4)+ " Erro" )
endif

If len(cTemErros) > 1 
		nTamBuffer = len( cTemErros)
    	nbytesSalvo	:= fwrite(nH,cTemErros, nTamBuffer)
		If nbytesSalvo < nTamBuffer
	   		MsgTop("Erro de gravacao do log " + Str(nTamBuffer,4)+ "bytes a salvar, " +;
												Str(nbytesSalvo,4) + "bytes gravados." +; 
											"Ferror: "+ Str(ferror(),4)+ " Erro" )
		Endif
Endif

fclose(nH)
Return .T.

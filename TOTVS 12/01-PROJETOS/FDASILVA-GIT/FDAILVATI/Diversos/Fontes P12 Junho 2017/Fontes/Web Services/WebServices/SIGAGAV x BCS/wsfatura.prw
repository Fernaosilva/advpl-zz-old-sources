#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSFATURABCS.apw?WSDL
Gerado em        11/29/08 15:06:06
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _LCQVOMK ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSFATURABCS
------------------------------------------------------------------------------- */

WSCLIENT WSWSFATURABCS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD INCFATBCS

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cNRONFS                   AS string
	WSDATA   cSERIENFS                 AS string
	WSDATA   cDTEMISSNFS	           AS string
	WSDATA   cFILIALBCS                AS string
	WSDATA   cCLIENFS                  AS string
	WSDATA   cLOJANFS                  AS string
	WSDATA   nVLRHONORARIO             AS float
	WSDATA   nVLRDESPESA               AS float
	WSDATA   lINCFATBCSRESULT          AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSFATURABCS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSFATURABCS
Return

WSMETHOD RESET WSCLIENT WSWSFATURABCS
	::cUSERCODE          := NIL 
	::cNRONFS            := NIL 
	::cSERIENFS          := NIL 
	::cDTEMISSNFS        := NIL 
	::cFILIALBCS         := NIL 
	::cCLIENFS           := NIL 
	::cLOJANFS           := NIL 
	::nVLRHONORARIO      := NIL 
	::nVLRDESPESA        := NIL 
	::lINCFATBCSRESULT   := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSFATURABCS
Local oClone := WSWSFATURABCS():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cNRONFS       := ::cNRONFS
	oClone:cSERIENFS     := ::cSERIENFS
	oClone:cDTEMISSNFS   := ::cDTEMISSNFS
	oClone:cFILIALBCS    := ::cFILIALBCS
	oClone:cCLIENFS      := ::cCLIENFS
	oClone:cLOJANFS      := ::cLOJANFS
	oClone:nVLRHONORARIO := ::nVLRHONORARIO
	oClone:nVLRDESPESA   := ::nVLRDESPESA
	oClone:lINCFATBCSRESULT := ::lINCFATBCSRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method INCFATBCS of Service WSWSFATURABCS
------------------------------------------------------------------------------- */

WSMETHOD INCFATBCS WSSEND cUSERCODE,cNRONFS,cSERIENFS,cDTEMISSNFS,cFILIALBCS,cCLIENFS,cLOJANFS,nVLRHONORARIO,nVLRDESPESA WSRECEIVE lINCFATBCSRESULT WSCLIENT WSWSFATURABCS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<INCFATBCS xmlns="http://187.94.58.10:11213/ws/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NRONFS", ::cNRONFS, cNRONFS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SERIENFS", ::cSERIENFS, cSERIENFS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DTEMISSNFS", ::cDTEMISSNFS, cDTEMISSNFS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FILIALBCS", ::cFILIALBCS, cFILIALBCS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLIENFS", ::cCLIENFS, cCLIENFS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LOJANFS", ::cLOJANFS, cLOJANFS , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VLRHONORARIO", ::nVLRHONORARIO, nVLRHONORARIO , "float", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VLRDESPESA", ::nVLRDESPESA, nVLRDESPESA , "float", .T. , .F., 0 , NIL, .F.) 
cSoap += "</INCFATBCS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://187.94.58.10:11213/ws/INCFATBCS",; 
	"DOCUMENT","http://187.94.58.10:11213/ws/",,"1.031217",; 
	"http://187.94.58.10:11213/ws/WSFATURABCS.apw")

::Init()
::lINCFATBCSRESULT   :=  WSAdvValue( oXmlRet,"_INCFATBCSRESPONSE:_INCFATBCSRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.









#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSFATURA  ³ Autor ³Adilson Soeiro         ³ Data ³27.05.2008  ³±±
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
WSSERVICE WSFATURABCS   	DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode			AS String //(Aguardando definicao)
	WSDATA NroNfs			As String  //Numero do documento 
	WSDATA SerieNfs			As String  //Serie do documento
	WSDATA DtEmissNfs		AS String  //Data de emissao
	WSDATA FilialBcs		As String  //Cliente/Fornecedor
	WSDATA ClieNfs			As String  //Cliente/Fornecedor
	WSDATA LojaNfs		    As String  //Loja Documento
	WSDATA VlrHonorario     AS Float   //Valor de Honorário
 	WSDATA VlrDespesa       AS Float   //Valor de Despesa

	WSDATA lInclui			As Boolean
	
	WSMETHOD INCFATBCS		DESCRIPTION 'Inclusão de NFS'
ENDWSSERVICE 	

//	WSMETHOD EXCFATBCS		DESCRIPTION 'Exclusão de NFS'
//	WSDATA CodClieEntr		As String  //Codigo do Cliente de Entrega para calculo de impostos
//	WSDATA CodLojaEntr		As String  //Codigo da loja    de Entrega para calculo de impostos


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCFATURABCS      ³                       ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao de FATURA-NFS BCS                                   ³±±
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
WSMETHOD INCFATBCS WSRECEIVE UserCode,NroNfs,SerieNfs,DtEmissNfs,FilialBcs,ClieNfs,LojaNfs,VlrHonorario,VlrDespesa WSSEND lInclui WSSERVICE WSFATURABCS

Local aArea			:= GetArea()
Local lRet			:= .T.
Local cSvFilAnt		:= cFilAnt
Local cFilBCS		:= ""
Local lFilBCS		:= .F.
Local ntamXFilial   := 0
Local cNf1ClieEntr	:= ""
Local cNf1LojaEntr	:= ""
Local cNf1TipDoc	:= GETMV("MV_GAVTPD",, "NF") 
Local dNf1DatEmis	:= ctod("  /  /  ")

Local Nf2ProdHon	:= GETMV("MV_GAVPHON",, "CODBCSH") 
Local Nf2ProdDes	:= GETMV("MV_GAVPDES",, "CODBCSD") 
Local Nf2Produto	:= ""
Local Nf2Qtde		:= 1

LOCAL nx	  := 0
Local nRecSe1 := 0
LOCAL nHorBase:= 0
LOCAL nHorIni := 0
LOCAL cCodDeb := ""

LOCAL cNumNFS
LOCAL nFor
LOCAL nY
LOCAL aDocOri
LOCAL aItemOri
LOCAL aStruSF2
LOCAL aStruSD2
LOCAL nPFilial
LOCAL nPItem
LOCAL nPCod
LOCAL nPQuant
LOCAL nPPrcVen
LOCAL nPTotal
LOCAL nPTES
LOCAL nPUM
LOCAL nPCliente
LOCAL nPLoja
LOCAL nPEmis
LOCAL nPTipo
LOCAL nPEspecie
LOCAL nPTipoDOC
LOCAL nPDesconto
LOCAL nPLocal
LOCAL nPGrupo
LOCAL nPTP
LOCAL nPPrUnit
LOCAL nPDtDigi
LOCAL nPDesc
LOCAL nPFormul
LOCAL nPValBrut
LOCAL cSerOri
LOCAL cNumORI
LOCAL cClieFor
LOCAL cLoja
LOCAL cSerieNFS
LOCAL lMostraCtb
LOCAL lAglutCtb
LOCAL lCtbOnLine
LOCAL lCtbCusto
LOCAL lReajusta
LOCAL nCalAcrs
LOCAL nArredPrcLis
LOCAL lAtuSA7
LOCAL lECF
LOCAL bFilSD2
LOCAL bSD2
LOCAL bSF2
LOCAL bTTS
LOCAL lNoFiscal
LOCAL bFiscalSF2
LOCAL bFiscalSD2
LOCAL bFatSE1
LOCAL Item
LOCAL aSF2
LOCAL nPos
LOCAL cItem
LOCAL nDescFat
LOCAL nValDesc
LOCAL nTotFat
LOCAL dDatEmis
LOCAL nAnaAglu := 0
LOCAL cCodProSB1
LOCAL nValorItem
// LOCAL lAglutina := BQC->(FieldPos("BQC_AGLUT")) > 0 .And. BQC->BQC_AGLUT == "1"
LOCAL lAglutina	:= .F.
LOCAL aSD2_BM1	:= {}
LOCAL nPosAux	:= 0
LOCAL aErros	:= {}
LOCAL cErros	:= ""
LOCAL aTemValor := {}
LOCAL cProd     := ""
LOCAL nVLR      := 0

//PRIVATE cModRetPIS := GetNewPar( "MV_RT10925", "1" )
PRIVATE cModRetPIS := "1"
PRIVATE lF040Auto  := .F.
PRIVATE nIndexSE1  := ""
PRIVATE aDadosRef := Array(7)
PRIVATE aDadosRet := Array(7)
PRIVATE aDadosImp := Array(3)

PRIVATE cIndexSE1  := ""
PRIVATE nVlRetPis  := 0
PRIVATE nVlRetCof  := 0
PRIVATE nVlRetCsl  := 0
PRIVATE NVLORIPIS  := 0
PRIVATE NVLORICOF  := 0
PRIVATE NVLORICSL  := 0
// Variavel criada para ser utilizado no ponto de entrada "M460NUM"
PRIVATE cDOCBCSNFS := NroNfs
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia os arrays de  impostos do zero                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aFill(aDadosRef,0)
aFill(aDadosRet,0)
aFill(aDadosImp,0)


lMsErroAuto		:= .F.

If PrtChkUser(UserCode,"WSFATURABCS","INCFATBCS") //Verificar com Denis a publicacao para associar ao usuario 

	cNf1CodCli  := strzero( val(ClieNfs),TamSx3("FSB_CODCLI")[1] )
	cNf1Loja    := strzero( val(LojaNfs),TamSx3("FSB_LOJA")[1]   )
	dNf1DatEmis := u_AtDateFormat(DtEmissNfs)

    cFilBCS := strzero( val(FilialBcs),TamSx3("FSB_FILIAL")[1]) 

    dbselectArea("SA1")
	SA1->(DbSetOrder(1))
 	If ! SA1->( DbSeek(xFilial("SA1") + cNf1CodCli + cNf1Loja ))
		aadd(aErros, "Nro do cliente/loja inexistente no cadastro " + ClieNfs + " e " + LojaNfs )    
    Endif

	If empty( DtEmissNfs )
		aadd(aErros, "Obrigatório a data de emissão" )
    Endif

	If empty( NroNfs )
		aadd(aErros, "Obrigatório o nro da NFS" )
	Endif
	
	If empty( SerieNfs)
		aadd(aErros, "Falta série da NFS" )
	Endif
	
    dbselectArea("SB1")
    SB1->(DbSetOrder(1))

    SB1->( DbSeek(xFilial("SB1") + Nf2ProdHon ))    
    if eof()
	   aadd(aErros, "Produto não cadastrado: " + Nf2ProdHon + "." )
   	Endif

    SB1->( DbSeek(xFilial("SB1") + Nf2ProdDes ))    
    if eof()
	   aadd(aErros, "Produto não cadastrado: " + Nf2ProdDes + "." )
    Endif

    if VlrHonorario + VlrDespesa = 0
		aadd(aErros, "Nenhum valor de hororários ou Despesas" )
	Endif

    If  cFilAnt <> cFilBCS
		dbselectArea("SM0")
		cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
  		cAche		:= SM0->M0_CODIGO + cFilBCS
		dbseek( cAche )
  		if !eof()
   		   cFilAnt :=cFilBCS
   		   lFilBcs := .T.
  		Else
  			dbseek( cSvEmpFil )
			aadd(aErros, "Codigo da filial invalido" )
		Endif
	Else
		lFilBcs := .F.
    Endif


If len(aErros) = 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao da nota fiscal.                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDocOri     := {}
	aItemOri    := {}

	aStruSF2    := SF2->(dbStruct())
	aStruSD2    := SD2->(dbStruct())

	nPFilial    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FILIAL"})
	nPLocal     := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
	nPItem      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ITEM"})
	nPCod		:= aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_COD"})
	nPQuant     := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_QUANT"})
	nPPrcVen    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRCVEN"})
	nPTotal     := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TOTAL"})
	nPTES       := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TES"})
	nPUM        := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_UM"})
	nPCliente   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_CLIENTE"})
	nPLoja      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOJA"})
	nPEmis      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_EMISSAO"})
	nPTipo      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPO"})
	nPEspecie   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_ESPECIE"})
	nPTipoDOC   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TIPODOC"})
    nPDesconto  := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESCON"})
    nPLocal     := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_LOCAL"})
    nPGrupo     := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_GRUPO"})
    nPTP        := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_TP"})
    nPPrUnit    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_PRUNIT"})
    nPDtDigi    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DTDIGIT"})
    nPDesc      := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_DESC"})
    nPFormul    := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_FORMUL"})
    nPValBrut   := aScan(aStruSD2,{|x| AllTrim(x[1]) == "D2_VALBRUT"})
	
//  Dados de entrada via WEB
//
	cSerOri     := ""
	cNumORI     := ""
//	cClieFor    := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_CLIENTE"}), If(nPos>0,aCampos[nPos,2],"") })
//	cLoja       := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_LOJA"})   , If(nPos>0,aCampos[nPos,2],"") })
//	dDatEmis    := Eval({ || nPos := ascan(aCampos,{|x| x[1] == "E1_EMISSAO"}), If(nPos>0,aCampos[nPos,2],"") })
//	cSerieNfs   := cPrefixo

    cPrefixo    := cNf1TipDoc

//	cSerOri     := ""
//	cNumORI     := ""
	cClieFor    := cNf1CodCli
	cLoja       := cNf1Loja
	dNf1DatEmi  := DtEmissNfs
	cSerieNfs   := SerieNfs

	lMostraCtb  :=NIL
	lAglutCtb   :=NIL
	lCtbOnLine  :=NIL
	lCtbCusto   :=NIL
	lReajusta   :=NIL
	
	nCalAcrs    := nil
	nArredPrcLis:= nil
	lAtuSA7     := nil
	lECF        := nil
	bFilSD2     := nil
	bSD2        := nil
	bSF2        := nil
	bTTS        := nil
	lNoFiscal   := nil
	bFiscalSF2  := nil
	bFiscalSD2  := nil
	bFatSE1     := nil
	nY          := 0
	cItem       := StrZero(0,Len(SD2->D2_ITEM))

	aSF2        := {}
	
	For nFor := 1 To Len(aStruSF2)
		If     aStruSF2[nFor][2] $ "C/M"
			aadd(aSF2,"")
		ElseIf aStruSF2[nFor][2] == "N"
			aadd(aSF2,0)
		ElseIf aStruSF2[nFor][2] == "D"
			aadd(aSF2,CtoD("  /  /  "))
		ElseIf aStruSF2[nFor][2] == "L"
			aadd(aSF2,.F.)
		EndIf
	Next nFor

	dbSelectArea("SX5")
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FILIAL"})]  := xFilial("SD2")
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1])  == "F2_DOC"})]		:= Eval({ || nPos := ascan(aCampos,{|x| alltrim(x[1]) == "E1_NUM"}), If(nPos>0,aCampos[nPos,2],"") })
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DOC"})]     :=  NroNfs
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_COND"})]    := "001"
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_COND"})]    := ""  // Esta linha não grava dados
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EST"})]     := SA1->A1_EST
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1])  == "F2_TIPOCLI"})] := "2"
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPOCLI"})] := "" // Esta linha não grava dados
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPO"})]    := "N"
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_HORA"})]    := Time()
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_CLIENT"})]  := cClieFor
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_LOJENT"})]  := cLoja
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TIPODOC"})] := "01"
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_MOEDA"})]   := 1
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_EMISSAO"})] := dNf1DatEmi
//	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1])  == "F2_ESPECIE"})] := A460Especie(cPrefixo)
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_ESPECIE"})] := cNf1TipDoc
	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_TXMOEDA"})] := 1
 	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_FORMUL"})]  := "N"
  	aSF2[Ascan(aStruSF2,{|x| AllTrim(x[1]) == "F2_DTDIGIT"})] := dDataBase
	
	nDescFat := 0
	nValDesc := 0
	nTotFat  := 0

	nAnaAglu   := 0
	lAglutina  := .F.

   	dbselectArea("SB1")
   	SB1->(DbSetOrder(1))
        
	aadd(aTemValor, {VlrHonorario, Nf2ProdHon})
 	aadd(aTemValor, {VlrDespesa  , Nf2ProdDes})

//  Esta NFS terah um unico item de Honorário ou
//                 um unico item de Despesa   ou
//                 dois itens Honorario e Despesa
        
	For nY := 1 to 2 

        nVlr := aTemValor[nY][1]
        cProd:= aTemValor[nY][2]

        if	nVlr > 0

		   	SB1->(DbSetOrder(1))
		    SB1->( DbSeek(xFilial("SB1") + cProd ))    

			aAdd( aDocOri, 0 )
			aAdd(aItemOri,{})
			cItem := Soma1(cItem)

			For nX := 1 To Len(aStruSD2)
				If     aStruSD2[nX][2]$"C/M"
					aAdd(aItemOri[nY],"")
				ElseIf aStruSD2[nX][2]=="D"
					aAdd(aItemOri[nY],CToD(""))
				ElseIf aStruSD2[nX][2]=="N"
					aAdd(aItemOri[nY],0)
				ElseIf aStruSD2[nX][2]=="L"
					aAdd(aItemOri[nY],.T.)
				EndIf
			Next nX

			aItemOri[nY][nPFilial]	:= xFilial("SD2")
			aItemOri[nY][nPLocal]	:= SB1->B1_LOCPAD
			aItemOri[nY][nPTP]		:= SB1->B1_TIPO
			aItemOri[nY][nPItem]	:= cItem
			aItemOri[nY][nPCod]		:= cProd
			aItemOri[nY][nPQuant]	:= 1
			aItemOri[nY][nPPrcVen]	:= nVlr
			aItemOri[nY][nPTotal]	:= nVlr
			aItemOri[nY][nPTES]		:= SB1->B1_TS
			aItemOri[nY][nPUM]		:= SB1->B1_UM
			aItemOri[nY][nPCliente]	:= cClieFor
			aItemOri[nY][nPLoja]	:= cLoja
			aItemOri[nY][nPEmis]	:= dNf1DatEmi
			aItemOri[nY][nPTipo]	:= "N"
//			aItemOri[nY][nPEspecie]	:= A460Especie(cPrefixo)
//			aItemOri[nY][nPTipoDoc]	:= "01"
//			aItemOri[nY][nPEspecie]	:= cNf1TipDoc / Este campo não tem na tabela e o indice do vetor retorna zero.
			aItemOri[nY][nPTipoDoc]	:= ""
		    aItemOri[nY][nPDtDigi]	:= dDataBase
		Endif

	Next nY
        
// ----------
	
	cNumNFS := MaNfs2Nfs(cSerOri,cNumORI,cClieFor,cLoja,cSerieNfs,lMostraCtb,lAglutCtb,lCtbOnLine,lCtbCusto,lReajusta,;
	nCalAcrs,nArredPrcLis,lAtuSA7,lECF,bFilSD2,bSD2,bSF2,bTTS,aDocOri,aItemOri,aSF2,lNoFiscal,;
bFiscalSF2,bFiscalSD2,bFatSE1 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura area                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aArea)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fim da funcao                                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Else

	cErros := ""
	For nX := 1 To Len(aErros)
		cErros += aErros[nX] + Chr(13)+Chr(10)
	Next nX
	
	lRet := .F.
	SetSoapFault("INCFATBCS", "Dados da NFS com erros " + Chr(13)+Chr(10) + cErros)
Endif


Else 
	lRet := .F.	
	SetSoapFault("INCFATBCS","Usuário sem permissao de acesso.")		
Endif	

If lFilBCS
   cFilAnt := cSvFilAnt
Endif

::lInclui:= lRet
RestArea(aArea)

Return lRet

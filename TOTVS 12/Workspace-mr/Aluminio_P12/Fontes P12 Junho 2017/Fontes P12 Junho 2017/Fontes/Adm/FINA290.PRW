#INCLUDE "FINA290.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "FWMVCDEF.CH"

STATIC lF290OWN		:= ExistBlock("F290OWN")
STATIC lF290FPG 		:= ExistBlock("F290FPG")
STATIC lf290CHK 		:= ExistBlock("F290CHK")
STATIC lF290LIBT		:= ExistBlock("F290LIBT")
STATIC lFA290HPAD		:= ExistBlock("FA290HPAD")
STATIC lF290BTIT  	:= ExistBlock("F290BTIT")
STATIC lF290FORNP		:= EXISTBLOCK("F290FORNP")
STATIC lF290BROW		:= ExistBlock("F290BROW")
STATIC lF290BFIL		:= ExistBlock("F290BFIL")
STATIC lF290PRE		:= ExistBlock("F290PRE")
STATIC lF290Baixa		:= Existblock("F290BAIXA")
STATIC lPEGrava		:= ExistBlock("FI290GE5")
STATIC lF290FIL 		:= ExistBlock("F290FIL")
STATIC lF290CON		:= ExistBlock("F290CON")
STATIC lFA290			:= ExistBlock("FA290")
STATIC lValidCan		:= ExistBlock("FA290OKC")
STATIC lF290CN2		:= ExistBlock("F290CN2")
STATIC lFA290C 		:= ExistBlock("FA290C")
STATIC lF290CAN		:= ExistBlock("F290CAN")
STATIC lFA290OK		:= ExistBlock("FA290OK")
STATIC lF290Tit		:= ExistBlock("F290TIT")
STATIC lF290TIT		:= ExistBlock("F290TIT")
STATIC lFa290Tok		:= Existblock("FA290TOK")
STATIC lF290Val 		:= ExistBlock("F290VAL")
STATIC lF290Tit 		:= ExistBlock("F290TIT")
STATIC LFIN290NAT		:= ExistBlock("FIN290NAT")
STATIC lFILEMOT 		:= ExistBlock("FILEMOT")
STATIC lPEMostraTela	:= ExistBlock("FI290MT")
STATIC lF290CN2		:= ExistBlock("F290CN2")
STATIC lFI290Cols	:= ExistBlock("FI290COLS")

Static dLastPcc  := CTOD("22/06/2015")
Static lIsIssBx := FindFunction("IsIssBx")

//Gestao
STATIC __lQuery 	:= .T. // verificar se pode executar query (TOPCONN)
Static lAbatiment := .F.
Static _oFina2901

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Fina290	³ Autor ³ Paulo Boschetti	    ³ Data ³ 27/07/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecao de titulos para Fatura			  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fina290()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fina290(nPosArotina,aFatPag,lAutomato)                                                                                

Local lPanelFin	:= IsPanelFin()
Local xRet	    := ''

Private aRotina	:= MenuDef()
Private cFatura	:= CRIAVAR("E2_FATURA")
Private cForn		:= CriaVar("A2_COD")
Private cLoja		:= CriaVar("A2_LOJA")
Private cPrefix 	:= CRIAVAR("E2_PREFIXO",.T.)
Private dVencto	:= Ctod(Space(8))
Private dDataDe	:= dDataBase
Private dDataAte	:= dDataBase
Private nValor 	:= 0
Private nValorFat	:= 0
Private cNat		:= Space(10)
Private nTotAbat	:= 0
Private nValCruz	:= 0
Private aVlCruz	:= {}
Private aDupl		:= {}
Private nValtot	:= 0
Private aVenc		:= {}
Private nMoeda 	:= 1
Private nIndex 	:= 0
Private cFil290 	:= ""
Private cLote
PRIVATE oFatura 	:= NIL
Private lFocus 	:= .F.
Private oTipo		:= NIL
Private oNat
//Campos usados para amarracao das faturas geradas com o mesmo prefixo, tipo e numeração, mas para fornecedores e lojas diferentes.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de baixas								  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro 	:= OemToAnsi(STR0005) //"Aglutina‡„o de Titulos"
Private nMoedaBco		:= 1 // Variavel necessaria para não ocorrer error.log na funcao fa090Correc()

DEFAULT nPosArotina 	:= 0
DEFAULT aFatPag     	:= {}
DEFAULT lAutomato		:= .F.

Fa290MotBx("FAT","FATURAS   ","ANNS")   

//Gestao
If __lQuery == NIL
	__lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif


If FunName() <> "FINA750" .And. !lPanelFin .and. Empty(aFatPag)
	dbSelectArea("SE2")
	dbSetOrder(1)
	dbGoTop()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega a funcao pergunte 					    			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("AFI290",.T.)})
Pergunte("AFI290",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada a ser executado antes da browse             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF lF290BROW
	ExecBlock("F290BROW",.f.,.f.)
Endif

If nPosArotina > 0 // Sera executada uma opcao diretamento de aRotina, sem passar pela mBrowse
	dbSelectArea("SE2")
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPosArotina,2 ] + "(a,b,c,d,e) }" )
	xRet   := Eval( bBlock, Alias(), (Alias())->(Recno()),nPosArotina,aFatPag,lAutomato)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a Fun‡„o de BROWSE											  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse( 6, 1,22,75,"SE2",,,,,,Fa040Legenda("SE2"),,,,,,,,IIF(lF290BFIL,ExecBlock("F290BFIL",.f.,.f.),NIL))
Endif	

Set Key VK_F12 to

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE2")
dbSetOrder(1)

Return xRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fA290Aglu³ Autor ³ Paulo Boschetti	    ³ Data ³ 27/07/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marcacao dos titulos para emissao de fatura				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290Aglu() 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fA290Aut(cAlias,cCampo,nOpcE,aFatPag,lAutomato)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lPanelFin 	:= IsPanelFin()
Local cArquivo
Local nTotal		:= 0
Local nHdlPrv		:= 0
Local lPadrao		:= .F.
Local cPadrao		:= "587"
Local nW 			:= 1
Local dDatCont 	:= dDatabase
Local cIndex		:= ""
Local nOpca 		:= 2   
Local aBut290 		:= {{"PESQUISA",{||Fa290Pesq(oMark,cAlias)}, STR0070,STR0001}} //###"Pesquisar" ### "Pesquisar..(CTRL-P)"
Local bSet16 		:= SetKey(16,{||Fa290Pesq(oMark,cAlias)})
Local oValor		:= 0
Local oQtdTit		:= 0
Local oTitAbats	:= 0
Local oValorFat	:= 0
Local cMarca		:= GetMark()
LOCAL aMoedas		:= {}
LOCAL cVar			:= ""
LOCAL nO			:= 0
LOCAL aCampos 		:= {}
LOCAL nTamSeq 		:= TamSX3("E5_SEQ")[1]
LOCAL cSequencia 	:= Replicate("0",nTamSeq)
LOCAL nRecSe2 		:= 0
LOCAL cAliasSE2 	:= "SE2"
LOCAL cAliasGRV 	:= "SE2"
Local cSetFilter 	:= SE2->(DBFILTER()) // Salva o filtro atual, para restaurar no final da rotina
Local nValTotal 	:= 0
Local lDigita		:= .F.
Local nX			:= 0
Local oDlg
Local oDlg1
Local oDlg2
LOCAL oCbx
Local oTimer
Local nTimeOut  	:= SuperGetMv("MV_FATOUT",,900)*1000 	// Estabelece 15 minutos para que o usuarios selecione os titulos a faturar
Local nTimeMsg  	:= SuperGetMv("MV_MSGTIME",,120)*1000 	// Estabelece 02 minutos para exibir a mensagem para o usuário
                                                      	// informando que a tela fechará automaticamente em XX minutos
Local aChaveLbn 	:= {}
Local lPccBaixa	:= (cPaisLoc == "BRA") .And. (SuperGetMv( "MV_BX10925" ,.T.,"2") == "1") 

Local nOldPis 		:= 0
Local nOldCof 		:= 0
Local nOldCsl 		:= 0
Local nTotBase		:= 0
Local nTotPis 		:= 0
Local nTotCof 		:= 0
Local nTotCsl 		:= 0
Local nTotISS 		:= 0
Local nTotIRPJ		:= 0
Local nBaseIrf	:= 0
Local nTtIRFat		:= 0
Local aSize 		:= {}
Local oPanel
Local lNumFat   	:= .T.
Local lFatAut   	:= .F.
Local nDecres   	:= 0
Local nVlDesc   	:= 0
Local nSlDesc   	:= 0
Local nAcresc   	:= 0
Local nVlAcre   	:= 0
Local nSlAcre   	:= 0
Local aGrvSe2   	:= {}
Local aDadosBco 	:= {}
Local lExibeLanc	:= .F.
Local lOnLine   	:= .F.
Local nIndSE2 		:= SE2->(IndexOrd())
Local nRecnoSE2	:= SE2->(Recno())
Local lContab530	:= VerPadrao("530") .And. ( mv_par03 == 1 )
Local lMostraTela	:=.T.
Local cKeyTit		:= ""
Local nPCCRet		:= 0
Local nPisRet		:= 0
Local nCofRet		:= 0
Local nCslRet		:= 0
Local lCalcIssBx 	:= .F.
Local aCps 		:= {}
Local lPaBruto		:= GetNewPar("MV_PABRUTO","2") == "1"  //Indica se o PA terá o valor dos impostos descontados do seu valor
Local cCond 		:= Space(3) 
Local nISS  		:= 0
Local nFRetISS 	:= ""
Local nTRetISS 	:= ""
Local aISSFat		:= {}
Local nISSFat 		:= 0
Local lCompNdf  := .F.
Local nTamTip   := TamSX3("E2_TIPO")[1]
Local nTamTit	  := TamSX3("E5_PREFIXO")[1]+TamSX3("E5_NUMERO")[1]+TamSX3("E5_PARCELA")[1]
//Rastreamento
Local lRastro		:= FVerRstFin()
Local aRastroOri	:= {}
Local aRastroDes	:= {}
Local nValProces	:= 0
//Controle de Contabilizacao
Local aFlagCTB		:= {}
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
//IRPF na baixa
Local lIRPFBaixa	:= .F.
LOCAL lBaseIRPF	:= .F.
Local nIndIrpf		:= 0
Local nTotIRF		:= 0
Local nPropIR		:= 1
Local lUsaBaseIr	:= .F.
Local cHistFat		:= ""
Local lFinVDoc		:= IIF(GetNewPar("MV_FINVDOC","2")=="1",.T.,.F.)		//Controle de validacao de documentos obrigatorios
Local lAWB			:= Left(FunName(),7) == 'TMSA920' //Geracao de Titulos AWB
Local nMoedaC 	 	:= 1
Local aArea 	 	:= {}
Local cCampoAbat := "Abatmts"
Local nJuros	 	:= 0
Local aPcc		 	:= Array(4)
Local nSalTit 		:= 0

//Gestao
Local aSelFil		:= {}
Local aTmpFil		:= {}
Local cTmpSE2Fil 	:= ""
Local lGestao    	:= FWSizeFilial() > 2	// Indica se usa Gestao Corporativa
Local lSE2Compart	:= Iif( lGestao, FWModeAccess("SE2",1) == "C", FWModeAccess("SE2",3) == "C")
Local cQuery		:= ""
Local aStru		:= {}
Local nCt			:= 0
Local cFilAtu		:= cFilAnt
Local lInssBx 	:=	SuperGetMv("MV_INSBXCP",.F.,"2") == "1"  
Local nTotIns 		:= 0   
Local nTotBIns		:=	0
Local lAcmPJ 	 	:= SuperGetMv("MV_INSACPJ",.T.,"2") == "1"  //1 = Acumula    2= Não acumula
Local lRoundIns	:= GetNewPar("MV_RNDINS",.F.)
Local nBaseRet	:=	0
Local nBaseFat		:=	0
Local nVlMinINSS := SuperGetMv("MV_MININSS",.F.,0) 
Local nLimInss 	:= GetMv("MV_LIMINSS",.F.,0)
Local nOldIns		:=	0
//REESTRUTURACAO SE5
Local oModelBxP	:= nil //FWLoadModel("FINM020") //Model de baixas a pagar
Local oSubFK2
Local oSubFK6
Local oSubFK7
Local oFKA
Local cLog			:= ""
Local cChaveTit	:= ""
Local cChaveFK7	:= ""
Local cCamposE5	:= ""
Local lRet			:= .T.
Local cCodAprov	:= ""
Local lCtrlAlc	:= (SuperGetMV( "MV_FINCTAL", .T., "1" ) == "2")
Local lDirf		:= .F. 
Local cTitpai		:=""

// Contabilidade
Local cContaDB:= ""
Local cCCC	  := ""
Local cCCD	  := ""
Local cItemC  := ""
Local cItemD  := ""
Local cClVlCR := ""
Local cClVlDB := ""

Local lFAT290SE5 := ExistBlock("FAT290SE5")
Local aTitSE5   := {}

Private nInsFat		:= 0 
Private aInsFat		:= {}
Private aBaseIns		:= {}					 		
Private oGet
Private cCondicao	:= Space(3)
Private nValCorr	:= 0
Private nBasePCC	:= 0
Private nPisFat	:= 0
Private nCofFat	:= 0 
Private nCslFat	:= 0 
Private nIrfFat	:= 0 
Private aBaseFat	:= {}
Private aPisFat	:= {}
Private aCofFat	:= {}
Private aCslFat	:= {}
Private aIrfFat	:= {}
Private lInverte	:= .F.
Private aHeader	:= {}
Private aCols		:= {}
Private oValTot	:= 0
Private nValTot	:= 0
Private nUsado 	:= 0
Private cTipo		:= CRIAVAR("E2_TIPOFAT")
Private cFornP		:= CRIAVAR("E2_FORNECE",.F.)
Private cLojaP		:= CRIAVAR("E2_LOJA",.F.)
Private nJur290	:= 0
Private nDesc290	:= 0
Private nBaseIrpf	:= 0
Private aDocsOri	:= {}
Private aDocsDes	:= {}  
PRIVATE dEmiss		:= SE2->E2_EMIS1

Default lAutomato := .F.

//Gestao
If __lQuery == NIL
	__lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif
If Type("lEmpPub") <> "L"
	lEmpPub	:= IsEmpPub()
EndIf
If dDatabase >= dLastPCc
	nVlMinImp	:= 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se data do movimento n„o ‚ menor que data limite de ³
//³ movimentacao no financeiro    										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !DtMovFin(,,"1")
	Return
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se se o processo será contabilizado                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPadrao := VerPadrao(cPadrao) .and. mv_par03 == 1

aPcc[1]	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa alias alternativo para AS400 para ser utilizado   ³
//³ apenas no momento da grava‡Æo dos novos registos gerados	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	If TcSrvType() == "AS/400"
		If Select("SE2_FAT") == 0
			ChkFile("SE2",.F.,"SE2_FAT")
		Else
			dbSelectArea("SE2_FAT")
		Endif
		cAliasGRV := "SE2_FAT"
	Endif
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ POR MAIS ESTRANHO QUE PARE€A, ESTA FUNCAO DEVE SER CHAMADA AQUI! ³
//³                                                                  ³
//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile para  ³
//³ efeito de performance. Se o alias auxiliar para a SumAbat() n„o  ³
//³ estiver aberto antes da IndRegua, ocorre Erro de & na ChkFile,   ³
//³ pois o Filtro do SE2 uptrapassa 255 Caracteres.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SomaAbat("","","","P")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ACIONA A FUNCAO PERGUNTE												  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("AFI290",.T.)})
Pergunte("AFI290",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa array com as moedas existentes.						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMoedas := FDescMoed()  

dbSelectArea( cAlias )

cPictPref := AllTrim(PesqPict("SE2","E2_PREFIXO"))
cForn	:= SPACE(TamSX3("E2_FORNECE")[1])
cLoja	:= SPACE(TamSX3("E2_LOJA")[1])

//-- Tratamento necessario devido os parametros enviados pela MBrowse
If ValType(aFatPag) != "A" .Or. Len(aFatPag) < 13 .Or. ValType(aFatPag[13]) != "A"
	aFatPag := {}
EndIf
//Descricao do Array aFatPag
//[01] - Prefixo
//[02] - Tipo
//[03] - Numero da Fatura (se o numero estiver em branco obtem pelo FINA290)
//[04] - Natureza
//[05] - Data de
//[06] - Data Ate
//[07] - Fornecedor
//[08] - Loja
//[09] - Fornecedor para geracao
//[10] - Loja do fornecedor para geracao
//[11] - Condicao de pagto
//[12] - Moeda
//[13] - ARRAY com os titulos da fatura
//[13,1] Prefixo
//[13,2] Numero
//[13,3] Parcela
//[13,4] Tipo
//[13,5] Título localizado na geracao de fatura (lógico). Iniciar com falso.
//[14] - Valor de decrescimo
//[15] - Valor de acrescimo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero do Lote 											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LoteCont( "FIN" )

nOpca 		:= 2

While nOpca == 2
	nOpca 		:= 3
	dbSelectArea(cAlias)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebe dados a serem digitados										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVar := aMoedas[1]
	If Len(aFatPag) > 0
		lFatAut := .T.
		If !Empty(aFatPag[3])
			lNumFat := .F.
			cFatura := aFatPag[3]
		EndIf
	EndIf
	If lNumFat
		aTam := TamSx3("E2_NUM")
		cFatura	:= Soma1(GetMv("MV_NUMFATP"), aTam[1])
		cFatura	:= Pad(cFatura,aTam[1])
	EndIf
	cFatAnt	:= cFatura
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ponto de Entrada para inicializacao das vari veis da fatura  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lF290PRE
		ExecBlock("F290PRE",.F.,.F.)
	Endif
	
	If lFatAut
		cPrefix  := aFatPag[01]
		cTipo    := aFatPag[02]
		cNat     := aFatPag[04]
		dDataDe  := Iif(!Empty(aFatPag[05]),aFatPag[05],dDataDe)
		dDataAte := Iif(!Empty(aFatPag[06]),aFatPag[06],dDataAte)
		cForn    := aFatPag[07]
		cLoja    := aFatPag[08]
		cFornP   := aFatPag[09]
		cLojaP   := aFatPag[10]
		nOpca    := 1
		nDecres  := Iif(Len(aFatPag) > 13 .And. ValType(aFatPag[14]) == "N",aFatPag[14],0)
		nAcresc  := Iif(Len(aFatPag) > 14 .And. ValType(aFatPag[15]) == "N",aFatPag[15],0)
		
		If lAutomato
			If FindFunction("GetParAuto")
				aRetAuto := GetParAuto("FINA290TestCase")
				
				nValorFat := aRetAuto[1][1]
				
			EndIf
		EndIf
	Else
		aSize := MSADVSIZE()
		If lPanelFin  //Chamado pelo Painel Financeiro
			//Espacamento := 45
			dbSelectArea(cAlias)
			oPanelDados := FinWindow:GetVisPanel()
			oPanelDados:FreeChildren()
			aDim := DLGinPANEL(oPanelDados)
			DEFINE MSDIALOG oDlg OF oPanelDados:oWnd FROM 0,0 To 0,0 PIXEL STYLE nOR( WS_VISIBLE, WS_POPUP )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Observacao Importante quanto as coordenadas calculadas abaixo: ³
			//³ -------------------------------------------------------------- ³
			//³ a funcao DlgWidthPanel() retorna o dobro do valor da area do	 ³
			//³ painel, sendo assim este deve ser dividido por 2 antes da sub- ³
			//³ tracao e redivisao por 2 para a centralizacao. 					 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nEspLarg := ((DlgWidthPanel(oPanelDados)/2) - 218) /2
			nEspLin  := 0
			
		Else
			DEFINE MSDIALOG oDlg FROM	22,9 TO 240,540 TITLE OemToAnsi(STR0009) PIXEL //"Faturas a Pagar"
			nEspLarg := 5
			nEspLin  := 2
		Endif
		
		oDlg:lMaximized := .F.
		oPanel := TPanel():New(0,0,'',oDlg,, .T., .T.,, ,20,20)
		oPanel:Align := CONTROL_ALIGN_ALLCLIENT
		
		
		@ 004+nEspLin, nEspLarg TO 036+nEspLin, 218+nEspLarg OF oPanel PIXEL
		@ 038+nEspLin, nEspLarg TO 070+nEspLin, 218+nEspLarg OF oPanel PIXEL
		@ 072+nEspLin, nEspLarg TO 104+nEspLin, 218+nEspLarg OF oPanel PIXEL
		
		nEspLarg := nEspLarg - 7
		
		@ 020+nEspLin, 014+nEspLarg MSGET cPrefix	Pict cPictPref  			 SIZE 10, 11 OF oPanel PIXEL
		@ 020+nEspLin, 040+nEspLarg MSGET oTipo VAR cTipo		F3 "05" Picture "@!" Valid If(nOpca<>0,(!Empty (cTipo) .and. FA290Tipo(@cTipo)),.T.) SIZE 10, 11 OF oPanel PIXEL HASBUTTON
		oTipo:cReadVar := "E2_TIPOFAT"
		
		@ 020+nEspLin, 075+nEspLarg MSGET oFATURA VAR cFatura	Valid If(nOpca<>0,!Empty(cFatura),.T.) SIZE 42, 11 OF oPanel PIXEL
		@ 020+nEspLin, 120+nEspLarg MSGET oNat VAR cNat		F3 "SED" Valid If(nOpca<>0,Fa290Nat(),.T.) SIZE 55, 11 OF oPanel PIXEL HASBUTTON
		@ 020+nEspLin, 175+nEspLarg MSCOMBOBOX oCbx VAR cVar ITEMS aMoedas 		SIZE 46, 55 OF oPanel PIXEL
		
		@ 054+nEspLin, 014+nEspLarg MSGET dDataDe	Valid If(nOpca<>0,F290VLDDT("DataDe", dDataDe),.T.)		SIZE 50, 11 OF oPanel PIXEL HASBUTTON
		@ 054+nEspLin, 068+nEspLarg MSGET dDataAte	Valid If(nOpca<>0, F290VLDDT("DataAte", dDataDe, dDataAte),.T.) SIZE 50, 11 OF oPanel PIXEL HASBUTTON
		@ 054+nEspLin, 120+nEspLarg MSGET nValorFat Picture "@E 9,999,999,999.99"    SIZE 65, 11 OF oPanel PIXEL HASBUTTON
		
		@ 085+nEspLin, 014+nEspLarg MSGET cForn		F3 "FOR" Valid If(nOpca<>0,Fa290For(cForn,cLoja,MV_PAR01 == 1,.F.),.T.) SIZE 65, 11 OF oPanel PIXEL HASBUTTON
		@ 085+nEspLin, 079+nEspLarg MSGET cLoja		When mv_par01 == 1 Valid If(nOpca<>0,Fa290For(cForn,cLoja,MV_PAR01 == 1,.F.),.T.) SIZE 21, 11 OF oPanel PIXEL
		
		@ 085+nEspLin, 120+nEspLarg MSGET cFornP		When mv_par01 == 2 .and. ( Iif( lF290FORNP , EXECBLOCK("F290FORNP",.F.,.F.) , .T. )) Valid If(nOpca<>0,Fa290For(cFornP,cLojaP,.T.,.F.),.T.) F3 "FOR" SIZE 65, 11 OF oPanel PIXEL HASBUTTON
		@ 085+nEspLin, 185+nEspLarg MSGET cLojaP		When mv_par01 == 2 .and. ( Iif( lF290FORNP , EXECBLOCK("F290FORNP",.F.,.F.) , .T. )) Valid If(nOpca<>0,Fa290For(cFornP,cLojaP,.T.,.F.),.T.) SIZE 21, 11 OF oPanel PIXEL
		
		@ 010+nEspLin, 014+nEspLarg SAY OemToAnsi(STR0010) SIZE 20, 7 OF oPanel PIXEL //"Prefixo"
		@ 010+nEspLin, 040+nEspLarg SAY OemToAnsi(STR0053) SIZE 12, 7 OF oPanel PIXEL //"Tp"
		@ 010+nEspLin, 075+nEspLarg SAY OemToAnsi(STR0055) SIZE 49, 7 OF oPanel PIXEL //"Nr.Fatura"
		@ 010+nEspLin, 120+nEspLarg SAY OemToAnsi(STR0012) SIZE 25, 7 OF oPanel PIXEL //"Natureza"
		@ 010+nEspLin, 175+nEspLarg SAY OemToAnsi(STR0013) SIZE 25, 7 OF oPanel PIXEL //"Moeda"
		
		@ 044+nEspLin, 014+nEspLarg SAY OemToAnsi(STR0014) SIZE 30, 7 OF oPanel PIXEL //"EmissÆo de"
		@ 044+nEspLin, 068+nEspLarg SAY OemToAnsi(STR0015) SIZE 10, 7 OF oPanel PIXEL //"At‚"
		@ 044+nEspLin, 120+nEspLarg SAY OemToAnsi(STR0016) SIZE 50, 7 OF oPanel PIXEL //"Valor da Fatura"
		
		@ 075+nEspLin, 014+nEspLarg SAY OemToAnsi(STR0017) SIZE 30, 7 OF oPanel PIXEL //"Fornecedor"
		@ 075+nEspLin, 079+nEspLarg SAY OemToAnsi(STR0018) SIZE 30, 7 OF oPanel PIXEL //"Loja"
		@ 075+nEspLin, 120+nEspLarg SAY OemToAnsi(STR0057) SIZE 50, 7 OF oPanel PIXEL //"Gerar p/Fornecedor"
		@ 075+nEspLin, 185+nEspLarg SAY OemToAnsi(STR0018) SIZE 30, 7 OF oPanel PIXEL //"Loja"

		aCps := {"cPrefix","cFatura","cNat","cForn","cLoja","cFornP","cLojaP"}		
		
		If lPanelFin  //Chamado pelo Painel Financeiro
			oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])
			ACTIVATE MSDIALOG oDlg ON INIT FaMyBar(oDlg,;
			{||nOpca:=0,IF(If(FA290NUM(cFatAnt), FA290Ok() .And. Iif(MV_PAR01==1, Fa290For(cForn,cLoja,.T.,.T.), Fa290For(cFornP,cLojaP,.T.,.T.)) ,.F.),nOpca:=1,nOpca:=2),oDlg:End()},;
			{||nOpca:=0,oDlg:End()})
			
			FinVisual(cAlias,FinWindow,(cAlias)->(Recno()),.T.)
			
		Else
			DEFINE SBUTTON FROM 07, 230 TYPE 1 ACTION (nOpca:=0,IF(If(FA290NUM(cFatAnt),FA290Ok() .And. F290VlCpos(aCps) .And. Iif(MV_PAR01==1, Fa290For(cForn,cLoja,.T.,.T.), Fa290For(cFornP,cLojaP,.T.,.T.)) ,.F.),nOpca:=1,nOpca:=2),oDlg:End()) ENABLE OF oDlg
			DEFINE SBUTTON FROM 21, 230 TYPE 2 ACTION (nOpca:=0,oDlg:End()) ENABLE OF oDlg
			
			ACTIVATE MSDIALOG oDlg CENTERED
		Endif
	Endif
Enddo

If(nOpca<>1,nOpca:=0,.T.)

If nOpca == 0
	FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
	Return
EndIf

If lFatAut .And. !Empty(aFatPag[12])
	nMoeda := aFatPag[12]
Else
	nMoeda := Val(Substr(cVar,1,2))
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria indice condicional												  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF __lQuery

	//Gestao
	//Selecao de filiais
	If mv_par06 == 1 .and. !lSE2Compart
		If Len( aSelFil ) <= 0 
			aSelFil := AdmGetFil(.F.,.T.,"SE2")
			If Len( aSelFil ) <= 0
				Return
			EndIf	
		Endif
	Else
		aSelFil := { cFilAnt }	 
	EndIf

	aStru := SE2->(DbStruct())
	cAliasSE2 := "TRBSE2"
	cOrdem := INDEXKEY(INDEXORD("SE2"))
	cQuery := Fa290ChecF(aSelFil,aTmpFil,cTmpSE2Fil,aStru)
	aAdd( aStru , { cCampoAbat , "N" , 14 , 2 } ) 
	Aadd( aStru , { "ABATSOMADO" , "N" , 14 , 2 } )
	Aadd( aStru , { "RECNO" , "N" , 10 , 0 } )

	If _oFina2901 <> Nil
		_oFina2901:Delete()
		_oFina2901 := Nil
	Endif
	
	_oFina2901 := FWTemporaryTable():New( cAliasSe2 )  
	_oFina2901:SetFields(aStru) 
	_oFina2901:AddIndex("1", {"E2_FILIAL","E2_PREFIXO","E2_NUM","E2_PARCELA","E2_TIPO","E2_FORNECE","E2_LOJA"})

	//------------------
	//Criação da tabela temporaria
	//------------------
	_oFina2901:Create()  

	Processa({||SqlToTrb(cQuery, aStru, cAliasSe2)}) // Cria arquivo temporario	
	(cAliasSE2)->(DbSetOrder(1))  
	(cAliasSE2)->(DbGoTop())  

ELSE
	dbSelectArea("SE2")
	cIndex  := CriaTrab(nil,.f.)
	cChave  := IndexKey()
	IndRegua(cAlias,cIndex,cChave,,Fa290ChecF(),OemToAnsi(STR0019))  //"Selecionando Registros..."
	nIndex := RetIndex(cAlias)+1
	dbSelectArea(cAlias)
	dbSetIndex(cIndex+OrdBagExt())
	dbSetOrder(nIndex)
	DbGoTop()
Endif

If BOF() .and. EOF()
	Help(" ",1,"RECNO")
	Set Filter to
	dbSetOrder(1)
	RetIndex("SE2")
	// Restaura o filtro
	Set Filter To &cSetFilter.
	dbGoTop()
	If __lQuery
		DbSelectArea(cAliasSe2)
		DbCloseArea()
		
		//Deleta tabela temporária criada no banco de dados
		If _oFina2901 <> Nil
			_oFina2901:Delete()
			_oFina2901 := Nil
		Endif
		
		//Gestao
	  	For nX := 1 TO Len(aTmpFil)
			CtbTmpErase(aTmpFil[nX])
	    Next
	Else
		FErase(cIndex+OrdBagExt())
	Endif
	FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
	Return(.F.)
Endif

nValor		:= 0	// valor total dos titulos,mostrado no rodape do browse
nValCruz 	:= 0
nQtdTit		:= 0	// quantidade de titulos,mostrado no rodape do browse
nTitAbats	:= 0	// valor dos abatimentos dos titulos marcados
aVlCruz		:= {} // Valor na Moeda Nacional correspondente a cada parcela
lIrpfBaixa	:=  SA2->A2_CALCIRF == "2"

lCalcIssBx	:= IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" )

nOpcA 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array com capos a serem mostrados na marcacao de titulos ³
//³ Utiliza os capos em uso do SE2 mais o E2_SALDO que apesar de   ³
//³ nao estar em uso deve ser mostrado na tela.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos,{"E2_OK","","  ",""})
If __lQuery
	aAdd(aCampos,{cCampoAbat,"",STR0077,"@E 999,999,999.99"})
EndIf
dbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(MsSeek(cAlias))
While SX3->(!EOF()) .And. (SX3->X3_ARQUIVO == cAlias)
	IF ( X3USO(SX3->X3_USADO) .or. ;
		 SX3->X3_CAMPO == "E2_SALDO  " .or. ;
		 (SX3->X3_CAMPO == "E2_FILIAL " .and. Len(aSelFil) > 1) ) .AND. ;
		 cNivel >= SX3->X3_NIVEL .AND. SX3->X3_CONTEXT != "V"

		AADD(aCampos,{SX3->X3_CAMPO,"",X3Titulo(),SX3->X3_PICTURE})
	Endif
	SX3->(dbSkip())
Enddo  
If __lQuery
	aAdd(aCampos,{"ABATSOMADO","","Valor do abatimento considerado na fatura","@E 999,999,999.99"})
EndIf

dbSelectArea(cAliasSe2)

IF lF290BTIT
	aCampos:=ExecBlock("F290BTIT",.f.,.f.,aCampos)
EndIF 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia integracao com Modulo SIGAPCO                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PcoInilan("000015")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Marca os titulos ate o valor informado para a fatura 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If MV_PAR05 == 1 .Or. lFatAut
	Fa290Marca(cAliasSe2,cMarca,nValorFat,lPccBaixa,(cPaisLoc == "BRA"),aChaveLbn,aFatPag)
EndIf

If __lQuery
	//Faz a soma dos abatimentos dos títulos
	F290SumAbt( cAliasSe2 , cCampoAbat )
EndIf

nValorF := nValorFat

If lFatAut
	If Ascan(aFatPag[13],{ | e | e[5] == .F. }) > 0
		IW_MSGBOX(STR0075,,STR0067,'STOP')		//'Existem títulos que não foram localizados na geração da fatura'###"Atenção"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recupera a Integridade dos dados									  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
		dbSelectArea("SE2")
		RetIndex( "SE2" )
		// Restaura o filtro
		Set Filter To &cSetFilter.
		If __lQuery
			DbSelectArea(cAliasSe2)
			DbCloseArea()
				
			//Deleta tabela temporária criada no banco de dados
			If _oFina2901 <> Nil
				_oFina2901:Delete()
				_oFina2901 := Nil
			Endif
			
			//Gestao
		  	For nX := 1 TO Len(aTmpFil)
				CtbTmpErase(aTmpFil[nX])
		    Next
		Else
			FErase(cIndex+OrdBagExt())
		Endif
		dbSelectArea("SE2")
		Return(.F.)
	EndIf		
	nOpca := 1
Else  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MSADVSIZE()

	oSize := FWDefSize():New(.T.)

	oSize:AddObject("MASTER",100,100,.T.,.T.)
	oSize:lLateral := .F.				
	oSize:lProp := .T.
	
	oSize:Process()

	DEFINE MSDIALOG oDlg1 TITLE STR0020 PIXEL FROM oSize:aWindSize[1],oSize:aWindSize[2] To oSize:aWindSize[3],oSize:aWindSize[4] OF oMainWnd  //"Fatura a Pagar"
	oTimer:= TTimer():New((nTimeOut-nTimeMsg),{|| MsgTimer(nTimeMsg,oDlg1) },oDlg1) // Ativa timer
	oTimer:Activate()  
	

	nLinIni := oSize:GetDimension("MASTER","LININI")
	nColIni := oSize:GetDimension("MASTER","COLINI")
	nLinFin := oSize:GetDimension("MASTER","LINEND")
	nColFin := oSize:GetDimension("MASTER","COLEND")

	@ nLinIni + 001, 002  To nLinIni+033,nColFin PIXEL OF oDlg1

	@ nLinIni + 008 , 005		SAY OemToAnsi(STR0021) + cPrefix 				  FONT oDlg1:oFont PIXEL Of oPanel// "Prefixo: "
	@ nLinIni + 017 , 005		Say OemToAnsi(STR0022) + cFatura 				  FONT oDlg1:oFont PIXEL Of oPanel// "N£mero: "
	@ nLinIni + 008 , 080		SAY OemToAnsi(STR0023) + Substr(cNat,1,10)		  FONT oDlg1:oFont PIXEL Of oPanel// "Natureza: "
	@ nLinIni + 017 , 080		SAY OemToAnsi(STR0024) + AllTrim(Str(nMoeda,2,0)) FONT oDlg1:oFont PIXEL Of oPanel// "Moeda: "
	
	@ nLinIni + 008 , 150		Say OemToAnsi(STR0025) FONT oDlg1:oFont PIXEL Of oPanel	//"Valor Fatura"
	@ nLinIni + 008 , 200		Say OemToAnsi(STR0026) FONT oDlg1:oFont PIXEL Of oPanel	//"Valor Selecionado"
	@ nLinIni + 008 , 250		Say OemToAnsi(STR0027) FONT oDlg1:oFont PIXEL Of oPanel	//"T¡t. Selec."
	@ nLinIni + 017 , 150		Say oValorFat VAR nValorF	  Picture "@E 999,999,999.99" FONT oDlg1:oFont PIXEL Of oPanel
	@ nLinIni + 017 , 200		Say oValor	  VAR nValor	  Picture "@E 999,999,999.99" FONT oDlg1:oFont PIXEL Of oPanel
	@ nLinIni + 017 , 250		Say oQtdTit   VAR nQtdTit	  Picture "999999"            FONT oDlg1:oFont PIXEL Of oPanel
	

	oMark 		:=MsSelect():New(cAliasSE2,"E2_OK","!E2_SALDO",aCampos,@lInverte,@cMarca,{nLinIni + 36, nColIni, nLinFin, nColFin})
	oMark:bMark := {||Fa290Exibe(cMarca,oValor,oQtdTit,lPccBaixa,(cPaisLoc == "BRA"),cAliasSE2)}
	oMark:bAval	:= {||Fa290bAval(cAliasSE2,cMarca,oValor,oQtdTit,oMark,lPccBaixa,(cPaisLoc == "BRA"),aChaveLbn)}
	oMark:oBrowse:lhasMark = .t.
	oMark:oBrowse:lCanAllmark := .t.
	oMark:oBrowse:bAllMark := { || Fa290Inverte(cAliasSE2,cMarca,oValor,oQtdTit,.T.,oMark,lPccBaixa,(cPaisLoc == "BRA"),aChaveLbn,,,,oTitAbats)}
	
	If lF290FPG
	  aBut290 := ExecBlock( "F290FPG",.F.,.F., {aBut290})
    EndIf      
	 
	If lPanelFin  //Chamado pelo Painel Financeiro			
	   ACTIVATE MSDIALOG oDlg1 ON INIT FaMyBar(oDlg1,{|| nOpca := 1,;
	   	IIF(Fa290ValOK(),IF(Fa290Soma(),oDlg1:End(),;
			Iif(Fa290Val(oValorFat),nOpca:=0,nOpca:=0)),nOpca:=0)},;
			{|| nOpca := 2,oDlg1:End()},aBut290)     
	Else
		ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1,{|| nOpca := 1,;
			IIF(Fa290ValOK(),IF(Fa290Soma(),oDlg1:End(),;
			Iif(Fa290Val(oValorFat),nOpca:=0,nOpca:=0)),nOpca:=0)},;
			{|| nOpca := 2,oDlg1:End()},,aBut290)  
	Endif
	SetKey(16,bSet16)
EndIf
	
dbSelectArea("SE2")

If nOpca == 1
	nOpcA := 0
		
	If !lF290CON
		If lCtrlAlc
			MsgInfo(STR0078 + AllTrim(Str(nMoeda)) + ".",STR0079)		//"Para a fatura será adotado o aprovador padrão para a moeda: " ###"Controle de alçadas ativo" 
		Endif

		cCond := Iif(lFatAut .And. !Empty(aFatPag[11]),aFatPag[11],Space(3))

		If lFatAut .And. !lAWB
			nOpca := 1		
			cCondicao := cCond
			aVenc := Condicao(nValor,cCondicao,0)
			nDup	:= Len(aVenc)
			aCols := GravaDup(nDup,cPrefix,cFatura,nValor,dDatabase,aVenc,lFatAut)
		Else
			aSize := MsAdvSize(,.F.,400)
			DEFINE MSDIALOG oDlg2 TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
			oDLg2:lMaximized := .T.
			
			oPanel1 := TPanel():New(0,0,'',oDlg2, oDlg2:oFont, .T., .T.,, ,45,45,.T.,.T. )
			oPanel1:Align := CONTROL_ALIGN_TOP
			
			oPanel2 := TPanel():New(0,0,'',oDlg2, oDlg2:oFont, .T., .T.,, ,20,20,.T.,.T. )
			oPanel2:Align := CONTROL_ALIGN_ALLCLIENT
	
			@	003,010 TO 040,125 OF oPanel1 Pixel
			@	003,127 TO 040,500 OF oPanel1 Pixel
			
			@	015,015 	Say STR0052 Of oPanel1 Pixel   //"Condi‡„o: "
			@	015,045	MSGET cCond F3 "SE4" Picture "!!!" Of oPanel1 Pixel Hasbutton Valid If(nOpca<>0,ExistCpo("SE4",cCond) .And.;
																				  Fa290Cond(cCond),.T.)		
			
			DEFINE SBUTTON FROM 015,085	TYPE 1 ACTION (If(!Empty(cCond)	.And.	ExistCpo("SE4",cCond) .And. Fa290Cond(cCond),;
																		nOpca:=F290SelFat(oDlg2,1,@cCond,@nValor,@nValTot,@aVenc,@cPrefix,@cFatura,@cTipo,dDatCont,oPanel2,oPanel1),;
																		nOpca:=0)) ENABLE OF oPanel1
			
	
			If lPanelFin  //Chamado pelo Painel Financeiro			
				ACTIVATE MSDIALOG oDlg2 ON INIT FaMyBar(oDlg2,;
															{||nOpca:=1, If( valtype(oget)=="O",if(oGet:TudoOk() .And. Len(aCols) > 0,oDlg2:End(),nOpca := 0), nOpca := 0)},;
															{||oDlg2:End()})																												
			Else				
				ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nOpca:=1, If( valtype(oget)=="O",if(oGet:TudoOk() .And. Len(aCols) > 0,oDlg2:End(),nOpca := 0), nOpca := 0)},{||oDlg2:End()})
			Endif				                                  
	
			cCondicao := If(nOpca=0,"   ",cCond)
			aVenc := Condicao(nValor,cCondicao,0)
		EndIf
	Else
		aVenc := Execblock("F290CON",.f.,.f.,{nValor,cCondicao,cMarca,nBasePcc,nPisFat,nCofFat,nCslFat})
		nDup	:= Len(aVenc)
		aCols := GravaDup(nDup,cPrefix,cFatura,nValor,dDatabase,aVenc)

		If !Empty(aCols)
			aVlCruz := {}
			aVlCruz := F280VlCruz(nDup,nValCruz)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Mostra tela com os diversos titulos						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For no:=1 To Len(aCols)
				nValTot += aCols[no][6]
			Next no

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Faz o calculo automatico de dimensoes de objetos     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPEMostraTela
				lMostraTela:=ExecBlock("FI290MT",.f.,.f.)
      		If ValType(lMostraTela) # "L"
      			lMostraTela:=.T.
      		EndIf
   		EndIf

			If lMostratela
	
				aSize := MSADVSIZE()	
		
				nOpca := 0
				DEFINE MSDIALOG oDlg2 TITLE STR0028 From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL //"Dados Cont beis Financeiros"
				oDlg2:lMaximized := .T.
				
				oPanel := TPanel():New(0,0,'',oDlg2,, .T., .T.,, ,20,20,.T.,.T. )
				oPanel:Align := CONTROL_ALIGN_TOP
				@ 003 , 005	SAY OemToAnsi(STR0029)	PIXEL OF oPanel //"Data Contabiliza‡„o : "
				@ 003 , 060	Say dDatCont				PIXEL OF oPanel FONT oDlg2:oFont  
				@ 003 , 105	Say OemToAnsi(STR0030)	PIXEL OF oPanel //"Condi‡„o de Pagamento : "
				@ 003 , 170	Say cCondicao				PIXEL OF oPanel
				@ 003 , 215	Say OemToAnsi(STR0031)	PIXEL OF oPanel //"Valor Total:"
				@ 003 , 260	Say oValTot VAR nValTot	PIXEL OF oPanel FONT oDlg2:oFont Picture "@E 9,999,999,999.99" 
				
				oGet:= MSGetDados():New(90,1,172,312,3,"Fa290LinOk","Fa290TudOk","",.T.,,,,,,"",,"Fa290AtuVl(.F.)")
				oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		
				ACTIVATE MSDIALOG oDlg2 ON INIT (oGet:oBrowse:Refresh(.T.),EnchoiceBar(oDlg2,{||nOpca:=1,if(oGet:TudoOk(),oDlg2:End(),nOpca := 0)},{||oDlg2:End()}))
			Else
				nOpca := 1		
			EndIf
		Endif

	Endif  		

	If nOpcA == 1
		STRLCTPAD 	:= ""		// para contabilizar o historico do LP
		nTotAbat :=0

		dbSelectArea( cAliasSE2 )
		dbGotop()

		// ponto de entrada para customizar um historico a ser gravado
		// em todos os titulos selecionados para gerar a fatura.
		If lFA290HPAD
			cHistFat := ExecBlock( "FA290HPAD", .F., .F. )
		Else
			cHistFat := SE2->E2_HIST
		EndIf
		
		Begin Transaction

			If __lQuery
				bWhile := {||!(cAliasSE2)->(Eof()) }
			Else
				bWhile := {||!(cAliasSE2)->(Eof()) .and. E2_FILIAL==xFilial("SE2") .and. E2_FORNECE==cForn .and. IIF( mv_par01==1,E2_LOJA==cLoja,.T. )}			
			Endif

			While Eval(bWhile)
	
				If !__lQuery
					DbSelectArea(cAliasSE2)
					nX:=RecNo()
					dbSkip()
					nRecSe2 := RecNo()
					dbGoto(nX)
				Endif
	
				If (cAliasSE2)->E2_OK == cMarca

					If __lQuery
						dbSelectArea("SE2")
						SE2->(DbGoTo((cAliasSE2)->RECNO))
						nX := SE2->(RecNo())
					Else
						cChave	:=&(IndexKey())
					Endif				

					cFilOrig := SE2->E2_FILORIG

					cNumero  := E2_NUM
					cPrefixo := E2_PREFIXO
					cParcela := E2_PARCELA
					ABATIMENTO := 0
					
					cFilAnt 	:= SE2->E2_FILORIG
					ABATIMENTO	:= SomaAbat(E2_PREFIXO,E2_NUM,E2_PARCELA,"P",E2_MOEDA,,E2_FORNECE,E2_LOJA,,,E2_TIPO)
					cFilAnt	:= cFilAtu
					nTotAbat 	+= ABATIMENTO

					//Baixo os titulos de abatimento
					If ABATIMENTO > 0 
				  	   DbSelectArea("__SE2")
						__SE2->(dbSetOrder(1))
						__SE2->(MsSeek(xFilial("SE2",cFilOrig)+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA)))
						While !EOF() .And. __SE2->E2_FILIAL == xFilial("SE2",cFilOrig) .And. __SE2->E2_PREFIXO == SE2->E2_PREFIXO .And.;
								__SE2->E2_NUM == SE2->E2_NUM .And. __SE2->E2_PARCELA == SE2->E2_PARCELA
							IF __SE2->E2_TIPO $ MVABATIM .And. __SE2->E2_FORNECE == SE2->E2_FORNECE .And. Empty( __SE2->E2_BAIXA ) .And. !Empty( __SE2->E2_SALDO )
								If !( __SE2->E2_FATURA == cFatura .And. __SE2->E2_FATPREF == cPrefix .And. __SE2->E2_TIPOFAT == cTipo .And. ;
								__SE2->E2_DTFATUR == dDatabase .And. __SE2->E2_FLAGFAT == "S" )
									RecLock("__SE2")
									__SE2->E2_BAIXA		:= dDataBase
									__SE2->E2_VALLIQ		:= __SE2->E2_SALDO
									__SE2->E2_SALDO		:= 0
									__SE2->E2_MOVIMEN		:= dDataBase
									__SE2->E2_FATURA		:= cFatura
									__SE2->E2_FATPREF		:= cPrefix
									__SE2->E2_TIPOFAT		:= cTipo
									__SE2->E2_DTFATUR		:= dDatabase
									__SE2->E2_FLAGFAT		:= "S"
		
									__SE2->E2_FATFOR	:= IIF(mv_par01 == 1,cForn,cFornP)
									__SE2->E2_FATLOJ	:= IIF(mv_par01 == 1,cLoja,cLojaP)
		
									MsUnlock()
									// Tira o saldo do vencimento programado do titulo
									AtuSldNat(__SE2->E2_NATUREZ, __SE2->E2_VENCREA, __SE2->E2_MOEDA, "2", "P", __SE2->E2_VALLIQ, xMoeda(__SE2->E2_VALLIQ, __SE2->E2_MOEDA, 1),"+",,FunName(),"__SE2",__SE2->(Recno()),nOpcE)
								EndIf
							Endif
							__SE2->(dbSkip())
						Enddo
					Endif

					DbSelectArea("SE2")
					dbGoto(nX)
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza a Baixa do Titulo	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !(E2_TIPO $ MVABATIM) .and. E2_SALDO > 0
						nJur290	 := SE2->E2_SDACRES
						nDesc290 := SE2->E2_SDDECRE
						nValCorr := fa090Correc( ) 
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Posiciona no Cadastro de Naturezas ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						SED->(dbSetOrder(1))
						SED->(MsSeek(xFilial("SED",cFilOrig)+SE2->E2_NATUREZ))
		
						SA2->(dbSetOrder(1))
						SA2->(MSSeek(xFilial("SA2",cFilOrig)+SE2->(E2_FORNECE+E2_LOJA)))
						
						lIRPFBaixa := (SA2->A2_CALCIRF == "2")
													
						lCalcIssBx	:= 	IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" )

						lBaseIRPF  := F050BIRPF(2)
                        
						//Tratamento de base e impostos Lei 10925 quando pela baixa
						If lPccBaixa .and. (E2_PIS+E2_COFINS+E2_CSLL > 0) 

							nVlrTit := SE2->(E2_VALOR+E2_IRRF+E2_ISS)
		
							If !lInssBx	
								nVlrTit += SE2->E2_INSS
							Endif
							nVlrTit += SE2->E2_SEST
		
							If lCalcIssBx 
								nVlrTit -= SE2->E2_ISS
							EndIf

							//AQUI VERIFICO QUANTO FOI RETIDO E QUANTO FALTA RETER
							nPCCRet	:= 0
							nPisRet	:= 0
							nCofRet	:= 0
							nCslRet	:= 0

							If dDatabase < dLastPcc .Or. lEmpPub
							
								SE5->(DBSetOrder(7))
								If SE5->(MSSEEK(xFilial("SE5",cFilOrig)+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
									cKeyTit := xFilial("SE5",cFilOrig)+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
									While !(SE5->(EOF())) .AND. cKeyTit = xFilial("SE5",cFilOrig)+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)
										If (Empty( SE5->E5_PRETPIS ) .Or. SE5->E5_PRETPIS == '4' .Or. SE5->E5_PRETPIS == '5') .AND. !(SE5->E5_SITUACA=='C')
										    //Valida se trata-se de um movimento de estorno, retirando os valores retidos
											If SE5->E5_TIPODOC != "ES"
												//Armazeno os valores calculados por titulo, retirando os valores retidos
												nPisRet += SE5->E5_VRETPIS
												nCofRet += SE5->E5_VRETCOF 
												nCslRet += SE5->E5_VRETCSL
											Else
												//Armazeno os valores calculados por titulo, retirando os valores retidos
												nPisRet -= SE5->E5_VRETPIS
												nCofRet -= SE5->E5_VRETCOF 
												nCslRet -= SE5->E5_VRETCSL
											EndIf
											If SubStr(SE5->E5_DOCUMEN,nTamTit+1,nTamTip) $ MV_CPNEG
								  				lCompNdf := .T.
								  			Endif
										Endif
										SE5->(dbSkip())
									Enddo
								Endif
				
								If (cPaisLoc == "BRA")   //Utilizo a base dos impostos e nao o saldo do titulo
									nBasePCC += IIF(Empty(E2_BASEPIS), E2_SALDO+E2_ISS+E2_IRRF,E2_BASEPIS)
								
									If !lInssBx	
										nBasePCC += IIF(Empty(E2_BASEPIS),Iif(!lInssBx,E2_INSS,0),0)							
									Endif
								Endif
								If lPABruto
									nBasePCC += PABrtComp()
								Endif					
								If !lCompNdf				
									 	nPisFat+= SE2->E2_PIS - nPisRet		
										nCofFat+= SE2->E2_COFINS - nCofRet		
										nCslFat+= SE2->E2_CSLL - nCslRet	
								 Else
									   nPisFat+= (SE2->E2_PIS * E2_SALDO+nPisRet) / E2_VALOR
									   nCofFat+= (SE2->E2_COFINS * E2_SALDO+nCofRet) / E2_VALOR
									   nCslFat+= (SE2->E2_CSLL * E2_SALDO+nCslRet) / E2_VALOR		
								 Endif		
							ElseIf SE2->E2_TIPO # MVPAGANT .And. Empty(SE2->E2_NUMBOR)
								
								nSalTit		:= salRefPag(SE2->E2_FORNECE+SE2->E2_LOJA)
								nBasePCC 	+= nSalTit
								
								aPcc:= newMinPcc(dDataBase,  nSalTit ,SE2->E2_NATUREZ,"P",SE2->E2_FORNECE+SE2->E2_LOJA)
								
								nPisFat+=   aPcc[2]	
								nCofFat+=   aPcc[3] 
								nCslFat+=   aPcc[4] 
								
				    		EndIf
        		   		EndIf
        		   		SED->(DbSeek(xFilial("SED") + SE2->E2_NATUREZ ))				
            			If SED->ED_CALCINS == "S" .and. SA2->A2_RECINSS == "S" .And. lInssBx .And. cPaisLoc = "BRA" //Inss Baixa						         
							nBaseRet	:=	0
							nVlrTit	:=	0
							SE5->(DBSetOrder(7))
							If SE5->(Msseek(xFilial("SE5",cFilOrig)+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
								cKeyTit := xFilial("SE5",cFilOrig)+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
								While !(SE5->(EOF())) .AND. cKeyTit = xFilial("SE5",cFilOrig)+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)
										If (Empty( SE5->E5_PRETINS ) .Or. SE5->E5_PRETINS == '4' ) .And. !(SE5->E5_SITUACA=='C')
											//Armazeno os valores calculados por titulo, retirando os valores retidos
											nBaseRet	+=	SE5->E5_VALOR + SE5->E5_VRETINS + SE5->E5_VRETIRF + SE5->E5_VRETCSL + SE5->E5_VRETCOF + SE5->E5_VRETPIS + SE5->E5_VRETISS	
										Endif
										SE5->(dbSkip())
								Enddo
							Endif				
								
							nVlrTit	+=	 SE2->E2_VALOR //Impostos na baixa
													
							If !lIrpfBaixa  
								nVlrTit	+=	SE2->E2_IRRF
							Endif
							
							If !lPCCBaixa .And.;
								 (SE2->E2_BASEPIS > nVlMinImp .Or.; //Somar se o titulo não for menor que 5000 que os impostos não tenham sido retidos. 
									(SE2->E2_BASEPIS <= nVlMinImp .And.; 
									SE2->E2_PRETCSL $ " 43" .And. SE2->E2_PRETCOF $ " 43" .And. SE2->E2_PRETPIS $ " 43") ) 
								nVlrTit	+=	SE2->E2_PIS + SE2->E2_COFINS +	SE2->E2_CSLL
							Endif
							
							If !lCalcIssBx
								nVlrTit	+=	SE2->E2_ISS
							Endif
							
							nBaseFat	+=	(nVlrTit - nBaseRet) // Remontar a base do titulo que já foi retido.

							If !Empty( SED->ED_BASEINS )//Base reduzida
								nVlrTit := ( nVlrTit * SED->ED_BASEINS ) / 100
							EndIf

							If lRoundIns
								nInsFat	:= nInsFat + Round(( (nVlrTit - nBaseRet) * (SED->ED_PERCINS/100)),2)
							Else
								nInsFat 	:= nInsFat + NoRound(( (nVlrTit - nBaseRet) * (SED->ED_PERCINS/100)),2)
							EndIf
								
							If !Empty(SE2->E2_BAIXA) //Caso titulo baixado								
								nOldIns	:=	SE2->E2_INSS
								nOldVret	:=	SE2->E2_VRETINS
								cOldIns	:=	SE2->E2_PRETINS
							Else								
								If lRoundIns //Valor do inss do titulo
									nOldIns	:= Round(( (nVlrTit) * (SED->ED_PERCINS/100)),2)
								Else
									nOldIns 	:= NoRound(( (nVlrTit) * (SED->ED_PERCINS/100)),2)
								EndIf																
								nOldVret	:=	nOldIns
								cOldIns	:=	""									
							Endif	
				    	EndIf           		

            			//Tratamento de IRRF na Baixa
						If lIrpfBaixa 

							// Tratamento para o total de IR						
							If SA2->A2_TIPO == "J" .And. SED->ED_CALCIRF == "S"
								nTotIRPJ  += FCalcIRBx(0,SA2->A2_TIPO,dDatabase,dDataBase)//SE2->E2_IRRF
								nSalTit	:= salRefPag(SE2->E2_FORNECE+SE2->E2_LOJA)
								nBaseIrf += nSalTit
							Endif

							lUsaBaseIr := .F.
							//Verifico se controla a base de Impostos
							If lBaseIrpf
								If SE2->E2_BASEIRF > 0
									nBaseIrpf += SE2->E2_BASEIRF
									lUsaBaseIr := .T.
								Else
									nBaseIrpf += (SE2->E2_SALDO + Iif(!lInssBx,SE2->E2_INSS,0))
								Endif
							Else							
								nBaseIrpf += (SE2->E2_SALDO + Iif(!lInssBx,SE2->E2_INSS,0))
							Endif	

							//Se nao usou o valor do  
							If !lUsaBaseIr
								If !lCalcIssBx
									nBaseIrpf += SE2->E2_ISS
								EndIf
									
								If !lIRPFBaixa
									nBaseIrpf += SE2->E2_IRRF
								EndIf
							Endif

							//Se for PF, verifica se reduz o INSS da base do IRRF
							nBaseIrpf -= Iif((SuperGetMv("MV_INSIRF",.F.,"2") == "1" .And. SA2->A2_TIPO != "J"),SE2->E2_INSS,0)							
						
						Endif	

						RecLock("SE2")
						SE2->E2_BAIXA		:= dDataBase
						SE2->E2_VALLIQ	:= SE2->E2_SALDO + SE2->E2_SDACRES - SE2->E2_SDDECRE - ABATIMENTO
						SE2->E2_JUROS		:= nJur290
						SE2->E2_DESCONT	:= nDesc290
						SE2->E2_SALDO		:= 0
						SE2->E2_MOVIMEN 	:= dDataBase
						SE2->E2_FATURA  	:= cFatura
						SE2->E2_FATPREF 	:= cPrefix
						SE2->E2_TIPOFAT 	:= cTipo
						SE2->E2_DTFATUR 	:= dDataBase
						SE2->E2_FLAGFAT 	:= "S"
						SE2->E2_SDACRES 	:= 0
						SE2->E2_SDDECRE 	:= 0
						SE2->E2_CORREC  	:= 	nValCorr
						SE2->E2_FATFOR  	:= IIF(mv_par01 == 1,cForn,cFornP)
						SE2->E2_FATLOJ  	:= IIF(mv_par01 == 1,cLoja,cLojaP)
							
						//Zero os impostos para que não sejam contabilizados neste momento
						//Somente o serao na baixa do titulo gerado pela fatura.
						If lPccBaixa
							nOldPis			:= SE2->E2_PIS
							nOldCof 			:= SE2->E2_COFINS
							nOldCsl 			:= SE2->E2_CSLL
							SE2->E2_PIS 		:= 0
							SE2->E2_COFINS	:= 0
							SE2->E2_CSLL		:= 0
						Endif

						If SED->ED_CALCINS == "S" .and. SA2->A2_RECINSS == "S" .And. lInssBx .And. cPaisLoc = "BRA" //Inss Baixa				         						
							SE2->E2_INSS		:=	0
							SE2->E2_VRETINS	:=	0
							SE2->E2_PRETINS	:= ""
						Endif
						If lFA290HPAD
							SE2->E2_HIST	:= cHistFat
						EndIf

						MsUnlock( )
						
						//Atualiza integração com Manutenção de Ativos
						If SuperGetMV("MV_NGMNTFI",.F.,"N") == "S"  .And. FindFunction("NGVALPGTRX")
							NGVALPGTS1( SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,'',SE2->E2_VALLIQ )
							NGVALPGTRX( SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,'',SE2->E2_VALLIQ )
						EndIf
						
						// Procura por títulos de DARF emitidos para baixa-los também caso existam 
						If !Empty(SE2->E2_IDDARF)                      
							DbSelectArea("FI9")
							DbSetOrder(1)
						If DbSeek( xFilial("FI9",SE2->E2_FILORIG) + SE2->E2_IDDARF + "A" )
								RecLock("FI9")
								FI9->FI9_STATUS := "B" 
								MsUnlock( )
							Endif
						Endif
						
						DbSelectArea("SE2")
						
						// Tira o saldo do vencimento programado do titulo
						AtuSldNat(SE2->E2_NATUREZ, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALLIQ, xMoeda(SE2->E2_VALLIQ, SE2->E2_MOEDA, 1), "-",,FunName(),"SE2",SE2->(Recno()),nOpcE)

						//Rastreamento - Geradores
						If lRastro
							aadd(aRastroOri,{	SE2->E2_FILIAL,;
												SE2->E2_PREFIXO,;
												SE2->E2_NUM,;
												SE2->E2_PARCELA,;
												SE2->E2_TIPO,;
												SE2->E2_FORNECE,;
												SE2->E2_LOJA,;
												SE2->E2_VALLIQ } )
						Endif
	                         
						//Documentos 
						IF lFinVDoc
							If SE2->E2_TEMDOCS = "1"
								aAdd(aDocsOri,{SE2->E2_FILIAL,;
													SE2->E2_PREFIXO,;
													SE2->E2_NUM,;
													SE2->E2_PARCELA,;
													SE2->E2_TIPO,;
													SE2->E2_FORNECE,;
													SE2->E2_LOJA } )
							EndIf
						EndIf

						If SuperGetMV("MV_MRETISS",,"1")=="2" //Retencao do ISS na baixa
							nISSFat  += SE2->E2_ISS
							nFRetISS := SE2->E2_FRETISS
							nTRetISS := SE2->E2_TRETISS
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						PcoDetLan("000015","02","FINA290")
							
						If lF290Baixa
						 	// Executa PE apos a baixa do titulo que gerou a fatura.
						 	// Pode ser retornado um historico que sera utilizado na
						 	// contabilizacao, atraves da variavel STRLCTPAD
							STRLCTPAD += ExecBlock("F290BAIXA",.F., .F.)
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Gera movimento da Baixa do Titulo	no SE5  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Localiza a sequencia da baixa ( CP,BA,VL,V2,LJ )				  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aTipoDoc := {"CP","BA","VL","V2"}
	
						SE5->(dbSetOrder(2))
						cSequencia := Replicate("0",nTamSeq)
						
						For nX := 1 to len(aTipoDoc)
							SE5->(dbSeek(xFilial("SE5",cFilOrig) + aTipoDoc[nX] + SE2->E2_PREFIXO + SE2->E2_NUM + ;
								SE2->E2_PARCELA + SE2->E2_TIPO) )
							While !SE5->(Eof())									.And. ;
									SE5->E5_FILIAL  == xFilial("SE5",cFilOrig)	.And. ;
									SE5->E5_TIPODOC == aTipoDoc[nX]    			.And. ;
									SE5->E5_PREFIXO == SE2->E2_PREFIXO			.And. ;
									SE5->E5_NUMERO  == SE2->E2_NUM				.And. ;
									SE5->E5_PARCELA == SE2->E2_PARCELA 			.And. ;
									SE5->E5_TIPO	== SE2->E2_TIPO
	
								If ( SE5->E5_CLIFOR+SE5->E5_LOJA == SE2->E2_FORNECE+SE2->E2_LOJA .And. SE5->E5_RECPAG=="P" )
									If PadL(AllTrim(cSequencia),nTamSeq,"0") < PadL(AllTrim(SE5->E5_SEQ),nTamSeq,"0")
										cSequencia := SE5->E5_SEQ
									Endif
								EndIf
								SE5->(dbSkip())
							EndDo
						Next
						
						If Len(AllTrim(cSequencia)) < nTamSeq
							cSequencia := PadL(AllTrim(cSequencia),nTamSeq,"0")
						Endif
						
						cSequencia := Soma1(cSequencia,nTamSeq)
						
						//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
						If !Empty(cCamposE5)
							cCamposE5 += "|"
						Endif
							
						cCamposE5 += "{"
						cCamposE5 += " {'E5_TIPO'	, SE2->E2_TIPO}"
						cCamposE5 += ",{'E5_PREFIXO', SE2->E2_PREFIXO}"
						cCamposE5 += ",{'E5_NUMERO'	, SE2->E2_NUM}"
						cCamposE5 += ",{'E5_PARCELA', SE2->E2_PARCELA}"
						cCamposE5 += ",{'E5_FORNECE', SE2->E2_FORNECE}"
						cCamposE5 += ",{'E5_CLIFOR'	, SE2->E2_FORNECE}"
						cCamposE5 += ",{'E5_LOJA'	, SE2->E2_LOJA}"
						cCamposE5 += ",{'E5_DTDIGIT', dDataBase}"
						cCamposE5 += ",{'E5_DTDISPO', dDataBase}"
						cCamposE5 += ",{'E5_BENEF'	, SE2->E2_NOMFOR}"
							
						If !lUsaFlag .and. lPadrao
							cCamposE5 += ",{'E5_LA'	, 'S'}"
						EndIf
							
						cCamposE5 += "}"
						oModelBxP	:= FWLoadModel("FINM020") //Model de baixas a pagar
						oModelBxP:SetOperation( 3 ) //Inclusao
						oModelBxP:Activate()	
						oModelBxP:SetValue( "MASTER", "E5_GRV", .T. ) //Informa se vai gravar SE5 ou não
						oModelBxP:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 ) //Informa os campos da SE5 que serão gravados indepentes de FK5
						oModelBxP:SetValue( "MASTER", "NOVOPROC", .T. ) //Informa que a inclusão será feita com um novo número de processo
							
						oSubFK2	:= oModelBxP:GetModel("FK2DETAIL")
						oSubFK6	:= oModelBxP:GetModel("FK6DETAIL")
						cChaveTit	:= xFilial("SE2") + "|" +  SE2->E2_PREFIXO + "|" + SE2->E2_NUM + "|" + SE2->E2_PARCELA + "|" + SE2->E2_TIPO + "|" + SE2->E2_FORNECE + "|" + SE2->E2_LOJA
						cChaveFK7	:= FINGRVFK7("SE2", cChaveTit)
						cChaveFk2	:= FWUUIDV4()
							
						//Dados do Processo - Define a chave da FK5 no IDORIG
						oFKA := oModelBxP:GetModel("FKADETAIL")
							
						If !oFKA:IsEmpty()
							oFKA:AddLine()
						Endif
							
						oFKA:SetValue( "FKA_IDORIG", cChaveFk2 )
						oFKA:SetValue( "FKA_TABORI", "FK2" )
						
						//Dados da baixa a pagar
						oSubFK2:SetValue( "FK2_DATA"	, dDataBase )
						oSubFK2:SetValue( "FK2_VALOR"	, xMoeda(SE2->E2_VALLIQ,SE2->E2_MOEDA,1,dDataBase) )
						oSubFK2:SetValue( "FK2_NATURE"	, SE2->E2_NATUREZ )
						oSubFK2:SetValue( "FK2_RECPAG"	, "P" )
						oSubFK2:SetValue( "FK2_TPDOC"	, "BA")
						oSubFK2:SetValue( "FK2_HISTOR"	, STR0056+cFatura ) //"Bx.p/Emiss.Fatura "
						oSubFK2:SetValue( "FK2_VLMOE2"	, SE2->E2_VALLIQ )
						oSubFK2:SetValue( "FK2_SEQ"		, cSequencia )
						oSubFK2:SetValue( "FK2_FILORI"	, SE2->E2_FILORIG )
						oSubFK2:SetValue( "FK2_CCUSTO"	, SE2->E2_CCUSTO )
						oSubFK2:SetValue( "FK2_MOEDA"	, StrZero(SE2->E2_MOEDA, TamSx3("FK2_MOEDA")[1]) )
						oSubFK2:SetValue( "FK2_MOTBX"	, "FAT" )
						oSubFK2:SetValue( "FK2_IDDOC"	, cChaveFK7 )
						oSubFK2:SetValue( "FK2_ORIGEM"	, Funname() )
						
						For nX := 2 To 4
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza a Movimenta‡„o Banc ria									  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
											
							If nX==2
								cCpoTp  := "nJur290"
								cTpDoc  := "JR"
							Elseif nX==3
								cCpoTp  :="nDesc290"
								cTpDoc  :="DC"      
							Elseif nX==4
								cCpoTp  :="nValCorr"
								cTpDoc  :="CM"	
							Endif
							
							If &cCpoTp != 0
								//Valores Acessórios
								
								If !oSubFK6:IsEmpty()
									//Inclui a quantidade de linhas necessárias
									oSubFK6:AddLine()	
									//Vai para linha criada
									oSubFK6:GoLine( oSubFK6:Length() )	
								Endif	
								
							    oSubFK6:SetValue( "FK6_FILIAL"	, FWxFilial("FK6") )
							    oSubFK6:SetValue( "FK6_IDFK6"	, GetSxEnum("FK6","FK6_IDFK6") )                                                                
							    oSubFK6:SetValue( "FK6_TABORI"	, "FK2" )
							    oSubFK6:SetValue( "FK6_TPDOC"	, cTpDoc )
							    oSubFK6:SetValue( "FK6_VALCAL"	, Iif (nX==4,&cCpoTp,xMoeda(&cCpoTp,SE2->E2_MOEDA,1,dDataBase)) )  
							    oSubFK6:SetValue( "FK6_VALMOV"	, Iif (nX==4,&cCpoTp,xMoeda(&cCpoTp,SE2->E2_MOEDA,1,dDataBase)) )
							    oSubFK6:SetValue( "FK6_RECPAG"	, "P" )
								oSubFK6:SetValue( "FK6_IDORIG"	, cChaveFK2 )								    
								oSubFK6:SetValue( "FK6_HISTOR"	, STR0056+cFatura ) //"Bx.p/Emiss.Fatura "
							Endif
						Next
						
						ABATIMENTO := 0
						
						If oModelBxP:VldData()
							oModelBxP:CommitData()
						Else
							lRet := .F.
						    cLog := cValToChar(oModelBxP:GetErrorMessage()[4]) + ' - '
						    cLog += cValToChar(oModelBxP:GetErrorMessage()[5]) + ' - '
						    cLog += cValToChar(oModelBxP:GetErrorMessage()[6])        	
							    
						   Help( ,,"M020VALID",,cLog, 1, 0 )	             
						Endif
						
						If lRet 
							// Contabiliza a baixa do titulo
							IF lContab530
								If nHdlPrv <= 0
									nHdlPrv := HeadProva( cLote,;
									                      "FINA290",;
									                      substr( cUsuario, 7, 6 ),;
									                      @cArquivo )
								Endif
								
								If lUsaFlag	// Armazena em aFlagCTB para atualizar no modulo Contabil
									aAdd( aFlagCTB, { "FK2_LA", "S", "FK2", FK2->( RecNo() ), 0, 0, 0} )
									aAdd( aFlagCTB, {  "E5_LA", "S", "SE5", SE5->( RecNo() ), 0, 0, 0} )
								EndIf
								
								//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
								//nTotal += DetProva(nHdlPrv,"530","FINA290",cLote)
								nTotal += DetProva( nHdlPrv,;
								                    "530",;
								                    "FINA290" /*cPrograma*/,;
								                    cLote,;
								                    /*nLinha*/,;
								                    /*lExecuta*/,;
								                    /*cCriterio*/,;
								                    /*lRateio*/,;
								                    /*cChaveBusca*/,;
								                    /*aCT5*/,;
								                    /*lPosiciona*/,;
								                    @aFlagCTB,;
								                    /*aTabRecOri*/,;
								                    /*aDadosProva*/ )
								
								If !lUsaFlag .And. (nTotal > 0)
									//Dados da baixa a pagar
									oSubFK2:SetValue( "FK2_LA"	, "S" )
								EndIf	
							EndIf
							
							If lPEGrava
								Execblock("FI290GE5",.F.,.F.)
							EndIf
							
							//Preenchendo variavel para ponto de entrada
							aadd(aTitSE5,{{"E5_FILIAL"	, E5_FILIAL	, nil },;
								{"E5_DATA"		, E5_DATA		, nil },;
								{"E5_VALOR"		, E5_VALOR		, nil },;
								{"E5_NATUREZ"	, E5_NATUREZ	, nil },;
								{"E5_RECPAG"	, E5_RECPAG		, nil },;
								{"E5_TIPO"		, E5_TIPO		, nil },;
								{"E5_TIPODOC"	, E5_TIPODOC	, nil },;
								{"E5_HISTOR"	, E5_HISTOR		, nil },;
								{"E5_PREFIXO"	, E5_PREFIXO	, nil },;
								{"E5_NUMERO"	, E5_NUMERO		, nil },;
								{"E5_PARCELA"	, E5_PARCELA	, nil },;
								{"E5_FORNECE"	, E5_FORNECE	, nil },;
								{"E5_CLIFOR"	, E5_CLIFOR		, nil },;
								{"E5_LOJA"		, E5_LOJA		, nil },;
								{"E5_DTDIGIT"	, E5_DTDIGIT	, nil },;
								{"E5_MOTBX"		, E5_MOTBX		, nil },;
								{"E5_VLMOED2"	, E5_VLMOED2	, nil },;
								{"E5_VLCORRE"	, E5_VLCORRE	, nil },;
								{"E5_SEQ"		, E5_SEQ		, nil },;
								{"E5_DTDISPO"	, E5_DTDISPO	, nil },;
								{"E5_BENEF"		, E5_BENEF		, nil },;
								{"E5_FILORIG"	, E5_FILORIG	, nil },;
								{"R_E_C_N_O_"	, SE5->(Recno()), nil }})
							
							//Restauro os valores dos impostos
							If lPccBaixa
								RecLock("SE2")
								SE2->E2_PIS := nOldPis
								SE2->E2_COFINS := nOldCof
								SE2->E2_CSLL := nOldCsl
								MsUnlock()
							Endif
				 			
				 			If SED->ED_CALCINS == "S" .and. SA2->A2_RECINSS == "S" .And. lInssBx .And. cPaisLoc = "BRA" //Inss Baixa					         						
								RecLock("SE2")
								SE2->E2_INSS 		:= nOldIns
								SE2->E2_VRETINS 	:= nOldVret
								SE2->E2_PRETINS	:= cOldIns
								MsUnlock()
							Endif			 
								
							aArea := GetArea()
							DbSelectArea("SA2")
							SA2->(DbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
							SA2->(RecLock("SA2"))
							nMoedaC 	 := Int(Val(GetMv("MV_MCUSTO")))
							
							If !(SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVABATIM)
								SA2->A2_SALDUP -= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
								SA2->A2_SALDUPM-= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoedaC,SE2->E2_EMISSAO,3),3),2)
							Else
								SA2->A2_SALDUP += Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
								SA2->A2_SALDUPM+= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,3),3),2)
							EndIf
							
							RestArea(aArea)
						EndIf
						
						oModelBxP:DeActivate()
						oModelBxP:Destroy()
						oModelBxP:= nil
						oSubFK2 := Nil
						oSubFK6 := Nil
						oFKA := Nil
					Endif
				Endif
				
				dbSelectArea(cAliasSE2)
				
				If __lQuery
					(cAliasSE2)->(dbSkip())
				Else
					dbGoto(nRecSe2)
				Endif
			Enddo
			
			If lRet
				If lFAT290SE5
					Execblock("FAT290SE5",.F.,.F.,aTitSE5)
				EndIf
				
				//Posiciono cadastro de fornecedor e natureza 
				//dos titulo a serem gerados pela fatura
				dbSelectArea("SA2")
				
				If mv_par01==1
					MsSeek(xFilial("SA2")+cForn+cLoja)			 
				Else
					MsSeek(xFilial("SA2")+cFornp+cLojap)			 
				EndIf
				
				SED->(MsSeek(xFilial("SED")+cNat))
			
				//Somente para compor os valors dos impostos corretamente em cima da Base para a Fatura.	
				If (dDatabase > dLastPcc) .And. SE2->E2_TIPO # MVPAGANT .And. Empty(SE2->E2_NUMBOR) .And. !lEmpPub 
					If MV_PAR01 == 1
						aPcc:= newMinPcc(dDataBase,  nBasePCC ,cnat,"P",SE2->E2_FORNECE+SE2->E2_LOJA,,,,, lPCCBaixa )
					Else
						aPcc:= newMinPcc(dDataBase,  nBasePCC ,cnat,"P",cFornP+cLojaP,,,,, lPCCBaixa )
					EndIf			
					
					nPisFat :=   aPcc[2]	
					nCofFat :=   aPcc[3] 
					nCslFat :=   aPcc[4] 
				Endif
				
				nValTotal := 0
				//Recrio as bases e valores de impostos de acordo com as alteracoes efetuadas
				//nas parcelas da fatura
				aBaseFat := aClone(aCols)
				aPisFat := aClone(aCols)
				aCofFat := aClone(aCols)
				aCslFat := aClone(aCols)
				aIrfFat	:= aClone(aCols)
				aISSFat := aClone(aCols)
				aBaseIR	:= aClone(aCols)
				aInsFat	:= aClone(aCols)
	         	aBaseIns	:= aClone(aCols)
				
				//Obtenho a base do IR para esta parcela
				//Primeiro calculo o valor de base de IR Total (soma dos titulos que tem IR)
				//Segundo, aplico o redutor de base de IR sobre a base total.
				// Tenho a base total de IR da Fatura.
				// Proporcionalizo o valor de cada parcela
				//Exemplo
				//Titulo		Valor		BaseIR
				//	A			10.000	10.000
				//	B			10.000	 8.000
				//	C			10.000	     0
				//				------	------
				//Totais		30.000	18.000
				//
				// Valor da Fatura = 30.000
				// Valor dos titulos com IR = 20.000 (Soma de A+B (ignoro a base anterior))
				// --------------------------------------------------------
				//Parcelado em 2x com uma natureza com base IR de 80%
				//
				//Base total de IR com redução : (20.000 * 0.8) = 16.000
				//Titulo		Valor		BaseIR
				//	A			15.000	 8.000
				//	B			15.000	 8.000
				//				------	------
				//Totais		30.000	16.000
				// --------------------------------------------------------										
				//Parcelado em 2x com uma natureza com base IR de 100% (sem redutor)
				//
				//Base total de IR = 20.000
				//
				//Titulo		Valor		BaseIR
				//	A			15.000	10.000
				//	B			15.000	10.000
				//				------	------
				//Totais		30.000	20.000
				// -------------------------------------------------------
				//Obtenho o redutor de base do IRPF (natureza da fatura)
				lBaseIRPF  := F050BIRPF(3)
				
				If lIrpfBaixa .and. ( lBaseIrpf .OR. SA2->A2_TIPO == "J" )
					If nBaseIrf > 0
						nBaseIrpf := nBaseIrf
					EndIf
					
		            If nBaseIrpf < nValor
	    	        	nPropIR := nBaseIrpf/nValor
						For nW := 1 to Len(aBaseIR)
							aBaseIR[nW,6]	:= (aBaseIR[nW,6] * nPropIr)
						Next
	      			Endif
					
					nPropIr	:= If (SED->ED_BASEIRF > 0, (SED->ED_BASEIRF/100),1)	
					
					//Reduzo a base do IR para cada parcela 
					//de acordo com a base de IR da natureza da fatura
					If nPropIR < 1
						nBaseIrpf := nBaseIrpf * nPropIr
						For nW := 1 to Len(aBaseIR)
							aBaseIR[nW,6]	:= (aBaseIR[nW,6] * nPropIr)
						Next
					Endif
				Endif
			
				//Acerto os valores de base e impostos de acordo com a nova configuracao do aCols
				For nW := 1 to Len(aCols)
					nProp := aCols[nW,6] / nValor  //Proporcao entre a parcela e o valor total da fatura
					
					If nW < Len(aCols)
						aBaseFat[nW,6]	:= nBasePcc * nProp
						aPisFat[nW,6]	:= nPisFat * nProp
						aCofFat[nW,6]	:= nCofFat * nProp
						aCslFat[nW,6]	:= nCslFat * nProp
						aIrfFat[nW,6]	:= nTotIRPJ * nProp
						aBaseIr[nW,6]	:= nBaseIrpf * nProp					
						aISSFat[nW,6]	:= nISSFat * nProp
						
						aBaseIns[nW,6]:=	nBaseFat * nProp
						aInsFat[nW,6]	:= nInsFat * nProp
						nTotBase	+=	aBaseFat[nW,6]							
						nTotPis	+=	aPisFat[nW,6]
						nTotCof	+=	aCofFat[nW,6]
						nTotCsl	+=	aCslFat[nW,6]
						nTotISS	+= aISSFat[nW,6]
						nTtIRFat+= Round(NoRound(aIrfFat[nW,6],3),2)
						nTotIRF	+= Round(NoRound(aBaseIr[nW,6],3),2)			
						
						nTotIns	+= aInsFat[nW,6]
						nTotBIns	+= Round(NoRound(aBaseIns[nW,6],3),2)								
					Else                                        
						aBaseFat[nW,6] := nBasePcc - nTotBase
						aPisFat[nW,6] := nPisFat - nTotPis
						aCofFat[nW,6] := nCofFat - nTotCof
						aCslFat[nW,6] := nCslFat - nTotCsl
						aISSFat[nW,6] := nISSFat - nTotISS
						aBaseIr[nW,6] := nBaseIrpf - nTotIRF
						aIrfFat[nW,6] := nTotIRPJ - nTtIRFat
						aBaseIns[nW,6]:=	nBaseFat - nTotBIns
						aInsFat[nW,6] := nInsFat - nTotIns
					Endif
				Next
			
				//-- Decrescimo
	    		nVlDesc := nDecres / Len(aCols)
				nSlDesc := nDecres
				//-- Acrescimo 
	    		nVlAcre := nAcresc / Len(aCols)
		    	nSlAcre := nAcresc
				
				cCodAprov := ""
				If lCtrlAlc
					cCodAprov := FA050Aprov(nMoeda)
				Endif

				If lPccBaixa
					If SE2->E2_DIRF=="1"
						lDirf:=.T.
					Else 
						cTitpai:=SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA
				     
						BeginSQL Alias "TMPSE2X"
							SELECT E2.E2_DIRF 
							FROM %Table:SE2% E2
							WHERE E2.E2_FILIAL = %xfilial:SE2% AND 
							E2.E2_DIRF  = %exp:"1"% AND
							E2.E2_TITPAI = %exp:cTitpai% AND
							E2.%NotDel%
					
						EndSQL
									
						If TMPSE2X->(! Eof())// Verifica se existem titulos de impostos com Dirf, caso não exista não grava o E2_CODRET
							lDirf:=.T. 			
						EndIf  
				
						TMPSE2X->(dbCloseArea())
				
					EndIf 
				EndIf 
										      
				For nW:=1 To Len(aCols)
					If ! aCols[nW,Len(aCols[1])]  // .F. == Ativo  .T. == Deletado
						cPrefix	:= aCols[nW][1]
						cParcela := aCols[nW][3]
						cTipo    := aCols[nW][4]
						cVencmto := aCols[nW][5]
						nValDup	:= aCols[nW][6]
						nValCruz := xMoeda(aCols[nW,6],nMoeda,1)
						cBanco	:= aCols[nW][7]
	
						//////////////////////////////////
						// Grava informacoes contabeis  //
						// obs: a conta partida credito //
						// esta contida no fornecedor   //
						//////////////////////////////////
						cContaDB := SE2->E2_CONTAD
						cCCC	 := SE2->E2_CCC
						cCCD	 := SE2->E2_CCD
						cItemC	 := SE2->E2_ITEMC
						cItemD	 := SE2->E2_ITEMD
						cClVlCR	 := SE2->E2_CLVLCR
						cClVlDB	 := SE2->E2_CLVLDB
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Implantacao da Fatura			  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock(cAliasGRV,.T.)
						Replace E2_FILIAL 	With  xFilial("SE2")
						Replace E2_NUM 		With  cFatura
						Replace E2_PARCELA	With  cParcela
						Replace E2_PREFIXO	With  cPrefix
						Replace E2_NATUREZ	With  cNat
						Replace E2_VENCTO 	With  cVencmto
						Replace E2_VENCREA	With  DataValida(E2_VENCTO,.T.)
						Replace E2_VENCORI	With  SE2->E2_VENCTO					
						Replace E2_EMISSAO	With  dDatabase
						Replace E2_EMIS1	With  dDatabase
						Replace E2_HIST		With  cHistFat
						Replace E2_TIPO		With  cTipo
						Replace E2_FORNECE	With  IIF(mv_par01 == 1,cForn,cFornP)
						Replace E2_LOJA		With  IIF(mv_par01 == 1,cLoja,cLojaP)
						Replace E2_VALOR	With  nValDup
						Replace E2_SALDO	With  nValDup
						Replace E2_MOEDA	With  nMoeda
						Replace E2_PORTADO	With  cBanco
						Replace E2_FATURA 	With  "NOTFAT"
						Replace E2_NOMFOR 	With  SA2->A2_NREDUZ
						Replace E2_VLCRUZ	With  xMoeda(nValDup,nMoeda,1)  // nValCruz
						Replace E2_MULTNAT	With	"2"	   
						Replace SE2->E2_FILORIG  With cFilAnt	
						Replace E2_CODAPRO	With cCodAprov	
						Replace E2_DATAAGE With DataValida(E2_VENCTO,.T.)							
						//Gestao						
						If __lQuery .and. !lSE2Compart .and. mv_par06 == 1
							Replace E2_ORIGEM 	With  "FINA290M"
						Else
							Replace E2_ORIGEM 	With  "FINA290"
						Endif
											
						If SuperGetMV("MV_MRETISS",,"1")=="2" //Retencao do ISS na baixa
							Replace E2_ISS 		With  aISSFat[nW,6]
							Replace E2_FRETISS 	With  nFRetISS
							Replace E2_TRETISS 	With  nTRetISS
						EndIf
	
						//Gravar campo de base do IRPF
						If lIrpfBaixa .and. lBaseIrpf
							Replace E2_BASEIRF	With aBaseIR[nW,6]
							Replace E2_PRETIRF 	With "1"						
						Endif
	
						If lInssBx //Inss Baixa
							Replace E2_BASEINS	With aBaseIns[nW,6]
							Replace E2_PRETINS 	With "1"
							Replace E2_INSS 		With aInsFat[nW,6]												
						Endif
						
						// Grava o valor do IRPJ	
						If lIrpfBaixa .and. SA2->A2_TIPO == "J" .AND. Len(aIrfFat) > 0
							Replace E2_IRRF 	With aIrfFat[nW,6]
							Replace E2_BASEIRF	With aBaseIR[nW,6]
							Replace E2_PRETIRF 	With "1"
						EndIf
	
						//Impostos Lei 10925 para tratamento na baixa.
						If lPccBaixa .and. ;
							(Len(aPisFat)+Len(aCofFat)+Len(aCslFat)> 0 ) .and. ;
							(nW <= Len(aPisFat) .and. nW <= Len(aCofFat) .and. nW <= Len(aCslFat)) .and. ;
							(aPisFat[nW,6]+aCofFat[nW,6]+aCslFat[nW,6] > 0)
		
							Replace E2_PIS		With  aPisFat[nW,6]
							Replace E2_COFINS	With  aCofFat[nW,6]
							Replace E2_CSLL		With  aCslFat[nW,6]
							Replace E2_BASEPIS 	With  aBaseFat[nW,6]
							Replace E2_BASECOF 	With  aBaseFat[nW,6]
							Replace E2_BASECSLL	With  aBaseFat[nW,6]
							Replace E2_PRETPIS	With  "1"
							Replace E2_PRETCOF 	With  "1"
							Replace E2_PRETCSL 	With  "1"
						Endif				
						// lDirf - necessária pois podemos ter PCC na Bx e IR na Emissao, isso faz com que o E2_DIRF=="2" e não podemos gerar cod ret quando não houver impostos.
						If lPccBaixa .And. lDirf .And. ( SE2->E2_PIS> 0 .Or. SE2->E2_COFINS > 0 .Or. SE2->E2_CSLL > 0 ) 
							Replace E2_CODRET With "5952"						
						Endif
						
						If nDecres > 0
							Replace E2_DECRESC   With Iif(nW == Len(aCols),nSlDesc,nVlDesc)
							Replace E2_SDDECRE   With Iif(nW == Len(aCols),nSlDesc,nVlDesc)
							nSlDesc -= nVlDesc
						EndIf
	
						If nAcresc > 0
							Replace E2_ACRESC    With Iif(nW == Len(aCols),nSlAcre,nVlAcre)
							Replace E2_SDACRES   With Iif(nW == Len(aCols),nSlAcre,nVlAcre)
							nSlAcre -= nVlAcre
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ2ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava contas e custos do titulo pai 	   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Replace E2_CONTAD	With  cContaDB
						Replace E2_CCC		With  cCCC
						Replace E2_CCD		With  cCCD
						Replace E2_ITEMC	With  cItemC
						Replace E2_ITEMD	With  cItemD
						Replace E2_CLVLCR	With  cClVlCR
						Replace E2_CLVLDB	With  cClVlDB	
		
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza Flag de Lancamento contabil	   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lPadrao 
							If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
								aAdd( aFlagCTB, { "E2_LA", "S", "SE2", SE2->( RecNo() ), 0, 0, 0} )
							Else	
								SE2->E2_LA := "S"
							EndIf
						EndIf
	
						//Documentos 
						IF lFinVDoc
							If Len(aDocsOri) > 0
								SE2->E2_TEMDOCS := "1"
							EndIf
						EndIf
	
						MsUnlock()
						
						// Somo o saldo do vencimento programado do titulo
						AtuSldNat(SE2->E2_NATUREZ, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALOR, SE2->E2_VLCRUZ, "+",,FunName(),"SE2",SE2->(Recno()),nOpcE)
						aArea := GetArea()
						DbSelectArea("SA2")
						SA2->(DbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
						SA2->(RecLock("SA2"))
						nMoedaC 	 := Int(Val(GetMv("MV_MCUSTO")))
						If !(SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVABATIM)
							SA2->A2_SALDUP += Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
							SA2->A2_SALDUPM+= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoedaC,SE2->E2_EMISSAO,3),3),2)
						Else
							SA2->A2_SALDUP -= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
							SA2->A2_SALDUPM-= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,3),3),2)
						EndIf
						RestArea(aArea)
	
						If lFA290
							ExecBlock("FA290",.f.,.f.)
						Endif
			         	nValTotal += xMoeda(nValDup,nMoeda,1)  // nValCruz
						IF lPadrao
							If nHdlPrv <= 0
								nHdlPrv := HeadProva( cLote,;
								                      "FINA290",;
								                      substr( cUsuario, 7, 6 ),;
								                      @cArquivo )
							Endif
	
							VALOR := 0
	
							//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
							nTotal += DetProva( nHdlPrv,;
							                    cPadrao,;
							                    "FINA290" /*cPrograma*/,;
							                    cLote,;
							                    /*nLinha*/,;
							                    /*lExecuta*/,;
							                    /*cCriterio*/,;
							                    /*lRateio*/,;
							                    /*cChaveBusca*/,;
							                    /*aCT5*/,;
							                    /*lPosiciona*/,;
							                    @aFlagCTB,;
							                    /*aTabRecOri*/,;
							                    /*aDadosProva*/ )
						EndIf
	
						dbSelectArea("SE2")
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava os lancamentos nas contas orcamentarias SIGAPCO    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						PcoDetLan("000015","01","FINA290")
	
						//Rastreamento - Gerados
						If lRastro
							aadd(aRastroDes,{	SE2->E2_FILIAL,;
													SE2->E2_PREFIXO,;
													SE2->E2_NUM,;
													SE2->E2_PARCELA,;
													SE2->E2_TIPO,;
													SE2->E2_FORNECE,;
													SE2->E2_LOJA,;
													SE2->E2_VALOR } )
						Endif
						                         
						//Documentos 
						IF lFinVDoc
							If Len(aDocsOri) > 0
								aAdd(aDocsDes,{SE2->E2_FILIAL,;
													SE2->E2_PREFIXO,;
													SE2->E2_NUM,;
													SE2->E2_PARCELA,;
													SE2->E2_TIPO,;
													SE2->E2_FORNECE,;
													SE2->E2_LOJA } )
							EndIf
						EndIf
						
					Endif
				Next nW
				
				//Gravacao do rastreamento
				If lRastro
					FINRSTGRV(2,"SE2",aRastroOri,aRastroDes,nValTotal) 
				Endif
				
				If Len(aDocsOri) > 0
					CN062GrvFat(aDocsOri,aDocsDes)
				EndIf
			Else
				DisarmTransaction()	
			EndIf
		End Transaction
		
		If nTotal > 0
			dbSelectArea("SE2")
			nRecSe2 := Recno()
			SE2->(DBGoBottom())
			SE2->(dbSkip())
			VALOR := nValTotal

			//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
			nTotal += DetProva( nHdlPrv,;
			                    cPadrao,;
			                    "FINA290" /*cPrograma*/,;
			                    cLote,;
			                    /*nLinha*/,;
			                    /*lExecuta*/,;
			                    /*cCriterio*/,;
			                    /*lRateio*/,;
			                    /*cChaveBusca*/,;
			                    /*aCT5*/,;
			                    /*lPosiciona*/,;
			                    @aFlagCTB,;
			                    /*aTabRecOri*/,;
			                    /*aDadosProva*/ )

			RodaProva(  nHdlPrv,;
						nTotal )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Envia para Lancamento Contabil						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lDigita := IIf( mv_par02 == 1, .T., .F. )
			cA100Incl( cArquivo,;
			           nHdlPrv,;
			           3 /*nOpcx*/,;
			           cLote,;
			           lDigita,;
			           .F.,;
			           /*cOnLine*/,;
			           /*dData*/,;
			           /*dReproc*/,;
			           @aFlagCTB,;
			           /*aDadosProva*/,;
			           /*aDiario*/ )

			aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento


			VALOR := 0        
			dbSelectArea("SE2")
			SE2->(DBGoTo(nRecSe2))			
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava no SX6 o numero da ultima fatura gerada. 						  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet
			GetMv("MV_NUMFATP")
			RecLock( "SX6",.F. )
			SX6->X6_CONTEUD := cFatura
			MsUnlock()
		EndIf
	Endif
Else
	MsUnlockAll()
Endif
If !Empty(aChaveLbn)
	aEval(aChaveLbn, {|e| UnLockByName(e,.T.,.F.) } ) // Libera Lock
Endif
cFatura	 := CRIAVAR("E2_FATURA")
cForn 	 := CriaVar("A2_COD")
cNat		 := Space(10)
cPrefix 	 := CRIAVAR("E2_PREFIXO",.T.)
cLoja 	 := CriaVar("A2_LOJA")
dDataDe	 := dDatabase
dDataAte  := dDatabase
nValorFat := 0
aVlCruz	 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados									  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()

dbSelectArea("SE2")

If __lQuery
	DbSelectArea(cAliasSe2)
	DbCloseArea()
	
	//Deleta tabela temporária criada no banco de dados
	If _oFina2901 <> Nil
		_oFina2901:Delete()
		_oFina2901 := Nil
	Endif
	
	//Gestao
	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])
	Next
Else
	RetIndex( "SE2" )
	// Restaura o filtro
	Set Filter To &cSetFilter.
	If !Empty(cIndex)
		fErase(cIndex+OrdBagExt())
		cIndex:=""
	Endif
Endif	

// Restaura indice original do SE2 que foi selecionado no Browse
dbSelectArea("SE2")
SE2->(dbSetOrder(nIndSE2)) 
SE2->(dbGoto(nRecnoSE2))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza integracao com Modulo PCO                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PcoFinLan("000015")

Return (nOpca == 1)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fa290num ³ Autor ³ Paulo Boschetti		³ Data ³ 27/07/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se ja' existe numero do titulo.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290num()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fa290num(cFatAnt)

Local aAreaSE2:= SE2->(GetArea())
Local lRet := .T. 
Local cFornLoja := IIF(mv_par01 == 1,cForn+cLoja,cFornp+cLojaP)

If !MayIUseCode( "SE2"+xFilial("SE2")+cPrefix+cFatura+cTipo+cFornLoja)  //verifica se esta na memoria, sendo usado
	// busca o proximo numero disponivel 
	Help(" ",1,"A290EXIST")
	oFatura:SetFocus()
	lFocus := .T.
	lRet := .F.
Else
	dbSelectArea("SE2")
	dbSetOrder(6)
	If dbSeek(xFilial("SE2")+cFornLoja+cPrefix+cFatura)
		While !Eof() .and.SE2->E2_FILIAL == xFilial("SE2") .and. ;
				cFornLoja+cPrefix+cFatura == SE2->(E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM)
	
			If 	(SE2->E2_TIPO == cTipo .and. SE2->(E2_FORNECE+E2_LOJA) == cFornLoja)
				Help(" ",1,"A290EXIST")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Retorno .T. para que possa focar o campo do numero da³
				//³ fatura para altera‡Æo e posterior valida‡Æo. A valida³
				//³ ‡Æo neste caso ‚ feita somente no Fornecedor e ao con³
				//³ firmar a opera‡Æo da fatura.                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				oFatura:SetFocus()
				lFocus := .T.
				lRet := .F.
				Exit
			Else
				dbSkip()
			Endif
		Enddo
	Else
		If cFatura <> cFatAnt
			FreeUsedCode()  //libera codigos de correlativos reservados pela MayIUseCode()
		Endif	
		If	!MayIUseCode( "SE2"+xFilial("SE2")+cPrefix+cFatura+cTipo+cFornLoja )
			oFatura:SetFocus()
			lFocus := .T.
			lRet := .F.
		Endif	
	Endif
Endif
RestArea(aAreaSe2)

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FA290For ³ Autor ³ Paulo Boschetti		  ³ Data ³ 27/07/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica validade do Fornecedor									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290For()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fa290For( cFornecedor, cLoja, lVldForBlq ,lTudoOK)
Local aArea			:= GetArea()
Local lRet			:= .T.

Default cLoja		:= ""
Default lTudoOK		:= .F.
Default lVldForBlq	:= .F.

//------------------------------------------------------------------------------------------
// Validacao de confirmacao de tela e obrigatoriedade do preenchimento do fornecedor e loja
//------------------------------------------------------------------------------------------
If lTudoOK .And. (Empty(cFornecedor) .Or. Empty(cLoja))
	Help("  ",1,"FA290FOR",,STR0084,1,0) //"Informe o código do fornecedor e loja."
	lRet := .F.

//---------------------------------------------------------------------------
// Validacao durante preenchimento do campo para evitar dados nao existentes
//---------------------------------------------------------------------------
ElseIf !Empty(cFornecedor)
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	If SA2->(DbSeek(xFilial("SA2")+cFornecedor+AllTrim(cLoja)))
		//------------------------------------------------------------------------
		// Avalia se o fornecedor esta bloqueado se informado o fornecedor e loja
		//------------------------------------------------------------------------
		If !Empty(cLoja) .And. lVldForBlq .And. SA2->A2_MSBLQL == "1"
			Help(" ",1,"FA290FOR",,STR0085,1,0) //"O código de fornecedor e loja informados para geração estão bloqueados."
			lRet := .F.
		EndIf

	Else
		Help(" ",1,"FA290FOR",,STR0086,1,0) //"O código de fornecedor e loja informados não estão cadastrados no sistema."
		lRet := .F.
	Endif
Endif

RestArea(aArea)

Return (lRet)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GravaDup ³ Autor ³ Paulo Boschetti		  ³ Data ³ 12/11/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Formata Array com os desdobramentos dos titulos 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Fina290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaDup(nDup,cPrefixo,cNumero,nValor,dVencto,aVenc)

Local nTamParcela := TamSx3("E2_PARCELA")[1]  
Local cParcSE2		:= SuperGetMv("MV_1DUP")
Local cParcela		:= Space(nTamParcela)
Local cTmpParcela	:= Space(nTamParcela)
Local nValorTit	:= NoRound((nValor/nDup))
Local nValDup		:= nValor
Local nMaxParc		:= 1
Local nTamBanco	:= TamSx3("A6_COD")[1]
Local ni				:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da matriz aHeader											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aHeader,{ OemToAnsi(STR0032),"E2_PREFIXO"	,"@!"                 ,TamSx3("E2_PREFIXO")[1] ,0,"","û","C","SE2" } )          //"Prf"
AADD(aHeader,{ OemToAnsi(STR0033),"E2_NUM"		,"@!"                 ,TamSx3("E2_NUM")[1],0,"","û","C","SE2" } )     //"N£mero"
AADD(aHeader,{ OemToAnsi(STR0034),"E2_PARCELA"	,PesqPict("SE2","E2_PARCELA"),TamSx3("E2_PARCELA")[1],0,"","û","C","SE2" } ) //"Ord"
AADD(aHeader,{ OemToAnsi(STR0054),"E2_TIPO"		,"@!"                 ,TamSx3("E2_TIPO")[1],0,"","û","C","SE2" } )          //"Tipo"
AADD(aHeader,{ OemToAnsi(STR0035),"E2_DTFATUR"	,"99/99/99"           ,TamSx3("E2_DTFATUR")[1],0,"","û","D","SE2" } )          //"Vencimento"
AADD(aHeader,{ OemToAnsi(STR0036),"E2_VALOR"		,"@E 9,999,999,999.99",TamSx3("E2_VALOR")[1],TamSx3("E2_VALOR")[2],"Fa290AtuVl()","û","N","SE2"})//"Valor Duplicata"
AADD(aHeader,{ OemToAnsi(STR0037),"A6_COD"		,"@!"                 ,TamSx3("A6_COD")[1],0,"","û","C","SA6" })           //"Banco"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava aCols com os valores das duplicatas				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFI290Cols
	PRIVATE aCOLS[nDup][7]
	aHeader := ExecBlock("FI290COLS",.f.,.f.,{1,aHeader,}) // 1- aHeader; 2- aCols 
	
Else
	PRIVATE aCOLS[nDup][8]	
End

// Verifica o tamnho da parcela
If nDup > 1
	//Verifica a validade do parametro
	If Len(GetMV("mv_1dup")) >= 1
		cTmpParcela := Substr(GetMV("mv_1dup"),Len(GetMV("mv_1dup"))+1-nTamParcela,nTamParcela)
	Else
		IW_MSGBOX(STR0064 + Str(nMaxParc,2) + CHR(13)+ ;  //"Número máximo de parcelas permitido "
					 STR0065 + Str(nDup,4) + CHR(13)+; //"Número de parcelas da condição de pagto. "
					 STR0066, STR0067,"STOP") //"Verifique parâmetro MV_1DUP."###"Atenção"		
		Return {}
	EndIf
	// Se parcela tiver apenas um digito, ou o parametro tiver apenas um digito, verifica a quantidade maxima de parcelas
	If nTamParcela == 1 .Or. Len(AllTrim(GetMV("mv_1dup"))) == 1
		// Verifica a quantidade maxima de parcelas
		cParcela := cTmpParcela
		For ni := 1 To 63
			cParcela:=Soma1( cParcela,, .T. )
			If AllTrim(cParcela) == "*"
				Exit
			Endif
		   nMaxParc++
		Next
		If nDup > nMaxParc
			IW_MSGBOX(STR0064 + Str(nMaxParc,2) + CHR(13)+ ;  //"Número máximo de parcelas permitido "
						 STR0065 + Str(nDup,4) + CHR(13)+; //"Número de parcelas da condição de pagto. "
						 STR0066, STR0067,"STOP") //"Verifique parâmetro MV_1DUP."###"Atenção"
			Return {}
		Endif
	Endif
EndIf

For ni:=1 To nDup
	cParcSE2 := Right("000"+cParcSE2,nTamParcela)
	nValorTit	:= aVenc[ni][2]
	cParcela		:= cTmpParcela	
	aCols[ni,1]	:= cPrefixo
	aCols[ni,2]	:= cNumero
	aCols[ni,3]	:= cParcSE2
	aCols[ni,4]	:= cTipo
	aCols[ni,5]	:= aVenc[ni,1]
	aCols[ni,6]	:= IIf(ni<nDup,nValorTit,nValDup)
	aCols[ni,7] := Space(nTamBanco)
	
	// PE para manipulação do aCols do FINA290
	If lFI290Cols 
		aCols := ExecBlock("FI290COLS",.f.,.f.,{2,aCols,ni})		
	Else
		aCols[ni,8]	:= .F.	                       
	End                       
	
	cParcSE2 := Soma1(cParcSE2,nTamParcela,.F.)
	
	nValDup-=nValortit
NEXT ni
Return(aCols)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Fa290ChecF³ Autor ³ Valter G. Nogueira Jr.³ Data ³ 14/03/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecao para a criacao do indice condicional 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Fina290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290ChecF(aSelFil,aTmpFil,cTmpSE2Fil,aStru,lUsaQry)

Local cFiltro 		:= ""		
Local nValmin 		:= 0
LOcal lVerLibTit	:= .T.
Local lPrjCni 		:= ValidaCNI()
Local nCt			:= 0     
Local cQuery		:= ""
Local cFil290 		:= ""

DEFAULT aSelFil		:= {}
DEFAULT aTmpFil		:= {}
DEFAULT cTmpSE2Fil	:= ""
DEFAULT aStru		:= {}
DEFAULT lUsaQry		:= .T.

IF lF290LIBT
	lVerLibTit :=ExecBlock("F290LIBT",.f.,.f.)
Endif

If lUsaQry .and. __lQuery

	For nCt= 1 To Len(aStru)                 
		If aStru[nCt,2] <> "M"
			cQuery+= ","+Alltrim(aStru[nCt,1])
		Endif
	Next nCt
	cFiltro := "SELECT " 
	cFiltro += SubStr(cQuery,2)
	cFiltro += If(!Empty(cQuery),",","") + " SE2.R_E_C_N_O_ RECNO "
	cFiltro	+= "FROM "+RetSqlName("SE2")+ " SE2 "
	cFiltro	+= "WHERE "                                                                       

	//Gestao
	If Len(aSelFil) > 1	
		cFiltro += "E2_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpSE2Fil ) 
		aAdd(aTmpFil, cTmpSE2Fil)
	Else
		cFiltro 	+= "E2_FILIAL='"	+ xFilial("SE2") + "'"
	Endif

	cFiltro 	+= " AND E2_FORNECE ='"	+ cForn + "'"
	IF mv_par01==1
	   cFiltro +=" AND E2_LOJA='"+cLoja+"'"
	EndIf

	If lf290OWN
		cFiltro += ExecBlock("F290OWN",.F.,.F.)
	Else
		cFiltro	+= " AND E2_EMISSAO >='"+DTOS(dDataDe) + "'"
		cFiltro += " AND E2_EMISSAO <='"+DTOS(dDataAte)+ "'"
	Endif

	cFiltro	+= " AND E2_MOEDA = "  + Str(nMoeda,2,0)
	cFiltro	+= " AND E2_FATURA ='" + Space(Len(SE2->E2_FATURA)) + "'"
	cFiltro += " AND E2_NUMBOR ='" + Space( Len( E2_NUMBOR ) )  + "'"
	cFiltro	+= " AND E2_TIPO NOT IN "+FormatIN(MVPAGANT+MVPROVIS,,3)

	/*
	Os abatimentos não devem aparecer na seleção de títulos,
	eles seram baixados de forma automática caso o título seja selecionado
	*/
	cFiltro	+= " AND E2_TIPO NOT IN "+FormatIn(MVABATIM,"|")

	cFiltro	+= " AND E2_SALDO > 0"
    // AAF - Titulos originados no SIGAEFF não devem ser alterados   
    cFiltro += " AND E2_ORIGEM <> 'SIGAEFF ' "
    cFiltro += " AND E2_ORIGEM <> 'FINA667 ' "
    cFiltro += " AND E2_ORIGEM <> 'FINA677 ' "

	If lVerLibTit
		If GetMv("MV_CTLIPAG")
			cFiltro += " AND (E2_DATALIB <> ' '"
			cFiltro += " OR (E2_SALDO+E2_SDACRES-E2_SDDECRE<="+ALLTRIM(STR(GetMv('MV_VLMINPG'),17,2))+"))"
		Endif
	Endif	

	If lPrjCni
		cFiltro += " AND E2_NUMSOL = '"+ Space( Len( E2_NUMSOL ) ) + "' "
	EndIf

	//-----------------------------------------------------
	// Complemento de filtro - SIAFI
	//-----------------------------------------------------
	cFiltro += FinTemDH(.T. /*lFiltro*/,/*cAlias*/,.F. /*lHelp*/, .T./*lTop*/)

	cFiltro	+= " AND D_E_L_E_T_ = ' ' "

	If lF290FIL
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Execblock a ser executado antes da Indregua                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF lF290FIL
			cFil290 := ExecBlock("F290FIL",.f.,.f.,{.T.})
		Endif
		If !Empty(cFil290)
			cFiltro += ' AND ' + cFil290 +' '
		EndIf
	Endif
	
	If lf290CHK
		cFiltro := ExecBlock("F290CHK",.F.,.F.,cFiltro)
	Endif
	
	cFiltro += " ORDER BY E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA "

Else

	cFiltro += 'E2_FILIAL=="'+xFilial("SE2") + '"'
	cFiltro += '.AND.E2_SALDO>0'
	cFiltro += '.AND.E2_FORNECE=="' + cForn + '"'
	
	If lf290OWN
		cFiltro += ExecBlock("F290OWN",.F.,.F.)
	Else
		cFiltro += '.AND.DTOS(E2_EMISSAO)>="' + DTOS( dDataDe ) + '"'
		cFiltro += '.AND.DTOS(E2_EMISSAO)<="' + DTOS( dDataAte ) + '"'
	Endif
	
	If lVerLibTit
		// controla Liberacao do titulo
		If GetMv("MV_CTLIPAG") 
			nValmin:= GetMV("MV_VLMINPG")	
		 	cFiltro += ".AND. (!(DTOS(SE2->E2_DATALIB) = '        ').or. (DTOS(SE2->E2_DATALIB) = '        '.and.(E2_SALDO+E2_SDACRES-E2_SDDECRE)< " + str(nValmin)+ "))"
		EndIf
	EndIf         
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ AAF - Titulos originados no SIGAEFF não devem ser alterados   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro += ".AND. !('SIGAEFF' $ E2_ORIGEM) "
	cFiltro += ".AND. !('FINA667' $ E2_ORIGEM) " 
	cFiltro += ".AND. !('FINA677' $ E2_ORIGEM) "

	
	cFiltro += '.AND.E2_MOEDA=' + AllTrim(Str( nMoeda,2 ))
	cFiltro += '.AND.E2_FATURA=="' + Space( Len( E2_FATURA ) ) + '"'   
	
	if lPrjCni
		cFiltro += "  .AND. E2_NUMSOL=='"+ Space( Len( E2_NUMSOL ) ) + "'  "
	EndIf
	
	cFiltro += '.AND.E2_NUMBOR=="' + Space( Len( E2_NUMBOR ) ) + '"'
	cFiltro += '.AND.!(E2_TIPO $"'+MVPAGANT+"/"+MVPROVIS+'")'
	cFiltro += '.AND.!(E2_TIPO $"'+MVABATIM+'")'
	
	IF mv_par01 == 1
		cFiltro += '.And.E2_LOJA=="'+cLoja+'"'
	EndIF
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Execblock a ser executado antes da Indregua                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF lF290FIL
		cFil290 := ExecBlock("F290FIL",.f.,.f.,{.F.})
	Endif

	If !Empty(cFil290)
		cFiltro := '(' + cFiltro + ') .And. (' + cFil290 + ')'
	Endif
		
	If lf290CHK
		cFiltro := ExecBlock("F290CHK",.F.,.F.,cFiltro)
	Endif
Endif
	
Return cFiltro

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FA290CAN   ³ Autor ³ Cesar C S Prado		 ³ Data ³ 03/05/94 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marcacao dos titulos para cancelamento de fatura				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA290CAN()													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA290CAN(cAlias,cCampo,nOpcE,aFatPag)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis 										     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lPanelFin 	:= IsPanelFin()
Local cArquivo
Local nTotal		:=0
Local nHdlPrv		:=0
Local lPadrao
Local cPadrao		:="593"
Local oDlg, nOpca := 0
Local nValor		:= 0
Local l290CalCn	:= .F.
Local cChaveSE2	:= ""
Local nValTotal 	:= 0
Local dBaixa 		:= CTOD("//")
Local lRet   		:=.T.
Local lValidCan		:=ExistBlock("FA290OKC")
Local lContab531 	:= VerPadrao("531") .And. ( mv_par04 == 1 )
Local lFatAut		:= .F.
Local aFatCan		:= {}
Local lDocFat		:= .F.
Local aAreaSe2		:= {}      
Local nAbat		:=	0

//Controle de Rastreamento Financeiro
Local lRastro		:= FVerRstFin()

//Controle de Contabilizacao
Local aFlagCTB		:= {}
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local lFinVDoc		:= IIF(GetNewPar("MV_FINVDOC","2")=="1",.T.,.F.)		//Controle de validacao de documentos obrigatorios
Local nMoedaC 	 	:= 1
Local aArea 		:= {}

//Gestao
Local cFatIni		:= SE2->E2_NUM  
Local lGestao   	:= FWSizeFilial() > 2	// Indica se usa Gestao Corporativa
Local lSE2Compart := Iif( lGestao, FWModeAccess("SE2",1) == "C", FWModeAccess("SE2",3) == "C")
Local bWhileA		:= {|| SE2->E2_FILIAL == xFilial("SE2") }
Local cAliasQry 	:= cAlias
Local cOrigem		:= Alltrim(SE2->E2_ORIGEM)    
Local lRmClass		:= GetNewPar("MV_RMCLASS",.F.)
Local nX			:= 0
Local cFilOrig		:= cFilAnt
Local aTitPai := {}
Local nI			:= 0
Local lExistFJU := FJU->(ColumnPos("FJU_RECPAI")) >0 .and. FindFunction("FinGrvEx")
Local lBxParcFat := .F.
Local nValTit := 0

//REESTRUTURACAO SE5
Local aAreaAnt		:= {}
Local oModelBxP	:= nil//FWLoadModel("FINM020")
Local cLog			:= ""
Local oFKA

//Gestao
If __lQuery == NIL
	__lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif

If __lQuery .and. !lSE2Compart
	bWhileA	:= {|| .T. }
Endif

Private oTitulos,oValorCan
Private cIndex 	:= ""
Private cFatCan	:= CriaVar("E2_NUM"    , .F.)
Private cPrefCan	:= CriaVar("E2_PREFIXO", .F.)
Private cTipoCan	:= CriaVar("E2_TIPOFAT")
Private cFornCan	:= CriaVar("E2_FORNECE", .F.)
Private cLojaCan	:= CriaVar("E2_LOJA"   , .F.)
Private cLote

DEFAULT aFatPag		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se data do movimento n„o ‚ menor que data limite de ³
//³ movimentacao no financeiro    										  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !DtMovFin(,,"1")
	Return .F.
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se se o processo será contabilizado                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPadrao := VerPadrao(cPadrao) .and. mv_par04 == 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o numero do Lote 											  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LoteCont( "FIN" )

//Verifica se o cancelamento da fatura foi feito via rotina semi-automatica
//Necessário que o SE2 esteja posicionado em um dos titulos gerados 
If !Empty(aFatPag)
	lFatAut := .T.
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ACIONA A FUNCAO PERGUNTE												  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetKey (VK_F12,{|a,b| AcessaPerg("AFI290",.T.)})
Pergunte("AFI290",.F.)

dbSelectArea("SE2")
cFornCan 	:= SE2->E2_FORNECE
cLojaCan 	:= SE2->E2_LOJA
cFatCan	:= SE2->E2_NUM
cPrefCan 	:= SE2->E2_PREFIXO
cTipoCan	:= SE2->E2_TIPO

nValor		:= 0
nTitulos 	:= 0
nFaturas 	:= 0

FA290CalCn(@nTitulos,@nValor,cAlias,@nFaturas,@l290CalCn,.F.,lSE2Compart,@cAliasQry,cOrigem,@lBxParcFat)

If lFatAut
	nOpca := 1
Else
	aSize := MSADVSIZE()
	If lPanelFin //Chamado pelo Painel Financeiro				
		dbSelectArea(cAlias)
		oPanelDados := FinWindow:GetVisPanel()
		oPanelDados:FreeChildren()
		aDim := DLGinPANEL(oPanelDados)
		DEFINE MSDIALOG oDlg OF oPanelDados:oWnd FROM 0,0 To 0,0 PIXEL STYLE nOR( WS_VISIBLE, WS_POPUP )							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Observacao Importante quanto as coordenadas calculadas abaixo: ³ 
		//³ -------------------------------------------------------------- ³ 		
		//³ a funcao DlgWidthPanel() retorna o dobro do valor da area do	 ³
		//³ painel, sendo assim este deve ser dividido por 2 antes da sub- ³
		//³ tracao e redivisao por 2 para a centralizacao. 					 ³		
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nEspLarg := ((DlgWidthPanel(oPanelDados)/2) - 116) /2		 					
		nEspLin  := 0
			
	Else   
	  	nEspLarg := 0 
	  	nEspLin  := 0
		DEFINE MSDIALOG oDlg FROM	15,6 TO 243,345 TITLE OemToAnsi(STR0038) PIXEL // "Cancelamento de Fatura a Pagar"
	Endif
	
	oDlg:lMaximized := .F.
	oPanel := TPanel():New(0,0,'',oDlg,, .T., .T.,, ,20,20)
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT    		
	
	
	@ 39+nEspLin, 11+nEspLarg TO 068+nEspLin, 127+nEspLarg OF oPanel	PIXEL
	@ 72+nEspLin, 11+nEspLarg TO 104+nEspLin, 127+nEspLarg OF oPanel	PIXEL
	@ 07+nEspLin, 11+nEspLarg TO 036+nEspLin, 127+nEspLarg OF oPanel	PIXEL
	
	@ 22+nEspLin, 14+nEspLarg MSGET cFornCan Valid Fa290For(cFornCan)	SIZE 70, 08 OF oPanel PIXEL
	@ 22+nEspLin, 87+nEspLarg MSGET cLojaCan Valid Fa290For(cFornCan,cLojaCan)	SIZE 20, 08 OF oPanel PIXEL
	@ 54+nEspLin, 14+nEspLarg MSGET cPrefCan 								SIZE 21, 08 OF oPanel PIXEL
	@ 54+nEspLin, 40+nEspLarg MSGET cTipoCan		F3 "05";
		Picture "@!" 		 ;
		SIZE 12, 08 OF oPanel PIXEL hasbutton ;
		Valid If(nOpca<>0,!Empty (cTipoCan) .and. FA290Tipo(cTipoCan),.T.)
	@ 54+nEspLin, 75+nEspLarg MSGET cFatCan Valid If(nOpca<>0,!Empty(cFatCan) .and. ;
		FA290CalCn(@nTitulos,@nValor,cAlias,@nFaturas,@l290CalCn,.T.,lSE2Compart,@cAliasQry,cOrigem,@lBxParcFat),.T.);
		SIZE 49, 08 OF oPanel PIXEL
	@ 88+nEspLin, 14+nEspLarg MSGET nTitulos		When .F. SIZE 28, 08 OF oPanel PIXEL
	@ 88+nEspLin, 53+nEspLarg MSGET nValor		Picture "@E 999,999,999.99" When .F. SIZE 71, 08 OF oPanel PIXEL
	@ 12+nEspLin, 14+nEspLarg SAY OemToAnsi(STR0039) SIZE 70, 7 OF oPanel PIXEL //"Fornecedor"
	@ 12+nEspLin, 87+nEspLarg SAY OemToAnsi(STR0040) SIZE 20, 7 OF oPanel PIXEL //"Loja"
	@ 44+nEspLin, 14+nEspLarg SAY OemToAnsi(STR0041) SIZE 21, 7 OF oPanel PIXEL //"Prefixo"
	@ 44+nEspLin, 43+nEspLarg SAY OemToAnsi(STR0054) SIZE 12, 7 OF oPanel PIXEL //"Tipo"
	@ 44+nEspLin, 74+nEspLarg SAY OemToAnsi(STR0042) SIZE 49, 7 OF oPanel PIXEL //"N£mero T¡tulo"
	@ 78+nEspLin, 14+nEspLarg SAY OemToAnsi(STR0043) SIZE 35, 7 OF oPanel PIXEL //"Total Notas"
	@ 78+nEspLin, 53+nEspLarg SAY OemToAnsi(STR0044) SIZE 53, 7 OF oPanel PIXEL //"Valor da Fatura"
	
	
	If lPanelFin  //Chamado pelo Painel Financeiro			
		oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])			
		ACTIVATE MSDIALOG oDlg ON INIT FaMyBar(oDlg,;
		{||nOpca:=1,IF(IF(l290CalCn,.T.,FA290CalCn(@nTitulos,@nValor,cAlias,@nFaturas,@l290CalCn,.T.,lSE2Compart,@cAliasQry,cOrigem,@lBxParcFat)),oDlg:End(),nOpca:=0)},;
		{||oDlg:End()})
		
		FinVisual(cAlias,FinWindow,(cAlias)->(Recno()),.T.)
	
	Else	
		DEFINE SBUTTON FROM 10, 133 TYPE 1 ACTION (nOpca:=1,;
			IF(IF(l290CalCn,.T.,;
			FA290CalCn(@nTitulos,@nValor,cAlias,@nFaturas,@l290CalCn,.T.,lSE2Compart,@cAliasQry,cOrigem,@lBxParcFat)),;
			oDlg:End(),nOpca:=0)) ENABLE OF oDlg
		DEFINE SBUTTON FROM 23, 133 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
		
		ACTIVATE MSDIALOG oDlg CENTERED
	Endif
Endif

If nOpcA == 1
	//Posicionando na fatura... 
	aAreaSe2		:= SE2->(GetArea())
	nAbat			:=	0
	If SE2->(MsSeek(xFilial("SE2")+cPrefCan+cFatCan))
		//Encontrando a fatura.... e guardando o campo PARCELA...
		While !EoF() .And. (SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) == xFilial("SE2")+cPrefCan+cFatCan) 
			If SE2->(E2_TIPO+E2_FORNECE+E2_LOJA) == (cTipoCan+cFornCan+cLojaCan)				
				//Verificando se a Fatura tem algum abatimento...				
				nAbat := SumAbatPag(SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_FORNECE, SE2->E2_MOEDA, "V", SE2->E2_BAIXA, SE2->E2_LOJA)							
				Exit  			
			Endif
			SE2->(dbSkip())
		Enddo
	EndIf
	SE2->(RestArea(aAreaSe2))	
	
	//Verifica se há documentos vinculados a fatura e os apaga na tabela FRD
	If lFinVDoc
		aFatCan := {}
		dbSelectArea("SE2")
		dbSetOrder(1)		//E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		If MsSeek(xFilial("SE2")+cPrefCan+cFatCan)
			If SE2->E2_TEMDOCS == "1"
				lDocFat := .T.
				While !EoF() .And. (SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) == cFilAnt+cPrefCan+cFatCan) .And. (SE2->(E2_TIPO+E2_FORNECE+E2_LOJA) == cTipoCan+cFornCan+cLojaCan)
					AADD(aFatCan,{SE2->E2_FILIAL,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA})
					SE2->(dbSkip())
				End
			EndIf
		EndIf
	EndIf

	If lFA290C
		ExecBlock("FA290C",.f.,.f.)
	Endif
	If lValidCan
		lRet:=ExecBlock("FA290OKC",.F.,.F.)
		If ValType(lRet) # "L"
			lRet:=.T.
		EndIf
	EndIf
	If lRet 
		dbSelectArea("SE2")
		If nAbat > 0
			MsgAlert(STR0073)	//'Esta fatura possui um abatimento. Favor exclui-lo antes de cancelar a fatura.'		
		Endif		
					
		If FA290CalCn(@nTitulos,@nValor,cAlias,@nFaturas,@l290CalCn,.T.,lSE2Compart,@cAliasQry,cOrigem,@lBxParcFat) .And. nAbat == 0
			(cAliasQry)->(dbGoTop())
			nValTotal := 0
			Begin Transaction
				dbSelectArea((cAliasQry))
				While (cAliasQry)->(!Eof()) .And. Eval(bWhileA)
					
					dbSelectArea("SE2")
					If __lQuery
						SE2->(dbGoto((cAliasQry)->RECNO))
					Else
						SE2->(dbSkip())
						nRecSe2 := SE2->(RecNo())
						SE2->(dbSkip(-1))
					Endif
					
					//Gestao
					cFilOrig := SE2->E2_FILORIG
	
					If (SE2->E2_FATURA == cFatCan .And. SE2->E2_TIPOFAT == cTipoCan .And.;
							SE2->E2_FORNECE == cFornCan .And. SE2->E2_LOJA == cLojaCan  .or.;
							SE2->E2_FATFOR == cFornCan .And. SE2->E2_FATLOJ == cLojaCan)
						
						cChaveSE2 := SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+IIf(mv_par01==1,cFornCan+cLojaCan,E2_FORNECE+E2_LOJA))
						

						dbSelectArea("SE5")
						dbSetOrder(7)
						If dbSeek(xFilial("SE5")+cChaveSE2)
							If SE5->E5_MOTBX== "FAT" .and. SE5->E5_RECPAG == "P"
								// Verifica movimentacao de AVP
								FAVPValTit( "SE2", SE5->( RecNo() ) )

								dBaixa		:= SE5->E5_DATA
								
								// Contabiliza o cancelamento da baixa do titulo, 
								// somente se o título foi contabilizado anteriormente.
								If lContab531 .And. SE5->E5_LA == "S "
									If nHdlPrv <= 0
										nHdlPrv:=HeadProva(cLote,"FINA290",Substr(cUsuario,7,6),@cArquivo)
									Endif
									nTotal+=DetProva(nHdlPrv,"531","FINA290",cLote)
								Endif
							
								If AllTrim( SE5->E5_TABORI ) == "FK2"
									oModelBxP := FWLoadModel("FINM020") //Recarrega o Model de baixa para pegar o campo do relacionamento (SE5->E5_IDORIG)
									oModelBxP:SetOperation( 4 ) //Alteração
									oModelBxP:Activate()
									oModelBxP:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
									oModelBxP:SetValue( "MASTER", "HISTMOV", OemToAnsi( STR0038)) //"Cancelamento de Cheque" 
									//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK2
									//E5_OPERACAO 2 = Grava E5 com E5_TIPODOC = 'ES' e gera estorno na FK2
									//E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK2
									oModelBxP:SetValue( "MASTER", "E5_OPERACAO", 3 ) //E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK2
									
									//Posiciona a FKA com base no IDORIG da SE5 posicionada
	             					oFKA := oModelBxP:GetModel( "FKADETAIL" )
									oFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
									
									If oModelBxP:VldData()
							       	oModelBxP:CommitData()
									Else
										lRet := .F.
									    cLog := cValToChar(oModelBxP:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
									    cLog += cValToChar(oModelBxP:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
									    cLog += cValToChar(oModelBxP:GetErrorMessage()[MODEL_MSGERR_MESSAGE])        	
							    		
							    		Help( ,,"M020VALID",,cLog, 1, 0 )
									Endif
									
									If Valtype(oModelBxP) = "O"
										oModelBxP:DeActivate()
										oModelBxP:Destroy()
										oModelBxP:= nil
									EndIf
									
								EndIf									
	
							Endif
							While !Eof() .and. SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == cChaveSE2
								If SE5->E5_MOTBX== "FAT" .and. SE5->E5_RECPAG == "P"
									If lBxParcFat .And. Empty(SE2->E2_VALLIQ)
										nValTit := SE5->E5_VALOR
									EndIf
									
									RecLock("SE5")
									dbDelete()
									MsUnlock()
								Endif
								SE5-> (dbSkip())
							Enddo	
						Endif
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se for um titulo que gerou a fatura, desfaz o processo		³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						// Volto o saldo da natureza
						AtuSldNat(SE2->E2_NATUREZ, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALLIQ, xMoeda(SE2->E2_VALLIQ, SE2->E2_MOEDA, 1),If(SE2->E2_TIPO$MVABATIM,"-","+"),,FunName(),"SE2",SE2->(Recno()),nOpcE)
						
						If lAbatiment .And. !SE2->E2_TIPO $ MV_CPNEG +"/"+ MVABATIM
							nTotAbat := SumAbatPag(SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_FORNECE, SE2->E2_MOEDA, "V", SE2->E2_BAIXA, SE2->E2_LOJA) 	
						Else
							nTotAbat := 0	
						EndIf						
						
						dbSelectArea("SE2")
						RecLock("SE2")
						SE2->E2_SALDO	+= (If(lBxParcFat .And. nValTit > 0, nValTit, E2_VALLIQ)+nTotAbat) - E2_JUROS + E2_DESCONT
						SE2->E2_MOVIMEN	:= dDataBase
						SE2->E2_FATURA	:= " "
						SE2->E2_FATPREF	:= " "
						SE2->E2_TIPOFAT	:= " "
						SE2->E2_FATFOR	:= " "
						SE2->E2_FATLOJ	:= " "
						SE2->E2_DTFATUR	:= CtoD("  /  /  ")
						SE2->E2_JUROS	:= 0
						SE2->E2_DESCONT	:= 0
						SE2->E2_VALLIQ	:= 0
						SE2->E2_CORREC 	:= 0                    

						If SE2->E2_SALDO == SE2->E2_VALOR
							SE2->E2_BAIXA	:= CtoD("  /  /  ")
							SE2->E2_SDDECRE := SE2->E2_DECRESC
							SE2->E2_SDACRES := SE2->E2_ACRESC
						Else 
							SE2->E2_SDACRES := IIF(SE2->E2_SDACRES<>0, Round(NoRound(xMoeda(SE2->E2_ACRESC,1,SE2->E2_MOEDA,dBaixa,3),3),2), SE2->E2_SDACRES)
							SE2->E2_SDDECRE := IIF(SE2->E2_SDDECRE<>0, Round(NoRound(xMoeda(SE2->E2_DECRESC,1,SE2->E2_MOEDA,dBaixa,3),3),2), SE2->E2_SDDECRE)
						Endif

						SE2->E2_FLAGFAT	:= Space(Len(SE2->E2_FLAGFAT))

						MsUnlock()
						
						//adiciona no array os titulos pai
						If lExistFJU
							aAdd(aTitPai,{SE2->E2_FILIAL,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->(Recno())})
						EndIf

						aArea := GetArea()
						DbSelectArea("SA2")
						SA2->(MsSeek(xFilial("SA2",cFilOrig)+SE2->E2_FORNECE+SE2->E2_LOJA))
						SA2->(RecLock("SA2"))
						nMoedaC 	 := Int(Val(GetMv("MV_MCUSTO")))

						If !(SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVABATIM)
							SA2->A2_SALDUP += Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
							SA2->A2_SALDUPM+= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoedaC,SE2->E2_EMISSAO,3),3),2)
						Else
							SA2->A2_SALDUP -= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
							SA2->A2_SALDUPM-= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,3),3),2)
						EndIf
						RestArea(aArea)
						
					Else
						nReg := SE2->(RecNo())
						If lPadrao
							If nHdlPrv <= 0
								nHdlPrv:=HeadProva(cLote,"FINA290",Substr(cUsuario,7,6),@cArquivo)
							Endif
							nTotal+=DetProva(nHdlPrv,cPadrao,"FINA290",cLote)
						Endif
						dbSelectArea("SE2")
						nReg:=IIf(RecNo() != nReg, dbGoTo(nReg), nReg)
						nValTotal += SE2->E2_VLCRUZ
						//Ponto de entrada para tratamento especifico de dados do titulo a ser deletado
						IF lF290CN2
							ExecBlock("F290CN2",.F.,.F.)
						Endif

						aArea := GetArea()
						DbSelectArea("SA2")
						If SA2->(MsSeek(xFilial("SA2",cFilOrig)+SE2->E2_FORNECE+SE2->E2_LOJA))
							SA2->(RecLock("SA2"))
							nMoedaC 	 := Int(Val(GetMv("MV_MCUSTO")))

							If !(SE2->E2_TIPO $ MVPAGANT+"/"+MV_CPNEG+"/"+MVABATIM)
								SA2->A2_SALDUP -= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
								SA2->A2_SALDUPM-= Round(NoRound(xMoeda(SE2->E2_VALOR,SE2->E2_MOEDA,nMoedaC,SE2->E2_EMISSAO,3),3),2)
							Else
								SA2->A2_SALDUP += Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
								SA2->A2_SALDUPM+= Round(NoRound(xMoeda(SE2->E2_SALDO,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,3),3),2)
							EndIf
						Endif
						RestArea(aArea)

						// Volto o saldo da natureza
						AtuSldNat(SE2->E2_NATUREZ, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALOR, SE2->E2_VLCRUZ,If(SE2->E2_TIPO$MVABATIM,"+","-"),,FunName(),"SE2",SE2->(Recno()),nOpcE)
						FINDELFKs(xFilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA, "SE2")
						
						If lExistFJU
							For ni := 1 to Len(aTitPai)
								FinGrvEx("P",aTitPai[nI][1], aTitPai[nI][2],aTitPai[nI][3],aTitPai[nI][4],aTitPai[nI][5],aTitPai[nI][6],aTitPai[nI][7],aTitPai[nI][8])
							Next ni
						Endif
						
						RecLock("SE2",.F.,.T.)
						dbDelete()
						MsUnlock()
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ PONTO DE ENTRADA F290CAN                                      ³
					//³ Este PE serve para grava‡äes complementares ap¢s cancelamento ³
					//³ do titulo na fatura.                                          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF lF290CAN
						ExecBlock("F290CAN",.F.,.F.)
					Endif

					//Gestao
					dbSelectArea(cAliasQry)
					
					If __lQuery
						dbSkip()
	     			Else
						dbGoto(nRecSe2)
					Endif
					
					// Procura por títulos de DARF emitidos para cancela-los também caso existam
					If !Empty(SE2->E2_IDDARF)
						DbSelectArea("FI9")
						DbSetOrder(1)
						If DbSeek( xFilial("FI9",SE2->E2_FILORIG) + SE2->E2_IDDARF + "B" )
							RecLock("FI9")
							FI9->FI9_STATUS := "A"
							MsUnlock()
						Endif
						DbSelectArea("SE2")
					Endif

					// Cancelamento do rastreamento(FI7/FI8)
					If lRastro
						FINRSTDEL("SE2",cChaveSe2)
					Endif					
					
					nValTit := 0
				Enddo 				
			End Transaction
			
			//Apaga o registro da fatura na tabela FRD
			IF lDocFat .And. lFinVDoc
				CN062ApagDocs(aFatCan)
			EndIf
				
			If nTotal > 0
				dbSelectArea("SE2")
				nRecSe2 := Recno()
				SE2->(DBGoBottom())
				SE2->(dbSkip())
				VALOR := nValTotal
				nTotal+=DetProva(nHdlPrv,cPadrao,"FINA290",cLote)
				RodaProva(nHdlPrv,nTotal)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para Lancamento Contabil						³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lDigita:=IIF(mv_par02==1,.T.,.F.)
				cA100Incl(cArquivo,nHdlPrv,3,cLote,lDigita,.F.)
				VALOR := 0        
				dbSelectArea("SE2")
				SE2->(DBGoTo(nRecSe2))			
			Endif
		EndIf
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recupera a Integridade dos dados							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
Set Filter to
RetIndex(cAlias)
If	!Empty(cIndex)
	fErase(cIndex+OrdBagExt())
	cIndex := ""
Endif
lAbatiment := .F.
dbSetOrder(1)
dbSeek(xFilial(cAlias),.T.)


Return(nOpca == 1)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290CAlCn  ³ Autor ³ Cesar C S Prado		 ³ Data ³ 27/04/94  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o indice temporario para o cancelamento da fatura		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290CalCn()													³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 													³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA290CalCn(nTitulos,nValor,cAlias,nFaturas,l290CalCn,lHelpCan,lSE2Compart,cAliasQry,cOrigem,lBxParcFat)

Local lBanco := .F.
Local lRet	 := .T.
Local nValFat := 0

DEFAULT lHelpCan  	:= .T.
DEFAULT l290CalCn 	:= .F.
DEFAULT lSE2Compart := .F.
DEFAULT cAliasQry 	:= "SE2"
DEFAULT cOrigem		:= "FINA290"

//Gestao
If __lQuery == NIL
	__lQuery 		:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif

If Empty(cFatCan)
	Help(" ",1,"INDVAZIO")
	lRet := .F.
Endif

If lRet

	If __lQuery

		cAliasQry 	:= "SE2CAN"
	
		If Select(cAliasQry) > 0 
			dbSelectArea(cAliasQry)
			dbCloseArea()
			dbSelectArea(cAlias)
		Endif
	
		//Gestao
		cQuery := FA290FCAN(lSE2Compart,cOrigem)
		cQuery := ChangeQuery(cQuery)
	 	dBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"SE2CAN",.F.,.T.)
		dbSelectArea(cAliasQry)
		
	Else

		dbSelectArea( cAlias )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria indice condicional												  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIndex := CriaTrab(nil,.f.)
		cChave := IndexKey()
		IndRegua(cAlias,cIndex,cChave,,FA290FCAN(),OemToAnsi(STR0019))  //"Selecionando Registros..."
		
		nIndex := RetIndex(cAlias)
		dbSelectArea(cAlias)
		dbSetIndex(cIndex+OrdBagExt())
		dbSetOrder(nIndex+1)
		dbGoTop()
	Endif

	If BOF() .and. EOF()
		If lHelpCan
			Help(" ",1,"INDVAZIO")
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura os indices do SE2 e deleta o arquivo de trabalho				³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If __lQuery
			dbSelectArea(cAliasQry)
			dbCloseArea()
		Else
			dbSelectArea("SE2")
			Set Filter to
			dbSetOrder(1)
			RetIndex("SE2")
			Set Filter to
			dbGoTop()
			FErase(cIndex+OrdBagExt())

		Endif
		dbSelectArea("SE2")
		dbSetOrder(1)
		lRet := .F.
	Endif
	
	If lRet

		dbSelectArea(cAliasQry)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso tenha ocorrido a baixa de alguma parcela da fatura, nao sera pos- ³
		//³ sivel a operacao de cancelamento.													³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nValor	:= 0
		lCancelar:= .T.
		lBanco := .F.
		While !(cAliasQry)->(Eof())
			
			If __lQuery
				SE2->(dbGoto((cAliasQry)->RECNO))
			Endif
			
			If (SE2->E2_NUM == cFatCan .And. Day(SE2->E2_BAIXA) > 0 .And.;                   
				cPrefCan ==  SE2->E2_PREFIXO .and. SE2->E2_FATURA = "NOTFAT" .and. SE2->E2_TIPO == cTipoCan )
				lCancelar:=.F.
			ElseIf (SE2->E2_NUM == cFatCan .And. Day(SE2->E2_BAIXA) > 0 .And.;                   
				cPrefCan ==  SE2->E2_PREFIXO .and. SE2->E2_FATURA = "NOTFAT" .and. SE2->E2_TIPO == cTipoCan  .And.;
				SE2->E2_FATFOR == cFornCan .And. SE2->E2_FATLOJ == cLojaCan )	
				lCancelar:=.F.
			ElseIf !Empty(SE2->E2_NUMBOR)
				lBanco := .T.
			Else
				If SE2->E2_TIPO $ MV_CPNEG +"/"+ MVABATIM
					lAbatiment := .T.
				Else
					nValor += IIF(SE2->E2_SALDO == 0 , SE2->E2_VALLIQ, 0)
				
					//Faturas compostas por tít que sofreram baixas parcias e as bxs foram cancel antes do cancel da fatura
					If AllTrim(SE2->E2_FATURA) == "NOTFAT" .And. SE2->E2_SALDO > 0 .And. SE2->E2_VALLIQ == 0 	
						nValFat += SE2->E2_SALDO 
						lBxParcFat := .T.
					EndIf
				Endif
				If !(SE2->E2_TIPO $ MVABATIM)
					nTitulos+= IIF(!Empty(SE2->E2_TIPOFAT), 1, 0)
				Endif
			Endif

			(cAliasQry)->(dbSkip())

		Enddo

		If nValFat > 0 .And. nValFat <> nValor   
			nValor := nValFat	
		EndIf		
		
		If !lCancelar .or. lBanco
			If __lQuery
				dbSelectArea(cAliasQry)
				dbCloseArea()
			Else
				dbSelectArea("SE2")
				RetIndex(cAlias)
				fErase(cIndex+OrdBagExt())
				cIndex := ""
			Endif

			dbSelectArea("SE2")
			dbSetOrder(1)

			If lHelpCan
				If !lCancelar
					Help(" ",1,"FATPJABX") // Nao aceita se ja houve baixa em fatura
				ElseIf lBanco
					Help(" ",1,"TITBCO",,STR0063,1,0) //"Esta fatura possui parcela transferida para banco. Retorne os titulos para carteira antes de cancelar a fatura"
				Endif
			Endif

			lRet := .F.

		Endif
	Endif
Endif	

l290CalCn := lRet

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FA290FCAN  ³ Autor ³ Cesar C S Prado		 ³ Data ³ 03/05/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecao para a criacao do indice condicional 					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA290FCAN(lSE2Compart,cOrigem)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devera selecionar todos os registros que atendam a seguinte condicao : 	³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ 1. Mesmo fornecedor e loja																³
//³ 2. Prefixo e Numero do Titulo iguais aos selecionados							³
//³ 3. Ou titulos que tenham originado a fatura selecionada 						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cFiltro := ""
Local cEmpFil := FwCompany()
Local nTamEmp := Len(cEmpFil)
Local cFilIni := Padr(cEmpFil,FWGETTAMFILIAL)
Local cFilFin := cEmpFil+Replicate('z',(FWGETTAMFILIAL - nTamEmp))

//Gestao
If __lQuery == NIL
	__lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif

DEFAULT lSE2Compart := .F.
DEFAULT cOrigem		:= "FINA280"

//Gestao
If __lQuery
	cFiltro := "SELECT "
	cFiltro += "R_E_C_N_O_ RECNO "
	cFiltro += " FROM "+	RetSqlName("SE2") + " SE2 "
	cFiltro += " WHERE "
	
	//Se SE2 compartilhado OU
	//Se fatura antiga (anterior ao botao seleciona filiais)
	If lSE2Compart .or. cOrigem == "FINA290"
		cFiltro += " E2_FILIAL = '" + xFilial("SE2") +"' AND "
	Else
		cFiltro += " E2_FILIAL BETWEEN '" + cFilIni +"' AND '" + cFilFin +"' AND "
	Endif
	
	cFiltro += " E2_FATURA   <> '" + Space(Len(SE2->E2_FATURA))  +"' AND "
	cFiltro += " ((E2_NUM     = '" + Pad(cFatCan,Len(E2_NUM))    +"' AND "
	cFiltro += "   E2_PREFIXO = '" + cPrefCan                    +"' AND "
	cFiltro += "   E2_FATURA  = '" + Pad("NOTFAT",Len(E2_FATURA))+"' AND "
	cFiltro += "   E2_TIPO    = '" + cTipoCan                    +"' AND "
	cFiltro += "   E2_FORNECE = '"	+cFornCan                    +"' AND "
	cFiltro += "   E2_LOJA    = '" 	+cLojaCan                    +"' AND "
	cFiltro += "   E2_ORIGEM  = '" + cOrigem                     +"') OR "
	cFiltro += "  (E2_FATURA  = '" + Pad(cFatCan,Len(E2_FATURA)) +"' AND "
	cFiltro += "   E2_FATPREF = '" + cPrefCan                    +"' AND "
	cFiltro += " E2_FATFOR = '" + cFornCan 					 + "' AND "
	cFiltro += " E2_FATLOJ = '" + cLojaCan					 + "' AND "	
	cFiltro += "   E2_TIPOFAT = '" + cTipoCan                    +"')) AND "	
	cFiltro += " D_E_L_E_T_ = ' '"	
	cFiltro += " Order By R_E_C_N_O_"
Else
	cFiltro := 'E2_FILIAL=="'  +cFilial + '".And.'
	cFiltro += '!Empty(E2_FATURA).And.'
	//Titulo de Fatura
	cFiltro += '((E2_NUM=="'   +Pad(cFatCan,Len(E2_NUM)) + '".And.'
	cFiltro += 'E2_PREFIXO=="' +cPrefCan+ '".And.'
	cFiltro += 'E2_FORNECE=="'	+cFornCan+ '".And.'
	cFiltro += 'E2_LOJA=="' 	+cLojaCan+ '".And.'
	cFiltro += 'E2_FATURA=="'+Pad("NOTFAT",Len(E2_FATURA))+'".And.'
	cFiltro += 'E2_TIPO=="'+cTipoCan+'").oR.'
	//Titulo gerador da fatura
	cFiltro += '(E2_FATURA=="' +Pad(cFatCan,Len(E2_FATURA)) + '".And.'
	cFiltro += 'E2_FATPREF=="' +cPrefCan+ '".And.'
	cFiltro += 'E2_FATFOR=="' +cFornCan+ '".And.'
	cFiltro += 'E2_FATLOJ=="' +cLojaCan+ '".And.'	
	cFiltro += 'E2_TIPOFAT=="'+cTipoCan+'" ))'
Endif
	
Return cFiltro


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FA290Ok	³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 07/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe mensagem de OK para dados digitados da fatura		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA290OK()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fa290Ok()
Local lRet := .T.
lFocus := .F.

If !lFocus .and. Empty(cTipo)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorno .T. para que possa focar o campo do numero da³
	//³ fatura para altera‡Æo e posterior valida‡Æo. A valida³
	//³ ‡Æo neste caso ‚ feita somente no Fornecedor e ao con³
	//³ firmar a opera‡Æo da fatura.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"TIPOFAT")
	oTipo:SetFocus()
	lFocus := .T.
Endif

If !lFocus .and. Empty(cNat)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorno .T. para que possa focar o campo de natureza ³
	//³ para altera‡Æo e posterior valida‡Æo. A validacao    ³
	//³ neste caso ‚ feita somente no Fornecedor e ao con    ³
	//³ firmar a opera‡Æo da fatura.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"A290NAT")
	oNat:SetFocus()
	lFocus := .T.
Endif


If	!lFocus .and. !Fa290Nat()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorno .T. para que possa focar o campo de natureza ³
	//³ para altera‡Æo e posterior valida‡Æo. A validacao    ³
	//³ neste caso ‚ feita somente no Fornecedor e ao con    ³
	//³ firmar a opera‡Æo da fatura.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oNat:SetFocus()
	lFocus := .T.
	lRet := .F.
Endif

If lFA290OK
	lRet := Execblock("FA290OK",.F.,.F.)
Endif
	
Return If( lRet, (MsgYesNo(OemToAnsi(STR0045),OemToAnsi(STR0046))), .F.) //"Confirma Dados?"###"Aten‡„o"


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa290Marca³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 21/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Trata o valor	para marcar e desmarcar item					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290Marca(ExpN1,ExpD1,ExpD2) 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function fa290Marca(cAlias,cMarca,nLimite,lPccBaixa,lBaseSE2,aChaveLbn,aFatPag)
 
LOCAL nRec
Local cAliasAnt := Alias()
Local lMarkTit  := .t.
Local nPosChave:= 0
Local cChaveLbn
Local nAbatim := 0
Local aChaveTit := {}
Local nJuros	 := 0

Default aFatPag   := {}
dbSelectArea(cAlias)
nRec := Recno()
While !Eof()
	cChaveLbn := "FAT" + (cAlias)->(xFilial("SE2")+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ PONTO DE ENTRADA F290TIT                                       ³
	//³ Verifica se titulo pode ser marcado para compor a Fatura,      ³
	//³ caso tenha sido alterada a marca‡Æo do titulo, ExecBlock       ³
	//³ dever  retornar .F., para nÆo haver altera‡Æo dos acumuladores ³
	//³ de valores e numero de titulos.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aFatPag) > 0
		lMarkTit := .T.
	EndIf
	If lF290Tit
		lMarkTit := ExecBlock("F290TIT",.F.,.F.,{.T.})
	Endif
	If LockByName(cChaveLbn,.T.,.F.)
		If  SE2->(MsRLock()) .And. RecLock(cAlias) // Se conseguir travar o registro          
			If lMarkTit .And. Len(aFatPag) > 0 
				nPosFat := Ascan(aFatPag[13],{ | e | e[1]+e[2]+e[3]+e[4]+ if(len(e)>=6,e[6]+e[7],"")== (cAlias)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+ if(len(e)>=6,E2_FORNECE+E2_LOJA,""))})
				If nPosFat > 0
					aFatPag[13,nPosFat,5] := .T.
				Else
					lMarkTit := .F.
				EndIf
			EndIf
			If lMarkTit
				If	(nValor <= nLimite .Or. Empty(nLimite)) .and. (cAlias)->(MsRLock()) // Se conseguir travar o registro
					(cAlias)->E2_OK := cMarca
					If Ascan(aChaveLbn, cChaveLbn) == 0
						Aadd(aChaveLbn,cChaveLbn)
					Endif
					If E2_TIPO $ MV_CPNEG+"/"+MVABATIM
						nValor	-= E2_SALDO+E2_SDACRES-E2_SDDECRE
						nValCruz -= E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2)
						nQtdTit++
					Else
						nAbatim	:= SumAbatPag(E2_PREFIXO,E2_NUM,E2_PARCELA,E2_FORNECE,E2_MOEDA,"S",,E2_LOJA)

						//Tratamento para os títulos que possuem a mesma chave, com exceção do tipo, o sistema considera o mesmo abatimento para ambos
						If nAbatim > 0
							If aScan( aChaveTit , E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_FORNECE+E2_LOJA ) > 0
								nAbatim := 0
							Else
								aAdd( aChaveTit , E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_FORNECE+E2_LOJA )
								ABATSOMADO := nAbatim 
							EndIf
						EndIf

						nTitAbats += nAbatim
						nValor   += (E2_SALDO+E2_SDACRES-E2_SDDECRE) - nAbatim
						nValCruz += E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2) - nAbatim
						nQtdTit++
					EndIf
				Endif
			Endif

		Else
			UnlockByName(cChaveLbn, .T., .F.)
			nPosChave:= Ascan(aChaveLbn, cChaveLbn)
			If nPosChave >0
				aDel(aChaveLbn,nPosChave)
				aSize(aChaveLbn,Len(aChaveLbn)-1)
			Endif
		EndIf
	EndIf
	dbSkip()
	If __lQuery
		SE2->(dbGoto((cAlias)->Recno))
	Endif
EndDo
dbGoto(nRec)

If __lQuery
	SE2->(dbGoto((cAlias)->Recno))
Endif

dbSelectArea(cAliasAnt)
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FA290Exibe³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 07/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe Totais de titulos selecionados							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA290Exibe()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290Exibe(cMarca,oValor,oQtdTit,lPccBaixa,lBaseSE2,oTitAbats)

Local lMarkTit := .t.
Local nAbatim := 0
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PONTO DE ENTRADA F290TIT                                       ³
//³ Verifica se titulo pode ser marcado para compor a Fatura,      ³
//³ caso tenha sido alterada a marca‡Æo do titulo, ExecBlock       ³
//³ dever  retornar .F., para nÆo haver altera‡Æo dos acumuladores ³
//³ de valores e numero de titulos.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lF290TIT
	lMarkTit := ExecBlock("F290TIT",.F.,.F.,{.F.})
Endif

If lMarkTit
	If SE2->E2_OK == cMarca
		If E2_TIPO $ MV_CPNEG
			nValor   -= E2_SALDO+E2_SDACRES-E2_SDDECRE
			nValCruz -= E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2)
			nQtdTit++
		Else
			nAbatim := F290VerAbt( cMarca , .T. )
			nValor   += (E2_SALDO+E2_SDACRES-E2_SDDECRE) - nAbatim
			nValCruz += E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2) - nAbatim
			nTitAbats += nAbatim
			nQtdTit++
		Endif
	Else
		If E2_TIPO $ MV_CPNEG
			nValor	+= E2_SALDO+E2_SDACRES-E2_SDDECRE
			nValCruz += E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2)
			nQtdTit--
		Else
			nAbatim := F290VerAbt( cMarca , .F. )
			nValor   -= (E2_SALDO+E2_SDACRES-E2_SDDECRE) - nAbatim
			nValCruz -= E2_VLCRUZ+Round(NoRound(xMoeda(E2_SDACRES-E2_SDDECRE,E2_MOEDA,1,E2_EMISSAO,3),3),2) - nAbatim
			nTitAbats -= nAbatim
			nQtdTit--
		Endif
	Endif
Endif

nQtdTit:= Iif(nQtdTit<0,0,nQtdTit)
oValor:Refresh()
oQtdTit:Refresh()
oTitAbats:Refresh()
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa290Soma ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o valor da fatura ‚ o mesmo dos tit. marcados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290Soma() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290Soma()

IF Str(nValorF,16,2) != Str(nValor,16,2) .and. nValorF != 0
	Help(" ",1,"VALFAT")
	Return .F.
Endif
Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa290Val	³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pede que se digite o valor correto da fatura 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290Val(ExpO1)														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290Val(oValorFat)

Local oDlg
Local nOpca := 0

DEFINE MSDIALOG oDlg FROM 10, 5 TO 17, 33 TITLE OemToAnsi(STR0049) //"Informe valor correto da Fatura"
@	 .3,1 TO 2.3,11.9 OF oDlg
@	1.0,2 	Say OemToAnsi(STR0050) //"Valor : "
@	1.0,4.5	MSGET nValorF Picture "@E 999,999,999.99"

DEFINE SBUTTON FROM 034,042	TYPE 1 ACTION (nOpca := 1,If(!Empty(nValorF),oDlg:End(),nOpca:=0)) ENABLE OF oDlg
DEFINE SBUTTON FROM 034,069.1 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg
oValorFat:Refresh()

Return .F.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290PedCd³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pede que se digite a condicao de pagamento					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290PedCd(ExpO1) 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290PedCd()

Local oDlg
Local nOpca := 0
Local cCond := Space(3)

DEFINE MSDIALOG oDlg FROM 10, 5 TO 17, 33 TITLE OemToAnsi(STR0051) //"Informe Condi‡„o de Pagamento"
@	1.0,2 	Say OemToAnsi(STR0052) //"Condi‡„o: "
@	1.0,5.5	MSGET cCond F3 "SE4" Picture "!!!"  Valid ExistCpo("SE4",cCond) .and. Fa290Cond(cCond) HASBUTTON
@	0.3,1 TO 2.3,11.9 OF oDlg


DEFINE SBUTTON FROM 034,069.1	TYPE 1 ;
	ACTION (nOpca := 1,If(	!Empty(cCond) .and. ;
	ExistCpo("SE4",cCond) .and. ;
	Fa290Cond(cCond),oDlg:End(),nOpca:=0)) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

Return If(nOpca=0,"   ",cCond)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290LinOk³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Confere se a linha digitada esta OK 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290LinOk()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FuncTion Fa290LinOk()

Local lRet := .T.
Local nX, lDuplicado := .F.
Local aArea 	:= GetArea()
Local aAreaSe2 := SE2->(GetArea())
Local nCol	   := Len(aCols[1])

// Se a linha nao estiver deletada e o prefixo foi alterado
IF !(aCols[n,nCol]) .And. aCols[n][1] != cPrefix
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite alterar PREFIXO !                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"IGUALPREF")
	lRet := .F.
Endif
// Se a linha nao estiver deletada e o TIPO foi alterado
IF !(aCols[n,nCol]) .and. aCols[n][4] != cTipo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite alterar PREFIXO !                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"IGUALTIPO",,STR0058,1,0)  //"Nao e permitida alteracao do tipo do titulo."+CHR(13)+"Deve-se manter o tipo definido no inicio da rotina")
	lRet := .F.
Endif
// Se a linha nao estiver deletada e o NUMERO foi alterado
IF !(aCols[n,nCol]) .and. aCols[n][2] != cFatura
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite alterar NUMERO !                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"IGUALNUM",,STR0059+CHR(13)+STR0060	,1,0)	 //"Nao e permitida alteracao do numero do titulo."###"Deve-se manter o numero definido no inicio da rotina"
	lRet := .F.
Endif
// Verificar o vencimento da parcela
IF (aCols[n,5]) < dDataBase
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O vencimento deve ser maior que a database           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"NOVENCREA") 
	lRet := .F.
Endif 
// Pesquisa por titulos ja cadastrados
For nX := 1 To Len(aCols)
	// Se encontrou um titulo igual ao ja cadastrado, avisa e nao permite continuar
	If !aCols[nX][Len(aCols[nX])] .And. aCols[nX][1]+aCols[nX][2]+aCols[nX][3]+aCols[nX][4] == ;
		aCols[n][1]+aCols[n][2]+aCols[n][3]+aCols[n][4] .And. nX != n
		lDuplicado := .T.
		Exit
	Endif	
Next
// Se encontrou um titulo igual ao ja cadastrado, avisa e nao permite continuar
If !(aCols[n,nCol]) .And. lDuplicado
	lRet := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite duplicar o numero !                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"A290EXIST")
Elseif !(aCols[n,nCol]) .And. !lDuplicado
	DbSelectArea("SE2")
	DbSetOrder(1)
	If Msseek(xFilial("SE2")+aCols[n][1]+aCols[n][2]+aCols[n][3]+aCols[n][4]+;
				 If(mv_par01 == 1,cForn,cFornP)+If(mv_par01 == 1,cLoja,cLojaP))
		lRet := .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao permite duplicar o numero !                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"A290EXIST")
	Endif
Endif
// Se passou por todas as validacoes, valida o valor
If lRet .And. !(aCols[n,nCol]) 
	lRet := NaoVazio(aCols[n][6])
Endif	

SE2->(RestArea(aAreaSe2))
RestArea(aArea)

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290TudOK³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se aCols esta preenchida corretamente				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290TudOk(ExpO1) 													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290TudOk()

Local nX, nValTot := 0
LOCAL lRet := .T.
Local aArea 	:= GetArea()
Local aAreaSe2 := SE2->(GetArea())
Local nCol	   := Len(aCols[1])

For nx:=1 To Len(aCols)
	If !aCols[nx,nCol]
		nValTot += aCols[nx][6]
		// Verifica se o titulo esta cadastrado
		DbSelectArea("SE2")
		DbSetOrder(1)
		If Msseek(xFilial("SE2")+aCols[nX][1]+aCols[nX][2]+aCols[nX][3]+aCols[nX][4]+;
					 If(mv_par01 == 1,cForn,cFornP)+If(mv_par01 == 1,cLoja,cLojaP))
			lRet := .F.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao permite duplicar o numero !                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Help(" ",1,"A290EXIST")
			Exit
		Endif
	Endif
Next nx

IF Str(nValor,16,2) != Str(nValTot,16,2)
	Help(" ",1,"VALFAT1",,STR0061 + Transform(nValor,"@E 99,999,999,999.99")+chr(13)+; //"Valor das notas "
								  STR0062 + Transform(nValTot,"@E 99,999,999,999.99"),4,0) //"Valor da fatura  "
	lRet := .F.
End

If lFa290TOk .and. lRet
	If !(Execblock("FA290TOK",.F.,.F.))
		lRet := .F.
	Endif
Endif

oValTot:Refresh()
SE2->(RestArea(aAreaSe2))
RestArea(aArea)

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290AtuVl³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/11/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza valor da fatura na tela 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa290AtuVl()															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FuncTion Fa290AtuVl(lVldCampo)
Local nx
DEFAULT lVldCampo := .T.
nValTot := 0
For nx:=1 To Len(aCols)
	If !aCols[nx,Len(aCols[1])]
		If nx == n .and. lVldCampo // Se estiver somando a posicao que alterei
			nValtot+= &(ReadVar())
		Else
			nValTot += aCols[nx][6]
		Endif
	Endif
Next nx

oValTot:Refresh()
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FA290Invert³ Autor ³ Wagner Xavier			 ³ Data ³ 12/05/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca / Desmarca	todos os titulos									 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Fina290																		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa290Inverte(cAliasSE2,cMarca,oValor,oQtdTit,lTodos,oMark,lPccBaixa,lBaseSE2,aChaveLbn,cChaveLbn,lAbat,cMarkTit,oTitAbats)

Local nReg 		:= (cAliasSE2)->(Recno())
Local lMarkTit	:= .t.
Local nAbatim	:= 0
Local cTitAnt	:= ""
Local nOrderSe2 := (cAliasSE2)->(IndexOrd()) 
Local cFilAtu	:= cFilAnt
Local cFilOrig	:= cFilAnt

DEFAULT lTodos  	:= .T.
DEFAULT lAbat		:= .F.
DEFAULT cMarkTit	:= ""

If !lAbat .And. (cAliasSE2)->E2_TIPO $ MVABATIM+"/"+"/"+MVINABT+"/"+MVIRABT+"/"+MVISABT
	Msginfo(STR0074)	//"Este é um título de abatimento, não pode ser marcado/desmarcado, posicione sobre o titulo principal para esta operação"
	Return
Endif   

//Gestao
If __lQuery == NIL
	__lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Endif

dbSelectArea(cAliasSe2)
If __lQuery
	If lTodos
		DbGoTop()
		bWhile := {||.T.}
	Endif	
	nReg := (cAliasSE2)->(Recno())
Else
	If lTodos
		dbSeek(xFilial("SE2"))
		bWhile := {|| xFilial("SE2") == (cAliasSe2)->E2_FILIAL}
	Endif	
	nReg := (cAliasSE2)->(Recno())
	nOrderSe2 := (cAliasSE2)->(IndexOrd())
Endif

While !lTodos .Or. ((cAliasSe2)->(!Eof()) .And. Eval(bWhile))

	If (lTodos .And. (cAliasSE2)->(MsRLock())) .Or. !lTodos

		If __lQuery
			If (cAliasSe2)->(FieldPos("RECNO")) > 0
				DbSelectArea("SE2")
				MsGoto((cAliasSe2)->RECNO)
				DbSelectArea(cAliasSe2)
			Endif	
		Endif

		cFilOrig := SE2->E2_FILORIG
			
		cChaveLbn := "FAT" + SE2->(xFilial("SE2",cFilOrig)+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
	
		If SE2->(MsRLock()) .And. ( (lTodos .And. LockByName(cChaveLbn,.T.,.F.)) .Or. !lTodos)
			IF (cAliasSe2)->E2_OK == cMarca
				// Valida se o abatimento ja nao foi desmarcado anteriormente e recalcula a base de saldo
				If lAbat .and. cMarkTit == (cAliasSE2)->E2_OK 
					nValor  += Moeda((E2_SALDO+E2_SDACRES-E2_SDDECRE),nMoeda,"P")
					lMarkTit := .F.
				Elseif lAbat .and. !empty(cMarkTit) .and. cMarkTit <> (cAliasSE2)->E2_OK
					nValor  += Moeda((E2_SALDO+E2_SDACRES-E2_SDDECRE),nMoeda,"P")
					lMarkTit := .F.
				Endif
				If lMarkTit
					nAscan := Ascan(aChaveLbn, cChaveLbn )
					If nAscan > 0
						UnLockByName(aChaveLbn[nAscan],.T.,.F.) // Libera Lock
						aDel(aChaveLbn,nAscan)
						aSize(aChaveLbn,Len(aChaveLbn)-1)
					Endif
					RecLock(cAliasSE2)
					(cAliasSE2)->E2_OK	:= "  "
					(cAliasSE2)->(MsUnlock())

					SE2->(MsUnlock())					

					If !lAbat
						cMarkTit := (cAliasSE2)->E2_OK
					Endif
					If (cAliasSE2)->E2_TIPO $ MV_CPNEG
						nValor += Moeda(SE2->(E2_SALDO+E2_SDACRES-E2_SDDECRE),nMoeda,"P")
					Else
						If !((cAliasSE2)->E2_TIPO $ MVABATIM)
							cFilAnt := cFilOrig
							nAbatim	:= F290VerAbt( cMarca , .F. )
	 						nValor  -= Moeda((E2_SALDO+E2_SDACRES-E2_SDDECRE) - nAbatim,nMoeda,"P")
							nTitAbats -= nAbatim
							cFilAnt := cFilAtu
						Endif
					Endif
					nQtdTit--
				Endif  
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ PONTO DE ENTRADA F290TIT                                       ³
				//³ Verifica se titulo pode ser marcado para compor a Fatura,      ³
				//³ caso tenha sido alterada a marca‡Æo do titulo, ExecBlock       ³
				//³ dever  retornar .F., para nÆo haver altera‡Æo dos acumuladores ³
				//³ de valores e numero de titulos.                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lMarkTit := .T.
				If lF290Tit
					lMarkTit := ExecBlock("F290TIT",.F.,.F.,{.F.})
				Endif
				// Valida se o abatimento ja nao foi desmarcado anteriormente e recalcula a base de saldo
				If lAbat .and. cMarkTit == (cAliasSE2)->E2_OK 
					nValor  -= Moeda(SE2->(E2_SALDO+E2_SDACRES-E2_SDDECRE),nMoeda,"P")
					lMarkTit := .F.
				Endif
				If lMarkTit
					If Ascan(aChaveLbn, cChaveLbn) == 0
						Aadd(aChaveLbn,cChaveLbn)
					Endif	
					RecLock(cAliasSE2)
					(cAliasSE2)->E2_OK := cMarca
				
					If !lAbat
						cMarkTit := (cAliasSE2)->E2_OK
					Endif
					If (cAliasSE2)->E2_TIPO $ MV_CPNEG
						nValor -= Moeda(SE2->(E2_SALDO+E2_SDACRES-E2_SDDECRE),nMoeda,"P")
					Else
						If !(E2_TIPO $ MVABATIM)
							cFilAnt := cFilOrig
							nAbatim	:= F290VerAbt( cMarca , .T. )
	 						nValor  += Moeda((E2_SALDO+E2_SDACRES-E2_SDDECRE) - nAbatim,nMoeda,"P")
	 						nTitAbats += nAbatim
							cFilAnt := cFilAtu
						Endif					
					Endif
					nQtdTit++
				Else
					(cAliasSE2)->E2_OK	:= "  "
					(cAliasSE2)->(MsUnlock())
				Endif
			Endif
		Endif
		If lTodos
			(cAliasSE2)->(dbSkip())
		Else
			cChaveLbn := "FAT" + (cAliasSE2)->(xFilial("SE2",cFilOrig)+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
			nReg := (cAliasSE2)->(Recno())
			Exit
		Endif  
	EndIf	
Enddo

If !(cAliasSE2)->E2_TIPO $ MVABATIM+"/"+MVINABT+"/"+MVIRABT+"/"+MVISABT

	cFilOrig := SE2->E2_FILORIG
	cChaveLbn := "FAT" + (cAliasSE2)->(xFilial("SE2",cFilOrig)+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)
	If !lTodos
		nReg := (cAliasSE2)->(Recno())
	EndIf

	If __lQuery
		(cAliasSE2)->(DbSetOrder(1))	//E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA
		If (cAliasSE2)->(dbSeek((cAliasSE2)->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA)))
			cTitAnt := (cAliasSE2)->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA) 		 
			While (cAliasSE2)->(!Eof()) .And. cTitAnt == (cAliasSE2)->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA)
				If !(cAliasSE2)->E2_TIPO $ MVABATIM+"/"+MVINABT+"/"+MVIRABT+"/"+MVISABT
					(cAliasSE2)->(dbSkip())
					Loop
				Endif
				If (cAliasSE2)->(FieldPos("RECNO")) > 0
					DbSelectArea("SE2")
					MsGoto((cAliasSE2)->RECNO)
					DbSelectArea(cAliasSE2)
				Endif	
				// Verifica se o registro nao esta sendo utilizado em outro terminal
				If LockByName(cChaveLbn,.T.,.F.)
					If Ascan(aChaveLbn, cChaveLbn) == 0
						Aadd(aChaveLbn,cChaveLbn)
					Endif
					Fa290Inverte(cAliasSE2,cMarca,oValor,oQtdTit,lTodos,oMark,lPccBaixa,lBaseSE2,aChaveLbn,cChaveLbn,.T.,cMarkTit,oTitAbats)
				Else
					IW_MsgBox(STR0007,STR0061,"STOP") //"Este titulo está sendo utilizado em outro terminal, não pode ser utilizado na fatura"###"Atenção"
				Endif	
				(cAliasSE2)->(DbSkip())
			Enddo
		Endif
	Else
		(cAliasSE2)->(DbSetOrder(2))
		If (cAliasSE2)->(dbSeek(xFilial("SE2",(cAliasSE2)->E2_FILORIG)+(cAliasSE2)->(E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA)))
			cTitAnt := (cAliasSE2)->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA)
			While (cAliasSE2)->(!Eof()) .And. cTitAnt == (cAliasSE2)->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA)
				If !(cAliasSE2)->E2_TIPO $ MVABATIM+"/"+MVINABT+"/"+MVIRABT+"/"+MVISABT
					(cAliasSE2)->(dbSkip())
					Loop
				Endif
				(cAliasSE2)->(DbSetOrder(nOrderSe2))
				// Verifica se o registro nao esta sendo utilizado em outro terminal
				If LockByName(cChaveLbn,.T.,.F.)
				   If Ascan(aChaveLbn, cChaveLbn) == 0
						Aadd(aChaveLbn,cChaveLbn)
					Endif	
				   Fa290Inverte(cAliasSE2,cMarca,oValor,oQtdTit,lTodos,oMark,lPccBaixa,lBaseSE2,aChaveLbn,cChaveLbn,.T.,cMarkTit,oTitAbats)
				Else
					IW_MsgBox(STR0071,STR0061,"STOP") //"Este titulo está sendo utilizado em outro terminal, não pode ser utilizado na fatura"###"Atenção"
				Endif	
				(cAliasSE2)->(dbSkip())
			EndDo
		Endif	
	Endif
	(cAliasSE2)->(DbSetOrder(nOrderSe2))
	(cAliasSE2)->(dbGoto(nReg))
Endif
(cAliasSE2)->(dbGoto(nReg))

oValor:Refresh()
oQtdTit:Refresh()
If ValType(oTitAbats) == "O"
	oTitAbats:Refresh()
EndIf
oMark:oBrowse:Refresh(.t.)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³fa290ValOK³ Autor ³ Mauricio Pequim Junior³ Data ³ 28/09/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o valor da fatura ‚ v lido (maior que zero)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290ValOK() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa290ValOK()

IF nValor <= 0
	Help(" ",1,"VLFATNEG")
	Return .F.
Endif
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FA290Tipo ³ Autor ³ Mauricio Pequim Jr    ³ Data ³ 19/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa o Tipo do titulo informado 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FA290Tipo() 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FA290Tipo(cTipoDoc)
LOCAL lRetorna := .T.
dbSelectArea("SX5")
If !dbSeek(cFilial+"05"+cTipoDoc)
	Help(" ",1,"E2_TIPO")
	lRetorna := .F.
Elseif !NewTipCart(cTipoDoc,"2")
	Help(" ",1,"TIPOCART")
	lRetorna := .F.
Else
	If cTipoDoc $ MVRECANT+"/"+MV_CRNEG
		Help(" ",1,"E2_TIPO")
		lRetorna := .F.
	ElseIf cTipoDoc $ MVPAGANT+"/"+MVTAXA+"/"+MV_CPNEG+"/"+MVABATIM
		Help(" ",1,"TIPOFAT")
		lRetorna := .F.
	Endif
Endif
Return lRetorna

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ fa290nat ³ Autor ³ Paulo Boschetti		  ³ Data ³ 27/07/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica validade da natureza.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ fa290nat()																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA290																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FA290NAT()
Local cAlias		:= Alias()
Local lRet			:= .T.
Local lValidBloq	:= SED->(FieldPos("ED_MSBLQL")) > 0

dbSelectArea("SED")
If !(dbSeek(xFilial("SED")+cNat))
	Help(" ",1,"A290NAT")
	lRet:=.F.
Endif                  

If lRet .and. !FinVldNat( .F., cNat, 2 ) 
	 lRet	:= .F.
EndIf

If lRet .And. lValidBloq
	If SED->ED_MSBLQL == "1"
		Help(" ",1,"EDBLOCKED",,STR0072,1,0)	//"Natureza bloqueada para novas movimentações"
		lRet := .F.
	Endif
EndIf

If lRet .And. lFIN290NAT
	lRet := ExecBlock("FIN290NAT")
Endif

dbSelectArea(cAlias)
Return lRet
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Fa290bAval ³ Autor ³ Mauricio Pequim Jr.  ³ Data ³ 02/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Bloco de marcacoo       			          						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Fa090bAval()		  													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA090																	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa290bAval(cAlias,cMarca,oValor,oQtda,oMark,lPccBaixa,lBaseSE2,aChaveLbn,oTitAbats)
 
Local lRet 		:= .T.
Local cChaveLbn 

// Verifica se o registro nao esta sendo utilizado em outro terminal
cChaveLbn := "FAT" + (cAlias)->(xFilial("SE2")+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PONTO DE ENTRADA F290VAL                                       ³
//  Retorna Array contendo os Titulos Marcados.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lF290Val
	 ExecBlock("F290VAL",.F.,.F.,{aChaveLbn})
Endif

// Verifica se o registro nao esta sendo utilizado em outro terminal
//-- Parametros da Funcao LockByName() :
//   1o - Nome da Trava
//   2o - usa informacoes da Empresa na chave
//   3o - usa informacoes da Filial na chave 
If (cAlias)->(MsRLock())
	Fa290Inverte(cAlias,cMarca,oValor,oQtda,.F.,oMark,lPccBaixa,lBaseSE2,aChaveLbn,cChaveLbn,,,oTitAbats) // Marca o registro e trava
	lRet := .T.
Else
	IW_MsgBox(STR0068,STR0067,"STOP") //"Este titulo está sendo utilizado em outro terminal, não pode ser utilizado na fatura"###"Atenção"
	lRet := .F.
Endif	
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Fa290Pesq ³ Autor ³ Paulo Augusto         ³ Data ³07.03.06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ tela de pesquisa - WINDOWS 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa290Pesq(oMark, cAlias)
Local cAliasAnt	:= Alias()
Local nRecno
Local nOrdInd		:= IndexOrd()
Local cFiltro		:= ""
		
	dbSelectArea(cAlias)
	nRecno := Recno()

	AxPesqui()

	// Se o que foi digitado para pesquisa nao estiver dentro do filtro
	// Continua no mesmo registro que estava antes de selecionar CTRL-P
	cFiltro := Fa290ChecF(,,,,.F.)
	If &(cFiltro)
		(cAliasAnt)->(dbSeek((cAlias)->&((cAliasAnt)->(INDEXKEY()))))
	Else
		(cAlias)->(dbGoto(nRecNo))
	Endif

	DbSelectArea(cAliasAnt)
	(cAliasAnt)->(dbSetOrder(nOrdInd))

	oMark:oBrowse:Refresh(.T.)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³23/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina := { { OemToAnsi(STR0001),"AxPesqui"  , 0 , 1,,.F. },; //"Pesquisar"
	{ OemToAnsi(STR0002),"FA050Visua"  , 0 , 2 },; //"Visualizar"
	{ OemToAnsi(STR0003),"FA290Aut"    , 0 , 3 },; //"Selecionar"
	{ OemToAnsi(STR0004),"FA290Can"    , 0 , 6 },; //"Cancelar"
	{ OemToAnsi(STR0071),"FA040Legenda", 0 , 7,,.F.}}// "Legenda"	
Return(aRotina)
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinA290T   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 26.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinA290T(aParam)
	cRotinaExec := "FINA290"
	ReCreateBrow("SE2",FinWindow)      		
	FinA290(aParam[1])
	ReCreateBrow("SE2",FinWindow) 
	dbSelectArea("SE2")
	
	INCLUI := .F.
	ALTERA := .F.	
Return .T.	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F290SelPR  ³ Autor ³ Marcelo Celi Marques ³ Data ³ 13.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Markbrowse da Faturas a Receber					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto onde se encaixara a MarkBrowse				  ³±±
±±³			 ³ ExpC1 = Tratamento aplicado a outras moedas (<>1)			  ³±±
±±³			 ³ ExpN1 = Valor dos titulos selecionados							  ³±±
±±³			 ³ ExpN2 = Quantidade de titulos selecionados					  ³±±
±±³			 ³ ExpC2 = Marca (GetMark())				 							  ³±±
±±³			 ³ ExpO2 = Objeto Valor dos titulos selecionados p/ refresh	  ³±±
±±³			 ³ ExpO3 = Objeto Quantidade de titulos selecionados p/refresh³±±
±±³			 ³ ExpN3 = Moeda da Substituicao             					  ³±±
±±³			 ³ ExpO4 = Objeto Painel superior a ser desabilitado			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA290                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function F290SelFat(oDlg,nOpca,cCond,nValor,nValTot,aVenc,cPrefix,cFatura,cTipo,dDatCont,oPanel,oPanel2)
	Local lPanelFin := IsPanelFin()
	Local no        := 0
	Local oFnt 
	Local oFnt2   
	DEFINE FONT oFnt NAME "Arial" SIZE 12,14 BOLD 
	DEFINE FONT oFnt2 NAME "Arial" SIZE 10,14 BOLD
	
	//oPanel2:Disable()
	aCols 	:= If(Type("aCols")=="A",{},aCols)
	aHeader := If(Type("aHeader")=="A",{},aHeader)

	cCondicao := If(nOpca=0,"   ",cCond)
	aVenc := Condicao(nValor,cCondicao,0)												 													 	
	nDup	:= Len(aVenc)
	
	aCols := GravaDup(nDup,cPrefix,cFatura,nValor,dDatabase,aVenc,cTipo,"FINA280")
					
	If !Empty(aCols)
		aVlCruz := {}
		aVlCruz := F280VlCruz(nDup,nValCruz)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Mostra tela com os diversos titulos						³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For no:=1 To Len(aCols)
			nValTot += aCols[no][6]
		Next
		     
		IF Str(nValor,16,2) != Str(nValTot,16,2)
			nValTot := nValor
		EndIf    
		
		nOpca := 0		
		@ 015,135	SAY STR0029 OF oPanel2 SIZE 80,14 Pixel//"Data Contabiliza‡„o : "
		@ 015,190	Say dDatCont OF oPanel2 SIZE 80,14  Pixel //FONT oDlg2:oFont
		@ 015,248	Say STR0030 OF oPanel2 SIZE 80,14 Pixel //"Condi‡„o de Pagamento : "
		@ 015,315	Say cCondicao OF oPanel2 SIZE 80,14  Pixel
		@ 015,375	Say STR0031 OF oPanel2 Pixel SIZE 80,14 //"Valor Total:"
				
		@ 025,248	Say SE4->E4_DESCRI OF oPanel2 Pixel FONT oFnt2 COLOR CLR_HBLUE		
		@ 015,400 Say oValTot VAR nValTot Picture "@E 9,999,999,999.99" OF oPanel2 PIXEL FONT oFnt COLOR CLR_HBLUE //FONT oDlg2:oFont	
		
		oGet := MSGetDados():New(34,5,128,315,3,"Fa290LinOk","Fa290TudOk","",.T.,,,,,,"",,"Fa290AtuVl(.F.)")				
		oGet:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT			
   Endif  

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³FA290MotBXºAutor  ³Marcelo Celi Marquesº Data ³  23/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao criar automaticamente o motivo de baixa FAT na      º±±
±±º          ³ tabela Mot baixas                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA290                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Static Function Fa290MotBx(cMot,cNomMot, cConfMot)
	Local aMotbx := ReadMotBx()
	Local nHdlMot, I, cFile := "SIGAADV.MOT"
	
	If lFILEMOT
		cFile := ExecBlock("FILEMOT",.F.,.F.,{cFile})
	Endif
	
	If Ascan(aMotbx, {|x| Substr(x,1,3) == Upper(cMot)}) < 1
		nHdlMot := FOPEN(cFile,FO_READWRITE)
		If nHdlMot <0
			HELP(" ",1,"SIGAADV.MOT")
			Final("SIGAADV.MOT")
		Endif
		
		nTamArq:=FSEEK(nHdlMot,0,2)	// VerIfica tamanho do arquivo
		FSEEK(nHdlMot,0,0)			// Volta para inicio do arquivo

		For I:= 0 to  nTamArq step 19 // Processo para ir para o final do arquivo	
			xBuffer:=Space(19)
			FREAD(nHdlMot,@xBuffer,19)
	    Next		
		
		fWrite(nHdlMot,cMot+cNomMot+cConfMot+chr(13)+chr(10))	
		fClose(nHdlMot)		
	EndIf	
Return

/*/{Protheus.doc} F290VlCpos
Função para varrer os campos preenchidos em busca de caracteres especiais
@author TOTVS S/A
@since 14/07/2014
@version P1180
@return Retorno Booleano da validação dos dados
/*/ 
Static Function F290VlCpos(aCps)
Local nX := 1
Local lOk := .T.
Local xCampo

Default aCps := {"cPrefix","cFatura"}

Do While nX <= Len(aCps) .And. lOk
	xCampo := &(aCps[nX])
	If !Empty(xCampo) .And. ValType(xCampo) == "C" 
		If CHR(39) $ xCampo	 .Or. ;
	       CHR(34) $ xCampo	
			lOk := .F.
		Endif		
	Endif	
	nX++
Enddo 
If !lOk
   Help("",1,"INVCAR",,STR0076,1,0) //"Informe caracteres válidos no preenchimento dos campos"
Endif

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F290SumAbt ºAutor ³ Daniel Mendes de Melo º Data ³  01/12/14 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Faz a soma dos abatimentos para mostrar no grid             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA290                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F290SumAbt( cAlias , cCampo )
Local nRec
Local cAliasAnt := Alias()
Local nAbatim := 0

dbSelectArea( cAlias )
nRec := Recno()

While !Eof()
	If __lQuery
		SE2->(dbGoto((cAlias)->Recno))
	Endif
	nAbatim := SomaAbat( E2_PREFIXO , E2_NUM , E2_PARCELA , "P" , E2_MOEDA , , E2_FORNECE , E2_LOJA , , , E2_TIPO )

	If nAbatim > 0 .And. RecLock( cAlias )
		( cAlias )->&( cCampo ) := nAbatim
		MsUnLock( cAlias )
	EndIf

	dbSkip()
EndDo

dbGoto( nRec )
dbSelectArea( cAliasAnt )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F290VerAbt ºAutor ³ Daniel Mendes de Melo º Data ³  06/01/15 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Faz o controle dos valores de abatimentos para títulos com  º±±
±±º          ³ a chave igual, exceção para o tipo.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINA290                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F290VerAbt( cMarca , lMarcou )
Local nReturn  := 0
Local nVlrAbat := 0
Local nRecNo   := RecNo()
Local cChave   := E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_FORNECE+E2_LOJA
Local nVlrSoma := ABATSOMADO
Local cAlias   := Alias()
Local cFilBckp := cFilAnt

cFilAnt := E2_FILORIG
nReturn := SomaAbat(E2_PREFIXO,E2_NUM,E2_PARCELA,"P",E2_MOEDA,,E2_FORNECE,E2_LOJA,,,E2_TIPO)

If nReturn > 0
	If ABATSOMADO > 0 .And. !lMarcou
		RecLock( cAlias )
		ABATSOMADO := nVlrAbat
		MsUnLock( cAlias )
	EndIf

	dbGoTop()

	While !Eof()
		If ( cChave == E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_FORNECE+E2_LOJA ) .And. RecNo() <> nRecNo
			nVlrAbat := SomaAbat(E2_PREFIXO,E2_NUM,E2_PARCELA,"P",E2_MOEDA,,E2_FORNECE,E2_LOJA,,,E2_TIPO)

			If nVlrAbat > 0 .And. E2_OK == cMarca
				If ABATSOMADO > 0 
					nReturn := 0
					Exit
				ElseIf ABATSOMADO == 0 .And. !lMarcou .And. nVlrSoma > 0
					RecLock( cAlias )
					ABATSOMADO := nVlrAbat
					MsUnLock( cAlias )
					nReturn := 0
					Exit
				EndIf
			EndIf
		EndIf
		dbSkip()
	EndDo

	dbGoTo( nRecNo )

	If ABATSOMADO == 0 .And. lMarcou .And. nReturn > 0
		RecLock( cAlias )
		ABATSOMADO := nReturn
		MsUnLock( cAlias )
	EndIf 
EndIf

cFilAnt := cFilBckp

Return nReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} F290VLDDT
Valida data de/até

@author lucas.oliveira
@version P12
@since	26/02/2015
/*/
//-------------------------------------------------------------------
Function F290VLDDT(cCampo, dDataDe, dDataAte )  
local lRet := .T.

If cCampo == "DataDe"
	If Empty(dDataDe)
		Help(" ",1,"DTVAZIA",,STR0080,1,0)//"O campo Emissão De deve ser preenchido."
		lRet := .F.		
	EndIf
Else
	If !Empty(dDataAte)
		If dDataAte < dDataDe
			Help(" ",1,"DTINVALID",,STR0081,1,0)//"O campo Até deve ser maior ou igual ao campo Emissão De."
			lRet := .F.
		EndIf	
		If lRet .and. dDataAte > dDataBase
			Help(" ",1,"DTINVALID",,STR0082 + DTOC(dDataBase)+".",1,0)//"O campo Até deve ser menor ou igual a " DTOC(dDataBase) "."
			lRet := .F.
		EndIf		
	Else
	Help(" ",1,"DTVAZIA",,STR0083,1,0)//"O campo Até deve ser preenchido."
	lRet := .F.
	EndIf
EndIf

Return lRet

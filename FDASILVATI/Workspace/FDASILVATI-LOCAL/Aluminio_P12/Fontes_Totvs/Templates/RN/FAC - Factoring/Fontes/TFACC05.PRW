#INCLUDE "TFACC05.CH"
#include "protheus.CH"
#include "COLORS.CH"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	 ³ TFACC05	³ Autor ³ Jose Choite Kita Jr   ³ Data ³ 10/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o³ Consulta Titulos Baixados/Prorrogados/Devolvidos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Factoring                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TFACC05()


// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para tela de atualiza‡“es ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := OemToAnsi("Consulta Titulo Baixados/Prorrogados/Devolvidos") // "Consulta ú T¡tulos Baixados"
Private aRotina := MenuDef()

ChkTemplate("FAC")

mBrowse(06, 01, 22, 75, "SE1",,"!E1_SALDO")
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ConCr01  ³ Autor ³                       ³ Data ³ 10/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function ConCr01

LOCAL nAlias, nValor, cSituacao
Local  aTamSX3 := {}

Local oDlg,nOpca,oBrw,oCOl,aBrowse:={},ni,aCpos
Private cNomearq, cSe1
Private nJuros := 0
Private dBaixa := dDataBase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se ‚ um registro Principal												³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF SE1->E1_TIPO $ MVABATIM
	Help(" ",1,"TITNAOPR")
	Return
EndIF

MsgMeter({| oMeter, oText, oDlg, lFim | ;
cNomeArq := Fn040Cria(	oMeter, oText, oDlg, @lFim,@aCpos)},;
OemToAnsi(STR0005),;  //"Criando Arquivo Tempor rio..."
OemToAnsi(STR0006))  //"Consulta de T¡tulos"
If SE1->E1_SALDO > 0
	fa070Juros(1)
Endif
cSituacao	:= SubStr(Tabela("07",SE1->E1_SITUACA),1,20)
nValor		:= xMoeda(SE1->E1_VALOR,SE1->E1_MOEDA,1,SE1->E1_EMISSAO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava as movimentacoes no arquivo de trabalho					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("cNomeArq")
If File(cNomearq+".dbf")
	nAlias := Select("cNomeArq")
	
	aBrowse := {{STR0010,"DATAX"},;			// "Data"
	{STR0016,"MOTIVO"},;  		// "Motivo"
	{STR0017,"HISTORICO"},;  	// "Hist¢rico"
	{STR0015,"VALORRECEB"},; 	// "Valor Recebido"
	{STR0011,"JUROS"},;			// "Juros"
	{STR0012,"MULTA"},; 			// "Multa"
	{STR0013,"CORRECAO"},; 		// "Corre‡„o"
	{STR0014,"DESCONTOS"},; 	// "Descontos"
	{STR0018,"DATACONT"},;  	// "Data Contabiliza‡„o"
	{STR0019,"LOTE"},;  			// "Lote"
	{STR0020,"BANCO"},;  		// "Banco"
	{STR0021,"AGENCIA"},; 		// "Agˆncia"
	{STR0022,"CONTA"},;  		// "Conta"
	{STR0023,"DOCUMENTO"}}  	// "Documento"
	
	
	cCliente := SE1->E1_CLIFAC + " " + POSICIONE("SA2",1,XFILIAL("SA2")+SE1->E1_CLIFAC+SE1->E1_LOJFAC,"A2_NOME")
	cNumope  := substr(SE1->E1_OPEITE,1,6)
	DEFINE MSDIALOG oDlg FROM	09,0 TO 34,80 TITLE cCadastro OF oMainWnd
	
	@ 14, 003 SAY OemToAnsi(STR0024)		SIZE 16, 7 OF oDlg PIXEL  //"Prf"
	@ 22, 003 MSGET SE1->E1_PREFIXO		When .F. SIZE 16, 9 OF oDlg PIXEL
	@ 14, 022 SAY OemToAnsi(STR0025)		SIZE 21, 7 OF oDlg PIXEL  //"T¡tulo"
	@ 22, 022 MSGET SE1->E1_NUM			When .F. SIZE 46, 9 OF oDlg PIXEL
	@ 14, 071 SAY OemToAnsi(STR0026) 	SIZE 16, 7 OF oDlg PIXEL  //"Parc"
	@ 22, 071 MSGET SE1->E1_PARCELA		When .F. SIZE 13, 9 OF oDlg PIXEL
	@ 14, 087 SAY OemToAnsi(STR0027) 	SIZE 16, 7 OF oDlg PIXEL  //"Tipo"
	@ 22, 087 MSGET SE1->E1_TIPO			When .F. SIZE 13, 9 OF oDlg PIXEL
	@ 14, 103 SAY OemToAnsi("Bco Doc") 	SIZE 30, 7 OF oDlg PIXEL  // "Natureza"
	@ 22, 103 MSGET SE1->E1_BCODOC		When .F. SIZE 34, 9 OF oDlg PIXEL
	@ 14, 140 SAY OemToAnsi(STR0029) 	SIZE 30, 7 OF oDlg PIXEL  //"Situa‡„o"
	@ 22, 140 MSGET cSituacao				When .F. SIZE 68, 9 OF oDlg PIXEL
	
	@ 33, 003 SAY OemToAnsi("Sacado") 	SIZE 21, 7 OF oDlg PIXEL  //"Cliente"
	@ 41, 003 MSGET SE1->E1_CLIENTE		When .F. SIZE 70, 9 OF oDlg PIXEL
	@ 33, 079 SAY OemToAnsi(STR0031) 	SIZE 16, 7 OF oDlg PIXEL  //"Loja"
	@ 41, 079 MSGET SE1->E1_LOJA			When .F. SIZE 21, 9 OF oDlg PIXEL
	@ 33, 108 SAY OemToAnsi("Nome") 	SIZE 30, 7 OF oDlg PIXEL  //"Nome"
	@ 41, 108 MSGET SE1->E1_NOMCLI		When .F. SIZE 100, 9 OF oDlg PIXEL
	
	@ 52, 003 SAY OemToAnsi("Fornecedor")	SIZE 25, 7 OF oDlg PIXEL  //"Hist¢rico"
	@ 60, 003 MSGET cCliente			When .F. SIZE 205, 9 OF oDlg PIXEL
	
	@ 71, 003 SAY OemToAnsi(STR0020) 	SIZE 18, 7 OF oDlg PIXEL  //"Banco"
	@ 79, 003 MSGET SE1->E1_PORTADO		When .F. SIZE 20, 9 OF oDlg PIXEL
	@ 71, 027 SAY OemToAnsi(STR0021)  	SIZE 24, 7 OF oDlg PIXEL  //"Agˆncia"
	@ 79, 027 MSGET SE1->E1_AGEDEP		When .F. SIZE 22, 9 OF oDlg PIXEL
	@ 71, 055 SAY OemToAnsi(STR0022)  	SIZE 30, 7 OF oDlg PIXEL  //"Conta"
	@ 79, 055 MSGET SE1->E1_CONTA 		When .F. SIZE 40, 9 OF oDlg PIXEL
	@ 71, 103 SAY OemToAnsi(STR0033) 	SIZE 42, 7 OF oDlg PIXEL  //"Valor Original"
	@ 79, 103 MSGET nValor					PICTURE "@E 999,999,999.99" When .F. SIZE 53, 9 OF oDlg PIXEL
	@ 71, 159 SAY OemToAnsi(STR0034) 	SIZE 45, 7 OF oDlg PIXEL  //"Juros Devidos"
	@ 79, 159 MSGET nJuros					PICTURE "@E 999,999,999.99" When .F. SIZE 48, 9 OF oDlg PIXEL
	
	@ 15, 223 SAY OemToAnsi(STR0035)  	SIZE 30, 7 OF oDlg PIXEL  //"Emiss„o"
	@ 15, 279 MSGET SE1->E1_EMISSAO		When .F. SIZE 37, 9 OF oDlg PIXEL
	@ 31, 223 SAY OemToAnsi(STR0036) 	SIZE 30, 7 OF oDlg PIXEL  //"Vencto"
	@ 31, 279 MSGET SE1->E1_VENCTO		When .F. SIZE 37, 9 OF oDlg PIXEL
	@ 46, 223 SAY OemToAnsi(STR0037) 	SIZE 45, 7 OF oDlg PIXEL  //"Vencto Real"
	@ 46, 279 MSGET SE1->E1_VENCREA		When .F. SIZE 37, 9 OF oDlg PIXEL
	@ 61, 223 SAY OemToAnsi(STR0038) 	SIZE 47, 7 OF oDlg PIXEL  //"Contabiliza‡„o"
	@ 61, 279 MSGET SE1->E1_EMIS1 		When .F. SIZE 37, 9 OF oDlg PIXEL
	@ 76, 223 SAY OemToAnsi("Operacao")  	SIZE 30, 7 OF oDlg PIXEL  //"Border“"
	@ 76, 279 MSGET CNUMOPE		When .F. SIZE 37, 9 OF oDlg PIXEL
	
	oBrw := TCBrowse():New( 92, 3, 310, 82,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )
	For ni := 1 to Len(aBrowse)
		IF aCpos[ni][2] != "N"
			oCol := TCColumn():New( If(.F., OemToAnsi(OemToAnsi(aBrowse[ni][1])), OemToAnsi(aBrowse[ni][1])), If( ValType(FieldWBlock(aBrowse[ni][2],nalias))=="B", FieldWBlock(aBrowse[ni][2],nalias), {|| FieldWBlock(aBrowse[ni][2],nalias)} ),,,, If(!.F.,"LEFT", Upper()), CalcFieldSize(aCpos[ni][2],aCpos[ni][3],aCpos[ni][4],"",OemToAnsi(aBrowse[ni][1])), .F., .F.,,,, .F., )
		Else
			oCol := TCColumn():New( If(.F., OemToAnsi(OemToAnsi(aBrowse[ni][1])), OemToAnsi(aBrowse[ni][1])), If( ValType(FieldWBlock(aBrowse[ni][2],nalias))=="B", FieldWBlock(aBrowse[ni][2],nalias), {|| FieldWBlock(aBrowse[ni][2],nalias)} ),"@E 999,999,999.99",,, If(!.T.,"LEFT", Upper("RIGHT")), CalcFieldSize(aCpos[ni][2],aCpos[ni][3],aCpos[ni][4],"@E 999,999,999.99",OemToAnsi(aBrowse[ni][1])), .F., .F.,,,, .F., )
		Endif
		oBrw:ADDCOLUMN(oCol)
	Next ni
	@13.5, .8 Say OemToAnsi(STR0040) + Trans(SE1->E1_SALDO,tm(SE1->E1_SALDO,17))  //"Saldo T¡tulo"
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,oDlg:End()},{||oDlg:End()}) CENTER
	
	// Apaga arquivos temporarios
	IF Select("cNomeArq") > 0
		dbSelectArea("cNomeArq")
		Use
		FERASE(cNomearq+".dbf")
		Ferase(cNomeArq+OrdBagExt())
	ENDIF
Else
	Help("",1,"Fc040NOARQ")
Endif
dbSelectArea("SI1")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	 ³ Fn040Cria³                               ³ Data ³ 10/01/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o³ Cria o arquivo de trabalho para consulta titulos baixados  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fn040Cria(oMeter,oText,oDlg,lFim,aCampos)

//Local cNomeArq := "", nReg

Private nCont := 1
oMeter:nTotal := SE1->(RecCount())
aTamSx3:= TamSX3("E5_DOCUMEN")
aCampos	:= {{"DATAX", "D", 08, 0 }, ;
{ "MOTIVO    ", "C", 03, 0 }, ;
{ "HISTORICO ", "C", 40, 0 }, ;
{ "JUROS     ", "N", 16, 2 }, ;
{ "MULTA     ", "N", 16, 2 }, ;
{ "CORRECAO  ", "N", 16, 2 }, ;
{ "DESCONTOS ", "N", 16, 2 }, ;
{ "VALORRECEB", "N", 16, 2 }, ;
{ "DATACONT  ", "D", 08, 0 }, ;
{ "LOTE      ", "C", 04, 0 }, ;
{ "BANCO     ", "C", 03, 0 }, ;
{ "AGENCIA   ", "C", 05, 0 }, ;
{ "CONTA     ", "C", 10, 0 }, ;
{ "DOCUMENTO ", "C", aTamSx3[1],aTamSx3[2] } }

If (Select("cNomeArq")<>0)
	dbSelectArea ("cNomeArq")
	dbCloseArea()
End
cNomeArq := CriaTrab(aCampos)
dbUseArea (.T.,, cNomeArq, "cNomeArq", NIL, .F.)

ConCrTemp(oMeter,oText,oDlg,lFim)
dbSelectArea("cNomeArq")
dbGotop()
Return cNomeArq

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ConCrTemp³ Autor ³                       ³ Data ³ 10.01.96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria registro para arquivo tempor rio para consulta titulos³±±
±±³			 ³ baixados                                                    ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static Function ConCrTemp(oMeter,oText,oDlg,lFim)

Local cNum, cMoeda, nSalvRec, cPrefixo, cParcela, cTipo, nOrdem, cNatureza
Local cCliente, cLoja
Local cSeq, nCorrec, nMulta, nDescont, nValRec, cMotivo, nJuros:=0
Local  aTamSX3 := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Salva ordem atual																		³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE1")
dbSetOrder(1)

bBlock:={|| oMeter:Set(nCont), SysRefresh(), !lFim}
EVAL(bBlock)
nCont++

cMoeda	:= IIF(Empty(SE1->E1_MOEDA),"1",AllTrim(Str(SE1->E1_MOEDA,2)))
nSalvRec := Recno()
cNum		:= SE1->E1_NUM
cPrefixo := SE1->E1_PREFIXO
cParcela := SE1->E1_PARCELA
cTipo 	:= SE1->E1_TIPO
cNatureza:= SE1->E1_NATUREZ
cCliente	:= SE1->E1_CLIENTE
cLoja		:= SE1->E1_LOJA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava as baixas do titulo															³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SE5")
dbSetOrder(7)
dbSeek(xFilial()+cPrefixo+cNum+cParcela+cTipo)
While !SE5->(Eof()) .and. SE5->E5_FILIAL==cFilial .and. ;
	SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO == ;
	cPrefixo+cNum+cParcela+cTipo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se NCC de mesmo numero pertence a outro cliente		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(SE5->E5_CLIFOR+SE5->E5_LOJA== cCliente+cLoja)
		SE5->( dbSkip() )
		Loop
	Endif
	IF SE5->E5_SITUACAO == "C" .or. ;
		(SE5->E5_RECPAG == "P" .AND. SE5->E5_TIPODOC != "ES";
		.AND. !(SE5->E5_TIPO $ MVRECANT+"/"+MV_CRNEG)) .OR.;
		(SE5->E5_RECPAG == "R" .AND. SE5->E5_TIPODOC == "ES")
		SE5->(dbSkip())
		Loop
	EndIF
	
	cSeq		:= SE5->E5_SEQ
	nCorrec	:= 0
	nJuros	:= 0
	nMulta	:= 0
	nDescont := 0
	nValRec	:= 0
	cMotivo	:= ""
	While !SE5->(Eof()) .and. SE5->E5_FILIAL==cFilial .and. ;
		SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_SEQ == cPrefixo+cNum+cParcela+cTipo+cSeq
		If !(SE5->E5_CLIFOR+SE5->E5_LOJA== cCliente+cLoja)
			SE5->( dbSkip() )
			Loop
		Endif
		If SE5->E5_TIPODOC $"VLüBAüV2üCP#ES"
			nValRec	:= SE5->E5_VALOR
			cMotivo	:= SE5->E5_MOTBX
		Endif
		IF SE5->E5_TIPODOC$"CMüC2"
			nCorrec := SE5->E5_VALOR
		Endif
		IF SE5->E5_TIPODOC=="CX"
			nCorrec := SE5->E5_VALOR
		ENDIF
		If SE5->E5_TIPODOC$"DCüD2"
			nDescont := SE5->E5_VALOR
		Endif
		IF SE5->E5_TIPODOC$"MTüM2"
			nMulta  := SE5->E5_VALOR
		Endif
		If SE5->E5_TIPODOC$"JRüJ2"
			nJuros  := SE5->E5_VALOR
		Endif
		aTamSx3 := TamSX3("E5_DOCUMEN")
		Reclock("cNomeArq",.t.)
		cNomeArq->DATAX		:=	SE5->E5_DATA
		cNomeArq->JUROS		:=	nJuros
		cNomeArq->MULTA		:=	nMulta
		cNomeArq->CORRECAO	:=	nCorrec
		cNomeArq->DESCONTOS 	:=	nDescont
		cNomeArq->VALORRECEB	:=	nValRec
		cNomeArq->MOTIVO 		:=	cMotivo
		cNomeArq->DATACONT	:=	SE5->E5_DTDIGIT
		cNomeArq->LOTE			:=	SE5->E5_LOTE
		cNomeArq->HISTORICO 	:=	SE5->E5_HISTOR
		cNomeArq->BANCO		:=	SE5->E5_BANCO
		cNomeArq->AGENCIA		:=	SE5->E5_AGENCIA
		cNomeArq->CONTA		:=	SE5->E5_CONTA
		cNomeArq->DOCUMENTO 	:=	Substr(SE5->E5_DOCUMEN,1,3)+"-"+;
		Substr(SE5->E5_DOCUMEN,4,aTamSx3[1])+"-"+;
		Substr(SE5->E5_DOCUMEN,aTamSx3[1]+4,1)
		MsUnlock()
		SE5->( dbSkip() )
		dbSelectArea("SE5")
		cTipo := SE5->E5_TIPO
		nCorrec	:= 0
		nJuros	:= 0
		nMulta	:= 0
		nDescont := 0
		nValRec	:= 0
	Enddo
Enddo

cAlias := alias()

//prorrogacoes
DbSelectArea("LC1")
DbSetOrder(1) //LC1_FILIAL+LC1_CLIENTE+LC1_LOJA+LC1_BANCO+LC1_CHEQUE
DbSeek(xFilial("LC1")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM)
nQtdPro := 0
while LC1->(!eof()) == xFilial("LC1")==LC1->LC1_FILIAL .AND.;
	SE1->E1_CLIENTE==LC1->LC1_CLIENT .AND.;
	SE1->E1_LOJA==LC1->LC1_LOJA .AND.;
	SE1->E1_BCODOC==LC1->LC1_BANCO .AND.;
	SE1->E1_NUM==LC1->LC1_CHEQUE
	Reclock("cNomeArq",.t.)
	//cNomeArq->DATAX		:= 
	cNomeArq->VALORRECEB:= LC1->LC1_VALOR
	cNomeArq->MOTIVO 	:=	"PRO"
	cNomeArq->HISTORICO :=	"Ch prorrogado de " + dtoc(LC1->LC1_VENCOR) + " p/ " + dtoc(LC1->LC1_VENPRO)
	cNomeArq->BANCO		:=	LC1->LC1_BANCO // bco doc
	cNomeArq->JUROS		:=	LC1->LC1_VALJUR // juros
	MsUnlock()
	
	LC1->(Dbskip())
enddo


//devolucoes
DbSelectArea("LC2")
DbSetOrder(1) //LC2_FILIAL+LC2_CLIENTE+LC2_LOJA+LC2_BANCO+LC2_CHEQUE
DbSeek(xFilial("LC2")+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_BCODOC+SE1->E1_NUM)
while LC2->(!eof()) == xFilial("LC2")==LC2->LC2_FILIAL .AND.;
	SE1->E1_CLIENTE==LC2->LC2_CLIENT .AND.;
	SE1->E1_LOJA==LC2->LC2_LOJA .AND.;
	SE1->E1_BCODOC==LC2->LC2_BANCO .AND.;
	SE1->E1_NUM==LC2->LC2_CHEQUE
	
	DbSelectArea("SE1")
	nOrder := indexord()
	nPos   := recno()
	DbSetOrder(2) //E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	DbSeek(xFilial("SE1")+LC2->LC2_CLIENTE+LC2->LC2_LOJA+"DEV"+LC2->LC2_CHEQUE+LC2->LC2_PARCELA+"CH")
	
	Reclock("cNomeArq",.t.)
	//cNomeArq->DATAX		:=	
	//cNomeArq->JUROS		:=	
	//cNomeArq->MULTA		:=	
	cNomeArq->MOTIVO 	:=	"DEV"
	cNomeArq->HISTORICO :=	"Devolvido em " + dtoc(LC2->LC2_DTDIGIT) 
	cNomeArq->BANCO		:=	LC2->LC2_BCODEV
	cNomeArq->AGENCIA	:=	LC2->LC2_AGEDEV
	cNomeArq->CONTA		:=	LC2->LC2_CONDEV
	cNomeArq->VALORRECEB:=  SE1->E1_VALLIQ	
	MsUnlock()
	         
	DbSelectArea("SE1")
	DbSetOrder(nOrder)
	DbGoTo(nPos)
	LC2->(Dbskip())
enddo

DbSelectArea(cAlias)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³08/12/06 ³±±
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
Local aRotina	:= {{OemToAnsi(STR0002), "AxPesqui",0,1}, ;  //"Pesquisar"
	{OemToAnsi(STR0003), "T_ConCr01",0,2}}  //"Consulta "   

Return(aRotina)
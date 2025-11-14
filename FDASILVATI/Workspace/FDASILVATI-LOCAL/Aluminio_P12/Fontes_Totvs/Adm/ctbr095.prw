#Include "CTBR095.Ch"
#Include "PROTHEUS.Ch"

#define TAM_DESCRICAO  50
#define TAM_TIPO		01
#define TAM_DATAL		10
#define TAM_LOTE		06
#define TAM_SUBLOTE	    03
#define TAM_DOC		    06
#define TAM_LINHA			LEN(CT2->CT2_LINHA)
#define TAM_NUMERO		TAM_LOTE+TAM_SUBLOTE+TAM_DOC+TAM_LINHA+3
#define TAM_SEQLAN		LEN(CT2->CT2_SEQLAN)+1
#define TAM_SEQHIST  	03
#define TAM_EMPORI		03
#define TAM_FILORI		03
#define TAM_VALOR		20
#define TAM_TOTAL		161
#define TAM_CONTA      Len(CriaVar("CT1_CONTA"))
#define TAM_CCUSTO     Len(CriaVar("CT3_CUSTO"))
#define TAM_HIST       30 //Len(CriaVar("CT2_HIST"))



// 17/08/2009 -- Filial com mais de 2 caracteres

//Tradução PTG 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR095	³ Autor ³ Cicero J. Silva   	³ Data ³ 14.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao do Relat. Lancamentos por Centro de Custo          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR095()    											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ Nenhum       											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso 	     ³ Generico     											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function CTBR095()

Local aCtbMoeda		:= {}
Local aSetOfBook	:= {}
Local lOk := .T.

Local oReport

Private cPerg  := "CTR095"

If FindFunction("TRepInUse") .And. TRepInUse()

	// Acesso somente pelo SIGACTB                
	If ( !AMIIn(34) ) 
		lOk := .F.
	EndIf

	If ! Pergunte("CTR095", .T. )
		lOk := .F.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se usa Set Of Books -> Conf. da Mascara / Valores   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Ct040Valid(mv_par09)
		lOk := .F.
	Else
		aSetOfBook := CTBSetOf(mv_par09)
	EndIf

	If lOk
		aCtbMoeda  	:= CtbMoeda(mv_par07)
	   If Empty(aCtbMoeda[1])
	      Help(" ",1,"NOMOEDA")
	      lOk := .F.
	   Endif
	Endif

    If lOk
	   oReport := ReportDef(aSetOfBook,aCtbMoeda)
	   oReport:PrintDialog()
	EndIf

Else
	Return CTBR095R3() // Executa versão anterior do fonte
Endif

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ReportDef º Autor ³ Cicero J. Silva    º Data ³  07/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ aSetOfBook - Array de configuracao set of book             º±±
±±º          ³ aCtbMoeda  - Array ref. a moeda solicitada                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef(aSetOfBook,aCtbMoeda)

Local oReport
Local cReport	   := "CTBR095"
Local cSayCusto	   := CtbSayApro("CTT")
Local cMoeda	   := mv_par07

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]

// VERIFICAR A NECESSIDADE
oReport := TReport():New(cReport,STR0006 + Alltrim(cSayCusto),cPerg,{|oReport| ReportPrint(oReport,aSetOfBook,aCtbMoeda)},STR0001+Alltrim(cSayCusto)+STR0002+STR0003)//"Emissao do Relatorio de Lançamentos por "+centro de custo ### "Este programa ira imprimir o Relatorio de Lancamentos por "+centro de custo ### " de acordo com os parametros sugeridos " ### "pelo usuario"
oReport:SetLandScape(.T.)
oReport:SetTotalInLine(.F.)

// Sessao 1
oCcusto := TRSection():New(oReport,STR0032,{"cArqTmp","CTT"},/*aOrder*/,/*lLoadCells*/,/*lLoadOrder*/)	//"Centro de Custo"
TRCell():New(oCcusto,"CCUSTO"   ,"cArqTmp",cSayCusto,/*Picture*/,TAM_CONTA,/*lPixel*/,/*{|| code-block de impressao }*/)//Centro de Custo
TRCell():New(oCcusto,"DESCCUSTO",         ,STR0038  ,/*Picture*/,TAM_DESCRICAO,/*lPixel*/,/*{|| code-block de impressao }*/)//Descricao de Custo

//campos abaixo sao somente para acerto de layout - nao serao impressos
TRCell():New(oCcusto,"XPARTIDA" ,"cArqTmp",STR0039,/*Picture*/,TAM_CONTA,/*lPixel*/	,{|| "" })//Contra Partida
TRCell():New(oCcusto,"TIPO"     ,"cArqTmp",STR0040,/*Picture*/,TAM_TIPO,/*lPixel*/		,{|| "" })//Tipo do Registro (Debito/Credito/Continuacao)
TRCell():New(oCcusto,"NUMERO"   ,         ,STR0041,/*Picture*/,TAM_NUMERO,/*lPixel*/	,{|| "" })//Numero ->LOTE+SUB-LOTE+DOC+LINHA
TRCell():New(oCcusto,"DATAL"    ,"cArqTmp",STR0037,/*Picture*/,TAM_DATAL,/*lPixel*/	,{|| "" })//Data
TRCell():New(oCcusto,"HISTORICO","cArqTmp",STR0042,/*Picture*/,TAM_HIST,/*lPixel*/		,{|| "" })//Historico		
TRCell():New(oCcusto,"VALORLANC","cArqTmp",STR0043,/*Picture*/,TAM_VALOR,/*lPixel*/	,{|| "" })//Valor do lancamento
//
TRCell():New(oCcusto,"SALCCAT",	     	,STR0044,/*Picture*/,TAM_VALOR-1,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")//Saldo atual

TRPosition():New( oCCusto, "CTT", 1, {|| xFilial("CTT") + cArqTMP->CCUSTO})
                                                
oCCusto:Cell("SALCCAT"):HideHeader()
//para nao imprimir os campos abaixo
oCCusto:Cell("XPARTIDA"):HideHeader()
oCCusto:Cell("XPARTIDA"):Hide()
oCCusto:Cell("TIPO"):HideHeader()
oCCusto:Cell("TIPO"):Hide()
oCCusto:Cell("NUMERO"):HideHeader()
oCCusto:Cell("NUMERO"):Hide()
oCCusto:Cell("DATAL"):HideHeader()
oCCusto:Cell("DATAL"):Hide()
oCCusto:Cell("HISTORICO"):HideHeader()
oCCusto:Cell("HISTORICO"):Hide()
oCCusto:Cell("VALORLANC"):HideHeader()
oCCusto:Cell("VALORLANC"):Hide()

// Sessao 2
oSalAnt := TRSection():New(oReport,STR0033,{"cArqTmp"},, .F., .F. )	// Saldo Anterior
//campos abaixo sao somente para acerto de layout - nao serao impressos
TRCell():New(oSalAnt,"CCUSTO"   ,"cArqTmp",cSayCusto,/*Picture*/,TAM_CONTA,/*lPixel*/,/*{|| code-block de impressao }*/)//Centro de Custo
TRCell():New(oSalAnt,"DESCCUSTO",         ,STR0038  ,/*Picture*/,TAM_DESCRICAO,/*lPixel*/,/*{|| code-block de impressao }*/)//Descricao de Custo
TRCell():New(oSalAnt,"XPARTIDA" ,"cArqTmp",STR0039,/*Picture*/,TAM_CONTA,/*lPixel*/	,{|| "" })//Contra Partida
TRCell():New(oSalAnt,"TIPO"     ,"cArqTmp",STR0040,/*Picture*/,TAM_TIPO,/*lPixel*/		,{|| "" })//Tipo do Registro (Debito/Credito/Continuacao)
TRCell():New(oSalAnt,"NUMERO"   ,         ,STR0041,/*Picture*/,TAM_NUMERO,/*lPixel*/	,{|| "" })//Numero ->LOTE+SUB-LOTE+DOC+LINHA
TRCell():New(oSalAnt,"DATAL"    ,"cArqTmp",STR0037,/*Picture*/,TAM_DATAL,/*lPixel*/	,{|| "" })//Data
TRCell():New(oSalAnt,"HISTORICO","cArqTmp",STR0042,/*Picture*/,TAM_HIST,/*lPixel*/		,{|| "" })//Historico		
TRCell():New(oSalAnt,"VALORLANC","cArqTmp",STR0043,/*Picture*/,TAM_VALOR,/*lPixel*/	,{|| "" })//Valor do lancamento
//
TRCell():New(oSalAnt,"LANCANTER",,"",/*Picture*/,TAM_VALOR-1,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT")//"S a l d o  a n t e r i o r  d a  C o n t a  => "

//para nao imprimir os campos abaixo
oSalAnt:Cell("CCUSTO"):HideHeader()
oSalAnt:Cell("CCUSTO"):Hide()
oSalAnt:Cell("DESCCUSTO"):HideHeader()
oSalAnt:Cell("XPARTIDA"):HideHeader()
oSalAnt:Cell("XPARTIDA"):Hide()
oSalAnt:Cell("TIPO"):HideHeader()
oSalAnt:Cell("TIPO"):Hide()
oSalAnt:Cell("NUMERO"):HideHeader()
oSalAnt:Cell("NUMERO"):Hide()
oSalAnt:Cell("DATAL"):HideHeader()
oSalAnt:Cell("DATAL"):Hide()
oSalAnt:Cell("HISTORICO"):HideHeader()
oSalAnt:Cell("HISTORICO"):Hide()
oSalAnt:Cell("VALORLANC"):HideHeader()
oSalAnt:Cell("VALORLANC"):Hide()

// Sessao 3
oLanc := TRSection():New(oReport,STR0034,{"cArqTmp","CTT","CT1"},, .F., .F. )	// "Lancamentos"
TRCell():New(oLanc,"CONTA"    ,"cArqTmp",STR0036,/*Picture*/,TAM_CONTA,/*lPixel*/,/*{|| code-block de impressao }*/)//Codigo da Conta
TRCell():New(oLanc,"DESCRICAO",         ,STR0038,/*Picture*/,TAM_DESCRICAO,/*lPixel*/,/*{|| code-block de impressao }*/)//Descrição
TRCell():New(oLanc,"XPARTIDA" ,"cArqTmp",STR0039,/*Picture*/,TAM_CONTA,/*lPixel*/,/*{|| code-block de impressao }*/)//Contra Partida
TRCell():New(oLanc,"TIPO"     ,"cArqTmp",STR0040,/*Picture*/,TAM_TIPO,/*lPixel*/,/*{|| code-block de impressao }*/)//Tipo do Registro (Debito/Credito/Continuacao)
TRCell():New(oLanc,"NUMERO"   ,         ,STR0041,/*Picture*/,TAM_NUMERO,/*lPixel*/,/*{|| code-block de impressao }*/)//Numero ->LOTE+SUB-LOTE+DOC+LINHA
TRCell():New(oLanc,"DATAL"    ,"cArqTmp",STR0037,/*Picture*/,TAM_DATAL,/*lPixel*/,/*{|| code-block de impressao }*/)//Data
TRCell():New(oLanc,"HISTORICO","cArqTmp",STR0042,/*Picture*/,TAM_HIST,/*lPixel*/,/*{|| code-block de impressao }*/)//Historico		
TRCell():New(oLanc,"VALORLANC","cArqTmp",STR0043,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")//Valor do lancamento
TRCell():New(oLanc,"SALDOSCR" ,"cArqTmp",STR0044,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")//Saldo atual

TRCell():New(oLanc,"LOTE"     ,"cArqTmp",STR0045,/*Picture*/,TAM_LOTE   ,/*lPixel*/,/*{|| code-block de impressao }*/)//Lote
TRCell():New(oLanc,"SUBLOTE"  ,"cArqTmp",STR0046,/*Picture*/,TAM_SUBLOTE,/*lPixel*/,/*{|| code-block de impressao }*/)//Sub-Lote
TRCell():New(oLanc,"DOC"      ,"cArqTmp",STR0047,/*Picture*/,TAM_DOC    ,/*lPixel*/,/*{|| code-block de impressao }*/)//Documento
TRCell():New(oLanc,"LINHA"    ,"cArqTmp",STR0048,/*Picture*/,TAM_LINHA  ,/*lPixel*/,/*{|| code-block de impressao }*/)//Linha
TRCell():New(oLanc,"SEQLAN"   ,"cArqTmp",STR0049,/*Picture*/,TAM_SEQLAN ,/*lPixel*/,/*{|| code-block de impressao }*/)//Sequencia do Lancamento
TRCell():New(oLanc,"SEQHIST"  ,"cArqTmp",STR0050,/*Picture*/,TAM_SEQHIST,/*lPixel*/,/*{|| code-block de impressao }*/)//Seq do Historico
TRCell():New(oLanc,"EMPORI"   ,"cArqTmp",STR0051,/*Picture*/,TAM_EMPORI ,/*lPixel*/,/*{|| code-block de impressao }*/)//Empresa Original
TRCell():New(oLanc,"FILORI"   ,"cArqTmp",STR0052,/*Picture*/,TAM_FILORI ,/*lPixel*/,/*{|| code-block de impressao }*/)//Filial Original

TRPosition():New( oLanc, "CT1", 1, {|| xFilial("CT1") + cArqTMP->CONTA })
TRPosition():New( oLanc, "CTT", 1, {|| xFilial("CTT") + cArqTMP->CCUSTO})
//Ja esta filtrado na secao oCCusto
oLanc:SetNoFilter({'CTT'})          

oLanc:Cell("LOTE"   ):Disable()
oLanc:Cell("SUBLOTE"):Disable()
oLanc:Cell("DOC"    ):Disable()
oLanc:Cell("LINHA"  ):Disable()
oLanc:Cell("SEQLAN" ):Disable()
oLanc:Cell("SEQHIST"):Disable()
oLanc:Cell("EMPORI" ):Disable()
oLanc:Cell("FILORI" ):Disable()

oLanc:SetHeaderPage()

// Sessao 4
oTotais := TRSection():New( oReport,STR0035,,, .F., .F. )		// Total
TRCell():New(oTotais, "QUEBRA"    ,,,/*Picture*/,TAM_TOTAL,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotais, "TOT_CONTA" ,,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT")
TRCell():New(oTotais, "TOT_CCUSTO",,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT")
TRCell():New(oTotais, "TOT_SALDO" ,,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT")
TRCell():New(oTotais, "TOT_GERAL" ,,,/*Picture*/,TAM_VALOR,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT")

oTotais:Cell("QUEBRA"   ):HideHeader()
oTotais:Cell("TOT_CONTA"):HideHeader()
oTotais:Cell("TOT_CCUSTO"):HideHeader()
oTotais:Cell("TOT_SALDO"):HideHeader()
oTotais:Cell("TOT_GERAL" ):HideHeader()
                  
oTotais:Cell("TOT_CONTA" ):Disable()
oTotais:Cell("TOT_CCUSTO"):Disable()
oTotais:Cell("TOT_SALDO" ):Disable()
oTotais:Cell("TOT_GERAL" ):Disable()

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintº Autor ³ Cicero J. Silva    º Data ³  14/07/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Definicao do objeto do relatorio personalizavel e das      º±±
±±º          ³ secoes que serao utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,aSetOfBook,aCtbMoeda)

Local oCcusto   := oReport:Section(1)
Local oSalAnt   := oReport:Section(2)
Local oLanc     := oReport:Section(3)
Local oTotais   := oReport:Section(4)
Local oCompHist := oReport:Section(5)

Local cArqTmp		:= ""
Local cMascara1		:= ""
Local cSepara1		:= ""
Local cMascara2		:= ""
Local cSepara2		:= ""
Local cPicture		:= ""
Local cSayCusto		:= CtbSayApro("CTT")

Local dDataIni		:= mv_par01
Local dDataFim		:= mv_par02
Local cCustoIni		:= mv_par03
Local cCustoFim		:= mv_par04
Local cContaIni		:= mv_par05
Local cContaFIm		:= mv_par06
Local cMoeda		:= mv_par07
Local cSaldo		:= mv_par08
Local lTotalConta  	:= (mv_par12==1)
Local lSalto		:= (mv_par13==1)
Local lImpCCRes		:= (mv_par10==2)
Local lImpCtaRes	:= (mv_par11==2)
Local lFirstCta		:= .T.
Local cDescMoeda	:= Alltrim(aCtbMoeda[2])
Local nDecimais 	:= DecimalCTB(aSetOfBook,cMoeda)
Local cCustoAnt		:= ""
Local cContaAnt     := ""
Local dDataAnt      := ""
Local Titulo		:= ""

Local nTotCta		:= 0
Local nTotCC		:= 0 
Local nSaldoCC		:= 0 
Local nSldCCCta		:= 0 
Local nTotalGeral	:= 0

Local aSaldoCC		:= {}
Local aSldCCCta		:= {}

Local lOk           := .T.
Local cFiltCTT		:=	oCCusto:GetAdvPlExp('CTT')
Local cFiltCT1		:=	oLanc:GetAdvPlExp('CT1')
Private nomeprog	:= "CTBR095"

If oReport:GetOrientation() == 1
	If Aviso(STR0053, STR0054, { STR0055, STR0056 } ) == 2  //"Atencao"##"Este relatorio deve ser emitido em paisagem. Confirma impressão ?"##"Confirma"##"Abandona"
		oReport:CancelPrint()
		Return
	Else
		If Aviso(STR0053, STR0057, { STR0058, STR0059 } ) == 1 //"Atencao"##"Sera excluido as colunas de descricao e historico do relatorio. Confirma Exclusao ?"##"Sim"##"Nao"
			oCCusto:Cell("DESCCUSTO"):disable()
			oCCusto:Cell("HISTORICO"):disable()
			oSalAnt:Cell("DESCCUSTO"):disable()
			oSalAnt:Cell("HISTORICO"):disable()
			oLanc:Cell("DESCRICAO"):disable()
			oLanc:Cell("HISTORICO"):disable()
			oTotais:Cell("QUEBRA"):SetSize(80, .F.)
		EndIf
	EndIf	
EndIf

// Mascara da Conta
If Empty(aSetOfBook[2])
	cMascara1 := GetMv("MV_MASCARA")
Else
	cMascara1	:= RetMasCtb(aSetOfBook[2],@cSepara1)
EndIf

// Mascara do Centro de Custo
If Empty(aSetOfBook[6])
	cMascara2 := GetMv("MV_MASCCUS")
Else
	cMascara2	:= RetMasCtb(aSetOfBook[6],@cSepara2)
EndIf                                                

cPicture 	:= aSetOfBook[4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTBGerLanc(oMeter,oText,oDlg,lEnd,@cArqTmp,cContaIni,cContaFim,cCustoIni,cCustoFim,;
			cMoeda,dDataIni,dDataFim,aSetOfBook,cSaldo,cFiltCTT,cFiltCT1)},;
			STR0018,;		// "Criando Arquivo Temporario..."
			STR0006 + Alltrim(cSayCusto))// "Emissao do Razao"

dbSelectArea("cArqTmp")
dbSetOrder(1)
dbGoTop()
oLanc:SetMeter( RecCount() )

oLanc:NoUserFilter()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se tiver parametrizado com Plano Gerencial, exibe a mensagem³
//³que o Plano Gerencial nao esta disponivel e sai da rotina.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	lOk := .F.
Endif

If lOk            
                                                                               
	Titulo	:=	STR0007	+ Upper(Alltrim(cSayCusto))//"RAZAO POR "
	Titulo  += 	Space(01)+cDescMoeda + space(01)+STR0009 + space(01)+DTOC(dDataIni) +;	// "DE"
				space(01)+STR0010 + space(01)+ DTOC(dDataFim)							// "ATE"
	    
	oReport:SetCustomText({|| CtCGCCabTR(,,,,,dDataFim,titulo,,,,,oReport)} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicia a impressao do relatorio                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oLanc:Init()

	CTT->(dbSetOrder(1))
	
	Do While !Eof() .And. !oLanc:Cancel()

	    oLanc:IncMeter()

	   If oLanc:Cancel()
	   	Exit
	   EndIf        
        
		If !lFirstCta .And. lSalto .And. cCustoAnt <> cArqTmp->CCUSTO // Salta por centro de custo
			oReport:EndPage(.T.) // Quebra direto
		ElseIf !lTotalConta
	  		lFirstCta := .F.
	  	EndIf
        
        //Imprime Section(1)
		If cCustoAnt <> cArqTmp->CCUSTO
			// Calcula o saldo anterior do centro de custo atual
			aSaldoCC	:= SaldTotCT3(cArqTmp->CCUSTO,cArqTmp->CCUSTO,cContaIni,cContaFim,dDataIni,cMoeda,cSaldo)

			If lImpCCRes // Imprime Codigo Reduzido de Centro de Custo
				oCcusto:Cell("CCUSTO"):SetBlock( { || EntidadeCTB(CTT->CTT_RES,0,0,Len(CriaVar("CTT_RES")),.F.,cMascara2,cSepara2,,,,,.F.) } )
			Else                                                                     
				oCcusto:Cell("CCUSTO"):SetBlock( { || EntidadeCTB(cArqTmp->CCUSTO,0,0,Len(CriaVar("CT3_CUSTO")),.F.,cMascara2,cSepara2,,,,,.F.) } )
			Endif                     
	   		oCcusto:Cell("SALCCAT"):SetBlock( { || ValorCTB(aSaldoCC[6],,,TAM_VALOR-3,nDecimais,.T.,,/*cTipo*/,,,,,,,.F.) } )
			oCcusto:Cell("DESCCUSTO"):SetBlock( { || CtbDescMoeda ("CTT->CTT_DESC"+cMoeda) })
        
    	 	nSaldoCC := aSaldoCC[6]

			oCcusto:Init()       
	     	oCcusto:PrintLine()  //Section(1)
	     	oReport:ThinLine()    
		  	oCcusto:Finish()
     	EndIf
        //Imprime Section(2)
      If  lTotalConta .And. (cArqTmp->CCUSTO <> cCustoAnt .Or. cArqTmp->CONTA <> cContaAnt)
			aSldCCCta	:= SaldoCT3(cArqTmp->CONTA,cArqTmp->CCUSTO,dDataIni,cMoeda,cSaldo,,.F.)				
			oSalAnt:Cell("LANCANTER"):SetBlock( { || ValorCTB(aSldCCCta[6],,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.) } )
	  		oSalAnt:Cell("DESCCUSTO"):SetBlock( { || STR0021 })
			nSldCCCta	:= aSldCCCta[6]

			//Se for a primeira conta e totaliza por conta, imprime o saldo anterior do centro 
			//de custo x conta. 
			If lFirstCta
				lFirstCta	:= .F.						
    	    EndIf
	       	oSalAnt:Init()       
	     	oSalAnt:PrintLine()  //Section(1)
	     	oReport:ThinLine()    
		   oSalAnt:Finish()
      EndIf

		//Imprime lancamentos
		dbSelectArea("CT1")
		dbSetOrder(1)
		MsSeek(xFilial()+cArqTmp->CONTA)
		
		// CONTA
		If lImpCtaRes
			oLanc:Cell("CONTA"):SetBlock( { || EntidadeCTB(CT1->CT1_RES,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
		Else
			oLanc:Cell("CONTA"):SetBlock( { || EntidadeCTB(cArqTmp->CONTA,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
		Endif                                       
		oLanc:Cell("DESCRICAO"):SetBlock( { || CtbDescMoeda ("CT1->CT1_DESC"+cMoeda) })

    	// CONTRA PARTIDA
		If lImpCtaRes
			MsSeek(xFilial()+cArqTmp->CONTA)
			oLanc:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(CT1->CT1_RES,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
        Else 
			oLanc:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(cArqTmp->XPARTIDA,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
        EndIf
		oLanc:Cell("XPARTIDA"):SetBlock( { || EntidadeCTB(cArqTmp->XPARTIDA,0,0,20,.F.,cMascara1,cSepara1,,,,,.F.) } )
		oLanc:Cell("NUMERO"):SetBlock( { || cArqTmp->LOTE+cArqTmp->SUBLOTE+cArqTmp->DOC+cArqTmp->LINHA } )
		oLanc:Cell("VALORLANC"):SetBlock( { || TRIM ( ValorCTB(iif(cArqTmp->TIPO='1',-cArqTmp->VALORLANC,cArqTmp->VALORLANC),,,TAM_VALOR-3,nDecimais,.T.,,/*cTipo*/,,,,,,,.F.) ) } )

		If cArqTmp->TIPO == "1"
            nSaldoCC	-= cArqTmp->VALORLANC
            nSldCCCta	-= cArqTmp->VALORLANC 
  		Else
            nSaldoCC	+= cArqTmp->VALORLANC
            nSldCCCta	+= cArqTmp->VALORLANC 	            
        EndIf
		
		If lTotalConta //Se totaliza tambem por conta, imprime o saldo CC x Cta.
  			oLanc:Cell("SALDOSCR"):SetBlock( { || ValorCTB(nSldCCCta,,,TAM_VALOR-3,nDecimais,.T.,,/*cTipo*/,,,,,,,.F.) } )
		Else
			oLanc:Cell("SALDOSCR"):SetBlock( { || ValorCTB(nSaldoCC,,,TAM_VALOR-3,nDecimais,.T.,,/*cTipo*/,,,,,,,.F.) } )
		EndIf

		If cArqTmp->TIPO == "1"
			nTotCta		-=	cArqTmp->VALORLANC
			nTotCC		-=	cArqTmp->VALORLANC
			nTotalGeral -=	cArqTmp->VALORLANC
		Else
			nTotCta		+=  cArqTmp->VALORLANC			
			nTotCC		+=	cArqTmp->VALORLANC	   
			nTotalGeral +=	cArqTmp->VALORLANC 							
		EndIf

    	oLanc:PrintLine() //Section(3)    

		// Procura pelo complemento de historico
		dbSelectArea("CT2")
		dbSetOrder(10)
		If MsSeek(xFilial()+DTOS(cArqTMP->DATAL)+cArqTmp->LOTE+cArqTmp->SUBLOTE+cArqTmp->DOC+cArqTmp->SEQLAN)			
			dbSkip()
			If CT2->CT2_DC == "4"
				While !Eof() .And.;
					    CT2->CT2_FILIAL == xFilial() .And.;
						 CT2->CT2_LOTE   == cArqTMP->LOTE .And.;
						  CT2->CT2_DOC    == cArqTmp->DOC   .And.;
						   CT2->CT2_SEQLAN == cArqTmp->SEQLAN .And.;
						    CT2->CT2_DC     == "4" .And.;
						     DTOS(CT2->CT2_DATA) == DTOS(cArqTmp->DATAL)
					oReport:PrintText(CT2->CT2_LOTE+CT2->CT2_SBLOTE+CT2->CT2_DOC+CT2->CT2_LINHA,oReport:Row(),(oLanc:Cell("NUMERO"):ColPos())-12)
					oReport:PrintText(CT2->CT2_HIST,oReport:Row(),(oLanc:Cell("HISTORICO"):ColPos())-20)
					oReport:SkipLine()
   				
					dbSkip()
				EndDo	
			EndIf	
		EndIf	

		dbSelectArea("cArqTmp")		                                                                  
  		cCustoAnt := cArqTmp->CCUSTO
  		cContaAnt := cArqTmp->CONTA
		dDataAnt  := cArqTmp->DATAL		

		dbSkip()

		//Imprime Section(4)
		If (cArqTmp->CCUSTO <> cCustoAnt .Or. cArqTmp->CONTA <> cContaAnt) // Totaliza tb por Conta

			If lTotalConta // Imprimir total da conta
				oTotais:Cell("QUEBRA"    ):SetBlock( { ||  STR0020 } )
				oTotais:Cell("TOT_CONTA" ):SetBlock( { ||  ValorCTB(nTotCta,,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.) } )        
			   	oTotais:Cell("TOT_SALDO" ):SetBlock( { ||  ValorCtb(nSldCCCta,,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.)} )
			   	oTotais:Init()       
		     	//oReport:ThinLine()
		     	oTotais:Cell("TOT_CONTA" ):Enable()
		     	oTotais:Cell("TOT_SALDO" ):Enable()    
		     	oTotais:PrintLine()
		     	oReport:ThinLine()                    
				oTotais:Cell("TOT_CONTA" ):Disable()
				oTotais:Cell("TOT_SALDO" ):Disable()
				oTotais:Finish()
				nTotCta		:= 0
            	nSldCCCta	:= 0
			EndIf   
            
			If cArqTmp->CCUSTO <> cCustoAnt
				If lImpCCRes // Imprime Codigo Reduzido de Centro de Custo
					CTT->( MsSeek(xFilial()+cCustoAnt) )
					oTotais:Cell("QUEBRA"):SetBlock( { || Upper(AllTrim(STR0017 + cSayCusto)) + " ==>    ( " +;
						EntidadeCTB(CTT->CTT_RES,0,0,Len(CriaVar("CTT_RES")),.F.,cMascara2,cSepara2,,,,,.F.) + " )" } )
				Else                                                                     
					oTotais:Cell("QUEBRA"):SetBlock( { || Upper(AllTrim(STR0017 + cSayCusto)) + " ==>    ( " +;
						EntidadeCTB(cCustoAnt,0,0,Len(CriaVar("CT3_CUSTO")),.F.,cMascara2,cSepara2,,,,,.F.) + " )" } )
				Endif                   
	
				// Imprimir total do ccusto
				oTotais:Cell("TOT_CCUSTO"):SetBlock( { ||  ValorCTB(nTotCC,,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.) } )
	   			oTotais:Cell("TOT_SALDO" ):SetBlock( { ||  ValorCtb(nSaldoCC,,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.)} )
	   	 		oTotais:Init()     
				oTotais:Cell("TOT_CCUSTO"):Enable()
				oTotais:Cell("TOT_SALDO" ):Enable()    
		     	oTotais:PrintLine()
			   oTotais:Finish()
				oTotais:Cell("TOT_CCUSTO"):Disable()
				oTotais:Cell("TOT_SALDO" ):Disable()
				nTotCC   := 0
	         nSaldoCC := 0
			EndIf
				
		EndIf
	    
	EndDo	// Principal
	//IMPRESSAO DO TOTAL GERAL 
	oTotais:Cell("QUEBRA"   ):SetBlock( { || STR0022 } )
	oTotais:Cell("TOT_GERAL"):SetBlock( { ||  ValorCTB(nTotalGeral,,,TAM_VALOR-3,nDecimais,.T.,,,,,,,,,.F.) } )
 	oTotais:Init()       
	oTotais:Cell("TOT_GERAL"):Enable()    
  	oTotais:PrintLine()
	oTotais:Finish()
	
   oLanc:Finish()
EndIf // lOk

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIf	

dbselectArea("CT2") 

Return                                                                          

/*
------------------------------------------------------ RELESE 3 -------------------------------------------------------------------
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBR095R3³ Autor ³ Simone Mie Sato       ³ Data ³ 07.04.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao do Relat. Lancamentos por Centro de Custo          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBR095R3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR095R3()

Local aCtbMoeda		:= {}
Local aSetOfBook	:= {}
Local WnRel			:= "CTBR095"
Local cSayCusto		:= CtbSayApro("CTT")
Local cDesc1		:= STR0001+Alltrim(cSayCusto) 	//"Este programa ira imprimir o Relatorio de Lancamentos por "
Local cDesc2		:= STR0002	//" de acordo com os parametros sugeridos "
Local cDesc3		:= STR0003	//"pelo usuario"
Local cString		:= "CT2"
Local titulo		:= STR0006 + Alltrim(cSayCusto)	//"Emissao do Relatorio de Lançamentos por "
Local lRet			:= .T.
Local nTamLinha		:= 220

Private aReturn		:= { STR0004, 1,STR0005, 2, 2, 1, "", 1 }  //"Zebrado"###"Administracao"
Private nomeprog	:= "CTBR095"
Private aLinha		:= {}
Private nLastKey	:= 0
Private cPerg		:= "CTR095"
Private Tamanho		:= "G"

If ( !AMIIn(34) )		// Acesso somente pelo SIGACTB
	Return
EndIf

If ! Pergunte("CTR095", .T. )
	Return
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01            // da data                               ³
//³ mv_par02            // Ate a data                            ³
//³ mv_par03            // do Centro de Custo                    ³
//³ mv_par04            // Ate Centro de Custo                   ³
//³ mv_par05            // Da Conta                              ³
//³ mv_par06            // Ate a Conta                           ³
//³ mv_par07            // Moeda			                     ³   
//³ mv_par08            // Saldos		                         ³   
//³ mv_par09            // Configuracao de Livros                ³
//³ mv_par10            // Imprime Cod. CCusto(Normal/Reduzido)  ³
//³ mv_par11            // Imprime Cod Cta(Normal / Reduzida)    ³
//³ mv_par12            // Totaliza tb por Conta?                ³
//³ mv_par13            // Salta folha por c.c.?                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey = 27
	Set Filter To
	Return
Endif

If aReturn[4] == 1  // 1=Retrato;2=Paisagem
	Aviso(STR0053, STR0060, { "OK"} )  //"Atencao"##"Este relatorio somente é emitido em modo paisagem."
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se usa Set Of Books -> Conf. da Mascara / Valores   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Ct040Valid(mv_par09)
	lRet := .F.
Else
	aSetOfBook := CTBSetOf(mv_par09)
EndIf

If lRet
	aCtbMoeda  	:= CtbMoeda(mv_par07)
   If Empty(aCtbMoeda[1])
      Help(" ",1,"NOMOEDA")
      lRet := .F.
   Endif
Endif

If !lRet	
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey = 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR095Imp(@lEnd,wnRel,cString,aSetOfBook,Titulo,nTamlinha,aCtbMoeda,cSayCusto)})
Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CTR095Imp ³ Autor ³ Simone Mie Sato       ³ Data ³ 07/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Impressao do Relatorio de Lancam. por Centro de Custo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CTR095Imp(lEnd,WnRel,cString,aSetOfBook,Titulo,nTamlinha,   ³±±
±±³			  ³	aCtbMoeda,cSayCusto)									   ³±±
±±³           ³          												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd       - A‡ao do Codeblock                             ³±±
±±³           ³ wnRel      - Nome do Relatorio                             ³±±
±±³           ³ cString    - Mensagem                                      ³±±
±±³           ³ aSetOfBook - Array de configuracao set of book             ³±±
±±³           ³ Titulo     - Titulo do Relatorio                           ³±±
±±³           ³ nTamLinha  - Tamanho da linha a ser impressa               ³±±
±±³           ³ aCtbMoeda  - Array ref. a moeda solicitada                 ³±±
±±³           ³ cSayCusto  - Nomenclatura utilizada para o Centro de Custo ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTR095Imp(lEnd,WnRel,cString,aSetOfBook,Titulo,nTamlinha,	aCtbMoeda,cSayCusto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local CbTxt
Local cbcont
Local cArqTmp		:= ""
Local Cabec1		:= ""
Local Cabec2		:= ""
Local cMascara1		:= ""
Local cMascara2		:= ""
Local cSepara1		:= ""
Local cSepara2		:= ""
Local cPicture		:= ""
Local cDescMoeda	:= ""
Local cResCC		:= ""      
Local cCustoAnt		:= ""
Local cCodRes		:= ""
Local cNormal		:= ""
Local cCustoIni		:= mv_par03
Local cCustoFim		:= mv_par04
Local cContaIni		:= mv_par05
Local cContaFIm		:= mv_par06
Local cMoeda		:= mv_par07
Local cSaldo		:= mv_par08

Local nDecimais		:= 0 
Local nTotCta		:= 0
Local nTotCC		:= 0 
Local nSaldoCC		:= 0 
Local nSldCCCta		:= 0 
Local nTotalGeral	:= 0

Local dDataIni		:= mv_par01
Local dDataFim		:= mv_par02

Local lSalto		:= Iif(mv_par13==1,.T.,.F.)
Local lImpCCRes		:= Iif(mv_par10==2,.T.,.F.)
Local lImpCtaRes	:= Iif(mv_par11==2,.T.,.F.)
Local lFirstCta		:= .T.

Local aSaldoCC		:= {}
Local aSldCCCta		:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cbtxt				:= SPACE(10)
cbcont				:= 0
li       			:= 80
m_pag    			:= 1

cDescMoeda 	:= Alltrim(aCtbMoeda[2])
nDecimais 	:= DecimalCTB(aSetOfBook,cMoeda)

// Mascara da Conta
If Empty(aSetOfBook[2])
	cMascara1 := GetMv("MV_MASCARA")
Else
	cMascara1	:= RetMasCtb(aSetOfBook[2],@cSepara1)
EndIf
 
// Mascara do Centro de Custo
If Empty(aSetOfBook[6])
	cMascara2 := GetMv("MV_MASCCUS")
Else
	cMascara2	:= RetMasCtb(aSetOfBook[6],@cSepara2)
EndIf                                                

cPicture 	:= aSetOfBook[4]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Titulo do Relatorio                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Titulo	:=	STR0007	+ Upper(Alltrim(cSayCusto))//"RAZAO POR "
Titulo  += 	Space(01)+cDescMoeda + space(01)+STR0009 + space(01)+DTOC(dDataIni) +;	// "DE"
			space(01)+STR0010 + space(01)+ DTOC(dDataFim)							// "ATE"
	
If mv_par06 > "1"
	Titulo += " (" + Tabela("SL", mv_par06, .F.) + ")"
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cabe‡alho                                   							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// C.CUSTO 					- DESCRICAO DO CENTRO DE CUSTO
// CONTA                	  D E S C R I C A O                      		C/PARTIDA				TIPO	NUMERO				DATA		HISTORICO	 				            VALOR DO LANCAMENTO         	SALDO ATUAL"
// XXXXXXXXXXXXXXXXXXXX       XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     
// XXXXXXXXXXXXXXXXXXXX 	  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 	XXXXXXXXXXXXXXXXXXXX	  X  	XXXXXXXXXXXXXXXXX  	99/99/99 	XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX	999,999,999,999.99 	   99,999,999,999,999.99 
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16         17        18        19        20       21        22

#DEFINE 	COL_CONTA  				1
#DEFINE 	COL_DESC				2
#DEFINE 	COL_CONTRA_PARTIDA		3
#DEFINE 	COL_TIPO				4
#DEFINE 	COL_NUMERO			  	5 
#DEFINE 	COL_DATA      			6
#DEFINE 	COL_HISTORICO			7
#DEFINE 	COL_VALORLANC	  		8
#DEFINE 	COL_VLRSALDO 			9
#DEFINE 	TAMANHO_TM       		10           

aColunas := { 000, 027, 073, 099, 105, 128, 140, 180,203,017}

Cabec1 := Iif (cPaisLoc<>"MEX" ,STR0013,STR0027)					// "CONTA                	  D E S C R I C A O                      		C/PARTIDA				TIPO	NUMERO				DATA		HISTORICO	 				            VALOR DO LANCAMENTO         	 SALDO ATUAL"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
			CTBGerLanc(oMeter,oText,oDlg,lEnd,@cArqTmp,cContaIni,cContaFim,cCustoIni,cCustoFim,;
			cMoeda,dDataIni,dDataFim,aSetOfBook,cSaldo)},;
			STR0018,;		// "Criando Arquivo Temporario..."
			STR0006 + Alltrim(cSayCusto))						// "Emissao do Razao"

dbSelectArea("cArqTmp")
dbSetOrder(1)
SetRegua(RecCount())
dbGoTop()

//Se tiver parametrizado com Plano Gerencial, exibe a mensagem que o Plano Gerencial 
//nao esta disponivel e sai da rotina.
If RecCount() == 0 .And. !Empty(aSetOfBook[5])                                       
	dbCloseArea()
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())	
	Return
Endif

While !Eof()

	IF lEnd
		@Prow()+1,0 PSAY STR0015  //"***** CANCELADO PELO OPERADOR *****"
		Exit
	EndIF

	IncRegua()

	// Calcula o saldo anterior do centro de custo atual
	aSaldoCC	:= SaldTotCT3(cArqTmp->CCUSTO,cArqTmp->CCUSTO,cContaIni,cContaFim,dDataIni,cMoeda,cSaldo)

	If li > 56 .Or. lSalto              
		CtCGCCabec(.F.,.T.,.F.,Cabec1,Cabec2,dDataFim,Titulo,.T.,"1",Tamanho)
	EndIf

//	@li, 00 PSAY Replicate("=",nTamLinha)
	li++
	@li,011 PSAY Upper(Alltrim(cSayCusto)) + " - "  		//"CENTRO DE CUSTO - "
	
	dbSelectArea("CTT")
	dbSetOrder(1)
	MsSeek(xFilial()+cArqTMP->CCUSTO)  
	cResCC := CTT->CTT_RES
	
	If lImpCCRes // Imprime Codigo Reduzido de Centro de Custo
		EntidadeCTB(cResCC,li,pcol()+2,20,.F.,cMascara2,cSepara2)
	Else                                                                     
		EntidadeCTB(cArqTmp->CCUSTO,li,pcol()+2,20,.F.,cMascara2,cSepara2)	
	Endif
	
	@ li, pCol()+2 PSAY "- " + CtbDescMoeda("CTT->CTT_DESC"+cMoeda)

	//Saldo anterior do centro de custo => todas as contas do intervalo Conta De / Conta Ate
	ValorCTB(aSaldoCC[6],li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)

	li++
		
	@li, 00 PSAY Replicate("=",nTamLinha)

	nSaldoCC := aSaldoCC[6]                                           	
	
	li ++
	
	dbSelectArea("cArqTmp")		
		
	cCustoAnt := cArqTmp->CCUSTO
	
	While cArqTmp->(!Eof()) .And. cArqTmp->CCUSTO == cCustoAnt
	
		cContaAnt	:= cArqTmp->CONTA
		dDataAnt	:= cArqTmp->DATAL		
		
        lFirstCta	:= .T.
        
		While cArqTmp->(!Eof()) .And. cArqTmp->CCUSTO == cCustoAnt .And. cArqTmp->CONTA == cContaAnt
		
			If li > 56  
				CtCGCCabec(.F.,.T.,.F.,Cabec1,Cabec2,dDataFim,Titulo,.T.,"1",Tamanho)
				li++
			EndIf        
			
			//Se for a primeira conta e totaliza por conta, imprime o saldo anterior do centro 
			//de custo x conta. 
			If mv_par12 == 1 .And. lFirstCta			
				@li, 00 PSAY Replicate("-",nTamLinha)
				li++			
				aSldCCCta	:= SaldoCT3(cArqTmp->CONTA,cArqTmp->CCUSTO,dDataIni,cMoeda,cSaldo,,.F.)				
				@li,aColunas[COL_CONTA] PSAY STR0021  //"S a l d o  a n t e r i o r  d a  C o n t a  => " 				
				ValorCTB(aSldCCCta[6],li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)						
				li++
				@li, 00 PSAY Replicate("-",nTamLinha)				
				lFirstCta	:= .F.						
				li++	                                              				
				nSldCCCta	:= aSldCCCta[6]
            EndIf       

			dbSelectArea("CT1")
			dbSetOrder(1)
			MsSeek(xFilial()+cArqTmp->CONTA)
			
			If lImpCtaRes
				cCodRes := CT1->CT1_RES			
				EntidadeCTB(cCodRes,li,aColunas[COL_CONTA],20,.F.,cMascara1,cSepara1)											
			Else
				EntidadeCTB(cArqTmp->CONTA,li,aColunas[COL_CONTA],20,.F.,cMascara1,cSepara1)							
			Endif                                       
			
			@li,aColunas[COL_DESC] PSAY CtbDescMoeda("CT1->CT1_DESC"+cMoeda)	

			If lImpCtaRes
				dbSelectArea("CT1")
				dbSetOrder(1)
				MsSeek(xFilial()+cArqTmp->XPARTIDA)
				cCodRes := CT1->CT1_RES
				EntidadeCTB(cCodRes,li,aColunas[COL_CONTRA_PARTIDA],20,.F.,;
							cMascara1,cSepara1)				                                     
    		Else
				EntidadeCTB(cArqTmp->XPARTIDA,li,aColunas[COL_CONTRA_PARTIDA],;
							20,.F.,cMascara1,cSepara1)
			EndIf                              

			@li,aColunas[COL_TIPO] PSAY cArqTmp->TIPO		
			@li,aColunas[COL_NUMERO] PSAY cArqTmp->LOTE+cArqTmp->SUBLOTE+cArqTmp->DOC+cArqTmp->LINHA			
			@li,aColunas[COL_DATA] PSAY cArqTmp->DATAL						
			@li,aColunas[COL_HISTORICO] PSAY cArqTmp->HISTORICO                        		
			ValorCTB(iif(cArqTmp->TIPO='1',-cArqTmp->VALORLANC,cArqTmp->VALORLANC),li,aColunas[COL_VALORLANC],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)
			
			If cArqTmp->TIPO == "1"
	            nSaldoCC	-= cArqTmp->VALORLANC
	            nSldCCCta	-= cArqTmp->VALORLANC 
	  		Else
	            nSaldoCC	+= cArqTmp->VALORLANC
	            nSldCCCta	+= cArqTmp->VALORLANC 	            
	        EndIf
                            
			//Se totaliza tambem por conta, imprime o saldo CC x Cta.
			If mv_par12	== 1			
				ValorCTB(nSldCCCta,li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)			
			Else			                    
				ValorCTB(nSaldoCC,li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)			
			EndIf
						
			// Procura pelo complemento de historico
			dbSelectArea("CT2")
			dbSetOrder(10)
			If MsSeek(xFilial()+DTOS(cArqTMP->DATAL)+cArqTmp->LOTE+cArqTmp->SUBLOTE+cArqTmp->DOC+cArqTmp->SEQLAN)			
				dbSkip()
				If CT2->CT2_DC == "4"
					While !Eof() .And. CT2->CT2_FILIAL == xFilial() .And.;
						CT2->CT2_LOTE == cArqTMP->LOTE .And. CT2->CT2_DOC == cArqTmp->DOC .And.;
						CT2->CT2_SEQLAN == cArqTmp->SEQLAN .And. CT2->CT2_DC == "4" .And.;
						DTOS(CT2->CT2_DATA) == DTOS(cArqTmp->DATAL)                        
						li++
						@li,aColunas[COL_NUMERO] 	 PSAY CT2->CT2_LOTE+ CT2->CT2_SBLOTE+ CT2->CT2_DOC+CT2->CT2_LINHA
						@li,aColunas[COL_HISTORICO] PSAY CT2->CT2_HIST
						dbSkip()
					EndDo	
				EndIf	
			EndIf	
				 
			li ++
													
			dbSelectArea("cArqTmp")			

			If li > 56
				CtCGCCabec(.F.,.T.,.F.,Cabec1,Cabec2,dDataFim,Titulo,.T.,"1",Tamanho)
				li++
			EndIf   
			        
			If cArqTmp->TIPO == "1"
				nTotCta		-=	cArqTmp->VALORLANC
				nTotCC		-=	cArqTmp->VALORLANC
				nTotalGeral -=	cArqTmp->VALORLANC 
			Else
				nTotCta		+=  cArqTmp->VALORLANC			
				nTotCC		+=	cArqTmp->VALORLANC	   
				nTotalGeral +=	cArqTmp->VALORLANC 							
			EndIf
			
			dbSelectArea("cArqTmp")
			dDataAnt := cArqTmp->DATAL		
			dbSkip()
		EndDo      	
   
		If mv_par12 == 1	// Totaliza tb por Conta
			@li, 00 PSAY Replicate("-",nTamLinha)
			li++			
			@li,aColunas[COL_CONTA] PSAY STR0020  //"T o t a l  d a  C o n t a  ==> " 
			ValorCTB(nTotCta,li,aColunas[COL_VALORLANC],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)			
			ValorCTB(nSldCCCta,li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)						
			nTotCta		:= 0
			nSldCCCta   := 0 
			li++           			
			@li, 00 PSAY Replicate("-",nTamLinha)
		EndIf	
		dbSelectArea("cArqTmp")
	EndDo	

	If li > 56
		CtCGCCabec(.F.,.T.,.F.,Cabec1,Cabec2,dDataFim,Titulo,.T.,"1",Tamanho)					
		li++
	EndIf   
	
	li++			
	
	@li, 00 PSAY Replicate("=",nTamLinha)
	
	li++	
	
	@li,aColunas[COL_CONTA] PSAY STR0017 + Upper(Alltrim(cSayCusto)) + " ==>    ( "  //"T o t a l  d o  C e n t r o  d e  C u s t o  ==> "     
	
	If lImpCCRes // Se imprime cod. reduzido de Centro de Custo
		dbSelectArea("CTT")
		dbSetOrder(1)
		dbSeek(xFilial()+cCustoAnt)  
		cResCC := CTT->CTT_RES
		EntidadeCTB(Alltrim(cResCC),li,pcol()+2,20,.F.,cMascara2,cSepara2)		
	Else
		EntidadeCTB(Alltrim(cCustoAnt),li,pcol()+2,20,.F.,cMascara2,cSepara2)	
	Endif
	@li,aColunas[COL_CONTRA_PARTIDA] PSAY " )"
	
	ValorCTB(nTotCC,li,aColunas[COL_VALORLANC],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)			
	
	ValorCTB(nSaldoCC,li,aColunas[COL_VLRSALDO],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)				
	
	nSaldoCC	:= 0 			
	nTotCC	:= 0
		
	li++
	@li, 00 PSAY Replicate("=",nTamLinha)
	If lSalto	
		li++
	Else
		li+=2
	EndIf
	
	dbSelectArea("cArqTmp")
EndDo	
//IMPRESSAO DO TOTAL GERAL 
li++		                                     
@li, 00 PSAY Replicate("=",nTamLinha)
li++
@li,aColunas[COL_CONTA] PSAY STR0022 + " ==> "  //"T O T A L   G E R A L  ==> " 
ValorCTB(nTotalGeral,li,aColunas[COL_VALORLANC],aColunas[TAMANHO_TM],nDecimais,.T.,cPicture)				
li++
@li, 00 PSAY Replicate("=",nTamLinha)
li++

If li!= 80 
	roda(cbcont,cbtxt,Tamanho)
EndIf								

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
End

dbSelectArea("cArqTmp")
Set Filter To
dbCloseArea()
If Select("cArqTmp") == 0
	FErase(cArqTmp+GetDBExtension())
	FErase(cArqTmp+OrdBagExt())
EndIf	

dbselectArea("CT2")

MS_FLUSH()          
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CtbGerLanc³ Autor ³ Simone Mie Sato       ³ Data ³ 08/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Cria Arquivo Temporario para imprimir o Rel. Lanc. C.Custo  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CtbGerLanc(oMeter,oText,oDlg,lEnd,cArqTmp,cContaIni,		   ³±±
±±³			  ³cContaFim,cCustoIni,cCustoFim,cMoeda,dDataIni,dDataFim,	   ³±±
±±³			  ³aSetOfBook)						                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³Nome do arquivo temporario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Acao do Codeblock                                  ³±±
±±³           ³ ExpC1 = Arquivo temporario                                 ³±±
±±³           ³ ExpC2 = Conta Inicial                                      ³±±
±±³           ³ ExpC3 = Conta Final                                        ³±±
±±³           ³ ExpC4 = C.Custo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Custo Final                                      ³±±
±±³           ³ ExpC6 = Moeda                                              ³±±
±±³           ³ ExpD1 = Data Inicial                                       ³±±
±±³           ³ ExpD2 = Data Final                                         ³±±
±±³           ³ ExpA1 = Matriz aSetOfBook                                  ³±±
±±³           ³ ExpC7 = Tipo de Saldo                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBGerLanc(oMeter,oText,oDlg,lEnd,cArqTmp,cContaIni,cContaFim,cCustoIni,cCustoFim,;
					cMoeda,dDataIni,dDataFim,aSetOfBook,cSaldo,cFiltCTT,cFiltCT1)
			
Local aTamConta	:= TAMSX3("CT1_CONTA")
Local aTamCusto	:= TAMSX3("CT3_CUSTO")  
Local aTamVal	:= TAMSX3("CT2_VALOR")
Local aCtbMoeda	:= {}
Local aSaveArea := GetArea()
Local aCampos

Local cChave
Local nTamHist	:= Len(CriaVar("CT2_HIST"))
Local nDecimais	:= 0
Local cMensagem		:= STR0030// O plano gerencial nao esta disponivel nesse relatorio. 

// Retorna Decimais
aCtbMoeda := CTbMoeda(cMoeda)
nDecimais := aCtbMoeda[5]

aCampos :={	{ "CCUSTO"		, "C", aTamCusto[1], 0 },;			// Centro de Custo
			{ "CONTA"		, "C", aTamConta[1], 0 },;  		// Codigo da Conta
			{ "XPARTIDA"   	, "C", aTamConta[1], 0 },;			// Contra Partida			
			{ "TIPO"       	, "C", 01			, 0 },;			// Tipo do Registro (Debito/Credito/Continuacao)
			{ "VALORLANC"	, "N", aTamVal[1]+2, nDecimais },;// Valor do Lancamento
			{ "SALDOSCR"	, "N", aTamVal[1]+2	, nDecimais },;	// Saldo
			{ "HISTORICO"	, "C", nTamHist   	, 0 },;			// Historico			
			{ "DATAL"		, "D", 10			, 0 },;			// Data do Lancamento
			{ "LOTE" 		, "C", 06			, 0 },;			// Lote
			{ "SUBLOTE" 	, "C", 03			, 0 },;			// Sub-Lote
			{ "DOC" 		, "C", 06			, 0 },;			// Documento
			{ "LINHA"		, "C", LEN(CT2->CT2_LINHA), 0 },;			// Linha  03
			{ "SEQLAN"		, "C", LEN(CT2->CT2_SEQLAN), 0 },;			// Sequencia do Lancamento  03
			{ "SEQHIST"		, "C", 03			, 0 },;			// Seq do Historico
			{ "EMPORI"		, "C", 02			, 0 },;			// Empresa Original
			{ "FILORI"		, "C", 02			, 0 }}			// Filial Original


If cPaisLoc = "CHI"
	Aadd(aCampos,{"SEGOFI","C",TamSx3("CT2_SEGOFI")[1],0})
EndIf

																	
cArqTmp := CriaTrab(aCampos, .T.)

dbUseArea( .T.,, cArqTmp, "cArqTmp", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice Temporario do Arquivo de Trabalho 1.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave 	:= "CCUSTO+CONTA+DTOS(DATAL)+LOTE+SUBLOTE+DOC+LINHA+EMPORI+FILORI"


IndRegua("cArqTmp",cArqTmp,cChave,,,STR0017)  //"Selecionando Registros..."
dbSelectArea("cArqTmp")
dbSetIndex(cArqTmp+OrdBagExt())
dbSetOrder(1)

If !Empty(aSetOfBook[5])
	MsgAlert(cMensagem)	
	Return
EndIf

CtbGeraLan(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
			cMoeda,dDataIni,dDataFim,aSetOfBook,cSaldo,cFiltCTT,cFiltCT1)        				
			
RestArea(aSaveArea)

Return cArqTmp

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CtbGeraLan³ Autor ³ Simone Mie Sato       ³ Data ³ 08/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Grava registros no arq temporario                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³CtbGeraLan(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,	   ³±±
±±³			  ³	cCustoIni,cCustoFim,cMoeda,dDataIni,dDataFim,aSetOfBook,   ³±±
±±³			  ³	cSaldo)                             				   	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Acao do Codeblock                                  ³±±
±±³           ³ ExpC1 = Arquivo temporario                                 ³±±
±±³           ³ ExpC2 = Conta Inicial                                      ³±±
±±³           ³ ExpC3 = Conta Final                                        ³±±
±±³           ³ ExpC4 = C.Custo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Custo Final                                      ³±±
±±³           ³ ExpC6 = Moeda                                              ³±±
±±³           ³ ExpD1 = Data Inicial                                       ³±±
±±³           ³ ExpD2 = Data Final                                         ³±±
±±³           ³ ExpA1 = Matriz aSetOfBook                                  ³±±
±±³           ³ ExpC7 = Tipo de Saldo                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbGeraLan(oMeter,oText,oDlg,lEnd,cContaIni,cContaFim,cCustoIni,cCustoFim,;
				cMoeda,dDataIni,dDataFim,aSetOfBook,cSaldo,cFiltCTT,cFiltCT1)        								
				
Local aSaveArea := GetArea()
Local nMoeda	:= Val(cMoeda)
Local cChave	:= ""
Local cCustoF	:= cCustoFim
Local cContaF 	:= cContaFim

oMeter:nTotal := CT1->(RecCount())

dbSelectArea("CTT")
dbSetOrder(2)
MSSeek(xFilial()+"2"+cCustoIni,.T.)
	
While !Eof() .And. CTT->CTT_FILIAL == xFilial() .And. CTT->CTT_CUSTO <= cCustoF .And. CTT->CTT_CLASSE == "2"

   // ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   // ³ Obt‚m os d‚bitos ³
   // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cFiltCTT <> Nil .And. !Empty(cFiltCTT)
		DbSelectArea('CTT')
		If !&(cFiltCTT)
			DbSkip()
			Loop
		Endif				
	Endif

	dbSelectArea("CT2")
	dbSetOrder(4)
	MsSeek(xFilial()+CTT->CTT_CUSTO+ DTOS(dDataIni),.t.)
	While !Eof() .and. CT2->CT2_FILIAL == xFilial() .And. ;
		CT2->CT2_CCD == CTT->CTT_CUSTO.And.	;
		CT2->CT2_DATA >= dDataIni .And. CT2->CT2_DATA <= dDataFim 

		If 	CT2->CT2_VALOR == 0 .Or. CT2->CT2_TPSALD != cSaldo .Or. ;
			CT2->CT2_MOEDLC <> cMoeda		
			dbSkip()
			Loop
		EndIf

		If (CT2->CT2_DEBITO < cContaIni 	.Or. CT2->CT2_DEBITO > cContaFim) 	.Or.;
			(CT2->CT2_CCD < cCustoIni 		.Or. CT2->CT2_CCD > cCustoFim) 	
			dbSkip()
			Loop
		Endif
		//Filtra por conta
		If cFiltCT1 <> Nil .And. !Empty(cFiltCT1)
			CT1->(dbSetOrder(1))
			Ct1->(MsSeek(xFilial('CT1')+CT2->CT2_DEBITO))
			If !CT1->(&(cFiltCT1))
				DbSelectArea('CT2')
				dbSetOrder(4)		        
				DbSkip()
				Loop
			Endif				
		Endif

		CtbGrvLanc(cMoeda,cSaldo,"1")

		dbSelectArea("CT2")
		dbSetOrder(4)		        
		dbSkip()
	Enddo
	
   // ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   // ³ Obt‚m os creditos³
   // ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CT2")
	dbSetOrder(5)
	MsSeek(xFilial()+CTT->CTT_CUSTO+ DTOS(dDataIni),.t.)

	While !Eof() .and. CT2->CT2_FILIAL == xFilial() .And. ;
		CT2->CT2_CCC == CTT->CTT_CUSTO .And.	;
		CT2->CT2_DATA >= dDataIni .And. CT2->CT2_DATA <= dDataFim 

		If 	CT2->CT2_VALOR == 0 .Or. CT2->CT2_TPSALD != cSaldo .Or. ;
			CT2->CT2_MOEDLC <> cMoeda				
			dbSkip()
			Loop
		EndIf
          
		If (CT2->CT2_CREDITO < cContaIni .Or. CT2->CT2_CREDITO > cContaFim) .Or.;
			(CT2->CT2_CCC < cCustoIni .Or. CT2->CT2_CCC > cCustoFim)
			dbSkip()
			Loop
		Endif

		//Filtra por conta
		If cFiltCT1 <> Nil .And. !Empty(cFiltCT1)
			CT1->(dbSetOrder(1))
			CT1->(MsSeek(xFilial('CT1')+CT2->CT2_CREDIT))
			If !CT1->(&(cFiltCT1))
				DbSelectArea('CT2')
				dbSetOrder(4)		        
				DbSkip()
				Loop
			Endif				
		Endif


		CtbGrvLanc(cMoeda,cSaldo,"2")
		
		DbSelectArea("CT2")
		dbSetOrder(5)		   
		dbSkip()		
	Enddo

	dbSelectArea("CTT")
	dbSetOrder(2)  
    dbSkip()
EndDo

Return                        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³CtbGrvLanc³ Autor ³ Simone Mie Sato       ³ Data ³ 12/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Grava registros no arquivo temporario.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³CtbGrvLanc(oMeter,oText,oDlg,lEnd,cArqTmp,cContaIni,		   ³±±
±±³			  ³cContaFim,cCustoIni,cCustoFim,cMoeda,dDataIni,dDataFim,	   ³±±
±±³			  ³aSetOfBook)						                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno    ³Nome do arquivo temporario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ SIGACTB                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpO1 = Objeto oMeter                                      ³±±
±±³           ³ ExpO2 = Objeto oText                                       ³±±
±±³           ³ ExpO3 = Objeto oDlg                                        ³±±
±±³           ³ ExpL1 = Acao do Codeblock                                  ³±±
±±³           ³ ExpC1 = Arquivo temporario                                 ³±±
±±³           ³ ExpC2 = Conta Inicial                                      ³±±
±±³           ³ ExpC3 = Conta Final                                        ³±±
±±³           ³ ExpC4 = C.Custo Inicial                                    ³±±
±±³           ³ ExpC5 = C.Custo Final                                      ³±±
±±³           ³ ExpC6 = Moeda                                              ³±±
±±³           ³ ExpD1 = Data Inicial                                       ³±±
±±³           ³ ExpD2 = Data Final                                         ³±±
±±³           ³ ExpA1 = Matriz aSetOfBook                                  ³±±
±±³           ³ ExpC7 = Tipo de Saldo                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbGrvLanc(cMoeda,cSaldo,cTipo)		


Local cConta
Local cContra
Local cCusto

If cTipo == "1"
	cConta 	:= CT2->CT2_DEBITO
	cContra	:= CT2->CT2_CREDIT
	cCusto	:= CT2->CT2_CCD
EndIf	

If cTipo == "2"
	cConta 	:= CT2->CT2_CREDIT
	cContra := CT2->CT2_DEBITO
	cCusto	:= CT2->CT2_CCC
EndIf		           

dbSelectArea("cArqTmp")
dbSetOrder(1)	
RecLock("cArqTmp",.T.)

Replace DATAL		With CT2->CT2_DATA
Replace TIPO		With cTipo
Replace LOTE		With CT2->CT2_LOTE
Replace SUBLOTE		With CT2->CT2_SBLOTE
Replace DOC			With CT2->CT2_DOC
Replace LINHA		With CT2->CT2_LINHA
Replace CONTA		With cConta
Replace XPARTIDA	With cContra
Replace CCUSTO		With cCusto
Replace HISTORICO	With CT2->CT2_HIST
Replace EMPORI		With CT2->CT2_EMPORI
Replace FILORI		With CT2->CT2_FILORI
Replace SEQHIST		With CT2->CT2_SEQHIST
Replace SEQLAN		With CT2->CT2_SEQLAN
Replace VALORLANC	With CT2->CT2_VALOR

If cPaisLoc == "CHI"
	Replace SEGOFI With CT2->CT2_SEGOFI// Correlativo para Chile
EndIf

If CT2->CT2_DC == "3"
	Replace TIPO	With cTipo
Else
	Replace TIPO 	With CT2->CT2_DC
EndIf		
MsUnlock()

Return

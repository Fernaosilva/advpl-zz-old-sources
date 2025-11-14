#INCLUDE "PROTHEUS.CH"
#INCLUDE "ATFR073.CH"  



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFR073   ºAutor  ³Alvaro Camillo Neto º Data ³  04/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatório de Posição Valorizada 12 meses                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ATFR073()
Local oReport
Local lTReport	:= FindFunction("TRepInUse") .And. TRepInUse()
Local lDefTop 	:= IIF( FindFunction("IfDefTopCTB"), IfDefTopCTB(), .F.) // verificar se pode executar query (TOPCONN)
//Inicialização das variáveis Private do Relatório
Private aSelFil		:= {}
Private aSelClass	:= {}
Private lTodasFil	:= .F.
Private cPerg   	:= "AFR073"
Private aPeriodo 	:= {}

CriaSX1(cPerg)

If !lDefTop
	Help("  ",1,"AFR073TOP",,STR0001 ,1,0) //"Função disponível apenas para ambientes TopConnect"
	Return
EndIf

If !lTReport
	Help("  ",1,"AFR073R4",,STR0002,1,0)//"Função disponível apenas TREPORT"
	Return
ENdIf

lRet := Pergunte( cPerg , .T. )


If lRet
	If mv_par20 == 1 .And. Len( aSelFil ) <= 0
		aSelFil := AdmGetFil(@lTodasFil)
		If Len( aSelFil ) <= 0
			Return
		EndIf
	EndIf
	
	If MV_PAR22 <=0 .Or. MV_PAR22 > AtfMoedas()
		Help("  ",1,"AFR073MOE",,STR0003,1,0)//"Moeda não cadastrada no Sistema"
		Return
	EndIf 
	
	If !VldTpSald( MV_PAR24, .T. )
		Return
	EndIf
	
	If MV_PAR02 != FirstDay(MV_PAR02) .Or. MV_PAR03 != LastDay(MV_PAR03)
		Help("  ",1,"AFR073DT",,STR0005,1,0)//"A data inicial deve ser o primeiro dia de um mês e a data final deve ser o ultimo dia de um mês"
		Return
	Else
		aPeriodo := AFR073Per(MV_PAR02,MV_PAR03)
		If Len(aPeriodo) < 2 .Or. Len(aPeriodo)  > 12
			Help("  ",1,"AFR073PER",,STR0006,1,0)//"O intervalo mínimo de datas são 2 meses e o período máximo 12 meses "
			Return
		EndIf
	EndIf 
	
	//Seleciona as classificações patrimoniais 
	If MV_PAR25 == 1 .And. Len( aSelClass ) <= 0  .And. FindFunction("ADMGETCLAS")
		aSelClass := AdmGetClas()
		If Len( aSelClass ) <= 0
			Return
		EndIf 
	EndIf
	
	oReport := ReportDef()
	oReport:PrintDialog()
	
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Alvaro Camillo Neto º Data ³  23/09/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição de layout do relatório analítico                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport
Local oSecBem
Local oSecValores
Local oSecItem
Local oTotBem
Local oTotFilial
Local oTotRelat
Local cReport  := "ATFR073"
Local cTitulo  :=	OemToAnsi(STR0007)//"Posicao Valorizada dos Bens - 12 Meses"
Local cDescri  :=	OemToAnsi(STR0008) + " " + OemToAnsi(STR0009) + " "   	//"Este programa irá  emitir a posição valorizada dos"##"bens em até 12 períodos"
Local aOrd	   := {}
Local bReport  := {|| }
Local cCpoAux  := ""
Local cDescAux := ""
Local cMesAux  := ""
Local nPeriodo := 0
Local cComple  :=  STR0010+ Dtoc(MV_PAR02) + STR0011+ Dtoc(MV_PAR03) +STR0012 + GetMv("MV_MOEDA" + cValtoChar(MV_PAR22))//" Período "##" a "##" na Moeda "
Local nTipoRel		:= MV_PAR01

bReport := { |oReport|	oReport:SetTitle( oReport:Title() + IIF( MV_PAR01 == 1, STR0013,STR0014 ) + cComple ), AF73Print( oReport ) }//" Analítico."##" Sintético."

oReport  := TReport():New( cReport, cTitulo, cPerg, bReport, cDescri )

// Define o tamanho da fonte a ser impressa no relatorio
oReport:nFontBody := 6 

oSecBem := TRSection():New( oReport,  STR0015 )//"Dados do Bem"
TRCell():New( oSecBem, "N3_FILIAL"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecBem, "N3_CBASE"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecBem, "N3_ITEM"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecBem, "N1_DESCRIC"	, "SN1", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.,,,,.T.)
TRCell():New( oSecBem, "N1_CHAPA"	, "SN1", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecBem, "N1_PATRIM"	, "SN1", /*X3Titulo*/, /*Picture*/, 15 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.,,,,.T.)
TRCell():New( oSecBem, "N1_AQUISIC"	, "SN1", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If nTipoRel == 1
	oSecBem:SetHeaderPage(.T.)
EndIf

oSecItem := TRSection():New( oReport, STR0016) // "Períodos"
TRCell():New( oSecItem, "N3_TIPO"		, "SN3", /*X3Titulo*/, /*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecItem, "N3_TPDEPR"		, "SN3", /*X3Titulo*/, /*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecItem, "N3_TPSALDO"	, "SN3", /*X3Titulo*/, /*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oSecItem, "N3_CCONTAB"	, "SN3", STR0017, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)//"Conta Contábil"
TRCell():New( oSecItem, "N3_CUSTBEM"	, "SN3", STR0018, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)//"Centro de Custo"
TRCell():New( oSecItem, "N3_SUBCCON"	, "SN3", STR0019, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)//"Item Contábil"
TRCell():New( oSecItem, "N3_CLVLCON"	, "SN3", STR0045, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)//"Classe de Valor"
If nTipoRel == 1
	oSecItem:SetHeaderPage(.T.)
EndIf
//Seção dos períodos
oSecValores := TRSection():New( oReport, STR0020) // "Valores"
TRCell():New( oSecValores, "VL"		, "", "-", /*Picture*/, 2 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,0,.T.)
//   New(oParent,cName,cAlias,cTitle,cPicture,nSize,lPixel,bBlock,cAlign,lLineBreak,cHeaderAlign,lCellBreak,nColSpace,lAutoSize,nClrBack,nClrFore,lBold)

//Criação dos campos de período
For nPeriodo := 1 to Len(aPeriodo)
	cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
	cMesAux  := Alltrim( MesExtenso( Month(aPeriodo[nPeriodo][2]) ) )
	cDescAux := Left(cMesAux,3) + "/"+cValToChar(Year(aPeriodo[nPeriodo][2]))
	TRCell():New( oSecValores, cCpoAux , "", cDescAux, PesqPict("SN3","N3_VORIG1" ,19,1) /*Picture*/, 19 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,0,.T.)
	oSecValores:Cell(cCpoAux):SetHeaderAlign("RIGHT")
Next nX
oSecValores:SetHeaderPage(.T.)

oTotItem  := TRSection():New( oReport, STR0021 ) // "Texto Total Geral"
TRCell():New( oTotItem, "TEXTO"	, "", ""  /*X3Titulo*/, "" /*Picture*/, 30 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotItem, "N3_FILIAL"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotItem, "N3_CBASE"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotItem, "N3_ITEM"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
If nTipoRel == 1
	oTotItem:SetHeaderSection(.F.) 
Else
	oTotItem:SetHeaderPage(.T.)
EndIf
oTotItem:SetLeftMargin(7)

oTotBem  := TRSection():New( oReport, STR0022 ) // "Texto Total Geral"
TRCell():New( oTotBem, "TEXTO"	, "", ""  /*X3Titulo*/, "" /*Picture*/, 30 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotBem, "N3_FILIAL"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotBem, "N3_CBASE"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotBem, "N1_DESCRIC"	, "SN1", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,.T.,,,,.T.)
oTotBem:SetHeaderSection(.F.)
oTotBem:SetLeftMargin(7)

oTotFilial  := TRSection():New( oReport, STR0023 ) // "Texto Total Geral"
TRCell():New( oTotFilial, "TEXTO"	, "", ""  /*X3Titulo*/, "" /*Picture*/, 30 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotFilial, "N3_FILIAL"	, "SN3", /*X3Titulo*/, /*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New( oTotFilial, "M0_FILIAL"	, "SM0", /*X3Titulo*/, /*Picture*/, 200/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
oTotFilial:SetHeaderSection(.F.)
oTotFilial:SetLeftMargin(7)

oTotRelat  := TRSection():New( oReport, STR0024 ) // "Total Geral Relatorio"
TRCell():New( oTotRelat, "TEXTO"	, "", ""  /*X3Titulo*/, "" /*Picture*/, 30 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
oTotRelat:SetHeaderSection(.F.)
oTotRelat:SetLeftMargin(7)

oSecValores:SetColSpace(0)
oReport:SetLandScape()
oReport:DisableOrientation()
oReport:ParamReadOnly()

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF73Print ºAutor  ³Microsiga           º Data ³  04/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de impressão do relatório                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AF73Print( oReport )
Local oSecBem		:= oReport:Section(1)
Local oSecItem		:= oReport:Section(2)
Local oSecValores	:= oReport:Section(3)
Local oTotItem		:= oReport:Section(4)
Local oTotBem		:= oReport:Section(5)
Local oTotFilial	:= oReport:Section(6)
Local oTotRelat		:= oReport:Section(7)


Local oMeter
Local oText
Local oDlg
Local lEnd
Local cAliasQry 	:= GetNextAlias()
Local nTipoRel		:= MV_PAR01
Local cGrupoIni		:= MV_PAR04
Local cGrupoFim		:= MV_PAR05
Local cBemIni   	:= MV_PAR06
Local cItemIni  	:= MV_PAR07
Local cBemFim   	:= MV_PAR08
Local cItemFim  	:= MV_PAR09
Local dAquIni		:= MV_PAR10
Local dAquFim   	:= MV_PAR11
Local cContaIni 	:= MV_PAR12
Local cContaFim 	:= MV_PAR13
Local cCCIni   		:= MV_PAR14
Local cCCFim   		:= MV_PAR15
Local cItCtbIni		:= MV_PAR16
Local cItCtbFim		:= MV_PAR17
Local cClvlIni		:= MV_PAR18
Local cClVlFim		:= MV_PAR19
Local nTipoTotal	:= MV_PAR21
Local cMoeda		:= StrZero(MV_PAR22,2)
Local nEntidade		:= MV_PAR23
Local cTipoSLD		:= MV_PAR24
Local aTipo			:= {}
Local cDescTipo		:= ""
Local cDescSld 		:= ""
Local cTipDepr 		:= ""
Local cDescMet		:= ""
Local nPeriodo		:= 0
Local nValor        := 0
Local aValores 	 	:= {}
Local aVlrOriginal 	:= {}
Local aDepMensal 	:= {}
Local aBaixa 		:= {}
Local aAmpliacao 	:= {}
Local aDepAcm		:= {}
Local aResid		:= {}
/* projeto argentina */
Local aCorrMens		:= {}
Local aCorrAcum		:= {}
Local aCorDepAcum	:= {}
Local aCorDepMen	:= {}
Local lCalcCorr		:= .F.
/* projeto argentina */
Local cTipo 		:= ""
Local cTpSaldo		:=""
Local cFilBem		:= ""
Local cCodBase		:= ""
Local cItem 		:= ""
Local cMoedaBem		:= ""
Local aTBemFis		:= Array(Len(aPeriodo))
Local aTBemGer		:= Array(Len(aPeriodo))
Local aTBemInc		:= Array(Len(aPeriodo))
Local aTItemFis		:= Array(Len(aPeriodo))
Local aTItemGer		:= Array(Len(aPeriodo))
Local aTItemInc		:= Array(Len(aPeriodo))
Local aTFilFis		:= Array(Len(aPeriodo))
Local aTFilGer		:= Array(Len(aPeriodo))
Local aTFilInc		:= Array(Len(aPeriodo))
Local aTRelFis		:= Array(Len(aPeriodo))
Local aTRelGer		:= Array(Len(aPeriodo))
Local aTRelInc		:= Array(Len(aPeriodo))
Local cTipoFiscal	:= ATFXTpBem(1)
Local cTipoGerenc   := ATFXTpBem(2)
Local cTipoIncent	:= ATFXTpBem(3)
Local nPerValor		:= 0
Local lRealProv	:= .F.

If nTipoTotal == 1 //Fiscal
	aTipo := ATFXTpBem(1,.T.)
ElseIf nTipoTotal == 2 //Gerencial
	aTipo := ATFXTpBem(2,.T.)
ElseIf nTipoTotal == 3 //Incentivada
	aTipo := ATFXTpBem(3,.T.)
EndIf

/*
 * Verificação do campo para ativos de custo de provisão
 */
If Select("SN3") == 0
	DbSelectArea("SN3")
EndIf
lRealProv := SN3->(FieldPos("N3_ATFCPR")) > 0 .AND. MV_PAR26 == 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Arquivo Temporario para Impressao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgMeter({|	oMeter, oText, oDlg, lEnd | ;
ATFGERCOMP(oMeter,oText,oDlg,lEnd,cAliasQry,dAquIni,dAquFim,aPeriodo,cBemIni,cBemFim,cItemIni,cItemFim,cContaIni,cContaFim,;
cCCIni,cCCFim,cItCtbIni,cItCtbFim,cClvlIni,cClVlFim,cGrupoIni,cGrupoFim,cMoeda,aSelFil,lTodasFil,Nil,Nil,aTipo,Nil,Nil,nEntidade,cTipoSLD,aSelClass,lRealProv) },;
OemToAnsi(OemToAnsi(STR0026)),;//"Criando Arquivo Temporário..."
OemToAnsi(STR0027))//"Posicao Valorizada dos Bens 12 Meses"

// Orderna de acordo com a Ordem do relatorio
(cAliasQry)->(dbGoTop())
If (cAliasQry)->(EOF())
	Help("  ",1,"AFR073NOD",,STR0028,1,0)//"Não há dados, verificar parametros do relatório"
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ¿
//³Estrutura do Arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ Ù
/*
FILIAL CBASE ITEM MOEDA CLASSIF TIPO DESC_SINT AQUISIC DTBAIXA DTINIPER DTFIMPER PERIODO CHAPA GRUPO CONTA CCUSTO SUBCTA CLVL SEQ SEQREAV FLAGBAIXA TPSALDO QUANTD
ORIGINAL AMPLIACAO ATUALIZ DEPRECACM DEPRECMES	RESIDUAL CORRECACM CORDEPACM VLBAIXAS
*/

//Impressão da folha de Legenda
AFR073LEG(oReport)
                  
lCalcCorr := ((GetNewPar( "MV_CORREC", "N" ) == "S") .And. cPaisLoc $ "ARG|CHI")

aFill(aTRelFis,0)
aFill(aTRelGer,0)
aFill(aTRelInc,0)

While (cAliasQry)->(!EOF()) .And. !oReport:Cancel()
	//Dados do Bem
	cFilBem	:= (cAliasQry)->FILIAL
	aFill(aTFilFis,0)
	aFill(aTFilGer,0)
	aFill(aTFilInc,0)
	While (cAliasQry)->(!EOF()) .And. (cAliasQry)->(FILIAL) == cFilBem .And. !oReport:Cancel()
		cCodBase:= (cAliasQry)->CBASE
		cDescr	:= (cAliasQry)->DESC_SINT
		aFill(aTBemFis,0)
		aFill(aTBemGer,0)
		aFill(aTBemInc,0)
		
		While (cAliasQry)->(!EOF()) .And. (cAliasQry)->(FILIAL+CBASE) == cFilBem+cCodBase .And. !oReport:Cancel()
			If nTipoRel == 1 // Analitico
				oSecBem:Init()
				oSecBem:Cell("N3_FILIAL"):SetValue( (cAliasQry)->FILIAL  )
				oSecBem:Cell("N3_CBASE"):SetValue( (cAliasQry)->CBASE  )
				oSecBem:Cell("N3_ITEM"):SetValue( (cAliasQry)->ITEM  )
				oSecBem:Cell("N1_PATRIM"):SetValue( X3COMBO('N1_PATRIM',(cAliasQry)->CLASSIF)    )
				oSecBem:Cell("N1_DESCRIC"):SetValue((cAliasQry)->DESC_SINT  )
				oSecBem:Cell("N1_AQUISIC"):SetValue( (cAliasQry)->AQUISIC  )
				oSecBem:Cell("N1_CHAPA"):SetValue( (cAliasQry)->CHAPA  )
				oSecBem:PrintLine()
				oSecBem:Finish()
			EndIf
			
			cItem 	:= (cAliasQry)->ITEM
			aFill(aTItemFis,0)
			aFill(aTItemGer,0)
			aFill(aTItemInc,0)
			
			While (cAliasQry)->(!EOF()) .And. (cAliasQry)->(FILIAL+CBASE+ITEM) == cFilBem+cCodBase+cItem .And. !oReport:Cancel()
				aValores 	 := {}
				aVlrOriginal := {}
				aDepMensal 	 := {}
				aBaixa 		 := {}
				aAmpliacao 	 := {}
				aDepAcm		 := {}
				aResid		 := {}
				/* projeto argentina */
				aCorrMens	 := {}
				aCorrAcum 	 := {}
				aCorDepAcum	 := {}
				aCorDepMen	 := {}
				/* projeto argentina */
				
				cTipo 	:= (cAliasQry)->TIPO
				cMoedaBem	:= (cAliasQry)->MOEDA
				cTpSaldo:= (cAliasQry)->TPSALDO
				cSeq	:= (cAliasQry)->SEQ
				cSeqReav:= (cAliasQry)->SEQREAV
				If nTipoRel == 1 // Analitico
					SX5->(MsSeek(xFilial("SX5") + "G1"+ (cAliasQry)->TIPO ))
					cDescTipo := Alltrim(SX5->(X5Descri()))
					SX5->(MsSeek(xFilial("SX5") + "SL"+ IIF(Empty(cTpSaldo),'1',cTpSaldo) ))
					cDescSld := Alltrim(SX5->(X5Descri()))
					cTipDepr := IIF(Empty((cAliasQry)->TPDEPR), '1', (cAliasQry)->TPDEPR)
					cDescMet := AllTrim(GetAdvFVal("SN0","N0_DESC01", xFilial("SN0") +'04'+ cTipDepr ,1))
					
					oSecItem:Init()
					oSecItem:Cell("N3_TIPO"):SetValue( AllTrim((cAliasQry)->TIPO) + " - " + cDescTipo )
					oSecItem:Cell("N3_TPDEPR"):SetValue(cTipDepr +" - " + cDescMet  )
					oSecItem:Cell("N3_TPSALDO"):SetValue(cTpSaldo +" - "+ cDescSld )
					oSecItem:Cell("N3_CCONTAB"):SetValue( (cAliasQry)->CONTA  )
					oSecItem:Cell("N3_CUSTBEM"):SetValue((cAliasQry)->CCUSTO  )
					oSecItem:Cell("N3_SUBCCON"):SetValue((cAliasQry)->SUBCTA  )
					oSecItem:Cell("N3_CLVLCON"):SetValue((cAliasQry)->CLVL  )
					oSecItem:PrintLine()
					oSecItem:Finish()
				EndIf

				While (cAliasQry)->(!EOF()) .And. (cAliasQry)->(FILIAL+CBASE+ITEM+TIPO+MOEDA+TPSALDO+SEQ+SEQREAV) == cFilBem+cCodBase+cItem+cTipo+cMoedaBem+cTpSaldo+cSeq+cSeqReav .And. !oReport:Cancel()
					nPerValor 		 := Val((cAliasQry)->PERIODO)
					aAdd(aVlrOriginal,(cAliasQry)->ORIGINAL )
					aAdd(aDepMensal	 ,(cAliasQry)->DEPRECMES )
					aAdd(aBaixa		 ,(cAliasQry)->VLBAIXAS  )
					aAdd(aAmpliacao  ,(cAliasQry)->AMPLIACAO )
					aAdd(aDepAcm	 ,(cAliasQry)->DEPRECACM )
					aAdd(aResid		 ,(cAliasQry)->RESIDUAL  )
					/* projeto argentina */
					If lCalcCorr
						Aadd(aCorrMens	 ,(cAliasQry)->CORREMENS )
						Aadd(aCorrAcum	 ,(cAliasQry)->CORRECACM )
						Aadd(aCorDepMen  ,(cAliasQry)->CORDEPMEN )
						Aadd(aCorDepAcum ,(cAliasQry)->CORDEPACM )
					Endif
					/* projeto argentina */

					If Alltrim((cAliasQry)->TIPO)  $ cTipoFiscal
						If Alltrim( (cAliasQry)->TIPO ) == '05' // Reavaliação Negativa
							aTItemFis[nPerValor]		-= (cAliasQry)->RESIDUAL
							aTBemFis[nPerValor]		-= (cAliasQry)->RESIDUAL
							aTFilFis[nPerValor]		-= (cAliasQry)->RESIDUAL
							aTRelFis[nPerValor]		-= (cAliasQry)->RESIDUAL
						Else
							aTItemFis[nPerValor]		+= (cAliasQry)->RESIDUAL
							aTBemFis[nPerValor]		+= (cAliasQry)->RESIDUAL
							aTFilFis[nPerValor]		+= (cAliasQry)->RESIDUAL
							aTRelFis[nPerValor]		+= (cAliasQry)->RESIDUAL
						EndIf
					ElseIf Alltrim((cAliasQry)->TIPO)  $ cTipoGerenc
						aTItemGer[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTBemGer[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTFilGer[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTRelGer[nPerValor]		+= (cAliasQry)->RESIDUAL
					ElseIf Alltrim((cAliasQry)->TIPO)  $ cTipoIncent
						aTItemInc[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTBemInc[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTFilInc[nPerValor]		+= (cAliasQry)->RESIDUAL
						aTRelInc[nPerValor]		+= (cAliasQry)->RESIDUAL
					EndIf
					
					(cAliasQry)->(dbSkip())
				EndDo
				/* projeto argentina */
				If lCalcCorr
	 				aValores := {aVlrOriginal,aDepMensal,aBaixa,aAmpliacao,aDepAcm,aCorrMens,aCorrAcum,aCorDepMen,aCorDepAcum,aResid}
	 			Else
	 				aValores := {aVlrOriginal,aDepMensal,aBaixa,aAmpliacao,aDepAcm,aResid}
	 			Endif
				/* projeto argentina */
				If nTipoRel == 1 // Analitico
					For nValor:= 1 to Len(aValores)
						oSecValores:Init()
						aValorPer := aValores[nValor]
						oSecValores:Cell("VL"):SetValue( cValtoChar(nValor) )
						For nPeriodo := 1 to Len(aValorPer)
							cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
							oSecValores:Cell(cCpoAux):SetValue(aValorPer[nPeriodo])
						Next nPeriodo
						oSecValores:PrintLine()
						oSecValores:Finish()
					Next nValor
				EndIf
			EndDo
			
			//Totalizador por Item do Bem
			If nTipoRel == 1 // Analitico
				If (cAliasQry)->(FILIAL+CBASE+ITEM) != cFilBem+cCodBase+cItem
					oReport:SkipLine()
					oReport:ThinLine()
					
					oTotItem:Init()
					oTotItem:Cell("TEXTO"):SetValue(STR0029)//"Total Residual do Item do Bem "
					oTotItem:Cell("N3_FILIAL"):SetValue( cFilBem  )
					oTotItem:Cell("N3_CBASE"):SetValue( cCodBase )
					oTotItem:Cell("N3_ITEM"):SetValue( cItem  )
					oTotItem:PrintLine()
					oTotItem:Finish()
					
					For nValor:= 1 to 3
						aValorPer := {}
						
						If nValor == 1 .And.(nTipoTotal == 1 .Or. nTipoTotal == 4) //Fiscal
							aValorPer := aTItemFis
							cTotVL	  := "F"
						ElseIf nValor == 2 .And. (nTipoTotal == 2 .Or. nTipoTotal == 4) //Gerencial
							aValorPer := aTItemGer
							cTotVL	  := "G"
						ElseIf nValor == 3 .And. (nTipoTotal == 3 .Or. nTipoTotal == 4) //Incentivada
							aValorPer := aTItemInc
							cTotVL	  := "I"
						EndIf
						
						If !Empty(aValorPer)
							oSecValores:Init()
							oSecValores:Cell("VL"):SetValue( cTotVL )
							For nPeriodo := 1 to Len(aValorPer)
								cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
								oSecValores:Cell(cCpoAux):SetValue(aValorPer[nPeriodo])
							Next nPeriodo
							oSecValores:PrintLine()
							oSecValores:Finish()
						EndIf
					Next nValor
					oReport:SkipLine()
					oReport:ThinLine()
				EndIf
			EndIf
		EndDo
		//Totalizador por CBASE
		If (cAliasQry)->(FILIAL+CBASE) != cFilBem+cCodBase
			oTotBem:Init()
			oTotBem:Cell("TEXTO"):SetValue(STR0030)//"Total Residual do Código Base"
			oTotBem:Cell("N3_FILIAL"):SetValue( cFilBem  )
			oTotBem:Cell("N3_CBASE"):SetValue( cCodBase )
			oTotBem:Cell("N1_DESCRIC"):SetValue( cDescr )
			oTotBem:PrintLine()
			oTotBem:Finish()
			
			For nValor:= 1 to 3
				aValorPer := {}
				
				If nValor == 1 .And.(nTipoTotal == 1 .Or. nTipoTotal == 4) //Fiscal
					aValorPer := aTBemFis
					cTotVL	  := "F"
				ElseIf nValor == 2 .And. (nTipoTotal == 2 .Or. nTipoTotal == 4) //Gerencial
					aValorPer := aTBemGer
					cTotVL	  := "G"
				ElseIf nValor == 3 .And. (nTipoTotal == 3 .Or. nTipoTotal == 4) //Incentivada
					aValorPer := aTBemInc
					cTotVL	  := "I"
				EndIf
				
				If !Empty(aValorPer)
					oSecValores:Init()
					oSecValores:Cell("VL"):SetValue( cTotVL )
					For nPeriodo := 1 to Len(aValorPer)
						cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
						oSecValores:Cell(cCpoAux):SetValue(aValorPer[nPeriodo])
					Next nPeriodo
					oSecValores:PrintLine()
					oSecValores:Finish()
				EndIf
			Next nValor
			oReport:SkipLine()
			oReport:ThinLine()
		EndIf
	EndDo
	//Totalizador por Filial
	If (cAliasQry)->(FILIAL) != cFilBem
		cDescrFil:= GetAdvFval("SM0","M0_FILIAL",cEmpAnt + cFilBem )
		oTotFilial:Init()
		oTotFilial:Cell("TEXTO"):SetValue(STR0031)//"Total Residual da Filial "
		oTotFilial:Cell("N3_FILIAL"):SetValue( cFilBem  )
		oTotFilial:Cell("M0_FILIAL"):SetValue( cDescrFil )
		oTotFilial:PrintLine()
		oTotFilial:Finish()
		
		For nValor:= 1 to 3
			aValorPer := {}
			
			If nValor == 1 .And.(nTipoTotal == 1 .Or. nTipoTotal == 4) //Fiscal
				aValorPer := aTFilFis
				cTotVL	  := "F"
			ElseIf nValor == 2 .And. (nTipoTotal == 2 .Or. nTipoTotal == 4) //Gerencial
				aValorPer := aTFilGer
				cTotVL	  := "G"
			ElseIf nValor == 3 .And. (nTipoTotal == 3 .Or. nTipoTotal == 4) //Incentivada
				aValorPer := aTFilInc
				cTotVL	  := "I"
			EndIf
			
			If !Empty(aValorPer)
				oSecValores:Init()
				oSecValores:Cell("VL"):SetValue( cTotVL )
				For nPeriodo := 1 to Len(aValorPer)
					cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
					oSecValores:Cell(cCpoAux):SetValue(aValorPer[nPeriodo])
				Next nPeriodo
				oSecValores:PrintLine()
				oSecValores:Finish()
			EndIf
		Next nValor
		oReport:SkipLine()
		oReport:ThinLine()
	EndIf
EndDo

//Totalizador
oTotRelat:Init()
oTotRelat:Cell("TEXTO"):SetValue(STR0032)//"Total Residual do Relatório "
oTotRelat:PrintLine()
oTotRelat:Finish()

For nValor:= 1 to 3
	aValorPer := {}
	
	If nValor == 1 .And.(nTipoTotal == 1 .Or. nTipoTotal == 4) //Fiscal
		aValorPer := aTRelFis
		cTotVL	  := "F"
	ElseIf nValor == 2 .And. (nTipoTotal == 2 .Or. nTipoTotal == 4) //Gerencial
		aValorPer := aTRelGer
		cTotVL	  := "G"
	ElseIf nValor == 3 .And. (nTipoTotal == 3 .Or. nTipoTotal == 4) //Incentivada
		aValorPer := aTRelInc
		cTotVL	  := "I"
	EndIf
	
	If !Empty(aValorPer)
		oSecValores:Init()
		oSecValores:Cell("VL"):SetValue( cTotVL )
		For nPeriodo := 1 to Len(aValorPer)
			cCpoAux  := "VLPER" + STRZERO(nPeriodo,2)
			oSecValores:Cell(cCpoAux):SetValue(aValorPer[nPeriodo])
		Next nPeriodo
		oSecValores:PrintLine()
		oSecValores:Finish()
	EndIf
Next nValor
oReport:SkipLine()
oReport:ThinLine()


(cAliasQry)->(dbCloseArea())
MSErase(cAliasQry)

Return
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFR073LEG ºAutor  ³Microsiga           º Data ³  04/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime folha de legenda                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AFR073LEG(oReport)

oReport:SkipLine()
oReport:SkipLine()
oReport:SkipLine()

oReport:PrintText( STR0033 )//"Abreviações do Relatório :"

oReport:SkipLine()
oReport:ThinLine()

If MV_PAR01 == 1
	oReport:PrintText(STR0034 )// "Legenda da seção de valores :"
	
	oReport:PrintText( STR0035 )//"1 - Valor Original "
	oReport:PrintText(STR0036  )//"2 - Depreciação Mensal "
	oReport:PrintText( STR0037 )//"3 - Baixa "
	oReport:PrintText( STR0038 )//"4 - Ampliação "
	oReport:PrintText( STR0039 )//"5 - Depreciação Acumulada "
	If (GetNewPar( "MV_CORREC", "N" ) == "S") .And. cPaisLoc $ "ARG|CHI"
		oReport:PrintText( STR0046 )		//"6 - Correção mensal"
		oReport:PrintText( STR0047 )		//"7 - Correção acumulada"
		oReport:PrintText( STR0048 )		//"8 - Correção mensal da depreciação"
		oReport:PrintText( STR0049 )		//"9 - Correção acumulada da depreciação"
		oReport:PrintText( "10- " + AllTrim(STR0040))	//"Valor Residual do Bem"
	Else
		oReport:PrintText( "6 - " + AllTrim(STR0040))	//"Valor Residual do Bem"
	Endif
	oReport:SkipLine()
	oReport:ThinLine()
EndIf

oReport:PrintText( STR0041 )//"Legenda da seção de totais :"
oReport:PrintText( STR0042 )//"F - Valor residual Fiscal "
oReport:PrintText(STR0043  )// "G - Valor residual Gerencial "
oReport:PrintText( STR0044 )//"I - Valor residual Incentivado"

oReport:SkipLine()
oReport:ThinLine()

oReport:EndPage()
oReport:StartPage()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AFR073Per ºAutor  ³Alvaro Camillo Neto º Data ³  04/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AFR073Per(dDataIni,dDataFim)
Local aPeriodo := {}
Local dDataAux := FirstDay(dDataIni)

While dDataAux <= LastDay(dDataFim)
	aAdd(aPeriodo,{FirstDay(dDataAux),LastDay(dDataAux)})
	dDataAux := LastDay(dDataAux)+1
EndDo


Return aPeriodo

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CriaSX1 ºAutor  ³Alvaro Camillo Neto   º Data ³  04/04/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Adiciona uma pergunta para o acrescimo de pesquisa por     º±±
±±º          ³ Filiais                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ATFR073                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaSX1(cPerg)
Local aHelpPor := {}
Local aHelpEng := {}
Local aHelpSpa := {}
Local aArea	:= GetArea() 
Local lExistSN0 := IIf(FindFunction("ATFEXSTPTR"),ATFEXSTPTR(),.F.) 


aHelpPor := {"Identifica o tipo do relatório, ","caso indicado sintetico serão impressos"," somente os totais divididos por ","código base, caso contrário o ","relatório é impresso de forma completa"," (detalhando os dados do bem)."}
aHelpSpa := {"Identifica el tipo de informe. Si"," indica sintetico, se imprimiran solo"," los totales divididos por codigo ","base; en caso contrario, se ","imprime el informe de forma completa"," (con detalles de los datos del bien)."}
aHelpEng := {"Identifies the report type. If"," summarized, only totals divided by base ","code are printed. Otherwise, the ","full report is printed ","(detailing asset information)."}
PutSX1(cPerg,"01","Tipo de Relatório?" , "¿Tipo de Informe ?", "Report Type ?","mv_ch1","N",1,0,1,"C","","","","","mv_par01","Analitico","Analitico","Detailed","","Sintético","Sintetico","Summarized","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
//
aHelpPor := {"Informe a data inicial "}
aHelpSpa := {"Informe la fecha inicial "}
aHelpEng := {"Enter start date    "}
PutSX1(cPerg,"02","Data Inicial ?" , "¿Fecha Inicial ?", "Start Date ?","mv_ch2","D",8,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe a data final "}
aHelpSpa := {"Informe la fecha final "}
aHelpEng := {"Enter end date "}
PutSX1(cPerg,"03","Data Final?" , "¿Fecha Final ?", "End Date ?","mv_ch3","D",8,0,0,"G","","","","","mv_par03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código do grupo"," Inicial " }
aHelpSpa := {"Indique el codigo del grupo"," inicial "}
aHelpEng := {"Indicate code of Initial"," group "}
PutSX1(cPerg,"04","Do Grupo ?" , "¿De grupo ? ", "From Group ?","mv_ch4","C",TamSX3("N1_GRUPO")[1],0,0,"G","","SNG","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código do ","grupo Final" }
aHelpSpa := {"Indique el código del ","grupo final "}
aHelpEng := {"Indicate code of Final","group "}
PutSX1(cPerg,"05","Até Grupo ?" , "¿A grupo ?", "To Group ?","mv_ch5","C",TamSX3("N1_GRUPO")[1],0,0,"G","","SNG","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código do ","Bem Inicial " }
aHelpSpa := {"Indique el codigo del ","bien inicial "}
aHelpEng := {"Indicate code of ","Initial Asset "}
PutSX1(cPerg,"06","Código Inicial ?" , "¿Codigo inicial ?", "Initial Code ?","mv_ch6","C",TamSX3("N1_CBASE")[1],0,0,"G","","SN1","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código do Item ","do Bem Inicial  "}
aHelpSpa := {"Indique el codigo del ","item del bien inicial  "}
aHelpEng := {"Indicate code of item ","of Initial Asset  "}
PutSX1(cPerg,"07","Item Inicial ?" , "¿Item inicial ?", "Initial Item ?","mv_ch7","C",TamSX3("N1_ITEM")[1],0,0,"G","","","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código ","do Bem Final   " }
aHelpSpa := {"Indique el codigo"," del bien final  " }
aHelpEng := {"Indicate code of ","Final Asset " }
PutSX1(cPerg,"08","Código Final ?" , "¿Codigo final ?", "Final Code ?","mv_ch8","C",TamSX3("N1_CBASE")[1],0,0,"G","","SN1","","","mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique o Código do ","Item do Bem Final  " }
aHelpSpa := {"Indique el codigo del"," item del bien final "}
aHelpEng := {"Indicate code of item"," of Final Asset "}
PutSX1(cPerg,"09","Item Final ?" , "¿Item final ?", "Final Item ?","mv_ch9","C",TamSX3("N1_ITEM")[1],0,0,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")
//                                        //                                        //                                        //                                        //
aHelpPor := {"Indique a data de ","aquisição Bem Inicial" }
aHelpSpa := {"Indique la fecha de ","adquisicion del bien inicial "}
aHelpEng := {"Indicate purchase date"," of Initial Asset "}
PutSX1(cPerg,"10","Da Data de aquisição ?" , "¿ De Fecha de Adquisicion ?", "From Purchase Date?","mv_cha","D",8,0,0,"G","","","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Indique a data de"," aquisição Bem Final" }
aHelpSpa := {"Indique la fecha de"," adquisicion del bien final "}
aHelpEng := {"Indicate purchase date","of Final Asset "}
PutSX1(cPerg,"11","Até Data de aquisição ?" , "¿De fecha de adquisicion ?", "From Acquisition Date ?","mv_chb","D",8,0,0,"G","","","","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe a conta inicial a ","partir da qual se deseja ","imprimir o relatório. ","Caso queira imprimir todas as contas,"," deixe esse campo em branco."," Utilize <F3> para escolher." }
aHelpSpa := {"Informe la cuenta inicial ","para imprimir el informe."," Si quiere imprimir todas ","las cuentas, deje este campo ","en blanco. Utilice ","<F3> para eligir."}
aHelpEng := {"Enter initial account from"," which the report must be ","printed. Leave this field ","blank to print all accounts."," Use <F3> to choose."}
PutSX1(cPerg,"12","Da Conta ?" , "¿ De Cuenta ?", "From Account ?","mv_chc","C",TamSX3("CT1_CONTA")[1],0,0,"G","","CT1","","","mv_par12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe a conta final até qual"," se deseja imprimir o relatório."," Caso queira imprimir todas ","as contas preencha"," com 'ZZZZZZZZZZZZZZZZZZZZ'",".Utilize <F3> para escolher." }
aHelpSpa := {"Informe la cuenta final para"," imprimir el informe. ","Si quiere imprimir todas las"," cuentas, rellene con ","'ZZZZZZZZZZZZZZZZZZZZ'.Utilice ","<F3> para eligir."}
aHelpEng := {"Enter final account until ","which the report must be ","printed. If you wish to print"," all accounts, fill out with"," ZZZZZZZZZZZZZZZZZZZZ. Use"," <F3> to choose.  "}
PutSX1(cPerg,"13","Até Conta ?" , "¿ A Cuenta ?", "To Account ?","mv_chd","C",TamSX3("CT1_CONTA")[1],0,0,"G","","CT1","","","mv_par13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe o centro de custo"," inicial a partir do qual ","se deseja imprimir o relatório."," Caso queira imprimir todos"," os centro de custos, deixe ","esse campo em branco. ","Utilize <F3> para escolher. " }
aHelpSpa := {"Informe el centro de costo ","inicial para imprimir el"," informe. Si quiere imprimir"," todos los centros de costos,"," deje este campo en blanco."," Utilice <F3> para eligir. "}
aHelpEng := {"Enter initial cost center ","as from which report must"," be printed. If you wish to"," print all cost centers, leave ","this field blank. ","Use <F3> to choose. "}
PutSX1(cPerg,"14","Do Centro Custo ?" , "¿De Centro de Costo ?", "From Cost Center ?","mv_che","C",TamSX3("CTT_CUSTO")[1],0,0,"G","","CTT","","","mv_par14","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe o centro de custo final"," até o qual se deseja"," imprimir o relatório. Caso"," queira imprimir todos os"," centro de custos, preencha"," esse campo com 'ZZZZZZZZZ'",".Utilize <F3> para escolher." }
aHelpSpa := {"Entre el centro de coste final"," para el que desea imprimir"," el informe. Si desea"," imprimir todos los centros"," de coste, rellene este"," campo con. 'ZZZZZZZZZ' ","<F3> Utilícelo para elegir."}
aHelpEng := {"Enter the final cost center ","to which you want to print the"," report. If you want"," to print all of the cost"," center, fill this field"," with 'ZZZZZZZZZ'",". <F3> Use to choose."}
PutSX1(cPerg,"15","Ate Centro Custo ?" , "¿A Centro de Costo ?", "To Cost Center ?","mv_chf","C",TamSX3("CTT_CUSTO")[1],0,0,"G","","CTT","","","mv_par15","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe o Item Contábil ","inicial a partir do qual ","se deseja imprimir o relatório."," Caso queira imprimir todos ","os itens, deixe esse campo"," em branco. Utilize ","<F3> para escolher."}
aHelpSpa := {"Informe el Item Contable ","inicial para imprimir el ","informe. Si quiere imprimir ","todos los items, deje este campo"," en blanco."," Utilice <F3> para eligir. "}
aHelpEng := {"Enter initial Accounting ","Item as from which report ","must be printed. If you wish"," to print all items, leave this ","field blank. ","Use <F3> to choose."}
PutSX1(cPerg,"16","Do Item Contábil ?" , "¿De Item Contable ?", "From Accounting Item ?","mv_chg","C",TamSX3("CTD_ITEM")[1],0,0,"G","","CTD","","","mv_par16","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe o Item Contábil ","final até o qual se deseja ","imprimir o relatório. Caso ","queira imprimir todos os"," itens, preencha esse campo"," com 'ZZZZZZZZZ'.","Utilize <F3> para escolher. " }
aHelpSpa := {"Informe el Item Contable ","final para imprimir el ","informe. Si quiere imprimir todos"," los items, rellene este ","campo con 'ZZZZZZZZZ'",".Utilice <F3> para eligir. "}
aHelpEng := {"Enter final Accounting ","Item up to the one the report ","must be printed. If you wish"," to print all items, fill ","out this field with ","ZZZZZZZZZ.Use <F3> to choose. "}
PutSX1(cPerg,"17","Ate Item Contábil ?" , "¿A Item Contable ?", "To Accounting Item ?","mv_chh","C",TamSX3("CTD_ITEM")[1],0,0,"G","","CTD","","","mv_par17","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe a Classe de Valor"," inicial a partir do qual se ","deseja imprimir o relatório. ","Caso queira imprimir todos as classes, ","deixe esse campo em ","branco. Utilize ","<F3> para escolher.   " }
aHelpSpa := {"Informe la Clase de Valor ","inicial a partir de la cual ","se desea imprimir el informe."," En caso de que quiera imprimir ","todas las clases, ","deje ese campo en blanco."," Utilice <F3> para escoger. "}
aHelpEng := {"Enter initial value class ","account from which the report ","will be printed. If you wish ","to print all classes, leave ","this field blank. ","Use <F3> to choose.   "}
PutSX1(cPerg,"18","Da Classe de Valor ?" , "¿De Clase de Valor ?", "From Value Cat.Code ?","mv_chi","C",TamSX3("CTH_CLVL")[1],0,0,"G","","CTH","","","mv_par18","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe a Classe de Valor ","final até o qual se deseja imprimir"," o relatório. Caso queira ","imprimir todos as classes, ","preencha esse campo com ","'ZZZZZZZZZ'.Utilize <F3>"," para escolher.  " }
aHelpSpa := {"Informe la Clase de Valor ","final para imprimir el informe."," Si quiere imprimir todos las ","clases, rellene este campo ","con 'ZZZZZZZZZ'.Utilice"," <F3> para eligir.  "}
aHelpEng := {"Enter final class ","account up to the one the report must be ","printed. If you wish to ","print all classes, fill out"," this field with ","'ZZZZZZZZZ'.Use ","<F3> to choose.  "}
PutSX1(cPerg,"19","Ate Classe de Valor ?" , "¿A Clase de Valor ?", "To Value Cat.Code?","mv_chj","C",TamSX3("CTH_CLVL")[1],0,0,"G","","CTH","","","mv_par19","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Seleciona Filiais?"}
aHelpSpa := {"¿Selecciona sucursales?"}
aHelpEng := {"Select Branches?"}

PutSX1(cPerg,"20","Seleciona Filiais?" , "¿Selecciona Sucursal?", "Select Branch?","mv_chk","N",1,0,2,"C","","","","","mv_par20","Sim","Si","Yes","","Não","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Determine os totais  a serem ","impressos, Fiscais /","  Gerencial /,"," Incentivada ou todos"  }
aHelpSpa := {"Determine los totales que se ","imprimiran: Fiscales /"," de Gestion /"," Incentivada o todos"}
aHelpEng := {"Establish totals to be printed,"," Tax/  Management / ","Incentive, or both"}
PutSX1(cPerg,"21","Exibe Informações ?" , "¿Muestra información?", "Displays information?","mv_chl","N",1,0,4,"C","","","","","mv_par21","Fiscal","Fiscal","Tax","","Gerencial","de Gestion","Management","Incentivadas","Incentivadas","Incentive","Todos","Todos","All","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Determina qual moeda"," do relatório"   }
aHelpSpa := {"Determina la moneda"," del informe. " }
aHelpEng := {"Establishes report ","currency " }
PutSX1(cPerg,"22","Moeda ?" , "¿Moneda ?", "Currency ?","mv_chm","N",2,0,01,"G","","","","","mv_par22","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Determina o conjunto ","de entidades contábeis"," que se deseja imprimir"   }
aHelpSpa := {"Define las entidades"," contables que ","desea imprimir"  }
aHelpEng := {"Defines the accounting ","entities that ","want to print "  }
PutSX1(cPerg,"23","Entidade ?" , "¿Entidad ?", "Entity ?","mv_chn","N",1,0,1,"C","","","","","mv_par23","Bem","Bien","Asset","","Depreciação Acm","Depreciacion Ac","Acc. Depre.","Despesa Deprec","Gasto Deprec","Expen. Deprec.","Correcao do Bem","Corr. del Bien","Asset Correc.","Correcao da Depr","Corr. del Gasto","Deprec Correc.",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

aHelpPor := {"Informe qual o tipo ","de saldo que deverá ser"," mostrado. Utilize <F3> para ","escolher. * se deseja ","imprimir todos " }
aHelpSpa := {"Dile a qué tipo de ","saldo que se debe mostrar."," Utilice <F3> elegir. *"," Si desea imprimir todos"  }
aHelpEng := {"Tell what kind of ","balance that should be shown. ","Use <F3> to choose. *"," if you want to print all"  }
PutSX1(cPerg,"24","Tipo Saldo ?" , "¿Tipo de Saldo ?", "Tp Balance ?","mv_cho","C",1,0,1,"G","","SLD","","","mv_par24","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,"","","","","","","","")

//Verifica se existe a tabela auxiliar, e se existe a tabela de classificações cadastradas
If lExistSN0
	aHelpPor :=	{"Define se seleciona a classificação " ," patrimonial das fichas de imobilizado"}
	aHelpSpa :=	{"Define si selecciona la clasificacion", "patrimonial  de las fichas del fijo  "  }
	aHelpEng :=	{"Defines if it selects the asset "     , "classification from the fixed ", "asset form"}

	PutSx1( cPerg, 	"25","Selec Classif Patrimonial?  ","¿Selec Clasif Patrimonial ? ","Selects Equity Classif ?","MV_CHP","N",1,0,2,"C","","","","S",;
					"MV_PAR25","Sim","Si","Yes","","Não","No","No",;
					"","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa,".AFR07325.")  
EndIf

/*
 * Verificação do campo para ativos de custo de provisão
 */
aHelpPor :=	{'Define se o relatório irá demonstrar os','ativos que estão relacionados a uma','provisão, ou ativo de custo de','concessão.'}
aHelpEsp :=	{'Define si el informe demostrara los ','activos que estan vinculados a una ','provision o activo de costo de ','concesion.'}
aHelpEng :=	{'Defines if the report demonstrates ','the assets related to a concession ','cost asset or provision.'}

PutSx1( cPerg, 	"26","Exibir Ativos Real. Provis?   ","¿Exhibe activos real. provis.? ","Display Provision Exec. Assets? ","MV_CHQ","N",1,0,1,"C","Iif(FindFunction('AFXAtCsPrv'),AFXAtCsPrv(.T.,MV_PAR26),.T.)","","","S",;
					"MV_PAR26","Sim","Si","Yes","","Não","No","No",;
					"","","","","","","","","",aHelpPor,aHelpEng,aHelpEsp,".AFR07326.")

RestArea(aArea)
Return



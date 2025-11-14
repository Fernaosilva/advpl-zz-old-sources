#INCLUDE "sm4c260.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ sm4c260  ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³18/09/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Curva ABC                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function sm4C260()
Local cPerg      := "M4C260"
Local aPerg      := 	SMPergunte(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= ReportDef(cPerg)
oReport:PrintDialog()
                
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Wilson Jorge Tedokon ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cPerg)
Local oReport 
Local oSection1
Local oCell

oReport:= TReport():New("SM4C260",STR0001, cPerg, {|oReport| ReportPrint(oReport)},STR0001)

oReport:SetPortrait()
oReport:SetTotalInLine(.F.)

// Sintetico
oSection1 := TRSection():New(oReport,STR0001,{"SA1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F., StrTran(STR0003, ":",""))
oSection1:SetTotalInLine(.F.)

TRCell():New(oSection1,"cCod"		,"SA1",STR0006                  ,PesqPict("SA1","A1_PESSOA")	,TamSX3("A1_PESSOA")[1]+5	,/*lPixel*/,)
TRCell():New(oSection1,"cNome"		,"SA1",RetTitle("A1_NOME")		,PesqPict("SA1","A1_NOME")		,TamSX3("A1_NOME")[1]-20   	,/*lPixel*/,,,.T.,,)
TRCell():New(oSection1,"nVal"		,"SA1",STR0004					,PesqPict("SF2","F2_VALBRUT")	,TamSX3("F2_VALBRUT")[1]    ,/*lPixel*/,,,,"RIGHT",.T.)
TRCell():New(oSection1,"nPer"		,"SA1",STR0005					,PesqPict("SF2","F2_VALBRUT")	,TamSX3("F2_VALBRUT")[1]	,/*lPixel*/,,"RIGHT",.T.,"RIGHT")
TRCell():New(oSection1,"cTipo"		,"SA1",STR0012					,								,1							,/*lPixel*/,,"RIGHT",.T.,"RIGHT")

//Soma o valor faturado.
TRFunction():New(oSection1:Cell("nVal")	,/* cID */,"SUM",,"",PesqPict("SF2","F2_VALBRUT"),/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,oSection1,{||cTipo == "V"})  

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Wilson Jorge Tedokon   ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)
Local nI         := 1
Local aTotVend   := ProcData(,.F.,oReport)

Private cTipo      := ""

DbSelectArea("SA1")
SA1->( DbSetOrder(1) )

oReport:Section(1):Init()

While !oReport:Cancel() .And. nI <= Len(aTotVend)

	If Empty(aTotVend[nI][5])
		oReport:SkipLine(1)
	Else	
		SA1->( MsSeek(xFilial("SA1") + aTotVend[nI][1] ) )
		
		cTipo := aTotVend[nI][5]
		
		oReport:Section(1):Cell("cCod"):SetValue(aTotVend[nI][1])
		oReport:Section(1):Cell("nVal"):SetValue(aTotVend[nI][2])
		oReport:Section(1):Cell("nPer"):SetValue(aTotVend[nI][3])
		oReport:Section(1):Cell("cNome"):SetValue(aTotVend[nI][4])
		oReport:Section(1):Cell("cTipo"):SetValue(aTotVend[nI][5])	
		oReport:Section(1):PrintLine()
	EndIf
	
	nI++
EndDo

oReport:Section(1):Finish()
 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ProcData ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³31/01/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa os dados para impressao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcData(lEnd,lSetPrint,oReport)
Local nTotFat    := 0
Local nCount     := 0                                  
Local nTotal     := 0
Local nI         := 0
Local nJ         := 0
Local aRet       := {}
Local aCli       := {}
Local aVen       := {}
Local aAbateDev  := {}
Local cAliasRel  := "SD2"
Local cFilter    := ""
Local cNomeVen   := ""
Local cNomeCli   := ""
Local lFilReport := .T.

Default lEnd       := .F.

DbSelectArea("SF4")
SF4->( DbSetOrder(1) )

DbSelectArea("SF2")
SF2->( DbSetOrder(1) )

DbSelectArea("SA1")
SA1->( DbSetOrder(1) )

dbSelectArea(cAliasRel)
(cAliasRel)->( dbSetOrder(1) )

cFilter    := 	" D2_FILIAL == '" + xFilial("SD2") + "' .And. "
cFilter    +=  " DtoS(D2_EMISSAO) >= '" + Dtos(mv_par01) + "' .And. Dtos(D2_EMISSAO) <= '" + Dtos(mv_par02) + "' .And. "
cFilter    +=  " D2_BASEDUP > 0 .And. "

If mv_par07 == 1
	cFilter    += " D2_TIPO == '1'"
Else
	cFilter    += " (D2_TIPO == '1' .OR. D2_TIPO == '3' .OR. D2_TIPO >= '6')"
EndIf

(cAliasRel)->( dbSetFilter({|| &cFilter },cFilter)  ) 
(cAliasRel)-> ( dbGoTop() )

Do While (cAliasRel)-> ( !Eof() ) .And. !lEnd

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente notas que não foram canceladas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	SF2->( MsSeek(xFilial("SF2")+(cAliasRel)->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO)))
	If 	SF2->F2_STATUS == "2"
		(cAliasRel)->(DbSkip())
		Loop
	EndIf   

	If SF2->F2_VEND1 < mv_par03 .Or. SF2->F2_VEND1 > mv_par04
		(cAliasRel)->(DbSkip())
		Loop
	EndIf 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente itens que geram financeiro  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	SF4->( MsSeek(xFilial("SF4")+(cAliasRel)->D2_TES))
	If 	SF4->F4_DUPLIC <> "1"
		(cAliasRel)->(DbSkip())
		Loop
	EndIf
	
	nTotal := (cAliasRel)->D2_VALBRUT
	
	If mv_par05 == 1 //Abate devolução
		aAbateDev := SmAbateDev((cAliasRel)->D2_DOC, ;
								(cAliasRel)->D2_SERIE,;
								(cAliasRel)->D2_PESSOA,;
								(cAliasRel)->D2_CODPROD,;
								(cAliasRel)->D2_ITEM)
	EndIf
	
	If !Empty(aAbateDev) //Subtrai o valor devolvido
		nTotal  -= aAbateDev[1][1]				
	EndIf
	
	If !lSetPrint
		//Foi utilizado DBSEEK por que nao estava posicionando no campo correto com o filtro do TReport.
		DbSelectArea("SA1")
		DbSeek(xFilial("SA1") + SF2->F2_PESSOA )
		lFilReport := IIF(!Empty(oReport:Section(1):GetAdvplExp("SA1")),&(oReport:Section(1):GetAdvplExp("SA1")),.T.)
	EndIf

	If lFilReport
		nTotFat += Round(nTotal,TamSx3('D2_VALBRUT')[2])
		
		If SA1->( MsSeek(xFilial("SA1") + SF2->F2_VEND1 ) )
			cNomeVen := Substr(SA1->A1_NOME,1,40)
		Else
			cNomeVen := ""
		EndIf
	
		nPosProd := Ascan( aVen, { |x| x[1] == SF2->F2_VEND1 } )
		If nPosProd == 0
			Aadd( aVen, { SF2->F2_VEND1, Round(nTotal,TamSx3('D2_VALBRUT')[2]), 0 ,cNomeVen, "V" } )
		Else
			aVen[nPosProd,2] += Round(nTotal,TamSx3('D2_VALBRUT')[2])	
		EndIf
		
		If MV_PAR06 == 1
			If SA1->( MsSeek(xFilial("SA1") + SF2->F2_PESSOA ) )
				cNomeCli := Substr(SA1->A1_NOME,1,40)
			Else
				cNomeCli := ""
			EndIf

			nPosProd := Ascan( aCli, { |x| x[1] == SF2->F2_PESSOA .AND. x[6] == SF2->F2_VEND1} )
			If nPosProd == 0
				Aadd( aCli, {SF2->F2_PESSOA, Round(nTotal,TamSx3('D2_VALBRUT')[2]), 0 , cNomeCli, "C", SF2->F2_VEND1 } )
			Else
				If SF2->F2_VEND1 == aCli[nPosProd, 6]
					aCli[nPosProd,2] += Round(nTotal,TamSx3('D2_VALBRUT')[2])
				EndIf
			EndIf		
		EndIf		
	EndIf
	(cAliasRel)->( DbSkip() )

EndDo

For nCount := 1 To Len(aVen)
	aVen[nCount,3] := ( aVen[nCount,2] / nTotFat ) * 100
Next nCount

ASort(aVen,,,{|x,y| x[3]> y[3]})
		
If MV_PAR06 == 1
	For nCount := 1 To Len(aCli)
		aCli[nCount,3] := ( aCli[nCount,2] / nTotFat ) * 100
	Next nCount
	ASort(aCli,,,{|x,y| x[3]> y[3]})
EndIf


For nI := 1 to Len(aVen)
	aAdd(aRet, aVen[nI])
	
	If MV_PAR06 == 1
		For nJ := 1 to Len(aCli)
			If aVen[nI][1] == aCli[nJ][6]
				aAdd(aRet, {aCli[nJ][1], aCli[nJ][2], aCli[nJ][3], aCli[nJ][4], aCli[nJ][5]})
			EndIf
		Next nJ
		// identifica que será incluído uma linha em branco
		If nI < Len(aVen)
			aAdd(aRet, {"", 0, 0, "", ""})
		EndIf
		
	EndIf
	
Next nI

(cAliasRel)->( DbClearFilter() )

Return aRet
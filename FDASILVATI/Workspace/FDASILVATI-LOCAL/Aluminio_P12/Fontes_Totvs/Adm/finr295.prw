#INCLUDE "FINR295.ch"
#include 'protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Fina295	³ Autor ³ Bruno Sobieski 	    ³ Data ³ 20/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao e detalhe de faturas            					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Finr295()										    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 										    	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FinR295()
Local oReport

#IFDEF TOP
	If FindFunction("TRepInUse") .And. TRepInUse()
		oReport := ReportDef()
		oReport:PrintDialog()
	Else
		Aviso(STR0001,STR0002,{STR0003}) //"Nao disponivel"###"Esta funcionalidade so esta disponivel para os relatorios personalizaveis"###"Fechar"
	Endif
#ELSE
	Aviso(STR0001,STR0004,{STR0003}) //"Nao disponivel"###"Esta funcionalidade so esta disponivel para uso com bancos de dados relacionais"###"Fechar"
#ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Bruno Sobieski        ³ Data ³ 20.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport  
Local oSection1
Local aTam0 := {}
Local nTam0 := 0

oReport := TReport():New("FINR295",STR0005,"FINR295",;  //"Relacao de faturas"
{|oReport| ReportPrint(oReport)},STR0006) //"Este programa ira emitir a Relacao das faturas a pagar, e o detalhe dos titulos que compoem cada fatura. "

oReport:lDynamic := .T.

oReport:SetPortrait(.T.)
AjustaSX1()
pergunte("FINR295",.F.)

//Gestão Corporativa - Início
aTam0 := TamSX3("E2_FILIAL")
nTam0 := Len(STR0011) + aTam0[1] //"Filial : "

oSection0 := TRSection():New(oReport,"",{"SE2"},{STR0008,STR0009})  //"Faturas"###"Fornecedor"###"Prefixo+Num"
TRCell():New(oSection0,"Filial",,,,nTam0,.F.,)

oSection0:SetHeaderSection(.F.)
//Gestão Corporativa - Fim

oSection1 := TRSection():New(oReport,STR0007,{"SE2"})
TRCell():New(oSection1,"E2_FORNECE","SE2",,,,.F.)
TRCell():New(oSection1,"E2_LOJA"	  ,"SE2",,,,.F.)
TRCell():New(oSection1,"E2_NATUREZ","SE2",,,,.F.)
TRCell():New(oSection1,"E2_NOMFOR" ,"SE2",,,,.F.)
TRCell():New(oSection1,"E2_PREFIXO","SE2",,,,.F.)
TRCell():New(oSection1,"E2_NUM"	  ,"SE2",,,,.F.)
TRCell():New(oSection1,"E2_PARCELA","SE2",,,,.F.)
TRCell():New(oSection1,"E2_TIPO"   ,"SE2",,,,.F.)
TRCell():New(oSection1,"E2_EMIS1"  ,"SE2",,,,.F.)
TRCell():New(oSection1,"E2_VENCREA","SE2",,,,.F.)
TRCell():New(oSection1,"E2_VLCRUZ" ,"SE2",,,13,.F.)
TRCell():New(oSection1,"E2_MOEDA"  ,"SE2",,,13,.F.)                          
TRCell():New(oSection1,"E2_VALOR"  ,"SE2",,,13,.F.)
TRCell():New(oSection1,"E2_SALDO"  ,"SE2",,,13,.F.)
oSection1:SetTotalInLine(.T.)

oSection2 := TRSection():New(oReport,STR0010,{"SE2"})  //"Composicao da Fatura"
TRCell():New(oSection2,"E2_PREFIXO","SE2",,,,.F.)
TRCell():New(oSection2,"E2_NUM"	  ,"SE2",,,,.F.)
TRCell():New(oSection2,"E2_PARCELA","SE2",,,,.F.)
TRCell():New(oSection2,"E2_TIPO"   ,"SE2",,,,.F.)
TRCell():New(oSection2,"E2_EMIS1"  ,"SE2",,,,.F.)
TRCell():New(oSection2,"E2_VENCTO" ,"SE2",,,,.F.)
TRCell():New(oSection2,"E2_VENCREA","SE2",,,,.F.) 
TRCell():New(oSection2,"E2_VLCRUZ" ,"SE2",,,13,.F.)
TRCell():New(oSection2,"Abatimento","SE2",,PesqPict("SE2","E2_VALOR"),13,.F.,,"RIGHT",,"RIGHT")
TRCell():New(oSection2,"E2_MOEDA"  ,"SE2",,,13,.F.)
TRCell():New(oSection2,"E2_VALOR"  ,"SE2",,,13,.F.)
TRCell():New(oSection2,"VlMovto"  ,"SE5",,PesqPict("SE5","E5_VALOR"),13,.F.,,"RIGHT",,"RIGHT")

//Gestão Corporativa - Início
oSecFil := TRSection():New(oReport,"SECFIL",{})
TRCell():New(oSecFil,"CODFIL" ,,STR0012,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Código"
TRCell():New(oSecFil,"EMPRESA",,STR0013,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Empresa"
TRCell():New(oSecFil,"UNIDNEG",,STR0014,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Unidade de negócio"
TRCell():New(oSecFil,"NOMEFIL",,STR0015,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Filial"
//Gestão Corporativa - Fim

oSection2:SetNoFilter({"SE2"})
oSection2:LHEADERVISIBLE := .T.
oSection2:nLeftMargin := 10    

oReport:SetUseGC(.F.) //Gestão Corporativa

Return oReport                                         

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Bruno Sobieski         ³ Data ³  20.03.08³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)
Local oSection0	:= oReport:Section(1)
Local oSection1	:= oReport:Section(2)
Local oSection2	:= oReport:Section(3)
Local cQuery		:= ""
Local cAliasQry1	:= GetNextAlias()
Local cAliasQry2	:= GetNextAlias()
Local cAliasQry3	:= ""
Local cFilterUser := oSection1:GetSqlExp()

Local lGestao   := ( FWSizeFilial() > 2 ) 	// Indica se usa Gestao Corporativa
Local lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local lSE2Excl  := Iif( lGestao, FWModeAccess("SE2",1) == "E", FWModeAccess("SE2",3) == "E")
Local aTmpFil	:= {}
Local cTmpSE2Fil := ""
Local nX 		:= 1
Local oSecFil	:= oReport:Section("SECFIL")
Local cFilSE2	:= ""
Local nRegSM0	:= SM0->(Recno())
Local aSelFil := {}
Local cRngFilSE2 := ""
Local cFilSel := ""

Local cFilQry1 := ""
Local cPreQry1 := ""
Local cNumQry1 := ""
Local cForQry1 := ""
Local cLojQry1 := ""
Local cTipQry1 := ""
Local cParQry1 := ""
Local cMdaQry1 := ""
Local cPreAux  := ""
Local cTipAux  := ""
Local cNumAux  := ""
Local cFilOrg  := ""

Local nVlAbat := 0
Local cLojas := ""
Local aFilFat := {}
Local lFilOrig := SE5->( FieldPos( "E5_FILORIG" ) ) >0 .And. SE2->( FieldPos( "E2_FILORIG" ) ) > 0

nRegSM0 := SM0->(Recno())

If (lQuery .and. lSE2Excl .and. mv_par12 == 1)
	If FindFunction("FwSelectGC")
		aSelFil := FwSelectGC()
	Else
		aSelFil := AdmGetFil(.F.,.F.,"SA2")
	Endif
Endif

If Empty(aSelFil)
	aSelFil := {cFilAnt}
Endif

SM0->(DbGoTo(nRegSM0))

If Len(aSelFil) > 1
	cRngFilSE2 := GetRngFil(aSelFil,"SE2",.T.,@cTmpSE2Fil)
	aAdd(aTmpFil,cTmpSE2Fil)
	aSM0 := FWLoadSM0()
	nTamEmp := Len(FWSM0LayOut(,1))
	nTamUnNeg := Len(FWSM0LayOut(,2))
	cTitulo := oReport:Title()
	oReport:SetTitle(cTitulo + " (" + STR0016 + ")")	//"Filiais selecionadas para o relatorio"
	nTamTit := Len(oReport:Title())
	oSecFil:Init()  
	oSecFil:Cell("CODFIL"):SetBlock({||cFilSel})
	oSecFil:Cell("EMPRESA"):SetBlock({||aSM0[nLinha,SM0_DESCEMP]})
	oSecFil:Cell("UNIDNEG"):SetBlock({||aSM0[nLinha,SM0_DESCUN]})
	oSecFil:Cell("NOMEFIL"):SetBlock({||aSM0[nLinha,SM0_NOMRED]})
	For nX := 1 To Len(aSelFil)
		nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX]})
		If nLinha > 0
			cFilSel := Substr(aSM0[nLinha,SM0_CODFIL],1,nTamEmp)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + 1,nTamUnNeg)
			cFilSel += " "
			cFilSel += Substr(aSM0[nLinha,SM0_CODFIL],nTamEmp + nTamUnNeg + 1)
			oSecFil:PrintLine()
		Endif
	Next
	oReport:SetTitle(cTitulo)
	oSecFil:Finish()
	oReport:EndPage()
	cFilSE2 := " E2_FILIAL "+ cRngFilSE2 + " AND "
Else
	cFilSE2 := " E2_FILIAL = '"+ xFilial("SE2",aSelFil[1]) + "' AND "
Endif

cFilSE2 := "%"+cFilSE2+"%"

If oSection1:GetOrder()==1
	cOrder := "E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO"
Else
	cOrder := "E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA"
EndIf

//Baixados?
If mv_par11 == 1
	cQuery += " AND E2_SALDO = 0 "
Else
	cQuery += " AND E2_SALDO <> 0 "	
EndIf
If !Empty(cFilterUser)
	cQuery += " AND ("+cFilterUser+") "
Endif	
cQuery += " ORDER BY "+cOrder
cQuery := "%" + cQuery + "%"
cLojas := "% between " + Iif(AllTrim(mv_par03) == "", "''", "'"+mv_par03+"'") + " AND " +;
	Iif(AllTrim(mv_par04) == "", "''", "'"+mv_par04+"'") + "%" 

oSection0:Init()

oSection1:BeginQuery()

BeginSql Alias cAliasQry1
SELECT SE2.*
	FROM  %table:SE2% SE2
	WHERE %exp:cFilSE2%
			E2_FORNECE	between %exp:mv_par01% AND %exp:mv_par02% AND
			E2_LOJA	between %exp:mv_par03% AND %exp:mv_par04% AND
			E2_EMIS1  	between %exp:mv_par05% AND %exp:mv_par06% AND
			E2_PREFIXO	between %exp:mv_par07% AND %exp:mv_par08% AND
			E2_NATUREZ	between %exp:mv_par09% AND %exp:mv_par10% AND
			E2_FATURA = 'NOTFAT' AND
			SE2.%NotDel% 
			%Exp:cQuery%
EndSql

oSection1:EndQuery()	

If !(cAliasQry1)->(Eof()) .And. mv_par12 == 1
	oSection0:Cell("Filial"):SetBlock( {|| STR0011 + (cAliasQry1)->E2_FILIAL})
	oSection0:PrintLine()
EndIf

cFilQry1 := (cAliasQry1)->E2_FILIAL
cForQry1 := (cAliasQry1)->E2_FORNECE
cLojQry1 := (cAliasQry1)->E2_LOJA
cPreQry1 := (cAliasQry1)->E2_PREFIXO
cNumQry1 := (cAliasQry1)->E2_NUM
cTipQry1 := (cAliasQry1)->E2_TIPO
cParQry1 := (cAliasQry1)->E2_PARCELA
cMdaQry1 := (cAliasQry1)->E2_MOEDA

oSection1:Init()

While !(cAliasQry1)->(Eof())

	If lFilOrig
		cFilOrg := (cAliasQry1)->E2_FILORIG
	EndIf 

	If (cFilQry1+cForQry1+cLojQry1+cPreQry1+cNumQry1+cTipQry1);
	== ((cAliasQry1)->E2_FILIAL+	(cAliasQry1)->E2_FORNECE+(cAliasQry1)->E2_LOJA;
	 +  (cAliasQry1)->E2_PREFIXO+(cAliasQry1)->E2_NUM;
	 +  (cAliasQry1)->E2_TIPO) .Or.;
	 	(cFilQry1+cPreQry1+cNumQry1+cTipQry1+cForQry1+cLojQry1);
	== ((cAliasQry1)->E2_FILIAL+	(cAliasQry1)->E2_PREFIXO+(cAliasQry1)->E2_NUM;
	 +  (cAliasQry1)->E2_TIPO+(cAliasQry1)->E2_FORNECE+(cAliasQry1)->E2_LOJA)
		oSection1:PrintLine()
		(cAliasQry1)->(dBSkip())
	EndIf

	If (cFilQry1+cForQry1+cLojQry1+cPreQry1+cNumQry1+cTipQry1);
	<> ((cAliasQry1)->E2_FILIAL+	(cAliasQry1)->E2_FORNECE+(cAliasQry1)->E2_LOJA;
	 +  (cAliasQry1)->E2_PREFIXO+(cAliasQry1)->E2_NUM;
	 +  (cAliasQry1)->E2_TIPO) .Or.;
	 	(cFilQry1+cPreQry1+cNumQry1+cTipQry1+cForQry1+cLojQry1);
	<> ((cAliasQry1)->E2_FILIAL+	(cAliasQry1)->E2_PREFIXO+(cAliasQry1)->E2_NUM;
	 +  (cAliasQry1)->E2_TIPO+(cAliasQry1)->E2_FORNECE+(cAliasQry1)->E2_LOJA) .Or.;
	 	(cAliasQry1)->(Eof())

		oSection2:Init()
		oSection2:BeginQuery()

		cQuery := "%" + " ORDER BY " + cOrder + "%"

		BeginSql Alias cAliasQry2
		SELECT SE2.*
			FROM  %table:SE2% SE2
			WHERE 	E2_FILIAL  = %exp:cFilQry1% AND
					E2_FATPREF = %exp:cPreQry1% AND
					E2_FATURA  = %exp:cNumQry1% AND
					E2_TIPOFAT = %exp:cTipQry1% AND
					SE2.%NotDel%
					%Exp:cQuery%
		EndSql

		oSection2:EndQuery()

		cPreAux := cPreQry1
		cTipAux := cTipQry1
		cNumAux := cNumQry1

		While !(cAliasQry2)->(Eof())
		
			cPreQry1 := (cAliasQry2)->E2_PREFIXO
			cNumQry1 := (cAliasQry2)->E2_NUM
			cTipQry1 := (cAliasQry2)->E2_TIPO
				
			nVlAbat :=SomaAbat(cPreQry1,cNumQry1,cParQry1,"P",cMdaQry1,,cForQry1)
			oSection2:Cell("Abatimento"):SetBlock({|| nVlAbat})
			cAliasQry3	:= GetNextAlias()

			cAlias := Alias()

			BeginSql Alias cAliasQry3
			SELECT SE5.E5_VALOR
				FROM  %table:SE5% SE5
				WHERE 	E5_FILIAL	= %exp:xFilial("SE5",cFilQry1)% AND
						E5_PREFIXO = %exp:cPreQry1% AND
						E5_NUMERO	= %exp:cNumQry1% AND
						E5_TIPO    = %exp:cTipQry1% AND
						E5_CLIFOR	= %exp:cForQry1% AND
						E5_FORNECE	= %exp:cForQry1% AND
						E5_LOJA %exp:cLojas% AND
						E5_MOTBX	= 'FAT' AND
						E5_RECPAG	= 'P' AND
						SE5.%NotDel%
			EndSql

			oSection2:Cell("VlMovto"):SetBlock({|| (cAliasQry3)->E5_VALOR})
			oSection2:PrintLine()
			(cAliasQry3)->(DbCloseArea())
			dBSelectArea(cAlias)
			(cAliasQry2)->(dBSkip())
		EndDo

		//Busca os títulos da fatura em outras filiais
		//Inicio
		If lFilOrig
			cAliasQry3 := GetNextAlias()

			BeginSql Alias cAliasQry3
			SELECT SE5.E5_FILORIG
				FROM  %table:SE5% SE5
				WHERE 	E5_FILIAL	= %exp:xFilial("SE5",cFilOrg)% AND
						E5_CLIFOR	= %exp:cForQry1% AND
						E5_FORNECE	= %exp:cForQry1% AND
						E5_LOJA %exp:cLojas% AND
						E5_MOTBX	= 'FAT' AND
						E5_RECPAG	= 'P' AND
						E5_FILORIG <> %exp:cFilOrg% AND
						SE5.%NotDel%
			EndSql

			While !(cAliasQry3)->( Eof() )
				If aScan( aFilFat , (cAliasQry3)->E5_FILORIG  ) == 0
					aAdd( aFilFat , (cAliasQry3)->E5_FILORIG )
				EndIf
				(cAliasQry3)->( dbSkip() )
			EndDo

			(cAliasQry3)->( dbCloseArea() )

			For nX := 1 To Len( aFilFat )
				oSection2:BeginQuery()

				BeginSql Alias cAliasQry2
				SELECT SE2.*
					FROM  %table:SE2% SE2
					WHERE 	E2_FILIAL  <> %exp:cFilQry1% AND
							E2_FATPREF = %exp:cPreAux% AND
							E2_FATURA  = %exp:cNumAux% AND
							E2_TIPOFAT = %exp:cTipAux% AND
							E2_FORNECE = %exp:cForQry1% AND
							E2_LOJA %exp:cLojas% AND
							E2_FILORIG = %exp:aFilFat[ nX ]% AND
							SE2.%NotDel%
							%Exp:cQuery%
				EndSql

				oSection2:EndQuery()

				While !(cAliasQry2)->(Eof())
	
					cPreQry1   := (cAliasQry2)->E2_PREFIXO
					cNumQry1   := (cAliasQry2)->E2_NUM
					cTipQry1   := (cAliasQry2)->E2_TIPO
					nVlAbat    := SomaAbat(cPreQry1,cNumQry1,cParQry1,"P",cMdaQry1,,cForQry1)
					oSection2:Cell("Abatimento"):SetBlock({|| nVlAbat})
					cAliasQry3 := GetNextAlias()	
					cAlias     := Alias()

					BeginSql Alias cAliasQry3
					SELECT SE5.E5_VALOR
						FROM  %table:SE5% SE5
						WHERE 	E5_FILIAL	= %exp:xFilial("SE5",cFilOrg)% AND
								E5_PREFIXO = %exp:cPreQry1% AND
								E5_NUMERO	= %exp:cNumQry1% AND
								E5_TIPO    = %exp:cTipQry1% AND
								E5_CLIFOR	= %exp:cForQry1% AND
								E5_FORNECE	= %exp:cForQry1% AND
								E5_LOJA %exp:cLojas% AND
								E5_MOTBX	= 'FAT' AND
								E5_RECPAG	= 'P' AND
								E5_FILORIG <> %exp:cFilOrg% AND
								SE5.%NotDel%
					EndSql

					oSection2:Cell("VlMovto"):SetBlock({|| (cAliasQry3)->E5_VALOR})
					oSection2:PrintLine()
					(cAliasQry3)->(DbCloseArea())
					dBSelectArea(cAlias)
					(cAliasQry2)->(dBSkip())
				EndDo

			Next nX
		EndIf
		//Busca os títulos da fatura em outras filiais
		//Fim

		oSection1:Finish()
		oSection2:Finish()
		oReport:SkipLine(2)
		oSection1:Init()
	EndIf	

	If cFilQry1 <> (cAliasQry1)->E2_FILIAL .And. !(cAliasQry1)->(Eof()) .And. mv_par12 == 1
		oSection0:Cell("Filial"):SetBlock( {|| STR0011 + (cAliasQry1)->E2_FILIAL})
		oSection0:PrintLine()
		oReport:SkipLine()
	EndIf

	cFilQry1 := (cAliasQry1)->E2_FILIAL
	cForQry1 := (cAliasQry1)->E2_FORNECE
	cLojQry1 := (cAliasQry1)->E2_LOJA
	cPreQry1 := (cAliasQry1)->E2_PREFIXO
	cNumQry1 := (cAliasQry1)->E2_NUM
	cTipQry1 := (cAliasQry1)->E2_TIPO
	cParQry1 := (cAliasQry1)->E2_PARCELA
	cMdaQry1 := (cAliasQry1)->E2_MOEDA

EndDo

oSection0:Finish()
oSection1:Finish()

#IFDEF TOP
  	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])   
    Next
#ENDIF

aSize( aFilFat , 0 )
aFilFat := Nil

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Bruno Sobieski      º Data ³21.03.2008   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Insere novas perguntas ao sx1                               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINR295                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

Aadd( aHelpPor, "Indique o fornecedor inicial para filtrar"  )
Aadd( aHelpSpa, "Indique el proveedor inicial para filtrar"	)
Aadd( aHelpEng, "Inform the initial supplier to filter "	)

PutSx1( "FINR295", "01","De fornecedor?","¿De proveedor?","From Supplier?","mv_ch1",;
	"C",TamSx3('E2_FORNECE')[1],0,1,"G","",;
	"SA2","001","","mv_par01",;
	"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique o fornecedor final para filtrar"  )
Aadd( aHelpSpa, "Indique el proveedor final para filtrar"	)
Aadd( aHelpEng, "Inform the final supplier to filter "	)

PutSx1( "FINR295", "02","Até fornecedor?","¿A proveedor?","To Supplier?","mv_ch2","C",tamSx3('E2_FORNECE')[1],0,1,"G","","SA2","001","",;
	"mv_par02","","","","","","","","","","","","SA2","001","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a loja inicial para filtrar"  )
Aadd( aHelpSpa, "Indique la sucursal inicial para filtrar"	)
Aadd( aHelpEng, "Inform the initial branch to filter "	)
PutSx1( "FINR295", "03","De loja?","¿De sucursal?","From branch","mv_ch3","C",tamSx3('E2_LOJA')[1],0,1,"G","","","002","",;
			"mv_par03",	"","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a loja  final para filtrar"  )
Aadd( aHelpSpa, "Indique la sucursal final para filtrar"	)
Aadd( aHelpEng, "Inform the final branch to filter "	)
PutSx1( "FINR295", "04","Até loja?","¿A sucursal?","To branch?","mv_ch4","C",tamSx3('E2_LOJA')[1],0,1,"G","","","002","",;
			"mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a data de emissao inicial para"  )
Aadd( aHelpPor, "filtrar"  )
Aadd( aHelpSpa, "Indique la fecha de emision inicial"	)
Aadd( aHelpSpa, "para filtrar"	)
Aadd( aHelpEng, "Informe the initial issue date to "	)
Aadd( aHelpEng, "filter "	)
PutSx1( "FINR295", "05","De emissao?","¿De emision?","From issue date","mv_ch5","D",8,0,1,"G","","","","",;
			"mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a data de emissao final para"  )
Aadd( aHelpPor, "filtrar"  )
Aadd( aHelpSpa, "Indique la fecha de emision final"	)
Aadd( aHelpSpa, "para filtrar"	)
Aadd( aHelpEng, "Inform the final issue date to "	)
Aadd( aHelpEng, "filter "	)
PutSx1( "FINR295", "06","Até emissao?","¿A emision?","To issue date?","mv_ch6","D",8,0,1,"G","","","","",;
			"mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}                     
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique o prefixo inicial para filtrar"  )
Aadd( aHelpSpa, "Indique el prefijo inicial para filtrar"	)
Aadd( aHelpEng, "Inform the initial prefix to filter "	)
PutSx1( "FINR295", "07","De prefixo?","¿De prefijo?","From prefix","mv_ch7","C",3,0,1,"G","","","","",;
			"mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique o prefixo final para filtrar"  )
Aadd( aHelpSpa, "Indique el prefijo final para filtrar"	)
Aadd( aHelpEng, "Inform the final prefix to filter "	)
PutSx1( "FINR295", "08","Até prefixo?","¿A prefijo?","To prefix?","mv_ch8","C",3,0,1,"G","","","","",;
			"mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a natureza inicial para filtrar"  )
Aadd( aHelpSpa, "Indique la modalidad inicial para filtrar"	)
Aadd( aHelpEng, "Inform the initial class to filter "	)
PutSx1( "FINR295", "09","De natureza?","¿De modadalidad?","From class","mv_ch9","C",10,0,1,"G","","SED","","",;
			"mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique a natureza final para filtrar"  )
Aadd( aHelpSpa, "Indique la modalidad final para filtrar"	)
Aadd( aHelpEng, "Inform the final class to filter "	)
PutSx1( "FINR295", "10","Até natureza?","¿A modalidad?","To class?","mv_cha","C",10,0,1,"G","","SED","","",;
			"mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Indique se devem ser filtradas as "  )
Aadd( aHelpPor, "faturas com saldo zerado."  )
Aadd( aHelpSpa, "Indique si deben ser filtradas las "  )
Aadd( aHelpSpa, "facturas com saldo cero."  )
Aadd( aHelpEng, "Inform whether the invoices(faturas) "	)
Aadd( aHelpEng, "whithout balance should be printed or not."	)
PutSx1( "FINR295", "11","Imprime baixadas?","¿Imprime canceladas?","Print zeroed?","mv_chb","N",1,0,1,"C","","","","",;
			"mv_par11","Sim","Si","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

If !MsSeek(PadR("FINR295",Len(SX1->X1_GRUPO))+"12")
	//Pergunta 12 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FINR295", "12", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","mv_chc","N",1,0,2,"C","","","","S","mv_par12","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FINR29512.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

Return
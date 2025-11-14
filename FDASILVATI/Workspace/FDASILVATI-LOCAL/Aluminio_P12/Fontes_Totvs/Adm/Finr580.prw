#INCLUDE "FINR580.CH"
#INCLUDE "PROTHEUS.CH"
#DEFINE CRLF CHR(13)+CHR(10)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FINR580  ³ Autor ³ Daniel Tadashi Batori ³ Data ³ 19.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Informe de Fechamento dos caixinhas						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR580(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinR580()
Local oReport

AjustaSX1() //Gestão Corporativa

If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Return FINR580R3() // Executa versão anterior do fonte
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Daniel Batori         ³ Data ³ 19.07.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do layout do Relatorio							  ³±±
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
Local oSection0
Local oSection1
Local oSection11
Local aTam0 //Gestão Corporativa
Local aTam1 
Local aTam2
Local nTam0 //Gestão Corporativa
Local nTam1
Local nTam2
Local nTam3
Local cPValor

Pergunte("FIR580", .F.)

oReport := TReport():New("FINR580",STR0001,"FIR580",;
{|oReport| ReportPrint(oReport)},STR0001)

aTam0 := TamSX3("EU_FILIAL") //Gestão Corporativa
aTam1 := TamSX3("ET_CODIGO")
aTam2 := TamSX3("ET_NOME")
nTam1 := Len(STR0012) + aTam1[1] + aTam2[1] + 1
nTam2 := Max( Len(STR0016), Len(STR0018) ) // STR0016:="Aberto -"   STR0018:="Fechado"
aTam1 := TamSX3("ET_SALDO")
nTam3 := Len(STR0017) + aTam1[1] + 1 //"Saldo: "
nTam0 := Len(STR0037) + aTam0[1] //Gestão Corporativa

oSection0 := TRSection():New(oReport,"",{"TRB"},) //Gestão Corporativa
TRCell():New(oSection0,"FILIAL",,,,nTam0,.F.,) //Gestão Corporativa

oSection1 := TRSection():New(oSection0,STR0030,{"TRB"},) //Gestão Corporativa - Alterado
TRCell():New(oSection1,"CAIXINHA",,,,nTam1,.F.,)  //definido por SetBlock
TRCell():New(oSection1,"SITUACAO",,,,nTam2,.F.,)  //definido por SetBlock
TRCell():New(oSection1,"SALDO",,,,nTam3,.F.,)  //definido por SetBlock

oSection0:SetHeaderSection(.F.) //Gestão Corporativa
oSection1:SetHeaderSection(.F.)

nTam1 := Max( Len(STR0011), Len(STR0015) ) //"Reposicao "    "Reposicao/Fechamento"
cPValor := PesqPict("SEU","EU_VALOR",16)
nTam2 := TamSX3("EU_VALOR")[1]

oSection11 := TRSection():New(oSection1,STR0031,{"TRB"},)
TRCell():New(oSection11,"DESCRIC",,STR0019,"@!",nTam1,.F.,)  //"Descricao"
TRCell():New(oSection11,"EU_DTDIGIT","SEU",STR0020+CRLF+STR0021,,,.F.,)  //"Data de"
TRCell():New(oSection11,"nVlrRep",,STR0022,cPValor,nTam2,.F.,)  //"Valor Reposicao"
TRCell():New(oSection11,"nVlrRnd",,STR0023,cPValor,nTam2,.F.,)  //"Valor Baixado"
TRCell():New(oSection11,"EU_VALOR",,STR0024,cPValor,nTam2,.F.,)  //"Vlr.Devolvido"
TRCell():New(oSection11,"QTDECOMP",,STR0025+CRLF+STR0026,"@E 999",3,.F.,)  //"Nro.Comprov."
TRCell():New(oSection11,"nVlrGst",,STR0027,cPValor,nTam2,.F.,)  //"Tot.Despesas"
TRCell():New(oSection11,"nTotAdia",,STR0028+CRLF+STR0029,cPValor,nTam2,.F.,)  //"Valor Total de"

//Gestão Corporativa - Início
oSecFil := TRSection():New(oReport,"SECFIL",{})
TRCell():New(oSecFil,"CODFIL" ,,STR0032,/*Picture*/,20,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Código"
TRCell():New(oSecFil,"EMPRESA",,STR0033,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Empresa"
TRCell():New(oSecFil,"UNIDNEG",,STR0034,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Unidade de negócio"
TRCell():New(oSecFil,"NOMEFIL",,STR0035,/*Picture*/,60,/*lPixel*/,/*{|| code-block de impressao }*/)		//"Filial"
//Gestão Corporativa - Fim

Return oReport                                                                              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Daniel Batori          ³ Data ³26/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)

Local oSection0  := oReport:Section(1) //Gestão Corporativa
Local oSection1  := oReport:Section(1):Section(1) //Gestão Corporativa - Alterado
Local oSection11 := oReport:Section(1):Section(1):Section(1) //Gestão Corporativa - Alterado
Local cQuery := ""
Local cAliasQry1 := GetNextAlias()
Local aEstru	:={}
Local aTam
Local nTam
Local cArq
Local cCaixa := ""
Local cSeqIni := ""
Local cSeqFim := ""
Local cFilTRB := ""
Local lRepos := .F.
Local nVlrRep, nNrComp, nVlrRnd, nVlrGst, nTotAdia
Local cPict

//Gestão Corporativa - Início
Local lGestao   := ( FWSizeFilial() > 2 ) 	// Indica se usa Gestao Corporativa
Local lQuery 	:= IfDefTopCTB() // verificar se pode executar query (TOPCONN)
Local lSETExcl  := Iif( lGestao, FWModeAccess("SET",1) == "E", FWModeAccess("SET",3) == "E")
Local lSEUExcl  := Iif( lGestao, FWModeAccess("SEU",1) == "E", FWModeAccess("SEU",3) == "E")
Local aTmpFil	:= {}
Local cTmpSETFil := ""
Local nX 		:= 1
Local nC1 		:= 1
Local nC2 		:= 0
Local nC3 		:= 0
Local oSecFil	:= oReport:Section("SECFIL")
Local cFilSET	:= ""
Local nRegSM0	:= SM0->(Recno())
Local aSelFil := {}
Local cRngFilSET := ""
Local cFilSel := ""
Local cFilOLD := ""
Local cFilialAtu := cFilAnt
Local cRepos := ""
Local cFilSEUAnt := ""

aTam := TamSX3("EU_FILIAL")
Aadd(aEstru, { "EU_FILIAL"	, "C"	,	aTam[1]	,	aTam[2]	} )	// "FILIAL"
//Gestão Corporativa - Fim
aTam := TamSX3("EU_CAIXA")
Aadd(aEstru, { "EU_CAIXA"	, "C"	,	aTam[1]	,	aTam[2]	} )	// "CAIXINHA"
aTam := TamSX3("ET_NOME")
Aadd(aEstru, { "ET_NOME"	, "C"	,	aTam[1]	,	aTam[2]	} )	// "CAIXINHA"
nTam := Max( Len(STR0016), Len(STR0018) ) 
Aadd(aEstru, { "SITUACAO"	, "C"	,	nTam		,	0			} )	// "SITUACAO"
aTam := TamSX3("ET_SALDO")
Aadd(aEstru, { "SALDO"		, "N"	,	aTam[1]	,	aTam[2]	} )	// "SALDO"
nTam := Max( Len(STR0011), Len(STR0015) )
Aadd(aEstru, { "DESCRIC"	, "C"	,	nTam		,	0 			} )	// "DESCRIC"
aTam := TamSX3("EU_DTDIGIT")
Aadd(aEstru, { "EU_DTDIGIT", "D"	,	aTam[1]	,	aTam[2]	} )	// "EU_DTDIGIT"
aTam := TamSX3("ET_SALDO")
Aadd(aEstru, { "VlrRep"	, "N"	,	aTam[1]	,	aTam[2]	} )	// "nVlrRep"
Aadd(aEstru, { "VlrRnd"	, "N"	,	aTam[1]	,	aTam[2]	} )	// "nVlrRnd"
Aadd(aEstru, { "EU_VALOR"	, "N"	,	aTam[1]	,	aTam[2]	} )	// "EU_VALOR"
Aadd(aEstru, { "QTDECOMP"	, "N"	,	3			,	0			} )	// "QTDECOMP"
Aadd(aEstru, { "VlrGst"	, "N"	,	aTam[1]	,	aTam[2]	} )	// "nVlrGst"
Aadd(aEstru, { "TotAdia"	, "N"	,	aTam[1]	,	aTam[2]	} )	// "nTotAdia"

cArq := criatrab(aEstru,.T.)
Use &cArq Alias TRB New
DBCreateIndex("indTRB.cdx","EU_FILIAL+EU_CAIXA") 

#IFDEF TOP
//Gestao Corporativa - Início
	nRegSM0 := SM0->(Recno())

	If (lQuery .and. lSETExcl .and. lSEUExcl .and. mv_par06 == 1) .or.;
	   (lQuery .and. !lSETExcl .and. lSEUExcl .and. mv_par06 == 1)
		If FindFunction("FwSelectGC")
			aSelFil := FwSelectGC()
		Else
			aSelFil := AdmGetFil(.F.,.F.,"SET")
		Endif
	Endif

	If Empty(aSelFil)
		aSelFil := {cFilAnt}
	Else
		aSort(aSelFil)
		SM0->(DbGoTo(nRegSM0))
	EndIf

	If  mv_par06 == 1
		cRngFilSET := GetRngFil( aSelFil, "SET", .T., @cTmpSETFil )
		aAdd(aTmpFil, cTmpSETFil)
		aSM0 := FWLoadSM0()
		nTamEmp := Len(FWSM0LayOut(,1))
		nTamUnNeg := Len(FWSM0LayOut(,2))
		cTitulo := oReport:Title()
		oReport:SetTitle(cTitulo + " (" + STR0036 + ")")	//"Filiais selecionadas para o relatorio"
		nTamTit := Len(oReport:Title())
		oSecFil:Init()  
		oSecFil:Cell("CODFIL"):SetBlock({||cFilSel})
		oSecFil:Cell("EMPRESA"):SetBlock({||aSM0[nLinha,SM0_DESCEMP]})
		oSecFil:Cell("UNIDNEG"):SetBlock({||aSM0[nLinha,SM0_DESCUN]})
		oSecFil:Cell("NOMEFIL"):SetBlock({||aSM0[nLinha,SM0_NOMRED]})
		For nX := 1 To Len(aSelFil)
			nLinha := Ascan(aSM0,{|sm0|,sm0[SM0_CODFIL] == aSelFil[nX] .And. sm0[SM0_GRPEMP] == cEmpAnt})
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
		cFilSET := " ET_FILIAL "+ cRngFilSET + " AND "
	Else
		cFilSET := " ET_FILIAL = '"+ xFilial("SET",aSelFil[1]) + "' AND "
	Endif
	cFilSET := "%"+cFilSET+"%"

//Gestao Corporativa - Fim
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra pela situacao do caixinha (parametro mv_par05)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par05 == 1	// abertas
		cQuery += " AND ET_SITUAC = 0 "
	ElseIf mv_par05 == 2	// fechadas
		cQuery += " AND ET_SITUAC = 1 "
	EndIf

	cOrdem := SqlOrder(SET->(IndexKey(1)))
	cQuery += " ORDER BY "+ cOrdem
	cQuery := "%" + cQuery + "%"
	
	BeginSql Alias cAliasQry1
			SELECT *
			FROM %table:SET% SE
			WHERE %exp:cFilSET% //Gestão Corporativa ET_FILIAL = %xFilial:SET% AND
		  	ET_CODIGO   >= %exp:mv_par01% AND
		  	ET_CODIGO   <= %exp:mv_par02% AND
			SE.%NotDel%
			%exp:cQuery%
	EndSQL
	
#ELSE
	cAliasQry1 := "SET"
	(cAliasQry1)->(dbSetOrder(1))
	(cAliasQry1)->(dbSeek( xFilial("SET")+ mv_par01, .T.))
#ENDIF

	nNrComp  := 0
	nVlrRnd  := 0
	nTotAdia := 0
	nVlrRep  := 0
	nVlrGst  := 0
	lRepos  := .F.

For nX := 1 To Len(aSelFil)

	If xFilial("SET",aSelFil[nX]) != (cAliasQry1)->ET_FILIAL
		(cAliasQry1)->(DbSkip())
		If (cAliasQry1)->(EOF())
			(cAliasQry1)->(DbGoTop())
		Else
			nX--
		EndIf
		Loop
	EndIf

	cCaixa  := (cAliasQry1)->ET_CODIGO
	cFilAnt := aSelFil[nX]
	cSeqIni := Fr580Ini(cCaixa,mv_par03)
	cSeqFim := Fr580Fim(cCaixa,mv_par04)
	cFilAnt := cFilialAtu

	dbSelectArea("SEU")
	dbSetOrder(5)  // FILIAL+CAIXA+SEQUEN+NUMERO

	If !dbSeek(xFilial("SEU",aSelFil[nX])+cCaixa+cSeqIni)
		(cAliasQry1)->(DbSkip())
		If (cAliasQry1)->(EOF())
			(cAliasQry1)->(DbGoTop())
		Else
			nX--
		EndIf
		Loop
	Else
		nNrComp  := 0
		nVlrRnd  := 0
		nTotAdia := 0
		nVlrRep  := 0
		nVlrGst  := 0
		lRepos  := .F.
	EndIf

	While !SEU->(Eof()) .And. xFilial("SEU",aSelFil[nX])+cCaixa == xFilial("SEU",aSelFil[nX])+SEU->EU_CAIXA .And. cSeqFim <= SEU->EU_SEQCXA
		Do Case
			Case SEU->EU_TIPO == "00"
				nNrComp ++
				nVlrRnd += If( !Empty(SEU->EU_BAIXA), SEU->EU_VALOR, 0)
				nVlrGst += SEU->EU_VALOR
			Case SEU->EU_TIPO == "01"
				nTotAdia += SEU->EU_VALOR
			Case SEU->EU_TIPO == "02"
				nTotAdia -= SEU->EU_VALOR
			Case SEU->EU_TIPO $ "10|12|11|13"
				If lRepos
					RecLock( "TRB" , .T. )
					TRB->EU_CAIXA		:= SEU->EU_CAIXA
					TRB->ET_NOME		:= (cAliasQry1)->ET_NOME
//					If mv_par05 == 3
					If (cAliasQry1)->ET_SITUAC == "0" //caixinha aberta
						TRB->SITUACAO	:= STR0016
						TRB->SALDO		:= (cAliasQry1)->ET_SALDO
					Else
						TRB->SITUACAO	:= STR0018
					EndIf
//					EndIf
					TRB->EU_FILIAL	:= SEU->EU_FILIAL
					TRB->DESCRIC		:= STR0015 //"Reposicion/Cierre"
					TRB->EU_DTDIGIT	:= SEU->EU_DTDIGIT
					TRB->VlrRep			:= nVlrRep
					TRB->VlrRnd			:= nVlrRnd
					TRB->EU_VALOR		:= If(SEU->EU_TIPO $ "11|13", SEU->EU_VALOR, 0)
					TRB->QTDECOMP		:= nNrComp
					TRB->VlrGst	 		:= nVlrGst
					TRB->TotAdia		:= nTotAdia
					MsUnlock()
				EndIf
				If SEU->EU_TIPO$"10|12"
					nVlrRep  := SEU->EU_VALOR
					lRepos   := .T.
					dDtDigit := SEU->EU_DTDIGIT
				Else
					lRepos  := .F.
				EndIf
		Endcase
		SEU->(dbskip())
	EndDo

	If lRepos // reposicao sem fechamento ainda
		RecLock( "TRB" , .T. )
		TRB->EU_CAIXA		:= (cAliasQry1)->ET_CODIGO
		TRB->ET_NOME		:= (cAliasQry1)->ET_NOME
		//If mv_par05 == 3
		If (cAliasQry1)->ET_SITUAC == "0" //caixinha aberta
			TRB->SITUACAO	:= STR0016
			TRB->SALDO		:= (cAliasQry1)->ET_SALDO
		Else
			TRB->SITUACAO	:= STR0018
		EndIf
		//EndIf
		TRB->EU_FILIAL	:= aSelFil[nX]
		TRB->DESCRIC		:= STR0011 //"Reposicion"
		TRB->EU_DTDIGIT	:= dDtDigit
		TRB->VlrRep			:= nVlrRep
		TRB->VlrRnd			:= nVlrRnd
		TRB->QTDECOMP		:= nNrComp
		TRB->VlrGst			:= nVlrGst
		TRB->TotAdia		:= nTotAdia
		MsUnlock()
	EndIf

	If !SEU->(EOF()) .And. SEU->EU_FILIAL != xFilial("SEU",aSelFil[nX])
		(cAliasQry1)->(DbGoTop())
	EndIf

	If !SEU->(EOF()) .And. SEU->EU_FILIAL == xFilial("SEU",aSelFil[nX])
		nX--
		(cAliasQry1)->(DbSkip())
	EndIf

Next

Do Case
	Case mv_par05 = 1        // SITUACAO EM ABERTO
		oReport:SetTitle( STR0001 + " " + STR0005 )  //"Situacao: Em aberto"
	Case mv_par05 = 2    // SITUACAO FECHADO
		oReport:SetTitle( STR0001 + " " + STR0006 )  //"Sitaucao: Fechadas"
	Case mv_par05 = 3      // AMBAS SITUACOES
		oReport:SetTitle( STR0001 + " " + STR0007 )  //"Situacao: Todas"
EndCase

cPict := PesqPict("SET","ET_SALDO")

If (lQuery .and. lSETExcl .and. lSEUExcl .and. mv_par06 == 1) .or.;
   (lQuery .and. !lSETExcl .and. lSEUExcl .and. mv_par06 == 1)
	oSection1:SetParentFilter({|cParamA| TRB->EU_FILIAL == cParamA},{|| TRB->EU_FILIAL })
EndIf

oSection11:SetParentFilter({|cParamB| TRB->EU_FILIAL+TRB->EU_CAIXA == cParamB},{|| TRB->EU_FILIAL+TRB->EU_CAIXA })

If (lQuery .and. lSETExcl .and. lSEUExcl .and. mv_par06 == 1) .or.;
   (lQuery .and. !lSETExcl .and. lSEUExcl .and. mv_par06 == 1)
	oSection0:Cell("FILIAL"):SetBlock({|| STR0037 + TRB->EU_FILIAL})
EndIf

oSection1:Cell("CAIXINHA"):SetBlock(	{|| STR0012 + TRB->EU_CAIXA + " " + AllTrim(TRB->ET_NOME) } )
oSection1:Cell("SITUACAO"):SetBlock (	{|| TRB->SITUACAO } )
oSection1:Cell("SALDO"):SetBlock (		{||  If(TRB->SITUACAO = STR0018, " ",;
																STR0017 + " " + AllTrim(Transform(TRB->SALDO,cPict)) ) } )
oSection11:Cell("DESCRIC"):SetBlock(		{|| TRB->DESCRIC } )
oSection11:Cell("EU_DTDIGIT"):SetBlock(	{|| TRB->EU_DTDIGIT } )
oSection11:Cell("nVlrRep"):SetBlock(		{|| TRB->VlrRep } )
oSection11:Cell("nVlrRnd"):SetBlock(		{|| TRB->VlrRnd } )
oSection11:Cell("EU_VALOR"):SetBlock(		{|| TRB->EU_VALOR } )
oSection11:Cell("QTDECOMP"):SetBlock(		{|| TRB->QTDECOMP } )
oSection11:Cell("nVlrGst"):SetBlock(		{|| TRB->VlrGst } )
oSection11:Cell("nTotAdia"):SetBlock(		{|| TRB->TotAdia } )

oSection0:Print()

dbSelectArea("TRB")
dbCloseArea()
Ferase(cArq+GetDBExtension())

//Gestão Corporativa - Início
#IFDEF TOP
  	For nX := 1 TO Len(aTmpFil)
		CtbTmpErase(aTmpFil[nX])   
    Next
#ENDIF
//Gestão Corporativa - Fim

Return


/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FINR580R3³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Informe de Fechamento dos caixinhas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FINR580R3(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIN - Generico                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FINR580R3()

lEnd    := .F.
cDesc1  := STR0001  //"Informe de fechamento de caixinhas"
cDesc2  := ""
cDesc3  := ""
cString := "SEU"

cabec1  := ""
cabec2  := ""
aLinha  := {}
aReturn := { STR0003, 1, STR0004, 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
cPerg   := "FIR580"
nJuros  := 0
nLastKey:= 0
nomeprog:= "FINR580"
limite  := 132
tamanho := "M"
Titulo  := STR0001  //"Informe de fechamento de caixinhas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte("FIR580",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01       // ¨De caixinha?      ³
//³ mv_par02       // ¨Ate caixinha?     ³
//³ mv_par03       // ¨De data digit.?   ³
//³ mv_par04       // ¨Ate data digit?   ³
//³ mv_par05       // ¨Situacao      ?   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a fun‡„o SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel :="FINR580"            //Nome Default do relatorio em Disco
wnrel :=SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,tamanho,,.F.)
FR580Tit()  //montagem do Titulo de acordo com a escolha nos parametros
Titulo:= Padc(Titulo,60)
If nLastKey == 27
	Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
End

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|lEnd| R580Imp(@lEnd)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R580IMP  ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R580Imp(lEnd)
Private nTotAdia, nNrComp, nVlrRnd, nVlrRep, lRepos := .F., dDtDigit, nVlrGst
Private cOrdAnt := Space(03)
Private cCaixa  := Space(03)
Private cOrdem  := "SEU->EU_CAIXA"
Private cPQuant := "999999"
Private cPValor := PesqPict("SEU","EU_VALOR",16)

cbtxt 	  := ""
cbcont	  := 1
li        := 80
m_pag 	  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//          10        20        30        40        50        60        70        80        90        100       110       120       130
//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234
//Reposicion/Cierre 99/99/9999 9,999,999,999.99 9,999,999,999.99 9,999,999,999.99 9999        9,999,999,999.99 9,999,999,999.99
cabec1  :=	STR0008 //"Descripcion       Fecha de   Valor Reposicion    Valor Rendido   Valor Devuelto Nro.Comprob.    Total Gastos   Valor Total de"
cabec2  :=	STR0009 //"                  Tipeo                                                             Rendidos                        Anticipos"
cAlias  :=	"SET"

dbSelectArea("SET")
dbSetOrder(1)  // filial + codigo
dbSeek( xFilial()+ mv_par01, .T.)
SetRegua(RecCount())

While !EOF() .And.xFilial() == ET_FILIAL .And. ET_CODIGO <= MV_PAR02
	
	IF lEnd
		@PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra pela situacao do caixinha (parametro mv_par05)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par05 != 3 .And. Val(ET_SITUAC)+1 <> mv_par05
		dbSkip()
		Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Identifica seq.inicial e final dentro do periodo escolhido  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCaixa  := ET_CODIGO
	cSeqIni := Fr580Ini( cCaixa, mv_par03)
	cSeqFim := Fr580Fim( cCaixa, mv_par04)
	dbSelectArea("SEU")
	dbSetOrder(5)  // FILIAL+CAIXA+SEQUEN+NUMERO
	dbSeek( xFilial()+ cCaixa + cSeqIni)
	
	While !Eof() .And. xFilial()+cCaixa == EU_FILIAL+EU_CAIXA .And.;
		EU_SEQCXA <= cSeqFim
		
		IF li > 58
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
		EndIF
		
		If cOrdAnt != &cOrdem  //primeira vez e sempre que mudar a ordem escolhida
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao cabecalho de mudanca da ordem escolhida (codigo)  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ImprOrd()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao da linha detalhe                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ImprDet()
		
		dbskip()
		
	Enddo
	
	If lRepos  // reposicao sem fechamento ainda
		@ li,000 PSAY 	STR0011 //"Reposicion"
		@ li,023 PSAY 	DtoC(dDtDigit)
		@ li,034 PSAY 	nVlrRep 	Picture cPValor
		@ li,051 PSAY 	nVlrRnd 	Picture cPValor
		@ li,085 PSAY 	nNrComp		Picture cPQuant
		@ li,097 PSAY 	nVlrGst 	Picture cPValor
		@ li,114 PSAY 	nTotAdia	Picture cPValor
		li++
		nVlrRep := 0
		nVlrRnd := 0
		nNrComp := 0
		nTotAdia := 0
		nVlrGst := 0
	EndIf
	
	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
	EndIF
	
	dbSelectArea("SET")
	dbSkip()
Enddo

IF li != 80
	Roda(cbcont,cbtxt,tamanho)
EndIF

Set Device To Screen
dbSelectArea(cAlias)
RetIndex(cAlias)
dbSetOrder(1)
If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRORD  ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da Linha de mudanca de Ordem                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprOrd()
Local cValor  := Transform(SET->ET_SALDO,cPValor)

If li > 58
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
Endif

li++
@ li,010 PSAY STR0012+&cOrdem+" "+Trim(SET->ET_NOME)+" "+; //"CAJA CHICA: "
Iif( mv_par05==3,Iif( SET->ET_SITUAC=="0",STR0013+; //"(En Abierto - Saldo: "
AllTrim(cValor)+")",STR0014),"") //"(Cerrada)"

li:=li+1

cOrdAnt	 :=	&cOrdem
nNrComp  := 0
nVlrRnd  := 0
nTotAdia := 0
nVlrRep  := 0
lRepos   := .F.
nVlrGst  := 0

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ IMPRDET  ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao da Linha detalhe                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImprDet()

Do Case
	Case EU_TIPO == "00"
		nNrComp ++
		nVlrRnd += If( !Empty(EU_BAIXA), EU_VALOR, 0)
		nVlrGst += EU_VALOR
	Case EU_TIPO == "01"
		nTotAdia += EU_VALOR
	Case EU_TIPO == "02"
		nTotAdia -= EU_VALOR
	Case EU_TIPO $ "10|12|11|13"
		If lRepos
			@ li,000 PSAY 	STR0015 //"Reposicion/Cierre"
			@ li,023 PSAY 	DToC(EU_DTDIGIT)
			@ li,034 PSAY 	nVlrRep 	Picture cPValor
			@ li,051 PSAY 	nVlrRnd 	Picture cPValor
			@ li,068 PSAY 	If(EU_TIPO $ "11|13", EU_VALOR, 0)	Picture cPValor
			@ li,085 PSAY 	nNrComp		Picture cPQuant
			@ li,097 PSAY 	nVlrGst		Picture cPValor
			@ li,114 PSAY 	nTotAdia	Picture cPValor
			li++
			nVlrRep := 0
			nVlrRnd := 0
			nNrComp := 0
			nTotAdia := 0
			nVlrGst := 0
		EndIf
		If EU_TIPO$"10|12"
			nVlrRep  := EU_VALOR
			lRepos   := .T.
			dDtDigit := EU_DTDIGIT
		Else
			lRepos  := .F.
		EndIf
Endcase

If li > 55
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
Endif

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FR580TIT ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Montagem do titulo do relatorio (antes e depois das pergs) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FR580Tit()
// Informe de fechemento de caixinhas
If mv_par05 = 1        // SITUACAO EM ABERTO
	Titulo := STR0001+" "+STR0005  //"Situacao: Em aberto"
ElseIf mv_par05 = 2    // SITUACAO FECHADO
	Titulo := STR0001+" "+STR0006  //"Sitaucao: Fechadas"
ElseIf mv_par05 = 3      // AMBAS SITUACOES
	Titulo := STR0001+" "+STR0007  //"Situacao: Todas"
EndIf
Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FR580FIM ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a ultima sequencia de fechamento para a data       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fr580Fim( cCaixa, dDtDigit)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FR580Fim( cCaixa, dDtDigit)
Local aAreaAnt := GetArea()
Local cSeqFim
dDtDigit := If( dDtDigit==nil, dDataBase, dDtDigit)

dbSelectArea("SEU")
dbSetOrder(4)  // filial+caixa+dtdigit
DbSeek(xFilial()+cCaixa+DTOS(dDtDigit+1),.T.)
dbSkip(-1)
cSeqFim := EU_SEQCXA
cSeqFim := Soma1(cSeqFim)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona-se no ultimo registro (fechamento) dessa sequen.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSetOrder(5)  // FILIAL+CAIXA+SEQCXA+NUMERO
DbSeek(xFilial()+mv_par01+cSeqFim,.T.)
dbSkip(-1)
cSeqFim := EU_SEQCXA

RestArea(aAreaAnt)
Return cSeqFim


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FR580INI ³ Autor ³ Leonardo Ruben        ³ Data ³ 04.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a primeira sequencia de reposicao para a data      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fr580Ini( cCaixa, dDtDigit)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINR580                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FR580Ini( cCaixa, dDtDigit)
Local aAreaAnt := GetArea()
Local cSeqIni
dDtDigit := If( dDtDigit==nil, dDataBase, dDtDigit)

dbSelectArea("SEU")
dbSetOrder(4)  // filial+caixa+dtdigit
DbSeek(xFilial()+cCaixa+DTOS(dDtDigit),.T.)
If Eof()
	dbSkip(-1)
EndIf
If Bof() .or. cCaixa <> EU_CAIXA  // nao ha registros para esse caixinha
	cSeqIni := "000001"
Else
	cSeqIni := EU_SEQCXA
EndIf

RestArea(aAreaAnt)
Return cSeqIni

//Gestao Corporativa - Início
Static Function AjustaSX1()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local aArea := GetArea()

dbSelectArea("SX1")
dbSetOrder(1)

If !MsSeek(PadR("FIR580",Len(SX1->X1_GRUPO))+"06")
	//Pergunta 06 - Seleciona Filiais ?
	aHelpPor := {"Escolha Sim se deseja selecionar ","as filiais. ","(Esta pergunta somente terá efeito em ","ambiente TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpSpa := {"La opción Sí, permite seleccionar ","las sucursales. ","(Esta pregunta solo tendra efecto en el ","entorno TOTVSDBACCESS (TOPCONNECT) / ","TReport)"}
	aHelpEng := {"Enter Yes if you want to select ","the branches. ","(This question affects TOTVSDBACCESS ","(TOPCONNECT) / TReport environment only)"}
	PutSx1( "FIR580", "06", "Seleciona Filiais?" ,"¿Selecciona sucursales?" ,"Select Branches?","mv_ch6","N",1,0,2,"C","","","","S","mv_par06","Sim","Si ","Yes","","Nao","No","No","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
	PutSX1Help("P.FIR58006.",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

SX1->(dbCloseArea())

RestArea(aArea)

Return
//Gestao Corporativa - Fim

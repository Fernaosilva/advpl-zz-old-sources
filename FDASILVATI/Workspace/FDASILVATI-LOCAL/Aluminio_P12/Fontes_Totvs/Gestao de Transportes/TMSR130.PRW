#INCLUDE "TMSR130.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR130   ³ Autor ³Rodolfo K. Rosseto     ³ Data ³05/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime Resumo de Coletas nao Efetuadas.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSR130()

Local oReport
Local aArea    := GetArea()
Local aHlpPor1 := {"Informe qual o filtro para as ","ocorrências, será utilizado no ","processamento do relatório, de acordo ","com o seu responsável: ","Não Tem - filtra as ocorrências que","nao tem nenhum responsável.","Transportadora - filtra as ocorrências","cujo responsável seja a transportadora.","Cliente - filtra as ocorrências cujo ","responsável seja o cliente.","Motorista - filtra as ocorrências cujo","responsável seja o motorista.","Todos - o relatório não utiliza filtro,","considera todas as ocorrências."}
Local aHlpIng1 := {"Enter the filter for the occurrences ","that will be used to process the report",", according to its responsible: None - ","filters the occurrences that have no ","responsible. Carrier - filters the ","occurrences whose responsible is the ","carrier. Customer - filters the ","occurrences whose responsible is the ","customer.Driver - filters the ","occurrences whose responsible is the ","driver. All - the report does not use ","a filter, considers all the occurrences."}
Local aHlpEsp1 := {"Informe cual es el filtro para las ","ocurrencias, sera utilizado en el ","proceso de informe, de acuerdo con el ","responsable: No Tiene - Filtra las ","ocurrencias que no tienen ningun ","resposable.Transportadora - Filtra las ","ocurrencias por las cuales el ","resposable es la transportadora.Cliente"," - Filtra las ocurrencias por las ","cuales es responsable el conductor.","Todos - El informe no utiliza filtro, ","considera todas las ocurrencias."}

PutHelp("P.TMR13006.",aHlpPor1,aHlpIng1,aHlpEsp1,.T.)

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR130R3()
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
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
Static Function ReportDef()

Local oReport
Local oFilial
Local oTipCol
Local oResp
Local oItens
Local aArea     := GetArea()
Local cAliasDUA := GetNextAlias()
Local nQtdTot   := 0

//-- Ajusta Perguntas
TMSR130Sx1("TMR130")

oReport := TReport():New("TMSR130",STR0020,"TMR130", {|oReport| ReportPrint(oReport,cAliasDUA,@nQtdTot)},STR0021)
oReport:SetTotalInLine(.F.)
Pergunte("TMR130",.F.)

oFilial := TRSection():New(oReport,STR0022,{"DUA"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:SetTotalInLine(.F.)
TRCell():New(oFilial,"M0_CODFIL","",STR0022,/*Picture*/,15,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasDUA)->DUA_FILOCO,"M0_FILIAL") })

oTipCol := TRSection():New(oFilial,STR0023,{"DT5"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTipCol:SetTotalInLine(.F.)
TRCell():New(oTipCol,"DT5_TIPCOL","DT5",STR0023,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oResp := TRSection():New(oTipCol,STR0024,{"DT2"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oResp:SetTotalInLine(.F.)
TRCell():New(oResp,"DT2_RESOCO","DT2",STR0024,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oItens := TRSection():New(oResp,STR0025,{"DUA"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItens:SetTotalInLine(.F.)
TRCell():New(oItens,"DUA_CODOCO"	,"DUA",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"DT2_DESCRI"	,"DT2",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasDUA)->DESCRICAO })
TRCell():New(oItens,"QTDE"			,""	,STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItens,"PERC"     	,""	,STR0028,"@E 999.99",6,/*lPixel*/, {|| TMR130Acum(0,(cAliasDUA)->QTDE,nQtdTot,"1") } )
TRCell():New(oItens,"ACUMULADO" 	,""	,STR0029,"@E 999.99",6,/*lPixel*/, {||  TMR130Acum(oItens:Cell("PERC"):Uprint,(cAliasDUA)->QTDE,nQtdTot,"2") } )

TRFunction():New(oItens:Cell("QTDE")	,,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oItens:Cell("PERC")	,,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

RestArea(aArea)

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasDUA,nQtdTot)

Local cSerTms   := StrZero(1,Len(DT2->DT2_SERTMS)) // Coleta
Local cTipOco   := StrZero(4,Len(DT2->DT2_TIPOCO)) // Retorno
Local cCond     := ''
Local cWhere    := ''

nQtdTot         := TmsR130Qtd()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MakeSqlExpr(oReport:uParam)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatorio da secao Ocorrencias                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:Section(1):BeginQuery()

cCond := "%"
If mv_par06 <> 5 //-- Ambas
	cCond += "AND DT2_RESOCO = '" + AllTrim(Str(mv_par06-1)) + "' "
EndIf
cCond += "%"

cWhere := "%"
If mv_par05 <> 3 //-- Ambas
	cWhere += "AND DT5_TIPCOL  = '" + AllTrim(Str(mv_par05)) + "' "
EndIf
cWhere += "%"

	BeginSql Alias cAliasDUA

	SELECT DUA_FILIAL, DUA_FILOCO, DT5_TIPCOL, DT2_RESOCO, DUA_CODOCO, COUNT(DUA_CODOCO) QTDE,
			 MAX(DT2_DESCRI) DESCRICAO

	FROM %table:DUA% DUA

	JOIN %table:DT5% DT5
	ON  DT5_FILIAL  = %xFilial:DT5%
	AND DT5_FILDOC = DUA_FILDOC
	AND DT5_DOC    = DUA_DOC
	AND DT5_SERIE  = DUA_SERIE
	AND DT5.%NotDel%

	JOIN %table:DT2% DT2
	ON  DT2_FILIAL = %xFilial:DT2%
	AND DT2_SERTMS = %Exp:cSerTms%
	AND DT2_TIPOCO = %Exp:cTipOco%
	AND DT2.%NotDel%
	%Exp:cCond%

	WHERE DUA_FILIAL = %xFilial:DUA%
		AND DUA_CODOCO = DT2_CODOCO
		AND DUA_SERTMS = DT2_SERTMS
		AND DUA_FILOCO BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
		AND DUA_DATOCO BETWEEN %Exp:Dtos(mv_par03)% AND %Exp:Dtos(mv_par04)%
		AND DUA.%NotDel%
		%Exp:cWhere%

	GROUP BY DUA_FILIAL, DUA_FILOCO, DT5_TIPCOL, DT2_RESOCO, DUA_CODOCO
	ORDER BY DUA_FILIAL, DUA_FILOCO, DT5_TIPCOL, DT2_RESOCO, DUA_CODOCO
	
	EndSql

oReport:Section(1):EndQuery()

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasDUA)->DUA_FILOCO == cParam },{ || (cAliasDUA)->DUA_FILOCO })

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter({ |cParam| (cAliasDUA)->DUA_FILOCO+(cAliasDUA)->DT5_TIPCOL == cParam },{ || (cAliasDUA)->DUA_FILOCO+(cAliasDUA)->DT5_TIPCOL })

oReport:Section(1):Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):Section(1):SetParentFilter({ |cParam| (cAliasDUA)->DUA_FILOCO+(cAliasDUA)->DT5_TIPCOL+(cAliasDUA)->DT2_RESOCO == cParam },{ || (cAliasDUA)->DUA_FILOCO+(cAliasDUA)->DT5_TIPCOL+(cAliasDUA)->DT2_RESOCO })

oReport:Section(1):Print()
  
TMR130Acum(0,0,0,"3") //Zerar variaveis statics

oReport:SetMeter(DUA->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR130Acum³ Autor ³Rodolfo K. Rosseto     ³ Data ³05/06/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Calcula o valor do Acumulado                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Numerico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Valor Acumulado das Ocorrencias                     ³±±
±±³          ³ExpN2 - Quantidade de Ocorrencias                           ³±±
±±³          ³ExpN3 - Quantidade Total de Coletas                         ³±±
±±³          ³ExpC1 - Acao(1=Percentual;2=Acumulado;3=Zerar Variaveis)    ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR130Acum(nValor,nQtd,nQtdTot,cAcao)

Static nAcumulado := 0
Static nPerc      := 0
Static nQtdOco    := 0

If cAcao == "3" //--Zera as variaveis staticas
	nAcumulado := 0
	nPerc      := 0
	nQtdOco    := 0
ElseIf cAcao == "1" //--Calcula o Percentual
	nQtdOco    += nQtd
	nPerc := (nQtd / nQtdTot) * 100
	If nQtdOco == nQtdTot
		nPerc := 100 - nAcumulado
	EndIf
ElseIf cAcao == "2" //--Calcula o acumulado
	nAcumulado += nValor
EndIf

Return (IIf(cAcao == "1",Round(nPerc,2),Round(nAcumulado,2)))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR130R3³ Autor ³ Rodrigo Gomes         ³ Data ³21.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Resumo de Coletas nao Efetuadas.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR130()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 												                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR130R3()

Local wnrel   := "TMSR130"			//'Nome do Arquivo utilizado no Spool'

Local cDesc1  := STR0001  //"RESUMO DE COLETAS NAO EFETUADAS"
Local cDesc2  := STR0002  //"Emite Resumo de Coletas nao Efetuadas"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local Tamanho := "M" 				// P/M/G

Private cString := "DUA" 			//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 }  //"Zebrado"###"Administracao"
Private nLastKey:= 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo  := STR0006 //"Coletas nao efetuadas por ocorrencia"
Private lEnd    := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog:= "TMSR130"
Private cArqTmp := ""
Private cPerg   := "TMR130"
Private nQtdTot := 0

//-- Ajusta Perguntas
TMSR130Sx1(cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Filial Ocorrencia De                         ³
//³ mv_par02	 // Filial Ocorrencia Ate                        ³
//³ mv_par03	 // Periodo De                                   ³
//³ mv_par04	 // Periodo Ate                                  ³
//³ mv_par05	 // Tipo de Coleta (Digitada/Automatica/Ambas)   ³
//³ mv_par06	 // Resp. Ocorr.(Nao Tem/Transp/Cliente/Mot/Ambas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
Endif


// Chamada da rotina de armazenamento de dados...
Processa({||TMSR130TRB() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR130Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho,)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR130TRB³ Autor ³Rodrigo Gomes          ³ Data ³19.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados      				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSR130TRB()

Local cQuery   := ""
Local cTipOco  := StrZero(4,Len(DT2->DT2_TIPOCO))

DbSelectArea("DUA")
DbSetOrder(1)
DbSelectArea("DT2")
DbSetOrder(1)

cQuery := " SELECT DUA.DUA_FILOCO FILOCO, DT5.DT5_TIPCOL TIPCOL, DT2.DT2_RESOCO RESOCO, "
cQuery += " DUA.DUA_CODOCO CODOCO, MAX(DT2.DT2_DESCRI) DESCRI, COUNT(DUA.DUA_CODOCO) QTDE "
cQuery += "   FROM " + RetSqlName("DT2") + " DT2 "
cQuery += "   JOIN " + RetSqlName("DUA") + " DUA "
cQuery += "     ON  DT2.DT2_FILIAL = '" + xFilial("DT2") + "' "
cQuery += "     AND DT2.DT2_TIPOCO = '" + cTipOco + "' "
If mv_par06 <> 5	
	cQuery += "     AND DT2.DT2_RESOCO = '" + AllTrim(Str(mv_par06-1)) + "' "
EndIf
cQuery += "     AND DT2.D_E_L_E_T_ <> '*' "
cQuery += "     AND DUA.DUA_FILIAL = '" + xFilial("DUA") + "' "
cQuery += "     AND DUA.DUA_CODOCO = DT2.DT2_CODOCO "
cQuery += "     AND DUA.DUA_SERTMS = DT2.DT2_SERTMS "
cQuery += "     AND DUA.DUA_FILOCO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "     AND DUA.DUA_DATOCO BETWEEN '" + DTOS(mv_par03)+ "' AND '" + DTOS(mv_par04) + "' "
cQuery += "     AND DUA.D_E_L_E_T_ <> '*' "
cQuery += "   JOIN " + RetSqlName("DT5") + " DT5 "
cQuery += "     ON  DT5.DT5_FILIAL  = '" + xFilial("DT5") + "' "
cQuery += "     AND DT5.DT5_FILDOC = DUA.DUA_FILDOC "
cQuery += "     AND DT5.DT5_DOC    = DUA.DUA_DOC "
cQuery += "     AND DT5.DT5_SERIE  = DUA.DUA_SERIE "
If mv_par05 <> 3 //-- Ambas
	cQuery += "     AND DT5.DT5_TIPCOL  = '" + AllTrim(Str(mv_par05)) + "' "
EndIf
cQuery += "     AND DT5.D_E_L_E_T_ <> '*' "
cQuery += " GROUP BY DUA.DUA_FILOCO, DT5.DT5_TIPCOL, DT2.DT2_RESOCO, DUA.DUA_CODOCO "
cQuery += " ORDER BY DUA.DUA_FILOCO, DT5.DT5_TIPCOL, DT2.DT2_RESOCO, DUA.DUA_CODOCO "
		
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
	
//-- Retorna a Qtde Total de Coletas	
nQtdTot := TmsR130Qtd()

Return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR130Imp³ Autor ³Rodrigo Gomes          ³ Data ³19.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao relacao das coletas nao efetuadas por acorrencia ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR130Imp(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local nTotQtde := 0
Local nTotPerc := 0
Local cbTxt	   := Space(10)
Local cbCont   := 00
Local cFilOco  := ""
Local aAreaSM0 := SM0->(GetArea())
Local nAcum    := 0
Local cTipCol  := ""
Local cResOco  := ""
Local cDescRes := ""
Local nTotQtdRes := 0
Local nTotPerRes := 0
Local nTotQtdTip := 0
Local nTotPerTip := 0
Local nPerc    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo	:= IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag := 1
Private Cabec1 := ""
Private Cabec2 := "" 
Private li := 80
//                   1         2         3         4         5         6         7         8
//         012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0009 //"Cod.   Ocorrencia                                      Qtd. Percentual Acumulado"
//         XXXX - X-----------------40-------------------X     99,999     999,99    999,99
            
DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While !Eof() 
	IncRegua()

  	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0008 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf                        
    
    If li > 59  
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		cFilOco := ""
	EndIf
		
	If cFilOco <> TRB->FILOCO
		li++
		@ li, 000 PSay STR0010 + " " + Posicione("SM0",1,cEmpAnt+TRB->FILOCO,"M0_FILIAL") // "Filial "
		cFilOco := TRB->FILOCO
		cTipCol := ""
	EndIf

	If cTipCol <> TRB->TIPCOL
		li++
		@ li,000 PSay __PrtFatLine()
		li ++
		@ li, 000 PSay STR0012 + ": " + If(TRB->TIPCOL=="1",STR0013,STR0014) // "Tipo de Coleta" ### "Digitada" ### "Automatica"
		li++
		cTipCol := TRB->TIPCOL
		cResOco := ""
	EndIf

	If cResOco <> TRB->RESOCO
		@ li,000 PSay __PrtThinLine()
		li ++
		If TRB->RESOCO == "0"
			cDescRes:= STR0015 // "Nao Tem"
		ElseIf TRB->RESOCO == "1"
			cDescRes:= STR0016 // "Transportadora"
		ElseIf TRB->RESOCO == "2"
			cDescRes:= STR0017 // "Cliente"
		ElseIf TRB->RESOCO == "3"
			cDescRes:= STR0018 // "Motorista"
		EndIf
		@ li, 000 PSay STR0019 + ": " + cDescRes   // "Resp. Ocorrencia"
		li+=2
		cResOco := TRB->RESOCO
	EndIf

	nPerc := (TRB->QTDE / nQtdTot) * 100
	nAcum += nPerc

	@ li, 000 PSay TRB->CODOCO	
	@ li, 007 PSay TRB->DESCRI
	@ li, 052 PSay Transform(TRB->QTDE, PesqPict("DUA","DUA_QTDOCO"))
  	@ li, 063 PSay Transform(nPerc, "@E 999.99")
  	@ li, 073 PSay Transform(nAcum, "@E 999.99")
	li++
   	nTotQtde += TRB->QTDE
	nTotPerc += nPerc

	//-- Total por Resp. e Tipo Ocorr.
	nTotQtdRes += TRB->QTDE
	nTotPerRes += nPerc
	nTotQtdTip += TRB->QTDE
	nTotPerTip += nPerc

	TRB->(DBSkip())

	//-- Total por Responsavel
	If cResOco <> TRB->RESOCO .Or. cTipCol <> TRB->TIPCOL
		@ li,000 PSay __PrtThinLine()
		li ++
		@ li, 040 PSay STR0007 //"Total"
		@ li, 052 PSay Transform(nTotQtdRes, PesqPict("DUA","DUA_QTDOCO"))
	  	@ li, 063 PSay Transform(nTotPerRes, "@E 999.99")
		li++
		nTotQtdRes := 0
		nTotPerRes := 0
	EndIf   

Enddo                 

If nTotQtde > 0 .AND. nTotPerc > 0  
	li ++	
	@ li,000 PSay __PrtThinLine()
	li ++
	      	//      012345678901234567890123456789012345678901234567890123456789012345678901234567890
          //        XXXX - X-----------------40-------------------X  9---9---9   9---9--9  9---9--9
	@ li, 000 PSay STR0011 // "TOTAL.........................................."
	@ li, 052 PSay Transform(nTotQtde,PesqPict("DUA","DUA_QTDOCO")) 
   @ li, 063 PSay Transform(nTotPerc, "@E 999.99") 
Endif 

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EnDif   			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios						             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

// Apaga arquivo temporario    
Ferase(cArqTmp+GetDbExtension())
Ferase(cArqTmp+OrdBagExt())

RestArea ( aAreaSM0 )

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsR130Qtd³ Autor ³ Eduardo de Souza      ³ Data ³ 14/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Qtde Total de Coletas                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsR130Qtd()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsR130Qtd()

Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local cTipOco   := StrZero(4,Len(DT2->DT2_TIPOCO))
Local nQtdeTot  := 0

cQuery := " SELECT COUNT(DUA.DUA_CODOCO)AS QTDE "
cQuery += "   FROM " + RetSqlName("DT2") + " DT2 "
cQuery += "   JOIN " + RetSqlName("DUA") + " DUA "
cQuery += "     ON  DT2.DT2_FILIAL = '" + xFilial("DT2") + "' "
cQuery += "     AND DT2.DT2_TIPOCO = '" + cTipOco + "' "
If mv_par06 <> 5
	cQuery += "     AND DT2.DT2_RESOCO = '" + AllTrim(Str(mv_par06-1)) + "' "
EndIf
cQuery += "     AND DT2.D_E_L_E_T_ <> '*' "
cQuery += "     AND DUA.DUA_FILIAL = '" + xFilial("DUA") + "' "
cQuery += "     AND DUA.DUA_CODOCO = DT2.DT2_CODOCO "
cQuery += "     AND DUA.DUA_SERTMS = DT2.DT2_SERTMS "
cQuery += "     AND DUA.DUA_FILOCO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
cQuery += "     AND DUA.DUA_DATOCO BETWEEN '" + DTOS(mv_par03)+ "' AND '" + DTOS(mv_par04) + "' "
cQuery += "     AND DUA.D_E_L_E_T_ <> '*' "
If mv_par05 <> 3 //-- Ambas
	cQuery += "   JOIN " + RetSqlName("DT5") + " DT5 "
	cQuery += "     ON  DT5.DT5_FILIAL  = '" + xFilial("DT5") + "' "
	cQuery += "     AND DT5.DT5_FILDOC = DUA.DUA_FILDOC "
	cQuery += "     AND DT5.DT5_DOC    = DUA.DUA_DOC "
	cQuery += "     AND DT5.DT5_SERIE  = DUA.DUA_SERIE "
	cQuery += "     AND DT5.DT5_TIPCOL  = '" + AllTrim(Str(mv_par05)) + "' "
	cQuery += "     AND DT5.D_E_L_E_T_ <> '*' "
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

nQtdeTot := QTDE
(cAliasQry)->(DbCloseArea())

Return nQtdeTot

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR130Sx1³ Autor ³ Eduardo de Souza      ³ Data ³ 14/05/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR130Sx1(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Grupo de Perguntas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR130Sx1(cPerg)

SX1->(DbSetOrder(1))
If SX1->( MsSeek("TMR13006")) .And. !("Todos" $ SX1->X1_DEF05)
	Reclock("SX1",.F.)
	SX1->(dbDelete())
	SX1->(MsUnLock())
EndIf

PutSx1(cPerg,"05","Tipo de Coleta ?","¿Tipo de Recol. ?","Type of pickup ?","mv_ch5","N", 1,0,3,"C","","","","","mv_par05",;
		"Digitada","Digitada","Entered","","Automatica","Automatica","Automatic","Ambas","Ambas","Both")
PutSx1(cPerg,"06", "Resp. Ocorrencia ?","¿Resp. Ocurrencia ?","In-Charg Occurr. ?","mv_ch6","N", 1,0,5,"C","","","","","mv_par06",;
		"Nao Tem","No hay","Has not","","Transportadora","Transportadora","Carrier",	"Cliente","Cliente","Client",;
		"Motorista","Conductor","Driver","Todos","Todos","All")
Return
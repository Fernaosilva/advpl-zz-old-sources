#INCLUDE "TMSR460.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR460  ³ Autor ³ Eduardo de Souza      ³ Data ³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Resumo de Frete. 						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR460()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR460R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 30/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR460                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}

oReport:= TReport():New("TMSR460",STR0018,"TMR460", {|oReport| ReportPrint(oReport,cAliasQry)},STR0019) // "Resumo de Frete" ### "Emite o resumo de Frete conforme os parametros informados"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//-- Atualiza as perguntas de impressao.
TMSR460SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Periodo De                                    ³
//³ mv_par02	 // Periodo Ate                                   ³
//³ mv_par03	 // Filial Origem De                              ³
//³ mv_par04	 // Filial Origem Ate                             ³
//³ mv_par05	 // Filial Destino De                             ³
//³ mv_par06	 // Filial Destino Ate                            ³
//³ mv_par07	 // Tipo de Transporte De                         ³
//³ mv_par08	 // Tipo de Transporte Ate                        ³
//³ mv_par09	 // Tipo de Relatorio (Analitico/Sintetico)       ³
//³ mv_par10	 // Imprime (Expedido/Recebido)                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(oReport:uParam,.F.)

Aadd( aOrdem, STR0020 ) // "Filial"

oFilial := TRSection():New(oReport,STR0021,{"DT6"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:SetTotalInLine(.F.)
oFilial:SetTotalText(STR0036) //-- "Total Origem"
oFilial:lReadOnly := .T.
TRCell():New(oFilial,"DT6_FILDOC","DT6",STR0021   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilial,"DES_FILORI",""   ,STR0022   ,/*Picture*/,15/*Tamanho*/,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDOC,"M0_FILIAL") } )
TRCell():New(oFilial,"EST_FILORI",""   ,STR0023   ,/*Picture*/,2 /*Tamanho*/,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDOC,"M0_ESTENT") } )
TRCell():New(oFilial,"SIG_FILORI",""   ,STR0024   ,/*Picture*/,5 /*Tamanho*/,/*lPixel*/, {|| Padr(Tabela("M1",(cAliasQry)->DT6_FILDOC,.F.),3) } )

oResumo := TRSection():New(oFilial,STR0041,{"DT6"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oResumo:SetTotalInLine(.F.)
oResumo:lReadOnly := .T.
TRCell():New(oResumo,"DT6_FILDES","DT6",STR0038		,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oResumo,"SIG_FILDES",""   ,STR0024   ,/*Picture*/,5 /*Tamanho*/,/*lPixel*/, {|| Padr(Tabela("M1",(cAliasQry)->DT6_FILDES,.F.),3) },,,,,,.F.)
TRCell():New(oResumo,"DT6_TIPTRA",""   ,STR0025   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/, {|| Iif((cAliasQry)->DT6_TIPTRA=="1","R",Iif((cAliasQry)->DT6_TIPTRA=="2","A","F")) },,,,,,.F.)
TRCell():New(oResumo,"PESOPG"    ,""   ,STR0026   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/, {|| (cAliasQry)->PESOPG / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.F.)
TRCell():New(oResumo,"PESOAP"    ,""   ,STR0027   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/, {|| (cAliasQry)->PESOAP / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.F.)
TRCell():New(oResumo,"PESOTOT"   ,""   ,STR0028   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/, {|| ( (cAliasQry)->PESOPG + (cAliasQry)->PESOAP) / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"FREPG"     ,""   ,STR0029   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"PDGPG"     ,""   ,STR0030   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"IMPPG"     ,""   ,STR0031   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"DIFERPG"   ,""   ,STR0034   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"SUBTRBPG"  ,""   ,STR0035   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"TOTPG"     ,""   ,STR0028   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"FREAP"     ,""   ,STR0032   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"PDGAP"     ,""   ,STR0030   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"IMPAP"     ,""   ,STR0031   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"DIFERAP"   ,""   ,STR0034   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"SUBTRBAP"  ,""   ,STR0035   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumo,"TOTAP"     ,""   ,STR0028   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)

//-- O totalizador da pagina lEndPag deverá ser setado com .F. para controle de impressao do totalizador
TRFunction():New(oResumo:Cell("PESOPG"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("PESOAP"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("PESOTOT" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("FREPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("PDGPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("IMPPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("DIFERPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("SUBTRBPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("TOTPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("FREAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("PDGAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("IMPAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("DIFERAP" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("SUBTRBAP"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumo:Cell("TOTAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oFilialA := TRSection():New(oReport,STR0033,{"DT6"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFilialA:SetTotalInLine(.F.)
oFiliala:SetTotalText(STR0037) //-- "Total Destino"
oFilialA:lReadOnly := .T.
TRCell():New(oFilialA,"DT6_FILDES","DT6",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilialA,"DES_FILDES",""   ,STR0022   ,/*Picture*/,15/*Tamanho*/,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDES,"M0_FILIAL") } )
TRCell():New(oFilialA,"EST_FILDES",""   ,STR0023   ,/*Picture*/,2 /*Tamanho*/,/*lPixel*/, {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDES,"M0_ESTENT") } )
TRCell():New(oFilialA,"SIG_FILDES",""   ,STR0024   ,/*Picture*/,5 /*Tamanho*/,/*lPixel*/, {|| Padr(Tabela("M1",(cAliasQry)->DT6_FILDES,.F.),3) } )

oResumoA := TRSection():New(oFilialA,STR0041,{"DT6"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oResumoA:SetTotalInLine(.F.)
oResumoA:lReadOnly := .T.
TRCell():New(oResumoA,"DT6_FILDOC","DT6",STR0021   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oResumoA,"SIG_FILDOC",""   ,STR0024   ,/*Picture*/,5 /*Tamanho*/,/*lPixel*/, {|| Padr(Tabela("M1",(cAliasQry)->DT6_FILDOC,.F.),3) },,,,,,.F.)
TRCell():New(oResumoA,"DT6_TIPTRA",""   ,STR0025   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/, {|| Iif((cAliasQry)->DT6_TIPTRA=="1","R",Iif((cAliasQry)->DT6_TIPTRA=="2","A","F")) },,,,,,.F.)
TRCell():New(oResumoA,"PESOPG"    ,""   ,STR0026   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/,{|| (cAliasQry)->PESOPG / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.F.)
TRCell():New(oResumoA,"PESOAP"    ,""   ,STR0027   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/,{|| (cAliasQry)->PESOAP / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.F.)
TRCell():New(oResumoA,"PESOTOT"   ,""   ,STR0028   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/, {|| ( (cAliasQry)->PESOPG + (cAliasQry)->PESOAP ) / If(mv_par11==1,1,1000) },"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"FREPG"     ,""   ,STR0029   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"PDGPG"     ,""   ,STR0030   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"IMPPG"     ,""   ,STR0031   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"DIFERPG"   ,""   ,STR0034   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"SUBTRBPG"  ,""   ,STR0035   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"TOTPG"     ,""   ,STR0028   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"FREAP"     ,""   ,STR0032   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"PDGAP"     ,""   ,STR0030   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"IMPAP"     ,""   ,STR0031   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"DIFERAP"   ,""   ,STR0034   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"SUBTRBAP"  ,""   ,STR0035   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)
TRCell():New(oResumoA,"TOTAP"     ,""   ,STR0028   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT",,,.T.)

//-- O totalizador da pagina lEndPag deverá ser setado com .T. para controle de impressao do totalizador
TRFunction():New(oResumoA:Cell("PESOPG"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("PESOAP"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("PESOTOT" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("FREPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("PDGPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("IMPPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("DIFERPG" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("SUBTRBPG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("TOTPG"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("FREAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("PDGAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("IMPAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("DIFERAP" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("SUBTRBAP"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oResumoA:Cell("TOTAP"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR520                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,oCusto,oTotal1,oTotal2)

Local cFilAli := TMSR460Ali()
Local cSelect := ""
Local cWhere  := ""
Local cOrder  := ""
Local nCnt    := 0
Local cTitulo := ""

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

If mv_par10 = 1 //--Expedido
	cTitulo := " " + STR0039 + " ( " + DtoC(mv_par01) + " a " + DtoC(mv_par02) + " ) "
ElseIf mv_par10 = 2 //--Recebido
	cTitulo := " " + STR0040 + " ( " + DtoC(mv_par01) + " a " + DtoC(mv_par02) + " ) "
EndIf
oReport:SetTitle(oReport:Title() + cTitulo)

If !Empty(cFilAli)
	cSelect := "%MAX(CASE WHEN DT6_FILDES IN (" + cFilAli + ") THEN DT6_FILDOC ELSE DT6_FILDES END ) DT6_FILDES,%"
Else
	cSelect := "%MAX(DT6_FILDES) DT6_FILDES,%"
EndIf

cWhere := "%"
If mv_par12 == 1
	cWhere += " AND F2_VALICM > 0 "
ElseIf mv_par12 == 2
	cWhere += " AND F2_VALISS > 0 "
EndIf
cWhere += "%"

//-- Ordem dos dados
cOrder := "%"
If mv_par10 == 1
	cOrder += " DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_TIPTRA "
ElseIf mv_par10 == 2 //-- Recebido
	cOrder += " DT6_FILIAL, DT6_FILDES, DT6_FILDOC, DT6_TIPTRA "
EndIf
cOrder += "%"

If mv_par10 == 1
	//-- Filtragem do relatório
	//-- Query do relatório da secao 1
	oReport:Section(1):BeginQuery()	
	BeginSql Alias cAliasQry
		SELECT DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_TIPTRA, 
		       SUM(CASE WHEN TIPFRE = '1' THEN PESO   ELSE 0 END ) PESOPG, 
		       SUM(CASE WHEN TIPFRE = '1' THEN VALFRE ELSE 0 END ) FREPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALPDG ELSE 0 END ) PDGPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALIMP ELSE 0 END ) IMPPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN DIFER  ELSE 0 END ) DIFERPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN SUBTRB ELSE 0 END ) SUBTRBPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALTOT ELSE 0 END ) TOTPG,
		       SUM(CASE WHEN TIPFRE = '2' THEN PESO   ELSE 0 END ) PESOAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALFRE ELSE 0 END ) FREAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALPDG ELSE 0 END ) PDGAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALIMP ELSE 0 END ) IMPAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN DIFER  ELSE 0 END ) DIFERAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN SUBTRB ELSE 0 END ) SUBTRBAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALTOT ELSE 0 END ) TOTAP 
		   FROM (
		        SELECT DT6_FILIAL, DT6_FILDOC, 
		               %Exp:cSelect%
		               DT6_TIPTRA, MAX(DT6_TIPFRE) TIPFRE, MAX(DT6_PESO) PESO, MAX(DT6_VALFRE) VALFRE,
		               MAX(DT6_VALIMP) VALIMP, MAX(DT6_VALTOT) VALTOT, MAX(F2_ICMSDIF) DIFER ,
		               MAX(F2_ICMSRET) SUBTRB,
		               MAX(CASE WHEN DT8_CODPAS = ' ' THEN DT8_VALPAS ELSE 0 END ) VALPDG 
		           FROM %table:DT6% DT6 
		           JOIN %table:DT8% DT8 
		               ON DT8_FILIAL = %xFilial:DT8%
		               AND DT8_FILDOC = DT6_FILDOC 
		               AND DT8_DOC   = DT6_DOC 
		               AND DT8_SERIE = DT6_SERIE 
		               AND DT8.%NotDel%
		            JOIN %table:SF2% SF2 
		               ON F2_FILIAL   = DT6_FILDOC 
		               AND F2_DOC     = DT6_DOC 
		               AND F2_SERIE   = DT6_SERIE 
		               AND F2_CLIENTE = DT6_CLIDEV 
		               AND F2_LOJA    = DT6_LOJDEV 
		               AND SF2.%NotDel%
						   %Exp:cWhere%
		            WHERE DT6_FILIAL = %xFilial:DT6%
							AND DT6_FILDOC BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
							AND DT6_FILDES BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
							AND DT6_DATEMI BETWEEN %Exp:DtoS(mv_par01)% AND %Exp:DtoS(mv_par02)%
							AND DT6_TIPTRA BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
		               AND DT6.%NotDel%
		            GROUP BY DT6_FILIAL, DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_TIPTRA ) TOTAL 
		    GROUP BY DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_TIPTRA
		    ORDER BY %Exp:cOrder%
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
Else
	//-- Filtragem do relatório
	//-- Query do relatório da secao 1
	oReport:Section(2):BeginQuery()	
	BeginSql Alias cAliasQry
		SELECT DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_TIPTRA, 
		       SUM(CASE WHEN TIPFRE = '1' THEN PESO   ELSE 0 END ) PESOPG, 
		       SUM(CASE WHEN TIPFRE = '1' THEN VALFRE ELSE 0 END ) FREPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALPDG ELSE 0 END ) PDGPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALIMP ELSE 0 END ) IMPPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN DIFER  ELSE 0 END ) DIFERPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN SUBTRB ELSE 0 END ) SUBTRBPG,
		       SUM(CASE WHEN TIPFRE = '1' THEN VALTOT ELSE 0 END ) TOTPG,
		       SUM(CASE WHEN TIPFRE = '2' THEN PESO   ELSE 0 END ) PESOAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALFRE ELSE 0 END ) FREAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALPDG ELSE 0 END ) PDGAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALIMP ELSE 0 END ) IMPAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN DIFER  ELSE 0 END ) DIFERAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN SUBTRB ELSE 0 END ) SUBTRBAP,
		       SUM(CASE WHEN TIPFRE = '2' THEN VALTOT ELSE 0 END ) TOTAP 
		   FROM (
		        SELECT DT6_FILIAL, DT6_FILDOC, 
		               %Exp:cSelect%
		               DT6_TIPTRA, MAX(DT6_TIPFRE) TIPFRE, MAX(DT6_PESO) PESO, MAX(DT6_VALFRE) VALFRE,
		               MAX(DT6_VALIMP) VALIMP, MAX(DT6_VALTOT) VALTOT, MAX(F2_ICMSDIF) DIFER ,
		               MAX(F2_ICMSRET) SUBTRB,
		               MAX(CASE WHEN DT8_CODPAS = ' ' THEN DT8_VALPAS ELSE 0 END ) VALPDG 
		           FROM %table:DT6% DT6 
		           JOIN %table:DT8% DT8 
		               ON DT8_FILIAL = %xFilial:DT8%
		               AND DT8_FILDOC = DT6_FILDOC 
		               AND DT8_DOC   = DT6_DOC 
		               AND DT8_SERIE = DT6_SERIE 
		               AND DT8.%NotDel%
		            JOIN %table:SF2% SF2 
		               ON F2_FILIAL   = DT6_FILDOC 
		               AND F2_DOC     = DT6_DOC 
		               AND F2_SERIE   = DT6_SERIE 
		               AND F2_CLIENTE = DT6_CLIDEV 
		               AND F2_LOJA    = DT6_LOJDEV 
		               AND SF2.%NotDel%
						   %Exp:cWhere%
		            WHERE DT6_FILIAL = %xFilial:DT6%
							AND DT6_FILDOC BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
							AND DT6_FILDES BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
							AND DT6_DATEMI BETWEEN %Exp:DtoS(mv_par01)% AND %Exp:DtoS(mv_par02)%
							AND DT6_TIPTRA BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
		               AND DT6.%NotDel%
		            GROUP BY DT6_FILIAL, DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_TIPTRA ) TOTAL 
		    GROUP BY DT6_FILIAL, DT6_FILDOC, DT6_FILDES, DT6_TIPTRA
		    ORDER BY %Exp:cOrder%
	EndSql 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Metodo EndQuery ( Classe TRSection )                                    ³
	//³                                                                        ³
	//³Prepara o relatório para executar o Embedded SQL.                       ³
	//³                                                                        ³
	//³ExpA1 : Array com os parametros do tipo Range                           ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)
EndIf

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT6_FILDOC == cParam }, { || (cAliasQry)->DT6_FILDOC } )

oReport:Section(2):Section(1):SetParentQuery()
oReport:Section(2):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT6_FILDES == cParam }, { || (cAliasQry)->DT6_FILDES } )

If mv_par10 == 1 //-- Expedido
	If mv_par09 == 2 //--Sintetico
		//--Estes titulos precisam estar em branco pois na immpressao do relatorio
		//do tipo Sintetico nao pode aparecer a descricao destes tres campos
		oReport:Section(1):Section(1):Cell("DT6_FILDES"):SetTitle("")
		oReport:Section(1):Section(1):Cell("SIG_FILDES"):SetTitle("")
		oReport:Section(1):Section(1):Cell("DT6_TIPTRA"):SetTitle("")
		oReport:Section(1):Section(1):Hide()
	EndIf
	oReport:Section(1):Print()
ElseIf mv_par10 == 2 //-- Recebido
	If mv_par09 == 2 //-- Sintetico
		//--Estes titulos precisam estar em branco pois na immpressao do relatorio
		//do tipo Sintetico nao pode aparecer a descricao destes tres campos
		oReport:Section(2):Section(1):Cell("DT6_FILDOC"):SetTitle("")
		oReport:Section(2):Section(1):Cell("SIG_FILDOC"):SetTitle("")
		oReport:Section(2):Section(1):Cell("DT6_TIPTRA"):SetTitle("")
		oReport:Section(2):Section(1):Hide()
	EndIf
	oReport:Section(2):Print()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR460R3³ Autor ³ Eduardo de Souza      ³ Data ³ 07/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Resumo de Frete. 						                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR460()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR460R3()

Local wnrel      := "TMSR460"
Local Titulo     := STR0001 // "Resumo de Frete"
Local cDesc1     := STR0002 // "Emite o resumo de Frete"
Local cDesc2     := STR0003 // "conforme os parametros informados"
Local cDesc3     := ""
Local cString    := "DT6"
Local cPerg      := "TMR460"
Local Tamanho    := "G"
Local lEnd       := .F.
Local cNomeProg  := "TMSR460"
Local cAliasTRB  := ""

Private nLastKey  := 0
Private aReturn   := {STR0004, 1,STR0005, 1, 2, 1, "", 1 } // "Zebrado" ### "Administracao"
Private cArqTmp   := ""

//-- Atualiza as perguntas de impressao.
TMSR460SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Periodo De                                    ³
//³ mv_par02	 // Periodo Ate                                   ³
//³ mv_par03	 // Filial Origem De                              ³
//³ mv_par04	 // Filial Origem Ate                             ³
//³ mv_par05	 // Filial Destino De                             ³
//³ mv_par06	 // Filial Destino Ate                            ³
//³ mv_par07	 // Tipo de Transporte De                         ³
//³ mv_par08	 // Tipo de Transporte Ate                        ³
//³ mv_par09	 // Tipo de Relatorio (Analitico/Sintetico)       ³
//³ mv_par10	 // Imprime (Expedido/Recebido)                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

//-- Adiciona ao Titulo ( Expedido / Recebido )
Titulo := AllTrim(Titulo)
If mv_par10 == 1
	Titulo += " " + STR0013 //-- Expedido
ElseIf mv_par10 == 2
	Titulo += " " + STR0014 //-- Recebido
EndIf

//-- Adiciona ao Titulo o periodo solicitado.
Titulo += " ( " + DtoC(mv_par01) + " a " + DtoC(mv_par02) + " ) "

If nLastKey == 27
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	DbSelectArea(cString)
	DbSetOrder(1)
	DbClearFilter()
	Return
Endif

// Chamada da rotina de armazenamento de dados...
Processa({||TMSR460Trb(@cAliasTRB) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR460Imp(@lEnd,wnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)},Titulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR460SX1³ Autor ³Eduardo de Souza       ³ Data ³ 07/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas (SX1)                 				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR460SX1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR460                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR460SX1()

SX6->(DbSetOrder(1))
If SX6->(!MsSeek(xFilial("SX6")+"MV_COMPPDG"))
	CriarSX6("MV_COMPPDG", "C",STR0017, " ") //"Codigo do Componente de Pedagio"
EndIf

PutSx1( "TMR460", "01","Período De ?"					,"¿De Periodo ?"				,"From period ?"			,"mv_ch1","D" , 8,0,0,"G","",""   ,"","","mv_par01")
PutSx1( "TMR460", "02","Período Até ?"					,"¿A Periodo ?"				,"To period ?"				,"mv_ch2","D" , 8,0,0,"G","",""   ,"","","mv_par02")
PutSx1( "TMR460", "03","Filial Origem De ?"			,"¿De Suc. Origen ?"			,"From origin branch ?"	,"mv_ch3","C" , 2,0,0,"G","","DLB","","","mv_par03")
PutSx1( "TMR460", "04","Filial Origem Até ?"			,"¿A Suc. Origen ?"			,"To origin branch ?"	,"mv_ch4","C" , 2,0,0,"G","","DLB","","","mv_par04")
PutSx1( "TMR460", "05","Filial Destino De ?"			,"¿De Suc. Destino ?"		,"From destin.branch ?"	,"mv_ch5","C" , 2,0,0,"G","","DLB","","","mv_par05")
PutSx1( "TMR460", "06","Filial Destino Até ?"		,"¿A Suc. Destino ?"			,"To destin. branch ?"	,"mv_ch6","C" , 2,0,0,"G","","DLB","","","mv_par06")
PutSx1( "TMR460", "07","Tipo de Transporte De ?"	,"¿De Tipo de Transporte ?","From transp. type ?"	,"mv_ch7","C" , 1,0,0,"G","","DLG","","","mv_par07")
PutSx1( "TMR460", "08","Tipo de Transporte Até ?"	,"¿A Tipo de Transp. ?"		,"To transp. type ?"		,"mv_ch8","C" , 1,0,0,"G","","DLG","","","mv_par08")
PutSx1( "TMR460", "09","Tipo de Relatório ?"			,"¿Tipo de Informe ?"		,"Report type ?"			,"mv_ch9","N" , 1,0,1,"C","",""   ,"","","mv_par09","Analítico","Analitico","Detailed","","Sintético","Sintetico","Summarizd")
PutSx1( "TMR460", "10","Imprime ?"						,"¿Imprime ?"					,"Print ?"					,"mv_chA","N" , 1,0,1,"C","",""   ,"","","mv_par10","Expedido","Expedido","Issued","","Recebido","Recibido","Received")
PutSx1( "TMR460", "11","Imprime Peso ?"				,"¿Imprime Peso ?"			,"Print weight ?"			,"mv_chB","N" , 1,0,1,"C","",""   ,"","","mv_par11","Normal","Normal","Normal","","Tonelada","Tonelada","Ton")
PutSx1( "TMR460", "12","Imposto ?"				      ,"¿impuesto ?"			      ,"Tax ?"			         ,"mv_chC","N" , 1,0,1,"C","",""   ,"","","mv_par12","ICMS"  ,"ICMS"  ,"ICMS"  ,"","ISS"     ,"ISS"     ,"ISS","Ambos")
PutHelp("P.TMR46012.",{"Informe o imposto que deverá ser ","impresso no relatório"},{},{},.F.)
PutHelp("P.TMR46007.",{"Informe se o tipo de transporte","inicial para o processamento será","Rodoviário, Aéreo ou Fluvial."},{},{},.T.)
PutHelp("P.TMR46008.",{"Informe se o tipo de transporte","final para o processamento será","Rodoviário, Aéreo ou Fluvial."},{},{},.T.)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR460TRB³ Autor ³Eduardo de Souza       ³ Data ³ 07/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR460TRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR460                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR460TRB(cAliasTRB)

Local cQuery      := ""
Local lAnalitico  := (mv_par09 == 1) //-- Analitico
Local cCodPasPDG  := AllTrim(GetMv("MV_COMPPDG",.F.,""))
Local lVer811	   := .F.
Local cFilAli     := TMSR460Ali()

cAliasTRB   := GetNextAlias()
lVer811	   := DT8->(FieldPos('DT8_CODPRO'))>0

cQuery := " SELECT "
If lAnalitico //-- Analitico
	cQuery += " FILDOC, FILDES, TIPTRA, "
	cQuery += " MAX(SX51.X5_DESCRI) SIGLAO, MAX(SX52.X5_DESCRI) SIGLAD,
Else
	If mv_par10 == 1 //-- Expedido
		cQuery += " FILDOC, TIPTRA, MAX(SX51.X5_DESCRI) SIGLAO, "
	ElseIf mv_par10 == 2 //-- Recebido
		cQuery += " FILDES, TIPTRA, MAX(SX52.X5_DESCRI) SIGLAD, "
	EndIf
EndIf
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN PESO   ELSE 0 END ) PESOPG  , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN VALFRE ELSE 0 END ) FREPG   , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN VALPDG ELSE 0 END ) PDGPG   , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN VALIMP ELSE 0 END ) IMPPG   , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN VALTOT ELSE 0 END ) TOTPG   , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN DIFER  ELSE 0 END ) DIFERPG , "
cQuery += " SUM(CASE WHEN TIPFRE = '1' THEN SUBTRB ELSE 0 END ) SUBTRBPG, "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN PESO   ELSE 0 END ) PESOAP  , "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN VALFRE ELSE 0 END ) FREAP   , "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN VALPDG ELSE 0 END ) PDGAP   , "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN VALIMP ELSE 0 END ) IMPAP   , "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN DIFER  ELSE 0 END ) DIFERAP , "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN SUBTRB ELSE 0 END ) SUBTRBAP, "
cQuery += " SUM(CASE WHEN TIPFRE = '2' THEN VALTOT ELSE 0 END ) TOTAP     "
cQuery += " FROM ( "
cQuery += "   SELECT Max(DT6_FILDOC) FILDOC, "
If !Empty(cFilAli)
	cQuery += "   			Max(CASE WHEN DT6_FILDES IN (" + cFilAli + ") THEN DT6_FILDOC ELSE DT6_FILDES END ) FILDES, "
Else
	cQuery += "   			Max(DT6_FILDES) FILDES, "
EndIf
cQuery += "   			Max(DT6_TIPTRA) TIPTRA, "
cQuery += "          Max(DT6_TIPFRE) TIPFRE, Max(DT6_PESO)   PESO   , Max(DT6_VALFRE) VALFRE, "
cQuery += "          Max(DT6_VALIMP) VALIMP, "
cQuery += "          Max(DT6_VALTOT) VALTOT , "
cQuery += "          Max(F2_ICMSDIF) DIFER , "
cQuery += "          Max(F2_ICMSRET) SUBTRB, "
cQuery += "          Max(CASE WHEN DT8_CODPAS = '" + cCodPasPDG + "' THEN DT8_VALPAS ELSE 0 END ) VALPDG "
cQuery += " FROM "
cQuery += RetSqlName("DT6") + " DT6 "
cQuery += " JOIN "
cQuery += RetSqlName("DT8") + " DT8 "
cQuery += "   ON  DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "   AND DT6.DT6_FILDOC BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
cQuery += "   AND DT6.DT6_FILDES BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
cQuery += "   AND DT6.DT6_DATEMI BETWEEN '" + DtoS(mv_par01) + "' AND '" + DtoS(mv_par02) + "' "
cQuery += "   AND DT6.DT6_TIPTRA BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
cQuery += "   AND DT6.D_E_L_E_T_ = ' ' "
cQuery += "   AND DT8.DT8_FILIAL = '" + xFilial("DT8") + "' "
cQuery += "   AND DT8.DT8_FILDOC = DT6.DT6_FILDOC "
cQuery += "   AND DT8.DT8_DOC    = DT6.DT6_DOC "
cQuery += "   AND DT8.DT8_SERIE  = DT6.DT6_SERIE "
cQuery += "   AND DT8.D_E_L_E_T_ = ' ' "
cQuery += " JOIN "
cQuery += RetSqlName("SF2") + " SF2 "
cQuery += "   ON F2_FILIAL = DT6_FILDOC "
cQuery += "   AND F2_DOC   = DT6_DOC "
cQuery += "   AND F2_SERIE = DT6_SERIE "
cQuery += "   AND F2_CLIENTE = DT6_CLIDEV "
cQuery += "   AND F2_LOJA    = DT6_LOJDEV "
cQuery += "   AND SF2.D_E_L_E_T_ = ' ' "
If mv_par12 == 1
	cQuery += " AND F2_VALICM > 0 "
ElseIf mv_par12 == 2
	cQuery += " AND F2_VALISS > 0 "
EndIf
cQuery += " GROUP BY DT6_FILDOC, DT6_DOC, DT6_SERIE ) TOTAL
cQuery += " LEFT JOIN "
cQuery += RetSqlName("SX5") + " SX51 "
cQuery += "   ON  SX51.X5_FILIAL = '" + xFilial("SX5") + "' "
cQuery += "   AND SX51.X5_TABELA = 'M1' "
cQuery += "   AND SX51.X5_CHAVE = FILDOC "
cQuery += "   AND SX51.D_E_L_E_T_ = ' ' "
cQuery += " LEFT JOIN "
cQuery += RetSqlName("SX5") + " SX52  "
cQuery += "   ON  SX52.X5_FILIAL = '" + xFilial("SX5") + "' "
cQuery += "   AND SX52.X5_TABELA = 'M1' "
cQuery += "   AND SX52.X5_CHAVE = FILDES "
cQuery += "   AND SX52.D_E_L_E_T_ = ' ' "

//-- Agrupamento de dados
If lAnalitico //-- Analitico
	cQuery += " GROUP BY FILDOC, FILDES, TIPTRA, SX51.X5_DESCRI, SX52.X5_DESCRI "
Else
	If mv_par10 == 1 //-- Expedido
		cQuery += " GROUP BY FILDOC, TIPTRA, SX51.X5_DESCRI "
	ElseIf mv_par10 == 2 //-- Recebido
		cQuery += " GROUP BY FILDES, TIPTRA, SX52.X5_DESCRI "
	EndIf
EndIf

//-- Ordem dos dados
If mv_par10 == 1
	If lAnalitico //-- Analitico
		cQuery += " ORDER BY FILDOC, FILDES, TIPTRA "
	Else
		cQuery += " ORDER BY FILDOC, TIPTRA "
	EndIf
ElseIf mv_par10 == 2 //-- Recebido
	If lAnalitico //-- Analitico
		cQuery += " ORDER BY FILDES, FILDOC, TIPTRA "
	Else
		cQuery += " ORDER BY FILDES, TIPTRA "
	EndIf
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR460Imp³ Autor ³Eduardo de Souza       ³ Data ³ 07/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Analis de Rentabilidade 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR460Imp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR460                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR460Imp(lEnd,wnrel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)

Local cbCont      := 00
Local Cbtxt	      := Space( 10 )
Local Cabec1      := STR0007 //"            ---------------- P E S O ----------------- ------------------- F R E T E  P A G O -------------------- ----------------- F R E T E  A  P A G A R -----------------" 
Local Cabec2      := STR0008 //"Fil.Origem  Transp.        Pago      A Pagar        Total          Frete        Pedagio           ICMS          Total          Frete        Pedagio           ICMS          Total"
Local cFilDoc     := ""
Local cFilDes     := ""
Local cTipTra     := ""
Local nPesoCIF    := 0
Local nFreteCIF   := 0
Local nPdgCIF     := 0
Local nImpCIF     := 0
Local nRetCIF     := 0
Local nDifCIF     := 0
Local nTotCIF     := 0
Local nPesoFOB    := 0
Local nFreteFOB   := 0
Local nPdgFOB     := 0
Local nImpFOB     := 0
Local nRetFOB     := 0
Local nDifFOB     := 0
Local nTotFOB     := 0
Local nTPesoCIF   := 0
Local nTFreteCIF  := 0
Local nTPdgCIF    := 0
Local nTImpCIF    := 0
Local nTRetCIF    := 0
Local nTDifCIF    := 0
Local nTTotCIF    := 0
Local nTPesoFOB   := 0
Local nTFreteFOB  := 0
Local nTPdgFOB    := 0
Local nTImpFOB    := 0
Local nTRetFOB    := 0
Local nTDifFOB    := 0
Local nTTotFOB    := 0
Local nTamVFre    := TamSx3("DT6_VALFRE")[1]+TamSx3("DT6_VALFRE")[2]+2
Local cPictValFre := PesqPict("DT6","DT6_VALFRE")
Local aAreaSM0    := SM0->(GetArea())
Local cDescriTot  := ""
Local lAnalitico  := (mv_par09 == 1) //-- Analitico
Local lImpTot     := .F.
Local cSiglaO     := ""
Local cSiglaD     := ""
Local nDivPeso    := If(mv_par11==1,1,1000) //-- Normal ### Tonelada

m_pag := 1
li    := 80

DbSelectArea(cAliasTRB)
DbGoTop()
SetRegua(RecCount())
While (cAliasTRB)->(!Eof())	

	IncRegua()
	lImpTot   := .T.
	cTipTra   := (cAliasTRB)->TIPTRA
	nPesoCIF  := (cAliasTRB)->PESOPG
	nFreteCIF := (cAliasTRB)->FREPG
	nPdgCIF   := (cAliasTRB)->PDGPG
	nImpCIF   := (cAliasTRB)->IMPPG
	nRetCIF   := (cAliasTRB)->SUBTRBPG
	nDifCIF   := (cAliasTRB)->DIFERPG
	nTotCIF   := (cAliasTRB)->TOTPG
	nPesoFOB  := (cAliasTRB)->PESOAP
	nFreteFOB := (cAliasTRB)->FREAP
	nPdgFOB   := (cAliasTRB)->PDGAP
	nImpFOB   := (cAliasTRB)->IMPAP
	nRetFOB   := (cAliasTRB)->SUBTRBAP
	nDifFOB   := (cAliasTRB)->DIFERAP
	nTotFOB   := (cAliasTRB)->TOTAP

	If lAnalitico //-- Analitico
		cSiglaO   := SubsTr(AllTrim((cAliasTRB)->SIGLAO),1,3)
		cSiglaD   := SubsTr(AllTrim((cAliasTRB)->SIGLAD),1,3)
	Else
		If mv_par10 == 1 //-- Expedido
			cSiglaO := SubsTr(AllTrim((cAliasTRB)->SIGLAO),1,3)
		ElseIf mv_par10 == 2 //-- Recebido
			cSiglaD := SubsTr(AllTrim((cAliasTRB)->SIGLAD),1,3)
		EndIf
	EndIf

	If Empty(cSiglaO)
		cSiglaO := "   "
	EndIf

	If Empty(cSiglaD)
		cSiglaD := "   "
	EndIf

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf			

	//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//            -------------------- P E S O --------------------- -------------------------- F R E T E  P A G O --------------------------- ------------------------ F R E T E  A  P A G A R ------------------------
	//Origem  Trp.            Pago          A Pagar            Total          Frete    Pedagio    Imposto ICMS Retid ICMS Difer          Total          Frete    Pedagio    Imposto ICMS Retid ICMS Difer          Total
	//XX XXX  X   999,999,999.9999 999,999,999.9999 999,999,999.9999 999,999,999.99 999,999.99 999,999.99 999,999.99 999,999.99 999,999,999.99 999,999,999.99 999,999.99 999,999.99 999,999.99 999,999.99 999,999,999.99
	If li > 55
		//-- Verifica se o relatorio eh recebido ou expedido sintetico
		If ( mv_par10 == 1 .And. lAnalitico ) .Or. ( !lAnalitico .And. mv_par10 == 2 )
			Cabec2 := STR0016 //-- "Fil.Destino Transp.            Pago          A Pagar            Total          Frete        Pedagio           ICMS          Total          Frete        Pedagio           ICMS          Total"
		EndIf
		Cabec(titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		//-- Imprime o filial origem/destino na quebra de pagina.
		If lAnalitico 
			If mv_par10 == 1 //-- Expedido
				cFilDoc := (cAliasTRB)->FILDOC
				@ li,005 PSAY STR0011 + (cAliasTRB)->FILDOC + " " + ; // "Filial Origem: "
					Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILDOC,"M0_FILIAL") + " " + ;
					SM0->M0_ESTCOB + " " + cSiglaO
				li++
			ElseIf mv_par10 == 2 //-- Recebido
				cFilDes    := (cAliasTRB)->FILDES
				@ li,005 PSAY STR0009 + (cAliasTRB)->FILDES + " " + ; // "Filial Destino: "
					Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILDES,"M0_FILIAL") + " " + ;
					SM0->M0_ESTCOB + " " + cSiglaD
				li++
			EndIf
			cFilDoc := (cAliasTRB)->FILDOC
			cFilDes := (cAliasTRB)->FILDES
		EndIf
	Else
		//-- Imprime o filial origem/destino (Cabecalho).
		If lAnalitico 
			If mv_par10 == 1 //-- Expedido
				If (cAliasTRB)->FILDOC <> cFilDoc
					cFilDoc := (cAliasTRB)->FILDOC
					@ li,005 PSAY STR0011 + (cAliasTRB)->FILDOC + " " + ; // "Filial Origem: "
						Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILDOC,"M0_FILIAL") + " " + ;
						SM0->M0_ESTCOB + " " + cSiglaO
					li++
				EndIf
			ElseIf mv_par10 == 2 //-- Recebido
				If (cAliasTRB)->FILDES <> cFilDes
					cFilDes    := (cAliasTRB)->FILDES
					@ li,005 PSAY STR0009 + (cAliasTRB)->FILDES + " " + ; // "Filial Destino: "
						Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILDES,"M0_FILIAL") + " " + ;
						SM0->M0_ESTCOB + " " + cSiglaD
					li++
				EndIf
			EndIf
			cFilDoc := (cAliasTRB)->FILDOC
			cFilDes := (cAliasTRB)->FILDES
		EndIf
	EndIf

	//-- Imprime o filial origem/destino.
	If ( mv_par10 == 1 .And. lAnalitico ) .Or. ( !lAnalitico .And. mv_par10 == 2 )
		@ li,000 PSAY If(!Empty((cAliasTRB)->FILDES),(cAliasTRB)->FILDES,"  ")
		@ li,003 PSAY cSiglaD
		cDescriTot := STR0012 //-- Tot Orig
	ElseIf ( mv_par10 == 2 .And. lAnalitico ) .Or. ( !lAnalitico .And. mv_par10 == 1 )
		@ li,000 PSAY If(!Empty((cAliasTRB)->FILDOC),(cAliasTRB)->FILDOC,"  ")
		@ li,003 PSAY cSiglaO
		cDescriTot := STR0010 //-- Tot Dest
	EndIf

	//-- Tipo de Transporte
	If cTipTra == StrZero(1,Len(DT6->DT6_TIPTRA)) //-- Rodoviario
		@ li,008 PSAY "R"
	ElseIf cTipTra == StrZero(2,Len(DT6->DT6_TIPTRA)) //-- Aereo
		@ li,008 PSAY "A"
	ElseIf cTipTra == StrZero(3,Len(DT6->DT6_TIPTRA)) //-- Fluvial
		@ li,008 PSAY "F"
	EndIf

	//-- Peso
	@ li,015 PSAY Right(Transform((nPesoCIF/nDivPeso) ,"@E 999,999,999.9999" ),15)
	@ li,032 PSAY Right(Transform((nPesoFOB/nDivPeso) ,"@E 999,999,999.9999" ),15)
	@ li,049 PSAY Right(Transform(((nPesoCIF+nPesoFOB)/nDivPeso),"@E 999,999,999.9999" ),15)
	//-- Frete Pago
	@ li,066 PSAY Right(Transform(nFreteCIF-nPdgCIF,cPictValFre),nTamVFre)
	@ li,081 PSAY Right(Transform(nPdgCIF  ,"@E 9,999,999.99"),11)
	@ li,092 PSAY Right(Transform(nImpCIF  ,"@E 9,999,999.99"),11)
	@ li,103 PSAY Right(Transform(nRetCIF  ,"@E 9,999,999.99"),11)
	@ li,114 PSAY Right(Transform(nDifCIF  ,"@E 9,999,999.99"),11)
	@ li,124 PSAY Right(Transform(nTotCIF  ,cPictValFre),nTamVFre)
	//-- Frete A Pagar
	@ li,140 PSAY Right(Transform(nFreteFOB-nPdgFOB,cPictValFre),nTamVFre)
	@ li,155 PSAY Right(Transform(nPdgFOB  ,"@E 9,999,999.99"),11)
	@ li,165 PSAY Right(Transform(nImpFOB  ,"@E 9,999,999.99"),11)
	@ li,177 PSAY Right(Transform(nRetFOB  ,"@E 9,999,999.99"),11)
	@ li,188 PSAY Right(Transform(nDifFOB  ,"@E 9,999,999.99"),11)
	@ li,199 PSAY Right(Transform(nTotFOB  ,cPictValFre),nTamVFre)

	nTPesoCIF  += nPesoCIF
	nTFreteCIF += nFreteCIF
	nTPdgCIF   += nPdgCIF
	nTImpCIF   += nImpCIF
	nTRetCIF   += nRetCIF
	nTDifCIF   += nDifCIF
	nTTotCIF   += nTotCIF
	nTPesoFOB  += nPesoFOB
	nTFreteFOB += nFreteFOB
	nTPdgFOB   += nPdgFOB
	nTImpFOB   += nImpFOB
	nTRetFOB   += nRetFOB
	nTDifFOB   += nDifFOB
	nTTotFOB   += nTotFOB

	(cAliasTRB)->(DbSkip())

	//-- Impressao dos Totais
	If lAnalitico 
		If ( mv_par10 == 1 .And. (cAliasTRB)->FILDOC <> cFilDoc ) .Or. ;
			( mv_par10 == 2 .And. (cAliasTRB)->FILDES <> cFilDes )
			li++
			@ li,000 PSAY cDescriTot
			//-- Peso
			@ li,015 PSAY Right(Transform((nTPesoCIF/nDivPeso) ,"@E 999,999,999.9999" ),15)
			@ li,032 PSAY Right(Transform((nTPesoFOB/nDivPeso) ,"@E 999,999,999.9999" ),15)
			@ li,049 PSAY Right(Transform(((nTPesoCIF+nTPesoFOB)/nDivPeso),"@E 999,999,999.9999" ),15)
			//-- Frete Pago
			@ li,066 PSAY Right(Transform(nTFreteCIF-nTPdgCIF,cPictValFre),nTamVFre)
			@ li,081 PSAY Right(Transform(nTPdgCIF  ,"@E 9,999,999.99"),11)
			@ li,092 PSAY Right(Transform(nTImpCIF  ,"@E 9,999,999.99"),11)
			@ li,103 PSAY Right(Transform(nTRetCIF  ,"@E 9,999,999.99"),11)
			@ li,114 PSAY Right(Transform(nTDifCIF  ,"@E 9,999,999.99"),11)
			@ li,124 PSAY Right(Transform(nTTotCIF  ,cPictValFre),nTamVFre)	
			//-- Frete A Pagar
			@ li,140 PSAY Right(Transform(nTFreteFOB-nTPdgFOB,cPictValFre),nTamVFre)
			@ li,155 PSAY Right(Transform(nTPdgFOB  ,"@E 9,999,999.99"),11)
			@ li,165 PSAY Right(Transform(nTImpFOB  ,"@E 9,999,999.99"),11)
			@ li,177 PSAY Right(Transform(nTRetFOB  ,"@E 9,999,999.99"),11)
			@ li,188 PSAY Right(Transform(nTDifFOB  ,"@E 9,999,999.99"),11)
			@ li,199 PSAY Right(Transform(nTTotFOB  ,cPictValFre),nTamVFre)

			li++
			nTPesoCIF  := 0
			nTFreteCIF := 0
			nTPdgCIF   := 0
			nTImpCIF   := 0
			nTTotCIF   := 0
			nTPesoFOB  := 0
			nTFreteFOB := 0
			nTPdgFOB   := 0
			nTImpFOB   := 0
			nTTotFOB   := 0
		EndIf
	EndIf
	li++
EndDo

//-- Impressao dos Totais
If !lAnalitico .And. lImpTot
	li++
	@ li,000 PSAY STR0015 //-- Geral
	//-- Peso
	@ li,015 PSAY Right(Transform((nTPesoCIF/nDivPeso) ,"@E 999,999,999.9999" ),15)
	@ li,032 PSAY Right(Transform((nTPesoFOB/nDivPeso) ,"@E 999,999,999.9999" ),15)
	@ li,049 PSAY Right(Transform(((nTPesoCIF+nTPesoFOB)/nDivPeso), "@E 999,999,999.9999" ),15)
	//-- Frete Pago
	@ li,066 PSAY Right(Transform(nTFreteCIF-nTPdgCIF,cPictValFre),nTamVFre)
	@ li,081 PSAY Right(Transform(nTPdgCIF  ,"@E 9,999,999.99"),11)
	@ li,092 PSAY Right(Transform(nTImpCIF  ,"@E 9,999,999.99"),11)
	@ li,103 PSAY Right(Transform(nTRetCIF  ,"@E 9,999,999.99"),11)
	@ li,114 PSAY Right(Transform(nTDifCIF  ,"@E 9,999,999.99"),11)
	@ li,124 PSAY Right(Transform(nTTotCIF  ,cPictValFre),nTamVFre)	
	//-- Frete A Pagar
	@ li,140 PSAY Right(Transform(nTFreteFOB-nTPdgFOB,cPictValFre),nTamVFre)
	@ li,155 PSAY Right(Transform(nTPdgFOB  ,"@E 9,999,999.99"),11)
	@ li,165 PSAY Right(Transform(nTImpFOB  ,"@E 9,999,999.99"),11)
	@ li,177 PSAY Right(Transform(nTRetFOB  ,"@E 9,999,999.99"),11)
	@ li,188 PSAY Right(Transform(nTDifFOB  ,"@E 9,999,999.99"),11)
	@ li,199 PSAY Right(Transform(nTTotFOB  ,cPictValFre),nTamVFre)
	li++

EndIf

If Li != 80
	roda(CbCont,cbtxt,Tamanho)
EndIf

//-- Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

//-- Apaga arquivos tempor rios
If Select(cAliasTRB) > 0
	(cAliasTRB)->(DbCloseArea())
EndIf

RestArea( aAreaSM0 )

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR460Ali³ Autor ³Eduardo de Souza       ³ Data ³ 01/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna as filiais validas           					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR460Ali()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR460                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR460Ali()

Local cFilAli  := ''
Local aAreaSM0 := SM0->(GetArea())
Local aFilAli  := {}

If SM0->(MsSeek(cEmpAnt))
	aFilAli:= FWAllFilial(,,SM0->M0_CODIGO)
		
	If Ascan( aFilAli, { |x| x == SM0->M0_CODIGO } ) == 0
		cFilAli += ",'" + SM0->M0_CODFIL + "'"
	EndIf	
EndIf

RestArea( aAreaSM0 )

Return SubStr(cFilAli,2)

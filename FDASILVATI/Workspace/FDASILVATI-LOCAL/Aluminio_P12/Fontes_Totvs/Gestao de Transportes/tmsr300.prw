#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSR300.CH"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR300  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Analise de Carregamento                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR300()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR300R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oViagem
Local oVeiculo
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()
Local cAliasQry3 := GetNextAlias()
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport:= TReport():New("TMSR300",STR0023,"TMR300", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3)},STR0024) // "Relatorio de Analise de Carregamento" ### "Este programa ira emitir o relatorio de analise de carregamento de acordo com os parametros escolhidos pelo usuario"
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)
Pergunte(oReport:uParam,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aOrdem, STR0025 ) // "Fil. Viagem + Viagem"

oFilOri:= TRSection():New(oReport,STR0049,{"DTQ"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Filial"
oFilOri:SetTotalInLine(.F.)
oFilOri:SetPageBreak()
TRCell():New(oFilOri,"DTQ_FILORI","DTQ",/*cTitle*/ ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oFilOri,"DES.FILIAL",""   ,STR0028    ,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DTQ_FILORI,"M0_FILIAL") }) // "Descrição"

oViagem:= TRSection():New(oFilOri,STR0026,{"DTQ"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Viagem"
oViagem:SetTotalInLine(.F.)
TRCell():New(oViagem,"DTQ_VIAGEM","DTQ",/*cTitle*/ ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oVeiculo:= TRSection():New(oViagem,STR0027,{"DTQ","DTR","DA3"},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Veículos"
oVeiculo:SetTotalInLine(.F.)
TRCell():New(oVeiculo,"DTR_CODVEI",""   ,STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->CODVEI   })
TRCell():New(oVeiculo,"DA3_FROVEI","DA3",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->FROVEI   })
TRCell():New(oVeiculo,"DA3_PLACA" ,""   ,STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->PLACAVEI })
TRCell():New(oVeiculo,"DTR_CODRB1",""   ,STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->CODRB1   })
TRCell():New(oVeiculo,"DA3_PLACA" ,""   ,STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->PLACARB1 })
TRCell():New(oVeiculo,"DTR_CODRB2",""   ,STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->CODRB2   })
TRCell():New(oVeiculo,"DA3_PLACA" ,""   ,STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry2)->PLACARB2 })

oDocumento:= TRSection():New(oViagem,STR0026,{"DUD","DT6"},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Veículos"
oDocumento:SetTotalInLine(.F.)
TRCell():New(oDocumento,"DUD_FILMAN","DUD",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DUD_FILMAN + " - " + Padr(Tabela("M1",(cAliasQry3)->DUD_FILMAN,.F.),3) })
TRCell():New(oDocumento,"TIPO"      ,""   ,STR0035,/*Picture*/,1          ,/*lPixel*/, {|| (cAliasQry3)->TIPO } )
TRCell():New(oDocumento,"DT6_FILDES","DT6",STR0036,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DT6_FILDES + " - " + Padr(Tabela("M1",(cAliasQry3)->DT6_FILDES,.F.),3) })
TRCell():New(oDocumento,"DUD_FILDCA","DUD",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DUD_FILDCA + " - " + Padr(Tabela("M1",(cAliasQry3)->DUD_FILDCA,.F.),3) })
TRCell():New(oDocumento,"DUD_MANIFE","DUD",STR0038,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DUD_MANIFE })
If lDTX_SERMAN
	TRCell():New(oDocumento,"DUD_SERMAN","DUD",/*cTitle*/ ,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DUD_SERMAN })
EndIf
TRCell():New(oDocumento,"QTDCTR"    ,""   ,STR0039,/*Picture*/,4          ,/*lPixel*/, {|| (cAliasQry3)->QTDCTR     })
TRCell():New(oDocumento,"DT6_PESO"  ,"DT6",STR0040,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DT6_PESO   })
TRCell():New(oDocumento,"PESDIR"    ,""   ,STR0041,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| (cAliasQry3)->PESDIR     })
TRCell():New(oDocumento,"PESFRAC"   ,""   ,STR0042,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1]+TamSx3("DT6_PESO")[2],/*lPixel*/, {|| (cAliasQry3)->PESFRAC    })
TRCell():New(oDocumento,"DT6_PESCOB","DT6",STR0043,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAliasQry3)->DT6_PESCOB })
TRCell():New(oDocumento,"PESPAG"    ,""   ,STR0044,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1]+TamSx3("DT6_PESO"  )[2],/*lPixel*/, {|| ((cAliasQry3)->DT6_PESO / TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM)[1] ) * TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,,.T.)[11] })
TRCell():New(oDocumento,"FREDIR"    ,""   ,STR0045,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| (cAliasQry3)->FREDIR     })
TRCell():New(oDocumento,"FREFRAC"   ,""   ,STR0046,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| (cAliasQry3)->FREFRAC    })
TRCell():New(oDocumento,"CARDIR"    ,""   ,STR0047,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| ((cAliasQry3)->PESDIR  / TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM)[1] ) * TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,.T.,)[10] })
TRCell():New(oDocumento,"CARFRAC"   ,""   ,STR0048,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1]+TamSx3("DT6_VALTOT")[2],/*lPixel*/, {|| ((cAliasQry3)->PESFRAC / TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM)[1] ) * TmsTotVge((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,.T.,)[10] })

TRFunction():New(oDocumento:Cell("QTDCTR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("PESDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("PESFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("DT6_PESCOB"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("PESPAG"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("FREDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("FREFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("CARDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocumento:Cell("CARFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

TRFunction():New(oDocumento:Cell("QTDCTR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("PESDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("PESFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("DT6_PESCOB"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("PESPAG"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("FREDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("FREFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("CARDIR"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)
TRFunction():New(oDocumento:Cell("CARFRAC"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/,oFilOri)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR170                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2,cAliasQry3)
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT DTQ_FILIAL, DTQ_FILORI, DTQ_VIAGEM
		FROM %table:DTQ%
		WHERE DTQ_FILIAL = %xFilial:DTQ%
		  AND DTQ_FILORI >= %Exp:mv_par01%
	     AND DTQ_FILORI <= %Exp:mv_par02%
	     AND DTQ_TIPTRA BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	     AND DTQ_DATFEC = %Exp:Dtos(mv_par05)%
	     AND DTQ_SERTMS BETWEEN %Exp:mv_par06% AND %Exp:mv_par07%
	     AND %NotDel%
	   ORDER BY DTQ_FILIAL,DTQ_FILORI,DTQ_VIAGEM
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

//-- Query do relatório da secao 2
Begin Report Query oReport:Section(1):Section(1):Section(1)

BeginSql Alias cAliasQry2
	SELECT DTR_CODVEI CODVEI, DA3A.DA3_FROVEI FROVEI , DA3A.DA3_PLACA PLACAVEI,
	       DTR_CODRB1 CODRB1, DA3B.DA3_PLACA PLACARB1, DTR_FILIAL, 
	       DTR_CODRB2 CODRB2, DA3C.DA3_PLACA PLACARB2
		FROM %table:DTR% DTR
		JOIN %table:DA3% DA3A
			ON DA3A.DA3_FILIAL = %xFilial:DA3%
			AND DA3A.DA3_COD    = DTR_CODVEI
			AND DA3A.%NotDel%
		LEFT JOIN %table:DA3% DA3B
			ON DA3B.DA3_FILIAL = %xFilial:DA3%
			AND DA3B.DA3_COD    = DTR_CODRB1
			AND DA3B.%NotDel%
		LEFT JOIN %table:DA3% DA3C
			ON DA3C.DA3_FILIAL = %xFilial:DA3%
			AND DA3C.DA3_COD    = DTR_CODRB2
			AND DA3C.%NotDel%
		WHERE DTR_FILIAL =  %xFilial:DTR%
			AND DTR_FILORI = %report_param:(cAliasQry)->DTQ_FILORI%
			AND DTR_VIAGEM = %report_param:(cAliasQry)->DTQ_VIAGEM%
			AND DTR.%NotDel%
	   ORDER BY DTR_FILIAL, DTR_FILORI,DTR_VIAGEM, DTR_CODVEI
EndSql 

End Report Query oReport:Section(1):Section(1):Section(1)

//-- Query do relatório da secao 3
Begin Report Query oReport:Section(1):Section(1):Section(2)

If lDTX_SERMAN
	BeginSql Alias cAliasQry3
	SELECT (CASE WHEN DUD_FILORI = DUD_FILMAN THEN 'P' ELSE 'R' END) TIPO,
	        DT6_FILDES, DUD_FILDCA, DUD_MANIFE,DUD_SERMAN, COUNT(DUD_FILDCA) QTDCTR, SUM(DT6_PESO) DT6_PESO, 
	        (CASE WHEN MIN(DT6_PESO) >= 100 THEN SUM(DT6_PESO) ELSE 0 END) PESDIR ,
	        (CASE WHEN MIN(DT6_PESO) < 100  THEN SUM(DT6_PESO) ELSE 0 END) PESFRAC,
	        SUM(DT6_PESCOB) DT6_PESCOB, DUD_FILMAN, 
	        (CASE WHEN MIN(DT6_PESO) >= 100 THEN SUM(DT6_VALTOT) ELSE 0 END) FREDIR ,
	        (CASE WHEN MIN(DT6_PESO) < 100  THEN SUM(DT6_VALTOT) ELSE 0 END) FREFRAC
	    FROM (
 	SELECT DUD_FILDCA, DUD_FILORI,DUD_FILMAN, DUD_MANIFE, DUD_SERMAN, DT6_FILDES, DT6_PESO, DT6_PESCOB, DT6_VALTOT
			FROM %table:DUD% DUD
			JOIN %table:DT6% DT6
	        ON DT6_FILIAL = %xFilial:DT6%
	        AND DT6_FILDOC = DUD_FILDOC
	        AND DT6_DOC    = DUD_DOC
	        AND DT6_SERIE  = DUD_SERIE
			  AND DT6.%NotDel%
	      WHERE DUD_FILIAL = %xFilial:DUD%
	        AND DUD_FILORI = %report_param:(cAliasQry)->DTQ_FILORI%
	        AND DUD_VIAGEM = %report_param:(cAliasQry)->DTQ_VIAGEM%
	        AND DUD.%NotDel% ) QUERY
	     GROUP BY DUD_FILDCA, DUD_FILORI, DUD_FILMAN, DUD_MANIFE, DUD_SERMAN, DT6_FILDES
	     EndSql
Else
	BeginSql Alias cAliasQry3
	SELECT (CASE WHEN DUD_FILORI = DUD_FILMAN THEN 'P' ELSE 'R' END) TIPO,
	        DT6_FILDES, DUD_FILDCA, DUD_MANIFE, COUNT(DUD_FILDCA) QTDCTR, SUM(DT6_PESO) DT6_PESO, 
	        (CASE WHEN MIN(DT6_PESO) >= 100 THEN SUM(DT6_PESO) ELSE 0 END) PESDIR ,
	        (CASE WHEN MIN(DT6_PESO) < 100  THEN SUM(DT6_PESO) ELSE 0 END) PESFRAC,
	        SUM(DT6_PESCOB) DT6_PESCOB, DUD_FILMAN, 
	        (CASE WHEN MIN(DT6_PESO) >= 100 THEN SUM(DT6_VALTOT) ELSE 0 END) FREDIR ,
	        (CASE WHEN MIN(DT6_PESO) < 100  THEN SUM(DT6_VALTOT) ELSE 0 END) FREFRAC
	    FROM (
 	SELECT DUD_FILDCA, DUD_FILORI,DUD_FILMAN, DUD_MANIFE, DT6_FILDES, DT6_PESO, DT6_PESCOB, DT6_VALTOT
			FROM %table:DUD% DUD
			JOIN %table:DT6% DT6
	        ON DT6_FILIAL = %xFilial:DT6%
	        AND DT6_FILDOC = DUD_FILDOC
	        AND DT6_DOC    = DUD_DOC
	        AND DT6_SERIE  = DUD_SERIE
			  AND DT6.%NotDel%
	      WHERE DUD_FILIAL = %xFilial:DUD%
	        AND DUD_FILORI = %report_param:(cAliasQry)->DTQ_FILORI%
	        AND DUD_VIAGEM = %report_param:(cAliasQry)->DTQ_VIAGEM%
	        AND DUD.%NotDel% ) QUERY
	     GROUP BY DUD_FILDCA, DUD_FILORI, DUD_FILMAN, DUD_MANIFE, DT6_FILDES
	     EndSql
EndIf

End Report Query oReport:Section(1):Section(1):Section(2)

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DTQ->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTQ_FILORI  == cParam },{ || (cAliasQry)->DTQ_FILORI })

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSR300R3 ³ Autor ³ Henry Fila            ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Analise de Carregamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR300R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local Titulo  := STR0001 //"Relatorio de Analise de Carregamento"
Local cDesc1  := STR0002 //"Este programa ira emitir o relatorio diario de con-"
Local cDesc2  := STR0003 //"tratos emitidos de acordo com os parametros escolhi-"
Local cDesc3  := STR0004 //"dos pelo usuario"

Local cString := "DTQ"  // Alias utilizado na Filtragem
Local lDic    := .F. // Habilita/Desabilita Dicionario
Local lComp   := .T. // Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .T. // Habilita/Desabilita o Filtro
Local wnrel   := "TMSR300"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "TMSR300"  // nome do programa

Private Tamanho := "G" // P/M/G
Private Limite  := 220 // 80/132/220
Private cPerg   := "TMR300"  // Pergunta do Relatorio
Private aReturn := {STR0005, 1,STR0006, 1, 2, 1, "",1 }    //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd    := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as Perguntas Seleciondas                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,,lComp,Tamanho,lFiltro)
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

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)
	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Henry Fila            ³ Data ³24.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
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

Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo)

Local aStruQRY  := {}
Local aStruDTQ  := {}
Local aStruDUD  := {}
Local aVeiculos := {}
Local aTotais   := {}

Local cArqTRB   := ""
Local cQuery    := "" 
Local cCabec1   := STR0007 //"FILIAL   TIPO  FILIAL   FILIAL    NUMERO      QTDE   ------------------ PESO ------------------    PERC   --------- FRETE ----------   -------- CARRETO --------    PERC"
Local cCabec2   := STR0008 //"ORIGEM         DESTINO  DESCARGA  MANIFESTO   CTRCs     REAL  DIRETO FRACIONADO  COBRADO   PAGO    UTIL         DIRETO    FRACIONADO        DIRETO    FRACIONADO    UTIL"
Local cbCont    := 0   // Numero de Registros Processados                                                                                                                             
Local cbText    := ""
Local cIndDTQ   := ""             
Local cKeyDTQ   := ""
Local cCondDTQ  := ""
Local cAliasDTQ := "DTQ"
Local cAliasDUD := "DUD"
Local cAliasDT6 := "DT6"

Local cFilCtrl := ""
Local	cViagem  := ""
Local cFilMan  := ""
Local cManifes := ""
Local cNomeFil := ""

Local lQuery    := .F.
Local lSkip     := .F.

Local li        := 200 // Contador de Linhas
Local nIndDTQ   := 0
Local nQtdCtrc  := 0
Local nMvCgDir  := GetMv("MV_CARGDIR")
Local nPesoReal := 0
Local nPesoDir  := 0
Local nPesoFrac := 0
Local nPesoCob  := 0                
Local nRecSM0   := SM0->(Recno())
Local nPesoVei  := 0
Local nPosViagem:= 0
Local nPesoPago := 0
Local nVlrCtc   := 0

Local nTotTipoR := 0
Local nTotTipoP := 0
Local nTotQtdCtc:= 0
Local nTotPesRea:= 0
Local nTotPesDir:= 0
Local nTotPesFra:= 0
Local nTotPesCob:= 0
Local nTotPesPag:= 0

Local nTotFrtDir:= 0
Local nTotFrtFra:= 0

Local nTotCrtDir:= 0
Local nTotCrtFra:= 0


Local nTotFilP  := 0
Local nTotFilR  := 0
Local nTotFilC  := 0
Local nTotFilPR := 0
Local nTotFilPFr:= 0
Local nTotFilPCo:= 0
Local nTotFilPpg:= 0
Local nTotFilDir:= 0
Local nTotFilFrF:= 0
Local nTotFilCDr:= 0
Local nTotFilCFr:= 0
Local nTotFilPD := 0
Local aRetbox1  := {}
Local nTotGerP  := 0
Local nTotGerR  := 0
Local nTotGerC  := 0
Local nTotGerPR := 0
Local nTotGerPD := 0
Local nTotGerPFr:= 0
Local nTotGerPCo:= 0
Local nTotGerPpg:= 0
Local nTotGerDir:= 0
Local nTotGerFrF:= 0
Local nTotGerCDr:= 0
Local nTotGerCFr:= 0
Local liT := 0
Local cTipo
Local nx
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta arquivo temporario                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cAliasTRB := Tmsr300Trb(cArqTrb)

dbSelectArea(cString)
dbSetOrder(1)

If TcSrvType() != "AS/400"	

	lQuery   := .T.
		
	aStruDTQ  := DTQ->(dbStruct())
	aStruDUD  := DUD->(dbStruct())		
		
	cAliasDTQ := GetNextAlias()
	cAliasDUD := cAliasDTQ
		
	cQuery  := "SELECT DTQ.*,DUD.* "
	cQuery  += " FROM "
	cQuery  += RetSqlName("DTQ")+ " DTQ, "
	cQuery  += RetSqlName("DUD")+ " DUD "		
	cQuery  += " WHERE "
	cQuery  += "DTQ_FILIAL = '"+xFilial("DTQ")+"' AND "
	cQuery  += "DTQ_FILORI >= '"+mv_par01+"' AND DTQ_FILORI <= '"+mv_par02+"' AND " 
	cQuery  += "DTQ_TIPTRA BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND " 
	cQuery  += "DTQ_SERTMS BETWEEN '"+mv_par06+"' AND '"+mv_par07+"' AND "	
	cQuery  += "DTQ_DATFEC = '"+Dtos(mv_par05)+"' AND "
	cQuery  += "DTQ.D_E_L_E_T_ = ' ' AND "
		
	cQuery  += "DUD_FILIAL = '"+xFilial("DUD")+"' AND "
	cQuery  += "DUD_FILORI = DTQ_FILORI AND "
	cQuery  += "DUD_VIAGEM = DTQ_VIAGEM AND "
	cQuery  += "DUD.D_E_L_E_T_ = ' ' "
	
  	cQuery  += "ORDER BY DTQ_FILORI,DTQ_VIAGEM,DUD_FILMAN,DUD_MANIFE"
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDTQ,.f.,.t.)		
 		
	For nX := 1 To Len(aStruDTQ)
		If ( aStruDTQ[nX][2] <> "C" )
			TcSetField(cAliasDTQ,aStruDTQ[nX][1],aStruDTQ[nX][2],aStruDTQ[nX][3],aStruDTQ[nX][4])
		EndIf
	Next nX

	For nX := 1 To Len(aStruDUD)
		If ( aStruDUD[nX][2] <> "C" )
			TcSetField(cAliasDTQ,aStruDUD[nX][1],aStruDUD[nX][2],aStruDUD[nX][3],aStruDUD[nX][4])
		EndIf
	Next nX

	dbGotop()
		
Else
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria indregua no DTQ                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("DTQ")
	dbSetOrder(1)  
	cKeyDTQ := DTQ->(IndexKey())
	cIndDTQ := CriaTrab(NIL,.F.)

	cCondDTQ += 'DTQ_FILIAL == "'+xFilial("DTQ")+'" .And.' 
	cCondDTQ += 'DTQ_FILORI >= "'+mv_par01+'" .And. DTQ_FILORI <= "'+mv_par02+'" .And. ' 
	cCondDTQ += 'DTQ_TIPTRA >= "'+mv_par03+'" .And. DTQ_TIPTRA <= "'+mv_par04+'" .And. ' 
	cCondDTQ += 'DTQ_SERTMS >= "'+mv_par06+'" .And. DTQ_SERTMS <= "'+mv_par07+'" .And. '
	cCondDTQ += 'Dtos(DTQ_DATFEC) == "'+Dtos(mv_par05)+'" '	
	IndRegua("DTQ",cIndDTQ,cKeyDTQ,,cCondDTQ) //"Selecionando Registros ..."    
		
	nIndDTQ := RetIndex("DTQ")
	dbSetIndex(cIndDTQ+OrdBagExT())
	dbSetOrder(nIndDTQ+1)       
	dbGotop()

Endif

aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )

While (cAliasDTQ)->(!Eof())

	If !lQuery
		(cAliasDUD)->(dbSetOrder(5))
		(cAliasDUD)->(MsSeek(xFilial("DUD")+(cAliasDTQ)->DTQ_FILORI+(cAliasDTQ)->DTQ_VIAGEM))
	Endif	

	cFilOri   := (cAliasDTQ)->DTQ_FILORI
	cViagem   := (cAliasDTQ)->DTQ_VIAGEM
	
	While (cAliasDUD)->(!Eof()) .And. (cAliasDUD)->DUD_FILIAL == xFilial("DUD") .And.;
													(cAliasDUD)->DUD_FILORI == cFilOri .And.;
													(cAliasDUD)->DUD_VIAGEM == cViagem 

		cFilMan  := (cAliasDUD)->DUD_FILMAN
		cManifes := (cAliasDUD)->DUD_MANIFE
		cFilDca  := (cAliasDUD)->DUD_FILDCA

		nQtdCtrc := 0
		nPesoDir  := 0
		nFreteDir := 0
		nPesoFrac := 0
		nFreteFrac:= 0
		nPesoReal := 0
		nPesoCob  := 0

		While (cAliasDUD)->(!Eof()) .And. (cAliasDUD)->DUD_FILIAL == xFilial("DUD") .And.;
		 												(cAliasDUD)->DUD_FILORI == cFilOri .And.;
														(cAliasDUD)->DUD_VIAGEM == cViagem .And.;
														(cAliasDUD)->DUD_FILMAN == cFilMan .And.;
														(cAliasDUD)->DUD_MANIFE == cManifes

	     	nQtdCtrc++
			(cAliasDT6)->(dbSetOrder(1))
			If (cAliasDT6)->(MsSeek(xFilial("DT6")+(cAliasDUD)->DUD_FILDOC+(cAliasDUD)->DUD_DOC+(cAliasDUD)->DUD_SERIE))
				cFilDes      := (cAliasDT6)->DT6_FILDES					
				nPesoReal    += (cAliasDT6)->DT6_PESO
				If (cAliasDT6)->DT6_PESO >= nMvCgDir
					nPesoDir  += (cAliasDT6)->DT6_PESO  
					nFreteDir += (cAliasDT6)->DT6_VALTOT								
				Else
					nPesoFrac += (cAliasDT6)->DT6_PESO                         
					nFreteFrac+= (cAliasDT6)->DT6_VALTOT																
				Endif	
				nPesoCob     += (cAliasDT6)->DT6_PESCOB
				
			Endif

			(cAliasDUD)->(dbSkip())														
														
		Enddo   			
		RecLock(cAliasTRB,.T.)
			(cAliasTRB)->TRB_FILORI := cFilOri
			(cAliasTRB)->TRB_VIAGEM := cViagem
			(cAliasTRB)->TRB_TIPCAR := IIf(cFilMan <> cFilOri,"R","P")			
			(cAliasTRB)->TRB_FILMAN := cFilMan				//Filial do Manifesto (Fil. Orig)		
			(cAliasTRB)->TRB_FILDES := cFilDes         //Filial Destino 
			(cAliasTRB)->TRB_FILDCA := cFilDCA         //Filial de Descarga
			(cAliasTRB)->TRB_MANIFE := cManifes						
			(cAliasTRB)->TRB_QTDCTC := nQtdCtrc
			(cAliasTRB)->TRB_PESO   := nPesoReal
			(cAliasTRB)->TRB_PESDIR := nPesoDir
			(cAliasTRB)->TRB_PESFRA := nPesoFrac
			(cAliasTRB)->TRB_PESCOB := nPesoCob
			(cAliasTRB)->TRB_FRTDIR := nFreteDir
			(cAliasTRB)->TRB_FRTFRA := nFreteFrac
		Msunlock()	
      
		nPosViagem := Ascan(aTotais,{|x| x[1]+x[2] == cFilOri+cViagem})

		If nPosViagem == 0
			Aadd(aTotais,{cFilOri,cViagem,(cAliasTRB)->TRB_PESO,(cAliasTRB)->TRB_PESDIR,(cAliasTRB)->TRB_PESFRA,(cAliasTRB)->TRB_PESCOB})
		Else 
			aTotais[nPosViagem][3] += (cAliasTRB)->TRB_PESO		
			aTotais[nPosViagem][4] += (cAliasTRB)->TRB_PESDIR
			aTotais[nPosViagem][5] += (cAliasTRB)->TRB_PESFRA
			aTotais[nPosViagem][6] += (cAliasTRB)->TRB_PESCOB								
		Endif			
	
	Enddo
Enddo

dbSelectArea(cAliasTRB)
dbGotop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do relatorio                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//           1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
//"FILIAL   TIPO  FILIAL   FILIAL    NUMERO      QTDE   ------------------ PESO ------------------    PERC   --------- FRETE ----------   -------- CARRETO --------    PERC
//"ORIGEM         DESTINO  DESCARGA  MANIFESTO   CTRCs     REAL  DIRETO FRACIONADO  COBRADO   PAGO    UTIL         DIRETO    FRACIONADO        DIRETO    FRACIONADO    UTIL
//"XXX      X     XXX      XXX       XXXXXX      99999   999999  999999     999999   999999 999999  999.99  99,999,999.99 99,999,999.99 99,999,999.99 99,999,999.99  999.99

dbSelectArea(cAliasTRB)

While (cAliasTRB)->(!Eof())

	If lEnd
		@ Prow()+1,001 PSAY STR0009 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If ( li > 58 )
		li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		li++
	Endif


	cFilOri := (cAliasTRB)->TRB_FILORI

	If SM0->(MsSeek(SM0->M0_CODIGO+cFilOri))
		cNomeFil := SM0->M0_FILIAL
	Endif	

	@ li,000 PSAY STR0010+cFilOri+"-"+cNomeFil //"Filial Viagem : "
	li++
	li++

	While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->TRB_FILORI == cFilOri 
	
		nPesoVei   := 0

		nTotTipoR  := 0
		nTotTipoP  := 0
		nTotQtdCtc := 0
		nTotPesRea := 0
		nTotPesDir := 0
		nTotPesFra := 0
		nTotPesCob := 0
		nTotPesPag := 0

		nTotFrtDir := 0
		nTotFrtFra := 0

		nTotCrtDir := 0
		nTotCrtFra := 0
		cViagem := (cAliasTRB)->TRB_VIAGEM
		cFilOri := (cAliasTRB)->TRB_FILORI
		DTR->(dbSetOrder(1))
		If DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem))
			While DTR->(!Eof()) .And. DTR->DTR_FILIAL == xFilial("DTR") .And.;
											DTR->DTR_FILORI == cFilOri .And.;
											DTR->DTR_VIAGEM == cViagem

				Aadd(aVeiculos,{DTR->DTR_CODVEI,"",DTR->DTR_CODRB1,"",DTR->DTR_CODRB2,"","0"})

				DA3->(dbSetOrder(1))
				If DA3->(MsSeek(xFilial("DA3")+DTR->DTR_CODVEI))
					nPesoVei += DA3->DA3_CAPACM    
					aVeiculos[Len(aVeiculos)][2] := DA3->DA3_PLACA
					aVeiculos[Len(aVeiculos)][7] := DA3->DA3_FROVEI
				Endif

				DA3->(dbSetOrder(1))
				If DA3->(MsSeek(xFilial("DA3")+DTR->DTR_CODRB1))
					nPesoVei += DA3->DA3_CAPACM                   
					aVeiculos[Len(aVeiculos)][4] := DA3->DA3_PLACA
				Endif

				DA3->(dbSetOrder(1))
				If DA3->(MsSeek(xFilial("DA3")+DTR->DTR_CODRB2))
					nPesoVei += DA3->DA3_CAPACM                             
					aVeiculos[Len(aVeiculos)][6] := DA3->DA3_PLACA
				Endif
   	
				DTR->(dbSkip())
			Enddo					
		Endif							


		@ li,000 PSAY STR0011+cViagem //"Viagem : "
	
		For nX := 1 to Len(aVeiculos)
			If nX > 1
				li++
			Endif
			cTipo := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == aVeiculos[nX][7] } ) , 3 ] )
			@ li,022 PSAY STR0012+aVeiculos[nX][1]+ STR0019 + cTipo + STR0013+ aVeiculos[nX][2] + STR0014 + aVeiculos[nX][3] + STR0013+ aVeiculos[nX][4]+STR0015 + aVeiculos[nX][5] + STR0013+ aVeiculos[nX][6] //"Veiculo :"###"  Placa : "###"    1o. Reboque :"###"  Placa : "###"    2o. Reboque :"###"  Placa : "
		Next
		aVeiculos := {}	
		li++

		nPosViagem := Ascan(aTotais,{|x| x[1]+x[2] == (cAliasTRB)->TRB_FILORI+(cAliasTRB)->TRB_VIAGEM})
												
		While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->TRB_FILORI == cFilOri .And.;
												(cAliasTRB)->TRB_VIAGEM == cViagem 

			nVlrCtc   := 0
			nPesoPago :=((cAliasTRB)->TRB_PESO / aTotais[nPosViagem][3]) * nPesoVei

			@ li,000 PSAY (cAliasTRB)->TRB_FILMAN+"-"+Padr(Tabela("M1",(cAliasTRB)->TRB_FILMAN,.F.),3)
			@ li,009 PSAY (cAliasTRB)->TRB_TIPCAR
			@ li,015 PSAY (cAliasTRB)->TRB_FILDES+"-"+Padr(Tabela("M1",(cAliasTRB)->TRB_FILDES,.F.),3)
			@ li,024 PSAY (cAliasTRB)->TRB_FILDCA+"-"+Padr(Tabela("M1",(cAliasTRB)->TRB_FILDCA,.F.),3)
			@ li,034 PSAY (cAliasTRB)->TRB_MANIFE
			@ li,046 PSAY (cAliasTRB)->TRB_QTDCTC Picture "99999"
			@ li,054 PSAY (cAliasTRB)->TRB_PESO   Picture "999999"
			@ li,062 PSAY (cAliasTRB)->TRB_PESDIR Picture "999999"
			@ li,073 PSAY (cAliasTRB)->TRB_PESFRA Picture "999999"
			@ li,082 PSAY (cAliasTRB)->TRB_PESCOB Picture "999999"
			@ li,089 PSAY nPesoPago Picture "999999"
			@ li,105 PSAY (cAliasTRB)->TRB_FRTDIR Picture "@E 99,999,999.99"
			@ li,119 PSAY (cAliasTRB)->TRB_FRTFRA Picture "@E 99,999,999.99"
			
			DTY->(dbSetOrder(2))
			If DTY->(MsSeek(xFilial("DTY")+(cAliasTRB)->TRB_FILORI+(cAliasTRB)->TRB_VIAGEM))
				nVlrCtc := DTY->DTY_VALFRE
			Endif
		
			@ li,133 PSAY ((cAliasTRB)->TRB_PESDIR / aTotais[nPosViagem][3]) * nVlrCtc Picture "@E 99,999,999.99"
			@ li,147 PSAY ((cAliasTRB)->TRB_PESFRA / aTotais[nPosViagem][3]) * nVlrCtc Picture "@E 99,999,999.99"
			li++

			If (cAliasTRB)->TRB_TIPCAR == "R"
				nTotTipoR  += (cAliasTRB)->TRB_PESO
			ElseIf (cAliasTRB)->TRB_TIPCAR == "P"	
				nTotTipoP  += (cAliasTRB)->TRB_PESO
			Endif				

			nTotQtdCtc += (cAliasTRB)->TRB_QTDCTC
			nTotPesRea += (cAliasTRB)->TRB_PESO
			nTotPesDir += (cAliasTRB)->TRB_PESDIR
			nTotPesFra += (cAliasTRB)->TRB_PESFRA
			nTotPesCob += (cAliasTRB)->TRB_PESCOB
			nTotPesPag += nPesoPago

			nTotFrtDir += (cAliasTRB)->TRB_FRTDIR
			nTotFrtFra += (cAliasTRB)->TRB_FRTFRA

			nTotCrtDir += ((cAliasTRB)->TRB_PESDIR / aTotais[nPosViagem][3]) * nVlrCtc
			nTotCrtFra += ((cAliasTRB)->TRB_PESFRA / aTotais[nPosViagem][3]) * nVlrCtc

			(cAliasTRB)->(dbSkip())	

			If ( li > 58 )
				li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				li++
			Endif

		Enddo

		li++

		@ li,000 PSAY STR0016 //"Total :"
		@ li,009 PSAY "P = "
		@ li,014 PSAY nTotTipoP Picture "999999"   
		@ li,024 PSAY "R = "                       
		@ li,029 PSAY nTotTipoR Picture "999999"   		
		
		@ li,046 PSAY nTotQtdCtc Picture "99999"
		@ li,054 PSAY nTotPesRea Picture "999999"
		@ li,062 PSAY nTotPesDir Picture "999999"				
		@ li,073 PSAY nTotPesFra Picture "999999"						
		@ li,082 PSAY nTotPesCob Picture "999999"							
		@ li,089 PSAY nTotPesPag Picture "999999"
		@ li,097	PSAY (aTotais[nPosViagem][3] / nPesoVei)* 100 Picture "999.99"		
		@ li,105 PSAY nTotFrtDir Picture "@E 99,999,999.99"							
		@ li,119 PSAY nTotFrtFra Picture "@E 99,999,999.99"									
		@ li,133 PSAY nTotCrtDir Picture "@E 99,999,999.99"									
		@ li,147 PSAY nTotCrtFra Picture "@E 99,999,999.99"									
		@ li,163 PSAY (nTotCrtFra+nTotCrtDir)/(nTotFrtFra+nTotFrtDir)*100 Picture "@E 999.99"
		
		nTotFilP  += nTotTipoP
		nTotFilR  += nTotTipoR
		nTotFilC  += nTotQtdCtc
		nTotFilPR += nTotPesRea
		nTotFilPD += nTotPesDir
		nTotFilPFr+= nTotPesFra
		nTotFilPCo+= nTotPesCob
		nTotFilPpg+= nTotPesPag
		nTotFilDir+= nTotFrtDir
		nTotFilFrF+= nTotFrtFra
		nTotFilCDr+= nTotCrtDir
		nTotFilCFr+= nTotCrtFra

   	li++
		li++
		If ( li > 58 )
			li := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			li++
		Endif
		
	Enddo	
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li++
	@ li,000 PSAY STR0017 //"Total Filial:"
	@ li,009 PSAY "P = "
	@ li,014 PSAY nTotFilP Picture "999999"   
	@ li,024 PSAY "R = "                       
	@ li,029 PSAY nTotFilR Picture "999999"   		
	
	@ li,046 PSAY nTotFilC Picture "99999"
	@ li,054 PSAY nTotFilPR Picture "999999"
	@ li,062 PSAY nTotFilPD Picture "999999"				
	@ li,073 PSAY nTotFilPFr Picture "999999"						
	@ li,082 PSAY nTotFilPCo Picture "999999"							
	@ li,089 PSAY nTotFilPpg Picture "999999"
	@ li,105 PSAY nTotFilDir Picture "@E 99,999,999.99"							
	@ li,119 PSAY nTotFilFrF Picture "@E 99,999,999.99"									
	@ li,133 PSAY nTotFilCDr Picture "@E 99,999,999.99"									
	@ li,147 PSAY nTotFilCFr Picture "@E 99,999,999.99"									
	@ li,163 PSAY (nTotFilCDr+nTotFilCFr)/(nTotFilDir+nTotFilFrf)*100 Picture "@E 999.99"

	nTotGerP  += nTotFilP
	nTotGerR  += nTotFilR
	nTotGerC  += nTotFilC
	nTotGerPR += nTotFilPR
	nTotGerPD += nTotFilPD
	nTotGerPFr+= nTotFilPFr
	nTotGerPCo+= nTotFilPCo
	nTotGerPpg+= nTotFilPpg
	nTotGerDir+= nTotFilDir
	nTotGerFrF+= nTotFilFrf
	nTotGerCDr+= nTotFilCDr
	nTotGerCFr+= nTotFilCFr

	nTotFilP    := 0
	nTotFilR    := 0
	nTotFilC    := 0
	nTotFilPR   := 0
	nTotFilPD   := 0
	nTotFilPFr  := 0
	nTotFilPCo  := 0
	nTotFilPpg  := 0
	nTotFilDir  := 0
	nTotFilFrF  := 0
	nTotFilCDr  := 0
	nTotFilCFr  := 0
   liT:= li + 2
	li := 100
	
Enddo
If li <> 200
	@ liT,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	liT++
	@ liT,000 PSAY STR0018 //"Total Geral:"
	@ liT,009 PSAY "P = "
	@ liT,014 PSAY nTotGerP Picture "999999"   
	@ liT,024 PSAY "R = "                       
	@ liT,029 PSAY nTotGerR Picture "999999"   		
	
	@ liT,046 PSAY nTotGerC Picture "99999"
	@ liT,054 PSAY nTotGerPR Picture "999999"
	@ liT,062 PSAY nTotGerPD Picture "999999"				
	@ liT,073 PSAY nTotGerPFr Picture "999999"						
	@ liT,082 PSAY nTotGerPCo Picture "999999"							
	@ liT,089 PSAY nTotGerPpg Picture "999999"
	@ liT,105 PSAY nTotGerDir Picture "@E 99,999,999.99"							
	@ liT,119 PSAY nTotGerFrF Picture "@E 99,999,999.99"									
	@ liT,133 PSAY nTotGerCDr Picture "@E 99,999,999.99"									
	@ liT,147 PSAY nTotGerCFr Picture "@E 99,999,999.99"									
	@ liT,163 PSAY (nTotGerCDr+nTotGerCFr)/(nTotGerDir+nTotGerFrf)*100 Picture "@E 999.99"
	
	liT+=5
	@ liT,000 PSAY __PrtThinLine() 
	liT+=1
	@ liT,000 PSAY STR0020 //'Observacao : '
	liT+=1	
	@ liT,000 PSAY STR0021 //'Tipo da Carga  "P" = Processada'
	liT+=1	
	@ liT,000 PSAY STR0022 //'Tipo da Carga  "R" = Reprocessada'		
	liT+=1
	@ liT,000 PSAY __PrtThinLine() 
EndIf	
	
dbSelectArea(cAliasTRB)
dbClearFilter()
dbCloseArea()

If !lQuery	     
	dbSelectArea("DTQ")
	Ferase(cIndDTQ+OrdBagExt())
	RetIndex("DTQ")
Else
	dbSelectArea(cAliasDTQ)
	dbCloseArea()	
Endif


dbSelectArea("DTQ")
dbSetOrder(1)	

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR300Trb  ºAutor  ³Henry Fila          º Data ³  21/06/01 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario para a impressao                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Nome do arquivo que sera gerado por referencia       º±±
±±º          ³ExpN2: Ordem dos produtos a serem listados                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5dl                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tmsr300Trb(cArqTrb)

Local aCampos := {}
Local cAlias  := ""
Local nTamMan   := TamSX3("DTX_MANIFE")[1]

AADD(aCampos,{"TRB_FILORI" ,"C",02,0}) 
AADD(aCampos,{"TRB_VIAGEM" ,"C",06,0}) 
AADD(aCampos,{"TRB_FILMAN" ,"C",02,0}) 
AADD(aCampos,{"TRB_TIPCAR" ,"C",01,0}) 
AADD(aCampos,{"TRB_FILDES" ,"C",02,0}) 
AADD(aCampos,{"TRB_FILDCA" ,"C",02,0}) 
AADD(aCampos,{"TRB_MANIFE" ,"C",nTamMan,2}) 
AADD(aCampos,{"TRB_QTDCTC" ,"N",12,2}) 
AADD(aCampos,{"TRB_PESO"   ,"N",16,2}) 
AADD(aCampos,{"TRB_PESDIR" ,"N",12,2}) 
AADD(aCampos,{"TRB_PESFRA" ,"N",12,2}) 
AADD(aCampos,{"TRB_PESCOB" ,"N",16,2}) 
AADD(aCampos,{"TRB_FRTDIR" ,"N",12,2}) 
AADD(aCampos,{"TRB_FRTFRA" ,"N",12,2}) 


cAlias  := GetNextAlias()
cArqTRB := CriaTrab(aCampos,.T.)

dbUseArea(.T.,,cArqTRB,cAlias,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Mesmo em processadores velozes, a CriaTrab nunca provocar  erros:³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua(cAlias,cArqTrb,"TRB_FILORI+TRB_VIAGEM+TRB_FILMAN+TRB_MANIFES")

Return(cAlias)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TmsTotVge ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Totais da Viagem                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsTotVge(ExpC1,ExpC2,ExpL1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial Viagem                                      ³±±
±±³          ³ ExpC2 - Viagem                                             ³±±
±±³          ³ ExpL1 - Capacidade dos veiculos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsTotVge(cFilOri,cViagem,lContrato,lCapac)

Local aTotViag    := {}
Local cAliasQry   := GetNextAlias()
Default lContrato := .F.
Default lCapac    := .F.

Aadd( aTotViag, 0 ) //-- 1 Peso Real
Aadd( aTotViag, 0 ) //-- 2 Peso Cubado
Aadd( aTotViag, 0 ) //-- 3 Metro Cubico
Aadd( aTotViag, 0 ) //-- 4 Peso Cobrado
Aadd( aTotViag, 0 ) //-- 5 Volumes
Aadd( aTotViag, 0 ) //-- 6 Valor Mercadoria
Aadd( aTotViag, 0 ) //-- 7 Frete
Aadd( aTotViag, 0 ) //-- 8 Imposto
Aadd( aTotViag, 0 ) //-- 9 Frete Total
Aadd( aTotViag, 0 ) //-- 10 Valor Contrato
Aadd( aTotViag, 0 ) //-- 11 Capacidade Total

If !lContrato .And. !lCapac
	BeginSql Alias cAliasQry
		SELECT SUM(DT6_PESO) PESO    , SUM(DT6_PESOM3) PESOM3, SUM(DT6_METRO3) METRO3,
		       SUM(DT6_PESCOB) PESCOB, SUM(DT6_QTDVOL) QTDVOL, SUM(DT6_VALMER) VALMER,
		       SUM(DT6_VALFRE) VALFRE, SUM(DT6_VALFRE) VALIMP, SUM(DT6_VALTOT) VALTOT
			FROM %table:DUD% DUD
			JOIN %table:DT6% DT6
				ON DT6_FILIAL = %xFilial:DT6%
				AND DT6_FILDOC = DUD_FILDOC
				AND DT6_DOC    = DUD_DOC
				AND DT6_SERIE  = DUD_SERIE
				AND DT6.%NotDel%
			WHERE DUD_FILIAL   = %xFilial:DUD%
				AND DUD_FILORI  = %Exp:cFilOri%
				AND DUD_VIAGEM  = %Exp:cViagem%
				AND DUD.%NotDel%
			GROUP BY DUD_FILORI, DUD_VIAGEM
	EndSql
	aTotViag[1] := (cAliasQry)->PESO
	aTotViag[2] := (cAliasQry)->PESOM3
	aTotViag[3] := (cAliasQry)->METRO3
	aTotViag[4] := (cAliasQry)->PESCOB
	aTotViag[5] := (cAliasQry)->QTDVOL
	aTotViag[6] := (cAliasQry)->VALMER
	aTotViag[7] := (cAliasQry)->VALFRE
	aTotViag[8] := (cAliasQry)->VALIMP
	aTotViag[9] := (cAliasQry)->VALTOT
	(cAliasQry)->(DbCloseArea())
EndIf

If lContrato
	BeginSql Alias cAliasQry
		SELECT SUM(DTY_VALFRE) VALFRE
		   FROM %table:DTY%
		   WHERE DTY_FILIAL = %xFilial:DTY%
		     AND DTY_FILORI = %Exp:cFilOri%
		     AND DTY_VIAGEM = %Exp:cViagem%
		     AND %NotDel%
	EndSql
	aTotViag[10] := (cAliasQry)->VALFRE
	(cAliasQry)->(DbCloseArea())
EndIf

If lCapac
	BeginSql Alias cAliasQry
		SELECT SUM(DA3_CAPACM) CAPACM
			FROM (
				SELECT SUM(DA3_CAPACM) DA3_CAPACM
					FROM %table:DTR% DTR
					JOIN %table:DA3% DA3
						ON DA3_FILIAL = %xFilial:DA3%
						AND DA3_COD   = DTR_CODVEI
						AND DA3.%NotDel%
					WHERE DTR_FILIAL  = %xFilial:DTR%
						AND DTR_FILORI = %Exp:cFilOri%
						AND DTR_VIAGEM = %Exp:cViagem%
						AND DTR.%NotDel%
					GROUP BY DTR_FILORI, DTR_VIAGEM
				UNION ALL
				SELECT SUM(DA3_CAPACM) DA3_CAPACM
					FROM %table:DTR% DTR
					JOIN %table:DA3% DA3
						ON DA3_FILIAL = %xFilial:DA3%
						AND DA3_COD   = DTR_CODRB1
						AND DA3.%NotDel%
					WHERE DTR_FILIAL  = %xFilial:DTR%
						AND DTR_FILORI = %Exp:cFilOri%
						AND DTR_VIAGEM = %Exp:cViagem%
						AND DTR.%NotDel%
					GROUP BY DTR_FILORI, DTR_VIAGEM
				UNION ALL
				SELECT SUM(DA3_CAPACM) DA3_CAPACM
					FROM %table:DTR% DTR
					JOIN %table:DA3% DA3
						ON DA3_FILIAL = %xFilial:DA3%
						AND DA3_COD   = DTR_CODRB2
						AND DA3.%NotDel%
					WHERE DTR_FILIAL  = %xFilial:DTR%
						AND DTR_FILORI = %Exp:cFilOri%
						AND DTR_VIAGEM = %Exp:cViagem%
						AND DTR.%NotDel%
					GROUP BY DTR_FILORI, DTR_VIAGEM ) QUERY
	EndSql
	aTotViag[11] := (cAliasQry)->CAPACM
	(cAliasQry)->(DbCloseArea())
EndIf

Return aTotViag

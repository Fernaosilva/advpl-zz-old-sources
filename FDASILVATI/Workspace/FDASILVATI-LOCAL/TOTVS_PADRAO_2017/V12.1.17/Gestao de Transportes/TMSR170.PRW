#INCLUDE "TMSR170.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR170  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao dos documentos emitidos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR170()

Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR170R3()
EndIf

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
Local oFilOri
Local oTotal
Local oTotaliz
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}
Local aAreaSM0  := SM0->(GetArea())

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
oReport:= TReport():New("TMSR170",STR0051,"TMR170", {|oReport| ReportPrint(oReport,cAliasQry)},STR0052) // "Documentos emitidos" ### "Este relatório irá imprimir a relação dos documentos emitidos."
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
Aadd( aOrdem, STR0022 ) // 'Filial + Documento + Serie'
Aadd( aOrdem, STR0023 ) // 'Filial + Emissão + Documento + Serie'

oFilOri := TRSection():New(oReport,STR0024,{"DT6"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Filial"
oFilOri:SetTotalInLine(.F.)
TRCell():New(oFilOri,"DT6_FILDOC","DT6",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // 'Filial Origem'
TRCell():New(oFilOri,"DES.FILIAL",""   ,STR0026,""        ,15         ,          , {|| Posicione("SM0",1,cEmpAnt+(cAliasQry)->DT6_FILDOC,"M0_FILIAL") }) // 'Descrição'

oSection := TRSection():New(oFilOri,STR0027,{"DT6","SA1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Documento"
oSection:SetTotalInLine(.F.)
TRCell():New(oSection,"DT6_DATEMI","DT6",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_DOC"   ,"DT6",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Documento"
TRCell():New(oSection,SerieNfId("DT6",3,"DT6_SERIE"),"DT6",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // 'Serie'
TRCell():New(oSection,"DT6_DOCTMS","DT6",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DT6_DOCTMS',.F.) }) // Tipo
TRCell():New(oSection,"DT6_FILDES","DT6",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // 'Fil.Dest.'
TRCell():New(oSection,"DT6_TIPTRA","DT6",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DT6_TIPTRA',.F.) }) // Transporte
TRCell():New(oSection,"DT6_TIPFRE","DT6",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // Frete
TRCell():New(oSection,"A1_NREDUZ" ,"SA1",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // 'Devedor'
TRCell():New(oSection,"DT6_PESO"  ,"DT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_PESOM3","DT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_PESCOB","DT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_VOLORI","DT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_VALTOT","DT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oSection,"DT6_PESCOB","DT6",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif((cAliasQry)->DT6_PESCOB>0,((cAliasQry)->DT6_VALTOT/(cAliasQry)->DT6_PESCOB)*1000,0)}) // "Frete/Cobrado"

//-- Totalizador Pago Remetente
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_1" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_1"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_1","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_1","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_1","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_1","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pago Destinatario
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_2" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_2"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_2","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_2","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_2","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_2","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pago Consignatario
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_3" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_3"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_3","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_3","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_3","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_3","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pago Despachante
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_4" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_4"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_4","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_4","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_4","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_4","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pagar Remetente
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_5" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_5"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_5","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_5","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_5","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_5","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(1,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pagar Destinatario
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_6" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_6"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_6","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_6","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_6","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_6","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(2,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pagar Consignatario
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_7" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_7"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_7","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_7","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_7","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_7","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(3,Len(DT6->DT6_DEVFRE)) })

//-- Totalizador Pagar Despachante
oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"COUNT_8" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESO"  ),"PESO_8"  ,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESOM3"),"PESOM3_8","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_PESCOB"),"PESCOB_8","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VOLORI"),"QTDVOL_8","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

oTotaliz := TRFunction():New(oSection:Cell("DT6_VALTOT"),"VALTOT_8","SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotaliz:SetCondition({ || (cAliasQry)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) .And. (cAliasQry)->DT6_DEVFRE == StrZero(4,Len(DT6->DT6_DEVFRE)) })

//-- Secao Totalizadora
oTotal := TRSection():New(oReport,STR0036,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Total Geral"
oTotal:SetHeaderSection()
oTotal:SetPageBreak()
TRCell():New(oTotal,"TEXTO"     ,"   ",STR0036,/*cPicture*/          ,25         ,/*lPixel*/,/*{|| code-block de impressao }*/) // "Total Geral"
TRCell():New(oTotal,"QTDE"      ,"   ",STR0037,"@E 99,999,999,999.99",18         ,/*lPixel*/,/*{|| code-block de impressao }*/) // "Quantidade"
TRCell():New(oTotal,"DT6_PESO"  ,"DT6",STR0038,"@E 99,999,999,999.99",18/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Peso Real"
TRCell():New(oTotal,"DT6_PESOM3","DT6",STR0039,"@E 99,999,999,999.99",18/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Peso Cubado"
TRCell():New(oTotal,"DT6_PESCOB","DT6",STR0050,"@E 99,999,999,999.99",18/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Peso Cobrado"
TRCell():New(oTotal,"QTDVOL"    ,"   ",STR0040,"@E 99,999,999,999.99",18         ,/*lPixel*/,/*{|| code-block de impressao }*/) // "Volumes"
TRCell():New(oTotal,"DT6_VALTOT","DT6",STR0041,"@E 99,999,999,999.99",18/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Valor Frete"

RestArea(aAreaSM0)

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
Static Function ReportPrint(oReport,cAliasQry)

Local lQuery    := .F.
Local cFetch		:= ""

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
lQuery := .T.
oReport:Section(1):BeginQuery()	

If oReport:Section(1):GetOrder() == 2
	cOrder := "%DT6_DATEMI,%"
Else
	cOrder := "%%"
EndIf

If SerieNfId("DT6",3,"DT6_SERIE")=="DT6_SDOC"
	cFetch := "%,DT6_SDOC%"
Else
	cFetch := "%%"	
EndIf

BeginSql Alias cAliasQry
	SELECT DT6_FILDOC,DT6_DATEMI,DT6_DOCTMS,DT6_TIPTRA,DT6_DOC,DT6_SERIE,DT6_FILDES,DT6_TIPFRE,
			 DT6_CLIDEV,DT6_LOJDEV,DT6_PESO,DT6_PESOM3,DT6_PESCOB,DT6_VOLORI,DT6_DEVFRE,DT6_VALTOT,A1_NREDUZ%Exp:cFetch%
			 
	FROM %table:DT6% DT6
	LEFT JOIN %table:SA1% SA1 ON A1_FILIAL = %xFilial:SA1%
		AND A1_COD    = DT6_CLIDEV
		AND A1_LOJA   = DT6_LOJDEV
		AND SA1.%NotDel%
	WHERE  DT6_FILIAL = %xFilial:DT6% 
		AND DT6_FILDOC >= %Exp:mv_par01%
		AND DT6_FILDOC <= %Exp:mv_par02%
		AND DT6_DATEMI >= %Exp:DTOS(mv_par03)%
		AND DT6_DATEMI <= %Exp:DTOS(mv_par04)%
		AND DT6_DOCTMS >= %Exp:mv_par05%
		AND DT6_DOCTMS <= %Exp:mv_par06%
		AND DT6_TIPTRA >= %Exp:mv_par07%
		AND DT6_TIPTRA <= %Exp:mv_par08%
		AND DT6.%NotDel%
		
	ORDER BY DT6_FILDOC, %Exp:cOrder% DT6_DOC, DT6_SERIE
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

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()

oReport:Section(1):Section(1):SetParentFilter( { |cParam| DT6_FILDOC == cParam },{ || (cAliasQry)->DT6_FILDOC })

oReport:Section(1):Print()

//-- Impressao dos totalizadores
oReport:Section(2):Init()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0042) // "Pago Remetente"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_1"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_1"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_1"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_1"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_1"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_1"):ReportValue())
oReport:Section(2):PrintLine()
  
oReport:Section(2):Cell("TEXTO"):SetValue(STR0043) // "Pago Destinatário"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_2"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_2"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_2"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_2"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_2"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_2"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0044) // "Pago Consignatário"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_3"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_3"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_3"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_3"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_3"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_3"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0045) // "Pago Despachante"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_4"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_4"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_4"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_4"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_4"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_4"):ReportValue())
oReport:Section(2):PrintLine()

//-- Pula Linha
oReport:SkipLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0046) // "Pagar Remetente"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_5"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_5"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_5"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_5"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_5"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_5"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0047) // "Pagar Destinatário"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_6"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_6"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_6"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_6"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_6"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_6"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0048) // "Pagar Consignatário"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_7"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_7"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_7"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_7"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_7"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_7"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Cell("TEXTO"):SetValue(STR0049) // "Pagar Despachante"
oReport:Section(2):Cell("QTDE"):SetValue(oReport:Section(1):Section(1):GetFunction("COUNT_8"):ReportValue())
oReport:Section(2):Cell("DT6_PESO"):SetValue(oReport:Section(1):Section(1):GetFunction("PESO_8"):ReportValue())
oReport:Section(2):Cell("DT6_PESOM3"):SetValue(oReport:Section(1):Section(1):GetFunction("PESOM3_8"):ReportValue())
oReport:Section(2):Cell("DT6_PESCOB"):SetValue(oReport:Section(1):Section(1):GetFunction("PESCOB_8"):ReportValue())
oReport:Section(2):Cell("QTDVOL"):SetValue(oReport:Section(1):Section(1):GetFunction("QTDVOL_8"):ReportValue())
oReport:Section(2):Cell("DT6_VALTOT"):SetValue(oReport:Section(1):Section(1):GetFunction("VALTOT_8"):ReportValue())
oReport:Section(2):PrintLine()

oReport:Section(2):Finish()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR170   ºAutor  ³Rafael M. Quadrotti º Data ³  11/27/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Relacao dos documentos emitidos.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR170R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local Titulo  := STR0001 		//"Documentos emitidos"
Local cDesc1  := STR0002 		//"Este relatório irá imprimir a relação dos documentos emitidos."
Local cString := "DT6"  		// Alias utilizado na Filtragem
Local lComp   := .T.    		// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .T.    		// Habilita/Desabilita o Filtro
Local wnrel   := "TMSR170"  	// Nome do Arquivo utilizado no Spool
Local nomeprog:= "TMSR170"  	// nome do programa
Local Tamanho := "G" 			// P/M/G                  

Private cPerg   := "TMR170"  	// Pergunta do Relatorio
Private aReturn := {STR0003, 1,STR0004, 1, 2, 1, "",1 } //"Zebrado"###"Administração"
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01 - Filial origem De   ³
//³mv_par02 - Filial origem Ate  ³
//³mv_par03 - Data de Emissão De ³
//³mv_par04 - Data de Emissão Ate³
//³mv_par05 - Docto. De          ³
//³mv_par06 - Docto. Ate         ³
//³mv_par07 - Tipo Transporte De ³
//³mv_par08 - Tipo Transporte Ate³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,"","",.F.,"",lComp,Tamanho,lFiltro)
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

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Rafael M. Quadrotti   ³ Data ³27.11.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Controle de cancelamento do relatorio    			  ³±±
±±³          ³ ExpC1 = Nome do arquivo utilizado no spool       		 	  ³±±
±±³          ³ ExpC2 = Alias principal                          		  	  ³±±
±±³          ³ ExpC3 = Nome do programa                         		  	  ³±±
±±³          ³ ExpC4 = Titulo do relatorio                      		  	  ³±±
±±³          ³ ExpC5 = Tamanho do relatorio                     		  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ImpDet(lEnd,wnrel,cString,nomeprog,Titulo,Tamanho)

Local cIndDT6   := ""    // Indice do DT6
Local cCondDT6  := ""    // Filtro para IndRegua do DT6
Local nIndDT6   := ""    // auxilia na criação de indice do DT6
Local cAliasDT6 := ""    // Identifica o nome do arquivo
Local cQryTot   := ""    // Query que define a quatidade de registros do select para utilizacao do regua.
Local cCabec1   := STR0005 //"                                                                                                                                                 -------------PESO---------------"
Local cCabec2   := STR0006 //"Data        No.Doc Ser.  Tipo Docto.             Fil.Dest. Tipo Transporte               Frete Devedor                                           Real       Cubado         Cobrado  Vol.   Valor frete    Frete/Cobrado"
Local cFAnt     := ""    //Controle da filial para quebra de impressao
Local cKeyDT6   := DT6->(IndexKey()) // Chave de indice do DT6

Local lQuery    := .F.   // Flag de controle para limpeza de dados caso utilizado Query
Local lFirst    := .T.   // Controle de imressão de cabeçalho e quebra por filial.
Local lImp      := .F.   // Indica se algo foi impresso

Local aTot      := {}    // Array com os totais do relatório.
Local aAreaSM0  := {}    // Salva o posicionamento do SM0 

Local cBCont    := 0     // Variável para a função Roda.
Local nli       := 80    // Contador de Linhas
Local nCol      := 0     // Marcador de colunas. 
Local nW        := 0     // Varaveis de controle do For
Local nX        := 0     // Varaveis de controle do For
Local nRecTot   := 0     // Quantidade de registros para a barra de progressao
Local nValor    := 0

Aadd(aTot,{0,0,0,0,0,0}) //pago Remetente
Aadd(aTot,{0,0,0,0,0,0}) //pago Destinatario
Aadd(aTot,{0,0,0,0,0,0}) //pago Consignatario
Aadd(aTot,{0,0,0,0,0,0}) //pago Despachante
Aadd(aTot,{0,0,0,0,0,0}) //pagar Remetente
Aadd(aTot,{0,0,0,0,0,0}) //pagar Destinatario
Aadd(aTot,{0,0,0,0,0,0}) //pagar Consiginatario
Aadd(aTot,{0,0,0,0,0,0}) //pagar Despachante

cQryTot   := ""

dbSelectArea(cString)
dbSetOrder(1)

If TcSrvType() != "AS/400"
		
	lQuery   := .T.
		
	aStruDT6 := DT6->(dbStruct())
		
	cAliasDT6 := "TRB"
		
	cQuery := "SELECT DT6_FILDOC,DT6_DATEMI,DT6_DOCTMS,DT6_TIPTRA,DT6_DOC,DT6_SERIE,DT6_FILDES,DT6_TIPFRE,"
	cQuery += "DT6_CLIDEV,DT6_LOJDEV,DT6_PESO,DT6_PESOM3,DT6_PESCOB,DT6_VOLORI,DT6_DEVFRE,DT6_VALTOT,DT6.R_E_C_N_O_ DT6RECNO"
	
	If SerieNfId("DT6",3,"DT6_SERIE")=="DT6_SDOC"
		cQuery +=  ",DT6_SDOC"		
	EndIf	
		
	cQuery += " FROM "+ RetSqlName("DT6")+ " DT6 "
	cQuery += " WHERE "
		
	cQuery += "DT6.DT6_FILDOC >= '"+ mv_par01 +"' AND "
	cQuery += "DT6.DT6_FILDOC <= '"+ mv_par02 +"' AND "
	cQuery += "DT6.DT6_DATEMI >= '"+ DTOS(mv_par03) +"' AND "
	cQuery += "DT6.DT6_DATEMI <= '"+ DTOS(mv_par04) +"' AND "
	cQuery += "DT6.DT6_DOCTMS >= '"+ mv_par05 +"' AND "
	cQuery += "DT6.DT6_DOCTMS <= '"+ mv_par06 +"' AND "
	cQuery += "DT6.DT6_TIPTRA >= '"+ mv_par07 +"' AND "
	cQuery += "DT6.DT6_TIPTRA <= '"+ mv_par08 +"' AND "		
	cQuery += "DT6.D_E_L_E_T_ <> '*'"
	
	// O filtro esta montado e o ORDER BY nao esta na query entao é hora de montar o contator da regua
	// Monto o SELECT que conta e aproveito o filtro da outra query
	cQryTot := "SELECT COUNT(*) TOTAL " + SubStr(cQuery,AT("FROM",cQuery),Len(cQuery))
		
	cQuery += " ORDER BY "+SqlOrder(DT6->(IndexKey()))
		
	cQryTot := ChangeQuery(cQryTot)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQryTot), 'TRB', .F., .T.)
	nRecTot := TRB->TOTAL
	DbSelectArea("TRB")
	DbCloseArea()
			
	cQuery := ChangeQuery(cQuery)
	dBUseArea(.t.,"TOPCONN",TCGENQRY(,,cQuery),"TRB",.f.,.t.)
	
	For nX := 1 To Len(aStruDT6)
		If aStruDT6[nX][2]!="C"
			TcSetField(cAliasDT6,aStruDT6[nX][1],aStruDT6[nX][2],aStruDT6[nX][3],aStruDT6[nX][4])
		EndIf
	Next nX
	
	DbGotop()

Else

	cAliasDT6 := "DT6" 
	
	DbSelectArea("DT6")
	DbSetOrder(1)
	cIndDT6 := CriaTrab(NIL,.F.)
	
	cCondDT6 += 'DT6_FILDOC >= "'+ mv_par01 +'" .And. '
	cCondDT6 += 'DT6_FILDOC <= "'+ mv_par02 +'" .And. '
	cCondDT6 += 'DTOS(DT6_DATEMI) >= "'+ DTOS(mv_par03) +'" .And. '
	cCondDT6 += 'DTOS(DT6_DATEMI) <= "'+ DTOS(mv_par04) +'" .And. '
	cCondDT6 += 'DT6_DOCTMS >= "'+ mv_par05 +'" .And. '
	cCondDT6 += 'DT6_DOCTMS <= "'+ mv_par06 +'" .And. '
	cCondDT6 += 'DT6_TIPTRA >= "'+ mv_par07 +'" .And. '
	cCondDT6 += 'DT6_TIPTRA <= "'+ mv_par08 +'"' 
	cCondDT6 += Iif(!Empty(aReturn[7]),' .And. '+aReturn[7],'')
			
	IndRegua("DT6",cIndDT6,cKeyDT6,,cCondDT6,OemToAnsi(STR0007)) //"Selecionando Registros ..." //"Selecionando Registros ..."
	
	nIndDT6 := RetIndex("DT6")
	DbSetIndex(cIndDT6+OrdBagExT())
	DbSetOrder(nIndDT6+1)
	DbGotop()
	
	nRecTot:= (cAliasDT6)->(RecCount())
	
	DbSelectArea(cAliasDT6)
	DbGotop()
Endif

SetRegua(nRecTot)

DbSelectArea(cAliasDT6)
While !Eof()

	Incregua()
	
	If lEnd
		@ Prow()+1,001 PSAY OemToAnsi(STR0008) //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If	! Empty(aReturn[7])
		DT6->(MsGoTo((cAliasDT6)->DT6RECNO))
	 	If	DT6->( ! &(aReturn[7]) )
			(cAliasDT6)->(DbSkip())
			Loop
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Avalia quebra de pagina.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( nli > 58 )
		nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		nli++
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Flag da impressao dos dados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lImp := .T.
		
	//-- Quebra por Filial
	If (DT6_FILDOC <> cFAnt) 
		cFAnt:= DT6_FILDOC

		If !lFirst
			nLi++
			@ nli,000 PSAY __PrtFatLine()
			nLi++
			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif

			@ nli,000 PSAY STR0005 //"            -----------DOCUMENTO---------------                                                                                   -----------------PESO-----------------"
			nLi++
			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif

			@ nli,000 PSAY STR0006 //"DATA CTRC   NUMERO   SERIE                 TIPO  FIL.DEST.  TRANSPORTE   FRETE  DEVEDOR                                           REAL         CUBADO            COBRADO        VOLUME       VALOR FRETE    FRETE/COBRADO"	        
			nli++ 
			If ( nli > 58 )
				nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
				nli++
			Endif

			@ nli,000 PSAY __PrtFatLine()
			nLi++
		EndIf
		lFirst := .F.
	
		If ( nli > 58 )
			nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
			nli++
		Endif
			
		aAreaSM0:= SM0->(GetArea())
		@ nli,000 PSAY STR0009 + DT6_FILDOC + ": " +  POSICIONE("SM0",1,SM0->M0_CODIGO+DT6_FILDOC,"M0_FILIAL") //"Filial de Origem : "
		SM0->(RestArea(aAreaSM0))
		
	EndIf
	
	nli++
	If ( nli > 58 )
		nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		nli++
	Endif

	// Impressao dos dados
	@ nli,000 PSAY DTOC((cAliasDT6)->DT6_DATEMI)  Picture PesqPict("DT6","DT6_DATEMI")
	@ nli,012 PSAY (cAliasDT6)->DT6_DOC           Picture PesqPict("DT6","DT6_DOC")
	@ nli,023 PSAY &(SerieNfId("DT6",3,"DT6_SERIE")) Picture PesqPict("DT6",SerieNfId("DT6",3,"DT6_SERIE"))
	@ nli,034 PSAY TMSValField((cAliasDT6)->DT6_DOCTMS,.F.) 
	@ nli,050 PSAY (cAliasDT6)->DT6_FILDES        Picture PesqPict("DT6","DT6_FILDES")
	@ nli,060 PSAY TMSValField((cAliasDT6)->DT6_TIPTRA,.F.)
	
	If (cAliasDT6)->DT6_TIPFRE == "1"
		@ nli,075 PSAY STR0010 //"CIF"
	ElseIf (cAliasDT6)->DT6_TIPFRE == "2"
		@ nli,075 PSAY STR0011 //"FOB"
	EndIf
	
	@ nli,080 PSAY Posicione("SA1",1,XFILIAL("SA1")+(cAliasDT6)->DT6_CLIDEV+(cAliasDT6)->DT6_LOJDEV,"A1_NOME")
	@ nli,122 PSAY (cAliasDT6)->DT6_PESO            Picture PesqPict("DT6","DT6_PESO")
	@ nli,137 PSAY (cAliasDT6)->DT6_PESOM3          Picture PesqPict("DT6","DT6_PESOM3")
	@ nli,152 PSAY (cAliasDT6)->DT6_PESCOB          Picture PesqPict("DT6","DT6_PESCOB")
	@ nli,172 PSAY (cAliasDT6)->DT6_VOLORI          Picture "@E 999,999.99"
	@ nli,183 PSAY (cAliasDT6)->DT6_VALTOT          Picture PesqPict("DT6","DT6_VALMER")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Consistencia para erro divide by zero.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nValor := 0
	If (cAliasDT6)->DT6_PESCOB > 0
		nValor := ((cAliasDT6)->DT6_VALTOT/(cAliasDT6)->DT6_PESCOB)*1000  
	EndIf	                                                               
	
	@ nli,201 PSAY nValor  Picture PesqPict("DT6","DT6_PESCOB")			
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega array com totais para posterior impressao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ((cAliasDT6)->DT6_TIPFRE=="1") // CIF (Frete Pago)
		
		Do case
			Case((cAliasDT6)->DT6_DEVFRE == "1") //Remetente
				aTot[1,1]:= aTot[1,1]+1
				aTot[1,2]+= (cAliasDT6)->DT6_PESO
				aTot[1,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[1,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[1,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[1,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "2") //Destinatario
				aTot[2,1]:= aTot[2,1]+1
				aTot[2,2]+= (cAliasDT6)->DT6_PESO
				aTot[2,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[2,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[2,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[2,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "3")	//Consignatario
				aTot[3,1]:= aTot[3,1]+1
				aTot[3,2]+= (cAliasDT6)->DT6_PESO
				aTot[3,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[3,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[3,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[3,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "4")	//Despachante
				aTot[4,1]:= aTot[4,1]+1
				aTot[4,2]+= (cAliasDT6)->DT6_PESO
				aTot[4,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[4,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[4,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[4,6]+= (cAliasDT6)->DT6_VALTOT
		EndCase
		
	ElseIf ((cAliasDT6)->DT6_TIPFRE=="2") // FOB( Frete a Pagar)
		Do case
			Case((cAliasDT6)->DT6_DEVFRE == "1") //Remetente
				aTot[5,1]:= aTot[5,1]+1
				aTot[5,2]+= (cAliasDT6)->DT6_PESO
				aTot[5,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[5,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[5,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[5,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "2") //Destinatario
				aTot[6,1]:= aTot[6,1]+1
				aTot[6,2]+= (cAliasDT6)->DT6_PESO
				aTot[6,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[6,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[6,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[6,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "3")	//Consignatario
				aTot[7,1]:= aTot[7,1]+1
				aTot[7,2]+= (cAliasDT6)->DT6_PESO
				aTot[7,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[7,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[7,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[7,6]+= (cAliasDT6)->DT6_VALTOT
			Case((cAliasDT6)->DT6_DEVFRE == "4")	//Despachante
				aTot[8,1]:= aTot[8,1]+1
				aTot[8,2]+= (cAliasDT6)->DT6_PESO
				aTot[8,3]+= (cAliasDT6)->DT6_PESOM3
				aTot[8,4]+= (cAliasDT6)->DT6_PESCOB
				aTot[8,5]+= (cAliasDT6)->DT6_VOLORI
				aTot[8,6]+= (cAliasDT6)->DT6_VALTOT
		EndCase
	EndIF
	
	DbSelectArea(cAliasDT6)
	dbSkip()
	cbCont++
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime os totalizadores.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If ( lImp )
	cCabec1 := OemToAnsi(STR0012)  //"Total Geral             Qtde          Peso Real         Peso Cubado        Peso Cobrado      Volumes          Valor Frete"
	cCabec2 := ""

	nli := cabec(Titulo,cCabec1,cCabec2,nomeprog,Tamanho,If(aReturn[4]==1,15,18))
	nli++
	
	For nW:=1 To Len(aTot)		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Titulos dos totais. (Na ordem de impressao)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If (nW=1)
			@ nli,000 PSAY STR0017 //"Pago Remetente      :"
		ElseIf (nW=2)
			@ nli,000 PSAY STR0018 //"Pago Destinatário   :"
		ElseIf (nW=3)
			@ nli,000 PSAY STR0019 //"Pago Consignatário  :"
		ElseIf (nW=4)
			@ nli,000 PSAY STR0020 //"Pago Despachante    :"
		ElseIf (nW=5)
		   nli+=1
			@ nli,000 PSAY STR0013 //"Pagar Remetente     :"
		ElseIf (nW=6) 
			@ nli,000 PSAY STR0014 //"Pagar Destinatário  :"
		ElseIf (nW=7)
			@ nli,000 PSAY STR0015 //"Pagar Consignatário :"
		ElseIf (nW=8)                          
			@ nli,000 PSAY STR0016 //"Pagar Despachante   :"
		EndIf
		
	   nCol := 23					
		For nX:= 1 To 6 
			IF (nX=1) .OR. (nX=5)	// Este registro utiliza Picture diferente		
				@ nli,nCol PSAY  Transform(aTot[nW][nX],"@E 99,999,999.99")
				nCol+=17
			ElseIf (nX=2) .OR. (nX=3) .OR. (nX=4)  // Este registro utiliza Picture diferente		
				@ nli,nCol PSAY  Transform(aTot[nW][nX],PesqPict("DT6","DT6_PESCOB"))
				nCol+=20
			Elseif (nX=6)
				@ nli,nCol PSAY  Transform(aTot[nW][nX],PesqPict("DT6","DT6_VALMER"))
				nCol+=20				
			EndIf
		Next nX	  
		
		nLi++
		
	Next nW
	
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³Impressao do Rodape.³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Roda(cbCont,"",Tamanho)
EndIf

If lQuery
	dbSelectArea("TRB")
	DbClearFilter()
	dbCloseArea()
Else
	dbSelectArea("DT6")
	Ferase(cIndDT6+OrdBagExt())
	RetIndex("DT6")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

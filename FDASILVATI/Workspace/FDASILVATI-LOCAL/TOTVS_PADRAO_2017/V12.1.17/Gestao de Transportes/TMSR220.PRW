#INCLUDE "TMSR220.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR220  ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Utilizacao mensal da Frota                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR220()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR220R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR220                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry  := GetNextAlias()
Local aOrdem    := {}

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
oReport:= TReport():New("TMSR220",STR0018,"TMR220", {|oReport| ReportPrint(oReport,cAliasQry)},STR0019) // "Relacao de Utilizacao mensal da Frota" ### "Emite Relacao de Utilizacao mensal da Frota conforme os parametros informados"
oReport:SetTotalInLine(.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Data De  ?                           			     ³
//³ mv_par02  Data Ate ?                                         |
//| mv_par03  Frota ? 1- Propria                                 |
//|					  2- Terceiro                                |
//|					  3- Agregado                                |
//|					  4- Todas                                   |
//| mv_par04  Tipo de transporte de ?                            |
//| mv_par05  Tipo de transporte Ate?                            |
//| mv_par06  Serv.de transporte de ?                            |
//| mv_par07  Serv.de transporte Ate?                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Aadd( aOrdem, STR0020 ) // "Frota + Tipo Veículo + Veículo"

oFrota:= TRSection():New(oReport,STR0021,{"DA3"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oFrota:SetTotalInLine(.F.)
oFrota:lReadOnly := .T.
TRCell():New(oFrota,"DA3_FROVEI","DA3",/*cTitle*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oTipVei:= TRSection():New(oFrota,STR0022,{"DA3"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTipVei:SetTotalInLine(.F.)
oTipVei:SetTotalText(STR0029) //-- "Total Frota"
oTipVei:lReadOnly := .T.
TRCell():New(oTipVei,"DA3_TIPVEI","DA3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipVei,"DUT_DESCRI","DUT",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oVeiculo:= TRSection():New(oTipVei,STR0023,{"DA3","DT6"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oVeiculo:SetTotalInLine(.F.)
oVeiculo:SetTotalText(STR0030) //-- "Total Tipo Veículo"
oVeiculo:lReadOnly := .T.
TRCell():New(oVeiculo,"DA3_COD"   ,"DA3",/*cTitle*/,/*Picture*/,9/*Tamanho*/,/*lPixel*/, {|| Iif(!Empty((cAliasQry)->DTR_CODRB2),(cAliasQry)->DA3_COD+"*",(cAliasQry)->DA3_COD) } )
TRCell():New(oVeiculo,"DA3_PLACA" ,"DA3",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_CAPACM","DA3",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"QTDVGE"    ,""   ,STR0024   ,/*Picture*/,4/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"QTDDOC"    ,""   ,STR0025   ,/*Picture*/,4/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DT6_QTDVOL","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DT6_PESO"  ,"DT6",/*cTitle*/,"@E 99,999,999.9999", 15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DT6_PESOM3","DT6",/*cTitle*/,"@E 99,999,999.9999", 15,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DT6_PESCOB","DT6",/*cTitle*/,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"MARGEM"    ,""   ,STR0026   ,PesqPict("DT6","DT6_VALTOT"),TamSx3("DT6_VALTOT")[1],/*lPixel*/,{|| ((cAliasQry)->DTR_VALFRE / (cAliasQry)->DT6_VALTOT ) * 100 })
TRCell():New(oVeiculo,"MARGEMPES" ,""   ,STR0027   ,PesqPict("DT6","DT6_PESO"  ),TamSx3("DT6_PESO"  )[1],/*lPixel*/,{|| ((cAliasQry)->DT6_PESO / (cAliasQry)->DA3_CAPACM ) * 100 })
TRCell():New(oVeiculo,"KMROD"     ,""   ,STR0028   ,PesqPict("DUV","DUV_ODOENT"),TamSx3("DUV_ODOENT")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oVeiculo:Cell("QTDVGE"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("QTDDOC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("DT6_QTDVOL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("DT6_PESCOB"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)
TRFunction():New(oVeiculo:Cell("KMROD"     ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipVei)

TRFunction():New(oVeiculo:Cell("QTDVGE"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("QTDDOC"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("DT6_QTDVOL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("DT6_PESO"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("DT6_PESOM3"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("DT6_PESCOB"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)
TRFunction():New(oVeiculo:Cell("KMROD"     ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oFrota)

oLegenda:= TRSection():New(oReport,STR0031,{},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
TRCell():New(oLegenda,"LEGENDA","" ,STR0031,/*Picture*/,40/*Tamanho*/,/*lPixel*/, {|| STR0032 } )

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cWhere1 := ''
Local cWhere2 := ''
Local cWhere3 := ''
Local cCodRb3 := ''
Local cPlacaRb3 := ''
Local cOdoEntRb3 := ''
Local cOdoSaiRb3 := ''
Local cDuvCodRb3 := ''
Local lTercRbq   := DUV->(ColumnPos("DUV_CODRB3")) > 0

If lTercRbq
	cCodRb3   := "%DTR_CODRB3%"
	cPlacaRb3 := "%DA3D.DA3_PLACA PLACARB3%"
	cOdoEntRb3 := "%DUV_ODOER3%"
	cOdoSaiRb3 := "%DUV_ODOSR3%"
	cDuvCodRb3 := "%DUV_CODRB3%"
EndIf

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cWhere1 := "%"
If mv_par03 <> 4
	cWhere1 += " AND DA3_FROVEI = '" + AllTrim(Str(mv_par03)) + "' "
EndIf
cWhere1 += "%"

cWhere2 := "%"
If mv_par03 <> 4
	cWhere2 += " AND DA3A.DA3_FROVEI = '" + AllTrim(Str(mv_par03)) + "' "
EndIf
cWhere2 += "%"

cWhere3 := "%"
If mv_par03 <> 4
	cWhere3 += " AND DA3B.DA3_FROVEI = '" + AllTrim(Str(mv_par03)) + "' "
EndIf
cWhere3 += "%"

BeginSql Alias cAliasQry
	SELECT DA3_FROVEI, DA3_TIPVEI, DA3_COD, MAX(DA3_PLACA) DA3_PLACA, MAX(DA3_CAPACM) DA3_CAPACM, COUNT(DTQ_VIAGEM) QTDVGE, SUM(QTDDOC) QTDDOC, SUM(DT6_QTDVOL) DT6_QTDVOL, 
	       SUM(DT6_PESO) DT6_PESO, SUM(DT6_PESOM3) DT6_PESOM3, SUM(DT6_PESCOB) DT6_PESCOB, SUM(KMROD) KMROD, MAX(DUT_DESCRI) DUT_DESCRI, SUM(DT6_VALTOT) DT6_VALTOT, 
	       SUM(DTR_VALFRE) DTR_VALFRE, MAX(DTR_CODRB2) DTR_CODRB2, MAX(%Exp:cCodRb3%) %Exp:cCodRb3%
	   FROM (
	    SELECT DTQ_FILORI, DTQ_VIAGEM, MAX(DA3_FROVEI) DA3_FROVEI, MAX(DA3_TIPVEI) DA3_TIPVEI, 
	           MAX(DA3_COD) DA3_COD  , MAX(DA3_CAPACM) DA3_CAPACM, MAX(DA3_PLACA) DA3_PLACA, SUM(DTR_VALFRE) DTR_VALFRE,
	           COUNT(DUD_DOC) QTDDOC     , SUM(DT6_QTDVOL) DT6_QTDVOL, SUM(DT6_PESO) DT6_PESO, SUM(DT6_PESOM3) DT6_PESOM3,
	           SUM(DT6_PESCOB) DT6_PESCOB, SUM(DT6_VALTOT) DT6_VALTOT, MAX(DTR_CODRB2) DTR_CODRB2, MAX(%Exp:cCodRb3%) %Exp:cCodRb3%, MAX(DUV_ODOENT - DUV_ODOSAI) KMROD
	       FROM %table:DTQ% DTQ
	       JOIN %table:DTR% DTR
	         ON DTR_FILIAL = %xFilial:DTR%
	         AND DTR_FILORI = DTQ_FILORI
	         AND DTR_VIAGEM = DTQ_VIAGEM
	         AND DTR.%NotDel%
	       JOIN %table:DA3% DA3
	         ON DA3_FILIAL = %xFilial:DA3%
	         AND DA3_COD = DTR_CODVEI
	         AND DA3.%NotDel%
				%Exp:cWhere1%
	       JOIN %table:DUD% DUD
	         ON DUD_FILIAL = %xFilial:DUD%
	         AND DUD_FILORI = DTQ_FILORI
	         AND DUD_VIAGEM = DTQ_VIAGEM
	         AND DUD.%NotDel%
	       JOIN %table:DT6% DT6
	         ON DT6_FILIAL = %xFilial:DT6%
	         AND DT6_FILDOC = DUD_FILDOC
	         AND DT6_DOC    = DUD_DOC
			 AND DT6_SERIE  = DUD_SERIE
	         AND DT6.%NotDel%
	      LEFT JOIN %table:DUV% DUV
	         ON DUV_FILIAL = %xFilial:DUV%
	         AND DUV_FILORI = DTQ_FILORI
	         AND DUV_VIAGEM = DTQ_VIAGEM
	         AND DUV_CODVEI = DTR_CODVEI
	         AND DUV.%NotDel%
	       WHERE DTQ_FILIAL = %xFilial:DTQ%
	         AND DTQ_DATENC BETWEEN %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%
			 AND DTQ_TIPTRA BETWEEN %Exp:mv_par04% AND %Exp:mv_par05%
			 AND DTQ_SERTMS BETWEEN %Exp:mv_par06% AND %Exp:mv_par07%
	         AND DTQ.%NotDel%
	    GROUP BY DTQ_FILORI, DTQ_VIAGEM
	    UNION ALL
	    SELECT DTQ_FILORI, DTQ_VIAGEM, MAX(DA3A.DA3_FROVEI) DA3_FROVEI, MAX(DA3A.DA3_TIPVEI) DA3_TIPVEI, 
	           MAX(DA3A.DA3_COD) DA3_COD  , MAX(DA3A.DA3_CAPACM + DA3B.DA3_CAPACM) DA3_CAPACM, MAX(DA3A.DA3_PLACA) DA3_PLACA, SUM(DTR_VALFRE) DTR_VALFRE,
	           COUNT(DUD_DOC) QTDDOC     , SUM(DT6_QTDVOL) DT6_QTDVOL, SUM(DT6_PESO) DT6_PESO, SUM(DT6_PESOM3) DT6_PESOM3,
	           SUM(DT6_PESCOB) DT6_PESCOB, SUM(DT6_VALTOT) DT6_VALTOT, MAX(DTR_CODRB2) DTR_CODRB2, MAX(%Exp:cCodRb3%) %Exp:cCodRb3%, MAX(DUV_ODOER1+DUV_ODOER2+%Exp:cOdoEntRb3%-DUV_ODOSR1+DUV_ODOSR2+%Exp:cOdoSaiRb3%) KMROD
	       FROM %table:DTQ% DTQ
	       JOIN %table:DTR% DTR
	         ON DTR_FILIAL = %xFilial:DTR%
	         AND DTR_FILORI = DTQ_FILORI
	         AND DTR_VIAGEM = DTQ_VIAGEM
	         AND DTR_CODRB1 <> ' '
	         AND DTR.%NotDel%
	       JOIN %table:DA3% DA3A
	         ON DA3A.DA3_FILIAL = %xFilial:DA3%
	         AND DA3A.DA3_COD = DTR_CODRB1
				%Exp:cWhere2%
	         AND DA3A.%NotDel%
	       LEFT JOIN %table:DA3% DA3B
	         ON DA3B.DA3_FILIAL = %xFilial:DA3%
	         AND DA3B.DA3_COD = DTR_CODRB2
				%Exp:cWhere3%
	         AND DA3B.%NotDel%
	       LEFT JOIN %table:DA3% DA3C
	         ON DA3C.DA3_FILIAL = %xFilial:DA3%
	         AND DA3C.DA3_COD = (%Exp:cCodRb3%)
				%Exp:cWhere3%
	         AND DA3C.%NotDel%  
	       JOIN %table:DUD% DUD
	         ON DUD_FILIAL = %xFilial:DUD%
	         AND DUD_FILORI = DTQ_FILORI
	         AND DUD_VIAGEM = DTQ_VIAGEM
	         AND DUD.%NotDel%
	       JOIN %table:DT6% DT6
	         ON DT6_FILIAL = %xFilial:DT6%
	         AND DT6_FILDOC = DUD_FILDOC
	         AND DT6_DOC    = DUD_DOC
	         AND DT6_SERIE  = DUD_SERIE
	         AND DT6.%NotDel%
	      LEFT JOIN %table:DUV% DUV
	         ON DUV_FILIAL = %xFilial:DUV%
	         AND DUV_FILORI = DTQ_FILORI
	         AND DUV_VIAGEM = DTQ_VIAGEM
	         AND ( DUV_CODRB1 = DTR_CODRB1
	            OR DUV_CODRB2 = DTR_CODRB2
	            OR %Exp:cDuvCodRb3% = %Exp:cCodRb3% )
	         AND DUV.%NotDel%
	       WHERE DTQ_FILIAL = %xFilial:DTQ%
	         AND DTQ_DATENC BETWEEN %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%
			 AND DTQ_TIPTRA BETWEEN %Exp:mv_par04% AND %Exp:mv_par05%
			 AND DTQ_SERTMS BETWEEN %Exp:mv_par06% AND %Exp:mv_par07%
	         AND DTQ.%NotDel%
	    GROUP BY DTQ_FILORI, DTQ_VIAGEM ) QUERY
   JOIN %table:DUT% DUT
    ON DUT_FILIAL = %xFilial:DUT%
    AND DUT_TIPVEI = DA3_TIPVEI
    AND DUT.%NotDel%
	GROUP BY DA3_FROVEI, DA3_TIPVEI, DA3_COD
	ORDER BY DA3_FROVEI, DA3_TIPVEI, DA3_COD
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
oReport:SetMeter(DTQ->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DA3_FROVEI == cParam }, {|| (cAliasQry)->DA3_FROVEI } )

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DA3_FROVEI+(cAliasQry)->DA3_TIPVEI == cParam }, {|| (cAliasQry)->DA3_FROVEI+(cAliasQry)->DA3_TIPVEI } )

oReport:Section(1):Print()

oReport:Section(2):Init()
oReport:SkipLine(3)
oReport:Section(2):PrintLine()
oReport:Section(2):Finish()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR220R3³ Autor ³ Rodrigo Gomes         ³ Data ³06.12.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relacao de Utilizacao mensal da Frota                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR220()	   			                                   ³±±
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
Function TMSR220R3()

Local wnrel   := "TMSR220"			//'Nome do Arquivo utilizado no Spool'
Local cDesc1  := STR0001 //"Relacao de Utilizacao mensal da Frota"
Local cDesc2  := STR0002 //"Emite Relacao de Utilizacao mensal da Frota"
Local cDesc3  := STR0003 //"conforme os parametros informados"

Private cString := "DTQ"	//'Alias utilizado na Filtragem'
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey:= 0					//' Controla o cancelamento da SetPrint e SetDefault'
Private Titulo  := STR0001 //"Relacao de Utilizacao mensal da Frota"
Private lEnd    := .F.				//'Controle de cancelamento do relatorio'
Private nomeprog:= "TMSR220"
Private Tamanho := "M" 				// P/M/G
Private cArqTmp := ""
Private cPerg   := "TMR220"
Private oTempTable:= Nil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01  Data De  ?                             			 ³
//³ mv_par02  Data Ate ?                                         |
//| mv_par03  Frota ? 1- Propria                                 |
//|					  2- Terceiro                                |
//|					  3- Agregado                                |
//|					  4- Todas                                   |
//| mv_par04  Tipo de transporte de ?                            |
//| mv_par05  Tipo de transporte Ate?                            |
//| mv_par06  Serv.de transporte de ?                            |
//| mv_par07  Serv.de transporte Ate?                            |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	DbClearFilter()
	Return
EndIf


// Chamada da rotina de armazenamento de dados...
Processa({||TMSR220TRB() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR220Imp(@lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)},Titulo)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR220TRB³ Autor ³Rodrigo Gomes          ³ Data ³06.12.2002³±±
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

Static Function TMSR220TRB()

// Declaracao de variaveis
Local aCampos  := {}
Local cQuery   := ""
Local cSeek1   := ""
Local cSeek2   := ""
Local cOrder   := ""
Local cCodVeic := "" // Codigo do veiculo
Local nCapaCM  := 0  // Capacidade maxima do veiculo
Local lTercRbq := DUV->(ColumnPos("DUV_CODRB3")) > 0

// Variaveis de somatoria
Local nQtdVol  := 0  // Somatoria da Quantidade de Volume
Local nPeso    := 0  // Somatoria do Peso Real
Local nPesCob  := 0  // Somatoria do Peso Cobrado
Local nPesoM3  := 0  // Somatoria do Peso Cubado
Local nValFret := 0  // Valor do Frete pago ao carreteiro
Local nTotFret := 0  // Valor Total do preco cobrado pelo frete
Local nQtdDoc  := 0  // Somatoria da Quantidade de ducumento
Local nKmRoda  := 0  // Calcula a Kilometragem rodada por cada viagem

DbSelectArea("DTQ")
DbSetOrder(1)
DbSelectArea("DA3")
DbSetOrder(1)
DbSelectArea("DUD")
DbSetOrder(1)
DbSelectArea("DUV")
DbSetOrder(1)
DbSelectArea("DTR")
DbSetOrder(1)
DbSelectArea("DT6")
DbSetOrder(1)
DbSelectArea("DUT")
DbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aCampos, {"CODVEI"  , "C", TamSX3("DA3_COD")[1], 0 })
AADD(aCampos, {"CODRB2"  , "C", TamSX3("DA3_COD")[1], 0 })
AADD(aCampos, {"PLACA"   , "C", TamSX3("DA3_PLACA")[1], 0 })
AADD(aCampos, {"FROTA"   , "C", TamSX3("DA3_FROVEI")[1], 0 })
AADD(aCampos, {"TIPVEI"  , "C", TamSX3("DA3_TIPVEI")[1], 0 })
AADD(aCampos, {"DESTIP"  , "C", TamSX3("DA3_DESTIP")[1], 0 })
Aadd(aCampos, {"CAPACM"  , "N", TamSX3("DA3_CAPACM")[1], 2 })
AADD(aCampos, {"QTDVIA"  , "N", TamSX3("DA3_QTDUNI")[1], 0 }) // Somatoria das Viagens do Veiculo
AADD(aCampos, {"QTDDOC"  , "N", TamSX3("DA3_QTDUNI")[1], 0 }) // Quantidade de Documentos
AADD(aCampos, {"QTDVOL"  , "N", TamSX3("DA3_VOLMAX")[1], 0 }) // Somatoria dos Volumes
AADD(aCampos, {"PESO"    , "N", TamSX3("DT6_PESO")[1], 4 })   // Peso Real
AADD(aCampos, {"PESOM3"  , "N", TamSX3("DT6_PESOM3")[1], 4 }) // Peso Cubado
AADD(aCampos, {"PESCOB"  , "N", TamSX3("DTR_VALFRE")[1], 4 }) // Peso Cobrado
AADD(aCampos, {"VALFRE"  , "N", TamSX3("DTR_VALFRE")[1], 4 }) // Margem de Aproveitamento do frete
AADD(aCampos, {"VALTOT"  , "N", TamSX3("DT6_VALTOT")[1], 4 }) // Aproveitamento de Peso
AADD(aCampos, {"KMRODA"  , "N", TamSX3("DUV_ODOENT")[1], 0 }) // Kilometragem Percorrida
AADD(aCampos, {"CODRB3"  , "C", TamSX3("DA3_COD")[1], 0 })

cArqTmp := GetNextAlias()
oTempTable := FWTemporaryTable():New(cArqTmp)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"TIPVEI","FROTA","CODVEI"} )
oTempTable:AddIndex("02", {"CODVEI"} )
oTempTable:Create()

cAlias := "TMP"
	
cOrder := "DTQ_FILIAL, DTQ_VIAGEM" // Essa variavel sera utilizada pelo ORDER BY
	
cQuery := "SELECT * FROM " + RetSQLName("DTQ") + " DTQ "
	
// Faz o filtro baseado nos parametros estabelecidos pelo usuario
cQuery += "WHERE DTQ_FILIAL = '" + xFilial("DTQ") + "'AND "
cQuery += "DTQ_DATENC >= '" + Dtos(mv_par01) + "' AND DTQ_DATENC <= '" + Dtos(mv_par02) + "' AND "
cQuery += "DTQ_TIPTRA BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "' AND "	
cQuery += "DTQ_SERTMS BETWEEN '" + mv_par06 + "' AND '" + mv_par07 + "' AND "	
cQuery += "DTQ.D_E_L_E_T_ <> '*' "
cQuery += "Order by " + cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)

// Ordena os arquivos para eventuais buscas
DTR->(dbSetOrder(1))
DA3->(dbSetOrder(1))
DUD->(dbSetOrder(2))
DT6->(dbSetOrder(1))
DUV->(dbSetOrder(1))

DbSelectArea(cArqTmp)
DbSetOrder(2)

// Varre o temporatio sendo ele CodBase ou Top Connect
While (cAlias)->(!Eof())
	
	// Zera as variveis
	nCapaCM  := 0
	nQtdVol  := 0
	nPeso    := 0
	nPesCob  := 0
	nPesoM3  := 0
	nValFret := 0
	nTotFret := 0
	nQtdDoc  := 0
	nKmRoda  := 0
	
	If DTR->(MsSeek (xFilial("DTR") + (cAlias)->DTQ_FILORI + (cAlias)->DTQ_VIAGEM ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-Ä¿
		//³Rotina para pegar o codigo do veiculo  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÙ
		If !Empty(DTR->DTR_CODRB1)
			cCodVeic := DTR->DTR_CODRB1
			If !Empty(DTR->DTR_CODRB2)
				nCapaCM += Posicione("DA3",1,xFilial("DA3") + DTR->DTR_CODRB2,"DA3_CAPACM")
			EndIf
		Else
			cCodVeic := DTR->DTR_CODVEI
		EndIf
		
		If DA3->(MsSeek (xFilial("DA3") + cCodVeic ))
			
			// Verifica se o veiculo esta na frota em que o usuario selecionou
			If mv_par03 == 4 .Or. mv_par03 == Val(DA3->DA3_FROVEI)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estando o veiculo na frota certa, posicionar no DUD para³
				//³ obter todos os documentos da viagem, caso a viagem nao ³
				//³tenha no DUD pula para o proximo registro               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If DUD->(MsSeek(cSeek1 := xFilial("DUD") + (cAlias)->DTQ_FILORI + (cAlias)->DTQ_VIAGEM ))
					
					// Enquanto o registro estiver na mesma filial, Filial de origem e viagem
					While DUD->(!Eof() .And. xFilial("DUD") + DUD->DUD_FILORI + DUD->DUD_VIAGEM == cSeek1 )
						
						// Faz a busca no DT6 retornar o valor total do produto
						If DT6->(MsSeek(xFilial("DT6") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE ))
							
							// Calcula valores
							nQtdVol  += DT6->DT6_QTDVOL // Somatoria da Quantidade de Volume
							nPeso    += DT6->DT6_PESO   // Somatoria do Peso Real
							nPesCob  += DT6->DT6_PESCOB // Somatoria do Peso Cobrado
							nPesoM3  += DT6->DT6_PESOM3 // Somatoria do Peso Cubado
							nTotFret += DT6->DT6_VALTOT // Valor Total do preco cobrado pelo frete
							nQtdDoc  += 1               // Somatoria da Quantidade de ducumento
						EndIf
						DUD->(dbSkip())
					EndDo
					// Capacidade maxima do veiculo, quando existir reboque 2 somar tambem
					nCapaCM  += DA3->DA3_CAPACM
					nValFret := DTR->DTR_VALFRE // Valor do Frete pago ao carreteiro
					
					If DUV->(MsSeek(cSeek2 := xFilial("DUV") + (cAlias)->DTQ_FILORI + (cAlias)->DTQ_VIAGEM ))
						
						While DUV->(!Eof() .And. xFilial("DUV") + DUV->DUV_FILORI + DUV->DUV_VIAGEM == cSeek2 )
							
							// Calcula a Kilometragem rodada por cada viagem
							nKmRoda  += DUV->DUV_ODOENT - DUV->DUV_ODOSAI
							DUV->(dbSkip())
						EndDo
						
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso o veiculo ja foi gravado no TRB entao ele estava ³
					//³presente em outra viagem, logo soma-se a viagem       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (cArqTmp)->( DbSeek( cCodVeic  ) )
						RecLock(cArqTmp, .F. )
					Else
						RecLock( cArqTmp,.T. )
						(cArqTmp)->CODVEI := cCodVeic
						
						//Quando esta gravAndo o 1o reboque e tem o 2o Reboque, grava o codigo do 2o Reboque
						(cArqTmp)->CODRB2 := DTR->DTR_CODRB2
						(cArqTmp)->PLACA  := DA3->DA3_PLACA
						(cArqTmp)->FROTA  := DA3->DA3_FROVEI
						(cArqTmp)->TIPVEI := DA3->DA3_TIPVEI // Codigo do tipo do veiculo
						(cArqTmp)->DESTIP := Posicione("DUT",1,xFilial("DUT")+DA3->DA3_TIPVEI,"DUT_DESCRI") // Descricao do tipo do veiculo
						(cArqTmp)->CAPACM := nCapaCM
						(cArqTmp)->CODRB3 := DTR->DTR_CODRB3 
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Mudou o veiculo grava os dados no arquivo temporario³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					(cArqTmp)->QTDVIA += 1
					(cArqTmp)->QTDDOC += nQtdDoc
					(cArqTmp)->QTDVOL += nQtdVol
					(cArqTmp)->PESO   += nPeso
					(cArqTmp)->PESOM3 += nPesoM3
					(cArqTmp)->PESCOB += nPesCob
					(cArqTmp)->VALFRE += nValFret // Valor do Frete pago ao carreteiro
					(cArqTmp)->VALTOT += nTotFret // Valor Total do Frete
					(cArqTmp)->KMRODA += nKmRoda
					MsUnLock()
				EndIf
			EndIf
		EndIf
	EndIf
	(cAlias)->(dbSkip())
EndDo


DbSelectArea( "DTQ" )
RetIndex("DTQ" )
DbSelectArea( "DA3" )
RetIndex("DA3" )
DbSelectArea( "DUD" )
RetIndex("DUD" )
DbSelectArea( "DUV" )
RetIndex("DUV" )
DbSelectArea( "DTR" )
RetIndex( "DTR" )
DbSelectArea( "DT6" )
RetIndex( "DT6" )
DbSelectArea( "DUT" )
RetIndex( "DUT" )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR220Imp³ Autor ³Rodrigo Gomes          ³ Data ³06.12.2002³±±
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
Static Function TMSR220Imp(lEnd,wnRel,cString,nomeprog,Titulo,Tamanho)

Local lPrtLin     := .F.
Local cTipVei     := "" // Tipo de Veiculo
Local cFroVei     := ""	// Tipo da Frota
Local cCodVei     := "" // Codigo do Veiculo
Local cDescFroVei := "" // Descricao do Tipo da Frota
Local cbTxt	      := Space(10)
Local cbCont	  := 00
Local aRetBox1   := {}
// Variaveis para somar o total geral do relatorio
Local nTotQtdVol  := 0  // Total Geral da Quantidade de Volume
Local nTotPeso    := 0  // Total geral do Peso Real
Local nTotPesCob  := 0  // Total geral do Peso Cobrado
Local nTotPesoM3  := 0  // Total geral do Peso Cubado
Local nTotQtdViag := 0  // Total Geral da Quantidade de Viagem
Local nTotQtdDoc  := 0  // Somatoria da Quantidade de ducumento
Local nTotKmRoda  := 0  // Total de Kilometragem Percorrid
// Variaveis para calculo da margem e margem de peso
Local nMargem     := 0  // Margem de aproveitamento ( Valor do frete pago ao carreteiro / Valor total do frete )
Local nMargemPeso := 0  // Margem de aproveitamento do peso ( Peso real / Capacidade maxima do veiculo )
// Variaveis para somar o total por tipo de veiculo
Local nTPQtdViag  := 0
Local nTPQtdDoc   := 0
Local nTPQtdVol   := 0
Local nTPPeso     := 0
Local nTPPesCob   := 0
Local nTPPesoM3   := 0
Local nTPKmRoda   := 0
// Variaveis para somar o total por frota-
Local nFTQtdViag  := 0
Local nFTQtdDoc   := 0
Local nFTQtdVol   := 0
Local nFTPeso     := 0
Local nFTPesCob   := 0
Local nFTPesoM3   := 0
Local nFTKmRoda   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nTipo  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
Private m_pag  := 1
Private Cabec1 := ""
Private Cabec2 := ""
Private li     := 80

//                    1         2         3         4         5         6         7         8         9         100       110       120       130
//          0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Cabec1 := STR0008 //"                                                        *-------------------PESO-----------------*  MARGEM DE     APROVEIT.   KM"

//                    1         2         3         4         5         6         7         8         9       10         11        12        13
//          0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
Cabec2 :=  STR0009 //"VEICULO   PLACA       CAPAC. VIAGEM QTDE.DOC. QTDE.VOL.         REAL       CUBADO          COBRADO  APROVEIT.     DE PESO   RODADA"
//          X---8---X X--7--X 999,999.99 999999    999999    999999 999,999.9999 999,999.9999 999,999,999.9999     999,99      999,99  999,999

DbSelectArea(cArqTmp)
DbSetOrder(1)
DbGoTop()
SetRegua(RecCount())
While !Eof()
	
	// Pega o codigo do Tipo de Veiculo para efetuar a quebra
	cTipVei := (cArqTmp)->TIPVEI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este If verifica se o Tipo de Veiculo ja foi totalizado, ³
	//³caso ja tenha sido totalizado imprime a Descricao do     ³
	//³Tipo de Veiculo                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTPQtdViag > 0
		// Imprime a descricao do tipo do veiculo
		@ li, 000 PSay STR0010 +  (cArqTmp)->DESTIP //"TIPO DE VEICULO: "
		li += 2
	EndIf
	
	// Zera Variaveis quando mudar o  Tipo de Veiculo
	nTPQtdViag := 0
	nTPQtdDoc  := 0
	nTPQtdVol  := 0
	nTPPeso    := 0
	nTPPesCob  := 0
	nTPPesoM3  := 0
	nTPKmRoda  := 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Este While pega todos os Veiculos com o mesmo Tipo e ³
	//³efetua a quebra por Tipo de Veiculo                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof() .And. (cArqTmp)->TIPVEI == cTipVei
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este If verifica se a Frota ja foi Totalizada, caso ja tenha sido³
		//³Totalizada ira imprimir a Descricao da Rota                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nFTQtdViag > 0
			// Esse array traz todas as descricoes existentes no ComboBox do campo DA3_FROVEI
			aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )
			// Pega do array a descricao do status que foi varrido acima
			cDescFroVei := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == (cArqTmp)->FROTA} ), 3 ])
			
			@ li, 000 PSay STR0011 + cDescFroVei //"FROTA: "
			li += 2
		EndIf
		
		// Zera Variaveis quando mudar de Frota
		nFTQtdViag := 0
		nFTQtdDoc  := 0
		nFTQtdVol  := 0
		nFTPeso    := 0
		nFTPesCob  := 0
		nFTPesoM3  := 0
		nFTKmRoda  := 0
		cFroVei    := (cArqTmp)->FROTA
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Este While pega totos os veiculos que estiverem com o mesmo³
		//³tipo de veiculo  e na mesma frota                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !Eof() .And. (cArqTmp)->TIPVEI == cTipVei .And. (cArqTmp)->FROTA == cFroVei
			
			If li > 59
				Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
				// Esse array traz todas as descricoes existentes no ComboBox do campo DA3_FROVEI
				aRetBox1   := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )
				// Pega do array a descricao do status que foi varrido acima
				
				cDescFroVei := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == (cArqTmp)->FROTA} ), 3 ])
				
				@ li, 000 PSay STR0017 + cDescFroVei //"FROTA: "
				li += 2
				
				// Imprime a descricao do tipo do veiculo
				@ li, 000 PSay (cArqTmp)->DESTIP
				li += 2
				
			EndIf
			
			IncRegua()
			If lEnd
				li++
				@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
				Exit
			EndIf
			
			// Soma os totais por Frota
			nFTQtdViag += (cArqTmp)->QTDVIA  // Total Geral da Quantidade de Viagem
			nFTQtdDoc  += (cArqTmp)->QTDDOC  // Somatoria da Quantidade de ducumento
			nFTQtdVol  += (cArqTmp)->QTDVOL  // Total Geral da Quantidade de Volume
			nFTPeso    += (cArqTmp)->PESO    // Total geral do Peso Real
			nFTPesCob  += (cArqTmp)->PESCOB  // Total geral do Peso Cobrado
			nFTPesoM3  += (cArqTmp)->PESOM3  // Total geral do Peso Cubado
			nFTKmRoda  += (cArqTmp)->KMRODA  // Total de Kilometragem Percorrida
			
			// Faz os calculos para pegar a margem e a margem de peso
			nMargem     := ( (cArqTmp)->VALFRE / (cArqTmp)->VALTOT ) * 100
			nMargemPeso := ( (cArqTmp)->PESO / (cArqTmp)->CAPACM ) * 100
			
			// ********** Impressao dos campos da Tabela Temporaria ********** \\
			// Verifica se existe o Reboque 2, caso exita acrecenta um * no cod. veiculo
			@ li, 000 PSay Iif(!Empty((cArqTmp)->CODRB2), (cArqTmp)->CODVEI + '*', (cArqTmp)->CODVEI)
			@ li, 010 PSay (cArqTmp)->PLACA
			@ li, 018 PSay Transform((cArqTmp)->CAPACM, PesqPict("DA3", "DA3_CAPACM", 10))
			@ li, 029 PSay Transform((cArqTmp)->QTDVIA, "999999")
			@ li, 039 PSay Transform((cArqTmp)->QTDDOC, "999999")
			@ li, 049 PSay Transform((cArqTmp)->QTDVOL, "999999")
			@ li, 056 PSay Transform((cArqTmp)->PESO  , "@E 999,999.9999")
			@ li, 069 PSay Transform((cArqTmp)->PESOM3, "@E 999,999,999.9999")
			@ li, 082 PSay Transform((cArqTmp)->PESCOB, PesqPict("DT6", "DT6_PESCOB"))
			@ li, 103 PSay Transform(nMargem, "@E 999.99")
			@ li, 115 PSay Transform(nMargemPeso, "@E 999.99")
			@ li, 123 PSay Transform((cArqTmp)->KMRODA, PesqPict("DUV", "DUV_ODOENT"))
			li++
			
			(cArqTmp)->(dbSkip())
		EndDo
		
		
		// Impressao dos totais por frota
		If li > 59
			Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
		EndIf
		
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
		@ li, 000 PSay STR0013 //"TOTAL DA FROTA ===> "
		@ li, 029 PSay Transform(nFTQtdViag, "999999")
		@ li, 039 PSay Transform(nFTQtdDoc, "999999")
		@ li, 049 PSay Transform(nFTQtdVol, "999999")
		@ li, 056 PSay Transform(nFTPeso  , "@E 999,999.9999")
		@ li, 069 PSay Transform(nFTPesoM3, "@E 999,999,999.9999")
		@ li, 082 PSay Transform(nFTPesCob, PesqPict("DT6", "DT6_PESCOB"))
		@ li, 123 PSay Transform(nFTKmRoda, PesqPict("DUV", "DUV_ODOENT"))
		li ++ // Pula uma linha
		@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
		li ++
		
		// Soma o total geral do relatorio
		nTotQtdViag += nFTQtdViag
		nTotQtdDoc  += nFTQtdDoc
		nTotQtdVol  += nFTQtdVol
		nTotPeso    += nFTPeso
		nTotPesCob  += nFTPesCob
		nTotPesoM3  += nFTPesoM3
		nTotKmRoda  += nFTKmRoda
		
		// Soma os totais por Tipo de Veiculo
		nTPQtdViag += nFTQtdViag
		nTPQtdDoc  += nFTQtdDoc
		nTPQtdVol  += nFTQtdVol
		nTPPeso    += nFTPeso
		nTPPesCob  += nFTPesCob
		nTPPesoM3  += nFTPesoM3
		nTPKmRoda  += nFTKmRoda
		
		
	EndDo
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	// Impressao do total do tipo de veiculo
	@ li, 000 PSay STR0014 //"TOTAL TIPO VEICULO ===> "
	@ li, 029 PSay Transform(nTPQtdViag, "999999")
	@ li, 039 PSay Transform(nTPQtdDoc, "999999")
	@ li, 049 PSay Transform(nTPQtdVol, "999999")
	@ li, 056 PSay Transform(nTPPeso  , "@E 999,999.9999")
	@ li, 069 PSay Transform(nTPPesoM3, "@E 999,999,999.9999")
	@ li, 082 PSay Transform(nTPPesCob, PesqPict("DT6", "DT6_PESCOB"))
	@ li, 123 PSay Transform(nTPKmRoda, PesqPict("DUV", "DUV_ODOENT"))
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	
EndDo

If Li != 80
	
	If li > 59
		Cabec(titulo,cabec1,cabec2,nomeprog,Tamanho,nTipo)
	EndIf
	
	@ li, 000 PSay STR0015 //"TOTAL GERAL ===> "
	@ li, 029 PSay Transform(nTotQtdViag, "999999")
	@ li, 039 PSay Transform(nTotQtdDoc, "999999")
	@ li, 049 PSay Transform(nTotQtdVol, "999999")
	@ li, 056 PSay Transform(nTotPeso  , "@E 999,999.9999")
	@ li, 069 PSay Transform(nTotPesoM3, "@E 999,999,999.9999")
	@ li, 082 PSay Transform(nTotPesCob, PesqPict("DT6", "DT6_PESCOB"))
	@ li, 123 PSay Transform(nTotKmRoda, PesqPict("DUV", "DUV_ODOENT"))
	li ++ // Pula uma linha
	@ li,000 PSAY __PrtThinLine()   // Imprime uma linha do tamnho do relatorio para dividir o total
	li ++
	
	@ li, 000 PSay STR0016 //" * = Veiculos com Reboque auxiliar "
	
	roda(CbCont,cbtxt,Tamanho)// Rodape do relatorio
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios						             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select(cArqTmp) > 0
	(cArqTmp)->(DbCloseArea())
EndIf

If Select("TMP") > 0
	TMP->(DbCloseArea())
EndIf

// Apaga arquivo temporario
If Type('oTempTable') <> Nil
	oTempTable:Delete()
EndIf	

Return Nil

#INCLUDE "TMSR390.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR390  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a relacao das ocorrencias.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR390()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR390R3()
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
Local aOrdem     := {}
Local cAliasQry  := GetNextAlias()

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
oReport:= TReport():New("TMSR390",STR0014,"TMR390", {|oReport| ReportPrint(oReport,cAliasQry)},STR0015) // "Ocorrências" ### "Emite a relação das ocorrências conforme os parametros informados"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape(.T.)

//-- Ajuste de perguntas
TMSR410SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Ocorrencia De                                 ³
//³ mv_par02	 // Ocorrencia Ate                                ³
//³ mv_par03	 // Periodo De                                    ³
//³ mv_par04	 // Periodo Ate                                   ³
//³ mv_par05	 // Servico Transp. De                            ³
//³ mv_par06	 // Servico Transp. Ate                           ³
//³ mv_par07	 // Tipo Ocorrencia De                            ³
//³ mv_par08	 // Tipo Ocorrencia Ate                           ³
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
Aadd( aOrdem, STR0016 ) // "Serv.Transp. + Cod. Ocorrência"

oServ := TRSection():New(oReport,STR0017,{cAliasQry},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Serv.Transporte"
oServ:SetTotalInLine(.F.)
oServ:SetTotalText(STR0019) // "Sub-Total"
TRCell():New(oServ,"DT2_SERTMS","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oServ,"DT2_DESSVT","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DT2_SERTMS',.F.) }) // 'Descrição'

oTipOco := TRSection():New(oServ,STR0021,{cAliasQry},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Ocorrência"
oTipOco:SetTotalInLine(.F.)
TRCell():New(oTipOco,"DT2_CODOCO","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipOco,"DT2_DESCRI","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipOco,"DT2_TIPOCO","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipOco,"DT2_DTPOCO","DT2",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DT2_TIPOCO',.F.) })

oOcorr := TRSection():New(oTipOco,STR0022,{cAliasQry},/*Array com as Ordens do relatório*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Itens"
oOcorr:SetTotalInLine(.F.)
TRCell():New(oOcorr,"DUA_DATOCO"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_HOROCO"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_FILORI"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_VIAGEM"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_FILDOC"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_DOC"   	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_SERIE" 	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_QTDOCO"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_PESOCO"	,"DUA",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oOcorr,"DUA_CODMOT"	,"DUA",STR0020   ,/*Picture*/,50         ,/*lPixel*/, {|| MSMM((cAliasQry)->DUA_CODMOT) } )

TRFunction():New(oOcorr:Cell("DUA_DATOCO"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oServ)
TRFunction():New(oOcorr:Cell("DUA_QTDOCO"),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oServ)
TRFunction():New(oOcorr:Cell("DUA_PESOCO"),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oServ)

TRFunction():New(oOcorr:Cell("DUA_DATOCO"),/*cId*/,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipOco)
TRFunction():New(oOcorr:Cell("DUA_QTDOCO"),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipOco)
TRFunction():New(oOcorr:Cell("DUA_PESOCO"),/*cId*/,"SUM"  ,/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oTipOco)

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

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

BeginSql Alias cAliasQry
	SELECT
			DT2_CODOCO, DUA_DATOCO, DUA_HOROCO, DUA_FILDOC, DUA_DOC, DT2_SERTMS, 
			DUA_SERIE , DUA_FILORI, DUA_VIAGEM, DUA_QTDOCO, DUA_PESOCO, DT2_DESCRI,DUA_FILIAL,
			DT2_TIPOCO, MAX(DT6_QTDVOL) DT6_QTDVOL, MAX(DT6_PESO) DT6_PESO, MAX(DUA_CODMOT) DUA_CODMOT
		FROM %table:DT2% DT2
		JOIN %table:DUA% DUA
			ON DUA_FILIAL = %xFilial:DUA%
			AND DUA_CODOCO = DT2_CODOCO
			AND DUA_SERTMS = DT2_SERTMS
			AND DUA.%NotDel%
		JOIN %table:DT6% DT6
			ON  DT6_FILIAL = %xFilial:DT6%
			AND DT6_FILDOC = DUA_FILDOC
			AND DT6_DOC    = DUA_DOC
			AND DT6_SERIE  = DUA_SERIE
			AND DT6.%NotDel%
		WHERE DT2_FILIAL = %xFilial:DT2%
			AND DT2_CODOCO BETWEEN %Exp:mv_par01% AND %Exp:mv_par02%
			AND DT2_SERTMS BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
			AND DT2_TIPOCO BETWEEN %Exp:mv_par07% AND %Exp:mv_par08%
			AND DUA_DATOCO BETWEEN %Exp:DTOS(mv_par03)% AND %Exp:DTOS(mv_par04)%
			AND DUA_FILORI BETWEEN %Exp:mv_par09% AND %Exp:mv_par11%
			AND DUA_VIAGEM BETWEEN %Exp:mv_par10% AND %Exp:mv_par12%
			AND DT2.%NotDel%
	GROUP BY DUA_FILIAL, DT2_SERTMS, DT2_CODOCO, DUA_DATOCO, DUA_HOROCO, DUA_FILORI, DUA_VIAGEM, DUA_FILDOC, DUA_DOC, DUA_SERIE, DUA_QTDOCO, DUA_PESOCO, DT2_DESCRI, DT2_TIPOCO
	ORDER BY DUA_FILIAL, DT2_SERTMS, DT2_CODOCO, DUA_DATOCO, DUA_HOROCO, DUA_FILORI, DUA_VIAGEM, DUA_FILDOC, DUA_DOC, DUA_SERIE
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

oReport:Section(1):Section(1):SetParentRecno()
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT2_SERTMS == cParam },{ || (cAliasQry)->DT2_SERTMS })

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DT2_SERTMS+(cAliasQry)->DT2_CODOCO == cParam },{ || (cAliasQry)->DT2_SERTMS+(cAliasQry)->DT2_CODOCO })
oReport:Section(1):Print()

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DUA->(LastRec()))

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR390  ³ Autor ³ Eduardo de Souza      ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime a relacao das ocorrencias.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR390()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR390R3()

Local wnrel     := "TMSR390"
Local Titulo    := STR0001 // "Ocorrencias"
Local cDesc1    := STR0002 // "Emite a relacao das ocorrencia conforme os parametros informados"
Local cDesc2    := ""
Local cDesc3    := ""
Local cString   := "DUA"
Local cPerg     := "TMR390"
Local Tamanho   := "M"
Local lEnd      := .F.
Local cNomeProg := "TMSR390"
Local cAliasTRB := ""

Private nLastKey  := 0
Private aReturn   := { STR0003, 1, STR0004, 1, 2, 1, '', 1 } //'Zebrado'###'Administracao'
Private cArqTmp   := ""

//-- Ajuste de perguntas
TMSR410SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Ocorrencia De                                ³
//³ mv_par02	 // Ocorrencia Ate                               ³
//³ mv_par03	 // Periodo De                                   ³
//³ mv_par04	 // Periodo Ate                                  ³
//³ mv_par05	 // Servico Transp. De                           ³
//³ mv_par06	 // Servico Transp. Ate                          ³
//³ mv_par07	 // Tipo Ocorrencia De                           ³
//³ mv_par08	 // Tipo Ocorrencia Ate                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.F.,Tamanho)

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
Processa({||TMSR390TRB(@cAliasTRB) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR390Imp(@lEnd,wnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)},Titulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR390TRB³ Autor ³Eduardo de Souza       ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR390TRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR390TRB(cAliasTRB)

Local cQuery    := ""
Local aAreaDT5 := DT5->(GetArea())
Local aAreaDUA := DUA->(GetArea())
Local aAreaDUD := DUD->(GetArea())

DT2->(DbSetOrder(1))
DT6->(DbSetOrder(1))
DUD->(DbSetOrder(2))
DT5->(DbSetOrder(4))

cAliasTRB := GetNextAlias()

cQuery := " SELECT "
cQuery += " DUA.DUA_SERTMS SERTMS    , DUA.DUA_CODOCO CODOCO     , DUA.DUA_DATOCO DATOCO      , "
cQuery += " DUA.DUA_HOROCO HOROCO    , DUD.DUD_FILDOC FILDOC     , DUD.DUD_DOC DOC            , "
cQuery += " DUD.DUD_SERIE SERIE      , DUA.DUA_FILORI FILORI     , DUA.DUA_VIAGEM VIAGEM      , "
cQuery += " DUA.DUA_QTDOCO VOLS      , DUA.DUA_PESOCO PESO       , DT2.DT2_DESCRI DESCRI      , "
cQuery += " DT2.DT2_TIPOCO TIPOCO    , MAX(DT2.DT2_CATOCO) CATOCO, MAX(DT6.DT6_QTDVOL) VOLSDT6, "
cQuery += " MAX(DT6.DT6_PESO) PESODT6, MAX(DUA.R_E_C_N_O_) RECNO , MAX(DUA.DUA_CODMOT) CODMOT   "
cQuery += "   FROM " + RetSqlName("DT2") + " DT2 "
cQuery += "   JOIN " + RetSqlName("DUA") + " DUA "
cQuery += "     ON  DUA.DUA_FILIAL = '" + xFilial("DUA") + "' "
cQuery += "     AND DUA.DUA_CODOCO = DT2.DT2_CODOCO "
cQuery += "     AND DUA.DUA_SERTMS = DT2.DT2_SERTMS "
cQuery += "     AND DUA.D_E_L_E_T_ <> '*' "
cQuery += "   JOIN " + RetSqlName("DUD") + " DUD "
cQuery += "     ON  DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
cQuery += "     AND ( ( DUD.DUD_FILDOC = DUA.DUA_FILDOC "
cQuery += "     AND DUD.DUD_DOC    = DUA.DUA_DOC "
cQuery += "     AND DUD.DUD_SERIE  = DUA.DUA_SERIE ) "
cQuery += "     OR ( DT2.DT2_CATOCO = '" + StrZero(2,Len(DT2->DT2_CATOCO)) + "' "
cQuery += "     AND DUA.DUA_FILDOC = ' ' "
cQuery += "     AND DUA.DUA_DOC    = ' ' "
cQuery += "     AND DUA.DUA_SERIE  = ' ' "
cQuery += "     AND DUD.DUD_FILORI = DUA.DUA_FILORI "
cQuery += "     AND DUD.DUD_VIAGEM = DUA.DUA_VIAGEM ) ) "
cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DT6") + " DT6 "
cQuery += "      ON  DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "      AND DT6.DT6_FILDOC = DUD.DUD_FILDOC
cQuery += "      AND DT6.DT6_DOC    = DUD.DUD_DOC
cQuery += "      AND DT6.DT6_SERIE = DUD.DUD_SERIE
cQuery += "      AND DT6.D_E_L_E_T_ = ' '
cQuery += "   WHERE DUA.DUA_DATOCO BETWEEN '" + DTOS(mv_par03)+ "' AND '" + DTOS(mv_par04) + "'"
cQuery += "     AND DUA.DUA_FILORI BETWEEN '" + mv_par09+ "' AND '" + mv_par11 + "'"
cQuery += "     AND DUA.DUA_VIAGEM BETWEEN '" + mv_par10+ "' AND '" + mv_par12 + "'"
cQuery += "     AND DT2.DT2_FILIAL = '" + xFilial("DT2") + "' "
cQuery += "     AND DT2.DT2_CODOCO BETWEEN '" + mv_par01+ "' AND '" + mv_par02 + "'"
cQuery += "     AND DT2.DT2_SERTMS BETWEEN '" + mv_par05+ "' AND '" + mv_par06 + "'"
cQuery += "     AND DT2.DT2_TIPOCO BETWEEN '" + mv_par07+ "' AND '" + mv_par08 + "'"
cQuery += "     AND DT2.D_E_L_E_T_ <> '*' "
cQuery += "     GROUP BY DUA.DUA_SERTMS, DUA.DUA_CODOCO , DUA.DUA_DATOCO , DUA.DUA_HOROCO , DUA.DUA_FILORI , DUA.DUA_VIAGEM , DUD.DUD_FILDOC , DUD.DUD_DOC , DUD.DUD_SERIE , DUA.DUA_QTDOCO , DUA.DUA_PESOCO , DT2.DT2_DESCRI, DT2.DT2_TIPOCO
cQuery += "     ORDER BY DUA.DUA_SERTMS, DUA.DUA_CODOCO , DUA.DUA_DATOCO , DUA.DUA_HOROCO , DUA.DUA_FILORI , DUA.DUA_VIAGEM , DUD.DUD_FILDOC , DUD.DUD_DOC , DUD.DUD_SERIE

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

TcSetField(cAliasTRB,"DATOCO","D",8,0)

RestArea( aAreaDT5 )
RestArea( aAreaDUA )
RestArea( aAreaDUD )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR390Imp³ Autor ³Eduardo de Souza       ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da relacao de ocorrencias  					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR390Imp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR390                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR390Imp(lEnd,wnrel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)

Local cCodOco     := ""
Local nTot        := 0     //Contador de registros
Local nTotG       := 0
Local nTotVols    := 0
Local nTotPeso    := 0
Local nTotVolsG   := 0
Local nTotPesoG   := 0
Local nSubTot     := 0
Local nSubTotVols := 0
Local nSubTotPeso := 0
Local nTamVol     := TamSx3("DUA_QTDOCO")[1]
Local nTamPes     := TamSx3("DUA_PESOCO")[1]+TamSx3("DUA_PESOCO")[2]
Local cbCont	   := 00
Local Cbtxt	      := Space( 10 )
Local Cabec1	   := ""
Local Cabec2	   := ""
Local cNome       := ""
Local lNoPrint    := .F.
Local lPrintTot   := .T.
Local lAtuTot     := .T.
Local nCnt

Private cSerTms   := ""
Private nTipo	   := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))

li		:= 80
m_pag	:= 01

DbSelectArea(cAliasTRB)
DbGoTop()
SetRegua(RecCount())
If (cAliasTRB)->(!Eof())
	While (cAliasTRB)->(!Eof())	
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
			Exit
		EndIf			
		lPrintTot := .F.
		cSerTms   := (cAliasTRB)->SERTMS
		cCodOco   := (cAliasTRB)->CODOCO
		While (cAliasTRB)->(!Eof() .And. SERTMS == cSerTms .And. CODOCO == cCodOco)						
			//-- Filtro Padrao

			If !Empty(aReturn[7])
				DUA->(MsGoTo(((cAliasTRB)->RECNO)))
			 	If DUA->( ! &(aReturn[7]) )
					(cAliasTRB)->(DbSkip())
					Loop
				EndIf
			EndIf
			lPrintTot := .T.
			lAtuTot   := .T.
			IncRegua()
			If lEnd
				li++
				@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
				Exit
			EndIf			
			If li > 55
				Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				//          1         2         3         4         5         6         7         8         9        10        11        12        13
				//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				//DATA       HORA  VIAGEM    DOCTO     SERIE REMETENTE/SOLICITANTE                                    VOLS                 PESO
				//99/99/9999 99:99 XX XXXXXX XX XXXXXX XXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX               99,999         999,999.9999
				@ li,000 PSAY STR0007 //"DATA       HORA  VIAGEM    DOCTO     SERIE REMETENTE/SOLICITANTE                                    VOLS                     PESO"
				li++
				@ li,000 PSAY __PrtThinLine()
				li+=2
				@ li,000 PSAY STR0011 + TMSValField('cSerTms',.F.) // "Serv Transporte: "
				li+=2
				@ li,000 PSAY STR0008 + cCodOco + " " + AllTrim((cAliasTRB)->DESCRI) + " ( " + TMSValField(cAliasTRB+'->TIPOCO',.F.) + " )" // "Ocorrencia:"
				li+=2
			Endif		
			@ li,000 PSAY (cAliasTRB)->DATOCO
			@ li,011 PSAY (cAliasTRB)->HOROCO Picture PesqPict("DUA","DUA_HOROCO")
			@ li,017 PSAY (cAliasTRB)->FILORI
			@ li,020 PSAY (cAliasTRB)->VIAGEM
			@ li,027 PSAY (cAliasTRB)->FILDOC
			@ li,030 PSAY (cAliasTRB)->DOC
			@ li,040 PSAY (cAliasTRB)->SERIE

			//-- Imprime Remetente / Solicitante
			If (cAliasTRB)->SERTMS == StrZero(1,Len(DT2->DT2_SERTMS)) //-- Coleta
				If DT5->(MsSeek(xFilial("DT5")+(cAliasTRB)->FILDOC+(cAliasTRB)->DOC+(cAliasTRB)->SERIE))
					cNome := Posicione("DUE",1,xFilial("DUE")+DT5->DT5_DDD+DT5->DT5_TEL,"DUE_NOME")
				EndIf
			Else
				If DT6->(MsSeek(xFilial("DT6")+(cAliasTRB)->FILDOC+(cAliasTRB)->DOC+(cAliasTRB)->SERIE))
					cNome := Posicione("SA1",1,xFilial("SA1")+DT6->DT6_CLIREM+DT6->DT6_LOJREM,"A1_NOME")
				EndIf
			EndIf	

			@ li,047 PSAY cNome

			//-- Caso a quantidade/peso seja zero, imprime do documento.
			If (cAliasTRB)->CATOCO == StrZero(2,Len(DT2->DT2_CATOCO)) //-- Por Viagem
				@ li,098 PSAY Right(Transform((cAliasTRB)->VOLSDT6,PesqPict("DUA","DUA_QTDOCO")),nTamVol)
				@ li,117 PSAY Right(Transform((cAliasTRB)->PESODT6,PesqPict("DUA","DUA_PESOCO")),nTamPes)
				nTotVols    += (cAliasTRB)->VOLSDT6
				nTotPeso    += (cAliasTRB)->PESODT6
				nTotVolsG   += (cAliasTRB)->VOLSDT6
				nTotPesoG   += (cAliasTRB)->PESODT6
				nSubTotVols += (cAliasTRB)->VOLSDT6
				nSubTotPeso += (cAliasTRB)->PESODT6
				lAtuTot := .F.
			Else
				@ li,098 PSAY Right(Transform((cAliasTRB)->VOLS,PesqPict("DUA","DUA_QTDOCO")),nTamVol)
				@ li,117 PSAY Right(Transform((cAliasTRB)->PESO,PesqPict("DUA","DUA_PESOCO")),nTamPes)
			EndIf
			li++			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime Texto do motivo da ocorrencia								³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par13 == 1 //-- Sim
				nTotLinha := MlCount(MSMM((cAliasTRB)->CODMOT))
				For nCnt := 1 To nTotLinha
					If nCnt == 1
						@Li,020 PSay STR0013 // "Motivo"
					EndIf
					@ Li,027 PSay MemoLine(MSMM((cAliasTRB)->CODMOT),,nCnt)
					li++
				Next nCnt
				li++
			EndIf

			//-- Armazena Totalizadores
			nTot++
			nTotG++
			nSubTot++

			//-- Verifica se ha necessidade de atualizar os totalizadores
			If lAtuTot
				nTotVols    += (cAliasTRB)->VOLS
				nTotPeso    += (cAliasTRB)->PESO
				nTotVolsG   += (cAliasTRB)->VOLS
				nTotPesoG   += (cAliasTRB)->PESO
				nSubTotVols += (cAliasTRB)->VOLS
				nSubTotPeso += (cAliasTRB)->PESO
			EndIf

			(cAliasTRB)->(DbSkip())
		EndDo		

		If lPrintTot
			If !Empty((cAliasTRB)->SERTMS)
				If !Empty(aReturn[7])
					DUA->(MsGoTo(((cAliasTRB)->RECNO)))
				 	If DUA->( ! &(aReturn[7]) )
						lNoPrint := .T.
					EndIf
				EndIf
			EndIf

			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,052 PSAY STR0009 //"Total: "
			@ li,070 PSAY nTot Picture "999"
			@ li,098 PSAY Right(Transform(nTotVols,PesqPict("DUA","DUA_QTDOCO")),nTamVol)
			@ li,113 PSAY Right(Transform(nTotPeso,"@E 999,999,999.9999"),16)
			li++
			@ li,000 PSAY __PrtThinLine()
			li++		
				
			//-- Lista o novo servico de transporte
			If (cAliasTRB)->SERTMS <> cSerTms
				@ li,052 PSAY STR0012 //"SubTotal: "
				@ li,070 PSAY nSubTot  Picture "999"
				@ li,098 PSAY Right(Transform(nSubTotVols,PesqPict("DUA","DUA_QTDOCO")),nTamVol)
				@ li,113 PSAY Right(Transform(nSubTotPeso,"@E 999,999,999.9999"),16)
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				nSubTot     := 0
				nSubTotVols := 0
				nSubTotPeso := 0
				If !lNoPrint .And. !Empty((cAliasTRB)->SERTMS)
					li++
					@ li,000 PSAY STR0011 + TMSValField(cAliasTRB+'->SERTMS',.F.) // "Serv Transporte: "
					li+=2
				EndIf
	        EndIf
			//-- Lista o novo codigo da ocorrencia
			If !lNoPrint .And. !Empty((cAliasTRB)->CODOCO)
				If li > 53
					Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
					//          1         2         3         4         5         6         7         8         9        10        11        12        13
					//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
					//DATA       HORA  VIAGEM    DOCTO     SERIE REMETENTE/SOLICITANTE                                    VOLS                 PESO
					//99/99/9999 99:99 XX XXXXXX XX XXXXXX XXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX               99,999         999,999.9999
					@ li,000 PSAY STR0007 //"DATA       HORA  VIAGEM    DOCTO     SERIE REMETENTE/SOLICITANTE                                    VOLS                     PESO"
					li++
					@ li,000 PSAY __PrtThinLine()
					li+=2
					@ li,000 PSAY STR0011 + TMSValField(cAliasTRB+'->SERTMS',.F.) // "Serv Transporte: "
					li+=2
					@ li,000 PSAY STR0008 + cCodOco + " " + AllTrim((cAliasTRB)->DESCRI) + " ( " + TMSValField(cAliasTRB+'->TIPOCO',.F.) + " )" // "Ocorrencia:"
					li+=2
				Else
					@ li,000 PSAY STR0008 + (cAliasTRB)->CODOCO + " " + AllTrim((cAliasTRB)->DESCRI) + " ( " + TMSValField(cAliasTRB+'->TIPOCO',.F.) + " )" // "Ocorrencia:"
					li+=2
				Endif		
			EndIf		
			nTot     := 0
			nTotVols := 0
			nTotPeso := 0		
		EndIf
	EndDo
	li++
	@ li,052 PSAY STR0010 //"Total Geral: "
	@ li,069 PSAY nTotG     Picture "9999"
	@ li,098 PSAY Right(Transform(nTotVolsG,PesqPict("DUA","DUA_QTDOCO")),nTamVol)
	@ li,113 PSAY Right(Transform(nTotPesoG,"@E 999,999,999.9999"),16)
	li++
	@ li,000 PSAY __PrtThinLine()	
	If Li != 80
		roda(CbCont,cbtxt,Tamanho)
	EndIf
EndIf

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
//³ Apaga arquivos tempor rios                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select(cAliasTRB) > 0
	(cAliasTRB)->(DbCloseArea())
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR410SX1³ Autor ³Eduardo de Souza       ³ Data ³ 08/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas (SX1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR410SX1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR410                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR410SX1()

PutSx1( "TMR390", "09","Fil. Origem De ?"	,"¿De Suc de Orig ?"		,"Frm origin brnch ?","mv_ch9","C" ,2,0,0,"G","","DL5","","","mv_par09")
PutSx1( "TMR390", "10","Viagem De ?"		,"¿De Viaje ?"				,"From trip ?"			,"mv_chA","C" ,6,0,0,"G","",""   ,"","","mv_par10")
PutSx1( "TMR390", "11","Fil. Origem Até ?","¿A Suc de Origen ?"	,"To origin branch ?","mv_chB","C" ,2,0,0,"G","","DL5","","","mv_par11")
PutSx1( "TMR390", "12","Viagem Até ?"		,"¿A Viaje ?"				,"To trip ?"			,"mv_chC","C" ,6,0,0,"G","",""   ,"","","mv_par12")
PutSx1( "TMR390", "13","Imprime Motivo ?"	,"¿Imprime Motivo ?"		,"Print reason ?"		,"mv_chD","N" ,1,0,1,"C","",""   ,"","","mv_par13","Sim","Si","Yes","","Não","No","No")

Return Nil
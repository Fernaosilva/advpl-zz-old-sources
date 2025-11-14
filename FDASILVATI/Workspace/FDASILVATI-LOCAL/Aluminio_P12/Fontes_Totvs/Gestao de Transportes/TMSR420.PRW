#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMSR420.CH"

Static aConhecSum := {}

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR420  ³ Autor ³ Eduardo de Souza      ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Averbacao de Seguro.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR420()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR420R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry  := GetNextAlias()
Local cAliasQry2 := GetNextAlias()
Local aOrdem    := {}
Local oBreak

aConhecSum := {}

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
oReport:= TReport():New("TMSR420",STR0025,"TMR420", {|oReport| ReportPrint(oReport,cAliasQry,cAliasQry2)},STR0026) // "Impressao da Averbação de Seguro" ### "Emite a relacao de Averbação de Seguro conforme os parâmetros informados."
oReport:SetTotalInLine(.F.)
oReport:SetLandScape(.T.)
ValidPerg(oReport:uParam)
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
Aadd( aOrdem, STR0027 ) // "Ramo + Origem + Destino"

oRamo:= TRSection():New(oReport,STR0050,{"DU7","DU3"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oRamo:SetTotalInLine(.F.)
oRamo:SetPageBreak(.T.)
TRCell():New(oRamo,"DU7_COMSEG","DU7",STR0050,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oRamo,"DU3_DESCRI","DU3",STR0045,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oDocto:= TRSection():New(oRamo,STR0028,{"DT6","DU7","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDocto:SetTotalInLine(.F.)
oDocto:SetTotalText(STR0049) // "Total do Ramo"
TRCell():New(oDocto,"DT6_DATEMI","DT6",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DU7_FILDOC","DT6",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DU7_DOC"   ,"DT6",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DU7_SERIE" ,"DT6",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_TIPFRE","DT6",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_CLIDEV","DT6",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_LOJDEV","DT6",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"A1_NREDUZ" ,"SA1",STR0036,/*Picture*/,30         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_VALMER","DT6",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
TRCell():New(oDocto,"DT6_SERVIC","DT6",STR0038,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_DESSVT","DT6",STR0039,/*Picture*/,20         ,/*lPixel*/, {|| Tabela("L4",(cAliasQry)->DT6_SERVIC,.F.) },,,,,,.F.)
TRCell():New(oDocto,"DT6_REGORI","DT6",STR0041,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DT6_REGDES","DT6",STR0043,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DU7_COMSEG","DU7",STR0044,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DU3_DESCRI","DU3",STR0045,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oDocto,"DVD_PERAJU","DVD",STR0046,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| IIf(!Empty((cAliasQry)->DU7_INTERV),(cAliasQry)->DU7_VALOR/(cAliasQry)->DU7_INTERV,(cAliasQry)->DU7_VALOR) },,,,,,.T.)
TRCell():New(oDocto,"DU7_PREMIO","DU7",STR0047,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)

oBreak := TRBreak():New(oDocto,{ || TMR420Qbr((cAliasQry)->DT6_REGORI,(cAliasQry)->DT6_REGDES,(cAliasQry)->DU7_COMSEG) },STR0048,.F.) // "Total da Região"

TRFunction():New(oDocto:Cell("DT6_VALMER"),/*cId*/,"SUM",oBreak    ,/*cTitle*/,/*cPicture*/,{ || If( VldSumMerc("N",(cAliasQry)->DU7_COMSEG,(cAliasQry)->DU7_FILDOC,(cAliasQry)->DU7_DOC,(cAliasQry)->DU7_SERIE), (cAliasQry)->DT6_VALMER, 0 ) },   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocto:Cell("DU7_PREMIO"),/*cId*/,"SUM",oBreak    ,/*cTitle*/,/*cPicture*/,/*uFormula*/,   /*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oDocto:Cell("DT6_VALMER"),/*cId*/,"SUM",          ,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,   /*lEndReport*/,.F./*lEndPage*/,oRamo)
TRFunction():New(oDocto:Cell("DU7_PREMIO"),/*cId*/,"SUM",          ,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,   /*lEndReport*/,.F./*lEndPage*/,oRamo)

oDocto1:= TRSection():New(oReport,STR0028,{"DT6","DU7","SA1"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oDocto1:SetPageBreak(.T.)
oDocto1:SetTotalInLine(.F.)
oDocto1:SetTotalText(STR0051) // "Total por parte do Cliente"
TRCell():New(oDocto1,"DT6_DATEMI","DT6",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DU7_FILDOC","DT6",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DU7_DOC"   ,"DT6",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DU7_SERIE" ,"DT6",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_TIPFRE","DT6",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_CLIDEV","DT6",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_LOJDEV","DT6",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"A1_NREDUZ" ,"SA1",STR0036,/*Picture*/,30         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_VALMER","DT6",STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_SERVIC","DT6",STR0038,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_DESSVT","DT6",STR0039,/*Picture*/,20         ,/*lPixel*/, {|| Tabela("L4",(cAliasQry2)->DT6_SERVIC,.F.) } )
TRCell():New(oDocto1,"DT6_REGORI","DT6",STR0041,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DT6_REGDES","DT6",STR0043,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DU7_COMSEG","DU7",STR0044,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DU3_DESCRI","DU3",STR0045,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDocto1,"DVD_PERAJU","DVD",STR0046,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| IIf(!Empty((cAliasQry2)->DU7_INTERV),(cAliasQry2)->DU7_VALOR/(cAliasQry2)->DU7_INTERV,(cAliasQry2)->DU7_VALOR) } )
TRCell():New(oDocto1,"DU7_PREMIO","DU7",STR0047,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oDocto1:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak1*/,/*cTitle*/,/*cPicture*/,{ || If( VldSumMerc("S",(cAliasQry2)->DU7_COMSEG,(cAliasQry2)->DU7_FILDOC,(cAliasQry2)->DU7_DOC,(cAliasQry2)->DU7_SERIE), (cAliasQry2)->DT6_VALMER, 0 ) },/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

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
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local nCnt := 0

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
If mv_par07 == 2
oReport:Section(1):BeginQuery()
BeginSql Alias cAliasQry 
	SELECT DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	       DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	       DT6_CDRORI, DT6_CDRDES, DU7_PREMIO, DU7_FILIAL, A1_NREDUZ, DU3_DESCRI, DUYA.DUY_DESCRI DT6_REGORI,
			 DUYB.DUY_DESCRI DT6_REGDES
	   FROM %table:DT6% DT6
	   JOIN %table:DU7% DU7
	      ON  DU7_FILIAL = %xFilial:DU7%
	      AND DU7_FILDOC = DT6_FILDOC
	      AND DU7_DOC    = DT6_DOC
	      AND DU7_SERIE  = DT6_SERIE
	      AND DU7_COMSEG >= %Exp:mv_par05%
	      AND DU7_COMSEG <= %Exp:mv_par06%
	      AND DU7_CLIAVB = ' '
	      AND DU7_LOJAVB = ' '
	      AND DU7.%NotDel%
	   JOIN %table:DUY% DUYA
	     ON DUYA.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	   JOIN %table:DUY% DUYB
	     ON DUYB.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	   JOIN %table:DU3% DU3
	     ON DU3_FILIAL  = %xFilial:DU3%
	     AND DU3_COMSEG = DU7_COMSEG
	     AND DU3.%NotDel%
	   JOIN %table:SA1% SA1
	     ON A1_FILIAL = %xFilial:SA1%
	     AND A1_COD  = DT6_CLIDEV
	     AND A1_LOJA = DT6_LOJDEV
	     AND SA1.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	      AND DT6_FILDOC >= %Exp:mv_par01%
	      AND DT6_FILDOC <= %Exp:mv_par02%
	      AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	      AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	      AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	      AND DT6.%NotDel%
	ORDER BY DU7_FILIAL, DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG, DT6_CDRORI, DT6_CDRDES, DU7_FILDOC, DU7_DOC, DU7_SERIE
EndSql
oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
Else
oReport:Section(1):BeginQuery()
BeginSql Alias cAliasQry 	
	SELECT DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	       DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	       DT6_CDRORI, DT6_CDRDES, Sum(DU7_PREMIO) as DU7_PREMIO, DU7_FILIAL, A1_NREDUZ, DU3_DESCRI, DUYA.DUY_DESCRI DT6_REGORI,
			 DUYB.DUY_DESCRI DT6_REGDES
	   FROM %table:DT6% DT6
	   JOIN %table:DU7% DU7
	      ON  DU7_FILIAL = %xFilial:DU7%
	      AND DU7_FILDOC = DT6_FILDOC
	      AND DU7_DOC    = DT6_DOC
	      AND DU7_SERIE  = DT6_SERIE
	      AND DU7_COMSEG >= %Exp:mv_par05%
	      AND DU7_COMSEG <= %Exp:mv_par06%
	      AND DU7_CLIAVB = ' '
	      AND DU7_LOJAVB = ' '
	      AND DU7.%NotDel%
	   JOIN %table:DUY% DUYA
	     ON DUYA.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	   JOIN %table:DUY% DUYB
	     ON DUYB.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	   JOIN %table:DU3% DU3
	     ON DU3_FILIAL  = %xFilial:DU3%
	     AND DU3_COMSEG = DU7_COMSEG
	     AND DU3.%NotDel%
	   JOIN %table:SA1% SA1
	     ON A1_FILIAL = %xFilial:SA1%
	     AND A1_COD  = DT6_CLIDEV
	     AND A1_LOJA = DT6_LOJDEV
	     AND SA1.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	      AND DT6_FILDOC >= %Exp:mv_par01%
	      AND DT6_FILDOC <= %Exp:mv_par02%
	      AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	      AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	      AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	      AND DT6.%NotDel%	
	GROUP BY DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	         DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	         DT6_CDRORI, DT6_CDRDES, DU7_FILIAL, A1_NREDUZ, DU3_DESCRI, DUYA.DUY_DESCRI,
			  DUYB.DUY_DESCRI
   ORDER BY DU7_FILIAL, DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG, DT6_CDRORI, DT6_CDRDES, DU7_FILDOC, DU7_DOC, DU7_SERIE
   EndSql
   oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)
EndIF   			  
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


If mv_par07 == 2
oReport:Section(2):BeginQuery()	
BeginSql Alias cAliasQry2 
	SELECT DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	       DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	       DT6_CDRORI, DT6_CDRDES, DU7_PREMIO, DU7_FILIAL, A1_NREDUZ , DU3_DESCRI, DUYA.DUY_DESCRI DT6_REGORI,
			 DUYB.DUY_DESCRI DT6_REGDES
	   FROM %table:DT6% DT6
	   JOIN %table:DU7% DU7
	      ON  DU7_FILIAL = %xFilial:DU7%
	      AND DU7_FILDOC = DT6_FILDOC
	      AND DU7_DOC    = DT6_DOC
	      AND DU7_SERIE  = DT6_SERIE
	      AND DU7_COMSEG >= %Exp:mv_par05%
	      AND DU7_COMSEG <= %Exp:mv_par06%
	      AND DU7_CLIAVB <> ' '
	      AND DU7_LOJAVB <> ' '
	      AND DU7.%NotDel%
	   JOIN %table:DUY% DUYA
	     ON DUYA.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	   JOIN %table:DUY% DUYB
	     ON DUYB.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	   JOIN %table:DU3% DU3
	     ON DU3_FILIAL  = %xFilial:DU3%
	     AND DU3_COMSEG = DU7_COMSEG
	     AND DU3.%NotDel%
	   JOIN %table:SA1% SA1
	     ON A1_FILIAL = %xFilial:SA1%
	     AND A1_COD  = DT6_CLIDEV
	     AND A1_LOJA = DT6_LOJDEV
	     AND SA1.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	      AND DT6_FILDOC >= %Exp:mv_par01%
	      AND DT6_FILDOC <= %Exp:mv_par02%
	      AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	      AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	      AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	      AND DT6.%NotDel%
	ORDER BY DU7_FILIAL, DU7_COMSEG, DT6_CDRORI, DT6_CDRDES, DU7_FILDOC, DU7_DOC, DU7_SERIE
	EndSql 
oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)
Else
oReport:Section(2):BeginQuery()	
BeginSql Alias cAliasQry2	
	SELECT DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	       DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	       DT6_CDRORI, DT6_CDRDES, Sum(DU7_PREMIO) as DU7_PREMIO, DU7_FILIAL, A1_NREDUZ , DU3_DESCRI, DUYA.DUY_DESCRI DT6_REGORI,
			 DUYB.DUY_DESCRI DT6_REGDES
	   FROM %table:DT6% DT6
	   JOIN %table:DU7% DU7
	      ON  DU7_FILIAL = %xFilial:DU7%
	      AND DU7_FILDOC = DT6_FILDOC
	      AND DU7_DOC    = DT6_DOC
	      AND DU7_SERIE  = DT6_SERIE
	      AND DU7_COMSEG >= %Exp:mv_par05%
	      AND DU7_COMSEG <= %Exp:mv_par06%
	      AND DU7_CLIAVB <> ' '
	      AND DU7_LOJAVB <> ' '
	      AND DU7.%NotDel%
	   JOIN %table:DUY% DUYA
	     ON DUYA.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYA.DUY_GRPVEN = DT6_CDRORI
	     AND DUYA.%NotDel%
	   JOIN %table:DUY% DUYB
	     ON DUYB.DUY_FILIAL  = %xFilial:DUY%
	     AND DUYB.DUY_GRPVEN = DT6_CDRDES
	     AND DUYB.%NotDel%
	   JOIN %table:DU3% DU3
	     ON DU3_FILIAL  = %xFilial:DU3%
	     AND DU3_COMSEG = DU7_COMSEG
	     AND DU3.%NotDel%
	   JOIN %table:SA1% SA1
	     ON A1_FILIAL = %xFilial:SA1%
	     AND A1_COD  = DT6_CLIDEV
	     AND A1_LOJA = DT6_LOJDEV
	     AND SA1.%NotDel%
	   WHERE DT6_FILIAL = %xFilial:DT6%
	      AND DT6_FILDOC >= %Exp:mv_par01%
	      AND DT6_FILDOC <= %Exp:mv_par02%
	      AND DT6_DATEMI >= %Exp:Dtos(mv_par03)%
	      AND DT6_DATEMI <= %Exp:Dtos(mv_par04)%
	      AND DT6_DOCTMS <> %Exp:StrZero(1,Len(DT6->DT6_DOCTMS))%
	      AND DT6.%NotDel%	
	GROUP BY DU7_FILDOC, DU7_DOC   , DU7_SERIE , DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG , DU7_VALOR, 
	         DU7_INTERV, DT6_DATEMI, DT6_TIPFRE, DT6_CLIDEV, DT6_LOJDEV, DT6_VALMER , DT6_SERVIC,
	         DT6_CDRORI, DT6_CDRDES, DU7_FILIAL, A1_NREDUZ , DU3_DESCRI, DUYA.DUY_DESCRI,
			  DUYB.DUY_DESCRI
    ORDER BY DU7_FILIAL, DU7_COMSEG, DT6_CDRORI, DT6_CDRDES, DU7_FILDOC, DU7_DOC, DU7_SERIE
    EndSql 
    oReport:Section(2):EndQuery(/*Array com os parametros do tipo Range*/)
EndIF    			 


//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DT6->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DU7_COMSEG == cParam },{ || (cAliasQry)->DU7_COMSEG })

oReport:Section(1):Print()
oReport:PrintTotal()

//-- Nao imprime o totalizador geral da secao 2
For nCnt := 1 To Len(oReport:aFunction)
	oReport:aFunction[nCnt]:lEndReport := .F.
Next nCnt

oReport:Section(2):Print()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR420Qbr ³ Autor ³Eduardo de Souza       ³ Data ³ 24/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controla a quebra do totalizador                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Regiao Origem                                        ³±±
±±³          ³ExpC2: Regiao Destino                                       ³±±
±±³          ³ExpC3: Ramo                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR420                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR420Qbr(cRegOri,cRegDes,cRamo)
Default cRegOri := ''
Default cRegDes := ''
Default cRamo   := ''

Return(cRegOri + cRegDes + cRamo)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR420R3³ Autor ³ Robson Alves          ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio Averbacao de Seguro.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR420R3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS( Translocal )                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR420R3()
//-- SetPrint.
Local wnrel    := "TMSR420"
Local cDesc1   := STR0001 //"Impressao da Averbação de Seguro"
Local cDesc2   := STR0002 //"Emite a relacao de Averbação de Seguro"
Local cDesc3   := STR0003 //"conforme os parâmetros informados."
Local Tamanho  := "G"
Local Titulo   := STR0004 //"Averbação de Seguro"
Local lEnd     := .F.				//'Controle de cancelamento do relatorio'
Local nomeprog := "TMSR420"
Local cPerg    := "TMR420"
Local cString  := "DT6"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ----------- Elementos contidos por dimensao ------------              ³
// 1- Reservado para Formulario                                           ³
// 2- Reservado para N§ de Vias                                           ³
// 3- Destinatario                                                        ³
// 4- Formato => 1-Comprimido 2-Normal                                    ³
// 5- Midia   => 1-Disco 2-Impressora                                     ³
// 6- Porta ou Arquivo 1-LPT1... 4-COM1...                                ³
// 7- Expressao do Filtro                                                 ³
// 8- Ordem a ser selecionada                                             ³
// 9..[10]..[n] Campos a Processar (se houver)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0005, 1, STR0006, 1, 2, 1, '', 1 } //"Zebrado"###"Administracao"
Private nLastKey := 0

//-- Cria os parametros do relatorio.
ValidPerg( cPerg )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Periodo De                                   ³
//³ mv_par02	 // Periodo Ate                                  ³
//³ mv_par03	 // Ocorrencia De                                ³
//³ mv_par04	 // Ocorrencia Ate                               ³
//³ mv_par05	 // DDD De                                       ³
//³ mv_par06	 // DDD Ate                                      ³
//³ mv_par07	 // Telefone De                                  ³
//³ mv_par08	 // Telefone Ate                                 ³
//³ mv_par09	 // Tipo de Coleta (Digitada/Automatica/Ambas)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//-- Envia para a SetPrinter.
wnrel := SetPrint(cString, wnrel, cPerg, @titulo, cDesc1, cDesc2, cDesc3, .F.,, .F., Tamanho )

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

//-- Chamada da rotina de processamento.
Processa( {|lEnd| Tmsr420Prc( @lEnd, wnRel, cString, nomeprog, Titulo, Tamanho ) }, STR0007 ) //"Aguarde. Gerando arquivo de trabalho..."

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Tmsr420  ³ Autor ³ Robson Alves          ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Processamento.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tmsr420Prc( ExpL1 )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpL1 = Flag para cancelar o processo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS( Translocal )                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Tmsr420Prc( lEnd, wnRel, cString, nomeprog, Titulo, Tamanho )
//-- IndRegua
Local cIndDU7   := ""
Local nIndDU7   := 0
Local cCondicao := ""
//-- Controles Gerais.
Local cAlias    := GetNextAlias()
//-- Arquivo de Trabalho.
Local cArqTRB   := ""
Local aCampos   := {	{ "CDRORI" , "C", TamSX3("DT6_CDRORI")[1], 0 },;
							{ "CDRDES" , "C", TamSX3("DT6_CDRDES")[1], 0 },;
							{ "DATEMI" , "D", TamSX3("DT6_DATEMI")[1], 0 },;
							{ "FILDOC" , "C", TamSX3("DT6_FILDOC")[1], 0 },;
							{ "DOC"    , "C", TamSX3("DT6_DOC")[1]   , 0 },;
							{ "SERIE"  , "C", TamSX3("DT6_SERIE")[1] , 0 },;
							{ "TIPFRE" , "C", TamSX3("DT6_TIPFRE")[1], 0 },;
							{ "CLIDEV" , "C", TamSX3("DT6_CLIDEV")[1], 0 },;
							{ "LOJDEV" , "C", TamSX3("DT6_LOJDEV")[1], 0 },;
							{ "VALMER" , "N", TamSX3("DT6_VALMER")[1], TamSX3("DT6_VALMER")[2] },;
							{ "SERVIC" , "C", TamSX3("DT6_SERVIC")[1], 0 },;
							{ "COMSEG" , "C", TamSX3("DU7_COMSEG")[1], 0 },;
							{ "PREMIO" , "N", TamSX3("DU7_PREMIO")[1]   , TamSX3("DU7_PREMIO")[2] },;
							{ "CLIAVB" , "C", TamSX3("DU7_CLIAVB")[1], 0 },;
							{ "LOJAVB" , "C", TamSX3("DU7_LOJAVB")[1], 0 },;
							{ "TARIFA" , "N", TamSX3("DVD_PERAJU")[1]   , TamSX3("DVD_PERAJU")[2] } }

//-- Chamada da rotina de impressao do relat¢rio.
RptStatus( {|lEnd| Tmsr420Imp( @lEnd, wnRel, cString, nomeprog, Titulo, Tamanho, cAlias) }, Titulo )

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Tmsr420  ³ Autor ³ Robson Alves          ³ Data ³ 31/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Processamento.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tmsr420Imp( ExpL1 )                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpL1 = Flag para cancelar o processo.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS( Translocal )                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Tmsr420Imp( lEnd, wnrel, cString, nomeprog, Titulo, Tamanho, cAlias )
//-- Controles Gerais.
Local aTotReg    := { 0, 0 }
Local aTotGeral  := { 0, 0, 0, 0 }
Local nTotAverCl := 0
Local aAverCli   := {}
Local nA         := 0
Local cCdrOri    := ""
Local cCdrDes    := ""
Local lFirst     := .T.
Local cComSeg    := ""
Local lImpReg    := .T.
Local cQuery     := ""
Local lImpTot    := .F.
Local lTotaliReg := .F.
//-- Inicializa os codigos de caracter Comprimido/Normal da impressora.
Private nTipo	  := IIF(aReturn[4]==1,GetMV('MV_COMP'),GetMV('MV_NORM'))
//-- Contadores de linha e pagina.
Private li		  := 80
Private m_pag	  := 01
Private nOrdem	  := aReturn[8]
Private cbCont	  := 00
Private Cbtxt	  := Space( 10 )
Private Cabec1	  := ""
Private Cabec2	  := ""
Private Cabec3	  := ""

aConhecSum := {}
//                    1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//          012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
Cabec1 := STR0009 //"  EMISSAO  NUMERO SERIE FRT DEVEDOR                        VLR.MERCADORIA SERVICO PRESTADO    REGIAO ORIGEM                  REGIAO DESTINO                 RAMO SEG.                   TARIFA            PREMIO"
//           99/99/99 999999 999   999 999999-X--------20--------X 99,999,999,999.99 999-X------15-----X X--------------30------------X X--------------30------------X 999-X------15-----X 99999.99999999 99,999,999,999.99

if mv_par07 == 2
cQuery := "SELECT DU7_FILDOC FILDOC, DU7_DOC DOC, DU7_SERIE SERIE, DU7_CLIAVB CLIAVB, DU7_LOJAVB LOJAVB, DU7_COMSEG COMSEG, DU7_VALOR VALOR, DU7_INTERV INTERV, DT6_DATEMI DATEMI, DT6_TIPFRE TIPFRE,"
cQuery += " DT6_CLIDEV CLIDEV, DT6_LOJDEV LOJDEV,"
cQuery += " DT6_VALMER VALMER, DT6_SERVIC SERVIC,"
cQuery += " DT6_CDRORI CDRORI, DT6_CDRDES CDRDES,"
cQuery += " DU7_PREMIO PREMIO"
cQuery += " FROM " + RetSqlName("DT6") + " DT6, " + RetSqlName("DU7") + " DU7"
cQuery += " WHERE DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
cQuery += " AND DT6.DT6_FILDOC >= '" + mv_par01 + "'"
cQuery += " AND DT6.DT6_FILDOC <= '" + mv_par02 + "'"
cQuery += " AND DT6.DT6_DATEMI >= '" + Dtos( mv_par03 ) + "'"
cQuery += " AND DT6.DT6_DATEMI <= '" + Dtos( mv_par04 ) + "'"
cQuery += " AND DT6.DT6_DOCTMS <> '1'"
cQuery += " AND DT6.D_E_L_E_T_ = ' '"
cQuery += " AND DU7.DU7_FILIAL = '" + xFilial("DU7") + "'"
cQuery += " AND DU7.DU7_FILDOC = DT6.DT6_FILDOC"
cQuery += " AND DU7.DU7_DOC    = DT6.DT6_DOC"
cQuery += " AND DU7.DU7_SERIE  = DT6.DT6_SERIE"
cQuery += " AND DU7.DU7_COMSEG >= '" + mv_par05 + "'"
cQuery += " AND DU7.DU7_COMSEG <= '" + mv_par06 + "'"
cQuery += " AND DU7.D_E_L_E_T_ = ' '"
cQuery += " ORDER BY DU7.DU7_COMSEG, DT6.DT6_CDRORI, DT6.DT6_CDRDES, DU7.DU7_FILDOC, DU7.DU7_DOC, DU7.DU7_SERIE"
Else
cQuery := "SELECT DU7_FILDOC FILDOC, DU7_DOC DOC, DU7_SERIE SERIE, DU7_CLIAVB CLIAVB, DU7_LOJAVB LOJAVB, DU7_COMSEG COMSEG, DU7_VALOR VALOR, DU7_INTERV INTERV, DT6_DATEMI DATEMI, DT6_TIPFRE TIPFRE,"
cQuery += " DT6_CLIDEV CLIDEV, DT6_LOJDEV LOJDEV,"
cQuery += " DT6_VALMER VALMER, DT6_SERVIC SERVIC,"
cQuery += " DT6_CDRORI CDRORI, DT6_CDRDES CDRDES,"
cQuery += " Sum(DU7_PREMIO) PREMIO"
cQuery += " FROM " + RetSqlName("DT6") + " DT6, " + RetSqlName("DU7") + " DU7"
cQuery += " WHERE DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
cQuery += " AND DT6.DT6_FILDOC >= '" + mv_par01 + "'"
cQuery += " AND DT6.DT6_FILDOC <= '" + mv_par02 + "'"
cQuery += " AND DT6.DT6_DATEMI >= '" + Dtos( mv_par03 ) + "'"
cQuery += " AND DT6.DT6_DATEMI <= '" + Dtos( mv_par04 ) + "'"
cQuery += " AND DT6.DT6_DOCTMS <> '1'"
cQuery += " AND DT6.D_E_L_E_T_ = ' '"
cQuery += " AND DU7.DU7_FILIAL = '" + xFilial("DU7") + "'"
cQuery += " AND DU7.DU7_FILDOC = DT6.DT6_FILDOC"
cQuery += " AND DU7.DU7_DOC    = DT6.DT6_DOC"
cQuery += " AND DU7.DU7_SERIE  = DT6.DT6_SERIE"
cQuery += " AND DU7.DU7_COMSEG >= '" + mv_par05 + "'"
cQuery += " AND DU7.DU7_COMSEG <= '" + mv_par06 + "'"
cQuery += " AND DU7.D_E_L_E_T_ = ' '"
cQuery += " GROUP BY DU7_FILDOC, DU7_DOC, DU7_SERIE, DU7_CLIAVB, DU7_LOJAVB, DU7_COMSEG, DU7_VALOR, DU7_INTERV, DT6_DATEMI, DT6_TIPFRE,"
cQuery += " DT6_CLIDEV, DT6_LOJDEV,"
cQuery += " DT6_VALMER, DT6_SERVIC,"
cQuery += " DT6_CDRORI, DT6_CDRDES "
cQuery += " ORDER BY DU7.DU7_COMSEG, DT6.DT6_CDRORI, DT6.DT6_CDRDES, DU7.DU7_FILDOC, DU7.DU7_DOC, DU7.DU7_SERIE"
EndIF	
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), cAlias, .T., .T. )
	
TCSetField( cAlias, "DT6_DATEMI", "D", 8, 0 )

(cAlias)->( dbGoTop() )
SetRegua(RecCount())

While (cAlias)->( !Eof() )
	//-- Quando mudar o componente de seguro imprime em uma nova pagina.
	lImpTot        := .T.
	cComSeg        := (cAlias)->COMSEG
	Li             := 80
   //-- Zera o array totalizador.
	aTotGeral[ 1 ] := 0
	aTotGeral[ 2 ] := 0

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	Titulo := STR0011 + Left( Posicione( "DU3", 1, xFilial("DU3") + (cAlias)->COMSEG, "DU3_DESCRI" ), 15 ) //"Averbação de Seguro - Ramo de Seguro : "
	
	If li > 60
		Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
	Endif

	//-- Quebra por componente de seguro.
	While !Eof() .And. (cAlias)->COMSEG == cComSeg
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
				
		If li > 60
			Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
		Endif
	
		If !lFirst .And. ( Empty( (cAlias)->CLIAVB ) .And. Empty( (cAlias)->LOJAVB ) ) 
			@ Li,002 PSay __PrtFatLine()
			Li++
		EndIf
	
		If lFirst
			lFirst := .F.
		EndIf
	
		//-- Zera o array totalizador por regiao.
		aTotReg := { 0, 0 }

		cCdrOri := (cAlias)->CDRORI
		cCdrDes := (cAlias)->CDRDES
		lImpReg := .T.
			
		//-- Quebra por componente de seguro + regiao de seguro + origem + destino.
		While !Eof() .And. (cAlias)->COMSEG == cComSeg .And. (cAlias)->CDRORI == cCdrOri .And. (cAlias)->CDRDES == cCdrDes			
			IncRegua()
			
			If li > 60
				Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
			Endif
				
			If lImpReg .And. ( Empty( (cAlias)->CLIAVB ) .And. Empty( (cAlias)->LOJAVB ) ) 
				@ Li,002 PSay STR0012 +	Alltrim( Left( Posicione( "DUY", 1, xFilial("DUY") + cCdrOri, "DUY_DESCRI" ), 15 ) ) + STR0013 +; //"Região "###" - "
		                            	   Alltrim( Left( Posicione( "DUY", 1, xFilial("DUY") + cCdrDes, "DUY_DESCRI" ), 15 ) )
				Li+=2
				lImpReg := .F.
			EndIf
	
			If ( Empty( (cAlias)->CLIAVB ) .And. Empty( (cAlias)->LOJAVB ) )
				@ Li,002 PSay (cAlias)->DATEMI
				@ Li,011 PSay (cAlias)->DOC
				@ Li,021 PSay (cAlias)->SERIE
				@ Li,026 PSay Iif( (cAlias)->TIPFRE == StrZero( 1, Len( DT6->DT6_TIPFRE ) ), "CIF", "FOB" )
				@ Li,032 PSay (cAlias)->CLIDEV + "-" + Left( Posicione( "SA1", 1, xFilial("SA1") + (cAlias)->CLIDEV + (cAlias)->LOJDEV, "A1_NREDUZ" ), 20 )
				@ Li,056 PSay Transform( (cAlias)->VALMER, PesqPict( "DT6", "DT6_VALMER" ) )
				@ Li,074 PSay (cAlias)->SERVIC + "-" + Left( Posicione( "SX5", 1, xFilial("SX5") + "L4" + (cAlias)->SERVIC, "X5_DESCRI" ), 15 )
				@ Li,094 PSay Left( Posicione( "DUY", 1, xFilial("DUY") + (cAlias)->CDRORI, "DUY_DESCRI" ), 15 )
				@ Li,125 PSay Left( Posicione( "DUY", 1, xFilial("DUY") + (cAlias)->CDRDES, "DUY_DESCRI" ), 15 )
				@ Li,156 PSay (cAlias)->COMSEG + "-" + Left( Posicione( "DU3", 1, xFilial("DU3") + (cAlias)->COMSEG, "DU3_DESCRI" ), 15 )		
				If !Empty( (cAlias)->INTERV )
					nTarifa := ( (cAlias)->VALOR / (cAlias)->INTERV )
				Else
					nTarifa	:= (cAlias)->VALOR
				EndIf
				@ Li,176 PSay Transform( nTarifa, PesqPict( "DVD","DVD_PERAJU" ) )
				@ Li,191 PSay Transform( (cAlias)->PREMIO, PesqPict( "DU7","DU7_PREMIO" ) )
				Li++
				//-- Totaliza a Origem/Destino.
				lTotaliReg := VldSumMerc("N",(cAlias)->COMSEG,(cAlias)->FILDOC,(cAlias)->DOC,(cAlias)->SERIE)
				if lTotaliReg
				  aTotReg[ 1 ] += (cAlias)->VALMER
				EndIf
				aTotReg[ 2 ] += (cAlias)->PREMIO
				//-- Total por Ramo de Seguro.
				If lTotaliReg
				  aTotGeral[ 1 ]  += (cAlias)->VALMER
				EndIf
				aTotGeral[ 2 ]  += (cAlias)->PREMIO
				//-- Total Geral.
				If lTotaliReg
				  aTotGeral[ 3 ]  += (cAlias)->VALMER
				EndIF
				aTotGeral[ 4 ]  += (cAlias)->PREMIO
			Else
				//-- Averbacao por parte do Cliente.
				Aadd( aAverCli, 	{ (cAlias)->DATEMI,;
				                    (cAlias)->DOC,;
				                    (cAlias)->SERIE,;
				                	  Iif( (cAlias)->TIPFRE == StrZero( 1, Len( DT6->DT6_TIPFRE ) ), "CIF", "FOB" ),;
				                	  (cAlias)->CLIDEV + "-" + Left( Posicione( "SA1", 1, xFilial("SA1") + (cAlias)->CLIDEV + (cAlias)->LOJDEV, "A1_NREDUZ" ), 20 ),;
				                	  Transform( (cAlias)->VALMER, PesqPict( "DT6", "DT6_VALMER" ) ),;
				                	  (cAlias)->SERVIC + "-" + Left( Posicione( "SX5", 1, xFilial("SX5") + "L4" + (cAlias)->SERVIC, "X5_DESCRI" ), 15 ),;
				                	  Left( Posicione( "DUY", 1, xFilial("DUY") + (cAlias)->CDRORI, "DUY_DESCRI" ), 15 ),;
				               	  Left( Posicione( "DUY", 1, xFilial("DUY") + (cAlias)->CDRDES, "DUY_DESCRI" ), 15 ),;
				                	  (cAlias)->COMSEG + "-" + Left( Posicione( "DU3", 1, xFilial("DU3") + (cAlias)->COMSEG, "DU3_DESCRI" ), 15 )  } ) 
				       
				If VldSumMerc("S",(cAlias)->COMSEG,(cAlias)->FILDOC,(cAlias)->DOC,(cAlias)->SERIE)                	  
			  	  nTotAverCl += (cAlias)->VALMER
			  	EndIf
			EndIf
		
			(cAlias)->( dbSkip() )
	   EndDo                              
	   
		If li > 60
			Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
		Endif
		//-- Imprime o total por Regiao.
		If aTotReg[ 1 ] > 0
			@ Li,002 PSay __PrtThinLine()
			Li++
			@ Li,002 PSay STR0014 +	Alltrim( Left( Posicione( "DUY", 1, xFilial("DUY") + cCdrOri, "DUY_DESCRI" ), 45 ) ) + STR0013 +; //"Total Regiao "###" - "
					                                 Alltrim( Left( Posicione( "DUY", 1, xFilial("DUY") + cCdrDes, "DUY_DESCRI" ), 45 ) )
			@ Li,059 PSay Transform( aTotReg[ 1 ], "@E 999,999,999.99" )
			@ Li,194 PSay Transform( aTotReg[ 2 ], "@E 999,999,999.99" )
			Li++
			@ Li,002 PSay __PrtThinLine()
			Li++
		EndIf
	EndDo 
	
	If li > 60
		Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
	Endif
	//-- Imprime o total por Ramo de seguro.
	@ Li,002 PSay STR0015 + Left( Posicione( "DU3", 1, xFilial("DU3") + cComSeg, "DU3_DESCRI" ), 15 ) //"Total : "
	@ Li,059 PSay Transform( aTotGeral[ 1 ], "@E 999,999,999.99" )
	@ Li,194 PSay Transform( aTotGeral[ 2 ], "@E 999,999,999.99" )
	Li++
	@ Li,002 PSay __PrtThinLine()
Enddo

(cAlias)->( dbCloseArea() )

If lImpTot  
	If li > 60
		Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
	Endif

	//-- Imprime o total geral.
	@ Li,002 PSay __PrtThinLine()
	Li++
	@ Li,002 PSay STR0016 //"TOTAL GERAL  -->"
	@ Li,059 PSay Transform( aTotGeral[ 3 ], "@E 999,999,999.99" )
	@ Li,194 PSay Transform( aTotGeral[ 4 ], "@E 999,999,999.99" )
Endif	

//-- Imprime a Averbacao por parte do Cliente.
Li     := 80
Titulo := STR0017 //"Averbação de Seguro por parte do Cliente"
	
SetRegua(Len( aAverCli ))
For nA := 1 To Len( aAverCli )
	IncRegua()

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	If li > 60
		Cabec( Titulo, Cabec1, Cabec2, Nomeprog, Tamanho, Iif( aReturn[4] == 1, 15, 18 ) )
	Endif

	@ Li,002 PSay aAverCli[ nA, 1 ]
	@ Li,011 PSay aAverCli[ nA, 2 ]
	@ Li,021 PSay aAverCli[ nA, 3 ]
	@ Li,026 PSay aAverCli[ nA, 4 ]
	@ Li,032 PSay aAverCli[ nA, 5 ]
	@ Li,056 PSay aAverCli[ nA, 6 ]
	@ Li,074 PSay aAverCli[ nA, 7 ]
	@ Li,094 PSay aAverCli[ nA, 8 ]
	@ Li,125 PSay aAverCli[ nA, 9 ]
	@ Li,156 PSay aAverCli[ nA, 10 ]
	Li++
Next nA
Li++
If lImpTot
	@ Li,002 PSay STR0018 //"TOTAL AVERBAÇÃO POR PARTE DO CLIENTE  -->"
	@ Li,059 PSay Transform( nTotAverCl, "@E 999,999,999.99" )
Endif	

//-- Se impressao em disco, chama o gerenciador de impressao.
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VALIDPERG ³ Autor ³ Edson Ito             ³ Data ³04/08/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas inclu¡ndo-as caso n„o existam        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidPerg( cPerg )

Local aRegs :={}
Local i, j
Local aHelpPor01

SX1->( dbSetOrder( 1 ) )

aAdd(aRegs,{cPerg,"01",STR0019,STR0019,STR0019,"mv_ch1","C",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Filial de Origem de ?"
aAdd(aRegs,{cPerg,"02",STR0020,STR0020,STR0020,"mv_ch2","C",2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Filial de Origem ate ?"
aAdd(aRegs,{cPerg,"03",STR0021,STR0021,STR0021,"mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Data de emissao de ?"
aAdd(aRegs,{cPerg,"04",STR0022,STR0022,STR0022,"mv_ch4","D",8,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""}) //"Data de emissao ate ?"
aAdd(aRegs,{cPerg,"05",STR0023,STR0023,STR0023,"mv_ch5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","",""}) //"Componente de seguro de ?"
aAdd(aRegs,{cPerg,"06",STR0024,STR0024,STR0024,"mv_ch6","C",2,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","",""}) //"Componente de seguro ate ?"

For i:=1 to Len(aRegs)
	If SX1->( !MsSeek( PADR(cPerg,len(SX1->X1_GRUPO)) + aRegs[i,2] ) )
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
                
aHelpPor01 := {"Indica se o valor do prêmio deve ser ","aglutinado com base no agrupamento ","dos campos : ramo de seguro, emissão, ","filial, documento, série, ","tipo do frete, devedor, loja, ","valor mercadoria, serviço, ","região de origem, região de destino"," e tarifa."}

PutSx1( "TMR420", "07",STR0052,STR0052,STR0052,;
		"mv_ch7","N" ,1,0,1,"C","","","","","mv_par07","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
		aHelpPor01,,)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldSumMerc ³ Autor ³ Marcelo Nunes        ³ Data ³09/06/2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Nao somar valor mercad. quando repetir linha para o conhec.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VldSumMerc( cPossuiCli, cComp, cFil, cDoc, cSerie)

//Local i
Local lSum := .F.  
  IF aScan(aConhecSum,cPossuiCli+cComp+cFil+cDoc+cSerie) == 0  
    lSum := .T.
    aAdd(aConhecSum,cPossuiCli+cComp+cFil+cDoc+cSerie)
  EndIF

Return lSum

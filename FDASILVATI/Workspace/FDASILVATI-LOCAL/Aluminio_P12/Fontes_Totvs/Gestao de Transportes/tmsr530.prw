#INCLUDE "TMSR530.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR530  ³ Autor ³ Eduardo de Souza      ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Movimento de Custo de Transporte                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR530()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR530R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 29/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR530                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local cAliasQry := GetNextAlias()
Local aOrdem    := {}
Local oCusto
Local oTotal1
Local oTotal2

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
oReport:= TReport():New("TMSR530",STR0014,"TMR530", {|oReport| ReportPrint(oReport,cAliasQry,oCusto,oTotal1,oTotal2)},STR0015) // "Movimento de Custo de Transporte" ### "Emite Relacao de Movimento de Custo de Transporte conforme os parametros informados."
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Emissao de         ? 									  ³
//³ mv_par02 - Emissao Ate        ? 									  ³
//³ mv_par03 - Cod. Despesa De    ?                              ³
//³ mv_par04 - Cod. Despesa Ate   ?                              ³
//³ mv_par05 - Veiculo de         ?                              ³
//³ mv_par06 - Veiculo Ate        ?                              ³
//³ mv_par07 - Filial Origem De   ?                              ³
//³ mv_par08 - Viagem De          ?                              ³
//³ mv_par09 - Filial Origem At   ?                              ³
//³ mv_par10 - Viagem Ate         ?                              ³
//³ mv_par11 - Conta Contabil De  ?                              ³
//³ mv_par12 - Conta Contabil Ate ?                              ³
//³ mv_par13 - Centro de Custo De ?                              ³
//³ mv_par14 - Centro de Custo Ate?                              ³
//³ mv_par15 - Proprietario De    ?                              ³
//³ mv_par16 - Loja De            ?                              ³
//³ mv_par17 - Proprietario Ate   ?                              ³
//³ mv_par18 - Loja Ate           ?                              ³
//³ mv_par19 - Total por          ?  1=Despesa - 2=Veiculo       ³
//³ 											 3=Viagem  - 4=Conta Contabil³
//³ 											 5=Proprietario              ³
//³ mv_par20 - Data Baixa de      ? 									  ³
//³ mv_par21 - Data Baixa Ate     ? 									  ³
//³ mv_par22 - Status Movto.      ?  1=Em aberto                 ³
//³ 											 2=Baixado                   ³
//³ 											 3=Ambos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()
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
Aadd( aOrdem, STR0016 ) // "Fil.Origem + Despesa + Emissão + Documento
Aadd( aOrdem, STR0017 ) // "Fil.Origem + Veículo + Emissão + Documento
Aadd( aOrdem, STR0018 ) // "Fil.Origem + Viagem + Emissão + Documento
Aadd( aOrdem, STR0019 ) // "Fil.Origem + Conta Contábil + Emissão + Documento
Aadd( aOrdem, STR0020 ) // "Fil.Origem + Proprietário + Emissão + Documento

oCusto:= TRSection():New(oReport,STR0021,{"SDG","DT7","DA3","SA2"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oCusto:SetTotalInLine(.F.)
TRCell():New(oCusto,"DG_DOC"    ,"SDG",,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_EMISSAO","SDG",,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_CODDES" ,"SDG",STR0029   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DT7_DESCRI","DT7",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_CODVEI" ,"SDG",,/*Picture*/, /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DA3_DESC"  ,"DA3",/*cTitle*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
TRCell():New(oCusto,"DG_FILORI" ,"SDG",,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_VIAGEM" ,"SDG",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_CONTA"  ,"SDG",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_ITEMCTA","SDG",STR0032   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_CC"     ,"SDG",STR0033   ,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_STATUS" ,"SDG",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_TOTAL"  ,"SDG",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"DG_SALDO"  ,"SDG",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
TRCell():New(oCusto,"A2_NOME"   ,"SA2",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)

oTotal1:= TRFunction():New(oCusto:Cell("DG_TOTAL"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)
oTotal2:= TRFunction():New(oCusto:Cell("DG_SALDO"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,/*lEndReport*/,.F./*lEndPage*/)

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

Local cWhere  := ""
Local cOrder  := ""
Local cSelect := ""
Local cJoin   := ""
Local lIdent  := SDG->(FieldPos("DG_IDENT")) > 0 .And. nModulo<>43

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cOrder := "%"
If oReport:Section(1):GetOrder() == 1
	oBreak := TRBreak():New(oCusto,oCusto:Cell("DG_CODDES" ),STR0022,.F.) // "Total da Despesa"
	oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	If lIdent
		cOrder += "DTQ_FILORI, DG_CODDES,  DG_EMISSAO, DG_DOC "
	Else
		cOrder += "DG_FILORI, DG_CODDES,  DG_EMISSAO, DG_DOC "
	EndIf
ElseIf oReport:Section(1):GetOrder() == 2
	oBreak := TRBreak():New(oCusto,oCusto:Cell("DG_CODVEI" ),STR0023,.F.) // "Total do Veículo"
	oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	If lIdent
		cOrder += "DTQ_FILORI, DG_CODVEI,  DG_EMISSAO, DG_DOC "	
	Else
		cOrder += "DG_FILORI, DG_CODVEI,  DG_EMISSAO, DG_DOC "	
	EndIf
ElseIf oReport:Section(1):GetOrder() == 3
	oBreak := TRBreak():New(oCusto,oCusto:Cell("DG_VIAGEM" ),STR0024,.F.) // "Total da Viagem"
	oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	If lIdent
		cOrder += "DTQ_FILORI, DTQ_VIAGEM,  DG_EMISSAO, DG_DOC "	
	Else
		cOrder += "DG_FILORI, DG_VIAGEM,  DG_EMISSAO, DG_DOC "	
	EndIf
ElseIf oReport:Section(1):GetOrder() == 4
	oBreak:= TRBreak():New(oCusto,oCusto:Cell("DG_CONTA"  ),STR0025,.F.) // "Total da Conta Contábil"
	oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	If lIdent
		cOrder += "DTQ_FILORI, DG_CONTA, DG_EMISSAO, DG_DOC "	
	Else
		cOrder += "DG_FILORI, DG_CONTA, DG_EMISSAO, DG_DOC "	
	EndIf
ElseIf oReport:Section(1):GetOrder() == 5
	oBreak := TRBreak():New(oCusto,oCusto:Cell("DA3_CODFOR"),STR0026,.F.) // "Total do Proprietário"
	oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	If lIdent
		cOrder += "DTQ_FILORI, DA3_CODFOR, DG_EMISSAO, DG_DOC "	
	Else
		cOrder += "DG_FILORI, DA3_CODFOR, DG_EMISSAO, DG_DOC "
	EndIf
EndIf	
cOrder += "%"

cWhere := "%"
If mv_par22 == 1    
	cWhere += "  AND DG_STATUS =  '1' "
ElseIf mv_par22 == 2
	cWhere += "  AND DG_STATUS <> '1' "
	cWhere += "  AND DG_DATBAI BETWEEN  '" + Dtos(mv_par20) + "  'AND'" + Dtos(mv_par21) + "'"  
ElseIf MV_PAR22 == 3
	cWhere += "  AND (DG_DATBAI BETWEEN  '" + Dtos(mv_par20) + "  'AND'" + Dtos(mv_par21) + "'"  
	cWhere += "   OR  DG_STATUS = '1' )"
EndIf	 

cSelect := "%"
cJoin   := "%"
If lIdent
	cSelect	+= " DG_DOC,DG_EMISSAO,DG_CODDES,DT7_DESCRI,DG_CODVEI,DA3_DESC,DTQ_FILORI,DTQ_VIAGEM,DG_CONTA,"
	cSelect	+= " DG_ITEMCTA,DG_CC,DG_STATUS,DG_TOTAL,DG_SALDO,A2_NOME "
	
	cJoin	+= "JOIN " + RetSqlName("DTQ")  + "  " + "DTQ"
	cJoin 	+= " ON  DTQ_FILIAL = '"  + xFilial('DTQ') + "'"
	cJoin 	+= " AND DTQ_FILORI >= '" + mv_par07 + "'"
	cJoin 	+= " AND DTQ_VIAGEM >= '" + mv_par08 + "'"
	cJoin 	+= " AND DTQ_FILORI <= '" + mv_par09 + "'"
	cJoin 	+= " AND DTQ_VIAGEM <= '" + mv_par10 + "'"
	cJoin    += " AND DTQ_IDENT  = DG_IDENT"
	cJoin    += " AND DG_TIPUSO  = '1'"
	
	cWhere	+= " "                 
	
Else
	cSelect	+= " DG_DOC,DG_EMISSAO,DG_CODDES,DT7_DESCRI,DG_CODVEI,DA3_DESC,DG_FILORI,DG_VIAGEM,DG_CONTA,
	cSelect	+= " DG_ITEMCTA,DG_CC,DG_STATUS,DG_TOTAL,DG_SALDO,A2_NOME "

	cJoin   += " "
	
	cWhere	+= " AND DG_FILORI >= '" + mv_par07 + "'"
	cWhere	+= " AND DG_VIAGEM >= '" + mv_par08 + "'"
	cWhere	+= " AND DG_FILORI <= '" + mv_par09 + "'" 
	cWhere	+= " AND DG_VIAGEM <= '" + mv_par10 + "'"
EndIf

cSelect += "%"
cJoin   += "%"
cWhere  += "%"

BeginSql Alias cAliasQry
	SELECT %Exp:cSelect%
	   FROM %table:SDG% SDG
	   JOIN %table:DA3% DA3
	      ON DA3_FILIAL = %xFilial:DA3%
	      AND DA3_COD   = DG_CODVEI
	      AND DA3_CODFOR BETWEEN %Exp:mv_par15% AND %Exp:mv_par17%
	      AND DA3_LOJFOR BETWEEN %Exp:mv_par16% AND %Exp:mv_par18%
	      AND DA3.%NotDel%
	   JOIN %table:SA2% SA2
	      ON A2_FILIAL  = %xFilial:SA2%
	      AND A2_COD    = DA3_CODFOR
	      AND A2_LOJA   = DA3_LOJFOR
	      AND SA2.%NotDel%
	   JOIN %table:DT7% DT7
	      ON DT7_FILIAL = %xFilial:DT7%
	      AND DT7_CODDES = DG_CODDES
	      AND DT7.%NotDel%
	   %Exp:cJoin%
	   WHERE DG_FILIAL  = %xFilial:SDG%
	      AND DG_EMISSAO BETWEEN %Exp:Dtos(mv_par01)% AND %Exp:Dtos(mv_par02)%
	      AND DG_CODDES  BETWEEN %Exp:mv_par03% AND %Exp:mv_par04%
	      AND DG_CODVEI  BETWEEN %Exp:mv_par05% AND %Exp:mv_par06%
	      AND DG_CONTA  BETWEEN  %Exp:mv_par11% AND %Exp:mv_par12%
	      AND DG_CC     BETWEEN  %Exp:mv_par13% AND %Exp:mv_par14%
	      AND SDG.%NotDel%
	      %Exp:cWhere%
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

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(SDG->(LastRec()))

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍ»±±
±±ºPrograma  ³TMSR530R3 º Autor ³ Gilson da Silva    º  30/01/2006  ³     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍ¹±±
±±ºDescricao ³ Movimento de Custo de Transporte                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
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
Function TMSR530R3()

Local wnrel       := "TMSR530" //'Nome do Arquivo utilizado no Spool' 
Local cDesc1      := STR0001 //"Movimento de Custo de Transporte"
Local cDesc2      := STR0002 //"Emite Relacao de Movimento de Custo de Transporte"
Local cDesc3      := STR0003 //"conforme os parametros informados."
Local Tamanho     := "G" // P/M/G   - Tamanho da linha do relatorio
Local cAlias      := "SDG"       
Local Titulo      := STR0001 //"Movimento de Custo de Transporte"
Local lEnd        := .F.	//'Controle de cancelamento do relatorio'  


Private cPerg     := "TMR530" 
Private aReturn   := {STR0004, 1, STR0005, 1, 2, 1, '',1 }  //"Zebrado"###"Administracao"
Private nLastKey  := 0 //' Controla o cancelamento da SetPrint e SetDefault'
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Emissao de         ? 									  ³
//³ mv_par02 - Emissao Ate        ? 									  ³
//³ mv_par03 - Cod. Despesa De    ?                              ³
//³ mv_par04 - Cod. Despesa Ate   ?                              ³
//³ mv_par05 - Veiculo de         ?                              ³
//³ mv_par06 - Veiculo Ate        ?                              ³
//³ mv_par07 - Filial Origem De   ?                              ³
//³ mv_par08 - Viagem De          ?                              ³
//³ mv_par09 - Filial Origem At   ?                              ³
//³ mv_par10 - Viagem Ate         ?                              ³
//³ mv_par11 - Conta Contabil De  ?                              ³
//³ mv_par12 - Conta Contabil Ate ?                              ³
//³ mv_par13 - Centro de Custo De ?                              ³
//³ mv_par14 - Centro de Custo Ate?                              ³
//³ mv_par15 - Proprietario De    ?                              ³
//³ mv_par16 - Loja De            ?                              ³
//³ mv_par17 - Proprietario Ate   ?                              ³
//³ mv_par18 - Loja Ate           ?                              ³
//³ mv_par19 - Total por          ?  1=Despesa - 2=Veiculo       ³
//³ 											 3=Viagem  - 4=Conta Contabil³
//³ 											 5=Proprietario              ³
//³ mv_par20 - Data Baixa de      ? 									  ³
//³ mv_par21 - Data Baixa Ate     ? 									  ³
//³ mv_par22 - Status Movto.      ?  1=Em aberto                 ³
//³ 											 2=Baixado                   ³
//³ 											 3=Ambos                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cAlias,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	 DbClearFilter()
	 Return
Endif

SetDefault(aReturn,cAlias)

If nLastKey = 27
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| TMSR530Imp(@lEnd,wnRel,cAlias,titulo,Tamanho)},titulo)

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR530Imp³ Autor ³Gilson da Silva        ³ Data ³30/01/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime o Movimento de Custo de Transporte                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - Variavel de controle para cancelamento do relatorio ³±±
±±³          ³ExpC1 - Nome do Arquivo (TMSR530)                           ³±±
±±³          ³ExpC2 - Alias utilizado na Filtragem (SDG)                  ³±±
±±³          ³ExpC3 - Titulo do Relatorio                                 ³±±
±±³          ³ExpN1 - Tamanho do Relatorio (G)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR530                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR530Imp(lEnd,wnRel,cAlias,titulo,Tamanho)

Local cbtxt     := Space(10)          
Local cbcont    := 00    
Local nCont     := 0
Local cQuery    := ""    
Local cAliasNew := ""  
Local cGrupo    := ""
Local aStruSDG  := {}
Local bWhile    := {||.T.}  
lOCAL bGrupo    := {||""} 
Local nTotal    := 0
Local nTotGer   := 0
Local nSaldo    := 0
Local nSaldoGer := 0  
Local cStatus   := "" 
Local aRetBox1  := {}
Local cCodDes   := ""    //-- Codigo da Despesa
Local cCodVei   := ""    //-- Codigo do Veiculo
Local cViagem   := ""	 //-- Numero da Viagem
Local cConta    := ""	 //-- Conta Contabil
Local cPropri   := ""  	 //-- Proprietario 
Local nX        := 0
Local lIdent    := SDG->(FieldPos("DG_IDENT")) > 0 .And. nModulo<>43

Private nTipo   := IIF(aReturn[4]==1,15,18)
Private li      := 80

Private m_pag   := 1
Private Cabec1  := ''
Private Cabec2  := '' 

//                             1         2         3         4         5         6         7         8         9         1        11        12        13         14         15        16        17        18        19        20        21        22
//                   012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901231456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Cabec1 := STR0006 //"Docto   Emissao     Despesa                               Veículo                         Viagem      Conta Contabil        It Contabil  C. Custo   Status                    Total             Saldo Proprietario"
                                                                                                                    
aStruSDG  := SDG->(dbStruct())

cAliasNew := GetNextAlias()                 

If lIdent
	cQuery := "SELECT SDG.*, SDG.R_E_C_N_O_ SDGRECNO, DA3_DESC, DA3_CODFOR, A2_NOME, DT7_DESCRI, DTQ_FILORI, DTQ_VIAGEM " 
Else
	cQuery := "SELECT SDG.*, SDG.R_E_C_N_O_ SDGRECNO, DA3_DESC, DA3_CODFOR, A2_NOME, DT7_DESCRI " 
EndIf
cQuery += " FROM "
cQuery += RetSqlName("SDG")  + "  " + "SDG"  + " ,"    
cQuery += RetSqlName("DA3")  + "  " + "DA3"  + " ,"
cQuery += RetSqlName("SA2")  + "  " + "SA2"  + " ,"
cQuery += RetSqlName("DT7")  + "  " + "DT7" 	 + "  "

If lIdent
	cQuery += ", " + RetSqlName("DTQ")  + "  " + "DTQ"  + "  "
End

cQuery += "WHERE DG_FILIAL  = '"+xFilial('SDG')+"'"  
cQuery += "  AND DG_EMISSAO BETWEEN '" + Dtos(mv_par01) + "  'AND'" + Dtos(mv_par02) + "'"
cQuery += "  AND DG_CODDES  BETWEEN '" + mv_par03       + "  'AND'" + mv_par04 + "'" 
cQuery += "  AND DG_CODVEI  BETWEEN '" + mv_par05       + "  'AND'" + mv_par06 + "'"
If lIdent
	cQuery += "  AND DTQ_FILORI  >=      '" + mv_par07       + "  'AND  DTQ_VIAGEM >= '" + mv_par08 + "'"
	cQuery += "  AND DTQ_FILORI  <=      '" + mv_par09       + "  'AND  DTQ_VIAGEM <= '" + mv_par10 + "'" 
	cQuery += "  AND DTQ_IDENT	= DG_IDENT"
	cQuery += "  AND DG_TIPUSO	= '1'
Else
	cQuery += "  AND DG_FILORI  >=      '" + mv_par07       + "  'AND  DG_VIAGEM >= '" + mv_par08 + "'"
	cQuery += "  AND DG_FILORI  <=      '" + mv_par09       + "  'AND  DG_VIAGEM <= '" + mv_par10 + "'" 
EndIf
cQuery += "  AND DG_CONTA  BETWEEN  '" + mv_par11       + "  'AND'" + mv_par12 + "'"   
cQuery += "  AND DG_CC     BETWEEN  '" + mv_par13       + "  'AND'" + mv_par14 + "'"

If mv_par22 == 1    
	cQuery += "  AND SDG.DG_STATUS =  '1' "
ElseIf mv_par22 == 2
	cQuery += "  AND SDG.DG_STATUS <> '1' "
	cQuery += "  AND SDG.DG_DATBAI BETWEEN  '" + Dtos(mv_par20) + "  'AND'" + Dtos(mv_par21) + "'"  
ElseIf MV_PAR22 == 3
	cQuery += "  AND (SDG.DG_DATBAI BETWEEN  '" + Dtos(mv_par20) + "  'AND'" + Dtos(mv_par21) + "'"  
	cQuery += "   OR  SDG.DG_STATUS = '1' )"
EndIf	 

cQuery += "  AND SDG.D_E_L_E_T_ = ' '"
cQuery += "  AND DA3.DA3_FILIAL = '"   + xFilial("DA3")+"'"
cQuery += "  AND DA3.DA3_COD    = SDG.DG_CODVEI"
cQuery += "  AND DA3.DA3_CODFOR BETWEEN  '" + mv_par15 + "  'AND'" + mv_par17 + "'"   
cQuery += "  AND DA3.DA3_LOJFOR BETWEEN  '" + mv_par16 + "  'AND'" + mv_par18 + "'"   
cQuery += "  AND DA3.D_E_L_E_T_ = ' '"
cQuery += "  AND SA2.A2_FILIAL  = '"   + xFilial("SA2")+"'"
cQuery += "  AND SA2.A2_COD     = DA3.DA3_CODFOR"
cQuery += "  AND SA2.A2_LOJA    = DA3.DA3_LOJFOR"
cQuery += "  AND SA2.D_E_L_E_T_ = ' '"
cQuery += "  AND DT7.DT7_FILIAL = '"   + xFilial("DT7")+"'"
cQuery += "  AND DT7.DT7_CODDES = SDG.DG_CODDES"
cQuery += "  AND DT7.D_E_L_E_T_ = ' '"

If lIdent
	If mv_par19 == 1
		cQuery += " ORDER BY DTQ.DTQ_FILORI, SDG.DG_CODDES,  SDG.DG_EMISSAO, SDG.DG_DOC "
	ElseIf mv_par19 == 2
		cQuery += " ORDER BY DTQ.DTQ_FILORI, SDG.DG_CODVEI,  SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 3
		cQuery += " ORDER BY DTQ.DTQ_FILORI, DTQ.DTQ_VIAGEM,  SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 4
		cQuery += " ORDER BY DTQ.DTQ_FILORI, SDG.DG_CONTA,   SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 5
		cQuery += " ORDER BY DTQ.DTQ_FILORI, DA3.DA3_CODFOR, SDG.DG_EMISSAO, SDG.DG_DOC "	
	EndIf	
Else
	If mv_par19 == 1
		cQuery += " ORDER BY SDG.DG_FILORI, SDG.DG_CODDES,  SDG.DG_EMISSAO, SDG.DG_DOC "
	ElseIf mv_par19 == 2
		cQuery += " ORDER BY SDG.DG_FILORI, SDG.DG_CODVEI,  SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 3
		cQuery += " ORDER BY SDG.DG_FILORI, SDG.DG_VIAGEM,  SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 4
		cQuery += " ORDER BY SDG.DG_FILORI, SDG.DG_CONTA,   SDG.DG_EMISSAO, SDG.DG_DOC "	
	ElseIf mv_par19 == 5
		cQuery += " ORDER BY SDG.DG_FILORI, DA3.DA3_CODFOR, SDG.DG_EMISSAO, SDG.DG_DOC "	
	EndIf	
EndIf
		   
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasNew, .F., .T.)

// Modifica as estruturas da resultante da query
For nX := 1 To Len(aStruSDG)
	If aStruSDG[nX][2]<>"C"
		TcSetField(cAliasNew,aStruSDG[nX][1],aStruSDG[nX][2],aStruSDG[nX][3],aStruSDG[nX][4])
	EndIf
Next nX

Do Case
	Case(mv_par19 == 1)
		bWhile     := {||(cAliasNew)->DG_CODDES == cCodDes}
		bGrupo     := {||(cGrupo     := STR0007 )} //"TOTAL DA DESPESA "
	Case(mv_par19 == 2)
		bWhile     := {||(cAliasNew)->DG_CODVEI == cCodVei}
  		bGrupo     := {||(cGrupo     := STR0008 )} //"TOTAL DO VEICULO "
	Case(mv_par19 == 3)
		bWhile     := {|| Iif( lIdent,(cAliasNew)->DTQ_VIAGEM == cViagem,(cAliasNew)->DG_VIAGEM == cViagem)}
  		bGrupo     := {||(cGrupo     := STR0009 )} //"TOTAL DA VIAGEM "
	Case(mv_par19 == 4)
		bWhile     := {||(cAliasNew)->DG_CONTA  == cConta} 
  		bGrupo     := {||(cGrupo     := STR0010 )} //"TOTAL DA CONTA CONTABIL "
	Case(mv_par19 == 5)
		bWhile     := {||(cAliasNew)->DA3_CODFOR    == cPropri} 
  		bGrupo     := {||(cGrupo     := STR0011 )} //"TOTAL DO PROPRIETARIO "
End Case   

DbSelectArea(cAliasNew)
dbGoTop()

SetRegua(RecCount())		// Total de Elementos da regua

While !(cAliasNew)->(Eof())  

	nTotal	  := 0
	nSaldo     := 0   

	cCodDes    := (cAliasNew)->DG_CODDES    //-- Codigo da Despesa
	cCodVei    := (cAliasNew)->DG_CODVEI    //-- Codigo do Veiculo

    If lIdent
		cViagem    := (cAliasNew)->DTQ_VIAGEM    //-- Numero da Viagem
	Else
		cViagem    := (cAliasNew)->DG_VIAGEM    //-- Numero da Viagem	
	EndIf
	
	cConta     := (cAliasNew)->DG_CONTA     //-- Conta Contabil
	cPropri    := (cAliasNew)->DA3_CODFOR   //-- Proprietario 

	//-- Quebra do relatorio 
   While Eval(bWhile)     

   	Eval(bGrupo)
   	
		//-- Tratamento do filtro
   	If	!Empty(aReturn[7]) .And. !&(aReturn[7])
			(cAliasNew)->(DbSkip())
			Loop
		EndIf

		//-- Imprime o Cabecalho
		If li > 55          
			Cabec(titulo,cabec1,cabec2,wnRel,Tamanho,nTipo)
		EndIf	

		IncRegua()
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf	
		
		aRetBox1 := RetSx3Box( Posicione('SX3', 2, 'DG_STATUS', 'X3CBox()' ),,, Len((cAliasNew)->DG_STATUS) )
		cStatus  := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == ((cAliasNew)->DG_STATUS)	 } ), 3 ])


		//-- Impressao dos campos
		@ li, 000 PSay (cAliasNew)->DG_DOC  
		@ li, 008 PSay (cAliasNew)->DG_EMISSAO
		@ li, 020 PSay Alltrim((cAliasNew)->DG_CODDES) + ' ' + Substr((cAliasNew)->DT7_DESCRI, 1, (36 - Len(Alltrim((cAliasNew)->DG_CODDES) ) )  )
		@ li, 058 PSay Alltrim((cAliasNew)->DG_CODVEI) + ' ' + Substr((cAliasNew)->DA3_DESC,1,( 30 - Len(Alltrim((cAliasNew)->DG_CODVEI) ) ) )
        
		If lIdent
			@ li, 090 PSay (cAliasNew)->DTQ_FILORI + ' ' + (cAliasNew)->DTQ_VIAGEM 
		Else
			@ li, 090 PSay (cAliasNew)->DG_FILORI + ' ' + (cAliasNew)->DG_VIAGEM 
		EndIf

		@ li, 102 PSay (cAliasNew)->DG_CONTA
		@ li, 124 PSay (cAliasNew)->DG_ITEMCTA
		@ li, 136 PSay (cAliasNew)->DG_CC 
		@ li, 148 PSay Substr(cStatus,1,13)
		@ li, 162 PSay (cAliasNew)->DG_TOTAL Picture PesqPict('SDG','DG_TOTAL') 
		@ li, 180 PSay (cAliasNew)->DG_SALDO Picture PesqPict('SDG','DG_SALDO') 
		@ li, 198 PSay Substr((cAliasNew)->A2_NOME,1,23)
		
		nCont ++
		
		li ++
					
		nTotal    += 	(cAliasNew)->DG_TOTAL
		nSaldo    += 	(cAliasNew)->DG_SALDO
		nTotGer   += 	(cAliasNew)->DG_TOTAL
		nSaldoGer += 	(cAliasNew)->DG_SALDO
		
		cCodDes    := (cAliasNew)->DG_CODDES    //-- Codigo da Despesa
		cCodVei    := (cAliasNew)->DG_CODVEI    //-- Codigo do Veiculo
        
		If lIdent
			cViagem    := (cAliasNew)->DTQ_VIAGEM    //-- Numero da Viagem
		Else
			cViagem    := (cAliasNew)->DG_VIAGEM    //-- Numero da Viagem
		EndIf

		cConta     := (cAliasNew)->DG_CONTA     //-- Conta Contabil
		cPropri    := (cAliasNew)->DA3_CODFOR   //-- Proprietario 

   	(cAliasNew)->(dbSkip())
	EndDo
   
   Eval(bGrupo)
    
	If li > 55
		Cabec(titulo,cabec1,cabec2,wnRel,Tamanho,nTipo)
	EndIf	
  
	@ li, 000 PSay cGrupo    
	@ li, 000 PSay Padr(cGrupo,161,'.') 
	@ li, 162 PSay nTotal		Picture PesqPict('SDG','DG_TOTAL') 
	@ li, 180 PSay nSaldo		Picture PesqPict('SDG','DG_SALDO') 
	
	li := li + 2   
	
	If li > 55
		Cabec(titulo,cabec1,cabec2,wnRel,Tamanho,nTipo)
	EndIf

EndDo 

If nCont > 0
	li++
	@ li, 000 PSay STR0013   //"TOTAL GERAL "
	@ li, 000 Psay Padr(STR0013,161,'.')  //"TOTAL GERAL "
	@ li, 162 PSay nTotGer	   	Picture PesqPict('SDG','DG_TOTAL') 
	@ li, 180 PSay nSaldoGer		Picture PesqPict('SDG','DG_SALDO') 

	Roda(cbcont,cbtxt,Tamanho) 
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

(cAliasNew)->( dbCloseArea() )

Return (Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Gilson da Silva     ³ Data ³ 30/01/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR530                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()  
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}
Local aArea    := GetArea()      

SX1->(DbSetOrder(1))
If SX1->( MsSeek("TMR53011"))
	While !Eof() .And. SX1->X1_GRUPO == "TMR530" .And. (SX1->X1_ORDEM == "11" .Or. SX1->X1_ORDEM == "12";
					 .Or. SX1->X1_ORDEM == "13" .Or. SX1->X1_ORDEM == "14") .And. !("003" $ SX1->X1_GRPSXG;
				    .Or. "004" $ SX1->X1_GRPSXG)
		Reclock("SX1",.F.)
		SX1->(dbDelete())
		SX1->(MsUnLock())
		SX1->(DbSkip())
	EndDo
EndIf

Aadd( aHelpPor, "Informe a data  de emissão a partir da  ")
Aadd( aHelpPor, "qual se deseja imprimir o relatório.    ")
Aadd( aHelpPor, "Caso queira imprimir todas as datas,    ")
Aadd( aHelpPor, "deixe esse campo em branco.             ")
Aadd( aHelpSpa, "Informe la fecha  de emision a contar de")
Aadd( aHelpSpa, " la que se quiere imprimir el informe.  ")
Aadd( aHelpSpa, "Si se quiere imprimir todas las datas,  ")     
Aadd( aHelpSpa, "deje este campo sin llenar.             ")
Aadd( aHelpEng, "Enter the issuance date from which you  ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, " print all dates,leave this field blank.")
PutSx1( "TMR530","01","Data Emissao De ?","¿De Fecha Emision ?","From Issue Date ?","mv_ch1","D",8,0,0,"G",;
        "","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  
  
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}    
Aadd( aHelpPor, "Informe a data de emissao até a qual se ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira")
Aadd( aHelpPor, " imprimir todas as datas, preencha esse ")
Aadd( aHelpPor, "campo com uma data superior.            ")
Aadd( aHelpSpa, "Informe la fecha hasta el que se quiere ") 
Aadd( aHelpSpa, "imprimir el informe. Si se quiere       ") 
Aadd( aHelpSpa, "imprimir todas las fechas, llene este   ")        
Aadd( aHelpSpa, "campo con una fecha superior.           ")     
Aadd( aHelpEng, "Enter the issuance date to which you    ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, "  print all dates complete.             ") 
PutSx1( "TMR530","02","Data Emissao Ate ?","¿A Fecha Emision ?","To Issue Date ?","mv_ch2","D",8,0,0,"G",;
        "NaoVazio","","","","mv_par02","","","","","","","","","","","","","","","","",;
        aHelpPor,aHelpEng,aHelpSpa)
        

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o codigo da despesa a partir da ") 
Aadd( aHelpPor, " qual se deseja imprimir o relatório.   ")
Aadd( aHelpPor, "Caso queira imprimir todas as despesas, ")
Aadd( aHelpPor, "deixe esse campo em branco.             ")
Aadd( aHelpPor, "       Utilize <F3> para escolher.      ") 
Aadd( aHelpSpa, "Informe el codigo del gasto a contar del") 
Aadd( aHelpSpa, "  que se quiere imprimir el informe. Si ")
Aadd( aHelpSpa, "se quiere imprimir todos los gastos,    ")  
Aadd( aHelpSpa, "deje este campo sin llenar.             ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an expense code from which   ")  
Aadd( aHelpEng, "you want to print the report.If you want")  
Aadd( aHelpEng, "to print all expenses, leave this field ")
Aadd( aHelpEng, "blank.     Use the <F3> key to choose.  ") 
PutSx1( "TMR530","03","Codigo da Despesa De ?","¿De Codigo del Gasto ?","From Expense Code ?","mv_ch3","C",;
        15,0,0,"G","","DT7","","","mv_par03","","","","","","","","","","","","","","","","",;
        aHelpPor,aHelpEng,aHelpSpa)
          

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o codigo da despesa até a qual  ")
Aadd( aHelpPor, "se deseja imprimir o relatório. Caso    ")
Aadd( aHelpPor, "queira imprimir todas as despesas,      ")
Aadd( aHelpPor, "preencha o campo com 'ZZZZZZZZZZZZZZZ'. ")
Aadd( aHelpPor, "        Utilize <F3> para escolher.     ") 
Aadd( aHelpSpa, "Informe el codigo del gasto hasta el que") 
Aadd( aHelpSpa, "se quiere imprimir el informe. Si se    ") 
Aadd( aHelpSpa, "quiere imprimir todos los gastos, llene ")  
Aadd( aHelpSpa, "este campo con 'ZZZZZZZZZZZZZZZ'.       ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an expense code to which you ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, " print all expenses, complete this field")
Aadd( aHelpEng, " with 'ZZZZZZZZZZZZZZZ'.                ")
Aadd( aHelpEng, "   Use the <F3> key to choose.          ") 
PutSx1( "TMR530","04","Codigo da Despesa Ate ?","¿A Codigo del Gasto ?","To Expense Code ?","mv_ch4","C",15,0,0,;
        "G","","DT7","","","mv_par04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  
 

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}      
Aadd( aHelpPor, "Informe o codigo do veículo a partir do ")
Aadd( aHelpPor, "qual se deseja imprimir o relatório.Caso")
Aadd( aHelpPor, " queira imprimir todos os  veículos,    ")
Aadd( aHelpPor, "deixe esse campo em branco.             ")
Aadd( aHelpPor, "    Utilize <F3> para escolher.         ") 
Aadd( aHelpSpa, "Informe el codigo del vehiculo a contar ") 
Aadd( aHelpSpa, "del que se quiere imprimir el informe.Si")
Aadd( aHelpSpa, " se quiere imprimir todos los vehiculos,")
Aadd( aHelpSpa, " deje este campo sin llenar.            ")     
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")    
Aadd( aHelpEng, "Enter with an vehicle code from which   ")  
Aadd( aHelpEng, "you want to print the report.If you want")  
Aadd( aHelpEng, " to print all vehicles, leave this field")
Aadd( aHelpEng, " blank.                                 ")
Aadd( aHelpEng, "        Use the <F3> key to choose.                ") 
PutSx1( "TMR530","05","Veiculo De ?","¿De Vehiculo ?","From Vehicle ?","mv_ch5","C",8,0,0,;
        "G","","DA3","","","mv_par05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o codigo do veiculo até o qual  ")
Aadd( aHelpPor, "se deseja imprimir o relatório. Caso    ")
Aadd( aHelpPor, "queira imprimir todos os veículos,      ")
Aadd( aHelpPor, "preencha esse campo com  'ZZZZZZZZ'.    ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ") 
Aadd( aHelpSpa, "Informe el codigo del vehiculo hasta el ") 
Aadd( aHelpSpa, "que se quiere imprimir el informe. Si se") 
Aadd( aHelpSpa, " quiere imprimir todos los vehiculos,   ")
Aadd( aHelpSpa, "llene este campo con 'ZZZZZZZZ'.        ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")    
Aadd( aHelpEng, "Enter with an vehicle code to which you ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, " print all vehicles, complete this field")
Aadd( aHelpEng, "  with 'ZZZZZZZZ'.                      ")       
Aadd( aHelpEng, "   Use the <F3> key to choose.          ") 
PutSx1( "TMR530","06","Veiculo Ate ?","¿A Vehiculo ?","To Vehicle ?","mv_ch6","C",8,0,0,;
        "G","","DA3","","","mv_par06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a filial origem a partir do qual")
Aadd( aHelpPor, " se deseja imprimir o relatório. Caso   ")
Aadd( aHelpPor, "queira imprimir todas as filiais, deixe ")
Aadd( aHelpPor, "esse campo em branco.                   ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ") 
Aadd( aHelpSpa, "Informe la sucursal origen a contar del ") 
Aadd( aHelpSpa, "que se quiere imprimir el informe. Si se")
Aadd( aHelpSpa, "quiere imprimir todas las sucursales,   ")
Aadd( aHelpSpa, "deje  este campo sin llenar.            ")     
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")  
Aadd( aHelpEng, "Enter with an source branch from which  ")  
Aadd( aHelpEng, "you want to print the report.If you want")
Aadd( aHelpEng, "to print all sources, leave this field  ")
Aadd( aHelpEng, "blank.    Use the <F3> key to choose.   ") 
PutSx1( "TMR530","07","Fil.Origem  De ?","¿De Sucursal Origen ?","From Source Branch ?","mv_ch7","C",2,0,0,;
        "G","","DL5","","","mv_par07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a viagem a partir da qual se    ")
Aadd( aHelpPor, " deseja imprimir o relatório. Caso      ")
Aadd( aHelpPor, "queira imprimir todas as viagens, deixe ")        
Aadd( aHelpPor, "esse campo em branco.                   ")
Aadd( aHelpPor, "    Utilize <F3> para escolher.         ")
Aadd( aHelpSpa, "Informe el viaje a contar del que se    ") 
Aadd( aHelpSpa, "quiere imprimir el informe. Si se quiere")
Aadd( aHelpSpa, "imprimir todos los viajes, deje este    ")     
Aadd( aHelpSpa, "campo sin llenar.                       ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")    
Aadd( aHelpEng, "Enter with an trip from which you want  ")  
Aadd( aHelpEng, "to print the report.If you want to print")  
Aadd( aHelpEng, " all sources, leave this field blank.   ")
Aadd( aHelpEng, "   Use the <F3> key to choose.          ") 
PutSx1( "TMR530","08","Viagem De ?","¿De Viaje ?","From Trip ?","mv_ch8","C",6,0,0,"G","","","","",;
        "mv_par08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a filial origem até o qual se   ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira")
Aadd( aHelpPor, "  imprimir todas as filiais, preencha   ")  
Aadd( aHelpPor, " esse campo com  'ZZ'.                  ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ") 
Aadd( aHelpSpa, "Informe la sucursal origen hasta el que ") 
Aadd( aHelpSpa, "se quiere imprimir el informe. Si se    ") 
Aadd( aHelpSpa, "quiere imprimir todas las sucursales,   ")      
Aadd( aHelpSpa, "llene este campo con 'ZZ'.              ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an source branch to which you")  
Aadd( aHelpEng, " want to print the report.If you want to") 
Aadd( aHelpEng, " print all sources, complete this field ")
Aadd( aHelpEng, " with 'ZZ'.                             ")
Aadd( aHelpEng, "    Use the <F3> key to choose.         ") 
PutSx1( "TMR530","09","Fil. Origem  Ate ?","¿A Sucursal Origen ?","To Source Branch ?","mv_ch9","C",2,0,0,;
        "G","","DL5","","","mv_par09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a viagem até o qual se deseja   ")
Aadd( aHelpPor, "imprimir o relatório. Caso queira       ")
Aadd( aHelpPor, "imprimir todas as viagens, preencha esse")
Aadd( aHelpPor, " campo com  'ZZZZZZ'.                   ")
Aadd( aHelpPor, "   Utilize <F3> para escolher.          ") 
Aadd( aHelpSpa, "Informe el viaje hasta el que se quiere ") 
Aadd( aHelpSpa, "imprimir el informe. Si se quiere       ") 
Aadd( aHelpSpa, "imprimir todos los viajes, llene este   ")      
Aadd( aHelpSpa, "campo con 'ZZZZZZ'.                     ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an trip to which you want to ")  
Aadd( aHelpEng, "print the report. If you want to print  ") 
Aadd( aHelpEng, "all trips, complete  this field with    ")
Aadd( aHelpEng, "'ZZZZZZ'.                               ")
Aadd( aHelpEng, "  Use the <F3> key to choose.           ") 
PutSx1( "TMR530","10","Viagem Ate ?","¿A Viaje ?","To Trip ?","mv_cha","C",6,0,0,;
        "G","","","","","mv_par10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a conta a partir da qual se     ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira")
Aadd( aHelpPor, " imprimir todas as contas, deixe esse   ") 
Aadd( aHelpPor, " campo em branco.                       ")
Aadd( aHelpPor, "     Utilize <F3> para escolher.        ")
Aadd( aHelpSpa, "Informe la cuenta a contar de la que    ") 
Aadd( aHelpSpa, "desea imprimir el informe. Si desea     ")     
Aadd( aHelpSpa, "imprimir todas las cuentas, deje este   ")     
Aadd( aHelpSpa, "campo sin llenar.                       ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")     
Aadd( aHelpEng, "Enter the account from which you want to")
Aadd( aHelpEng, "  print the report. If you want to print")
Aadd( aHelpEng, "all accounts, leave this field blank.   ")
Aadd( aHelpEng, " Use the <F3> key to choose.            ")
PutSx1( "TMR530","11","Conta Contabil De ?","¿De Cuenta Contable ?","From Ledger Account ?","mv_chb","C",20,0,0,;
        "G","","CT1","003","","mv_par11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a conta até qual se deseja      ")
Aadd( aHelpPor, "imprimir o relatório. Caso queira       ")
Aadd( aHelpPor, "imprimir todas as contas preencha com   ")     
Aadd( aHelpPor, "'ZZZZZZZZZZZZZZZZZZZZ'.                 ")
Aadd( aHelpPor, " Utilize <F3> para escolher.            ") 
Aadd( aHelpSpa, "Informe la cuenta hasta la que se quiere") 
Aadd( aHelpSpa, " imprimir el informe. Si desea imprimir ")     
Aadd( aHelpSpa, "todas las cuentas informe               ")   
Aadd( aHelpSpa, "'ZZZZZZZZZZZZZZZZZZZZ'.                 ") 
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")     
Aadd( aHelpEng, "Enter the account to which you want to  ")
Aadd( aHelpEng, "print the report. If you want to print  ")
Aadd( aHelpEng, "all accounts,complete with         	   ")  
Aadd( aHelpEng, "'ZZZZZZZZZZZZZZZZZZZZ'.               	")
Aadd( aHelpEng, "  Use the <F3> key to choose.           ")
PutSx1( "TMR530","12","Conta Contabil Ate ?","¿A Cuenta Contable ?","To Ledger Account ?","mv_chc","C",20,0,0,;
        "G","","CT1","003","","mv_par12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o centro de custo  a partir do  ")
Aadd( aHelpPor, "qual se deseja imprimir o relatório.Caso")
Aadd( aHelpPor, " queira imprimir todos os centro de     ")
Aadd( aHelpPor, "custos, deixe esse campo em branco.     ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ")
Aadd( aHelpSpa, "Informe el centro de costo a contar del ") 
Aadd( aHelpSpa, "que se quiere imprimir el informe. Si se")     
Aadd( aHelpSpa, "quiere imprimir todos los centros de    ")     
Aadd( aHelpSpa, "costo, deje este campo sin llenar.      ")
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")     
Aadd( aHelpEng, "Enter the cost center from which you    ")
Aadd( aHelpEng, "want to print the report. If you want to")
Aadd( aHelpEng, " print all cost centers,leave this field")
Aadd( aHelpEng, " blank.   Use the <F3> key to choose.   ") 
PutSx1( "TMR530","13","Centro de Custo De ?","¿De Centro de Costo ?","From Cost Center ?","mv_chd","C",09,0,0,;
        "G","","CTT","004","","mv_par13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o centro de custo até o qual se ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira") 
Aadd( aHelpPor, " imprimir todos os centro de custos,    ")
Aadd( aHelpPor, "preencha esse campo com 'ZZZZZZZZZ'.    ") 
Aadd( aHelpPor, "      Utilize <F3> para escolher.       ")
Aadd( aHelpSpa, "Informe el centro de costo final hasta  ") 
Aadd( aHelpSpa, "el que se   quiere imprimir el informe. ")     
Aadd( aHelpSpa, "Si se quiere imprimir todos los centros ")     
Aadd( aHelpSpa, "de costo, llene este campo con          ")
Aadd( aHelpSpa, "'ZZZZZZZZZZ'. 									")     
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")
Aadd( aHelpEng, "Enter the final cost center to which you")
Aadd( aHelpEng, " want to print the report.If you want to")
Aadd( aHelpEng, " print all cost centers, complete this  ")
Aadd( aHelpEng, "field with 'ZZZZZZZZZ'.                 ")
Aadd( aHelpEng, "  Use the <F3> key to choose.           ") 
PutSx1( "TMR530","14","Centro de Custo Ate ?","¿A Centro de Costo ?","To Cost Center ?","mv_che","C",09,0,0,;
        "G","","CTT","004","","mv_par14","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o proprietario a partir do qual ")
Aadd( aHelpPor, " se deseja imprimir o relatório. Caso   ")
Aadd( aHelpPor, "queira imprimir tods os proprietarios,  ")
Aadd( aHelpPor, "deixe esse campo em branco.             ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ") 
Aadd( aHelpSpa, "Informe el propietario a contar del que ") 
Aadd( aHelpSpa, "se quiere imprimir el informe. Si se    ")
Aadd( aHelpSpa, "quiere imprimir todos los propietarios, ")
Aadd( aHelpSpa, "deje este campo sin llenar.             ")     
Aadd( aHelpSpa, "  Pulse la tecla <F3> para seleccionar. ")  
Aadd( aHelpEng, "Enter with an owner from which you want ")  
Aadd( aHelpEng, "to print the report.If you want to print")
Aadd( aHelpEng, " all owners, leave this field blank.    ")
Aadd( aHelpEng, "       Use the <F3> key to choose.      ") 
PutSx1( "TMR530","15","Proprietário De ?","¿De Propietario  ?","From owner ?","mv_chf","C",6,0,0,;
        "G","","FOR","","","mv_par15","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  



aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a loja a partir da qual se      ")
Aadd( aHelpPor, " deseja imprimir o relatório. Caso      ")
Aadd( aHelpPor, "queira imprimir todas as lojas, deixe   ")        
Aadd( aHelpPor, "esse campo em branco.                   ")
Aadd( aHelpPor, "    Utilize <F3> para escolher.         ")
Aadd( aHelpSpa, "Informe la tienda a contar del que se   ") 
Aadd( aHelpSpa, "quiere imprimir el informe. Si se quiere")
Aadd( aHelpSpa, "imprimir todas las tiendas, deje este   ")     
Aadd( aHelpSpa, "campo sin llenar.                       ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")    
Aadd( aHelpEng, "Enter with an unit from which you want  ")  
Aadd( aHelpEng, "to print the report.If you want to print")  
Aadd( aHelpEng, " all units, leave this field blank.   ")
Aadd( aHelpEng, "   Use the <F3> key to choose.          ") 
PutSx1( "TMR530","16","Loja De ?","¿De Tda. ?","From unit ?","mv_chg","C",2,0,0,"G","","","","",;
        "mv_par16","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  

 

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe o proprietario até o qual se    ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira")
Aadd( aHelpPor, " imprimir todas os proprietarios,       ")  
Aadd( aHelpPor, "preencha esse campo com  'ZZ'.          ")
Aadd( aHelpPor, "  Utilize <F3> para escolher.           ") 
Aadd( aHelpSpa, "Informe el propietario hasta el que se  ") 
Aadd( aHelpSpa, "quiere imprimir el informe. Si se       ") 
Aadd( aHelpSpa, "quiere imprimir todos los propietarios, ")      
Aadd( aHelpSpa, "llene este campo con 'ZZ'.              ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an owner to which you want to")  
Aadd( aHelpEng, " print the report.If you want to print  ") 
Aadd( aHelpEng, "all owners,complete this field with 'ZZ'")
Aadd( aHelpEng, "    Use the <F3> key to choose.         ") 
PutSx1( "TMR530","17","Proprietário  Ate ?","¿A Propietario ?","To owner ?","mv_chh","C",6,0,0,"G","","FOR",;
        "","","mv_par17","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  



aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Informe a loja até o qual se deseja     ")
Aadd( aHelpPor, "imprimir o relatório. Caso queira       ")
Aadd( aHelpPor, "imprimir todas as lojas, preencha esse  ")
Aadd( aHelpPor, " campo com  'ZZ'.                       ")
Aadd( aHelpPor, "   Utilize <F3> para escolher.          ") 
Aadd( aHelpSpa, "Informe la tienda hasta el que se queire") 
Aadd( aHelpSpa, "imprimir el informe. Si se quiere       ") 
Aadd( aHelpSpa, "imprimir todas las tiendas, llene este  ")      
Aadd( aHelpSpa, "campo con 'ZZ'.                         ")
Aadd( aHelpSpa, " Pulse la tecla <F3> para seleccionar.  ")  
Aadd( aHelpEng, "Enter with an unit to which you want to ")  
Aadd( aHelpEng, "print the report. If you want to print  ") 
Aadd( aHelpEng, "all units, complete  this field with    ")
Aadd( aHelpEng, "'ZZ'.                                   ")
Aadd( aHelpEng, "  Use the <F3> key to choose.           ") 
PutSx1( "TMR530","18","Loja Até ?","¿A Tda.  ?","To unit ?","mv_chi","C",2,0,0,"G","","","",;
        "","mv_par18","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  


aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Selecione o campo para totalização do   ") 
Aadd( aHelpPor, "relatorio.                              ")
Aadd( aHelpSpa, "Seleccione el campo para totalizacion   ") 
Aadd( aHelpSpa, "del informe.										")
Aadd( aHelpEng, "Enter the field for  the report total.  ")
PutSx1( "TMR530", "19","Total por?","¿Total por ?"	,"By Total ?"		,"mv_chj","N",1,0,1,"C",;
        ""," ","","","mv_par19","Despesa","Gasto","expenses","","Veiculo","Vehiculo","vehicle",;
        "Viagem","Viaje","Trip","Conta Contabil","Cuenta Contable","Ledger Account","Proprietario",;
        "Propietario","Owner",aHelpPor,aHelpEng,aHelpSpa) 
        

Aadd( aHelpPor, "Informe a data de baixa a partir da qual")
Aadd( aHelpPor, "se deseja imprimir o relatório. Caso    ")
Aadd( aHelpPor, "queira imprimir todas as datas, deixe   ")
Aadd( aHelpPor, "esse campo em branco.                   ")
Aadd( aHelpSpa, "Informe la fecha de cancelacion a contar")
Aadd( aHelpSpa, " de la que se quiere imprimir el informe")
Aadd( aHelpSpa, " Si se quiere imprimir todas las datas, ")     
Aadd( aHelpSpa, "deje este campo sin llenar.             ")
Aadd( aHelpEng, "Enter the posting date from which you   ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, " print all dates,leave this field blank.")
PutSx1( "TMR530","20","Data Baixa De ?","¿De Fecha Cancelacion ?","From Posting Date ?","mv_chk","D",8,0,0,"G",;
        "","","","","mv_par20","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)  
  
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}    
Aadd( aHelpPor, "Informe a data de baixa até a qual se   ")
Aadd( aHelpPor, "deseja imprimir o relatório. Caso queira")
Aadd( aHelpPor, " imprimir todas as datas, preencha esse ")
Aadd( aHelpPor, "campo com uma data superior.            ")
Aadd( aHelpSpa, "Informe la fecha de la cancelacion hasta") 
Aadd( aHelpSpa, " el que se quiere imprimir el informe.  ") 
Aadd( aHelpSpa, "Si se quiere imprimir todas las fechas, ")        
Aadd( aHelpSpa, "llene este campo con una fecha superior.")     
Aadd( aHelpEng, "Enter the posting date to which you     ")  
Aadd( aHelpEng, "want to print the report. If you want to") 
Aadd( aHelpEng, "  print all dates complete.             ") 
PutSx1( "TMR530","21","Data Baixa Ate ?","¿A Fecha Cancelacion ?","To Posting Date ?","mv_chl","D",8,0,0,"G",;
        "","","","","mv_par21","","","","","","","","","","","","","","","","",;
        aHelpPor,aHelpEng,aHelpSpa)        
        
        
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd( aHelpPor, "Selecione o status do movimento.        ") 
Aadd( aHelpSpa, "Elija el status del movimiento.         ") 
Aadd( aHelpEng, "Enter the movement status.              ")
PutSx1( "TMR530", "22","Status Movmto.?","¿Status Movto. ?"	,"Movto. Status ?"		,"mv_chm","N",1,0,0,"C",;
        ""," ","","","mv_par22","Em aberto","En Abierto","Open","","Baixado","Cancelacion","Posting",;
        "Ambos","Ambos","Both","","","","","","",aHelpPor,aHelpEng,aHelpSpa) 
                
        
RestArea(aArea)
Return (Nil)

#INCLUDE "TMSR400.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR400  ³ Autor ³ Eduardo de Souza      ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Contas Correntes de Carreteiro                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR400()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR400R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oProp
Local oVeiculo
Local oViagem
Local oDespAb
Local oBreak
Local oTotaliz
Local aOrdem     := {}
Local aRet       := {}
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
oReport:= TReport():New("TMSR400",STR0019,"TMR400", {|oReport| ReportPrint(oReport,cAliasQry)},STR0020) // "Contas Correntes de Carreteiro" ### "Emite as Contas Correntes de Carreteiro conforme os parametros informados"
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Servico de Transp. ? Coleta/Transp./Entrega/Todos ³
//³ mv_par02 - Periodo De         ?                              ³
//³ mv_par03 - Periodo Ate        ?                              ³
//³ mv_par04 - Proprietario De    ?                              ³
//³ mv_par05 - Loja De            ?                              ³
//³ mv_par06 - Proprietario Ate   ?                              ³
//³ mv_par07 - Loja Ate           ?                              ³	 
//³ mv_par08 - Contrato Gerado    ? (Sim/Nao/Ambos)              ³	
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
Aadd( aOrdem, STR0021 ) // "Proprietário + Veículo"

oProp := TRSection():New(oReport,STR0022,{"DTR","SA2"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Proprietário"
oProp:SetTotalInLine(.F.)
TRCell():New(oProp,"DTR_CODFOR","DTR",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProp,"DTR_LOJFOR","DTR",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oProp,"A2_NOME"   ,"DTR",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oVeiculo := TRSection():New(oProp,STR0023,{"DTR","DA3"},,/*Campos do SX3*/,/*Campos do SIX*/) // "Veículo"
oVeiculo:SetTotalInLine(.F.)
oVeiculo:SetTotalText(STR0024) // "Total Previsto para o veículo"
TRCell():New(oVeiculo,"DTR_CODVEI","DTR",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_PLACA" ,"DA3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_DESC"  ,"DA3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oViagem := TRSection():New(oVeiculo,STR0026,{"DTQ","DTR","DTY","DA8","SDG","DT7"},,/*Campos do SX3*/,/*Campos do SIX*/) // "Veículo"
oViagem:SetTotalInLine(.F.)
TRCell():New(oViagem,"DTQ_FILORI","DTQ",STR0025,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_VIAGEM","DTQ",STR0026,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_DATGER","DTQ",STR0027,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_DATENC","DTQ",STR0028,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTY_NUMCTC","DTY",STR0029,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_ROTA"  ,"DTQ",STR0030,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DA8_DESC"  ,"DA8",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTR_VALFRE","DTR",STR0032,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| Iif(Len(aRet:= TMSCalFrePag((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DA3_COD,{},.F.))>0,aRet[1][3],0) })
TRCell():New(oViagem,"DTR_VALPDG","DTR",STR0033,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DG_VALCOB" ,"SDG",STR0034,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DT7_DESCRI","DT7",STR0031,/*Picture*/,20         ,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DG_TOTAL"  ,"   ",STR0035,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| TMR400Sd((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DTR_VALPDG,(cAliasQry)->DG_VALCOB,oViagem) } )

oBreak := TRBreak():New(oViagem,oViagem:Cell("DTQ_VIAGEM"),STR0036,.F.) // "Total da Viagem"
TRFunction():New(oViagem:Cell("DG_VALCOB"),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oViagem:Cell("DG_TOTAL" ),/*cId*/,"SUM",oBreak,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oTotaliz:= TRFunction():New(oViagem:Cell("DTR_VALFRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oVeiculo)
oTotaliz:SetCondition({ || TMR400Tot((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM+"1") })

oTotaliz:= TRFunction():New(oViagem:Cell("DTR_VALPDG"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oVeiculo)
oTotaliz:SetCondition({ || TMR400Tot((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM+"2") })

TRFunction():New(oViagem:Cell("DG_VALCOB" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oVeiculo)
TRFunction():New(oViagem:Cell("DG_TOTAL"  ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/,oVeiculo)

oDespAb := TRSection():New(oReport,STR0037,{"SDG","DT7"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Proprietário"
oDespAb:SetTotalInLine(.F.)
oDespAb:SetTotalText(STR0038) // "Total de Despesas em Aberto"
TRCell():New(oDespAb,"DG_EMISSAO","SDG",STR0039,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDespAb,"DG_DATVENC","SDG",STR0040,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDespAb,"DT7_DESCRI","DT7",STR0031,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDespAb,"DG_VALCOB" ,"SDG",STR0041,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oDespAb:Cell("DG_VALCOB" ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,.F./*lEndReport*/,/*lEndPage*/)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cQuery     := ""
Local cCodFor    := ""
Local cLojFor    := ""
Local cFilOri    := ""
Local cViagem    := ""
Local cAliasQry2 := GetNextAlias()
Local cJoin	 	 := ""
Private cCodVei  := ""

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cQuery := "%"
If mv_par01 == 1  //-- Coleta
   cQuery += "  AND DTQ_SERTMS = '"+StrZero(1, Len(DTQ->DTQ_SERTMS))+ "'"
ElseIf mv_par01 == 2  //-- Transporte
   cQuery += "  AND DTQ_SERTMS = '"+StrZero(2, Len(DTQ->DTQ_SERTMS))+ "'"
ElseIf mv_par01 == 3  //-- Entrega                                 
   cQuery += "  AND DTQ_SERTMS = '"+StrZero(3, Len(DTQ->DTQ_SERTMS))+ "'"
EndIf	         
cQuery += "%"

cJoin := "% AND DG_FILORI = DTQ_FILORI AND DG_VIAGEM = DTQ_VIAGEM%"

BeginSql Alias cAliasQry
	SELECT DTQ_FILORI, DTQ_VIAGEM, DTQ_DATGER, DTQ_DATENC, DTQ_ROTA, DTR_CODVEI, DTR_VALFRE, DTR_VALPDG, DA3_CODFOR, DA3_LOJFOR, DA3_COD, DA3_PLACA, DA3_DESC, A2_NOME, DTY_NUMCTC  , DTR_CODFOR, DTR_LOJFOR,
			 DG_EMISSAO, DG_DATVENC, DG_VALCOB, DT7_DESCRI, DA8_DESC, A2_FILIAL
		FROM %table:DTQ% DTQ   
		JOIN %table:DTR% DTR
			ON  DTR_FILIAL = %xFilial:DTR%
			AND DTR_FILORI = DTQ_FILORI   
			AND DTR_VIAGEM = DTQ_VIAGEM   
			AND DTR.%NotDel%
		JOIN %table:DA3% DA3
			ON  DA3_FILIAL = %xFilial:DA3%
			AND DA3_COD    = DTR_CODVEI   
			AND DA3_FROVEI <> %Exp:StrZero(1,Len(DA3->DA3_FROVEI))%
			AND DA3.%NotDel%
		JOIN %table:SA2% SA2
			ON  A2_FILIAL = %xFilial:SA2%
			AND A2_COD    = DTR_CODFOR   
			AND A2_LOJA   = DTR_LOJFOR   
			AND SA2.%NotDel%
		JOIN %table:DA8% DA8
			ON DA8_FILIAL = %xFilial:DA8%
			AND DA8_COD = DTQ_ROTA
			AND DA8_ATIVO = %Exp:StrZero(1,Len(DA8->DA8_ATIVO))%
			AND DA8.%NotDel%
		LEFT JOIN %table:DTY% DTY 
			ON   DTY_FILIAL = %xFilial:DTY%
			AND DTY_FILORI = DTQ_FILORI   
			AND DTY_VIAGEM = DTQ_VIAGEM   
			AND DTY.%NotDel%
		LEFT JOIN %table:SDG% SDG
			ON DG_FILIAL = %xFilial:SDG%
			%Exp:cJoin%
			AND DG_CODVEI = DTR_CODVEI
			AND DG_STATUS = %Exp:StrZero(3,Len(SDG->DG_STATUS))%
			AND SDG.%NotDel%
		LEFT JOIN %table:DT7% DT7
			ON DT7_FILIAL = %xFilial:DT7%
			AND DT7_CODDES = DG_CODDES
			AND DT7.%NotDel%
		WHERE DTQ_FILIAL  = %xFilial:DTQ%
			AND DTQ_STATUS = %Exp:StrZero(3,Len(DTQ->DTQ_STATUS))%
			AND DTQ_DATENC BETWEEN %Exp:DTOS(mv_par02)% AND %Exp:DTOS(mv_par03)%
			AND DTR_CODFOR BETWEEN %Exp:mv_par04% AND %Exp:mv_par06%
			AND DTR_LOJFOR BETWEEN %Exp:mv_par05% AND %Exp:mv_par07%
			AND DTQ.%NotDel%
			%Exp:cQuery%
	ORDER BY A2_FILIAL, A2_NOME, DTR_CODFOR, DTR_LOJFOR, DTR_CODVEI, DTQ_FILORI, DTQ_VIAGEM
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

Begin Report Query oReport:Section(2)

//-- Verifica os adiantamentos com status 'Em Aberto' / 'Baixados Parcialmente'
BeginSql Alias cAliasQry2
	SELECT DG_EMISSAO, DG_DATVENC, DG_VALCOB, DT7_DESCRI
		FROM %table:SDG% SDG
		JOIN %table:DT7% DT7
			ON DT7_FILIAL = %xFilial:DT7%
			AND DT7_CODDES = DG_CODDES
			AND DT7.%NotDel%
		WHERE DG_FILIAL = %xFilial:SDG%
			AND DG_CODVEI = %report_param:cCodVei%
			AND ( DG_STATUS = %Exp:StrZero(1,Len(SDG->DG_STATUS))%
				OR DG_STATUS = %Exp:StrZero(2,Len(SDG->DG_STATUS))% )
			AND SDG.%NotDel%
EndSql 

End Report Query oReport:Section(2)

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTR_CODFOR + (cAliasQry)->DTR_LOJFOR == cParam },{ || (cAliasQry)->DTR_CODFOR + (cAliasQry)->DTR_LOJFOR })
oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DTR_CODVEI == cParam },{ || (cAliasQry)->DTR_CODVEI })

//-- Inicio da impressao do fluxo do relatório
oReport:SetMeter(DTR->(LastRec()))

DbSelectArea(cAliasQry)
While !oReport:Cancel() .And. !(cAliasQry)->(Eof())
	cCodFor := (cAliasQry)->DTR_CODFOR
	cLojFor := (cAliasQry)->DTR_LOJFOR
	//-- Impressao da secao Proprietario
	oReport:Section(1):Init()
	oReport:Section(1):PrintLine()
	While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DTR_CODFOR == cCodFor .And. ;
													(cAliasQry)->DTR_LOJFOR == cLojFor
		cCodVei := (cAliasQry)->DTR_CODVEI
		cFilOri := ''
		cViagem := ''
		oReport:Section(1):Section(1):Init()
		oReport:Section(1):Section(1):PrintLine()
		oReport:Section(1):Section(1):Section(1):Init()
		While !(cAliasQry)->(Eof()) .And. 	(cAliasQry)->DTR_CODFOR == cCodFor .And. ;
														(cAliasQry)->DTR_LOJFOR == cLojFor .And. ;
														(cAliasQry)->DTR_CODVEI == cCodVei
			If cFilOri + cViagem == (cAliasQry)->DTQ_FILORI + (cAliasQry)->DTQ_VIAGEM
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_FILORI"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_VIAGEM"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATGER"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATENC"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTY_NUMCTC"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_ROTA"  ):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DA8_DESC"  ):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTR_VALFRE"):Hide()
				oReport:Section(1):Section(1):Section(1):Cell("DTR_VALPDG"):Hide()
			Else
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_FILORI"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_VIAGEM"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATGER"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATENC"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTY_NUMCTC"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTQ_ROTA"  ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DA8_DESC"  ):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTR_VALFRE"):Show()
				oReport:Section(1):Section(1):Section(1):Cell("DTR_VALPDG"):Show()
			EndIf
			oReport:Section(1):Section(1):Section(1):Cell("DG_TOTAL"):Hide()
			cFilOri := (cAliasQry)->DTQ_FILORI
			cViagem := (cAliasQry)->DTQ_VIAGEM
			oReport:Section(1):Section(1):Section(1):PrintLine()
			(cAliasQry)->(DbSkip())
		EndDo
		oReport:Section(1):Section(1):Section(1):Cell("DTQ_FILORI"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTQ_VIAGEM"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATGER"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTQ_DATENC"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTY_NUMCTC"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTQ_ROTA"  ):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DA8_DESC"  ):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTR_VALFRE"):Show()
		oReport:Section(1):Section(1):Section(1):Cell("DTR_VALPDG"):Show()
		oReport:Section(1):Section(1):Section(1):Finish()
		oReport:Section(1):Section(1):Finish()

		//-- Despesas em aberto
		oReport:Section(2):ExecSql()
		If !(cAliasQry2)->(Eof())
			oReport:SkipLine(2)
			oReport:Section(2):Init()
			While (cAliasQry2)->(!Eof())
				oReport:Section(2):PrintLine()
				(cAliasQry2)->(DbSkip())
			EndDo
			oReport:Section(2):Finish()
		EndIf

	EndDo
	oReport:Section(1):Finish()
EndDo													

//-- Zera a variavel controladora do totalizador da viagem
TMR400Tot(,,.T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR400Tot ³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao do totalizador da viagem                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Origem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR400Tot(cFilOri,cViagem,lZera)

Static aViagem := {}
Local lRet := .F.
Default lZera := .F.

If lZera
	aViagem := {}
ElseIf Ascan( aViagem, { |x| x[1]+x[2] == cFilOri + cViagem } ) == 0
	Aadd( aViagem, { cFilOri, cViagem } )
	lRet := .T.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMR400Sd  ³ Autor ³Eduardo de Souza       ³ Data ³ 23/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Saldo a Receber                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Filial Origem                                        ³±±
±±³          ³ExpC2: Viagem                                               ³±±
±±³          ³ExpN1: Valor do Pedagio                                     ³±±
±±³          ³ExpN2: Valor da Despesas                                    ³±±
±±³          ³ExpA1: Frete Previsto                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR400                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMR400Sd(cFilOri,cViagem,nValPdg,nValCob,oViagem)

Static nSaldo := 0
Static cVge   := ''
Local nValFre := oViagem:Cell("DTR_VALFRE"):UPRINT

If cFilOri + cViagem == cVge
	nSaldo := -nValCob
Else
	nSaldo := nValFre + nValPdg - nValCob
EndIf
cVge := cFilOri + cViagem

Return nSaldo

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR400R3 ³ Autor ³ Patricia A. Salomao   ³ Data ³02/09/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Contas Correntes de Carreteiro                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR400R3()      			                   	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum         				     	               		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL            				     	               		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGATMS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR400R3()

Local wnrel   := "TMSR400"	
Local cDesc1  := STR0001 //"Contas Correntes de Carreteiro"
Local cDesc2  := STR0002 //"Emite as Contas Correntes de Carreteiro,"
Local cDesc3  := STR0003 //"conforme os parametros informados"
Local Tamanho := "G" 
Local cAlias  := "DTQ" 	
Local Titulo  := STR0001 //"Contas Correntes de Carreteiro"
Local lEnd    := .F.	//'Controle de cancelamento do relatorio'

Private cPerg   := "TMR400"
Private aReturn := { STR0004, 1, STR0005, 1, 2, 1, '', 1 }  //'Zebrado'###'Administracao'
Private nLastKey:= 0  //' Controla o cancelamento da SetPrint e SetDefault'Private cPerg   := "TMR370"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Servico de Transp. ? Coleta/Transp./Entrega/Todos ³
//³ mv_par02 - Periodo De         ?                              ³
//³ mv_par03 - Periodo Ate        ?                              ³
//³ mv_par04 - Proprietario De    ?                              ³
//³ mv_par05 - Loja De            ?                              ³
//³ mv_par06 - Proprietario Ate   ?                              ³
//³ mv_par07 - Loja Ate           ?                              ³	 
//³ mv_par08 - Contrato Gerado    ? (Sim/Nao/Ambos)              ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cAlias,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey = 27
	DbClearFilter()
	Return
Endif

SetDefault(aReturn,cAlias)

If nLastKey = 27
	DbClearFilter()
	Return
Endif

RptStatus({|lEnd| TMSR400Imp(@lEnd,wnRel,cAlias,titulo,Tamanho)},titulo)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR400Imp³ Autor ³Patricia A. Salomao    ³ Data ³02/09/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime a Conta Corrente dos Carreteiros                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - Variavel de controle para cancelamento do relatorio ³±±
±±³          ³ExpC1 - Nome do Arquivo (TMSR400)                           ³±±
±±³          ³ExpC2 - Alias utilizado na Filtragem (DTQ)                  ³±±
±±³          ³ExpC3 - Titulo do Relatorio                                 ³±±
±±³          ³ExpN1 - Tamanho do Relatorio (G)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR400                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR400Imp(lEnd,wnRel,cAlias,titulo,Tamanho)

Local cbtxt     := Space(10)
Local cQuery    := ''
Local cAliasNew := ''
Local cDescRota := ''
Local cCodFor   := ''
Local cLojFor   := ''
Local cCodVei   := '' 
Local cbcont    := 0 
Local nValFrete := 0
Local nTipo     := 0
Local nTotFrete := 0
Local	nTotPedag := 0
Local nTotValAdi:= 0
Local nTotBxAdi := 0
Local nTotAbAdi := 0
Local nSaldoRec := 0
Local nTotSalRec:= 0
Local aMsgErr   := {}
Local aAdtoAbVge:= {}
Local aAdtoBxVge:= {}
Local aRet      := {}
Local aTamValFre:= {}
Local aTamValPdg:= {}
Local bWhile    := {||.T.}
Local lMsgErr   := .F.
Local lFornDTR  := DTR->(FieldPos('DTR_CODFOR')) > 0 .And. DTR->(FieldPos('DTR_LOJFOR')) > 0 
Local nCntFor

Private m_pag  := 1
Private Cabec1 := ''
Private Cabec2 := ''
Private li     := 80
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo    := IIF(aReturn[4]==1,15,18)
aTamValFre:= TamSX3("DTR_VALFRE")
aTamValPdg:= TamSX3("DTR_VALPDG")

                   
Cabec1 := STR0007 //"VIAGEM      DT.GERA    DT.ENC.    No.CONTRATO   ROTA                             FRETE PREVISTO          PEDAGIO       ADIANTAMENTO    DESC. ADIANTAMENTO              SALDO A RECEBER"
//                   XX XXXXXX   99/99/99   99/99/99   XXXXXX        XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   999,999,999.99    999,999,999.99    999,999,999.99    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  999,999,999.99
//                             1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//                   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
             
cAliasNew := GetNextAlias()                 

cQuery := "SELECT DTQ_FILORI, DTQ_VIAGEM, DTQ_DATGER, DTQ_DATENC, DTQ_ROTA, DTR_CODVEI, DTR_VALFRE, DTR_VALPDG, " 
cQuery += "DA3_CODFOR, DA3_LOJFOR, DA3_COD, DA3_PLACA, DA3_DESC, A2_NOME, DTY_NUMCTC "  
If lFornDTR
	cQuery += " , DTR_CODFOR, DTR_LOJFOR "   
EndIf	
cQuery += " FROM "
cQuery += RetSqlName("DTR")  + " " + "DTR"  + " ,"	
cQuery += RetSqlName("DA3")  + " " + "DA3"  + " ,"	
cQuery += RetSqlName("SA2")  + " " + "SA2"  + " ,"	
cQuery += RetSqlName(cAlias) + " " + cAlias + "  "

cQuery += " LEFT JOIN " + RetSqlName("DTY")+" DTY ON "
cQuery += "  DTY.DTY_FILIAL = '"+xFilial('DTY')+"'"
cQuery += "  AND DTY.DTY_FILORI = DTQ_FILORI "
cQuery += "  AND DTY.DTY_VIAGEM = DTQ_VIAGEM "
cQuery += "  AND DTY.D_E_L_E_T_ = ' ' "   		
   
cQuery += "WHERE DTQ_FILIAL  = '"+xFilial('DTQ')+"'"
cQuery += "  AND DTQ.DTQ_STATUS ='" +StrZero(3, Len(DTQ->DTQ_STATUS))   + "'"		
cQuery += "  AND DTQ.DTQ_DATENC BETWEEN '" + DTOS(mv_par02) + "'AND'" + DTOS(mv_par03) + "'"
If mv_par01 == 1  //-- Coleta
   cQuery += "  AND DTQ.DTQ_SERTMS = '"+StrZero(1, Len(DTQ->DTQ_SERTMS))+ "'"
ElseIf mv_par01 == 2  //-- Transporte
   cQuery += "  AND DTQ.DTQ_SERTMS = '"+StrZero(2, Len(DTQ->DTQ_SERTMS))+ "'"
ElseIf mv_par01 == 3  //-- Entrega                                 
   cQuery += "  AND DTQ.DTQ_SERTMS = '"+StrZero(3, Len(DTQ->DTQ_SERTMS))+ "'"
EndIf	         

cQuery += "  AND DTQ.D_E_L_E_T_ = ' ' "
   
cQuery += "  AND DTR.DTR_FILIAL = '"+xFilial('DTR')+"'"
cQuery += "  AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "  AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
If lFornDTR
	cQuery += "  AND DTR.DTR_CODFOR BETWEEN '" + mv_par04 + "'AND'" + mv_par06 + "'"   
	cQuery += "  AND DTR.DTR_LOJFOR BETWEEN '" + mv_par05 + "'AND'" + mv_par07 + "'"         
EndIf
cQuery += "  AND DTR.D_E_L_E_T_ = ' ' "           
   
cQuery += "  AND DA3.DA3_FILIAL = '"+xFilial('DA3')+"'"                               
cQuery += "  AND DA3.DA3_COD    = DTR.DTR_CODVEI "                                  
If !lFornDTR
	cQuery += "  AND DA3.DA3_CODFOR BETWEEN '" + mv_par04 + "'AND'" + mv_par06 + "'"   
	cQuery += "  AND DA3.DA3_LOJFOR BETWEEN '" + mv_par05 + "'AND'" + mv_par07 + "'"          
EndIf	
cQuery += "  AND DA3.DA3_FROVEI <> '1'"
cQuery += "  AND DA3.D_E_L_E_T_ = ' '"
   
cQuery += "  AND SA2.A2_FILIAL = '"+xFilial('SA2')+"'"           
If lFornDTR
	cQuery += "  AND SA2.A2_COD    = DTR.DTR_CODFOR "    
	cQuery += "  AND SA2.A2_LOJA   = DTR.DTR_LOJFOR "
Else
	cQuery += "  AND SA2.A2_COD    = DA3.DA3_CODFOR "    
	cQuery += "  AND SA2.A2_LOJA   = DA3.DA3_LOJFOR "
EndIf	
cQuery += "  AND SA2.D_E_L_E_T_ = ' '"

If !lFornDTR
	cQuery += "ORDER BY SA2.A2_NOME, DA3.DA3_CODFOR, DA3.DA3_LOJFOR, DTR.DTR_CODVEI "
Else	
	cQuery += "ORDER BY SA2.A2_NOME, DTR.DTR_CODFOR, DTR.DTR_LOJFOR, DTR.DTR_CODVEI "
EndIf
	   
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasNew, .F., .T.)

// Modifica as estruturas da resultante da query
TcSetField(cAliasNew,"DTQ_DATGER","D",8,0)
TcSetField(cAliasNew,"DTQ_DATENC","D",8,0)	                             
TcSetField(cAliasNew,"DTR_VALFRE","N",aTamValFre[1],aTamValFre[2])
TcSetField(cAliasNew,"DTR_VALPDG","N",aTamValPdg[1],aTamValPdg[2])	                             


DbSelectArea(cAliasNew)
dbGoTop()

SetRegua(RecCount())		// Total de Elementos da regua

While !(cAliasNew)->(Eof())

   //-- Listar somente Viagens com Contrato
   If mv_par08 == 1 .And. Empty((cAliasNew)->DTY_NUMCTC)
		(cAliasNew)->(dbSkip())   
		loop
   EndIf
   
   //-- Nao Listar Viagens com Contrato
   If mv_par08 == 2 .And. !Empty((cAliasNew)->DTY_NUMCTC)
		(cAliasNew)->(dbSkip())   
		loop
   EndIf                  
   
   li         := 80
	nTotFrete  := 0
	nTotPedag  := 0   
	nTotValAdi := 0	
	nTotSalRec := 0        
	nValFrete  := 0      
   cCodVei    := (cAliasNew)->DA3_COD    //-- Codigo do Veiculo
	If lFornDTR
	   cCodFor    := (cAliasNew)->DTR_CODFOR //-- Proprietario do Veiculo
	   cLojFor    := (cAliasNew)->DTR_LOJFOR //-- Loja do Proprietario	
	   bWhile     := {||(cAliasNew)->DTR_CODFOR == cCodFor .And. (cAliasNew)->DTR_LOJFOR  == cLojFor .And. (cAliasNew)->DA3_COD  == cCodVei}
	Else
	   cCodFor    := (cAliasNew)->DA3_CODFOR //-- Proprietario do Veiculo
	   cLojFor    := (cAliasNew)->DA3_LOJFOR //-- Loja do Proprietario                                                                      
	   bWhile     := {||(cAliasNew)->DA3_CODFOR == cCodFor .And. (cAliasNew)->DA3_LOJFOR  == cLojFor .And. (cAliasNew)->DA3_COD  == cCodVei}	   
	EndIf   
           
   //-- Imprime o Cabecalho
	ImpCabec(wnrel,Titulo,Tamanho,nTipo,cAliasNew)

   //-- Quebra o relatorio por Proprietario + Veiculo 
   While Eval(bWhile)
	  
   	//-- Imprime o Cabecalho
		ImpCabec(wnrel,Titulo,Tamanho,nTipo,cAliasNew)
		
		IncRegua()
		If lEnd
			li++
			@ PROW()+1,001 PSAY STR0018 //"CANCELADO PELO OPERADOR"
			Exit
		EndIf		
		  
		cDescRota := Posicione('DA8',1,xFilial('DA8')+(cAliasNew)->DTQ_ROTA,'DA8_DESC')		
		        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do Array aRet                              ³
		//³ [1] - Tabela de Frete a Pagar                        ³
		//³ [2] - Tipo da Tabela de Frete                        ³
		//³ [3] - Valor do Frete                                 ³
		//³ [4] - Qtd. de Volumes informada no Reg. de Ocorrencia³				 
		//³ [5] - Peso informado no Reg. de Ocorrencia           ³						 
		//³ [6] - Qtd. de Documentos                             ³								 
		//³ [7] - Qtd. de Diarias                                ³										 
		//³ [8] - Kms Percorridos                                ³												
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					                                                  		
		aRet  := TMSCalFrePag((cAliasNew)->DTQ_FILORI,(cAliasNew)->DTQ_VIAGEM,(cAliasNew)->DA3_COD, aMsgErr, lMsgErr )
      
      If Len(aRet) > 0
			nValFrete := aRet[1][3]      
      EndIf
      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do Array aAdtoBxVge e aAdtoAbVge           ³
		//³ [1] - Emissao da Despesa                             ³
		//³ [2] - Vencimento da Despesa                          ³
		//³ [3] - Valor Cobrado da Despesa                       ³
		//³ [4] - Descricao da Despesa                           ³				
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		aAdtoBxVge := {} //-- Este Array ira' conter os Adiantamentos Baixados
		aAdtoAbVge := {} //-- Este Array ira' conter os Adiantamentos em Aberto / Baixados Parcialmente
		
	   //-- Esta funcao ira' varrer o arquivo SDG (Movimento de Custo) e carregar 
	   //-- os arrays aAdtoBxVge e aAdtoAbVge 
		TMSAdtoViag((cAliasNew)->DTQ_FILORI,(cAliasNew)->DTQ_VIAGEM,(cAliasNew)->DA3_COD,aAdtoBxVge,aAdtoAbVge) 	
		                       		
		//-- Impressao dos campos
		@ li, 000 PSay (cAliasNew)->DTQ_FILORI + " " + (cAliasNew)->DTQ_VIAGEM //-- Filial de Origem + No.Viagem
		@ li, 012 PSay (cAliasNew)->DTQ_DATGER //-- Data de Geracao da Viagem
		@ li, 023 PSay (cAliasNew)->DTQ_DATENC //-- Data de Encerramento da Viagem
		If mv_par08 <> 2 
			@ li, 034 PSay (cAliasNew)->DTY_NUMCTC //-- No. do Contrato de Carreteiro 		
		EndIf
		@ li, 048 PSay cDescRota //-- Descricao da Rota utilizada na Viagem 
		@ li, 081 PSay nValFrete  Picture PesqPict("DTR","DTR_VALFRE")              //-- Valor do Frete Previsto   
		@ li, 099 PSay (cAliasNew)->DTR_VALPDG Picture PesqPict("DTR","DTR_VALPDG") //-- Valor do Pedagio

		//--- Imprime os Adiantamentos Baixados
      nTotBxAdi  := 0
      If Len(aAdtoBxVge) > 0 
			For nCntFor := 1 To Len(aAdtoBxVge)
				@ li, 117 PSay aAdtoBxVge[nCntFor][3] Picture  PesqPict("DTR","DTR_ADIFRE") //-- Valor Cobrado da Despesa
				@ li, 135 PSay aAdtoBxVge[nCntFor][4] //-- Descricao da Despesa
				nTotBxAdi  +=  aAdtoBxVge[nCntFor][3] //-- Totaliza os adiantamentos do Veiculo 'Baixados' 
				li++
			Next	                          
		Else			
		   li++           
		EndIf   
	   
		//-- Saldo a Receber: ( Valor do Frete + Valor do Pedagio ) - Adiantamentos Baixados	
		nSaldoRec := ( nValFrete + (cAliasNew)->DTR_VALPDG ) - nTotBxAdi	                                    
		
		@ li, 000 PSay STR0013  +  (cAliasNew)->DTQ_VIAGEM + " :" //-- "TOTAL VIAGEM "  
		@ li, 117 PSay nTotBxAdi  Picture PesqPict("DTR","DTR_ADIFRE") //-- Imprime o Total dos adiantamentos do Veiculo 'Baixados' 
	   @ li, 167 PSay nSaldoRec  Picture PesqPict("SDG","DG_VALCOB")  //-- Imprime o Saldo a Receber 
		li+=3 

   	//-- Imprime o Cabecalho
		ImpCabec(wnrel,Titulo,Tamanho,nTipo,cAliasNew)
			
		nTotFrete  += nValFrete                //-- Total Geral do Valor do Frete           
		nTotPedag  += (cAliasNew)->DTR_VALPDG  //-- Total Geral do Valor do Pedagio           
		nTotValAdi += nTotBxAdi                //-- Total Geral dos Adiantamentos Baixados
		nTotSalRec += nSaldoRec	
		(cAliasNew)->(dbSkip())
	EndDo	
	
	li+=2    
	
	@ li,000 PSay STR0014 //-- "TOTAL PREVISTO PARA O VEICULO: "	
	@ li,081 PSay nTotFrete  Picture PesqPict("DTR","DTR_VALFRE") //-- Valor Total do Frete            
	@ li,099 PSay nTotPedag  Picture PesqPict("DTR","DTR_VALPDG") //-- Valor Total do Pedagio	
   @ li,117 PSay nTotValAdi Picture PesqPict("DTR","DTR_ADIFRE") //-- Valor Total dos Adiantamentos Baixados
	@ li,167 PSay nTotSalRec Picture PesqPict("SDG","DG_VALCOB")  //-- Valor Total do Saldo a Receber
	      
	li+=4
	   
   //-- Imprime o Cabecalho
	ImpCabec(wnrel,Titulo,Tamanho,nTipo,cAliasNew)
	
	@ li,000 PSay __PrtThinLine()
	li++
	@ li,000 PSay Padc(' ' + STR0015 + ' ', 132, ' ') //-- "DESPESAS EM ABERTO PARA O VEICULO"
	li++
	@ li,000 PSay __PrtThinLine()
	li +=2  
	
	nTotAbAdi := 0
	
	@ li,000 PSay STR0016 //-- "EMISSAO   VENCIMENTO  DESPESA                                     VALOR"
	li++

   //-- Imprime o Cabecalho
	ImpCabec(wnrel,Titulo,Tamanho,nTipo,cAliasNew)
	
	For nCntFor := 1 To Len(aAdtoAbVge)
		@ li, 000 PSay aAdtoAbVge[nCntFor][1] Picture PesqPict("SDG","DG_VALCOB") //-- Emissao da Despesa
		@ li, 010 PSay aAdtoAbVge[nCntFor][2] //-- Vencimento da Despesa	
		@ li, 022 PSay aAdtoAbVge[nCntFor][4] //-- Descricao da Despesa
		@ li, 054 PSay aAdtoAbVge[nCntFor][3] Picture PesqPict("SDG","DG_VALCOB")  //-- Valor Cobrado da Despesa		
		nTotAbAdi  +=  aAdtoAbVge[nCntFor][3] //-- Totaliza os adiantamentos da Viagem Em Aberto / Baixados Parcialmente
		li++
	Next	                                 
	li++
	@ li, 000 PSay STR0017 //-- "TOTAL DE DESPESAS EM ABERTO PARA O VEICULO : "	
	@ li, 054 PSay nTotAbAdi Picture PesqPict('SDG','DG_VALCOB') //-- Valor Total dos Adiantamentos em Aberto / Baixados Parcialmente		
   li++			
EndDo

If (cAliasNew)->(!Eof())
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

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAdtoVia³ Autor ³Patricia A. Salomao    ³ Data ³02/09/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica os Adiantamentos do Veiculo                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial de Origem                                    ³±±
±±³          ³ExpC2 - Viagem                                              ³±±
±±³          ³ExpC3 - Codigo do Veiculo                                   ³±±
±±³          ³ExpA1 - Array que ira' conter os Adiantamentos  Baixados    ³±±
±±³          ³ExpA2 - Array que ira' conter os Adiantamentos Em Aberto    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR400                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAdtoViag(cFilOri,cViagem,cCodVei,aAdtoBxVge,aAdtoAbVge,cIdent)

Local cSeek     := ''
Local cDescDesp := ''                                          

Default cFilOri    := ''
Default cViagem    := ''
Default cCodVei    := ''
Default aAdtoBxVge := {}  
Default aAdtoAbVge := {}  
Default cIdent	   := ''

//-- Verifica os adiantamentos com status 'Baixado'
If SDG->(FieldPos("DG_IDENT")) <> 0
	SDG->(dbSetOrder(8))
	SDG->(MsSeek(cSeek:=xFilial("SDG")+"1"+cIdent))
	
	Do While !SDG->(Eof()) .And. SDG->(DG_FILIAL+"1"+DG_IDENT) == cSeek
	   cDescDesp := Posicione('DT7',1, xFilial('DT7')+SDG->DG_CODDES, 'DT7_DESCRI')
   		//-- Se o Status da Despesa for igual a 'Baixa Total'
	   If SDG->DG_STATUS == StrZero(3, Len(SDG->DG_STATUS)) 
		   AAdd(aAdtoBxVge, {SDG->DG_EMISSAO, SDG->DG_DATVENC, SDG->DG_VALCOB, cDescDesp }) 			
		EndIf   
		SDG->(dbSkip())
	EndDo	
Else
	SDG->(dbSetOrder(5))
	SDG->(MsSeek(cSeek:=xFilial("SDG")+cFilOri+cViagem+cCodVei))
	
	Do While !SDG->(Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeek
	   cDescDesp := Posicione('DT7',1, xFilial('DT7')+SDG->DG_CODDES, 'DT7_DESCRI')
   		//-- Se o Status da Despesa for igual a 'Baixa Total'
	   If SDG->DG_STATUS == StrZero(3, Len(SDG->DG_STATUS)) 
		   AAdd(aAdtoBxVge, {SDG->DG_EMISSAO, SDG->DG_DATVENC, SDG->DG_VALCOB, cDescDesp }) 			
		EndIf   
		SDG->(dbSkip())
	EndDo
EndIf

//-- Verifica os adiantamentos com status 'Em Aberto' / 'Baixados Parcialmente'
SDG->(dbSetOrder(6))                         
SDG->(MsSeek(xFilial('SDG')+cCodVei+StrZero(1,Len(SDG->DG_STATUS)) ,.T.))
While !SDG->(Eof()) .And. SDG->DG_CODVEI == cCodVei .And. SDG->DG_STATUS <= StrZero(2,Len(SDG->DG_STATUS))
   cDescDesp := Posicione('DT7',1, xFilial('DT7')+SDG->DG_CODDES, 'DT7_DESCRI')
   AAdd(aAdtoAbVge, {SDG->DG_EMISSAO, SDG->DG_DATVENC, SDG->DG_VALCOB, cDescDesp })
	SDG->(dbSkip())	
EndDo                 

If Len(aAdtoAbVge) >0 
	aSort( aAdtoAbVge,,,{ |x,y| x[1]+x[2] < y[1]+y[2] } )
EndIf

Return NIL

/*                                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ImpCabec  ³ Autor³Patricia A. Salomao     ³ Data ³02/09/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime o Cabecalho do Relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Nome do Relatorio (TMSR400)                         ³±± 
±±³          ³ExpC2 - Titulo do Relatorio                                 ³±±
±±³          ³ExpC3 - Tamanho do Relatorio (M)                            ³±±
±±³          ³ExpN2 - Tipo : Normal / Comprimido                          ³±±
±±³          ³ExpC4 - Alias do Arquivo                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSR400                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpCabec(wnRel,Titulo,Tamanho,nTipo,cAliasNew)

If li > 58
	Cabec(titulo,cabec1,cabec2,wnRel,Tamanho,nTipo)
	@ li,000 PSay STR0009 + (cAliasNew)->A2_NOME // Proprietario
	li++
	@ li,000 PSay STR0010 + (cAliasNew)->DA3_COD    // Cod. Veiculo
	@ li,037 PSay STR0011 + (cAliasNew)->DA3_PLACA  // Placa Veiculo
	@ li,072 PSay STR0012 + (cAliasNew)->DA3_DESC	// Desc. Veiculo			
	li+=2
EndIf     

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Patricia A.Salomao  ³ Data ³ 03/09/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()                                                                                                 

PutSx1( "TMR400", "01","Serviço de Transp. ?","¿Servicio de Transp ?"	,"Transp. service ?"		,"MV_CH1","C",1,0,0,"C",""," ","","","MV_PAR01","Coleta","Recol.","Pickup","","Transporte","Transporte","Transport ","Entrega","Entrega","Delivery","Todos","Todos","All")
PutSx1( "TMR400", "02","Período De ?"			,"¿De Periodo ?"				,"From period ?"			,"MV_CH2","D",8,0,0,"G","","","","","MV_PAR02")
PutSx1( "TMR400", "03","Periodo Até ?"			,"¿A Periodo  ?"				,"To period ?"				,"MV_CH3","D",8,0,0,"G","naovazio","","","","MV_PAR03")
PutSx1( "TMR400", "04","Proprietário De ?"	,"¿De Propietario ?"			,"From owner ?"			,"MV_CH4","C",6,0,0,"G","","SA2","001","","MV_PAR04")
PutSx1( "TMR400", "05","Loja De ?"				,"¿De Tda. ?"					,"From unit ?"				,"MV_CH5","C",2,0,0,"G","","SA2","002","","MV_PAR05")
PutSx1( "TMR400", "06","Proprietário Até ?"	,"¿A Propietario ?"			,"To owner ?"				,"MV_CH6","C",6,0,0,"G","","SA2","001","","MV_PAR06","","","","zzzzzz")
PutSx1( "TMR400", "07","Loja Até ?"				,"¿A Tda. ?"					,"To unit ?"				,"MV_CH7","C",2,0,0,"G","","SA2","002","","MV_PAR07","","","","zz")
PutSx1( "TMR400", "08","Contrato Gerado ?"	,"¿Contrato Gener. ?"		,"Contract generated ?"	,"MV_CH8","C",1,0,0,"C","","","","","MV_PAR08","Sim","Si","Yes","","Nao","No","No","Ambos","Ambos","Both")

Return .T.

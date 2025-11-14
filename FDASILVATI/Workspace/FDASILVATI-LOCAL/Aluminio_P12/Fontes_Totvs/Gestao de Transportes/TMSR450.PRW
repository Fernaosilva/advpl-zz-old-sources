#INCLUDE "TMSR450.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR450  ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rentabilidade x km rodado                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR450()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR450R3()
EndIf

RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Eduardo de Souza      ³ Data ³ 26/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef()

Local oReport
Local oViagem
Local oVeiculo
Local nDias     := 0
Local cAliasQry := GetNextAlias()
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
oReport:= TReport():New("TMSR450",STR0018,"TMR450", {|oReport| ReportPrint(oReport,cAliasQry)},STR0019) // "Rentabilidade x km rodado" ### "Emite a relacao de Rentabilidade x km rodado conforme os parametros informados"
oReport:SetTotalInLine(.F.)

//-- Atualiza as perguntas de impressao.
TMSR450SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Periodo De                                    ³
//³ mv_par02	 // Periodo Ate                                   ³
//³ mv_par03	 // Frota                                         ³
//³ mv_par04	 // Veiculo De                                    ³
//³ mv_par05	 // Veiculo Ate                                   ³
//³ mv_par06	 // Tipo Relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(oReport:uParam,.F.)

nDias := TmsDiasVal(mv_par01,mv_par02,"1",.T.)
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
Aadd( aOrdem, STR0020 ) // "Véiculo + Fil. Origem + Viagem"

oVeiculo:= TRSection():New(oReport,STR0021,{"DTR","DA3","SA2"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/)
oVeiculo:SetTotalInLine(.F.)
oVeiculo:SetTotalText(STR0025) //-- "Total Veículo"
oVeiculo:SetPageBreak(.T.)
TRCell():New(oVeiculo,"DTR_CODVEI","DTR",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_PLACA" ,"DA3",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_DESC"  ,"DA3",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DA3_FROVEI","DA3",/*cTitle*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTR_CODFOR","DTR",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"DTR_LOJFOR","DTR",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oVeiculo,"A2_NOME"   ,"SA2",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

oViagem := TRSection():New(oVeiculo,STR0027,{"DTQ"},/*Ordem do relatorio*/,/*Campos do SX3*/,/*Campos do SIX*/)
oViagem:SetTotalInLine(.F.)
oViagem:SetLineCondition( { || Iif(mv_par07 == 2 .And. TMSR450VFre((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DTQ_SERTMS,(cAliasQry)->DUV_ODOENT-(cAliasQry)->DUV_ODOSAI) == 0,.F.,.T.) } )

TRCell():New(oViagem,"DTQ_FILORI","DTQ",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_VIAGEM","DTQ",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DTQ_SERTMS","DTQ",/*cTitle*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/, {|| TMSValField((cAliasQry)+'->DTQ_SERTMS',.F.) } )
TRCell():New(oViagem,"DUV_ODOSAI","DUV",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DUV_DATSAI","DUV",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DUV_ODOENT","DUV",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DUV_DATENT","DUV",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"TOTALKM"   ,""   ,STR0022   ,PesqPict("DUV","DUV_ODOENT"),4 /*Tamanho*/,/*lPixel*/, {|| (cAliasQry)->DUV_ODOENT-(cAliasQry)->DUV_ODOSAI })
TRCell():New(oViagem,"VALFRETE"  ,""   ,STR0023   ,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/, {|| TMSR450VFre((cAliasQry)->DTQ_FILORI,(cAliasQry)->DTQ_VIAGEM,(cAliasQry)->DTQ_SERTMS,oViagem:Cell("TOTALKM"):UPRINT ) })
TRCell():New(oViagem,"RENTKM"    ,""   ,STR0024   ,"@E 99.99" ,5 /*Tamanho*/,/*lPixel*/, {|| oViagem:Cell("VALFRETE"):UPRINT / oViagem:Cell("TOTALKM"):UPRINT })
TRCell():New(oViagem,"DTQ_ROTA"  ,"DTQ",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oViagem,"DA8_DESC"  ,"DA8",/*cTitle*/,/*Picture*/,  /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRFunction():New(oViagem:Cell("TOTALKM"   ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oVeiculo)
TRFunction():New(oViagem:Cell("VALFRETE"  ),"FRETE","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oVeiculo)
TRFunction():New(oViagem:Cell("RENTKM"    ),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/,oVeiculo)

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo de Souza       ³ Data ³ 25/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSR430                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry)

Local cSerTms := StrZero(2,Len(DTQ->DTQ_SERTMS))
Local cWhere  := " "

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cWhere := "%"
If mv_par03 == 1 .Or. mv_par03 == 2 .Or. mv_par03 == 3 //-- Propria / Terceiro / Agregado
	cWhere += "     AND DA3_FROVEI = '" + StrZero(mv_par03,Len(DA3->DA3_FROVEI)) + "' "
ElseIf mv_par03 == 4 //-- Agregado/Terceiro
	cWhere += "     AND DA3_FROVEI BETWEEN '" + StrZero(2,Len(DA3->DA3_FROVEI)) + "' AND '" + StrZero(3,Len(DA3->DA3_FROVEI)) + "' "
EndIf
cWhere += "%"

BeginSql Alias cAliasQry
	SELECT DTR_FILIAL, DTQ_FILORI, DTQ_VIAGEM, DTQ_SERTMS, DTR_CODVEI, DUV_ODOSAI, DUV_DATSAI, DUV_ODOENT, 
	       DUV_DATENT, DA3_PLACA, DA3_DESC, DA3_FROVEI, DTR_CODFOR, DTR_LOJFOR, A2_NOME, DTQ_ROTA, DA8_DESC
	   FROM %table:DTQ% DTQ
	   JOIN %table:DTR% DTR
	     ON  DTR_FILIAL = %xFilial:DTR%
	     AND DTR_FILORI = DTQ_FILORI 
	     AND DTR_VIAGEM = DTQ_VIAGEM 
	     AND DTR_CODVEI BETWEEN %Exp:mv_par04% AND %Exp:mv_par05%
	     AND DTR.%NotDel%
	   JOIN %table:DUV% DUV
	      ON  DUV_FILIAL = %xFilial:DUV%
	      AND DUV_FILORI = DTQ_FILORI 
	      AND DUV_VIAGEM = DTQ_VIAGEM 
	      AND DUV_CODVEI = DTR_CODVEI 
	      AND DUV_ODOSAI > 0 
	      AND DUV_ODOENT > 0 
	      AND DUV.%NotDel%
	   JOIN %table:DA3% DA3
	      ON  DA3_FILIAL = %xFilial:DA3%
	      AND DA3_COD    = DTR_CODVEI 
	      AND DA3.%NotDel%
			%Exp:cWhere%
	   JOIN %table:SA2% SA2
	      ON A2_FILIAL = %xFilial:SA2%
	      AND A2_COD  = DA3_CODFOR 
	      AND A2_LOJA = DA3_LOJFOR 
	      AND SA2.%NotDel%
	   JOIN %table:DA8% DA8 
	     ON DA8_FILIAL = %xFilial:DA8%
	     AND DA8_COD = DTQ_ROTA 
	     AND DA8.%NotDel%
	   WHERE DTQ_FILIAL = %xFilial:DTQ%
	      AND DTQ_STATUS = %Exp:StrZero(3,Len(DTQ->DTQ_STATUS))%
	      AND DTQ_DATENC BETWEEN %Exp:DToS(mv_par01)% AND %Exp:DToS(mv_par02)%
	      AND DTQ.%NotDel%
	ORDER BY DTR_FILIAL, DTR_CODVEI, DTQ_FILORI, DTQ_VIAGEM, DUV_DATENT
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
oReport:SetMeter(DTY->(LastRec()))

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( {|cParam| (cAliasQry)->DTR_CODVEI == cParam  }, {|| (cAliasQry)->DTR_CODVEI } )

oReport:Section(1):Print()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR450R3³ Autor ³ Eduardo de Souza      ³ Data ³ 06/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rentabilidade x km rodado                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR450()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR450R3()

Local wnrel      := "TMSR450"
Local Titulo     := STR0001 // "Rentabilidade x km rodado"
Local cDesc1     := STR0002 // "Emite a relacao de Rentabilidade x km rodado"
Local cDesc2     := STR0003 // "conforme os parametros informados"
Local cDesc3     := ""
Local cString    := "DTQ"
Local cPerg      := "TMR450"
Local Tamanho    := "G"
Local lEnd       := .F.
Local cNomeProg  := "TMSR450"
Local cAliasTRB  := ""

Private nLastKey  := 0
Private aReturn   := {STR0004, 1,STR0005, 1, 2, 1, "", 1 } // "Zebrado" ### "Administracao"
Private cArqTmp   := ""

//-- Atualiza as perguntas de impressao.
TMSR450SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Periodo De                                    ³
//³ mv_par02	 // Periodo Ate                                   ³
//³ mv_par03	 // Frota                                         ³
//³ mv_par04	 // Veiculo De                                    ³
//³ mv_par05	 // Veiculo Ate                                   ³
//³ mv_par06	 // Tipo Relatorio                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

// Envia para a SetPrinter
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho)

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
Processa({||TMSR450Trb(@cAliasTRB) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR450Imp(@lEnd,wnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)},Titulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR450TRB³ Autor ³Eduardo de Souza       ³ Data ³ 06/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR450TRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR450TRB(cAliasTRB)

Local cQuery      := ""

cAliasTRB := GetNextAlias()

cQuery := " SELECT "
cQuery += " DTQ_FILORI FILORI, DTQ_VIAGEM VIAGEM, DTQ_SERTMS SERTMS, "
cQuery += " DTR_CODVEI CODVEI, DUV_ODOSAI ODOSAI, DUV_DATSAI DATSAI, "
cQuery += " DUV_ODOENT ODOENT, DUV_DATENT DATENT, DA3_PLACA  PLACA , "
cQuery += " DA3_DESC  VEICULO, DA3_FROVEI FROVEI, DA3_CODFOR CODFOR, "
cQuery += " DA3_LOJFOR LOJFOR, A2_NOME PROPRIET , DTQ_ROTA ROTA    , "
cQuery += " DA8_DESC ROTADESC "
cQuery += "   FROM " 
cQuery += RetSqlName("DTQ") + " DTQ, "
cQuery += RetSqlName("DTR") + " DTR, "
cQuery += RetSqlName("DUV") + " DUV, "
cQuery += RetSqlName("DA3") + " DA3, "
cQuery += RetSqlName("SA2") + " SA2, "
cQuery += RetSqlName("DA8") + " DA8  "
cQuery += "   WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "     AND DTQ.DTQ_STATUS = '" + StrZero(3,Len(DTQ->DTQ_STATUS)) + "' "
cQuery += "     AND DTQ.DTQ_DATENC BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "' "
cQuery += "     AND DTQ.D_E_L_E_T_ = ' ' "
cQuery += "     AND DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "     AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DTR.DTR_CODVEI BETWEEN '" + mv_par04 + "' AND '" + mv_par05 + "' "
cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "     AND DUV.DUV_FILIAL = '" + xFilial("DUV") + "' "
cQuery += "     AND DUV.DUV_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DUV.DUV_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     AND DUV.DUV_CODVEI = DTR.DTR_CODVEI "
cQuery += "     AND DUV.DUV_ODOSAI > 0 "
cQuery += "     AND DUV.DUV_ODOENT > 0 "
cQuery += "     AND DUV.D_E_L_E_T_ = ' ' "
cQuery += "     AND DA3.DA3_FILIAL = '" + xFilial("DA3") + "' "
cQuery += "     AND DA3.DA3_COD    = DTR.DTR_CODVEI "
If mv_par03 == 1 .Or. mv_par03 == 2 .Or. mv_par03 == 3 //-- Propria / Terceiro / Agregado
	cQuery += "     AND DA3.DA3_FROVEI = '" + StrZero(mv_par03,Len(DA3->DA3_FROVEI)) + "' "
ElseIf mv_par03 == 4 //-- Agregado/Terceiro
	cQuery += "     AND DA3.DA3_FROVEI BETWEEN '" + StrZero(2,Len(DA3->DA3_FROVEI)) + "' AND '" + StrZero(3,Len(DA3->DA3_FROVEI)) + "' "
EndIf
cQuery += "     AND DA3.D_E_L_E_T_ = ' ' "
cQuery += "     AND SA2.A2_FILIAL  = '" + xFilial("SA2") + "' "
cQuery += "     AND SA2.A2_COD     = DA3.DA3_CODFOR "
cQuery += "     AND SA2.A2_LOJA    = DA3.DA3_LOJFOR "
cQuery += "     AND SA2.D_E_L_E_T_ = ' ' "
cQuery += "     AND DA8.DA8_FILIAL = '" + xFilial("DA8") + "' "
cQuery += "     AND DA8_COD        = DTQ.DTQ_ROTA "
cQuery += "     AND DA8.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY CODVEI, FILORI, VIAGEM "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

TcSetField(cAliasTRB,"DATSAI","D",8,0)
TcSetField(cAliasTRB,"DATENT","D",8,0)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR450Imp³ Autor ³Eduardo de Souza       ³ Data ³ 06/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Analis de Rentabilidade 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR450Imp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR450Imp(lEnd,wnrel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)

Local cbCont   	:= 00
Local Cbtxt	      := Space( 10 )
Local Cabec1	   := ""
Local Cabec2	   := ""
Local Cabec3	   := ""
Local cCodVei     := ""
Local cFilOri     := ""
Local cViagem     := ""
Local nValFre     := 0
Local nTamVFre    := TamSx3("DT6_VALFRE")[1]+TamSx3("DT6_VALFRE")[2]+2
Local cPictValFre := PesqPict("DT6","DT6_VALFRE")
Local aRetBox     := {}
Local cFrota      := 0
Local lAnalitico  := (mv_par06 == 1)
Local nValKm      := 0
Local nTotKm      := 0
Local cPlaca      := ""
Local nVTotKm     := 0	
Local nTotValFre  := 0
Local nTotValKm   := 0
Local lCalcula    := .T.
Local nDias       := TmsDiasVal(mv_par01,mv_par02,"1",.T.)
Local lPrintTot   := .F.
Local nVTPTotKm   := 0
Local nVTPValFre  := 0
Local nVTPValKm   := 0

m_pag := 1
li    := 80

DbSelectArea(cAliasTRB)
DbGoTop()
SetRegua(RecCount())
While (cAliasTRB)->(!Eof())	

	cCodVei    := (cAliasTRB)->CODVEI
	cPlaca     := (cAliasTRB)->PLACA
	nVTotKm    := 0	
	nTotValFre := 0
	nTotValKm  := 0
	lCalcula   := .T.
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf			

	nTotKm := (cAliasTRB)->ODOENT-(cAliasTRB)->ODOSAI

	If mv_par07 == 2 //-- Nao considera viagem de coleta sem calculo de frete.
		nValFre := TMSR450VFre((cAliasTRB)->FILORI,(cAliasTRB)->VIAGEM,(cAliasTRB)->SERTMS,nTotKm)
		If nValFre == 0
			(cAliasTRB)->(DbSkip())
			Loop
		EndIf
		lCalcula := .F.
	EndIf

	If lAnalitico
		Cabec(titulo,"","",cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))	
		//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Veiculo: XXXXXXXX Placa: XXXXXXXX Descricao: XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX Frota: XXXXXXXX Proprietario: XXXXXXXX/XXXX - XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		//********************************************************************************************************************************************************
		//Viagem    Tipo        Km Inicial Inicio        Km Final Fim          Total Km       Vlr.Frete    R$ / KM Rota
		//99-999999 XXXXXXXXXX 999.999.999 99/99/9999 999.999.999 99/99/9999 999.999.999 999,999,999.99  99.999,99 XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		aRetBox := RetSx3Box( Posicione('SX3', 2, 'DA3_FROVEI', 'X3CBox()' ),,, 1 )
		cFrota  := AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == (cAliasTRB)->FROVEI } ), 3 ])
		@ li,000 PSAY STR0008 + (cAliasTRB)->CODVEI // "Veiculo: "
		@ li,018 PSAY STR0009 + (cAliasTRB)->PLACA // "Placa: "
		@ li,034 PSAY STR0010 + (cAliasTRB)->VEICULO // "Descricao: "
		@ li,076 PSAY STR0011 + cFrota // "Frota: "
		@ li,092 PSAY STR0012 + (cAliasTRB)->CODFOR + "/" + (cAliasTRB)->LOJFOR + " - " + (cAliasTRB)->PROPRIET // "Proprietario: "
		li++
		@ li,000 PSAY __PrtFatLine()
		li++
		@ li,000 PSAY STR0007 // "Viagem    Tipo        Km Inicial Inicio        Km Final Fim          Total Km       Vlr.Frete    R$ / KM Rota"
		li++
		@ li,000 PSAY __PrtFatLine()
		li+=2
	ElseIf li > 55
		//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//                                                                     Total Km       Vlr.Frete    R$ / KM
		//                                                                  999.999.999  999,999,999.99  99.999,99
		Cabec(titulo,STR0013,"",cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf

	While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->CODVEI == cCodVei

		DbSelectArea(cAliasTRB)
		IncRegua()

		nTotKm := (cAliasTRB)->ODOENT-(cAliasTRB)->ODOSAI
		
		If lCalcula
			nValFre    := TMSR450VFre((cAliasTRB)->FILORI,(cAliasTRB)->VIAGEM,(cAliasTRB)->SERTMS, nTotKm)
			//-- Nao considera viagem de coleta sem calculo de frete.
			If mv_par07 == 2
				If nValFre == 0
					(cAliasTRB)->(DbSkip())
					Loop
				EndIf
			EndIf
		EndIf

		nValKm     := nValFre / nTotKm
		nTotValFre += nValFre
		nVTotKm    += nTotKm
		nTotValKm  += nValKm
		lCalcula   := .T.

		If lAnalitico
			If li > 55
				//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
				//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				//Viagem    Tipo        Km Inicial Inicio        Km Final Fim          Total Km       Vlr.Frete    R$ / KM Rota
				//99-999999 XXXXXXXXXX 999.999.999 99/99/9999 999.999.999 99/99/9999 999.999.999 999,999,999.99  99.999,99 XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
				cabec1     := STR0007 // "Viagem    Tipo        Km Inicial Inicio        Km Final Fim          Total Km       Vlr.Frete    R$ / KM Rota"
				Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
	      
			@ li,000 PSAY (cAliasTRB)->FILORI
			@ li,003 PSAY (cAliasTRB)->VIAGEM
			@ li,010 PSAY SubStr(AllTrim(TMSValField((cAliasTRB)+'->SERTMS',.F.)),1,10)
			@ li,021 PSAY Right(Transform((cAliasTRB)->ODOSAI,"@E 999,999,999"),11)
			@ li,033 PSAY (cAliasTRB)->DATSAI
			@ li,044 PSAY Right(Transform((cAliasTRB)->ODOENT,"@E 999,999,999"),11)
			@ li,056 PSAY (cAliasTRB)->DATENT
			@ li,066 PSAY Right(Transform(nTotKm,"@E 999,999,999"),11)	
			@ li,079 PSAY Right(Transform(nValFre,cPictValFre),nTamVFre)
			@ li,095 PSAY Right(Transform(nValKm ,"@E 99,999.99"),9)
			@ li,105 PSAY AllTrim((cAliasTRB)->ROTA) + " - " + (cAliasTRB)->ROTADESC
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
		EndIf
		(cAliasTRB)->(DbSkip())	
	EndDo
	//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
	//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//Viagem    Tipo        Km Inicial Inicio        Km Final Fim          Total Km       Vlr.Frete    R$ / KM Rota
	//99-999999 XXXXXXXXXX 999.999.999 99/99/9999 999.999.999 99/99/9999 999.999.999 999,999,999.99  99.999,99 XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
	//Total do veiculo: XXXXXXXX Placa: XXXXXXXX                       9.999.999.999 999,999,999.99 999.999,99 Media R$ / dia: R$ 9.999.999,99
	//Total do Periodo:                                                9.999.999.999 999,999,999.99 999.999,99 Media R$ / dia: R$ 9.999.999,99
	@ li,000 PSAY STR0014 // "Total do Veiculo: "
	@ li,018 PSAY cCodVei
	@ li,027 PSAY STR0015 // "Placa: "
	@ li,034 PSAY cPlaca
	@ li,064 PSAY Right(Transform(nVTotKm ,"@E 9,999,999,999"),13)
	@ li,079 PSAY Right(Transform(nTotValFre,cPictValFre),nTamVFre)
	@ li,094 PSAY Right(Transform(nTotValKm ,"@E 999,999.99"),10)	
	@ li,105 PSAY STR0016 // "Media R$ / dia: "	
	@ li,124 PSAY Right(Transform(nTotValFre/nDias,"@E 9,999,999.99"),12)
	If !lAnalitico
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	EndIf
	lPrintTot  := .T.
	nVTPTotKm  += nVTotKm
	nVTPValFre += nTotValFre
	nVTPValKm  += nTotValKm
EndDo

If lPrintTot
	li+= 2
	@ li,000 PSAY __PrtFatLine()
	li++		
	@ li,000 PSAY STR0017 // "Total do Periodo: "
	@ li,064 PSAY Right(Transform(nVTPTotKm ,"@E 9,999,999,999"),13)
	@ li,079 PSAY Right(Transform(nVTPValFre,cPictValFre),nTamVFre)
	@ li,094 PSAY Right(Transform(nVTPValKm ,"@E 999,999.99"),10)	
	@ li,105 PSAY STR0016 // "Media R$ / dia: "
	@ li,124 PSAY Right(Transform(nVTPValFre/nDias,"@E 9,999,999.99"),12)
	li++
	@ li,000 PSAY __PrtFatLine()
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

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR450SX1³ Autor ³Eduardo de Souza       ³ Data ³ 06/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas (SX1)                 				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR450SX1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR450SX1()

PutSx1( "TMR450", "01","Período De ?"					,"¿De Periodo ?"					,"From period ?"				,"mv_ch1","D" , 8,0,0,"G","",""   ,"","","mv_par01")
PutSx1( "TMR450", "02","Período Até ?"					,"¿A Periodo ?"					,"To period ?"					,"mv_ch2","D" , 8,0,0,"G","",""   ,"","","mv_par02")
PutSx1( "TMR450", "03","Frota ?"							,"¿Flota ?"							,"Fleet ?"						,"mv_ch3","N" , 1,0,1,"C","",""   ,"","","mv_par03","Própria","Propia","Own","","Terceiro","Tercero","ThirdPrty","Agregado","Agregado","Added","Agregado/Terceiro","Agregado/Tercero","Added/ThirdPrty","Todas","Todas","All")
PutSx1( "TMR450", "04","Veículo De ?"					,"¿De Vehic. ?"					,"From vehicle ?"				,"mv_ch4","C" , 8,0,0,"G","","DA3","","","mv_par04")
PutSx1( "TMR450", "05","Veículo Até ?"					,"¿A Vehiculo ?"					,"To vehicle ?"				,"mv_ch5","C" , 8,0,0,"G","","DA3","","","mv_par05")
PutSx1( "TMR450", "06","Tipo de Relatório ?"			,"¿Tipo de Informe ?"			,"Report type ?"				,"mv_ch6","N" , 1,0,1,"C","",""   ,"","","mv_par06","Analítico","Analitico","Detailed","","Sintético","Sintetico","Summarizd")
PutSx1( "TMR450", "07","Considera Frete n Calc ?"	,"¿Consid. Flete en Calc. ?"	,"Consider Frght n Calc ?"	,"mv_ch7","N" , 1,0,1,"C","",""   ,"","","mv_par07","Sim","Si","Yes","","Não","No","No")

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR450VFre³ Autor ³Eduardo de Souza      ³ Data ³ 06/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna valor dos documentos da viagem                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR450VFre(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial da Viagem                                   ³±±
±±³          ³ ExpC2 - Viagem                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR450VFre(cFilOri,cViagem,cSerTms,nTotKm)

Local cAliasTRB1 := ""
Local nValFre    := 0
Local cQuery     := ""
Local nKmPerc    := 0

cAliasTRB1 := GetNextAlias()

If cSerTms == StrZero(1,Len(DTQ->DTQ_SERTMS)) //-- Coleta
	cQuery := " SELECT "
	cQuery += "   DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_VALTOT, DT5_FILORI, DT5_NUMSOL "
	cQuery += "   FROM " 
	cQuery += RetSqlName("DUD") + " DUD, "
	cQuery += RetSqlName("DT5") + " DT5, "
	cQuery += RetSqlName("DTC") + " DTC, "
	cQuery += RetSqlName("DT6") + " DT6 "
	cQuery += "   WHERE "
	If !Empty(xFilial("DUD"))
		cQuery += " DUD.DUD_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
	EndIf
	cQuery += "     AND DUD.DUD_FILORI = '" + cFilOri + "' "
	cQuery += "     AND DUD.DUD_VIAGEM = '" + cViagem + "' "
	cQuery += "     AND DUD.DUD_SERTMS = '" + cSerTms + "' "
	cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
	If !Empty(xFilial("DT5"))
		cQuery += " AND DT5.DT5_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "' "
	EndIf
	cQuery += "     AND DT5.DT5_FILDOC = DUD.DUD_FILDOC "
	cQuery += "     AND DT5.DT5_DOC    = DUD.DUD_DOC "
	cQuery += "     AND DT5.DT5_SERIE  = DUD.DUD_SERIE "
	cQuery += "     AND DT5.D_E_L_E_T_ = ' ' "
	If !Empty(xFilial("DTC"))
		cQuery += " AND DTC.DTC_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " AND DTC.DTC_FILIAL = '" + xFilial("DTC") + "' "
	EndIf
	cQuery += "     AND DTC.DTC_FILORI = DT5.DT5_FILORI "
	cQuery += "     AND DTC.DTC_NUMSOL = DT5.DT5_NUMSOL "
	cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
	If !Empty(xFilial("DT6"))
		cQuery += " AND DT6.DT6_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
	EndIf
	cQuery += "     AND DT6.DT6_FILDOC = DTC.DTC_FILDOC "
	cQuery += "     AND DT6.DT6_DOC    = DTC.DTC_DOC "
	cQuery += "     AND DT6.DT6_SERIE  = DTC.DTC_SERIE "
	cQuery += "     AND DT6.D_E_L_E_T_ = ' ' "
Else
	cQuery := " SELECT "
	cQuery += "   DT6_FILDOC, DT6_DOC, DT6_SERIE, DT6_VALTOT "
	cQuery += "   FROM " 
	cQuery += RetSqlName("DUD") + " DUD, "
	cQuery += RetSqlName("DT6") + " DT6 "
	cQuery += "   WHERE "
	If !Empty(xFilial("DUD"))
		cQuery += " DUD.DUD_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
	EndIf
	cQuery += "     AND DUD.DUD_FILORI = '" + cFilOri + "' "
	cQuery += "     AND DUD.DUD_VIAGEM = '" + cViagem + "' "
	cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
	If !Empty(xFilial("DT6"))
		cQuery += " AND DT6.DT6_FILIAL = '" + cFilOri + "' "
	Else
		cQuery += " AND DT6.DT6_FILIAL = '" + xFilial("DT6") + "' "
	EndIf
	cQuery += "     AND DT6.DT6_FILDOC = DUD.DUD_FILDOC "
	cQuery += "     AND DT6.DT6_DOC    = DUD.DUD_DOC "
	cQuery += "     AND DT6.DT6_SERIE  = DUD.DUD_SERIE "
	cQuery += "     AND DT6.D_E_L_E_T_ = ' ' "
EndIf

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)
While (cAliasTRB1)->(!Eof())
	nKmPerc    := 0
	cAliasTRB2 := GetNextAlias()
	If cSerTms == StrZero(1,Len(DTQ->DTQ_SERTMS)) //-- Coleta
		cQuery := " SELECT SUM(DUV_ODOENT-DUV_ODOSAI) KMPERC "
		cQuery += "	  FROM "
		cQuery += RetSqlName("DUD") + " DUD, "
		cQuery += RetSqlName("DUV") + " DUV "
		cQuery += "   WHERE "
		If !Empty(xFilial("DUD"))
			cQuery += " DUD.DUD_FILIAL = '" + cFilOri + "' "
		Else
			cQuery += " DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
		EndIf
		cQuery += "     AND DUD.DUD_FILDOC = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		cQuery += "     AND DUD.DUD_DOC    = '" + (cAliasTRB1)->DT6_DOC    + "' "
		cQuery += "     AND DUD.DUD_SERIE  = '" + (cAliasTRB1)->DT6_SERIE  + "' "
		cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUV"))
			cQuery += " AND DUV.DUV_FILIAL = '" + cFilOri + "' "
		Else
			cQuery += " AND DUV.DUV_FILIAL = '" + xFilial("DUV") + "' "
		EndIf
		cQuery += "     AND DUV.DUV_FILORI = DUD.DUD_FILORI "
		cQuery += "     AND DUV.DUV_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "     AND DUV.DUV_ODOSAI > 0 "
		cQuery += "     AND DUV.DUV_ODOENT > 0 "
		cQuery += "     AND DUV.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB2, .F., .T.)
		//-- Armazena a quantidade de quilometros percoridos.
		If (cAliasTRB2)->(!Eof())
			nKmPerc := (cAliasTRB2)->KMPERC
		EndIf
		(cAliasTRB2)->(DbCloseArea())
		cQuery := " SELECT SUM(DUV_ODOENT- DUV_ODOSAI) KMPERC "
		cQuery += "	  FROM "
		cQuery += RetSqlName("DTC") + " DTC, "
		cQuery += RetSqlName("DT5") + " DT5, "
		cQuery += RetSqlName("DUD") + " DUD, "
		cQuery += RetSqlName("DUV") + " DUV "
		cQuery += "   WHERE "
		If !Empty(xFilial("DTC"))
			cQuery += " DTC.DTC_FILIAL = '" + cFilOri + "' "
		Else
			cQuery += " DTC.DTC_FILIAL = '" + xFilial("DTC") + "' "
		EndIf
		cQuery += "     AND DTC.DTC_FILDOC   = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		cQuery += "     AND DTC.DTC_DOC      = '" + (cAliasTRB1)->DT6_DOC    + "' "
		cQuery += "     AND DTC.DTC_SERIE    = '" + (cAliasTRB1)->DT6_SERIE  + "' "
	   cQuery += "     AND DTC.DTC_FILORI <>  '" + (cAliasTRB1)->DT5_FILORI + "' "
	   cQuery += "     AND DTC.DTC_NUMSOL <>  '" + (cAliasTRB1)->DT5_NUMSOL + "' "
		cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DT5"))
			cQuery += " AND DT5.DT5_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "' "
		EndIf
		cQuery += "     AND DT5.DT5_FILORI = DTC.DTC_FILORI "
		cQuery += "     AND DT5.DT5_NUMSOL = DTC.DTC_NUMSOL "
		cQuery += "     AND DT5.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUD"))
			cQuery += " AND DUD.DUD_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
		EndIf
		cQuery += "     AND DUD.DUD_FILDOC = DT5.DT5_FILDOC "
		cQuery += "     AND DUD.DUD_DOC    = DT5.DT5_DOC "
		cQuery += "     AND DUD.DUD_SERIE  = DT5.DT5_SERIE "
		cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUV"))
			cQuery += " AND DUV.DUV_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DUV.DUV_FILIAL = '" + xFilial("DUV") + "' "
		EndIf
		cQuery += "     AND DUV.DUV_FILORI = DUD.DUD_FILORI "
		cQuery += "     AND DUV.DUV_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "     AND DUV.DUV_ODOSAI > 0 "
		cQuery += "     AND DUV.DUV_ODOENT > 0 "
		cQuery += "     AND DUV.D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB2, .F., .T.)
		//-- Armazena a quantidade de quilometros percoridos.
		If (cAliasTRB2)->(!Eof())
			nKmPerc += (cAliasTRB2)->KMPERC
		EndIf
		(cAliasTRB2)->(DbCloseArea())
	Else
		cQuery := " SELECT SUM(KMPERC) KMPERC FROM (
		cQuery += " SELECT SUM(DUV_ODOENT- DUV_ODOSAI) KMPERC "
		cQuery += "	  FROM "
		cQuery += RetSqlName("DTC") + " DTC, "
		cQuery += RetSqlName("DT5") + " DT5, "
		cQuery += RetSqlName("DUD") + " DUD, "
		cQuery += RetSqlName("DUV") + " DUV "
		cQuery += "   WHERE "
		If !Empty(xFilial("DTC"))
			cQuery += " DTC.DTC_FILIAL = '" + cFilOri + "' "
		Else
			cQuery += " DTC.DTC_FILIAL = '" + xFilial("DTC") + "' "
		EndIf
		cQuery += "     AND DTC.DTC_FILDOC = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		cQuery += "     AND DTC.DTC_DOC    = '" + (cAliasTRB1)->DT6_DOC    + "' "
		cQuery += "     AND DTC.DTC_SERIE  = '" + (cAliasTRB1)->DT6_SERIE  + "' "
		cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DT5"))
			cQuery += " AND DT5.DT5_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DT5.DT5_FILIAL = '" + xFilial("DT5") + "' "
		EndIf
		cQuery += "     AND DT5.DT5_FILORI = DTC.DTC_FILORI "
		cQuery += "     AND DT5.DT5_NUMSOL = DTC.DTC_NUMSOL "
		cQuery += "     AND DT5.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUD"))
			cQuery += " AND DUD.DUD_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
		EndIf
		cQuery += "     AND DUD.DUD_FILDOC = DT5.DT5_FILDOC "
		cQuery += "     AND DUD.DUD_DOC    = DT5.DT5_DOC "
		cQuery += "     AND DUD.DUD_SERIE  = DT5.DT5_SERIE "
		cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUV"))
			cQuery += " AND DUV.DUV_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DUV.DUV_FILIAL = '" + xFilial("DUV") + "' "
		EndIf
		cQuery += "     AND DUV.DUV_FILORI = DUD.DUD_FILORI "
		cQuery += "     AND DUV.DUV_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "     AND DUV.DUV_ODOSAI > 0 "
		cQuery += "     AND DUV.DUV_ODOENT > 0 "
		cQuery += "     AND DUV.D_E_L_E_T_ = ' ' "
		cQuery += " UNION ALL "
		cQuery += " SELECT SUM(DUV_ODOENT-DUV_ODOSAI) KMPERC "
		cQuery += "	  FROM "
		cQuery += RetSqlName("DUD") + " DUD, "
		cQuery += RetSqlName("DUV") + " DUV "
		cQuery += "   WHERE "
		If !Empty(xFilial("DUD"))
			cQuery += " DUD.DUD_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " DUD.DUD_FILIAL = '" + xFilial("DUD") + "' "
		EndIf
		cQuery += "     AND DUD.DUD_FILDOC = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		cQuery += "     AND DUD.DUD_DOC    = '" + (cAliasTRB1)->DT6_DOC    + "' "
		cQuery += "     AND DUD.DUD_SERIE  = '" + (cAliasTRB1)->DT6_SERIE  + "' "
		cQuery += "     AND DUD.DUD_SERTMS NOT IN ('" + cSerTms + "') "
		cQuery += "     AND DUD.D_E_L_E_T_ = ' ' "
		If !Empty(xFilial("DUV"))
			cQuery += " AND DUV.DUV_FILIAL = '" + (cAliasTRB1)->DT6_FILDOC + "' "
		Else
			cQuery += " AND DUV.DUV_FILIAL = '" + xFilial("DUV") + "' "
		EndIf
		cQuery += "     AND DUV.DUV_FILORI = DUD.DUD_FILORI "
		cQuery += "     AND DUV.DUV_VIAGEM = DUD.DUD_VIAGEM "
		cQuery += "     AND DUV.DUV_ODOSAI > 0 "
		cQuery += "     AND DUV.DUV_ODOENT > 0 "
		cQuery += "     AND DUV.D_E_L_E_T_ = ' ' ) TOTAL "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB2, .F., .T.)
		//-- Armazena a quantidade de quilometros percoridos.
		If (cAliasTRB2)->(!Eof())
			nKmPerc := (cAliasTRB2)->KMPERC
		EndIf
		(cAliasTRB2)->(DbCloseArea())
	EndIf
	If nKmPerc > 0
		nValFre += (cAliasTRB1)->DT6_VALTOT / ( nTotKm + nKmPerc ) * nTotKm
	Else
		nValFre += (cAliasTRB1)->DT6_VALTOT
	EndIf
	(cAliasTRB1)->(DbSkip())
EndDo

(cAliasTRB1)->(DbCloseArea())

Return nValFre

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsDiasVal³ Autor ³Eduardo de Souza       ³ Data ³ 11/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a quantidade de Dias entre as datas informadas,    ³±±
±±³          ³ desconsiderando dias da semana e/ou feriado de acordo com  ³±±
±±³          ³ os parametros informados.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsDiasVal()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 - Data Inicio                                        ³±±
±±³          ³ ExpD2 - Data Final                                         ³±±
±±³          ³ ExpC1 - Dias a Desconsidera (1;2;3;4;5;6;7)                ³±±
±±³          ³ ExpL1 - Valida Feriado (True/False)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR450                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsDiasVal(dDataDe,dDataAte,cNoDias,lFeriado)

Local nDias      := 0
Local dDataAtu   := dDataDe
Local aFeriados  := RetFeriados()
Local nCnt

Default cNoDias  := ""
Default lFeriado := .F.

If dDataDe <= dDataAte
	For nCnt := 1 To ( dDataAte - dDataDe )
		//-- Verifica se a data eh feriado.
		If !lFeriado .Or. ( lFeriado .And. Ascan(aFeriados,Dtos(dDataAtu)) == 0 )
			//-- Nao considera os dias da semana passados atraves do parametro.
			If !( AllTrim(Str(Dow(dDataAtu))) $ cNoDias )
				nDias ++
			EndIf
		EndIf
		dDataAtu += 1
	Next nCnt
EndIf

Return nDias
#INCLUDE "TMSR540.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR540  ³ Autor ³ Eduardo de Souza      ³ Data ³ 08/05/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Pendencias                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR540()

Local oReport
Local aArea := GetArea()

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	TMSR540R3()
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
±±³Uso       ³ TMSR540                                                    ³±±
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
oReport:= TReport():New("TMSR540",STR0012,"TMR540", {|oReport| ReportPrint(oReport,cAliasQry)},STR0013) // "Relatório de Pendências"	### "Emite a relação de Pendências geradas a partir da rotina de ocorrências conforme os parâmetros "
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

//-- Atualiza as perguntas de impressao.
TMSR540SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Cliente De                                    ³
//³ mv_par02	 // Loja De                                       ³
//³ mv_par03	 // Cliente Ate                                   ³
//³ mv_par04	 // Loja Ate                                      ³
//³ mv_par05	 // Periodo De                                    ³
//³ mv_par06	 // Periodo Ate                                   ³
//³ mv_par07	 // Status 													  ³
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
Aadd( aOrdem, STR0014 ) // "Tipo de Pendência"

oTipPnd := TRSection():New(oReport,STR0014,{"DUU"},aOrdem,/*Campos do SX3*/,/*Campos do SIX*/) // "Tipo de Pendência"
oTipPnd:SetTotalInLine(.F.)
TRCell():New(oTipPnd,"DUU_TIPPND","DUU",/*cTitle*/,/*Picture*/,2 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTipPnd,"DUU_DESPND","DUU",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| TMSValField(cAliasQry+'->DUU_TIPPND',.F.) },,,,,,.T.)

oPend := TRSection():New(oTipPnd,STR0015,{"DUU","SA1","DT6","DT2"},/*Array com as Ordens*/,/*Campos do SX3*/,/*Campos do SIX*/) // "Pendência"
oPend:SetTotalInLine(.F.)
TRCell():New(oPend,"DUU_FILPND","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Fil.Pend." 
TRCell():New(oPend,"DUU_NUMPND","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Num.Pend"
TRCell():New(oPend,"DUU_DATPND","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Data"
TRCell():New(oPend,"DUU_HORPND","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Hora"
TRCell():New(oPend,"A1_NREDUZ" ,"SA1",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Cliente"
TRCell():New(oPend,"DUU_FILDOC","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Fil.Doc."
TRCell():New(oPend,"DUU_DOC"   ,"DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Docto"
TRCell():New(oPend,"DUU_SERIE" ,"DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Serie"
TRCell():New(oPend,"DUU_FILORI","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Fil.Ori."
TRCell():New(oPend,"DUU_VIAGEM","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Viagem"
TRCell():New(oPend,"DUU_CODOCO","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Cod.Ocor."
TRCell():New(oPend,"DT2_DESCRI","DT2",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Des.Ocor."
TRCell():New(oPend,"DUU_QTDOCO","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Qtde"
TRCell():New(oPend,"DT6_VALMER","DT6",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Val.Merc."
TRCell():New(oPend,"DUU_VALPRE","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Val.Prejuizo"
TRCell():New(oPend,"DUU_DATENC","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Data Enc."
TRCell():New(oPend,"DUU_HORENC","DUU",,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.) // "Hora Enc."
TRCell():New(oPend,"DUU_STATUS","DUU",,/*Picture*/,10 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Status"
If DUU->(FieldPos("DUU_NUMCON")) > 0
	TRCell():New(oPend,"DUU_NUMCON","DUU",,/*Picture*/,6 /*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.) // "Status"
EndIf	

TRFunction():New(oPend:Cell("DT6_VALMER"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
TRFunction():New(oPend:Cell("DUU_VALPRE"),/*cId*/,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,/*lEndSection*/,/*lEndReport*/,/*lEndPage*/)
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
±±³Uso       ³ TMSR330                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cAliasQry,cAliasQry2)

Local cTipVei := ''
Local cFroVei := ''
Local cCodVei := ''
Local cQuery  := ''

//-- Transforma parametros Range em expressao SQL
MakeSqlExpr(oReport:uParam)

//-- Filtragem do relatório
//-- Query do relatório da secao 1
oReport:Section(1):BeginQuery()	

cQuery :="%"
If mv_par07 <> 5
	cQuery += "  AND DUU_STATUS = '" + Alltrim(Str(mv_par07)) + "' "
EndIf
cQuery +="%"

BeginSql Alias cAliasQry
	SELECT DUU_FILPND,DUU_NUMPND,DUU_DATPND,DUU_HORPND,DUU_FILDOC,DUU_DOC,
	   	 DUU_SERIE,DUU_FILORI,DUU_VIAGEM ,DUU_CODOCO,DUU_QTDOCO,DUU_VALPRE,
	   	 DUU_DATENC,DUU_HORENC,DUU_STATUS,DUU_TIPPND,DUU_CODCLI,DUU_LOJCLI
	FROM %table:DUU%
	WHERE DUU_FILIAL = %xFilial:DUU%
		AND DUU_CODCLI BETWEEN %Exp:mv_par01% AND %Exp:mv_par03%
		AND DUU_LOJCLI BETWEEN %Exp:mv_par02% AND %Exp:mv_par04%
		AND DUU_DATPND BETWEEN %Exp:DtoS(mv_par05)% AND %Exp:DtoS(mv_par06)%
		AND %NotDel%
		%Exp:cQuery%
	ORDER BY DUU_TIPPND,DUU_CODCLI,DUU_LOJCLI,DUU_NUMPND,DUU_FILDOC,DUU_DOC,DUU_SERIE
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
oReport:SetMeter(DUU->(LastRec()))

TRPosition():New(oReport:Section(1):Section(1),"SA1",1,{|| xFilial("SA1")+(cAliasQry)->DUU_CODCLI+(cAliasQry)->DUU_LOJCLI })
TRPosition():New(oReport:Section(1):Section(1),"DT6",1,{|| xFilial("DT6")+(cAliasQry)->DUU_FILDOC+(cAliasQry)->DUU_DOC+(cAliasQry)->DUU_SERIE })
TRPosition():New(oReport:Section(1):Section(1),"DT2",1,{|| xFilial("DT2")+(cAliasQry)->DUU_CODOCO })

//-- Utiliza a query do Pai
oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter( { |cParam| (cAliasQry)->DUU_TIPPND == cParam },{ || (cAliasQry)->DUU_TIPPND })

oReport:Section(1):Print()

(cAliasQry)->(DbCloseArea())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSR540R3³ Autor ³ Eduardo de Souza      ³ Data ³ 27/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de Pendencias                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR540R3()	   			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR540R3()

Local wnrel      := "TMSR540"
Local Titulo     := STR0001 // "Relatório de Pendências"
Local cDesc1     := STR0002 // "Emite a relacao de Pendências geradas a partir "
Local cDesc2     := STR0003 // "da rotina de ocorrências conforme os parametros "
Local cDesc3     := STR0007 // "informados"
Local cString    := "DUU"
Local cPerg      := "TMR540"
Local Tamanho    := "G"
Local lEnd       := .F.
Local cNomeProg  := "TMSR540"
Local cAliasTRB  := ""

Private nLastKey  := 0
Private aReturn   := { STR0004, 1, STR0005, 1, 2, 1, "", 1 } // "Zebrado" ### "Administracao"
Private cArqTmp   := ""

//-- Atualiza as perguntas de impressao.
TMSR540SX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Cliente De                                    ³
//³ mv_par02	 // Loja De                                       ³
//³ mv_par03	 // Cliente Ate                                   ³
//³ mv_par04	 // Loja Ate                                      ³
//³ mv_par05	 // Periodo De                                    ³
//³ mv_par06	 // Periodo Ate                                   ³
//³ mv_par07	 // Status 													  ³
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
Processa({||TMSR540Trb(@cAliasTRB) })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| TMSR540Imp(@lEnd,wnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)},Titulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR540TRB³ Autor ³Eduardo de Souza       ³ Data ³ 22/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR540TRB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR540                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR540TRB(cAliasTRB)

Local cQuery      := ""

cAliasTRB := GetNextAlias()
cQuery := " SELECT * "
cQuery += "   FROM " + RetSqlName("DUU") + " DUU "
cQuery += "   WHERE DUU_FILIAL = '" + xFilial("DUU") + "' "
cQuery += "     AND DUU_CODCLI BETWEEN '" + mv_par01 + "' AND '" + mv_par03 + "' "
cQuery += "     AND DUU_LOJCLI BETWEEN '" + mv_par02 + "' AND '" + mv_par04 + "' "
cQuery += "     AND DUU_DATPND BETWEEN '" + DtoS(mv_par05) + "' AND '" + DtoS(mv_par06) + "' "
If mv_par07 <> 5
	cQuery += "  AND DUU_STATUS = '" + Alltrim(Str(mv_par07)) + "' "
EndIf
cQuery += "  AND DUU.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY DUU_TIPPND,DUU_CODCLI,DUU_LOJCLI,DUU_NUMPND,DUU_FILDOC,DUU_DOC,DUU_SERIE "
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

TcSetField(cAliasTRB,"DUU_DATPND","D",8,0)
TcSetField(cAliasTRB,"DUU_DATENC","D",8,0)
TcSetField(cAliasTRB,"DUU_VALPRE","N",TamSx3("DUU_VALPRE")[1],TamSx3("DUU_VALPRE")[2])

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSR540Imp³ Autor ³Eduardo de Souza       ³ Data ³ 22/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao da Analis de Rentabilidade 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSR540Imp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR540                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR540Imp(lEnd,wnrel,cString,cNomeProg,Titulo,Tamanho,cAliasTRB)

Local cbCont    := 00
Local Cbtxt	    := Space( 10 )
Local Cabec1    := ""
Local Cabec2    := ""
Local Cabec3    := ""
Local aRetBox1  := {}
Local cStatus   := ""
Local nTamMer   := TamSx3("DUU_VALPRE")[1]
Local nTamPre   := TamSx3("DUU_VALMER")[1]
Local nTValMer  := 0
Local nTValPre  := 0
Local nTGValMer := 0
Local nTGValPre := 0
Local lNumCon   := DUU->(FieldPos("DUU_NUMCON")) > 0

m_pag := 1
li    := 80

DbSelectArea(cAliasTRB)
DbGoTop()
SetRegua(RecCount())
While (cAliasTRB)->(!Eof())	

	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0006 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf			
                                                  
	If li > 55 
		//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		//Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria   Val.Prejuizo Data Enc.  Hora   Status
		//XX        XXXXXX    XX/XX/XXXX XX:XX XXXXXXXXXXXXXXXXXXXXXXX XX XXXXXX XXX XX XXXXXX XXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99999 999,999,999,99 999,999,999,99 XX/XX/XXXX XX:XX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		If lNumCon
			cabec1 := STR0034 // Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria   Val.Prejuizo Data Enc.  Hora   Status  Nro Conciliacao 
		Else	
			cabec1 := STR0008 // Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria   Val.Prejuizo Data Enc.  Hora   Status
		EndIf	
		Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf

	@ li,000 PSAY (cAliasTRB)->DUU_TIPPND + " - " + Upper(TMSValField((cAliasTRB)+"->DUU_TIPPND",.F.))
	li+=2

	//-- Quebra Por Tipo de Pendencia
	cTipPnd	:= (cAliasTRB)->DUU_TIPPND
	While (cAliasTRB)->(!Eof()) .And. (cAliasTRB)->DUU_TIPPND == cTipPnd
		@ li,000 PSAY (cAliasTRB)->DUU_FILPND
		@ li,010 PSAY (cAliasTRB)->DUU_NUMPND
		@ li,020 PSAY (cAliasTRB)->DUU_DATPND
		@ li,031 PSAY Transform((cAliasTRB)->DUU_HORPND,PesqPict("DUU","DUU_HORPND"))
		@ li,037 PSAY LEFT(Alltrim(Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->DUU_CODCLI+(cAliasTRB)->DUU_LOJCLI,"A1_NREDUZ")),18)
		@ li,057 PSAY (cAliasTRB)->DUU_FILDOC 
		@ li,060 PSAY (cAliasTRB)->DUU_DOC    
		@ li,071 PSAY (cAliasTRB)->DUU_SERIE  
		@ li,075 PSAY (cAliasTRB)->DUU_FILORI
		@ li,078 PSAY (cAliasTRB)->DUU_VIAGEM
		@ li,085 PSAY (cAliasTRB)->DUU_CODOCO
		@ li,091 PSAY SubStr(Posicione("DT2",1,xFilial("DT2")+(cAliasTRB)->DUU_CODOCO,"DT2_DESCRI"),1,30)
		@ li,122 PSAY (cAliasTRB)->DUU_QTDOCO
		nValMer := Posicione("DT6",1,xFilial("DT6")+(cAliasTRB)->DUU_FILDOC+(cAliasTRB)->DUU_DOC+(cAliasTRB)->DUU_SERIE,"DT6_VALMER")
		If ValType(nValMer) <> "N"
			nValMer := 0
		EndIf
		@ li,127 PSAY Right(Transform(nValMer,PesqPict("DT6","DT6_VALMER")),nTamMer)
		@ li,142 PSAY Right(Transform((cAliasTRB)->DUU_VALPRE,PesqPict("DUU","DUU_VALPRE")),nTamPre)
		@ li,157 PSAY (cAliasTRB)->DUU_DATENC
		@ li,168 PSAY Transform((cAliasTRB)->DUU_HORENC,PesqPict("DUU","DUU_HORENC"))
		aRetBox1 := RetSx3Box( Posicione('SX3', 2, 'DUU_STATUS', 'X3CBox()' ),,, 1 )
		cStatus  := AllTrim( aRetBox1[ Ascan( aRetBox1, { |x| x[ 2 ] == (cAliasTRB)->DUU_STATUS} ), 3 ])
		@ li,175 PSAY cStatus
		If lNumCon
			@ li,188 PSAY (cAliasTRB)->DUU_NUMCON
		EndIf	
		
		li++
		nTValMer += nValMer
		nTValPre += (cAliasTRB)->DUU_VALPRE
		(cAliasTRB)->(DbSkip())
        If li > 55 
		   //          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		   //012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
		   //Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria     Val.Premio Data Enc.  Hora   Status
		   //XX        XXXXXX    XX/XX/XXXX XX:XX XXXXXXXXXXXXXXXXXXXXXXX XX XXXXXX XXX XX XXXXXX XXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99999 999,999,999,99 999,999,999,99 XX/XX/XXXX XX:XX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		   If lNumCon
   			   cabec1 := STR0034 // Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria   Val.Prejuizo Data Enc.  Hora   Status  Nro Conciliacao		   
		   Else
			   cabec1 := STR0008 // Fil.Pend. Num.Pend. Data       Hora  Cliente                 Documento     Viagem    Ocorrência                          Qtde  Val.Mercadoria   Val.Prejuizo Data Enc.  Hora   Status
		   EndIf
		   Cabec(titulo,cabec1,cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
  	    EndIf
	EndDo
	li++
	@ li,000 PSAY STR0009 // "Total"
	@ li,127 PSAY Right(Transform(nTValMer,PesqPict("DT6","DT6_VALMER")),nTamMer)
	@ li,142 PSAY Right(Transform(nTValPre,PesqPict("DUU","DUU_VALPRE")),nTamPre)
	nTGValMer += nTValMer
	nTGValPre += nTValPre
	nTValMer := 0
	nTValPre := 0
	li++
	@ li,0 PSAY __PrtThinLine()
	li+=2
EndDo

If nTGValMer > 0 .Or. nTGValPre > 0
	@ li,000 PSAY STR0011 // "Total Geral"
	@ li,127 PSAY Right(Transform(nTGValMer,PesqPict("DT6","DT6_VALMER")),nTamMer)
	@ li,142 PSAY Right(Transform(nTGValPre,PesqPict("DUU","DUU_VALPRE")),nTamPre)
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
±±³Fun‡„o    ³TMSR440SX1³ Autor ³Eduardo de Souza       ³ Data ³ 08/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Perguntas (SX1)                 				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR440SX1()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR440                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSR540SX1()

Local aHlpPor1 := {"Informe o código do cliente inicial"}
Local aHlpEsp1 := {"Informe el codigo del cliente inicial."}
Local aHlpIng1 := {"Enter initial customer code."}
Local aHlpPor2 := {"Informe a loja do cliente inicial"}
Local aHlpEsp2 := {"Informe la tienda del cliente inicial."}
Local aHlpIng2 := {"Enter initial store code."}
Local aHlpPor3 := {"Informe o código do cliente final"}
Local aHlpEsp3 := {"Informe el codigo del cliente final."}
Local aHlpIng3 := {"Enter final customer code."}
Local aHlpPor4 := {"Informe a loja do cliente final"}
Local aHlpEsp4 := {"Informe la tienda del cliente final."}
Local aHlpIng4 := {"Enter final store code."}
Local aHlpPor5 := {"Informe o Periodo Inicial"}
Local aHlpEsp5 := {"Informe el Periodo Inicial."}
Local aHlpIng5 := {"Enter Initial Period."}
Local aHlpPor6 := {"Informe o Periodo Final"}
Local aHlpEsp6 := {"Informe el Periodo Final."}
Local aHlpIng6 := {"Enter Final Period."}
Local aHlpPor7 := {"Informe o status da pendencia"}
Local aHlpEsp7 := {"Informe el estatus de la pendencia."}
Local aHlpIng7 := {"Enter status of pending issue."}

PutSx1( "TMR540", "01","Cliente De ?"	,"¿De Cliente ?"			,"From Customer ?"	,"mv_ch1","C" , 6,0,0,"G","","SA1","001","","mv_par01","","","","","","","","","","","","","","","","",aHlpPor1,aHlpIng1,aHlpEsp1)
PutSx1( "TMR540", "02","Loja De ?"		,"¿De Tienda ?"			,"From unit ?"			,"mv_ch2","C" , 2,0,0,"G","",""   ,"002","","mv_par02","","","","","","","","","","","","","","","","",aHlpPor2,aHlpIng2,aHlpEsp2)
PutSx1( "TMR540", "03","Cliente Até ?"	,"¿A Cliente ?"			,"To Customer ?"		,"mv_ch3","C" , 6,0,0,"G","","SA1","001","","mv_par03","","","","","","","","","","","","","","","","",aHlpPor3,aHlpIng3,aHlpEsp3)
PutSx1( "TMR540", "04","Loja Até ?"		,"¿A Tienda ?"				,"To unit ?"			,"mv_ch4","C" , 2,0,0,"G","",""   ,"002","","mv_par04","","","","","","","","","","","","","","","","",aHlpPor4,aHlpIng4,aHlpEsp4)
PutSx1( "TMR540", "05","Período De ?"	,"¿De Periodo ?"			,"From period ?"		,"mv_ch5","D" , 8,0,0,"G","",""   ,""   ,"","mv_par05","","","","","","","","","","","","","","","","",aHlpPor5,aHlpIng5,aHlpEsp5)
PutSx1( "TMR540", "06","Período Até ?"	,"¿A Periodo ?"			,"To period ?"			,"mv_ch6","D" , 8,0,0,"G","",""   ,""   ,"","mv_par06","","","","","","","","","","","","","","","","",aHlpPor6,aHlpIng6,aHlpEsp6)
PutSx1( "TMR540", "07","Status ?"		,"¿Estatus ?"				,"Status ?"				,"mv_ch7","N" , 1,0,1,"C","",""   ,""   ,"","mv_par07","Em Aberto","Pendiente","","","Indenização Autorizada","Indemnizacion Autorizada","","Indenizada","Indemnizada","","Encerrada","Cerrada","Finished","Todas","Todas","All",aHlpPor7,aHlpIng7,aHlpEsp7)
    

Return Nil

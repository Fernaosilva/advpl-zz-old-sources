#include "protheus.ch"
#include "PMSR040.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmsr040   ³ Autor ³ Fabio Rogerio Pereira   ³ Data ³ 29.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor orcado dos recursos do orcamento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PmsR040()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Orcamento de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data validade de                                   		   ³
//³ MV_PAR04 : Data validade ate                                   		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PMSBLKINT()
	Return Nil
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	PmsR040R4()
Else
    Return PmsR040R3()// Executa versão anterior do fonte
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmsr040R4 ³ Autor ³ Paulo Carnelossi        ³ Data ³ 01/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor orcado dos recursos do orcamento ³±±
±±³          ³Construcao para Release 4                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PmsR040R4()
Local aArea		:= GetArea()
Local cAliasAF1 := "AF1"
Local cAliasAF2 := "AF2"
Local cAliasAF3 := "AF3"
Local cAliasAF4 := "AF4"
Local cAliasSB1 := "SB1"
Local cAliasAE8 := "AE8"
Local cAliasAE1 := "AE1"

Private aABC   := {}
Private nCusto := 0
Private nCustoTsk:= 0
Private nPerAcum := 0
Private lQuebra  := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef( @cAliasAF1, @cAliasAF2, @cAliasAF3, @cAliasAF4, @cAliasSB1, @cAliasAE8, @cAliasAE1)
If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	
oReport:PrintDialog()

RestArea(aArea)
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Paulo Carnelossi       ³ Data ³29/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³ExpC1: Alias da tabela de Orcamento (AF1)                   ³±±
±±³          ³ExpC2: Alias da tabela de Tarefas do Orcamento (AF2)        ³±±
±±³          ³ExpC3: Alias da tabela de Recursos (AE8)                    ³±±
±±³          ³ExpC4: Alias da tabela de Produtos (SB1)                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef( cAliasAF1, cAliasAF2, cAliasAF3, cAliasAF4, cAliasSB1, cAliasAE8, cAliasAE1)
Local aOrdem := {}
Local oReport
Local oOrcto
Local oBreak1, oTotal1
Local oBreak2, oTotal2, oBreak21, oTotal21
Local oBreak3, oTotal3
Local oBreak4, oTotal4
Local oBreak5, oTotal5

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
oReport := TReport():New("PMSR040",STR0002,"PMR040", ;
			{|oReport| ReportPrint(oReport, @cAliasAF1, @cAliasAF2, @cAliasAF3, @cAliasAF4, @cAliasSB1, @cAliasAE8, @cAliasAE1)},;
			STR0001)
//STR0002 //"Curvas ABC dos Orcamentos"
//STR0001 //"Este relatorio ira imprimir as curvas ABC do orcamento conforme os parametros solicitados"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimentar Array aOrdem com as Ordens Disponiveis no relatorio           ³
//³observe que estas ordens nao sao do banco de dados e sim do Array       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aOrdem, STR0003) //"ORCAMENTO+PRODUTO+DESPESA"
aAdd(aOrdem, STR0004) //"TAREFA+PRODUTO+DESPESA"
aAdd(aOrdem, STR0005) //"TAREFA"
aAdd(aOrdem, STR0006) //"COMPOSICAO"
aAdd(aOrdem, STR0007) //"SUB-COMPOSICAO"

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
oOrcto := TRSection():New(oReport,STR0020,{cAliasAF1}, aOrdem/*{}*/, .F., .F.) //"Orçamento"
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
TRCell():New(oOrcto,	"AF1_ORCAME"	,cAliasAF1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasAF1)->AF1_ORCAME})
TRCell():New(oOrcto,	"AF1_DESCRI"	,cAliasAF1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| (cAliasAF1)->AF1_DESCRI})
oOrcto:SetHeaderPage()
oOrcto:SetLineStyle()

//---CRIAR UMA SECTION PARA CADA ORDEM DO RELATORIO----------------------------//

//-----------------------------------------------------------------------------//
oABCOrdem1 := TRSection():New(oReport, STR0037 + STR0032,{cAliasSB1, cAliasAE8, "SX5"}, {}, .F., .F.) //"Ordem"
TRCell():New(oABCOrdem1	,"TIPO"			,cAliasSB1,STR0028/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Tipo"
TRCell():New(oABCOrdem1	,"B1_COD"   	,cAliasSB1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem1	,"B1_DESC"		,cAliasSB1,/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem1	,"B1_UM"			,cAliasSB1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem1	,"AF3_QUANT"	,cAliasAF3,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem1	,"AF3_CUSTD"	,cAliasAF3,STR0029/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Valor"
TRCell():New(oABCOrdem1	,"AF3_CUSTD1"	,cAliasAF3,"% " + STR0030/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Proj."
TRCell():New(oABCOrdem1	,"AF3_CUSTD2"	,cAliasAF3,"% " + STR0031/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Acum."


oBreak1:= TRBreak():New(oABCOrdem1,{||.T.},STR0021)
oTotal1 := TRFunction():New(oABCOrdem1:Cell("AF3_CUSTD"),"NCUSTO" ,"ONPRINT",oBreak1,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal1:ShowHeader()
oTotal1:SetFormula({||nCusto})
oTotal1:SetTotalInLine(.F.) 

//-----------------------------------------------------------------------------//
oABCOrdem2 := TRSection():New(oReport, STR0037 + STR0033, {cAliasAF2,cAliasSB1, cAliasAE8, "SX5"}, {}, .F., .F.) //"Ordem"

TRCell():New(oABCOrdem2	,"AF2_TAREFA"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"AF2_DESCRI"	,cAliasAF2,/*Titulo*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"TIPO"			,cAliasSB1,STR0028/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Tipo"
TRCell():New(oABCOrdem2	,"B1_COD"   	,cAliasSB1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"B1_DESC"		,cAliasSB1,/*Titulo*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"B1_UM"		,cAliasSB1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"AF3_QUANT"	,cAliasAF3,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem2	,"AF3_CUSTD"	,cAliasAF3,STR0029/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Valor"
TRCell():New(oABCOrdem2	,"AF3_CUSTD1"	,cAliasAF3,"% " + STR0030/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Proj."
TRCell():New(oABCOrdem2	,"AF3_CUSTD2"	,cAliasAF3,"% " + STR0031/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Acum."


oBreak2:= TRBreak():New(oABCOrdem2,{||lQuebra := !lQuebra},StrTran(STR0021,".....", " Trf."))
oBreak2:OnBreak({|| lQuebra  := .T. })
oTotal2:= TRFunction():New(oABCOrdem2:Cell("AF3_CUSTD"),"NCUSTOTSK" ,"SUM",oBreak2,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal2:ShowHeader()
oTotal2:SetFormula({||nCustoTsk })
oTotal2:SetTotalInLine(.F.) 

oBreak21:= TRBreak():New(oABCOrdem2,{||.T.},STR0021) //"Total....."
oTotal21:= TRFunction():New(oABCOrdem2:Cell("AF3_CUSTD"),"NCUSTO" ,"ONPRINT",oBreak21,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal21:SetFormula({||nCusto})
oTotal21:SetTotalInLine(.F.) 

//-----------------------------------------------------------------------------//
oABCOrdem3 := TRSection():New(oReport, STR0037 + STR0034,{cAliasAF2}, {}, .F., .F.) //"Ordem"

TRCell():New(oABCOrdem3	,"AF2_TAREFA"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem3	,"AF2_DESCRI"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem3	,"AF2_UM"		,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem3	,"AF2_QUANT"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem3	,"AF3_CUSTD"	,cAliasAF3,STR0029/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Valor"
TRCell():New(oABCOrdem3	,"AF2_CUSPRJ"	,cAliasAF2,"% " + STR0030/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Proj."
TRCell():New(oABCOrdem3	,"AF2_CUSACU"	,cAliasAF2,"% " + STR0031/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Acum."


oBreak3:= TRBreak():New(oABCOrdem3,{||.T.},STR0021)
oTotal3:= TRFunction():New(oABCOrdem3:Cell("AF3_CUSTD"),"NCUSTO" ,"ONPRINT",oBreak3,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal3:ShowHeader()
oTotal3:SetFormula({||nCusto})
oTotal3:SetTotalInLine(.F.) 

//-----------------------------------------------------------------------------//
oABCOrdem4 := TRSection():New(oReport, STR0037 + STR0035, {cAliasAE1}, {}, .F., .F.) //"Ordem"

TRCell():New(oABCOrdem4	,"AF2_COMPOS"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem4	,"AF2_DESCRI"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem4	,"AF2_UM"		,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem4	,"AF3_QUANT"	,cAliasAF3,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem4	,"AF3_CUSTD"	,cAliasAF3,STR0029/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Valor"
TRCell():New(oABCOrdem4	,"AF3_CUSTD1"	,cAliasAF3,"% " + STR0030/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Proj."
TRCell():New(oABCOrdem4	,"AF3_CUSTD2"	,cAliasAF3,"% " + STR0031/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/) //"Acum."

oBreak4:= TRBreak():New(oABCOrdem4,{||.T.},STR0021)
oTotal4:= TRFunction():New(oABCOrdem4:Cell("AF3_CUSTD"),"NCUSTO" ,"ONPRINT",oBreak4,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal4:ShowHeader()
oTotal4:SetFormula({||nCusto})
oTotal4:SetTotalInLine(.F.) 

//-----------------------------------------------------------------------------//
oABCOrdem5 := TRSection():New(oReport, STR0037 + STR0036,{cAliasAE1}, {}, .F., .F.) //"Ordem"

TRCell():New(oABCOrdem5	,"AF2_COMPOS"	,cAliasAF2,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressao}*/)
TRCell():New(oABCOrdem5	,"AE1_DESCRI"  	,cAliasAE1,/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressa}*/)
TRCell():New(oABCOrdem5	,"AF2_UM"		,cAliasSB1,/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressa}*/)
TRCell():New(oABCOrdem5	,"AF3_CUSTD"	,cAliasAF3,"Valor"/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressa}*/)
TRCell():New(oABCOrdem5	,"AF3_CUSTD1"	,cAliasAF3,"% " + STR0030/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressa}*/) //"Proj."
TRCell():New(oABCOrdem5	,"AF3_CUSTD2"	,cAliasAF3,"% " + STR0031/*Titulo*/,"@E 999.99%"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{||bloco-Impressa}*/) //"Acum."

oBreak5:= TRBreak():New(oABCOrdem5,{||.T.},STR0021)
oTotal5:= TRFunction():New(oABCOrdem5:Cell("AF3_CUSTD"),"NCUSTO" ,"ONPRINT",oBreak5,STR0021/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotal5:ShowHeader()
oTotal5:SetFormula({||nCusto})
oTotal5:SetTotalInLine(.F.) 

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Paulo Carnelossi      ³ Data ³29/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de impressao do relatorio utilizando TReport         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³ExpC1: Alias da tabela de Orcamento (AF1)                   ³±±
±±³          ³ExpC2: Alias da tabela de Tarefas do Orcamento (AF2)        ³±±
±±³          ³ExpC3: Alias da tabela de Recursos (AE8)                    ³±±
±±³          ³ExpC4: Alias da tabela de Produtos (SB1)                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport, cAliasAF1, cAliasAF2, cAliasAF3, cAliasAF4, cAliasSB1, cAliasAE8, cAliasAE1)
Local nX       	:= 0
Local nY
Local cTrunca  	:= "1"
Local oOrcto 		 := oReport:Section(1)
Local oABCOrdPrint := oReport:Section(oOrcto:GetOrder()+1)

	oReport:OnPageBreak({||oABCOrdPrint:lPrintHeader := .T.})
	If oOrcto:GetOrder() == 1
		oABCOrdPrint:Cell("TIPO")		:SetBlock({|| aABC[nX,1]})
		oABCOrdPrint:Cell("B1_COD")		:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_COD,;
													If(aABC[nX,1]=="REC",(cAliasAE8)->AE8_RECURS,"") )})
		
		oABCOrdPrint:Cell("B1_DESC")	:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_DESC,;
													If(aABC[nX,1]=="REC",(cAliasAE8)->AE8_DESCRI,aABC[nX,2]) )})
		oABCOrdPrint:Cell("B1_UM")		:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_UM,;
													If(aABC[nX,1]=="REC","HR","") )})
		
		oABCOrdPrint:Cell("AF3_QUANT")	:SetBlock({|| aABC[nX,4] })
		oABCOrdPrint:Cell("AF3_CUSTD")	:SetBlock({|| aABC[nX,5] })
		oABCOrdPrint:Cell("AF3_CUSTD1")	:SetBlock({|| aABC[nX,5]/nCusto*100 })
		oABCOrdPrint:Cell("AF3_CUSTD2")	:SetBlock({|| nPerAcum })
	
	ElseIf	oOrcto:GetOrder() == 2
	
		oABCOrdPrint:Cell("AF2_TAREFA")	:SetBlock({|| (cAliasAF2)->AF2_TAREFA })
		oABCOrdPrint:Cell("AF2_DESCRI")	:SetBlock({|| (cAliasAF2)->AF2_DESCRI })
		oABCOrdPrint:Cell("TIPO")		:SetBlock({|| aABC[nX,1]})
		oABCOrdPrint:Cell("B1_COD")		:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_COD,;
													If(aABC[nX,1]=="REC",(cAliasAE8)->AE8_RECURS,"") )})
		oABCOrdPrint:Cell("B1_DESC")	:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_DESC,;
														If(aABC[nX,1]=="REC",(cAliasAE8)->AE8_DESCRI,aABC[nX,2]) )})
		oABCOrdPrint:Cell("B1_UM")		:SetBlock({|| If(aABC[nX,1]=="PRD", (cAliasSB1)->B1_UM,;
														If(aABC[nX,1]=="REC","HR","") )})
		oABCOrdPrint:Cell("AF3_QUANT")	:SetBlock({|| aABC[nX,4] })
		oABCOrdPrint:Cell("AF3_CUSTD")	:SetBlock({|| aABC[nX,5] })
		oABCOrdPrint:Cell("AF3_CUSTD1")	:SetBlock({|| aABC[nX,5]/nCusto*100 })
		oABCOrdPrint:Cell("AF3_CUSTD2")	:SetBlock({|| nPerAcum })
	
	ElseIf	oOrcto:GetOrder() == 3
	
		oABCOrdPrint:Cell("AF2_TAREFA")	:SetBlock({|| (cAliasAF2)->AF2_TAREFA })
		oABCOrdPrint:Cell("AF2_DESCRI")	:SetBlock({|| aABC[nX,2] })
		oABCOrdPrint:Cell("AF2_UM")		:SetBlock({|| aABC[nX,3]})
		oABCOrdPrint:Cell("AF2_QUANT")	:SetBlock({|| aABC[nX,4] })
		oABCOrdPrint:Cell("AF3_CUSTD")	:SetBlock({|| aABC[nX,5] })
		oABCOrdPrint:Cell("AF2_CUSPRJ")	:SetBlock({|| aABC[nX,5]/nCusto*100 })
		oABCOrdPrint:Cell("AF2_CUSACU")	:SetBlock({|| nPerAcum })
	
	ElseIf	oOrcto:GetOrder() == 4
	
		oABCOrdPrint:Cell("AF2_COMPOS")	:SetBlock({|| aABC[nX,1] })   //"OUTROS"
		oABCOrdPrint:Cell("AF2_DESCRI")	:SetBlock({|| If(aABC[nX,1]=="OTR", STR0022,AE1->AE1_DESCRI) })
		oABCOrdPrint:Cell("AF2_UM")		:SetBlock({|| aABC[nX,3]})
		oABCOrdPrint:Cell("AF3_QUANT")	:SetBlock({|| aABC[nX,4] })
		oABCOrdPrint:Cell("AF3_CUSTD")	:SetBlock({|| aABC[nX,5] })
		oABCOrdPrint:Cell("AF3_CUSTD1")	:SetBlock({|| aABC[nX,5]/nCusto*100 })
		oABCOrdPrint:Cell("AF3_CUSTD2")	:SetBlock({|| nPerAcum })
	
	ElseIf	oOrcto:GetOrder() == 5
	
		oABCOrdPrint:Cell("AF2_COMPOS")	:SetBlock({|| aABC[nX,1] })   //"OUTROS"
		oABCOrdPrint:Cell("AE1_DESCRI")	:SetBlock({|| If(aABC[nX,1]=="OTR", STR0022,AE1->AE1_DESCRI)})
		oABCOrdPrint:Cell("AF2_UM")		:SetBlock({|| aABC[nX,3]})
		oABCOrdPrint:Cell("AF3_CUSTD")	:SetBlock({|| aABC[nX,5] })
		oABCOrdPrint:Cell("AF3_CUSTD1")	:SetBlock({|| aABC[nX,5]/nCusto*100 })
		oABCOrdPrint:Cell("AF3_CUSTD2")	:SetBlock({|| nPerAcum })
	
	EndIf
	
	aABC	   := {}
	nCusto   := 0
	nCustoTsk:= 0
	nPerAcum := 0

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA COMPOSICAO E SUB-COMPOSICAO
1- COMPOSICAO DA TAREFA
2- SUB-COMPOSICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/
	oOrcto:Init()
	
	dbSelectArea(cAliasAF1)
	dbSetOrder(1)
	MsSeek(xFilial("AF1") + Mv_Par01,.T.)
	oReport:SetMeter((cAliasAF1)->(LastRec()))
	
	While (cAliasAF1)->(!Eof() .And. AF1_ORCAME >= Mv_Par01 .And. AF1_ORCAME <= Mv_Par02) .AND. !oReport:Cancel()
	
		oReport:IncMeter()

		// avalia se o orcamento está dentro da validade
		If !Empty((cAliasAF1)->AF1_VALID)
			If (cAliasAF1)->( AF1_VALID < Mv_Par03 .Or. AF1_VALID > Mv_Par04 )
				dbSelectArea(cAliasAF1)
				dbSkip()
				Loop
			EndIf
		EndIf
	
		// se deve truncar ou arredondar as casas decimais
		If (cAliasAF1)->(FieldPos("AF1_TRUNCA"))>0
			cTrunca := (cAliasAF1)->AF1_TRUNCA
		Else
			cTrunca	:= "1"
		EndIf             
		
		// carrega os valores do orcamento
		Pmr040_Ini( oOrcto, @aABC ,@nCusto ,cTrunca, cAliasAF1 )
		
		If (Len(aABC) > 0)
		    
			oOrcto:PrintLine()
			
			oABCOrdPrint:Init()

			For nX:= 1 To Len(aABC)
				
				Do Case 
					Case oOrcto:GetOrder() == 1 //Por Orcamento
						If aABC[nX,1]=="PRD"
							SB1->(dbSetOrder(1))
	  						SB1->(MsSeek(xFilial("SB1")+aABC[nX,2]))
							nPerAcum += aABC[nX,5]/nCusto*100

							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	
                            
	      					oABCOrdPrint:PrintLine()
		                    
						ElseIf aABC[nX,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(MsSeek(xFilial("AE8") + aABC[nX,2]))
							nPerAcum += aABC[nX,5]/nCusto*100

							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	
							
							oABCOrdPrint:PrintLine()

						ElseIf aABC[nX,1]=="DSP"
							nPerAcum += aABC[nX,5]/nCusto*100				
				
							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	
							SX5->(DbSetOrder(1))
							SX5->(MsSeek(xFilial("SX5") + 'FD' + aABC[nX,6]))
							//Esconde  as celulas que nao vao ser impressas
							oABCOrdPrint:Cell("B1_COD"):Hide()
							oABCOrdPrint:Cell("B1_UM"):Hide()
							oABCOrdPrint:Cell("AF3_QUANT"):Hide()
                            
							oABCOrdPrint:PrintLine()

							//Volta exibir as celulas que nao vao ser impressas
							oABCOrdPrint:Cell("B1_COD"):Show()
							oABCOrdPrint:Cell("B1_UM"):Show()
							oABCOrdPrint:Cell("AF3_QUANT"):Show()
							
						EndIf
							
					Case oOrcto:GetOrder() == 2 //Por Tarefa
						nCustoTsk+= aABC[nX,5]
						
						AF2->(dbSetOrder(1))
						AF2->(dbSeek(xFilial("AF2")+(cAliasAF1)->AF1_ORCAME+aABC[nX,3]))
		
						If aABC[nX,1] == "PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial("SB1")+aABC[nX,2]))
							nPerAcum += aABC[nX,5]/nCusto*100

							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	
										
							oABCOrdPrint:PrintLine()
							
						ElseIf aABC[nX,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(MsSeek(xFilial("AE8") + aABC[nX,2]))
							nPerAcum += aABC[nX,5]/nCusto*100
							
							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	

							oABCOrdPrint:PrintLine()
	                    

						ElseIf aABC[nX,1] == "DSP"
							nPerAcum += aABC[nX,5]/nCusto*100
							
							If oABCOrdPrint:lPrintHeader
								oABCOrdPrint:PrintHeader()
								oABCOrdPrint:lPrintHeader := .F.
							EndIf	
							SX5->(DbSetOrder(1))
							SX5->(MsSeek(xFilial("SX5") + 'FD' + aABC[nX,6]))
							//Esconde  as celulas que nao vao ser impressas
							oABCOrdPrint:Cell("B1_COD"):Hide()
							oABCOrdPrint:Cell("B1_UM"):Hide()
							oABCOrdPrint:Cell("AF3_QUANT"):Hide()
                            
		                    oABCOrdPrint:PrintLine()

							//Exibe as celulas que nao vao ser impressas
							oABCOrdPrint:Cell("B1_COD"):Show()
							oABCOrdPrint:Cell("B1_UM"):Show()
							oABCOrdPrint:Cell("AF3_QUANT"):Show()

						EndIf	
	
					Case oOrcto:GetOrder() == 3 //Tarefas
					
						nPerAcum += aABC[nX,5]/nCusto*100

						AF2->(dbSetOrder(1))
						AF2->(dbSeek(xFilial("AF9")+AF1->AF1_ORCAME+aABC[nx,1]))
						
						oABCOrdPrint:PrintLine()

					Case oOrcto:GetOrder() == 4 //Composicao
						If (aABC[nX,1] != "OTR")
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nX,1]))
						EndIf
						nPerAcum += aABC[nX,5]/nCusto*100
						
						oABCOrdPrint:PrintLine()

					Case oOrcto:GetOrder() == 5   //Sub-Composicao
						nPerAcum += aABC[nX,5]/nCusto*100
					
						If (aABC[nX,1] != "OTR")
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nX,2]))
						EndIf 
						
						oABCOrdPrint:PrintLine()
	
		        EndCase
                
            	If oOrcto:GetOrder() == 2 //Por Tarefa
					nCustoTsk:= 0
				EndIf

			Next
			
			oABCOrdPrint:Finish()
    
		EndIf
		
		aABC     := {}
		nPerAcum := 0
		nCustoTsk:= 0
		nCusto   := 0
		
		dbSelectArea(cAliasAF1)
		dbSkip()
	EndDo
	
	If oReport:Cancel()
		oReport:Say( oReport:Row()+1 ,10 ,STR0038) //"*** CANCELADO PELO OPERADOR ***"
	EndIf

	oOrcto:Finish()
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR040Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³29.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do orcamento								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr040Ini(aPar1, nPar1)				                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr040_Ini( oOrcto, aABC ,nCusto ,cTrunca, cAliasAF1 )
Local aArea    := GetArea()
Local nPos     := 0
Local nQuantAF3:= 0
Local nValorAF4:= 0
Local cCompos  := ""	
Local nDecCst  := TamSX3("AF3_CUSTD")[2]

DEFAULT cTrunca  := "1"

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA COMPOSICAO E SUB-COMPOSICAO
1- COMPOSICAO
2- SUB-COMPOSICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/

If oOrcto:GetOrder() == 1 .Or. oOrcto:GetOrder() == 2
	dbSelectArea("AF2")
	dbSetOrder(1)
	MsSeek(xFilial("AF2")+(cAliasAF1)->AF1_ORCAME)
	While !Eof() .And. (xFilial("AF2")+(cAliasAF1)->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)

			// verifica os produtos do orcamento
			dbSelectArea("AF3")
			dbSetOrder(1)
			If MsSeek(xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
									
					If oOrcto:GetOrder() == 1 //Por Orcamento
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AF3->AF3_PRODUT})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AF3->AF3_RECURS})
						EndIf

					ElseIf oOrcto:GetOrder() == 2 //Por Tarefa
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AF3->AF3_PRODUT .And. x[3]== AF3->AF3_TAREFA})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AF3->AF3_RECURS .And. x[3]== AF3->AF3_TAREFA})
						EndIf
					EndIf
		
					nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3->AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT)
					If (nPos > 0)
						aABC[nPos,4]+= nQuantAF3
						aABC[nPos,5]+= xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					Else
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							aAdd(aABC,{"PRD",AF3->AF3_PRODUT,AF3->AF3_TAREFA,nQuantAF3,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)})
						Else                                                                                                                                            
							aAdd(aABC,{"REC",AF3->AF3_RECURS,AF3->AF3_TAREFA,nQuantAF3,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)})
						Endif
					EndIf
						
					nCusto += xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					dbSelectArea("AF3")
					dbSkip()
				End
			EndIf
			
			// verifica as despesa do orcamento
			dbSelectArea("AF4")
			dbSetOrder(1)
			If MsSeek(xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF4->AF4_FILIAL+AF4->AF4_ORCAME+AF4->AF4_TAREFA)
									
					If oOrcto:GetOrder() == 1 //Por Orcamento
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AF4->AF4_DESCRI})
		
					ElseIf oOrcto:GetOrder() == 2 //Por Tarefa
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AF4->AF4_DESCRI .And. x[3] == AF4->AF4_TAREFA})
					EndIf
		
					nValorAF4:= PMSTrunca(cTrunca,PmsAF4Valor(AF2->AF2_QUANT,AF4->AF4_VALOR),nDecCst ,AF2->AF2_QUANT)
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					Else
						aAdd(aABC,{"DSP",AF4->AF4_DESCRI,AF4->AF4_TAREFA,0,xMoeda(nValorAF4,AF4->AF4_MOEDA,1),AF4->AF4_TIPOD})
					EndIf
						
					nCusto += xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					
					dbSelectArea("AF4")
					dbSkip()
				End
			EndIf
		    
			dbSelectArea("AF2")
			dbSkip()
	EndDo
	
ElseIf oOrcto:GetOrder() == 3 //Tarefa
	dbSelectArea("AF2")
	dbSetOrder(1)
	 MsSeek(xFilial("AF2")+(cAliasAF1)->AF1_ORCAME)
	While !Eof() .And. (xFilial("AF2")+(cAliasAF1)->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)

		nPos     := aScan(aABC,{|x| x[1] == AF2->AF2_TAREFA})

		If (nPos > 0)
			aABC[nPos,5]+= AF2->AF2_CUSTO
			aABC[nPos,4]+= AF2->AF2_QUANT
		Else
			aAdd(aABC,{AF2->AF2_TAREFA,AF2->AF2_DESCRI,AF2->AF2_UM,AF2->AF2_QUANT,AF2->AF2_CUSTO})
		EndIf
					
		nCusto += AF2->AF2_CUSTO
		dbSelectArea("AF2")
		dbSkip()
	EndDo

ElseIf oOrcto:GetOrder() == 4 //Composicao
	dbSelectArea("AF2")
	dbSetOrder(3)
	MsSeek(xFilial("AF2")+(cAliasAF1)->AF1_ORCAME)
	While !Eof() .And. (xFilial("AF2")+(cAliasAF1)->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)

		
		// analisa se e uma composicao
		If !Empty(AF2->AF2_COMPOS)
			nPos     := aScan(aABC,{|x| x[1] == AF2->AF2_COMPOS})
	
			If (nPos > 0)
				aABC[nPos,5]+= AF2->AF2_CUSTO
				aABC[nPos,4]+= AF2->AF2_QUANT
			Else
				aAdd(aABC,{AF2->AF2_COMPOS,"",AF2->AF2_UM,AF2->AF2_QUANT,AF2->AF2_CUSTO})
			EndIf
		Else
			nPos     := aScan(aABC,{|x| x[1] == "OTR"})
	
			If (nPos > 0)
				aABC[nPos,5]+= AF2->AF2_CUSTO
				aABC[nPos,4]+= AF2->AF2_QUANT
			Else
				aAdd(aABC,{"OTR","--","--",AF2->AF2_QUANT,AF2->AF2_CUSTO})
			EndIf
		EndIf

		// soma o custo de todas as tarefas sempre
		nCusto += AF2->AF2_CUSTO
	    
		dbSelectArea("AF2")
		dbSkip()
	EndDo

ElseIf oOrcto:GetOrder() == 5 //Sub-Composicao
	dbSelectArea("AF2")
	dbSetOrder(3)
	MsSeek(xFilial("AF2")+(cAliasAF1)->AF1_ORCAME)
	While !Eof() .And. (xFilial("AF2")+(cAliasAF1)->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)
		If !Empty(AF2->AF2_COMPOS)

			// verifica os produtos do orcamento
			dbSelectArea("AF3")
			dbSetOrder(1)
			If MsSeek(xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
					
					// calcula a quantidade de produtos pertencentes a sub-composicao
					nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3->AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT)

					// verifica se o produto pertence a alguma sub-composicao
					// caso nao pertenca adiciona o valor do produto em Outros
					cCompos:= IIf(!Empty(AF3->AF3_COMPOS),AF3->AF3_COMPOS,AF2->AF2_COMPOS)
					nPos   := aScan(aABC,{|x| x[2]== cCompos})
					
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					Else
						aAdd(aABC,{AF2->AF2_COMPOS,cCompos,AF2->AF2_UM,0,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst,AF2->AF2_QUANT ),AF3->AF3_MOEDA,1)})
					EndIf
						
					nCusto += xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					dbSelectArea("AF3")
					dbSkip()
				End
			EndIf
			
			// verifica as despesa do orcamento
			dbSelectArea("AF4")
			dbSetOrder(1)
			If MsSeek(xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF4->AF4_FILIAL+AF4->AF4_ORCAME+AF4->AF4_TAREFA)
									
					// calcula o valor da despesa da sub-composicao
					nValorAF4:= PMSTrunca(cTrunca,PmsAF4Valor(AF2->AF2_QUANT,AF4->AF4_VALOR),nDecCst ,AF2->AF2_QUANT)

						// verifica se a despesa pertence a alguma sub-composicao
					// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos:= IIf(!Empty(AF4->AF4_COMPOS),AF4->AF4_COMPOS,AF2->AF2_COMPOS)
					nPos   := aScan(aABC,{|x| x[2]== AF4->AF4_COMPOS})
			
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					Else
						aAdd(aABC,{AF2->AF2_COMPOS,cCompos,AF2->AF2_UM,0,nValorAF4})
					EndIf
												
					nCusto += xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					
					dbSelectArea("AF4")
					dbSkip()
				End
			EndIf
		Else

			// soma o custo de todas as tarefas sempre
			nCusto += AF2->AF2_CUSTO

			nPos     := aScan(aABC,{|x| x[1] == "OTR"})
			If (nPos > 0)
				aABC[nPos,5]+= AF2->AF2_CUSTO
			Else
				aAdd(aABC,{"OTR","--","--",0,AF2->AF2_CUSTO})
			EndIf

		EndIf
		    
		dbSelectArea("AF2")
		dbSkip()
	EndDo
	
EndIf

aABC := aSort(aABC,,,{|x,y| x[5] > y[5]})

RestArea(aArea)
Return( .T. )

//----------------------------RELEASE 03------------------------------------------//

#define CHRCOMP If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmsr040R3 ³ Autor ³ Fabio Rogerio Pereira   ³ Data ³ 29.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor orcado dos recursos do orcamento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                              ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PmsR040R3()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir as curvas ABC do orcamento conforme os parametros solicitados"
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "AF1"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "PMSR040"

// caso ultrapasse, utiliza o tamanho grande de Lay-Out
Private Titulo  := STR0002 //"Curvas ABC dos Orcamentos"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132 //80/132/220
Private nli     := 100 // Contador de Linhas
Private aOrdem  := {STR0003,STR0004,STR0005,STR0006,STR0007} //"ORCAMENTO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA"###"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO"
Private cPerg   := "PMR040"  // Pergunta do Relatorio
Private aReturn := { STR0008, 1,STR0009, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd        := .F.// Controle de cancelamento do relatorio
Private lAbortPrint := .F.// Controle de cancelamento do relatorio
Private m_pag   := 1  // Contador de Paginas
Private nLastKey:= 0  // Controla o cancelamento da SetPrint e SetDefault
Private nomeprog 	:= "PMSR040"
Private Cabec1 		:= STR0010 //"CODIGO E DESCRICAO                                            UM       QUANTIDADE VALOR UNITARIO VALOR    TOTAL PERCENTO % ACUMULADO"
Private Cabec2 		:= ""

// verifica as Perguntas Selecionadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Orcamento de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data validade de                                   		   ³
//³ MV_PAR04 : Data validade ate                                   		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() //Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	dbClearFilter() //Set Filter to
	Return
Endif



RptStatus({|lEnd| PMRDet040(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMRDet040   ³ Autor ³Fabio Rogerio Pereira³ Data ³29.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe da estrutura                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PmrDet040(cPar1, nPar1, aPar1, nPar2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PmrDet040(lEnd,wnRel,cString,nomeprog,Titulo)
Local aABC	   := {}
Local nCusto   := 0
Local nCustoTsk:= 0
Local nX       := 0
Local nPerAcum := 0
Local cTrunca  := "1"

Private Cabec1 := ""
Private Cabec2 := ""

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA COMPOSICAO E SUB-COMPOSICAO
1- COMPOSICAO DA TAREFA
2- SUB-COMPOSICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/

	Do Case 
		Case aReturn[8] == 1
			//Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum.
			//XXX  123456789012345   1234567890123456789012345678901234567890  12    999999999999.99    999,999,999,999.99    999.99%    999.99%
			Cabec1	:= STR0011 //"Tp.      Codigo                  Descricao                       UM         Quantidade             Valor         %Proj.     %Acum."
			Cabec2	:= ""
			Titulo  := STR0012 //"Curva ABC dos Recursos dos Orcamentos"
		Case aReturn[8] == 2
			//Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum.
			//123456789012 12345678901234567890 XXX 123456789012345 1234567890123456789012 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
			Cabec1	:= STR0013 //"Tarefa       Descricao            Tp. Codigo           Descricao            UM      Quantidade           Valor      %Proj.  %Acum."
			Cabec2	:= ""
			Titulo  := STR0012 //"Curva ABC dos Recursos dos Orcamentos"
		Case aReturn[8] == 3
			//Tarefa       Descricao                                                       UM      Quantidade              Custo %Proj.  %Acum.
			//123456789012 123456789012345678901234567890123456789012345678901234567890123 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
			Cabec1	:= STR0014 //"Tarefa         Descricao                                                      UM    Quantidade           Custo      %Proj.  %Acum."
			Cabec2	:= ""
			Titulo  := STR0015 //"Curva ABC das Tarefas dos Orcamentos"
		Case aReturn[8] == 4
			//"Composicao  Descricao                                                       UM      Quantidade              Custo %Proj.  %Acum."
			//123456789012 123456789012345678901234567890123456789012345678901234567890123 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
			Cabec1	:= STR0016 //"Composicao     Descricao                                                      UM    Quantidade           Custo      %Proj.  %Acum."
			Cabec2	:= ""
			Titulo  := STR0017 //"Curva ABC das Composicoes dos Orcamentos"
	
		Case aReturn[8] == 5
			//"Composicao     Descricao              Sub-Compos.    Descricao                      Quantidade           Custo      %Proj.  %Acum."
			//123456789012 123456789012345678901234567890123456789012345678901234567890123 12 999999999999.99 999,999,999,999.99 999.99% 999.99%
			Cabec1	:= STR0018 //"Sub-Compos.    Descricao                                                      UM    Quantidade           Custo      %Proj.  %Acum."
			Cabec2	:= ""
			Titulo  := STR0019 //"Curva ABC das Sub-Composicoes dos Orcamentos"
	EndCase
	
//PmsNewProc()
SetRegua(AF1->(RecCount()))

/*
CODIGO E DESCRICAO                                           UM        QUANTIDADE VALOR UNITARIO    VALOR TOTAL PERCENTO % ACUMULADO
EDT 1 - EDT                                                        9.999.999.9999 999.999.999.99 999.999.000,00   100.00 %  100.00 %
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Orcamento de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data validade de                                   		   ³
//³ MV_PAR04 : Data validade ate                                   		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("AF1")
	dbSetOrder(1)
	MsSeek(xFilial("AF1") + Mv_Par01,.T.)
	
	While !Eof() .And. (AF1->AF1_ORCAME >= Mv_Par01) .And. (AF1->AF1_ORCAME <= Mv_Par02)

		// verifica o cancelamento pelo usuario..
		If lAbortPrint
			@nLi,01 PSAY STR0038 //"*** Cancelado pelo Usuario ***"
			Exit
		Endif
	
		// avalia se o orcamento e valido
		If (!Empty(AF1->AF1_VALID) .And. (AF1->AF1_VALID < Mv_Par03 .Or. AF1->AF1_VALID > Mv_Par04))
			
			dbSelectArea("AF1")
			dbSkip()
			Loop
		EndIf
	
		// se deve truncar ou arredondar as casas decimais
		If AF1->(FieldPos("AF1_TRUNCA"))>0
			cTrunca := AF1->AF1_TRUNCA
		Else
			cTrunca	:= "1"
		EndIf             
		
		// carrega os valores do orcamento
		Pmr040Ini( @aABC ,@nCusto ,cTrunca )
	
		If (Len(aABC) > 0)
			If nLi > 58
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf
	
			@ nLi,00 PSAY __PrtThinLine()
			nLi++
	
			@ nLi,000 PSAY STR0020+": " + AF1->AF1_ORCAME + " - " + AF1->AF1_DESCRI //"Orcamento: "
			nLi++
		
			@ nLi,00 PSAY __PrtThinLine()
			nLi++
	
			For nX:= 1 To Len(aABC)
				If nLi > 58
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
		
	
				Do Case 
					Case aReturn[8] == 1 //Por Orcamento
						If aABC[nx,1]=="PRD"
							SB1->(dbSetOrder(1))
	  					SB1->(MsSeek(xFilial("SB1")+aABC[nx,2]))
							@ nLi,000 PSAY "PRD"
							@ nLi,005 PSAY SB1->B1_COD
							@ nLi,023 PSAY SUBSTR(SB1->B1_DESC,1,30)
							@ nLi,065 PSAY SB1->B1_UM
							@ nLi,071 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
							@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
		
						ElseIf aABC[nx,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
							@ nLi,000 PSAY "REC"
							@ nLi,005 PSAY AE8->AE8_RECURS
							@ nLi,023 PSAY SUBSTR(AE8->AE8_DESCRI,1,30)
							@ nLi,065 PSAY "HR"
							@ nLi,071 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
							@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++

						ElseIf aABC[nx,1]=="DSP"
							@ nLi,000 PSAY "DSP"
							@ nLi,023 PSAY aABC[nx,2]
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF4","AF4_VALOR")
							@ nLi,112 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100				
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
						EndIf
							
					Case aReturn[8] == 2 //Por Tarefa
						nCustoTsk+= aABC[nx,5]
						AF2->(dbSetOrder(1))
						AF2->(dbSeek(xFilial("AF2")+AF1->AF1_ORCAME+aABC[nx,3]))
		
						If aABC[nx,1] == "PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial("SB1")+aABC[nx,2]))

							@ nLi,000 PSAY AF2->AF2_TAREFA
							
							If Len(AF2->AF2_TAREFA) > 12
								nLi++
							EndIf
							
							@ nLi,013 PSAY Substr(AF2->AF2_DESCRI,1,19)
							@ nLi,034 PSAY "PRD"
							@ nLi,038 PSAY SB1->B1_COD
							@ nLi,054 PSAY Substr(SB1->B1_DESC,1,20)
							@ nLi,077 PSAY SB1->B1_UM
							@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
							@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
		
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
							
						ElseIf aABC[nx,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
							@ nLi,000 PSAY AF2->AF2_TAREFA
							
							If Len(AF2->AF2_TAREFA) > 12
								nLi++							
							EndIf
							
							@ nLi,013 PSAY Substr(AF2->AF2_DESCRI,1,19)
							@ nLi,034 PSAY "REC"
							@ nLi,038 PSAY AE8->AE8_RECURS
							@ nLi,054 PSAY Substr(AE8->AE8_DESCRI,1,20)
							@ nLi,077 PSAY "HR"
							@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
							@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
		
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++

						ElseIf aABC[nx,1] == "DSP"
							@ nLi,000 PSAY AF2->AF2_TAREFA
							
							If Len(AF2->AF2_TAREFA) > 12
								nLi++
							EndIf
							
							@ nLi,013 PSAY Substr(AF2->AF2_DESCRI,1,19)
							@ nLi,034 PSAY "DSP"
							@ nLi,054 PSAY Substr(aABC[nx,2],1,20)
							@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
							@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
						EndIf	
	
					Case aReturn[8] == 3 //Tarefas
						@ nLi,000 PSAY aABC[nx,1]
						@ nLi,015 PSAY Left(aABC[nx,2],55)
						@ nLi,078 PSAY aABC[nx,3]
						@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
						@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
						@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++
	
					Case (aReturn[8] == 4) //Composicao
						If (aABC[nx,1] == "OTR")
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY STR0022  //"OUTROS"
						Else
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nx,1]))
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY Left(AE1->AE1_DESCRI,55)
						EndIf
						
						@ nLi,078 PSAY aABC[nx,3]
						@ nLi,080 PSAY aABC[nx,4] PICTURE PesqPict("AF3","AF3_QUANT")
						@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
						@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++
	
					Case (aReturn[8] == 5)   //Sub-Composicao
						If (aABC[nx,1] == "OTR")
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY STR0022  //"OUTROS"
						Else
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nx,2]))
							@ nLi,000 PSAY aABC[nx,2]
							@ nLi,015 PSAY Left(AE1->AE1_DESCRI,55)
						EndIf
						
						@ nLi,078 PSAY aABC[nx,3]
						@ nLi,096 PSAY aABC[nx,5] PICTURE PesqPict("AF3","AF3_CUSTD")
						@ nLi,115 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,123 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++                    
		        EndCase
						
				If aReturn[8] == 2 //Por Tarefa	
					nLi++
					@ nLi,075 PSAY STR0021 //"Total....."
					@ nLi,096 PSAY nCustoTsk  PICTURE PesqPict("AF3","AF3_CUSTD")
					nLi++
					
					nCustoTsk:= 0
				EndIf
			Next    
	
			nLi++
			@ nLi,00 PSAY __PrtThinLine()
		
			nLi++
			@ nLi,075 PSAY STR0021 //"Total....."
			@ nLi,096 PSAY nCusto  PICTURE PesqPict("AF3","AF3_CUSTD")
			nLi+=2
	
		EndIf
		
		aABC     := {}
		nPerAcum := 0
		nCustoTsk:= 0
		nCusto   := 0
		//PmsIncProc()
		IncRegua()
		dbSelectArea("AF1")
		dbSkip()
	End
	If (Len(aABC) > 0)
		Roda(0,"",Tamanho)
	EndIf
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR040Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³29.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do orcamento								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr040Ini(aPar1, nPar1)				                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr040Ini( aABC ,nCusto ,cTrunca )
Local aArea    := GetArea()
Local nPos     := 0
Local nQuantAF3:= 0
Local nValorAF4:= 0
Local cCompos  := ""	
Local nDecCst  := TamSX3("AF3_CUSTD")[2]

DEFAULT cTrunca  := "1"

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS
1- TIPO (PRD/DSP)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA

PARA TAREFAS
1- TAREFA
2- DESCRICAO TAREFA
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA COMPOSICAO E SUB-COMPOSICAO
1- COMPOSICAO
2- SUB-COMPOSICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/

If (aReturn[8] == 1 .Or. aReturn[8] == 2) 
	dbSelectArea("AF2")
	dbSetOrder(1)
	If MsSeek(xFilial("AF2")+AF1->AF1_ORCAME)
		While !Eof() .And. (xFilial("AF2")+AF1->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)

			// verifica os produtos do orcamento
			dbSelectArea("AF3")
			dbSetOrder(1)
			If MsSeek(xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
									
					If aReturn[8] == 1 //Por Orcamento
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AF3->AF3_PRODUT})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AF3->AF3_RECURS})
						EndIf

					ElseIf aReturn[8] == 2 //Por Tarefa
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AF3->AF3_PRODUT .And. x[3]== AF3->AF3_TAREFA})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AF3->AF3_RECURS .And. x[3]== AF3->AF3_TAREFA})
						EndIf
					EndIf
		
					nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3->AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT)
					If (nPos > 0)
						aABC[nPos,4]+= nQuantAF3
						aABC[nPos,5]+= xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					Else
						If ((AF3->(FieldPos("AF3_RECURS")) > 0 .And. Empty(AF3->AF3_RECURS))) .Or. AF3->(FieldPos("AF3_RECURS")) <= 0
							aAdd(aABC,{"PRD",AF3->AF3_PRODUT,AF3->AF3_TAREFA,nQuantAF3,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)})
						Else                                                                                                                                            
							aAdd(aABC,{"REC",AF3->AF3_RECURS,AF3->AF3_TAREFA,nQuantAF3,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)})
						Endif
					EndIf
						
					nCusto += xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
					//PmsIncProc()
					dbSelectArea("AF3")
					dbSkip()
				End
			EndIf
			
			// verifica as despesa do orcamento
			dbSelectArea("AF4")
			dbSetOrder(1)
			If MsSeek(xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
				While !Eof() .And. (xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF4->AF4_FILIAL+AF4->AF4_ORCAME+AF4->AF4_TAREFA)
									
					If aReturn[8] == 1 //Por Orcamento
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AF4->AF4_DESCRI})
		
					ElseIf aReturn[8] == 2 //Por Tarefa
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AF4->AF4_DESCRI .And. x[3] == AF4->AF4_TAREFA})
					EndIf
		
					nValorAF4:= PMSTrunca(cTrunca,PmsAF4Valor(AF2->AF2_QUANT,AF4->AF4_VALOR),nDecCst ,AF2->AF2_QUANT)
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					Else
						aAdd(aABC,{"DSP",AF4->AF4_DESCRI,AF4->AF4_TAREFA,0,xMoeda(nValorAF4,AF4->AF4_MOEDA,1)})
					EndIf
						
					nCusto += xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
					
					//PmsIncProc()
					dbSelectArea("AF4")
					dbSkip()
				End
			EndIf
		    
			//PmsIncProc()
			dbSelectArea("AF2")
			dbSkip()
		End
	EndIf	
	
ElseIf aReturn[8] == 3 //Tarefa
	dbSelectArea("AF2")
	dbSetOrder(1)
	If MsSeek(xFilial("AF2")+AF1->AF1_ORCAME)
		While !Eof() .And. (xFilial("AF2")+AF1->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)

			nPos     := aScan(aABC,{|x| x[1] == AF2->AF2_TAREFA})
	
			If (nPos > 0)
				aABC[nPos,5]+= AF2->AF2_CUSTO
				aABC[nPos,4]+= AF2->AF2_QUANT
			Else
				aAdd(aABC,{AF2->AF2_TAREFA,AF2->AF2_DESCRI,AF2->AF2_UM,AF2->AF2_QUANT,AF2->AF2_CUSTO})
			EndIf
						
			nCusto += AF2->AF2_CUSTO
			//PmsIncProc()
			dbSelectArea("AF2")
			dbSkip()
		End
	EndIf

ElseIf aReturn[8] == 4 //Composicao
	dbSelectArea("AF2")
	dbSetOrder(3)
	If MsSeek(xFilial("AF2")+AF1->AF1_ORCAME)
		While !Eof() .And. (xFilial("AF2")+AF1->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)
	
			
			// analisa se e uma composicao
			If !Empty(AF2->AF2_COMPOS)
				nPos     := aScan(aABC,{|x| x[1] == AF2->AF2_COMPOS})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF2->AF2_CUSTO
					aABC[nPos,4]+= AF2->AF2_QUANT
				Else
					aAdd(aABC,{AF2->AF2_COMPOS,"",AF2->AF2_UM,AF2->AF2_QUANT,AF2->AF2_CUSTO})
				EndIf
			Else
				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF2->AF2_CUSTO
					aABC[nPos,4]+= AF2->AF2_QUANT
				Else
					aAdd(aABC,{"OTR","--","--",AF2->AF2_QUANT,AF2->AF2_CUSTO})
				EndIf
			EndIf

			// soma o custo de todas as tarefas sempre
			nCusto += AF2->AF2_CUSTO
		    
			//PmsIncProc()
			dbSelectArea("AF2")
			dbSkip()
		End
	EndIf	

ElseIf aReturn[8] == 5 //Sub-Composicao
	dbSelectArea("AF2")
	dbSetOrder(3)
	If MsSeek(xFilial("AF2")+AF1->AF1_ORCAME)
		While !Eof() .And. (xFilial("AF2")+AF1->AF1_ORCAME == AF2->AF2_FILIAL+AF2->AF2_ORCAME)
			If !Empty(AF2->AF2_COMPOS)

				// verifica os produtos do orcamento
				dbSelectArea("AF3")
				dbSetOrder(1)
				If MsSeek(xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
					While !Eof() .And. (xFilial("AF3")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF3->AF3_FILIAL+AF3->AF3_ORCAME+AF3->AF3_TAREFA)
						
						// calcula a quantidade de produtos pertencentes a sub-composicao
						nQuantAF3:= PmsAF3Quant(AF3->AF3_ORCAME,AF3->AF3_TAREFA,AF3->AF3_PRODUT,AF2->AF2_QUANT,AF3->AF3_QUANT)

						// verifica se o produto pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor do produto em Outros
						cCompos:= IIf(!Empty(AF3->AF3_COMPOS),AF3->AF3_COMPOS,AF2->AF2_COMPOS)
						nPos   := aScan(aABC,{|x| x[2]== cCompos})
						
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
						Else
							aAdd(aABC,{AF2->AF2_COMPOS,cCompos,AF2->AF2_UM,0,xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst,AF2->AF2_QUANT ),AF3->AF3_MOEDA,1)})
						EndIf
							
						nCusto += xMoeda(PMSTrunca(cTrunca,nQuantAF3 * AF3->AF3_CUSTD,nDecCst ,AF2->AF2_QUANT),AF3->AF3_MOEDA,1)
						//PmsIncProc()
						dbSelectArea("AF3")
						dbSkip()
					End
				EndIf
				
				// verifica as despesa do orcamento
				dbSelectArea("AF4")
				dbSetOrder(1)
				If MsSeek(xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA)
					While !Eof() .And. (xFilial("AF4")+AF2->AF2_ORCAME+AF2->AF2_TAREFA == AF4->AF4_FILIAL+AF4->AF4_ORCAME+AF4->AF4_TAREFA)
										
						// calcula o valor da despesa da sub-composicao
						nValorAF4:= PMSTrunca(cTrunca,PmsAF4Valor(AF2->AF2_QUANT,AF4->AF4_VALOR),nDecCst ,AF2->AF2_QUANT)

						// verifica se a despesa pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos:= IIf(!Empty(AF4->AF4_COMPOS),AF4->AF4_COMPOS,AF2->AF2_COMPOS)
						nPos   := aScan(aABC,{|x| x[2]== AF4->AF4_COMPOS})
				
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
						Else
							aAdd(aABC,{AF2->AF2_COMPOS,cCompos,AF2->AF2_UM,0,nValorAF4})
						EndIf
													
						nCusto += xMoeda(nValorAF4,AF4->AF4_MOEDA,1)
						
						//PmsIncProc()
						dbSelectArea("AF4")
						dbSkip()
					End
				EndIf
			Else

				// soma o custo de todas as tarefas sempre
				nCusto += AF2->AF2_CUSTO

				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
				If (nPos > 0)
					aABC[nPos,5]+= AF2->AF2_CUSTO
				Else
					aAdd(aABC,{"OTR","--","--",0,AF2->AF2_CUSTO})
				EndIf

			EndIf
			    
			//PmsIncProc()
			dbSelectArea("AF2")
			dbSkip()
		End
	EndIf	
	
EndIf

aABC := aSort(aABC,,,{|x,y| x[5] > y[5]})

RestArea(aArea)
Return( .T. )

#INCLUDE "PMSR016.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PMSR016  ºAutor  ³ Totvs              º Data ³  15/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³Impressao de Terafas por Composicao Auxiliar.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PMSR016(cAlias,nReg,nOpcx)
Private lAE2_Produt
Private nTotTrf		:= 0
Private nParcTrf	:= 0
Private cItem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW,R3 SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUS.PRW !!!",{"Ok"})
	Return
EndIf
If !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSA.PRX !!!",{"Ok"})
	Return
EndIf
If !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	Aviso("Atencao","Atualizar patch do programa SIGACUSB.PRX !!!",{"Ok"})
	Return
EndIf
           
If FindFunction("TRepInUse")
	AjustaSX1()
	PMSR016R4(cAlias,nReg,nOpcx)
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR016R4 ³ Autor ³ Totvs                 ³ Data ³ 15/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Cadastro das Composicoes                       ³±±
±±³          ³Conversao do relatorio para release 4 - classe TReport      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR016R4(cAlias,nReg,nOpcx)
Local oReport

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()
If !Empty( oReport:uParam )
	Pergunte( oReport:uParam, .F. )
EndIf	

oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Totvs                 ³ Data ³16/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local oReport
Local oComp
Local oCadAF8
Local oTrfAF9
Local oTotal
Local oParcTotal
Local cAlias 	:= GetNextAlias()

Private nCustD 	:= 0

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
oReport := TReport():New( 	"PMSR016", STR0001, "PMR016", ;
							{|oReport| ReportPrint( oReport, @cAlias ) },;
							STR0002 + STR0003 )
//"Este relatorio ira imprimir a relacao das composicoes"
//"auxiliares conforme os parametros solicitados"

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
//oComp := TRSection():New( oReport, STR0001, { cAlias }, {}, .F., .F. ) //"Cadastro das Composicoes Auxiliares "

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
//{"Comp. Aux","Descricao"},;

oComp := TRSection():New( oReport, STR0001, { cAlias }, {}, .F., .F. ) //"Insumos"
TRCell():New( oComp, "AJY_INSUMO", cAlias, /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AJY_INSUMO } )
TRCell():New( oComp, "AJY_DESC", cAlias, /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AJY_DESC } )

oCadAF8 := TRSection():New( oReport, STR0004, { cAlias }, /*aOrdem*/, .F., .F. ) //"Cadastro do Projeto"
TRCell():New( oCadAF8, "AF8_PROJET"	, cAlias, /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF8_PROJET } )
TRCell():New( oCadAF8, "AF8_DESCRI", cAlias, /*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF8_DESCRI } )

oTrfAF9 := TRSection():New( oReport, STR0008, { cAlias }, 	/*aOrdem*/, .F., .F. ) //"Tarefas do Projeto"
TRCell():New( oTrfAF9	, "AF9_TAREFA",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_TAREFA } )
TRCell():New( oTrfAF9	, "AF9_DESCRI",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_DESCRI } )
TRCell():New( oTrfAF9	, "AF9_QUANT",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_QUANT } )
TRCell():New( oTrfAF9	, "AF9_START",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_START } )
TRCell():New( oTrfAF9	, "AF9_DTATUI",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_DTATUI } )
TRCell():New( oTrfAF9	, "AF9_FINISH",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_FINISH } )
TRCell():New( oTrfAF9	, "AF9_DTATUF",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_DTATUF } )
TRCell():New( oTrfAF9	, "AF9_QUANT",	cAlias, "%",		/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| PmsPOCAF9( (cAlias)->AF8_PROJET, (cAlias)->AF8_REVISA, (cAlias)->AF9_TAREFA, dDataBase ) } )
TRCell():New( oTrfAF9	, "AF9_HDURAC",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_HDURAC } )
TRCell():New( oTrfAF9	, "AF9_FATURA",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_FATURA } )
TRCell():New( oTrfAF9	, "AF9_TOTAL",	cAlias, /*Titulo*/,	/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| (cAlias)->AF9_TOTAL } )

oTotal := TRSection():New( oReport, STR0010, {}, /*aOrdem*/, .F., .F. ) //"Total de Insumo:"
TRCell():New( oTotal, "AF9_QUANT",, STR0010/*Titulo*/, PesqPict( "AF9", "AF9_QUANT" )/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| nTotTrf } )
oTotal:Cell( "AF9_QUANT" ):SetAlign( "RIGHT" )

oParcTotal := TRSection():New( oReport, STR0009, {}, /*aOrdem*/, .F., .F. ) //"Qtde. Tarefas:"
TRCell():New( oParcTotal, "AF9_QUANT",, STR0009/*Titulo*/, PesqPict( "AF9", "AF9_QUANT" )/*Picture*/,/*Tamanho*/,/*lPixel*/, {|| nParcTrf } )
oParcTotal:Cell( "AF9_QUANT" ):SetAlign( "RIGHT" )

oCadAF8:SetLinesBefore(0)
oTrfAF9:SetLinesBefore(0)
oComp:SetLinesBefore(0)

Return(oReport)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³ Totvs                ³ Data ³16/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³que faz a chamada desta funcao ReportPrint()                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³ExpC1: Alias da tabela de composicoes (AJT)                 ³±±
±±³          ³ExpC2: Alias da tabela de projetos (AF8)                    ³±±
±±³          ³ExpC3: Alias da tabela de tarefas (AF9)                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport, cAlias )
Local cInsumo		:= ""
Local cOldInsumo	:= ""
Local cTrf			:= ""
Local cOldTrf		:= ""
Local cPrj			:= ""
Local cOldPrj		:= ""
Local oInsumo		:= oReport:Section(1)
Local oCadAF8		:= oReport:Section(2)
Local oTrfAF9		:= oReport:Section(3)
Local oTotal		:= oReport:Section(4)
Local oParcTotal	:= oReport:Section(5)
Local nPerc			:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Transforma parametros Range em expressao SQL                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//MakeSqlExpr(oReport:uParam/*Nome da Pergunte*/)

#IFDEF TOP

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query do relatório da secao 1                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oInsumo:BeginQuery()	

cAlias := GetNextAlias()

	BeginSql Alias cAlias
		SELECT	AJY.AJY_INSUMO, AJY.AJY_DESC, 
				AF8.AF8_PROJET, AF8.AF8_REVISA, AF8.AF8_DESCRI,
				AF9.AF9_TAREFA, AF9.AF9_DESCRI, AF9.AF9_QUANT, AF9.AF9_START, 
				AF9.AF9_DTATUI, AF9.AF9_FINISH, AF9.AF9_DTATUF, AF9.AF9_HDURAC, 
				AF9.AF9_FATURA, AF9.AF9_TOTAL, 	AF9.AF9_REVISA
		FROM AJY990 AJY
		LEFT JOIN %table:AF9% AF9 ON AF9.AF9_PROJET = AJY.AJY_PROJET AND AF9.AF9_REVISA = AJY.AJY_REVISA AND AF9.%NotDel%
		LEFT JOIN %table:AJU% AJU ON AJU.AJU_COMPUN = AF9.AF9_COMPUN AND AJU.AJU_PROJET = AJY.AJY_PROJET AND AJU.AJU_REVISA = AJY.AJY_REVISA AND AJU.AJU_INSUMO = AJY.AJY_INSUMO AND AJU.%NotDel%
		LEFT JOIN %table:AF8% AF8 ON AF8.AF8_PROJET = AJY.AJY_PROJET AND AF8.%NotDel%
		WHERE	( AJY.AJY_PROJET >= %Exp:mv_par01% AND AJY.AJY_PROJET <= %Exp:mv_par02% ) AND
				( AJY.AJY_INSUMO >= %Exp:mv_par03% AND AJY.AJY_INSUMO <= %Exp:mv_par04% ) AND
				AJY.%NotDel%
		ORDER BY AF8.AF8_PROJET, AF9.AF9_TAREFA, AJY.AJY_INSUMO
	EndSql 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Metodo EndQuery ( Classe TRSection )                                    ³
//³                                                                        ³
//³Prepara o relatório para executar o Embedded SQL.                       ³
//³                                                                        ³
//³ExpA1 : Array com os parametros do tipo Range                           ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oInsumo:EndQuery(/*ExpA1*/)

oReport:SetMeter( (cAlias)->( LastRec() ) )
	
DbSelectArea( cAlias )
While (cAlias)->( !Eof() ) .And. !oReport:Cancel()	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³inicializa as secoes e a impressao do relatorio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oInsumo:Init()
	oCadAF8:Init()
	oTrfAF9:Init()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³listar somente as tarefas na revisao atual do projeto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAlias)->AF8_REVISA <> (cAlias)->AF9_REVISA
		(cAlias)->( DbSkip() )
		oReport:IncMeter()

		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica e ignora se a tarefa foi 100% concluida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If MV_PAR05 == 2
		nPerc := PmsPOCAF9( (cAlias)->AF8_PROJET, (cAlias)->AF8_REVISA, (cAlias)->AF9_TAREFA, dDataBase )
		If nPerc >= 100
		  	(cAlias)->( DbSkip() )
			oReport:IncMeter()

			Loop
		EndIf
	EndIf

	If cOldPrj <> (cAlias)->AF8_PROJET
		oCadAF8:PrintLine()
	EndIf

	If cOldInsumo <> (cAlias)->AJY_INSUMO
		oInsumo:PrintLine()
	EndIf

	oTrfAF9:PrintLine()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³armazena em variaveis para realizar a quebra   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cInsumo := (cAlias)->AJY_INSUMO
	If cOldInsumo <> cInsumo
		cOldInsumo := cInsumo
	EndIf

	cTrf := (cAlias)->AF9_TAREFA
	If cOldTrf <> cTrf
		cOldTrf := cTrf
	EndIf

	cPrj := (cAlias)->AF8_PROJET
	If cOldPrj <> cPrj
		cOldPrj := cPrj
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³total de insumos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotTrf++
	nParcTrf++

  	(cAlias)->( DbSkip() )
	oReport:IncMeter()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ realizar a quebra  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cOldInsumo <> (cAlias)->AJY_INSUMO
		oParcTotal:Init()
		oParcTotal:PrintLine()
		oParcTotal:Finish()
		oReport:SkipLine()

		oInsumo:Finish()
		oInsumo:Init()

		oTrfAF9:Finish()
		oTrfAF9:Init()

		nParcTrf	:= 0
		cOldInsumo	:= cInsumo
	EndIf

	If cOldPrj <> (cAlias)->AF8_PROJET .OR. (cAlias)->( Eof() )
		If nParcTrf > 0
			oParcTotal:Init()
			oParcTotal:PrintLine()
			oParcTotal:Finish()
			oReport:SkipLine()
		EndIf

		If nTotTrf > 0
			oTotal:Init()
			oTotal:PrintLine()
			oTotal:Finish()
		EndIf

		oCadAF8:Finish()
		oCadAF8:Init()

		oTrfAF9:Finish()
		oTrfAF9:Init()

		oInsumo:Finish()
		oInsumo:Init()

		nParcTrf 	:= 0
		nTotTrf 	:= 0
		oReport:SkipLine()
		oReport:SkipLine()
	EndIf
End


#ENDIF

If oReport:Cancel()
	oReport:Say( oReport:Row()+1 ,10 ,STR0007 )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Totvs               º Data ³  15/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PMSR150 AP7                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
	PutSx1( "PMR016", "01", "Projeto de?", "Projeto de?", "Projeto de?", "mv_ch1", "C", 10, 0, 2, "G", "", "AF8", "", "",;
		"mv_par01","","","","","","","","","","","","","","","","",/*help portugues*/,/*help ingles*/,/*help espanhol*/)
	
	PutSx1( "PMR016", "02", "Projeto ate?", "Projeto ate?", "Projeto ate?", "mv_ch2", "C", 10, 0, 2, "G", "", "AF8", "", "",;
		"mv_par02","","","","","","","","","","","","","","","","",/*help portugues*/,/*help ingles*/,/*help espanhol*/)

	PutSx1( "PMR016", "03", "Insumo de?", "Insumo de?", "Insumo de?", "mv_ch3", "C", 10, 0, 2, "G", "", "AJY", "", "",;
		"mv_par03","","","","","","","","","","","","","","","","",/*help portugues*/,/*help ingles*/,/*help espanhol*/)
	
	PutSx1( "PMR016", "04", "Insumo ate?", "Insumo ate?", "Insumo ate?", "mv_ch4", "C", 10, 0, 2, "G", "", "AJY", "", "",;
		"mv_par04","","","","","","","","","","","","","","","","",/*help portugues*/,/*help ingles*/,/*help espanhol*/)

	PutSx1( "PMR016", "05", "Listar tarefas finalizadas?", "Listar tarefas finalizadas?", "Listar tarefas finalizadas?", "mv_ch5", "C", 1, 0, 2, "C", "", "", "", "",;
		"mv_par05","Sim","Si","Yes","1","Nao","No","No","","","","","","","","","",/*help portugues*/,/*help ingles*/,/*help espanhol*/)
Return

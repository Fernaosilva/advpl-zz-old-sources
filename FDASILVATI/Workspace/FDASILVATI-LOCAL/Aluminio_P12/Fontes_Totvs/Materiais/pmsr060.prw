#include "Protheus.ch"
#include "pmsr060.ch"
#include "pmsicons.ch"

#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

//-------------------------RELEASE 4--------------------------------------------//
Function PMSR060()

If PMSBLKINT()
	Return Nil
EndIf	

If FindFunction("TRepInUse") .And. TRepInUse()
	PMSR060R4()
Else
	Return PMSR060R3() // Executa versão anterior do fonte
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR060R4 ºAutor  ³Paulo Carnelossi    º Data ³  15/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao do projeto e sua estrutura                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR060R4()
Local aArea := GetArea()

// verifica as perguntas selecionadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		                                                ³
//³ MV_PAR06 : Nivel ?                                                     ³
//³ MV_PAR07 : Data de referencia                                          ³
//³ MV_PAR08 : Recurso de                                         		   ³
//³ MV_PAR09 : Recurso Ate                                        		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	

oReport:PrintDialog()

RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Paulo Carnelossi    º Data ³  15/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Construcao Release 4                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()
Local cPerg		:= "PMR060"
Local cDesc1     := STR0001 //"Este relatorio ira imprimir uma relacao dos projetos, sua estrutura e detalhes como data inicial, data final, duracao, etc . conforme os parametros solicitados."
Local cDesc2     := ""
Local cDesc3     := ""
Local oReport
Local oProjeto
Local oEdt
Local oTarefa
Local cTitleDurac
Local nX
Local nTamDura := TamSX3("AF9_HDURAC")[1]
Local nTamQtde := TamSX3("AFC_QUANT")[1]
Local cPict    := PesqPict("AFC","AFC_QUANT")

Local aOrdem  := {}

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

oReport := TReport():New("PMSR060",STR0002, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1)
oReport:SetLandScape()

oProjeto := TRSection():New(oReport, STR0027, { "AF8", "SA1", "AFE"}, aOrdem /*{}*/, .F., .F.)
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
TRCell():New(oProjeto,	"AF8_PROJET"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_CLIENT"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_LOJA"		,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"A1_NOME"		,"SA1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AFE_REVISA"	,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AFE_DATAF"		,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AFE_HORAF"		,"AFE",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)

TRPosition():New(oProjeto, "SA1", 1, {|| xFilial("SA1") + AF8->AF8_CLIENT})
TRPosition():New(oProjeto, "AFE", 1, {|| xFilial("AFE") + AF8->AF8_PROJET + AF8->AF8_REVISA})

oProjeto:SetLeftMargin(5)

//-------------------------------------------------------------
oEdt := TRSection():New(oReport, STR0029, {"AFC"}, aOrdem /*{}*/, .F., .F.)
TRCell():New(oEdt, "AFC_TPEDT"  ,""   ,CRLF+STR0019,/*Picture*/,04/*Tamanho*/,/*lPixel*/,{|| STR0018 }) // "TP."
TRCell():New(oEdt, "AFC_EDT"    ,"AFC",CRLF+STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) // "Código"
TRCell():New(oEdt, "AFC_DESCRI" ,"AFC",CRLF+STR0021,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) // "Descrição"
TRCell():New(oEdt, "AFC_UM"     ,"AFC",CRLF+STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") // "UM"
//PREVISTO
TRCell():New(oEdt, "AFC_QUANT"  ,"AFC",STR0017+CRLF+STR0013,cPict,nTamQtde,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") // "Quantidade" "Previsto"
TRCell():New(oEdt, "AFC_HDURAC" ,"AFC",STR0023+CRLF+STR0013,""/*Picture*/,nTamDura/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Duração" "Previsto"
TRCell():New(oEdt, "AFC_START"  ,"AFC",STR0024+CRLF+STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Inic." "Previsto"
TRCell():New(oEdt, "AFC_FINISH" ,"AFC",STR0025+CRLF+STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Final" "Previsto"
TRCell():New(oEdt, "AFC_QUANT1" ,""	   ,"%"+STR0015+CRLF+STR0013,""/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Prog." "Previsto"
//REALIZADO
TRCell():New(oEdt, "AFC_QUANT2"	,""   ,STR0017+CRLF+STR0014,cPict,nTamQtde,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Quantidade" "Realizado"
TRCell():New(oEdt, "AFC_HDURAC1",""   ,STR0023+CRLF+STR0014,""/*Picture*/,nTamDura/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Duração" "Realizado"
TRCell():New(oEdt, "AFC_DTATUI"	,"AFC",STR0024+CRLF+STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Inic." "Realizado"
TRCell():New(oEdt, "AFC_DTATUF"	,"AFC",STR0025+CRLF+STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Final" "Realizado"
TRCell():New(oEdt, "AFC_QUANT3"	,""   ,"%"+STR0016+CRLF+STR0014,""/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Real." "Realizado"

//-------------------------------------------------------------
oTarefa := TRSection():New(oReport, STR0028, { "AF9"}, /*{aOrdem}*/, .F., .F.)
TRCell():New(oTarefa, "AF9_TPTRF"  ,""   ,CRLF+STR0019,/*Picture*/,04/*Tamanho*/,/*lPixel*/,{|| STR0010 }) // "TP."
TRCell():New(oTarefa, "AF9_TAREFA" ,"AF9",CRLF+STR0020,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) // "Código"
TRCell():New(oTarefa, "AF9_DESCRI" ,"AF9",CRLF+STR0021,/*Picture*/,50/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/) // "Descrição"
TRCell():New(oTarefa, "AF9_UM"     ,"AF9",CRLF+STR0022,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") // "UM"
//PREVISTO
TRCell():New(oTarefa, "AF9_QUANT"	,"AF9",STR0017+CRLF+STR0013,cPict,nTamQtde,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") // "Quantidade"  "Previsto"
TRCell():New(oTarefa, "AF9_HDURAC"	,"AF9",STR0023+CRLF+STR0013,""/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Duração" "Previsto"
TRCell():New(oTarefa, "AF9_START"	,"AF9",STR0024+CRLF+STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Inic." "Previsto"
TRCell():New(oTarefa, "AF9_FINISH"	,"AF9",STR0025+CRLF+STR0013,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Final" "Previsto"
TRCell():New(oTarefa, "AF9_QUANT1"	,""   ,"%"+STR0015+CRLF+STR0013,""/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Prog." "Previsto"
//REALIZADO
TRCell():New(oTarefa, "AF9_QUANT2"	,""   ,STR0017+CRLF+STR0014,cPict,nTamQtde,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Quantidade" "Realizado"
TRCell():New(oTarefa, "AF9_HDURAC1"	,""   ,STR0023+CRLF+STR0014,""/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Duração" "Realizado"
TRCell():New(oTarefa, "AF9_DTATUI"	,"AF9",STR0024+CRLF+STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Inic." "Realizado"
TRCell():New(oTarefa, "AF9_DTATUF"	,"AF9",STR0025+CRLF+STR0014,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Dt.Final" "Realizado"
TRCell():New(oTarefa, "AF9_QUANT3"	,""   ,"%"+STR0016+CRLF+STR0014,""/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/,,,"RIGHT") //"Real." "Realizado"

oEDT:SetLineBreak( .F. )
oTarefa:SetLineBreak( .F. )

Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Paulo Carnelossi   º Data ³  15/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Construcao Release 4                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport)
Local oProjeto	:= oReport:Section(1)
Local oEdt		:= oReport:Section(2)
Local oTarefa	:= oReport:Section(3)
Local lImpCols := .T.

oReport:SetMeter(AF8->(RecCount()))

oTarefa:SetLinesBefore(0)

MV_PAR07 := If(Empty(MV_PAR07), dDataBase, MV_PAR07)

dbSelectArea("AF8")
dbSeek(xFilial()+MV_PAR01,.T.)
While !Eof() .And. AF8->AF8_PROJET <= MV_PAR02 .AND. !oReport:Cancel()

	If AF8->AF8_DATA > MV_PAR04 .Or. AF8->AF8_DATA < MV_PAR03
		dbSkip()
		Loop
	EndIf

	If !Empty(oProjeto:GetAdvplExp()) .And. !&(oProjeto:GetAdvplExp())
		dbSelectArea("AF8")
		dbSkip()
		Loop
	EndIf

	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial()+AF8->AF8_CLIENT+AF8->AF8_LOJA))
	dbSelectArea("AFE")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET)
	
	oProjeto:Init()
	While !Eof() .And. AFE->AFE_FILIAL+AFE->AFE_PROJET==xFilial()+AF8->AF8_PROJET .AND. !oReport:Cancel()
		
		oReport:IncMeter()

		// verifica as versoes a serem impressas
		// se estiver em branco so imprime a ultima versao. (AF8_REVISA)
		If !PmrPertence(AFE->AFE_REVISA,MV_PAR05).Or.;
			(Empty(MV_PAR05).And.AFE->AFE_REVISA!=AF8->AF8_REVISA)
			dbSkip()
			Loop
		EndIf
		
		oProjeto:PrintLine()
		
		lImpCols := .T.

		oEdt:Init()
		oTarefa:Init()
		
		Pmr060_AFC(oReport, AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET,@lImpCols)

		oTarefa:Finish()
		oEdt:Finish()
		
		dbSelectArea("AFE")
		dbSkip()
	End
	
	// verifica o cancelamento pelo usuario..
	If oReport:Cancel()
		oReport:Say(oReport:Row()+1 ,10 ,STR0030) //"*** CANCELADO PELO OPERADOR ***"
	EndIf
	
	oProjeto:Finish()
	oReport:EndPage()   
	
	dbSelectArea("AF8")
	dbSkip()
	
End


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR060_AFC  ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AFC.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060_AFC()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr060_AFC( oReport, cProjeto, cRevisa, cEDT ,lImpCols)
Local aArea		:= GetArea()
Local aAreaAFC	:= AFC->(GetArea())
Local aAreaAF9	:= AF9->(GetArea())
Local nPercAtu

Local aNodes := {}
Local nNode  := 0
Local oEdt   := oReport:Section(2)

DEFAULT  lImpCols := .T. 

oEDT:SetHeaderSection( lImpCols )

oEdt:Cell("AFC_DESCRI"):SetBlock( {|| Repli(".",Val(AFC->AFC_NIVEL)-1)+Substr(AFC->AFC_DESCRI,1,TamSX3("AFC_DESCRI")[1]-Val(AFC->AFC_NIVEL)-1)} )
oEdt:Cell("AFC_QUANT1"):SetBlock( {|| Transform(PmsPrvAFC(AFC->AFC_PROJET,cRevisa,AFC->AFC_EDT,MV_PAR07)/AFC->AFC_HUTEIS*100,"999.99%") })
oEdt:Cell("AFC_QUANT2"):SetBlock( {|| AFC->AFC_QUANT*nPercAtu/100 } )

oEdt:Cell("AFC_HDURAC"):SetBlock( {|| Transform(AFC->AFC_HDURAC ,"99999.99h") })
oEdt:Cell("AFC_HDURAC1"):SetBlock( {|| Transform(If(!Empty(AFC->AFC_DTATUI) .And. !Empty(AFC->AFC_DTATUF),If(AFC->(FieldPos("AFC_HRATUI"))>0, PmsHrsItvl(AFC->AFC_DTATUI,AFC->AFC_HRATUI,AFC->AFC_DTATUF,AFC->AFC_HRATUF,AFC->AFC_CALEND,AFC->AFC_PROJET), PmsHrsItvl(AFC->AFC_DTATUI,"00:00",AFC->AFC_DTATUF,"24:00",AFC->AFC_CALEND,AFC->AFC_PROJET)) ,0.00),"99999.99h") })

oEdt:Cell("AFC_QUANT3"):SetBlock( {|| Transform(nPercAtu,"999.99%") } )

oEdt:Cell("AFC_DESCRI"):SetLineBreak( .T. )

dbSelectArea("AFC")
dbSetOrder(1)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
cProjeto := AFC->AFC_PROJET
cRevisa  := AFC->AFC_REVISA
cEDT     := AFC->AFC_EDT

If PmrPertence(AFC->AFC_NIVEL,MV_PAR06) .And. PmsChkUser(AFC->AFC_PROJET,,AFC->AFC_EDT,AFC->AFC_EDTPAI,1,"ESTRUT",cRevisa)

	nPercAtu := PmsPOCAFC(AFC->AFC_PROJET,cRevisa,AFC->AFC_EDT,MV_PAR07)
	oEdt:PrintLine()
EndIf

If lImpCols
	oEDT:SetHeaderSection( .F. )
	lImpCols := .F.
EndIf

dbSelectArea("AF9")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==;
					AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI
	aAdd(aNodes, {PMS_TASK,;
	              AF9->(Recno()),;
	              If(Empty(AF9->AF9_ORDEM), "000", AF9->AF9_ORDEM),;
	              AF9->AF9_TAREFA})
	dbSkip()
End

dbSelectArea("AFC")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==;
					AFC->AFC_FILIAL+AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDTPAI
	aAdd(aNodes, {PMS_WBS,;
	              AFC->(Recno()),;
	              If(Empty(AFC->AFC_ORDEM), "000", AFC->AFC_ORDEM),;
	              AFC->AFC_EDT})
	dbSelectArea("AFC")
	dbSkip()
End

aSort(aNodes, , , {|x,y| x[3]+x[4] < y[3]+y[4]})

For nNode := 1 To Len(aNodes)
	If aNodes[nNode][1] == PMS_TASK
		// tarefa
		AF9->(dbGoto(aNodes[nNode][2]))
		
		oReport:IncMeter()
		Pmr060_AF9( oReport, AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA ,@lImpCols)	
	Else
		// EDT
		AFC->(dbGoto(aNodes[nNode][2]))
		
		oReport:IncMeter()
		Pmr060_AFC( oReport, AFC->AFC_PROJET, AFC->AFC_REVISA, AFC->AFC_EDT ,@lImpCols)	
	EndIf
Next

RestArea(aAreaAF9)
RestArea(aAreaAFC)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR060_AF9  ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AF9.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060_AF9()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr060_AF9( oReport, cProjeto, cRevisa, cTarefa,lImpCols )
Local aArea		:= GetArea()
Local aAreaAF9	:= AF9->(GetArea())
Local nPercAtu
Local oTarefa   := oReport:Section(3)
Local lUsaAJT	:= AF8ComAJT( cProjeto )

DEFAULT lImpCols := .F.

oTarefa:SetHeaderSection( lImpCols )

oTarefa:Cell("AF9_DESCRI"):SetBlock( {|| Repli(".",Val(AF9->AF9_NIVEL)-1)+Substr(AF9->AF9_DESCRI,1,TamSX3("AF9_DESCRI")[1]-Val(AF9->AF9_NIVEL)-1)} )

oTarefa:Cell("AF9_QUANT1"):SetBlock( {|| Transform(PmsPrvAF9(AF9->AF9_PROJET,cRevisa,AF9->AF9_TAREFA,MV_PAR07)/AF9->AF9_HUTEIS*100,"999.99%") })

oTarefa:Cell("AF9_HDURAC"):SetBlock( {|| Transform(AF9->AF9_HDURAC,"99999.99h") })
oTarefa:Cell("AF9_HDURAC1"):SetBlock( {|| Transform(If(!Empty(AF9->AF9_DTATUI) .And. !Empty(AF9->AF9_DTATUF), If(AF9->(FieldPos("AF9_HRATUI"))>0, PmsHrsItvl(AF9->AF9_DTATUI,AF9->AF9_HRATUI,AF9->AF9_DTATUF,AF9->AF9_HRATUF,AF9->AF9_CALEND,AF9->AF9_PROJET), PmsHrsItvl(AF9->AF9_DTATUI,"00:00",AF9->AF9_DTATUF,"24:00",AF9->AF9_CALEND,AF9->AF9_PROJET)) ,0.00),"99999.99h") })

oTarefa:Cell("AF9_QUANT2"):SetBlock( {|| AF9->AF9_QUANT*nPercAtu/100 } )
oTarefa:Cell("AF9_QUANT3"):SetBlock( {|| Transform(nPercAtu,"999.99%") } )

oTarefa:Cell("AF9_DESCRI"):SetLineBreak( .T. )

If PmrPertence(AF9->AF9_NIVEL,MV_PAR06).And.PmsChkUser(AF9->AF9_PROJET,AF9->AF9_TAREFA,,AF9->AF9_EDTPAI,1,"ESTRUT",cRevisa)
	If Pmr060Rec( lUsaAJT )
		
		nPercAtu := PmsPOCAF9(AF9->AF9_PROJET,cRevisa,AF9->AF9_TAREFA,MV_PAR07)
		oTarefa:PrintLine()
		
		If lImpCols
			oTarefa:SetHeaderSection( .F. )
			lImpCols := .F.
		EndIf
		
	Endif
EndIf
	
RestArea(aAreaAF9)
RestArea(aArea)

Return .T.


//-------------------------RELEASE 3--------------------------------------------//

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMSR060R3 ³ Autor ³ Edson Maricate        ³ Data ³ 23.04.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do projeto e sua estrutura                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PMSR060R3()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir uma relacao dos projetos, sua estrutura e detalhes como data inicial, data final, duracao, etc . conforme os parametros solicitados."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "AF8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "PMSR060"

Private nomeprog 	:= "PMSR060"


// caso ultrapasse, utiliza o tamanho grande de Lay-Out
Private Titulo   := STR0002 //"Estrutura do Projeto"
Private Tamanho := "G"   // P/M/G
Private Limite  := 220 // 80/132/220
Private nli     := 100 // Contador de Linhas
Private aOrdem  := {}  // Ordem do Relatorio
Private cPerg   := "PMR060"  // Pergunta do Relatorio
Private aReturn := { STR0003, 1,STR0004, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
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

// verifica as perguntas selecionadas
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		                                                ³
//³ MV_PAR06 : Nivel ?                                                     ³
//³ MV_PAR07 : Data de referencia                                          ³
//³ MV_PAR08 : Recurso de                                         		   ³
//³ MV_PAR09 : Recurso Ate                                        		   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte(cPerg,.F.)

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif
SetDefault(aReturn,cString)
If ( nLastKey==27 )
	dbSelectArea(cString)
	dbSetOrder(1)
	Set Filter to
	Return
Endif

RptStatus({|lEnd| PMRDet060(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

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
±±³Program   ³ PMRDet060   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe da estrutura                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PmrDet060(cPar1, nPar1, aPar1, lPar1)                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PmrDet060(lEnd,wnRel,cString,nomeprog,Titulo)

//                                                                                            |                         PREVISTO                        |                       REALIZADO                          |
//TP. Codigo        Descricao                                                              UN |     QUANT PREV    DURACAO  DT INIC   DT FINAL    %PROG  |      QUANT REAL    DURACAO  DT.INIC    DT.FINAL    %REAL |

//EDT XXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX  999,999,999.9999 99999.99h 99/99/999 99/99/9999  999,99%  999,999,999.9999  99999.99h 99/99/9999 99/99/9999  999,99%
//Trf XXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX  999,999,999.9999 99999.99h 99/99/999 99/99/9999  999,99%  999,999,999.9999  99999.99h 99/99/9999 99/99/9999  999,99%

Private Cabec1 		:= STR0026 //"                             DADOS DA EDT/TAREFA                                             |                         PREVISTO                          |                           REALIZADO                      "
Private Cabec2 		:= STR0005 //"TP.  CODIGO        DESCRICAO                                                              UM |     QUANT.PREV.   DURACAO  DT.INIC.  DT.FINAL     %PROG   |      QUANT.REAL.   DURACAO  DT.INIC.   DT.FINAL    %REAL."

//PmsNewProc()

MV_PAR07 := If(Empty(MV_PAR07), dDataBase, MV_PAR07)

dbSelectArea("AF8")
SetRegua(AF8->(LastRec()))
dbSeek(xFilial()+MV_PAR01,.T.)
While !Eof() .And. AF8->AF8_PROJET <= MV_PAR02

	IncRegua()
	
	If AF8->AF8_DATA > MV_PAR04 .Or. AF8->AF8_DATA < MV_PAR03
		dbSkip()
		Loop
	EndIf
	If !Empty(aReturn[7]) .And. !&( aReturn[7] )
		dbSelectArea("AF8")
		dbSkip()
		Loop
	EndIf
	
	// verifica o cancelamento pelo usuario..
	If lAbortPrint
		@nLi,01 PSAY STR0030 //"*** Cancelado pelo Usuario ***"
		Exit
	Endif

	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial()+AF8->AF8_CLIENT+AF8->AF8_LOJA))
	dbSelectArea("AFE")
	dbSetOrder(1)
	dbSeek(xFilial()+AF8->AF8_PROJET)
	While !Eof() .And. AFE->AFE_FILIAL+AFE->AFE_PROJET==xFilial()+AF8->AF8_PROJET
		//PmsIncProc()

		// verifica as versoes a serem impressas
		// se estiver em branco so imprime a ultima versao. (AF8_REVISA)
		If !PmrPertence(AFE->AFE_REVISA,MV_PAR05).Or.;
			(Empty(MV_PAR05).And.AFE->AFE_REVISA!=AF8->AF8_REVISA)
			dbSkip()
			Loop
		EndIf
		nLi := 0
		nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++
 		@ nLi,000 PSAY STR0006+AF8->AF8_PROJET + "  "+AF8->AF8_DESCRI //"Projeto : "
		nLi++
		@ nLi,000 PSAY STR0007+AF8->AF8_CLIENT+"/"+AF8->AF8_LOJA+" - "+SA1->A1_NOME //"Cliente : "
		nLi++
		@ nLi,000 PSAY STR0008+AFE->AFE_REVISA+STR0009+DTOC(AFE->AFE_DATAF) + "-" + AFE->AFE_HORAF //"Versao : "###" Data : "
		nLi++
		nLi++		
		Pmr060AFC(AF8->AF8_PROJET,AFE->AFE_REVISA,AF8->AF8_PROJET)
		Roda(0,"",Tamanho)
		dbSelectArea("AFE")
		dbSkip()
	End
	dbSelectArea("AF8")
	dbSkip()
End


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR060AFC   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AFC.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060AFC()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr060AFC(cProjeto,cRevisa,cEDT)
Local aArea		:= GetArea()
Local aAreaAFC	:= AFC->(GetArea())
Local aAreaAF9	:= AF9->(GetArea())
Local nPercAtu

Local aNodes := {}
Local nNode  := 0

//EDT XXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX  999,999,999.9999 99999.99h 99/99/999 99/99/9999  999,99%  999,999,999.9999  99999.99h 99/99/9999 99/99/9999  999,99%

dbSelectArea("AFC")
dbSetOrder(1)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
cProjeto	:= AFC->AFC_PROJET
cRevisa		:= AFC->AFC_REVISA
cEDT		:= AFC->AFC_EDT

If PmrPertence(AFC->AFC_NIVEL,MV_PAR06) .And. PmsChkUser(AFC->AFC_PROJET,,AFC->AFC_EDT,AFC->AFC_EDTPAI,1,"ESTRUT",cRevisa)
	If nli > 58
		nLi	:= 0
		nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++
	EndIf
	@ nLi,000 PSAY "EDT"
	@ nLi,005 PSAY AFC->AFC_EDT
	
	If Len(AFC->AFC_EDT) > 12
		nLi++
	EndIf
	@ nli,019 PSAY Repli(".",Val(AFC->AFC_NIVEL)-1)+Substr(AFC->AFC_DESCRI,1,70-Val(AFC->AFC_NIVEL)-1)
	@ nLi,090 PSAY AFC->AFC_UM
	@ nLi,094 PSAY AFC->AFC_QUANT Picture PesqPict("AFC","AFC_QUANT")
	@ nLi,111 PSAY AFC->AFC_HDURAC Picture "99999.99h"
	@ nLi,121 PSAY AFC->AFC_START
	@ nLi,132 PSAY AFC->AFC_FINISH
	@ nLi,144 PSAY PmsPrvAFC(AFC->AFC_PROJET,cRevisa,AFC->AFC_EDT,MV_PAR07)/AFC->AFC_HUTEIS*100 Picture "999.99%"
	nPercAtu := PmsPOCAFC(AFC->AFC_PROJET,cRevisa,AFC->AFC_EDT,MV_PAR07)
	@ nLi,154 PSAY (AFC->AFC_QUANT*nPercAtu/100) Picture PesqPict("AFC","AFC_QUANT")
	If !Empty(AFC->AFC_DTATUI) .And. !Empty(AFC->AFC_DTATUF)
		If AFC->(FieldPos("AFC_HRATUI"))>0
			@ nLi,172 PSAY PmsHrsItvl(AFC->AFC_DTATUI,AFC->AFC_HRATUI,AFC->AFC_DTATUF,AFC->AFC_HRATUF,AFC->AFC_CALEND,AFC->AFC_PROJET) Picture "99999.99h"
		Else
			@ nLi,172 PSAY PmsHrsItvl(AFC->AFC_DTATUI,"00:00",AFC->AFC_DTATUF,"24:00",AFC->AFC_CALEND,AFC->AFC_PROJET) Picture "99999.99h"
		EndIf
	EndIf
	@ nLi,182 PSAY AFC->AFC_DTATUI
	@ nLi,194 PSAY AFC->AFC_DTATUF
	@ nLi,205 PSAY nPercAtu Picture "999.99%"
	nLi++
	If nli > 58
		nLi	:= 0
		nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
		nLi++
	EndIf
EndIf
dbSelectArea("AF9")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==;
					AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_EDTPAI
	aAdd(aNodes, {PMS_TASK,;
	              AF9->(Recno()),;
	              If(Empty(AF9->AF9_ORDEM), "000", AF9->AF9_ORDEM),;
	              AF9->AF9_TAREFA})
	dbSkip()
End
dbSelectArea("AFC")
dbSetOrder(2)
dbSeek(xFilial()+cProjeto+cRevisa+cEDT)
While !Eof() .And. xFilial()+cProjeto+cRevisa+cEDT==;
					AFC->AFC_FILIAL+AFC->AFC_PROJET+AFC->AFC_REVISA+AFC->AFC_EDTPAI
	aAdd(aNodes, {PMS_WBS,;
	              AFC->(Recno()),;
	              If(Empty(AFC->AFC_ORDEM), "000", AFC->AFC_ORDEM),;
	              AFC->AFC_EDT})
	dbSelectArea("AFC")
	dbSkip()
End
If nli > 58
	nLi	:= 0
	nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
	nLi++
EndIf

aSort(aNodes, , , {|x,y| x[3]+x[4] < y[3]+y[4]})

For nNode := 1 To Len(aNodes)
	If aNodes[nNode][1] == PMS_TASK
		// tarefa
		AF9->(dbGoto(aNodes[nNode][2]))
		
//		PmsIncProc()
		Pmr060AF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA)		
	Else
		// EDT
		AFC->(dbGoto(aNodes[nNode][2]))
		
//		PmsIncProc()
		Pmr060AFC(AFC->AFC_PROJET,AFC->AFC_REVISA,AFC->AFC_EDT)	
	EndIf
Next

RestArea(aAreaAF9)
RestArea(aAreaAFC)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR060AF9   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a impressao do detalhe AF9.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060AF9()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pmr060AF9(cProjeto,cRevisa,cTarefa)
Local aArea		:= GetArea()
Local aAreaAF9	:= AF9->(GetArea())
Local nPercAtu
Local lUsaAJT	:= AF8ComAJT( cProjeto )

//EDT XXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XX  999,999,999.9999 99999.99h 99/99/999 99/99/9999  999,99%  999,999,999.9999  99999.99h 99/99/9999 99/99/9999  999,99%

If PmrPertence(AF9->AF9_NIVEL,MV_PAR06).And.PmsChkUser(AF9->AF9_PROJET,AF9->AF9_TAREFA,,AF9->AF9_EDTPAI,1,"ESTRUT",cRevisa)
	If Pmr060Rec( lUsaAJT )
		@ nLi,000 PSAY STR0010 //"Trf."
		@ nLi,005 PSAY AF9->AF9_TAREFA
		
		If Len(AF9->AF9_TAREFA) > 12
			nLi++
		EndIf
		
		@ nli,019 PSAY Repli(".",Val(AF9->AF9_NIVEL)-1)+Substr(AF9->AF9_DESCRI,1,70-Val(AF9->AF9_NIVEL)-1)
		@ nLi,090 PSAY AF9->AF9_UM
		@ nLi,094 PSAY AF9->AF9_QUANT Picture PesqPict("AF9","AF9_QUANT")
		@ nLi,111 PSAY AF9->AF9_HDURAC Picture "99999.99h"
		@ nLi,121 PSAY AF9->AF9_START
		@ nLi,132 PSAY AF9->AF9_FINISH
		@ nLi,144 PSAY PmsPrvAF9(AF9->AF9_PROJET,cRevisa,AF9->AF9_TAREFA,MV_PAR07)/AF9->AF9_HUTEIS*100 Picture "999.99%"
		nPercAtu := PmsPOCAF9(AF9->AF9_PROJET,cRevisa,AF9->AF9_TAREFA,MV_PAR07)
		@ nLi,154 PSAY (AF9->AF9_QUANT*nPercAtu/100) Picture PesqPict("AF9","AF9_QUANT")
		If !Empty(AF9->AF9_DTATUI) .And. !Empty(AF9->AF9_DTATUF)
			If AF9->(FieldPos("AF9_HRATUI"))>0
				@ nLi,172 PSAY PmsHrsItvl(AF9->AF9_DTATUI,AF9->AF9_HRATUI,AF9->AF9_DTATUF,AF9->AF9_HRATUF,AF9->AF9_CALEND,AF9->AF9_PROJET) Picture "99999.99h"
			Else
				@ nLi,172 PSAY PmsHrsItvl(AF9->AF9_DTATUI,"00:00",AF9->AF9_DTATUF,"24:00",AF9->AF9_CALEND,AF9->AF9_PROJET) Picture "99999.99h"
			EndIf
		EndIf
		@ nLi,182 PSAY AF9->AF9_DTATUI
		@ nLi,194 PSAY AF9->AF9_DTATUF
		@ nLi,205 PSAY nPercAtu Picture "999.99%"
		nLi++
		
		If nli > 58
			nLi	:= 0
			nli := cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
			nLi++
		EndIf
	Endif
EndIf
	
RestArea(aAreaAF9)
RestArea(aArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR060Rec   ³ Autor ³ Edson Maricate      ³ Data ³21.06.2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o recurso alocado no projeto                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PMR060Rec()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PMR060Rec( lUsaAJT )
	Local lRet	:= .F.
	Local nLen	:= Len( AllTrim( MV_PAR09 ) )

	If !Empty( MV_PAR08 ) .Or. Upper( AllTrim( MV_PAR09 ) ) <> Replicate( "Z", nLen )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o projeto usa composicao aux  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lUsaAJT
			DbSelectArea('AFA')
		  	DbSetOrder(5)
		  	DbSeek(xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA+MV_PAR08,.T.)
		  	If AFA_FILIAL+AFA_PROJET+AFA_REVISA+AFA_TAREFA == xFilial()+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA
				If AFA->AFA_RECURS >= MV_PAR08 .AND. AFA->AFA_RECURS <= MV_PAR09
			  		lRet	:=	.T.
				EndIf
			Endif
		Else
			DbSelecTArea( "AEL" )
			AEL->( DbSetOrder( 1 ) )
			AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
			While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
				DbSelectArea( "AJY" )
				AJY->( DbSetOrder( 1 ) )
				If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
					lRet := AJY->AJY_RECURS >= MV_PAR08 .AND. AJY->AJY_RECURS <= MV_PAR09
					If !lRet
						Exit
					EndIf
				EndIf

				AEL->( DbSkip() )
			End
		EndIf
	Else
		lRet	:=	.T.   	
	Endif
Return lRet

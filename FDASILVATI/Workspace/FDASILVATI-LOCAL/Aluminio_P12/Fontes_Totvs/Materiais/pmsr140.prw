#INCLUDE "Protheus.ch"
#INCLUDE "pmsr140.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

//--------------------------------RELEASE 4-----------------------------------------//
Function PMSR140()

If PMSBLKINT()
	Return Nil
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta as perguntas do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

If FindFunction("TRepInUse") .And. TRepInUse()
	PMSR140R4()
Else
	Return PMSR140R3() // Executa versão anterior do fonte
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR220R4 ºAutor  ³Paulo Carnelossi    º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PMSR140R4()
Local aArea := GetArea()

Private lQuebra  := .T.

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
±±ºPrograma  ³ReportDef ºAutor  ³Paulo Carnelossi    º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()
Local cPerg			:= "PMR140"
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a curva ABC dos custos previstos para a execucao do projeto de acordo com parametros solicitados."
Local cDesc2   := "" 
Local cDesc3   := ""

Local oReport
Local oProjeto
Local oTarefa1Rec, oTarefa2Rec, oTarefa3Rec, oTarefa4Rec, oTarefa5Rec, oTarefa6Rec 

Local aOrdem  := {	STR0003,; //"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA"
					STR0004,; //"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO"
					STR0012,; 
					STR0013,; 
					STR0014,; 
               STR0024 } // "GRUPO DE COMPOSICAO"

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

oReport := TReport():New("PMSR140",STR0002, cPerg, ;
			{|oReport| ReportPrint(oReport)},;
			cDesc1 )

oReport:SetLandScape()

oProjeto := TRSection():New(oReport, STR0029, {"AF8"}, aOrdem /*{}*/, .F., .F.)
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
TRCell():New(oProjeto,	"AF8_PROJET","AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_DESCRI","AF8",/*Titulo*/,/*Picture*/,40/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oProjeto,	"AF8_REVISA","AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
oProjeto:Cell("AF8_DESCRI"):SetLineBreak()
oProjeto:SetLineStyle()

//-------------------------------------------------------------
oTarefa1Rec := TRSection():New(oReport, STR0031, { "AF8", "SB1", "AE8" }, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa1Rec, "AFA_TP_REC","","Tp."/*Titulo*/,/*Picture*/,3/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "B1_COD","SB1",/*Titulo*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "B1_DESC","SB1",/*Titulo*/,/*Picture*/,25/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "B1_UM","SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "AFA_QUANT","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "AFA_CUSTD","AFA",STR0039/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa1Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa1Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."

oTarefa1Rec:Cell("B1_DESC"):SetLineBreak()

//-------------------------------------------------------------
oTarefa2Rec := TRSection():New(oReport, STR0032, { "AF9", "AF8", "SB1", "AE8" }, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa2Rec, "AF9_TAREFA","AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "AF9_DESCRI","AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "AFA_TP_REC","","Tp."/*Titulo*/,/*Picture*/,3/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "B1_COD","SB1",/*Titulo*/,/*Picture*/,15/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "B1_DESC","SB1",/*Titulo*/,/*Picture*/,20/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "B1_UM","SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "AFA_QUANT","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "AFA_CUSTD","AFA",STR0039/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa2Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa2Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."


oTarefa2Rec:Cell("AF9_DESCRI"):SetLineBreak()
oTarefa2Rec:Cell("B1_DESC"):SetLineBreak()

//-------------------------------------------------------------
oTarefa3Rec := TRSection():New(oReport, STR0033, { "AF9", "AF8" }, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa3Rec, "AF9_TAREFA","AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa3Rec, "AF9_DESCRI","AF9",/*Titulo*/,/*Picture*/,55/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa3Rec, "B1_UM","SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa3Rec, "AFA_QUANT","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa3Rec, "AFA_CUSTD","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa3Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa3Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."

oTarefa3Rec:Cell("AF9_DESCRI"):SetLineBreak()

//-------------------------------------------------------------
oTarefa4Rec := TRSection():New(oReport, STR0034, {"AE1"}, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa4Rec, "AE1_COMPOS","AE1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa4Rec, "AE1_DESCRI","AE1",/*Titulo*/,/*Picture*/,55/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa4Rec, "B1_UM","SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa4Rec, "AFA_QUANT","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa4Rec, "AFA_CUSTD","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa4Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa4Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."

oTarefa4Rec:Cell("AE1_DESCRI"):SetLineBreak()

//-------------------------------------------------------------
oTarefa5Rec := TRSection():New(oReport, STR0035, { "AE1" }, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa5Rec, "AE1_COMPOS","AE1",STR0040/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa5Rec, "AE1_DESCRI","AE1",/*Titulo*/,/*Picture*/,55/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa5Rec, "B1_UM","SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa5Rec, "AFA_CUSTD","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa5Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa5Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."

oTarefa5Rec:Cell("AE1_DESCRI"):SetLineBreak()

//-------------------------------------------------------------
oTarefa6Rec := TRSection():New(oReport, STR0036, { "AE5"}, /*{aOrdem}*/, .F., .F.)

TRCell():New(oTarefa6Rec, "AE5_GRPCOM","AE5",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa6Rec, "AE5_DESCRI","AE5",/*Titulo*/,/*Picture*/,55/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa6Rec, "AFA_QUANT","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa6Rec, "AFA_CUSTD","AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)
TRCell():New(oTarefa6Rec, "AFA_PERC1","","%"+STR0037/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."
TRCell():New(oTarefa6Rec, "AFA_PERC2","","%"+STR0038/*Titulo*/,"@E 999.99%"/*Picture*/,7/*Tamanho*/,/*lPixel*/,/*{|| bloco-de-impressao }*/)  //"Previsto"###"%Proj."

oTarefa6Rec:Cell("AE5_DESCRI"):SetLineBreak()


Return(oReport)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Paulo Carnelossi   º Data ³  22/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport)

Local nOrder  		:= oReport:Section(1):GetOrder()

Local oProjeto 		:= oReport:Section(1)
Local oTarefa1Rec	:= oReport:Section(2)
Local oTarefa2Rec	:= oReport:Section(3)
Local oTarefa3Rec	:= oReport:Section(4)
Local oTarefa4Rec	:= oReport:Section(5)
Local oTarefa5Rec	:= oReport:Section(6)
Local oTarefa6Rec	:= oReport:Section(7)
Local oTarefa
Local oBreak2
Local oTotal2

Local aABC	   	:= {}
Local nCusto   	:= 0
Local nCustoTsk	:= 0
Local nX       	:= 0
Local nPerAcum 	:= 0
Local AF9_FERRAM	:= 0
Local Cabec1 	:= ""
Local Cabec2 	:= ""
Local lUsaAJT	:= .F.

Local lImpPrd 	:= (mv_par06 == 01 .Or. mv_par06 == 04)
Local lImpIns 	:= (mv_par06 == 02 .Or. mv_par06 == 04)
Local lImpRec 	:= (mv_par06 == 03 .Or. mv_par06 == 04)

Local cParamRev := Mv_Par05

	oProjeto:Cell("AF8_REVISA")		:SetBlock( {|| cParamRev } )
	
	oTarefa1Rec:Cell("AFA_TP_REC")	:SetBlock( { || aABC[nx,1] } )
	oTarefa1Rec:Cell("B1_COD")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_COD,	If(aABC[nx,1]=="REC", AE8->AE8_RECURS, aABC[nx,2]                                                                                                                           )) } )
	oTarefa1Rec:Cell("B1_DESC")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_DESC, If(aABC[nx,1]=="REC", AE8->AE8_DESCRI, If(aABC[nx,1]=="DSP", Tabela("FD",aABC[nx,2],.F.), If(aABC[nx,1]=="INS", Left(AJY->AJY_DESC,55), If(aABC[nx,1]=="FER", STR0044, ""))))) } )
	oTarefa1Rec:Cell("B1_UM")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_UM,	If(aABC[nx,1]=="REC", "HR",            If(aABC[nx,1]=="INS", AJY->AJY_UM , "")                                                                                              )) } )
	oTarefa1Rec:Cell("AFA_QUANT")	:SetBlock( { || If(aABC[nx,1]=="PRD", aABC[nx,4],	If(aABC[nx,1]=="REC", aABC[nx,4],      If(aABC[nx,1]=="INS", aABC[nx,4], 0)                                                                                                 )) } )
	oTarefa1Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa1Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa1Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )

	oTarefa2Rec:Cell("AFA_TP_REC")	:SetBlock( { || aABC[nx,1] } )
	oTarefa2Rec:Cell("B1_COD")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_COD,	If(aABC[nx,1]=="REC", AE8->AE8_RECURS, aABC[nx,2]                                                                                                                           )) } )
	oTarefa2Rec:Cell("B1_DESC")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_DESC, If(aABC[nx,1]=="REC", AE8->AE8_DESCRI, If(aABC[nx,1]=="DSP", Tabela("FD",aABC[nx,2],.F.), If(aABC[nx,1]=="INS", Left(AJY->AJY_DESC,55), If(aABC[nx,1]=="FER", STR0044, ""))))) } )
	oTarefa2Rec:Cell("B1_UM")		:SetBlock( { || If(aABC[nx,1]=="PRD", SB1->B1_UM,	If(aABC[nx,1]=="REC", "HR",            If(aABC[nx,1]=="INS", AJY->AJY_UM , "")                                                                                              )) } )
	oTarefa2Rec:Cell("AFA_QUANT")	:SetBlock( { || If(aABC[nx,1]=="PRD", aABC[nx,4],	If(aABC[nx,1]=="REC", aABC[nx,4],      If(aABC[nx,1]=="INS", aABC[nx,4], 0)                                                                                                 )) } )
	oTarefa2Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa2Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa2Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )
	
	oBreak2:= TRBreak():New(oTarefa2Rec,{||lQuebra := !lQuebra},StrTran(STR0011,".....", " Trf."))
	oTotal2:= TRFunction():New(oTarefa2Rec:Cell("AFA_CUSTD"),"NCUSTOTSK" ,"SUM",oBreak2,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal2:SetFormula({||nCustoTsk })
	oTotal2:SetTotalInLine(.F.) 
	
	oTarefa3Rec:Cell("AF9_TAREFA")	:SetBlock( { || aABC[nx,1] } )
	oTarefa3Rec:Cell("AF9_DESCRI")	:SetBlock( { || Left(aABC[nx,2],55)} )
	oTarefa3Rec:Cell("B1_UM")		:SetBlock( { || aABC[nx,3] } )
	oTarefa3Rec:Cell("AFA_QUANT")	:SetBlock( { || aABC[nx,4] } )
	oTarefa3Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa3Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa3Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )
	
	oTarefa4Rec:Cell("AE1_COMPOS")	:SetBlock( { || aABC[nx,1] } )
	oTarefa4Rec:Cell("AE1_DESCRI")	:SetBlock( { || If(aABC[nx,1]=="OTR", STR0021, Left(AE1->AE1_DESCRI,55) ) } ) //"OUTROS" 
	oTarefa4Rec:Cell("B1_UM")		:SetBlock( { || aABC[nx,3] } )
	oTarefa4Rec:Cell("AFA_QUANT")	:SetBlock( { || aABC[nx,4] } )
	oTarefa4Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa4Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa4Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )
	
	oTarefa5Rec:Cell("AE1_COMPOS")	:SetBlock( { || If(aABC[nx,1] == "OTR", aABC[nx,1], aABC[nx,2]) } )
	oTarefa5Rec:Cell("AE1_DESCRI")	:SetBlock( { || If(aABC[nx,1]=="OTR", STR0021, Left(AE1->AE1_DESCRI,55) ) } ) //"OUTROS"oTarefa5Rec:Cell("B1_UM")		:SetBlock( { || aABC[nx,3] }
	oTarefa5Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa5Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa5Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )
	
	oTarefa6Rec:Cell("AE5_GRPCOM")	:SetBlock( { || aABC[nx,1] } )
	oTarefa6Rec:Cell("AE5_DESCRI")	:SetBlock( { || If(aABC[nx,1]=="OTR", STR0021, Left(AE5->AE5_DESCRI,55) ) } )  //"OUTROS"
	oTarefa6Rec:Cell("AFA_QUANT")	:SetBlock( { || aABC[nx,4] } )
	oTarefa6Rec:Cell("AFA_CUSTD")	:SetBlock( { || aABC[nx,5] } )
	oTarefa6Rec:Cell("AFA_PERC1")	:SetBlock( { || aABC[nx,5]/nCusto*100 } )
	oTarefa6Rec:Cell("AFA_PERC2")	:SetBlock( { || nPerAcum } )

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS/INSUMOS
1- TIPO (PRD/DSP/INSUMOS)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA / VALOR INSUMO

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

PARA GRUPO
1- GRUPO
2- DESCRICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/

	Do Case 
		Case nOrder == 1
			oReport:SetTitle(STR0002) //"Curva ABC"
			oTarefa := oTarefa1Rec
			
		Case nOrder == 2
			oReport:SetTitle(STR0002) //"Curva ABC"
			oTarefa := oTarefa2Rec
			
		Case nOrder == 3
			oReport:SetTitle(STR0016) //"Curva ABC das Tarefas dos Orcamentos"
			oTarefa := oTarefa3Rec
	
		Case nOrder == 4
			oReport:SetTitle(STR0018) //"Curva ABC das Composicoes dos Orcamentos"
			oTarefa := oTarefa4Rec
	
		Case nOrder == 5
			oReport:SetTitle(STR0020) //"Curva ABC das Sub-Composicoes dos Orcamentos"
			oTarefa := oTarefa5Rec
			
		Case nOrder == 6
			oReport:SetTitle(STR0022) //"Curva ABC dos Grupos de Composicoes dos Orcamentos"
			oTarefa := oTarefa6Rec
	
	EndCase
	
	oTarefa:SetHeaderPage()
	oReport:SetMeter(AF8->(LastRec()))
	
	dbSelectArea("AF8")
	dbSetOrder(1)
	MsSeek(xFilial("AF8") + Mv_Par01,.T.)
	
	oProjeto:Init()

	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02).AND. !oReport:Cancel()

		oReport:IncMeter()

		// executa o filtro do usuario
		If !Empty(oProjeto:GetAdvplExp()) .And. !&(oProjeto:GetAdvplExp())
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf

		// verifica a data do projeto
		If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf
    	
		// versao do Projeto
		Mv_Par05 := iIf(Empty(cParamRev) ,AF8->AF8_REVISA ,cParamRev)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o projeto usa composicoes aux   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

		// carrega os valores do projeto
		Pmr140_Ini(oReport, @aABC, @nCusto, lUsaAJT )
	
		If (Len(aABC) > 0)

			oProjeto:PrintLine()
			oTarefa:Init()
            
			For nX:= 1 To Len(aABC)

				Do Case 
					Case nOrder == 1 //Por Orcamento
						If aABC[nx,1]=="PRD"
							If lImpPrd 
								SB1->(dbSetOrder(1))
								SB1->(MsSeek(xFilial("SB1") + aABC[nx,2]))
								nPerAcum += aABC[nx,5]/nCusto*100

								oTarefa:PrintLine()

							EndIf
		
						ElseIf aABC[nx,1]=="REC"
							If lImpRec
								AE8->(dbSetOrder(1))
								AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
								nPerAcum += aABC[nx,5]/nCusto*100

								oTarefa:PrintLine()

							EndIf

						ElseIf aABC[nx,1]=="DSP"
							SX5->(dbSetOrder(1))
							SX5->(MsSeek(xFilial() + "FD" + aABC[nx,2]))
							nPerAcum += aABC[nx,5]/nCusto*100				
							oTarefa:Cell("AFA_QUANT"):Hide()
							oTarefa:PrintLine()
							oTarefa:Cell("AFA_QUANT"):Show()
							
						ElseIf aABC[nx,1]=="INS"
							If lImpIns
								DbSelectArea( "AJY" )
								AJY->( DbSetOrder( 1 ) )
								AJY->( DbGoTo( aABC[nx,6] ) )
								If AJY->( !Eof() )
									nPerAcum += aABC[nx,5]/nCusto*100
									oTarefa:PrintLine()
								EndIf
							EndIf

						ElseIf aABC[nx,1]=="FER"
							nPerAcum += aABC[nx,5]/nCusto*100
							oTarefa:Cell("AFA_QUANT"):Hide()
							oTarefa:PrintLine()
							oTarefa:Cell("AFA_QUANT"):Show()

						EndIf

					Case nOrder == 2 //Por Tarefa

						nCustoTsk+= aABC[nx,5]
						AF9->(dbSetOrder(1))
						AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+aABC[nx,3]))
		
						If aABC[nx,1] == "PRD"

							If lImpPrd

								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial("SB1")+aABC[nx,2]))
								nPerAcum += aABC[nx,5]/nCusto*100
								
								oTarefa:PrintLine()
																
							EndIf
														
						ElseIf aABC[nx,1]=="REC"
							If lImpRec
								AE8->(dbSetOrder(1))
								AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
								nPerAcum += aABC[nx,5]/nCusto*100

								oTarefa:PrintLine()

							EndIf
						ElseIf aABC[nx,1] == "DSP"

							SX5->(dbSetOrder(1))
							SX5->(MsSeek(xFilial() + "FD" + aABC[nx,2]))
							nPerAcum += aABC[nx,5]/nCusto*100
							oTarefa:Cell("AFA_QUANT"):Hide()
							oTarefa:PrintLine()
							oTarefa:Cell("AFA_QUANT"):Show()

						ElseIf aABC[nx,1]=="INS"
							If lImpIns
								DbSelectArea( "AJY" )
								AJY->( DbSetOrder( 1 ) )
								AJY->( DbGoTo( aABC[nx,6] ) )
								If AJY->( !Eof() )
									nPerAcum += aABC[nx,5]/nCusto*100
									oTarefa:PrintLine()
								EndIf
							EndIf

						ElseIf aABC[nx,1]=="FER"
							nPerAcum += aABC[nx,5]/nCusto*100
							oTarefa:Cell("AFA_QUANT"):Hide()
							oTarefa:PrintLine()
							oTarefa:Cell("AFA_QUANT"):Show()

						EndIf	

					Case nOrder == 3 //Tarefas
					
						nPerAcum += aABC[nx,5]/nCusto*100

						AF9->(dbSetOrder(1))
						AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+aABC[nx,1]))
						
						oTarefa:PrintLine()

					Case (nOrder == 4)  //Composicao 

						If (aABC[nx,1] != "OTR")
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nx,1]))
						EndIf
						nPerAcum += aABC[nx,5]/nCusto*100
						
						oTarefa:PrintLine()

					Case (nOrder == 5)  //Sub-Composicao

						If (aABC[nx,1] != "OTR")
							AE1->(dbSetOrder(1))
							AE1->(MsSeek(xFilial("AE1") + aABC[nx,2]))
						EndIf
						nPerAcum += aABC[nx,5]/nCusto*100
						
						oTarefa:PrintLine()
						
					Case (nOrder == 6)  //Grupo de Composicao

						If (aABC[nx,1] != "OTR")
							AE5->(dbSetOrder(1))
							AE5->(MsSeek(xFilial("AE5") + aABC[nx,1]))
						EndIf
						nPerAcum += aABC[nx,5]/nCusto*100
						
						oTarefa:PrintLine()
												
		        EndCase
						
                If nOrder == 2 //Por Tarefa+produto+Despesa
					nCustoTsk:= 0
				EndIf
				
			Next nX
            
            oTarefa:Finish()

			oReport:ThinLine()
		
			oReport:SkipLine()
			oReport:PrintText( STR0011, oReport:Row(), 10) //"Total....."
			oReport:PrintText( Transform(nCusto,PesqPict("AFA","AFA_CUSTD")), oReport:Row(), oTarefa:Cell("AFA_CUSTD"):ColPos()-20 ) 
			oReport:SkipLine()
	
			oReport:FatLine()
			oReport:SkipLine()
		
		EndIf

		aABC     := {}
		nPerAcum := 0
		nCustoTsk:= 0
		nCusto   := 0

		dbSelectArea("AF8")
		dbSkip()
		
	End

	// verifica o cancelamento pelo usuario..
	If oReport:Cancel()
		oReport:PrintText( STR0041, oReport:Row(), 10) //"*** CANCELADO PELO OPERADOR ***"
	EndIf
	

	oProjeto:Finish()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR140_Ini  ³ Autor ³Fabio Rogerio Pereira³ Data ³16.09.2002³±±
±±³          ³             ³       ³Paulo Carnelossi(R4) ³      ³22.08.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr140_Ini(oReport, aPar1, nPar1)				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr140_Ini(oReport, aABC,nCusto, lUsaAJT )
Local nOrder  		:= oReport:Section(1):GetOrder()
Local aArea    		:= GetArea()
Local nPos     		:= 0
Local nQuantAFA		:= 0
Local nValorAFB		:= 0
Local cCompos  		:= ""
Local nDecCst		:= TamSX3("AF9_CUSTO")[2]
Local cTrunca		:= "1"

DEFAULT lUsaAJT		:= .F.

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verfica se o projeto usa composicoes aux   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT .AND. ( nOrder <= 2 .OR. nOrder == 5 )
	PmrIniCU( @aABC, @nCusto, nOrder )
ElseIf (nOrder == 1 .Or. nOrder == 2) 
	dbSelectArea("AF9")
	dbSetOrder(1)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)

			// verifica os produtos do orcamento
			dbSelectArea("AFA")
			dbSetOrder(1)
			If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)

				DbSelectArea("AF8")
				If FieldPos("AF8_TRUNCA") > 0
					DbSetOrder(1)
					If (MSseek(XFILIAL("AFA")+AFA->AFA_PROJET))
						cTrunca:=AF8->AF8_TRUNCA
					Else
						cTrunca:="1"
					EndIf
				EndIf
				While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
									
					If nOrder == 1 //Por Orcamento
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AFA->AFA_RECURS})
						EndIf
	
					ElseIf nOrder == 2 //Por Tarefa
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT .And. x[3]== AFA->AFA_TAREFA})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AFA->AFA_RECURS .And. x[3]== AFA->AFA_TAREFA})
						EndIf
					EndIf
		
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
					If (nPos > 0)
						aABC[nPos,4]+= nQuantAFA
						aABC[nPos,5]+= xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
					Else
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							aAdd(aABC,{"PRD",AFA->AFA_PRODUT,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						Else                                                                                                                                            
							aAdd(aABC,{"REC",AFA->AFA_RECURS,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						Endif
					EndIf
						
					nCusto += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
//					oReport:IncMeter()
					dbSelectArea("AFA")
					dbSkip()
				End
			EndIf
			
			// verifica as despesa do orcamento
			dbSelectArea("AFB")
			dbSetOrder(1)
			If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
				While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
									
					If nOrder == 1 //Por Orcamento
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD})
		
					ElseIf nOrder == 2 //Por Tarefa
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD .And. x[3] == AFB->AFB_TAREFA})
					EndIf
		
					nValorAFB:= PmsTrunca(cTrunca,PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst,AF9->AF9_QUANT)
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
					Else
						aAdd(aABC,{"DSP",AFB->AFB_TIPOD,AFB->AFB_TAREFA,0,xMoeda(nValorAFB,AFB->AFB_MOEDA,1)})
					EndIf
						
					nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
					
//					oReport:IncMeter()
					dbSelectArea("AFB")
					dbSkip()
				End
			EndIf
		    
//			oReport:IncMeter()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	
	
ElseIf nOrder == 3 //Tarefa
	dbSelectArea("AF9")
	dbSetOrder(1)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)

			nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_TAREFA})
	
			If (nPos > 0)
				aABC[nPos,5]+= AF9->AF9_CUSTO
			Else
				aAdd(aABC,{AF9->AF9_TAREFA,AF9->AF9_DESCRI,AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
			EndIf
						
			nCusto += AF9->AF9_CUSTO
//			oReport:IncMeter()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf

ElseIf nOrder == 4 //Composicao
	dbSelectArea("AF9")
	dbSetOrder(3)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
	
			If !Empty(AF9->AF9_COMPOS)
				nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_COMPOS})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
				Else
					aAdd(aABC,{AF9->AF9_COMPOS,"",AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
			Else
				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{"OTR","--","--",AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
			EndIf

			// soma o custo de todas as tarefas sempre
			nCusto += AF9->AF9_CUSTO
		    
//			oReport:IncMeter()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	

ElseIf nOrder == 5 //Sub-Composicao
	dbSelectArea("AF9")
	dbSetOrder(3)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
			If !Empty(AF9->AF9_COMPOS)
				// verifica os produtos do orcamento
				dbSelectArea("AFA")
				dbSetOrder(1)
				If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)

						// calcula a quantidade de produtos pertencentes a sub-composicao
						nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
						
						// verifica se o produto pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor do produto em Outros
						cCompos:= IIf(!Empty(AFA->AFA_COMPOS),AFA->AFA_COMPOS,AF9->AF9_COMPOS)
						nPos     := aScan(aABC,{|x| x[2]== cCompos})
						
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aABC,{AF9->AF9_COMPOS,cCompos,AF9->AF9_UM,0,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
							
						nCusto += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
//						oReport:IncMeter()
						dbSelectArea("AFA")
						dbSkip()
					End
				EndIf
				
				// verifica as despesa do orcamento
				dbSelectArea("AFB")
				dbSetOrder(1)
				If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
										
						// calcula o valor da despesa da sub-composicao
						nValorAFB:= PmsTrunca(cTrunca,PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst,AF9->AF9_QUANT)
						
						// verifica se a despesa pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos:= IIf(!Empty(AFB->AFB_COMPOS),AFB->AFB_COMPOS,AF9->AF9_COMPOS)
						nPos     := aScan(aABC,{|x| x[2]== cCompos})
			
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
						Else
							aAdd(aABC,{AF9->AF9_COMPOS,cCompos,AF9->AF9_UM,0,nValorAFB})
						EndIf
							
						nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
						
//						oReport:IncMeter()
						dbSelectArea("AFB")
						dbSkip()
					End
				EndIf
			Else

				// soma o custo de todas as tarefas sempre
				nCusto += AF9->AF9_CUSTO

				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
				Else
					aAdd(aABC,{"OTR","--","--",0,AF9->AF9_CUSTO})
				EndIf
			EndIf
			    
//			oReport:IncMeter()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	
	
ElseIf nOrder == 6 //Grupo de Composicao
	dbSelectArea("AF9")
	dbSetOrder(4)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+AF9->AF9_GRPCOM == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_GRPCOM)
	                                                                            
			If !Empty(AF9->AF9_GRPCOM)
				nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_GRPCOM})
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{AF9->AF9_GRPCOM,"",AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
			Else
				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{"OTR","--","--",AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
		EndIf


			// soma o custo de todas os tarefas do grupo sempre
			nCusto += AF9->AF9_CUSTO
		    
//			oReport:IncMeter()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	

EndIf

aABC := aSort(aABC,,,{|x,y| x[5] > y[5]})

RestArea(aArea)

Return

//--------------------------------RELEASE 3-----------------------------------------//

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR140R3³ Autor ³ Edson Maricate        ³ Rev. ³ 02.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao da Curva ABC valor previsto do projeto.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR140R3()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir a curva ABC dos custos previstos para a execucao do projeto de acordo com parametros solicitados."
Local cDesc2   := "" 
Local cDesc3   := ""
Local cString  := "AF8"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "PMSR140"

Private NomeProg:= "PMSR140"
Private Titulo  := STR0002 //"Curva ABC"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {STR0003,STR0004,STR0012,STR0013,STR0014} //"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA" //"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO"
Private cPerg   := "PMR140"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Todas, 1-2;3-3;5-5                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SIX")
dbSetOrder(1)
if dbseek("AF94") .and. Upper(StrTran(SIX->CHAVE," ")) == "AF9_FILIAL+AF9_PROJET+AF9_REVISA+AF9_GRPCOM+AF9_TAREFA+AF9_ORDEM"
		aAdd(aOrdem, STR0024)//"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA" //"TAREFA"###"COMPOSICAO"###"SUB-COMPOSICAO" //"GRUPO DE COMPOSICAO" 
Endif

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

RptStatus( {|lEnd| PMR140Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMR140IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Pmr140Imp(lEnd,wnRel,cString,nomeprog,Titulo)

Local aABC	   	:= {}
Local nCusto   	:= 0
Local nCustoTsk	:= 0
Local nX       	:= 0
Local nPerAcum 	:= 0
Local Cabec1 	:= ""
Local Cabec2 	:= ""
Local lUsaAJT	:= .F.								// Determina se o projeto usa composicoes aux

Local lImpPrd 	:= (mv_par06 == 01 .Or. mv_par06 == 04)
Local lImpIns 	:= (mv_par06 == 02 .Or. mv_par06 == 04)
Local lImpRec 	:= (mv_par06 == 03 .Or. mv_par06 == 04)

Local cParamRev := Mv_Par05

/* 
DEFINICAO DO ARRAY aABC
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

PARA COMPOSICAO 
1- COMPOSICAO
2- DESCRICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA SUB-COMPOSICAO
1- SUB-COMPOSICAO
2- DESCRICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    

PARA GRUPO
1- GRUPO
2- DESCRICAO
3- UNIDADE DE MEDIDA             
4- QUANTIDADE TAREFA
5- CUSTO TAREFA    
*/

Do Case 
	Case aReturn[8] == 1
		//Tp.      Codigo       Descricao                                 UM       Quantidade               Valor   %Proj.   %Acum.   %Ferr.
		//XXX  123456789012345  1234567890123456789012345678901234567890  12  999999999999.99  999,999,999,999.99  999.99%  999.99%  999.99%
		Cabec1	:= STR0007
		Cabec2	:= ""
		Titulo  := STR0002 //"Curva ABC"
		
	Case aReturn[8] == 2
		//Tarefa       Descricao          Tp. Codigo          Descricao          UM     Quantidade             Valor  %Proj.  %Acum.  %Ferr.
		//123456789012 123456789012345678 XXX 123456789012345 123456789012345678 12 9,999,999.9999    999,999,999.99 999.99% 999.99% 999.99%
		Cabec1	:= STR0008
		Cabec2	:= ""
		Titulo  := STR0002 //"Curva ABC"
		
	Case aReturn[8] == 3
		//Tarefa       Descricao                                               UM      Quantidade              Custo  %Proj.  %Acum.  %Ferr.
		//123456789012 1234567890123456789012345678901234567890123456789012345 12  9,999,999.9999     999,999,999.99 999.99% 999.99% 999.99%
		Cabec1	:= STR0015
		Cabec2	:= ""
		Titulo  := STR0016 //"Curva ABC das Tarefas dos Orcamentos"

	Case aReturn[8] == 4
		//Composicao   Descricao                                               UM      Quantidade              Custo  %Proj.  %Acum.  %Ferr.
		//123456789012 1234567890123456789012345678901234567890123456789012345 12  9,999,999.9999     999,999,999.99 999.99% 999.99% 999.99%
		Cabec1	:= STR0017
		Cabec2	:= ""
		Titulo  := STR0018 //"Curva ABC das Composicoes dos Orcamentos"

	Case aReturn[8] == 5
		//Sub-Compos.  Descricao                                               UM                              Custo  %Proj.  %Acum.  %Ferr.
		//123456789012 1234567890123456789012345678901234567890123456789012345 12                     999,999,999.99 999.99% 999.99% 999.99%
		Cabec1	:= STR0019
		Cabec2	:= ""
		Titulo  := STR0020 //"Curva ABC das Sub-Composicoes dos Orcamentos"
		
	Case aReturn[8] == 6
		//Grupo Compos.  Descricao                                                     Quantidade              Custo  %Proj.  %Acum.  %Ferr.
		//123456789012   1234567890123456789012345678901234567890123456789012345   9,999,999.9999     999,999,999.99 999.99% 999.99% 999.99%
//        0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
//                  *         *         *         *         *         *         *         *         *         *         *         *         *  
//                  1         2         3         4         5         6         7         8         9        10        11        12        13
		Cabec1	:= STR0023
		Cabec2	:= ""
		Titulo	:= STR0022 //"Curva ABC dos Grupos de Composicoes dos Orcamentos"
EndCase

//PmsNewProc()


dbSelectArea("AF8")
dbSetOrder(1)
MsSeek(xFilial("AF8") + Mv_Par01,.T.)
SetRegua(AF8->(LastRec()))

If (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)
	While !Eof() .And. (xFilial("AF8") == AF8->AF8_FILIAL)  .And. (AF8->AF8_PROJET >= mv_par01) .And. (AF8->AF8_PROJET <= mv_par02)

//		PmsIncProc()
		IncRegua()

		// executa o filtro do usuario
		If !Empty(aReturn[7]) .And. !&(aReturn[7])
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf

		// verifica a data do projeto
		If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
			dbSelectArea("AF8")
			dbSkip()
			Loop
		EndIf
    	
		// versao do Projeto
		Mv_Par05  := iIf(Empty(cParamRev) ,AF8->AF8_REVISA ,cParamRev)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³verifica se o projeto usa composicoes aux   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If HasTemplate( "CCT" ) .AND. AF8->( FieldPos( "AF8_USAAJT" ) ) > 0
			lUsaAJT := AF8->AF8_USAAJT == "1"
			If lUsaAJT .AND. aReturn[8] == 1
				Cabec1 := STR0042
			EndIf
		EndIf

		// carrega os valores do projeto
		Pmr140Ini( @aABC, @nCusto, lUsaAJT )
	
		If (Len(aABC) > 0)
			If nLi > 58
				nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
				nLi++
			EndIf

			@ nLi,00 PSAY __PrtThinLine()
			nLi++

			// verifica o cancelamento pelo usuario..
			If lAbortPrint
				@nLi,01 PSAY STR0041 //"*** Cancelado pelo Usuario ***"
				Exit
			Endif
			
			@ nLi,000 PSAY STR0009 + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI  //"Projeto :"
			nLi++

			@ nLi,000 PSAY STR0010+ mv_par05 //"Versao  :"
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
							If lImpPrd 
								SB1->(dbSetOrder(1))
								SB1->(MsSeek(xFilial("SB1") + aABC[nx,2]))
								@ nLi,000 PSAY "PRD"
								@ nLi,005 PSAY SB1->B1_COD
								@ nLi,022 PSAY Substr(SB1->B1_DESC,1,30)
								@ nLi,064 PSAY SB1->B1_UM
								@ nLi,068 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
								@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
								@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
								nPerAcum += aABC[nx,5]/nCusto*100
								@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf

						ElseIf aABC[nx,1]=="INS"
							If lImpIns
								DbSelectArea( "AJY" )
								AJY->( DbSetOrder( 1 ) )
								AJY->( DbGoTo( aABC[nx,6] ) )
								If AJY->( !Eof() )
									@ nLi,000 PSAY aABC[nx,1]
									@ nLi,005 PSAY aABC[nx,2]
									@ nLi,022 PSAY Substr(AJY->AJY_DESC,1,30)
									@ nLi,064 PSAY AJY->AJY_UM
									@ nLi,068 PSAY aABC[nx,4] PICTURE PesqPict("AEL","AEL_QUANT")
									@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AJY","AJY_CUSTD")
									@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
									nPerAcum += aABC[nx,5]/nCusto*100
									@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
									nLi++
								EndIf
							EndIf

						ElseIf aABC[nx,1]=="FER"
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,005 PSAY aABC[nx,2]
							@ nLi,022 PSAY STR0044
							@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AJY","AJY_CUSTD")
							@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++

						ElseIf aABC[nx,1]=="REC"
							If lImpRec
								AE8->(dbSetOrder(1))
								AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
								@ nLi,000 PSAY "REC"
								@ nLi,005 PSAY AE8->AE8_RECURS
								@ nLi,022 PSAY SUBSTR(AE8->AE8_DESCRI,1,30)
								@ nLi,064 PSAY "HR"
								@ nLi,068 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
								@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
								@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
								nPerAcum += aABC[nx,5]/nCusto*100
								@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf

						ElseIf aABC[nx,1]=="DSP"
							@ nLi,000 PSAY "DSP"
							@ nLi,005 PSAY aABC[nx,2]
							@ nLi,022 PSAY SUBSTR(Tabela("FD",aABC[nx,2],.F.),1,30)
							@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AFB","AFB_VALOR")
							@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100				
							@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
						EndIf

					Case aReturn[8] == 2 //Por Tarefa
						AF9->(dbSetOrder(1))
						AF9->(dbSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+aABC[nx,3]))
		
						If aABC[nx,1] == "PRD"
							If lImpPrd
								nCustoTsk+= aABC[nx,5]

								SB1->(dbSetOrder(1))
								SB1->(dbSeek(xFilial("SB1")+aABC[nx,2]))
								
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++								
								EndIf

								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,18)
								@ nLi,032 PSAY "PRD"
								@ nLi,036 PSAY SB1->B1_COD
								@ nLi,052 PSAY Substr(SB1->B1_DESC,1,18)
								@ nLi,071 PSAY SB1->B1_UM
								@ nLi,074 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
								@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
								@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
			
								nPerAcum += aABC[nx,5]/nCusto*100
								@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf							

						ElseIf aABC[nx,1]=="INS"
							If lImpIns
								DbSelectArea( "AJY" )
								AJY->( DbSetOrder( 1 ) )
								AJY->( DbGoTo( aABC[nx,6] ) )
								If AJY->( !Eof() )
									@ nLi,000 PSAY aABC[nx,1]
									@ nLi,005 PSAY aABC[nx,2]
									@ nLi,022 PSAY Substr(AJY->AJY_DESC,1,30)
									@ nLi,064 PSAY AJY->AJY_UM
									@ nLi,068 PSAY aABC[nx,4] PICTURE PesqPict("AEL","AEL_QUANT")
									@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AJY","AJY_CUSTD")
									@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
									nPerAcum += aABC[nx,5]/nCusto*100
									@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
									nLi++
								EndIf
							EndIf

						ElseIf aABC[nx,1]=="FER"
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,005 PSAY aABC[nx,2]
							@ nLi,022 PSAY STR0044
							@ nLi,085 PSAY aABC[nx,5] PICTURE PesqPict("AJY","AJY_CUSTD")
							@ nLi,105 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,114 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++

						ElseIf aABC[nx,1]=="REC"
							If lImpRec
								nCustoTsk+= aABC[nx,5]

								AE8->(dbSetOrder(1))
								AE8->(MsSeek(xFilial("AE8") + aABC[nx,2]))
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12 
									nLi++								
								EndIf
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,18)
								@ nLi,032 PSAY "REC"
								@ nLi,036 PSAY AE8->AE8_RECURS
								@ nLi,052 PSAY Substr(AE8->AE8_DESCRI,1,18)
								@ nLi,071 PSAY "HR"
								@ nLi,074 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
								@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
								@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
			
								nPerAcum += aABC[nx,5]/nCusto*100
								@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
								nLi++
							EndIf
						ElseIf aABC[nx,1] == "DSP"
							nCustoTsk+= aABC[nx,5]
							@ nLi,000 PSAY AF9->AF9_TAREFA
							
							If Len(AF9->AF9_TAREFA) > 12
								nLi++
							EndIf
							@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,18)
							@ nLi,032 PSAY "DSP"
							@ nLi,036 PSAY aABC[nx,2]
							@ nLi,052 PSAY SUBSTR(Tabela("FD",aABC[nx,2],.F.),1,30)
							@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFB","AFB_VALOR")
							@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
							
							nPerAcum += aABC[nx,5]/nCusto*100
							@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
							nLi++
						EndIf	

					Case aReturn[8] == 3 //Tarefas
						@ nLi,000 PSAY aABC[nx,1]
						@ nLi,013 PSAY Left(aABC[nx,2],55)
						@ nLi,069 PSAY aABC[nx,3]
						@ nLi,073 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
						@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++

					Case (aReturn[8] == 4)  //Composicao 
						If (aABC[nx,1] == "OTR")
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,013 PSAY STR0021  //"OUTROS"
						Else
							If lUsaAJT
								@nLi,000 PSAY aABC[nx][1]
								@nLi,013 PSAY Left( aABC[nx][7], 55 )
							Else
								AE1->(dbSetOrder(1))
								AE1->(MsSeek(xFilial("AE1") + aABC[nx,1]))
								@nLi,000 PSAY aABC[nx,1]
								@nLi,013 PSAY Left(AE1->AE1_DESCRI,55)
							EndIf
						EndIf
						
						@ nLi,069 PSAY aABC[nx,3]
						@ nLi,073 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
						@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++

					Case (aReturn[8] == 5)  //Sub-Composicao
						If (aABC[nx,1] == "OTR")
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,013 PSAY STR0021  //"OUTROS"
						Else
							AE1->(dbSetOrder(1))
							If AE1->(MsSeek(xFilial("AE1") + aABC[nx,2])) .OR. !lUsaAJT
								@ nLi,000 PSAY aABC[nx,2]
								@ nLi,013 PSAY Left(AE1->AE1_DESCRI,55)
							Else
								@ nLi,000 PSAY aABC[nx,2]
								@ nLi,013 PSAY Left(aABC[nx,6],55)
							EndIf
						EndIf
						
						@ nLi,069 PSAY aABC[nx,3]
						@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++                    
					Case (aReturn[8] == 6)  //Grupo de Composicao
						If (aABC[nx,1] == "OTR")
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY STR0021  //"OUTROS"
						Else
							AE5->(dbSetOrder(1))
							AE5->(MsSeek(xFilial("AE5") + aABC[nx,1]))
							@ nLi,000 PSAY aABC[nx,1]
							@ nLi,015 PSAY Left(AE5->AE5_DESCRI,55)
						EndIf
						
						@ nLi,073 PSAY aABC[nx,4] PICTURE PesqPict("AFA","AFA_QUANT")
						@ nLi,092 PSAY aABC[nx,5] PICTURE PesqPict("AFA","AFA_CUSTD")
						@ nLi,107 PSAY aABC[nx,5]/nCusto*100 PICTURE "@E 999.99%"
						nPerAcum += aABC[nx,5]/nCusto*100
						@ nLi,115 PSAY nPerAcum PICTURE "@E 999.99%"
						nLi++
		        EndCase
						
				If aReturn[8] == 2 .AND. nCustoTsk > 0 //Por Tarefa	
					nLi++
					@ nLi,071 PSAY STR0011 //"Total....."
					@ nLi,092 PSAY nCustoTsk  PICTURE PesqPict("AFA","AFA_CUSTD")
					nLi++
					
					nCustoTsk:= 0
				EndIf
			Next    

			nLi++
			@ nLi,00 PSAY __PrtThinLine()
		
			nLi++
			@ nLi,072 PSAY STR0011 //"Total....."
			@ nLi,092 PSAY nCusto  PICTURE PesqPict("AFA","AFA_CUSTD")
			nLi+=2
	
		EndIf

		aABC     := {}
		nPerAcum := 0
		nCustoTsk:= 0
		nCusto   := 0

		dbSelectArea("AF8")
		dbSkip()
	End

	Roda(0,"",Tamanho)	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PMR140Ini   ³ Autor ³Fabio Rogerio Pereira³ Data ³16.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO								   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Pmr140Ini(aPar1, nPar1)				                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Pmr140Ini( aABC, nCusto, lUsaAJT )
Local aArea    		:= GetArea()
Local nPos     		:= 0
Local nQuantAFA		:= 0
Local nValorAFB		:= 0
Local cCompos  		:= ""
Local nDecCst		:= TamSX3("AF9_CUSTO")[2]
Local cTrunca		:= "1"

DEFAULT lUsaAJT	:= .F.

/* DEFINICAO DO ARRAY aABC
PARA PRODUTOS/DESPESAS/INSUMOS
1- TIPO (PRD/DSP/INSUMOS)
2- CODIGO PRODUTO/DESCRICAO DESPESA
3- TAREFA   
4- QUANTIDADE PRODUTO
5- VALOR PRODUTO / VALOR DESPESA / VALOR INSUMO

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verfica se o projeto usa composicoes aux   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lUsaAJT .AND. ( aReturn[8] <= 2 .OR. aReturn[8] == 5 )
	PmrIniCU( @aABC, @nCusto, aReturn[8] )
ElseIf (aReturn[8] == 1 .Or. aReturn[8] == 2) 
	dbSelectArea("AF9")
	dbSetOrder(1)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)

			// verifica os produtos do orcamento
			dbSelectArea("AFA")
			dbSetOrder(1)
			If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)

				DbSelectArea("AF8")
				If FieldPos("AF8_TRUNCA") > 0
					DbSetOrder(1)
					If (MSseek(XFILIAL("AFA")+AFA->AFA_PROJET))
						cTrunca:=AF8->AF8_TRUNCA
					Else
						cTrunca:="1"
					EndIf
				EndIf

				While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)
					If aReturn[8] == 1 //Por Orcamento
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AFA->AFA_RECURS})
						EndIf
	
					ElseIf aReturn[8] == 2 //Por Tarefa
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							nPos     := aScan(aABC,{|x| x[1] == "PRD" .And. x[2] == AFA->AFA_PRODUT .And. x[3]== AFA->AFA_TAREFA})
						Else                                                                         
							nPos     := aScan(aABC,{|x| x[1] == "REC" .And. x[2] == AFA->AFA_RECURS .And. x[3]== AFA->AFA_TAREFA})
						EndIf
					EndIf
		
					nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
					If (nPos > 0)
						aABC[nPos,4] += nQuantAFA
						aABC[nPos,5] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
					Else
						If ((AFA->(FieldPos("AFA_RECURS")) > 0 .And. Empty(AFA->AFA_RECURS))) .Or. AFA->(FieldPos("AFA_RECURS")) <= 0
							aAdd(aABC,{"PRD",AFA->AFA_PRODUT,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						Else                                                                                                                                            
							aAdd(aABC,{"REC",AFA->AFA_RECURS,AFA->AFA_TAREFA,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						Endif
					EndIf
						
					nCusto += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
//					PmsIncProc()
					dbSelectArea("AFA")
					dbSkip()
				End
			EndIf
			
			// verifica as despesa do orcamento
			dbSelectArea("AFB")
			dbSetOrder(1)
			If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
				While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
									
					If aReturn[8] == 1 //Por Orcamento
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD})
		
					ElseIf aReturn[8] == 2 //Por Tarefa
						nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD .And. x[3] == AFB->AFB_TAREFA})
					EndIf
		
					nValorAFB:= PmsTrunca(cTrunca,PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst,AF9->AF9_QUANT)
					If (nPos > 0)
						aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
					Else
						aAdd(aABC,{"DSP",AFB->AFB_TIPOD,AFB->AFB_TAREFA,0,xMoeda(nValorAFB,AFB->AFB_MOEDA,1)})
					EndIf
						
					nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
					
//					PmsIncProc()
					dbSelectArea("AFB")
					dbSkip()
				End
			EndIf
	    
//			PmsIncProc()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	
	
ElseIf aReturn[8] == 3 //Tarefa
	dbSelectArea("AF9")
	dbSetOrder(1)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)

			nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_TAREFA})
	
			If (nPos > 0)
				aABC[nPos,5]+= AF9->AF9_CUSTO
			Else
				aAdd(aABC,{AF9->AF9_TAREFA,AF9->AF9_DESCRI,AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
			EndIf
						
			nCusto += AF9->AF9_CUSTO
//			PmsIncProc()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf

ElseIf aReturn[8] == 4 //Composicao
	dbSelectArea("AF9")
	dbSetOrder(3)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
	
			If !Empty(AF9->AF9_COMPOS)
				nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_COMPOS})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
				Else
					aAdd(aABC,{AF9->AF9_COMPOS,"",AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
			Else
				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{"OTR","--","--",AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
		EndIf

			// soma o custo de todas as tarefas sempre
			nCusto += AF9->AF9_CUSTO
		    
//			PmsIncProc()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	

ElseIf aReturn[8] == 5 //Sub-Composicao
	dbSelectArea("AF9")
	dbSetOrder(3)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05 == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA)
			If !Empty(AF9->AF9_COMPOS)

				// verifica os produtos do orcamento
				dbSelectArea("AFA")
				dbSetOrder(1)
				If MsSeek(xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFA")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFA->AFA_FILIAL+AFA->AFA_PROJET+AFA->AFA_REVISA+AFA->AFA_TAREFA)

						// calcula a quantidade de produtos pertencentes a sub-composicao
						nQuantAFA:= PmsAFAQuant(AFA->AFA_PROJET,AFA->AFA_REVISA,AFA->AFA_TAREFA,AFA->AFA_PRODUT,AF9->AF9_QUANT,AFA->AFA_QUANT,AF9->AF9_HDURAC)
						
						// verifica se o produto pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor do produto em Outros
						cCompos:= IIf(!Empty(AFA->AFA_COMPOS),AFA->AFA_COMPOS,AF9->AF9_COMPOS)
						nPos     := aScan(aABC,{|x| x[2]== cCompos})
						
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aABC,{AF9->AF9_COMPOS,cCompos,AF9->AF9_UM,0,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
							
						nCusto += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
//						PmsIncProc()
						dbSelectArea("AFA")
						dbSkip()
					End
				EndIf
				
				// verifica as despesa do orcamento
				dbSelectArea("AFB")
				dbSetOrder(1)
				If MsSeek(xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA)
					While !Eof() .And. (xFilial("AFB")+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_TAREFA == AFB->AFB_FILIAL+AFB->AFB_PROJET+AFB->AFB_REVISA+AFB->AFB_TAREFA)
										
						// calcula o valor da despesa da sub-composicao
						nValorAFB:= PmsTrunca(cTrunca,PmsAFBValor(AF9->AF9_QUANT,AFB->AFB_VALOR),nDecCst,AF9->AF9_QUANT)
						
						// verifica se a despesa pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos:= IIf(!Empty(AFB->AFB_COMPOS),AFB->AFB_COMPOS,AF9->AF9_COMPOS)
						nPos     := aScan(aABC,{|x| x[2]== cCompos})
			
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
						Else
							aAdd(aABC,{AF9->AF9_COMPOS,cCompos,AF9->AF9_UM,0,nValorAFB})
						EndIf
							
						nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
						
//						PmsIncProc()
						dbSelectArea("AFB")
						dbSkip()
					End
				EndIf
			Else

				// soma o custo de todas as tarefas sempre
				nCusto += AF9->AF9_CUSTO

				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
				Else
					aAdd(aABC,{"OTR","--","--",0,AF9->AF9_CUSTO})
				EndIf
			EndIf
			    
//			PmsIncProc()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	
	
ElseIf aReturn[8] == 6 //Grupo de Composicao
	dbSelectArea("AF9")
	dbSetOrder(4)
	If MsSeek(xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05)
		While !Eof() .And. (xFilial("AF9")+AF8->AF8_PROJET+Mv_Par05+AF9->AF9_GRPCOM == AF9->AF9_FILIAL+AF9->AF9_PROJET+AF9->AF9_REVISA+AF9->AF9_GRPCOM)
	                                                                            
			If !Empty(AF9->AF9_GRPCOM)
				nPos     := aScan(aABC,{|x| x[1] == AF9->AF9_GRPCOM})
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{AF9->AF9_GRPCOM,"",AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
			Else
				nPos     := aScan(aABC,{|x| x[1] == "OTR"})
		
				If (nPos > 0)
					aABC[nPos,5]+= AF9->AF9_CUSTO
					aABC[nPos,4]+= AF9->AF9_QUANT
				Else
					aAdd(aABC,{"OTR","--","--",AF9->AF9_QUANT,AF9->AF9_CUSTO})
				EndIf
		EndIf


			// soma o custo de todas os tarefas do grupo sempre
			nCusto += AF9->AF9_CUSTO
		    
//			PmsIncProc()
			dbSelectArea("AF9")
			dbSkip()
		End
	EndIf	

EndIf

aABC := aSort(aABC,,,{|x,y| x[5] > y[5]})

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ AjustaSX1   ³ Autor ³ Totvs               ³ Data ³04.06.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta as perguntas do relatorio							   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()
	Local aHelpPor	:= {}
	Local aHelpEng	:= {}
	Local aHelpSpa	:= {}
	Local aRegs		:= {}

	Aadd(aHelpPor, "Informe se deseja imprimir os produtos  ")
	Aadd(aHelpPor, "insumos, recursos ou ambos.             ")
	Aadd(aHelpPor, "                                        ")
	Aadd(aHelpSpa, "Informe se deseja imprimir os produtos  ")
	Aadd(aHelpSpa, "insumos, recursos ou ambos.             ")
	Aadd(aHelpSpa, "                                        ")
	Aadd(aHelpEng, "Informe se deseja imprimir os produtos  ")
	Aadd(aHelpEng, "insumos, recursos ou ambos.             ")
	Aadd(aHelpEng, "                                        ")
	PutSX1Help("P.PMR14006.",aHelpPor,aHelpEng,aHelpSpa)
	
	aRegs		:= {}
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo   Ordem   Pergunta Portugues               Pergunta Espanhol                 Pergunta Ingles                 Variavel Tipo Tamanho Decimal Presel  GSC   Valid   Var01      Def01     DefSPA1    DefEng1       Cnt01       Var02  Def02    DefSpa2  DefEng2      Cnt02 Var03 Def03     DefSpa3   DefEng3   Cnt03  Var04 Def04 DefSpa4 DefEng4 Cnt04  Var05  Def05  DefSpa5 DefEng5 Cnt05  XF3   GrgSxg  cPyme aHelpPor aHelpEng aHelpSpa cHelp   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Aadd(aRegs,{"PMR140","06","Imprime Produt/Recurso/Insumo?", "+Impr Producto/Recurso/Insumo?", "Print Product/Resource/Input?","MV_CH6","N" ,1,          0    ,4     ,"C"  ,""   ,"mv_par06","Produto","Producto","Product"     ,"1"        ,""   ,"Insumo","Insumo","Input"     ,""  ,""   ,"Recurso","Recurso","Resource",""   ,"",   "Ambos"   ,"Ambos"   ,"Both",""   ,""    ,""    ,""     ,""     ,""   ,""   ,""    ,"S"  ,""      ,""      ,""     ,""})
	ValidPerg( aRegs, "PMR140", .T. )
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PmrIniCU    ³ Autor ³ Totvs               ³ Data ³04.06.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO DE COMPOSICAO AUX  			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PmrIniCU( aABC, nCusto, nOrder )		                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmrIniCU( aABC, nCusto, nOrder )
	Local aArea    	:= GetArea()
	Local nPos     	:= 0
	Local nQuantAFA	:= 0
	Local nQuant	:= 0
	Local nValor	:= 0
	Local nValorAFB	:= 0
	Local cCompos  	:= ""
	Local nDecCst	:= TamSX3( "AF9_CUSTO" )[2]
	Local cTrunca	:= "1"
	Local cTipo		:= ""
	Local nFerram	:= 0
	Local nProduc	:= 0

	DbSelectArea( "AF9" )
	AF9->( DbSetOrder( 1 ) )
	If AF9->( DbSeek( xFilial("AF9") + AF8->AF8_PROJET + Mv_Par05 ) )
		Do While AF9->( !Eof() ) .And. ( xFilial( "AF9" ) + AF8->AF8_PROJET + Mv_Par05 == AF9->( AF9_FILIAL + AF9_PROJET + AF9_REVISA ) )

			If nOrder <= 2
				// Verifica os insumos e recursos da composicao aux
				DbSelecTArea( "AEL" )
				AEL->( DbSetOrder( 1 ) )
				AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
				Do While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
					DbSelectArea( "AJY" )
					AJY->( DbSetOrder( 1 ) )
					If AJY->( DbSeek( xFilial( "AJY" ) + AEL->( AEL_PROJET + AEL_REVISA + AEL_INSUMO ) ) )
						// Obtem a quantidade
						nQuantAFA := AEL->AEL_QUANT
						If AEL->AEL_GRORGA == "F" //Transporte
							// DMT
							If AEL->AEL_DMT > 0
								nQuantAFA *= AEL->AEL_DMT
							Else
								nQuantAFA := 0
							EndIf
						EndIf

						nProduc := 1
						If AF9->AF9_TIPO<>'1' .And. AEL->AEL_GRORGA $ PmsTPPrdE( AF9->AF9_TPPRDE )
							nProduc := AF9->AF9_PRODUC / nProduc
						EndIf
						
						nValor := PmsTrunca(cTrunca,nQuantAFA * AJY->AJY_CUSTD,nDecCst)
						nValor := pmsTrunca( "2", nValor/nProduc, nDecCst )
						nValor := pmsTrunca( "2", nValor * AF9->AF9_QUANT, nDecCst )
						nQuant := pmsTrunca( "2", nQuantAFA/nProduc, nDecCst )
						nQuant := pmsTrunca( "2", nQuant * AF9->AF9_QUANT, nDecCst )

						If nOrder == 1 //Por Orcamento
							nPos     := aScan( aABC, {|x| x[1] == "INS" .And. x[2] == AJY->AJY_INSUMO } )
						ElseIf nOrder == 2 //Por Tarefa
							nPos     := aScan( aABC, {|x| x[1] == "INS" .And. x[2] == AJY->AJY_INSUMO .And. x[3] == AF9->AF9_TAREFA } )
						EndIf
		
						// atualiza ou inclui no array aABC o insumo
						If (nPos > 0)
							aABC[nPos,4] += nQuant
							aABC[nPos,5] += nValor
						Else
							aAdd(aABC,{"INS", AJY->AJY_INSUMO, AF9->AF9_TAREFA, nQuant, nValor, AJY->( RecNo() ) })
						EndIf
	
						nCusto += nValor

						If AEL->AEL_GRORGA == "B"

							nValor := PmsTrunca(cTrunca,nQuantAFA * AJY->AJY_CUSTD,nDecCst)
							If AF9->AF9_FERRAM > 0
								nFerram := AF9->AF9_FERRAM / 100
							Else
								nFerram := 0
							EndIf
							nValor  := nValor * nFerram
							nFerram := nQuantAFA * nFerram
							nValor  := Round(nValor, nDecCst)
							nFerram := Round(nFerram, nDecCst)
							nValor  := pmsTrunca( "2", nValor / nProduc, nDecCst )
							nValor  := pmsTrunca( "2", nValor * AF9->AF9_QUANT, nDecCst )
							nFerram := pmsTrunca( "2", nFerram / nProduc, nDecCst )
							nFerram := pmsTrunca( "2", nFerram * AF9->AF9_QUANT, nDecCst )

							If nOrder == 1 //Por Orcamento
								nPos     := aScan( aABC, {|x| x[1] == "FER" } )
							ElseIf nOrder == 2 //Por Tarefa
								nPos     := aScan( aABC, {|x| x[1] == "FER" .And. x[3] == cTarefa } )
							EndIf

							// atualiza ou inclui no array aABC o insumo
							If (nPos > 0)
								aABC[nPos,4] += nFerram
								aABC[nPos,5] += nValor
							Else
								aAdd(aABC,{"FER", "   ", AF9->AF9_TAREFA, nFerram, nValor, AJY->( RecNo() ) })
							EndIf
							nCusto += nValor
							
						EndIf

					EndIf
	
					AEL->( DbSkip() )
				EndDo
	
				DbSelectArea( "AFB" )
				AFB->( DbSetOrder( 1 ) )
				If AFB->( DbSeek( xFilial( "AFB" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
					Do While !AFB->( Eof() ) .And. ( xFilial("AFB") + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AFB->( AFB_FILIAL + AFB_PROJET + AFB_REVISA + AFB_TAREFA ) )
										
						If nOrder == 1 //Por Orcamento
							nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD})
						ElseIf nOrder == 2 //Por Tarefa
							nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AFB->AFB_TIPOD .And. x[3] == AFB->AFB_TAREFA})
						EndIf
			
						// calcula o valor da despesa da sub-composicao
						nValorAFB := PmsTrunca( cTrunca, PmsAFBValor( AF9->AF9_QUANT, AFB->AFB_VALOR ), nDecCst, AF9->AF9_QUANT )
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(nValorAFB,AFB->AFB_MOEDA,1)
						Else
							aAdd(aABC,{"DSP",AFB->AFB_TIPOD,AFB->AFB_TAREFA,0,xMoeda(nValorAFB,AFB->AFB_MOEDA,1)})
						EndIf

						nCusto += xMoeda(nValorAFB,AFB->AFB_MOEDA,1)

						AFB->( dbSkip() )
					EndDo
				EndIf

				DbSelectArea( "AEN" )
				AEN->( DbSetOrder( 1 ) )
				AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
				Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

					If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
						nProduc := AF9->AF9_PRODUC
					Else
						nProduc := 1
					EndIf
					
					PmrIniSubCU( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aABC, @nCusto, nOrder )

					AEN->( DbSkip() )
				EndDo

			EndIf

			// Verifica as sub-composicoes da composicao aux
			If nOrder == 5
				DbSelectArea( "AJT" )
				AJT->( DbSetOrder( 2 ) )
				If AJT->( DbSeek( xFilial( "AJT" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) ) )
					DbSelectArea( "AJX" )
					AJX->( DbSetOrder( 2 ) )
					AJX->( DbSeek( xFilial( "AJX" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) ) )
					Do While AJX->( !Eof() ) .AND. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AJX->( AJX_PROJET + AJX_REVISA + AJX_TAREFA )
						nPos     := aScan(aABC,{|x| x[1] == AJX->AJX_SUBCOM})
						If (nPos > 0)
							aABC[nPos,5]+= AF9->AF9_CUSTO
						Else
							aAdd(aABC,{AJX->AJX_SUBCOM,"",AF9->AF9_UM,AF9->AF9_QUANT,AF9->AF9_CUSTO,AJX->AJX_DESCRI,AJT->AJT_FERRAM})
						EndIf
		
						// soma o custo de todas as tarefas sempre
						nCusto += AF9->AF9_CUSTO
		
						AJX->( DbSkip() )
						IncProc()
					EndDo

					// Verifica as Despeasas da Composicao aux
					DbSelectArea( "AJV" )
					AJV->( DbSetOrder( 2 ) )
					AJV->( DbSeek( xFilial( "AJV" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) ) )
					Do While AJV->( !Eof() ) .AND. AF9->( AF9_PROJET + AF9_REVISA + AF9_COMPUN ) == AJV->( AJV_PROJET + AJV_REVISA + AJV_COMPUN )
						// calcula o valor da despesa da sub-composicao
						nValorAFB:= PmsTrunca( cTrunca, PmsAJVValor( AF9->AF9_QUANT, AJV->AJV_VALOR ), nDecCst, AF9->AF9_QUANT )

						// verifica se a despesa pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos	:= IIf( !Empty( AJV->AJV_COMPUN ), AJV->AJV_COMPUN, AF9->AF9_COMPUN )
						nPos	:= aScan( aABC, { |x| x[2] == cCompos } )

						If (nPos > 0)
							aABC[nPos,5] += xMoeda( nValorAFB, AJV->AJV_MOEDA, 1 )
						Else
							aAdd( aABC, { AF9->AF9_COMPUN, cCompos, AF9->AF9_UM, 0, nValorAFB, AJV->AJV_DESCRI } )
						EndIf
							
						nCusto += xMoeda( nValorAFB, AJV->AJV_MOEDA, 1 )

						AJV->( DbSkip() )
					EndDo
				EndIf

				DbSelectArea( "AFB" )
				AFB->( DbSetOrder( 1 ) )
				If AFB->( DbSeek( xFilial( "AFB" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
					Do While !AFB->( Eof() ) .And. ( xFilial("AFB") + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AFB->( AFB_FILIAL + AFB_PROJET + AFB_REVISA + AFB_TAREFA ) )
						// calcula o valor da despesa da sub-composicao
						nValorAFB:= PmsTrunca( cTrunca, PmsAFBValor( AF9->AF9_QUANT, AFB->AFB_VALOR ), nDecCst, AF9->AF9_QUANT )

						// verifica se a despesa pertence a alguma sub-composicao
						// caso nao pertenca adiciona o valor da despesa em Outros
						cCompos	:= IIf( !Empty( AFB->AFB_COMPOS ), AFB->AFB_COMPOS, AF9->AF9_COMPOS )
						nPos	:= aScan( aABC, { |x| x[2] == cCompos } )

						If (nPos > 0)
							aABC[nPos,5] += xMoeda( nValorAFB, AFB->AFB_MOEDA, 1 )
						Else
							aAdd( aABC, { AF9->AF9_COMPOS, cCompos, AF9->AF9_UM, 0, nValorAFB, "" } )
						EndIf

						nCusto += xMoeda( nValorAFB, AFB->AFB_MOEDA, 1 )

						DbSelectArea( "AFB" )
						AFB->( DbSkip() )
					EndDo
				EndIf
				
			EndIf

			AF9->( DbSkip() )
		EndDo
    EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PmrIniSubCU ³ Autor ³ Marcelo Akama       ³ Data ³06/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO DE COMPOSICAO AUX  				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PmrIniSubCU( cProjet, cRevisa, cTarefa, cCompun, nQtd, nProdEqp, aABC, nCusto, nOrder )     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmrIniSubCU( cProjet, cRevisa, cTarefa, cCompun, nQtd, nProdEqp, aABC, nCusto, nOrder )
	Local aArea		:= GetArea()
	Local aAreaAJT	:= AJT->(GetArea())
	Local aAreaAJX	:= AJX->(GetArea())
	Local nPos		:= 0
	Local nQuantAFA	:= 0
	Local nQuant	:= 0
	Local nValor	:= 0
	Local nValorAFB	:= 0
	Local cCompos	:= ""
	Local nDecCst	:= TamSX3( "AF9_CUSTO" )[2]
	Local cTrunca	:= "1"
	Local cTipo		:= ""
	Local nFerram	:= 0
	Local nProduc	:= 0

	DbSelectArea( "AJT" )
	AJT->( DbSetOrder( 2 ) ) //AJT_FILIAL+AJT_PROJET+AJT_REVISA+AJT_COMPUN
	If AJT->( DbSeek( xFilial( "AJT" ) + cProjet + cRevisa + cCompun ) )
		Do While !AJT->( Eof() ) .And. AJT->( AJT_FILIAL+AJT_PROJET+AJT_REVISA+AJT_COMPUN == xFilial( "AJT" ) + cProjet + cRevisa + cCompun )
		
			nFerram := 0
		
			If nOrder <= 2
				// Verifica os insumos e recursos da composicao aux
				DbSelecTArea( "AJU" ) //AJU_FILIAL+AJU_PROJET+AJU_REVISA+AJU_COMPUN+AJU_ITEM
				AJU->( DbSetOrder( 2 ) )
				AJU->( DbSeek( xFilial( "AJU" ) + cProjet + cRevisa + cCompun ) )
				Do While !AJU->( Eof() ) .And. AJU->( AJU_FILIAL + AJU_PROJET + AJU_REVISA + AJU_COMPUN ) == xFilial( "AJU" ) + cProjet + cRevisa + cCompun
					DbSelectArea( "AJY" )
					AJY->( DbSetOrder( 1 ) )
					If AJY->( DbSeek( xFilial( "AJY" ) + cProjet + cRevisa + AJU->AJU_INSUMO ) )
						// Obtem a quantidade
						nQuantAFA := AJU->AJU_QUANT
						If AJU->AJU_GRORGA == "F" //Transporte
							// DMT
							If AJU->AJU_DMT > 0
								nQuantAFA *= AJU->AJU_DMT
							Else
								nQuantAFA := 0
							EndIf
						EndIf

						nProduc := nProdEqp
						If AJT->AJT_TIPO<>'1' .And. AJU->AJU_GRORGA $ PmsTPPrdE( AJT->AJT_TPPRDE )
							nProduc := AJT->AJT_PRODUC / nProduc
						EndIf
						
						nValor := PmsTrunca(cTrunca,nQuantAFA * AJY->AJY_CUSTD,nDecCst)
						nValor := pmsTrunca( "2", nValor/nProduc, nDecCst )
						nValor := pmsTrunca( "2", nValor * nQtd, nDecCst )
						nQuant := pmsTrunca( "2", nQuantAFA/nProduc, nDecCst )
						nQuant := pmsTrunca( "2", nQuant * nQtd, nDecCst )

						If nOrder == 1 //Por Orcamento
							nPos     := aScan( aABC, {|x| x[1] == "INS" .And. x[2] == AJY->AJY_INSUMO } )
						ElseIf nOrder == 2 //Por Tarefa
							nPos     := aScan( aABC, {|x| x[1] == "INS" .And. x[2] == AJY->AJY_INSUMO .And. x[3] == cTarefa } )
						EndIf

						// atualiza ou inclui no array aABC o insumo
						If (nPos > 0)
							aABC[nPos,4] += nQuant
							aABC[nPos,5] += nValor
						Else
							aAdd(aABC,{"INS", AJY->AJY_INSUMO, cTarefa, nQuant, nValor, AJY->( RecNo() ) })
						EndIf
						
						nCusto += nValor

						If AJU->AJU_GRORGA == "B"

							nValor := PmsTrunca(cTrunca,nQuantAFA * AJY->AJY_CUSTD,nDecCst)
							If AJT->AJT_FERRAM > 0
								nFerram := AJT->AJT_FERRAM / 100
							Else
								nFerram := 0
							EndIf
							nValor  := nValor * nFerram
							nFerram := nQuantAFA * nFerram
							nValor  := Round(nValor, nDecCst)
							nFerram := Round(nFerram, nDecCst)
							nValor  := pmsTrunca( "2", nValor / nProduc, nDecCst )
							nValor  := pmsTrunca( "2", nValor * nQtd, nDecCst )
							nFerram := pmsTrunca( "2", nFerram / nProduc, nDecCst )
							nFerram := pmsTrunca( "2", nFerram * nQtd, nDecCst )
							
							If nOrder == 1 //Por Orcamento
								nPos     := aScan( aABC, {|x| x[1] == "FER" } )
							ElseIf nOrder == 2 //Por Tarefa
								nPos     := aScan( aABC, {|x| x[1] == "FER" .And. x[3] == cTarefa } )
							EndIf

							// atualiza ou inclui no array aABC o insumo
							If (nPos > 0)
								aABC[nPos,4] += nFerram
								aABC[nPos,5] += nValor
							Else
								aAdd(aABC,{"FER","   ",cTarefa,nFerram,nValor, AJY->( RecNo() ) })
							EndIf
							nCusto += nValor
							
						EndIf
	
					EndIf
	
					AJU->( DbSkip() )
				EndDo
	
				// Verifica as despesas da composicao aux
				DbSelectArea( "AJV" )
				AJV->( DbSetOrder( 2 ) )
				If AJV->( DbSeek( xFilial( "AJV" ) + cProjet + cRevisa + cCompun ) )
					Do While AJV->( !Eof() ) .And. ( xFilial( "AJV" ) + cProjet + cRevisa + cCompun == AJV->( AJV_FILIAL + AJV_PROJET + AJV_REVISA + AJV_COMPUN ) )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica o valor da despesa.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ExistTemplate("CCTAFBVLR") .And. (GetMV("MV_PMSCCT") == "2")
							nValorAFB := ExecTemplate("CCTAFBVLR",.F.,.F.,{nQtd,AJV->AJV_VALOR,.F.})
						Else
							nValorAFB := IIf( GetMV("MV_PMSCUST") == "1", AJV->AJV_VALOR, nQtd * AJV->AJV_VALOR )
						EndIf
	
						If nOrder == 1 //Por Orcamento
							nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AJV->AJV_TIPOD})
						ElseIf nOrder == 2 //Por Tarefa
							nPos     := aScan(aABC,{|x| x[1] == "DSP" .And. x[2] == AJV->AJV_TIPOD .And. x[3] == cTarefa})
						EndIf
			
						nValorAFB:= PmsTrunca( cTrunca, nValorAFB, nDecCst )
						If (nPos > 0)
							aABC[nPos,5]+= xMoeda(nValorAFB,AJV->AJV_MOEDA,1)
						Else
							aAdd(aABC,{"DSP",AJV->AJV_TIPOD,cTarefa,0,xMoeda(nValorAFB,AJV->AJV_MOEDA,1)})
						EndIf
							
						nCusto += xMoeda(nValorAFB,AJV->AJV_MOEDA,1)
	
						AJV->( DbSkip() )
					EndDo
				EndIf

				// Verifica as subcomposicoes da composicao aux
				DbSelectArea( "AJX" )
				AJX->( DbSetOrder( 2 ) )
				AJX->( DbSeek( xFilial( "AJX" ) + cProjet + cRevisa + cCompun ) )
				Do While !AJX->( Eof() ) .And. cProjet + cRevisa + cCompun == AJX->( AJX_PROJET + AJX_REVISA + AJX_COMPUN )

					nProduc := nProdEqp
					If AJT->AJT_TIPO<>'1' .And. "E" $ PmsTPPrdE( AJT->AJT_TPPRDE )
						nProduc := nProduc / AJT->AJT_PRODUC
					EndIf
					
					PmrIniSubCU( cProjet, cRevisa, cTarefa, AJX->AJX_SUBCOM, AJX->AJX_QUANT * nQtd, nProduc, @aABC, @nCusto, nOrder )

					AJX->( DbSkip() )
				EndDo

			EndIf

			AJT->( DbSkip() )
		EndDo
	EndIf

RestArea(aAreaAJT)
RestArea(aAreaAJX)
RestArea(aArea)

Return
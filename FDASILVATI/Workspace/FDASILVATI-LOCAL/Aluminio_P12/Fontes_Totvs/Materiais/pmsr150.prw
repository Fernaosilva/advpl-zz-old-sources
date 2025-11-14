#include "protheus.ch"
#include "pmsr150.ch"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR150  ³ Autor ³ Edson Maricate        ³ Rev. ³ 02.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos quantitativos previstos do projeto.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PmsR150()
Local cPerg := "PMR150"

If PMSBLKINT()
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PARAMETROS                                                             ³
//³ MV_PAR01 : Projeto   de ?                                              ³
//³ MV_PAR02 : Ate?                                                        ³
//³ MV_PAR03 : Data projeto de                                    		   ³
//³ MV_PAR04 : Data projeto ate                                   		   ³
//³ MV_PAR05 : Versao ?		Branco = Atual                                 ³
//³ MV_PAR06 : Periodo de                                    		       ³
//³ MV_PAR07 : Periodo ate                                   		       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

If FindFunction("TRepInUse") .And. TRepInUse()
	PmsR150R4()
Else
    Return PmsR150R3()// Executa versão anterior do fonte
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Pmsr150R4 ³ Autor ³ Paulo Carnelossi        ³ Data ³ 19/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos quantitativos previstos do projeto.             ³±±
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

Function PmsR150R4()
Local aArea		:= GetArea()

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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local aOrdem := {}
Local oReport
Local oProjeto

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
oReport := TReport():New("PMSR150",STR0002,"PMR150", ;
			{|oReport| ReportPrint(oReport)},;
			STR0001)
//STR0002 //"Quantitativos previstos"
//STR0001 //"Este relatório irá imprimir os quantitativos previstos para a execução do projeto de acordo com parametros solicitados. "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alimentar Array aOrdem com as Ordens Disponiveis no relatorio           ³
//³observe que estas ordens nao sao do banco de dados e sim do Array       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aOrdem, STR0003) //"PROJETO+PRODUTO+DESPESA"
aAdd(aOrdem, STR0004) //"TAREFA+PRODUTO+DESPESA"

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
oProjeto := TRSection():New(oReport,STR0009,{"AF8", "SA1"}, aOrdem/*{}*/, .F., .F.) //"Projeto"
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
TRCell():New(oProjeto,	"AF8_PROJET"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_PROJET })
TRCell():New(oProjeto,	"AF8_DESCRI"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| AF8->AF8_DESCRI })
TRCell():New(oProjeto,	"AF8_REVISA"	,"AF8",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| mv_par05 })

TRPosition():New(oProjeto, "SA1", 1, {|| xFilial("SA1") + AF8->AF8_CLIENT})

oProjeto:SetLineStyle()

//-----------------------------------------------------------------------------//

oABCOrdem1 := TRSection():New(oReport, STR0018 + STR0023, {"AF8","SB1","AE8"}, {}, .F., .F.) //"Ordem"
TRCell():New(oABCOrdem1	,"TIPO"      ,"SB1",STR0019/*Titulo*/,/*Picture*/,3/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Tipo"
TRCell():New(oABCOrdem1	,"B1_COD"    ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem1	,"B1_DESC"   ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem1	,"B1_UM"     ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem1	,"AFA_QUANT" ,"AFA",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem1	,"AFA_CUSTD" ,"AFA",STR0020/*Titulo*/,"@E 999,999,999,999.99"/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor"
TRCell():New(oABCOrdem1	,"AFA_CUSTD1","AFA","% "+STR0021/*Titulo*/,"@E 999.99%"/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Proj."
TRCell():New(oABCOrdem1	,"AFA_CUSTD2","AFA","% "+STR0022/*Titulo*/,"@E 999.99%"/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Acum."


//-----------------------------------------------------------------------------//
oABCOrdem2 := TRSection():New(oReport, STR0018 + STR0024,{"AF9", "AF8", "SB1","AE8"}, {}, .F., .F.)  //"Ordem"
TRCell():New(oABCOrdem2	,"AF9_TAREFA" ,"AF9",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"AF9_DESCRI" ,"AF9",/*Titulo*/,/*Picture*/,25/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"TIPO"       ,"SB1",STR0019/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Tipo"
TRCell():New(oABCOrdem2	,"B1_COD"     ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"B1_DESC"    ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"B1_UM"      ,"SB1",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"AFA_QUANT"  ,"AF3",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oABCOrdem2	,"AFA_CUSTD"  ,"AF3",STR0020/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Valor"
TRCell():New(oABCOrdem2	,"AFA_CUSTD1" ,"AF3","% "+STR0021/*Titulo*/,"@E 999.99%"/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Proj."
TRCell():New(oABCOrdem2	,"AFA_CUSTD2" ,"AF3","% "+STR0022/*Titulo*/,"@E 999.99%"/*Picture*/,8/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Acum."

Return(oReport)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint ºAutor  ³Paulo Carnelossi   º Data ³ 15/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Release 4                                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oReport)
Local oProjeto   := oReport:Section(1)
Local oABCOrdPrint := oReport:Section(oProjeto:GetOrder()+1)
Local oBreak, oTotal
Local oBreak1, oTotal1, oBreak2, oBreak3, oTotal2,  oTotal3, oTotal4, oTotal5
Local lBreak   	:= .F.

Local aArea 	:= GetArea()
Local aAreaAFA  := GetArea("AFA")
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local aArrayABC	:= {}
Local nX       	:= 0
Local nPercAcm	:= 0
Local mvpar05Ant
Local cTrunca
Local lRevAtu
Local aAuxHand
Local nCustoPrj := 0
Local nCustoTrf := 0
Local nCustoPer := 0
Local nCustTrR4 := 0
Local nCustPeR4 := 0
Local cAnt := ""
Local nTotPeriodo := 0
Local cFiltAF8	:=	""
Local cFiltAF9	:=	""
Local	cFiltSB1	:=	""
Local cFiltAE8	:=	""

Local nPerc		:= 0
Local lUsaAJT	:= .F.
Local nValor	:= 0
Local nQuant	:= 0
Local nFerram	:= 0
Local nProduc	:= 0

oReport:SetMeter(50)
oReport:OnPageBreak({||oProjeto:PrintLine(),oReport:ThinLine()})
oABCOrdPrint:SetHeaderPage(.T.)

If oProjeto:GetOrder() == 1

	oABCOrdPrint:Cell("TIPO")		:SetBlock({|| aArrayABC[nx,1] })
	oABCOrdPrint:Cell("B1_COD")		:SetBlock({||	If(aArrayABC[nx,1]=="PRD", SB1->B1_COD,;
													If(aArrayABC[nx,1]=="REC", AE8->AE8_RECURS,;
													If(aArrayABC[nx,1]=="INS", AJY->AJY_INSUMO, "" );
													) ) } )
	oABCOrdPrint:Cell("B1_DESC")	:SetBlock({||	If(aArrayABC[nX,1]=="PRD", SB1->B1_DESC,;
													If(aArrayABC[nX,1]=="REC", AE8->AE8_DESCRI,;
													If(aArrayABC[nX,1]=="INS", AJY->AJY_DESC, aArrayABC[nX,2] );
													) ) } )
	oABCOrdPrint:Cell("B1_UM")		:SetBlock({||	If(aArrayABC[nX,1]=="PRD", SB1->B1_UM,;
								   					If(aArrayABC[nX,1]=="REC", "HR",;
								   					If(aArrayABC[nX,1]=="INS", AJY->AJY_UM,"" );
								   					) ) } )
	oABCOrdPrint:Cell("AFA_QUANT")	:SetBlock({|| aArrayABC[nX,3] })
	oABCOrdPrint:Cell("AFA_CUSTD")	:SetBlock({|| aArrayABC[nX,4] })
	oABCOrdPrint:Cell("AFA_CUSTD1")	:SetBlock({|| aArrayABC[nX,4]/nCustoPrj*100 })
	oABCOrdPrint:Cell("AFA_CUSTD2")	:SetBlock({|| nPercAcm })

	oABCOrdPrint:SetTotalText() 
	oABCOrdPrint:SetTotalInLine(.F.)

	oTotal1:= TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD"),"NCUSTOPER" ,"SUM",,STR0016/*cTitle*/,/*cPicture*/,{||aArrayABC[nx,4]}/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal1:ShowHeader()

	oTotal := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD"),"NCUSTOPRJ","ONPRINT",,STR0017/*cTitle*/,/*cPicture*/,{|| nCustoPrj }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal:ShowHeader()

Else

	oABCOrdPrint:Cell("AF9_TAREFA") :SetBlock({|| AF9->AF9_TAREFA })
	oABCOrdPrint:Cell("AF9_DESCRI") :SetBlock({|| AF9->AF9_DESCRI })
	oABCOrdPrint:Cell("TIPO")       :SetBlock({|| aArrayABC[nx,1] })

	oABCOrdPrint:Cell("B1_COD")		:SetBlock({||	If(Left(aArrayABC[nx,1],3)=="PRD", SB1->B1_COD,;
													If(Left(aArrayABC[nx,1],3)=="REC", AE8->AE8_RECURS,;
													If(Left(aArrayABC[nx,1],3)=="INS", AJY->AJY_INSUMO, "" );
													) ) } )
	oABCOrdPrint:Cell("B1_DESC")	:SetBlock({||	If(Left(aArrayABC[nx,1],3)=="PRD", SB1->B1_DESC,;
													If(Left(aArrayABC[nx,1],3)=="REC", AE8->AE8_DESCRI,;
													If(Left(aArrayABC[nx,1],3)=="INS", AJY->AJY_DESC, aArrayABC[nX,2] );
													) ) } )
	oABCOrdPrint:Cell("B1_UM")		:SetBlock({||	If(Left(aArrayABC[nx,1],3)=="PRD", SB1->B1_UM,;
								   					If(Left(aArrayABC[nx,1],3)=="REC", "HR",;
								   					If(Left(aArrayABC[nx,1],3)=="INS", AJY->AJY_UM,"" );
								   					) ) } )

	oABCOrdPrint:Cell("AFA_QUANT")  :SetBlock({|| aArrayABC[nx,3] })
	oABCOrdPrint:Cell("AFA_CUSTD")  :SetBlock({|| aArrayABC[nx,4] })
	oABCOrdPrint:Cell("AFA_CUSTD1") :SetBlock({|| aArrayABC[nx,4]/nCustoPrj*100 })
	oABCOrdPrint:Cell("AFA_CUSTD2") :SetBlock({|| nPercAcm })

	oABCOrdPrint:SetTotalText()
	oABCOrdPrint:SetTotalInLine(.F.)

	oTotal1 := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD"),"NCUSTOTRF" ,"SUM",,STR0012/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/) //"Total da Tarefa"
	oTotal1:ShowHeader()
	oTotal2 := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD1"),"NCUSTOPRJ" ,"ONPRINT",,/*cTitle*/,/*cPicture*/,{|| nCustTrR4 }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal3 := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD2"),"NPERCACM" ,"ONPRINT",,/*cTitle*/,/*cPicture*/,{|| nCustPeR4 }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

	oTotal4 := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD"),"NCUSTOPER" ,"ONPRINT",,STR0016/*cTitle*/,/*cPicture*/,{|| nTotPeriodo }/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal4:ShowHeader()

	oTotal5 := TRFunction():New(oABCOrdPrint:Cell("AFA_CUSTD"),"NCUSTOPRJ" ,"ONPRINT",,STR0017/*cTitle*/,/*cPicture*/,{|| nCustoPrj }/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	oTotal5:ShowHeader()
	cFiltAF9	:=	oABCOrdPrint:GetAdvPlExp('AF9')
	
EndIf
cFiltAF8	:=	oABCOrdPrint:GetAdvPlExp('AF8')
cFiltSB1	:=	oABCOrdPrint:GetAdvPlExp('SB1')
cFiltAE8	:=	oABCOrdPrint:GetAdvPlExp('AE8')
		
oProjeto:Init()

lRevAtu    := Empty(mv_par05)
RestArea(aAreaAFA)

dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8") + mv_par01,.T.)
Do While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
			 .And. AF8->AF8_PROJET <= mv_par02 .AND. !oReport:Cancel()

	oReport:IncMeter()

	If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
		dbSelectArea("AF8")
		dbSkip()
		Loop
	EndIf
	If !Empty(cFiltAF8) .And. !AF8->(&(cFiltAF8))
		dbSelectArea("AF8")
		dbSkip()
		Loop
	Endif
	
	nTotal	  := 0
	aArrayABC := {}
	nPercAcm  := 0
	mvpar05Ant := mv_par05

	cTrunca	:= If(AF8->(FieldPos("AF8_TRUNCA")) > 0 ,AF8->AF8_TRUNCA ,"1" )

	If lRevAtu
		mv_par05 := AF8->AF8_REVISA
	Else
		If mv_par05 > AF8->AF8_REVISA
			mv_par05 := AF8->AF8_REVISA
		EndIf
	EndIf      
	aAuxHand  := PmsIniCOTP(AF8->AF8_PROJET,mv_par05,CTOD("31/12/2040"))
	nCustoPrj := PmsRetCOTP(aAuxHand,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
	nCustoPer := 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes aux   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	Do Case 
		Case oProjeto:GetOrder() == 1
			oAbcOrdPrint:Init()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³tratamento para projetos que usam composicao aux  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsaAJT
				dbSelectArea( "AF9" )
				AF9->( DbSetOrder( 1 ) )
				If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA ) )
					While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
						oReport:IncMeter()

						If AF9->AF9_HUTEIS > 0
							nPerc		:= (PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR07)-PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR06-1))/AF9->AF9_HDURAC
						Else
							If mv_par06 <= AF9->AF9_START .And. mv_par07 >= AF9->AF9_FINISH
								nPerc	:= 1
							Else
								nPerc	:= 0
							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica os insumos  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEL" )
						AEL->( DbSetOrder( 1 ) )
						AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
							DbSelectArea( "AJY" )
							AJY->( DbSetOrder( 1 ) )
							If AJY->( DbSeek( xFilial( "AJY" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AEL->AEL_INSUMO ) )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica a quantidade da tarefa x insumo.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								//nQuantAFA	:= PmsAELQuant( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AF9->AF9_QUANT, AEL->AEL_QUANT ) * nPerc
								nQuantAFA	:= AEL->AEL_QUANT * nPerc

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
								
								nPosABC		:= aScan(aArrayABC,{|x| x[1] == "INS" .And. x[2] == AEL->AEL_INSUMO } )
								If nPosABC > 0
									aArrayABC[nPosABC][3] += nQuant
									aArrayABC[nPosABC][4] += nValor
								Else
									aAdd(aArrayABC,{"INS",AEL->AEL_INSUMO,nQuant,nValor, AJY->(RECNO()) })
								EndIf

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

									nPosABC		:= aScan(aArrayABC,{|x| x[1] == "FER" } )
									If nPosABC > 0
										aArrayABC[nPosABC][3] += nFerram
										aArrayABC[nPosABC][4] += nValor
									Else
										aAdd(aArrayABC,{"FER","   ",nQuant,nValor })
									EndIf
							
								EndIf

							EndIf
							
							AEL->( DbSkip() )
						End

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as despesas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AFB")
						dbSetOrder(1)
						dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
				
						Do While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
	
						    oReport:IncMeter()
	
							// verifica o valor da despesa
							AF9->(dbSetOrder(1))
							AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
							nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	            	
							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_DESCRI})
							If nPosABC > 0
								aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
							Else
								aAdd(aArrayABC,{"DSP",AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TIPOD})
							EndIf
							dbSelectArea("AFB")
							dbSkip()
						EndDo

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as subcomposicoes.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEN" )
						AEN->( DbSetOrder( 1 ) )
						AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

						    oReport:IncMeter()

							If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
								nProduc := AF9->AF9_PRODUC
							Else
								nProduc := 1
							EndIf
					
							PmrIniSubCU( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aArrayABC, oProjeto:GetOrder() )

							AEN->( DbSkip() )
						EndDo
			
						AF9->( DbSkip() )
						IncProc()
					End
			    EndIf
			Else
				dbSelectArea("AFA")
				dbSetOrder(1)
				dbSeek(xFilial("AFA") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFA") + AF8->AF8_PROJET + mv_par05  == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA
	
					oReport:IncMeter()
	
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
				   If !Empty(cFiltAF9) .And. !AF9->(&(cFiltAF9))
						dbSelectArea("AF9")
						dbSkip()
						Loop
				   Endif
	
	    			If !Empty(AFA->AFA_PRODUT)
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
	
						If !Empty(cFiltSB1) .And. !SB1->(&(cFiltSB1))
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf
	
						// verifica a quantidade do produto
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						nPosABC := aScan(aArrayABC,{|x| x[1]=="PRD" .And. x[2]==SB1->B1_COD})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"PRD",SB1->B1_COD,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
					Else
						AE8->(dbSetOrder(1))
						AE8->(dbSeek(xFilial()+AFA->AFA_RECURS))
						If !Empty(cFiltAE8) .And. !AE8->(&(cFiltAE8))
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf
						// verifica a quantidade do produto
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						nPosABC := aScan(aArrayABC,{|x| x[1]=="REC" .And. x[2]==AE8->AE8_RECURS})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"REC",AE8->AE8_RECURS,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
					EndIf
					dbSelectArea("AFA")
					dbSkip()
				End 
				
				dbSelectArea("AFB")
				dbSetOrder(1)
				dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
				
				While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
	
				    oReport:IncMeter()
	
					// verifica o valor da despesa
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
					nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	
					nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_DESCRI})
					If nPosABC > 0
						aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
					Else
						aAdd(aArrayABC,{"DSP",AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TIPOD})
					EndIf
					dbSelectArea("AFB")
					dbSkip()
				End
    		EndIf

			If Len(aArrayABC) > 0
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[2] < y[2]})
				For nx := 1 to Len(aArrayABC)

					Do Case
						Case aArrayABC[nx,1]=="PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100

						Case aArrayABC[nx,1] == "INS"
							AJY->( DbGoTo( aArrayABC[nx][5] ) )
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							
						Case aArrayABC[nx,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							
						Case aArrayABC[nx,1]=="DSP"
							SX5->(MsSeek(xFilial("SX5") + 'FD' +aArrayABC[nx,5]))
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							oAbcOrdPrint:Cell("AFA_QUANT"):Hide()
							oAbcOrdPrint:Cell("B1_UM"):Hide()

						Case aArrayABC[nx,1] == "FER"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							oAbcOrdPrint:Cell("AFA_QUANT"):Hide()
							oAbcOrdPrint:Cell("B1_UM"):Hide()
							
					EndCase
					
					nCustoPer += aArrayABC[nx,4]
					
					oAbcOrdPrint:PrintLine()
					
					If aArrayABC[nx,1]=="DSP" .Or. aArrayABC[nx,1]=="FER"
						oAbcOrdPrint:Cell("AFA_QUANT"):Show()
						oAbcOrdPrint:Cell("B1_UM"):Show()
					EndIf	
					
				Next
				
			EndIf
			
			oReport:SkipLine(2)

		Case oProjeto:GetOrder() == 2
			nTotPeriodo := 0
			oAbcOrdPrint:Init()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³tratamento para projetos que usam composicao aux  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsaAJT
				dbSelectArea( "AF9" )
				AF9->( DbSetOrder( 1 ) )
				If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA ) )
					While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
						oReport:IncMeter()

						If AF9->AF9_HUTEIS > 0
							nPerc		:= (PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR07)-PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR06-1))/AF9->AF9_HDURAC
						Else
							If mv_par06 <= AF9->AF9_START .And. mv_par07 >= AF9->AF9_FINISH
								nPerc	:= 1
							Else
								nPerc	:= 0
							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica os insumos  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEL" )
						AEL->( DbSetOrder( 1 ) )
						AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
							DbSelectArea( "AJY" )
							AJY->( DbSetOrder( 1 ) )
							If AJY->( DbSeek( xFilial( "AJY" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AEL->AEL_INSUMO ) )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica a quantidade da tarefa x insumo.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								//nQuantAFA	:= PmsAELQuant( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AF9->AF9_QUANT, AEL->AEL_QUANT ) * nPerc
								nQuantAFA	:= AEL->AEL_QUANT * nPerc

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

								nPosABC		:= aScan(aArrayABC,{|x| x[1] == "INS" .And. x[2] == AEL->AEL_INSUMO } )
								If nPosABC > 0
									aArrayABC[nPosABC][3] += nQuant
									aArrayABC[nPosABC][4] += xMoeda(nValor,Val( AJY->AJY_MCUSTD ),1)
								Else
									aAdd(aArrayABC,{"INS"+AEL->AEL_TAREFA, AEL->AEL_INSUMO, nQuant, xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1), AEL->AEL_TAREFA, AJY->(RECNO()) })
								EndIf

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

									nPosABC		:= aScan(aArrayABC,{|x| x[1] == "FER" } )
									If nPosABC > 0
										aArrayABC[nPosABC][3] += nFerram
										aArrayABC[nPosABC][4] += xMoeda(nValor,Val( AJY->AJY_MCUSTD ),1)
									Else
										aAdd(aArrayABC,{"FER"+AEL->AEL_TAREFA,"   ",nQuant,xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1), AEL->AEL_TAREFA })
									EndIf
							
								EndIf

							EndIf
							
							AEL->( DbSkip() )
						End

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as despesas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AFB")
						dbSetOrder(1)
						dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
						Do While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
		
							oReport:IncMeter()
	
							// verifica o valor da despesa
							AF9->(dbSetOrder(1))
							AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
							nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	
							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_DESCRI})
							If nPosABC > 0
								aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
							Else
								aAdd(aArrayABC,{"DSP"+AFB->AFB_TAREFA,AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TAREFA})
							EndIf
							dbSelectArea("AFB")
							dbSkip()
						EndDo

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as subcomposicoes.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEN" )
						AEN->( DbSetOrder( 1 ) )
						AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

						    oReport:IncMeter()

							If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
								nProduc := AF9->AF9_PRODUC
							Else
								nProduc := 1
							EndIf
					
							PmrIniSubCU( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aArrayABC, oProjeto:GetOrder() )

							AEN->( DbSkip() )
						EndDo

						AF9->( DbSkip() )
						IncProc()
					End
			    EndIf
			Else
				dbSelectArea("AFA")
				dbSetOrder(1)
				dbSeek(xFilial("AFA") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFA") + AF8->AF8_PROJET + mv_par05  == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA
	
					oReport:IncMeter()
	
	    			If !Empty(AFA->AFA_PRODUT)
	
						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
						nPosABC := aScan(aArrayABC,{|x| x[1]=="PRD"+AFA->AFA_TAREFA .And. x[2]==SB1->B1_COD})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"PRD"+AFA->AFA_TAREFA,SB1->B1_COD,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),AFA->AFA_TAREFA})
						EndIf
					Else
	
						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						AE8->(dbSetOrder(1))
						AE8->(dbSeek(xFilial()+AFA->AFA_RECURS))
						nPosABC := aScan(aArrayABC,{|x| x[1]=="REC"+AFA->AFA_TAREFA .And. x[2]==AE8->AE8_RECURS})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"REC"+AFA->AFA_TAREFA,AE8->AE8_RECURS,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),AFA->AFA_TAREFA})
						EndIf
					EndIf
					dbSelectArea("AFA")
					dbSkip()
				End

				dbSelectArea("AFB")
				dbSetOrder(1)
				dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
	
					oReport:IncMeter()
	
					// verifica o valor da despesa
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
					nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	
					nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_DESCRI})
					If nPosABC > 0
						aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
					Else
						aAdd(aArrayABC,{"DSP"+AFB->AFB_TAREFA,AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TAREFA})
					EndIf
					dbSelectArea("AFB")
					dbSkip()
				End

			EndIf

			If Len(aArrayABC) > 0
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[5]+x[2] < y[5]+y[2]})
				cTrfAtu	:= aArrayABC[1,5]
				nCustoTrf := 0

				For nx := 1 to Len(aArrayABC)
					oAbcOrdPrint:Cell("AF9_TAREFA"):Hide()
					AF9->(dbSetOrder(1))
					AF9->(dbSeek(xFilial()+AF8->AF8_PROJET+mv_par05+aArrayABC[nx,5]))
					If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
						oAbcOrdPrint:Cell("AF9_TAREFA"):Show()
						oAbcOrdPrint:Cell("AF9_DESCRI"):Show()
						nCustoTrf := 0
					Else	
						oAbcOrdPrint:Cell("AF9_TAREFA"):Hide()
						oAbcOrdPrint:Cell("AF9_DESCRI"):Hide()
					EndIf

					Do Case
						Case Substr(aArrayABC[nx,1],1,3)=="PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							nCustoTrf += aArrayABC[nx,4]
							oAbcOrdPrint:Cell("AFA_QUANT"):Show()
							oAbcOrdPrint:Cell("B1_UM"):Show()
						Case Substr(aArrayABC[nx,1],1,3) == "INS"
							AJY->( DbGoTo( aArrayABC[nx][6] ) )
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							nCustoTrf += aArrayABC[nx,4]
							oAbcOrdPrint:Cell("AFA_QUANT"):Show()
							oAbcOrdPrint:Cell("B1_UM"):Show()
						Case Substr(aArrayABC[nx,1],1,3)=="REC"
							AE8->(dbSetOrder(1))
							AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							nCustoTrf += aArrayABC[nx,4]
							oAbcOrdPrint:Cell("AFA_QUANT"):Show()
							oAbcOrdPrint:Cell("B1_UM"):Show()
						Case Substr(aArrayABC[nx,1],1,3)=="DSP"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							nCustoTrf += aArrayABC[nx,4]
							oAbcOrdPrint:Cell("AFA_QUANT"):Hide()
							oAbcOrdPrint:Cell("B1_UM"):Hide()
						Case Substr(aArrayABC[nx,1],1,3)=="FER"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							nCustoTrf += aArrayABC[nx,4]
							oAbcOrdPrint:Cell("AFA_QUANT"):Hide()
							oAbcOrdPrint:Cell("B1_UM"):Hide()
					EndCase

					If cAnt != aArrayABC[nx,5]
						oAbcOrdPrint:Init()
						cAnt := aArrayABC[nx,5]
					EndIf

					nCustoPer += aArrayABC[nx,4]
					oAbcOrdPrint:PrintLine()

					nTotPeriodo += aArrayABC[nx,4]
					nCustTrR4 := nCustoTrf/nCustoPrj*100
					nCustPeR4 := nPercAcm

					If (nx < Len(aArrayABC)) .And. (cAnt != aArrayABC[nx+1,5])
						oAbcOrdPrint:Finish()
					EndIf
					
					If aArrayABC[nx,1]=="DSP" .Or. aArrayABC[nx,1]=="FER"
						oAbcOrdPrint:Cell("AFA_QUANT"):Show()
						oAbcOrdPrint:Cell("B1_UM"):Show()
					EndIf	

					If nx==Len(aArrayABC) .Or. aArrayABC[nx+1,5]!= cTrfAtu
						nCustoTrf := 0
						If nx!=Len(aArrayABC) 
							cTrfAtu := aArrayABC[nx+1,5]
						EndIf
					EndIf
					
				Next

			EndIf
	EndCase
	
	oAbcOrdPrint:Finish()

	If oProjeto:GetOrder() == 2
		oTotal1:SetEndSection(.F.)
		oTotal2:SetEndSection(.F.)
		oTotal3:SetEndSection(.F.)
		oTotal4:SetEndSection(.T.)	
		oTotal5:SetEndSection(.T.)	
		oABCOrdPrint:SetTotalText("")
		oReport:SkipLine(2)
		oAbcOrdPrint:Init()
		oAbcOrdPrint:Finish()
		oABCOrdPrint:SetTotalText()
		oTotal1:SetEndSection(.T.)
		oTotal2:SetEndSection(.T.)
		oTotal3:SetEndSection(.T.)
		oTotal4:SetEndSection(.F.)	
		oTotal5:SetEndSection(.F.)	
	EndIf

	mv_par05 :=  mvpar05Ant
	dbSelectArea("AF8")
	dbSkip()
	
	oReport:EndPage()
	
End

// verifica o cancelamento pelo usuario..
If oReport:Cancel()	
	oReport:SkipLine()
	oReport:PrintText(STR0025) //"*** CANCELADO PELO OPERADOR ***"
EndIf

oProjeto:Finish()

RestArea(aArea)
Return

//---------------------------------RELEASE 3--------------------------------------//
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PMSR150R3³ Autor ³ Edson Maricate        ³ Rev. ³ 02.07.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao dos quantitativos previstos do projeto.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMSR150R3()
Local cDesc1   := STR0001 //"Este relatorio ira imprimir os quantitativos previstos para a execucao do projeto de acordo com parametros solicitados. O folder 'filtro' permite a criacao de um filtro especifico do usuario para produtos a serem considerados no processamento do relatorio."
Local cDesc2   := ""
Local cDesc3   := ""
Local cString  := "SB1"
Local lDic     := .F.
Local lComp    := .T.
Local lFiltro  := .T.
Local wnrel    := "PMSR150"

Private NomeProg:= "PMSR150"
Private Titulo  := STR0002 //"Quantitativos previstos"
Private Tamanho := "M"   // P/M/G
Private Limite  := 132   // 80/132/220
Private nLi     := 100 // Contador de Linhas
Private aOrdem  := {STR0003,STR0004} //"PROJETO+PRODUTO+DESPESA"###"TAREFA+PRODUTO+DESPESA"
Private cPerg   := "PMR150"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1, STR0006, 1, 2, 1, "",1 }   //"Zebrado"###"Administracao"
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
//³ MV_PAR05 : Versao ?		Branco = Atual                                 ³
//³ MV_PAR06 : Periodo de                                    		       ³
//³ MV_PAR07 : Periodo ate                                   		       ³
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

RptStatus( {|lEnd| PMR150Imp(@lEnd,wnRel,cString,nomeprog,Titulo)},Titulo)

Set Device To Screen

If ( aReturn[5] = 1 )
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
Endif


MS_FLUSH()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PMR150IMP³ Autor ³ Edson Maricate                ³ Data ³19.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a impressao do detalhe do relatorio                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PMR150Imp(lEnd,wnRel,cString,nomeprog,Titulo)

Local aArea		:= GetArea()
Local aArrayABC	:= {}
Local nCustoTrf := 0
Local nCustoPrj := 0
Local nCustoPer := 0
Local nPercAcm	:= 0
Local nQuantAFA := 0
Local nValorAFB := 0
Local nPerc		:= 0
Local nDecCst	:= TamSX3("AF9_CUSTO")[2]
Local cPictQuant := ""
Local aAreaAFA  := GetArea("AFA")
Local lRevAtu   := .F.
Local mvpar05ant
Local nX 		:= 0
Local cTrunca	:= "1"
Local lUsaAJT	:= .F.
Local nValor	:= 0
Local nQuant	:= 0
Local nFerram	:= 0
Local nProduc	:= 0
Private Cabec1
Private Cabec2

Do Case
	Case aReturn[8] == 1
		//Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum.
		//XXX  123456789012345   1234567890123456789012345678901234567890  12     9,999,999.9999    999,999,999,999.99    999.99%    999.99%
		//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//0         1         2         3         4         5         6         7         8         9         0         1         2
  		//0                                                                                                   1
		Cabec1	:= STR0007 //"Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum."
		Cabec2	:= ""
	Case aReturn[8] == 2
		//Tarefa       Descricao            Tp.     Codigo           Descricao       UM        Quantidade            Valor  %Proj.  %Acum.
		//123456789012 12345678901234567890 XXX 123456789012345 12345678901234567890 12    9,999,999.9999 999,999,999,999.99 999.99% 999.99%
		//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		//0         1         2         3         4         5         6         7         8         9         0         1         2
  		//0                                                                                                   1
		Cabec1	:= STR0008 		//"Tarefa       Descricao            Tp.     Codigo           Descricao       UM        Quantidade            Valor  %Proj.  %Acum."
		Cabec2	:= ""
EndCase

//PmsNewProc()

// formato da picture na coluna quantidade
cPictQuant := PesqPict("AFA", "AFA_QUANT")
lRevAtu    := Empty(mv_par05)
RestArea(aAreaAFA)

SetRegua(AF8->(RecCount()))
dbSelectArea("AF8")
dbSetOrder(1)
dbSeek(xFilial("AF8") + mv_par01,.T.)
While !Eof() .And. xFilial("AF8") == AF8->AF8_FILIAL ;
			 .And. AF8->AF8_PROJET <= mv_par02
//	PmsIncProc()
	IncRegua()
	If AF8->AF8_DATA > mv_par04 .Or. AF8->AF8_DATA < mv_par03
		dbSelectArea("AF8")
		dbSkip()
		Loop
	EndIf
	nLi := 0
	nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
	nLi++

	// verifica o cancelamento pelo usuario..
	If lAbortPrint
		@nLi,01 PSAY STR0025 //"*** Cancelado pelo operador ***"
		Exit
	Endif

	nTotal	  := 0
	aArrayABC := {}
	nPercAcm  := 0
	mvpar05Ant := mv_par05

	If FieldPos("AF8_TRUNCA") > 0
		cTrunca:=AF8->AF8_TRUNCA
	Else
		cTrunca:="1"
	EndIf

	If lRevAtu
		mv_par05 := AF8->AF8_REVISA
	Else
		If mv_par05 > AF8->AF8_REVISA
			mv_par05 := AF8->AF8_REVISA
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³verifica se o projeto usa composicoes aux   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lUsaAJT := AF8ComAJT( AF8->AF8_PROJET )

	aAuxHand	:= PmsIniCOTP(AF8->AF8_PROJET,mv_par05,CTOD("31/12/2040"))
	nCustoPrj	:= PmsRetCOTP(aAuxHand,2,Padr(AF8->AF8_PROJET,Len(AFC->AFC_EDT)))[1]
	nCustoPer	:= 0
	@ nLi,000 PSAY STR0009 + " :" + AF8->AF8_PROJET + " - " + AF8->AF8_DESCRI  //"Projeto :"
	nLi++
	@ nLi,000 PSAY STR0010+ mv_par05 //"Versao  :"
	nLi++
	nLi++
	Do Case
		Case aReturn[8] == 1
			Cabec1	:= STR0007 //"Tp.      Codigo                  Descricao                       UM         Quantidade                 Valor     %Proj.     %Acum."
			Cabec2	:= ""

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³tratamento para projetos que usam composicao aux  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsaAJT
				dbSelectArea( "AF9" )
				AF9->( DbSetOrder( 1 ) )
				If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA ) )
					While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
						If AF9->AF9_HUTEIS > 0
							nPerc		:= (PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR07)-PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR06-1))/AF9->AF9_HDURAC
						Else
							If mv_par06 <= AF9->AF9_START .And. mv_par07 >= AF9->AF9_FINISH
								nPerc	:= 1
							Else
								nPerc	:= 0
							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica os insumos  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEL" )
						AEL->( DbSetOrder( 1 ) )
						AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						Do While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
							DbSelectArea( "AJY" )
							AJY->( DbSetOrder( 1 ) )
							If AJY->( DbSeek( xFilial( "AJY" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AEL->AEL_INSUMO ) )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica a quantidade da tarefa x insumo.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								//nQuantAFA	:= PmsAELQuant( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AF9->AF9_QUANT, AEL->AEL_QUANT ) * nPerc
								nQuantAFA	:= AEL->AEL_QUANT * nPerc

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

								nPosABC		:= aScan(aArrayABC,{|x| x[1] == "INS" .And. x[2] == AEL->AEL_INSUMO } )
								If nPosABC > 0
									aArrayABC[nPosABC][3] += nQuant
									aArrayABC[nPosABC][4] += nValor
								Else
									aAdd(aArrayABC,{"INS",AEL->AEL_INSUMO,nQuant,nValor})
								EndIf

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

									nPosABC		:= aScan(aArrayABC,{|x| x[1] == "FER" } )
									If nPosABC > 0
										aArrayABC[nPosABC][3] += nFerram
										aArrayABC[nPosABC][4] += nValor
									Else
										aAdd(aArrayABC,{"FER","   ",nQuant,nValor })
									EndIf
							
								EndIf

							EndIf
							
							AEL->( DbSkip() )
						EndDo
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as despesas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AFB")
						dbSetOrder(1)
						dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
						Do While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA
			//				PmsIncProc()

							// verifica o valor da despesa
							AF9->(dbSetOrder(1))
							AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
							nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]

							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_DESCRI})
							If nPosABC > 0
								aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
							Else
								aAdd(aArrayABC,{"DSP",AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)})
							EndIf
							dbSelectArea("AFB")
							dbSkip()
						EndDo

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as subcomposicoes.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEN" )
						AEN->( DbSetOrder( 1 ) )
						AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

							If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
								nProduc := AF9->AF9_PRODUC
							Else
								nProduc := 1
							EndIf
					
							PmrIniSubCU( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aArrayABC, aReturn[8] )

							AEN->( DbSkip() )
						EndDo

						AF9->( DbSkip() )
						IncProc()
					End
			    EndIf
			Else
				dbSelectArea("AFA")
				dbSetOrder(1)
				dbSeek(xFilial("AFA") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFA") + AF8->AF8_PROJET + mv_par05  == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA
	//				PmsIncProc()
	    			If !Empty(AFA->AFA_PRODUT)
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
						If !Empty(aReturn[7]) .And. SB1->(!&(aReturn[7]))
							dbSelectArea("AFA")
							dbSkip()
							Loop
						EndIf

						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))

						nPosABC := aScan(aArrayABC,{|x| x[1]=="PRD" .And. x[2]==SB1->B1_COD})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"PRD",SB1->B1_COD,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
					Else
						AE8->(dbSetOrder(1))
						AE8->(dbSeek(xFilial()+AFA->AFA_RECURS))

						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))

						nPosABC := aScan(aArrayABC,{|x| x[1]=="REC" .And. x[2]==AE8->AE8_RECURS})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"REC",AE8->AE8_RECURS,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)})
						EndIf
					EndIf
					dbSelectArea("AFA")
					dbSkip()
				End

				dbSelectArea("AFB")
				dbSetOrder(1)
				dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA
	//				PmsIncProc()

					// verifica o valor da despesa
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
					nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]

					nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_DESCRI})
					If nPosABC > 0
						aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
					Else
						aAdd(aArrayABC,{"DSP",AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)})
					EndIf
					dbSelectArea("AFB")
					dbSkip()
				End

			EndIf

			If Len(aArrayABC) > 0
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[2] < y[2]})
				For nx := 1 to Len(aArrayABC)
					If nLi > 58
						nLi := 0
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf
					Do Case
						Case aArrayABC[nx,1]=="PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
							@ nLi,000 PSAY "PRD"
							@ nLi,005 PSAY SB1->B1_COD
							@ nLi,023 PSAY Substr(SB1->B1_DESC,1,30)
							@ nLi,065 PSAY SB1->B1_UM
							@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
						Case aArrayABC[nx,1] == "INS"
							AJY->( DbSetOrder( 1 ) )
							AJY->( DbSeek( xFilial( "AJY" ) + aArrayABC[nx][2] ) )
							@ nLi,000 PSAY "INS"
							@ nLi,005 PSAY AJY->AJY_INSUMO
							@ nLi,023 PSAY Substr( AJY->AJY_DESC, 1, 30 )
							@ nLi,065 PSAY AJY->AJY_UM
							@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
						Case aArrayABC[nx,1]=="REC"
							AE8->(dbSetOrder(1))
							AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
							@ nLi,000 PSAY "REC"
							@ nLi,005 PSAY AE8->AE8_RECURS
							@ nLi,023 PSAY Substr(AE8->AE8_DESCRI,1,30)
							@ nLi,065 PSAY "HR"
							@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
						Case aArrayABC[nx,1]=="DSP"
							@ nLi,000 PSAY "DSP"
							@ nLi,023 PSAY aArrayABC[nx,2]
							@ nLi,072 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100				
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
						Case aArrayABC[nx,1]=="FER"
							@ nLi,000 PSAY "FER"
							@ nLi,023 PSAY aArrayABC[nx,2]
							@ nLi,090 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,112 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100				
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
					EndCase
					nCustoPer += aArrayABC[nx,4]
				Next
				If nLi > 56
					nLi := 0
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
				nLi++
				@ nLi,070 PSAY STR0016 //"Total do Periodo"
				@ nLi,090 PSAY nCustoPer  Picture "@E 999,999,999,999.99"
				nLi++
				@ nLi,070 PSAY STR0017 //"Total do Projeto"
				@ nLi,090 PSAY nCustoPrj  Picture "@E 999,999,999,999.99"
				nLi++
			EndIf
		Case aReturn[8] == 2
			Cabec1	:= STR0008 //"Tarefa       Descricao            Tp.     Codigo           Descricao         UM      Quantidade              Valor  %Proj.  %Acum."
			Cabec2	:= ""

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³tratamento para projetos que usam composicao aux  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lUsaAJT
				dbSelectArea( "AF9" )
				AF9->( DbSetOrder( 1 ) )
				If AF9->( DbSeek( xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA ) )
					While AF9->( !Eof() ) .And. xFilial( "AF9" ) + AF8->AF8_PROJET + AF8->AF8_REVISA == AF9->AF9_FILIAL + AF9->AF9_PROJET + AF9->AF9_REVISA
						If AF9->AF9_HUTEIS > 0
							nPerc		:= (PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR07)-PMSPrvAF9(AF9->AF9_PROJET,AF9->AF9_REVISA,AF9->AF9_TAREFA,MV_PAR06-1))/AF9->AF9_HDURAC
						Else
							If mv_par06 <= AF9->AF9_START .And. mv_par07 >= AF9->AF9_FINISH
								nPerc	:= 1
							Else
								nPerc	:= 0
							EndIf
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica os insumos  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEL" )
						AEL->( DbSetOrder( 1 ) )
						AEL->( DbSeek( xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						While AEL->( !Eof() ) .AND. AEL->( AEL_FILIAL + AEL_PROJET + AEL_REVISA + AEL_TAREFA ) == xFilial( "AEL" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA )
							DbSelectArea( "AJY" )
							AJY->( DbSetOrder( 1 ) )
							If AJY->( DbSeek( xFilial( "AJY" ) + AF9->AF9_PROJET + AF9->AF9_REVISA + AEL->AEL_INSUMO ) )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica a quantidade da tarefa x insumo.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								//nQuantAFA	:= PmsAELQuant( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AF9->AF9_QUANT, AEL->AEL_QUANT ) * nPerc
								nQuantAFA	:= AEL->AEL_QUANT * nPerc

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

								nPosABC		:= aScan(aArrayABC,{|x| x[1] == "INS" .And. x[2] == AEL->AEL_INSUMO } )
								If nPosABC > 0
									aArrayABC[nPosABC][3] += nQuant
									aArrayABC[nPosABC][4] += xMoeda(nValor,Val( AJY->AJY_MCUSTD ),1)
								Else
									aAdd(aArrayABC,{"INS"+AEL->AEL_TAREFA,AEL->AEL_INSUMO,	nQuant,xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1),AEL->AEL_TAREFA})
								EndIf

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

									nPosABC		:= aScan(aArrayABC,{|x| x[1] == "FER" } )
									If nPosABC > 0
										aArrayABC[nPosABC][3] += nFerram
										aArrayABC[nPosABC][4] += xMoeda(nValor,Val( AJY->AJY_MCUSTD ),1)
									Else
										aAdd(aArrayABC,{"FER"+AEL->AEL_TAREFA,"   ",nQuant,xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1), AEL->AEL_TAREFA })
									EndIf
							
								EndIf

							EndIf
							
							AEL->( DbSkip() )
						End
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as despesas.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						dbSelectArea("AFB")
						dbSetOrder(1)
						dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
						Do While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
			//				PmsIncProc()			
	
							// verifica o valor da despesa
							AF9->(dbSetOrder(1))
							AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
							nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	
							nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_DESCRI})
							If nPosABC > 0
								aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
							Else
								aAdd(aArrayABC,{"DSP"+AFB->AFB_TAREFA,AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TAREFA})
							EndIf
							dbSelectArea("AFB")
							dbSkip()
						EndDo

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica as subcomposicoes.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DbSelectArea( "AEN" )
						AEN->( DbSetOrder( 1 ) )
						AEN->( DbSeek( xFilial( "AEN" ) + AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) ) )
						Do While !AEN->( Eof() ) .And. AF9->( AF9_PROJET + AF9_REVISA + AF9_TAREFA ) == AEN->( AEN_PROJET + AEN_REVISA + AEN_TAREFA )

							If AF9->AF9_TIPO<>'1' .And. "E" $ PmsTPPrdE( AF9->AF9_TPPRDE )
								nProduc := AF9->AF9_PRODUC
							Else
								nProduc := 1
							EndIf
					
							PmrIniSubCU( AF9->AF9_PROJET, AF9->AF9_REVISA, AF9->AF9_TAREFA, AEN->AEN_SUBCOM, AF9->AF9_QUANT * AEN->AEN_QUANT, nProduc, @aArrayABC, aReturn[8] )

							AEN->( DbSkip() )
						EndDo

						AF9->( DbSkip() )
						IncProc()
					End
			    EndIf
			Else
				dbSelectArea("AFA")
				dbSetOrder(1)
				dbSeek(xFilial("AFA") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFA") + AF8->AF8_PROJET + mv_par05  == AFA->AFA_FILIAL + AFA->AFA_PROJET + AFA->AFA_REVISA 
	//				PmsIncProc()
	    			If !Empty(AFA->AFA_PRODUT)
	
						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						SB1->(dbSetOrder(1))
						SB1->(dbSeek(xFilial()+AFA->AFA_PRODUT))
						nPosABC := aScan(aArrayABC,{|x| x[1]=="PRD"+AFA->AFA_TAREFA .And. x[2]==SB1->B1_COD})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"PRD"+AFA->AFA_TAREFA,SB1->B1_COD,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),AFA->AFA_TAREFA})
						EndIf
					Else
	
						// verifica a quantidade do produto
						AF9->(dbSetOrder(1))
						AF9->(MsSeek(xFilial("AF9") + AFA->AFA_PROJET + AFA->AFA_REVISA + AFA->AFA_TAREFA))
						nQuantAFA:= PmsPrvAFA(AFA->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))
	
						AE8->(dbSetOrder(1))
						AE8->(dbSeek(xFilial()+AFA->AFA_RECURS))
						nPosABC := aScan(aArrayABC,{|x| x[1]=="REC"+AFA->AFA_TAREFA .And. x[2]==AE8->AE8_RECURS})
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuantAFA
							aArrayABC[nPosABC][4] += xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1)
						Else
							aAdd(aArrayABC,{"REC"+AFA->AFA_TAREFA,AE8->AE8_RECURS,nQuantAFA,xMoeda(PmsTrunca(cTrunca,nQuantAFA * AFA->AFA_CUSTD,nDecCst,AF9->AF9_QUANT),AFA->AFA_MOEDA,1),AFA->AFA_TAREFA})
						EndIf
					EndIf
					dbSelectArea("AFA")
					dbSkip()
				End
				
				dbSelectArea("AFB")
				dbSetOrder(1)
				dbSeek(xFilial("AFB") + AF8->AF8_PROJET + mv_par05 )
				While !Eof() .And. xFilial("AFB") + AF8->AF8_PROJET + mv_par05  == AFB->AFB_FILIAL + AFB->AFB_PROJET + AFB->AFB_REVISA 
	//				PmsIncProc()			
	
					// verifica o valor da despesa
					AF9->(dbSetOrder(1))
					AF9->(MsSeek(xFilial("AF9") + AFB->AFB_PROJET + AFB->AFB_REVISA + AFB->AFB_TAREFA))
					nValorAFB:= PmsPrvAFB(AFB->(RecNo()),mv_par06,mv_par07,AF9->(RecNo()))[1]
	
					nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP"+AFB->AFB_TAREFA .And. x[2]==AFB->AFB_DESCRI})
					If nPosABC > 0
						aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT)
					Else
						aAdd(aArrayABC,{"DSP"+AFB->AFB_TAREFA,AFB->AFB_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AFB->AFB_MOEDA,1),nDecCst,AF9->AF9_QUANT),AFB->AFB_TAREFA})
					EndIf
					dbSelectArea("AFB")
					dbSkip()
				End
				
			EndIf


			If Len(aArrayABC) > 0
				aArrayABC := aSort(aArrayABC,,,{|x,y|x[5]+x[2] < y[5]+y[2]})
				cTrfAtu	:= aArrayABC[1,5]
				For nx := 1 to Len(aArrayABC)
					If nLi > 58
						nLi := 0
						nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
						nLi++
					EndIf
					AF9->(dbSetOrder(1))
					AF9->(dbSeek(xFilial()+AF8->AF8_PROJET+mv_par05+aArrayABC[nx,5]))
					Do Case
						Case Substr(aArrayABC[nx,1],1,3)=="PRD"
							SB1->(dbSetOrder(1))
							SB1->(dbSeek(xFilial()+aArrayABC[nx,2]))
							If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu		
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
							EndIf
							@ nLi,034 PSAY "PRD"
							@ nLi,038 PSAY SB1->B1_COD
							@ nLi,054 PSAY Substr(SB1->B1_DESC,1,20)
							@ nLi,075 PSAY SB1->B1_UM
							@ nLi,081 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
							nCustoTrf += aArrayABC[nx,4]
						Case Substr(aArrayABC[nx,1],1,3) == "INS"
							AJY->( DbSetOrder( 1 ) )
							AJY->( DbSeek( xFilial( "AJY" ) + aArrayABC[nx][2] ) )
							If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu		
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
							EndIf
							@ nLi,034 PSAY "INS"
							@ nLi,038 PSAY AJY->AJY_INSUMO
							@ nLi,054 PSAY Substr( AJY->AJY_DESC, 1, 20 )
							@ nLi,075 PSAY AJY->AJY_UM
							@ nLi,081 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
							nCustoTrf += aArrayABC[nx,4]
						Case Substr(aArrayABC[nx,1],1,3)=="REC"
							AE8->(dbSetOrder(1))
							AE8->(dbSeek(xFilial()+aArrayABC[nx,2]))
							If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
							EndIf
							@ nLi,034 PSAY "REC"
							@ nLi,038 PSAY AE8->AE8_RECURS
							@ nLi,054 PSAY Substr(AE8->AE8_DESCRI,1,20)
							@ nLi,075 PSAY SB1->B1_UM
							@ nLi,081 PSAY aArrayABC[nx,3] Picture cPictQuant  // "@E 999999999999.9999"
							@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
							nCustoTrf += aArrayABC[nx,4]
						Case Substr(aArrayABC[nx,1],1,3)=="DSP"
							If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
							EndIf
							@ nLi,034 PSAY "DSP"
							@ nLi,054 PSAY Substr(aArrayABC[nx,2],1,20)
							@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
							nCustoTrf += aArrayABC[nx,4]
						Case Substr(aArrayABC[nx,1],1,3)=="FER"
							If nx == 1 .Or. aArrayABC[nx-1,5]!= cTrfAtu
								@ nLi,000 PSAY AF9->AF9_TAREFA
								
								If Len(AF9->AF9_TAREFA) > 12
									nLi++
								EndIf
								
								@ nLi,013 PSAY Substr(AF9->AF9_DESCRI,1,19)
							EndIf
							@ nLi,034 PSAY "FER"
							@ nLi,054 PSAY Substr(aArrayABC[nx,2],1,20)
							@ nLi,096 PSAY aArrayABC[nx,4] Picture "@E 999,999,999,999.99"
							@ nLi,115 PSAY aArrayABC[nx,4]/nCustoPrj*100 Picture "@E 999.99%"
							nPercAcm += aArrayABC[nx,4]/nCustoPrj*100
							@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
							nLi++
							nCustoTrf += aArrayABC[nx,4]
					EndCase
					nCustoPer += aArrayABC[nx,4]
					If nx==Len(aArrayABC) .Or. aArrayABC[nx+1,5]!= cTrfAtu
						@ nLi,076 PSAY STR0012 //"Total da Tarefa"
						@ nLi,096 PSAY nCustoTrf  Picture "@E 999,999,999,999.99"
						@ nLi,115 PSAY nCustoTrf /nCustoPrj*100 Picture "@E 999.99%"
						@ nLi,123 PSAY nPercAcm Picture "@E 999.99%"
						nCustoTrf := 0
						nLi++
						nLi++
						If nx!=Len(aArrayABC) 
							cTrfAtu := aArrayABC[nx+1,5]
						EndIf
					EndIf
				Next
				If nLi > 56
					nLi := 0
					nLi := Cabec(Titulo,Cabec1,Cabec2,nomeprog,Tamanho,CHRCOMP)
					nLi++
				EndIf
				nLi++
				@ nLi,075 PSAY STR0016 //"Total do Periodo"
				@ nLi,096 PSAY nCustoPer  Picture "@E 999,999,999,999.99"
				nLi++
				@ nLi,075 PSAY STR0017 //"Total do Projeto"
				@ nLi,096 PSAY nCustoPrj  Picture "@E 999,999,999,999.99"
				nLi++
			EndIf
	EndCase
	mv_par05 :=  mvpar05Ant
	dbSelectArea("AF8")
	dbSkip()
End
		
Roda(0,"",Tamanho)	

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ PmrIniSubCU ³ Autor ³ Marcelo Akama       ³ Data ³06/04/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Avalia os dados do PROJETO DE COMPOSICAO AUX  				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PmrIniSubCU( cProjet, cRevisa, cTarefa, cCompun, nQtd, nProdEqp, aArrayABC, nOrder )     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PmrIniSubCU( cProjet, cRevisa, cTarefa, cCompun, nQtd, nProdEqp, aArrayABC, nOrder )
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

						nPosABC		:= aScan(aArrayABC,{|x| x[1] == "INS" .And. x[2] == AJY->AJY_INSUMO } )

						// atualiza ou inclui no array aABC o insumo
						If nPosABC > 0
							aArrayABC[nPosABC][3] += nQuant
							aArrayABC[nPosABC][4] += nValor
						Else
							If nOrder == 1
								aAdd(aArrayABC,{"INS",AJY->AJY_INSUMO,nQuant,nValor, AJY->(RECNO()) })
							ElseIf nOrder == 2
								aAdd(aArrayABC,{"INS"+cTarefa, AJY->AJY_INSUMO, nQuant, xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1), cTarefa, AJY->(RECNO()) })
							EndIf
						EndIf
						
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
							
							nPosABC		:= aScan(aArrayABC,{|x| x[1] == "FER" } )

							// atualiza ou inclui no array aABC o insumo
							If nPosABC > 0
								aArrayABC[nPosABC][3] += nQuant
								aArrayABC[nPosABC][4] += nValor
							Else
								If nOrder == 1
									aAdd(aArrayABC,{"FER","   ",nQuant,nValor })
								ElseIf nOrder == 2
									aAdd(aArrayABC,{"FER"+cTarefa,"   ",nQuant,xMoeda(nValor, Val( AJY->AJY_MCUSTD ),1), cTarefa })
								EndIf
							EndIf
							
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
	
						nPosABC := aScan(aArrayABC,{|x| x[1]=="DSP" .And. x[2]==AFB->AFB_DESCRI})
						If nPosABC > 0
							aArrayABC[nPosABC][4] += PmsTrunca(cTrunca,xMoeda(nValorAFB,AJV->AJV_MOEDA,1),nDecCst,nQtd)
						Else
							If nOrder == 1
								aAdd(aArrayABC,{"DSP",AJV->AJV_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AJV->AJV_MOEDA,1),nDecCst,nQtd),AJV->AJV_TIPOD})
							ElseIf nOrder == 2
								aAdd(aArrayABC,{"DSP"+cTarefa,AJV->AJV_DESCRI,0,PmsTrunca(cTrunca,xMoeda(nValorAFB,AJV->AJV_MOEDA,1),nDecCst,nQtd),cTarefa})
							EndIf
						EndIf
							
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
					
					PmrIniSubCU( cProjet, cRevisa, cTarefa, AJX->AJX_SUBCOM, AJX->AJX_QUANT * nQtd, nProduc, @aArrayABC, nOrder )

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
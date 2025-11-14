#INCLUDE "TMSR511.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR511  ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado Resumo de Cliente        					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR511(aReturn,cRelWrk,cAliasTMP,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)

Local oReport
Local aArea := GetArea()

//-- Cria novos helps
PutHelp("PTMSR51101",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTMP)
	Help("",1,"TMSR51101") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef(dDatIni,dDatFim,cAliasTMP,cCodTab,cCodTip,cCodPro,cCodSer)
	oReport:PrintDialog()
Else
	TMSR511R3(aReturn,cRelWrk,cAliasTMP,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
EndIf

RestArea( aArea )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao do Relatorio(Analitico, Cliente ou Fil.Neg)   ³±±
±±³          ³ExpD2 - Data Inicial de Emissao do Relatorio                ³±±
±±³          |ExpD3 - Data Final de Emissao do Relatorio						  ³±±
±±³          |ExpC4 - Nome do arquivo a ser utilizado no relatorio		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(dDatIni,dDatFim,cAliasTMP,cCodTab,cCodTip,cCodPro,cCodSer)

Local oReport
Local oFilial
Local oCliente
Local oItensAnt
Local oItensAtu
Local oTotCli
Local oTotFil
Local oTotGeral
Local oTotal
Local aArea      := GetArea()
Local cTitulo    := STR0023 //"Emissao do Simulado por Filial de Negociacao/Cliente"
Local cAliasTRB  := ''
Local aTotEst    := {} //Array de Impressao
Local nPos       := 0 //Posicao do array para impressao
Local nTotPes    := 0 //Totalizador do Peso por Cliente para calculo do percentual

Default dDatIni   := dDataBase
Default dDatFim   := dDataBase
Default cCodTab   := ''
Default cCodTip   := ''
Default cCodPro   := ''
Default cCodSer   := ''

cTitulo += STR0030 + Dtoc(dDatIni) + STR0031 + Dtoc(dDatFim)
cTitulo += STR0045 + cCodTab
cTitulo += STR0046 + cCodTip
cTitulo += STR0047 + cCodPro
cTitulo += STR0048 + cCodSer

oReport := TReport():New("TMSR511",STR0051,, {|oReport| ReportPrint(oReport,cAliasTMP,@cAliasTRB,@aTotEst,@nPos,@nTotPes)},STR0024)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

oFilial := TRSection():New(oReport,STR0025,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:SetTotalInLine(.F.)
TRCell():New(oFilial,"CODFIL"	,"   ",STR0026,/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CODFIL") })
TRCell():New(oFilial,"CIDENT"	,"   ",STR0027,/*Picture*/,20,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CIDENT") })
TRCell():New(oFilial,"ESTENT"	,"   ",STR0028,/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_ESTENT") })

oCliente := TRSection():New(oFilial,STR0029,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCliente:SetTotalInLine(.F.)
TRCell():New(oCliente,"CLIENTE"	,"   ",STR0032,PesqPict("SA1","A1_COD"),TamSx3("A1_COD")[1],/*lPixel*/,{|| (cAliasTRB)->CLIENTE  })
TRCell():New(oCliente,"LOJA"		,"   ",STR0033,PesqPict("SA1","A1_LOJA"),TamSx3("A1_LOJA")[1],/*lPixel*/,{|| (cAliasTRB)->LOJA })
TRCell():New(oCliente,"NOMECLI"	,"   ",STR0034,PesqPict("SA1","A1_NOME"),TamSx3("A1_NOME")[1],/*lPixel*/,{|| Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA,"A1_NOME") })

oItensAnt := TRSection():New(oCliente,STR0035,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAnt:lReadOnly := .T.
oItensAnt:SetTotalInLine(.F.)
oItensAnt:SetHeaderPage()
oItensAnt:SetLinesBefore(0)
oItensAnt:SetEdit(.F.)
TRCell():New(oItensAnt,"UF"		,"   ",STR0028	,"@!",2,/*lPixel*/,{|| aTotEst[nPos,1] })
TRCell():New(oItensAnt,"DOC"		,"   ",STR0036	,"@E 999999",6,/*lPixel*/,{|| aTotEst[nPos,2] })
TRCell():New(oItensAnt,"PESO"		,"   ",STR0037	,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,{|| aTotEst[nPos,3] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"PESOM3"	,"   ",STR0038	,PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| aTotEst[nPos,4] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"PERCENT"	,"   ",STR0039	,"@E 999.9%",6,/*lPixel*/,{|| Round((aTotEst[nPos,3] * 100 / nTotPes),1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"ANT"		,"   ",""		,"@!",3,/*lPixel*/,{|| "ANT" })
TRCell():New(oItensAnt,"VALANT1"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,5] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL1"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT2"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,6] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL2"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT3"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,7] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL3"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT4"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,8] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL4"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT5"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,9] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL5"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT6"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,10] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL6"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT7"	,"   ",STR0040	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,11] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL7"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"SOMAVAL"	,"   ",STR0041	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,12] },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"SOMATOT"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
//Desabilitar no inicio e habilitar posteriormente de acordo com a existencia do parametro
oItensAnt:Cell("VALANT1"):Disable()
oItensAnt:Cell("VALANT2"):Disable()
oItensAnt:Cell("VALANT3"):Disable()
oItensAnt:Cell("VALANT4"):Disable()
oItensAnt:Cell("VALANT5"):Disable()
oItensAnt:Cell("VALANT6"):Disable()
oItensAnt:Cell("VAL1"):Disable()
oItensAnt:Cell("VAL2"):Disable()
oItensAnt:Cell("VAL3"):Disable()
oItensAnt:Cell("VAL4"):Disable()
oItensAnt:Cell("VAL5"):Disable()
oItensAnt:Cell("VAL6"):Disable()

oItensAtu := TRSection():New(oCliente,STR0049,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAtu:lReadOnly := .T.
oItensAtu:SetTotalInLine(.F.)
oItensAtu:SetHeaderSection(.F.)
oItensAtu:SetLinesBefore(0)
oItensAtu:SetEdit(.F.)
TRCell():New(oItensAtu,"UF"		,"   ","",,2,/*lPixel*/,/*{||  }*/)
TRCell():New(oItensAtu,"DOC"		,"   ","","@E 999999",6,/*lPixel*/,/*{||  }*/)
TRCell():New(oItensAtu,"PESO"		,"   ","",PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,/*{||  }*/)
TRCell():New(oItensAtu,"PESOM3"	,"   ","",PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| aTotEst[nPos,21] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"PERCENT"	,"   ","",,6,/*lPixel*/,/*{||  }*/,"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"ATU"		,"   ","","@!",3,/*lPixel*/,{|| "ATU" })
TRCell():New(oItensAtu,"VALATU1"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,13] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,13],aTotEst[nPos,5],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU2"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,14] },"RIGHT")
TRCell():New(oItensAtu,"VAL2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,14],aTotEst[nPos,6],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU3"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,15] },"RIGHT")
TRCell():New(oItensAtu,"VAL3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,15],aTotEst[nPos,7],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU4"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,16] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,16],aTotEst[nPos,8],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU5"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,17] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,17],aTotEst[nPos,9],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU6"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,18] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,18],aTotEst[nPos,10],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU7"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,19] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL7"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,19],aTotEst[nPos,11],1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"SOMAVAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTotEst[nPos,20] },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"SOMATOT"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTotEst[nPos,20],aTotEst[nPos,12],1) },"RIGHT",,"RIGHT")
//Desabilitar no inicio e habilitar posteriormente de acordo com a existencia do parametro
oItensAtu:Cell("VALATU1"):Disable()
oItensAtu:Cell("VALATU2"):Disable()
oItensAtu:Cell("VALATU3"):Disable()
oItensAtu:Cell("VALATU4"):Disable()
oItensAtu:Cell("VALATU5"):Disable()
oItensAtu:Cell("VALATU6"):Disable()
oItensAtu:Cell("VAL1"):Disable()
oItensAtu:Cell("VAL2"):Disable()
oItensAtu:Cell("VAL3"):Disable()
oItensAtu:Cell("VAL4"):Disable()
oItensAtu:Cell("VAL5"):Disable()
oItensAtu:Cell("VAL6"):Disable()

//Totalizador por Cliente
//Linha Anterior
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")		,"TOT_CLI_DOC_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")	,"TOT_CLI_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOT_CLI_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"TOT_CLI_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"TOT_CLI_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"TOT_CLI_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"TOT_CLI_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"TOT_CLI_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"TOT_CLI_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT7"),"TOT_CLI_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"TOT_CLI_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//Linha Atual
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOT_CLI_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU1"),"TOT_CLI_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL1")	,"TOT_CLI_VAL1_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU2"),"TOT_CLI_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL2")	,"TOT_CLI_VAL2_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU3"),"TOT_CLI_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL3")	,"TOT_CLI_VAL3_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU4"),"TOT_CLI_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL4")	,"TOT_CLI_VAL4_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU5"),"TOT_CLI_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL5")	,"TOT_CLI_VAL5_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU6"),"TOT_CLI_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL6")	,"TOT_CLI_VAL6_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU7"),"TOT_CLI_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL7")	,"TOT_CLI_VAL7_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"TOT_CLI_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("SOMATOT"),"TOT_CLI_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//Totalizador por Filial de Negociacao
//Linha Anterior
oTotFil := TRFunction():New(oItensAnt:Cell("DOC")		,"TOT_FIL_DOC_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("PESO")	,"TOT_FIL_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOT_FIL_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT1"),"TOT_FIL_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT2"),"TOT_FIL_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT3"),"TOT_FIL_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT4"),"TOT_FIL_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT5"),"TOT_FIL_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT6"),"TOT_FIL_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT7"),"TOT_FIL_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"TOT_FIL_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//Linha Atual
oTotFil := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOT_FIL_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU1"),"TOT_FIL_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL1")	,"TOT_FIL_VAL1_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU2"),"TOT_FIL_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL2")	,"TOT_FIL_VAL2_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU3"),"TOT_FIL_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL3")	,"TOT_FIL_VAL3_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU4"),"TOT_FIL_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL4")	,"TOT_FIL_VAL4_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU5"),"TOT_FIL_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL5")	,"TOT_FIL_VAL5_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU6"),"TOT_FIL_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL6")	,"TOT_FIL_VAL6_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU7"),"TOT_FIL_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL7")	,"TOT_FIL_VAL7_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"TOT_FIL_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("SOMATOT"),"TOT_FIL_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//Totalizador Geral por Empresa
//Linha Anterior
oTotGeral := TRFunction():New(oItensAnt:Cell("DOC")		,"TOT_GER_DOC_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_GER_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOT_GER_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_GER_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_GER_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_GER_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_GER_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_GER_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_GER_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT7")	,"TOT_GER_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("SOMAVAL")	,"TOT_GER_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//Linha Atual
oTotGeral := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOT_GER_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU1")	,"TOT_GER_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL1")		,"TOT_GER_VAL1_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU2")	,"TOT_GER_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL2")		,"TOT_GER_VAL2_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU3")	,"TOT_GER_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL3")		,"TOT_GER_VAL3_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU4")	,"TOT_GER_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL4")		,"TOT_GER_VAL4_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU5")	,"TOT_GER_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL5")		,"TOT_GER_VAL5_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU6")	,"TOT_GER_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL6")		,"TOT_GER_VAL6_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU7")	,"TOT_GER_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL7")		,"TOT_GER_VAL7_ATU" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMAVAL")	,"TOT_GER_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMATOT")	,"TOT_GER_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//Esta secao e utilizada por todos os totalizadores, cliente, filial e total geral empresa
oTotal := TRSection():New(oReport,STR0050,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTotal:lReadOnly := .T.
oTotal:SetEdit(.F.)
TRCell():New(oTotal,"UF"			,"   ",""	,,2,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"QTDDOC"		,"   ",""	,"@E 999999",6,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESO"			,"   ",""	,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESOM3"		,"   ",""	,PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PERCENT"		,"   ",""	,,6,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"ITEM"			,"   ",""	,"@!",3,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"VALANT1"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL1"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT2"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL2"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT3"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL3"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT4"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL4"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT5"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL5"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT6"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL6"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT7"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL7"			,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"SOMAVAL"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"SOMATOT"		,"   ",""	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
//Desabilitar no inicio e habilitar posteriormente de acordo com a existencia do parametro
oTotal:Cell("VALANT1"):Disable()
oTotal:Cell("VALANT2"):Disable()
oTotal:Cell("VALANT3"):Disable()
oTotal:Cell("VALANT4"):Disable()
oTotal:Cell("VALANT5"):Disable()
oTotal:Cell("VALANT6"):Disable()
oTotal:Cell("VAL1"):Disable()
oTotal:Cell("VAL2"):Disable()
oTotal:Cell("VAL3"):Disable()
oTotal:Cell("VAL4"):Disable()
oTotal:Cell("VAL5"):Disable()
oTotal:Cell("VAL6"):Disable()

RestArea(aArea)

Return(oReport)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Eduardo Riera          ³ Data ³04.05.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport,cAliasTMP,cAliasTRB,aTotEst,nPos,nTotPes)

Local cCliente := ''
Local cLoja    := ''
Local cFilNeg  := ''
Local lRet     := .T.
Local nPosCmp  := 0
Local cNomCmp  := ''
Local nCont    := 0
Local aComp    := {}
Local cGrpCmp  := ''
Local nSeek    := 0

cAliasTRB := TMSR511Imp(,,,,,,cAliasTMP,,,,.F.)

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG == cParam },{ || (cAliasTRB)->FILNEG })

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA == cParam },{ || (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA })

oReport:Section(1):Section(1):Section(2):SetParentQuery()
oReport:Section(1):Section(1):Section(2):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA == cParam },{ || (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA })

If !(cAliasTRB)->(Eof())
	If (cAliasTRB)->TIPTRA == '1' //-- Rodoviario
		cGrpCmp := SuperGetMv('MV_COMPROD',,'')
	ElseIf (cAliasTRB)->TIPTRA == '2' //-- Aereo
		cGrpCmp := SuperGetMv('MV_COMPAER',,'')
	Else //-- Fluvial
		cGrpCmp := SuperGetMv('MV_COMPFLU',,'')
	EndIf

	While lRet
		nPosCmp := At(";",cGrpCmp)
		If nPosCmp == 0
			lRet := .F.
		Else
			cCodCmp := SubStr(cGrpCmp,1,(nPosCmp - 1))
			cGrpCmp := SubStr(cGrpCmp,(nPosCmp + 1))
			DT3->(DbSetOrder(1))
			DT3->(MsSeek(xFilial('DT3') + cCodCmp))
			cNomCmp := Iif (Len(AllTrim(DT3->DT3_DESCRI)) > TamSx3("DT6_VALFRE")[1],Left(DT3->DT3_DESCRI,TamSx3("DT6_VALFRE")[1]),DT3->DT3_DESCRI)
			Aadd(aComp,cNomCmp)			
		EndIf
	EndDo
	If !Empty(cGrpCmp)
		DT3->(DbSetOrder(1))
		DT3->(MsSeek(xFilial('DT3') + cGrpCmp))
		cNomCmp := Iif (Len(AllTrim(DT3->DT3_DESCRI)) > TamSx3("DT6_VALFRE")[1],Left(DT3->DT3_DESCRI,TamSx3("DT6_VALFRE")[1]),DT3->DT3_DESCRI)
		Aadd(aComp,cNomCmp)
	EndIf
EndIf

//Aqui nos verificamos os componentes de frete dos parametros(MV_COMPROD, MV_COMPAER ou MV_COMPFLU) e montamos
//o cabecalho do relatorio de acordo com estes componentes, o processamento do simulado esta preparado
//para 6 componentes
For nCont := 1 To Len(aComp)
	If nCont == 1
		oReport:Section(1):Section(1):Section(1):Cell("VALANT1"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT1"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU1"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL1"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL1"):Enable()
		oReport:Section(2):Cell("VALANT1"):Enable()
		oReport:Section(2):Cell("VAL1"):Enable()
	ElseIf nCont == 2
		oReport:Section(1):Section(1):Section(1):Cell("VALANT2"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT2"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU2"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL2"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL2"):Enable()
		oReport:Section(2):Cell("VALANT2"):Enable()
		oReport:Section(2):Cell("VAL2"):Enable()
	ElseIf nCont == 3
		oReport:Section(1):Section(1):Section(1):Cell("VALANT3"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT3"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU3"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL3"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL3"):Enable()
		oReport:Section(2):Cell("VALANT3"):Enable()
		oReport:Section(2):Cell("VAL3"):Enable()
	ElseIf nCont == 4
		oReport:Section(1):Section(1):Section(1):Cell("VALANT4"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT4"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU4"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL4"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL4"):Enable()
		oReport:Section(2):Cell("VALANT4"):Enable()
		oReport:Section(2):Cell("VAL4"):Enable()
	ElseIf nCont == 5
		oReport:Section(1):Section(1):Section(1):Cell("VALANT5"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT5"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU5"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL5"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL5"):Enable()
		oReport:Section(2):Cell("VALANT5"):Enable()
		oReport:Section(2):Cell("VAL5"):Enable()
	ElseIf nCont == 6
		oReport:Section(1):Section(1):Section(1):Cell("VALANT6"):SetTitle(aComp[nCont])
		oReport:Section(1):Section(1):Section(1):Cell("VALANT6"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU6"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL6"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL6"):Enable()
		oReport:Section(2):Cell("VALANT6"):Enable()
		oReport:Section(2):Cell("VAL6"):Enable()
	EndIf
Next nCont

While !oReport:Cancel() .And. !(cAliasTRB)->(Eof())
	cFilNeg := (cAliasTRB)->FILNEG

	oReport:Section(1):Init()
	oReport:Section(1):PrintLine()
	oReport:Section(1):Finish()
	While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->FILNEG == cFilNeg
		
		cCLiente := (cAliasTRB)->CLIENTE
		cLoja    := (cAliasTRB)->LOJA	
		
		oReport:Section(1):Section(1):Init()
		oReport:Section(1):Section(1):PrintLine()
		
		While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->FILNEG == cFilNeg;
																				.And. (cAliasTRB)->CLIENTE == cCLiente;
																				.And. (cAliasTRB)->LOJA == cLoja	        

			nSeek := Ascan(aTotEst,{|x| x[1] == (cAliasTRB)->DUY_EST})
			If nSeek == 0
				Aadd (aTotEst, Array(21) )
				nSeek   := Len(aTotEst)
				aFill(aTotEst[nSeek],0)
				aTotEst[nSeek][1]:=(cAliasTRB)->DUY_EST
			EndIf
			aTotEst[nSeek,2]  += 1
			aTotEst[nSeek,3]  += (cAliasTRB)->PESO
			aTotEst[nSeek,4]  += (cAliasTRB)->PESOM3
			aTotEst[nSeek,5]  += (cAliasTRB)->VALANT1
			aTotEst[nSeek,6]  += (cAliasTRB)->VALANT2
			aTotEst[nSeek,7]  += (cAliasTRB)->VALANT3
			aTotEst[nSeek,8]  += (cAliasTRB)->VALANT4
			aTotEst[nSeek,9]  += (cAliasTRB)->VALANT5
			aTotEst[nSeek,10] += (cAliasTRB)->VALANT6
			aTotEst[nSeek,11] += (cAliasTRB)->VALANT7
			aTotEst[nSeek,12] += ((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + ;
										 (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + ;
										 (cAliasTRB)->VALANT7)
			aTotEst[nSeek,13] += (cAliasTRB)->VALATU1
			aTotEst[nSeek,14] += (cAliasTRB)->VALATU2
			aTotEst[nSeek,15] += (cAliasTRB)->VALATU3
			aTotEst[nSeek,16] += (cAliasTRB)->VALATU4
			aTotEst[nSeek,17] += (cAliasTRB)->VALATU5
			aTotEst[nSeek,18] += (cAliasTRB)->VALATU6
			aTotEst[nSeek,19] += (cAliasTRB)->VALATU7
			aTotEst[nSeek,20] += ((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + ;
							  			 (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + ;
									 	 (cAliasTRB)->VALATU7)
			aTotEst[nSeek,21]  += (cAliasTRB)->PESOM3ATU
			
			//Armazenar os pesos por UF para o calculo do percentual
			nTotPes += (cAliasTRB)->PESO			
			(cAliasTRB)->(DbSkip())
		EndDo
		
		//Impressao do array com os valores por cliente
		oReport:Section(1):Section(1):Section(1):Init()
		oReport:Section(1):Section(1):Section(2):Init()
		For nPos := 1 To Len(aTotEst)
			oReport:Section(1):Section(1):Section(1):PrintLine()
			oReport:Section(1):Section(1):Section(2):PrintLine()
		Next nPos
		oReport:Section(1):Section(1):Section(1):Finish()
		oReport:Section(1):Section(1):Section(2):Finish()
		oReport:Section(1):Section(1):Finish()
		aTotEst := {}
		nTotPes := 0

		//Impressao do Total por Cliente
		oReport:PrintText(STR0044,oReport:Row(),10) //"Total do Cliente"
		oReport:Section(2):Init()
				
		//--Linha Anterior
		oReport:Section(2):Cell("QTDDOC"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_DOC_ANT"):ReportValue())
		oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_PESO_ANT"):ReportValue())
		oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_PESOM3_ANT"):ReportValue())
		oReport:Section(2):Cell("ITEM"):SetValue("ANT")
		oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT1_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT2_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT3_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT4_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT5_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT6_ANT"):ReportValue())
		oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT7_ANT"):ReportValue())
		oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_SOMAVAL_ANT"):ReportValue())
		oReport:Section(2):Cell("VAL1"):Hide()
		oReport:Section(2):Cell("VAL2"):Hide()
		oReport:Section(2):Cell("VAL3"):Hide()
		oReport:Section(2):Cell("VAL4"):Hide()
		oReport:Section(2):Cell("VAL5"):Hide()
		oReport:Section(2):Cell("VAL6"):Hide()
		oReport:Section(2):Cell("VAL7"):Hide()
		oReport:Section(2):Cell("SOMATOT"):Hide()
		oReport:Section(2):PrintLine()
		oReport:Section(2):Cell("VAL1"):Show()
		oReport:Section(2):Cell("VAL2"):Show()
		oReport:Section(2):Cell("VAL3"):Show()
		oReport:Section(2):Cell("VAL4"):Show()
		oReport:Section(2):Cell("VAL5"):Show()
		oReport:Section(2):Cell("VAL6"):Show()
		oReport:Section(2):Cell("VAL7"):Show()
		oReport:Section(2):Cell("SOMATOT"):Show()
	
		//Linha Atual
		oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_PESOM3_ATU"):ReportValue())
		oReport:Section(2):Cell("ITEM"):SetValue("ATU")
		oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU1_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT1_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU2_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT2_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU3_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT3_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU4_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT4_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU5_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT5_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU6_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT6_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU7_ATU"):ReportValue())
		oReport:Section(2):Cell("VAL7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL7_ATU"):ReportValue())
		oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_SOMAVAL_ATU"):ReportValue())
		oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_SOMAVAL_ANT"):ReportValue(),1) )
		oReport:Section(2):Cell("QTDDOC"):Hide()
		oReport:Section(2):Cell("PESO"):Hide()
		oReport:Section(2):PrintLine()
		oReport:Section(2):Cell("QTDDOC"):Show()
		oReport:Section(2):Cell("PESO"):Show()
		oReport:Section(2):Cell("PESOM3"):Show()

		//Zerar os valores pois serao usadas em novas secoes
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_DOC_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_PESO_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_PESOM3_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT1_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT2_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT3_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT4_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT5_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT6_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_VALANT7_ANT"):ResetReport()
		oReport:Section(1):Section(1):Section(1):GetFunction("TOT_CLI_SOMAVAL_ANT"):ResetReport()		
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_PESOM3_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU1_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL1_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU2_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL2_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU3_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL3_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU4_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL4_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU5_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL5_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU6_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL6_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VALATU7_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_VAL7_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_SOMAVAL_ATU"):ResetReport()
		oReport:Section(1):Section(1):Section(2):GetFunction("TOT_CLI_SOMATOT_ATU"):ResetReport()
		oReport:Section(2):Finish()
	EndDo
	
	//Impressao do Total da Filial
	oReport:PrintText(STR0042,oReport:Row(),10) //"Total da Filial"
	oReport:Section(2):Init()
			
	//--Linha Anterior
	oReport:Section(2):Cell("QTDDOC"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_DOC_ANT"):ReportValue())
	oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_PESO_ANT"):ReportValue())
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_PESOM3_ANT"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue("ANT")
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT1_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT2_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT3_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT4_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT5_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT6_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT7_ANT"):ReportValue())
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_SOMAVAL_ANT"):ReportValue())
	oReport:Section(2):Cell("VAL1"):Hide()
	oReport:Section(2):Cell("VAL2"):Hide()
	oReport:Section(2):Cell("VAL3"):Hide()
	oReport:Section(2):Cell("VAL4"):Hide()
	oReport:Section(2):Cell("VAL5"):Hide()
	oReport:Section(2):Cell("VAL6"):Hide()
	oReport:Section(2):Cell("VAL7"):Hide()
	oReport:Section(2):Cell("SOMATOT"):Hide()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Cell("VAL1"):Show()
	oReport:Section(2):Cell("VAL2"):Show()
	oReport:Section(2):Cell("VAL3"):Show()
	oReport:Section(2):Cell("VAL4"):Show()
	oReport:Section(2):Cell("VAL5"):Show()
	oReport:Section(2):Cell("VAL6"):Show()
	oReport:Section(2):Cell("VAL7"):Show()
	oReport:Section(2):Cell("SOMATOT"):Show()

	//Linha Atual
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_PESOM3_ATU"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue("ATU")
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU1_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT1_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU2_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT2_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU3_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT3_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU4_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT4_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU5_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT5_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU6_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT6_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU7_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL7_ATU"):ReportValue())
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_SOMAVAL_ATU"):ReportValue())
	oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_SOMAVAL_ANT"):ReportValue(),1) )
	oReport:Section(2):Cell("QTDDOC"):Hide()
	oReport:Section(2):Cell("PESO"):Hide()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Cell("QTDDOC"):Show()
	oReport:Section(2):Cell("PESO"):Show()
	oReport:Section(2):Cell("PESOM3"):Show()

	//Zerar os valores pois serao usadas em novas secoes
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_DOC_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_PESO_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_PESOM3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT1_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT2_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT4_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT5_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT6_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_VALANT7_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOT_FIL_SOMAVAL_ANT"):ResetReport()	
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_PESOM3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VALATU7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_VAL7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_SOMAVAL_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOT_FIL_SOMATOT_ATU"):ResetReport()
	oReport:Section(2):Finish()
EndDo

//Imprimir o Total Geral Empresa, ao final do relatorio
oReport:PrintText(STR0043,oReport:Row(),10) //"Total Geral Empresa"
oReport:Section(2):Init()

//--Linha Anterior
oReport:Section(2):Cell("QTDDOC"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_DOC_ANT"):ReportValue())
oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_PESO_ANT"):ReportValue())
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_PESOM3_ANT"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue("ANT")
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT1_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT2_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT3_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT4_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT5_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT6_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT7_ANT"):ReportValue())
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_SOMAVAL_ANT"):ReportValue())
oReport:Section(2):Cell("VAL1"):Hide()
oReport:Section(2):Cell("VAL2"):Hide()
oReport:Section(2):Cell("VAL3"):Hide()
oReport:Section(2):Cell("VAL4"):Hide()
oReport:Section(2):Cell("VAL5"):Hide()
oReport:Section(2):Cell("VAL6"):Hide()
oReport:Section(2):Cell("VAL7"):Hide()
oReport:Section(2):Cell("SOMATOT"):Hide()
oReport:Section(2):PrintLine()
oReport:Section(2):Cell("VAL1"):Show()
oReport:Section(2):Cell("VAL2"):Show()
oReport:Section(2):Cell("VAL3"):Show()
oReport:Section(2):Cell("VAL4"):Show()
oReport:Section(2):Cell("VAL5"):Show()
oReport:Section(2):Cell("VAL6"):Show()
oReport:Section(2):Cell("VAL7"):Show()
oReport:Section(2):Cell("SOMATOT"):Show()

//Linha Atual
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_PESOM3_ATU"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue("ATU")
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU1_ATU"):ReportValue())
oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT1_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU2_ATU"):ReportValue())
oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT2_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU3_ATU"):ReportValue())
oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT3_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU4_ATU"):ReportValue())
oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT4_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU5_ATU"):ReportValue())
oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT5_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU6_ATU"):ReportValue())
oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT6_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU7_ATU"):ReportValue())
oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT7_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_SOMAVAL_ATU"):ReportValue())
oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_SOMAVAL_ANT"):ReportValue(),1) )
oReport:Section(2):Cell("QTDDOC"):Hide()
oReport:Section(2):Cell("PESO"):Hide()
oReport:Section(2):PrintLine()
oReport:Section(2):Cell("QTDDOC"):Show()
oReport:Section(2):Cell("PESO"):Show()
oReport:Section(2):Cell("PESOM3"):Show()

//Zerar os totalizadores
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_DOC_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_PESO_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_PESOM3_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT1_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT2_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT3_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT4_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT5_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT6_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_VALANT7_ANT"):ResetReport()
oReport:Section(1):Section(1):Section(1):GetFunction("TOT_GER_SOMAVAL_ANT"):ResetReport()	
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_PESOM3_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU1_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL1_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU2_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL2_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU3_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL3_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU4_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL4_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU5_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL5_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU6_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL6_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VALATU7_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_VAL7_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_SOMAVAL_ATU"):ResetReport()
oReport:Section(1):Section(1):Section(2):GetFunction("TOT_GER_SOMATOT_ATU"):ResetReport()

oReport:Section(2):Finish()

oReport:SetMeter((cAliasTRB)->(LastRec()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TMSR511R3³ Autor ³Valdemar Roberto       ³ Data ³17.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado Resumo de Cliente                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR511R3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao de Transporte                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR511R3(aReturn,Wnrel,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)
Local Titulo   := STR0001 //"Emissao do Simulado Resumo de Cliente"
Local cString  := "DT6"
Local cDesc1   := STR0002 //"Este programa ira imprimir o simulado resumido"
Local cDesc2   := STR0003 //"de cliente."
Local cDesc3   := ""
Local Tamanho  := "G"

Private nLastKey  := 0     
Private cNomeProg := "TMSR511"
Private Li        := 80
Private m_pag     := 1
Private lEnd      := .F.
Private Cabec1    := ""
Private Cabec2    := ""

Default cAliasTrb := ""
Default dDatIni   := dDataBase
Default dDatFim   := dDataBase
Default cTabela   := " "
Default cTipo     := " "
Default cCodPro   := " "
Default cServic   := " "

//-- Cria novos helps
PutHelp("PTMSR51101",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTrb)
	Help("",1,"TMSR51101") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

Titulo += STR0017 + Dtoc(dDatIni) + STR0018 + Dtoc(dDatFim)
Titulo += STR0019 + cTabela
Titulo += STR0020 + cTipo
Titulo += STR0021 + cCodPro
Titulo += STR0022 + cServic

RptStatus({|lEnd| TMSR511Imp(@lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt)},Titulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR511Imp³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR511Imp                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR511                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR511Imp(lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,lPrint)
Local cAliasQry := ""
Local cQuery    := ""
Local cCodCli   := ""
Local cLojCli   := ""
Local cFilNeg   := ""
Local cCodCmp   := ""
Local cNomCmp   := ""
Local cGrpCmp   := ""
Local aAreaSM0  := SM0->(GetArea())
Local nFreAnt   := 0
Local nFreAtu   := 0
Local nValWrk   := 0
Local nPosCmp   := 0
Local nCont1    := 0
Local nCont2    := 0
Local nseek     := 0
Local nPesCli   := 0
Local lRet      := .T.
Local aTotEst   := {}
Local aTotCli   := {}
Local aTotFil   := {}
Local aTotGer   := {}
Local aTotWrk   := {}

Default lPrint  := .T.

//-- Query dos Registros
cAliasQry := GetNextAlias()

cQuery    := "SELECT FILDOC,DOC,SERIE,TIPFRE,VALANT1,VALANT2,VALANT3,VALANT4,VALANT5,VALANT6,VALANT7,"
cQuery    += "VALATU1,VALATU2,VALATU3,VALATU4,VALATU5,VALATU6,VALATU7,PESO,PESOM3,PESCOB,VALMER,"
cQuery    += "DUY_EST,DUY_DESCRI,CLIENTE,LOJA,FILNEG,FILDES,VALATE,QTDVOL,TIPTRA,PESOM3ATU"

cQuery    += "  FROM " + cAliasTrb

cQuery    += "  JOIN " + RetSqlName("DUY") + " DUY "
cQuery    += "    ON DUY_FILIAL     = '" + xFilial("DUY") + "'"
cQuery    += "   AND DUY_GRPVEN     = CDRCAL"
cQuery    += "   AND DUY.D_E_L_E_T_ = ' '"

cQuery    += " ORDER BY FILNEG,CLIENTE,LOJA,DUY_EST,FILDOC,DOC,SERIE"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)	

//Tratamento para o relatorio no Relase 4
If !lPrint
	Return cAliasQry
EndIf

TCSetField(cAliasQry,"PESO"   ,"N",TamSx3("DT6_PESO")  [1],TamSx3("DT6_PESO")  [2])
TCSetField(cAliasQry,"PESOM3" ,"N",TamSx3("DT6_PESOM3")[1],TamSx3("DT6_PESOM3")[2])
TCSetField(cAliasQry,"PESCOB" ,"N",TamSx3("DT6_PESCOB")[1],TamSx3("DT6_PESCOB")[2])
TCSetField(cAliasQry,"VALMER" ,"N",TamSx3("DT6_VALMER")[1],TamSx3("DT6_VALMER")[2])
TCSetField(cAliasQry,"QTDVOL" ,"N",TamSx3("DT6_QTDVOL")[1],TamSx3("DT6_QTDVOL")[2])
TCSetField(cAliasQry,"VALANT1","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT2","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT3","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT4","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT5","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT6","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALANT7","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU1","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU2","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU3","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU4","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU5","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU6","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"VALATU7","N",TamSx3("DT6_VALFRE")[1],TamSx3("DT6_VALFRE")[2])
TCSetField(cAliasQry,"PESOM3ATU" ,"N",TamSx3("DT6_PESOM3")[1],TamSx3("DT6_PESOM3")[2])

// Simulado Resumo do Cliente
//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//          --------Peso--------- -Perc-
//UF Doctos ---Real--- --Cubado-- -Part-     ----Frete Peso----- ----Frete Valor---- -------Taxas------- --------TGR-------- ------Pedagio------ ------Suframa------ ------Outros------- --------Total---------
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//     Filial Negociacao : 99 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA AA
//        Remetente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
//AA 999999 99.999.999 99.999.999 999.9% Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//AA 999999 99.999.999 99.999.999 999.9% Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//AA 999999 99.999.999 99.999.999 999.9% Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//--[ Total do Cliente ]---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   999999 99.999.999 99.999.999        Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//--[ Total da Filial ]----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   999999 99.999.999 99.999.999        Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//--[ Total Geral Empresa ]------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//   999999 99.999.999 99.999.999        Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

//-- Inicializa totalizadores
aTotGer := Array(20)
aFill(aTotGer,0)

DbSelectArea(cAliasQry)
DbGoTop()
SetRegua(RecCount())

//-- Monta Cabecalho
If (cAliasQry)->TIPTRA == '1' //-- Rodoviario
	cGrpCmp := SuperGetMv('MV_COMPROD',,'')
ElseIf (cAliasQry)->TIPTRA == '2' //-- Aereo
	cGrpCmp := SuperGetMv('MV_COMPAER',,'')
Else //-- Fluvial
	cGrpCmp := SuperGetMv('MV_COMPFLU',,'')
EndIf
While lRet
	nPosCmp := At(";",cGrpCmp)
	If nPosCmp == 0
		lRet := .F.
	Else
		cCodCmp := SubStr(cGrpCmp,1,(nPosCmp - 1))
		cGrpCmp := SubStr(cGrpCmp,(nPosCmp + 1))
		DT3->(DbSetOrder(1))
		DT3->(MsSeek(xFilial('DT3') + cCodCmp))
		cNomCmp += Iif (Len(AllTrim(DT3->DT3_DESCRI)) > 19,Left(DT3->DT3_DESCRI,19),Padc(AllTrim(DT3->DT3_DESCRI),19,"-")) + " "
	EndIf
EndDo
If !Empty(cGrpCmp)
	DT3->(DbSetOrder(1))
	DT3->(MsSeek(xFilial('DT3') + cGrpCmp))
	cNomCmp += Iif (Len(AllTrim(DT3->DT3_DESCRI)) > 19,Left(DT3->DT3_DESCRI,19),Padc(AllTrim(DT3->DT3_DESCRI),19,"-")) + " "
EndIf
Cabec1 := STR0007
Cabec2 := STR0008+cNomCmp+STR0011

//-- Relatorio		
While ((cAliasQry)->(!Eof()) .And. !lEnd) //-- Fim de Arquivo
	aTotFil := Array(20)
	aFill(aTotFil,0)
	cFilNeg := (cAliasQry)->FILNEG
	If Li > 60
		Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	SM0->(DbSetOrder(1))
	SM0->(MsSeek(cEmpAnt + cFilNeg))
	@ Li,005 PSAY STR0012 //-- Filial Negociacao
	@ Li,023 PSAY ":"
	@ Li,025 PSAY SM0->M0_CODFIL
	@ Li,028 PSAY SM0->M0_CIDENT
	@ Li,059 PSAY SM0->M0_ESTENT
	Li ++
	While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->FILNEG == cFilNeg //-- Quebra de Filial de Negociacao
		aTotCli := Array(20)
		aFill(aTotCli,0)
		aTotEst := Array(1,21)
		aEval(aTotEst, {|x| aFill(x,0), x[1]:= "  " })
		cCodCli := (cAliasQry)->CLIENTE
		cLojCli := (cAliasQry)->LOJA
		If Li > 60
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		
		@ Li,014 PSAY STR0013 //-- Cliente
		@ Li,022 PSAY ":"
		If Empty(cCodCliTxt)
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(xFilial("SA1") + (cAliasQry)->CLIENTE))
			@ Li,024 PSAY (cAliasQry)->CLIENTE
			@ Li,033 PSAY (cAliasQry)->LOJA
			@ Li,038 PSAY SA1->A1_NOME
		Else
			@ Li,024 PSAY cCodCliTxt
			@ Li,033 PSAY cLojCliTxt
			@ Li,038 PSAY cNomCliTxt
		EndIf
		Li ++
		While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->(FILNEG + CLIENTE + LOJA) == cFilNeg + cCodCli + cLojCli //-- Quebra de Cliente
			//-- Acumula para o total da UF de calculo
			nSeek := Ascan(aTotEst,{|x| x[1] == (cAliasQry)->DUY_EST})
			If nSeek == 0
				Aadd (aTotEst , Array(21) )
				nSeek := Len(aTotEst)
				aFill(aTotEst[nSeek],0)
				aTotEst[nSeek][1]:=(cAliasQry)->DUY_EST
			EndIf

			aTotEst[nSeek,2]  += 1
			aTotEst[nSeek,3]  += (cAliasQry)->PESO
			aTotEst[nSeek,4]  += (cAliasQry)->PESOM3
			aTotEst[nSeek,5]  += (cAliasQry)->VALANT1
			aTotEst[nSeek,6]  += (cAliasQry)->VALANT2
			aTotEst[nSeek,7]  += (cAliasQry)->VALANT3
			aTotEst[nSeek,8]  += (cAliasQry)->VALANT4
			aTotEst[nSeek,9]  += (cAliasQry)->VALANT5
			aTotEst[nSeek,10] += (cAliasQry)->VALANT6
			aTotEst[nSeek,11] += (cAliasQry)->VALANT7
			aTotEst[nSeek,12] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										 (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										 (cAliasQry)->VALANT7)
			aTotEst[nSeek,13] += (cAliasQry)->VALATU1
			aTotEst[nSeek,14] += (cAliasQry)->VALATU2
			aTotEst[nSeek,15] += (cAliasQry)->VALATU3
			aTotEst[nSeek,16] += (cAliasQry)->VALATU4
			aTotEst[nSeek,17] += (cAliasQry)->VALATU5
			aTotEst[nSeek,18] += (cAliasQry)->VALATU6
			aTotEst[nSeek,19] += (cAliasQry)->VALATU7
			aTotEst[nSeek,20] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
							  			 (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
									 	 (cAliasQry)->VALATU7)
			aTotEst[nSeek,21] += (cAliasQry)->PESOM3ATU
			//-- Acumula para o total de totas as UFs de calculo do cliente
			aTotEst[1,2]  += 1
			aTotEst[1,3]  += (cAliasQry)->PESO
			aTotEst[1,4]  += (cAliasQry)->PESOM3
			aTotEst[1,5]  += (cAliasQry)->VALANT1
			aTotEst[1,6]  += (cAliasQry)->VALANT2
			aTotEst[1,7]  += (cAliasQry)->VALANT3
			aTotEst[1,8]  += (cAliasQry)->VALANT4
			aTotEst[1,9]  += (cAliasQry)->VALANT5
			aTotEst[1,10] += (cAliasQry)->VALANT6
			aTotEst[1,11] += (cAliasQry)->VALANT7
			aTotEst[1,12] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
									(cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
									(cAliasQry)->VALANT7)
			aTotEst[1,13] += (cAliasQry)->VALATU1
			aTotEst[1,14] += (cAliasQry)->VALATU2
			aTotEst[1,15] += (cAliasQry)->VALATU3
			aTotEst[1,16] += (cAliasQry)->VALATU4
			aTotEst[1,17] += (cAliasQry)->VALATU5
			aTotEst[1,18] += (cAliasQry)->VALATU6
			aTotEst[1,19] += (cAliasQry)->VALATU7
			aTotEst[1,20] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
							  		(cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
									(cAliasQry)->VALATU7)
			aTotEst[1,21] += (cAliasQry)->PESOM3ATU
			(cAliasQry)->(DbSkip())
		EndDo
		aTotEst := aSort(aTotEst,,,{ |x,y| x[1] < y[1] })
		For nCont1 := 1 To Len(aTotEst)
			If aTotEst[nCont1,1] == "  "
				nPesCli := aTotEst[nCont1,3]
			Else
				If Li > 60
					Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				EndIf
				//-- Linha Anterior
				@ Li,000 PSAY aTotEst[nCont1,1]
				@ Li,003 PSAY aTotEst[nCont1,2] Picture "@E 999999"
				@ Li,010 PSAY Int(aTotEst[nCont1,3]) Picture "@E 99,999,999"
				@ Li,021 PSAY Int(aTotEst[nCont1,4]) Picture "@E 99,999,999"
				nValWrk := Round(((aTotEst[nCont1,3] * 100) / nPesCli),1)
				@ Li,032 PSAY nValWrk Picture "@E 999.9%"
				@ Li,039 PSAY STR0009 //-- Ant
				@ Li,043 PSAY Int(aTotEst[nCont1,5]) Picture "@E 9999,999,999"
				@ Li,063 PSAY Int(aTotEst[nCont1,6]) Picture "@E 9999,999,999"
				@ Li,083 PSAY Int(aTotEst[nCont1,7]) Picture "@E 9999,999,999"
				@ Li,103 PSAY Int(aTotEst[nCont1,8]) Picture "@E 9999,999,999"
				@ Li,123 PSAY Int(aTotEst[nCont1,9]) Picture "@E 9999,999,999"
				@ Li,143 PSAY Int(aTotEst[nCont1,10]) Picture "@E 9999,999,999"
				@ Li,163 PSAY Int(aTotEst[nCont1,11]) Picture "@E 9999,999,999"
				@ Li,183 PSAY aTotEst[nCont1,12] Picture "@E 9999,999,999.99"
				Li ++
				//-- Linha Atual
				@ Li,021 PSAY Int(aTotEst[nCont1,21]) Picture "@E 99,999,999"				
				@ Li,039 PSAY STR0010 //-- Atu
				@ Li,043 PSAY Int(aTotEst[nCont1,13]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,13],aTotEst[nCont1,5],1)
				@ Li,056 PSAY nValWrk Picture "@E 9999.9"
				@ Li,063 PSAY Int(aTotEst[nCont1,14]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,14],aTotEst[nCont1,6],1)
				@ Li,076 PSAY nValWrk Picture "@E 9999.9"
				@ Li,083 PSAY Int(aTotEst[nCont1,15]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,15],aTotEst[nCont1,7],1)
				@ Li,096 PSAY nValWrk Picture "@E 9999.9"
				@ Li,103 PSAY Int(aTotEst[nCont1,16]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,16],aTotEst[nCont1,8],1)
				@ Li,116 PSAY nValWrk Picture "@E 9999.9"
				@ Li,123 PSAY Int(aTotEst[nCont1,17]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,17],aTotEst[nCont1,9],1)
				@ Li,136 PSAY nValWrk Picture "@E 9999.9"
				@ Li,143 PSAY Int(aTotEst[nCont1,18]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,18],aTotEst[nCont1,10],1)
				@ Li,156 PSAY nValWrk Picture "@E 9999.9"
				@ Li,163 PSAY Int(aTotEst[nCont1,19]) Picture "@E 9999,999,999"
				nValWrk := TMSR510Var(aTotEst[nCont1,19],aTotEst[nCont1,11],1)
				@ Li,176 PSAY nValWrk Picture "@E 9999.9"
				@ Li,183 PSAY aTotEst[nCont1,20] Picture "@E 9999,999,999.99"
				nValWrk := TMSR510Var(aTotEst[nCont1,20],aTotEst[nCont1,12],1)
				@ Li,199 PSAY nValWrk Picture "@E 9999.9"
				For nCont2 := 1 To Len(aTotCli)
					aTotCli[nCont2] += aTotEst[nCont1,(nCont2 + 1)]
				Next nCont2
				Li ++
			EndIf
		Next nCont1
		If Li > 60
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		@ Li,014 PSAY STR0014 //-- Total do Cliente
		Li ++
		aTotWrk := aClone(aTotCli)
		TMSR511Sub(aTotWrk)
		For nCont2 := 1 To Len(aTotFil)
			aTotFil[nCont2] += aTotCli[nCont2]
		Next nCont2
		Li ++
	EndDo
	If Li > 60
		Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	@ Li,011 PSAY STR0015 //-- Total da Filial de Negociacao
	Li ++
	aTotWrk := aClone(aTotFil)
	TMSR511Sub(aTotWrk)
	For nCont1 := 1 To Len(aTotGer)
		aTotGer[nCont1] += aTotFil[nCont1]
	Next nCont1
	Li ++
EndDo

If Li > 56
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
@ Li,008 PSAY STR0016 //-- Total Geral Empresa
Li ++
Li ++
Li ++
Li ++
Li ++
aTotWrk := aClone(aTotGer)
TMSR511Sub(aTotWrk)

RestArea(aAreaSM0)

//-- Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5] == 1
	SET PRINTER TO
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

(cAliasQry)->(dbCloseArea())
dbSelectArea("DT6")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR511Sub³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os Sub-Totais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR511Sub                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR511                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR511Sub(aTotWrk)
Local nVlrWrk := 0

Default aTotWrk := {}

//-- Linha Anterior
@ Li,003 PSAY aTotWrk[1] Picture "@E 999999"
@ Li,010 PSAY Int(aTotWrk[2]) Picture "@E 99,999,999"
@ Li,021 PSAY Int(aTotWrk[3]) Picture "@E 99,999,999"
@ Li,039 PSAY STR0009 //-- Ant
@ Li,043 PSAY Int(aTotWrk[4]) Picture "@E 9999,999,999"
@ Li,063 PSAY Int(aTotWrk[5]) Picture "@E 9999,999,999"
@ Li,083 PSAY Int(aTotWrk[6]) Picture "@E 9999,999,999"
@ Li,103 PSAY Int(aTotWrk[7]) Picture "@E 9999,999,999"
@ Li,123 PSAY Int(aTotWrk[8]) Picture "@E 9999,999,999"
@ Li,143 PSAY Int(aTotWrk[9]) Picture "@E 9999,999,999"
@ Li,163 PSAY Int(aTotWrk[10]) Picture "@E 9999,999,999"
@ Li,183 PSAY aTotWrk[11] Picture "@E 9999,999,999.99"
Li ++
//-- Linha Atual
@ Li,021 PSAY Int(aTotWrk[20]) Picture "@E 99,999,999"
@ Li,039 PSAY STR0010 //-- Atu
@ Li,043 PSAY Int(aTotWrk[12]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[12],aTotWrk[4],1)
@ Li,056 PSAY nValWrk Picture "@E 9999.9"
@ Li,063 PSAY Int(aTotWrk[13]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[13],aTotWrk[5],1)
@ Li,076 PSAY nValWrk Picture "@E 9999.9"
@ Li,083 PSAY Int(aTotWrk[14]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[14],aTotWrk[6],1)
@ Li,096 PSAY nValWrk Picture "@E 9999.9"
@ Li,103 PSAY Int(aTotWrk[15]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[15],aTotWrk[7],1)
@ Li,116 PSAY nValWrk Picture "@E 9999.9"
@ Li,123 PSAY Int(aTotWrk[16]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[16],aTotWrk[8],1)
@ Li,136 PSAY nValWrk Picture "@E 9999.9"
@ Li,143 PSAY Int(aTotWrk[17]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[17],aTotWrk[9],1)
@ Li,156 PSAY nValWrk Picture "@E 9999.9"
@ Li,163 PSAY Int(aTotWrk[18]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[18],aTotWrk[10],1)
@ Li,176 PSAY nValWrk Picture "@E 9999.9"
@ Li,183 PSAY aTotWrk[19] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[19],aTotWrk[11],1)
@ Li,199 PSAY nValWrk Picture "@E 9999.9"
Li ++

@ Li,000 SAY "-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Li ++

Li ++

Return

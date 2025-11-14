#INCLUDE "TMSR510.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR510  ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³ 21/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado por Filial de Negociacao e Cliente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR510(aReturn,cRelWrk,nOpcRel1,cAliasTMP,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)

Local oReport
Local aArea := GetArea()

If Empty(cAliasTMP)
	Help("",1,"TMSR51001") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef(nOpcRel1,dDatIni,dDatFim,cAliasTMP)
	oReport:PrintDialog()
Else
	TMSR510R3(aReturn,cRelWrk,nOpcRel1,cAliasTMP,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
EndIf

RestArea( aArea )

Return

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
Static Function ReportDef(nOpcRel1,dDatIni,dDatFim,cAliasTMP)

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
Local cAliasTRB  := ''

//-- Cria novos helps
PutHelp("PTMSR51001",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)

oReport := TReport():New("TMSR510",STR0056,"TMR510", {|oReport| ReportPrint(oReport,cAliasTMP,@cAliasTRB,nOpcRel1,dDatIni,dDatFim)},STR0026)
oReport:SetLandscape(.F.)
oReport:SetTotalInLine(.F.)
Pergunte("TMR510",.F.)

oFilial := TRSection():New(oReport,STR0030,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:SetLineBreak(.T.)
TRCell():New(oFilial,"CODFIL"	,"   ",STR0040,/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CODFIL") })
TRCell():New(oFilial,"CIDENT"	,"   ",STR0035,/*Picture*/,20,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CIDENT") })
TRCell():New(oFilial,"ESTENT"	,"   ",STR0036,/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_ESTENT") })

oCliente := TRSection():New(oFilial,STR0031,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCliente:SetLineBreak(.T.)
TRCell():New(oCliente,"CLIENTE"	,"   ",STR0037,PesqPict("SA1","A1_COD"),TamSx3("A1_COD")[1],/*lPixel*/,{|| (cAliasTRB)->CLIENTE  })
TRCell():New(oCliente,"LOJA"		,"   ",STR0038,PesqPict("SA1","A1_LOJA"),TamSx3("A1_LOJA")[1],/*lPixel*/,{|| (cAliasTRB)->LOJA })
TRCell():New(oCliente,"NOMECLI"	,"   ",STR0039,PesqPict("SA1","A1_NOME"),TamSx3("A1_NOME")[1],/*lPixel*/,{|| Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA,"A1_NOME") })

oItensAnt := TRSection():New(oCliente,STR0032,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAnt:lReadOnly := .T.
oItensAnt:SetLineBreak(.T.)
oItensAnt:SetLinesBefore(0)
oItensAnt:SetEdit(.F.)
TRCell():New(oItensAnt,"FILDOC"	,"   ","",PesqPict("DT6","DT6_FILDOC"),TamSx3("DT6_FILDOC")[1],/*lPixel*/,{|| (cAliasTRB)->FILDOC },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"DOC"		,"   ","",PesqPict("DT6","DT6_DOC"),TamSx3("DT6_DOC")[1],/*lPixel*/,{|| (cAliasTRB)->DOC },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"TIPFRE"	,"   ","",/*Picture*/,4,/*lPixel*/,{|| IIf((cAliasTRB)->TIPFRE == "1","CIF","FOB") })
TRCell():New(oItensAnt,"PESO"		,"   ","",PesqPict("DT6","DT6_PESO")	,TamSx3("DT6_PESO")[1],/*lPixel*/,{|| (cAliasTRB)->PESO },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"PESOM3"	,"   ","",PesqPict("DT6","DT6_PESOM3")	,TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| (cAliasTRB)->PESOM3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"ANT"		,"   ","",/*Picture*/,4/*Tamanho*/,/*lPixel*/,{|| "ANT" })
TRCell():New(oItensAnt,"VALANT1"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT1 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL1"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT2"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT2 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL2"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT3"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL3"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT4"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT4 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL4"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT5"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT5 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL5"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT6"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT6 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL6"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT7"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAL7"		,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"SOMAVAL"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT1+(cAliasTRB)->VALANT2+(cAliasTRB)->VALANT3+(cAliasTRB)->VALANT4+(cAliasTRB)->VALANT5+(cAliasTRB)->VALANT6+(cAliasTRB)->VALANT7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"SOMATOT"	,"   ","",PesqPict("DT6","DT6_VALFRE")	,TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"ESTADO"	,"   ","",PesqPict("DUY","DUY_EST")		,TamSx3("DUY_EST")[1]	,/*lPixel*/,{|| (cAliasTRB)->DUY_EST })
TRCell():New(oItensAnt,"DESCUF"	,"   ","",PesqPict("DUY","DUY_DESCRI")	,TamSx3("DUY_DESCRI")[1],/*lPixel*/,{|| (cAliasTRB)->DUY_DESCRI })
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

oItensAtu := TRSection():New(oCliente,STR0055,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAtu:lReadOnly := .T.
oItensAtu:SetLineBreak(.T.)
oItensAtu:SetLinesBefore(0)
oItensAtu:SetEdit(.F.)
TRCell():New(oItensAtu,"FILDOC"	,"   ","",PesqPict("DT6","DT6_FILDOC"),TamSx3("DT6_FILDOC")[1],/*lPixel*/,{|| (cAliasTRB)->FILDOC },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"DOC"		,"   ","",PesqPict("DT6","DT6_DOC"),TamSx3("DT6_DOC")[1],/*lPixel*/,{|| (cAliasTRB)->DOC },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"TIPFRE"	,"   ","",/*Picture*/,4,/*lPixel*/,{|| IIf((cAliasTRB)->TIPFRE == "1","CIF","FOB") })
TRCell():New(oItensAtu,"PESO"		,"   ","",PesqPict("DT6","DT6_PESO")	,TamSx3("DT6_PESO")[1],/*lPixel*/,{|| (cAliasTRB)->PESO },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"PESOM3"	,"   ","",PesqPict("DT6","DT6_PESOM3")	,TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| (cAliasTRB)->PESOM3ATU },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"ATU"		,"   ","",/*Picture*/,4/*Tamanho*/,/*lPixel*/,{|| "ATU" })
TRCell():New(oItensAtu,"VALATU1"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU1 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU1,(cAliasTRB)->VALANT1,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU2"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU2 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU2,(cAliasTRB)->VALANT2,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU3"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU3,(cAliasTRB)->VALANT3,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU4"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU4 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU4,(cAliasTRB)->VALANT4,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU5"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU5 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU5,(cAliasTRB)->VALANT5,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU6"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU6 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU6,(cAliasTRB)->VALANT6,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALATU7"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAL7"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU7,(cAliasTRB)->VALANT7,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"SOMAVAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"SOMATOT"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7 , (cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + (cAliasTRB)->VALANT7,1) },"RIGHT",,"RIGHT")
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

//--Total CIF por Cliente
//-- Linha Anterior
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_CLI_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_CLI_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_CLI_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_CLI_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_CLI_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_CLI_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_CLI_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_CLI_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_CLI_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT7"),"CIF_CLI_VALANT7_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"CIF_CLI_SOMAVAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_CLI_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU1"),"CIF_CLI_VALATU1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL1"),"CIF_CLI_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU2"),"CIF_CLI_VALATU2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL2"),"CIF_CLI_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU3"),"CIF_CLI_VALATU3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL3"),"CIF_CLI_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU4"),"CIF_CLI_VALATU4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL4"),"CIF_CLI_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU5"),"CIF_CLI_VALATU5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL5"),"CIF_CLI_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU6"),"CIF_CLI_VALATU6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL6"),"CIF_CLI_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU7"),"CIF_CLI_VALATU7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL7"),"CIF_CLI_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"CIF_CLI_SOMAVAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("SOMATOT"),"CIF_CLI_SOMATOT_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--Total FOB por Cliente
//--Linha Anterior
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_CLI_QTD_ANT" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_CLI_PESO_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_CLI_PESOM3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_CLI_VALANT1_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_CLI_VALANT2_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_CLI_VALANT3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_CLI_VALANT4_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_CLI_VALANT5_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_CLI_VALANT6_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT7"),"FOB_CLI_VALANT7_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"FOB_CLI_SOMAVAL_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_CLI_PESOM3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU1"),"FOB_CLI_VALATU1_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL1"),"FOB_CLI_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU2"),"FOB_CLI_VALATU2_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL2"),"FOB_CLI_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU3"),"FOB_CLI_VALATU3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL3"),"FOB_CLI_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU4"),"FOB_CLI_VALATU4_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL4"),"FOB_CLI_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU5"),"FOB_CLI_VALATU5_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL5"),"FOB_CLI_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU6"),"FOB_CLI_VALATU6_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL6"),"FOB_CLI_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU7"),"FOB_CLI_VALATU7_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAL7"),"FOB_CLI_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"FOB_CLI_SOMAVAL_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("SOMATOT"),"FOB_CLI_SOMATOT_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--Total Geral por Cliente sem Tipo de Frete
//--Linha Anterior
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")		,"TOTAL_CLI_QTD_ANT" 		,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")	,"TOTAL_CLI_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOTAL_CLI_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"TOTAL_CLI_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"TOTAL_CLI_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"TOTAL_CLI_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"TOTAL_CLI_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"TOTAL_CLI_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"TOTAL_CLI_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT7"),"TOTAL_CLI_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"TOTAL_CLI_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//--Linha Atual
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOTAL_CLI_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU1"),"TOTAL_CLI_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL1")	,"TOTAL_CLI_VAL1_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU2"),"TOTAL_CLI_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL2")	,"TOTAL_CLI_VAL2_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU3"),"TOTAL_CLI_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL3")	,"TOTAL_CLI_VAL3_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU4"),"TOTAL_CLI_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL4")	,"TOTAL_CLI_VAL4_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU5"),"TOTAL_CLI_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL5")	,"TOTAL_CLI_VAL5_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU6"),"TOTAL_CLI_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL6")	,"TOTAL_CLI_VAL6_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALATU7"),"TOTAL_CLI_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAL7")	,"TOTAL_CLI_VAL7_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"TOTAL_CLI_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("SOMATOT"),"TOTAL_CLI_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--Total CIF por Filial
//-- Linha Anterior
oTotFil := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_FIL_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_FIL_PESO_ANT"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_FIL_PESOM3_ANT"	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_FIL_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_FIL_VALANT2_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_FIL_VALANT3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_FIL_VALANT4_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_FIL_VALANT5_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_FIL_VALANT6_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT7"),"CIF_FIL_VALANT7_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"CIF_FIL_SOMAVAL_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotFil := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_FIL_PESOM3_ATU"	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU1"),"CIF_FIL_VALATU1_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL1"),"CIF_FIL_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU2"),"CIF_FIL_VALATU2_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL2"),"CIF_FIL_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU3"),"CIF_FIL_VALATU3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL3"),"CIF_FIL_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU4"),"CIF_FIL_VALATU4_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL4"),"CIF_FIL_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU5"),"CIF_FIL_VALATU5_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL5"),"CIF_FIL_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU6"),"CIF_FIL_VALATU6_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL6"),"CIF_FIL_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU7"),"CIF_FIL_VALATU7_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL7"),"CIF_FIL_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"CIF_FIL_SOMAVAL_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("SOMATOT"),"CIF_FIL_SOMATOT_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--Total FOB por Filial
//--Linha Anterior
oTotFil := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_FIL_QTD_ANT" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_FIL_PESO_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_FIL_PESOM3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_FIL_VALANT1_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_FIL_VALANT2_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_FIL_VALANT3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_FIL_VALANT4_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_FIL_VALANT5_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_FIL_VALANT6_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT7"),"FOB_FIL_VALANT7_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"FOB_FIL_SOMAVAL_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotFil := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_FIL_PESOM3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU1"),"FOB_FIL_VALATU1_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL1"),"FOB_FIL_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU2"),"FOB_FIL_VALATU2_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL2"),"FOB_FIL_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU3"),"FOB_FIL_VALATU3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL3"),"FOB_FIL_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU4"),"FOB_FIL_VALATU4_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL4"),"FOB_FIL_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU5"),"FOB_FIL_VALATU5_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL5"),"FOB_FIL_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU6"),"FOB_FIL_VALATU6_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL6"),"FOB_FIL_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU7"),"FOB_FIL_VALATU7_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("VAL7"),"FOB_FIL_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"FOB_FIL_SOMAVAL_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotFil := TRFunction():New(oItensAtu:Cell("SOMATOT"),"FOB_FIL_SOMATOT_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--Total Geral por Filial sem Tipo de Frete
//--Linha Anterior
oTotFil := TRFunction():New(oItensAnt:Cell("DOC")		,"TOTAL_FIL_QTD_ANT" 		,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("PESO")	,"TOTAL_FIL_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOTAL_FIL_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT1"),"TOTAL_FIL_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT2"),"TOTAL_FIL_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT3"),"TOTAL_FIL_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT4"),"TOTAL_FIL_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT5"),"TOTAL_FIL_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT6"),"TOTAL_FIL_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("VALANT7"),"TOTAL_FIL_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"TOTAL_FIL_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//--Linha Atual
oTotFil := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOTAL_FIL_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU1"),"TOTAL_FIL_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL1")	,"TOTAL_FIL_VAL1_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU2"),"TOTAL_FIL_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL2")	,"TOTAL_FIL_VAL2_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU3"),"TOTAL_FIL_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL3")	,"TOTAL_FIL_VAL3_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU4"),"TOTAL_FIL_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL4")	,"TOTAL_FIL_VAL4_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU5"),"TOTAL_FIL_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL5")	,"TOTAL_FIL_VAL5_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU6"),"TOTAL_FIL_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL6")	,"TOTAL_FIL_VAL6_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VALATU7"),"TOTAL_FIL_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("VAL7")	,"TOTAL_FIL_VAL7_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"TOTAL_FIL_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotFil := TRFunction():New(oItensAtu:Cell("SOMATOT"),"TOTAL_FIL_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--Total Geral Empresa - CIF
//-- Linha Anterior
oTotGeral := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_GER_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_GER_PESO_ANT"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_GER_PESOM3_ANT"	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_GER_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_GER_VALANT2_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_GER_VALANT3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_GER_VALANT4_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_GER_VALANT5_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_GER_VALANT6_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT7"),"CIF_GER_VALANT7_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"CIF_GER_SOMAVAL_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotGeral := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_GER_PESOM3_ATU"	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU1"),"CIF_GER_VALATU1_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL1"),"CIF_GER_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU2"),"CIF_GER_VALATU2_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL2"),"CIF_GER_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU3"),"CIF_GER_VALATU3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL3"),"CIF_GER_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU4"),"CIF_GER_VALATU4_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL4"),"CIF_GER_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU5"),"CIF_GER_VALATU5_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL5"),"CIF_GER_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU6"),"CIF_GER_VALATU6_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL6"),"CIF_GER_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU7"),"CIF_GER_VALATU7_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL7"),"CIF_GER_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"CIF_GER_SOMAVAL_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMATOT"),"CIF_GER_SOMATOT_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--Total Geral Empresa - FOB
//--Linha Anterior
oTotGeral := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_GER_QTD_ANT" ,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_GER_PESO_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_GER_PESOM3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_GER_VALANT1_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_GER_VALANT2_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_GER_VALANT3_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_GER_VALANT4_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_GER_VALANT5_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_GER_VALANT6_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT7"),"FOB_GER_VALANT7_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAnt:Cell("SOMAVAL"),"FOB_GER_SOMAVAL_ANT" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
//--Linha Atual
oTotGeral := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_GER_PESOM3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU1"),"FOB_GER_VALATU1_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL1"),"FOB_GER_VAL1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU2"),"FOB_GER_VALATU2_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL2"),"FOB_GER_VAL2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU3"),"FOB_GER_VALATU3_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL3"),"FOB_GER_VAL3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU4"),"FOB_GER_VALATU4_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL4"),"FOB_GER_VAL4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU5"),"FOB_GER_VALATU5_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL5"),"FOB_GER_VAL5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU6"),"FOB_GER_VALATU6_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL6"),"FOB_GER_VAL6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU7"),"FOB_GER_VALATU7_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL7"),"FOB_GER_VAL7_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMAVAL"),"FOB_GER_SOMAVAL_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMATOT"),"FOB_GER_SOMATOT_ATU" ,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--Total Geral Empresa sem Tipo de Frete
//--Linha Anterior
oTotGeral := TRFunction():New(oItensAnt:Cell("DOC")		,"TOTAL_GER_QTD_ANT" 		,"COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("PESO")		,"TOTAL_GER_PESO_ANT" 		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("PESOM3")	,"TOTAL_GER_PESOM3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOTAL_GER_VALANT1_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOTAL_GER_VALANT2_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOTAL_GER_VALANT3_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOTAL_GER_VALANT4_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOTAL_GER_VALANT5_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOTAL_GER_VALANT6_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("VALANT7")	,"TOTAL_GER_VALANT7_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAnt:Cell("SOMAVAL")	,"TOTAL_GER_SOMAVAL_ANT" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
//--Linha Atual
oTotGeral := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOTAL_GER_PESOM3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU1")	,"TOTAL_GER_VALATU1_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL1")		,"TOTAL_GER_VAL1_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU2")	,"TOTAL_GER_VALATU2_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL2")		,"TOTAL_GER_VAL2_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU3")	,"TOTAL_GER_VALATU3_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL3")		,"TOTAL_GER_VAL3_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU4")	,"TOTAL_GER_VALATU4_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL4")		,"TOTAL_GER_VAL4_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU5")	,"TOTAL_GER_VALATU5_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL5")		,"TOTAL_GER_VAL5_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU6")	,"TOTAL_GER_VALATU6_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL6")		,"TOTAL_GER_VAL6_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VALATU7")	,"TOTAL_GER_VALATU7_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("VAL7")		,"TOTAL_GER_VAL7_ATU"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMAVAL")	,"TOTAL_GER_SOMAVAL_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotGeral := TRFunction():New(oItensAtu:Cell("SOMATOT")	,"TOTAL_GER_SOMATOT_ATU" 	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//Esta secao e utilizada por todos os totalizadores, cliente, filial e total geral
oTotal := TRSection():New(oReport,STR0047,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTotal:SetLineBreak(.T.)
oTotal:SetEdit(.F.)
oTotal:SetHeaderPage()
oTotal:lReadOnly := .T.
TRCell():New(oTotal,"TEXTO"		,"   ","C/F/T"	,/*cPicture*/,9,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"QTD"			,"   ",STR0042	,PesqPict("DT6","DT6_QTDVOL"),TamSx3("DT6_QTDVOL")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESO"			,"   ",STR0043	,PesqPict("DT6","DT6_PESO")	,TamSx3("DT6_PESO")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESOM3"		,"   ",STR0044	,PesqPict("DT6","DT6_PESOM3")	,TamSx3("DT6_PESOM3")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"ITEM"			,"   ","Item"	,/*cPicture*/,4,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"VALANT1"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL1"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT2"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL2"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT3"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL3"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT4"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL4"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT5"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL5"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT6"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL6"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT7"		,"   ",STR0046	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAL7"			,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"SOMAVAL"		,"   ",STR0047	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"SOMATOT"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"ESTADO"		,"   ",""		,PesqPict("DUY","DUY_EST")		,TamSx3("DUY_EST")[1]	,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"DESCUF"		,"   ",""		,PesqPict("DUY","DUY_DESCRI")	,TamSx3("DUY_DESCRI")[1],/*lPixel*/,/*{|| code-block de impressao }*/)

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
Static Function ReportPrint(oReport,cAliasTMP,cAliasTRB,nOpcRel1,dDatIni,dDatFim)

Local cCliente := ''
Local cLoja    := ''
Local cFilNeg  := ''
Local lRet     := .T.
Local nPosCmp  := 0
Local cNomCmp  := ''
Local nCont    := 0
Local aComp    := {}
Local cGrpCmp  := ''
Local cTitulo  := STR0025 //"Emissao do Simulado por Filial de Negociacao/Cliente"

Default dDatIni   := dDataBase
Default dDatFim   := dDataBase

//Precisa atualizar a opcao pois apos a chamada do relatorio
//o usuario pode trocar a visao do relatorio
nOpcRel1 := mv_par01

If nOpcRel1 == 1 //-- Analitico
	cTitulo += " - " + STR0029
ElseIf nOpcRel1 == 2 //-- Cliente
	cTitulo += " - " + STR0028
ElseIf nOpcRel1 == 3 //-- Filial Negociacao
	cTitulo += " - " + STR0027
EndIf
cTitulo += STR0019 + Dtoc(dDatIni) + STR0020 + Dtoc(dDatFim)

oReport:SetTitle(cTitulo)

cAliasTRB := TMSR510Imp(,,,,,,cAliasTMP,,,,,.F.)

oReport:Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG == cParam },{ || (cAliasTRB)->FILNEG })

oReport:Section(1):Section(1):Section(1):SetParentQuery()
oReport:Section(1):Section(1):Section(1):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA == cParam },{ || (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA })

oReport:Section(1):Section(1):Section(2):SetParentQuery()
oReport:Section(1):Section(1):Section(2):SetParentFilter({ |cParam| (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA == cParam },{ || (cAliasTRB)->FILNEG+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA })

//Nao exibir Itens Anteriores e Atuais quando o relatorio
//for do Tipo Cliente ou Filial Negociacao
If nOpcRel1 == 2 .Or. nOpcRel1 == 3
	oReport:Section(1):Section(1):Section(1):Hide()
	oReport:Section(1):Section(1):Section(2):Hide()
EndIf
//Nao exibir cliente quando o relatorio for por Filial de Negociacao
If nOpcRel1 == 3
	oReport:Section(1):Section(1):Hide()
EndIf

//Trocar os dados do cabecalho quando for Analitico, porque
//utilizamos apenas um totalizador para todas as secoes
If nOpcRel1 == 1 //Analitico
	oReport:Section(2):Cell("TEXTO"):SetTitle(STR0050)
	oReport:Section(2):Cell("QTD"):SetTitle("C/F")
	oReport:Section(2):Cell("ESTADO"):SetTitle(STR0049)
	oReport:Section(2):Cell("DESCUF"):SetTitle(STR0048)
EndIf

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
//para 6 componentes, outros e totalizador
For nCont := 1 To Len(aComp)
	If nCont == 1
		oReport:Section(2):Cell("VALANT1"):SetTitle(AllTrim(aComp[nCont]))
		oReport:Section(1):Section(1):Section(1):Cell("VALANT1"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU1"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL1"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL1"):Enable()
		oReport:Section(2):Cell("VALANT1"):Enable()
		oReport:Section(2):Cell("VAL1"):Enable()
	ElseIf nCont == 2
		oReport:Section(2):Cell("VALANT2"):SetTitle(AllTrim(aComp[nCont]))
		oReport:Section(1):Section(1):Section(1):Cell("VALANT2"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU2"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL2"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL2"):Enable()
		oReport:Section(2):Cell("VALANT2"):Enable()
		oReport:Section(2):Cell("VAL2"):Enable()
	ElseIf nCont == 3
		oReport:Section(2):Cell("VALANT3"):SetTitle(AllTrim(aComp[nCont]))
		oReport:Section(1):Section(1):Section(1):Cell("VALANT3"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU3"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL3"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL3"):Enable()
		oReport:Section(2):Cell("VALANT3"):Enable()
		oReport:Section(2):Cell("VAL3"):Enable()
	ElseIf nCont == 4
		oReport:Section(2):Cell("VALANT4"):SetTitle(AllTrim(aComp[nCont]))
		oReport:Section(1):Section(1):Section(1):Cell("VALANT4"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU4"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL4"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL4"):Enable()
		oReport:Section(2):Cell("VALANT4"):Enable()
		oReport:Section(2):Cell("VAL4"):Enable()
	ElseIf nCont == 5
		oReport:Section(2):Cell("VALANT5"):SetTitle(AllTrim(aComp[nCont]))
		oReport:Section(1):Section(1):Section(1):Cell("VALANT5"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VALATU5"):Enable()
		oReport:Section(1):Section(1):Section(1):Cell("VAL5"):Enable()
		oReport:Section(1):Section(1):Section(2):Cell("VAL5"):Enable()
		oReport:Section(2):Cell("VALANT5"):Enable()
		oReport:Section(2):Cell("VAL5"):Enable()
	ElseIf nCont == 6
		oReport:Section(2):Cell("VALANT6"):SetTitle(AllTrim(aComp[nCont]))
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
		oReport:Section(1):Section(1):Finish()
		
		oReport:Section(1):Section(1):Section(1):Init()
		oReport:Section(1):Section(1):Section(2):Init()

		While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->CLIENTE == cCLiente;
														.And. (cAliasTRB)->LOJA == cLoja .And. (cAliasTRB)->FILNEG == cFilNeg
		
			//Linha Anterior, esta linha nao pode ser exibida, precisa ficar oculta
			//pois foi criado estes itens apenas para o relatorio ficar com as posicoes corretas
			oReport:Section(1):Section(1):Section(1):Cell("VAL1"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("VAL2"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("VAL3"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("VAL4"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("VAL5"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("VAL6"):Hide()
			oReport:Section(1):Section(1):Section(1):Cell("SOMATOT"):Hide()

			//Linha Atual
			oReport:Section(1):Section(1):Section(2):Cell("FILDOC"):Hide()
			oReport:Section(1):Section(1):Section(2):Cell("DOC"):Hide()
			oReport:Section(1):Section(1):Section(2):Cell("TIPFRE"):Hide()
			oReport:Section(1):Section(1):Section(2):Cell("PESO"):Hide()
			
			oReport:Section(1):Section(1):Section(1):PrintLine()
			oReport:Section(1):Section(1):Section(2):PrintLine()

			//Linha Atual
			oReport:Section(1):Section(1):Section(2):Cell("FILDOC"):Show()
			oReport:Section(1):Section(1):Section(2):Cell("DOC"):Show()
			oReport:Section(1):Section(1):Section(2):Cell("TIPFRE"):Show()
			oReport:Section(1):Section(1):Section(2):Cell("PESO"):Show()
			oReport:Section(1):Section(1):Section(2):Cell("PESOM3"):Show()
			
			(cAliasTRB)->(DbSkip())
		EndDo
		oReport:Section(1):Section(1):Section(1):Finish()
		oReport:Section(1):Section(1):Section(2):Finish()

		If nOpcRel1 = 1 .Or. nOpcRel1 = 2 //Analitico ou por Cliente
			//Imprimir o total da Secao Cliente	
			oReport:PrintText(STR0033,oReport:Row(),10) //"Total do Cliente"
			oReport:PrintText("__________________",oReport:Row(),10)
			oReport:Section(2):Init()
			
			//--Total CIF por Cliente
			//--Linha Anterior
			oReport:Section(2):Cell("TEXTO"):SetValue(STR0053)
			oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_QTD_ANT"):ReportValue())
			oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_PESO_ANT"):ReportValue())
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT7_ANT"):ReportValue())
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_SOMAVAL_ANT"):ReportValue())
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
			oReport:Section(2):Cell("TEXTO"):Hide()
			
			//--Linha Atual
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU1_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT1_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU2_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU3_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU4_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU5_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU6_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU7_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT7_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_SOMAVAL_ATU"):ReportValue())
			oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_SOMAVAL_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("QTD"):Hide()
			oReport:Section(2):Cell("PESO"):Hide()
			oReport:Section(2):PrintLine()
			oReport:Section(2):Cell("QTD"):Show()
			oReport:Section(2):Cell("PESO"):Show()
			oReport:Section(2):Cell("PESOM3"):Show()
			oReport:Section(2):Cell("TEXTO"):Show()
			
			//--Total FOB por Cliente
			//--Linha Anterior
			oReport:Section(2):Cell("TEXTO"):SetValue(STR0054)
			oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_QTD_ANT"):ReportValue())
			oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_PESO_ANT"):ReportValue())
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT7_ANT"):ReportValue())
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_SOMAVAL_ANT"):ReportValue())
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
			oReport:Section(2):Cell("TEXTO"):Hide()
			
			//--Linha Atual
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU1_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT1_ANT"):ReportValue(),1))			
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU2_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU3_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU4_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU5_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU6_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU7_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT7_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_SOMAVAL_ATU"):ReportValue())
			oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_SOMAVAL_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("QTD"):Hide()
			oReport:Section(2):Cell("PESO"):Hide()
			oReport:Section(2):PrintLine()
			oReport:Section(2):Cell("QTD"):Show()
			oReport:Section(2):Cell("PESO"):Show()
			oReport:Section(2):Cell("PESOM3"):Show()
			oReport:Section(2):Cell("TEXTO"):Show()
			
			//--Total Geral por Cliente - CIF e FOB
			//--Linha Anterior
			oReport:Section(2):Cell("TEXTO"):SetValue(STR0051)
			oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_QTD_ANT"):ReportValue())
			oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_PESO_ANT"):ReportValue())
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT7_ANT"):ReportValue())
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_SOMAVAL_ANT"):ReportValue())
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
			oReport:Section(2):Cell("TEXTO"):Hide()
			
			//--Linha Atual
			oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
			oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU1_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT1_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU2_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU3_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU4_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU5_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU6_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU7_ATU"):ReportValue())
			oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT7_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_SOMAVAL_ATU"):ReportValue())
			oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_SOMAVAL_ANT"):ReportValue(),1))
			oReport:Section(2):Cell("QTD"):Hide()
			oReport:Section(2):Cell("PESO"):Hide()
			oReport:Section(2):PrintLine()
			oReport:Section(2):Cell("QTD"):Show()
			oReport:Section(2):Cell("PESO"):Show()
			oReport:Section(2):Cell("PESOM3"):Show()
			oReport:Section(2):Cell("TEXTO"):Show()
			
			oReport:Section(2):Finish()
			//Final da Secao Cliente	
		
			//--Precisa zerar estes totalizadores apos a impressao do total por cliente	
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_QTD_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_PESO_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_VALANT7_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("CIF_CLI_SOMAVAL_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_PESOM3_ATU"):ResetReport()			
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VALATU7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_VAL7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_SOMAVAL_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("CIF_CLI_SOMATOT_ATU"):ResetReport()	
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_QTD_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_PESO_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_VALANT7_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("FOB_CLI_SOMAVAL_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_PESOM3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VALATU7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_VAL7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_SOMAVAL_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("FOB_CLI_SOMATOT_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_QTD_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_PESO_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_VALANT7_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_CLI_SOMAVAL_ANT"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_PESOM3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VALATU7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL1_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL2_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL3_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL4_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL5_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL6_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_VAL7_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_SOMAVAL_ATU"):ResetReport()
			oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_CLI_SOMATOT_ATU"):ResetReport()		
	   EndIf
	EndDo

	//Imprimir o total da Secao Filial
	oReport:PrintText(STR0034,oReport:Row(),10) //"Total da Filial de Negociacao"
	oReport:PrintText("_______________________________",oReport:Row(),10)
	oReport:Section(2):Init()
	
	//--Total CIF por Filial
	//--Linha Anterior
	oReport:Section(2):Cell("TEXTO"):SetValue(STR0053)
	oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_QTD_ANT"):ReportValue())
	oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_PESO_ANT"):ReportValue())
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_PESOM3_ANT"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT1_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT2_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT3_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT4_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT5_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT6_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT7_ANT"):ReportValue())
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_SOMAVAL_ANT"):ReportValue())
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
	oReport:Section(2):Cell("TEXTO"):Hide()
	
	//--Linha Atual
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_PESOM3_ATU"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU1_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT1_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU2_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT2_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU3_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT3_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU4_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT4_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU5_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT5_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU6_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT6_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU7_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT7_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_SOMAVAL_ATU"):ReportValue())
	oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_SOMAVAL_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("QTD"):Hide()
	oReport:Section(2):Cell("PESO"):Hide()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Cell("QTD"):Show()
	oReport:Section(2):Cell("PESO"):Show()
	oReport:Section(2):Cell("PESOM3"):Show()
	oReport:Section(2):Cell("TEXTO"):Show()
	
	//--Total FOB por Filial
	//--Linha Anterior
	oReport:Section(2):Cell("TEXTO"):SetValue(STR0054)
	oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_QTD_ANT"):ReportValue())
	oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_PESO_ANT"):ReportValue())
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_PESOM3_ANT"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT1_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT2_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT3_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT4_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT5_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT6_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT7_ANT"):ReportValue())
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_SOMAVAL_ANT"):ReportValue())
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
	oReport:Section(2):Cell("TEXTO"):Hide()
	
	//--Linha Atual
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_PESOM3_ATU"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU1_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT1_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU2_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT2_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU3_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT3_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU4_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT4_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU5_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT5_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU6_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT6_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU7_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT7_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_SOMAVAL_ATU"):ReportValue())
	oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_SOMAVAL_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("QTD"):Hide()
	oReport:Section(2):Cell("PESO"):Hide()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Cell("QTD"):Show()
	oReport:Section(2):Cell("PESO"):Show()
	oReport:Section(2):Cell("PESOM3"):Show()
	oReport:Section(2):Cell("TEXTO"):Show()
	
	//--Total Geral por Filial - CIF e FOB
	//--Linha Anterior
	oReport:Section(2):Cell("TEXTO"):SetValue(STR0051)
	oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_QTD_ANT"):ReportValue())
	oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_PESO_ANT"):ReportValue())
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_PESOM3_ANT"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT1_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT2_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT3_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT4_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT5_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT6_ANT"):ReportValue())
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT7_ANT"):ReportValue())
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_SOMAVAL_ANT"):ReportValue())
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
	oReport:Section(2):Cell("TEXTO"):Hide()
	
	//--Linha Atual
	oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_PESOM3_ATU"):ReportValue())
	oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
	oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU1_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT1_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU2_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT2_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU3_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT3_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU4_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT4_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU5_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT5_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU6_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT6_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU7_ATU"):ReportValue())
	oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT7_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_SOMAVAL_ATU"):ReportValue())
	oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_SOMAVAL_ANT"):ReportValue(),1))
	oReport:Section(2):Cell("QTD"):Hide()
	oReport:Section(2):Cell("PESO"):Hide()
	oReport:Section(2):PrintLine()
	oReport:Section(2):Cell("QTD"):Show()
	oReport:Section(2):Cell("PESO"):Show()
	oReport:Section(2):Cell("PESOM3"):Show()
	oReport:Section(2):Cell("TEXTO"):Show()
	
	oReport:Section(2):Finish()
	
	//--Precisa zerar estes totalizadores apos a impressao do total por filial
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_QTD_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_PESO_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_PESOM3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT1_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT2_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT4_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT5_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT6_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_VALANT7_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("CIF_FIL_SOMAVAL_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_PESOM3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VALATU7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_VAL7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_SOMAVAL_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("CIF_FIL_SOMATOT_ATU"):ResetReport()	
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_QTD_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_PESO_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_PESOM3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT1_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT2_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT4_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT5_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT6_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_VALANT7_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("FOB_FIL_SOMAVAL_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_PESOM3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VALATU7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_VAL7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_SOMAVAL_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("FOB_FIL_SOMATOT_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_QTD_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_PESO_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_PESOM3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT1_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT2_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT3_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT4_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT5_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT6_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_VALANT7_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_FIL_SOMAVAL_ANT"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_PESOM3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VALATU7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL1_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL2_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL3_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL4_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL5_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL6_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_VAL7_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_SOMAVAL_ATU"):ResetReport()
	oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_FIL_SOMATOT_ATU"):ResetReport()
EndDo

//Imprimir o Total Geral Empresa, no final do relatorio
oReport:PrintText(STR0041,oReport:Row(),10) //"Total Geral Empresa"
oReport:PrintText("_____________________",oReport:Row(),10)
oReport:Section(2):Init()
	
//--Total CIF - Geral Empresa
//--Linha Anterior
oReport:Section(2):Cell("TEXTO"):SetValue(STR0053)
oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_QTD_ANT"):ReportValue())
oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_PESO_ANT"):ReportValue())
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_PESOM3_ANT"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT1_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT2_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT3_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT4_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT5_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT6_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT7_ANT"):ReportValue())
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_SOMAVAL_ANT"):ReportValue())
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
oReport:Section(2):Cell("TEXTO"):Hide()
//--Linha Atual
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_PESOM3_ATU"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU1_ATU"):ReportValue())
oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU2_ATU"):ReportValue())
oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU3_ATU"):ReportValue())
oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU4_ATU"):ReportValue())
oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU5_ATU"):ReportValue())
oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU6_ATU"):ReportValue())
oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU7_ATU"):ReportValue())
oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_VALANT7_ANT"):ReportValue(),1))
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_SOMAVAL_ATU"):ReportValue())
oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("CIF_GER_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("CIF_GER_SOMAVAL_ANT"):ReportValue(),1))
oReport:Section(2):Cell("QTD"):Hide()
oReport:Section(2):Cell("PESO"):Hide()
oReport:Section(2):PrintLine()
oReport:Section(2):Cell("QTD"):Show()
oReport:Section(2):Cell("PESO"):Show()
oReport:Section(2):Cell("PESOM3"):Show()
oReport:Section(2):Cell("TEXTO"):Show()
	
//--Total FOB - Geral Empresa
//--Linha Anterior
oReport:Section(2):Cell("TEXTO"):SetValue(STR0054)
oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_QTD_ANT"):ReportValue())
oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_PESO_ANT"):ReportValue())
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_PESOM3_ANT"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT1_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT2_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT3_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT4_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT5_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT6_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT7_ANT"):ReportValue())
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_SOMAVAL_ANT"):ReportValue())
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
oReport:Section(2):Cell("TEXTO"):Hide()
//--Linha Atual
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_PESOM3_ATU"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU1_ATU"):ReportValue())
oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU2_ATU"):ReportValue())
oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU3_ATU"):ReportValue())
oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU4_ATU"):ReportValue())
oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU5_ATU"):ReportValue())
oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU6_ATU"):ReportValue())
oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU7_ATU"):ReportValue())
oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_VALANT7_ANT"):ReportValue(),1))
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_SOMAVAL_ATU"):ReportValue())
oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("FOB_GER_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("FOB_GER_SOMAVAL_ANT"):ReportValue(),1))
oReport:Section(2):Cell("QTD"):Hide()
oReport:Section(2):Cell("PESO"):Hide()
oReport:Section(2):PrintLine()
oReport:Section(2):Cell("QTD"):Show()
oReport:Section(2):Cell("PESO"):Show()
oReport:Section(2):Cell("PESOM3"):Show()
oReport:Section(2):Cell("TEXTO"):Show()
	
//--Total Geral Empresa - CIF e FOB
//--Linha Anterior
oReport:Section(2):Cell("TEXTO"):SetValue(STR0051)
oReport:Section(2):Cell("QTD"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_QTD_ANT"):ReportValue())
oReport:Section(2):Cell("PESO"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_PESO_ANT"):ReportValue())
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_PESOM3_ANT"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0045)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT1_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT2_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT3_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT4_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT5_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT6_ANT"):ReportValue())
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT7_ANT"):ReportValue())
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_SOMAVAL_ANT"):ReportValue())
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
oReport:Section(2):Cell("TEXTO"):Hide()
//--Linha Atual
oReport:Section(2):Cell("PESOM3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_PESOM3_ATU"):ReportValue())
oReport:Section(2):Cell("ITEM"):SetValue(STR0052)
oReport:Section(2):Cell("VALANT1"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU1_ATU"):ReportValue())
oReport:Section(2):Cell("VAL1"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU1_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT2"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU2_ATU"):ReportValue())
oReport:Section(2):Cell("VAL2"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU2_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT3"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU3_ATU"):ReportValue())
oReport:Section(2):Cell("VAL3"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU3_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT4"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU4_ATU"):ReportValue())
oReport:Section(2):Cell("VAL4"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU4_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT5"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU5_ATU"):ReportValue())
oReport:Section(2):Cell("VAL5"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU5_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT6"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU6_ATU"):ReportValue())
oReport:Section(2):Cell("VAL6"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU6_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(2):Cell("VALANT7"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU7_ATU"):ReportValue())
oReport:Section(2):Cell("VAL7"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_VALATU7_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_VALANT7_ANT"):ReportValue(),1))
oReport:Section(2):Cell("SOMAVAL"):SetValue(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_SOMAVAL_ATU"):ReportValue())
oReport:Section(2):Cell("SOMATOT"):SetValue(TMSR510Var(oReport:Section(1):Section(1):Section(2):GetFunction("TOTAL_GER_SOMAVAL_ATU"):ReportValue(),oReport:Section(1):Section(1):Section(1):GetFunction("TOTAL_GER_SOMAVAL_ANT"):ReportValue(),1))
oReport:Section(2):Cell("QTD"):Hide()
oReport:Section(2):Cell("PESO"):Hide()
oReport:Section(2):PrintLine()
oReport:Section(2):Cell("QTD"):Show()
oReport:Section(2):Cell("PESO"):Show()
oReport:Section(2):Cell("PESOM3"):Show()
oReport:Section(2):Cell("TEXTO"):Show()

oReport:Section(2):Finish()

oReport:SetMeter((cAliasTRB)->(LastRec()))

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TMSR510R3³ Autor ³Valdemar Roberto       ³ Data ³17.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado por Filial de Negociacao e Cliente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR510                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao de Transporte                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR510R3(aReturn,Wnrel,nOpcRel1,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)

Local Titulo   := STR0001 //"Emissao do Simulado por Filial de Negociacao/Cliente"
Local cString  := "DT6"
Local cDesc1   := STR0002 //"Este programa ira imprimir o simulado por filial de"
Local cDesc2   := STR0003 //"negociacao e cliente."
Local cDesc3   := ""
Local Tamanho  := "G"

Private nLastKey  := 0     
Private cNomeProg := "TMSR510"
Private Li        := 80
Private m_pag     := 1
Private lEnd      := .F.
Private cPerg     := "TMR510"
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
PutHelp("PTMSR51001",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTrb)
	Help("",1,"TMSR51001") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If nOpcRel1 == 1 //-- Analitico
	Titulo += " - " + STR0018
ElseIf nOpcRel1 == 2 //-- Cliente
	Titulo += " - " + STR0017
ElseIf nOpcRel1 == 3 //-- Filial Negociacao
	Titulo += " - " + STR0016
EndIf

Titulo += STR0019 + Dtoc(dDatIni) + STR0020 + Dtoc(dDatFim)
Titulo += STR0021 + cTabela
Titulo += STR0022 + cTipo
Titulo += STR0023 + cCodPro
Titulo += STR0024 + cServic

RptStatus({|lEnd| TMSR510Imp(@lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1)},Titulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR510Imp³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR510Imp                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR510                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR510Imp(lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1,lPrint)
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
Local lRet      := .T.
Local aTotCli   := {}
Local aTotFil   := {}
Local aTotGer   := {}
Local aTotWrk   := {}

Default lPrint := .T.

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

cQuery    += " ORDER BY FILNEG,CLIENTE,LOJA,FILDOC,DOC,SERIE"
	
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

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

// Simulado por Filial de Debito e Cliente
//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//              -------Peso--------
//Documento C/F --Real--- -Cubado--     ----Frete Peso----- ----Frete Valor---- -------Taxas------- -------TGR--------- ------Pedagio------ ------Suframa------ ------Outros------- -------Total------- ----Calculado Ate-----
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//	          Filial Negociacao : 99 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA AA
//              Cliente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
//AA 999999  A  99.999,99 99.999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        AA AAAAAAAAAAAAAAAAAAA
//                                  Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9
//AA 999999  A  99.999,99 99.999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        AA AAAAAAAAAAAAAAAAAAA
//                                  Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9
//              Total do Cliente
//CIF   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOTAL 999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//           Total da Filial de Negociacao
//CIF   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOTAL 999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//        Total Geral Empresa
//CIF   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB   999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOTAL 999999  9.999.999 9.999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99
//                                  Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

//-- Inicializa totalizadores
aTotGer := Array(3,20)
aEval(aTotGer,{|x| aFill(x,0)})	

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
	aTotFil := Array(3,20)
	aEval(aTotFil,{|x| aFill(x,0)})	
	
	cFilNeg := (cAliasQry)->FILNEG
	If Li > 60
		Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	SM0->(DbSetOrder(1))
	SM0->(MsSeek(cEmpAnt + cFilNeg))
	@ Li,011 PSAY STR0016 //-- Filial Negociacao
	@ Li,029 PSAY ":"
	@ Li,031 PSAY SM0->M0_CODFIL
	@ Li,034 PSAY SM0->M0_CIDENT
	@ Li,065 PSAY SM0->M0_ESTENT
	Li ++
	While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->FILNEG == cFilNeg //-- Quebra de Filial de Negociacao
		aTotCli := Array(3,20)
		aEval(aTotCli,{|x| aFill(x,0)})	
		
		cCodCli := (cAliasQry)->CLIENTE
		cLojCli := (cAliasQry)->LOJA
		If nOpcRel1 == 1 .Or. nOpcRel1 == 2 //-- Se tipo de impressao for analitico ou Cliente
			If Li > 60
				Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			@ Li,014 PSAY STR0017 //-- Cliente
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
   	EndIf
		While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->(FILNEG + CLIENTE + LOJA) == cFilNeg + cCodCli + cLojCli //-- Quebra de Cliente
			If nOpcRel1 == 1 //-- Se tipo de impressao for analitico
				If Li > 60
					Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				EndIf
				//-- Linha Anterior
				@ Li,000 PSAY (cAliasQry)->FILDOC
				@ Li,003 PSAY (cAliasQry)->DOC
				@ Li,011 PSAY Iif((cAliasQry)->TIPFRE == '1','C','F')
				@ Li,014 PSAY (cAliasQry)->PESO Picture "@E 99,999.99"
				@ Li,024 PSAY (cAliasQry)->PESOM3 Picture "@E 99,999.99"
				@ Li,034 PSAY STR0009 //-- Ant
				@ Li,038 PSAY (cAliasQry)->VALANT1 Picture "@E 9,999,999.99"
				@ Li,058 PSAY (cAliasQry)->VALANT2 Picture "@E 9,999,999.99"
				@ Li,078 PSAY (cAliasQry)->VALANT3 Picture "@E 9,999,999.99"
				@ Li,098 PSAY (cAliasQry)->VALANT4 Picture "@E 9,999,999.99"
				@ Li,118 PSAY (cAliasQry)->VALANT5 Picture "@E 9,999,999.99"
				@ Li,138 PSAY (cAliasQry)->VALANT6 Picture "@E 9,999,999.99"
				@ Li,158 PSAY (cAliasQry)->VALANT7 Picture "@E 9,999,999.99"
				nFreAnt := ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + (cAliasQry)->VALANT4 + ;
								(cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + (cAliasQry)->VALANT7)
				@ Li,178 PSAY nFreAnt Picture "@E 9,999,999.99"
				@ Li,198 PSAY (cAliasQry)->DUY_EST
				@ Li,201 PSAY Padl((cAliasQry)->DUY_DESCRI,19)
				Li ++
				//-- Linha Atual
				If (cAliasQry)->PESOM3ATU > 0 
					@ Li,024 PSAY (cAliasQry)->PESOM3ATU Picture "@E 99,999.99"
				EndIf
				@ Li,034 PSAY STR0010 //-- Atu
				@ Li,038 PSAY (cAliasQry)->VALATU1 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU1,(cAliasQry)->VALANT1,1)
				@ Li,051 PSAY nValWrk Picture "@E 9999.9"
				@ Li,058 PSAY (cAliasQry)->VALATU2 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU2,(cAliasQry)->VALANT2,1)
				@ Li,071 PSAY nValWrk Picture "@E 9999.9"
				@ Li,078 PSAY (cAliasQry)->VALATU3 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU3,(cAliasQry)->VALANT3,1)
				@ Li,091 PSAY nValWrk Picture "@E 9999.9"
				@ Li,098 PSAY (cAliasQry)->VALATU4 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU4,(cAliasQry)->VALANT4,1)
				@ Li,111 PSAY nValWrk Picture "@E 9999.9"
				@ Li,118 PSAY (cAliasQry)->VALATU5 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU5,(cAliasQry)->VALANT5,1)
				@ Li,131 PSAY nValWrk Picture "@E 9999.9"
				@ Li,138 PSAY (cAliasQry)->VALATU6 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU6,(cAliasQry)->VALANT6,1)
				@ Li,151 PSAY nValWrk Picture "@E 9999.9"
				@ Li,158 PSAY (cAliasQry)->VALATU7 Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var((cAliasQry)->VALATU7,(cAliasQry)->VALANT7,1)
				@ Li,171 PSAY nValWrk Picture "@E 9999.9"
				nFreAtu := ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + (cAliasQry)->VALATU4 + ;
								(cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + (cAliasQry)->VALATU7)
				@ Li,178 PSAY nFreAtu Picture "@E 9,999,999.99"
				nValWrk := TMSR510Var(nFreAtu,nFreAnt,1)
				@ Li,191 PSAY nValWrk Picture "@E 9999.9"
				Li ++
			EndIf
			//-- Acumula para o total do cliente
			If (cAliasQry)->TIPFRE == "1" //-- CIF
				aTotCli[1,1]  += 1
				aTotCli[1,2]  += (cAliasQry)->PESO
				aTotCli[1,3]  += (cAliasQry)->PESOM3
				aTotCli[1,4]  += (cAliasQry)->VALANT1
				aTotCli[1,5]  += (cAliasQry)->VALANT2
				aTotCli[1,6]  += (cAliasQry)->VALANT3
				aTotCli[1,7]  += (cAliasQry)->VALANT4
				aTotCli[1,8]  += (cAliasQry)->VALANT5
				aTotCli[1,9]  += (cAliasQry)->VALANT6
				aTotCli[1,10] += (cAliasQry)->VALANT7
				aTotCli[1,11] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										 (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										 (cAliasQry)->VALANT7)
				aTotCli[1,12] += (cAliasQry)->VALATU1
				aTotCli[1,13] += (cAliasQry)->VALATU2
				aTotCli[1,14] += (cAliasQry)->VALATU3
				aTotCli[1,15] += (cAliasQry)->VALATU4
				aTotCli[1,16] += (cAliasQry)->VALATU5
				aTotCli[1,17] += (cAliasQry)->VALATU6
				aTotCli[1,18] += (cAliasQry)->VALATU7
				aTotCli[1,19] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
										 (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
										 (cAliasQry)->VALATU7)
				aTotCli[1,20] += (cAliasQry)->PESOM3ATU										 
			Else //-- FOB
				aTotCli[2,1]  += 1
				aTotCli[2,2]  += (cAliasQry)->PESO
				aTotCli[2,3]  += (cAliasQry)->PESOM3
				aTotCli[2,4]  += (cAliasQry)->VALANT1
				aTotCli[2,5]  += (cAliasQry)->VALANT2
				aTotCli[2,6]  += (cAliasQry)->VALANT3
				aTotCli[2,7]  += (cAliasQry)->VALANT4
				aTotCli[2,8]  += (cAliasQry)->VALANT5
				aTotCli[2,9]  += (cAliasQry)->VALANT6
				aTotCli[2,10] += (cAliasQry)->VALANT7
				aTotCli[2,11] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										 (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										 (cAliasQry)->VALANT7)
				aTotCli[2,12] += (cAliasQry)->VALATU1
				aTotCli[2,13] += (cAliasQry)->VALATU2
				aTotCli[2,14] += (cAliasQry)->VALATU3
				aTotCli[2,15] += (cAliasQry)->VALATU4
				aTotCli[2,16] += (cAliasQry)->VALATU5
				aTotCli[2,17] += (cAliasQry)->VALATU6
				aTotCli[2,18] += (cAliasQry)->VALATU7
				aTotCli[2,19] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
										 (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
										 (cAliasQry)->VALATU7)
				aTotCli[2,20] += (cAliasQry)->PESOM3ATU										 
			EndIF
			aTotCli[3,1]  += 1
			aTotCli[3,2]  += (cAliasQry)->PESO
			aTotCli[3,3]  += (cAliasQry)->PESOM3
			aTotCli[3,4]  += (cAliasQry)->VALANT1
			aTotCli[3,5]  += (cAliasQry)->VALANT2
			aTotCli[3,6]  += (cAliasQry)->VALANT3
			aTotCli[3,7]  += (cAliasQry)->VALANT4
			aTotCli[3,8]  += (cAliasQry)->VALANT5
			aTotCli[3,9]  += (cAliasQry)->VALANT6
			aTotCli[3,10] += (cAliasQry)->VALANT7
			aTotCli[3,11] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
									 (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
									 (cAliasQry)->VALANT7)
			aTotCli[3,12] += (cAliasQry)->VALATU1
			aTotCli[3,13] += (cAliasQry)->VALATU2
			aTotCli[3,14] += (cAliasQry)->VALATU3
			aTotCli[3,15] += (cAliasQry)->VALATU4
			aTotCli[3,16] += (cAliasQry)->VALATU5
			aTotCli[3,17] += (cAliasQry)->VALATU6
			aTotCli[3,18] += (cAliasQry)->VALATU7
			aTotCli[3,19] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
									 (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
									 (cAliasQry)->VALATU7)
			aTotCli[3,20] += (cAliasQry)->PESOM3ATU									 
			(cAliasQry)->(DbSkip())
		EndDo
		If nOpcRel1 == 1 .Or. nOpcRel1 == 2 //-- Se tipo de impressao for analitico ou Cliente
			If Li > 60
				Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			@ Li,014 PSAY STR0012 //-- Total do Cliente
			Li ++
			aTotWrk := aClone(aTotCli)
			TMSR510Sub(aTotWrk,.T.)
		EndIf
		For nCont1 := 1 To Len(aTotFil) 
			For nCont2 := 1 To Len(aTotFil[nCont1])  
				aTotFil[nCont1,nCont2] += aTotCli[nCont1,nCont2]
			Next nCont2
		Next nCont1
	EndDo
	If Li > 60
		Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	@ Li,011 PSAY STR0014 //-- Total da Filial de Negociacao
	Li ++
	aTotWrk := aClone(aTotFil)
	TMSR510Sub(aTotWrk,.T.)
	For nCont1 := 1 To Len(aTotGer) 
		For nCont2 := 1 To Len(aTotGer[nCont1])
			aTotGer[nCont1,nCont2] += aTotFil[nCont1,nCont2]
		Next nCont2
	Next nCont1
EndDo

If Li > 56
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
Li ++
Li ++
Li ++
Li ++
Li ++
@ Li,008 PSAY STR0015 //-- Total Geral Empresa
Li ++
aTotWrk := aClone(aTotGer)
TMSR510Sub(aTotWrk,.F.)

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
±±³Fun‡…o    ³TMSR510Sub³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os Sub-Totais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR510Sub                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR510                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR510Sub(aTotWrk,lSepLin)

Default aTotWrk := {}
Default lSepLin := .T.

//-- CIF
//-- Linha Anterior
@ Li,000 PSAY "CIF"
@ Li,006 PSAY aTotWrk[1,1] Picture "@E 999,999"
@ Li,014 PSAY Int(aTotWrk[1,2]) Picture "@E 9,999,999"
@ Li,024 PSAY Int(aTotWrk[1,3]) Picture "@E 9,999,999"
@ Li,034 PSAY STR0009 //-- Ant
@ Li,038 PSAY Int(aTotWrk[1,4]) Picture "@E 9999,999,999"
@ Li,058 PSAY Int(aTotWrk[1,5]) Picture "@E 9999,999,999"
@ Li,078 PSAY Int(aTotWrk[1,6]) Picture "@E 9999,999,999"
@ Li,098 PSAY Int(aTotWrk[1,7]) Picture "@E 9999,999,999"
@ Li,118 PSAY Int(aTotWrk[1,8]) Picture "@E 9999,999,999"
@ Li,138 PSAY Int(aTotWrk[1,9]) Picture "@E 9999,999,999"
@ Li,158 PSAY Int(aTotWrk[1,10]) Picture "@E 9999,999,999"
@ Li,178 PSAY aTotWrk[1,11] Picture "@E 9999,999,999.99"
Li ++
//-- Linha Atual
If Int(aTotWrk[1,20]) > 0
	@ Li,024 PSAY Int(aTotWrk[1,20]) Picture "@E 9,999,999"
EndIf	
@ Li,034 PSAY STR0010 //-- Atu
@ Li,038 PSAY Int(aTotWrk[1,12]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,12],aTotWrk[1,4],1)
@ Li,051 PSAY nValWrk Picture "@E 9999.9"
@ Li,058 PSAY Int(aTotWrk[1,13]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,13],aTotWrk[1,5],1)
@ Li,071 PSAY nValWrk Picture "@E 9999.9"
@ Li,078 PSAY Int(aTotWrk[1,14]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,14],aTotWrk[1,6],1)
@ Li,091 PSAY nValWrk Picture "@E 9999.9"
@ Li,098 PSAY Int(aTotWrk[1,15]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,15],aTotWrk[1,7],1)
@ Li,111 PSAY nValWrk Picture "@E 9999.9"
@ Li,118 PSAY Int(aTotWrk[1,16]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,16],aTotWrk[1,8],1)
@ Li,131 PSAY nValWrk Picture "@E 9999.9"
@ Li,138 PSAY Int(aTotWrk[1,17]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,17],aTotWrk[1,9],1)
@ Li,151 PSAY nValWrk Picture "@E 9999.9"
@ Li,158 PSAY Int(aTotWrk[1,18]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,18],aTotWrk[1,10],1)
@ Li,171 PSAY nValWrk Picture "@E 9999.9"
@ Li,178 PSAY aTotWrk[1,19] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[1,19],aTotWrk[1,11],1)
@ Li,194 PSAY nValWrk Picture "@E 9999.9"
Li ++

//-- FOB
//-- Linha Anterior
@ Li,000 PSAY "FOB"
@ Li,006 PSAY aTotWrk[2,1] Picture "@E 999,999"
@ Li,014 PSAY Int(aTotWrk[2,2]) Picture "@E 9,999,999"
@ Li,024 PSAY Int(aTotWrk[2,3]) Picture "@E 9,999,999"
@ Li,034 PSAY STR0009 //-- Ant
@ Li,038 PSAY Int(aTotWrk[2,4]) Picture "@E 9999,999,999"
@ Li,058 PSAY Int(aTotWrk[2,5]) Picture "@E 9999,999,999"
@ Li,078 PSAY Int(aTotWrk[2,6]) Picture "@E 9999,999,999"
@ Li,098 PSAY Int(aTotWrk[2,7]) Picture "@E 9999,999,999"
@ Li,118 PSAY Int(aTotWrk[2,8]) Picture "@E 9999,999,999"
@ Li,138 PSAY Int(aTotWrk[2,9]) Picture "@E 9999,999,999"
@ Li,158 PSAY Int(aTotWrk[2,10]) Picture "@E 9999,999,999"
@ Li,178 PSAY aTotWrk[2,11] Picture "@E 9999,999,999.99"
Li ++
//-- Linha Atual
If Int(aTotWrk[2,20]) > 0
	@ Li,024 PSAY Int(aTotWrk[2,20]) Picture "@E 9,999,999"
EndIf	
@ Li,034 PSAY STR0010 //-- Atu
@ Li,038 PSAY Int(aTotWrk[2,12]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,12],aTotWrk[2,4],1)
@ Li,051 PSAY nValWrk Picture "@E 9999.9"
@ Li,058 PSAY Int(aTotWrk[2,13]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,13],aTotWrk[2,5],1)
@ Li,071 PSAY nValWrk Picture "@E 9999.9"
@ Li,078 PSAY Int(aTotWrk[2,14]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,14],aTotWrk[2,6],1)
@ Li,091 PSAY nValWrk Picture "@E 9999.9"
@ Li,098 PSAY Int(aTotWrk[2,15]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,15],aTotWrk[2,7],1)
@ Li,111 PSAY nValWrk Picture "@E 9999.9"
@ Li,118 PSAY Int(aTotWrk[2,16]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,16],aTotWrk[2,8],1)
@ Li,131 PSAY nValWrk Picture "@E 9999.9"
@ Li,138 PSAY Int(aTotWrk[2,17]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,17],aTotWrk[2,9],1)
@ Li,151 PSAY nValWrk Picture "@E 9999.9"
@ Li,158 PSAY Int(aTotWrk[2,18]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[2,18],aTotWrk[2,10],1)
@ Li,171 PSAY nValWrk Picture "@E 9999.9"
@ Li,178 PSAY aTotWrk[2,19] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[2,19],aTotWrk[2,11],1)
@ Li,194 PSAY nValWrk Picture "@E 9999.9"
Li ++

//-- TOTAL
//-- Linha Anterior
@ Li,000 PSAY STR0013 //-- TOTAL
@ Li,006 PSAY aTotWrk[3,1] Picture "@E 999,999"
@ Li,014 PSAY Int(aTotWrk[3,2]) Picture "@E 9,999,999"
@ Li,024 PSAY Int(aTotWrk[3,3]) Picture "@E 9,999,999"
@ Li,034 PSAY STR0009 //-- Ant
@ Li,038 PSAY Int(aTotWrk[3,4]) Picture "@E 9999,999,999"
@ Li,058 PSAY Int(aTotWrk[3,5]) Picture "@E 9999,999,999"
@ Li,078 PSAY Int(aTotWrk[3,6]) Picture "@E 9999,999,999"
@ Li,098 PSAY Int(aTotWrk[3,7]) Picture "@E 9999,999,999"
@ Li,118 PSAY Int(aTotWrk[3,8]) Picture "@E 9999,999,999"
@ Li,138 PSAY Int(aTotWrk[3,9]) Picture "@E 9999,999,999"
@ Li,158 PSAY Int(aTotWrk[3,10]) Picture "@E 9999,999,999"
@ Li,178 PSAY aTotWrk[3,11] Picture "@E 9999,999,999.99"
Li ++
//-- Linha Atual
If Int(aTotWrk[3,20]) > 0
	@ Li,024 PSAY Int(aTotWrk[3,20]) Picture "@E 9,999,999"
EndIf
@ Li,034 PSAY STR0010 //-- Atu
@ Li,038 PSAY Int(aTotWrk[3,12]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,12],aTotWrk[3,4],1)
@ Li,051 PSAY nValWrk Picture "@E 9999.9"
@ Li,058 PSAY Int(aTotWrk[3,13]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,13],aTotWrk[3,5],1) 
@ Li,071 PSAY nValWrk Picture "@E 9999.9"
@ Li,078 PSAY Int(aTotWrk[3,14]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,14],aTotWrk[3,6],1)
@ Li,091 PSAY nValWrk Picture "@E 9999.9"
@ Li,098 PSAY Int(aTotWrk[3,15]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,15],aTotWrk[3,7],1)
@ Li,111 PSAY nValWrk Picture "@E 9999.9"
@ Li,118 PSAY Int(aTotWrk[3,16]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,16],aTotWrk[3,8],1)
@ Li,131 PSAY nValWrk Picture "@E 9999.9"
@ Li,138 PSAY Int(aTotWrk[3,17]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,17],aTotWrk[3,9],1)
@ Li,151 PSAY nValWrk Picture "@E 9999.9"
@ Li,158 PSAY Int(aTotWrk[3,18]) Picture "@E 9999,999,999"
nValWrk := TMSR510Var(aTotWrk[3,18],aTotWrk[3,10],1)
@ Li,171 PSAY nValWrk Picture "@E 9999.9"
@ Li,178 PSAY aTotWrk[3,19] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[3,19],aTotWrk[3,11],1)
@ Li,194 PSAY nValWrk Picture "@E 9999.9"
Li ++

If lSepLin
	@ Li,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
	Li ++
Else
	Li ++
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR510Var³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula Variacao                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR510Var                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR510                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR510Var(nValAtu,nValAnt,nCasDec)
Local nRet := 0

Default nValAtu := 0
Default nValAnt := 0
Default nCasDec := 1

If (nValAtu + nValAnt) == 0
	nRet := 0
ElseIf nValAnt == 0
	nRet := -100
Else
	nRet := Round((((nValAnt * 100) / nValAtu) - 100),nCasDec)
EndIf

Return nRet

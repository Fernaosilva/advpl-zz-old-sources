#INCLUDE "TMSR513.CH"
#INCLUDE "PROTHEUS.CH"
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ TMSR513  ≥ Autor ≥Rodolfo K. Rosseto     ≥ Data ≥22.09.2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Emissao Simulado Filial Negociacao e UF Calculo            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSR513                                                    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Gestao de Transporte                                       ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSR513(aReturn,Wnrel,nOpcRel1,nOpcRel2,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)

Local oReport
Local aArea := GetArea()

//-- Cria novos helps
PutHelp("PTMSR51301",{"Esta funcao n„o pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta funciÛn no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTrb)
	Help("",1,"TMSR51301") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef(dDatIni,dDatFim,cAliasTRB,nOpcRel1,nOpcRel2)
	oReport:PrintDialog()
Else
	TMSR513R3(aReturn,Wnrel,nOpcRel1,nOpcRel2,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)
EndIf

RestArea( aArea )

Return Nil

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ReportDef ≥ Autor ≥                       ≥ Data ≥          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥A funcao estatica ReportDef devera ser criada para todos os ≥±±
±±≥          ≥relatorios que poderao ser agendados pelo usuario.          ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥ExpO1: Objeto do relatÛrio                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ExpN1 - Opcao do Relatorio(Analitico, Cliente ou Fil.Neg)   ≥±±
±±≥          ≥ExpD2 - Data Inicial de Emissao do Relatorio                ≥±±
±±≥          |ExpD3 - Data Final de Emissao do Relatorio						  ≥±±
±±≥          |ExpC4 - Nome do arquivo a ser utilizado no relatorio		  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao efetuada                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥          ≥               ≥                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function ReportDef(dDatIni,dDatFim,cAliasTMP,nOpcRel1,nOpcRel2)

Local oReport
Local oFilial
Local oCliente
Local oUfCalc
Local oCidCalc
Local oItensAnt
Local oItensAtu
Local oTotCli
Local oTotal
Local oMedia
Local cAliasTRB   := ''
Local cCodEst     := ''
Local cCodCid     := ''

oReport := TReport():New("TMSR513",STR0086,"TMR513", {|oReport| ReportPrint(oReport,cAliasTMP,@cAliasTRB,@cCodEst,@cCodCid,nOpcRel1,nOpcRel2,dDatIni,dDatFim)},STR0043) //"Este programa ir· imprimir o simulado filial negociaÁ„o e UF de c·lculo."
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

oFilial := TRSection():New(oReport,STR0087,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oFilial:lReadOnly := .T.
oFilial:SetTotalInLine(.F.)
oFilial:SetLineBreak(.T.)
oFilial:SetEdit(.F.)
TRCell():New(oFilial,"TEXTO"	,"   ","",/*Picture*/,19,/*lPixel*/,{||STR0053 }) //"Filial Negociacao: "
TRCell():New(oFilial,"CODFIL"	,"   ","",/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CODFIL") })
TRCell():New(oFilial,"CIDENT"	,"   ","",/*Picture*/,20,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_CIDENT") })
TRCell():New(oFilial,"ESTENT"	,"   ","",/*Picture*/,2,/*lPixel*/,{|| Posicione("SM0",1,cEmpAnt+(cAliasTRB)->FILNEG,"M0_ESTENT") })

oCliente := TRSection():New(oReport,STR0088,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCliente:lReadOnly := .T.
oCliente:SetTotalInLine(.F.)
oCliente:SetLineBreak(.T.)
oCliente:SetEdit(.F.)
TRCell():New(oCliente,"TEXTO"			,"   ","",/*Picture*/,9,/*lPixel*/,{|| STR0054 }) //"Cliente: "
TRCell():New(oCliente,"CODIGO"		,"   ","",/*Picture*/,6,/*lPixel*/,{|| (cAliasTRB)->CLIENTE })
TRCell():New(oCliente,"LOJA"			,"   ","",/*Picture*/,2,/*lPixel*/,{|| (cAliasTRB)->LOJA })
TRCell():New(oCliente,"DESCRICAO"	,"   ","",/*Picture*/,40,/*lPixel*/,{|| Posicione("SA1",1,xFilial("SA1")+(cAliasTRB)->CLIENTE+(cAliasTRB)->LOJA,"A1_NOME") })

oUfCalc := TRSection():New(oReport,STR0089,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oUfCalc:lReadOnly := .T.
oUfCalc:SetTotalInLine(.F.)
oUfCalc:SetLineBreak(.T.)
oUfCalc:SetEdit(.F.)
TRCell():New(oUfCalc,"TEXTO"	,"   ","",/*Picture*/,14,/*lPixel*/,{|| STR0055 + cCodEst }) //"UF Calculo: "

oCidCalc := TRSection():New(oReport,STR0090,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCidCalc:lReadOnly := .T.
oCidCalc:SetTotalInLine(.F.)
oCidCalc:SetLineBreak(.T.)
oCidCalc:SetEdit(.F.)
TRCell():New(oCidCalc,"TEXTO"		,"   ","",/*Picture*/,56,/*lPixel*/,{|| STR0056 + cCodCid}) //"Cidade Calculo: "

oItensAnt := TRSection():New(oReport,STR0091,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAnt:lReadOnly := .T.
oItensAnt:SetHeaderPage()
oItensAnt:SetLinesBefore(0)
oItensAnt:SetLineBreak(.T.)
oItensAnt:SetEdit(.F.)
TRCell():New(oItensAnt,"FIL"			,"   ","",/*"@!"*/,3,/*lPixel*/,{|| (cAliasTRB)->FILDOC })
TRCell():New(oItensAnt,"DOC"			,"   ","","@E 999999",6,/*lPixel*/,{|| (cAliasTRB)->DOC })
TRCell():New(oItensAnt,"CIFFOB"		,"   ","","@!",3,/*lPixel*/,{|| Iif((cAliasTRB)->TIPFRE == '1','CIF','FOB') })
TRCell():New(oItensAnt,"PESO"			,"   ","",PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,{|| (cAliasTRB)->PESO },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"PESOM3"		,"   ","",PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| (cAliasTRB)->PESOM3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"PESOCOB"		,"   ","",PesqPict("DT6","DT6_PESCOB"),TamSx3("DT6_PESCOB")[1],/*lPixel*/,{|| (cAliasTRB)->PESCOB },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"ANT"			,"   ","","",3,/*lPixel*/,{|| "ANT" })
TRCell():New(oItensAnt,"VALANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT1 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| "0" }*/)
TRCell():New(oItensAnt,"VALANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT2 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT4 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT5 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT6 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALOUTROS"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VAROUTROS"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"VALTOTAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + (cAliasTRB)->VALANT7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"VARTOTAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oItensAnt,"INCIDANT"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| Round(((((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + (cAliasTRB)->VALANT7) * 100) / (cAliasTRB)->VALMER),1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAnt,"INCIDATU"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| Round(((((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7) * 100) / (cAliasTRB)->VALMER),1) },"RIGHT",,"RIGHT")
oItensAnt:Cell("VALANT1"):Disable()
oItensAnt:Cell("VALANT2"):Disable()
oItensAnt:Cell("VALANT3"):Disable()
oItensAnt:Cell("VALANT4"):Disable()
oItensAnt:Cell("VALANT5"):Disable()
oItensAnt:Cell("VALANT6"):Disable()
oItensAnt:Cell("VARANT1"):Disable()
oItensAnt:Cell("VARANT2"):Disable()
oItensAnt:Cell("VARANT3"):Disable()
oItensAnt:Cell("VARANT4"):Disable()
oItensAnt:Cell("VARANT5"):Disable()
oItensAnt:Cell("VARANT6"):Disable()

//--CIF - Total da Cidade
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_CID_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_CID_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_CID_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"CIF_CID_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_CID_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_CID_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_CID_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_CID_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_CID_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_CID_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"CIF_CID_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"CIF_CID_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da Cidade
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_CID_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_CID_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_CID_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"FOB_CID_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_CID_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_CID_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_CID_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_CID_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_CID_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_CID_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"FOB_CID_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"FOB_CID_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL Cif e Fob - Cidade
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")			,"TOT_CID_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_CID_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")		,"TOT_CID_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB")	,"TOT_CID_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_CID_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_CID_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_CID_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_CID_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_CID_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_CID_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS")	,"TOT_CID_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL")	,"TOT_CID_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total da UF
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_UF_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_UF_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_UF_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"CIF_UF_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_UF_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_UF_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_UF_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_UF_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_UF_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_UF_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"CIF_UF_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"CIF_UF_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da UF
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_UF_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_UF_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_UF_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"FOB_UF_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_UF_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_UF_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_UF_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_UF_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_UF_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_UF_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"FOB_UF_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"FOB_UF_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - UF
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")			,"TOT_UF_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_UF_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")		,"TOT_UF_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB")	,"TOT_UF_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_UF_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_UF_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_UF_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_UF_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_UF_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_UF_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS")	,"TOT_UF_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL")	,"TOT_UF_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total do Cliente
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_CLI_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_CLI_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_CLI_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"CIF_CLI_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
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
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"CIF_CLI_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"CIF_CLI_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total do Cliente
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_CLI_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_CLI_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_CLI_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"FOB_CLI_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_CLI_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_CLI_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_CLI_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_CLI_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_CLI_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_CLI_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"FOB_CLI_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"FOB_CLI_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Cliente
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")			,"TOT_CLI_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_CLI_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")		,"TOT_CLI_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB")	,"TOT_CLI_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_CLI_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_CLI_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_CLI_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_CLI_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_CLI_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_CLI_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS")	,"TOT_CLI_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL")	,"TOT_CLI_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total da Filial
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_FIL_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_FIL_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_FIL_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"CIF_FIL_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_FIL_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_FIL_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_FIL_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_FIL_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_FIL_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_FIL_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"CIF_FIL_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"CIF_FIL_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da Filial
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_FIL_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_FIL_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_FIL_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"FOB_FIL_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_FIL_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_FIL_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_FIL_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_FIL_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_FIL_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_FIL_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"FOB_FIL_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"FOB_FIL_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Filial
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")			,"TOT_FIL_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_FIL_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")		,"TOT_FIL_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB")	,"TOT_FIL_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_FIL_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_FIL_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_FIL_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_FIL_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_FIL_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_FIL_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS")	,"TOT_FIL_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL")	,"TOT_FIL_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total Geral Empresa
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"CIF_GER_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"CIF_GER_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"CIF_GER_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"CIF_GER_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"CIF_GER_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"CIF_GER_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"CIF_GER_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"CIF_GER_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"CIF_GER_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"CIF_GER_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"CIF_GER_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"CIF_GER_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total Geral Empresa
oTotCli := TRFunction():New(oItensAnt:Cell("DOC"),"FOB_GER_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESO"),"FOB_GER_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3"),"FOB_GER_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB"),"FOB_GER_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1"),"FOB_GER_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2"),"FOB_GER_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3"),"FOB_GER_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4"),"FOB_GER_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5"),"FOB_GER_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6"),"FOB_GER_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS"),"FOB_GER_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL"),"FOB_GER_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Geral Empresa
oTotCli := TRFunction():New(oItensAnt:Cell("DOC")			,"TOT_GER_QTD_ANT","COUNT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESO")		,"TOT_GER_PESO_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOM3")		,"TOT_GER_PESOM3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("PESOCOB")	,"TOT_GER_PESOCOB_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT1")	,"TOT_GER_VALANT1_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT2")	,"TOT_GER_VALANT2_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT3")	,"TOT_GER_VALANT3_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT4")	,"TOT_GER_VALANT4_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT5")	,"TOT_GER_VALANT5_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALANT6")	,"TOT_GER_VALANT6_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALOUTROS")	,"TOT_GER_VALOUTROS_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAnt:Cell("VALTOTAL")	,"TOT_GER_VALTOTAL_ANT","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oItensAtu := TRSection():New(oReport,STR0092,{cAliasTRB},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oItensAtu:lReadOnly := .T.
oItensAtu:SetHeaderSection(.F.)
oItensAtu:SetLinesBefore(0)
oItensAtu:SetLineBreak(.T.)
oItensAtu:SetEdit(.F.)
TRCell():New(oItensAtu,"FIL"			,"   ","",/*"@!"*/,3,/*lPixel*/,/*{|| aTotEst[nPos,1] }*/)
TRCell():New(oItensAtu,"DOC"			,"   ","","@E 999999",6,/*lPixel*/,/*{|| aTotEst[nPos,2] }*/)
TRCell():New(oItensAtu,"CIFFOB"		,"   ","","@!",3,/*lPixel*/,{|| "CIF" })
TRCell():New(oItensAtu,"PESO"			,"   ","",PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,/*{|| aTotEst[nPos,3] }*/,"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"PESOM3"		,"   ","",PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,{|| (cAliasTRB)->PESOM3ATU },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"PESOCOB"		,"   ","",PesqPict("DT6","DT6_PESCOB"),TamSx3("DT6_PESCOB")[1],/*lPixel*/,/*{|| aTotEst[nPos,4] }*/,"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"ANT"			,"   ","","@!",3,/*lPixel*/,{|| "ATU" })
TRCell():New(oItensAtu,"VALANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU1 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU1,(cAliasTRB)->VALANT1,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU2 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU2,(cAliasTRB)->VALANT2,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU3 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU3,(cAliasTRB)->VALANT3,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU4 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU4,(cAliasTRB)->VALANT4,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU5 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU5,(cAliasTRB)->VALANT5,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU6 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU6,(cAliasTRB)->VALANT6,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALOUTROS"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VAROUTROS"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU7,(cAliasTRB)->VALANT7,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VALTOTAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| (cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7 },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"VARTOTAL"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7,(cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + (cAliasTRB)->VALANT7,1) },"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"INCIDANT"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oItensAtu,"INCIDATU"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
oItensAtu:Cell("VALANT1"):Disable()
oItensAtu:Cell("VALANT2"):Disable()
oItensAtu:Cell("VALANT3"):Disable()
oItensAtu:Cell("VALANT4"):Disable()
oItensAtu:Cell("VALANT5"):Disable()
oItensAtu:Cell("VALANT6"):Disable()
oItensAtu:Cell("VARANT1"):Disable()
oItensAtu:Cell("VARANT2"):Disable()
oItensAtu:Cell("VARANT3"):Disable()
oItensAtu:Cell("VARANT4"):Disable()
oItensAtu:Cell("VARANT5"):Disable()
oItensAtu:Cell("VARANT6"):Disable()

//--CIF - Total da Cidade
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_CID_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"CIF_CID_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"CIF_CID_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"CIF_CID_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"CIF_CID_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"CIF_CID_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"CIF_CID_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"CIF_CID_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"CIF_CID_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"CIF_CID_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"CIF_CID_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"CIF_CID_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"CIF_CID_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"CIF_CID_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"CIF_CID_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"CIF_CID_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"CIF_CID_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da Cidade
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_CID_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"FOB_CID_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"FOB_CID_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"FOB_CID_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"FOB_CID_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"FOB_CID_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"FOB_CID_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"FOB_CID_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"FOB_CID_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"FOB_CID_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"FOB_CID_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"FOB_CID_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"FOB_CID_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"FOB_CID_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"FOB_CID_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"FOB_CID_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"FOB_CID_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Cidade
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3" )	,"TOT_CID_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1")	,"TOT_CID_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1")	,"TOT_CID_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2")	,"TOT_CID_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2")	,"TOT_CID_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3")	,"TOT_CID_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3")	,"TOT_CID_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4")	,"TOT_CID_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4")	,"TOT_CID_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5")	,"TOT_CID_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5")	,"TOT_CID_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6")	,"TOT_CID_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6")	,"TOT_CID_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS")	,"TOT_CID_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS")	,"TOT_CID_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL")	,"TOT_CID_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL")	,"TOT_CID_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total da UF
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_UF_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"CIF_UF_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"CIF_UF_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"CIF_UF_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"CIF_UF_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"CIF_UF_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"CIF_UF_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"CIF_UF_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"CIF_UF_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"CIF_UF_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"CIF_UF_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"CIF_UF_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"CIF_UF_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"CIF_UF_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"CIF_UF_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"CIF_UF_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"CIF_UF_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da UF
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_UF_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"FOB_UF_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"FOB_UF_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"FOB_UF_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"FOB_UF_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"FOB_UF_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"FOB_UF_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"FOB_UF_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"FOB_UF_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"FOB_UF_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"FOB_UF_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"FOB_UF_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"FOB_UF_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"FOB_UF_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"FOB_UF_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"FOB_UF_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"FOB_UF_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - UF
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOT_UF_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1")	,"TOT_UF_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1")	,"TOT_UF_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2")	,"TOT_UF_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2")	,"TOT_UF_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3")	,"TOT_UF_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3")	,"TOT_UF_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4")	,"TOT_UF_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4")	,"TOT_UF_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5")	,"TOT_UF_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5")	,"TOT_UF_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6")	,"TOT_UF_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6")	,"TOT_UF_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS")	,"TOT_UF_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS")	,"TOT_UF_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL")	,"TOT_UF_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL")	,"TOT_UF_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total do Cliente
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_CLI_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"CIF_CLI_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"CIF_CLI_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"CIF_CLI_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"CIF_CLI_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"CIF_CLI_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"CIF_CLI_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"CIF_CLI_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"CIF_CLI_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"CIF_CLI_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"CIF_CLI_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"CIF_CLI_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"CIF_CLI_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"CIF_CLI_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"CIF_CLI_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"CIF_CLI_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"CIF_CLI_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total do Cliente
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_CLI_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"FOB_CLI_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"FOB_CLI_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"FOB_CLI_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"FOB_CLI_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"FOB_CLI_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"FOB_CLI_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"FOB_CLI_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"FOB_CLI_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"FOB_CLI_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"FOB_CLI_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"FOB_CLI_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"FOB_CLI_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"FOB_CLI_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"FOB_CLI_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"FOB_CLI_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"FOB_CLI_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Cliente
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")	,"TOT_CLI_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1")	,"TOT_CLI_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1")	,"TOT_CLI_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2")	,"TOT_CLI_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2")	,"TOT_CLI_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3")	,"TOT_CLI_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3")	,"TOT_CLI_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4")	,"TOT_CLI_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4")	,"TOT_CLI_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5")	,"TOT_CLI_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5")	,"TOT_CLI_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6")	,"TOT_CLI_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6")	,"TOT_CLI_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS")	,"TOT_CLI_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS")	,"TOT_CLI_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL")	,"TOT_CLI_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL")	,"TOT_CLI_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total da Filial
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_FIL_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"CIF_FIL_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"CIF_FIL_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"CIF_FIL_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"CIF_FIL_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"CIF_FIL_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"CIF_FIL_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"CIF_FIL_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"CIF_FIL_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"CIF_FIL_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"CIF_FIL_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"CIF_FIL_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"CIF_FIL_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"CIF_FIL_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"CIF_FIL_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"CIF_FIL_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"CIF_FIL_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total da Filial
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_FIL_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"FOB_FIL_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"FOB_FIL_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"FOB_FIL_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"FOB_FIL_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"FOB_FIL_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"FOB_FIL_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"FOB_FIL_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"FOB_FIL_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"FOB_FIL_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"FOB_FIL_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"FOB_FIL_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"FOB_FIL_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"FOB_FIL_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"FOB_FIL_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"FOB_FIL_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"FOB_FIL_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Filial
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")    ,"TOT_FIL_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1")	,"TOT_FIL_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1")	,"TOT_FIL_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2")	,"TOT_FIL_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2")	,"TOT_FIL_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3")	,"TOT_FIL_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3")	,"TOT_FIL_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4")	,"TOT_FIL_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4")	,"TOT_FIL_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5")	,"TOT_FIL_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5")	,"TOT_FIL_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6")	,"TOT_FIL_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6")	,"TOT_FIL_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS")	,"TOT_FIL_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS")	,"TOT_FIL_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL")	,"TOT_FIL_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL")	,"TOT_FIL_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--CIF - Total Geral Empresa
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"CIF_GER_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"CIF_GER_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"CIF_GER_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"CIF_GER_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"CIF_GER_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"CIF_GER_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"CIF_GER_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"CIF_GER_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"CIF_GER_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"CIF_GER_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"CIF_GER_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"CIF_GER_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"CIF_GER_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"CIF_GER_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"CIF_GER_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"CIF_GER_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"CIF_GER_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE)) })

//--FOB - Total Geral Empresa
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3"),"FOB_GER_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1"),"FOB_GER_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1"),"FOB_GER_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2"),"FOB_GER_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2"),"FOB_GER_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3"),"FOB_GER_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3"),"FOB_GER_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4"),"FOB_GER_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4"),"FOB_GER_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5"),"FOB_GER_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5"),"FOB_GER_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6"),"FOB_GER_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6"),"FOB_GER_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS"),"FOB_GER_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS"),"FOB_GER_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL"),"FOB_GER_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL"),"FOB_GER_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli:SetCondition({ || (cAliasTRB)->TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE)) })

//--TOTAL CIF e FOB - Geral Empresa
oTotCli := TRFunction():New(oItensAtu:Cell("PESOM3")	   ,"TOT_GER_PESOM3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT1")	,"TOT_GER_VALANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT1")	,"TOT_GER_VARANT1_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT2")	,"TOT_GER_VALANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT2")	,"TOT_GER_VARANT2_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT3")	,"TOT_GER_VALANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT3")	,"TOT_GER_VARANT3_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT4")	,"TOT_GER_VALANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT4")	,"TOT_GER_VARANT4_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT5")	,"TOT_GER_VALANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT5")	,"TOT_GER_VARANT5_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALANT6")	,"TOT_GER_VALANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARANT6")	,"TOT_GER_VARANT6_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALOUTROS")	,"TOT_GER_VALOUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VAROUTROS")	,"TOT_GER_VAROUTROS_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VALTOTAL")	,"TOT_GER_VALTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotCli := TRFunction():New(oItensAtu:Cell("VARTOTAL")	,"TOT_GER_VARTOTAL_ATU","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//Esta secao e utilizada por todos os totalizadores
oTotal := TRSection():New(oReport,STR0063,{},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oTotal:SetHeaderPage()
oTotal:lReadOnly := .T.
oTotal:SetLineBreak(.T.)
oTotal:SetEdit(.F.)
TRCell():New(oTotal,"TEXTO"		,"   ",STR0057	,/*cPicture*/,3,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"DOC"			,"   ",STR0058	,/*cPicture*/,6,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"QTD"			,"   ",""		,PesqPict("DT6","DT6_QTDVOL"),TamSx3("DT6_QTDVOL")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESO"			,"   ",STR0059	,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESOM3"		,"   ",STR0060	,PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"PESOCOB"		,"   ",STR0061	,PesqPict("DT6","DT6_PESOM3"),TamSx3("DT6_PESOM3")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"ITEM"			,"   ",""		,/*cPicture*/,3,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oTotal,"VALANT1"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT1"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT2"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT2"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT3"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT3"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT4"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT4"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT5"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT5"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALANT6"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARANT6"		,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALOUTROS"	,"   ",STR0062	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VAROUTROS"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VALTOTAL"	,"   ",STR0063	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"VARTOTAL"	,"   ",""		,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"INCIDANT"	,"   ",STR0064	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oTotal,"INCIDATU"	,"   ",STR0065	,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
oTotal:Cell("VALANT1"):Disable()
oTotal:Cell("VALANT2"):Disable()
oTotal:Cell("VALANT3"):Disable()
oTotal:Cell("VALANT4"):Disable()
oTotal:Cell("VALANT5"):Disable()
oTotal:Cell("VALANT6"):Disable()
oTotal:Cell("VARANT1"):Disable()
oTotal:Cell("VARANT2"):Disable()
oTotal:Cell("VARANT3"):Disable()
oTotal:Cell("VARANT4"):Disable()
oTotal:Cell("VARANT5"):Disable()
oTotal:Cell("VARANT6"):Disable()

//Esta secao e utilizada por todas as medias (UF, Cliente, Filial, Gerais)
oMedia := TRSection():New(oReport,STR0093,{},/*{Array com as ordens do relatÛrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oMedia:lReadOnly := .T.
oMedia:SetLineBreak(.T.)
oMedia:SetEdit(.F.)
TRCell():New(oMedia,"TEXTO"		,"   ","",/*cPicture*/,12,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oMedia,"CIFFOB"		,"   ","",/*cPicture*/,3,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oMedia,"VOLUME"		,"   ",STR0066,"@E 9,999,999",6,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"VLMERC"		,"   ",STR0067,"@E 9,999,999,999.99",13,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"VLRFRETE"	,"   ",STR0068,"@E 999,999,999.99",12,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"FRMEDDOC"	,"   ",STR0069,"@E 999,999.99"/*cPicture*/,9,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"FRMEDTON"	,"   ",STR0070,"@E 999,999.99",9,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"PESMEDDOC"	,"   ",STR0071,"@E 999,999.99",9,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"VLMERKG"		,"   ",STR0072,"@E 99,999,999.99",11,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")
TRCell():New(oMedia,"INCIDENCIA"	,"   ",STR0073,"@E 9,999.99%",7,/*lPixel*/,/*{|| code-block de impressao }*/,"RIGHT",,"RIGHT")

Return(oReport)

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Programa  ≥ReportPrin≥ Autor ≥Eduardo Riera          ≥ Data ≥04.05.2006≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥A funcao estatica ReportDef devera ser criada para todos os ≥±±
±±≥          ≥relatorios que poderao ser agendados pelo usuario.          ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Retorno   ≥Nenhum                                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥ExpO1: Objeto Report do RelatÛrio                           ≥±±
±±≥          ≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥   DATA   ≥ Programador   ≥Manutencao efetuada                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥          ≥               ≥                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function ReportPrint(oReport,cAliasTMP,cAliasTRB,cCodEst,cCodCid,nOpcRel1,nOpcRel2,dDatIni,dDatFim)

Local nPosCmp    := 0
Local cNomCmp    := ''
Local nCont      := 0
Local aComp      := {}
Local cGrpCmp    := ''
Local cFilNeg    := ''
Local lRet       := .T.
Local cCodCli    := ''
Local cLojCli    := ''
Local aTotCid    := {}
Local aTotFil    := {}
Local aTotCli    := {}
Local aTotEst    := {}
Local aTotGer    := {}
Local nFreAnt    := 0
Local nFreAtu    := 0
Local aTrbDados  := {}
Local nCont1     := 0
Local nCont2     := 0
Local cTitulo    := STR0042 //"Emissao Simulado Filial Negociacao/UF Calculo"

Default dDatIni   := dDataBase
Default dDatFim   := dDataBase

nOpcRel1 := mv_par01 //Analitico ou Sintetico
nOpcRel2 := mv_par02 //Cidade Calculo, Uf Calculo, Cliente, Filial Negociacao, Geral Empresa

If nOpcRel1 == 1 //-- Analitico
	cTitulo += " - " + STR0044
ElseIf nOpcRel1 == 2 //-- Sintetico
	cTitulo += " - " + STR0045
EndIf

If nOpcRel2 == 1 //-- Cidade Calculo
	cTitulo += " - " + STR0046
ElseIf nOpcRel2 == 2 //-- UF Calculo
	cTitulo += " - " + STR0047
ElseIf nOpcRel2 == 3 //-- Cliente
	cTitulo += " - " + STR0048
ElseIf nOpcRel2 == 4 //-- Filial Negociacao
	cTitulo += " - " + STR0049
ElseIf nOpcRel2 == 5 //-- Geral Empresa
	cTitulo += " - " + STR0050
EndIf

cTitulo += STR0051 + Dtoc(dDatIni) + STR0052 + Dtoc(dDatFim)

oReport:SetTitle(cTitulo)

cAliasTRB := TMSR513Imp(,,,,,,cAliasTMP,,,,,,.F.)

//Se for Sintetico ou Analitico e nao for por Cidade de Calculo
//inibir itens anteriores e atuais
If nOpcRel1 == 2 .Or. (nOpcRel1 == 1 .And. nOpcRel2 <> 1)
	oReport:Section(5):Hide()
	oReport:Section(6):Hide()
EndIf

If nOpcRel2 == 2 //Uf Calculo
	oReport:Section(4):Hide()
EndIf
If nOpcRel2 == 3 //Cliente
	oReport:Section(3):Hide()
	oReport:Section(4):Hide()
EndIf
If nOpcRel2 == 4 //Filial Negociacao
	oReport:Section(2):Hide()
	oReport:Section(3):Hide()
	oReport:Section(4):Hide()
EndIf
If nOpcRel2 == 5 //Geral Empresa
	oReport:Section(1):Hide()
	oReport:Section(2):Hide()
	oReport:Section(3):Hide()
	oReport:Section(4):Hide()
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
//para 6 componentes
For nCont := 1 To Len(aComp)
	If nCont == 1
		oReport:Section(7):Cell("VALANT1"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT1"):Enable()
		oReport:Section(5):Cell("VARANT1"):Enable()
		oReport:Section(6):Cell("VALANT1"):Enable()
		oReport:Section(6):Cell("VARANT1"):Enable()
		oReport:Section(7):Cell("VALANT1"):Enable()
		oReport:Section(7):Cell("VARANT1"):Enable()
	ElseIf nCont == 2
		oReport:Section(7):Cell("VALANT2"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT2"):Enable()
		oReport:Section(5):Cell("VARANT2"):Enable()
		oReport:Section(6):Cell("VALANT2"):Enable()
		oReport:Section(6):Cell("VARANT2"):Enable()
		oReport:Section(7):Cell("VALANT2"):Enable()
		oReport:Section(7):Cell("VARANT2"):Enable()
	ElseIf nCont == 3
		oReport:Section(7):Cell("VALANT3"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT3"):Enable()
		oReport:Section(5):Cell("VARANT3"):Enable()
		oReport:Section(6):Cell("VALANT3"):Enable()
		oReport:Section(6):Cell("VARANT3"):Enable()
		oReport:Section(7):Cell("VALANT3"):Enable()
		oReport:Section(7):Cell("VARANT3"):Enable()
	ElseIf nCont == 4
		oReport:Section(7):Cell("VALANT4"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT4"):Enable()
		oReport:Section(5):Cell("VARANT4"):Enable()
		oReport:Section(6):Cell("VALANT4"):Enable()
		oReport:Section(6):Cell("VARANT4"):Enable()
		oReport:Section(7):Cell("VALANT4"):Enable()
		oReport:Section(7):Cell("VARANT4"):Enable()
	ElseIf nCont == 5
		oReport:Section(7):Cell("VALANT5"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT5"):Enable()
		oReport:Section(5):Cell("VARANT5"):Enable()
		oReport:Section(6):Cell("VALANT5"):Enable()
		oReport:Section(6):Cell("VARANT5"):Enable()
		oReport:Section(7):Cell("VALANT5"):Enable()
		oReport:Section(7):Cell("VARANT5"):Enable()
	ElseIf nCont == 6
		oReport:Section(7):Cell("VALANT6"):SetTitle(aComp[nCont])
		oReport:Section(5):Cell("VALANT6"):Enable()
		oReport:Section(5):Cell("VARANT6"):Enable()
		oReport:Section(6):Cell("VALANT6"):Enable()
		oReport:Section(6):Cell("VARANT6"):Enable()
		oReport:Section(7):Cell("VALANT6"):Enable()
		oReport:Section(7):Cell("VARANT6"):Enable()
	EndIf
Next nCont

aTotGer := Array(3,23)
aEval(aTotGer, {|x| aFill(x,0) })
While !oReport:Cancel() .And. !(cAliasTRB)->(Eof())
	aTotFil := Array(3,23)
	aEval(aTotFil, {|x| aFill(x,0) })

	cFilNeg := (cAliasTRB)->FILNEG
	
	oReport:Section(1):Init()
	oReport:Section(1):PrintLine()
	oReport:Section(1):Finish()

	While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->FILNEG == cFilNeg
		aTotCli := Array(3,23)
		aEval(aTotCli,{|x| aFill(x,0) })
		cCodCli := (cAliasTRB)->CLIENTE
		cLojCli := (cAliasTRB)->LOJA

		oReport:Section(2):Init()
		oReport:Section(2):PrintLine()
		oReport:Section(2):Finish()

   
		While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->(FILNEG + CLIENTE + LOJA) == cFilNeg + cCodCli + cLojCli
			aTotEst := Array(3,23)
			aEval(aTotEst,{|x| aFill(x,0) })		
			cCodEst := (cAliasTRB)->DUY_EST
			
			oReport:Section(3):Init()
			oReport:Section(3):PrintLine()
			oReport:Section(3):Finish()


			While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->(FILNEG + CLIENTE + LOJA + DUY_EST) == cFilNeg + cCodCli + cLojCli + cCodEst
				aTotCid := Array(3,23)
				aEval(aTotCid,{|x| aFill(x,0) })		
			
				cCodCid := (cAliasTRB)->DUY_DESCRI

				oReport:Section(4):Init()
				oReport:Section(4):PrintLine()
				oReport:Section(4):Finish()
	   
         
				While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->(FILNEG + CLIENTE + LOJA + DUY_EST + DUY_DESCRI) == cFilNeg + cCodCli + cLojCli + cCodEst + cCodCid

					nFreAnt := ((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + (cAliasTRB)->VALANT4 + ;
									(cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + (cAliasTRB)->VALANT7 )
					nFreAtu := ((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + (cAliasTRB)->VALATU4 + ;
									(cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + (cAliasTRB)->VALATU7 )
            
					//-- Acumula para o total da cidade de calculo
					If (cAliasTRB)->TIPFRE == "1" //-- CIF
						aTotCid[1,1]  += 1
						aTotCid[1,2]  += (cAliasTRB)->PESO
						aTotCid[1,3]  += (cAliasTRB)->PESOM3
						aTotCid[1,4]  += (cAliasTRB)->PESCOB
						aTotCid[1,5]  += (cAliasTRB)->QTDVOL
						aTotCid[1,6]  += (cAliasTRB)->VALMER
						aTotCid[1,7]  += (cAliasTRB)->VALANT1
						aTotCid[1,8]  += (cAliasTRB)->VALANT2
						aTotCid[1,9]  += (cAliasTRB)->VALANT3
						aTotCid[1,10] += (cAliasTRB)->VALANT4
						aTotCid[1,11] += (cAliasTRB)->VALANT5
						aTotCid[1,12] += (cAliasTRB)->VALANT6
						aTotCid[1,13] += (cAliasTRB)->VALANT7
						aTotCid[1,14] += nFreAnt
						aTotCid[1,15] += (cAliasTRB)->VALATU1
						aTotCid[1,16] += (cAliasTRB)->VALATU2
						aTotCid[1,17] += (cAliasTRB)->VALATU3
						aTotCid[1,18] += (cAliasTRB)->VALATU4
						aTotCid[1,19] += (cAliasTRB)->VALATU5
						aTotCid[1,20] += (cAliasTRB)->VALATU6
						aTotCid[1,21] += (cAliasTRB)->VALATU7
						aTotCid[1,22] += nFreAtu
						aTotCid[1,23]  += (cAliasTRB)->PESOM3ATU						
					Else //-- FOB
						aTotCid[2,1]  += 1
						aTotCid[2,2]  += (cAliasTRB)->PESO
						aTotCid[2,3]  += (cAliasTRB)->PESOM3
						aTotCid[2,4]  += (cAliasTRB)->PESCOB
						aTotCid[2,5]  += (cAliasTRB)->QTDVOL
						aTotCid[2,6]  += (cAliasTRB)->VALMER
						aTotCid[2,7]  += (cAliasTRB)->VALANT1
						aTotCid[2,8]  += (cAliasTRB)->VALANT2
						aTotCid[2,9]  += (cAliasTRB)->VALANT3
						aTotCid[2,10] += (cAliasTRB)->VALANT4
						aTotCid[2,11] += (cAliasTRB)->VALANT5
						aTotCid[2,12] += (cAliasTRB)->VALANT6
						aTotCid[2,13] += (cAliasTRB)->VALANT7
						aTotCid[2,14] += nFreAnt
						aTotCid[2,15] += (cAliasTRB)->VALATU1
						aTotCid[2,16] += (cAliasTRB)->VALATU2
						aTotCid[2,17] += (cAliasTRB)->VALATU3
						aTotCid[2,18] += (cAliasTRB)->VALATU4
						aTotCid[2,19] += (cAliasTRB)->VALATU5
						aTotCid[2,20] += (cAliasTRB)->VALATU6
						aTotCid[2,21] += (cAliasTRB)->VALATU7
						aTotCid[2,22] += nFreAtu
						aTotCid[2,23]  += (cAliasTRB)->PESOM3ATU
					EndIf
					aTotCid[3,1]  += 1
					aTotCid[3,2]  += (cAliasTRB)->PESO
					aTotCid[3,3]  += (cAliasTRB)->PESOM3
					aTotCid[3,4]  += (cAliasTRB)->PESCOB
					aTotCid[3,5]  += (cAliasTRB)->QTDVOL
					aTotCid[3,6]  += (cAliasTRB)->VALMER
					aTotCid[3,7]  += (cAliasTRB)->VALANT1
					aTotCid[3,8]  += (cAliasTRB)->VALANT2
					aTotCid[3,9]  += (cAliasTRB)->VALANT3
					aTotCid[3,10] += (cAliasTRB)->VALANT4
					aTotCid[3,11] += (cAliasTRB)->VALANT5
					aTotCid[3,12] += (cAliasTRB)->VALANT6
					aTotCid[3,13] += (cAliasTRB)->VALANT7
					aTotCid[3,14] += nFreAnt
					aTotCid[3,15] += (cAliasTRB)->VALATU1
					aTotCid[3,16] += (cAliasTRB)->VALATU2
					aTotCid[3,17] += (cAliasTRB)->VALATU3
					aTotCid[3,18] += (cAliasTRB)->VALATU4
					aTotCid[3,19] += (cAliasTRB)->VALATU5
					aTotCid[3,20] += (cAliasTRB)->VALATU6
					aTotCid[3,21] += (cAliasTRB)->VALATU7
					aTotCid[3,22] += nFreAtu
					aTotCid[3,23] += (cAliasTRB)->PESOM3ATU

					oReport:Section(5):Init()
					oReport:Section(5):PrintLine()
					oReport:Section(5):Finish()
					
					oReport:Section(6):Init()
					oReport:Section(6):Cell("FIL"):Hide()
					oReport:Section(6):Cell("DOC"):Hide()
					oReport:Section(6):Cell("CIFFOB"):Hide()
					oReport:Section(6):Cell("PESO"):Hide()
					oReport:Section(6):Cell("PESOCOB"):Hide()				
					oReport:Section(6):PrintLine()				
					oReport:Section(6):Cell("FIL"):Show()
					oReport:Section(6):Cell("DOC"):Show()
					oReport:Section(6):Cell("CIFFOB"):Show()
					oReport:Section(6):Cell("PESO"):Show()
					oReport:Section(6):Cell("PESOM3"):Show()
					oReport:Section(6):Cell("PESOCOB"):Show()
				
					oReport:Section(6):Finish()
	
					(cAliasTRB)->(DbSkip())
					
				EndDo
				
				aTrbDados := aClone(aTotCid)
				
				If nOpcRel2 == 1
					oReport:PrintText(STR0074,oReport:Row(),10) //"Total da Cidade"
					oReport:PrintText("_______________",oReport:Row(),10)
					oReport:Section(7):Init()
					//--CIF
					oReport:Section(7):Cell("TEXTO"):SetValue("CIF")
					oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("CIF_CID_QTD_ANT"):ReportValue())
					oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("CIF_CID_PESO_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("CIF_CID_PESOM3_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("CIF_CID_PESOCOB_ANT"):ReportValue())
					oReport:Section(7):Cell("ITEM"):SetValue("ANT")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT1_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT2_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT3_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT4_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT5_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALANT6_ANT"):ReportValue())
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALOUTROS_ANT"):ReportValue())
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("CIF_CID_VALTOTAL_ANT"):ReportValue())
					oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
					oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))
					oReport:Section(7):Cell("VARANT1"):Hide()
					oReport:Section(7):Cell("VARANT2"):Hide()
					oReport:Section(7):Cell("VARANT3"):Hide()
					oReport:Section(7):Cell("VARANT4"):Hide()
					oReport:Section(7):Cell("VARANT5"):Hide()
					oReport:Section(7):Cell("VARANT6"):Hide()
					oReport:Section(7):Cell("VAROUTROS"):Hide()
					oReport:Section(7):Cell("VARTOTAL"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("VARANT1"):Show()
					oReport:Section(7):Cell("VARANT2"):Show()
					oReport:Section(7):Cell("VARANT3"):Show()
					oReport:Section(7):Cell("VARANT4"):Show()
					oReport:Section(7):Cell("VARANT5"):Show()
					oReport:Section(7):Cell("VARANT6"):Show()
					oReport:Section(7):Cell("VAROUTROS"):Show()
					oReport:Section(7):Cell("VARTOTAL"):Show()
					
		         //-- Atual
					oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("CIF_CID_PESOM3_ATU"):ReportValue())
					oReport:Section(7):Cell("ITEM"):SetValue("ATU")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT1_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT1_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT2_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT2_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT3_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT3_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT4_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT4_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT5_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT5_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALANT6_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALANT6_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALOUTROS_ATU"):ReportValue())
					oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALOUTROS_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("CIF_CID_VALTOTAL_ATU"):ReportValue())
					oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CID_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CID_VALTOTAL_ANT"):ReportValue(),1))						
					oReport:Section(7):Cell("TEXTO"):Hide()
					oReport:Section(7):Cell("QTD"):Hide()
					oReport:Section(7):Cell("PESO"):Hide()
					oReport:Section(7):Cell("PESOCOB"):Hide()
					oReport:Section(7):Cell("INCIDANT"):Hide()
					oReport:Section(7):Cell("INCIDATU"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("TEXTO"):Show()
					oReport:Section(7):Cell("QTD"):Show()
					oReport:Section(7):Cell("PESO"):Show()
					oReport:Section(7):Cell("PESOM3"):Show()
					oReport:Section(7):Cell("PESOCOB"):Show()
					oReport:Section(7):Cell("INCIDANT"):Show()
					oReport:Section(7):Cell("INCIDATU"):Show()
	
					//--FOB
					oReport:Section(7):Cell("TEXTO"):SetValue("FOB")
					oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("FOB_CID_QTD_ANT"):ReportValue())
					oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("FOB_CID_PESO_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("FOB_CID_PESOM3_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("FOB_CID_PESOCOB_ANT"):ReportValue())
					oReport:Section(7):Cell("ITEM"):SetValue("ANT")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT1_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT2_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT3_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT4_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT5_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALANT6_ANT"):ReportValue())
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALOUTROS_ANT"):ReportValue())
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("FOB_CID_VALTOTAL_ANT"):ReportValue())
					oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
					oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))
	
					oReport:Section(7):Cell("VARANT1"):Hide()
					oReport:Section(7):Cell("VARANT2"):Hide()
					oReport:Section(7):Cell("VARANT3"):Hide()
					oReport:Section(7):Cell("VARANT4"):Hide()
					oReport:Section(7):Cell("VARANT5"):Hide()
					oReport:Section(7):Cell("VARANT6"):Hide()
					oReport:Section(7):Cell("VAROUTROS"):Hide()
					oReport:Section(7):Cell("VARTOTAL"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("VARANT1"):Show()
					oReport:Section(7):Cell("VARANT2"):Show()
					oReport:Section(7):Cell("VARANT3"):Show()
					oReport:Section(7):Cell("VARANT4"):Show()
					oReport:Section(7):Cell("VARANT5"):Show()
					oReport:Section(7):Cell("VARANT6"):Show()
					oReport:Section(7):Cell("VAROUTROS"):Show()
					oReport:Section(7):Cell("VARTOTAL"):Show()
	
					oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("FOB_CID_PESOM3_ATU"):ReportValue())
					oReport:Section(7):Cell("ITEM"):SetValue("ATU")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT1_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT1_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT2_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT2_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT3_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT3_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT4_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT4_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT5_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT5_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALANT6_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALANT6_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALOUTROS_ATU"):ReportValue())
					oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALOUTROS_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("FOB_CID_VALTOTAL_ATU"):ReportValue())
					oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CID_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CID_VALTOTAL_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("TEXTO"):Hide()
					oReport:Section(7):Cell("QTD"):Hide()
					oReport:Section(7):Cell("PESO"):Hide()
					oReport:Section(7):Cell("PESOCOB"):Hide()
					oReport:Section(7):Cell("INCIDANT"):Hide()
					oReport:Section(7):Cell("INCIDATU"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("TEXTO"):Show()
					oReport:Section(7):Cell("QTD"):Show()
					oReport:Section(7):Cell("PESO"):Show()
					oReport:Section(7):Cell("PESOM3"):Show()
					oReport:Section(7):Cell("PESOCOB"):Show()
					oReport:Section(7):Cell("INCIDANT"):Show()
					oReport:Section(7):Cell("INCIDATU"):Show()
					
					//--TOTAL
					oReport:Section(7):Cell("TEXTO"):SetValue("TOT")
					oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("TOT_CID_QTD_ANT"):ReportValue())
					oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("TOT_CID_PESO_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("TOT_CID_PESOM3_ANT"):ReportValue())
					oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("TOT_CID_PESOCOB_ANT"):ReportValue())
					oReport:Section(7):Cell("ITEM"):SetValue("ANT")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT1_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT2_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT3_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT4_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT5_ANT"):ReportValue())
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALANT6_ANT"):ReportValue())
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALOUTROS_ANT"):ReportValue())
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("TOT_CID_VALTOTAL_ANT"):ReportValue())
					oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
					oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))
	
					oReport:Section(7):Cell("VARANT1"):Hide()
					oReport:Section(7):Cell("VARANT2"):Hide()
					oReport:Section(7):Cell("VARANT3"):Hide()
					oReport:Section(7):Cell("VARANT4"):Hide()
					oReport:Section(7):Cell("VARANT5"):Hide()
					oReport:Section(7):Cell("VARANT6"):Hide()
					oReport:Section(7):Cell("VAROUTROS"):Hide()
					oReport:Section(7):Cell("VARTOTAL"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("VARANT1"):Show()
					oReport:Section(7):Cell("VARANT2"):Show()
					oReport:Section(7):Cell("VARANT3"):Show()
					oReport:Section(7):Cell("VARANT4"):Show()
					oReport:Section(7):Cell("VARANT5"):Show()
					oReport:Section(7):Cell("VARANT6"):Show()
					oReport:Section(7):Cell("VAROUTROS"):Show()
					oReport:Section(7):Cell("VARTOTAL"):Show()
	
					oReport:Section(7):Cell("ITEM"):SetValue("ATU")
					oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT1_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT1_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT2_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT2_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT3_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT3_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT4_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT4_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT5_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT5_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALANT6_ATU"):ReportValue())
					oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALANT6_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALOUTROS_ATU"):ReportValue())
					oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALOUTROS_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("TOT_CID_VALTOTAL_ATU"):ReportValue())
					oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CID_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CID_VALTOTAL_ANT"):ReportValue(),1))
					oReport:Section(7):Cell("TEXTO"):Hide()
					oReport:Section(7):Cell("QTD"):Hide()
					oReport:Section(7):Cell("PESO"):Hide()
					oReport:Section(7):Cell("PESOCOB"):Hide()
					oReport:Section(7):Cell("INCIDANT"):Hide()
					oReport:Section(7):Cell("INCIDATU"):Hide()
					oReport:Section(7):PrintLine()
					oReport:Section(7):Cell("TEXTO"):Show()
					oReport:Section(7):Cell("QTD"):Show()
					oReport:Section(7):Cell("PESO"):Show()
					oReport:Section(7):Cell("PESOM3"):Show()
					oReport:Section(7):Cell("PESOCOB"):Show()
					oReport:Section(7):Cell("INCIDANT"):Show()
					oReport:Section(7):Cell("INCIDATU"):Show()
					
					oReport:Section(7):Finish()
	
					//--Precisa zerar estes totalizadores apos a impressao
					oReport:Section(5):GetFunction("CIF_CID_QTD_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_PESO_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_PESOM3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_PESOCOB_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT1_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT2_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT4_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT5_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALANT6_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALOUTROS_ANT"):ResetReport()
					oReport:Section(5):GetFunction("CIF_CID_VALTOTAL_ANT"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_PESOM3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALOUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VAROUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VALTOTAL_ATU"):ResetReport()
					oReport:Section(6):GetFunction("CIF_CID_VARTOTAL_ATU"):ResetReport()				
					oReport:Section(5):GetFunction("FOB_CID_QTD_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_PESO_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_PESOM3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_PESOCOB_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT1_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT2_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT4_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT5_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALANT6_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALOUTROS_ANT"):ResetReport()
					oReport:Section(5):GetFunction("FOB_CID_VALTOTAL_ANT"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_PESOM3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALOUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VAROUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VALTOTAL_ATU"):ResetReport()
					oReport:Section(6):GetFunction("FOB_CID_VARTOTAL_ATU"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_QTD_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_PESO_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_PESOM3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_PESOCOB_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT1_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT2_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT3_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT4_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT5_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALANT6_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALOUTROS_ANT"):ResetReport()
					oReport:Section(5):GetFunction("TOT_CID_VALTOTAL_ANT"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_PESOM3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT1_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT2_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT3_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT4_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT5_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARANT6_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALOUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VAROUTROS_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VALTOTAL_ATU"):ResetReport()
					oReport:Section(6):GetFunction("TOT_CID_VARTOTAL_ATU"):ResetReport()
				EndIf
	
				//--Acumula os valores para o Total por Estado
				For nCont1 := 1 To Len(aTotEst)
					For nCont2 := 1 To Len(aTotEst[nCont1])
						aTotEst[nCont1,nCont2] += aTotCid[nCont1,nCont2]
					Next nCont2
				Next nCont1
							
			EndDo
		
			aTrbDados := aClone(aTotEst)
			
			If nOpcRel2 <= 2
				//--Total da UF
				oReport:PrintText(STR0075,oReport:Row(),10) //"Total da UF"
				oReport:PrintText("___________",oReport:Row(),10)
				oReport:Section(7):Init()
				//--CIF - UF
				oReport:Section(7):Cell("TEXTO"):SetValue("CIF")
				oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("CIF_UF_QTD_ANT"):ReportValue())
				oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("CIF_UF_PESO_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("CIF_UF_PESOM3_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("CIF_UF_PESOCOB_ANT"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ANT")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT1_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT2_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT3_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT4_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT5_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALANT6_ANT"):ReportValue())
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALOUTROS_ANT"):ReportValue())
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("CIF_UF_VALTOTAL_ANT"):ReportValue())
				oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
				oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))
				oReport:Section(7):Cell("VARANT1"):Hide()
				oReport:Section(7):Cell("VARANT2"):Hide()
				oReport:Section(7):Cell("VARANT3"):Hide()
				oReport:Section(7):Cell("VARANT4"):Hide()
				oReport:Section(7):Cell("VARANT5"):Hide()
				oReport:Section(7):Cell("VARANT6"):Hide()
				oReport:Section(7):Cell("VAROUTROS"):Hide()
				oReport:Section(7):Cell("VARTOTAL"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("VARANT1"):Show()
				oReport:Section(7):Cell("VARANT2"):Show()
				oReport:Section(7):Cell("VARANT3"):Show()
				oReport:Section(7):Cell("VARANT4"):Show()
				oReport:Section(7):Cell("VARANT5"):Show()
				oReport:Section(7):Cell("VARANT6"):Show()
				oReport:Section(7):Cell("VAROUTROS"):Show()
				oReport:Section(7):Cell("VARTOTAL"):Show()
	
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("CIF_UF_PESOM3_ATU"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ATU")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT1_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT1_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT2_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT2_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT3_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT3_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT4_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT4_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT5_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT5_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALANT6_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALANT6_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALOUTROS_ATU"):ReportValue())
				oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALOUTROS_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("CIF_UF_VALTOTAL_ATU"):ReportValue())
				oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_UF_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_UF_VALTOTAL_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("TEXTO"):Hide()
				oReport:Section(7):Cell("QTD"):Hide()
				oReport:Section(7):Cell("PESO"):Hide()
				oReport:Section(7):Cell("PESOCOB"):Hide()
				oReport:Section(7):Cell("INCIDANT"):Hide()
				oReport:Section(7):Cell("INCIDATU"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("TEXTO"):Show()
				oReport:Section(7):Cell("QTD"):Show()
				oReport:Section(7):Cell("PESO"):Show()
				oReport:Section(7):Cell("PESOM3"):Show()
				oReport:Section(7):Cell("PESOCOB"):Show()
				oReport:Section(7):Cell("INCIDANT"):Show()
				oReport:Section(7):Cell("INCIDATU"):Show()
	
				//--FOB - UF
				oReport:Section(7):Cell("TEXTO"):SetValue("FOB")
				oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("FOB_UF_QTD_ANT"):ReportValue())
				oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("FOB_UF_PESO_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("FOB_UF_PESOM3_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("FOB_UF_PESOCOB_ANT"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ANT")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT1_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT2_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT3_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT4_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT5_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALANT6_ANT"):ReportValue())
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALOUTROS_ANT"):ReportValue())
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("FOB_UF_VALTOTAL_ANT"):ReportValue())
				oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
				oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))
				oReport:Section(7):Cell("VARANT1"):Hide()
				oReport:Section(7):Cell("VARANT2"):Hide()
				oReport:Section(7):Cell("VARANT3"):Hide()
				oReport:Section(7):Cell("VARANT4"):Hide()
				oReport:Section(7):Cell("VARANT5"):Hide()
				oReport:Section(7):Cell("VARANT6"):Hide()
				oReport:Section(7):Cell("VAROUTROS"):Hide()
				oReport:Section(7):Cell("VARTOTAL"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("VARANT1"):Show()
				oReport:Section(7):Cell("VARANT2"):Show()
				oReport:Section(7):Cell("VARANT3"):Show()
				oReport:Section(7):Cell("VARANT4"):Show()
				oReport:Section(7):Cell("VARANT5"):Show()
				oReport:Section(7):Cell("VARANT6"):Show()
				oReport:Section(7):Cell("VAROUTROS"):Show()
				oReport:Section(7):Cell("VARTOTAL"):Show()
	
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("FOB_UF_PESOM3_ATU"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ATU")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT1_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT1_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT2_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT2_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT3_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT3_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT4_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT4_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT5_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT5_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALANT6_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALANT6_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALOUTROS_ATU"):ReportValue())
				oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALOUTROS_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("FOB_UF_VALTOTAL_ATU"):ReportValue())
				oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_UF_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_UF_VALTOTAL_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("TEXTO"):Hide()
				oReport:Section(7):Cell("QTD"):Hide()
				oReport:Section(7):Cell("PESO"):Hide()
				oReport:Section(7):Cell("PESOCOB"):Hide()
				oReport:Section(7):Cell("INCIDANT"):Hide()
				oReport:Section(7):Cell("INCIDATU"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("TEXTO"):Show()
				oReport:Section(7):Cell("QTD"):Show()
				oReport:Section(7):Cell("PESO"):Show()
				oReport:Section(7):Cell("PESOM3"):Show()
				oReport:Section(7):Cell("PESOCOB"):Show()
				oReport:Section(7):Cell("INCIDANT"):Show()
				oReport:Section(7):Cell("INCIDATU"):Show()
				
				//--TOTAL - UF
				oReport:Section(7):Cell("TEXTO"):SetValue("TOT")
				oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("TOT_UF_QTD_ANT"):ReportValue())
				oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("TOT_UF_PESO_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("TOT_UF_PESOM3_ANT"):ReportValue())
				oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("TOT_UF_PESOCOB_ANT"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ANT")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT1_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT2_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT3_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT4_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT5_ANT"):ReportValue())
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALANT6_ANT"):ReportValue())
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALOUTROS_ANT"):ReportValue())
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("TOT_UF_VALTOTAL_ANT"):ReportValue())
				oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
				oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))
				oReport:Section(7):Cell("VARANT1"):Hide()
				oReport:Section(7):Cell("VARANT2"):Hide()
				oReport:Section(7):Cell("VARANT3"):Hide()
				oReport:Section(7):Cell("VARANT4"):Hide()
				oReport:Section(7):Cell("VARANT5"):Hide()
				oReport:Section(7):Cell("VARANT6"):Hide()
				oReport:Section(7):Cell("VAROUTROS"):Hide()
				oReport:Section(7):Cell("VARTOTAL"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("VARANT1"):Show()
				oReport:Section(7):Cell("VARANT2"):Show()
				oReport:Section(7):Cell("VARANT3"):Show()
				oReport:Section(7):Cell("VARANT4"):Show()
				oReport:Section(7):Cell("VARANT5"):Show()
				oReport:Section(7):Cell("VARANT6"):Show()
				oReport:Section(7):Cell("VAROUTROS"):Show()
				oReport:Section(7):Cell("VARTOTAL"):Show()
	
				oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("TOT_UF_PESOM3_ATU"):ReportValue())
				oReport:Section(7):Cell("ITEM"):SetValue("ATU")
				oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT1_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT1_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT2_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT2_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT3_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT3_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT4_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT4_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT5_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT5_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALANT6_ATU"):ReportValue())
				oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALANT6_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALOUTROS_ATU"):ReportValue())
				oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALOUTROS_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("TOT_UF_VALTOTAL_ATU"):ReportValue())
				oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_UF_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_UF_VALTOTAL_ANT"):ReportValue(),1))
				oReport:Section(7):Cell("TEXTO"):Hide()
				oReport:Section(7):Cell("QTD"):Hide()
				oReport:Section(7):Cell("PESO"):Hide()
				oReport:Section(7):Cell("PESOCOB"):Hide()
				oReport:Section(7):Cell("INCIDANT"):Hide()
				oReport:Section(7):Cell("INCIDATU"):Hide()
				oReport:Section(7):PrintLine()
				oReport:Section(7):Cell("TEXTO"):Show()
				oReport:Section(7):Cell("QTD"):Show()
				oReport:Section(7):Cell("PESO"):Show()
				oReport:Section(7):Cell("PESOM3"):Show()
				oReport:Section(7):Cell("PESOCOB"):Show()
				oReport:Section(7):Cell("INCIDANT"):Show()
				oReport:Section(7):Cell("INCIDATU"):Show()
							
				oReport:Section(7):Finish()
			
				//--Precisa zerar estes totalizadores apos a impressao
				oReport:Section(5):GetFunction("CIF_UF_QTD_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_PESO_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_PESOM3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_PESOCOB_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT1_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT2_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT4_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT5_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALANT6_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALOUTROS_ANT"):ResetReport()
				oReport:Section(5):GetFunction("CIF_UF_VALTOTAL_ANT"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALOUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VAROUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VALTOTAL_ATU"):ResetReport()
				oReport:Section(6):GetFunction("CIF_UF_VARTOTAL_ATU"):ResetReport()				
				oReport:Section(5):GetFunction("FOB_UF_QTD_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_PESO_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_PESOM3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_PESOCOB_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT1_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT2_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT4_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT5_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALANT6_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALOUTROS_ANT"):ResetReport()
				oReport:Section(5):GetFunction("FOB_UF_VALTOTAL_ANT"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALOUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VAROUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VALTOTAL_ATU"):ResetReport()
				oReport:Section(6):GetFunction("FOB_UF_VARTOTAL_ATU"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_QTD_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_PESO_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_PESOM3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_PESOCOB_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT1_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT2_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT3_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT4_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT5_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALANT6_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALOUTROS_ANT"):ResetReport()
				oReport:Section(5):GetFunction("TOT_UF_VALTOTAL_ANT"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT1_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT2_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT3_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT4_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT5_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARANT6_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALOUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VAROUTROS_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VALTOTAL_ATU"):ResetReport()
				oReport:Section(6):GetFunction("TOT_UF_VARTOTAL_ATU"):ResetReport()
	
				//--Medias da UF
				aTrbDados := aClone(aTotEst)
	
				oReport:PrintText(STR0076,oReport:Row(),10) //"MEDIAS DA UF"
				oReport:PrintText("____________",oReport:Row(),10)
	
				oReport:Section(8):Init()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
				oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,14])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,14] / aTrbDados[1,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
				oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,22])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,22] / aTrbDados[1,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))			
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
				oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
				oReport:Section(8):Cell("VOLUME"):Hide()
				oReport:Section(8):Cell("VLMERC"):Hide()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[1,22],aTrbDados[1,14],2))
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / aTrbDados[1,1],2),Round(aTrbDados[1,14] / aTrbDados[1,1],2),2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2),Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2),2))
				oReport:Section(8):Cell("PESMEDDOC"):Hide()
				oReport:Section(8):Cell("VLMERKG"):Hide()
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2),Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
				oReport:Section(8):Cell("VOLUME"):Show()
				oReport:Section(8):Cell("VLMERC"):Show()
				oReport:Section(8):Cell("PESMEDDOC"):Show()
				oReport:Section(8):Cell("VLMERKG"):Show()
		
				oReport:SkipLine(1)
		
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
				oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,14])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,14] / aTrbDados[2,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
				oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,22])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,22] / aTrbDados[2,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))			
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
				oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
				oReport:Section(8):Cell("VOLUME"):Hide()
				oReport:Section(8):Cell("VLMERC"):Hide()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[2,22],aTrbDados[2,14],2))
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / aTrbDados[2,1],2),Round(aTrbDados[2,14] / aTrbDados[2,1],2),2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2),Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2),2))
				oReport:Section(8):Cell("PESMEDDOC"):Hide()
				oReport:Section(8):Cell("VLMERKG"):Hide()
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2),Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
				oReport:Section(8):Cell("VOLUME"):Show()
				oReport:Section(8):Cell("VLMERC"):Show()
				oReport:Section(8):Cell("PESMEDDOC"):Show()
				oReport:Section(8):Cell("VLMERKG"):Show()
		
				oReport:SkipLine(1)
				
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
				oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,14])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,14] / aTrbDados[3,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
				oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
				oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
				oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
				oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,22])
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,22] / aTrbDados[3,1],2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2))
				oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
				oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))			
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
				oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
				oReport:Section(8):Cell("VOLUME"):Hide()
				oReport:Section(8):Cell("VLMERC"):Hide()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
				oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[3,22],aTrbDados[3,14],2))
				oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / aTrbDados[3,1],2),Round(aTrbDados[3,14] / aTrbDados[3,1],2),2))
				oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2),Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2),2))
				oReport:Section(8):Cell("PESMEDDOC"):Hide()
				oReport:Section(8):Cell("VLMERKG"):Hide()
				oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2),Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2),2))
				oReport:Section(8):PrintLine()
				oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
				oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
				oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
				oReport:Section(8):Cell("VOLUME"):Show()
				oReport:Section(8):Cell("VLMERC"):Show()
				oReport:Section(8):Cell("PESMEDDOC"):Show()
				oReport:Section(8):Cell("VLMERKG"):Show()
	
				oReport:Section(8):Finish()
	      EndIf
	      
			//--Acumula os valores para o Total por Cliente
			For nCont1 := 1 To Len(aTotCli)
				For nCont2 := 1 To Len(aTotCli[nCont1])
					aTotCli[nCont1,nCont2] += aTotEst[nCont1,nCont2]
				Next nCont2
			Next nCont1	
			
		EndDo

		aTrbDados := aClone(aTotCli)
		
		If nOpcRel2 <= 3
			//--Total do Cliente
			oReport:PrintText(STR0080,oReport:Row(),10) //"Total do Cliente"
			oReport:PrintText("________________",oReport:Row(),10)
			oReport:Section(7):Init()
	
			//--CIF - Cliente
			oReport:Section(7):Cell("TEXTO"):SetValue("CIF")
			oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_QTD_ANT"):ReportValue())
			oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_PESO_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_PESOCOB_ANT"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ANT")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALOUTROS_ANT"):ReportValue())
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("CIF_CLI_VALTOTAL_ANT"):ReportValue())
			oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
			oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))
			oReport:Section(7):Cell("VARANT1"):Hide()
			oReport:Section(7):Cell("VARANT2"):Hide()
			oReport:Section(7):Cell("VARANT3"):Hide()
			oReport:Section(7):Cell("VARANT4"):Hide()
			oReport:Section(7):Cell("VARANT5"):Hide()
			oReport:Section(7):Cell("VARANT6"):Hide()
			oReport:Section(7):Cell("VAROUTROS"):Hide()
			oReport:Section(7):Cell("VARTOTAL"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("VARANT1"):Show()
			oReport:Section(7):Cell("VARANT2"):Show()
			oReport:Section(7):Cell("VARANT3"):Show()
			oReport:Section(7):Cell("VARANT4"):Show()
			oReport:Section(7):Cell("VARANT5"):Show()
			oReport:Section(7):Cell("VARANT6"):Show()
			oReport:Section(7):Cell("VAROUTROS"):Show()
			oReport:Section(7):Cell("VARTOTAL"):Show()
	
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ATU")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT1_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT1_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT2_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT3_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT4_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT5_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALANT6_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALOUTROS_ATU"):ReportValue())
			oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALOUTROS_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("CIF_CLI_VALTOTAL_ATU"):ReportValue())
			oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_CLI_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_CLI_VALTOTAL_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("TEXTO"):Hide()
			oReport:Section(7):Cell("QTD"):Hide()
			oReport:Section(7):Cell("PESO"):Hide()
			oReport:Section(7):Cell("PESOCOB"):Hide()
			oReport:Section(7):Cell("INCIDANT"):Hide()
			oReport:Section(7):Cell("INCIDATU"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("TEXTO"):Show()
			oReport:Section(7):Cell("QTD"):Show()
			oReport:Section(7):Cell("PESO"):Show()
			oReport:Section(7):Cell("PESOM3"):Show()
			oReport:Section(7):Cell("PESOCOB"):Show()
			oReport:Section(7):Cell("INCIDANT"):Show()
			oReport:Section(7):Cell("INCIDATU"):Show()
	
			//--FOB - Cliente
			oReport:Section(7):Cell("TEXTO"):SetValue("FOB")
			oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_QTD_ANT"):ReportValue())
			oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_PESO_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_PESOCOB_ANT"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ANT")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALOUTROS_ANT"):ReportValue())
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("FOB_CLI_VALTOTAL_ANT"):ReportValue())
			oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
			oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))
			oReport:Section(7):Cell("VARANT1"):Hide()
			oReport:Section(7):Cell("VARANT2"):Hide()
			oReport:Section(7):Cell("VARANT3"):Hide()
			oReport:Section(7):Cell("VARANT4"):Hide()
			oReport:Section(7):Cell("VARANT5"):Hide()
			oReport:Section(7):Cell("VARANT6"):Hide()
			oReport:Section(7):Cell("VAROUTROS"):Hide()
			oReport:Section(7):Cell("VARTOTAL"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("VARANT1"):Show()
			oReport:Section(7):Cell("VARANT2"):Show()
			oReport:Section(7):Cell("VARANT3"):Show()
			oReport:Section(7):Cell("VARANT4"):Show()
			oReport:Section(7):Cell("VARANT5"):Show()
			oReport:Section(7):Cell("VARANT6"):Show()
			oReport:Section(7):Cell("VAROUTROS"):Show()
			oReport:Section(7):Cell("VARTOTAL"):Show()
	
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ATU")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT1_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT1_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT2_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT3_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT4_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT5_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALANT6_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALOUTROS_ATU"):ReportValue())
			oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALOUTROS_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("FOB_CLI_VALTOTAL_ATU"):ReportValue())
			oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_CLI_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_CLI_VALTOTAL_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("TEXTO"):Hide()
			oReport:Section(7):Cell("QTD"):Hide()
			oReport:Section(7):Cell("PESO"):Hide()
			oReport:Section(7):Cell("PESOCOB"):Hide()
			oReport:Section(7):Cell("INCIDANT"):Hide()
			oReport:Section(7):Cell("INCIDATU"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("TEXTO"):Show()
			oReport:Section(7):Cell("QTD"):Show()
			oReport:Section(7):Cell("PESO"):Show()
			oReport:Section(7):Cell("PESOM3"):Show()
			oReport:Section(7):Cell("PESOCOB"):Show()
			oReport:Section(7):Cell("INCIDANT"):Show()
			oReport:Section(7):Cell("INCIDATU"):Show()
			
			//--TOTAL - Cliente
			oReport:Section(7):Cell("TEXTO"):SetValue("TOT")
			oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_QTD_ANT"):ReportValue())
			oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_PESO_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_PESOM3_ANT"):ReportValue())
			oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_PESOCOB_ANT"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ANT")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT1_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT2_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT3_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT4_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT5_ANT"):ReportValue())
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALANT6_ANT"):ReportValue())
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALOUTROS_ANT"):ReportValue())
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("TOT_CLI_VALTOTAL_ANT"):ReportValue())
			oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
			oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))
			oReport:Section(7):Cell("VARANT1"):Hide()
			oReport:Section(7):Cell("VARANT2"):Hide()
			oReport:Section(7):Cell("VARANT3"):Hide()
			oReport:Section(7):Cell("VARANT4"):Hide()
			oReport:Section(7):Cell("VARANT5"):Hide()
			oReport:Section(7):Cell("VARANT6"):Hide()
			oReport:Section(7):Cell("VAROUTROS"):Hide()
			oReport:Section(7):Cell("VARTOTAL"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("VARANT1"):Show()
			oReport:Section(7):Cell("VARANT2"):Show()
			oReport:Section(7):Cell("VARANT3"):Show()
			oReport:Section(7):Cell("VARANT4"):Show()
			oReport:Section(7):Cell("VARANT5"):Show()
			oReport:Section(7):Cell("VARANT6"):Show()
			oReport:Section(7):Cell("VAROUTROS"):Show()
			oReport:Section(7):Cell("VARTOTAL"):Show()
	
			oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_PESOM3_ATU"):ReportValue())
			oReport:Section(7):Cell("ITEM"):SetValue("ATU")
			oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT1_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT1_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT2_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT2_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT3_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT3_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT4_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT4_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT5_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT5_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALANT6_ATU"):ReportValue())
			oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALANT6_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALOUTROS_ATU"):ReportValue())
			oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALOUTROS_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("TOT_CLI_VALTOTAL_ATU"):ReportValue())
			oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_CLI_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_CLI_VALTOTAL_ANT"):ReportValue(),1))
			oReport:Section(7):Cell("TEXTO"):Hide()
			oReport:Section(7):Cell("QTD"):Hide()
			oReport:Section(7):Cell("PESO"):Hide()
			oReport:Section(7):Cell("PESOCOB"):Hide()
			oReport:Section(7):Cell("INCIDANT"):Hide()
			oReport:Section(7):Cell("INCIDATU"):Hide()
			oReport:Section(7):PrintLine()
			oReport:Section(7):Cell("TEXTO"):Show()
			oReport:Section(7):Cell("QTD"):Show()
			oReport:Section(7):Cell("PESO"):Show()
			oReport:Section(7):Cell("PESOM3"):Show()
			oReport:Section(7):Cell("PESOCOB"):Show()
			oReport:Section(7):Cell("INCIDANT"):Show()
			oReport:Section(7):Cell("INCIDATU"):Show()
			
			oReport:Section(7):Finish()
			
			//--Medias do Cliente
			oReport:PrintText(STR0081,oReport:Row(),10) //"MEDIAS DO CLIENTE"
			oReport:PrintText("_________________",oReport:Row(),10)
			
			oReport:Section(8):Init()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
			oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,14])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,14] / aTrbDados[1,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
			oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,22])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,22] / aTrbDados[1,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))			
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
			oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
			oReport:Section(8):Cell("VOLUME"):Hide()
			oReport:Section(8):Cell("VLMERC"):Hide()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[1,22],aTrbDados[1,14],2))
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / aTrbDados[1,1],2),Round(aTrbDados[1,14] / aTrbDados[1,1],2),2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2),Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2),2))
			oReport:Section(8):Cell("PESMEDDOC"):Hide()
			oReport:Section(8):Cell("VLMERKG"):Hide()
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2),Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
			oReport:Section(8):Cell("VOLUME"):Show()
			oReport:Section(8):Cell("VLMERC"):Show()
			oReport:Section(8):Cell("PESMEDDOC"):Show()
			oReport:Section(8):Cell("VLMERKG"):Show()
	
			oReport:SkipLine(1)
	
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
			oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,14])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,14] / aTrbDados[2,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
			oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,22])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,22] / aTrbDados[2,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))			
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
			oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
			oReport:Section(8):Cell("VOLUME"):Hide()
			oReport:Section(8):Cell("VLMERC"):Hide()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[2,22],aTrbDados[2,14],2))
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / aTrbDados[2,1],2),Round(aTrbDados[2,14] / aTrbDados[2,1],2),2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2),Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2),2))
			oReport:Section(8):Cell("PESMEDDOC"):Hide()
			oReport:Section(8):Cell("VLMERKG"):Hide()
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2),Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
			oReport:Section(8):Cell("VOLUME"):Show()
			oReport:Section(8):Cell("VLMERC"):Show()
			oReport:Section(8):Cell("PESMEDDOC"):Show()
			oReport:Section(8):Cell("VLMERKG"):Show()
	
			oReport:SkipLine(1)
			
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
			oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,14])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,14] / aTrbDados[3,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
			oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
			oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
			oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
			oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,22])
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,22] / aTrbDados[3,1],2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2))
			oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
			oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))			
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
			oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
			oReport:Section(8):Cell("VOLUME"):Hide()
			oReport:Section(8):Cell("VLMERC"):Hide()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
			oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[3,22],aTrbDados[3,14],2))
			oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / aTrbDados[3,1],2),Round(aTrbDados[3,14] / aTrbDados[3,1],2),2))
			oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2),Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2),2))
			oReport:Section(8):Cell("PESMEDDOC"):Hide()
			oReport:Section(8):Cell("VLMERKG"):Hide()
			oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2),Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2),2))
			oReport:Section(8):PrintLine()
			oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
			oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
			oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
			oReport:Section(8):Cell("VOLUME"):Show()
			oReport:Section(8):Cell("VLMERC"):Show()
			oReport:Section(8):Cell("PESMEDDOC"):Show()
			oReport:Section(8):Cell("VLMERKG"):Show()
	
			oReport:Section(8):Finish()
			
			//--Precisa zerar estes totalizadores apos a impressao
			oReport:Section(5):GetFunction("CIF_CLI_QTD_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_PESO_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_PESOCOB_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALOUTROS_ANT"):ResetReport()
			oReport:Section(5):GetFunction("CIF_CLI_VALTOTAL_ANT"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALOUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VAROUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VALTOTAL_ATU"):ResetReport()
			oReport:Section(6):GetFunction("CIF_CLI_VARTOTAL_ATU"):ResetReport()				
			oReport:Section(5):GetFunction("FOB_CLI_QTD_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_PESO_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_PESOCOB_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALOUTROS_ANT"):ResetReport()
			oReport:Section(5):GetFunction("FOB_CLI_VALTOTAL_ANT"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALOUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VAROUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VALTOTAL_ATU"):ResetReport()
			oReport:Section(6):GetFunction("FOB_CLI_VARTOTAL_ATU"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_QTD_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_PESO_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_PESOM3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_PESOCOB_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT1_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT2_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT3_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT4_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT5_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALANT6_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALOUTROS_ANT"):ResetReport()
			oReport:Section(5):GetFunction("TOT_CLI_VALTOTAL_ANT"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT1_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT2_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT3_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT4_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT5_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARANT6_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALOUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VAROUTROS_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VALTOTAL_ATU"):ResetReport()
			oReport:Section(6):GetFunction("TOT_CLI_VARTOTAL_ATU"):ResetReport()
		EndIf
		
		//--Acumula os valores para o Total da Filial
		For nCont1 := 1 To Len(aTotFil)
			For nCont2 := 1 To Len(aTotFil[nCont1])
				aTotFil[nCont1,nCont2] += aTotCli[nCont1,nCont2]
			Next nCont2
		Next nCont1		

	EndDo

	aTrbDados := aClone(aTotFil)
	
	If nOpcRel2 <= 4
		//--Total da Filial Negociacao
		oReport:PrintText(STR0082,oReport:Row(),10) //"Total da Filial Negociacao"
		oReport:PrintText("__________________________",oReport:Row(),10)
		oReport:Section(7):Init()
		//--CIF - Filial de Negociacao
		oReport:Section(7):Cell("TEXTO"):SetValue("CIF")
		oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_QTD_ANT"):ReportValue())
		oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_PESO_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_PESOM3_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_PESOCOB_ANT"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ANT")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT1_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT2_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT3_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT4_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT5_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALANT6_ANT"):ReportValue())
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALOUTROS_ANT"):ReportValue())
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("CIF_FIL_VALTOTAL_ANT"):ReportValue())
		oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
		oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))
		oReport:Section(7):Cell("VARANT1"):Hide()
		oReport:Section(7):Cell("VARANT2"):Hide()
		oReport:Section(7):Cell("VARANT3"):Hide()
		oReport:Section(7):Cell("VARANT4"):Hide()
		oReport:Section(7):Cell("VARANT5"):Hide()
		oReport:Section(7):Cell("VARANT6"):Hide()
		oReport:Section(7):Cell("VAROUTROS"):Hide()
		oReport:Section(7):Cell("VARTOTAL"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("VARANT1"):Show()
		oReport:Section(7):Cell("VARANT2"):Show()
		oReport:Section(7):Cell("VARANT3"):Show()
		oReport:Section(7):Cell("VARANT4"):Show()
		oReport:Section(7):Cell("VARANT5"):Show()
		oReport:Section(7):Cell("VARANT6"):Show()
		oReport:Section(7):Cell("VAROUTROS"):Show()
		oReport:Section(7):Cell("VARTOTAL"):Show()
	
		oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_PESOM3_ATU"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ATU")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT1_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT1_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT2_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT2_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT3_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT3_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT4_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT4_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT5_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT5_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALANT6_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALANT6_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALOUTROS_ATU"):ReportValue())
		oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALOUTROS_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("CIF_FIL_VALTOTAL_ATU"):ReportValue())
		oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_FIL_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_FIL_VALTOTAL_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("TEXTO"):Hide()
		oReport:Section(7):Cell("QTD"):Hide()
		oReport:Section(7):Cell("PESO"):Hide()
		oReport:Section(7):Cell("PESOCOB"):Hide()
		oReport:Section(7):Cell("INCIDANT"):Hide()
		oReport:Section(7):Cell("INCIDATU"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("TEXTO"):Show()
		oReport:Section(7):Cell("QTD"):Show()
		oReport:Section(7):Cell("PESO"):Show()
		oReport:Section(7):Cell("PESOM3"):Show()
		oReport:Section(7):Cell("PESOCOB"):Show()
		oReport:Section(7):Cell("INCIDANT"):Show()
		oReport:Section(7):Cell("INCIDATU"):Show()
	
		//--FOB - Filial de Negociacao
		oReport:Section(7):Cell("TEXTO"):SetValue("FOB")
		oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_QTD_ANT"):ReportValue())
		oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_PESO_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_PESOM3_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_PESOCOB_ANT"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ANT")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT1_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT2_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT3_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT4_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT5_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALANT6_ANT"):ReportValue())
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALOUTROS_ANT"):ReportValue())
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("FOB_FIL_VALTOTAL_ANT"):ReportValue())
		oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
		oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))
		oReport:Section(7):Cell("VARANT1"):Hide()
		oReport:Section(7):Cell("VARANT2"):Hide()
		oReport:Section(7):Cell("VARANT3"):Hide()
		oReport:Section(7):Cell("VARANT4"):Hide()
		oReport:Section(7):Cell("VARANT5"):Hide()
		oReport:Section(7):Cell("VARANT6"):Hide()
		oReport:Section(7):Cell("VAROUTROS"):Hide()
		oReport:Section(7):Cell("VARTOTAL"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("VARANT1"):Show()
		oReport:Section(7):Cell("VARANT2"):Show()
		oReport:Section(7):Cell("VARANT3"):Show()
		oReport:Section(7):Cell("VARANT4"):Show()
		oReport:Section(7):Cell("VARANT5"):Show()
		oReport:Section(7):Cell("VARANT6"):Show()
		oReport:Section(7):Cell("VAROUTROS"):Show()
		oReport:Section(7):Cell("VARTOTAL"):Show()
	
		oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_PESOM3_ATU"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ATU")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT1_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT1_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT2_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT2_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT3_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT3_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT4_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT4_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT5_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT5_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALANT6_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALANT6_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALOUTROS_ATU"):ReportValue())
		oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALOUTROS_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("FOB_FIL_VALTOTAL_ATU"):ReportValue())
		oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_FIL_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_FIL_VALTOTAL_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("TEXTO"):Hide()
		oReport:Section(7):Cell("QTD"):Hide()
		oReport:Section(7):Cell("PESO"):Hide()
		oReport:Section(7):Cell("PESOCOB"):Hide()
		oReport:Section(7):Cell("INCIDANT"):Hide()
		oReport:Section(7):Cell("INCIDATU"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("TEXTO"):Show()
		oReport:Section(7):Cell("QTD"):Show()
		oReport:Section(7):Cell("PESO"):Show()
		oReport:Section(7):Cell("PESOM3"):Show()
		oReport:Section(7):Cell("PESOCOB"):Show()
		oReport:Section(7):Cell("INCIDANT"):Show()
		oReport:Section(7):Cell("INCIDATU"):Show()
		
		//--TOTAL - Filial de Negociacao
		oReport:Section(7):Cell("TEXTO"):SetValue("TOT")
		oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_QTD_ANT"):ReportValue())
		oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_PESO_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_PESOM3_ANT"):ReportValue())
		oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_PESOCOB_ANT"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ANT")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT1_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT2_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT3_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT4_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT5_ANT"):ReportValue())
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALANT6_ANT"):ReportValue())
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALOUTROS_ANT"):ReportValue())
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("TOT_FIL_VALTOTAL_ANT"):ReportValue())
		oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
		oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))
		oReport:Section(7):Cell("VARANT1"):Hide()
		oReport:Section(7):Cell("VARANT2"):Hide()
		oReport:Section(7):Cell("VARANT3"):Hide()
		oReport:Section(7):Cell("VARANT4"):Hide()
		oReport:Section(7):Cell("VARANT5"):Hide()
		oReport:Section(7):Cell("VARANT6"):Hide()
		oReport:Section(7):Cell("VAROUTROS"):Hide()
		oReport:Section(7):Cell("VARTOTAL"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("VARANT1"):Show()
		oReport:Section(7):Cell("VARANT2"):Show()
		oReport:Section(7):Cell("VARANT3"):Show()
		oReport:Section(7):Cell("VARANT4"):Show()
		oReport:Section(7):Cell("VARANT5"):Show()
		oReport:Section(7):Cell("VARANT6"):Show()
		oReport:Section(7):Cell("VAROUTROS"):Show()
		oReport:Section(7):Cell("VARTOTAL"):Show()
	
      oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_PESOM3_ATU"):ReportValue())
		oReport:Section(7):Cell("ITEM"):SetValue("ATU")
		oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT1_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT1_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT2_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT2_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT3_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT3_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT4_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT4_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT5_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT5_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALANT6_ATU"):ReportValue())
		oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALANT6_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALOUTROS_ATU"):ReportValue())
		oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALOUTROS_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("TOT_FIL_VALTOTAL_ATU"):ReportValue())
		oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_FIL_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_FIL_VALTOTAL_ANT"):ReportValue(),1))
		oReport:Section(7):Cell("TEXTO"):Hide()
		oReport:Section(7):Cell("QTD"):Hide()
		oReport:Section(7):Cell("PESO"):Hide()
		oReport:Section(7):Cell("PESOCOB"):Hide()
		oReport:Section(7):Cell("INCIDANT"):Hide()
		oReport:Section(7):Cell("INCIDATU"):Hide()
		oReport:Section(7):PrintLine()
		oReport:Section(7):Cell("TEXTO"):Show()
		oReport:Section(7):Cell("QTD"):Show()
		oReport:Section(7):Cell("PESO"):Show()
		oReport:Section(7):Cell("PESOM3"):Show()
		oReport:Section(7):Cell("PESOCOB"):Show()
		oReport:Section(7):Cell("INCIDANT"):Show()
		oReport:Section(7):Cell("INCIDATU"):Show()
		
		oReport:Section(7):Finish()
		
		//--Medias da Filial de Negociacao	
		oReport:PrintText(STR0083,oReport:Row(),10) //"MEDIAS DA FILIAL"
		oReport:PrintText("________________",oReport:Row(),10)
		
		oReport:Section(8):Init()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
		oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,14])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,14] / aTrbDados[1,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
		oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,22])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,22] / aTrbDados[1,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))			
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
		oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
		oReport:Section(8):Cell("VOLUME"):Hide()
		oReport:Section(8):Cell("VLMERC"):Hide()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[1,22],aTrbDados[1,14],2))
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / aTrbDados[1,1],2),Round(aTrbDados[1,14] / aTrbDados[1,1],2),2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2),Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2),2))
		oReport:Section(8):Cell("PESMEDDOC"):Hide()
		oReport:Section(8):Cell("VLMERKG"):Hide()
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2),Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
		oReport:Section(8):Cell("VOLUME"):Show()
		oReport:Section(8):Cell("VLMERC"):Show()
		oReport:Section(8):Cell("PESMEDDOC"):Show()
		oReport:Section(8):Cell("VLMERKG"):Show()
	
		oReport:SkipLine(1)
	
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
		oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,14])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,14] / aTrbDados[2,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
		oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,22])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,22] / aTrbDados[2,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))			
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
		oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
		oReport:Section(8):Cell("VOLUME"):Hide()
		oReport:Section(8):Cell("VLMERC"):Hide()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[2,22],aTrbDados[2,14],2))
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / aTrbDados[2,1],2),Round(aTrbDados[2,14] / aTrbDados[2,1],2),2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2),Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2),2))
		oReport:Section(8):Cell("PESMEDDOC"):Hide()
		oReport:Section(8):Cell("VLMERKG"):Hide()
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2),Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
		oReport:Section(8):Cell("VOLUME"):Show()
		oReport:Section(8):Cell("VLMERC"):Show()
		oReport:Section(8):Cell("PESMEDDOC"):Show()
		oReport:Section(8):Cell("VLMERKG"):Show()
	
		oReport:SkipLine(1)
		
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
		oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,14])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,14] / aTrbDados[3,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
		oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
		oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
		oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
		oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,22])
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,22] / aTrbDados[3,1],2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2))
		oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
		oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))			
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
		oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
		oReport:Section(8):Cell("VOLUME"):Hide()
		oReport:Section(8):Cell("VLMERC"):Hide()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
		oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[3,22],aTrbDados[3,14],2))
		oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / aTrbDados[3,1],2),Round(aTrbDados[3,14] / aTrbDados[3,1],2),2))
		oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2),Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2),2))
		oReport:Section(8):Cell("PESMEDDOC"):Hide()
		oReport:Section(8):Cell("VLMERKG"):Hide()
		oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2),Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2),2))
		oReport:Section(8):PrintLine()
		oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
		oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
		oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
		oReport:Section(8):Cell("VOLUME"):Show()
		oReport:Section(8):Cell("VLMERC"):Show()
		oReport:Section(8):Cell("PESMEDDOC"):Show()
		oReport:Section(8):Cell("VLMERKG"):Show()
	
		oReport:Section(8):Finish()
		
		//--Precisa zerar estes totalizadores apos a impressao
		oReport:Section(5):GetFunction("CIF_FIL_QTD_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_PESO_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_PESOM3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_PESOCOB_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT1_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT2_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT4_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT5_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALANT6_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALOUTROS_ANT"):ResetReport()
		oReport:Section(5):GetFunction("CIF_FIL_VALTOTAL_ANT"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALOUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VAROUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VALTOTAL_ATU"):ResetReport()
		oReport:Section(6):GetFunction("CIF_FIL_VARTOTAL_ATU"):ResetReport()				
		oReport:Section(5):GetFunction("FOB_FIL_QTD_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_PESO_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_PESOM3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_PESOCOB_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT1_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT2_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT4_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT5_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALANT6_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALOUTROS_ANT"):ResetReport()
		oReport:Section(5):GetFunction("FOB_FIL_VALTOTAL_ANT"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_PESOM3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALOUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VAROUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VALTOTAL_ATU"):ResetReport()
		oReport:Section(6):GetFunction("FOB_FIL_VARTOTAL_ATU"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_QTD_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_PESO_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_PESOM3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_PESOCOB_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT1_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT2_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT3_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT4_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT5_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALANT6_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALOUTROS_ANT"):ResetReport()
		oReport:Section(5):GetFunction("TOT_FIL_VALTOTAL_ANT"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_PESOM3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT1_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT2_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT3_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT4_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT5_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARANT6_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALOUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VAROUTROS_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VALTOTAL_ATU"):ResetReport()
		oReport:Section(6):GetFunction("TOT_FIL_VARTOTAL_ATU"):ResetReport()
	EndIf
	
	//--Acumula os valores para o Total Geral Empresa
	For nCont1 := 1 To Len(aTotGer)
		For nCont2 := 1 To Len(aTotGer[nCont1])
			aTotGer[nCont1,nCont2] += aTotFil[nCont1,nCont2]
		Next nCont2
	Next nCont1

EndDo

aTrbDados := aClone(aTotGer)

//--Total Geral Empresa
oReport:PrintText(STR0084,oReport:Row(),10) //"Total Geral Empresa"
oReport:PrintText("___________________",oReport:Row(),10)
oReport:Section(7):Init()
//--CIF - Geral Empresa
oReport:Section(7):Cell("TEXTO"):SetValue("CIF")
oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("CIF_GER_QTD_ANT"):ReportValue())
oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("CIF_GER_PESO_ANT"):ReportValue())
oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("CIF_GER_PESOM3_ANT"):ReportValue())
oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("CIF_GER_PESOCOB_ANT"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ANT")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT1_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT2_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT3_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT4_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT5_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALANT6_ANT"):ReportValue())
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALOUTROS_ANT"):ReportValue())
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("CIF_GER_VALTOTAL_ANT"):ReportValue())
oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))
oReport:Section(7):Cell("VARANT1"):Hide()
oReport:Section(7):Cell("VARANT2"):Hide()
oReport:Section(7):Cell("VARANT3"):Hide()
oReport:Section(7):Cell("VARANT4"):Hide()
oReport:Section(7):Cell("VARANT5"):Hide()
oReport:Section(7):Cell("VARANT6"):Hide()
oReport:Section(7):Cell("VAROUTROS"):Hide()
oReport:Section(7):Cell("VARTOTAL"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("VARANT1"):Show()
oReport:Section(7):Cell("VARANT2"):Show()
oReport:Section(7):Cell("VARANT3"):Show()
oReport:Section(7):Cell("VARANT4"):Show()
oReport:Section(7):Cell("VARANT5"):Show()
oReport:Section(7):Cell("VARANT6"):Show()
oReport:Section(7):Cell("VAROUTROS"):Show()
oReport:Section(7):Cell("VARTOTAL"):Show()

oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("CIF_GER_PESOM3_ATU"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ATU")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT1_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT2_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT3_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT4_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT5_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALANT6_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALOUTROS_ATU"):ReportValue())
oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALOUTROS_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("CIF_GER_VALTOTAL_ATU"):ReportValue())
oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("CIF_GER_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("CIF_GER_VALTOTAL_ANT"):ReportValue(),1))
oReport:Section(7):Cell("TEXTO"):Hide()
oReport:Section(7):Cell("QTD"):Hide()
oReport:Section(7):Cell("PESO"):Hide()
oReport:Section(7):Cell("PESOCOB"):Hide()
oReport:Section(7):Cell("INCIDANT"):Hide()
oReport:Section(7):Cell("INCIDATU"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("TEXTO"):Show()
oReport:Section(7):Cell("QTD"):Show()
oReport:Section(7):Cell("PESO"):Show()
oReport:Section(7):Cell("PESOM3"):Show()
oReport:Section(7):Cell("PESOCOB"):Show()
oReport:Section(7):Cell("INCIDANT"):Show()
oReport:Section(7):Cell("INCIDATU"):Show()

//--FOB - Geral Empresa
oReport:Section(7):Cell("TEXTO"):SetValue("FOB")
oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("FOB_GER_QTD_ANT"):ReportValue())
oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("FOB_GER_PESO_ANT"):ReportValue())
oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("FOB_GER_PESOM3_ANT"):ReportValue())
oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("FOB_GER_PESOCOB_ANT"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ANT")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT1_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT2_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT3_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT4_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT5_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALANT6_ANT"):ReportValue())
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALOUTROS_ANT"):ReportValue())
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("FOB_GER_VALTOTAL_ANT"):ReportValue())
oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))
oReport:Section(7):Cell("VARANT1"):Hide()
oReport:Section(7):Cell("VARANT2"):Hide()
oReport:Section(7):Cell("VARANT3"):Hide()
oReport:Section(7):Cell("VARANT4"):Hide()
oReport:Section(7):Cell("VARANT5"):Hide()
oReport:Section(7):Cell("VARANT6"):Hide()
oReport:Section(7):Cell("VAROUTROS"):Hide()
oReport:Section(7):Cell("VARTOTAL"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("VARANT1"):Show()
oReport:Section(7):Cell("VARANT2"):Show()
oReport:Section(7):Cell("VARANT3"):Show()
oReport:Section(7):Cell("VARANT4"):Show()
oReport:Section(7):Cell("VARANT5"):Show()
oReport:Section(7):Cell("VARANT6"):Show()
oReport:Section(7):Cell("VAROUTROS"):Show()
oReport:Section(7):Cell("VARTOTAL"):Show()

oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("FOB_GER_PESOM3_ATU"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ATU")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT1_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT2_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT3_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT4_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT5_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALANT6_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALOUTROS_ATU"):ReportValue())
oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALOUTROS_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("FOB_GER_VALTOTAL_ATU"):ReportValue())
oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("FOB_GER_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("FOB_GER_VALTOTAL_ANT"):ReportValue(),1))
oReport:Section(7):Cell("TEXTO"):Hide()
oReport:Section(7):Cell("QTD"):Hide()
oReport:Section(7):Cell("PESO"):Hide()
oReport:Section(7):Cell("PESOCOB"):Hide()
oReport:Section(7):Cell("INCIDANT"):Hide()
oReport:Section(7):Cell("INCIDATU"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("TEXTO"):Show()
oReport:Section(7):Cell("QTD"):Show()
oReport:Section(7):Cell("PESO"):Show()
oReport:Section(7):Cell("PESOM3"):Show()
oReport:Section(7):Cell("PESOCOB"):Show()
oReport:Section(7):Cell("INCIDANT"):Show()
oReport:Section(7):Cell("INCIDATU"):Show()

//--TOTAL - Geral Empresa
oReport:Section(7):Cell("TEXTO"):SetValue("TOT")
oReport:Section(7):Cell("QTD"):SetValue(oReport:Section(5):GetFunction("TOT_GER_QTD_ANT"):ReportValue())
oReport:Section(7):Cell("PESO"):SetValue(oReport:Section(5):GetFunction("TOT_GER_PESO_ANT"):ReportValue())
oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(5):GetFunction("TOT_GER_PESOM3_ANT"):ReportValue())
oReport:Section(7):Cell("PESOCOB"):SetValue(oReport:Section(5):GetFunction("TOT_GER_PESOCOB_ANT"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ANT")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT1_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT2_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT3_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT4_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT5_ANT"):ReportValue())
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALANT6_ANT"):ReportValue())
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALOUTROS_ANT"):ReportValue())
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(5):GetFunction("TOT_GER_VALTOTAL_ANT"):ReportValue())
oReport:Section(7):Cell("INCIDANT"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
oReport:Section(7):Cell("INCIDATU"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))
oReport:Section(7):Cell("VARANT1"):Hide()
oReport:Section(7):Cell("VARANT2"):Hide()
oReport:Section(7):Cell("VARANT3"):Hide()
oReport:Section(7):Cell("VARANT4"):Hide()
oReport:Section(7):Cell("VARANT5"):Hide()
oReport:Section(7):Cell("VARANT6"):Hide()
oReport:Section(7):Cell("VAROUTROS"):Hide()
oReport:Section(7):Cell("VARTOTAL"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("VARANT1"):Show()
oReport:Section(7):Cell("VARANT2"):Show()
oReport:Section(7):Cell("VARANT3"):Show()
oReport:Section(7):Cell("VARANT4"):Show()
oReport:Section(7):Cell("VARANT5"):Show()
oReport:Section(7):Cell("VARANT6"):Show()
oReport:Section(7):Cell("VAROUTROS"):Show()
oReport:Section(7):Cell("VARTOTAL"):Show()

oReport:Section(7):Cell("PESOM3"):SetValue(oReport:Section(6):GetFunction("TOT_GER_PESOM3_ATU"):ReportValue())
oReport:Section(7):Cell("ITEM"):SetValue("ATU")
oReport:Section(7):Cell("VALANT1"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT1_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT1"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT1_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT1_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT2"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT2_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT2"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT2_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT2_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT3"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT3_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT3"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT3_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT3_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT4"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT4_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT4"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT4_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT4_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT5"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT5_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT5"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT5_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT5_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALANT6"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALANT6_ATU"):ReportValue())
oReport:Section(7):Cell("VARANT6"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALANT6_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALANT6_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALOUTROS"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALOUTROS_ATU"):ReportValue())
oReport:Section(7):Cell("VAROUTROS"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALOUTROS_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALOUTROS_ANT"):ReportValue(),1))
oReport:Section(7):Cell("VALTOTAL"):SetValue(oReport:Section(6):GetFunction("TOT_GER_VALTOTAL_ATU"):ReportValue())
oReport:Section(7):Cell("VARTOTAL"):SetValue(TMSR510Var(oReport:Section(6):GetFunction("TOT_GER_VALTOTAL_ATU"):ReportValue(),oReport:Section(5):GetFunction("TOT_GER_VALTOTAL_ANT"):ReportValue(),1))
oReport:Section(7):Cell("TEXTO"):Hide()
oReport:Section(7):Cell("QTD"):Hide()
oReport:Section(7):Cell("PESO"):Hide()
oReport:Section(7):Cell("PESOCOB"):Hide()
oReport:Section(7):Cell("INCIDANT"):Hide()
oReport:Section(7):Cell("INCIDATU"):Hide()
oReport:Section(7):PrintLine()
oReport:Section(7):Cell("TEXTO"):Show()
oReport:Section(7):Cell("QTD"):Show()
oReport:Section(7):Cell("PESO"):Show()
oReport:Section(7):Cell("PESOM3"):Show()
oReport:Section(7):Cell("PESOCOB"):Show()
oReport:Section(7):Cell("INCIDANT"):Show()
oReport:Section(7):Cell("INCIDATU"):Show()

oReport:Section(7):Finish()

//--Medias Gerais
oReport:PrintText(STR0085,oReport:Row(),10) //"MEDIAS GERAIS"
oReport:PrintText("_____________",oReport:Row(),10)

oReport:Section(8):Init()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,14])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,14] / aTrbDados[1,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[1,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[1,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[1,22])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[1,22] / aTrbDados[1,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[1,2] / aTrbDados[1,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[1,6] / aTrbDados[1,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2))			
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
oReport:Section(8):Cell("CIFFOB"):SetValue("CIF")
oReport:Section(8):Cell("VOLUME"):Hide()
oReport:Section(8):Cell("VLMERC"):Hide()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[1,22],aTrbDados[1,14],2))
oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / aTrbDados[1,1],2),Round(aTrbDados[1,14] / aTrbDados[1,1],2),2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[1,22] / (aTrbDados[1,2] / 1000),2),Round(aTrbDados[1,14] / (aTrbDados[1,2] / 1000),2),2))
oReport:Section(8):Cell("PESMEDDOC"):Hide()
oReport:Section(8):Cell("VLMERKG"):Hide()
oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[1,22] * 100) / aTrbDados[1,6]),2),Round(((aTrbDados[1,14] * 100) / aTrbDados[1,6]),2),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
oReport:Section(8):Cell("VOLUME"):Show()
oReport:Section(8):Cell("VLMERC"):Show()
oReport:Section(8):Cell("PESMEDDOC"):Show()
oReport:Section(8):Cell("VLMERKG"):Show()

oReport:SkipLine(1)

oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,14])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,14] / aTrbDados[2,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[2,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[2,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[2,22])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[2,22] / aTrbDados[2,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[2,2] / aTrbDados[2,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[2,6] / aTrbDados[2,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2))			
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
oReport:Section(8):Cell("CIFFOB"):SetValue("FOB")
oReport:Section(8):Cell("VOLUME"):Hide()
oReport:Section(8):Cell("VLMERC"):Hide()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[2,22],aTrbDados[2,14],2))
oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / aTrbDados[2,1],2),Round(aTrbDados[2,14] / aTrbDados[2,1],2),2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[2,22] / (aTrbDados[2,2] / 1000),2),Round(aTrbDados[2,14] / (aTrbDados[2,2] / 1000),2),2))
oReport:Section(8):Cell("PESMEDDOC"):Hide()
oReport:Section(8):Cell("VLMERKG"):Hide()
oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[2,22] * 100) / aTrbDados[2,6]),2),Round(((aTrbDados[2,14] * 100) / aTrbDados[2,6]),2),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
oReport:Section(8):Cell("VOLUME"):Show()
oReport:Section(8):Cell("VLMERC"):Show()
oReport:Section(8):Cell("PESMEDDOC"):Show()
oReport:Section(8):Cell("VLMERKG"):Show()

oReport:SkipLine(1)

oReport:Section(8):Cell("TEXTO"):SetValue(STR0077) //"Tab.Cliente"
oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,14])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,14] / aTrbDados[3,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0078) //"Tab.Simulado"
oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
oReport:Section(8):Cell("VOLUME"):SetValue(aTrbDados[3,5])
oReport:Section(8):Cell("VLMERC"):SetValue(aTrbDados[3,6])
oReport:Section(8):Cell("VLRFRETE"):SetValue(aTrbDados[3,22])
oReport:Section(8):Cell("FRMEDDOC"):SetValue(Round(aTrbDados[3,22] / aTrbDados[3,1],2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2))
oReport:Section(8):Cell("PESMEDDOC"):SetValue(Round(aTrbDados[3,2] / aTrbDados[3,1],2))
oReport:Section(8):Cell("VLMERKG"):SetValue(Round(aTrbDados[3,6] / aTrbDados[3,2],2))
oReport:Section(8):Cell("INCIDENCIA"):SetValue(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2))			
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("TEXTO"):SetValue(STR0079) //"Variacao"
oReport:Section(8):Cell("CIFFOB"):SetValue("TOT")
oReport:Section(8):Cell("VOLUME"):Hide()
oReport:Section(8):Cell("VLMERC"):Hide()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("@E 9,999.99%")
oReport:Section(8):Cell("VLRFRETE"):SetValue(TMSR510Var(aTrbDados[3,22],aTrbDados[3,14],2))
oReport:Section(8):Cell("FRMEDDOC"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / aTrbDados[3,1],2),Round(aTrbDados[3,14] / aTrbDados[3,1],2),2))
oReport:Section(8):Cell("FRMEDTON"):SetValue(TMSR510Var(Round(aTrbDados[3,22] / (aTrbDados[3,2] / 1000),2),Round(aTrbDados[3,14] / (aTrbDados[3,2] / 1000),2),2))
oReport:Section(8):Cell("PESMEDDOC"):Hide()
oReport:Section(8):Cell("VLMERKG"):Hide()
oReport:Section(8):Cell("INCIDENCIA"):SetValue(TMSR510Var(Round(((aTrbDados[3,22] * 100) / aTrbDados[3,6]),2),Round(((aTrbDados[3,14] * 100) / aTrbDados[3,6]),2),2))
oReport:Section(8):PrintLine()
oReport:Section(8):Cell("VLRFRETE"):SetPicture("")
oReport:Section(8):Cell("FRMEDDOC"):SetPicture("")
oReport:Section(8):Cell("FRMEDTON"):SetPicture("")
oReport:Section(8):Cell("VOLUME"):Show()
oReport:Section(8):Cell("VLMERC"):Show()
oReport:Section(8):Cell("PESMEDDOC"):Show()
oReport:Section(8):Cell("VLMERKG"):Show()

oReport:Section(8):Finish()

//--Precisa zerar estes totalizadores apos a impressao
oReport:Section(5):GetFunction("CIF_GER_QTD_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_PESO_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_PESOM3_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_PESOCOB_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT1_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT2_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT3_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT4_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT5_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALANT6_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALOUTROS_ANT"):ResetReport()
oReport:Section(5):GetFunction("CIF_GER_VALTOTAL_ANT"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALOUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VAROUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VALTOTAL_ATU"):ResetReport()
oReport:Section(6):GetFunction("CIF_GER_VARTOTAL_ATU"):ResetReport()				
oReport:Section(5):GetFunction("FOB_GER_QTD_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_PESO_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_PESOM3_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_PESOCOB_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT1_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT2_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT3_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT4_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT5_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALANT6_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALOUTROS_ANT"):ResetReport()
oReport:Section(5):GetFunction("FOB_GER_VALTOTAL_ANT"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALOUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VAROUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VALTOTAL_ATU"):ResetReport()
oReport:Section(6):GetFunction("FOB_GER_VARTOTAL_ATU"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_QTD_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_PESO_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_PESOM3_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_PESOCOB_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT1_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT2_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT3_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT4_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT5_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALANT6_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALOUTROS_ANT"):ResetReport()
oReport:Section(5):GetFunction("TOT_GER_VALTOTAL_ANT"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT1_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT2_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT3_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT4_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT5_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARANT6_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALOUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VAROUTROS_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VALTOTAL_ATU"):ResetReport()
oReport:Section(6):GetFunction("TOT_GER_VARTOTAL_ATU"):ResetReport()
	
oReport:SetMeter((cAliasTRB)->(LastRec()))

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ TMSR513R3≥ Autor ≥Valdemar Roberto       ≥ Data ≥07.09.2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Emissao Simulado Filial Negociacao e UF Calculo            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSR513R3                                                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Gestao de Transporte                                       ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSR513R3(aReturn,Wnrel,nOpcRel1,nOpcRel2,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)

Local Titulo   := STR0001 //"Emissao Simulado Filial Negociacao/UF Calculo"
Local cString  := "DT6"
Local cDesc1   := STR0002 //"Este programa ira imprimir o simulado por filial"
Local cDesc2   := STR0003 //"negociacao e UF de calculo."
Local cDesc3   := ""
Local Tamanho  := "G"

Private nLastKey  := 0     
Private cNomeProg := "TMSR513"
Private Li        := 80
Private m_pag     := 1
Private lEnd      := .F.
Private cPerg     := "TMR513"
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
PutHelp("PTMSR51301",{"Esta funcao n„o pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta funciÛn no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTrb)
	Help("",1,"TMSR51301") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If nOpcRel1 == 1 //-- Analitico
	Titulo += " - " + STR0029
ElseIf nOpcRel1 == 2 //-- Sintetico
	Titulo += " - " + STR0030
EndIf

If nOpcRel2 == 1 //-- Cidade Calculo
	Titulo += " - " + STR0031
ElseIf nOpcRel2 == 2 //-- UF Calculo
	Titulo += " - " + STR0032
ElseIf nOpcRel2 == 3 //-- Cliente
	Titulo += " - " + STR0033
ElseIf nOpcRel2 == 4 //-- Filial Negociacao
	Titulo += " - " + STR0034
ElseIf nOpcRel2 == 5 //-- Geral Empresa
	Titulo += " - " + STR0035
EndIf

Titulo += STR0036 + Dtoc(dDatIni) + STR0037 + Dtoc(dDatFim)
Titulo += STR0038 + cTabela
Titulo += STR0039 + cTipo
Titulo += STR0040 + cCodPro
Titulo += STR0041 + cServic

RptStatus({|lEnd| TMSR513Imp(@lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1,nOpcRel2)},Titulo)

Return NIL

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥TMSR513Imp≥ Autor ≥Valdemar Roberto       ≥ Data ≥07.09.2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Processa o Relatorio                                       ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSR513Imp                                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSR513                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSR513Imp(lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1,nOpcRel2,lPrint)

Local cAliasQry := ""
Local cQuery    := ""
Local cCodCli   := ""
Local cLojCli   := ""
Local cFilNeg   := ""
Local cCodEst   := ""
Local cCodCid   := ""
Local cCodCmp   := ""
Local cNomCmp   := ""
Local cGrpCmp   := ""
Local cSubCab   := ""
Local aAreaSM0  := SM0->(GetArea())
Local nValWrk   := 0
Local nPosCmp   := 0
Local nCont1    := 0
Local nCont2    := 0
Local nFreAnt   := 0
Local nFreAtu   := 0
Local lRet      := .T.
Local aTotCid   := {}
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

cQuery    += " ORDER BY FILNEG,CLIENTE,LOJA,DUY_EST,DUY_DESCRI,FILDOC,DOC,SERIE"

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

// Simulado por Filial de Negociacao e UF de Calculo
//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//          C ----------Peso------------                                                                                                                                                                        -Incidencia--
//Documento F --Real-- -Cubado- Cobrado-     ----Frete Peso----- ----Frete Valor---- -------Taxas------- --------TGR-------- ------Pedagio------ ------Suframa------ ------Outros------- --------Total--------- Anter- Atual-
//---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//        Filial Negociacao : 99 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA AA
//           Cliente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
//              UF Calculo : AA
//                 Cidade Calculo : AAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
//AA 999999 A 99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//AA 999999 A 99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//AA 999999 A 99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//AA 999999 A 99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//
//           Total da Cidade de Calculo
//CIF 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//FOB 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//TOT 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//
//           Total da UF de Calculo
//CIF 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//FOB 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//TOT 999999  99999,99 99999,99 99999,99 Ant 9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9.999.999,99        9999.999.999,99        9999,9 9999,9
//                                       Atu 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9.999.999,99 9999.9 9999.999.999,99 9999.9
//--[ MEDIAS DA UF  ]------------------------------------------------------------------------------------------------------------------------
//                  -Volumes-  -Vlr Mercadoria-  ---Vlr Frete---  Fr Medio/Docto  Fr Medio/Ton  Peso Medio/Docto   -Vlr Merc/Kg--  Incidencia
//-------------------------------------------------------------------------------------------------------------------------------------------
//Tab.Cliente   CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      CIF                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      FOB                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      TOT                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//           Total do Cliente
//CIF 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOT 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//--[ MEDIAS DO CLIENTE  ]-------------------------------------------------------------------------------------------------------------------
//                  -Volumes-  -Vlr Mercadoria-  ---Vlr Frete---  Fr Medio/Docto  Fr Medio/Ton  Peso Medio/Docto   -Vlr Merc/Kg--  Incidencia
//-------------------------------------------------------------------------------------------------------------------------------------------
//Tab.Cliente   CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      CIF                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      FOB                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      TOT                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//           Total da Filial de Negociacao
//CIF 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOT 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//--[ MEDIAS DA FILIAL  ]--------------------------------------------------------------------------------------------------------------------
//                  -Volumes-  -Vlr Mercadoria-  ---Vlr Frete---  Fr Medio/Docto  Fr Medio/Ton  Peso Medio/Docto   -Vlr Merc/Kg--  Incidencia
//-------------------------------------------------------------------------------------------------------------------------------------------
//Tab.Cliente   CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      CIF                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      FOB                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      TOT                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//           Total Geral Empresa
//CIF 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//FOB 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//TOT 999999  9999.999 9999.999 9999.999 Ant 9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999        9999.999.999,99        9999,9 9999,9
//                                       Atu 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999 9999.9 9999.999.999,99 9999.9
//--[ MEDIAS GERAIS  ]-----------------------------------------------------------------------------------------------------------------------
//                  -Volumes-  -Vlr Mercadoria-  ---Vlr Frete---  Fr Medio/Docto  Fr Medio/Ton  Peso Medio/Docto   -Vlr Merc/Kg--  Incidencia
//-------------------------------------------------------------------------------------------------------------------------------------------
//Tab.Cliente   CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  CIF 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      CIF                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  FOB 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      FOB                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%
//
//Tab.Cliente   TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Tab.Simulado  TOT 9.999.999  9.999.999.999,99  999.999.999,99      999.999,99    999.999,99        999.999,99    99.999.999,99    9.999,99%
//Variacao      TOT                                    9.999,99%       9.999,99%     9.999,99%         9.999,99%        9.999,99%   9.999,99%

//-- Inicializa totalizadores
aTotGer := Array(3,23)
aEval(aTotGer, {|x| aFill(x,0) })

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
Cabec2 := STR0008+cNomCmp+STR0009

//-- Relatorio		
While ((cAliasQry)->(!Eof()) .And. !lEnd) //-- Fim de Arquivo
	aTotFil := Array(3,23)
	aEval(aTotFil,{|x| aFill(x,0)}) 
	cFilNeg := (cAliasQry)->FILNEG
	If nOpcRel2 <= 4  //-- Se tipo de impressao for Filial Negociacao
		If Li > 66
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		SM0->(DbSetOrder(1))
		SM0->(MsSeek(cEmpAnt + cFilNeg))
		@ Li,008 PSAY STR0025 //-- Filial Negociacao
		@ Li,026 PSAY ":"
		@ Li,028 PSAY SM0->M0_CODFIL
		@ Li,031 PSAY SM0->M0_CIDENT
		@ Li,062 PSAY SM0->M0_ESTENT
		Li ++
	EndIf
	While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->FILNEG == cFilNeg //-- Quebra de Filial de Negociacao
		aTotCli := Array(3,23)
		aEval(aTotCli, {|x| aFill(x,0) })
		
		cCodCli := (cAliasQry)->CLIENTE
		cLojCli := (cAliasQry)->LOJA
		If nOpcRel2 <= 3 //-- Se tipo de impressao for Cliente
			If Li > 66
				Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			@ Li,014 PSAY STR0026 //-- Cliente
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
			aTotEst := Array(3,23)
			aEval(aTotEst, {|x| aFill(x,0) })

			cCodEst := (cAliasQry)->DUY_EST
			If nOpcRel2 <= 2 //-- Se tipo de impressao for UF de Calculo
				If Li > 66
					Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				EndIf
				@ Li,014 PSAY STR0027 //-- UF de Calculo
				@ Li,025 PSAY ":"
				@ Li,027 PSAY (cAliasQry)->DUY_EST
				Li ++
	   	EndIf
			While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->(FILNEG + CLIENTE + LOJA + DUY_EST) == cFilNeg + cCodCli + cLojCli + cCodEst //-- Quebra de Estado
				aTotCid := Array(3,23)
				aEval(aTotCid, {|x| aFill(x,0) })
	
				cCodCid := (cAliasQry)->DUY_DESCRI
				If nOpcRel2 == 1 //-- Se tipo de impressao for Cidade de Calculo
					If Li > 66
						Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
					EndIf
					@ Li,017 PSAY STR0028 //-- Cidade de Calculo
					@ Li,032 PSAY ":"
					@ Li,034 PSAY (cAliasQry)->DUY_DESCRI
					Li ++
	   		EndIf
				While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->(FILNEG + CLIENTE + LOJA + DUY_EST + DUY_DESCRI) == cFilNeg + cCodCli + cLojCli + cCodEst + cCodCid //-- Quebra de Cidade
					nFreAnt := ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + (cAliasQry)->VALANT4 + ;
									(cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + (cAliasQry)->VALANT7)
					nFreAtu := ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + (cAliasQry)->VALATU4 + ;
										(cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + (cAliasQry)->VALATU7)
					If nOpcRel1 == 1 .And. nOpcRel2 == 1 //-- Se tipo de impressao for analitico e por cidade de calculo
						If Li > 66
							Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
						EndIf
						//-- Linha Anterior
						@ Li,000 PSAY (cAliasQry)->FILDOC
						@ Li,003 PSAY (cAliasQry)->DOC
						@ Li,010 PSAY Iif((cAliasQry)->TIPFRE == '1','C','F')
						@ Li,012 PSAY (cAliasQry)->PESO Picture "@E 99999.99"
						@ Li,021 PSAY (cAliasQry)->PESOM3 Picture "@E 99999.99"
						@ Li,030 PSAY (cAliasQry)->PESCOB Picture "@E 99999.99"
						@ Li,039 PSAY STR0010 //-- Ant
						@ Li,043 PSAY (cAliasQry)->VALANT1 Picture "@E 9,999,999.99"
						@ Li,063 PSAY (cAliasQry)->VALANT2 Picture "@E 9,999,999.99"
 						@ Li,083 PSAY (cAliasQry)->VALANT3 Picture "@E 9,999,999.99"
						@ Li,103 PSAY (cAliasQry)->VALANT4 Picture "@E 9,999,999.99"
						@ Li,123 PSAY (cAliasQry)->VALANT5 Picture "@E 9,999,999.99"
						@ Li,143 PSAY (cAliasQry)->VALANT6 Picture "@E 9,999,999.99"
						@ Li,163 PSAY (cAliasQry)->VALANT7 Picture "@E 9,999,999.99"
						@ Li,183 PSAY nFreAnt Picture "@E 9999,999,999.99"
						nValWrk := Round(((nFreAnt * 100) / (cAliasQry)->VALMER),1)
						@ Li,206 PSAY nValWrk Picture "@E 9999.9"
						nValWrk := Round(((nFreAtu * 100) / (cAliasQry)->VALMER),1)
						@ Li,213 PSAY nValWrk Picture "@E 9999.9"
						Li ++
						//-- Linha Atual
						@ Li,021 PSAY (cAliasQry)->PESOM3ATU Picture "@E 99999.99"
						@ Li,039 PSAY STR0011 //-- Atu
						@ Li,043 PSAY (cAliasQry)->VALATU1 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU1,(cAliasQry)->VALANT1,1)
						@ Li,056 PSAY nValWrk Picture "@E 9999.9"
						@ Li,063 PSAY (cAliasQry)->VALATU2 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU2,(cAliasQry)->VALANT2,1)
						@ Li,076 PSAY nValWrk Picture "@E 9999.9"
						@ Li,083 PSAY (cAliasQry)->VALATU3 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU3,(cAliasQry)->VALANT3,1)
						@ Li,096 PSAY nValWrk Picture "@E 9999.9"
						@ Li,103 PSAY (cAliasQry)->VALATU4 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU4,(cAliasQry)->VALANT4,1)
						@ Li,116 PSAY nValWrk Picture "@E 9999.9"
						@ Li,123 PSAY (cAliasQry)->VALATU5 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU5,(cAliasQry)->VALANT5,1)
						@ Li,136 PSAY nValWrk Picture "@E 9999.9"
						@ Li,143 PSAY (cAliasQry)->VALATU6 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU6,(cAliasQry)->VALANT6,1)
						@ Li,156 PSAY nValWrk Picture "@E 9999.9"
						@ Li,163 PSAY (cAliasQry)->VALATU7 Picture "@E 9,999,999.99"
						nValWrk := TMSR510Var((cAliasQry)->VALATU7,(cAliasQry)->VALANT7,1)
						@ Li,176 PSAY nValWrk Picture "@E 9999.9"
						@ Li,183 PSAY nFreAtu Picture "@E 9999,999,999.99"
						nValWrk := TMSR510Var(nFreAtu,nFreAnt,1)
						@ Li,199 PSAY nValWrk Picture "@E 9999.9"
						Li ++
					EndIf
					//-- Acumula para o total da cidade de calculo
					If (cAliasQry)->TIPFRE == "1" //-- CIF
						aTotCid[1,1]  += 1
						aTotCid[1,2]  += (cAliasQry)->PESO
						aTotCid[1,3]  += (cAliasQry)->PESOM3
						aTotCid[1,4]  += (cAliasQry)->PESCOB
						aTotCid[1,5]  += (cAliasQry)->QTDVOL
						aTotCid[1,6]  += (cAliasQry)->VALMER
						aTotCid[1,7]  += (cAliasQry)->VALANT1
						aTotCid[1,8]  += (cAliasQry)->VALANT2
						aTotCid[1,9]  += (cAliasQry)->VALANT3
						aTotCid[1,10] += (cAliasQry)->VALANT4
						aTotCid[1,11] += (cAliasQry)->VALANT5
						aTotCid[1,12] += (cAliasQry)->VALANT6
						aTotCid[1,13] += (cAliasQry)->VALANT7
						aTotCid[1,14] += nFreAnt
						aTotCid[1,15] += (cAliasQry)->VALATU1
						aTotCid[1,16] += (cAliasQry)->VALATU2
						aTotCid[1,17] += (cAliasQry)->VALATU3
						aTotCid[1,18] += (cAliasQry)->VALATU4
						aTotCid[1,19] += (cAliasQry)->VALATU5
						aTotCid[1,20] += (cAliasQry)->VALATU6
						aTotCid[1,21] += (cAliasQry)->VALATU7
						aTotCid[1,22] += nFreAtu
						aTotCid[1,23] += (cAliasQry)->PESOM3ATU
					Else //-- FOB
						aTotCid[2,1]  += 1
						aTotCid[2,2]  += (cAliasQry)->PESO
						aTotCid[2,3]  += (cAliasQry)->PESOM3
						aTotCid[2,4]  += (cAliasQry)->PESCOB
						aTotCid[2,5]  += (cAliasQry)->QTDVOL
						aTotCid[2,6]  += (cAliasQry)->VALMER
						aTotCid[2,7]  += (cAliasQry)->VALANT1
						aTotCid[2,8]  += (cAliasQry)->VALANT2
						aTotCid[2,9]  += (cAliasQry)->VALANT3
						aTotCid[2,10] += (cAliasQry)->VALANT4
						aTotCid[2,11] += (cAliasQry)->VALANT5
						aTotCid[2,12] += (cAliasQry)->VALANT6
						aTotCid[2,13] += (cAliasQry)->VALANT7
						aTotCid[2,14] += nFreAnt
						aTotCid[2,15] += (cAliasQry)->VALATU1
						aTotCid[2,16] += (cAliasQry)->VALATU2
						aTotCid[2,17] += (cAliasQry)->VALATU3
						aTotCid[2,18] += (cAliasQry)->VALATU4
						aTotCid[2,19] += (cAliasQry)->VALATU5
						aTotCid[2,20] += (cAliasQry)->VALATU6
						aTotCid[2,21] += (cAliasQry)->VALATU7
						aTotCid[2,22] += nFreAtu
						aTotCid[2,23] += (cAliasQry)->PESOM3ATU						
					EndIF
					aTotCid[3,1]  += 1
					aTotCid[3,2]  += (cAliasQry)->PESO
					aTotCid[3,3]  += (cAliasQry)->PESOM3
					aTotCid[3,4]  += (cAliasQry)->PESCOB
					aTotCid[3,5]  += (cAliasQry)->QTDVOL
					aTotCid[3,6]  += (cAliasQry)->VALMER
					aTotCid[3,7]  += (cAliasQry)->VALANT1
					aTotCid[3,8]  += (cAliasQry)->VALANT2
					aTotCid[3,9]  += (cAliasQry)->VALANT3
					aTotCid[3,10] += (cAliasQry)->VALANT4
					aTotCid[3,11] += (cAliasQry)->VALANT5
					aTotCid[3,12] += (cAliasQry)->VALANT6
					aTotCid[3,13] += (cAliasQry)->VALANT7
					aTotCid[3,14] += nFreAnt
					aTotCid[3,15] += (cAliasQry)->VALATU1
					aTotCid[3,16] += (cAliasQry)->VALATU2
					aTotCid[3,17] += (cAliasQry)->VALATU3
					aTotCid[3,18] += (cAliasQry)->VALATU4
					aTotCid[3,19] += (cAliasQry)->VALATU5
					aTotCid[3,20] += (cAliasQry)->VALATU6
					aTotCid[3,21] += (cAliasQry)->VALATU7
					aTotCid[3,22] += nFreAtu
					aTotCid[3,23] += (cAliasQry)->PESOM3ATU					
					(cAliasQry)->(DbSkip())
				EndDo
				If nOpcRel2 == 1 //-- Se tipo de impressao for cidade
					If Li > 66
						Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
					EndIf
					@ Li,014 PSAY STR0012 //-- Total da Cidade
					Li ++
					aTotWrk := aClone(aTotCid)
					TMSR513Sub(aTotWrk,.T.)
				EndIf
				For nCont1 := 1 To Len(aTotEst)
					For nCont2 := 1 To Len(aTotEst[nCont1])
						aTotEst[nCont1,nCont2] += aTotCid[nCont1,nCont2]
					Next nCont2
				Next nCont1
			EndDo
			If nOpcRel2 <= 2 //-- Se tipo de impressao for UF
				If Li > 66
					Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				EndIf
				@ Li,014 PSAY STR0013 //-- Total da UF
				Li ++
				aTotWrk := aClone(aTotEst)
				TMSR513Sub(aTotWrk,.T.)
				If Li > 66
					Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
				EndIf
				cSubCab := STR0017 //-- MEDIAS DA UF
				@ Li,000 PSAY STR0017
				Li ++
				@ Li,000 PSAY STR0021
				Li ++
				@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
				Li ++
				TMSR513Med(aTotWrk,Titulo,Tamanho,cSubCab)
			EndIf
			For nCont1 := 1 To Len(aTotCli)
				For nCont2 := 1 To Len(aTotCli[nCont1])
					aTotCli[nCont1,nCont2] += aTotEst[nCont1,nCont2]
				Next nCont2
			Next nCont1
		EndDo
		If nOpcRel2 <= 3 //-- Se tipo de impressao for Cliente
			If Li > 66
				Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			@ Li,014 PSAY STR0014 //-- Total do Cliente
			Li ++
			aTotWrk := aClone(aTotCli)
			TMSR513Sub(aTotWrk,.F.)
			If Li > 66
				Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
			EndIf
			cSubCab := STR0018 //-- MEDIAS DO CLIENTE
			@ Li,000 PSAY STR0018
			Li ++
			@ Li,000 PSAY STR0021
			Li ++
			@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
			Li ++
			TMSR513Med(aTotWrk,Titulo,Tamanho,cSubCab)
		EndIf
		For nCont1 := 1 To Len(aTotFil)
			For nCont2 := 1 To Len(aTotFil[nCont1])
				aTotFil[nCont1,nCont2] += aTotCli[nCont1,nCont2]
			Next nCont2
		Next nCont1
	EndDo
	If nOpcRel2 <= 4  //-- Se tipo de impressao for Filial Negociacao
		If Li > 66
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		@ Li,014 PSAY STR0015 //-- Total da Filial Negociacao
		Li ++
		aTotWrk := aClone(aTotFil)
		TMSR513Sub(aTotWrk,.F.)
		If Li > 66
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		cSubCab := STR0019 //-- MEDIAS DA FILIAL
		@ Li,000 PSAY STR0019
		Li ++
		@ Li,000 PSAY STR0021
		Li ++
		@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
		Li ++
		TMSR513Med(aTotWrk,Titulo,Tamanho,cSubCab)
	EndIf
	For nCont1 := 1 To Len(aTotGer)
		For nCont2 := 1 To Len(aTotGer[nCont1])
			aTotGer[nCont1,nCont2] += aTotFil[nCont1,nCont2]
		Next nCont2
	Next nCont1
EndDo

If Li > 66
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
@ Li,014 PSAY STR0016 //-- Total Geral Empresa
Li ++
aTotWrk := aClone(aTotGer)
TMSR513Sub(aTotWrk,.F.)
If Li > 66
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
cSubCab := STR0020 //-- MEDIAS GERAIS
@ Li,000 PSAY STR0020
Li ++
@ Li,000 PSAY STR0021
Li ++
@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
TMSR513Med(aTotWrk,Titulo,Tamanho,cSubCab)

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
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥TMSR513Sub≥ Autor ≥Valdemar Roberto       ≥ Data ≥07.09.2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime os Sub-Totais                                      ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSR513Sub                                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSR513                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSR513Sub(aTotWrk,lCasDec)
Local nVlrWrk := 0
Local cPict1  := ""
Local cPict2  := ""

Default aTotWrk := {}
Default lCasDec := .F.

If lCasDec
	cPict1 := "@E 99999.99"
	cPict2 := "@E 9,999,999.99"
Else
	cPict1 := "@E 9999,999"
	cPict2 := "@E 9999,999,999"
EndIf

//-- CIF
//-- Linha Anterior
@ Li,000 PSAY "CIF"
@ Li,004 PSAY aTotWrk[1,1] Picture "@E 999999"
@ Li,012 PSAY Iif(lCasDec,aTotWrk[1,2],Int(aTotWrk[1,2])) Picture cPict1
@ Li,021 PSAY Iif(lCasDec,aTotWrk[1,3],Int(aTotWrk[1,3])) Picture cPict1
@ Li,030 PSAY Iif(lCasDec,aTotWrk[1,4],Int(aTotWrk[1,4])) Picture cPict1
@ Li,039 PSAY STR0010 //-- Ant
@ Li,043 PSAY Iif(lCasDec,aTotWrk[1,7],Int(aTotWrk[1,7])) Picture cPict2
@ Li,063 PSAY Iif(lCasDec,aTotWrk[1,8],Int(aTotWrk[1,8])) Picture cPict2
@ Li,083 PSAY Iif(lCasDec,aTotWrk[1,9],Int(aTotWrk[1,9])) Picture cPict2
@ Li,103 PSAY Iif(lCasDec,aTotWrk[1,10],Int(aTotWrk[1,10])) Picture cPict2
@ Li,123 PSAY Iif(lCasDec,aTotWrk[1,11],Int(aTotWrk[1,11])) Picture cPict2
@ Li,143 PSAY Iif(lCasDec,aTotWrk[1,12],Int(aTotWrk[1,12])) Picture cPict2
@ Li,163 PSAY Iif(lCasDec,aTotWrk[1,13],Int(aTotWrk[1,13])) Picture cPict2
@ Li,183 PSAY aTotWrk[1,14] Picture "@E 9999,999,999.99"
nVlrWrk := Round(((aTotWrk[1,14] * 100) / aTotWrk[1,6]),2)
@ Li,206 PSAY nVlrWrk Picture "@E 9999.9"
nVlrWrk := Round(((aTotWrk[1,22] * 100) / aTotWrk[1,6]),2)
@ Li,213 PSAY nVlrWrk Picture "@E 9999.9"
Li ++
//-- Linha Atual
@ Li,030 PSAY Iif(lCasDec,aTotWrk[1,23],Int(aTotWrk[1,23])) Picture cPict1
@ Li,039 PSAY STR0011 //-- Atu
@ Li,043 PSAY Iif(lCasDec,aTotWrk[1,15],Int(aTotWrk[1,15])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,15],aTotWrk[1,7],1)
@ Li,056 PSAY nValWrk Picture "@E 9999.9"
@ Li,063 PSAY Iif(lCasDec,aTotWrk[1,16],Int(aTotWrk[1,16])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,16],aTotWrk[1,8],1)
@ Li,076 PSAY nValWrk Picture "@E 9999.9"
@ Li,083 PSAY Iif(lCasDec,aTotWrk[1,17],Int(aTotWrk[1,17])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,17],aTotWrk[1,9],1)
@ Li,096 PSAY nValWrk Picture "@E 9999.9"
@ Li,103 PSAY Iif(lCasDec,aTotWrk[1,18],Int(aTotWrk[1,18])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,18],aTotWrk[1,10],1)
@ Li,116 PSAY nValWrk Picture "@E 9999.9"
@ Li,123 PSAY Iif(lCasDec,aTotWrk[1,19],Int(aTotWrk[1,19])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,19],aTotWrk[1,11],1)
@ Li,136 PSAY nValWrk Picture "@E 9999.9"
@ Li,143 PSAY Iif(lCasDec,aTotWrk[1,20],Int(aTotWrk[1,20])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,20],aTotWrk[1,12],1)
@ Li,156 PSAY nValWrk Picture "@E 9999.9"
@ Li,163 PSAY Iif(lCasDec,aTotWrk[1,21],Int(aTotWrk[1,21])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[1,21],aTotWrk[1,13],1)
@ Li,176 PSAY nValWrk Picture "@E 9999.9"
@ Li,183 PSAY aTotWrk[1,22] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[1,22],aTotWrk[1,14],1)
@ Li,199 PSAY nValWrk Picture "@E 9999.9"
Li ++

//-- FOB
//-- Linha Anterior
@ Li,000 PSAY "FOB"
@ Li,004 PSAY aTotWrk[2,1] Picture "@E 999999"
@ Li,012 PSAY Iif(lCasDec,aTotWrk[2,2],Int(aTotWrk[2,2])) Picture cPict1
@ Li,021 PSAY Iif(lCasDec,aTotWrk[2,3],Int(aTotWrk[2,3])) Picture cPict1
@ Li,030 PSAY Iif(lCasDec,aTotWrk[2,4],Int(aTotWrk[2,4])) Picture cPict1
@ Li,039 PSAY STR0010 //-- Ant
@ Li,043 PSAY Iif(lCasDec,aTotWrk[2,7],Int(aTotWrk[2,7])) Picture cPict2
@ Li,063 PSAY Iif(lCasDec,aTotWrk[2,8],Int(aTotWrk[2,8])) Picture cPict2
@ Li,083 PSAY Iif(lCasDec,aTotWrk[2,9],Int(aTotWrk[2,9])) Picture cPict2
@ Li,103 PSAY Iif(lCasDec,aTotWrk[2,10],Int(aTotWrk[2,10])) Picture cPict2
@ Li,123 PSAY Iif(lCasDec,aTotWrk[2,11],Int(aTotWrk[2,11])) Picture cPict2
@ Li,143 PSAY Iif(lCasDec,aTotWrk[2,12],Int(aTotWrk[2,12])) Picture cPict2
@ Li,163 PSAY Iif(lCasDec,aTotWrk[2,13],Int(aTotWrk[2,13])) Picture cPict2
@ Li,183 PSAY aTotWrk[2,14] Picture "@E 9999,999,999.99"
nVlrWrk := Round(((aTotWrk[2,14] * 100) / aTotWrk[2,6]),2)
@ Li,206 PSAY nVlrWrk Picture "@E 9999.9"
nVlrWrk := Round(((aTotWrk[2,22] * 100) / aTotWrk[2,6]),2)
@ Li,213 PSAY nVlrWrk Picture "@E 9999.9"
Li ++
//-- Linha Atual
@ Li,030 PSAY Iif(lCasDec,aTotWrk[2,23],Int(aTotWrk[2,23])) Picture cPict1
@ Li,039 PSAY STR0011 //-- Atu
@ Li,043 PSAY Iif(lCasDec,aTotWrk[2,15],Int(aTotWrk[2,15])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,15],aTotWrk[2,7],1)
@ Li,056 PSAY nValWrk Picture "@E 9999.9"
@ Li,063 PSAY Iif(lCasDec,aTotWrk[2,16],Int(aTotWrk[2,16])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,16],aTotWrk[2,8],1)
@ Li,076 PSAY nValWrk Picture "@E 9999.9"
@ Li,083 PSAY Iif(lCasDec,aTotWrk[2,17],Int(aTotWrk[2,17])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,17],aTotWrk[2,9],1)
@ Li,096 PSAY nValWrk Picture "@E 9999.9"
@ Li,103 PSAY Iif(lCasDec,aTotWrk[2,18],Int(aTotWrk[2,18])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,18],aTotWrk[2,10],1)
@ Li,116 PSAY nValWrk Picture "@E 9999.9"
@ Li,123 PSAY Iif(lCasDec,aTotWrk[2,19],Int(aTotWrk[2,19])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,19],aTotWrk[2,11],1)
@ Li,136 PSAY nValWrk Picture "@E 9999.9"
@ Li,143 PSAY Iif(lCasDec,aTotWrk[2,20],Int(aTotWrk[2,20])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,20],aTotWrk[2,12],1)
@ Li,156 PSAY nValWrk Picture "@E 9999.9"
@ Li,163 PSAY Iif(lCasDec,aTotWrk[2,21],Int(aTotWrk[2,21])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[2,21],aTotWrk[2,13],1)
@ Li,176 PSAY nValWrk Picture "@E 9999.9"
@ Li,183 PSAY aTotWrk[2,22] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[2,22],aTotWrk[2,14],1)
@ Li,199 PSAY nValWrk Picture "@E 9999.9"
Li ++

//-- TOTAL
//-- Linha Anterior
@ Li,000 PSAY "TOT"
@ Li,004 PSAY aTotWrk[3,1] Picture "@E 999999"
@ Li,012 PSAY Iif(lCasDec,aTotWrk[3,2],Int(aTotWrk[3,2])) Picture cPict1
@ Li,021 PSAY Iif(lCasDec,aTotWrk[3,3],Int(aTotWrk[3,3])) Picture cPict1
@ Li,030 PSAY Iif(lCasDec,aTotWrk[3,4],Int(aTotWrk[3,4])) Picture cPict1
@ Li,039 PSAY STR0010 //-- Ant
@ Li,043 PSAY Iif(lCasDec,aTotWrk[3,7],Int(aTotWrk[3,7])) Picture cPict2
@ Li,063 PSAY Iif(lCasDec,aTotWrk[3,8],Int(aTotWrk[3,8])) Picture cPict2
@ Li,083 PSAY Iif(lCasDec,aTotWrk[3,9],Int(aTotWrk[3,9])) Picture cPict2
@ Li,103 PSAY Iif(lCasDec,aTotWrk[3,10],Int(aTotWrk[3,10])) Picture cPict2
@ Li,123 PSAY Iif(lCasDec,aTotWrk[3,11],Int(aTotWrk[3,11])) Picture cPict2
@ Li,143 PSAY Iif(lCasDec,aTotWrk[3,12],Int(aTotWrk[3,12])) Picture cPict2
@ Li,163 PSAY Iif(lCasDec,aTotWrk[3,13],Int(aTotWrk[3,13])) Picture cPict2
@ Li,183 PSAY aTotWrk[3,14] Picture "@E 9999,999,999.99"
nVlrWrk := Round(((aTotWrk[3,14] * 100) / aTotWrk[3,6]),2)
@ Li,206 PSAY nVlrWrk Picture "@E 9999.9"
nVlrWrk := Round(((aTotWrk[3,22] * 100) / aTotWrk[3,6]),2)
@ Li,213 PSAY nVlrWrk Picture "@E 9999.9"
Li ++
//-- Linha Atual
@ Li,030 PSAY Iif(lCasDec,aTotWrk[3,23],Int(aTotWrk[3,23])) Picture cPict1
@ Li,039 PSAY STR0011 //-- Atu
@ Li,043 PSAY Iif(lCasDec,aTotWrk[3,15],Int(aTotWrk[3,15])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,15],aTotWrk[3,7],1)
@ Li,056 PSAY nValWrk Picture "@E 9999.9"
@ Li,063 PSAY Iif(lCasDec,aTotWrk[3,16],Int(aTotWrk[3,16])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,16],aTotWrk[3,8],1)
@ Li,076 PSAY nValWrk Picture "@E 9999.9"
@ Li,083 PSAY Iif(lCasDec,aTotWrk[3,17],Int(aTotWrk[3,17])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,17],aTotWrk[3,9],1)
@ Li,096 PSAY nValWrk Picture "@E 9999.9"
@ Li,103 PSAY Iif(lCasDec,aTotWrk[3,18],Int(aTotWrk[3,18])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,18],aTotWrk[3,10],1)
@ Li,116 PSAY nValWrk Picture "@E 9999.9"
@ Li,123 PSAY Iif(lCasDec,aTotWrk[3,19],Int(aTotWrk[3,19])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,19],aTotWrk[3,11],1)
@ Li,136 PSAY nValWrk Picture "@E 9999.9"
@ Li,143 PSAY Iif(lCasDec,aTotWrk[3,20],Int(aTotWrk[3,20])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,20],aTotWrk[3,12],1)
@ Li,156 PSAY nValWrk Picture "@E 9999.9"
@ Li,163 PSAY Iif(lCasDec,aTotWrk[3,21],Int(aTotWrk[3,21])) Picture cPict2
nValWrk := TMSR510Var(aTotWrk[3,21],aTotWrk[3,13],1)
@ Li,176 PSAY nValWrk Picture "@E 9999.9"
@ Li,183 PSAY aTotWrk[3,22] Picture "@E 9999,999,999.99"
nValWrk := TMSR510Var(aTotWrk[3,22],aTotWrk[3,14],1)
@ Li,199 PSAY nValWrk Picture "@E 9999.9"
Li ++

Li ++

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥TMSR513Med≥ Autor ≥Valdemar Roberto       ≥ Data ≥07.09.2005≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Imprime as Medias                                          ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Sintaxe   ≥ TMSR513Med                                                 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Parametros≥                                                            ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ TMSR513                                                    ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/
Function TMSR513Med(aTotWrk,Titulo,Tamanho,cSubCab)
Local nValOld := 0
Local nValNew := 0

Default aTotWrk := {}
Default cSubCab := ""

If Li > 66
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	@ Li,000 PSAY cSubCab
	Li ++
	@ Li,000 PSAY STR0021
	Li ++
	@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
	Li ++
EndIf
//-- CIF
//-- Tabela do Cliente
@ Li,000 PSAY STR0022 //-- Tab.Cliente
@ Li,014 PSAY "CIF"
@ Li,018 PSAY aTotWrk[1,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[1,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[1,14] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[1,14] / aTotWrk[1,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,14] / (aTotWrk[1,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,2] / aTotWrk[1,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,6] / aTotWrk[1,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[1,14] * 100) / aTotWrk[1,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Tabela do Simulado
@ Li,000 PSAY STR0023 //-- Tab.Simulado
@ Li,014 PSAY "CIF"
@ Li,018 PSAY aTotWrk[1,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[1,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[1,22] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[1,22] / aTotWrk[1,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,22] / (aTotWrk[1,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,2] / aTotWrk[1,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[1,6] / aTotWrk[1,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[1,22] * 100) / aTotWrk[1,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Variacao
@ Li,000 PSAY STR0024 //-- Variacao
@ Li,014 PSAY "CIF"
nValWrk := TMSR510Var(aTotWrk[1,22],aTotWrk[1,14],2)
@ Li,053 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[1,14] / aTotWrk[1,1],2)
nValNew := Round(aTotWrk[1,22] / aTotWrk[1,1],2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,069 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[1,14] / (aTotWrk[1,2] / 1000),2)
nValNew := Round(aTotWrk[1,22] / (aTotWrk[1,2] / 1000),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,083 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(((aTotWrk[1,14] * 100) / aTotWrk[1,6]),2)
nValNew := Round(((aTotWrk[1,22] * 100) / aTotWrk[1,6]),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
Li ++

If Li > 66
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	@ Li,000 PSAY cSubCab
	Li ++
	@ Li,000 PSAY STR0021
	Li ++
	@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
	Li ++
EndIf
//-- FOB
//-- Tabela do Cliente
@ Li,000 PSAY STR0022 //-- Tab.Cliente
@ Li,014 PSAY "FOB"
@ Li,018 PSAY aTotWrk[2,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[2,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[2,14] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[2,14] / aTotWrk[2,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,14] / (aTotWrk[2,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,2] / aTotWrk[2,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,6] / aTotWrk[2,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[2,14] * 100) / aTotWrk[2,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Tabela do Simulado
@ Li,000 PSAY STR0023 //-- Tab.Simulado
@ Li,014 PSAY "FOB"
@ Li,018 PSAY aTotWrk[2,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[2,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[2,22] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[2,22] / aTotWrk[2,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,22] / (aTotWrk[2,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,2] / aTotWrk[2,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[2,6] / aTotWrk[2,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[2,22] * 100) / aTotWrk[2,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Variacao
@ Li,000 PSAY STR0024 //-- Variacao
@ Li,014 PSAY "FOB"
nValWrk := TMSR510Var(aTotWrk[2,22],aTotWrk[2,14],2)
@ Li,053 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[2,14] / aTotWrk[2,1],2)
nValNew := Round(aTotWrk[2,22] / aTotWrk[2,1],2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,069 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[2,14] / (aTotWrk[2,2] / 1000),2)
nValNew := Round(aTotWrk[2,22] / (aTotWrk[2,2] / 1000),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,083 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(((aTotWrk[2,14] * 100) / aTotWrk[2,6]),2)
nValNew := Round(((aTotWrk[2,22] * 100) / aTotWrk[2,6]),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
Li ++

If Li > 66
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
	@ Li,000 PSAY cSubCab
	Li ++
	@ Li,000 PSAY STR0021
	Li ++
	@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
	Li ++
EndIf
//-- TOT
//-- Tabela do Cliente
@ Li,000 PSAY STR0022 //-- Tab.Cliente
@ Li,014 PSAY "TOT"
@ Li,018 PSAY aTotWrk[3,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[3,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[3,14] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[3,14] / aTotWrk[3,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,14] / (aTotWrk[3,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,2] / aTotWrk[3,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,6] / aTotWrk[3,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[3,14] * 100) / aTotWrk[3,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Tabela do Simulado
@ Li,000 PSAY STR0023 //-- Tab.Simulado
@ Li,014 PSAY "TOT"
@ Li,018 PSAY aTotWrk[3,5] Picture "@E 9,999,999"
@ Li,029 PSAY aTotWrk[3,6] Picture "@E 9,999,999,999.99"
@ Li,047 PSAY aTotWrk[3,22] Picture "@E 999,999,999.99"
nValWrk := Round(aTotWrk[3,22] / aTotWrk[3,1],2)
@ Li,067 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,22] / (aTotWrk[3,2] / 1000),2)
@ Li,081 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,2] / aTotWrk[3,1],2)
@ Li,099 PSAY nValWrk Picture "@E 999,999.99"
nValWrk := Round(aTotWrk[3,6] / aTotWrk[3,2],2)
@ Li,113 PSAY nValWrk Picture "@E 99,999,999.99"
nValWrk := Round(((aTotWrk[3,22] * 100) / aTotWrk[3,6]),2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
//-- Variacao
@ Li,000 PSAY STR0024 //-- Variacao
@ Li,014 PSAY "TOT"
nValWrk := TMSR510Var(aTotWrk[3,22],aTotWrk[3,14],2)
@ Li,053 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[3,14] / aTotWrk[3,1],2)
nValNew := Round(aTotWrk[3,22] / aTotWrk[3,1],2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,069 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(aTotWrk[3,14] / (aTotWrk[3,2] / 1000),2)
nValNew := Round(aTotWrk[3,22] / (aTotWrk[3,2] / 1000),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,083 PSAY nValWrk Picture "@E 9,999.99%"
nValOld := Round(((aTotWrk[3,14] * 100) / aTotWrk[3,6]),2)
nValNew := Round(((aTotWrk[3,22] * 100) / aTotWrk[3,6]),2)
nValWrk := TMSR510Var(nValNew,nValOld,2)
@ Li,130 PSAY nValWrk Picture "@E 9,999.99%"
Li ++
@ Li,000 PSAY "-------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
Li ++

Return

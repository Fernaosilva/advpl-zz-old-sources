#INCLUDE "TMSR512.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSR512  ³ Autor ³ Rodolfo K. Rosseto    ³ Data ³ 27/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado Composicao por Faixa      					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSR512(aReturn,cRelWrk,nOpcRel1,cAliasTRB,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)

Local oReport
Local aArea := GetArea()

//-- Cria novos helps
PutHelp("PTMSR51201",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)

If Empty(cAliasTRB)
	Help("",1,"TMSR51201") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//-- Interface de impressao
	oReport := ReportDef(dDatIni,dDatFim,cAliasTRB,nOpcRel1)
	oReport:PrintDialog()
Else
	TMSR512R3(aReturn,cRelWrk,nOpcRel1,cAliasTRB,cCliTxt,cLojTxt,cNomTxt,dDatIni,dDatFim,cCodTab,cCodTip,cCodPro,cCodSer)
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
Static Function ReportDef(dDatIni,dDatFim,cAliasTMP,nOpcRel1)

Local oReport
Local oOriginal
Local oRecalculo
Local oVariacao
Local oTotOriginal
Local oTotRecalculo
Local oTotVariacao
Local oCabecCli
Local oCabecFil
Local oCabecGer
Local aArea      := GetArea()
Local cAliasTRB  := ''
Local aTrbDados  := {}
Local nPosImp    := 0
Local nFreCli    := 0
Local nDocCli    := 0
Local nAcuCli    := 0
Local nPerAcum   := 0

oReport := TReport():New("TMSR512",STR0052,"TMR512", {|oReport| ReportPrint(oReport,cAliasTMP,@cAliasTRB,@aTrbDados,@nPosImp,@nDocCli,@nAcuCli,@nPerAcum,@nFreCli,nOpcRel1,dDatIni,dDatFim)},STR0027)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape()

oOriginal := TRSection():New(oReport,STR0028,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oOriginal:lReadOnly := .T.
oOriginal:SetTotalInLine(.F.)
oOriginal:SetEdit(.F.)
TRCell():New(oOriginal,"FAIXAATE"	,"   ",STR0031,"@E 999,999.99"/*Picture*/,10,/*lPixel*/,{|| IIf(aTrbDados[nPosImp,1] > 999999.99,"999,999.99",aTrbDados[nPosImp,1])},"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VLMERC"		,"   ",STR0032,PesqPict("DT6","DT6_VALMER"),TamSx3("DT6_VALMER")[1],/*lPixel*/,{|| aTrbDados[nPosImp,2] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"QTDDOC"		,"   ",STR0033,PesqPict("DT6","DT6_QTDVOL"),TamSx3("DT6_QTDVOL")[1],/*lPixel*/,{|| aTrbDados[nPosImp,3] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"PERC"			,"   ",STR0034,"@E 999.9%",5,/*lPixel*/,{|| Round(((aTrbDados[nPosImp,3] * 100) / nDocCli),1) },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"PESOREAL"	,"   ",STR0035,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,{|| aTrbDados[nPosImp,4] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,5] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,6] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,7] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,8] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,9] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,10] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"OUTROS"		,"   ",STR0036,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,11] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"TOTAL"		,"   ",STR0037,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,12] },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"PERCTOT"		,"   ",STR0038,"@E 999.9%",5,/*lPixel*/,{|| Round(((aTrbDados[nPosImp,12] * 100) / nFreCli ),1) },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"VALOR"		,"   ",STR0039,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| nAcuCli },"RIGHT",,"RIGHT")
TRCell():New(oOriginal,"PERCACUM"	,"   ",STR0040,"@E 999.9%",5,/*lPixel*/,{|| Round(nPerAcum,1) },"RIGHT",,"RIGHT")
oOriginal:Cell("VALANT1"):Disable()
oOriginal:Cell("VALANT2"):Disable()
oOriginal:Cell("VALANT3"):Disable()
oOriginal:Cell("VALANT4"):Disable()
oOriginal:Cell("VALANT5"):Disable()
oOriginal:Cell("VALANT6"):Disable()

oTotOriginal := TRFunction():New(oOriginal:Cell("VLMERC")	,"TOT_ORI_VLMERC","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotOriginal := TRFunction():New(oOriginal:Cell("QTDDOC")	,"TOT_ORI_QTDDOC","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotOriginal := TRFunction():New(oOriginal:Cell("PESOREAL"),"TOT_ORI_PESOREAL","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotOriginal := TRFunction():New(oOriginal:Cell("OUTROS")	,"TOT_ORI_OUTROS","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotOriginal := TRFunction():New(oOriginal:Cell("TOTAL")	,"TOT_ORI_TOTAL","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotOriginal := TRFunction():New(oOriginal:Cell("VALOR")	,"TOT_ORI_VALOR","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oRecalculo := TRSection():New(oReport,STR0029,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oRecalculo:lReadOnly := .T.
oRecalculo:SetTotalInLine(.F.)
oRecalculo:SetEdit(.F.)
TRCell():New(oRecalculo,"FAIXAATE"	,"   ",STR0031,"@E 999,999.99"/*Picture*/,10,/*lPixel*/,{|| IIf(aTrbDados[nPosImp,1] > 999999.99,"999,999.99",aTrbDados[nPosImp,1])},"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VLMERC"		,"   ",STR0032,PesqPict("DT6","DT6_VALMER"),TamSx3("DT6_VALMER")[1],/*lPixel*/,{|| aTrbDados[nPosImp,2] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"QTDDOC"		,"   ",STR0033,PesqPict("DT6","DT6_QTDVOL"),TamSx3("DT6_QTDVOL")[1],/*lPixel*/,{|| aTrbDados[nPosImp,3] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"PERC"		,"   ",STR0034,"@E 999.9%",5,/*lPixel*/,{|| Round(((aTrbDados[nPosImp,3] * 100) / nDocCli),1)},"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"PESOREAL"	,"   ",STR0035,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,{|| aTrbDados[nPosImp,4] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT1"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,14] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT2"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,15] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT3"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,16] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT4"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,17] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT5"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,18] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALANT6"	,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,19] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"OUTROS"		,"   ",STR0036,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,20] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"TOTAL"		,"   ",STR0037,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| aTrbDados[nPosImp,21] },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"PERCTOT"	,"   ",STR0038,"@E 999.9%",5,/*lPixel*/,{|| Round(((aTrbDados[nPosImp,21] * 100) / nFreCli),1) },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"VALOR"		,"   ",STR0039,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| nAcuCli },"RIGHT",,"RIGHT")
TRCell():New(oRecalculo,"PERCACUM"	,"   ",STR0040,"@E 999.9%",5,/*lPixel*/,{|| Round(nPerAcum,1) },"RIGHT",,"RIGHT")
oRecalculo:Cell("VALANT1"):Disable()
oRecalculo:Cell("VALANT2"):Disable()
oRecalculo:Cell("VALANT3"):Disable()
oRecalculo:Cell("VALANT4"):Disable()
oRecalculo:Cell("VALANT5"):Disable()
oRecalculo:Cell("VALANT6"):Disable()

oTotRecalculo := TRFunction():New(oRecalculo:Cell("VLMERC")	,"TOT_REC_VLMERC","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotRecalculo := TRFunction():New(oRecalculo:Cell("QTDDOC")	,"TOT_REC_QTDDOC","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotRecalculo := TRFunction():New(oRecalculo:Cell("PESOREAL")	,"TOT_REC_PESOREAL","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotRecalculo := TRFunction():New(oRecalculo:Cell("OUTROS")	,"TOT_REC_OUTROS","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotRecalculo := TRFunction():New(oRecalculo:Cell("TOTAL")		,"TOT_REC_TOTAL","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotRecalculo := TRFunction():New(oRecalculo:Cell("VALOR")		,"TOT_REC_VALOR","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

oVariacao := TRSection():New(oReport,STR0030,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oVariacao:lReadOnly := .T.
oVariacao:SetTotalInLine(.F.)
oVariacao:SetEdit(.F.)
TRCell():New(oVariacao,"FAIXAATE"	,"   ",STR0031,"@E 999,999.99"/*Picture*/,10,/*lPixel*/,{|| IIf(aTrbDados[nPosImp,1] > 999999.99,"999,999.99",aTrbDados[nPosImp,1])})
TRCell():New(oVariacao,"VLMERC"		,"   ",STR0032,PesqPict("DT6","DT6_VALMER"),TamSx3("DT6_VALMER")[1],/*lPixel*/,{|| aTrbDados[nPosImp,2] },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"QTDDOC"		,"   ",STR0033,PesqPict("DT6","DT6_QTDVOL"),TamSx3("DT6_QTDVOL")[1],/*lPixel*/,{|| aTrbDados[nPosImp,3] },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"PERC"			,"   ",STR0034,"@E 999.9%",5,/*lPixel*/,{|| Round(((aTrbDados[nPosImp,3] * 100) / nDocCli),1)},"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"PESOREAL"	,"   ",STR0035,PesqPict("DT6","DT6_PESO"),TamSx3("DT6_PESO")[1],/*lPixel*/,{|| aTrbDados[nPosImp,4] },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT1"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,14],aTrbDados[nPosImp,5],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT2"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,15],aTrbDados[nPosImp,6],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT3"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,16],aTrbDados[nPosImp,7],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT4"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,17],aTrbDados[nPosImp,8],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT5"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,18],aTrbDados[nPosImp,9],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"VALANT6"		,"   ","",PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,19],aTrbDados[nPosImp,10],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"OUTROS"		,"   ",STR0036,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,20],aTrbDados[nPosImp,11],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"ORIGRECAL"	,"   ",STR0041,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,21],aTrbDados[nPosImp,12],1) },"RIGHT",,"RIGHT")
TRCell():New(oVariacao,"RECALORIG"	,"   ",STR0042,PesqPict("DT6","DT6_VALFRE"),TamSx3("DT6_VALFRE")[1],/*lPixel*/,{|| TMSR510Var(aTrbDados[nPosImp,12],aTrbDados[nPosImp,21],1) },"RIGHT",,"RIGHT")
oVariacao:Cell("VALANT1"):Disable()
oVariacao:Cell("VALANT2"):Disable()
oVariacao:Cell("VALANT3"):Disable()
oVariacao:Cell("VALANT4"):Disable()
oVariacao:Cell("VALANT5"):Disable()
oVariacao:Cell("VALANT6"):Disable()

oTotVariacao := TRFunction():New(oVariacao:Cell("VLMERC")		,"TOT_VAR_VLMERC"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotVariacao := TRFunction():New(oVariacao:Cell("QTDDOC")		,"TOT_VAR_QTDDOC"		,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotVariacao := TRFunction():New(oVariacao:Cell("PESOREAL")	,"TOT_VAR_PESOREAL"	,"SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotVariacao := TRFunction():New(oVariacao:Cell("OUTROS")		,"TOT_VAR_OUTROS"		,"ONPRINT",/*oBreak*/,/*cTitle*/,"@E 99,999.99%"/*cPicture*/,{|| TMSR510Var(aTrbDados[1,20],aTrbDados[1,11],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotVariacao := TRFunction():New(oVariacao:Cell("ORIGRECAL")	,"TOT_VAR_ORIGRECAL"	,"ONPRINT",/*oBreak*/,/*cTitle*/,"@E 99,999.99%"/*cPicture*/,{|| TMSR510Var(aTrbDados[1,21],aTrbDados[1,12],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
oTotVariacao := TRFunction():New(oVariacao:Cell("RECALORIG")	,"TOT_VAR_RECALORIG"	,"ONPRINT",/*oBreak*/,/*cTitle*/,"@E 99,999.99%"/*cPicture*/,{|| TMSR510Var(aTrbDados[1,12],aTrbDados[1,21],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)

//--Cabecalho da Secao Cliente
oCabecCli := TRSection():New(oReport,STR0043,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCabecCli:lReadOnly := .T.
oCabecCli:SetTotalInLine(.F.)
oCabecCli:SetPageBreak(.T.)
oCabecCli:SetEdit(.F.)
TRCell():New(oCabecCli,"CODIGO"		,"   ",STR0043,/*Picture*/,8,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecCli,"LOJA"			,"   ","",/*Picture*/,2,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecCli,"DESCRICAO"	,"   ","",/*Picture*/,40,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecCli,"TEXTO2"		,"   ","",/*Picture*/,10,/*lPixel*/,/*{|| "ORIGINAL" }*/)

//--Cabecalho da Secao Filial Negociacao
oCabecFil := TRSection():New(oReport,STR0044,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCabecFil:lReadOnly := .T.
oCabecFil:SetTotalInLine(.F.)
oCabecFil:SetPageBreak(.T.)
oCabecFil:SetEdit(.F.)
TRCell():New(oCabecFil,"FILIAL"	,"   ","",/*Picture*/,2,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecFil,"CIDADE"	,"   ",STR0044,/*Picture*/,40,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecFil,"ESTADO"	,"   ","",/*Picture*/,2,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecFil,"TEXTO"	,"   ","",/*Picture*/,10,/*lPixel*/,/*{|| "ORIGINAL" }*/)

//--Cabecalho da Secao Geral Empresa
oCabecGer := TRSection():New(oReport,STR0045,{cAliasTRB},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
oCabecGer:lReadOnly := .T.
oCabecGer:SetTotalInLine(.F.)
oCabecGer:SetPageBreak(.T.)
oCabecGer:SetEdit(.F.)
TRCell():New(oCabecGer,"TEXTO1"	,"   ",STR0045,/*Picture*/,40,/*lPixel*/,/*{|| aTrbDados[nPosImp,2] }*/)
TRCell():New(oCabecGer,"TEXTO2"	,"   ",""			,/*Picture*/,10,/*lPixel*/,/*{|| "ORIGINAL" }*/)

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
Static Function ReportPrint(oReport,cAliasTMP,cAliasTRB,aTrbDados,nPosImp,nDocCli,nAcuCli,nPerAcum,nFreCli,nOpcRel1,dDatIni,dDatFim)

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
Local aTotCli  := {}
Local aTotFil  := {}
Local aTotGer  := {}
Local aArea    := GetArea()
Local cCidEnt  := ''
Local cEstEnt  := ''
Local cTitulo  := STR0026 //"Emissao do Simulado por Filial de Negociacao/Cliente"

Default dDatIni   := dDataBase
Default dDatFim   := dDataBase

nOpcRel1 := mv_par01

If nOpcRel1 == 1 //-- Cliente
	cTitulo += " - " + STR0043
ElseIf nOpcRel1 == 2 //-- Filial Negociacao
	cTitulo += " - " + STR0044
ElseIf nOpcRel1 == 3 //-- Geral Empresa
	cTitulo += " - " + STR0045
EndIf

cTitulo += " - " + STR0046 //"Calculado sobre PESO COBRADO"
cTitulo += STR0047 + Dtoc(dDatIni) + STR0048 + Dtoc(dDatFim)

oReport:SetTitle(cTitulo)

cAliasTRB := TMSR512Imp(,,,,,,cAliasTMP,,,,,.F.)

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
		oReport:Section(1):Cell("VALANT1"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT1"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT1"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT1"):Enable()
		oReport:Section(2):Cell("VALANT1"):Enable()
		oReport:Section(3):Cell("VALANT1"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT1"),"TOT_ORI_VALANT1","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT1"),"TOT_REC_VALANT1","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT1"),"TOT_VAR_VALANT1","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,14],aTrbDados[1,5],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	ElseIf nCont == 2
		oReport:Section(1):Cell("VALANT2"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT2"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT2"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT2"):Enable()
		oReport:Section(2):Cell("VALANT2"):Enable()
		oReport:Section(3):Cell("VALANT2"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT2"),"TOT_ORI_VALANT2","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT2"),"TOT_REC_VALANT2","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT2"),"TOT_VAR_VALANT2","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,15],aTrbDados[1,6],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	ElseIf nCont == 3
		oReport:Section(1):Cell("VALANT3"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT3"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT3"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT3"):Enable()
		oReport:Section(2):Cell("VALANT3"):Enable()
		oReport:Section(3):Cell("VALANT3"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT3"),"TOT_ORI_VALANT3","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT3"),"TOT_REC_VALANT3","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT3"),"TOT_VAR_VALANT3","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,16],aTrbDados[1,7],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	ElseIf nCont == 4
		oReport:Section(1):Cell("VALANT4"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT4"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT4"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT4"):Enable()
		oReport:Section(2):Cell("VALANT4"):Enable()
		oReport:Section(3):Cell("VALANT4"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT4"),"TOT_ORI_VALANT4","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT4"),"TOT_REC_VALANT4","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT4"),"TOT_VAR_VALANT4","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,17],aTrbDados[1,8],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	ElseIf nCont == 5
		oReport:Section(1):Cell("VALANT5"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT5"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT5"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT5"):Enable()
		oReport:Section(2):Cell("VALANT5"):Enable()
		oReport:Section(3):Cell("VALANT5"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT5"),"TOT_ORI_VALANT5","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT5"),"TOT_REC_VALANT5","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT5"),"TOT_VAR_VALANT5","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,18],aTrbDados[1,9],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	ElseIf nCont == 6
		oReport:Section(1):Cell("VALANT6"):SetTitle(aComp[nCont])
		oReport:Section(2):Cell("VALANT6"):SetTitle(aComp[nCont])
		oReport:Section(3):Cell("VALANT6"):SetTitle(aComp[nCont])
		oReport:Section(1):Cell("VALANT6"):Enable()
		oReport:Section(2):Cell("VALANT6"):Enable()
		oReport:Section(3):Cell("VALANT6"):Enable()
		TRFunction():New(oReport:Section(1):Cell("VALANT6"),"TOT_ORI_VALANT6","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(2):Cell("VALANT6"),"TOT_REC_VALANT6","SUM",/*oBreak*/,/*cTitle*/,/*cPicture*/,/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
		TRFunction():New(oReport:Section(3):Cell("VALANT6"),"TOT_VAR_VALANT6","ONPRINT",/*oBreak*/,/*cTitle*/,/*cPicture*/,{|| TMSR510Var(aTrbDados[1,19],aTrbDados[1,10],1) }/*uFormula*/,.T./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/)
	EndIf
Next nCont

aTotGer := {}
Aadd(aTotGer,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
While !oReport:Cancel() .And. !(cAliasTRB)->(Eof())
	aTotFil := {}
	Aadd(aTotFil,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	cFilNeg := (cAliasTRB)->FILNEG

	While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->FILNEG == cFilNeg
		aTotCli := {}
		Aadd(aTotCli,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
		cCLiente := (cAliasTRB)->CLIENTE
		cLoja    := (cAliasTRB)->LOJA	
	
		While !oReport:Cancel() .And. !(cAliasTRB)->(Eof()) .And. (cAliasTRB)->FILNEG == cFilNeg;
																				.And. (cAliasTRB)->CLIENTE == cCLiente;
																				.And. (cAliasTRB)->LOJA == cLoja
																				
			//-- Acumula para as faixas de peso do Cliente
			nSeek := Ascan(aTotCli,{|x| x[1] == (cAliasTRB)->VALATE})
			If nSeek == 0
				Aadd(aTotCli,{(cAliasTRB)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotCli)
			EndIf
			aTotCli[nSeek,2]  += (cAliasTRB)->VALMER
			aTotCli[nSeek,3]  += 1
			aTotCli[nSeek,4]  += (cAliasTRB)->PESO
			aTotCli[nSeek,5]  += (cAliasTRB)->VALANT1
			aTotCli[nSeek,6]  += (cAliasTRB)->VALANT2
			aTotCli[nSeek,7]  += (cAliasTRB)->VALANT3
			aTotCli[nSeek,8]  += (cAliasTRB)->VALANT4
			aTotCli[nSeek,9]  += (cAliasTRB)->VALANT5
			aTotCli[nSeek,10] += (cAliasTRB)->VALANT6
			aTotCli[nSeek,11] += (cAliasTRB)->VALANT7
			aTotCli[nSeek,12] += ((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + ;
										  (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + ;
										  (cAliasTRB)->VALANT7)
			aTotCli[nSeek,14] += (cAliasTRB)->VALATU1
			aTotCli[nSeek,15] += (cAliasTRB)->VALATU2
			aTotCli[nSeek,16] += (cAliasTRB)->VALATU3
			aTotCli[nSeek,17] += (cAliasTRB)->VALATU4
			aTotCli[nSeek,18] += (cAliasTRB)->VALATU5
			aTotCli[nSeek,19] += (cAliasTRB)->VALATU6
			aTotCli[nSeek,20] += (cAliasTRB)->VALATU7
			aTotCli[nSeek,21] += ((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + ;
										  (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + ;
										  (cAliasTRB)->VALATU7)
			
			
			//-- Acumula para as faixas de peso da Filial Negociacao
			nSeek := Ascan(aTotFil,{|x| x[1] == (cAliasTRB)->VALATE})
			If nSeek == 0
				Aadd(aTotFil,{(cAliasTRB)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotFil)
			EndIf
			aTotFil[nSeek,2]  += (cAliasTRB)->VALMER
			aTotFil[nSeek,3]  += 1
			aTotFil[nSeek,4]  += (cAliasTRB)->PESO
			aTotFil[nSeek,5]  += (cAliasTRB)->VALANT1
			aTotFil[nSeek,6]  += (cAliasTRB)->VALANT2
			aTotFil[nSeek,7]  += (cAliasTRB)->VALANT3
			aTotFil[nSeek,8]  += (cAliasTRB)->VALANT4
			aTotFil[nSeek,9]  += (cAliasTRB)->VALANT5
			aTotFil[nSeek,10] += (cAliasTRB)->VALANT6
			aTotFil[nSeek,11] += (cAliasTRB)->VALANT7
			aTotFil[nSeek,12] += ((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + ;
										  (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + ;
										  (cAliasTRB)->VALANT7)
			aTotFil[nSeek,14] += (cAliasTRB)->VALATU1
			aTotFil[nSeek,15] += (cAliasTRB)->VALATU2
			aTotFil[nSeek,16] += (cAliasTRB)->VALATU3
			aTotFil[nSeek,17] += (cAliasTRB)->VALATU4
			aTotFil[nSeek,18] += (cAliasTRB)->VALATU5
			aTotFil[nSeek,19] += (cAliasTRB)->VALATU6
			aTotFil[nSeek,20] += (cAliasTRB)->VALATU7
			aTotFil[nSeek,21] += ((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + ;
										  (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + ;
										  (cAliasTRB)->VALATU7)


			//-- Acumula para as faixas de peso do Geral Empresa
			nSeek := Ascan(aTotGer,{|x| x[1] == (cAliasTRB)->VALATE})
			If nSeek == 0
				Aadd(aTotGer,{(cAliasTRB)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotGer)
			EndIf
			aTotGer[nSeek,2]  += (cAliasTRB)->VALMER
			aTotGer[nSeek,3]  += 1
			aTotGer[nSeek,4]  += (cAliasTRB)->PESO
			aTotGer[nSeek,5]  += (cAliasTRB)->VALANT1
			aTotGer[nSeek,6]  += (cAliasTRB)->VALANT2
			aTotGer[nSeek,7]  += (cAliasTRB)->VALANT3
			aTotGer[nSeek,8]  += (cAliasTRB)->VALANT4
			aTotGer[nSeek,9]  += (cAliasTRB)->VALANT5
			aTotGer[nSeek,10] += (cAliasTRB)->VALANT6
			aTotGer[nSeek,11] += (cAliasTRB)->VALANT7
			aTotGer[nSeek,12] += ((cAliasTRB)->VALANT1 + (cAliasTRB)->VALANT2 + (cAliasTRB)->VALANT3 + ;
										  (cAliasTRB)->VALANT4 + (cAliasTRB)->VALANT5 + (cAliasTRB)->VALANT6 + ;
										  (cAliasTRB)->VALANT7)
			aTotGer[nSeek,14] += (cAliasTRB)->VALATU1
			aTotGer[nSeek,15] += (cAliasTRB)->VALATU2
			aTotGer[nSeek,16] += (cAliasTRB)->VALATU3
			aTotGer[nSeek,17] += (cAliasTRB)->VALATU4
			aTotGer[nSeek,18] += (cAliasTRB)->VALATU5
			aTotGer[nSeek,19] += (cAliasTRB)->VALATU6
			aTotGer[nSeek,20] += (cAliasTRB)->VALATU7
			aTotGer[nSeek,21] += ((cAliasTRB)->VALATU1 + (cAliasTRB)->VALATU2 + (cAliasTRB)->VALATU3 + ;
										  (cAliasTRB)->VALATU4 + (cAliasTRB)->VALATU5 + (cAliasTRB)->VALATU6 + ;
										  (cAliasTRB)->VALATU7)
										  
			(cAliasTRB)->(DbSkip())
		EndDo
		
		If nOpcRel1 == 1 //Cliente
			aTrbDados := aClone(aTotCli)
			
			//--Inicio da Impressao da Secao Cliente
			oReport:Section(4):Init()
			oReport:Section(4):Cell("CODIGO"):SetValue(cCliente)
			oReport:Section(4):Cell("LOJA"):SetValue(cLoja)
			oReport:Section(4):Cell("DESCRICAO"):SetValue(Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NOME"))
			oReport:Section(4):Cell("TEXTO2"):SetValue(STR0049)
			oReport:Section(4):PrintLine()
			oReport:Section(4):SetPageBreak(.F.)
			oReport:Section(4):Finish()
			
			//--Original
			oReport:Section(1):Init()
			For nPosImp := 1 To Len(aTrbDados)
				aTrbDados[1,2]  += aTrbDados[nPosImp,2]
				aTrbDados[1,3]  += aTrbDados[nPosImp,3]
				aTrbDados[1,4]  += aTrbDados[nPosImp,4]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,13] := aTrbDados[nPosImp,13]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
				aTrbDados[1,22] := aTrbDados[nPosImp,22]
			Next nPosImp		
	
			For nPosImp := 1 To Len(aTrbDados)
				If nPosImp == 1
					nDocCli := aTrbDados[1,3]
					nFreCli := aTrbDados[1,12]
				EndIf
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,12]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(1):PrintLine()
				EndIf
			Next nPosImp
			
			oReport:Section(1):Finish()
			nAcuCli  := 0
			nDocCli  := 0
			nFreCli  := 0
			nPerAcum := 0
	
			oReport:Section(4):Init()
			oReport:Section(4):Cell("CODIGO"):SetValue(cCliente)
			oReport:Section(4):Cell("LOJA"):SetValue(cLoja)
			oReport:Section(4):Cell("DESCRICAO"):SetValue(Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NOME"))
			oReport:Section(4):Cell("TEXTO2"):SetValue(STR0050)
			oReport:Section(4):PrintLine()
			oReport:Section(4):SetPageBreak(.F.)
			oReport:Section(4):Finish()
	
	
			aTrbDados := aClone(aTotCli)
			
			//--Recalculo
			oReport:Section(2):Init()
			For nPosImp := 1 To Len(aTrbDados)
				aTrbDados[1,2]  += aTrbDados[nPosImp,2]
				aTrbDados[1,3]  += aTrbDados[nPosImp,3]
				aTrbDados[1,4]  += aTrbDados[nPosImp,4]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,13] := aTrbDados[nPosImp,13]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
				aTrbDados[1,22] := aTrbDados[nPosImp,22]
			Next nPosImp
	
			For nPosImp := 1 To Len(aTrbDados)
				If nPosImp == 1
					nDocCli := aTrbDados[1,3]
					nFreCli := aTrbDados[1,21]
				EndIf	
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,21]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(2):PrintLine()
				EndIf
			Next nPosImp
			oReport:Section(2):Finish()
			nDocCli  := 0
			nAcuCli  := 0
			nFreCli  := 0
			nPerAcum := 0
	      
			oReport:Section(4):Init()
			oReport:Section(4):Cell("CODIGO"):SetValue(cCliente)
			oReport:Section(4):Cell("LOJA"):SetValue(cLoja)
			oReport:Section(4):Cell("DESCRICAO"):SetValue(Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,"A1_NOME"))
			oReport:Section(4):Cell("TEXTO2"):SetValue(STR0051)
			oReport:Section(4):PrintLine()
			oReport:Section(4):SetPageBreak(.T.)
			oReport:Section(4):Finish()
	
			aTrbDados := aClone(aTotCli)
	
			//--Variacao
			oReport:Section(3):Init()
			For nPosImp := 1 To Len(aTrbDados)
				nDocCli         += aTrbDados[nPosImp,3]
				nFreCli         += aTrbDados[nPosImp,12]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
			Next nPosImp    
			For nPosImp := 1 To Len(aTrbDados)
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,12]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(3):PrintLine()
				EndIf
			Next nPosImp
			oReport:Section(3):Finish()
			nDocCli  := 0
			nAcuCli  := 0
			nFreCli  := 0
			nPerAcum := 0
		EndIf
	EndDo

	//--Impressao da Secao Filial de Negociacao
		If nOpcRel1 == 1 .Or. nOpcRel1 == 2
	
			aTrbDados := aClone(aTotFil)
			cCidEnt   := Posicione("SM0",1,cEmpAnt+cFilNeg,"M0_CIDENT")
			cEstEnt   := Posicione("SM0",1,cEmpAnt+cFilNeg,"M0_ESTENT")
			
			//--Inicio da Impressao da Secao Cliente
			oReport:Section(5):Init()
			oReport:Section(5):Cell("FILIAL"):SetValue(cFilNeg)
			oReport:Section(5):Cell("CIDADE"):SetValue(cCidEnt)
			oReport:Section(5):Cell("ESTADO"):SetValue(cEstEnt)
			oReport:Section(5):Cell("TEXTO"):SetValue(STR0049)
			oReport:Section(5):SetPageBreak(.F.)
			oReport:Section(5):PrintLine()
			oReport:Section(5):Finish()
			
			//--Original
			oReport:Section(1):Init()
			For nPosImp := 1 To Len(aTrbDados)
				aTrbDados[1,2]  += aTrbDados[nPosImp,2]
				aTrbDados[1,3]  += aTrbDados[nPosImp,3]
				aTrbDados[1,4]  += aTrbDados[nPosImp,4]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,13] := aTrbDados[nPosImp,13]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
				aTrbDados[1,22] := aTrbDados[nPosImp,22]
			Next nPosImp		
	
			For nPosImp := 1 To Len(aTrbDados)
				If nPosImp == 1
					nDocCli := aTrbDados[1,3]
					nFreCli := aTrbDados[1,12]
				EndIf
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,12]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(1):PrintLine()
				EndIf
			Next nPosImp
			oReport:Section(1):Finish()
			nAcuCli  := 0
			nDocCli  := 0
			nFreCli  := 0
			nPerAcum := 0
	
			oReport:Section(5):Init()
			oReport:Section(5):Cell("FILIAL"):SetValue(cFilNeg)
			oReport:Section(5):Cell("CIDADE"):SetValue(cCidEnt)
			oReport:Section(5):Cell("ESTADO"):SetValue(cEstEnt)
			oReport:Section(5):Cell("TEXTO"):SetValue(STR0050)
			oReport:Section(5):PrintLine()
			oReport:Section(5):SetPageBreak(.F.)
			oReport:Section(5):Finish()
	      
			aTrbDados := aClone(aTotFil)
	
			//--Recalculo
			oReport:Section(2):Init()
			For nPosImp := 1 To Len(aTrbDados)
				aTrbDados[1,2]  += aTrbDados[nPosImp,2]
				aTrbDados[1,3]  += aTrbDados[nPosImp,3]
				aTrbDados[1,4]  += aTrbDados[nPosImp,4]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,13] := aTrbDados[nPosImp,13]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
				aTrbDados[1,22] := aTrbDados[nPosImp,22]
			Next nPosImp
	
			For nPosImp := 1 To Len(aTrbDados)
				If nPosImp == 1
					nDocCli := aTrbDados[1,3]
					nFreCli := aTrbDados[1,21]
				EndIf	
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,21]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(2):PrintLine()
				EndIf
			Next nPosImp
			oReport:Section(2):Finish()
			nDocCli  := 0
			nAcuCli  := 0
			nFreCli  := 0
			nPerAcum := 0
	      
			oReport:Section(5):Init()
			oReport:Section(5):Cell("FILIAL"):SetValue(cFilNeg)
			oReport:Section(5):Cell("CIDADE"):SetValue(cCidEnt)
			oReport:Section(5):Cell("ESTADO"):SetValue(cEstEnt)
			oReport:Section(5):Cell("TEXTO"):SetValue(STR0051)
			oReport:Section(5):PrintLine()
			oReport:Section(5):SetPageBreak(.T.)
			oReport:Section(5):Finish()
	
			aTrbDados := aClone(aTotFil)
	
			//--Variacao
			oReport:Section(3):Init()
			For nPosImp := 1 To Len(aTrbDados)
				nDocCli 			 += aTrbDados[nPosImp,3]
				nFreCli         += aTrbDados[nPosImp,12]
				aTrbDados[1,5]  += aTrbDados[nPosImp,5]
				aTrbDados[1,6]  += aTrbDados[nPosImp,6]
				aTrbDados[1,7]  += aTrbDados[nPosImp,7]
				aTrbDados[1,8]  += aTrbDados[nPosImp,8]
				aTrbDados[1,9]  += aTrbDados[nPosImp,9]
				aTrbDados[1,10] += aTrbDados[nPosImp,10]
				aTrbDados[1,11] += aTrbDados[nPosImp,11]
				aTrbDados[1,12] += aTrbDados[nPosImp,12]
				aTrbDados[1,14] += aTrbDados[nPosImp,14]
				aTrbDados[1,15] += aTrbDados[nPosImp,15]
				aTrbDados[1,16] += aTrbDados[nPosImp,16]
				aTrbDados[1,17] += aTrbDados[nPosImp,17]
				aTrbDados[1,18] += aTrbDados[nPosImp,18]
				aTrbDados[1,19] += aTrbDados[nPosImp,19]
				aTrbDados[1,20] += aTrbDados[nPosImp,20]
				aTrbDados[1,21] += aTrbDados[nPosImp,21]
			Next nPosImp
			For nPosImp := 1 To Len(aTrbDados)			
				If nPosImp > 1
					nAcuCli   += aTrbDados[nPosImp,12]
					nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
					oReport:Section(3):PrintLine()
				EndIf
			Next nPosImp
			oReport:Section(3):Finish()
			nAcuCli  := 0
			nDocCli  := 0
			nFreCli  := 0
			nPerAcum := 0				
		EndIf
EndDo

oReport:Section(6):Init()
oReport:Section(6):Cell("TEXTO2"):SetValue(STR0049)
oReport:Section(6):SetPageBreak(.F.)
oReport:Section(6):PrintLine()
oReport:Section(6):Finish()

aTrbDados := aClone(aTotGer)
//--Original
oReport:Section(1):Init()
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		nDocCli += aTrbDados[nPosImp,3]
		nFreCli += aTrbDados[nPosImp,12]
	EndIf
Next nPosImp
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		nAcuCli   += aTrbDados[nPosImp,12]
		nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
		oReport:Section(1):PrintLine()
	EndIf
Next nPosImp
oReport:Section(1):Finish()
nAcuCli  := 0
nDocCli  := 0
nFreCli  := 0
nPerAcum := 0

oReport:Section(6):Init()
oReport:Section(6):Cell("TEXTO2"):SetValue(STR0050)
oReport:Section(6):PrintLine()
oReport:Section(6):SetPageBreak(.F.)
oReport:Section(6):Finish()

aTrbDados := aClone(aTotGer)
//--Recalculo
oReport:Section(2):Init()
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		nDocCli += aTrbDados[nPosImp,3]
		nFreCli += aTrbDados[nPosImp,21]
	EndIf
Next nPosImp
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		nAcuCli   += aTrbDados[nPosImp,21]
		nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
		oReport:Section(2):PrintLine()
	EndIf
Next nPosImp
oReport:Section(2):Finish()
nAcuCli  := 0
nDocCli  := 0
nFreCli  := 0
nPerAcum := 0
      
oReport:Section(6):Init()
oReport:Section(6):Cell("TEXTO2"):SetValue(STR0051)
oReport:Section(6):PrintLine()
oReport:Section(6):SetPageBreak(.T.)
oReport:Section(6):Finish()

aTrbDados := aClone(aTotGer)
//--Variacao
oReport:Section(3):Init()
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		nDocCli += aTrbDados[nPosImp,3]
		nFreCli += aTrbDados[nPosImp,12]
	EndIf
Next nPosImp
For nPosImp := 1 To Len(aTrbDados)
	If nPosImp > 1
		aTrbDados[1,2]  += aTrbDados[nPosImp,2]
		aTrbDados[1,3]  += aTrbDados[nPosImp,3]
		aTrbDados[1,4]  += aTrbDados[nPosImp,4]
		aTrbDados[1,5]  += aTrbDados[nPosImp,5]
		aTrbDados[1,6]  += aTrbDados[nPosImp,6]
		aTrbDados[1,7]  += aTrbDados[nPosImp,7]
		aTrbDados[1,8]  += aTrbDados[nPosImp,8]
		aTrbDados[1,9]  += aTrbDados[nPosImp,9]
		aTrbDados[1,10] += aTrbDados[nPosImp,10]
		aTrbDados[1,11] += aTrbDados[nPosImp,11]
		aTrbDados[1,12] += aTrbDados[nPosImp,12]
		aTrbDados[1,13] := aTrbDados[nPosImp,13]
		aTrbDados[1,14] += aTrbDados[nPosImp,14]
		aTrbDados[1,15] += aTrbDados[nPosImp,15]
		aTrbDados[1,16] += aTrbDados[nPosImp,16]
		aTrbDados[1,17] += aTrbDados[nPosImp,17]
		aTrbDados[1,18] += aTrbDados[nPosImp,18]
		aTrbDados[1,19] += aTrbDados[nPosImp,19]
		aTrbDados[1,20] += aTrbDados[nPosImp,20]
		aTrbDados[1,21] += aTrbDados[nPosImp,21]
		aTrbDados[1,22] := aTrbDados[nPosImp,22]	
		nAcuCli   += aTrbDados[nPosImp,12]
		nPerAcum  := Round(((nAcuCli * 100) / nFreCli ),1)
		oReport:Section(3):PrintLine()
	EndIf
Next nPosImp
oReport:Section(3):Finish()
nAcuCli  := 0
nDocCli  := 0
nFreCli  := 0
nPerAcum := 0

oReport:SetMeter((cAliasTRB)->(LastRec()))

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ TMSR512R3³ Autor ³Valdemar Roberto       ³ Data ³17.06.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emissao Simulado Composicao por Faixa                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR512R3                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao de Transporte                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR512R3(aReturn,Wnrel,nOpcRel1,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,dDatIni,dDatFim,cTabela,cTipo,cCodPro,cServic)
Local Titulo   := STR0001 //"Emissao do Simulado Composicao por Faixa"
Local cString  := "DT6"
Local cDesc1   := STR0002 //"Este programa ira imprimir o simulado composicao"
Local cDesc2   := STR0003 //"por faixa."
Local cDesc3   := ""
Local Tamanho  := "G"

Private nLastKey  := 0     
Private cNomeProg := "TMSR512"
Private Li        := 80
Private m_pag     := 1
Private lEnd      := .F.
Private cPerg     := "TMR512"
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
PutHelp("PTMSR51201",{"Esta funcao não pode ser executada","separadamente."},{"This function cannot be executed","separately."},{"Esta función no puede ejecutarse","separadamente."},.F.)
PutHelp("PTMSR51202",{"Não existem registros a serem impressos."},{"No records to be printed."},{"No existen registros para imprimir."},.F.)

If Empty(cAliasTrb)
	Help("",1,"TMSR51201") // "Esta funcao nao pode ser executada separadamente."
	Return .F.
EndIf

If nOpcRel1 == 1 //-- Cliente
	Titulo += " - " + STR0007
ElseIf nOpcRel1 == 2 //-- Filial Negociacao
	Titulo += " - " + STR0008
ElseIf nOpcRel1 == 3 //-- Geral Empresa
	Titulo += " - " + STR0009
EndIf

Titulo += " - " + STR0019

Titulo += STR0020 + Dtoc(dDatIni) + STR0021 + Dtoc(dDatFim)
Titulo += STR0022 + cTabela
Titulo += STR0023 + cTipo
Titulo += STR0024 + cCodPro
Titulo += STR0025 + cServic

RptStatus({|lEnd| TMSR512Imp(@lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1)},Titulo)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR512Imp³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o Relatorio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR512Imp                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR512                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR512Imp(lEnd,WnRel,cString,cNomeProg,Titulo,Tamanho,cAliasTrb,cCodCliTxt,cLojCliTxt,cNomCliTxt,nOpcRel1,lPrint)
Local cAliasQry := ""
Local cQuery    := ""
Local cCodCli   := ""
Local cLojCli   := ""
Local cFilNeg   := ""
Local cCodCmp   := ""
Local cNomCmp   := ""
Local cGrpCmp   := ""
Local aAreaSM0  := SM0->(GetArea())
Local nValWrk   := 0
Local nPosCmp   := 0
Local nCont1    := 0
Local nCont2    := 0
Local nseek     := 0
Local lRet      := .T.
Local aTotCli   := {}
Local aTotFil   := {}
Local aTotGer   := {}
Local aTotWrk   := {}

Default lPrint  := .T.

//-- Query dos Registros
cAliasQry := GetNextAlias()

cQuery    := "SELECT FILDOC,DOC,SERIE,TIPFRE,VALANT1,VALANT2,VALANT3,VALANT4,VALANT5,VALANT6,VALANT7,"
cQuery    += "VALATU1,VALATU2,VALATU3,VALATU4,VALATU5,VALATU6,VALATU7,PESO,PESOM3,PESCOB,VALMER,"
cQuery    += "DUY_EST,DUY_DESCRI,CLIENTE,LOJA,FILNEG,FILDES,VALATE,QTDVOL,TIPTRA"

cQuery    += "  FROM " + cAliasTrb + " TRB"

cQuery    += "  JOIN " + RetSqlName("DUY") + " DUY "
cQuery    += "    ON DUY_FILIAL     = '" + xFilial("DUY") + "'"
cQuery    += "   AND DUY_GRPVEN     = CDRCAL"
cQuery    += "   AND DUY.D_E_L_E_T_ = ' '"

cQuery    += " WHERE TRB.VALATE > 0"

cQuery    += " ORDER BY FILNEG,CLIENTE,LOJA,VALATE,FILDOC,DOC,SERIE"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)	

//Tratamento para o Release 4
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

If (cAliasQry)->(Eof())
	Help("",1,"TMSR51202") //-- "Nao existem registros a serem impressos."
	Return .F.
EndIf

// Simulado Composicao por Faixa
//          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                                         -Perc-                                                                                                                                          --Perc--  -----Valor------ --Perc--
//Faixa Ate- --Vlr Mercadoria-- -Qt Docs-- -Part-  ---Peso Real---  -Frete Peso--  -Frete Valor-  ----Taxas----  -----TGR-----  ---Pedagio---  ---Suframa---  ---Outros----  ----Total---- --Part--  ---Acumulado---- --Acum--
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//            Cliente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA   ORIGINAL
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//  TOTAL    999.999.999.999,99 99.999.999         999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999           9.999.999.999,99
//
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                                         -Perc-                                                                                                                                          --Perc--  -----Valor------ --Perc--
//Faixa Ate- --Vlr Mercadoria-- -Qt Docs-- -Part-  ---Peso Real---  -Frete Peso--  -Frete Valor-  ----Taxas----  -----TGR-----  ---Pedagio---  ---Suframa---  ---Outros----  ----Total---- --Part--  ---Acumulado---- --Acum--
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//            Cliente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA   ORIGINAL
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999 9999,99%  9.999.999.999,99 9999,99%
//  TOTAL    999.999.999.999,99 99.999.999         999.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999  9.999.999.999           9.999.999.999,99
//
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//                                         -Perc-                                                                                                                               ORIGINAL x                RECALCULO x
//Faixa Ate- --Vlr Mercadoria-- -Qt Docs-- -Part-  ---Peso Real---  -Frete Peso--  -Frete Valor-  ----Taxas----  -----TGR-----  ---Pedagio---  ---Suframa---  ---Outros----      RECALCULO                   ORIGINAL
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
//
//            Cliente : 99999999 9999 AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA   VARIACAO
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%                 99.999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%                 99.999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%                 99.999,99%
//999.999,99 999.999.999.999,99 99.999.999 999,9%  999.999.999.999     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%                 99.999,99%
//  TOTAL    999.999.999.999,99 99.999.999         999.999.999.999     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%     99.999,99%                 99.999,99%

//-- Inicializa totalizadores
Aadd(aTotGer,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})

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
		cNomCmp += Iif (Len(AllTrim(DT3->DT3_DESCRI)) > 13,Left(DT3->DT3_DESCRI,13),Padc(AllTrim(DT3->DT3_DESCRI),13,"-")) + "  "
	EndIf
EndDo
If !Empty(cGrpCmp)
	DT3->(DbSetOrder(1))
	DT3->(MsSeek(xFilial('DT3') + cGrpCmp))
	cNomCmp += Iif (Len(AllTrim(DT3->DT3_DESCRI)) > 13,Left(DT3->DT3_DESCRI,13),Padc(AllTrim(DT3->DT3_DESCRI),13,"-")) + "  "
EndIf

//-- Relatorio		
While ((cAliasQry)->(!Eof()) .And. !lEnd) //-- Fim de Arquivo
	aTotFil := {}
	Aadd(aTotFil,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
	cFilNeg := (cAliasQry)->FILNEG
	While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->FILNEG == cFilNeg //-- Quebra de Filial de Negociacao
		aTotCli := {}
		Aadd(aTotCli,{0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
		cCodCli := (cAliasQry)->CLIENTE
		cLojCli := (cAliasQry)->LOJA
		While ((cAliasQry)->(!Eof()) .And. !lEnd) .And. (cAliasQry)->(FILNEG + CLIENTE + LOJA) == cFilNeg + cCodCli + cLojCli //-- Quebra de Cliente
			//-- Acumula para as faixas de peso do Cliente
			nSeek := Ascan(aTotCli,{|x| x[1] == (cAliasQry)->VALATE})
			If nSeek == 0
				Aadd(aTotCli,{(cAliasQry)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotCli)
			EndIf
			aTotCli[nSeek,2]  += (cAliasQry)->VALMER
			aTotCli[nSeek,3]  += 1
			aTotCli[nSeek,4]  += (cAliasQry)->PESO
			aTotCli[nSeek,5]  += (cAliasQry)->VALANT1
			aTotCli[nSeek,6]  += (cAliasQry)->VALANT2
			aTotCli[nSeek,7]  += (cAliasQry)->VALANT3
			aTotCli[nSeek,8]  += (cAliasQry)->VALANT4
			aTotCli[nSeek,9]  += (cAliasQry)->VALANT5
			aTotCli[nSeek,10] += (cAliasQry)->VALANT6
			aTotCli[nSeek,11] += (cAliasQry)->VALANT7
			aTotCli[nSeek,12] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										  (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										  (cAliasQry)->VALANT7)
			aTotCli[nSeek,14] += (cAliasQry)->VALATU1
			aTotCli[nSeek,15] += (cAliasQry)->VALATU2
			aTotCli[nSeek,16] += (cAliasQry)->VALATU3
			aTotCli[nSeek,17] += (cAliasQry)->VALATU4
			aTotCli[nSeek,18] += (cAliasQry)->VALATU5
			aTotCli[nSeek,19] += (cAliasQry)->VALATU6
			aTotCli[nSeek,20] += (cAliasQry)->VALATU7
			aTotCli[nSeek,21] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
										  (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
										  (cAliasQry)->VALATU7)
			//-- Acumula para as faixas de peso da Filial Negociacao
			nSeek := Ascan(aTotFil,{|x| x[1] == (cAliasQry)->VALATE})
			If nSeek == 0
				Aadd(aTotFil,{(cAliasQry)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotFil)
			EndIf
			aTotFil[nSeek,2]  += (cAliasQry)->VALMER
			aTotFil[nSeek,3]  += 1
			aTotFil[nSeek,4]  += (cAliasQry)->PESO
			aTotFil[nSeek,5]  += (cAliasQry)->VALANT1
			aTotFil[nSeek,6]  += (cAliasQry)->VALANT2
			aTotFil[nSeek,7]  += (cAliasQry)->VALANT3
			aTotFil[nSeek,8]  += (cAliasQry)->VALANT4
			aTotFil[nSeek,9]  += (cAliasQry)->VALANT5
			aTotFil[nSeek,10] += (cAliasQry)->VALANT6
			aTotFil[nSeek,11] += (cAliasQry)->VALANT7
			aTotFil[nSeek,12] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										  (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										  (cAliasQry)->VALANT7)
			aTotFil[nSeek,14] += (cAliasQry)->VALATU1
			aTotFil[nSeek,15] += (cAliasQry)->VALATU2
			aTotFil[nSeek,16] += (cAliasQry)->VALATU3
			aTotFil[nSeek,17] += (cAliasQry)->VALATU4
			aTotFil[nSeek,18] += (cAliasQry)->VALATU5
			aTotFil[nSeek,19] += (cAliasQry)->VALATU6
			aTotFil[nSeek,20] += (cAliasQry)->VALATU7
			aTotFil[nSeek,21] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
										  (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
										  (cAliasQry)->VALATU7)
			//-- Acumula para as faixas de peso do Geral Empresa
			nSeek := Ascan(aTotGer,{|x| x[1] == (cAliasQry)->VALATE})
			If nSeek == 0
				Aadd(aTotGer,{(cAliasQry)->VALATE,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
				nSeek := Len(aTotGer)
			EndIf
			aTotGer[nSeek,2]  += (cAliasQry)->VALMER
			aTotGer[nSeek,3]  += 1
			aTotGer[nSeek,4]  += (cAliasQry)->PESO
			aTotGer[nSeek,5]  += (cAliasQry)->VALANT1
			aTotGer[nSeek,6]  += (cAliasQry)->VALANT2
			aTotGer[nSeek,7]  += (cAliasQry)->VALANT3
			aTotGer[nSeek,8]  += (cAliasQry)->VALANT4
			aTotGer[nSeek,9]  += (cAliasQry)->VALANT5
			aTotGer[nSeek,10] += (cAliasQry)->VALANT6
			aTotGer[nSeek,11] += (cAliasQry)->VALANT7
			aTotGer[nSeek,12] += ((cAliasQry)->VALANT1 + (cAliasQry)->VALANT2 + (cAliasQry)->VALANT3 + ;
										  (cAliasQry)->VALANT4 + (cAliasQry)->VALANT5 + (cAliasQry)->VALANT6 + ;
										  (cAliasQry)->VALANT7)
			aTotGer[nSeek,14] += (cAliasQry)->VALATU1
			aTotGer[nSeek,15] += (cAliasQry)->VALATU2
			aTotGer[nSeek,16] += (cAliasQry)->VALATU3
			aTotGer[nSeek,17] += (cAliasQry)->VALATU4
			aTotGer[nSeek,18] += (cAliasQry)->VALATU5
			aTotGer[nSeek,19] += (cAliasQry)->VALATU6
			aTotGer[nSeek,20] += (cAliasQry)->VALATU7
			aTotGer[nSeek,21] += ((cAliasQry)->VALATU1 + (cAliasQry)->VALATU2 + (cAliasQry)->VALATU3 + ;
										  (cAliasQry)->VALATU4 + (cAliasQry)->VALATU5 + (cAliasQry)->VALATU6 + ;
										  (cAliasQry)->VALATU7)
			(cAliasQry)->(DbSkip())
		EndDo
		aTotCli := aSort(aTotCli,,,{ |x,y| x[1] < y[1] })
		If nOpcRel1 == 1 //-- Se tipo de impressao for Cliente
			aTotWrk := aClone(aTotCli)
			TMSR512Sub(1,aTotWrk,cCodCli,cNomCmp,Titulo,Tamanho,cCodCliTxt,cLojCliTxt,cNomCliTxt)
		EndIf
	EndDo
	aTotFil := aSort(aTotFil,,,{ |x,y| x[1] < y[1] })
	If nOpcRel1 == 1 .Or. nOpcRel1 == 2 //-- Se tipo de impressao for Cliente ou Filial Negociacao
		aTotWrk := aClone(aTotFil)
		TMSR512Sub(2,aTotWrk,cFilNeg,cNomCmp,Titulo,Tamanho,cCodCliTxt,cLojCliTxt,cNomCliTxt)
	EndIf
EndDo

aTotGer := aSort(aTotGer,,,{ |x,y| x[1] < y[1] })
aTotWrk := aClone(aTotGer)
TMSR512Sub(3,aTotWrk,"",cNomCmp,Titulo,Tamanho,cCodCliTxt,cLojCliTxt,cNomCliTxt)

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
±±³Fun‡…o    ³TMSR512Sub³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os Sub-Totais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR512Sub                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR512                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR512Sub(nAcao,aTotWrk,cChave,cNomCmp,Titulo,Tamanho,cCodCliTxt,cLojCliTxt,cNomCliTxt)
Local nCont1  := 0
Local nCont2  := 0
Local nPesCli := 0
Local nFreCli := 0
Local nDocCli := 0
Local nAcuCli := 0

Default nAcao   := 1
Default aTotWrk := {}
Default cChave  := ""
Default cNomCmp := ""
Default Titulo  := STR0001
Default Tamanho := "G"

//-- Apura o total de totas as faixas de peso
For nCont1 := 2 To Len(aTotWrk)
	For nCont2 := nCont1 To Len(aTotWrk)
		aTotWrk[nCont2,13] += aTotWrk[nCont1,12]
		aTotWrk[nCont2,22] += aTotWrk[nCont1,21]
	Next nCont2
	aTotWrk[1,2]  += aTotWrk[nCont1,2]
	aTotWrk[1,3]  += aTotWrk[nCont1,3]
	aTotWrk[1,4]  += aTotWrk[nCont1,4]
	aTotWrk[1,5]  += aTotWrk[nCont1,5]
	aTotWrk[1,6]  += aTotWrk[nCont1,6]
	aTotWrk[1,7]  += aTotWrk[nCont1,7]
	aTotWrk[1,8]  += aTotWrk[nCont1,8]
	aTotWrk[1,9]  += aTotWrk[nCont1,9]
	aTotWrk[1,10] += aTotWrk[nCont1,10]
	aTotWrk[1,11] += aTotWrk[nCont1,11]
	aTotWrk[1,12] += aTotWrk[nCont1,12]
	aTotWrk[1,13] := aTotWrk[nCont1,13]
	aTotWrk[1,14] += aTotWrk[nCont1,14]
	aTotWrk[1,15] += aTotWrk[nCont1,15]
	aTotWrk[1,16] += aTotWrk[nCont1,16]
	aTotWrk[1,17] += aTotWrk[nCont1,17]
	aTotWrk[1,18] += aTotWrk[nCont1,18]
	aTotWrk[1,19] += aTotWrk[nCont1,19]
	aTotWrk[1,20] += aTotWrk[nCont1,20]
	aTotWrk[1,21] += aTotWrk[nCont1,21]
	aTotWrk[1,22] := aTotWrk[nCont1,22]
Next nCont1

Cabec1 := STR0010
Cabec2 := STR0012+cNomCmp+STR0013

Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
TMSR512Hea(nAcao,1,cChave,cCodCliTxt,cLojCliTxt,cNomCliTxt)

For nCont1 := 1 To Len(aTotWrk)
	If nCont1 == 1
		nDocCli := aTotWrk[nCont1,3]
		nPesCli := aTotWrk[nCont1,4]
		nFreCli := aTotWrk[nCont1,12]
		nAcuCli := aTotWrk[nCont1,13]
	Else
		If Li > 60
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		If aTotWrk[nCont1,1] > 999999.99
			@ Li,000 PSAY 999999.99 Picture "@E 999,999.99"
		Else
			@ Li,000 PSAY aTotWrk[nCont1,1] Picture "@E 999,999.99"
		EndIf
		@ Li,011 PSAY aTotWrk[nCont1,2] Picture "@E 999,999,999,999.99"
		@ Li,030 PSAY aTotWrk[nCont1,3] Picture "@E 99,999,999"
		nValWrk := Round(((aTotWrk[nCont1,3] * 100) / nDocCli),1)
		@ Li,041 PSAY nValWrk Picture "@E 999.9%"
		@ Li,049 PSAY Int(aTotWrk[nCont1,4]) Picture "@E 999,999,999,999"
		@ Li,066 PSAY Int(aTotWrk[nCont1,5]) Picture "@E 9,999,999,999"
		@ Li,081 PSAY Int(aTotWrk[nCont1,6]) Picture "@E 9,999,999,999"
		@ Li,096 PSAY Int(aTotWrk[nCont1,7]) Picture "@E 9,999,999,999"
		@ Li,111 PSAY Int(aTotWrk[nCont1,8]) Picture "@E 9,999,999,999"
		@ Li,126 PSAY Int(aTotWrk[nCont1,9]) Picture "@E 9,999,999,999"
		@ Li,141 PSAY Int(aTotWrk[nCont1,10]) Picture "@E 9,999,999,999"
		@ Li,156 PSAY Int(aTotWrk[nCont1,11]) Picture "@E 9,999,999,999"
		@ Li,171 PSAY Int(aTotWrk[nCont1,12]) Picture "@E 9,999,999,999"
		nValWrk := Round(((aTotWrk[nCont1,12] * 100) / nFreCli),1)
		@ Li,185 PSAY nValWrk Picture "@E 9,999.9%"
		@ Li,195 PSAY aTotWrk[nCont1,13] Picture "@E 9,999,999,999.99"
		nValWrk := Round(((aTotWrk[nCont1,13] * 100) / nAcuCli),1)
		@ Li,212 PSAY nValWrk Picture "@E 9,999.9%"
		Li ++
	EndIf
Next nCont1
@ Li,002 PSAY STR0018 //-- TOTAL
@ Li,011 PSAY aTotWrk[1,2] Picture "@E 999,999,999,999.99"
@ Li,030 PSAY aTotWrk[1,3] Picture "@E 99,999,999"
@ Li,049 PSAY Int(aTotWrk[1,4]) Picture "@E 999,999,999,999"
@ Li,066 PSAY Int(aTotWrk[1,5]) Picture "@E 9,999,999,999"
@ Li,081 PSAY Int(aTotWrk[1,6]) Picture "@E 9,999,999,999"
@ Li,096 PSAY Int(aTotWrk[1,7]) Picture "@E 9,999,999,999"
@ Li,111 PSAY Int(aTotWrk[1,8]) Picture "@E 9,999,999,999"
@ Li,126 PSAY Int(aTotWrk[1,9]) Picture "@E 9,999,999,999"
@ Li,141 PSAY Int(aTotWrk[1,10]) Picture "@E 9,999,999,999"
@ Li,156 PSAY Int(aTotWrk[1,11]) Picture "@E 9,999,999,999"
@ Li,171 PSAY Int(aTotWrk[1,12]) Picture "@E 9,999,999,999"
@ Li,195 PSAY aTotWrk[1,13] Picture "@E 9,999,999,999.99"
Li ++
If Li <= 60
	Li ++
EndIf

If Li > 54
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
@ Li,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
@ Li,000 PSAY Cabec1
Li ++
@ Li,000 PSAY Cabec2
Li ++
@ Li,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
Li ++
TMSR512Hea(nAcao,2,cChave,cCodCliTxt,cLojCliTxt,cNomCliTxt)

For nCont1 := 1 To Len(aTotWrk)
	If nCont1 == 1
		nDocCli := aTotWrk[nCont1,3]
		nPesCli := aTotWrk[nCont1,4]
		nFreCli := aTotWrk[nCont1,21]
		nAcuCli := aTotWrk[nCont1,22]
	Else
		If Li > 60
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		If aTotWrk[nCont1,1] > 999999.99
			@ Li,000 PSAY 999999.99 Picture "@E 999,999.99"
		Else
			@ Li,000 PSAY aTotWrk[nCont1,1] Picture "@E 999,999.99"
		EndIf
		@ Li,011 PSAY aTotWrk[nCont1,2] Picture "@E 999,999,999,999.99"
		@ Li,030 PSAY aTotWrk[nCont1,3] Picture "@E 99,999,999"
		nValWrk := Round(((aTotWrk[nCont1,3] * 100) / nDocCli),1)
		@ Li,041 PSAY nValWrk Picture "@E 999.9%"
		@ Li,049 PSAY Int(aTotWrk[nCont1,4]) Picture "@E 999,999,999,999"
		@ Li,066 PSAY Int(aTotWrk[nCont1,14]) Picture "@E 9,999,999,999"
		@ Li,081 PSAY Int(aTotWrk[nCont1,15]) Picture "@E 9,999,999,999"
		@ Li,096 PSAY Int(aTotWrk[nCont1,16]) Picture "@E 9,999,999,999"
		@ Li,111 PSAY Int(aTotWrk[nCont1,17]) Picture "@E 9,999,999,999"
		@ Li,126 PSAY Int(aTotWrk[nCont1,18]) Picture "@E 9,999,999,999"
		@ Li,141 PSAY Int(aTotWrk[nCont1,19]) Picture "@E 9,999,999,999"
		@ Li,156 PSAY Int(aTotWrk[nCont1,20]) Picture "@E 9,999,999,999"
		@ Li,171 PSAY Int(aTotWrk[nCont1,21]) Picture "@E 9,999,999,999"
		nValWrk := Round(((aTotWrk[nCont1,21] * 100) / nFreCli),1)
		@ Li,185 PSAY nValWrk Picture "@E 9,999.9%"
		@ Li,195 PSAY aTotWrk[nCont1,22] Picture "@E 9,999,999,999.99"
		nValWrk := Round(((aTotWrk[nCont1,22] * 100) / nAcuCli),1)
		@ Li,212 PSAY nValWrk Picture "@E 9,999.9%"
		Li ++
	EndIf
Next nCont1
@ Li,002 PSAY STR0018 //-- TOTAL
@ Li,011 PSAY aTotWrk[1,2] Picture "@E 999,999,999,999.99"
@ Li,030 PSAY aTotWrk[1,3] Picture "@E 99,999,999"
@ Li,049 PSAY Int(aTotWrk[1,4]) Picture "@E 999,999,999,999"
@ Li,066 PSAY Int(aTotWrk[1,14]) Picture "@E 9,999,999,999"
@ Li,081 PSAY Int(aTotWrk[1,15]) Picture "@E 9,999,999,999"
@ Li,096 PSAY Int(aTotWrk[1,16]) Picture "@E 9,999,999,999"
@ Li,111 PSAY Int(aTotWrk[1,17]) Picture "@E 9,999,999,999"
@ Li,126 PSAY Int(aTotWrk[1,18]) Picture "@E 9,999,999,999"
@ Li,141 PSAY Int(aTotWrk[1,19]) Picture "@E 9,999,999,999"
@ Li,156 PSAY Int(aTotWrk[1,20]) Picture "@E 9,999,999,999"
@ Li,171 PSAY Int(aTotWrk[1,21]) Picture "@E 9,999,999,999"
@ Li,195 PSAY aTotWrk[1,22] Picture "@E 9,999,999,999.99"
Li ++
If Li <= 60
	Li ++
EndIf

Cabec1 := STR0011
Cabec2 := STR0012+cNomCmp+STR0014

If Li > 54
	Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
EndIf
@ Li,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
@ Li,000 PSAY Cabec1
Li ++
@ Li,000 PSAY Cabec2
Li ++
@ Li,000 PSAY "----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
Li ++
Li ++
TMSR512Hea(nAcao,3,cChave,cCodCliTxt,cLojCliTxt,cNomCliTxt)

For nCont1 := 1 To Len(aTotWrk)
	If nCont1 == 1
		nDocCli := aTotWrk[nCont1,3]
		nPesCli := aTotWrk[nCont1,4]
	Else
		If Li > 60
			Cabec(Titulo,Cabec1,Cabec2,cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		If aTotWrk[nCont1,1] > 999999.99
			@ Li,000 PSAY 999999.99 Picture "@E 999,999.99"
		Else
			@ Li,000 PSAY aTotWrk[nCont1,1] Picture "@E 999,999.99"
		EndIf
		@ Li,011 PSAY aTotWrk[nCont1,2] Picture "@E 999,999,999,999.99"
		@ Li,030 PSAY aTotWrk[nCont1,3] Picture "@E 99,999,999"
		nValWrk := Round(((aTotWrk[nCont1,3] * 100) / nDocCli),1)
		@ Li,041 PSAY nValWrk Picture "@E 999.9%"
		@ Li,049 PSAY Int(aTotWrk[nCont1,4]) Picture "@E 999,999,999,999"
		nValWrk := TMSR510Var(aTotWrk[nCont1,14],aTotWrk[nCont1,5],1)
		@ Li,069 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,15],aTotWrk[nCont1,6],1)
		@ Li,084 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,16],aTotWrk[nCont1,7],1)
		@ Li,099 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,17],aTotWrk[nCont1,8],1)
		@ Li,114 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,18],aTotWrk[nCont1,9],1)
		@ Li,129 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,19],aTotWrk[nCont1,10],1)
		@ Li,144 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,20],aTotWrk[nCont1,11],1)
		@ Li,159 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,21],aTotWrk[nCont1,12],1)
		@ Li,174 PSAY nValWrk Picture "@E 99,999.99%"
		nValWrk := TMSR510Var(aTotWrk[nCont1,12],aTotWrk[nCont1,21],1)
		@ Li,201 PSAY nValWrk Picture "@E 99,999.99%"
		Li ++
	EndIf
Next nCont1
@ Li,002 PSAY STR0018 //-- TOTAL
@ Li,011 PSAY aTotWrk[1,2] Picture "@E 999,999,999,999.99"
@ Li,030 PSAY aTotWrk[1,3] Picture "@E 99,999,999"
@ Li,049 PSAY Int(aTotWrk[1,4]) Picture "@E 999,999,999,999"
nValWrk := TMSR510Var(aTotWrk[1,14],aTotWrk[1,5],1)
@ Li,069 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,15],aTotWrk[1,6],1)
@ Li,084 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,16],aTotWrk[1,7],1)
@ Li,099 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,17],aTotWrk[1,8],1)
@ Li,114 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,18],aTotWrk[1,9],1)
@ Li,129 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,19],aTotWrk[1,10],1)
@ Li,144 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,20],aTotWrk[1,11],1)
@ Li,159 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,21],aTotWrk[1,12],1)
@ Li,174 PSAY nValWrk Picture "@E 99,999.99%"
nValWrk := TMSR510Var(aTotWrk[1,12],aTotWrk[1,21],1)
@ Li,201 PSAY nValWrk Picture "@E 99,999.99%"
Li ++

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSR512Hea³ Autor ³Valdemar Roberto       ³ Data ³02.09.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime os Sub-Headers                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSR512Hea                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSR512                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSR512Hea(nAcao,nTipo,cChave,cCodCliTxt,cLojCliTxt,cNomCliTxt)

Default nAcao  := 1
Default nTipo  := 1
Default cChave := ""

If nAcao == 1 //-- Cliente
	@ Li,014 PSAY STR0007 //-- Cliente
	@ Li,022 PSAY ":"
	If Empty(cCodCliTxt)
		SA1->(DbSetOrder(1))
		SA1->(MsSeek(xFilial("SA1") + cChave))
		@ Li,024 PSAY SA1->A1_COD
		@ Li,033 PSAY SA1->A1_LOJA
		@ Li,038 PSAY SA1->A1_NOME
	Else
		@ Li,024 PSAY cCodCliTxt
		@ Li,033 PSAY cLojCliTxt
		@ Li,038 PSAY cNomCliTxt
	EndIf
	If nTipo == 1 //-- ORIGINAL
		@ Li,079 PSAY STR0015
	ElseIf nTipo == 2 //-- RECALCULO
		@ Li,079 PSAY STR0016
	Else //-- VARIACAO
		@ Li,079 PSAY STR0017
	EndIf
	Li ++
ElseIf nAcao == 2 //-- Filial Negociacao
	SM0->(DbSetOrder(1))
	SM0->(MsSeek(cEmpAnt + cChave))
	@ Li,012 PSAY STR0008
	@ Li,030 PSAY ":"
	@ Li,032 PSAY SM0->M0_CODFIL
	@ Li,035 PSAY SM0->M0_CIDENT
	@ Li,076 PSAY SM0->M0_ESTENT
	If nTipo == 1 //-- ORIGINAL
		@ Li,081 PSAY STR0015
	ElseIf nTipo == 2 //-- RECALCULO
		@ Li,081 PSAY STR0016
	Else //-- VARIACAO
		@ Li,081 PSAY STR0017
	EndIf
	Li ++
Else //-- Geral Empresa
	@ Li,012 PSAY STR0009
	If nTipo == 1 //-- ORIGINAL
		@ Li,028 PSAY STR0015
	ElseIf nTipo == 2 //-- RECALCULO
		@ Li,028 PSAY STR0016
	Else //-- VARIACAO
		@ Li,028 PSAY STR0017
	EndIf
	Li ++
Endif

Return

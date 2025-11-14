#INCLUDE "PROTHEUS.CH"

User Function PLSEXPPAD()
Local aCampos := {}
Local cSql := ""
Local cArq := "ARQBD7"
Local nI
Local cMes
Local cAno

CriaSx1()

If !Pergunte("IMPBD7")
   Return
EndIf

cMes := MV_PAR01
cAno := MV_PAR02

aadd(aCampos,"BD7_CODOPE")
aadd(aCampos,"BD7_CODLDP")
aadd(aCampos,"BD7_CODPEG")
aadd(aCampos,"BD7_NUMERO")
aadd(aCampos,"BD7_SEQUEN")
aadd(aCampos,"BD7_CODPRO")
aadd(aCampos,"BD6_DESPRO")
aadd(aCampos,"BD7_CODRDA")
aadd(aCampos,"BD7_NOMRDA")
aadd(aCampos,"BD7_CODESP")
aadd(aCampos,"BD7_DESESP")
aadd(aCampos,"BD6_REGSOL")
aadd(aCampos,"BD6_NOMSOL")
aadd(aCampos,"BD7_TPGRV")
aadd(aCampos,"BD7_CODUNM")
aadd(aCampos,"BD7_VLRPAG")
aadd(aCampos,"BD7_COEFUT")
aadd(aCampos,"BD7_TIPCOE")
aadd(aCampos,"BD7_REFTDE")
aadd(aCampos,"BD7_UNITDE")
aadd(aCampos,"BD7_VLRGLO")
aadd(aCampos,"BD7_CODPLA")
aadd(aCampos,"BI3_DESCRI")
aadd(aCampos,"BD7_ANOPAG")
aadd(aCampos,"BD7_MESPAG")
aadd(aCampos,"BD7_DATPRO")
aadd(aCampos,"BD7_TIPUSR")
aadd(aCampos,"BD7_MODCOB")
aadd(aCampos,"BD7_NUMIMP")
aadd(aCampos,"BD7_CID")
aadd(aCampos,"BD6_OPEORI")
aadd(aCampos,"BD7_OPEUSR")
aadd(aCampos,"BD7_CODEMP")
aadd(aCampos,"BD7_MATRIC")
aadd(aCampos,"BD7_TIPREG")
aadd(aCampos,"BD6_MATANT")
aadd(aCampos,"BD7_FASE")
aadd(aCampos,"BD7_SITUAC")
aadd(aCampos,"BD7_NUMLOT")
aadd(aCampos,"BD6_TIPGUI")
aadd(aCampos,"BD6_QTDPRO")

cSql += "SELECT BD7010.R_E_C_N_O_ /1000 RECBD7,BD6010.R_E_C_N_O_ /1000 RECBD6,BI3010.R_E_C_N_O_ /1000 RECBI3 "
For nI := 1 to Len(aCampos)
   cSql += ", "+aCampos[nI]
Next

cSql += " FROM BD7010, BD6010, BI3010 "
cSql += "WHERE "
cSql += "BD7_FILIAL = '"+xFilial("BD7")+"' AND "
cSql += "BD7010.D_E_L_E_T_ = '  ' AND "
cSql += "BD7_MESPAG = '"+cMes+"' AND BD7_ANOPAG = '"+cAno+"' AND "
cSql += "BD7_CODOPE = BD6_CODOPE AND "
cSql += "BD7_CODLDP = BD6_CODLDP AND "
cSql += "BD7_CODPEG = BD6_CODPEG AND "
cSql += "BD7_NUMERO = BD6_NUMERO AND "
cSql += "BD7_ORIMOV = BD6_ORIMOV AND "
cSql += "BD7_SEQUEN = BD6_SEQUEN AND "
cSql += "BD6_FILIAL = '"+xFilial("BD6")+"' AND "
cSql += "BD6010.D_E_L_E_T_ = '  ' AND "
cSql += "BI3_FILIAL = '"+xFilial("BI3")+"' AND "
cSql += "BI3_CODINT = BD6_CODOPE AND "
cSql += "BI3_CODIGO = BD6_CODPLA "
cSql += "ORDER BY BD7_FILIAL, BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_SEQUEN, BD7_CODUNM, BD7_NLANC "


PLSQuery(cSQL,"BD7TRB")

DbSelectArea("BD7TRB")
Copy To &cArq via "dbfcdx"
BD7TRB->(DbCloseArea())
MsgStop("Arquivo Copiado. "+cArq+".DBF gerado no SIGAADV")


Return




Static Function CriaSx1()
Local aRegs := {}
Local cPerg := "IMPBD7"
aadd(aRegs,{cPerg,"01","Mes","","","mv_ch1","C", 02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{cPerg,"02","Ano","","","mv_ch2","C", 04,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
PlsVldPerg( aRegs )
Return

#INCLUDE "HSPAHM34.ch"
#include "protheus.ch"
#include "TopConn.ch"
                                                                                  
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHM34  บ Autor ณ Cibele Peria       บ Data ณ  26/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ EXTRATO DO PROFISSIONAL                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHM34()
 Private cCadastro   := OemtoAnsi(STR0001) //"Extrato Medico"
 Private cGA9CodCon  := ""
 Private cE1Prefixo  := ""
 Private cGE0NumExt  := ""
 Private cGE0OpeExt  := ""
 Private cMV_PrefCPH := AllTrim(&(GetMV("MV_PREFCPH")))
 Private aRotina     := { {OemtoAnsi(STR0002), "axPesqui"  , 0, 1}, ; //"Pesquisar"
                   	      {OemtoAnsi(STR0003), "HS_GerM34" , 0, 3}, ; //"Gerar"
                   	      {OemtoAnsi(STR0004), "HS_AvuM34" , 0, 3}, ; //"Avulso"
                   	      {OemtoAnsi(STR0101), "HS_AvuM34" , 0, 4}, ; //"Alterar"
                   	      {OemtoAnsi(STR0086), "HS_PlaM34" , 0, 3}, ; //"Plantao"                   	                        	                         	      
                   	      {OemtoAnsi(STR0005), "HS_DetM34" , 0, 2}, ; //"Detalhar"
                   	      {OemtoAnsi(STR0006), "HS_CPgM34" , 0, 2}, ; //"Contas Pagar"
                   	      {OemtoAnsi(STR0007), "HS_PMiM34" , 0, 2}, ; //"Pagto Minimo"
                   	      {OemtoAnsi(STR0008), "HS_ExtM34" , 0, 2}, ; //"Extrato"
                   	      {OemtoAnsi(STR0009), "HS_ExcM34" , 0, 5} 		} //"Excluir"
                   	      
 DBSelectArea("GDX")
 DbSetOrder(3)  
 mBrowse(06, 01, 22, 75, "GDX")

Return(Nil)

//////////////////////////////////////////////////////////////////////////////////
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | HS_GerM34บ Autor ณ Cibele Peria       บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera Extratos                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_GerM34(cAlias, nReg, nOpc)
 Local cChave    := ""
 Local cCond     := ""
 Local cLstCpo   := ""
 Local cElimina  := ""
 Local cDespesas := ""
 Local aCampos   := {}
 Local cSQL      := "" 
 Local cSelect   := ""
 Local cFrom     := ""
 Local cWhere    := ""
 Local aValMin   := FS_ValMin()

 Private cCodCon_De  := ""
 Private cCodCon_Ate := "" 
 Private dDatAte_De  := ""
 Private dDatAte_Ate := ""
 Private cCodPre_De  := ""
 Private cCodPre_Ate := ""
 Private cCodCRM_De  := ""
 Private cCodCRM_Ate := ""
 Private cCodLoc_De  := ""
 Private cCodLoc_Ate := ""
 Private cRegGer     := ""
 Private cCodCRM     := ""
 Private cNrExtM_De  := ""
 Private cNrExtM_Ate := ""
 Private oValCre, oValDeb
 Private nValCre     := 0
 Private nValDeb     := 0
 Private lCbG        := .F.
 Private aHeader     := {}
 Private aCols       := {}
 Private nUDes       := 0
 Private aRecNo      := {}
 Private nGE7_CODCRM := 0
 Private nGE7_MARLAN := 0
 Private nGE7_SEQDES := 0
 Private n_VLAPRE    := 0
 Private n_VLREPA    := 0
 Private n_VLGLOS    := 0
 Private nGF7_VLRGLO := 0
 Private nGF7_VLRREC := 0
 Private n_Tipo      := 0
 Private oGE7G
 Private aTela       := {}
 Private aGets       := {}
 Private aGuiasGA9   := ""

 cE1Prefixo := ALLTRIM(GetMV("MV_HSPSERI")) + "/" + ALLTRIM(GetMV("MV_PREFCRH"))                     
 cGE0NumExt := SPACE(LEN(GE0->GE0_NUMEXT))
 cGE0OpeExt := "<>"

 If !Pergunte("HSM34G",.T.)
   Return()
 EndIf
             
 cCodCon_De  := mv_par01
 cCodCon_Ate := mv_par02 
 dDatAte_De  := mv_par03
 dDatAte_Ate := mv_par04
 cCodPre_De  := mv_par05
 cCodPre_Ate := mv_par06
 cCodCRM_De  := mv_par07 
 cCodCRM_Ate := mv_par08
 cNrExtC_De  := mv_par09
 cNrExtC_Ate := mv_par10 
 cRegGer     := mv_par11 
 cNrFatu     := mv_par12
 cCodLoc_De  := mv_par13 //CIBELE CRIEI A PERGUNTA NO DICIONARIO
 cCodLoc_Ate := mv_par14

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montar o aHeader das despesas         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 aCampos := {"GE7_MARLAN", "GCZ_NRFATU", "GE7_DATDES", "GBH_NOME", "GE7_CODDES", "GA7_DESC", "GE7_CODLOC", "GE7_CODCRM", "RA_NOME", "GCZ_REGATE", "GCZ_NRSEQG", "GCZ_NRGUIA", "GE7_SEQDES", "GE7_VALDES", "GE7_VALREP", "GE7_VALGLO"}   
 aHeader := FS_GerHead(aCampos, aHeader)
 nUDes   := len(aCampos)
 
 nGE7_CODCRM := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_CODCRM"})
 nGE7_CODLOC := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_CODLOC"})
 nGE7_MARLAN := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_MARLAN"})
 nGE7_VALREP := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_VALREP"})
 nGF7_VLRREC := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GF7_VLRREC"})
 nGE7_SEQDES := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_SEQDES"})
 n_TIPO      := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "TIPO"})
 n_VLAPRE    := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_VALDES"})
 n_VLREPA    := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_VALREP"})
 n_VLGLOS    := aScan(aHeader, {| aVet | AllTrim(aVet[2]) == "GE7_VALGLO"})
 
 aHeader[n_VLAPRE, 1] := "Vl.Apresent."
 aHeader[n_VLREPA, 1] := "Vl.Repasse"
 aHeader[n_VLGLOS, 1] := "Vl.Glosa"
  
 cSelect := "GE7.GE7_CODLOC QRY_CODLOC, GE7.GE7_MARLAN QRY_MARLAN, GE7.GE7_SEQDES QRY_SEQDES, GE7.GE7_DATDES QRY_DATDES, GBH.GBH_NOME, GE7.GE7_CODDES QRY_CODDES, GA7.GA7_DESC, GE7.GE7_CODCRM QRY_CODCRM, SRA.RA_NOME, GCZ.GCZ_REGATE, GCZ.GCZ_NRSEQG, GCZ.GCZ_NRGUIA, GE7.GE7_CODPRE QRY_CODPRE"
 cFrom := " FROM " + RetSQLName("GF7") + " GF7"
 cFrom += " JOIN " + RetSQLName("GE7") + " GE7 ON GE7.GE7_SEQDES = GF7.GF7_SEQDES AND GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GCZ.GCZ_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GCY") + " GCY ON GCY.GCY_REGATE = GCZ.GCZ_REGATE AND GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GBH") + " GBH ON GBH.GBH_CODPAC = GCZ.GCZ_REGGER AND GBH.GBH_FILIAL = '" + xFilial("GBH") + "' AND GBH.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GE7.GE7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO  = GE7.GE7_CODCRM AND SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*'" 

 cWhere := " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
 cWhere += "   AND GCZ.GCZ_CODCON BETWEEN '" + cCodCon_De + "' AND '" + cCodCon_Ate + "'"
 cWhere += "   AND GE7.GE7_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "'"
 cWhere += "   AND GE7.GE7_CODCRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "'" 
 cWhere += "   AND GE7.GE7_CODLOC BETWEEN '" + cCodLoc_De + "' AND '" + cCodLoc_Ate + "'" 
 cWhere += "   AND GCZ.GCZ_NREXTC BETWEEN '" + cNrExtC_De + "' AND '" + cNrExtC_Ate + "'" 
 cWhere += "   AND GE7.GE7_NREXTM = '" + SPACE(LEN(GE7->GE7_NREXTM)) + "'"
 cWhere += "   AND ((GE7.GE7_PGTMED IN ('1', '2') AND GE0.GE0_STATUS IN ('2', '3')) OR (GE7.GE7_PGTMED = '3' AND GE0.GE0_STATUS = '3'))"
 If !Empty(dDatAte_De) .and. !Empty(dDatAte_Ate)
  cWhere += "   AND GCY.GCY_DATATE BETWEEN '" + DTOS(dDatAte_De) + "' AND '" + DTOS(dDatAte_Ate) + "'"
 ElseIf !Empty(dDatAte_De) .and. Empty(dDatAte_Ate)
  cWhere += "   AND GCY.GCY_DATATE >= '" + DTOS(dDatAte_De) + "'"
 ElseIf Empty(dDatAte_De) .and. !Empty(dDatAte_Ate)  
  cWhere += "   AND GCY.GCY_DATATE <= '" + DTOS(dDatAte_Ate) + "'"
 Endif
 If !Empty(cRegGer)
  cWhere += " AND GBH.GBH_CODPAC = '" + cRegGer + "'"
 Endif
 
 cSQL := "SELECT 'CONTA' AS TIPO, GCZ.GCZ_NRFATU AS FATURA, " + cSelect + ", GF7.GF7_VALAPR AS VLAPRE, GE7.GE7_VALREP AS VLREPAS, GF7.GF7_VLRGLO AS VLGLOSA, GF7.R_E_C_N_O_" 
 cSQL += cFrom
 cSQL += cWhere
 cSQL += " AND GA7.GA7_TIPPRO <> '9'"
 If !Empty(cNrFatu)
  cSQL += " AND GCZ.GCZ_NRFATU = '" + cNrFatu + "'" 
 Endif 
 cSQL += " AND GF7.GF7_NRRECO = '" + SPACE(LEN(GF7->GF7_NRRECO)) + "'"

 cSQL += " UNION "
 cSQL += "SELECT  'RECURSO' AS TIPO, GF0.GF0_NRFATU AS FATURA, " + cSelect + ", GF7.GF7_VLRGLO AS VLAPRE, GF7.GF7_VLRREC AS VLREPAS, 0 AS VLGLOSA, GF7.R_E_C_N_O_"
 cSQL += cFrom
 cSQL += " JOIN " + RetSQLName("GF0") + " GF0 ON GF0.GF0_NUMREC = GF7.GF7_NRRECO"
 cSQL += cWhere
 If !Empty(cNrFatu)
  cSQL += " AND GF0.GF0_NRFATU = '" + cNrFatu + "'" 
 Endif 

 cSelect := STRTRAN(cSelect, "GE7", "GG7")
 cWhere  := STRTRAN(cWhere, "GE7", "GG7")
 cSQL += " UNION "
 cSQL += "SELECT 'PACOTE' AS TIPO, GCZ.GCZ_NRFATU AS FATURA, " + cSelect + "," + HS_FVALDES("GG7") + " AS VLAPRE, GG7.GG7_VALREP AS VLREPAS, 0 AS VLGLOSA, GG7.R_E_C_N_O_" 
 cSQL += " FROM " + RetSQLName("GF7") + " GF7"
 cSQL += " JOIN " + RetSQLName("GG7") + " GG7 ON GG7.GG7_CODPCO = GF7.GF7_CODDES AND GG7.GG7_FILIAL = '" + xFilial("GG7") + "' AND GG7.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GG7.GG7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GCZ.GCZ_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GCY") + " GCY ON GCY.GCY_REGATE = GCZ.GCZ_REGATE AND GCY.GCY_FILIAL = '" + xFilial("GCY") + "' AND GCY.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GBH") + " GBH ON GBH.GBH_CODPAC = GCZ.GCZ_REGGER AND GBH.GBH_FILIAL = '" + xFilial("GBH") + "' AND GBH.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GG7.GG7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO  = GG7.GG7_CODCRM AND SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*'" 
 cSQL += cWhere
 If !Empty(cNrFatu)
  cSQL += " AND GCZ.GCZ_NRFATU = '" + cNrFatu + "'" 
 Endif 
 cSQL += " AND GF7.GF7_NRRECO = '" + SPACE(LEN(GF7->GF7_NRRECO)) + "'"
 
 cSQL += " ORDER BY GA7_DESC, QRY_MARLAN, GBH_NOME "
 
 cSQL :=  ChangeQuery(cSQL)
 TCQUERY cSQL NEW ALIAS "QRY"
 
 DbSelectArea("QRY")
 DbGoTop()

 While !Eof()
 
  If aScan(aValMin, {| aVet | aVet[1]+aVet[2] == QRY->QRY_CODPRE+QRY->QRY_CODLOC }) > 0
   DbSkip()  
   Loop
  Endif
  
  aAdd(aCols, {"LBNO", QRY->TIPO, QRY->FATURA, SUBSTR(QRY->QRY_DATDES,7,2)+"/"+SUBSTR(QRY->QRY_DATDES,5,2)+"/"+SUBSTR(QRY->QRY_DATDES,1,4), QRY->GBH_NOME, QRY->QRY_CODDES, QRY->GA7_DESC, QRY->QRY_CODLOC, QRY->QRY_CODCRM, QRY->RA_NOME, QRY->GCZ_REGATE, QRY->GCZ_NRSEQG, QRY->GCZ_NRGUIA, QRY->QRY_SEQDES, QRY->VLAPRE, QRY->VLREPAS, QRY->VLGLOSA})
  aAdd(aRecNo, QRY->R_E_C_N_O_)

  DbSkip()
 End
 
 If len(aCols) == 0
  HS_MsgInf(STR0012,STR0082,STR0013) //"Tabela de repasse vazia ou nenhum lancamento gerado para a selecao efetuada. Verifique!","Atencao","Extratos"
  DbSelectArea("QRY")
  DbCloseArea()
  Return()
 Endif

 nOpcA := 0
 DEFINE MSDIALOG oDlgG TITLE OemToAnsi(STR0013) From 007,000 to 041 ,085	of oMainWnd   //"Gerar Extrato"

  @ 15,210 CheckBox oCbG Var lCbG Prompt STR0014 SIZE 50, 10 OF oDlgG PIXEL On Click (FS_GMarcaT(lCbG)) //"Marca todos"

  @ 15,004 SAY OemToAnsi(STR0015) OF oDlgG PIXEL COLOR CLR_BLUE //"Credito"
  @ 15,034 MSGET oValCre VAR nValCre PICTURE "@E 999,999,999.99" SIZE 60,10 OF oDlgG PIXEL COLOR CLR_BLUE WHEN .F.                                           

  @ 30,004 SAY OemToAnsi(STR0016) OF oDlgG PIXEL COLOR CLR_RED //"Debito"
  @ 30,034 MSGET oValDeb VAR nValDeb PICTURE "@E 999,999,999.99" SIZE 60,10 OF oDlgG PIXEL COLOR CLR_RED WHEN .F.                                           

  oGE7G := MsGetDados():New(48, 01, 257, 335, nOpc, , ,"",.F.,"GE7_MARLAN",,,len(aCols))
  oGE7G:oBrowse:BlDblClick := {|| FS_GMarca(oGE7G:oBrowse:nAt)} 
  oGe7G:oBrowse:Align := CONTROL_ALIGN_BOTTOM
   
 ACTIVATE MSDIALOG oDlgG CENTERED ON INIT EnchoiceBar(oDlgG, {|| nOpcA := 1, oDlgG:End()}, {|| nOpcA := 0, oDlgG:End()})

 DbSelectArea("QRY")
 DbCloseArea()

 If nOpcA == 1
  FS_GerExt()
  While __lSx8
   ConfirmSx8()
  End
 Else
  While __lSx8
   RollBackSxe()
  End
 Endif
 nOpcA := 0
  
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GMarcaบ Autor ณ Cibele Peria       บ Data ณ  01/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca lancamento do faturamento                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GMarca(nMar)
                         
 aCols[nMar,nGE7_MARLAN] := IIf(aCols[nMar,nGE7_MARLAN] == "LBNO","LBTIK","LBNO")
 If aCols[nMar,nGE7_MARLAN] == "LBNO"
  If ALLTRIM(aCols[nMar, n_Tipo]) == "CONTA"
   nValCre := nValCre - aCols[nMar, n_VLREPA]
   nValDeb := nValDeb - aCols[nMar, n_VLGLOS]   
  Else
   nValCre := nValCre - aCols[nMar, n_VLREPA]
  Endif 
  lCbG := .F.
  oCbG:Refresh()    
 Else
  If ALLTRIM(aCols[nMar, n_Tipo]) = "CONTA"
   nValCre := nValCre + aCols[nMar, n_VLREPA]
   nValDeb := nValDeb + aCols[nMar, n_VLGLOS]
  Else
   nValCre := nValCre + aCols[nMar, n_VLREPA]
  Endif 
 Endif
 oValCre:Refresh()
 oValDeb:Refresh() 
 oGE7G:oBrowse:Refresh()   

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GMarcaบ Autor ณ Cibele Peria       บ Data ณ  01/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca todos os repasses do browse                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GMarcaT(lMar)
 Local cVal := IIF(lMar, "LBTIK", "LBNO"), nForaCols := 0

 nValCre := 0
 nValDeb := 0
 For nForACols := 1 to len(aCols)
  aCols[nForACols,nGE7_MARLAN] := cVal
  If lMar
   If ALLTRIM(aCols[nForACols,n_Tipo]) == "CONTA"
    nValCre := nValCre + aCols[nForACols, n_VLREPA]
    nValDeb := nValDeb + aCols[nForACols, n_VLGLOS]   
   Else
    nValCre := nValCre + aCols[nForACols, n_VLREPA]
   Endif 
  Endif 
 Next
 oValCre:Refresh()
 oValDeb:Refresh() 
 oGE7G:oBrowse:Refresh()   

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GerExtบ Autor ณ Cibele Peria       บ Data ณ  01/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava o extrato                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GerExt()
 Local nFor1 := 0, nFor2 := 0, aCodCRM := {}, aAtualiza := {}, aSeqDes := {}, nPosCRM := 0
 Local cExtCre := "", cExtDeb := "", cNrExtM := ""
 
 For nFor1 := 1 to len(aCols)
  If aCols[nFor1,nGE7_MARLAN] == "LBTIK"
   nPosCRM := aScan(aCodCRM, {| aVet | aVet[1] == aCols[nFor1, nGE7_CODCRM] .AND. aVet[2] == aCols[nFor1, nGE7_CODLOC]})
   If nPosCRM == 0
    aADD(aCodCRM, {aCols[nFor1,nGE7_CODCRM], aCols[nFor1,nGE7_CODLOC], 0, 0 })
    aAdd(aAtualiza, {})
    nPosCRM := len(aCodCRM)
   Endif
   If ALLTRIM(aCols[nFor1,n_Tipo]) == "CONTA"
    aCodCRM[nPosCRM, 3] += aCols[nFor1, n_VLREPA]
    aCodCRM[nPosCRM, 4] += aCols[nFor1, n_VLGLOS]
   Else
    aCodCRM[nPosCRM, 3] += aCols[nFor1,n_VLREPA]
   Endif
   aAdd(aAtualiza[nPosCRM], {aRecNo[nFor1], aCols[nFor1, n_Tipo]})
  Endif 
 Next
 
 If len(aCodCRM) == 0
  HS_MsgInf(STR0017,STR0082,STR0013) //"Pelo menos um lancamento de repasse deve ser selecionado para a geracao do extrato","Atencao","Extratos"
  Return()
 Endif
   
 ProcRegua(len(aCodCRM))
 For nFor1 := 1 to len(aCodCRM)
  IncProc(STR0018 + aCodCRM[nFor1,1] + STR0019) //"Gerando lancamento de extrato "###". Aguarde..."
  
  DbSelectArea("GDX")
  Begin Transaction
   M->GDX_NREXTM := CriaVar("GDX_NREXTM")
   M->GDX_NREXTM := HS_VSxeNum("GDX", "M->GDX_NREXTM", 1)
   cExtCre       := M->GDX_NREXTM 
  
   RecLock("GDX", .T.)
    GDX->GDX_FILIAL := xFilial("GDX")
    GDX->GDX_NREXTM := cExtCre
    GDX->GDX_CODCRM := aCodCRM[nFor1, 1]
    GDX->GDX_CODLOC := aCodCRM[nFor1, 2]
    GDX->GDX_CODPRE := HS_RPreMed(aCodCRM[nFor1, 1],  aCodCRM[nFor1, 2])
    GDX->GDX_DATLAN := dDataBase
    GDX->GDX_TIPLAN := "1"    //Credito	
    GDX->GDX_TIPMOV := "0"    //Gerado
    GDX->GDX_VALLAO := aCodCRM[nFor1, 3]
    GDX->GDX_VALLAN := aCodCRM[nFor1, 3]    
    GDX->GDX_HISLAN := FS_HisLan("P", cNrFatu, IIF(cNrExtC_De==cNrExtC_Ate, cNrExtC_De, ""))
    GDX->GDX_LOGARQ := HS_LogArq()
   MsUnlock()
                       
   If aCodCRM[nFor1,4] > 0
    M->GDX_NREXTM := HS_VSxeNum("GDX", "M->GDX_NREXTM", 1)
    cExtDeb       := M->GDX_NREXTM 

    RecLock("GDX", .T.)
     GDX->GDX_FILIAL := xFilial("GDX")
     GDX->GDX_NREXTM := cExtDeb
     GDX->GDX_CODCRM := aCodCRM[nFor1, 1]
     GDX->GDX_CODLOC := aCodCRM[nFor1, 2]
     GDX->GDX_CODPRE := HS_RPreMed(aCodCRM[nFor1, 1],  aCodCRM[nFor1, 2])
     GDX->GDX_DATLAN := dDataBase
     GDX->GDX_TIPLAN := "0"    //Debito	
     GDX->GDX_TIPMOV := "0"    //Gerado
     GDX->GDX_VALLAO := aCodCRM[nFor1, 4]
     GDX->GDX_VALLAN := aCodCRM[nFor1, 4]     
     GDX->GDX_HISLAN := FS_HisLan("P", cNrFatu, IIF(cNrExtC_De==cNrExtC_Ate, cNrExtC_De, ""))
     GDX->GDX_LOGARQ := HS_LogArq()
    MsUnlock()
   Else
    cExtDeb := ""
   Endif
   
   For nFor2 := 1 to len(aAtualiza[nFor1])
    DbSelectArea("GF7")
    DbSetOrder(1)
    DbGoTo(aAtualiza[nFor1, nFor2, 1])
    If ALLTRIM(aAtualiza[nFor1, nFor2, 2]) == "CONTA"
     DbSelectArea("GE7")
     DbSetOrder(1)
     DbSeek(xFilial("GE7") + GF7->GF7_SEQDES)
     RecLock("GE7", .F.)
      GE7->GE7_NREXTM := cExtCre
     MsUnLock()
     cNrExtM := cExtDeb
    ElseIf ALLTRIM(aAtualiza[nFor1, nFor2, 2]) == "RECURSO"
     cNrExtM := cExtCre
    Else //PACOTE
     DbSelectArea("GG7")
     DbSetOrder(2)//2//SEQDES
     DbGoTo(aAtualiza[nFor1, nFor2, 1])
 	   RecLock("GG7", .F.)
      GG7->GG7_NREXTM := cExtCre   
     MsUnlock()
     cNrExtM := ""
    Endif
    If !Empty(cNrExtM) 
     DbSelectArea("GF7")
    	RecLock("GF7", .F.)
      GF7->GF7_NREXTM := cNrExtM
     MsUnlock()
    Endif 
   Next nFor2
   
   ConfirmSx8()
  End Transaction
  
 Next nFor1

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_HisLanบ Autor ณ Cibele Peria       บ Data ณ  16/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta o historico do lancamento                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_HisLan(cTipHis, cPar01, cPar02)
 Local cAliasOld := Alias()
 Local cHist     := ""
                                 
 If cTipHis == "P"   //Producao
  If !Empty(cPar01)
   cHist := STR0109 + cPar01 + STR0020  //"Titulo"###"Pacientes Diversos"
  ElseIf !Empty(cPar02)
   cHist := STR0021 + cPar02 + STR0020  //"Ext.Conv: "###"/ Pacientes Diversos"
  Else
   cHist := STR0022 + Posicione("GBH", 1, xFilial("GBH")+cRegGer, "GBH_NOME") //"Paciente: "
  Endif
  
 ElseIf cTipHis == "M" //Producao por Pagamento Minimo
  cHist := "PRODUCAO " + Substr(cPar01, 5, 2) + "/" + Substr(cPar01, 1, 4) + "-" + Posicione("GCS", 1, xFilial("GCS")+cPar02, "GCS_NOMLOC")
                        
 ElseIf cTipHis == "PL" //Plantao
  cHist := "PLANTAO " + Substr(cPar01, 5, 2) + "/" + Substr(cPar01, 1, 4)
 Endif  
                 
 DbSelectArea(cAliasOld)
Return(cHist)

/////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_AvuM34 บ Autor ณ PAULO JOSE         บ Data ณ  20/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ DITACAO DE UM LANCAMENTO.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_AvuM34(cAlias, nReg, nOpc)
 Local lRet    := .T.
 Local aHGDX   := {} 
 Local aCGDX   := {}
 Local nUGDX   := 0
 Local aCpoEnchoice  :={}
 Local aCpoEdita     := {}
 Local oEncGcy
 Local nOpcE   := aRotina[nOpc, 4]
 
 Private aTela := {}
 Private aGets := {}
 
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek(cAlias)
 While !Eof() .And. (x3_arquivo == cAlias)

  If cNivel < x3_Nivel
   DbSkip()
   Loop
  Endif
  
  If (nOpCE == 3 .and. X3USO(x3_usado) .and. x3_campo # "GDX_CODCPG") .or. ;
     (nOpCE == 4 .and. (X3USO(x3_usado) .or. x3_campo $ ("GDX_MOTALT/GDX_USUALT/GDX_DATALT/GDX_HORALT")))
   AADD(aCpoEnchoice, x3_campo)
  Endif
  
  DbSkip() 
 End

 RegToMemory(cAlias, (nOpcE==3))

 DEFINE MSDIALOG oDlgGDX TITLE OemToAnsi(STR0023) From 010,010 to 024 ,091 of oMainWnd   //"Lancamento"

  oEncGDX := MsMGet():New(cAlias, nReg, nOpcE,,,, aCpoEnchoice, {015, 001, 098, 320}, , 3,,,, oDlgGDX,,, .F.,, .F.)
   
  nOpcA := 0
 ACTIVATE MSDIALOG oDlgGDX CENTERED ON INIT EnchoiceBar(oDlgGDX, {|| nOpcA := 1, IIf( Obrigatorio(aGets, aTela) .and. HS_VExM34(nOpcE)	, oDlgGDX:End(), nOpcA := 0)}, {|| nOpcA := 0, oDlgGDX:End()})

 If nOpca == 1
  DbSelectArea(cAlias)
  
  If nOpc == 3 //Inclusao
   M->GDX_NREXTM := CriaVar("GDX_NREXTM")
   M->GDX_NREXTM := HS_VSxeNum("GDX", "M->GDX_NREXTM", 1) 
  	RecLock(cAlias, .T.)
    HS_GRVCPO(cAlias)
    GDX->GDX_VALLAO := GDX->GDX_VALLAN
    GDX->GDX_TIPMOV := "1"    
   MsUnlock()
   While __lSx8
    ConfirmSx8() 
   End   
  
  Else //Alteracao
   If M->GDX_VALLAN <> GDX->GDX_VALLAN
   	RecLock(cAlias, .F.)
     GDX->GDX_VALLAN := M->GDX_VALLAN
     GDX->GDX_MOTALT := M->GDX_MOTALT
     GDX->GDX_USUALT := SubStr(cUsuario, 07, 15)
     GDX->GDX_DATALT := dDataBase               
     GDX->GDX_HORALT := Time()
     GDX->GDX_LOGARQ := HS_LogArq()
    MsUnlock()
   Endif 
  
  Endif
  
 Else
  If nOpc == 3
   While __lSx8
    RollBackSx8() 
   End   
  Endif 
 EndIf
																																																																																													   
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VExM34 บ Autor ณ Cibele Peria       บ Data ณ 07/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao da inclusao de um lancamento avulso ou da altera บฑฑ
ฑฑบ          ณ cao do valor.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_VExM34(nOpcE)
 Local lRet := .T.
 
 If M->GDX_VALLAN <= 0
  HS_MsgInf(STR0102,STR0082,STR0026) //"Valor do lancamento invalido para o tipo informado","Atencao","Lancamento Avulso"
  lRet := .F.
 
 ElseIf Empty(M->GDX_MOTALT) .and. nOpcE == 4 //Somente se for alteracao.
  HS_MsgInf(STR0108,STR0082,STR0026) //"Informe o motivo da alteracao do valor do lancamento","Atencao","Lancamento Avulso"
  lRet := .F.
    
 Endif
 
Return(lRet)  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldM34 บ Autor ณ Cibele Peria       บ Data ณ 30/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao da digitacao dos campos                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_VldM34()
 Local cAliasOld := Alias()
 Local lRet      := .T.
 
 If ReadVar() == "M->GDX_CODCRM"
  If Empty(M->GDX_CODCRM)
   HS_MsgInf(STR0036,STR0082,STR0118) //"Informe o codigo do profissional","Atencao" //"Digitacao dos campos"
   lRet := .F.
  Else
   DbSelectArea("GBJ")
   DbSetOrder(1)
   If !DbSeek(xFilial("GBJ") + M->GDX_CODCRM)
    HS_MsgInf(STR0074,STR0082,STR0118) //"Codigo invalido","Atencao" //"Digitacao dos campos"
    lRet := .F.
   Else
    M->GDX_NOMCRM := Posicione("SRA", 11, xFilial("SRA") + M->GDX_CODCRM, "RA_NOME")
    If !Empty(M->GDX_CODLOC)
     M->GDX_CODPRE := HS_RPreMed(M->GDX_CODCRM, M->GDX_CODLOC)
     M->GDX_NOMPRE := Posicione("GAZ", 1, xFilial("GAZ") + M->GDX_CODPRE, "GAZ_FANPRE")
    Endif 
   Endif 
  EndIf
  
 ElseIf ReadVar() == "M->GDX_CODLOC"
  If Empty(M->GDX_CODLOC)
   HS_MsgInf(STR0110,STR0082,STR0118) //"Informe o Codigo do Setor","Atencao" //"Digitacao dos campos"
   lRet := .F.
  Else
   DbSelectArea("GCS")
   DbSetOrder(1)
   If !DbSeek(xFilial("GCS") + M->GDX_CODLOC)
    HS_MsgInf(STR0074,STR0082,STR0118) //"Codigo Invalido","Atencao" //"Digitacao dos campos"
    lRet := .F.
   Else
    If !Empty(M->GDX_CODCRM)
     M->GDX_NOMCRM := Posicione("SRA", 11, xFilial("SRA") + M->GDX_CODCRM, "RA_NOME")
     M->GDX_CODPRE := HS_RPreMed(M->GDX_CODCRM, M->GDX_CODLOC)
     M->GDX_NOMPRE := Posicione("GAZ", 1, xFilial("GAZ")+M->GDX_CODPRE, "GAZ_FANPRE")
    Endif 
   Endif 
  EndIf 
    
 Endif
                                        
 DbSelectArea(cAliasOld)
Return(lRet)

//////////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_PlaM34 บ Autor ณ Cibele Peria       บ Data ณ 31/05/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Geracao dos lancamentos referentes aos plantoes medicos    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_PlaM34(cAlias, nReg, nOpc)
 Local dDatSis     := dDataBase
 Local cHorSis     := Time()
 Local cRefer      := ""
 Local cCodPre_De  := ""
 Local cCodPre_Ate := "" 
 Local cCodCRM_De  := ""
 Local cCodCRM_Ate := "" 
 Local cCodCCU_De  := ""
 Local cCodCCU_Ate := ""
 Local cAnoMes     := ""
 Local cSQL        := ""
 Local cCodPre     := ""
 Local cCodCCU     := "" 
 Local cCodCRM     := ""
 Local lRet        := .T.
 Local cMens       := ""
 Local cMesFech    := ""
 Local cEveDiur    := AllTrim(GetMV("MV_EVEDIUR"))
 Local cEveNotu    := AllTrim(GetMV("MV_EVENOTU")) 
 Local cEveFeri    := AllTrim(GetMV("MV_EVEFERI")) 
 Local nQtHDiur    := 0
 Local nQtHNotu    := 0
 Local nQtHFeri    := 0
 Local aCampos     := {}
 Local cTabela     := ""
 Local cAliasTmp   := ""
 Local cIndTmp     := ""
 Local aTitulos    := {}
 Local aLbTit      := {}
 Local aRetTit     := {}
 Local cTitulo     := ""
 Local nTit        := 0
 Local nPosTit     := 0
 Local cHist       := ""
 Local cVigenc     := ""

 If !Pergunte("HSM34P",.T.)
   Return()
 EndIf
 cRefer      := mv_par01
 cCodPre_De  := mv_par02
 cCodPre_Ate := mv_par03
 cCodCRM_De  := mv_par04
 cCodCRM_Ate := mv_par05
 cCodCCU_De  := mv_par06
 cCodCCU_Ate := mv_par07

 cAnoMes     := Substr(cRefer, 4)+Substr(cRefer, 1, 2)
 cHist       := FS_HisLan("PL", cAnoMes)  

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Selecao dos plantoes                                                         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cSQL := "SELECT GBJ.GBJ_CODPRE, SPC.PC_CC, SPC.PC_MAT, SPC.PC_PD, GBJ.GBJ_CRM, SPC.PC_QUANTC, SPC.PC_QUANTI "
 cSQL += "FROM " + RetSQLName("SPC") + " SPC "
 cSQL += "JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_MAT = SPC.PC_MAT "
 cSQL += "JOIN " + RetSQLName("GBJ") + " GBJ ON GBJ.GBJ_CRM = SRA.RA_CODIGO "
 cSQL += "WHERE "
 cSQL += "SPC.PC_FILIAL = '" + xFilial("SPC") + "' AND SPC.D_E_L_E_T_ <> '*' AND "
 cSQL += "SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*' AND " 
 cSQL += "GBJ.GBJ_FILIAL = '" + xFilial("GBJ") + "' AND GBJ.D_E_L_E_T_ <> '*' AND "
 cSQL += "GBJ.GBJ_STATUS = '1' AND "
 cSQL += "SUBSTRING(SPC.PC_DATA, 1, 6) = '" + cAnoMes + "' AND "
 cSQL += "GBJ.GBJ_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "' AND "
 cSQL += "GBJ.GBJ_CRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "' AND " 
 cSQL += "SPC.PC_CC BETWEEN '" + cCodCCU_De + "' AND '" + cCodCCU_Ate + "' "

 cSQL += "ORDER BY GBJ.GBJ_CODPRE, SPC.PC_CC, SPC.PC_MAT"
 cSQL := ChangeQuery(cSQL)
 DbUseArea(.T., "TOPCONN", TcGenQry(,,cSQL), "QRY", .F., .F.)
 DbSelectArea("QRY")
 DbGoTop()
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Geracao do arquivo temporario com os lancamentos medicos                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 aAdd(aCampos, {"CODPRE", "C", LEN(GBJ->GBJ_CODPRE), 0} )
 aAdd(aCampos, {"CODCCU", "C", LEN(GCS->GCS_CODCCU), 0} )  
 aAdd(aCampos, {"CODCRM", "C", LEN(GBJ->GBJ_CRM), 0} ) 
 aAdd(aCampos, {"QTHDIU", "N", 10, 2} )
 aAdd(aCampos, {"QTHNOT", "N", 10, 2} )
 aAdd(aCampos, {"QTHFER", "N", 10, 2} )
 aAdd(aCampos, {"VALOR" , "N", 10, 4} )

 cTabela  := CriaTrab(aCampos, .T.)
 cInd     := CriaTrab(Nil    , .F.)
 
 DbUseArea(.T., "DBFCDX", cTabela, "LAN", .F., .F.)
 DbCreateIndex(cInd, "CODPRE + CODCCU + CODCRM", {|| CODPRE + CODCCU + CODCRM})
 DbSelectArea("LAN")
 DbCloseArea()                                        
 
 DbUseArea(.T., "DBFCDX", cTabela, "LAN", .T., .F.)
 DbSetIndex(cInd)
 DbSetOrder(1)

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Processamento dos apontamentos                                               ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 DbSelectArea("QRY")
 While !Eof()
  If QRY->GBJ_CODPRE <> cCodPre .or. QRY->PC_CC <> cCodCCU
   lRet := .T.  
   cVigenc := FS_Max("GEU_VIGENC", "GEU", "GEU_CODPRE = '" + QRY->GBJ_CODPRE + "' AND GEU_CODCTT = '" +  QRY->PC_CC + "' AND GEU_VIGENC <= '" + cAnoMes + "01	'")
   If Empty(cVigenc)
    HS_MsgInf(STR0103 + ; //"Nao foram cadastrados os valores de plantao para o Prestador/C.Custo "
            QRY->GBJ_CODPRE + "/" +  QRY->PC_CC + ;
            STR0104,STR0082,STR0107) //". Processamento interrompido!","Atencao","Plantao Medico"
    DbSelectArea("QRY")
    DbCloseArea()        
    DbSelectArea("LAN")             
    DbCloseArea()
    fErase("LAN")
    Return()
   Endif
   DbSelectArea("GEU")
   DbSetOrder(1)
   DbSeek(xFilial("GEU") + QRY->GBJ_CODPRE + QRY->PC_CC + cVigenc)

   cMesFech := FS_Max("GEX_REFER", "GEX", "GEX_CODPRE = '" + QRY->GBJ_CODPRE + "' AND GEX_CODCCU = '" +  QRY->PC_CC + "'")
   If !Empty(cMesFech) .and. Val(cMesFech) <> Val(FS_MesAnt(cAnoMes))
    lRet := .F.
    HS_MsgInf(STR0105 + ; //"Os plantoes do Prestador/C.Custo "      
            QRY->GBJ_CODPRE + "/" +  QRY->PC_CC + ;
            STR0106 + ; //" nao serao processados devido ao ultimo fechamento ter ocorrido em "      
            Substr(cMesFech, 5, 2) + "/" + Substr(cMesFech, 1, 4),STR0082,STR107) //,"Atencao","Plantao Medico"
   Else
    aAdd(aTitulos, {QRY->GBJ_CODPRE, QRY->PC_CC, 0})      
   Endif          

   cCodPre := QRY->GBJ_CODPRE
   cCodCCU := QRY->PC_CC

  Endif
    
  cCodCRM  := QRY->GBJ_CRM
  nQtHDiur := 0
  nQtHNotu := 0
  nQtHFeri := 0
  
  While !Eof() .and. QRY->GBJ_CODPRE == cCodPre .and. QRY->PC_CC == cCodCCU .and. QRY->GBJ_CRM == cCodCRM

   If lRet
    If QRY->PC_PD $ cEveDiur
     nQtHDiur := SomaHoras(nQtHDiur, IIF(QRY->PC_QUANTI<>0, QRY->PC_QUANTI, QRY->PC_QUANTC))
    ElseIf QRY->PC_PD $ cEveNotu
     nQtHNotu := SomaHoras(nQtHNotu, IIF(QRY->PC_QUANTI<>0, QRY->PC_QUANTI, QRY->PC_QUANTC))  
    ElseIf QRY->PC_PD $ cEveFeri
     nQtHFeri := SomaHoras(nQtHFeri, IIF(QRY->PC_QUANTI<>0, QRY->PC_QUANTI, QRY->PC_QUANTC))
    Endif
   Endif 
     
   DbSelectArea("QRY")
   DbSkip()
  End
  
  If nQtHDiur > 0 .or. nQtHNotu > 0 .or. nQtHFeri > 0
   DbSelectArea("LAN")
   RecLock("LAN", .T.)    
    LAN->CODPRE := cCodPre
    LAN->CODCCU := cCodCCU
    LAN->CODCRM := cCodCRM
    LAN->QTHDIU := nQtHDiur
    LAN->QTHNOT := nQtHNotu
    LAN->QTHFER := nQTHFeri
    LAN->VALOR  := IIF(nQtHDiur==0, 0, FS_ValPlan(nQtHDiur, GEU->GEU_VLRMAT, GEU->GEU_FATORH))
    LAN->VALOR  += IIF(nQtHNotu==0, 0, FS_ValPlan(nQtHNotu, GEU->GEU_VLRNOT, GEU	->GEU_FATORH))
    LAN->VALOR  += IIF(nQtHFeri==0, 0, FS_ValPlan(nQtHFeri, GEU->GEU_VLRFER, GEU->GEU_FATORH))
    aTitulos[len(aTitulos), 3] += LAN->VALOR
   MsUnlock()
  Endif 
                    
  DbSelectArea("QRY")   
 End

 DbSelectArea("QRY")
 DbCloseArea()        

 If len(aTitulos) == 0
  HS_MsgInf(STR0092,STR0082,STR0107) //"Nenhum plantao foi apontado para a selecao efetuada","Atencao","Plantao Medico"
  DbSelectArea("LAN")
  DbCloseArea()
  fErase("LAN")
  Return()
 Endif 
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Preparacao dos titulos a serem gerados                                       ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nTit := 1 to len(aTitulos)
  
  If cCodPre <> aTitulos[nTit, 1]
   dbSelectArea("GAZ")
   dbSetOrder(1)
   dbSeek(xFilial("GAZ")+aTitulos[nTit, 1])
 
   DbSelectArea("SA2")
   DbSetOrder(1)
   DbSeek(xFilial("SA2") + GAZ->GAZ_CODFOR + GAZ->GAZ_LOJA)
   
   cCodPre := aTitulos[nTit, 1]
  Endif
   
  aAdd(aLbTit, {.T.                                  ,; //1 - .t. marcado .f. desmarcado
       Transform(aTitulos[nTit, 3], "@E 999,999.99") ,; //2 - valor do titulo dever ser caractere
       GAZ->GAZ_FANPRE                                ,; //3 - Nome fantasia do prestador - pode ser qualquer texto
       GAZ->GAZ_CODFOR                                ,; //4 - codigo do fornecedor
       GAZ->GAZ_LOJA                                  ,; //5 - loja do fornecedor
       SA2->A2_NATUREZ                                ,; //6 - natureza
       aTitulos[nTit, 1]                              ,; //7 - Codigo do Prestador - a partir do 7 item nao precisam estar no array
       aTitulos[nTit, 2]                              ,; //8 - Codigo do centro de custo
       ""                                             ,; // nao usado
       ""                                             ,; // nao usado
       aTitulos[nTit, 3]})                              // valor do titulo sem formatacao 

 Next nTit
 
 aRetTit := FS_GTitP( aLbTit, STR0107) //, STR0107, cMV_PrefCPH )
 If len(aRetTit) == 0
   DbSelectArea("LAN") 
  DbCloseArea()
  fErase("LAN")
  Return()
 Endif 
  
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Geracao dos lancamentos medicos a partir dos titulos gerados                 ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Begin Transaction 
 For nTit := 1 to len(aLbTit)

  If !aLbTit[nTit, 1]
   Loop
  Endif
             
  cTitulo := FS_GeraTit(aLbTit[nTit], STR0107, cMV_PrefCPH, aRetTit )
  If Empty(cTitulo)
   DisarmTransaction()
   DbSelectArea("LAN")
   DbCloseArea()
   fErase("LAN")
   Return()
  Endif  
   
  cCodPre := aLbTit[nTit, 7] 
  cCodCCU := aLbTit[nTit, 8]

  DbSelectArea("LAN")
  DbSetOrder(1)
  DbSeek(cCodPre + cCodCCU)
  While !Eof() .and. LAN->CODPRE == cCodPre .and. LAN->CODCCU == cCodCCU
  
   DbSelectArea("GDX")
   RecLock("GDX", .T.)
    GDX->GDX_FILIAL := xFilial("GDX")
    GDX->GDX_NREXTM := HS_VSxeNum("GDX", "M->GDX_NREXTM", 1)
    GDX->GDX_CODCRM := LAN->CODCRM
    GDX->GDX_CODPRE := Posicione("GBJ", 1, xFilial("GBJ")+LAN->CODCRM, "GBJ_CODPRE")    
    GDX->GDX_DATLAN := dDatSis
    GDX->GDX_TIPLAN := "1"    //Credito	
    GDX->GDX_TIPMOV := "0"    //Gerado
    GDX->GDX_VALLAO := LAN->VALOR
    GDX->GDX_VALLAN := LAN->VALOR
    GDX->GDX_HISLAN := cHist
    GDX->GDX_CODCPG := cTitulo
    GDX->GDX_LOGARQ := HS_LogArq()
   MsUnlock()                    
   
   DbSelectArea("LAN")
   DbSkip()
  End

  DbSelectArea("GEX")
  Reclock("GEX", .T.)
   GEX->GEX_FILIAL := xFilial("GEX")
   GEX->GEX_CODPRE := cCodPre
   GEX->GEX_CODCCU := cCodCCU
   GEX->GEX_REFER  := cAnoMes
   GEX->GEX_DATFEC := dDatSis
   GEX->GEX_HORFEC := cHorSis
   GEX->GEX_USUFEC := SubStr(cUsuario, 07, 15)
  MsUnlock()
  
 Next nTit
 
 End Transaction
 
 DbSelectArea("LAN")
 DbCloseArea()
 fErase("LAN")

Return()
               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Max    บ Autor ณ Cibele Peria       บ Data ณ 08/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorno o valor MAX                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_Max(cCampo, cAlias, cWhere)
 Local cAliasOld := Alias()
 Local cSQL      := ""
 Local cPref     := PrefixoCpo(cAlias)
 Local cRet      := "" 
 cSQL := "SELECT MAX(" + cCampo + ") AS MAXCPO"
 cSQL += "FROM " + RetSQLName(cAlias) + " "
 cSQL += "WHERE " + cPref + "_FILIAL = '" + xFilial(cAlias) + "' AND D_E_L_E_T_ <> '*' "
 If !Empty(cWhere)
  cSQL += "AND " + cWhere
 Endif 
 cSQL := ChangeQuery(cSQL) 
 DbUseArea(.T., "TOPCONN", TcGenQry(,,cSQL), "MAX", .F., .F.)
 
 DbSelectArea("MAX")
 DbGoTop()

 cRet := IIF(Eof(), "", MAX->MAXCPO)

 DbCloseArea()
 DbSelectArea(cAliasOld)                                             

Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MesAnt บ Autor ณ Cibele Peria       บ Data ณ 02/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o mes anterior ao informado (formato AAAAMM)       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_MesAnt(cAnoMes, nFatorH)
 Local nMes    := Val(Substr(cAnoMes, 5, 2)) - 1
 Local nAno    := Val(Substr(cAnoMes, 1, 4))
 
 If nMes == 0
  nAno := nAno - 1
  nMes := 1
 Endif
 
Return(Str(nAno, 4) + StrZero(nMes, 2))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ValPlanบ Autor ณ Cibele Peria       บ Data ณ 02/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Calcula o valor do plantao, pelo numero de horas           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_ValPlan(nHoras, nVlFHor, nFatorH)
 Local nValor   := 0
 Local nQtFator := 0
 Local nHorDec  := nHoras
 
 If Int(nHoras) > 0 .and. Int(nHoras) >= nFatorH
  nQtFator := Int(nHoras/nFatorH)
  nValor   := nQtFator * nVlFHor
  nHorDec  := fConvHr(nHoras - (nQtFator * nFatorH), "D")  
 Endif
 
 nValor   += (nHorDec * nVlFHor) / nFatorH

Return(nValor)  

//////////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DetM34 บ Autor ณ Cibele Peria       บ Data ณ 03/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Detalhamento do lancamento do extrato para os registros    บฑฑ
ฑฑบ          ณ gerados a partir dos repasses medicos.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_DetM34(cAlias, nReg, nOpc)
 Local cAliasOld := Alias(), cLstCpo := ""
 Local cTitDlg, nToDlg
 Private aHeader := {}, aCols := {}, nUsado := 0
 Private oDlgD, oGE7D, oCodCRM, oNomMed
  
 aCampos := {"GCZ_NRFATU", "GE7_DATDES", "GBH_NOME", "GE7_CODDES", "GA7_DESC", "GE7_CODCRM", "RA_NOME", "GCZ_REGATE", "GCZ_NRSEQG", "GCZ_NRGUIA", "GE7_VALDES", "GE7_SEQDES", "GE7_VALREP"}  //, "GF7_VLRGLO", "GF7_VLRREC"}
 aHeader := FS_GerHead(aCampos, aHeader)
 nUDes   := len(aCampos)
 
 cSelect := "GE7.GE7_SEQDES, GE7.GE7_DATDES, GBH_NOME, GE7.GE7_CODDES, GA7.GA7_DESC, GE7.GE7_CODCRM, SRA.RA_NOME, GCZ.GCZ_REGATE, GCZ.GCZ_NRSEQG, GCZ.GCZ_NRGUIA, GE7.GE7_VALDES, GE7.GE7_VALREP, GE7.GE7_VALDES"
 cFrom := " FROM " + RetSQLName("GF7") + " GF7"
 cFrom += " JOIN " + RetSQLName("GE7") + " GE7 ON GE7.GE7_SEQDES = GF7.GF7_SEQDES AND GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GF7.GF7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("GBH") + " GBH ON GBH.GBH_CODPAC = GCZ.GCZ_REGGER AND GBH.GBH_FILIAL = '" + xFilial("GBH") + "' AND GBH.D_E_L_E_T_ <> '*'"  
 cFrom += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GE7.GE7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
 cFrom += " JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO = GE7.GE7_CODCRM  AND SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*'"
 
 If GDX->GDX_TIPLAN = "0"  //Debito
  cSQL := "SELECT 'GLOSA' AS TIPO, GCZ.GCZ_NRFATU AS FATURA, " + cSelect + ", GF7.GF7_VLRGLO AS VALOR"
  cSQL += cFrom
  cSQL += " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
  cSQL += " AND GF7.GF7_NREXTM = '" + GDX->GDX_NREXTM + "'" 
  cSQL += " ORDER BY 9, 4, 7"
 Else 
  cSQL := "SELECT 'REPASSE' AS TIPO, GCZ.GCZ_NRFATU AS FATURA, " + cSelect + ", GE7.GE7_VALREP AS VALOR"
  cSQL += " FROM " + RetSQLName("GE7") + " GE7"
  cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
  cSQL += " JOIN " + RetSQLName("GBH") + " GBH ON GBH.GBH_CODPAC = GCZ.GCZ_REGGER AND GBH.GBH_FILIAL = '" + xFilial("GBH") + "' AND GBH.D_E_L_E_T_ <> '*'"  
  cSQL += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GE7.GE7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
  cSQL += " JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO = GE7.GE7_CODCRM  AND SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*'"
  cSQL += " WHERE GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
  cSQL += " AND GE7.GE7_NREXTM = '" + GDX->GDX_NREXTM + "'"
  cSQL += " AND GA7.GA7_TIPPRO <> '9'"
  cSQL += " UNION "
  cSQL += "SELECT 'RECUP.' AS TIPO, GF0.GF0_NRFATU AS FATURA, " + cSelect + ", GF7.GF7_VLRREC AS VALOR"
  cSQL += cFrom
  cSQL += " JOIN " + RetSQLName("GF0") + " GF0 ON GF0.GF0_NUMREC = GF7.GF7_NRRECO AND GF0.GF0_FILIAL = '" + xFilial("GF0") + "' AND GF0.D_E_L_E_T_ <> '*'"  
  cSQL += " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
  cSQL += " AND GF7.GF7_NREXTM = '" + GDX->GDX_NREXTM + "'"
  cSQL += " AND GA7.GA7_TIPPRO <> '9'"
  cSelect := STRTRAN(cSelect, "GE7", "GG7")
  cSQL += " UNION "
  cSQL += "SELECT 'PACOTE' AS TIPO, GCZ.GCZ_NRFATU AS FATURA, " + cSelect + ", GG7.GG7_VLRREC AS VALOR"
  cSQL += " FROM " + RetSQLName("GF7") + " GF7"
  cSQL += " JOIN " + RetSQLName("GG7") + " GG7 ON GG7.GG7_CODPCO = GF7.GF7_CODDES AND GG7.GG7_FILIAL = '" + xFilial("GG7") + "' AND GG7.D_E_L_E_T_ <> '*'"
  cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GG7.GG7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
  cSQL += " JOIN " + RetSQLName("GBH") + " GBH ON GBH.GBH_CODPAC = GCZ.GCZ_REGGER AND GBH.GBH_FILIAL = '" + xFilial("GBH") + "' AND GBH.D_E_L_E_T_ <> '*'"  
  cSQL += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GG7.GG7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
  cSQL += " JOIN " + RetSQLName("SRA") + " SRA ON SRA.RA_CODIGO = GG7.GG7_CODCRM  AND SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ <> '*'"
  cSQL += " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
  cSQL += " AND GG7.GG7_NREXTM = '" + GDX->GDX_NREXTM + "'"  
  cSQL += " ORDER BY 9, 4, 7"
 Endif

 cSQL :=  ChangeQuery(cSQL)
 TCQUERY cSQL NEW ALIAS "QRY"
 
 DbSelectArea("QRY")
 DbGoTop()

 If Eof()
  HS_MsgInf(STR0024,STR0082,STR0025) //"Nenhum lancamento de despesa foi selecionado. Verifique!","Atencao","Repasse Medico"
  DbSelectArea("QRY")
  DbCloseArea()
  Return()
 Endif

 While !Eof()
  aAdd(aCols, {QRY->TIPO, QRY->FATURA, SUBSTR(QRY->GE7_DATDES,7,2)+"/"+SUBSTR(QRY->GE7_DATDES,5,2)+"/"+SUBSTR(QRY->GE7_DATDES,1,4), QRY->GBH_NOME, QRY->GE7_CODDES, QRY->GA7_DESC, QRY->GE7_CODCRM, QRY->RA_NOME, QRY->GCZ_REGATE, QRY->GCZ_NRSEQG, QRY->GCZ_NRGUIA, QRY->GE7_VALDES, QRY->GE7_SEQDES, QRY->VALOR}) //GE7_VALREP, QRY->GF7_VLRGLO, QRY->GF7_VLRREC})
  DbSkip()
 End
  
 nOpcA := 0
 cTitDlg := IIF(GDX->GDX_TIPMOV == "0", STR0025, STR0026) //"Lancamento de Repasse Medico"###"Lancamento Avulso"
 nToDlg 	:= IIF(GDX->GDX_TIPMOV == "0", 35, 18)
 DEFINE MSDIALOG oDlgD TITLE OemToAnsi(cTitDlg) From 007,000 to nToDlg,85 of oMainWnd  

  Enchoice("GDX", nReg, nOpc,,,,, {15, 01, 78, 335},,,,,)

  If GDX->GDX_TIPMOV == "0"
   oGE7D := MsGetDados():New(80, 01, 212, 336, nOpc, , ,"",.F.,,,,len(aCols))
  Endif 
   
 ACTIVATE MSDIALOG oDlgD CENTERED ON INIT EnchoiceBar(oDlgD, {|| nOpcA := 0, oDlgD:End()}, {|| nOpcA := 0, oDlgD:End()})
 
 DbSelectArea("QRY")
 DbCloseArea()
 DbSelectArea(cAliasOld)
 
Return()

/////////////////////////////////////////////////////////////////////////////
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_ExcM34 บ Autor ณ Cibele Peria       บ Data ณ 03/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exclusao de um lancamento do extrato                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_ExcM34(cAlias, nReg, nOpc)

 If !Empty(GDX->GDX_CODCPG)
  HS_MsgInf(STR0027,STR0082,STR0119) //"Este lancamento ja foi baixado para o Contas a Pagar. Exclusao nao permitida!","Atencao" //"Exclusao de um lancamento do extrato"
  Return()
 Endif
                    
 If GDX->GDX_TIPMOV == "0" .and. GDX->GDX_TIPLAN = "0"
  HS_MsgInf(STR0028,STR0082,STR0119) //"Lancamento de debito de glosa nao pode ser excluido isoladamente. Verifique!","Atencao" //"Exclusao de um lancamento do extrato"
  Return
 Endif
  
 Begin Transaction
  axDeleta(cAlias, nReg, nOpc, "HS_LibRep()")
 End Transaction 
Return()
                                       
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_LibRep บ Autor ณ Cibele Peria       บ Data ณ 03/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Libera os registro de repasse relacionados ao lancamento   บฑฑ
ฑฑบ          ณ do extrato excluido                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Function HS_LibRep()
 Local cAliasOld := Alias(), aRecNO := {}, aGF7 := {}, nForRec := 0, cNrExtM := "", nRecNo := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Vai pesquisar todas as contas relacionadas ao extrato, liberar estas contas, ณ
//ณ identificar os lancamentos do extrato de glosa de cada conta e liberar estes ณ
//ณ tambem.                                                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 nRecNo := RecNo()
 DbSelectArea("GE7")
 DbSetOrder(5)
 DbSeek(xFilial("GE7") + GDX->GDX_NREXTM)
 ProcRegua(10)
 While !Eof() .and. GE7->GE7_NREXTM == GDX->GDX_NREXTM
  IncProc(STR0029) //"Selecionando lancamentos de repasse. Aguarde..."
  aADD(aRecNO, RecNo())
  DbSkip()
 End
  
 ProcRegua(len(aRecNo))
 For nForRec := 1 to len(aRecNo)
  IncProc(STR0030) //"Liberando lancamento de repasse. Aguarde..."
  DbGoto(aRecNo[nForRec])
  aAdd(aGF7, {GE7->GE7_NREXTC, GE7->GE7_SEQDES} )
  RecLock("GE7", .F.)
   GE7->GE7_NREXTM := SPACE(LEN(GE7->GE7_NREXTM))
  MsUnlock() 
  DbSelectArea("GA7")
  DbSetOrder(1)
  DbSeek(xFilial("GA7") + GE7->GE7_CODDES)
  If GA7->GA7_TIPPRO == "9" //Limpa campo GG7_NREXTM dos Itens do Pacote 
   DbSelectArea("GG7")
   DbSetOrder(1)//1//CODPCO
   DbSeek(xFilial("GG7") + GE7->GE7_CODDES)
   While !Eof() .and. GG7->GG7_FILIAL == xFilial("GG7") .and. GG7->GG7_CODPCO == GE7->GE7_CODDES
    RecLock("GG7", .F.)
     GG7->GG7_NREXTM := SPACE(LEN(GG7->GG7_NREXTM))
  	 MsUnlock()
    DbSkip()
   EndDo	
  EndIf
  DbSelectArea("GE7") 
 Next
 
 DbSelectArea("GF7")
 DbSetOrder(1)
 ProcRegua(len(aRecNo)) 
 For nForRec := 1 to len(aGF7)
  IncProc(STR0031) //"Liberando lancamento de glosa associado. Aguarde..."
  If DbSeek(xFilial("GF7") + aGF7[nForRec, 1] + aGF7[nForRec, 2])
   If !Empty(GF7->GF7_NREXTM)
    cNrExtM := GF7->GF7_NREXTM
    RecLock("GF7", .F.)
     GF7->GF7_NREXTM := SPACE(LEN(GF7->GF7_NREXTM))
    MsUnlock()
    DbSelectArea("GDX")
    DbSetOrder(1)
    DbSeek(xFilial("GDX") + cNrExtM)
    RecLock("GDX")
     DbDelete()
    MsUnLock()  
    DbSelectArea("GF7")
   Endif 
  Endif 
 Next

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Liberar os registros de recursos (valor recuperado),  relacionados ao extra- ณ
//ณ to selecionado para exclusao.                                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 DbSelectArea("GDX")
 DbGoto(nRecNo)
 
 DbSelectArea("GF7")
 DbSetOrder(7)
 DbSeek(xFilial("GF7") + GDX->GDX_NREXTM)
 ProcRegua(10)
 aRecNo := {}
 While !Eof() .and. GF7->GF7_NREXTM == GDX->GDX_NREXTM
  IncProc(STR0032) //"Selecionando lancamentos de recurso(valores recuperados). Aguarde..."
  aADD(aRecNO, RecNo())
  DbSkip()
 End

 ProcRegua(len(aRecNo))
 For nForRec := 1 to len(aRecNo)
  IncProc(STR0033) //"Liberando lancamento de recurso. Aguarde..."
  DbGoto(aRecNo[nForRec])
  RecLock("GF7", .F.)
   GF7->GF7_NREXTM := SPACE(LEN(GF7->GF7_NREXTM))
  MsUnlock() 
 Next 
 
 DbSelectArea("GDX")
 DbGoTo(nRecNo)                     

DbSelectArea(cAliasOld) 
Return()

/////////////////////////////////////////////////////////////////////////////

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | HS_ExtM34บ Autor ณ Gilson da Silva    บ Data ณ 03/02/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera Extratos                                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_ExtM34(cAlias, nReg, nOpc)
 Local cCodCRM  := ""
 Local cDatDeD
 Local cDatDeA
 Local nTitulo  := 0 
 Local cNomMed  := ""
 Local cChave   := ""
 Local cCond    := ""
 Local cLstCpo  := ""
 Local aArea    := GetArea()
 Local nValLan  := 0   
 Local nTotCred := 0
 Local nTotDeb  := 0
 Local nSaldo   := 0    
 Local nCont    := 0

 Private aHeader      := {}
 Private aCols        := {}
 Private nUsado       := 0
 Private nGDX_NREXTM  := 0  
 Private nGDX_TIPLAN  := 0
 Private nGDX_VALLAN  := 0
 Private oGDXG
 Private oDlGdx
                     
 If !Pergunte("HSM34H",.T.)
   Return()
  EndIf
 
 cCodCRM	:= GDX->GDX_CODCRM
 cDatDeD := DTOS(mv_par01)
 cDatDeA := DTOS(mv_par02)
 nTitulo := mv_par03
 
// If !lCtrGera
  If Empty(cDatDeD)
   HS_MsgInf(STR0034,STR0082,STR0013) //"Informe a data inicial do periodo desejado","Atencao"
   Return()
  Endif 
  If Empty(cDatDeA)
   HS_MsgInf(STR0035,STR0082,STR0013) //"Informe a data final do periodo desejado","Atencao"
   Return()
  Endif
        
  If Empty(cCodCRM)
   HS_MsgInf(STR0036,STR0082,STR0013) //"Informe o codigo do medico","Atencao"
  Endif 
// Endif         

 cNomMed := Posicione("SRA", 11, xFilial("SRA") + GDX->GDX_CODCRM, "RA_NOME")
  
 cChave := GDX->GDX_CODCRM

 #IFDEF TOP
 	cCond  := "GDX->GDX_DATLAN >= '" + cDatDeD + "'" 
  cCond  += " .and. GDX->GDX_DATLAN <= '" + cDatDeA + "'" 
 #ELSE                                                                                                      
 	cCond  := "DTOS(GDX->GDX_DATLAN) >= '" + cDatDeD + "'" 
  cCond  += " .and. DTOS(GDX->GDX_DATLAN) <= '" + cDatDeA + "'" 
 #ENDIF 
 cCond  += " .and. GDX->GDX_CODCRM == '" + cCodCRM + "'"
 
 If nTitulo == 1
	 cCond  += " .and. GDX->GDX_CODCPG <> '" + Space(Len(GDX->GDX_CODCPG)) + "'"
	ElseIf nTitulo == 2
	 cCond  += " .and. GDX->GDX_CODCPG == '" + Space(Len(GDX->GDX_CODCPG)) + "'"
	EndIf
	  
 If nTitulo == 2
  cCpoNao  := "GDX_CODCRM/GDX_NOMCRM/GDX_TIPMOV/GDX_HISLAN/GDX_CODCPG"  
 Else
  cCpoNao  := "GDX_CODCRM/GDX_NOMCRM/GDX_TIPMOV/GDX_HISLAN"
 EndIf
 
 HS_BDados("GDX", @aHeader, @aCols, @nUsado, 2, cChave, cCond,,,,, cCpoNao)
 nGDX_NREXTM := aScan(aHeader, {| aVet | aVet[2] == "GDX_NREXTM"})
 nGDX_TIPLAN := aScan(aHeader, {| aVet | aVet[2] == "GDX_TIPLAN"})
 nGDX_VALLAN := aScan(aHeader, {| aVet | aVet[2] == "GDX_VALLAN"})
 
 If len(aCols) == 0 .or. (len(aCols) == 1 .and. Empty(aCols[1,nGDX_NREXTM]))
//  If !lCtrGera
   HS_MsgInf(STR0037,STR0082,STR0013) //"Nenhum lancamento gerado para a selecao efetuada. Verifique!","Atencao"
//  Endif
  Return()
 Endif

 For nCont:= 1  To Len(aCols)
  If aCols[nCont, nGDX_TipLan] == "1"  //Credito
   nTotCred += aCols[nCont, nGDX_ValLan]
  Else
   nTotDeb  += aCols[nCont, nGDX_ValLan] 
  EndIf
 Next 
 nSaldo :=  nTotCred - nTotDeb

 nOpcA := 0
 DEFINE MSDIALOG oDlGdx TITLE OemToAnsi(STR0038) From 007,000 to 041 ,085	of oMainWnd   //"Extrato do Medico"

  @ 015,004 SAY OemToAnsi(STR0039) OF oDlGdx PIXEL COLOR CLR_BLUE //"Medico"
  @ 015,064 MSGET oCodCrm VAR GDX->GDX_CODCRM PICTURE "@!" SIZE 30,10 OF oDlGdx PIXEL COLOR CLR_BLUE WHEN .F.
  @ 015,100 MSGET oNomMed VAR cNomMed PICTURE "@!" SIZE 140,10 OF oDlGdx PIXEL COLOR CLR_BLUE WHEN .F.
  @ 240,004 SAY OemToAnsi(STR0040) OF oDlGdx PIXEL COLOR CLR_BLUE    //"Total Creditos"
  @ 240,044 MSGET oValCred VAR nTotCred PICTURE "@E 999,999.9999" SIZE 60,10 OF oDlGdx PIXEL COLOR CLR_BLUE WHEN .F.                                              
  @ 240,120 SAY OemToAnsi(STR0041) OF oDlGdx PIXEL COLOR CLR_BLUE    //"Total Debitos"
  @ 240,160 MSGET oValDeb VAR nTotDeb PICTURE "@E 999,999.9999" SIZE 60,10 OF oDlGdx PIXEL COLOR CLR_BLUE WHEN .F.                                              
  @ 240,240 SAY OemToAnsi(STR0042) OF oDlGdx PIXEL COLOR CLR_BLUE    //"Saldo"
  @ 240,264 MSGET oSaldo VAR nSaldo PICTURE "@E 999,999.9999" SIZE 60,10 OF oDlGdx PIXEL COLOR CLR_BLUE WHEN .F.                                              
  
  oGDXG := MsGetDados():New(35, 01, 230, 335, nOpc, , ,"",.F.,,,,len(aCols))      

 ACTIVATE MSDIALOG oDlGdx CENTERED ON INIT EnchoiceBar(oDlGdx, {|| nOpcA := 0, oDlGdx:End()}, {|| nOpcA := 0, oDlGdx:End()})
 nOpcA := 0
 RestArea(aArea)  
Return()                                 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_CPgM34 บ Autor ณ PAULO JOSE         บ Data ณ  31/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE MONTA A TELA PARA ESCOLHER QUAIS EXTRATOS       บฑฑ
ฑฑบ          ณ PARA CRIAR OS TITULOS NO CONTAS A PAGAR                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function HS_CPgM34(cAlias, nReg, nOpc)
 Local lFica    := .T., lSel := .F.
 Local aHGDX    := {}  
 Local aCGDX    := {}
 Local nUGDX    := 0
 Local nGDX_OK  := 0
 Local cFiltro := " " 
 Local cMarca  := "IIf(EMPTY(GDX->GDX_OK),'LBTIK','LBNO')"   //"'LBNO'"
 Local cChave  := "", cCond := "", cElimina := ""
 Local cCodPre_De := "", cCodPre_Ate := "", dDatLan_De := "", dDatLan_Ate := "", cCodCRM := "", cIdApre := ""
 Local cSQL := ""
 Local nLenGDX := 0
 Private oDlgGDX, oCBMar, lCBMar := .T.
 Private aArea   := GetArea()
 
 While lFica
  lFica := .F.
  lSel  := .F.
  If ( lFica := Pergunte("HSM34C") )
   cCodPre_De  := mv_par01
   cCodPre_Ate := mv_par02
   dDatLan_De  := mv_par03
   dDatLan_Ate := mv_par04
   cCodCRM     := mv_par05
   cIdApre     := mv_par06
   
   lFica := .F.
   If Empty(cCodPre_De) .and. Empty(cCodPre_Ate) .and. Empty(cCodCRM)
    HS_MsgInf(STR0043,STR0082,STR0120) //"Informe o intervalo do codigo do prestador ou o codigo do medico","Atencao" //"CRIAR OS TITULOS NO CONTAS A PAGAR"
    lFica := .T.
   ElseIf Empty(cCodPre_Ate) .and. Empty(cCodCRM)
    HS_MsgInf(STR0044,STR0082,STR0120) //"Informe o codigo final do intervalo de prestador","Atencao" //"CRIAR OS TITULOS NO CONTAS A PAGAR"
    lFica := .T.
   ElseIf Empty(dDatLan_De) .and. Empty(dDatLan_Ate)
    HS_MsgInf(STR0045,STR0082,STR0120) //"Informe o periodo da data de lancamento dos extratos","Atencao" //"CRIAR OS TITULOS NO CONTAS A PAGAR"
    lFica := .T.
   Else
    lSel := .T. 
   Endif 
  Endif
 End 
 If !lSel
  Return()
 Endif                                               

 cSQL := "SELECT GDX.GDX_NREXTM "
 cSQL += "FROM " + RetSQLName("GDX") + " GDX "
 cSQL += "WHERE GDX.GDX_FILIAL = '" + xFilial("GDX") + "' AND GDX.D_E_L_E_T_ <> '*' "
 cSQL += "AND GDX.GDX_CODCPG = '" + SPACE(LEN(GDX->GDX_CODCPG)) + "' "
 If !Empty(cCodCRM)   
  cSQL += " AND GDX.GDX_CODCRM = '" + cCodCRM + "' "   
 ElseIf !Empty(cCodPre_Ate)
  cSQL += " AND GDX.GDX_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "' "
 Endif
 If !Empty(dDatLan_De) .and. !Empty(dDatLan_Ate)
  cSQL += " AND GDX.GDX_DATLAN BETWEEN '" + DTOS(dDatLan_De) + "' AND '" + DTOS(dDatLan_Ate) + "' "
 ElseIf !Empty(dDatLan_De)
  cSQL += " AND GDX.GDX_DATLAN >= " + DTOS(dDatLan_De) + "' "
 Else 
  cSQL += " AND GDX.GDX_DATLAN <= " + DTOS(dDatLan_Ate) + "' "
 Endif 
 cSQL += " ORDER BY GDX.GDX_NREXTM"
 TCQUERY cSQL NEW ALIAS "QRY"
 DbSelectArea("QRY")
 DbGoTop()
 If Eof()
  HS_MsgInf(STR0046,STR0082,STR0120) //"Nenhum lancamento foi encontrado para a selecao efetuada. Verifique!","Atencao" //"CRIAR OS TITULOS NO CONTAS A PAGAR"
  DbCloseArea()
  Return()
 Endif
  
 cChave := QRY->GDX_NREXTM
 While !Eof()
  cElimina += IIF(Empty(cElimina), "", ", ")
  cElimina += "'" + QRY->GDX_NREXTM + "'"
  cCond := QRY->GDX_NREXTM
  DbSkip()
 End
 cCond := "GDX->GDX_NREXTM <= '" + cCond + "'"
 cElimina := "GDX->GDX_NREXTM NOT IN (" + cElimina + ")"
                   
 Set SoftSeek On                            
 nLenGDX := HS_BDados("GDX", @aHGDX, @aCGDX, @nUGDX, 1, cChave, cCond ,,, + ;
            "GDX_CODPRE/GDX_NOMPRE/GDX_CODLOC/GDX_NOMLOC/GDX_CODCRM/GDX_NOMCRM/GDX_VALLAN/GDX_DATLAN/GDX_TIPLAN/GDX_TIPMOV/GDX_NREXTM" , cElimina ,,,"GDX_OK", cMarca, .T.  )
 Set SoftSeek Off
 nGDX_OK := aScan(aHGDX, {| aVet | aVet[2] == "GDX_OK    "}) 
                                                              
 If nLenGDX == 0
  HS_MsgInf(STR0047,STR0082,STR0120) //"Nenhum lancamento de extrato foi encontrado para a selecao efetuada. Verifique!","Atencao" //"CRIAR OS TITULOS NO CONTAS A PAGAR"
  Return()
 Endif 
      
 If cIdApre == 1
  DEFINE MSDIALOG oDlgGDX TITLE STR0001 From 010,010 to 040,101	of oMainWnd   //"Extrato medico"
 
  @ 015,010 CheckBox oCBMar Var lCBMar Prompt STR0014 SIZE 50, 10 OF oDlgGDX PIXEL ; //"Marca todos"
              On Click (FS_CPMar(lCBMar, nGDX_OK))

  oGDGDX := MsNewGetDados():New( 25, 000, 228, 360, 1, , , , , , , , , , oDlgGDX , aHGDX, aCGDX )
  oGDGDX:oBrowse:BlDblClick := {|| FS_DblClk( oGDGDX, nGDX_OK ) }                 
 
  nOpcA := 0                                                                           
  ACTIVATE MSDIALOG oDlgGDX CENTERED ON INIT EnchoiceBar(oDlgGDX, {|| nOpcA := 1, oDlgGDX:End()}, {|| nOpcA := 0, oDlgGDX:End()} )
  If nOpca == 1 	
   FS_GrCPM34( oGDGDX:aCols, aHGDX )
  EndIf      
 
 Else
  FS_GrCPM34( aCGDX, aHGDX )
 Endif
  
 DbSelectArea("QRY")
 DbCloseArea()
 RestArea(aArea)																																																																																												   
	
Return()
                        
Static Function FS_CPMar(lMark, nPos)
 Local cVal := IIF(lMark, "LBTIK", "LBNO"), nForACols := 0

 For nForACols := 1 to len(oGDGDX:aCols)
 	oGDGDX:aCols[nForACols,nPos] := cVal
 Next
 oGDGDX:oBrowse:Refresh()
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrCPM34บ Autor ณ PAULO JOSE         บ Data ณ  31/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function FS_GrCPM34( aCGDX, aHGDX)
Local lRet     := .T.
//Local oDlgGDX
Local oLbx     
Local cLbx     := " "
Local aLbTit   := {}
Local oTik     := LoadBitmap(GetResources(), "LBTIK")
Local oNo      := LoadBitmap(GetResources(), "LBNO")
Local nContFor := 0
Local oVctoTit 
Local oTipoTit 
Local dVctoTit  := dDataBase 
Local cTipoTit  := Space(Len(SE2->E2_TIPO))
Local cCod      := Space(Len(GAZ->GAZ_CODPRE))
Local aRetTit   := {}
Local cTitulo   := "" 

Private aTotRM  := {}, aPrest := {}
Private aLanUsa := {}  //Guarda os Lancamentos selecionados para geracao do titulo 

Define FONT oFont NAME "Arial" //BOLD

aTotRM := {} 
FS_TotRM( aCGDX, AHGDX )
            
If len(aTotRM) == 0
 Return(lRet)
Endif
  
 For nContFor := 1 To Len(aTotRM)

  aAdd(aLbTit, {IIf(aTotRM[nContFor][1]#0,.T.,.F.), ;
   					        TransForm(aTotRM[nContFor][1], "@E 999,999.99"), ;
                 aTotRM[nContFor][2]            , ; //3-Nome do prestador
                 aTotRM[nContFor][4]            , ; //4-Codigo do fornecedor
                 aTotRM[nContFor][5]            , ; //5-Loja   
                 aTotRM[nContFor][6]            , ; //6-Natureza
                 aTotRM[nContFor][3]            , ; //7-Codigo do prestador
                 ""                             , ;
                 ""                             , ;
                 ""                             , ;
                 aTotRM[nContFor][1]	}) 
 Next
 aSort(aLbTit,,, {|X, Y| X[3] < Y[3]}) 

 aRetTit := FS_GTitP( aLbTit, STR0048)  //"Titulos no Contas a Pagar"
 If Len(aRetTit) > 0
  Begin Transaction
  For nContFor := 1 to Len(aLbTit)
   
   cTitulo := FS_GeraTit(aLbTit[nContFor], STR0049, cMV_PrefCPH, aRetTit)
   If Empty(cTitulo)
    DisarmTransaction()
    Return(.F.)
   Endif
   
   DbSelectArea("GDX")
   DbSetOrder(1)
   nPos := aScan(aLanUsa, {| aVet | aVet[1] == aLbTit[nContFor,7] }) 
   if nPos > 0 
  
    While ( nPos <= Len(aLanUsa) ) .And. ( aLanUsa[nPos,1] == aLbTit[nContFor,7] )

     If DbSeek(xFilial("GDX") + aLanUsa[nPos,2] ) 
      RecLock("GDX", .F.)
      GDX->GDX_CODCPG := cTitulo
      MsUnlock()
    
      nPos++   
     EndIf
   
    EndDo
  
   EndIf
  
  Next
  End Transaction
 Endif
 
Return(lRet)

/*/                  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Marc   บ Autor ณ PAULO JOSE         บ Data ณ  31/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca desmarca o listbox                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                  
Static Function FS_Marc(oLbx, aLbx)
 If Val(aLbx[oLbx:nAt, 2]) > 0
  aLbx[oLbx:nAt, 1] := !aLbx[oLbx:nAt, 1]
  oLbx:Refresh()
 Else 
  HS_MsgInf(STR0050,STR0051,STR0121) //"Valor do repasse menor ou igual a zero"###"Atencao" //"Marca desmarca o listbox"
 EndIf 
Return(Nil)            

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TotRM  บ Autor ณ PAULO JOSE         บ Data ณ  31/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Totaliza os valores de repasse do medico                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/         
Static Function FS_TotRM( aCGDX, aHGDX )
 Local cCOD        := Space(Len(GDX->GDX_CODLOC)) + Space(Len(GDX->GDX_CODCRM))
 Local cNomPre := ""
 Local nTotalRM    := 0, nContFor := 0
 Local nGDX_OK     := aScan(aHGDX, {| aVet | aVet[2] == "GDX_OK    "})
 Local nGDX_NREXTM := aScan(aHGDX, {| aVet | aVet[2] == "GDX_NREXTM"})
 Local nGDX_CODCRM := aScan(aHGDX, {| aVet | aVet[2] == "GDX_CODCRM"})
 Local nGDX_CODLOC := aScan(aHGDX, {| aVet | aVet[2] == "GDX_CODLOC"})
 Local nGDX_CODPRE := aScan(aHGDX, {| aVet | aVet[2] == "GDX_CODPRE"}) 
 Local nGDX_NOMPRE := aScan(aHGDX, {| aVet | aVet[2] == "GDX_NOMPRE"}) 
 Local nGDX_TIPLAN := aScan(aHGDX, {| aVet | aVet[2] == "GDX_TIPLAN"}) 
 Local nGDX_VALLAN := aScan(aHGDX, {| aVet | aVet[2] == "GDX_VALLAN"})  
 Local n_CodPre    := 0
 Local aColsGD     := aClone(aCGDX)  //, aColsCod := {}
 Local aRetFor     := {}
 Local aArea       := GetArea() 
  
 DBSelectArea("GDX") 
 DbSetOrder(2)
  
 aSort(aColsGD,,, {|X, Y| X[nGDX_CODPRE] < Y[nGDX_CODPRE]}) 
 nContFor := 1
 While nContFor <= len(aColsGD)
  cCOD     := aColsGD[nContFor, nGDX_CODPRE]
  cNomPre  := aColsGD[nContFor, nGDX_NOMPRE]
  nTotalRM := 0 

  While nContFor <= len(aColsGD) .And. aColsGD[nContFor, nGDX_CODPRE] == cCod 
   If aColsGD[nContFor, nGDX_OK] == "LBTIK"
    If aColsGD[nContFor,nGDX_TIPLAN] == "1"        //Credito
     nTotalRM := nTotalRM + aColsGD[nContFor,nGDX_VALLAN]
    ElseIf aColsGD[nContFor,nGDX_TIPLAN] == "0"    //Debito
     nTotalRM := nTotalRM - aColsGD[nContFor, nGDX_VALLAN]
    Endif
    aAdd(aLanUsa, { cCOD, aColsGD[nContFor][nGDX_NREXTM]} )   //Guarda os Lancamentos utilizados
   Endif 
   nContFor += 1
  End 
      
  If nTotalRM > 0
   aRetFor := FS_GeraFor(cCod) // Se nao existe fornecedor para o prestador, vai criar.
   If !aRetFor[1]
    RestArea(aArea)
    Return(.F.)
   EndIf 
   aAdd(aTotRM, { nTotalRM, cNomPre, cCOD, aRetFor[2], aRetFor[3], aRetFor[4]})
  Endif 
 End 
 
RestArea(aArea)
 
Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DblClk บ Autor ณPaulo jose          บ Data ณ  31/01/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca estrato                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DblClk(oNewGetD, nCpoPosi)
Local lRet := .T. 

 If oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] == "LBNO"
  oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] := "LBTIK"  
 Else
  oNewGetD:aCols[oNewGetD:oBrowse:nAt,nCpoPosi] := "LBNO"
 Endif
 
 oNewGetD:oBrowse:Refresh()   
 
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GeraForบ Autor ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera o fornecedor                                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/ 
Function FS_GeraFor(cCodPre)
 Local aFornec := {}, cAliasOld := Alias(), nOpc := 3
 Local cCodFor := "", cLoja := "", cNaturez := GetMV("MV_NATFORN")
 Local aArea := HS_SavArea({{"SRA", 0, 0}, {"GBJ", 0, 0}, {"SA2", 0, 0}})
 
 Private lMSHelpAuto := .T. // para nao mostrar os erro na tela
 Private lMSErroAuto := .f. // inicializa como falso, se voltar verdadeiro e'que deu erro

 DbSelectArea("GAZ")
 DbSetOrder(1)
 DbSeek(xFilial("GAZ") + cCodPre)
 
 If Empty(GAZ->GAZ_CODFOR)
  nOpc := 3
  cCodFor  := GetSxeNum("SA2", "A2_COD",, 1)
  cLoja    := "01"
 Else
  cCodFor  := GAZ->GAZ_CODFOR
  cLoja    := GAZ->GAZ_LOJA
 
  DbSelectArea("SA2")
  DbSetOrder(1) 
  If DbSeek(xFilial("SA2") + GAZ->GAZ_CODFOR + GAZ->GAZ_LOJA) 
   If !Empty(SA2->A2_NATUREZ)
    cNaturez := SA2->A2_NATUREZ
    HS_ResArea(aArea)
    Return({.T., cCodFor, cLoja, cNaturez})
   Else                     
    nOpc := 4 
   EndIf 
  Else 
   nOpc := 3
  EndIf
 Endif

 aFornec := {{"A2_FILIAL" , xFilial("SA2")     , Nil}, ;
             {"A2_COD"    , cCodFor            , Nil}, ;
             {"A2_LOJA"   , cLoja              , Nil}, ;
   			       {"A2_NOME"   , GAZ->GAZ_FANPRE    , Nil}, ;
        			  {"A2_NREDUZ" , GAZ->GAZ_FANPRE    , Nil}, ;      
   		      	 {"A2_END"    , GAZ->GAZ_ENDPRE    , Nil}, ;
         			 {"A2_MUN"    , GAZ->GAZ_CIDPRE    , Nil}, ;      
         			 {"A2_EST"    , GAZ->GAZ_ESTPRE    , Nil}, ;      
         			 {"A2_BAIRRO" , GAZ->GAZ_BAIPRE    , Nil}, ;
         			 {"A2_CEP"    , GAZ->GAZ_CEPPRE    , Nil}, ;
   	      		 {"A2_TIPO"   , "J"                , Nil}, ;
   		      	 {"A2_CGC"    , GAZ->GAZ_CGCPRE    , Nil}, ;
   	      		 {"A2_NATUREZ", cNaturez           , Nil}, ;
   	      		 {"A2_ID_REPR", "2"                , Nil}}
 					
 MSExecAuto({|x, y| Mata020(x, y)}, aFornec, nOpc)
 If lMSErroAuto
  MostraErro()
  DbSelectArea("SA2")
  RollBackSx8()
  Return({.F.})
 Endif
 
 RecLock("GAZ", .F.)
  GAZ->GAZ_CODFOR := cCodFor
  GAZ->GAZ_LOJA   := cLoja
 MsUnLock()
 ConfirmSx8()
   
 HS_ResArea(aArea)
 DbSelectArea(cAliasOld)

Return({.T., cCodFor, cLoja, cNaturez})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GerHead  บ Autor ณ Cibele Peria       บ Data ณ 28/01/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao que gera perguntas do SX1                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_GerHead(aCampos, aHeader)
 Local nForCampos := 0
            
 If aCampos[1] == "GE7_MARLAN"
  aAdd(aHeader, { " ", "GE7_MARLAN", "@BMP", 1, 0, .F., "", "C", "", "V", "", "", "", "V", "", "", ""})
 Endif             
 aAdd(aHeader, { STR0073, STR0083, "@!", 7, 0, .F., "", "C", "", "V", "", "", "", "V", "", "", ""})      //"Tipo"###"TIPO"
                        
 DbSelectArea("SX3")
 DbSetOrder(2)

 For nForCampos := 1 to len(aCampos)
  If aCampos[nForCampos] <> "GE7_MARLAN"  
   DbSeek(aCampos[nForCampos])
   aAdd(aHeader, { TRIM(X3Titulo())	, ;
                   SX3->X3_CAMPO   	, ;
                   SX3->X3_PICTURE 	, ;
                   SX3->X3_TAMANHO 	, ;
                   SX3->X3_DECIMAL 	, ;
                   SX3->X3_VALID   	, ;
                   SX3->X3_USADO   	, ;
          		       SX3->X3_TIPO    	, ;
                   SX3->X3_F3      	, ;
          		       SX3->X3_CONTEXT 	, ;
                   SX3->X3_CBOX    	, ;
   		              SX3->X3_RELACAO 	, ;
                   SX3->X3_WHEN    	, ;
                   SX3->X3_VISUAL  	, ;
                   SX3->X3_VLDUSER 	, ;
                   SX3->X3_PICTVAR 	, ;
                   X3Obrigat(SX3->X3_CAMPO) })
  Endif                 
 Next nForCampos

Return(aHeader)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldFM34บ Autor ณ Cibele Peria       บ Data ณ 13/04/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao das Perguntas                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
/*Function HS_VldFM34(cTab, cConteudo)
 Local cAliasOld := Alias(), lRet := .T.

 If cTab == "GA9"
  cGA9CodCon := cConteudo
  If Empty(cConteudo)
   HS_MsgInf(STR0010) //"Informe o codigo do convenio"
   lRet := .F.
  Else
   DbSelectArea("GA9")
   DbSetOrder(1)
   If !DbSeek(xFilial("GA9") + cConteudo)
    HS_MsgInf(STR0074) //"Codigo invalido"
    lRet := .F.
   Endif
  Endif
 Endif
 
 DbSelectArea(cAliasOld)   
Return(lRet)
*/
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_PMiM34 บ Autor ณAlessandro Freire   บ Data ณ  16/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAbre janela para gera็ใo dos titulos a pagar do teto minimo บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_PMiM34()
 Local cAliasOld := Alias()
 Local cRefer      := ""
 Local cCodPre_De  := ""
 Local cCodPre_Ate := ""
 Local cCodCRM_De  := ""
 Local cCodCRM_Ate := ""
 Local cCodLoc_De  := ""
 Local cCodLoc_Ate := ""
 Local cAnoMes     := "" 
 Local cSQL        := ""
 Local nPos        := 0
 Local nPosPre     := 0
 Local nPosTit     := 0
 Local nPosMed     := 0   
 Local aPosMed     := {}
 Local nValMin     := 0
 Local nValPro     := 0
 Local nValTit     := 0
 Local cTitulo     := "" 
 Local dDatVig     := ""
 Local cCodPre     := ""
 Local cCodLoc     := ""
 Local nRecNo      := 0
 Local aLbTit      := {}
 Local aRetTit     := {} 
 Local aPos        := {}
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ As variaveis nP_ referem-se as posicoes dos campos no array aLanPre  a  ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local nP_CodPre   := 1
 Local nP_CodLoc   := 2
 Local nP_DatVig   := 3
 Local nP_VlMinM   := 6
 Local nP_ValPro   := 7
 Local nP_ValTit   := 8
 Local nP_Recno    := 9
 Local nP_Titulo   := 10
 Local nP_OcoMed   := 11
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ As variaveis nM_ referem-se as posicoes dos campos no array aLanMed     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local nM_CodPre   := 1
 Local nM_CodLoc   := 2
 Local nM_CodCRM   := 3
 Local nM_ValLan   := 4
 Local nM_OcoDes   := 5
 Local nQtExtM     := 0 

 Private aLanPre   := {}
 Private aLanMed   := {} 
 
 If ! Pergunte("HSM34M", .T.)
  Return(nil)
 EndIf
 cRefer      := mv_par01
 cCodPre_De  := mv_par02
 cCodPre_Ate := mv_par03
 cCodCRM_De  := mv_par04
 cCodCRM_Ate := mv_par05
 cCodLoc_De  := mv_par06
 cCodLoc_Ate := mv_par07
 cAnoMes := Substr(cRefer, 4)+Substr(cRefer, 1, 2)
 aLanPre := FS_ValMin(cAnoMes, cCodPre_De, cCodPre_Ate, cCodCRM_De, cCodCRM_Ate, cCodLoc_De, cCodLoc_Ate)

 cSQL := "SELECT GE7.GE7_CODPRE CODPRE, GE7.GE7_CODLOC CODLOC, GE7.GE7_CODCRM CODCRM, GE7.GE7_VALREP AS VALOR, 'REP' AS TIPO, GE7.R_E_C_N_O_ AS RECNO"
 cSQL += " FROM " + RetSQLName("GE7") + " GE7"
 cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GCZ.GCZ_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"  
 cSQL += " JOIN " + RetSQLName("GA7") + " GA7 ON GA7.GA7_CODPRO = GE7.GE7_CODDES AND GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*'"
 cSQL += " WHERE GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cSQL += " AND ((GE7.GE7_PGTMED IN ('1', '2') AND GE0.GE0_STATUS IN ('2', '3')) OR (GE7.GE7_PGTMED = '3' AND GE0.GE0_STATUS = '3'))"  
 cSQL += " AND GE7.GE7_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "'" 
 cSQL += " AND GE7.GE7_CODLOC BETWEEN '" + cCodLoc_De + "' AND '" + cCodLoc_Ate + "'" 
 cSQL += " AND GE7.GE7_CODCRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "'"  
 cSQL += " AND SUBSTRING(GE7.GE7_DATDES,1,6) = '" + cAnoMes +  "'"
 cSQL += " AND GE7.GE7_NREXTM = '" + SPACE(LEN(GE7->GE7_NREXTM)) + "'"
 cSQL += " AND GA7.GA7_TIPPRO <> '9'"
 
 cSQL += " UNION "
 cSQL += "SELECT GE7.GE7_CODPRE CODPRE, GE7.GE7_CODLOC CODLOC, GE7.GE7_CODCRM CODCRM, GF7.GF7_VLRGLO AS VALOR, 'GLO' AS TIPO, GF7.R_E_C_N_O_ AS RECNO"
 cSQL += " FROM " + RetSQLName("GF7") + " GF7"
 cSQL += " JOIN " + RetSQLName("GE7") + " GE7 ON GE7.GE7_SEQDES = GF7.GF7_SEQDES AND GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GF7.GF7_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"  
 cSQL += " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
 cSQL += " AND ((GE7.GE7_PGTMED IN ('1', '2') AND GE0.GE0_STATUS IN ('2', '3')) OR (GE7.GE7_PGTMED = '3' AND GE0.GE0_STATUS = '3'))"   
 cSQL += " AND GE7.GE7_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "'"
 cSQL += " AND GE7.GE7_CODLOC BETWEEN '" + cCodLoc_De + "' AND '" + cCodLoc_Ate + "'" 
 cSQL += " AND GE7.GE7_CODCRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "'"  
 cSQL += " AND SUBSTRING(GE7.GE7_DATDES,1,6) = '" + cAnoMes + "'"
 cSQL += " AND GF7.GF7_NREXTM = '" + SPACE(LEN(GE7->GE7_NREXTM)) + "'"
 cSQL += " AND GF7.GF7_VALGLO > 0 AND GF7.GF7_VALREC = 0 AND GF7.GF7_VALPER = 0"

 cSQL += " UNION "
 cSQL += "SELECT GE7.GE7_CODPRE CODPRE, GE7.GE7_CODLOC CODLOC, GE7.GE7_CODCRM CODCRM, GF7.GF7_VLRREC AS VALOR, 'REC' AS TIPO, GF7.R_E_C_N_O_ AS RECNO"
 cSQL += " FROM " + RetSQLName("GF7") + " GF7"
 cSQL += " JOIN " + RetSQLName("GE7") + " GE7 ON GE7.GE7_SEQDES = GF7.GF7_SEQDES AND GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GE7.GE7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GF7.GF7_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"  
 cSQL += " WHERE GF7.GF7_FILIAL = '" + xFilial("GF7") + "' AND GF7.D_E_L_E_T_ <> '*'"
 cSQL += " AND ((GE7.GE7_PGTMED IN ('1', '2') AND GE0.GE0_STATUS IN ('2', '3')) OR (GE7.GE7_PGTMED = '3' AND GE0.GE0_STATUS = '3'))"    
 cSQL += " AND GE7.GE7_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "'"
 cSQL += " AND GE7.GE7_CODLOC BETWEEN '" + cCodLoc_De + "' AND '" + cCodLoc_Ate + "'" 
 cSQL += " AND GE7.GE7_CODCRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "'"  
 cSQL += " AND SUBSTRING(GE7.GE7_DATDES,1,6) = '" + cAnoMes + "'"
 cSQL += " AND GF7.GF7_NREXTM = '" + SPACE(LEN(GE7->GE7_NREXTM)) + "'"
 cSQL += " AND GF7.GF7_VALGLO > 0 AND GF7.GF7_VALREC <> 0"

 cSQL += " UNION "
 cSQL += "SELECT GG7.GG7_CODPRE CODPRE, GG7.GG7_CODLOC CODLOC, GG7.GG7_CODCRM CODCRM, GG7.GG7_VALREP AS VALOR, 'PAC' AS TIPO, GG7.R_E_C_N_O_ AS RECNO"
 cSQL += " FROM " + RetSQLName("GE7") + " GE7"
 cSQL += " JOIN " + RetSQLName("GG7") + " GG7 ON GG7.GG7_CODPCO = GE7.GE7_CODDES AND GG7.GG7_FILIAL = '" + xFilial("GG7") + "' AND GG7.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GCZ") + " GCZ ON GCZ.GCZ_NRSEQG = GG7.GG7_NRSEQG AND GCZ.GCZ_FILIAL = '" + xFilial("GCZ") + "' AND GCZ.D_E_L_E_T_ <> '*'"
 cSQL += " JOIN " + RetSQLName("GE0") + " GE0 ON GE0.GE0_NUMEXT = GCZ.GCZ_NREXTC AND GE0.GE0_FILIAL = '" + xFilial("GE0") + "' AND GE0.D_E_L_E_T_ <> '*'"  
 cSQL += " WHERE GE7.GE7_FILIAL = '" + xFilial("GE7") + "' AND GE7.D_E_L_E_T_ <> '*'"
 cSQL += " AND ((GG7.GG7_PGTMED IN ('1', '2') AND GE0.GE0_STATUS IN ('2', '3')) OR (GG7.GG7_PGTMED = '3' AND GE0.GE0_STATUS = '3'))"  
 cSQL += " AND GG7.GG7_CODPRE BETWEEN '" + cCodPre_De + "' AND '" + cCodPre_Ate + "'" 
 cSQL += " AND GG7.GG7_CODLOC BETWEEN '" + cCodLoc_De + "' AND '" + cCodLoc_Ate + "'" 
 cSQL += " AND GG7.GG7_CODCRM BETWEEN '" + cCodCRM_De + "' AND '" + cCodCRM_Ate + "'"  
 cSQL += " AND SUBSTRING(GG7.GG7_DATDES,1,6) = '" + cAnoMes +  "'"
 cSQL += " AND GG7.GG7_NREXTM = '" + SPACE(LEN(GG7->GG7_NREXTM)) + "'"
 
 cSQL += " ORDER BY CODPRE, CODLOC, CODCRM"
 
 cSQL := ChangeQuery(cSQL)
 DbUseArea(.T., "TOPCONN", TcGenQry(,,cSQL), "TRB", .F., .F.)
 DbSelectArea("TRB")

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Incrementa vetor aLanMed com o valor do lancamento de extrato medico a  ณ
 //ณ ser gerado (por Medico/Setor)                                           ณ
 //ณ Cada ocorrencia de aLanMed devera ser um lancamento do extrato medico.  ณ 
 //ณ Seleciona somente o medico/Setor que pertence a um Prestador/Setor ca - |
 //ณ dastrado com pagamento minimo.                                          |  
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 While !Eof()
  If aScan(aLanPre, {| aVet | aVet[nP_CodPre]+aVet[nP_CodLoc] == TRB->CODPRE+TRB->CODLOC}) == 0
   DbSkip()  
   Loop
  Endif
  
  If nPos == 0 .or. TRB->CODPRE <> aLanMed[nPos, nM_CodPre] .or. ;
                    TRB->CODLOC <> aLanMed[nPos, nM_CodLoc] .or. ;
                    TRB->CODCRM <> aLanMed[nPos, nM_CodCRM]
   aAdd(aLanMed, {TRB->CODPRE, TRB->CODLOC, TRB->CODCRM, 0, {} } )
   nPos := len(aLanMed)
  Endif
  
  If TRB->TIPO $ ("REP/REC/PAC") //Valor de repasse ou valor recuperado
   aLanMed[nPos, nM_ValLan] := aLanMed[nPos, nM_ValLan] + TRB->VALOR
  Else
   aLanMed[nPos, nM_ValLan] := aLanMed[nPos, nM_ValLan] - TRB->VALOR
  Endif
  aAdd(aLanMed[nPos, nM_OcoDes], {TRB->TIPO, TRB->RECNO})

  DbSkip()
 End
 
 DbCloseArea()
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Acumula a producao de cada Setor/medico por Prestador/Setor             ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 cCodPre := ""
 cCodLoc := ""
 nValLan := 0
 aPosMed := {}
 For nPosMed := 1 to len(aLanMed)
  If aLanMed[nPosMed, nM_CodPre] <> cCodPre .or. aLanMed[nPosMed, nM_CodLoc] <> cCodLoc
   If nPosMed > 1
    aLanPre[nPos, nP_ValPro] := nValLan
    aLanPre[nPos, nP_OcoMed] := aPosMed //array contendo as ocorrencias aLanMed correspondentes (para futura atualizacao)
    nValLan := 0
    aPosMed := {}
   Endif 
   nPos := aScan(aLanPre, {| aVet | aVet[nP_CodPre]+aVet[nP_CodLoc] == aLanMed[nPosMed, nM_CodPre]+aLanMed[nPosMed, nM_CodLoc] })   
   cCodPre := aLanMed[nPosMed, nM_CodPre]
   cCodLoc := aLanMed[nPosMed, nM_CodLoc]
  Endif
  
  nValLan += aLanMed[nPosMed, nM_ValLan]
  aAdd(aPosMed, nPosMed)
  
  If nPosMed == len(aLanMed)  
   aLanPre[nPos, nP_ValPro] := nValLan
   aLanPre[nPos, nP_OcoMed] := aClone(aPosMed) //array contendo as ocorrencias aLanMed correspondentes (para futura atualizacao)
  Endif
   
 Next nPosMed
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Depois de obter os valores de producao por Prestador/Setor, verifica a  ณ
 //ณ geracao da producao ou do pagamento minimo.                             ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nPos := 1 to len(aLanPre)
  cCodPre := aLanPre[nPos, nP_CodPre]
  cCodLoc := aLanPre[nPos, nP_CodLoc]
  nValMin := aLanPre[nPos, nP_VlMinM]
  nValPro := aLanPre[nPos, nP_ValPro]
  nValTit := 0
  
  DbSelectArea("GEG")
  DbSetOrder(1)
  If (lAchou := DbSeek(xFilial("GEG") + cCodPre + cCodLoc + cAnoMes))
   nRecNo := RecNo()
   If nValPro > 0
    If GEG->GEG_VALPRO < GEG->GEG_VALMIN
     If  (GEG->GEG_VALMIN - GEG->GEG_VALPRO) >= nValPro
      nValTit := 0
      aLanPre[nPos, nP_Titulo] := GEG->GEG_TITULO
     Else 
      nValTit := nValPro - (GEG->GEG_VALMIN - GEG->GEG_VALPRO)
     Endif
    Else
     nValTit := nValPro
    Endif 
   Endif
  Else
   nRecNO := 0
   If nValPro == 0
    nValTit := nValMin
   ElseIf nValPro < nValMin
    nValTit := nValMin
   Else
    nValTit := nValPro
   Endif
  Endif
  aLanPre[nPos, nP_ValTit] := nValTit  
  aLanPre[nPos, NP_Recno]  := nRecNO
      
 Next nPos
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Prepara os titulos para apresentacao na tela                            ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nPos := 1 to len(aLanPre)
  cCodPre := aLanPre[nPos, nP_CodPre]
  cCodLoc := aLanPre[nPos, nP_CodLoc]
  dDatVig := aLanPre[nPos, nP_DatVig]  
  nValMin := aLanPre[nPos, nP_VlMinM]
  nValPro := aLanPre[nPos, nP_ValPro]
  nValTit := aLanPre[nPos, nP_ValTit]   
  cTitulo := aLanPre[nPos, nP_Titulo] 
 
  If nValTit == 0
   Loop
  Endif
   
  dbSelectArea("GAZ")
  dbSetOrder(1)
  dbSeek(xFilial("GAZ")+cCodPre)

  DbSelectArea("SA2")
  DbSetOrder(1)
  DbSeek(xFilial("SA2") + GAZ->GAZ_CODFOR + GAZ->GAZ_LOJA)
 
  DbSelectArea("GCS")
  DbSetOrder(1)
  DbSeek(xFilial("GCS") + cCodLoc)

  aAdd(aLbTit, {.T.                 ,;       //1 - .t. marcado .f. desmarcado
       Transform(nValTit, "@E 999,999.99"),; //2 - valor do titulo dever ser caractere
       GAZ->GAZ_FANPRE + " - " + GCS->GCS_NOMLOC    ,;     //3 - Nome fantasia do prestador - pode ser qualquer texto
       GAZ->GAZ_CODFOR                   ,;  //4 - codigo do fornecedor
       GAZ->GAZ_LOJA                     ,;  //5 - loja do fornecedor
       SA2->A2_NATUREZ                   ,;  //6 - natureza
       cCodPre                           ,;  //7 a partir do 7 item nao precisam estar no array
       cCodLoc                           ,;  //8 
       dDatVig                           ,;  //9
       nPos                              ,;  //10-Posicao do vetor aLanPre
       nValTit                           })  // passa o valor do titulo sem formatar

 Next nPos
 
 aRetTit := FS_GTitP( aLbTit, STR0075) //, STR0076, cMV_PrefCPH ) //"Pagamento Mํnimo"###"Pag.Minimo"
 If len(aRetTit) == 0
  Return()
 Endif 

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Atualiza as despesas referentes aos titulos gerados                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Begin Transaction 
 For nPosPre := 1 to len(aLanPre)
  cCodPre := aLanPre[nPosPre, nP_CodPre]
  cCodLoc := aLanPre[nPosPre, nP_CodLoc]
  nValMin := aLanPre[nPosPre, nP_VlMinM]
  nValPro := aLanPre[nPosPre, nP_ValPro]
  nValTit := aLanPre[nPosPre, nP_ValTit]
  nRecNo  := aLanPre[nPosPre, nP_RecNo]
 
  If nValTit == 0 .and. nValPro == 0
   Loop
  Endif
   
  If (nPosTit := aScan(aLbTit, {| aVet | aVet[7]+aVet[8] == cCodPre+cCodLoc })) > 0
   If !aLbTit[nPosTit, 1]
    Loop
   Endif
  Endif 

  If nValTit == 0
   cTitulo := aLanPre[nPosPre, nP_Titulo]
  Else
   cTitulo := FS_GeraTit(aLbTit[nPosTit], STR0076, cMV_PrefCPH, aRetTit)
  Endif

  If nValPro > 0
  
   For nPos := 1 to len(aLanPre[nPosPre, nP_OcoMed]) //Gera lancamento medico a medico
    nQtExtM += 1
    nPosMed := aLanPre[nPosPre, nP_OcoMed, nPos] 
    FS_AtuMin(aLanMed[nPosMed, nM_CodLoc], aLanMed[nPosMed, nM_CodCRM], aLanMed[nPosMed, nM_ValLan], cTitulo, aClone(aLanMed[nPosMed, nM_OcoDes]), cAnoMes)
   Next nPos
   
  Endif 
  
  DbSelectArea("GEG")
  If nRecNo <> 0
   DbGoTo(nRecNo)
  Endif 
  Reclock("GEG", (nRecNo== 0))
   If nRecNo == 0
    GEG->GEG_FILIAL := xFilial("GEG")
    GEG->GEG_CODPRE := cCodPre
    GEG->GEG_CODLOC := cCodLoc
    GEG->GEG_ANOMES := cAnoMes
    GEG->GEG_VALMIN := nValMin
    GEG->GEG_VALPRO := nValPro  
    GEG->GEG_VALPAG := nValTit
    GEG->GEG_TITULO := cTitulo
    If nValMin > nValPro
      GEG->GEG_TITULO := cTitulo
    Endif 
   Else
    GEG->GEG_VALPRO  += nValPro
    If GEG->GEG_VALPRO > GEG->GEG_VALPAG
     GEG->GEG_VALPAG := GEG->GEG_VALPRO
    Else
     GEG->GEG_VALPAG  += nValPro    
    Endif
   Endif 
   GEG->GEG_LOGARQ := HS_LogArq()
  MsUnlock()
  
 Next nPosPre
 End Transaction
 
 If nQtExtM == 0
  HS_MsgInf(STR0098 + STR0099,STR0082,STR0122) //"Janela para gera็ใo dos titulos a pagar do teto minimo"
 Else
  HS_MsgInf(STR0098 + TRANSFORM(nQtExtM, "999,999") + STR0100,STR0082, STR0122) //"Janela para gera็ใo dos titulos a pagar do teto minimo"
 Endif    
Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AtuMin บ Autor ณCibele Peria        บ Data ณ  01/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAtualizacao das despesas no extrato do convenio e dos gera- บฑฑ
ฑฑบ          ณcao dos lancamentos no extrato medico                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AtuMin(cCodLoc, cCodCRM, nValLan, cTitulo, aOcoDes, cAnoMes)
 Local nPosDes := 0
 
 //Esta funcao deve atualizar gerar os lancamentos medicos utilizados no titulo e atualizar a GE7/GF7 de cada lancamento
 
 cNrExtM := HS_VSxeNum("GDX", "M->GDX_NREXTM", 1)
 For nPosDes := 1 to len(aOcoDes) //Cada ocorrencia de aOcorr refere-se a um lancamento medico
 
  //Atualizar todas as despesas do extrato do convenio, referente ao lancamento do medico
  If aOcoDes[nPosDes, 1] == "REP" 
   DbSelectArea("GE7")
   DbGoTo(aOcoDes[nPosDes, 2])
   Reclock("GE7", .F.)
    GE7->GE7_NREXTM := cNrExtM
   MsUnlock()
  ElseIf aOcoDes[nPosDes, 1] == "PAC"
   DbSelectArea("GG7")
   DbGoTo(aOcoDes[nPosDes, 2])
   Reclock("GG7", .F.)
    GG7->GG7_NREXTM := cNrExtM
   MsUnlock()
  Else
   DbSelectArea("GF7")
   DbGoTo(aOcoDes[nPosDes, 2])
   Reclock("GF7", .F.)
    GF7->GF7_NREXTM := cNrExtM
   MsUnlock()
  Endif
   
 Next nPosDes
  
 //Gera lancamento para o medico
 RecLock("GDX", .T.)
  GDX->GDX_FILIAL := xFilial("GDX")
  GDX->GDX_NREXTM := cNrExtM
  GDX->GDX_CODCRM := cCodCRM
  GDX->GDX_CODLOC := cCodLoc
  GDX->GDX_CODPRE := HS_RPreMed(cCodCRM, cCodLoc)
  GDX->GDX_DATLAN := dDataBase
  GDX->GDX_TIPLAN := IIF(nValLan>0, "1", "0")
  GDX->GDX_TIPMOV := "0"    //Gerado
  GDX->GDX_VALLAN := nValLan
  GDX->GDX_HISLAN := FS_HisLan("M", cAnoMes, cCodLoc)
  GDX->GDX_CODCPG := cTitulo
  GDX->GDX_LOGARQ := HS_LogArq()
 MsUnlock()

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GTitP  บ Autor ณAlessandro Freire   บ Data ณ  16/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณAbre janela para gera็ใo dos titulos a pagar do teto minimo บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GTitP( aLbTit, cTitulo)

Local oDlgGDX
Local oLbx
Local oCondTit
Local oVctoTit
Local oTipoTit
Local nI, nX
Local oTik        := LoadBitmap(GetResources(), "LBTIK")
Local oNo         := LoadBitmap(GetResources(), "LBNO")
Local cLbx        := " "
Local aTitulo     := {}
Local nContFor    := 0
Local cCondTit    := Space(Len(SE4->E4_CODIGO))
Local dVctoTit    := dDataBase
Local cTipoTit    := Space(Len(SE2->E2_TIPO))
Local cQuery      := ""
Local nValor      := 0
Local nOpcA    := 0
Local cE2_Num     := ""
Local cValtit     := ""
Local lTit        := .T.

Private lMSHelpAuto := .T. // para nao mostrar os erro na tela
Private lMSErroAuto := .f. // inicializa como falso, se voltar verdadeiro e'que deu erro

If Empty(aLbTit)
 HS_MsgInf(STR0077,STR0082, STR0123) //"Nใo hแ informa็๕es para gerar os titulos","Atencao" //"Janela para gera็ใo dos titulos a pagar teto minimo"
 Return({})
EndIf

aSort(aLbTit,,, {|X, Y| X[3] < Y[3]})

DEFINE MSDIALOG oDlgGDX TITLE cTitulo From 010,010 to 040,101 of oMainWnd

@ 011, 001 LISTBOX oLbx ;
               VAR cLbx ;
            FIELDS HEADER " ", STR0078, STR0079 ; //"Valor"###"Prestador"
              SIZE 360, 190 ;
                OF oDlgGDX PIXEL ;
                ON DBLCLICK(FS_Marc(oLbx, aLbTit))

oLbx:SetArray(aLbTit)
oLbx:bLine:= {||{IIf(!aLbTit[oLbx:nAt, 1], oNo, oTik), aLbTit[oLbx:nAt, 2],aLbTit[oLbx:nAt, 3]}}
          
@ 209, 110 Say STR0080 OF oDlgGDX PIXEL COLOR CLR_BLUE //"Referencia"
@ 207, 140 MsGet oVctoTit Var dVctoTit OF oDlgGDX PIXEL COLOR CLR_BLACK
         
@ 209, 190 Say STR0111 OF oDlgGDX PIXEL COLOR CLR_BLUE //"Cond.Pagto"
@ 207, 220 MsGet oCondTit Var cCondTit F3 "SE4" OF oDlgGDX Valid FS_CPgTit(cCondTit) PIXEL COLOR CLR_BLACK

@ 209, 290 Say STR0073 OF oDlgGDX PIXEL COLOR CLR_BLUE //"Tipo"
@ 207, 310 MsGet oTipoTit Var cTipoTit F3 "05"  OF oDlgGDX Valid FS_TipTit(cTipoTit) PIXEL COLOR CLR_BLACK

nOpcA := 0
ACTIVATE MSDIALOG oDlgGDX CENTERED ON INIT EnchoiceBar(oDlgGDX, {|| nOpcA :=1, IIF(FS_VldTit(dVctoTit, cCondTit, cTipoTit), oDlgGDX:End(), nOpcA := 0)}, ;
                                                                {||nOpcA := 0, oDlgGDX:End()} )

If nOpcA == 0
 Return({})
EndIf

Return({cTipoTit, dVctoTit, cCondTit})

          
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GeraTitบ Autor ณCibele Peria        บ Data ณ  09/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณGera o titulo no contas a pagar                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GeraTit(aLbTit, cHist, cPref, aRetTit)
 Local cTipoTit  := aRetTit[1]
 Local dVctoTit  := aRetTit[2]
 Local cCondPag  := aRetTit[3]
 Local cE2_Num   := ""
 Local aTitulo   := {}
 Local aParcelas := Condicao(aLbTit[11], cCondPag, 0, dVctoTit)
 Local nPar      := 0
 Local lRet      := .T.
 Local cValTit   := 0
 Local cMultNat  := "0"
  
 Private lMSHelpAuto := .T. // para nao mostrar os erro na tela
 Private lMSErroAuto := .F. // inicializa como falso, se voltar verdadeiro e' que deu erro
 
 If aLbTit[11] == 0
  Return()
 Endif 
 
 If GETMV("MV_MULNATP") //Multiplas Naturezas
  aColsSev	 	:= {} //Arrays privates utilizados pelo FINA050
  aHeaderSev	:= {}
  cMultNat   := "1"
  cValTit    := StrTran(aLbTit[2],".","")
  lRet       := HS_MntGEV(VAL(StrTran(cValTit,",","."))) //Monta aCols e aHeader utilizado na multipla natureza
 EndIf

 If lRet
  cE2_Num      := FS_E2Num(cPref)                             
  For nPar := 1 to len(aParcelas)  
   aTitulo      :={{"E2_FILIAL" , xFilial("SE2")                , Nil}, ;
                   {"E2_PREFIXO", cPref                          , Nil}, ;
                   {"E2_NUM"    , cE2_Num                        , Nil}, ;
                   {"E2_PARCELA", Str(nPar, 1)                   , Nil}, ;
                   {"E2_TIPO"   , cTipoTit                       , Nil}, ;
                   {"E2_NATUREZ", aLbTit[6]                      , Nil}, ;
                   {"E2_FORNECE", aLbTit[4]                      , Nil}, ;
                   {"E2_LOJA"   , aLbTit[5]                      , Nil}, ;
                   {"E2_EMISSAO", dDataBase            	          , Nil}, ;
                   {"E2_VENCTO" , aParcelas[nPar, 1]             , Nil}, ;
                   {"E2_VENCREA", DataValida(aParcelas[nPar, 1]) , Nil}, ;
                   {"E2_VALOR"  , aParcelas[nPar, 2]             , Nil}, ;
                   {"E2_VLCRUZ" , aParcelas[nPar, 2]             , Nil}, ;
                   {"E2_ORIGEM" , "HSPAHM34"                     , Nil}, ;                 
                   {"E2_HIST"   , cHist                          ,Nil}, ; 
                   {"E2_MULTNAT", cMultNat                        ,NIL}}
  
   MSExecAuto({|x,z,y| FINA050(x,z,y)}, aTitulo,, 3)
   If lMSErroAuto
    MostraErro()
    Return()
   EndIf
                                 
  Next nPar
 Else
  HS_MsgInf(STR0124, STR0082, STR0125) //"Gera็ใo do Contas a Pagar cancelada, dados necessarios para Multiplas Naturezas nao informados"###"Aten็ใo"###"Verifique os dados"
 EndIf  
 
Return(cE2_Num) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_tiptit บAutor  ณalessandro freire   บ Data ณ  17/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a valida็ใo do tipo do titulo                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STATIC FUNCTION FS_TipTit(cTipoTit)   
 Local aArea := GetArea(), lRet := .T.

 DbSelectArea("SX5")
 If !(dbSeek(cFilial+"05"+cTipoTit)) .Or. !NewTipCart(cTipoTit,"2")
  HS_MsgInf(STR0081, STR0082 + " " + STR0048, STR0001) //"Tipo de tํtulo nใo encontrado"###"Titulos no Contas a Pagar"###"Extrato Medico"
  lRetorna := .F.
 Endif

 RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_CPgTit บAutor  ณ Cibele Peria       บ Data ณ  20/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณConsistencia da condicao de pagamento selecionada na gera - บฑฑ
ฑฑบ          ณcao dos titulos no contas a pagar.                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_CPgTit(cCondTit)
 Local aArea := GetArea(), lRet := .T.
                         
 If !(lRet := !Empty(cCondTit))
  HS_MsgInf(STR0114, STR0082 + " " + STR0048, STR0001) //"Por favor, informe a condicao de pagamento do titulo"###"Titulos no Contas a Pagar"###"Extrato Medico"
 Else 
  DbSelectArea("SE4")
  DbSetOrder(1)
  If !(lRet := DbSeek(xFilial("SE4") + cCondTit))
   HS_MsgInf(STR0112, STR0082 + " " + STR0048, STR0001) //"Condicao de pagamento nao cadastrada"###"Titulos no Contas a Pagar"###"Extrato Medico"   
  ElseIf !(lRet := (SE4->E4_TIPO <> "9"))
   HS_MsgInf(STR0113, STR0048, STR0001) //"Condicao de pagamento invalida (tipo = 9)"###"Titulos no Contas a Pagar"###"Extrato Medico"     
  Endif
 Endif
 RestArea(aArea)  
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_E2Num  บ Autor ณ                    บ Data ณ             บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera o codigo do Titulo                                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_E2Num(cMV_PrefCPH)
Local cE2_Num := Space(Len(SE2->E2_NUM)), cAliasOld := Alias(), aArea :=HS_SavArea({{"SE2", 0, 0}})
Local cNextPref := ""

 DbSelectArea("SE2")
 DbSetOrder(1)
 DbSeek(xFilial("SE2") + cMV_PrefCPH)
 If !Found()
  cE2_Num := StrZero(1, Len(SE2->E2_NUM))
 Else
  cNextPref := PadR(Soma1(cMV_PrefCPH, Len(cMV_PrefCPH)),Len(SE2->E2_PREFIXO))
  If DbSeek(xFilial("SE2") + cNextPref)
   While !Bof() .And. SE2->E2_PREFIXO # cMV_PrefCPH
    DbSkip(-1)
   End
  Else
   DbSkip(-1)
  EndIf
  cE2_Num := Soma1(SE2->E2_NUM, Len(SE2->E2_NUM))
  While dbSeek(xFilial("SE2")+cMV_PrefCPH+cE2_Num)
  cE2_Num := Soma1(cE2_Num, Len(SE2->E2_NUM))
  Enddo
 EndIf

 HS_ResArea(aArea)
 DbSelectArea(cAliasOld)
Return(cE2_Num)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ValMin บ Autor ณ Cibele Peria       บ Data ณ 01/06/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Obtem os Prestadores/Setor que trabalham com pagamento     บฑฑ
ฑฑบ          ณ minimo e retorna vetor com os valores correspondentes      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_ValMin(cAnoMes, cCodPre_De, cCodPre_Ate, cCodCRM_De, cCodCRM_Ate, cCodLoc_De, cCodLoc_Ate)
 Local cAliasOld := Alias()
 Local cSQL      := ""
 Local nVlMinM   := 0
 Local aRet      := {} 
                    
 cSQL := "SELECT GEF1.GEF_CODPRE, GEF1.GEF_CODLOC, GEF1.GEF_DATVIG, GEF1.GEF_VALTET, GEF1.GEF_VLMIND "
 cSQL += "FROM " + RetSQLName("GEF") + " GEF1 "
 cSQL += "WHERE GEF1.GEF_FILIAL = '" + xFilial("GEF") + "' AND GEF1.D_E_L_E_T_ <> '*' "
 If !Empty(cCodPre_De)
  cSQL += "AND GEF1.GEF_CODPRE >= '" + cCodPre_De + "' "
 Endif 
 If !Empty(cCodPre_Ate)
  cSQL += "AND GEF1.GEF_CODPRE <= '" + cCodPre_Ate + "' "
 Endif 
 If !Empty(cCodLoc_De)
  cSQL += "AND GEF1.GEF_CODLOC >= '" + cCodLoc_De + "' "
 Endif 
 If !Empty(cCodLoc_Ate)
  cSQL += "AND GEF1.GEF_CODLOC <= '" + cCodLoc_Ate + "' "
 Endif 

 cSQL += "AND GEF1.GEF_DATVIG = (SELECT MAX(GEF2.GEF_DATVIG) "
 cSQL += "FROM " + RetSQLName("GEF") + " GEF2 "
 cSQL += "WHERE GEF2.GEF_FILIAL = '" + xFilial("GEF") + "' AND GEF2.D_E_L_E_T_ <> '*' "
 If !Empty(cAnoMes)
  cSQL += "AND SUBSTRING(GEF2.GEF_DATVIG, 1, 6) <= '" + cAnoMes + "' "
 Endif
 cSQL += "AND GEF2.GEF_DATVIG <= '" + DtoS(dDataBase) + "') "

 cSQL += "ORDER BY GEF1.GEF_CODPRE, GEF1.GEF_CODLOC"

 cSQL := ChangeQuery(cSQL)
 TCQUERY cSQL NEW ALIAS "MIN"
 DbSelectArea("MIN")
 DbGoTop()
 
 While !Eof()
  
  If Empty(cAnoMes)
   nVlMinM := 0
  ElseIf MIN->GEF_VALTET > 0
   nVlMinM := MIN->GEF_VALTET
  Else
   nVlMinM := MIN->GEF_VLMIND * F_UltDia(STOD(cAnoMes+"01"))
  Endif
   
  aAdd(aRet, {MIN->GEF_CODPRE, ;     //1-Codigo do Prestador
              MIN->GEF_CODLOC, ;     //2-Codigo do Setor  
              MIN->GEF_DATVIG, ;     //3-Data de vigencia
              MIN->GEF_VALTET, ;     //4-Valor Minimo
              MIN->GEF_VLMIND, ;     //5-Valor minimo 
              nVlMinM,         ;     //6-Valor Minimo do Mes de referencia (vai ser calculado com base nos itens 4 e 5 e o mes de referencia)
              0, ;                   //7-Valor da Producao do Mes de referencia
              0, ;                   //8-Valor do Titulo
              0, ;                   //9-Numero do REcno do registro GEG correspondente
              "", ;                  //10-Numero do titulo do pagamento minimo, se houver
              {}  })                 //11-Array contendo as ocorrencias da array que contem os lancamentos por medico
  DbSkip()
 End
 
 DbCloseArea() 
 DbSelectArea(cAliasOld)

Return(aRet)

Static Function FS_VldTit(dVctoTit, cCondTit, cTipoTit)
 Local lRet := .F.

 If Empty(dVctoTit)
  HS_MsgInf(STR0114, STR0082 + " " + STR0048, STR0001) //"Por favor, informe a data de vencimento do titulo"###"Titulos no Contas a Pagar"###"Extrato Medico" 
 ElseIf dVctoTit < dDataBase
  HS_MsgInf(STR0115, STR0082 + " " + STR0048, STR0001) //"Data de vencimento do titulo invalida"###"Titulos no Contas a Pagar"###"Extrato Medico" 
 ElseIf Empty(cCondTit)
  HS_MsgInf(STR0116, STR0082 + " " + STR0048, STR0001) //"Por favor, informe a condicao de pagamento do titulo"###"Titulos no Contas a Pagar"###"Extrato Medico"
 ElseIf Empty(cTipoTit)
  HS_MsgInf(STR0117, STR0082 + " " + STR0048, STR0001) //"Por favor, informe o tipo do titulo"###"Titulos no Contas a Pagar"###"Extrato Medico"
 Else
  lRet := .T.
 Endif
     
Return(lRet)

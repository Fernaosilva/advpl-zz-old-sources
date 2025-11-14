#INCLUDE "HSPAHM03.ch"
#INCLUDE "protheus.CH"
#INCLUDE "TopConn.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHM03  บ Autor ณ Jose Orfeu         บ Data ณ  15/03/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fun็๕es de tratamento e montagem de browse (GetDados)      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function HS_GDPesqu(aHPesq, aCPesq, oGDPesq, oDlgUse, nPosUse, lAlinhaH)

 Local nCpoF   := 1, aIPesq := {}
 Local nPosIni := 11, oDlgP, oCpoP, nCpoS := "XX", oChvP, cChvP := ""
 Local cPict   := "@!", cAliasOld := Alias()
 
 Default aHPesq   := oGDPesq:aHeader
 Default aCPesq   := oGDPesq:aCols                                        
 Default lAlinhaH := .F.
 
 oDlgP   := IIF(oDlgUse <> Nil, oDlgUse, oDlgP)
 nPosIni := IIF(nPosUse <> Nil, nPosUse, nPosIni)
 
 DbSelectArea("SX3")          
 DbSetOrder(2)
 
 For nCpoF := 1 To Len(aHPesq)
  If aHPesq[nCpoF][8] # "N" .And. aHPesq[nCpoF][3] # "@BMP"
   If nCpoS == "XX"
    nCpoS := StrZero(nCpoF, 2)
   EndIf
    
   If DbSeek(aHPesq[nCpoF][2])
    aAdd(aIPesq, StrZero(nCpoF, 2) + "=" + SX3->X3_DESCRIC)
   Else                                                    
    aAdd(aIPesq, StrZero(nCpoF, 2) + "=" + aHPesq[nCpoF][1])
   EndIf 
  EndIf 
 Next                
 
 DbSetOrder(1)
 DbSelectArea(cAliasOld)
  
 FS_PreP(@cChvP, @cPict, aHPesq, Val(nCpoS))
    
 If oDlgUse == Nil
  DEFINE MSDIALOG oDlgP TITLE OemToAnsi(STR0002) From 5, 14 To 11, 76 Of oMainWnd //"Pesquisar"
 EndIf 
 
 @ nPosIni, 004 MsComboBox oCpoP Var nCpoS Color CLR_BLACK Size 100, 010 Items aIPesq On Change(FS_PreP(@cChvP, @cPict, aHPesq, Val(nCpoS), oChvP)) Of oDlgP Pixel
 
 If lAlinhaH

  @ nPosIni, 105 MSGet oChvP Var cChvP Picture cPict Size 100, 010 Of oDlgP Pixel Color CLR_BLACK
  
  oBtn1 := tButton():New(nPosIni, 205, STR0002, oDlgP, {|| IIF(FS_EfeP(cChvP, Val(nCpoS), aCPesq, oGDPesq, cPict), oDlgP:End(), .F.)}, 030, 012,,,, .T.)    //"Pesquisar"
  If oDlgUse == Nil
   oBtn2 := tButton():New(nPosIni, 236, STR0004, oDlgP, {|| oDlgP:End()}, 030, 012,,,, .T.)    //"Cancelar"
  EndIf

 Else

  @ nPosIni + 013, 004 MSGet oChvP Var cChvP Picture cPict Size 200, 010 Of oDlgP Pixel Color CLR_BLACK
  
  oBtn1 := tButton():New(nPosIni, 209, STR0002, oDlgP, {|| IIF(FS_EfeP(cChvP, Val(nCpoS), aCPesq, oGDPesq, cPict), oDlgP:End(), .F.)}, 030, 012,,,, .T.)    //"Pesquisar"
  If oDlgUse == Nil
   oBtn2 := tButton():New(nPosIni + 013, 209, STR0004, oDlgP, {|| oDlgP:End()}, 030, 012,,,, .T.)    //"Cancelar"
  EndIf
  
 EndIf 
  
 If oDlgUse == Nil 
  ACTIVATE MSDIALOG oDlgP CENTERED
 EndIf 
Return(Nil)

Static Function FS_PreP(cChvP, cPict, aHPesq, nCSel, oChvP)

 cPict := aHPesq[nCSel][3]
 If Empty(AllTRIM(cPicT))
  cPict := "@!"
 EndIf 
                         
 If aHPesq[nCSel][8] == "C"
  cChvP := Space(aHPesq[nCSel][4])
 ElseIf aHPesq[nCSel][8] == "N" 
  cChvP := 0
 ElseIf aHPesq[nCSel][8] == "D"
  cChvP := dDataBase
 Else
  cChvP := Space(Len(aHPesq[nCSel][4])) 
 EndIf
                             
 If oChvP # Nil
  oChvP:Refresh()
 EndIf
Return(.T.)                                   


Static Function FS_EfeP(cChvP, nCSel, aCPesq, oGDPesq, cPict)

 Local nPosV := 0, lRet := .T. 
 
 aCPesq := oGDPesq:aCols
                                                            
 If ValType(cChvP) # "D"
  cChvP := AllTrim(cChvP)
 EndIf                                                                                    
                                                         
 If ValType(cChvP) == "D"
  aCPesq := aSort(aCPesq ,,, {| X, Y | DTOS(X[nCSel]) < DTOS(Y[nCSel])})
  nPosV  := aScan(aCPesq , {| aVet | DTOS(aVet[nCSel]) == DTOS(cChvP) })    
 Else
  aCPesq := aSort(aCPesq,,, {| X, Y | X[nCSel] < Y[nCSel]})
  nPosV  := aScan(aCPesq, {| aVet | SubStr(aVet[nCSel], 1, Len(cChvP)) == cChvP})  
 EndIf 

 If nPosV > 0
  oGDPesq:SetArray(aCPesq)
  oGDPesq:oBrowse:Refresh()
  oGDPesq:oBrowse:nAt := nPosV
  oGDPesq:oBrowse:SetFocus()
 Else 
  HS_MsgInf(STR0003, STR0001, STR0002)  //"Registro nใo encontrado"###"Aten็ใo"###"Pesquisar"
  lRet := .F.
 EndIf                                               
Return(lRet)

// Parametro aJoin Ex.:
// aAdd(aJoin, {RetSqlName("SB1") + " SB1", "SB1.B1_DESC" , "SB1.B1_FILIAL = '" + xFilial("SB1") + "' AND SB1.D_E_L_E_T_ <> '*' AND SB1.B1_COD = GD5.GD5_CODDES", "GD5_DDESPE"})
//              Arquivo e Alias           , Campo origem  , Condi็ใo de relacionamento entre os arquivos                                                       , Campo destino


Function HS_BDados(cAlias, aHDados, aCDados, nUDados, nOrd, lFilial, cCond, lStatus, cCpoLeg, cLstCpo, cElimina, cCpoNao, lCriaVazio, cCpoMar, cMarDef, lLstCpo, aLeg, lEliSql, lOrderBy, cCposGrpBy, cGroupBy, aCposIni, aJoin, aCposCalc, cOrderBy, aCposVis, aCposAlt)

 Local aArea := HS_SavArea({{Alias(), 0, 0}}), nCol := 0, nTotItens := 0, cCampo := "", nForCpos := 0, aVCposOld := {}, nCposOld := 0 
 Local cSql := "", cCposSql := "", cCondSql := ""
 Local nACond := 0, aArqCond := IIF(aJoin == Nil, {}, aJoin), cArqLst := RetSqlName(cAlias) + " " + cAlias
	
	Private lGFR := HS_LocTab("GFR", .F.)  
 
 Default aLeg       := {{".T.", "BR_AZUL"}}
 Default aCposCalc  := {}
 Default lEliSql    := .T.
 Default lOrderBy   := .T.
 Default lLstCpo    := .F.
 Default lCriaVazio := .T.
 Default cMarDef    := "'LBNO'"
 Default aCposVis   := {}
 Default aCposAlt   := {}
 Default nUDados    := 0
 Default lFilial    := .T.                                         
 
 // Para garantir valor l๓gico ao campo lFilial
 lFilial := IIF(ValType(lFilial) <> "L", .T., lFilial)
 
 // Para garantir valor l๓gico ao campo lStatus
 lStatus := IIF(ValType(lStatus) <> "L", .F., lStatus)
 
 //Salva valor das variaveis de memoria para restaurar no final
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek(cAlias)
 While SX3->X3_ARQUIVO == cAlias
  If Type("M->" + SX3->X3_CAMPO ) <> "U"
   aAdd(aVCposOld, {"M->" + SX3->X3_CAMPO , &("M->" + SX3->X3_CAMPO) })
  EndIf 
  SX3->(DbSkip())
 End
  
 cLstCpo := IIF(cLstCpo == Nil, "", cLstCpo)
                                            
 DbSelectArea("SX3")
 If cCpoMar # Nil                      
  DbSetOrder(2)
  If DbSeek(PadR(AllTrim(cCpoMar), 10))
   nUDados++
   aAdd(aHDados, FS_Sx3Defs(.T., PadR(AllTrim(cCpoMar), 10), 1))
  EndIf 
 EndIf
 
 If lStatus
  nUDados++                
  aAdd(aHDados, FS_Sx3Defs(.T., "HSP_STAREG", 1, "'BR_VERMELHO'"))
 EndIf                                                                   
 
 If cCpoLeg # Nil
  DbSetOrder(2)
  If DbSeek(PadR(AllTrim(cCpoLeg), 10))
   nUDados++
   aAdd(aHDados, FS_Sx3Defs(.T., PadR(AllTrim(cCpoLeg), 10), SX3->X3_TAMANHO))
  EndIf
 EndIf
                
 If aCposIni # Nil
  For nForCpos := 1 To Len(aCposIni)     
   DbSetOrder(2)
   If DbSeek(PadR(AllTrim(aCposIni[nForCpos]), 10))
    nUDados++      
    aAdd(aHDados, FS_Sx3Defs(.F., PadR(AllTrim(aCposIni[nForCpos]), 10),,,, aCposVis, aCposAlt))
   EndIf 
  Next
 EndIf 
 
 DbSetOrder(1)
 DbSeek(cAlias)
 While !Eof() .And. SX3->X3_ARQUIVO == cAlias
  If cLstCpo == "ALL" .Or. ;
     (X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" .And. ;
      IIF(aCposIni == Nil, .T., aScan(aCposIni, SX3->X3_CAMPO) == 0) .And. ;
      IIF(cCpoLeg == Nil, .T., SX3->X3_CAMPO # PadR(AllTrim(cCpoLeg), 10)) .And. ;
      IIF(cCpoMar == Nil, .T., SX3->X3_CAMPO # PadR(AllTrim(cCpoMar), 10)) .And. ;
      IIF(cCpoNao == Nil, .T., !(SX3->X3_CAMPO $ cCpoNao))) .And. !lLstCpo .Or. ;
     (IIF(!Empty(cLstCpo), SX3->X3_CAMPO $ cLstCpo, lLstCpo))
        
   nUDados++      

   aAdd(aHDados, FS_Sx3Defs(.F., SX3->X3_CAMPO,,,, aCposVis, aCposAlt))
  EndIf
  
  If SX3->X3_CONTEXT # "V"
   cCposSql += IIF(!Empty(cCposSql), ", ", "") + cAlias + "." + AllTrim(SX3->X3_CAMPO)
  EndIf
    
  DbSkip()
 EndDo   
 
 If Len(aCposCalc) > 0
  For nForCpos := 1 To Len(aCposCalc)     
   DbSetOrder(2)
   If DbSeek(PadR(AllTrim(aCposCalc[nForCpos, 1]), 10))
    nUDados++      
    aAdd(aHDados, FS_Sx3Defs(.F., aCposCalc[nForCpos, 3],,, aCposCalc[nForCpos, 2]))
   EndIf 
  Next
 EndIf                                                                   
 
 If cCond # Nil
  If cAlias $ "GD5/GD6/GD7/GE5/GE6/GE7"
   If cAlias $ "GD5/GE5"
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("SB1") + " SB1A", "SB1A.B1_DESC" , IIF(lFilial, "SB1A.B1_FILIAL  = '" + xFilial("SB1") + "' AND ", "") + "SB1A.D_E_L_E_T_ <> '*' AND SB1A.B1_COD = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODDES", PrefixoCpo(cAlias) + "_DDESPE"})
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("SB1") + " SB1B", "SB1B.B1_DESC" , IIF(lFilial, "SB1B.B1_FILIAL  = '" + xFilial("SB1") + "' AND ", "") + "SB1B.D_E_L_E_T_ <> '*' AND SB1B.B1_COD = " + cAlias + "." + PrefixoCpo(cAlias) + "_PROALT", PrefixoCpo(cAlias) + "_DPRALT"})
   ElseIf cAlias $ "GD6/GE6"
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GAA") + " GAA", "GAA.GAA_DESC"  , IIF(lFilial, "GAA.GAA_FILIAL = '" + xFilial("GAA") + "' AND ", "") + "GAA.D_E_L_E_T_ <> '*' AND GAA.GAA_CODTXD = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODDES", PrefixoCpo(cAlias) + "_DDESPE"})
   ElseIf cAlias $ "GD7/GE7"
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GA7") + " GA7", "GA7.GA7_DESC"  , IIF(lFilial, "GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND ", "") + "GA7.D_E_L_E_T_ <> '*' AND GA7.GA7_CODPRO = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODDES", PrefixoCpo(cAlias) + "_DDESPE"})
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("SRA") + " SRA", "SRA.RA_NOME"   , IIF(lFilial, "SRA.RA_FILIAL  = '" + xFilial("SRA") + "' AND ", "") + "SRA.D_E_L_E_T_ <> '*' AND SRA.RA_CODIGO  = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODCRM", PrefixoCpo(cAlias) + "_NOMMED"})
    aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GMC") + " GMC", "GMC.GMC_DESATO", IIF(lFilial, "GMC.GMC_FILIAL = '" + xFilial("GMC") + "' AND ", "") + "GMC.D_E_L_E_T_ <> '*' AND GMC.GMC_CODATO = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODATO", PrefixoCpo(cAlias) + "_DESATO"})
    
    If lGFR
    	aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GFR") + " GFR", "GFR.GFR_DSESPE" , IIF(lFilial, "GFR.GFR_FILIAL  = '" + xFilial("GFR") + "' AND ", "") + "GFR.D_E_L_E_T_ <> '*' AND GFR.GFR_CDESPE = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODESP", PrefixoCpo(cAlias) + "_NOMESP"})
				Else
					aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("SX5") + " SX5", "SX5.X5_DESCRI" , IIF(lFilial, "SX5.X5_FILIAL  = '" + xFilial("SX5") + "' AND ", "") + "SX5.D_E_L_E_T_ <> '*' AND SX5.X5_TABELA = 'EM' AND SX5.X5_CHAVE = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODESP", PrefixoCpo(cAlias) + "_NOMESP"})    
    EndIf
    
   EndIf 
   
   aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GA1") + " GA1", "GA1.GA1_DESC"  , IIF(lFilial, "GA1.GA1_FILIAL = '" + xFilial("GA1") + "' AND ", "") + "GA1.D_E_L_E_T_ <> '*' AND GA1.GA1_CODPCT = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODPCT", PrefixoCpo(cAlias) + "_DESPCT"})
   aAdd(aArqCond, {" LEFT JOIN " + RetSqlName("GAF") + " GAF", "GAF.GAF_DESKIT", IIF(lFilial, "GAF.GAF_FILIAL = '" + xFilial("GAF") + "' AND ", "") + "GAF.D_E_L_E_T_ <> '*' AND GAF.GAF_CODKIT = " + cAlias + "." + PrefixoCpo(cAlias) + "_CODKIT", PrefixoCpo(cAlias) + "_DESKIT"})
  EndIf  
   
  For nACond := 1 To Len(aArqCond)
   If !Empty(aArqCond[nACond, 1]) .And. !Empty(aArqCond[nACond, 3])
    cArqLst += aArqCond[nACond, 1] + " ON " + aArqCond[nACond, 3] + " "
   EndIf
    
   If !Empty(aArqCond[nACond, 2])
    cCposSql += ", " + aArqCond[nACond, 2] + " " + aArqCond[nACond, 4]
   EndIf
  Next
    
  cSql := "SELECT " + IIF(cCposGrpBy # Nil, cCposGrpBy, cCposSql) + " FROM " + cArqLst + " " + ;
          "WHERE " + IIF(lFilial, cAlias + "." + PrefixoCpo(cAlias) + "_FILIAL = '" + xFilial(cAlias) + "' AND ", "") + cAlias + ".D_E_L_E_T_ <> '*'"

  If !Empty(cCond)
   cCondSql := cCond
   cCondSql := StrTran(cCondSql, "." , "" )
   cCondSql := StrTran(cCondSql, "->", ".")
   cCondSql := StrTran(cCondSql, "==", "=")
   cCondSql := StrTran(cCondSql, "#", "<>")
   cSql += " AND (" + cCondSql + ")"
  EndIf                                                              		
   
  If !Empty(cElimina) .And. lEliSql
   cCondSql := cElimina
   cCondSql := StrTran(cCondSql, "." , "" )
   cCondSql := StrTran(cCondSql, "->", ".")
   cCondSql := StrTran(cCondSql, "==", "=")
   cCondSql := StrTran(cCondSql, "#", "<>")
   cSql += " AND NOT (" + cCondSql + ")"
  EndIf 
   
  If cGroupBy # Nil
   cSql += " GROUP BY " + cGroupBy
  EndIf
                                  
  If lOrderBy
   cSql += " ORDER BY " + IIF(cOrderBy # Nil, cOrderBy, SqlOrder((cAlias)->(IndexKey(nOrd))))
  EndIf 
  
  cSql := ChangeQuery(cSql)
   
  If "MSSQL" $ Upper(TCGetDB())
   cSql := StrTran(cSql, "||", "+")
  EndIf
  
  ConOut("HS_BDados [" + cSql + "]")
   
  TCQuery cSql New Alias "TMP" + cAlias
  
  For nCol := 1 To Len(aHDados)
   If aHDados[nCol, 10] <> "V" .And. aHDados[nCol, 08] $ "D/N"
    TCSetField("TMP" + cAlias, aHDados[nCol, 02], aHDados[nCol, 08], aHDados[nCol, 04], aHDados[nCol, 05])
   EndIf
  Next
   
  cMarDef := StrTran(cMarDef, cAlias + "->", "TMP" + cAlias + "->")
   
  cAlias := "TMP" + cAlias
  DbSelectArea(cAlias)
  
  While !Eof()
   If cElimina # Nil .And. !lEliSql .And. &(cElimina)
    DbSkip()
    Loop
   EndIf
  
   aAdd(aCDados, Array(nUDados + 1))
   For nCol := 1 To nUDados
    If (nForCpos := aScan(aCposCalc, {| aVet | aVet[3] == aHDados[nCol, 2]})) > 0
     aCDados[Len(aCDados), nCol] := &(aCposCalc[nForCpos, 4])
    ElseIf aHDados[nCol, 2] == PadR(AllTrim(cCpoMar), 10)
     aCDados[Len(aCDados), nCol] := &(cMarDef)
    ElseIf aHDados[nCol, 2] == PadR(AllTrim(cCpoLeg), 10)
     aCDados[Len(aCDados), nCol] := FS_LegBD(aLeg)
    ElseIf aHDados[nCol, 2] == "HSP_STAREG"
     aCDados[Len(aCDados), nCol] := "BR_VERDE"
    Else
     If aHDados[nCol, 10] # "V"      
      aCDados[Len(aCDados), nCol] := FieldGet(FieldPos(aHDados[nCol, 2]))
     Else 
      aCDados[Len(aCDados), nCol] := FS_RPadrao(cAlias, aHDados[nCol], aArqCond)
     EndIf 
      
     cCampo    := "M->" + aHDados[nCol, 2]
     &(cCampo) := aCDados[Len(aCDados), nCol]
    EndIf 
   Next                                     
   aCDados[Len(aCDados), nUDados + 1] := .F.
   nTotItens++
  
   DbSelectArea(cAlias)
   DbSkip()
  EndDo
 EndIf

 If Empty(aCDados) .And. lCriaVazio
  aAdd(aCDados, Array(nUDados + 1))

  For nCol := 1 To nUDados
   If (nForCpos := aScan(aCposCalc, {| aVet | aVet[3] == aHDados[nCol, 2]})) > 0
    aCDados[Len(aCDados), nCol] := &(aCposCalc[nForCpos, 4])
   ElseIf aHDados[nCol, 2] == PadR(AllTrim(cCpoMar), 10)
    aCDados[Len(aCDados), nCol] := &(cMarDef)
   ElseIf aHDados[nCol, 2] == PadR(AllTrim(cCpoLeg), 10)
    aCDados[Len(aCDados), nCol] := FS_LegBD(aLeg)
   ElseIf aHDados[nCol, 2] == "HSP_STAREG"
    aCDados[Len(aCDados), nCol] := "BR_VERMELHO"
   Else
    aCDados[Len(aCDados), nCol] := FS_RPadrao(cAlias, aHDados[nCol], aArqCond) //CriaVar(aHDados[nCol, 2])
   
    cCampo    := "M->" + aHDados[nCol, 2]
    &(cCampo) := aCDados[Len(aCDados), nCol]
   EndIf 
  Next

  aCDados[Len(aCDados), nUDados + 1] := .F.
 EndIf                              
 
 If cCond # Nil
  DbSelectArea(cAlias)
  DbCloseArea()
 EndIf 
       
 HS_ResArea(aArea)
 DbSelectArea(aArea[1][1])          
 
 For nCposOld := 1 To Len(aVCposOld)
  &(aVCposOld[nCposOld, 1]) := aVCposOld[nCposOld, 2]
 Next
Return(nTotItens)            



Static Function FS_Sx3Defs(lBmpCpo, cNomCpo, nTamCpo, cRelaca, cTitulo, aCposVis, aCposAlt, cPictur)

 Local aRetSx3 := {}
                                 
 Default cRelaca  := ""
 Default cPictur  := "@BMP"
 Default aCposVis := {}
 Default aCposAlt := {}
 
 aRetSx3 := {IIF(lBmpCpo, " "    , TRIM(IIF(!Empty(cTitulo), cTitulo, X3Titulo()))), ;
             IIF(lBmpCpo, cNomCpo, IIF(!Empty(cNomCpo), cNomCpo, SX3->X3_CAMPO)),	;
             IIF(lBmpCpo, cPictur, SX3->X3_PICTURE ), ;
             IIF(lBmpCpo, nTamCpo, SX3->X3_TAMANHO ), ;
             IIF(lBmpCpo, 0      , SX3->X3_DECIMAL ), ;
             IIF(lBmpCpo, .F.    , SX3->X3_VALID   ), ;
             IIF(lBmpCpo, ""     , SX3->X3_USADO   ), ;
      		     IIF(lBmpCpo, "C"    , SX3->X3_TIPO    ), ;
             IIF(lBmpCpo, ""     , SX3->X3_F3      ), ;
   		        IIF(lBmpCpo, "V"    , SX3->X3_CONTEXT ), ;
             IIF(lBmpCpo, ""     , SX3->X3_CBOX    ), ;
   		        IIF(lBmpCpo, cRelaca, IIF(!Empty(cRelaca), cRelaca, SX3->X3_RELACAO)), ;
             IIF(lBmpCpo, ""     , SX3->X3_WHEN    ), ;
             IIF(lBmpCpo, "V"    , SX3->X3_VISUAL  ), ;
             IIF(lBmpCpo, ""     , SX3->X3_VLDUSER ), ;
             IIF(lBmpCpo, ""     , SX3->X3_PICTVAR ), ;
             IIF(lBmpCpo, ""     , X3Obrigat(SX3->X3_CAMPO))}
                   
 If aScan(aCposVis, cNomCpo) > 0
  aRetSx3[14] := "V"
 ElseIf aScan(aCposAlt, cNomCpo) > 0
  aRetSx3[14] := "A"
 EndIf
                   
Return(aRetSx3)    


                
Static Function FS_RPadrao(cAlias, aCampo, aArqCond)

 Local cRPadrao := "", nPosRet := 0
                                   
 If "TMP" $ cAlias
  If aArqCond # Nil .And. (nPosRet := aScan(aArqCond, {| aVet | aVet[4] == aCampo[2]})) > 0
   cRPadrao := &(cAlias + "->" + aArqCond[nPosRet, 4])
  Else   
   If !Empty(aCampo[12])
    cRPadrao := &(StrTran(aCampo[12], SubStr(cAlias, 4, Len(cAlias) - 3) + "->", cAlias + "->"))
   Else
    cRPadrao := IIF(aCampo[8] == "N", 0, IIF(aCampo[8] == "D", CToD(""), Space(aCampo[4])))
   EndIf 
  EndIf
 ElseIf !Empty(aCampo[12])
  cRPadrao := &(aCampo[12])
 Else
  cRPadrao := IIF(aCampo[8] == "N", 0, IIF(aCampo[8] == "D", CToD(""), Space(aCampo[4])))   
 EndIf 

Return(cRPadrao)



Static Function FS_LegBD(aLeg)

 Local nLeg := 0, cCorLeg := "BR_CINZA"
 
 For nLeg := 1 To Len(aLeg)
  If &(aLeg[nLeg, 1])
   cCorLeg := aLeg[nLeg, 2]
  EndIf 
 Next
  
Return(cCorLeg)
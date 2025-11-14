#INCLUDE "HSPAHA81.CH"
#INCLUDE "PROTHEUS.CH"

Static __RetGH3 := ""  // Var para retorno da SXB

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA81  º Autor ³ José Orfeu         º Data ³  15/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE TABELA DE PRECOS MAT/MED                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Hospitalar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA81()

 Private cCadastro := STR0009 //"Tabela de Preços MAT/MED"
 Private aRotina   := {{OemToAnsi(STR0001), "axPesqui"  , 0, 1}, ;	//01-"Pesquisar" 
                      {OemToAnsi(STR0002) , 'HS_A81Roti', 0, 2}, ; //02-"Visualizar"
                      {OemToAnsi(STR0003) , 'HS_A81Roti', 0, 3}, ; //03-"Incluir" 
                      {OemToAnsi(STR0004) , 'HS_A81Roti', 0, 4}, ; //04-"Alterar" 
                      {OemToAnsi(STR0005) , 'HS_A81Roti', 0, 5}, ; //05-"Excluir" 
                      {OemToAnsi(STR0006) , 'HS_A81Roti', 0, 3}, ; //06-"Gerar"
                      {OemToAnsi(STR0007) , 'HS_A81Roti', 0, 4}, ; //07-"Copiar"
                      {OemToAnsi(STR0012) , 'HS_A81Atu' , 	0, 2}, ;	//08-"Atualizar"
                      {OemToAnsi(STR0008) , 'HS_A81REAJ', 0, 2}}			//09-"Reajuste"

 DbSelectArea("GCA")
 DbSetOrder(1)                                             

 mBrowse(06, 01, 22, 75, "GCA")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³HS_A81Roti³ Autor ³  José Orfeu           ³ Data ³ 15/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento do Cadastro de Tabela De Preços MAT/MED±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_A81Roti(cAliasA81, nRegA81, nOpcA81)

 Local aHGcb  := {}, aCGcb := {}, nUGcb := 0, oEnGca, lBMatMed := .F., nDlgA81 := 0
 Local nGDOpc := IIF(StrZero(aRotina[nOpcA81, 4], 2) $ "03/04", GD_INSERT + GD_UPDATE + GD_DELETE, 0)
 Local cGcaCodTab := "", aSize := {}, aObjects := {}, aInfo := {}, aPObjs := {}
 
 Private aTela := {}, aGets := {}, nLGcb := 0, oGetDados
 Private nGCBCODTAB := 0, nGCBPRODUT    := 0, nGCBDESCRI := 0, nGCBPRCVEN := 0
 Private nGCBPRCVUC := 0, nGCBFATOR     := 0, nGCBATIVO  := 0, nGCBDATVIG	:= 0
 Private cG1RTipo   := "01", cGbiTipKit := ""
                                                                    
 If nOpcA81 == 6 
  If !Pergunte("HSPA81", .T.)
   Return(.F.)
  EndIf
 EndIf

 RegToMemory("GCA", nOpcA81 == 7 .Or. aRotina[nOpcA81, 4] == 3)                                                          
 
 If nOpcA81 == 7
  M->GCA_TIPO := GCA->GCA_TIPO
 EndIf
  
 cGcaCodTab := IIF(nOpcA81 == 7, GCA->GCA_CODTAB, M->GCA_CODTAB)
 
 nLGcb := HS_BDados("GCB", @aHGcb, @aCGcb, @nUGcb, 1, cGcaCodTab, IIF(aRotina[nOpcA81, 4] == 3 .And. nOpcA81 <> 7, Nil, "GCB->GCB_CODTAB == '" + cGcaCodTab + "'"))
 
 nGCBCODTAB := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_CODTAB"})
 nGCBPRODUT := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_PRODUT"})
 nGCBDESCRI := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_DESCRI"})
 nGCBPRCVEN := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_PRCVEN"})          
 nGCBPRCVUC := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_PRCVUC"}) 
 nGCBFATOR  := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_FATOR" })
 nGCBATIVO  := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_ATIVO" })
 nGCBDATVIG := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_DATVIG"})
 nGCBCODPRO := aScan(aHGcb, {|aVet| AllTrim(aVet[2]) == "GCB_CODPRO"})
 
 If nOpcA81 == 6
  Processa({|| lBMatMed := FS_BMatMed(aCGcb, @nLGcb, nUGcb)})
  If !lBMatMed 
   HS_MsgInf(STR0010, STR0011, STR0009) //"Nenhum produto encontrado no período"###"Atenção"###"Tabela de Preços MAT/MED"
   Return(.F.)
  EndIf 
 EndIf
                         
 DbSelectArea("GCA") 

 If nOpcA81 == 6 
  IF MV_PAR09 == 1
   M->GCA_TIPO := "0"
  ElseIf MV_PAR09 == 2
   M->GCA_TIPO := "1"
  EndIf   
 EndIf
 
 DbSelectArea("GCA")
 
 cG1RTipo   := M->GCA_TIPO + "4"
 cGbiTipKit := M->GCA_TIPO
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd(aObjects, {100, 030, .T., .T.})	
 AAdd(aObjects, {100, 058, .T., .T.})	
 AAdd(aObjects, {100, 012, .T., .T., .T.})	
 
 aInfo  := { aSize[1], aSize[2], aSize[3], aSize[4], 0, 0}
 aPObjs := MsObjSize(aInfo, aObjects, .T.)
  
 DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7], 000 To aSize[6], aSize[5] Of oMainWnd Pixel
  oEnGca := MsMGet():New("GCA", nRegA81, nOpcA81,,,,, aPObjs[1],, 3)                          
  oEnGca:oBox:align := CONTROL_ALIGN_TOP
                                                                            
  oGetDados := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], nGDOpc,,,,,, 99999,,,,, aHGcb, aCGcb)
  oGetDados:oBrowse:align := CONTROL_ALIGN_ALLCLIENT                                                      
  oGetDados:bLinhaOk := {|| FS_A81LOk(nLGcb, aCGcb)}
  
  oPPesq	:=	tPanel():New(aPObjs[3, 1], aPObjs[3, 2],, oDlg,,,,,, aPObjs[3, 3], aPObjs[3, 4])
  oPPesq:Align := CONTROL_ALIGN_BOTTOM
  
 HS_GDPesqu( , , oGetDados, oPPesq, 002)        

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nDlgA81 := 1, IIF(oGetDados:TudoOk() .And. Obrigatorio(aGets, aTela), oDlg:End(), nDlgA81 := 0)}, ;
                                                  {|| oDlg:End(), nDlgA81 := 0})

 If nDlgA81 == 1
  FS_GrvA81(nOpcA81)
  
  While __lSx8
   ConfirmSx8()
  End  
 Else
  While __lSx8
   RollBackSxe()
  End            
 EndIf
Return(.T.)


/*********************************************************************************************************/
Static Function FS_A81LOk(nLGcb, aCGcb)

 Local lRet := .T.
 
 If oGetDados:oBrowse:nAt > nLGcb .Or. ;
    oGetDados:aCols[oGetDados:oBrowse:nAt, nGCBPRODUT] <> aCGcb[oGetDados:oBrowse:nAt, nGCBPRODUT] .Or. ;
    oGetDados:aCols[oGetDados:oBrowse:nAt, nGCBDATVIG] <> aCGcb[oGetDados:oBrowse:nAt, nGCBDATVIG]
  lRet := HS_DuplAC(oGetDados:oBrowse:nAt, oGetDados:aCols, {nGCBPRODUT, nGCBDATVIG})
 EndIf 
Return(lRet)


/*********************************************************************************************************/
Static Function FS_GrvA81(nOpcA81)

 Local lAchou := .F., nCntFor := 1
 
 Begin Transaction
  If aRotina[nOpcA81, 4] # 2 // nao for consulta
   If Inclui .Or. Altera
    RecLock("GCA", Inclui .Or. nOpcA81 == 7)
     HS_GrvCpo("GCA")
     GCA->GCA_DATATU := dDataBase
     GCA->GCA_LOGARQ := HS_LogArq()
    MsUnLock()
   Else  // exclusao
    RecLock("GCA", .F., .T.)
     DbDelete()
    MsUnlock()
    WriteSx2("GCA")
   EndIf
                   
   For nCntFor := 1 To Len(oGetDados:aCols)
    If HS_VlbA81(oGetDados:aCols[nCntFor, nGCBPRODUT])
     DbSelectArea("GCB")
     DbSetOrder(1)
     lAchou := DbSeek(xFilial("GCB") + M->GCA_CODTAB + oGetDados:aCols[nCntFor, nGCBPRODUT] + DtoS(oGetDados:aCols[nCntFor, nGCBDATVIG]))
     If Inclui .Or. Altera
      If oGetDados:aCols[nCntFor, Len(oGetDados:aCols[nCntFor])] .And. lAchou // exclusao
       RecLock("GCB", .F., .T.)
        DbDelete()
       MsUnlock()
       WriteSx2("GCB")
      Else
       If !oGetDados:aCols[nCntFor, Len(oGetDados:aCols[nCntFor])]
  	     RecLock("GCB", !lAchou)
  	      HS_GrvCpo("GCB", oGetDados:aCols, oGetDados:aHeader, nCntFor)
  	      GCB->GCB_FILIAL := xFilial("GCB")
  	      GCB->GCB_CODTAB := M->GCA_CODTAB
  	      GCB->GCB_LOGARQ := HS_LOGARQ()
  	     MsUnlock()
  	    EndIf 
  	   EndIf
  	  EndIf
    Else  	
     If lAchou  // opcao exclusao do menu
      RecLock("GCB", .F., .T.)
       DbDelete()
      MsUnlock()
      WriteSx2("GCB")
     EndIf   
    EndIf
   Next
  EndIf
 End Transaction 
Return(.T.)



/*********************************************************************************************************/
Static Function FS_BMatMed(aCGcb, nLGcb, nUGcb)

 Local cAliasOld := Alias()
 Local nOrdSb1   := SB1->(IndexOrd()), nOrdSbm := SBM->(IndexOrd())
 
 aCGcb := {}
 DbSelectArea("SBM")
 DbSetOrder(1)
 DbSeek(xFilial("SBM") + MV_PAR01, .T.)
 
 ProcRegua(SB1->(RecCount()))
 
 While SBM->BM_FILIAL == xFilial("SBM") .And. SBM->BM_GRUPO <= MV_PAR02 .And. !Eof()       
                           
  DbSelectArea("SB1")
  DbSetOrder(4)
  DbSeek(xFilial("SB1") + SBM->BM_GRUPO + MV_PAR03, .T.)
  While SB1->B1_FILIAL == xFilial("SB1") .And. SB1->B1_GRUPO == SBM->BM_GRUPO .And. SB1->B1_COD <= MV_PAR04 .And. !Eof()
   DbSelectArea("GBI")
   DbSetOrder(1)
   DbSeek(xFilial("GBI") + SB1->B1_COD)
   DbSelectArea("SB1")
   
   If (MV_PAR07 == 2 .And. SB1->B1_PRV1 <= 0.00) .Or. ;
      (MV_PAR08 == 2 .And. GBI->GBI_PRODES == "0") .Or. ;
      (Str(MV_PAR09 - 1, 1) <> GBI->GBI_TIPO)
    IncProc(STR0013 + SBM->BM_GRUPO + STR0014 + SB1->B1_COD) //"Grupo - "###" Mat/Med - "
    DbSkip()
    Loop
   EndIf
    
   aAdd(aCGcb, Array(nUGcb + 1))
    
   If nGCBCODTAB > 0
    aCGcb[Len(aCGcb)][nGCBCODTAB] := M->GCA_CODTAB
   EndIf             
    
   If nGCBPRODUT > 0 
    aCGcb[Len(aCGcb)][nGCBPRODUT] := SB1->B1_COD
   EndIf
    
   If nGCBDESCRI > 0
    aCGcb[Len(aCGcb)][nGCBDESCRI] := SB1->B1_DESC
   EndIf
    
   If nGCBPRCVEN > 0
    aCGcb[Len(aCGcb)][nGCBPRCVEN] := SB1->B1_PRV1 * IIF(MV_PAR05 > 0.00, MV_PAR05, 1)
   EndIf
   
   If nGCBPRCVUC > 0
    aCGcb[Len(aCGcb)][nGCBPRCVUC] := SB1->B1_UPRC * IIF(MV_PAR05 > 0.00, MV_PAR05, 1)
   EndIf
    
   If nGCBFATOR > 0
    aCGcb[Len(aCGcb)][nGCBFATOR ] := MV_PAR06
   EndIf
    
   If nGCBATIVO > 0
    aCGcb[Len(aCGcb)][nGCBATIVO ] := IIF(GBI->GBI_PRODES == "0", "0", "1")
   EndIf
   If nGCBDATVIG > 0
    aCGcb[Len(aCGcb)][nGCBDATVIG ] := MV_PAR10
   EndIf
   
   If nGCBCODPRO > 0
    aCGcb[Len(aCGcb)][nGCBCODPRO ] := Space(20)
   EndIf
 
   aCGcb[Len(aCGcb), nUGcb + 1 ] := .F.
   
   IncProc(STR0013 + SBM->BM_GRUPO + STR0014 + SB1->B1_COD) //"Grupo - "###" Mat/Med - "
   
   nLGcb++
   
   DbSkip()
  EndDo                
   
  DbSelectArea("SBM")
  DbSkip()
 EndDo
 
 DbSetOrder(nOrdSbm)
 
 DbSelectArea("SB1")
 DbSetOrder(nOrdSb1)
 
 DbSelectArea(cAliasOld)
Return(Len(aCGcb) > 0)


Function HS_VldA81()

 Local lRet := .F. 
 
 If ReadVar() == "M->GCA_TIPO"
  If !(lRet := !(Len(oGetDados:aCols) > 1 .Or. (Len(oGetDados:aCols) == 1 .And. !Empty(oGetDados:aCols[1, nGCBPRODUT]))))
   HS_MsgInf(STR0021, STR0011, STR0028)//"Alteração não permitida, exclua primeiro os itens da tabela"###"Atenção"###"Validação dos Campos"
  Else
   If lRet := Pertence("012")
    cG1RTipo := M->GCA_TIPO
   EndIf 
  EndIf 
 ElseIf ReadVar() == "M->GCB_PRODUT"
  If !(lRet := HS_SeekRet("SB1", "M->GCB_PRODUT", 1, .F., {"GCB_DESCRI", "GCB_PRCVEN"}, {"B1_DESC", "B1_PRV1"}))
   HS_MsgInf(STR0022, STR0011, STR0028) //"Produto não cadastrado (SB1)"###"Atenção"###"Validação dos Campos"
  ElseIf !(lRet := HS_SeekRet("GBI", "M->GCB_PRODUT", 1, .F.))
   HS_MsgInf(STR0023, STR0011, STR0028) //"Produto não cadastrado (GBI)"###"Atenção"###"Validação dos Campos"
  ElseIf IIf(GBI->GBI_TIPO == "4", !(lRet := GBI->GBI_TIPKIT == M->GCA_TIPO) , !(lRet := GBI->GBI_TIPO == M->GCA_TIPO))
   HS_MsgInf(STR0024 + AllTrim(GBI->GBI_PRODUT) + STR0025, STR0011, STR0028) //"Tipo do produto ["###"] não permitido na tabela de preço"###"Atenção"###"Validação dos Campos"
  Else
   oGetDados:aCols[n, nGCBPrcVUC] := SB1->B1_UPRC
  EndIf 
 EndIf
 
Return(lRet)  


Static Function HS_VlbA81(cVemprod)

 Local lRet := .F., cTipProd
 /* se o Tipo do Produto for KIT, entao pega o Tipo do Produto Kit, no campo GBI_TIPKIT */
 If HS_IniPadr("GBI", 1, cVemprod, "GBI_TIPO",, .F.) == "4"
  cTipProd := GBI->GBI_TIPKIT
 Else
  cTipProd := GBI->GBI_TIPO 
 EndIf 

 If !(lRet := (cTipProd == M->GCA_TIPO) )
  HS_MsgInf(STR0026 + AllTrim(GBI->GBI_PRODUT) + STR0027, STR0011, STR0028) //"Tipo do produto ["###"] não permitido na tabela de preço"###"Atenção"###"Validação dos Campos"
 EndIf      
 
Return(lRet)  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_A81REAJ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 31.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao da tabela de precos                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function HS_A81REAJ

Local aArea := GetArea()

If !Pergunte("HSA81R", .T.)
 Return(.F.)
EndIf     

If MsgYesNo(STR0015 + GCA->GCA_CODTAB, STR0011) //"Confirma atualização de Preços da Tabela "###"Atenção"
 Processa({|| FS_GerRea()}, STR0016 + GCA->GCA_CODTAB) //"Processando Tabela "
EndIf

RestArea(aArea)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GerRea ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 31.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a reajuste da tabela de precos                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Funcao HS_A81REAJ                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function FS_GerRea

Local nValAntV := 0
Local nValAntC := 0
Local nValNovo	:= 0
Local nValNoUC	:= 0 
Local dDatVig  := ""
Local lGerVig  := .T.
Local cQuery			:= ""

cQuery := "SELECT GCB.GCB_PRODUT, MAX(GCB.GCB_DATVIG) GCB_DATVIG, GCB.R_E_C_N_O_ GCB_RECNO "
cQuery += "FROM " + RetSQLName("GCB") + " GCB "
cQuery += "WHERE GCB.GCB_FILIAL = '" + xFilial("GCB") + "' "	
cQuery += "AND GCB.GCB_CODTAB = '" + GCA->GCA_CODTAB + "' "	
cQuery += "AND GCB.D_E_L_E_T_ <> '*' "
cQuery += "GROUP BY GCB.GCB_PRODUT, GCB.R_E_C_N_O_"

cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TcGenQry(,, cQuery), "TRB", .F., .F.)

Begin Transaction 

DbSelectArea("GCA")

RecLock("GCA", .F.)
 GCA->GCA_DATATU := dDataBase
 GCA->GCA_LOGARQ := HS_LOGARQ()
MsUnLock()
 
DbSelectArea("TRB")
ProcRegua(TRB->(RecCount()))
 
Do While !Eof()

	IncProc(OemToAnsi(STR0004) + "  " + TRB->GCB_PRODUT) // Alterar

	nValAntV := 0
	nValAntC := 0
	nValNovo	:= 0
	nValNoUC	:= 0

 DbSelectArea("GCB")
 DbGoTo(TRB->GCB_RECNO)

 DbSelectArea("SB1")
 DbSetOrder(1)
 DbSeek(xFilial("SB1") + GCB->GCB_PRODUT)

 nValAntV := GCB->GCB_PRCVEN
 nValAntC := GCB->GCB_PRCVUC
 
	If MV_PAR02 == 1
		nValNovo := GCB->GCB_PRCVEN * MV_PAR01
	Else
		nValNovo := SB1->B1_PRV1 * MV_PAR01
	EndIf
	
	If MV_PAR04 == 1
 
	 If nValNovo <> nValAntV 
	  dDatVig := MV_PAR03	   
	 Else
	  lGerVig := .F.
	 EndIf
	 
	Else
	
	 If nValNovo > nValAntV    
  	dDatVig := MV_PAR03	 
  Else
  	lGerVig := .F.
  EndIf	
  
	EndIf

	nValNoUC	:= SB1->B1_UPRC * MV_PAR01

 If lGerVig 
 
  DbSelectArea("GCB")
  RegToMemory("GCB", .F.)

  RecLock("GCB", .T.)
   HS_GrvCpo("GCB")
 	 GCB->GCB_FILIAL := xFilial("GCB")
   GCB->GCB_PRCVEN := nValNovo  // atribui novas informacoes
   GCB->GCB_PRCVUC := nValNoUC
   GCB->GCB_DATVIG := dDatVig
  MsUnLock()
    
  DbSelectArea("GCC")
  RecLock("GCC", .T.)
   GCC->GCC_FILIAL := xFilial("GCC") 
   GCC->GCC_ROTINA := "HSPAHA81"
   GCC->GCC_PRODUT := SB1->B1_COD
   GCC->GCC_DESCRI := SB1->B1_DESC
   GCC->GCC_DATATU := dDataBase	
	  GCC->GCC_VANTUV := nValAntV 								//Prc. de Venda Anterior UV
	  GCC->GCC_VATUUV := nValNovo 								//Prc. de Venda Atual UV
	  GCC->GCC_VANTUC := nValAntC 								//Prc. de Venda Anterior UC
	  GCC->GCC_VATUUC := nValNoUC									//Prc. de Venda Atual UC
  MsUnlock()  
 
 EndIf 

 DbSelectArea("TRB")
 DbSkip()

EndDo
 
End Transaction

DbSelectArea("TRB")
DbCloseArea()

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_A81Atu ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 04.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao da tabela de precos a partir de um TXT          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Function HS_A81Atu

Local aArea 		:= GetArea()

If !Pergunte("HSA81A", .T.)
 Return(.F.)
EndIf     

If MsgYesNo(STR0015 + GCA->GCA_CODTAB, STR0011) //"Confirma atualização de Preços da Tabela "###"Atenção"
 Processa({|| FS_GerAtu()}, STR0016 + GCA->GCA_CODTAB) //"Processando Tabela "
EndIf

RestArea(aArea)

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GerAtu ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 04.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a atualizacao da tabela de precos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/
Static Function FS_GerAtu

Local nTamLin  := IIF(GCA->(FieldPos("GCA_TAMLIN")) > 0,GCA->GCA_TAMLIN, Val(HS_PreCpo(STR0029, STR0030, 10,))) //"Atualização da Tabela de Preço"###"Informe o tamanho máximo de linhas"
Local cArq     := Trim(GCA->GCA_NOMARQ)
Local nHdl     := Nil
Local cBuffer  := Space(nTamLin + 2)
Local nBytes   := 0
Local cCodigo 	:= ""
Local cValor   := ""
Local nValor	 	:= 0
Local nFatorD 	:= 0
Local nValAntV := 0
Local nValAntC := 0
Local nValNovo	:= 0
Local nValNoUC	:= 0
Local aArea    := GetArea()

nHdl := fOpen(cArq, 2) // Abre o arquivo

If nHdl == -1
	HS_MsgInf(STR0017, STR0011, STR0029) //"Arquivo não pode ser aberto!"###"Atenção"###"Atualização da Tabela de Preço"
	Return()
EndIf

If nTamLin == 0
 Hs_MsgInf(STR0031, STR0011,STR0029)//"Tamanho de linhas especificado inválido"###"Atenção"###"Atualização da Tabela de Preço" 
 Return() 
EndIf

Begin Transaction 

DbSelectArea("GCA")
RecLock("GCA", .F.)
GCA->GCA_DATATU := dDataBase
GCA->GCA_LOGARQ := HS_LOGARQ()
MsUnLock()

nBytes := fRead(nHdl, @cBuffer, nTamLin + 2)

ProcRegua(nBytes)

Do While nBytes == nTamLin + 2

	cCodigo := Substr(cBuffer, GCA->GCA_COLINI, GCA->GCA_TAMCOD)
	cValor  := Substr(cBuffer, GCA->GCA_COLINV, GCA->GCA_TAMVLR)
 If Substr(cValor, Len(cValor)- 2, 1) $ "./,"
	 nValor	:= SuperVal(cValor)  
 Else
  nValor := Superval(cValor) / 100
 EndIf 
	 
	If GCA->GCA_COLFAT <> 0 .And. GCA->GCA_TAMFAT <> 0
 	nFatorD	:= SuperVal(Substr(cBuffer, GCA->GCA_COLFAT, GCA->GCA_TAMFAT))
 EndIf

	DbSelectArea("GCB")
	DbSetOrder(2)
	If DbSeek(xFilial("GCB") + GCA->GCA_CODTAB + AllTrim(cCodigo)) .And. !Empty(cCodigo)
		
		IncProc(OemToAnsi(STR0004) + "  " + GCB->GCB_PRODUT) // Alterar

		nValAntV := 0
		nValAntC := 0
		nValNovo	:= 0
		nValNoUC	:= 0
  
 	DbSelectArea("SB1")
 	DbSetOrder(1)
 	If DbSeek(xFilial("SB1") + GCB->GCB_PRODUT)

 	 nValAntV := GCB->GCB_PRCVEN
 	 nValAntC := GCB->GCB_PRCVUC
 	 
 	 DbSelectArea("GBI")
 	 DbSetOrder(1)
   DbSeek(xFilial("GBI") + SB1->B1_COD)
 	 
		 If nFatorD > 0 // Fator de divisão do brasindice   
    nValor := (nValor / nFatorD)			 			
		 EndIf
		 
		 If GBI->GBI_FDVBRA > 0 // Fator de divisão do hospital  		 
		  nValor	:= (nValor / GBI->GBI_FDVBRA)		  
		 EndIf
		 
		 If GBI->GBI_FMTHSP > 0 // Fator de multiplicação do hospital		 
		  nValor	:= (nValor * GBI->GBI_FMTHSP)		  
		 EndIf

		 nValNovo := nValor * MV_PAR01
		 nValNoUC	:= SB1->B1_UPRC * MV_PAR01

  	RecLock("SB1", .F.)
   	SB1->B1_PRV1 := nValNovo
 	 MsUnLock()

 	 DbSelectArea("GCB")
		 RegToMemory("GCB", .F.)
   
 	 RecLock("GCB", .T.)
 	  HS_GrvCpo("GCB")		 
 	  GCB->GCB_FILIAL := xFilial("GCB")
		  GCB->GCB_PRCVEN := nValNovo  // atribui novas informacoes
   	GCB->GCB_PRCVUC := nValNoUC
		  GCB->GCB_DATVIG := MV_PAR02
		  GCB->GCB_LOGARQ := HS_LOGARQ()
 	 MsUnLock()

 	 DbSelectArea("GCC")
 	 RecLock("GCC", .T.)
 	  GCC->GCC_FILIAL := xFilial("GCC") 
 	  GCC->GCC_ROTINA := "HSPAHA81"
 	  GCC->GCC_PRODUT := SB1->B1_COD
 	  GCC->GCC_DESCRI := SB1->B1_DESC
 	  GCC->GCC_DATATU := dDataBase	
		  GCC->GCC_VANTUV := nValAntV 								//Prc. de Venda Anterior UV
		  GCC->GCC_VATUUV := nValNovo 								//Prc. de Venda Atual UV
		  GCC->GCC_VANTUC := nValAntC 								//Prc. de Venda Anterior UC
	  	GCC->GCC_VATUUC := nValNoUC									//Prc. de Venda Atual UC
  	MsUnlock()  
  EndIf
	EndIf
 
 nBytes := fRead(nHdl, @cBuffer, nTamLin + 2)

EndDo

End Transaction

fClose(nHdl)
RestArea(aArea)
Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_A81DIR ³ Autor ³ Robson Ramiro Oliveira³ Data ³ 05.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria uma consulta padrao "GH3" com cGetFile                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ Gestao Hospitalar                          													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_A81DIR

Local cMask := PadR(STR0018, 27) + "|*.txt|" + PadR(STR0019, 27)+ "|*.*|" //"Texto (*.txt)"###"Todos (*.*)"

__RetGH3 := cFile := Trim(cGetFile(OemToAnsi(	cMask), OemToAnsi(STR0020), 0,, .F., GETF_ONLYSERVER)) //"Selecione o Arquivo"

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	   ³HS_A81RET ³ Autor ³ Robson Ramiro Oliveira³ Data ³ 05.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Somente retorno da consulta padrao "GH3"                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		    ³ Gestao Hospitalar                           													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_A81RET

Return __RetGH3

/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_DescA81º Autor ³ Daniel Peixoto     º Data ³  23/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de validacao dos campos de descricao.               º±±
±±º          ³ Chamada do X3_RELACAO do campo de Acordo com o Parametro   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Hospitalar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_DescA81(cAlias, nCpo)

 Local cCodChave := ""
 Local cDescri   := ""  
 
 If cAlias == "GCB"
  cCodChave := IIF(Inclui, "", IIF(Alias() == "TMPGCB", (Alias())->GCB_PRODUT, ""))
  If !Empty(cCodChave)
   cDescri := HS_IniPadr("SB1", 1, cCodChave, "B1_DESC" ,, .F.)
  EndIf 
 EndIf
 
Return(cDescri)         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ HS_PreCpo³ Autor ³ Mario Arizono         ³ Data ³ 25/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³  Mostra tela para digitacao do campo.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Uso      ³ FS_GerAtu                                                  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_PreCpo(cTitulo, cMsg, nTamanho, cValid)

Local oDlgMsg, oEdiCpo, oBtnOk
Local cEditCpo := Space(nTamanho)

DEFINE MSDIALOG oDlgMsg FROM	62, 100 To 320, 510 TITLE OemToAnsi(cTitulo) PIXEL

@ 003, 008 TO 027, 196 LABEL OF oDlgMsg PIXEL 

@ 010, 010 MSGET oEdiCpo VAR cEditCpo VALID IIF(Empty(cValid), .T., FS_VALCPO(cValid, cEditCpo)) SIZE 100, 010 OF oDlgMsg PIXEL

@ 036, 008 GET oTexto VAR OemToAnsi(cMsg) MEMO READONLY SIZE 188, 070 OF oDlgMsg PIXEL

oBtnOk := tButton():New(115, 170, "Ok", oDlgMsg, {|| oDlgMsg:End()},,,,,, .T.)
oBtnOk:SetFocus()

ACTIVATE MSDIALOG oDlgMsg CENTERED

Return(cEditCpo)
                                                   
Static Function FS_ValCpo(cValid, cEditCpo)

 If Substr(cValid, Len(cValid) - 1) == "()"
  cValid := Substr(cValid, 1, Len(cValid) - 1) + "'" + cEditCpo + "')"  
 Else
  cValid := cValid + "(" + "'" + cEditCpo + "')" 
 EndIf
 
 &cValid    
 
Return() 
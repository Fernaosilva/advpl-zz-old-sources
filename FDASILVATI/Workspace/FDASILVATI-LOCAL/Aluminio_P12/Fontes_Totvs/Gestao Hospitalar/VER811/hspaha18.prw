#INCLUDE "HSPAHA18.ch" 
#INCLUDE "protheus.CH"
#INCLUDE "colors.CH"
#INCLUDE "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                             
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA18  บ Autor ณ Jos้ Orfeu         บ Data ณ  27/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ CADASTRO DE CONVENIOS                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                
Function HSPAHA18()                    
 Private cCodPla := "", cG1RTipo := "0" 
 Private nGA4ORIDES := 0, nGA4CODDES := 0, nGA4DESDES := 0, nGA4DATVIG := 0

 Private nGA5CODGPA := 0, nGA5DESGPA := 0, nGA5VDIFCH := 0, nGa5VDifCO := 0, nGA5DATVIG := 0

 Private nGA6TIPCHF := 0, nGA6DATVIG := 0, nGA6CHSVAL := 0, nGA6MODLOC := 0, nGA6CODLOC := 0, nGA6NOMLOC := 0

 Private nGACDESPLA := 0, nGACARQORI := 0, nGACCODPRO := 0
 Private nGACDESPRO := 0, nGACVALPRO := 0, nGACCODPRE := 0, nGACNOMPRE := 0, nGACDATVIG := 0

 Private nGCRITEM   := 0, nGCRCODPRO := 0, nGCRDESPRO := 0, nGCRDatVig := 0
 Private nGCRCODESP := 0, nGCRNOMESP := 0, nGCRHORPRO := 0, nGCRCODLOC := 0, nGCRNOMLOC := 0
 Private nGCRCPROUT := 0, nGCRDPROUT := 0, 	nGCRVLRPRO := 0

 Private nGC6TABPRO := 0, nGC6PRIORI := 0, nGC6DATVIG := 0, nGC6ITEPLA := 0
 
 Private nGD8CODTXD := 0, nGD8PRIORI := 0, nGD8DATVIG := 0, nGD8ITEPLA := 0
 
 Private nGD9CODMAT := 0, nGD9PRIORI := 0, nGD9DATVIG := 0, nGD9ITEPLA := 0
 
 Private nGDACODMED := 0, nGDAPRIORI := 0, nGDADATVIG := 0, nGDAITEPLA := 0
 
 Private nGDFCODRES := 0, nGDFPRIORI := 0, nGDFDATVIG := 0, nGDFITEPLA := 0
 
 Private nGDGDIASEM := 0, nGDGHINACR := 0, nGDGHFIACR := 0
 
 Private nGC1ITEPLA := 0, nGC1DATVIG := 0, nGC1TPMMED := 0   
 
 Private nGFVITEPLA := 0, nGFVCODCAT := 0

 Private nGGKITEMTO := 0, nGGKTPITEM := 0, nGGKCDITEM := 0, nGGKDSITEM := 0, nGGKQTTETO := 0, nGGKVLTETO := 0
                                                                                       
 Private oGA4, oGA5, oGA6, oGAC, oGCR, oSA1, oGA9, oGC6, oGD8, oGD9, oGDA, oGDF, oGDG, oGEE, oGCM, oGC1, oGFV, oGGK, oFolder, pForACols := 0
 Private cGa4_OriDes := "0", cGac_ArqOri := "0", cGGK_TpItem := "1"
 Private aCGCM	:= {}, aHGCM := {}, nUGCM := 0, nLGCM := 0  
 Private aCGA4	:= {}, aHGA4 := {}, nUGA4 := 0, nLGA4 := 0
 Private aCGA5	:= {}, aHGA5 := {}, nUGA5 := 0, nLGA5 := 0
 Private aCGA6	:= {}, aHGA6 := {}, nUGA6 := 0, nLGA6 := 0
 Private aCGAC	:= {}, aHGAC := {}, nUGAC := 0, nLGAC := 0
 Private aCGCR	:= {}, aHGCR := {}, nUGCR := 0, nLGCR := 0    
 Private aCGC6	:= {}, aHGC6 := {}, nUGC6 := 0, nLGC6 := 0 
 Private aCGD8	:= {}, aHGD8 := {}, nUGD8 := 0, nLGD8 := 0 
 Private aCGD9	:= {}, aHGD9 := {}, nUGD9 := 0, nLGD9 := 0 
 Private aCGDA	:= {}, aHGDA := {}, nUGDA := 0, nLGDA := 0 
 Private aCGDF	:= {}, aHGDF := {}, nUGDF := 0, nLGDF := 0 
 Private aCGDG	:= {}, aHGDG := {}, nUGDG := 0, nLGDG := 0 
 Private aCGC1	:= {}, aHGC1 := {}, nUGC1 := 0, nLGC1 := 0 
 Private aCGFV	:= {}, aHGFV := {}, nUGFV := 0, nLGFV := 0 
 Private aCGGK	:= {}, aHGGK := {}, nUGGK := 0, nLGGK := 0  

 Private nGEEITEM   := 0, nGEECODLOC := 0, nGEEDIARET := 0, nGEECODPRO := 0   
 Private aCGEE	:= {}, aHGEE := {}, nUGEE := 0, nLGEE := 0      
 
 Private nGcmCodPla := 0
 Private nGcmDesPla := 0

 Private aRotina   := {{OemtoAnsi(STR0001), "axPesqui" , 0, 1}, ;   //"Pesquisar"
                       {OemtoAnsi(STR0002), "HS_MNTA18", 0, 2}, ;    //"Visualizar"
		                     {OemtoAnsi(STR0003), "HS_MNTA18", 0, 3}, ;    //"Incluir"
		                     {OemtoAnsi(STR0004), "HS_MNTA18", 0, 4}, ;    //"Alterar"
		                     {OemtoAnsi(STR0005), "HS_MNTA18", 0, 5}, ;    //"Excluir"  
		                     {OemtoAnsi(STR0014), "HS_DIFA18", 0, 4}}  //"Diferenciados"
 DbSelectArea("GA9")
 mBrowse(06, 01, 22, 75, "GA9")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_MNTA18 บ Autor ณ Jos้ Orfeu         บ Data ณ 28/01/02    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Chama a Funcao de Cadastro de Profissionais                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_MNTA18(cAlias,nReg,nOpc)   
 Local bCampo  := {|nCPO| Field(nCPO)} , oDlg
 Local nCntFor := 0, oGetDados := {}
 Local nGeeOpc := IIf(nOpc == 2 .Or. nOpc == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE)
 Local aCpoSA1 := {} 
 Private aTela[0][0], aGets[0]
 Private aSvaTela := {{},{},{},{},{}}, aSvaGets := {{},{},{},{},{}} 
 Private cB1Mens  := STR0012 //"Produto nใo encontrado no cadastro (SB1)" 

 
 nGEEITEM   := 0
 nGEECODLOC := 0
 nGEEDIARET := 0
 nGEECODPRO := 0   
 aCGEE	:= {}
 aHGEE := {}
 nUGEE := 0
 nLGEE := 0 	:= {}
 aHGEE := {}
 nUGEE := 0
 nLGEE := 0 
 
 nGcmCodPla := 0
 nGcmDesPla := 0
 aCGCM	:= {}
 aHGCM := {}
 nUGCM := 0
 nLGCM := 0 

 SetPrvt("wVar")
 If     nOpc == 3
  nOpce := 3
 ElseIf nOpc == 4
  nOpce := 4
 ElseIf nOpc  == 2
  nOpce := 2
 Else // nOpc == 5
  nOpce := 5
 EndIf

 aCpoGA9 := {}
 DbSelectArea("SX3")
 DbSetOrder(1) //GA9_FILIAL + GA9_CODCON
 DbSeek("GA9")
 While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "GA9")
  If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
   Aadd(aCpoGA9, SX3->X3_CAMPO)
  EndIf
  
  wVar := "M->" + x3_campo
  &wVar:= CriaVar(x3_campo) // executa x3_relacao
  DbSkip()
 EndDo

 aCpoSA1 := {}
 DbSelectArea("SX3")
 DbSetOrder(1) //A1_FILIAL + A1_COD + A1_LOJA
 DbSeek("SA1")
 While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SA1")
  If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL) .And. !(AllTrim(SX3->X3_CAMPO) $ "A1_COD/A1_LOJA")
   aAdd(aCpoSA1, SX3->X3_CAMPO)                   
  EndIf
  
  wVar := "M->" + x3_campo
  &wVar:= CriaVar(x3_campo) // executa x3_relacao
  DbSkip()
 EndDo

 If !Inclui
  DbSelectArea("GA9")
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
  Next  

  DbSelectArea("SA1")
  DbSetOrder(1) //A1_FILIAL + A1_COD + A1_LOJA
  DbSeek(xFilial("SA1") + M->GA9_CODCLI)
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
  Next
 EndIf
               
 nLGCM := HS_BDados("GCM", @aHGCM, @aCGCM, @nUGCM, 1,, "'" + M->GA9_CODCON + "' == GCM->GCM_CODCON")
 nGCMCODPLA := aScan(aHGCM, {| aVet | aVet[2] == "GCM_CODPLA"})
 nGCMDESPLA := aScan(aHGCM, {| aVet | aVet[2] == "GCM_DESPLA"})
 nLGCM       := IIf(Len(aCGCM) == 1 .And. Empty(aCGCM[1, nGCMCODPLA]), 0, nLGCM)
 
 HS_BDados("GEE", @aHGEE, @aCGEE, @nUGEE, 1,, "'" + M->GA9_CODCON + "' == GEE->GEE_CODCON")
 nGEEITEM   := aScan(aHGEE, {| aVet | aVet[2] == "GEE_ITEM  "})
 nGEECODLOC := aScan(aHGEE, {| aVet | aVet[2] == "GEE_CODLOC"})
 nGEEDIARET := aScan(aHGEE, {| aVet | aVet[2] == "GEE_DIARET"})
 nGEECODPRO := aScan(aHGEE, {| aVet | aVet[2] == "GEE_CODPRO"})
 If Empty(aCGEE[1, nGEEITEM])
  aCGEE[1, nGEEITEM] := StrZero(1,Len(GEE->GEE_ITEM))
 EndIf
 nLGEE := IIF(Len(aCGEE) == 1 .And. Empty(aCGEE[1, nGEEDIARET]) .And. Empty(aCGEE[1, nGEECODPRO]), 0, Len(aCGEE)) 

 nOpca := 0   
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 045, .T., .T. } )	   
 AAdd( aObjects, { 100, 055, .T., .T., .T.})
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )

 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
 
 aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
 aPGDs := MsObjSize( aInfo, aObjects, .T. )

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From aSize[7],000 TO aSize[6], aSize[5]	PIXEL of oMainWnd //"Convenios" 
  @ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder2 SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel OF oDlg Prompts STR0007, STR0015, STR0041 //"DADOS DO CLIENTE (SA1)" ###"Planos" //"Retorno
  oFolder2:Align := CONTROL_ALIGN_BOTTOM
  SetEnch("")
  aGets := {}
  aTela := {}
  DbSelectArea("GA9")         
  oGA9 := MsMGet():New("GA9", nReg, nOpcE,,,, aCpoGA9, aPObjs[1],, 3,,,, oDlg,,, .F., "aSvaTela[1]", .F.)
  oGA9:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  aSvaTela[1] := aClone(aTela)
  aSvaGets[1] := aClone(aGets)
  aGets := {}
  aTela := {}
  
  DbSelectArea("SA1")                                             
  oSA1 := MsMGet():New("SA1", nReg, nOpcE,,,, aCpoSA1, {aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4]},, 3,,,, oFolder2:aDialogs[1],, .T., .F., "aSvaTela[2]", .F.)
  oSA1:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  aSvaTela[2] := aClone(aTela)
  aSvaGets[2] := aClone(aGets)    
                                                        
  oGCM := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGeeOpc,,,,,,99999,,,, oFolder2:aDialogs[2], aHGCM, aCGCM)
  oGCM:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT                                                      

  oGEE := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1,4], nGeeOpc,,,"+GEE_ITEM",,,99999,,,, oFolder2:aDialogs[3], aHGEE, aCGEE)  
  oGEE:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT                
  
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| IIf(HS_CpoObr(aSvaGets, aSvaTela, {}) .And. HS_TudoOK("GCM", oGCM, nGCMDESPLA), (nOpcA := 1, oDlg:End()), .F.)}, ;
                                                  {|| nOpcA := 0, oDlg:End()})
 
 If nOpca == 1
  Begin Transaction 
   HS_GrvHSP18(nOpc)
  End Transaction
 Else     
  While __lSx8
   RollBackSx8() 
  End 
 EndIf
Return(.T.)
  
  
Static Function HS_GrvHSP18(nOpc)
 Local nItem := 0, lAchou := .F.
 Local nCont := 0

 Private nContGCM := 0
 
 If nOpc # 2 // nao for consulta
  DbSelectArea("GA9")
  DbSetOrder(1) //GA9_FILIAL + GA9_CODCON
  wProcura := DbSeek(xFilial("GA9") + M->GA9_CODCON)
  If Inclui .Or. Altera 

   If StrZero(nOpc,2) $ "03/04" //Inclusao
    MsgRun(STR0055,, {||HS_VLDAHA18()}) //"Atualizando dados de cliente para o convenio. Aguarde..."
   EndIf 
   
   RecLock("GA9", If(Altera, .F., .T.))
    HS_GRVCPO("GA9")
    GA9->GA9_FILIAL := xFilial("GA9")
    GA9->GA9_CODCLI := SA1->A1_COD
    GA9->GA9_LOJA   := SA1->A1_LOJA
   MsUnlock()
   ConfirmSx8()
                                                            
   For nItem := 1 To Len(oGCM:aCols)
    DbSelectArea("GCM")
    DbSetOrder(1) // GCM_FILIAL + GCM_CODCON + GCM_CODPLA
    lAchou := DbSeek(xFilial("GCM") + M->GA9_CODCON + oGCM:aCols[nItem, nGcmCodPla] )
    If oGCM:aCols[nItem, Len(oGCM:aCols[nItem])] .And. lAchou // exclusao
     RecLock("GCM", .F.)
     DbDelete()
     MsUnlock()
    Else
     If !oGCM:aCols[nItem, Len(oGCM:aCols[nItem])]
      RecLock("GCM", !lAchou)
      HS_GRVCPO("GCM", oGCM:aCols, oGCM:aHeader, nItem)
      GCM->GCM_FILIAL := xFilial("GCM")
      GCM->GCM_CODCON := M->GA9_CODCON
      GCM->GCM_LOGARQ := HS_LogArq()
      MsUnlock() 
      ConfirmSx8()                 
     EndIf 
    EndIf
   Next   
   For nItem := 1 To Len(oGEE:aCols)
    DbSelectArea("GEE")
    DbSetOrder(1) // GEE_FILIAL + GEE_CODCON + GEE_ITEM
    lAchou := DbSeek(xFilial("GEE") + M->GA9_CODCON + oGEE:aCols[nItem, nGEEITEM])
    If oGEE:aCols[nItem, Len(oGEE:aCols[nItem])] .And. lAchou // exclusao
     RecLock("GEE", .F.)
     DbDelete()
     MsUnlock()
    Else
     If !oGEE:aCols[nItem, Len(oGEE:aCols[nItem])]
      RecLock("GEE", !lAchou)
      HS_GRVCPO("GEE", oGEE:aCols, oGEE:aHeader, nItem)
      GEE->GEE_FILIAL := xFilial("GEE")
      GEE->GEE_CODCON := M->GA9_CODCON
      GEE->GEE_LOGARQ := HS_LogArq()
      MsUnlock() 
      ConfirmSx8()                 
     EndIf 
    EndIf
   Next  
   
  Else  // exclusao
   If wProcura    
    //Exclui os Relacionamentos 
    HS_ACOLS() 
    FS_Deleta("GA4", 1, "GA9->GA9_CODCON", aCGA4, nGa4OriDes)  // Excluir relacionamento GA4
    FS_Deleta("GA5", 1, "GA9->GA9_CODCON", aCGA5, nGa5CodGpa)  // Excluir relacionamento GA5
    FS_Deleta("GA6", 1, "GA9->GA9_CODCON", aCGA6, nGA6CHSVAL)  // Excluir relacionamento GA6
    FS_Deleta("GAC", 1, "GA9->GA9_CODCON", aCGAC, nGacArqOri)  // Excluir relacionamento GAC
    FS_Deleta("GCR", 1, "GA9->GA9_CODCON+aCGCR[pForACols, nGcrItem]", aCGCR, nGcrItem)  // Excluir relacionamento GCR
    FS_Deleta("GC6", 2, "cCodPla + aCGC6[pForACols, nGC6ITEPLA]", aCGC6, nGC6ITEPLA) // Excluir relacionamento GC6
    FS_Deleta("GD8", 2, "cCodPla + aCGD8[pForACols, nGD8ITEPLA]", aCGD8, nGD8ITEPLA)
    FS_Deleta("GD9", 2, "cCodPla + aCGD9[pForACols, nGD9ITEPLA]", aCGD9, nGD9ITEPLA)
    FS_Deleta("GDA", 2, "cCodPla + aCGDA[pForACols, nGDAITEPLA]", aCGDA, nGDAITEPLA)
    FS_Deleta("GDF", 2, "cCodPla + aCGDF[pForACols, nGDFITEPLA]", aCGDF, nGDFITEPLA)
    FS_Deleta("GDG", 1, "GA9->GA9_CODCON", aCGDG, nGDGHINACR)  // Excluir relacionamento GDG 
    FS_Deleta("GEE", 1, "GA9->GA9_CODCON + aCGEE[pForACols, nGEEITEM]", aCGEE, nGEEITEM)  //exlui relacionamento gee  
    FS_Deleta("GFV", 1, "cCodPla + aCGFV[pForACols, nGFVITEPLA]", aCGFV, nGFVITEPLA)
    FS_Deleta("GGK", 1, "cCodPla + aCGGK[pForACols, nGGKITEMTO]", aCGGK, nGGKITEMTO)
    For nCont := 1 To Len(aCGCM)
     nContGCM := nCont
     FS_Deleta("GC1", 1, "aCGCM[nContGCM, nGcmCodPla]", aCGC1, nGC1ITEPLA)  //exlui relacionamento GC1
    Next 
    
    //Exclui GCM
    For nItem := 1 To Len(oGCM:aCols)
     DbSelectArea("GCM")
     DbSetOrder(1) //GCM_FILIAL + GCM_CODCON + GCM_CODPLA
     lAchou := DbSeek(xFilial("GCM") + M->GA9_CODCON + oGCM:aCols[nItem, nGcmCodPla])
     If lAchou 
      RecLock("GCM", .F.)
      DbDelete()
      MsUnlock()
     EndIf
    Next  
    
    //Exclui GA9
    DbSelectArea("GA9")
    RecLock("GA9", .F.)
   	DBDelete()
    MsUnlock()
   EndIf
  EndIf
 EndIf              
Return(.T.)
       

Function HS_VLDAHA18()
 Local aArea  := GetArea()
 Local lAchou := .F.

 DbSelectArea("SA1")
 DbSetOrder(3) // A1_FILIAL + A1_CGC
 If (lAchou := DbSeek(xFilial("SA1") + M->GA9_CGC))
  M->A1_COD    := SA1->A1_COD
  M->A1_LOJA   := SA1->A1_LOJA
 Else
  M->A1_COD    := HS_VSxeNum("SA1", "M->A1_COD", 1)
  M->A1_LOJA   := "01" 
  M->A1_NOME   := IIF(Empty(M->A1_NOME),   M->GA9_NOME,   M->A1_NOME)
  M->A1_NREDUZ := IIF(Empty(M->A1_NREDUZ), M->GA9_NREDUZ, M->A1_NREDUZ)
  M->A1_END    := IIF(Empty(M->A1_END),    M->GA9_END,    M->A1_END)
  M->A1_MUN    := IIF(Empty(M->A1_MUN),    M->GA9_MUN,    M->A1_MUN)
  M->A1_BAIRRO := IIF(Empty(M->A1_BAIRRO), M->GA9_BAIRRO, M->A1_BAIRRO)
  M->A1_CEP    := IIF(Empty(M->A1_CEP),    M->GA9_CEP,    M->A1_CEP)
  M->A1_FAX    := IIF(Empty(M->A1_FAX),    M->GA9_FAX,    M->A1_FAX)
  M->A1_CGC    := IIF(Empty(M->A1_CGC),    M->GA9_CGC,    M->A1_CGC)
  M->A1_INSCR  := IIF(Empty(M->A1_INSCR),  M->GA9_INSCR,  M->A1_INSCR)
  M->A1_TIPO   := IIF(Empty(M->A1_TIPO),   "J",           M->A1_TIPO)
 EndIf                                          
 
 RecLock("SA1", !lAchou)
  HS_GRVCPO("SA1")                
  SA1->A1_FILIAL := xFilial("SA1")
  SA1->A1_COD    := M->A1_COD
  SA1->A1_LOJA   := M->A1_LOJA  
 MsUnlock()
 
 RestArea(aArea)
Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_ACOLS     บ Autor ณ Gilson da Silva บ Data ณ  06/01/05   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera AHEADER E Acols das Tabelas GA4-GA5-GA6-GAC-GCR-GC6   บฑฑ
ฑฑบ          ณ                                  GD8-GD9-GDA-GDF-GC1       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function HS_ACOLS()  
 Local nX := 0 
 Local nPos := 0
 Local nCt := 0
 Local nCont := 0
 Local cCodGCM := ""
 
 aCGA4	:= {}
 aHGA4 := {}
 nUGA4 := 0
 nLGA4 := 0
 aCGA5	:= {}
 aHGA5 := {}
 nUGA5 := 0
 nLGA5 := 0
 aCGA6	:= {}
 aHGA6 := {}
 nUGA6 := 0
 nLGA6 := 0
 aCGAC	:= {}
 aHGAC := {}
 nUGAC := 0
 nLGAC := 0
 aCGCR	:= {}
 aHGCR := {}
 nUGCR := 0
 nLGCR := 0 
 aCGC6	:= {}
 aHGC6 := {}
 nUGC6 := 0
 nLGC6 := 0 
 aCGD8	:= {}
 aHGD8 := {}
 nUGD8 := 0
 nLGD8 := 0 
 aCGD9	:= {}
 aHGD9 := {}
 nUGD9 := 0
 nLGD9 := 0 
 aCGDA	:= {}
 aHGDA := {}
 nUGDA := 0
 nLGDA := 0 
 aCGDF	:= {}
 aHGDF := {}
 nUGDF := 0
 nLGDF := 0 
 aCGDG	:= {}
 aHGDG := {}
 nUGDG := 0
 nLGDG := 0
 aCGEE	:= {}
 aHGEE := {}
 nUGEE := 0
 nLGEE := 0
 aCGC1	:= {}
 aHGC1 := {}
 nUGC1 := 0
 nLGC1 := 0
 aCGFV	:= {}
 aHGFV := {}
 nUGFV := 0
 nLGFV := 0
 aCGGK	:= {}
 aHGGK := {}
 nUGGK := 0
 nLGGK := 0
   
 HS_BDados("GA4", @aHGA4, @aCGA4, @nUGA4, 1,, "'" + GA9->GA9_CODCON + "' == GA4->GA4_CODCON")
 nGA4ORIDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_ORIDES"})
 nGA4CODDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_CODDES"})
 nGA4DESDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_DESDES"})
 nGA4DATVIG := aScan(aHGA4, {| aVet | aVet[2] == "GA4_DATVIG"})
 nLGA4 := IIF(Len(aCGA4) == 1 .And. Empty(aCGA4[1, nGA4CODDES]), 0, Len(aCGA4))

 HS_BDados("GA5", @aHGA5, @aCGA5, @nUGA5, 1,, "'" + GA9->GA9_CODCON + "' == GA5->GA5_CODCON")
 nGA5CODGPA := aScan(aHGA5, {| aVet | aVet[2] == "GA5_CODGPA"})
 nGA5DESGPA := aScan(aHGA5, {| aVet | aVet[2] == "GA5_DESGPA"})
 nGA5VDIFCH := aScan(aHGA5, {| aVet | aVet[2] == "GA5_VDIFCH"})
 nGa5VDifCO := aScan(aHGA5, {| aVet | aVet[2] == "GA5_VDIFCO"})
 nGA5DATVIG := aScan(aHGA5, {| aVet | aVet[2] == "GA5_DATVIG"})
 nLGA5 := IIF(Len(aCGA5) == 1 .And. Empty(aCGA5[1, nGA5VDIFCH]) .And. Empty(aCGA5[1, nGA5VDIFCO]), 0, Len(aCGA5))

 HS_BDados("GA6", @aHGA6, @aCGA6, @nUGA6, 1,, "'" + GA9->GA9_CODCON + "' == GA6->GA6_CODCON")
 nGA6TIPCHF := aScan(aHGA6, {| aVet | aVet[2] == "GA6_TIPCHF"})
 nGA6DATVIG := aScan(aHGA6, {| aVet | aVet[2] == "GA6_DATVIG"})
 nGA6CHSVAL := aScan(aHGA6, {| aVet | aVet[2] == "GA6_CHSVAL"})
 nGA6MODLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_MODLOC"})
 nGA6CODLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_CODLOC"})
 nGA6NOMLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_NOMLOC"})
 nLGA6 := IIF(Len(aCGA6) == 1 .And. (aCGA6[1, nGA6CHSVAL]) == 0, 0, Len(aCGA6))

 HS_BDados("GAC", @aHGAC, @aCGAC, @nUGAC, 1,, "'" + GA9->GA9_CODCON + "' == GAC->GAC_CODCON")
 nGACARQORI := aScan(aHGAC, {| aVet | aVet[2] == "GAC_ARQORI"})
 nGACCODPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_CODPRO"})
 nGACDESPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_DESPRO"})
 nGACVALPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_VALPRO"})
 nGACCODPRE := aScan(aHGAC, {| aVet | aVet[2] == "GAC_CODPRE"})
 nGACNOMPRE := aScan(aHGAC, {| aVet | aVet[2] == "GAC_NOMPRE"})
 nGACDATVIG := aScan(aHGAC, {| aVet | aVet[2] == "GAC_DATVIG"})
 nLGAC := IIF(Len(aCGAC) == 1 .And. Empty(aCGAC[1, nGACCODPRO]), 0, Len(aCGAC))

 HS_BDados("GCR", @aHGCR, @aCGCR, @nUGCR, 3,, "'" + GA9->GA9_CODCON + "' == GCR->GCR_CODCON")
	nGCRITEM   := aScan(aHGCR, {| aVet | aVet[2] == "GCR_ITEM  "})
 nGCRCODPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODPRO"})
 nGCRDESPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DESPRO"})
 nGCRCODESP := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODESP"})
 nGCRNOMESP := aScan(aHGCR, {| aVet | aVet[2] == "GCR_NOMESP"})
 nGCRHORPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_HORPRO"})
 nGCRCODLOC := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODLOC"})
 nGCRNOMLOC := aScan(aHGCR, {| aVet | aVet[2] == "GCR_NOMLOC"})
 nGCRCPROUT := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CPROUT"})
 nGCRDPROUT := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DPROUT"})
 nGCRVLRPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_VLRPRO"})
 nGCRDATVIG := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DATVIG"})
 If Empty(aCGCR[1,nGCRITEM])
  aCGCR[1,nGCRITEM]	:= StrZero(1, Len(aCGCR[1, nGCRITEM]))
 EndIf
 nLGCR := IIF(Len(aCGCR) == 1 .And. Empty(aCGCR[1, nGCRCODPRO]), 0, Len(aCGCR)) 

 HS_BDados("GC6", @aHGC6, @aCGC6, @nUGC6, 2,, "'" + GA9->GA9_CODCON + "' == GC6->GC6_CODCON")
 nGC6TABPRO := aScan(aHGC6, {| aVet | aVet[2] == "GC6_TABPRO"})
 nGC6PRIORI := aScan(aHGC6, {| aVet | aVet[2] == "GC6_PRIORI"})
 nGC6DATVIG := aScan(aHGC6, {| aVet | aVet[2] == "GC6_DATVIG"}) 
 nGC6ITEPLA := aScan(aHGC6, {| aVet | aVet[2] == "GC6_ITEPLA"})
 If Empty(aCGC6[1,nGC6ITEPLA])
  aCGC6[1,nGC6ITEPLA]	:= StrZero(1, Len(aCGC6[1, nGC6ITEPLA]))
 EndIf
 nLGC6 := IIF(Len(aCGC6) == 1 .And. Empty(aCGC6[1, nGC6TABPRO]), 0, Len(aCGc6))
 
 HS_BDados("GD8", @aHGD8, @aCGD8, @nUGD8, 2,, "'" + GA9->GA9_CODCON + "' == GD8->GD8_CODCON")
 nGD8CODTXD := aScan(aHGD8, {| aVet | aVet[2] == "GD8_CODTXD"})
 nGD8PRIORI := aScan(aHGD8, {| aVet | aVet[2] == "GD8_PRIORI"})
 nGD8DATVIG := aScan(aHGD8, {| aVet | aVet[2] == "GD8_DATVIG"})
 nGD8ITEPLA := aScan(aHGD8, {| aVet | aVet[2] == "GD8_ITEPLA"})
 If Empty(aCGD8[1,nGD8ITEPLA])
  aCGD8[1, nGD8ITEPLA]	:= StrZero(1, Len(aCGD8[1, nGD8ITEPLA]))
 EndIf
 nLGD8 := IIF(Len(aCGD8) == 1 .And. Empty(aCGD8[1, nGD8CODTXD]), 0, Len(aCGd8))
 
 HS_BDados("GD9", @aHGD9, @aCGD9, @nUGD9, 2,, "'" + GA9->GA9_CODCON + "' == GD9->GD9_CODCON")
 nGD9CODMAT := aScan(aHGD9, {| aVet | aVet[2] == "GD9_CODMAT"})
 nGD9PRIORI := aScan(aHGD9, {| aVet | aVet[2] == "GD9_PRIORI"})
 nGD9DATVIG := aScan(aHGD9, {| aVet | aVet[2] == "GD9_DATVIG"})
 nGD9ITEPLA := aScan(aHGD9, {| aVet | aVet[2] == "GD9_ITEPLA"})
 If Empty(aCGD9[1,nGD9ITEPLA])
  aCGD9[1, nGD9ITEPLA]	:= StrZero(1, Len(aCGD9[1, nGD9ITEPLA]))
 EndIf
 nLGD9 := IIF(Len(aCGD9) == 1 .And. Empty(aCGD9[1, nGD9CODMAT]), 0, Len(aCGd9))

 HS_BDados("GDA", @aHGDA, @aCGDA, @nUGDA, 2,, "'" + GA9->GA9_CODCON + "' == GDA->GDA_CODCON")
 nGDACODMED := aScan(aHGDA, {| aVet | aVet[2] == "GDA_CODMED"})
 nGDAPRIORI := aScan(aHGDA, {| aVet | aVet[2] == "GDA_PRIORI"})
 nGDADATVIG := aScan(aHGDA, {| aVet | aVet[2] == "GDA_DATVIG"})
 nGDAITEPLA := aScan(aHGDA, {| aVet | aVet[2] == "GDA_ITEPLA"})
 If Empty(aCGDA[1,nGDAITEPLA])
  aCGDA[1,nGDAITEPLA]	:= StrZero(1, Len(aCGDA[1, nGDAITEPLA]))
 EndIf
 nLGDA := IIF(Len(aCGDA) == 1 .And. Empty(aCGDA[1, nGDACODMED]), 0, Len(aCGdA))
 
 HS_BDados("GDF", @aHGDF, @aCGDF, @nUGDF, 2,, "'" + GA9->GA9_CODCON + "' == GDF->GDF_CODCON")
 nGDFCODRES := aScan(aHGDF, {| aVet | aVet[2] == "GDF_CODRES"})
 nGDFPRIORI := aScan(aHGDF, {| aVet | aVet[2] == "GDF_PRIORI"})
 nGDFDATVIG := aScan(aHGDF, {| aVet | aVet[2] == "GDF_DATVIG"})
 nGDFITEPLA := aScan(aHGDF, {| aVet | aVet[2] == "GDF_ITEPLA"})
 If Empty(aCGDF[1,nGDFITEPLA])
  aCGDF[1,nGDFITEPLA]	:= StrZero(1, Len(aCGDF[1, nGDFITEPLA]))
 EndIf
 nLGDF := IIF(Len(aCGDF) == 1 .And. Empty(aCGDF[1, nGDFCODRES]), 0, Len(aCGdF))
 
 HS_BDados("GDG", @aHGDG, @aCGDG, @nUGDG, 1,, "'" + GA9->GA9_CODCON + "' == GDG->GDG_CODCON")
 nGDGDIASEM := aScan(aHGDG, {| aVet | aVet[2] == "GDG_DIASEM"})
 nGDGHINACR := aScan(aHGDG, {| aVet | aVet[2] == "GDG_HINACR"})
 nGDGHFIACR := aScan(aHGDG, {| aVet | aVet[2] == "GDG_HFIACR"})
 nLGDG := IIF(Len(aCGDG) == 1 .And. Empty(aCGDG[1,nGDGHINACR]), 0, Len(aCGdG))
 
 For nCont := 1 To Len(aCGCM)
  cCodGCM += IIF(!EMPTY(cCodGCM), ",", "") +  "'" + aCGCM[nCont, 1]+ "'"
 Next 
 
 HS_BDados("GC1", @aHGC1, @aCGC1, @nUGC1, 1,, "GC1->GC1_CODPLA IN (" + cCodGCM + ") ") 
 nGC1ITEPLA := aScan(aHGC1, {| aVet | aVet[2] == "GC1_ITEPLA"})
 nGC1DATVIG := aScan(aHGC1, {| aVet | aVet[2] == "GC1_DATVIG"})
 nGC1TPMMED := aScan(aHGC1, {| aVet | aVet[2] == "GC1_TPMMED"})
 If Empty(aCGC1[1,nGC1ITEPLA])
  aCGC1[1, nGC1ITEPLA]	:= StrZero(1, Len(aCGC1[1, nGC1ITEPLA]))
 EndIf
 nLGC1 := IIF(Len(aCGC1) == 1 .And. Empty(aCGC1[1, nGC1ITEPLA]), 0, Len(aCGC1))

 HS_BDados("GFV", @aHGFV, @aCGFV, @nUGFV, 1,, "'" + GA9->GA9_CODCON + "' == GFV->GFV_CODCON")
 nGFVCODCAT := aScan(aHGFV, {| aVet | aVet[2] == "GFV_CODCAT"})
 nGFVITEPLA := aScan(aHGFV, {| aVet | aVet[2] == "GFV_ITEPLA"})
 If Empty(aCGFV[1, nGFVITEPLA])
  aCGFV[1, nGFVITEPLA]	:= StrZero(1, Len(aCGFV[1, nGFVITEPLA]))
 EndIf
 nLGFV := IIF(Len(aCGFV) == 1 .And. Empty(aCGFV[1, nGFVCODCAT]), 0, Len(aCGFV))
 
 HS_BDados("GGK", @aHGGK, @aCGGK, @nUGGK, 1,, "'" + GA9->GA9_CODCON + "' == GGK->GGK_CODCON")
 nGGKITEMTO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_ITEMTO"})
 nGGKTPITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_TPITEM"})
 nGGKCDITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_CDITEM"})
 nGGKDSITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_DSITEM"})
 nGGKQTTETO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_QTTETO"})
 nGGKVLTETO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_VLTETO"})
 If Empty(aCGGK[1, nGGKITEMTO])
  aCGGK[1, nGGKITEMTO]	:= StrZero(1, Len(aCGGK[1, nGGKITEMTO]))
 EndIf
 nLGGK := IIF(Len(aCGGK) == 1 .And. Empty(aCGGK[1, nGGKCDITEM]), 0, Len(aCGGK))
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DIFA18 บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro dos Diferenciados - Tratamento das funcoes        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_DIFA18(cAlias,nReg,nOpc)          
 Local aArea := GetArea() 
 Local nOpcA := 0, nGDOpc := IIf(nOpc == 2 .Or. nOpc == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE)
 Local oDlg
 Local aItensMar := {}, cCpoChave := "GA9->GA9_CODCON+GCM->GCM_CODPLA" 
 Local bFS_FacDif	:= {||FS_FacDif(aRotina[nOpc, 4])} // Facilitador para copia dos diferenciados de um plano para outro
 Local bFS_Teto  	:= {||FS_Teto(aRotina[nOpc, 4],oGGK)} // Teto Orcamentario
 Local aButtons := {}, bKeyf4 
  
 Private oHS_MBrw 
 Private nCont := 0, cGcaTipo := "0"
   
 //Private aTela := {{},{},{},{},{}}, aGets := {{},{},{},{},{}} 
 Private aTela := {}, aGets := {}
 
 oGa4:= ""
 oGa5:= ""
 oGa6:= ""
 oGaC:= ""
 oGcR:= ""
 oGc6:= ""
 oGd8:= ""
 oGd9:= ""
 oGdA:= ""
 oGdF:= ""
 oGdG:= ""
 oGEE:= ""
 oGCM:= ""
 oGC1:= ""
 oGFV:= ""
 oGGK:= ""
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Inclusao dos botoes dos facilitadores ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Aadd(aButtons	, {'PARAMETROS',{||Eval(bFS_FacDif)},STR0042, STR0051} ) //"Gerar diferenciados de um plano para outro"
 Aadd(aButtons	, {'SIMULACA',{||Eval(bFS_Teto)},"Teto Or็amentแrio", "Teto"}  ) 

 bKeyf4 :=	SetKey( VK_F4, { || Eval(bFS_FacDif)} )

 DbSelectArea("GCM")  //Posiciona GCM
 DbSetOrder(1) // GCM_FILIAL + GCM_CODCON + GCM_CODPLA
 DbSeek(xFilial("GCM") + GA9->GA9_CODCON)
 
 HS_GERACOLS(nOpc)
 
 nOpcA := 0
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From 00,0 To 38,110	Of oMainWnd  //"Convenios"

 oHS_MBrw := HS_MBrow(oDlg, "GCM", {005, 000, 435, 110}, ;
                        "'" + GA9->GA9_CODCON + "'", ;
                        "'" + GA9->GA9_CODCON + "'", ;
                        /*"GCM_STATUS"*/, /*aCores*/, /*"GCM_OK"*/, /*aResMar*/, /*@aItensMar*/, ;
                        cCpoChave, /*bViewReg*/, .F.)
  oHS_MBrw:Align := CONTROL_ALIGN_TOP
  oHS_MBrw:bChange := {||HS_GERACOLS(nOpc)}
	 
  
  // Monta o Folder
  @ 150,000 FOLDER oFolder SIZE 435,160 OF oDlg PROMPTS STR0016, STR0017, STR0018, STR0019, STR0020, STR0021, STR0024, STR0025, STR0026, STR0032, STR0034, STR0054, STR0067, STR0070 PIXEL  //"Excecoes"###"Grp. AMB"###"CH'S"###"Mat/Med/Proced."###"Cod Proc Convenio"###"Tab. Procedimento###"Tab. Tax/Dia"###"Tab. Materiais"###"Tab. Medicamentos"###"Rest/Frig" ####"Hor. Acrescimo" //"Vigencia Plano"##" Categoria"###"Teto"
  oFolder:Align := CONTROL_ALIGN_ALLCLIENT

  oGA4 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,,,,99999,,,, oFolder:aDialogs[1], aHGA4, aCGA4)
  oGA4:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGA4:lF3Header:=.F.   //Instrucao para a MsNewGetDados pegar a Consulta no SXB a partir do que foi modificado atraves da funcao HS_F3A18().
  oGA4:bChange := {|| HS_F3A18("GA4")}
   
  oGA5 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,,,,99999,,,, oFolder:aDialogs[2], aHGA5, aCGA5)  
  oGA5:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGA6 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,,,,99999,,,, oFolder:aDialogs[3], aHGA6, aCGA6)
  oGA6:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT 
  
  oGAC := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,,,,99999,,,, oFolder:aDialogs[4], aHGAC, aCGAC)
  oGAC:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGAC:lF3Header:=.F.   //Instrucao para a MsNewGetDados pegar a Consulta no SXB a partir do que foi modificado atraves da funcao HS_F3A18().
  oGAC:bChange := {|| HS_F3A18("GAC")}
  
  oGCR := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,"+GCR_ITEM",,,99999,,,, oFolder:aDialogs[5], aHGCR, aCGCR)
  oGCR:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGC6 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGC6:oBrowse:nAt, oGC6:aCols, {nGC6TABPRO, nGC6DATVIG})",,"+GC6_ITEPLA",,,99999,,,, oFolder:aDialogs[6], aHGC6, aCGC6)
  oGC6:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGD8 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGD8:oBrowse:nAt, oGD8:aCols, {nGD8CODTXD, nGD8DATVIG})",,"+GD8_ITEPLA",,,99999,,,, oFolder:aDialogs[7], aHGD8, aCGD8)
  oGD8:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGD9 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGD9:oBrowse:nAt, oGD9:aCols, {nGD9CODMAT, nGD9DATVIG})",,"+GD9_ITEPLA",,,99999,,,, oFolder:aDialogs[8], aHGD9, aCGD9)
  oGD9:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGDA := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGDA:oBrowse:nAt, oGDA:aCols, {nGDACODMED, nGDADATVIG})",,"+GDA_ITEPLA",,,99999,,,, oFolder:aDialogs[9], aHGDA, aCGDA)
  oGDA:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGDF := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGDF:oBrowse:nAt, oGDF:aCols, {nGDFCODRES, nGDFDATVIG})",,"+GDF_ITEPLA",,,99999,,,, oFolder:aDialogs[10], aHGDF, aCGDF)
  oGDF:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGDG := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,,,,99999,,,, oFolder:aDialogs[11], aHGDG, aCGDG)
  oGDG:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGC1 := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,"HS_DuplAC(oGC1:oBrowse:nAt, oGC1:aCols, {nGC1DATVIG})",,"+GC1_ITEPLA",,,99999,,,, oFolder:aDialogs[12], aHGC1, aCGC1)
  oGC1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  
  oGFV := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,"+GFV_ITEPLA",,,99999,,,, oFolder:aDialogs[13], aHGFV, aCGFV)
  oGFV:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGFV:oBrowse:bDelete    := {|| IIf(FS_VldDel("GFV",cCodPla), oGFV:DELLINE(), .F.)}
    
  oGGK := MsNewGetDados():New(000, 000, 125, 435, nGDOpc,,,"+GGK_ITEMTO",,,99999,,,, oFolder:aDialogs[14], aHGGK, aCGGK)
  oGGK:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
  oGGK:lF3Header:=.F.   //Instrucao para a MsNewGetDados pegar a Consulta no SXB a partir do que foi modificado atraves da funcao HS_F3A18().  
  oGGK:oBrowse:bDelete    := {|| IIf(FS_VldDel("GGK",cCodPla), oGGK:DELLINE(), .F.)}
  oGGK:bChange := {|| HS_F3A18("GGK")}  

		oFolder:bChange    := {|| IIf(oFolder:nOption == 8, cGcaTipo := "0", IIf(oFolder:nOption == 9, cGcaTipo := "1", cGcaTipo := "2"))}
 
 

 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, ;
                                                                IIF(Obrigatorio(aGets, aTela) .And. ; 
                                                                  HS_TudoOK("GA4", oGA4, nGA4ORIDES) .And. ;
                                                                  HS_TudoOK("GA5", oGA5, nGA5CODGPA) .And. ;
                                                                  HS_TudoOK("GA6", oGA6, nGA6CHSVAL) .And. ;
                                                                  HS_TudoOK("GAC", oGAC, nGACARQORI) .And. ;
                                                                  HS_TudoOK("GCR", oGCR, nGCRCODESP) .And. ;
                                                                  HS_TudoOK("GC6", oGC6, nGC6TABPRO) .And. ;
                                                                  HS_TudoOK("GD8", oGD8, nGD8CODTXD) .And. ;
                                                                  HS_TudoOK("GD9", oGD9, nGD9CODMAT) .And. ;
                                                                  HS_TudoOK("GDA", oGDA, nGDACODMED) .And. ;
                                                                  HS_TudoOK("GDF", oGDF, nGDFCODRES) .And. ;
                                                                  HS_TudoOK("GDG", oGDG, nGDGHINACR) .And. ;
                                                                  HS_TudoOK("GFV", oGFV, nGFVCODCAT) .And. ;
                                                                  HS_TudoOK("GGK", oGGK, nGGKITEMTO) .And. ;
                                                                  HS_TudoOK("GC1", oGC1, nGC1DATVIG),      ;
                                                                  oDlg:End(), nOpcA == 0)}, ;  
                                                            {|| nOpcA := 0, oDlg:End()},, aButtons) 
                  
	SetKey(VK_F4, bKeyF4)
 If nOpcA == 1
  FS_GrvA18(nOpc)
 EndIf   
 RestArea(aArea)
Return(Nil) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldA18 บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos campos chave dos relacionamentos             บฑฑ
ฑฑบ          ณ para inclusao                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldA18(cAlias)
 Local lRet   := .F., cAliasOld := Alias() 
 Local nPos   := 0
 Local aArea  := GetArea()

 If cAlias=="GA4"
	 If     cGa4_OriDes $ "0/3"
   If !(lRet := HS_SeekRet("SB1", "PadR(AllTrim(M->GA4_CODDES), Len(SB1->B1_COD))", 1, .F., "GA4_DESDES", "B1_DESC",,, .T.))
    HS_MsgInf(STR0043, STR0009, STR0056) //"Mat/Med nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"###"Valida็ใo dos campos chaves"
	  EndIf  
 	ElseIf cGa4_OriDes $ "1/4/5"
 	 If !(lRet := HS_SeekRet("GA7", "PadR(AllTrim(M->GA4_CODDES), Len(GA7->GA7_CODPRO))", 1, .F., "GA4_DESDES", "GA7_DESC",,, .T.))
    HS_MsgInf(STR0045, STR0009, STR0056) //"Procedimento nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf
	 ElseIf cGa4_OriDes $ "6/7/9"
	  If !(lRet := HS_SeekRet("GAQ", "PadR(AllTrim(M->GA4_CODDES), Len(GAQ->GAQ_GRUPRO))", 1, .F., "GA4_DESDES", "GAQ_DESC",,, .T.))
    HS_MsgInf(STR0046, STR0009, STR0056) //"Grupo de Procedimento nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
 	 EndIf 
	 ElseIf cGa4_OriDes == "2"
	  If !(lRet := HS_SeekRet("GAA", "PadR(AllTrim(M->GA4_CODDES), Len(GAA->GAA_CODTXD))", 1, .F., "GA4_DESDES", "GAA_DESC",,, .T.))
    HS_MsgInf(STR0045, STR0009, STR0056) //"Procedimento nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
	  EndIf
 	ElseIf cGa4_OriDes == "8"
   If !(lRet := HS_SeekRet("GCS", "PadR(AllTrim(M->GA4_CODDES), Len(GCS->GCS_CODLOC))", 1, .F., "GA4_DESDES", "GCS_NOMLOC",,, .T.))
    HS_MsgInf(STR0047, STR0009, STR0056) //"Setor nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf 
	 EndIf                  
 
 ElseIf cAlias == "GAC"
  If  cGac_ArqOri == "0"
   If !(lRet := HS_SeekRet("SB1", "PadR(AllTrim(M->GAC_CODPRO), Len(SB1->B1_COD))", 1, .F., "GAC_DESPRO", "B1_DESC",,, .T.))
    HS_MsgInf(STR0043, STR0009, STR0056)  //"Mat/Med nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf  
  ElseIf cGac_ArqOri == "1"
   If !(lRet := HS_SeekRet("GA7", "PadR(AllTrim(M->GAC_CODPRO), Len(GA7->GA7_CODPRO))", 1, .F., "GAC_DESPRO", "GA7_DESC",,, .T.))
    HS_MsgInf(STR0045, STR0009, STR0056) //"Procedimento nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf  
  ElseIf cGac_ArqOri == "2"
   If !(lRet := HS_SeekRet("GAF", "PadR(AllTrim(M->GAC_CODPRO), Len(GAF->GAF_CODKIT))", 1, .F., "GAC_DESPRO", "GAF_DESKIT",,, .T.))
    HS_MsgInf(STR0048, STR0009, STR0056) //"Kit nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf  
  ElseIf cGac_ArqOri == "3"
   If !(lRet := HS_SeekRet("GAA", "PadR(AllTrim(M->GAC_CODPRO), Len(GAA->GAA_CODTXD))", 1, .F., "GAC_DESPRO", "GAA_DESC",,, .T.))
    HS_MsgInf(STR0049, STR0009, STR0056) //"Tax/Dia nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf
	 ElseIf cGac_ArqOri == "4"
	  If !(lRet := HS_SeekRet("GA1", "PadR(AllTrim(M->GAC_CODPRO), Len(GA1->GA1_CODPCT))", 1, .F., "GAC_DESPRO", "GA1_DESC",,, .T.))
    HS_MsgInf(STR0050, STR0009, STR0056) //"Procedimento Padrao"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf    
  EndIf 
 
 ElseIf cAlias == "GC6P"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGC6TABPRO] <> aCols[n, nGC6TABPRO] .And. aVet[nGC6PRIORI] == M->GC6_PRIORI})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0022, STR0009, STR0056) //"Prioridade duplicada"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GC6_PRIORI         := Space(aHeader[nGc6Priori, 4])
  ElseIf !(lRet := Len(ALLTRIM(M->GC6_PRIORI)) == 2)
   HS_MsgInf(STR0059, STR0009, STR0044) //"Tamanho do campo nใo pode ser menor que 2 dํgitos"##"Aten็ใo"##"Tab. Procedimento"  
   M->GC6_PRIORI         := Space(aHeader[nGc6Priori, 4]) 
  EndIf
	
	ElseIf cAlias == "GC6V"                         
	 If cAlias == "GC6V"
	  nPos:= aScan(aCols, {| aVet | aVet[nGC6TABPRO] == aCols[n, nGc6TabPro] .And. aVet[nGC6DATVIG] == M->GC6_DATVIG})
	 EndIf
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0023, STR0009, STR0056) //"Vig๊ncia duplicada para esta tabela"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GC6_TABPR := Space(aHeader[nGc6TabPro, 4])
  EndIf  	   
 
 ElseIf cAlias == "GD8P"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGD8CODTXD] <> aCols[n, nGD8CODTXD] .And. aVet[nGD8PRIORI] == M->GD8_PRIORI})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0022, STR0009, STR0056) //STR0022 "Prioridade duplicada"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GD8_PRIORI         := Space(aHeader[nGd8Priori, 4])
  ElseIf !(lRet := Len(ALLTRIM(M->GD8_PRIORI)) == 2)
   HS_MsgInf(STR0059, STR0009, STR0060) //"Tamanho do campo nใo pode ser menor que 2 dํgitos"##"Aten็ใo"##"Tab. Tax/Dia"  
   M->GD8_PRIORI := Space(aHeader[nGd8Priori, 4])
  EndIf
	 	
	ElseIf cAlias == "GD8V"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGD8CODTXD] == aCols[n, nGD8CODTXD] .And. aVet[nGD8DATVIG] == M->GD8_DATVIG })
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0023, STR0009, STR0056) //"Vig๊ncia duplicada para esta tabela"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GD8_DATVIG := Space(aHeader[nGD8DATVIG, 4])
  EndIf  	   
 
 ElseIf cAlias == "GD9P"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGD9CODMAT] <> aCols[n, nGD9CODMAT] .And. aVet[nGD9PRIORI] == M->GD9_PRIORI})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0022, STR0009, STR0056) //STR0022 "Prioridade duplicada"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GD9_PRIORI         := Space(aHeader[nGd9Priori, 4])
  ElseIf !(lRet := Len(ALLTRIM(M->GD9_PRIORI)) == 2)
   HS_MsgInf(STR0059, STR0009, STR0061) //"Tamanho do campo nใo pode ser menor que 2 dํgitos"##"Aten็ใo"##"Tab. Materiais"  
   M->GD9_PRIORI         := Space(aHeader[nGd9Priori, 4])
  EndIf
	
	ElseIf cAlias == "GD9V"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGD9CODMAT] == aCols[n, nGD9CODMAT] .And. aVet[nGD9DATVIG] == M->GD9_DATVIG })
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0023, STR0009, STR0056) //"Vig๊ncia duplicada para esta tabela"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GD9_CODMAT := Space(aHeader[nGd9CODMAT, 4])
  EndIf  	   
 
 ElseIf cAlias == "GDAP"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGDACODMED] <> aCols[n, nGDACODMED] .And. aVet[nGDAPRIORI] == M->GDA_PRIORI})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0022, STR0009, STR0056) //"Prioridade duplicada"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GDA_PRIORI := Space(aHeader[nGdAPRIORI, 4])
  ElseIf !(lRet := Len(ALLTRIM(M->GDA_PRIORI)) == 2)
   HS_MsgInf(STR0059, STR0009, STR0062) //"Tamanho do campo nใo pode ser menor que 2 dํgitos"##"Aten็ใo"##"Tab. Medicamentos"  
   M->GDA_PRIORI := Space(aHeader[nGdAPRIORI, 4])
  EndIf
	
	ElseIf cAlias == "GDAV"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGDACODMED] == aCols[n, nGDACODMED] .And. aVet[nGDADATVIG] == M->GDA_DATVIG})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0023, STR0009, STR0056) //"Tab. Medicamentos Repetida"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GDA_CODMED := Space(aHeader[nGdACODMED, 4])
  EndIf
 
 ElseIf cAlias == "GDFP"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGDFCODRES] <> aCols[n, nGDFCODRES] .And. aVet[nGDFPRIORI] == M->GDF_PRIORI})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0022, STR0009, STR0056) //"Prioridade duplicada"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GDF_PRIORI := Space(aHeader[nGdFPRIORI, 4])
  ElseIf !(lRet := Len(ALLTRIM(M->GDF_PRIORI)) == 2)
   HS_MsgInf(STR0059,STR0009, STR0063) //"Tamanho do campo nใo pode ser menor que 2 dํgitos"##"Aten็ใo"##"Rest/Frig" 
   M->GDF_PRIORI := Space(aHeader[nGdFPRIORI, 4])
  EndIf
	
	ElseIf cAlias == "GDFV"    
	 nPos:= aScan(aCols, {| aVet | aVet[nGDFCODRES] == aCols[n, nGDFCODRES] .And. aVet[nGDFDATVIG] == M->GDF_DATVIG})
	 lRet:= IIf(nPos == 0, .T., .F.)
	 If !lRet
   HS_MsgInf(STR0023, STR0009, STR0056) //"Tab. Restaurante/Frigobar Repetida"###"Atencao"###"Valida็ใo dos campos chaves"
   M->GDF_CODRES := Space(aHeader[nGdFCODRES, 4])
  EndIf  
 
	ElseIf cAlias == "GGKT"
	 lRet := .T.
	 If !(lRet := M->GGK_TPITEM $ "123")
    HS_MsgInf(STR0075, STR0009, STR0056) //"Item invalido"###"Atencao"###"Valida็ใo dos campos chaves"	 
    M->GGK_TPITEM := Space(aHeader[nGGKTPITEM, 4])   
  	  
	 ElseIf !Empty(aCols[n, nGGKCDITEM])
 	 If !(lRet := (aScan(aCols, {| aVet | aVet[nGGKTPITEM] == M->GGK_TPITEM .And. aVet[nGGKCDITEM] == aCols[n, nGGKCDITEM]}) == 0))
    HS_MsgInf(STR0071, STR0009, STR0056) //"Item duplicado"###"Atencao"###"Valida็ใo dos campos chaves"
    M->GGK_TPITEM := Space(aHeader[nGGKTPITEM, 4])
   EndIf  
  Endif
  
  If lRet
   aCols[n][nGGKCDITEM] := Space(aHeader[nGGKCDITEM][4])
   aCols[n][nGGKDSITEM] := Space(aHeader[nGGKDSITEM][4])
   HS_F3A18("GGK")
  Endif 
 
	ElseIf cAlias == "GGKC"
  If cGGK_TpItem == "1"      //Procedimento
 	 If !(lRet := HS_SeekRet("GA7", "PadR(AllTrim(M->GGK_CDITEM), Len(GA7->GA7_CODPRO))", 1, .F., "GGK_DSITEM", "GA7_DESC",,, .T.))
    HS_MsgInf(STR0045, STR0009, STR0056) //"Procedimento nao encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   EndIf
  ElseIf cGGK_TpItem == "2"  //Especialidade
 	 If !(lRet := HS_SeekRet("GFR", "PadR(AllTrim(M->GGK_CDITEM), Len(GFR->GFR_CDESPE))", 1, .F., "GGK_DSITEM", "GFR_DSESPE",,, .T.))
    HS_MsgInf(STR0072, STR0009, STR0056) //"Especialidade nใo encontrada"###"Atencao"###"Valida็ใo dos campos chaves"
   Endif 
  Else                       //Grupo de Procedimento
 	 If !(lRet := HS_SeekRet("GAQ", "PadR(AllTrim(M->GGK_CDITEM), Len(GAQ->GAQ_GRUPRO))", 1, .F., "GGK_DSITEM", "GAQ_DESC",,, .T.))
    HS_MsgInf(STR0081, STR0009, STR0056) //"Grupo de Procedimento nใo encontrado"###"Atencao"###"Valida็ใo dos campos chaves"
   Endif 
  Endif
  
  If lRet
 	 If !(lRet := (aScan(aCols, {| aVet | aVet[nGGKTPITEM] == aCols[n, nGGKTPITEM] .And. aVet[nGGKCDITEM] == M->GGK_CDITEM}) == 0))
    HS_MsgInf(STR0071, STR0009, STR0056) //"Item duplicado"###"Atencao"###"Valida็ใo dos campos chaves"
    M->GGK_CDITEM := Space(aHeader[nGGKCDITEM, 4])
    M->GGK_DSITEM := Space(aHeader[nGGKDSITEM, 4])
   EndIf  
  EndIf  
  
	ElseIf cAlias == "GGKV" .And. !(lRet := (M->GGK_VLTETO >= 0))
  HS_MsgInf(STR0073, STR0009, STR0070) //"Valor invalido"###"Atencao"###"Teto Or็amentแrio"

	ElseIf cAlias == "GGKQ" .And. !(lRet := (M->GGK_QTTETO >= 0))
  HS_MsgInf(STR0074, STR0009, STR0070) //"Quantidade invalida"###"Atencao"###"Teto Or็amentแrio"
 
 ElseIf cAlias == "GCM"
  If AllTrim(ReadVar()) == "M->GCM_LAYOUT"
   If !(lRet := Vazio() .Or. HS_SeekRet("GG2", "M->GCM_LAYOUT", 1, .F., "GCM_DSLOUT", "GG2_DESCRI",,, .T.))
    HS_MsgInf("Layout nใo encontrado", STR0009, "Valida็ใo de Plano") //"Layout nใo encontrado"###"Atencao"###"Valida็ใo de Plano"
   EndIf 
  EndIf
 EndIf 
 
 DbSelectArea(cAliasOld)
 RestArea(aArea)     
Return(lRet)
                              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvA18 บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de Atualizacao das tabelas                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GrvA18(nOpc)
 Local wProcura := .F.
 Local lRet := .T.
 Local nCt  := 0 
 Local lExclui := .F.
 
 aCGA4 := aClone(oGA4:aCols)
 aCGA5 := aClone(oGA5:aCols)
 aCGA6 := aClone(oGA6:aCols)
 aCGAC := aClone(oGAC:aCols)
 aCGCR := aClone(oGCR:aCols)   
 aCGC6 := aClone(oGC6:aCols)
 aCGD8 := aClone(oGD8:aCols)
 aCGD9 := aClone(oGD9:aCols)
 aCGDA := aClone(oGDA:aCols)
 aCGDF := aClone(oGDF:aCols)
 aCGDG := aClone(oGDG:aCols)
 aCGC1 := aClone(oGC1:aCols)
 aCGFV := aClone(oGFV:aCols)
 aCGGK := aClone(oGGK:aCols)
  
 If nOpc # 2 // nao for consulta
  DbSelectArea("GA9")
  DbSetOrder(1) // GA9_FILIAL + GA9_CODCON
  wProcura := DbSeek(xFilial("GA9") + GA9->GA9_CODCON)
  If Inclui .Or. Altera 
	
	  For nCt:= 1  To Len(aCGA4)
		  If aCGA4[nCt, Len(aHGA4) + 1]
 	   FS_Deleta("GA4", 1, "GA9->GA9_CODCON + cCodPla + aCGA4[pForACols, nGA4ORIDES]", aCGA4, nGa4OriDes)  // Excluir relacionamento GA4  
		 	 lExclui := .T.
		 	 Exit
		 	EndIf
		 Next	 
   
   If !lExclui
    For nCt:= 1  To Len(aCGA5)
  		 If aCGA5[nCt, Len(aHGA5) + 1]
   		 FS_Deleta("GA5", 1, "GA9->GA9_CODCON + cCodPla + aCGA5[pForACols, nGA5CODGPA]", aCGA5, nGa5CodGpa)  // Excluir relacionamento GA5
		  	 lExclui := .T.
		  	 Exit
		 	 EndIf
 		 Next
	  EndIf
	  	 
		 If !lExclui
		  For nCt := 1 To Len(aCGA6)	 
 		  If aCGA6[nCt, Len(aHGA6) + 1]
      FS_Deleta("GA6", 1, "GA9->GA9_CODCON + cCodPla + aCGA6[pForACols, nGA6TIPCHF]", aCGA6, nGA6CHSVAL)  // Excluir relacionamento GA6
			   lExclui := .T.
 			  Exit
	 		 EndIf
		 	Next   
		 EndIf	
			
			If !lExclui
			 For nCt := 1  To Len(aCGAC)
 			 If aCGAC[nCt, Len(aHGAC) + 1]
      FS_Deleta("GAC", 1, "GA9->GA9_CODCON + cCodPla + aCGAC[pForACols, nGACARQORI]", aCGAC, nGacArqOri)
	 		  lExclui := .T.
 	 		 Exit
	  		EndIf
	  	Next
	  EndIf	
	 		 
			If !lExclui
		  For nCt := 1  To Len(aCGCR)
		   If aCGCR[nCt, Len(aHGCR) + 1]
 	    FS_Deleta("GCR", 1, "GA9->GA9_CODCON + aCGCR[pForACols, nGcrItem]", aCGCR, nGcrItem)   
 	 		 lExclui := .T. 
	  		 Exit
	  		EndIf
	 	 Next
	 	EndIf
	 	
	 	If !lExclui
 	 	For nCt := 1  To Len(aCGC6)	  
	 	  If aCGC6[nCt, Len(aHGC6) + 1] 
 	 	  FS_Deleta("GC6", 2, "cCodPla + aCGC6[pForACols, nGC6ITEPLA]", aCGC6, nGC6ITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(aCGD8)	  
	 	  If aCGD8[nCt, Len(aHGD8) + 1] 
 	 	  FS_Deleta("GD8", 2, "cCodPla + aCGD8[pForACols, nGD8ITEPLA]", aCGD8, nGD8ITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1  To Len(aCGD9)	  
	 	  If aCGD9[nCt, Len(aHGD9) + 1] 
 	 	  FS_Deleta("GD9", 2, "cCodPla + aCGD9[pForACols, nGD9ITEPLA]", aCGD9, nGD9ITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(aCGDA)	  
	 	  If aCGDA[nCt, Len(aHGDA) + 1] 
 	 	  FS_Deleta("GDA", 2, " cCodPla + aCGDA[pForACols, nGDAITEPLA]", aCGDA, nGDAITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(aCGDF)	  
	 	  If aCGDF[nCt, Len(aHGDF) + 1] 
 	 	  FS_Deleta("GDF", 2, "cCodPla + aCGDF[pForACols, nGDFITEPLA] ", aCGDF, nGDFITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(aCGDG)	  
	 	  If aCGDG[nCt, Len(aHGDG) + 1] 
 	 	  FS_Deleta("GDG", 1, "GA9->GA9_CODCON + cCodPla + aCGDG[pForACols, nGDGDIASEM] + aCGDG[pForACols, nGDGHINACR] + aCGDG[pForACols, nGDGHFIACR]", aCGDG, nGDGHINACR)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
	
			If !lExclui
 	 	For nCt := 1 To Len(aCGEE)	  
	 	  If aCGEE[nCt, Len(aHGEE) + 1] 
 	 	  FS_Deleta("GEE", 1, "GA9->GA9_CODCON + aCGEE[pForACols, nGEEITEM]", aCGEE, nGEEITEM)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(aCGC1)	  
	 	  If aCGC1[nCt, Len(aHGC1) + 1] 
 	 	  FS_Deleta("GC1", 2, "cCodPla + aCGC1[pForACols, nGC1ITEPLA]", aCGC1, nGC1ITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
   
	  If !lExclui
 	 	For nCt := 1 To Len(aCGFV)	  
	 	  If aCGFV[nCt, Len(aHGFV) + 1] 
 	 	  FS_Deleta("GFV", 1, "cCodPla + aCGFV[pForACols, nGFVITEPLA]", aCGFV, nGFVITEPLA)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf

	  If !lExclui
 	 	For nCt := 1 To Len(aCGGK)	  
	 	  If aCGGK[nCt, Len(aHGGK) + 1] 
 	 	  FS_Deleta("GGK", 1, "cCodPla + aCGGK[pForACols, nGGKITEMTO]", aCGGK, nGGKITEMTO)
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf

   FS_Grava("GA4", 1, "GA9->GA9_CODCON + cCodPla + aCGA4[pForACols, nGA4ORIDES] + aCGA4[pForACols, nGA4CODDES] + DTOS(aCGA4[pForACols, nGA4DATVIG])", aHGA4, aCGA4, nUGA4, nGa4OriDes)
   FS_Grava("GA5", 1, "GA9->GA9_CODCON + cCodPla + aCGA5[pForACols, nGA5CODGPA] + DTOS(aCGA5[pForACols, nGA5DATVIG])", aHGA5, aCGA5, nUGA5, nGa5CodGpa)
   FS_Grava("GA6", 1, "GA9->GA9_CODCON + cCodPla + aCGA6[pForACols, nGA6TIPCHF] + aCGA6[pForACols, nGA6CODLOC] + DTOS(aCGA6[pForACols, nGA6DATVIG])", aHGA6, aCGA6, nUGA6, nGA6CHSVAL)
   FS_Grava("GAC", 1, "GA9->GA9_CODCON + cCodPla + aCGAC[pForACols, nGACARQORI] + aCGAC[pForACols, nGACCODPRO]  + DTOS(aCGAC[pForACols, nGACDATVIG])", aHGAC, aCGAC, nUGAC, nGacArqOri)
   FS_Grava("GCR", 2, "GA9->GA9_CODCON + aCGCR[pForACols, nGCRCODPRO] + cCodPla + aCGCR[pForACols, nGCRCODESP] + aCGCR[pForACols, nGCRCODLOC] + aCGCR[pForACols, nGCRHORPRO]", aHGCR, aCGCR, nUGCR, nGcrCodPro)   
   FS_Grava("GC6", 2, "cCodPla + aCGC6[pForACols, nGC6ITEPLA] ", aHGC6, aCGC6, nUGC6, nGC6TABPRO)
   FS_Grava("GD8", 2, "cCodPla + aCGD8[pForACols, nGD8ITEPLA] ", aHGD8, aCGD8, nUGD8, nGD8CODTXD)
   FS_Grava("GD9", 2, "cCodPla + aCGD9[pForACols, nGD9ITEPLA] ", aHGD9, aCGD9, nUGD9, nGD9CODMAT)
   FS_Grava("GDA", 2, "cCodPla + aCGDA[pForACols, nGDAITEPLA] ", aHGDA, aCGDA, nUGDA, nGDACODMED)
   FS_Grava("GDF", 2, "cCodPla + aCGDF[pForACols, nGDFITEPLA] ", aHGDF, aCGDF, nUGDF, nGDFCODRES)
   FS_Grava("GDG", 1, "GA9->GA9_CODCON + cCodPla + aCGDG[pForACols, nGDGDIASEM] + aCGDG[pForACols, nGDGHINACR] + aCGDG[pForACols, nGDGHFIACR]", aHGDG, aCGDG, nUGDG, nGDGHINACR)
   FS_Grava("GC1", 2, "cCodPla + aCGC1[pForACols, nGC1ITEPLA]", aHGC1, aCGC1, nUGC1, nGC1ITEPLA)
   FS_Grava("GFV", 1, "cCodPla + aCGFV[pForACols, nGFVITEPLA] ", aHGFV, aCGFV, nUGFV, nGFVCODCAT)
   FS_Grava("GGK", 1, "cCodPla + aCGGK[pForACols, nGGKITEMTO]", aHGGK, aCGGK, nUGGK, nGGKITEMTO)
   
  Else  // exclusao
   If wProcura
    FS_Deleta("GA4", 1, "GA9->GA9_CODCON + cCodPla + aCGA4[pForACols, nGA4ORIDES] + aCGA4[pForACols, nGA4CODDES] + DTOS(aCGA4[pForACols, nGA4DATVIG])", aCGA4, nGa4OriDes)  // Excluir relacionamento GA4
    FS_Deleta("GA5", 1, "GA9->GA9_CODCON + cCodPla + aCGA5[pForACols, nGA5CODGPA] + DTOS(aCGA5[pForACols, nGA5DATVIG])", aCGA5, nGa5CodGpa)  // Excluir relacionamento GA5
    FS_Deleta("GA6", 1, "GA9->GA9_CODCON + cCodPla + aCGA6[pForACols, nGA6TIPCHF] + aCGA6[pForACols, nGA6CODLOC] + DTOS(aCGA6[pForACols, nGA6DATVIG])", aCGA6, nGA6CHSVAL)  // Excluir relacionamento GA6
    FS_Deleta("GAC", 1, "GA9->GA9_CODCON + cCodPla + aCGAC[pForACols, nGACARQORI] + aCGAC[pForACols, nGACCODPRO]  + DTOS(aCGAC[pForACols, nGACDATVIG])", aCGAC, nGacArqOri)  // Excluir relacionamento GAC
    FS_Deleta("GCR", 1, "GA9->GA9_CODCON + aCGCR[pForACols, nGCRITEM]"              , aCGCR, nGcrItem  )  // Excluir relacionamento GCR
    FS_Deleta("GC6", 2, "cCodPla + aCGC6[pForACols, nGC6ITEPLA]", aCGC6, nGC6ITEPLA) // Excluir relacionamento GC6
    FS_Deleta("GD8", 2, "cCodPla + aCGD8[pForACols, nGD8ITEPLA]", aCGD8, nGD8ITEPLA)
    FS_Deleta("GD9", 2, "cCodPla + aCGD9[pForACols, nGD9ITEPLA]", aCGD9, nGD9ITEPLA)
    FS_Deleta("GDA", 2, "cCodPla + aCGDA[pForACols, nGDAITEPLA]", aCGDA, nGDAITEPLA)
    FS_Deleta("GDF", 2, "cCodPla + aCGDF[pForACols, nGDFITEPLA]", aCGDF, nGDFITEPLA)
    FS_Deleta("GDG", 1, "GA9->GA9_CODCON + cCodPla + aCGDG[pForACols, nGDGDIASEM] + aCGDG[pForACols, nGDGHINACR] + aCGDG[pForACols, nGDGHFIACR]", aCGDG, nGDGHINACR)
    FS_Deleta("GC1", 2, "cCodPla + aCGC1[pForACols, nGC1ITEPLA]", aCGC1, nGC1ITEPLA)
    FS_Deleta("GFV", 1, "cCodPla + aCGFV[pForACols, nGFVITEPLA]", aCGFV, nGFVITEPLA)
    FS_Deleta("GGK", 1, "cCodPla + aCGGK[pForACols, nGGKITEPLA]", aCGGK, nGGKITEMTO)
   EndIf
  EndIf
 EndIf              
Return(lRet)                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Grava  บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava arquivos de relacionamento - Ga4, Ga5, GA6, GAC, GCR บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Grava(cAlias, nOrd, cChave, aHGrv, aCGrv, nUGrv, nPos)
 Local nForACols := 0, cAliasOld := Alias(), lAchou := .F.
 Local cPref := cAlias + "->" + PrefixoCpo(cAlias)
 Local lCond := .F.
 
 If Len(aCGrv) > 0
  If ValType(aCGrv[1, nPos]) == "C"
   lCond := !Empty(aCGrv[1, nPos]) 
  ElseIf ValType(aCGrv[1, nPos]) == "N"  
	  lCond := !aCGrv[1, nPos] == 0 
  ElseIf ValType(aCGrv[1, nPos]) == "D"  
	  lCond := !aCGrv[1, nPos] == CTOD("  /  /  ")
	 EndIf   	 
	EndIf 
 
 If Len(aCGrv) > 1 .Or. lCond   
  For nForACols := 1 To Len(aCGrv)
   pForACols := nForACols
 
   DbSelectArea(cAlias)
   DbSetOrder(nOrd)
   lAchou := DbSeek(xFilial(cAlias) + &(cChave))
   If aCGrv[nForACols, Len(aHGrv)+ 1] .And. lAchou // exclusao
    RecLock(cAlias, .F.)
    DbDelete()
    MsUnlock()
   Else
    If !aCGrv[nForACols, nUGrv + 1]
     RecLock(cAlias, !lAchou)
      HS_GRVCPO(cAlias, aCGrv, aHGrv, nForACols)
      &(cPref + "_FILIAL") := xFilial(cAlias)
      If cAlias <> "GC1"
       &(cPref + "_CODCON") := GA9->GA9_CODCON
      EndIf 
      &(cPref + "_CODPLA") := cCodPla     
      &(cPref + "_LOGARQ") := HS_LogArq()
     MsUnlock()                  
    EndIf 
   EndIf
  Next
 EndIf
 DbSelectArea(cAliasOld)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Deleta บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de DELETE dos relacionamentos dos Diferenciados     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Deleta(cAlias, nOrd, cChave, aCGrv, nPos)
 Local nForDel := 0, cAliasOld := Alias()
 Local lCond   := .F.

 If Len(aCGrv) <= 0
  Return(Nil)
 EndIf
 
 If ValType(aCGrv[1, nPos]) == "C"
  lCond := !Empty(aCGrv[1, nPos]) 
 ElseIf ValType(aCGrv[1, nPos]) == "N"  
	 lCond := !aCGrv[1, nPos] == 0 
 ElseIf ValType(aCGrv[1, nPos]) == "D"  
	 lCond := !aCGrv[1, nPos] == CTOD("  /  /  ")
	EndIf   	 
 
 If Len(aCGrv) > 1 .Or. lCond   
  For nForDel := 1 To Len(aCGrv)
   pForACols := nForDel
 
   DbSelectArea(cAlias)
   DbSetOrder(nOrd)
   If DbSeek(xFilial(cAlias) + &(cChave))
    RecLock(cAlias, .F.)
    DbDelete()
    MsUnlock()
   EndIf
  Next
 EndIf 
 
 DbSelectArea(cAliasOld)
Return(Nil)                          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_F3A18  บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao qdo pressionar a tecla F3 nos campos.  บฑฑ
ฑฑบ          ณ Chamada do Valid dos Campos.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_F3A18(cAlias) 

If cAlias == "GA4"
 If !(ReadVar() == "M->GA4_ORIDES")
  M->GA4_ORIDES := aCols[n][nGa4OriDes]
 EndIf  

 cGa4_OriDes := IIF(ReadVar() == "M->GA4_ORIDES", M->GA4_ORIDES, aCols[n][nGa4OriDes])
 
 If     cGa4_OriDes $ "0/3" // Mat/Med ou Mat/Med Especial
  oGA4:aInfo[nGa4CodDes][01] := "SB1"
 ElseIf cGa4_OriDes $ "1/4/5" // Procedimento  ou Procedimento Especial ou Urgencia
  oGA4:aInfo[nGa4CodDes][01] := "GA7"
 ElseIf cGa4_OriDes == "2" // Taxas / Diarias
  oGA4:aInfo[nGa4CodDes][01] := "GAA"
 ElseIf cGa4_OriDes $ "6/7/9" // Grupo de Procedimentos
  oGA4:aInfo[nGa4CodDes][01] := "GAQ"
 ElseIf cGa4_OriDes == "8" // SETOR
  oGA4:aInfo[nGa4CodDes][01] := "GCS"
 EndIf 

ElseIf cAlias == "GAC" 
 If !(ReadVar() == "M->GAC_ARQORI")
  M->GAC_ARQORI := aCols[n][nGacArqOri]
 Else // sempre limpa o codigo/desc do produto
  oGAC:aCols[n][nGACCODPRO]  := SPACE(Len(GAC->GAC_CODPRO)) 
  oGAC:aCols[n][nGACDESPRO] := SPACE(Len(GA7->GA7_DESC))  
 EndIf  

 cGac_ArqOri := IIF(ReadVar() == "M->GAC_ARQORI", M->GAC_ARQORI, aCols[n][nGacArqOri])
 
 If     cGac_ArqOri == "0" // Mat/Med
  oGAC:aInfo[nGacCodPro][01] := "SB1"
 ElseIf cGac_ArqOri == "1" // Procedimento/Honorario 
  oGAC:aInfo[nGacCodPro][01] := "GA7"
 ElseIf cGac_ArqOri == "2" // Kit
  oGAC:aInfo[nGacCodPro][01] := "GAF"
 ElseIf cGac_ArqOri == "3" // Taxas/Diarias
  oGAC:aInfo[nGacCodPro][01] := "GAA"   
 ElseIf cGac_ArqOri == "4" // Procedimento padrao
  oGAC:aInfo[nGacCodPro][01] := "GA1"   
 EndIf
  
ElseIf cAlias == "GGK"
 If !(ReadVar() == "M->GGK_TPITEM")
  M->GGK_TPITEM := aCols[n][nGGKTPITEM]
 EndIf  

 cGGK_TPITEM := IIF(ReadVar() == "M->GGK_TPITEM", M->GGK_TPITEM, aCols[n][nGGKTPITEM])
 
 If     cGGK_TpItem == "1" // Procedimento
  oGGK:aInfo[nGGKCdItem][01] := "GA7"
 ElseIf cGGK_TpItem == "2" // Especialidade
  oGGK:aInfo[nGGKCdItem][01] := "GFR001"
 ElseIf cGGK_TpItem == "3" // Grupo de Procedimento
  oGGK:aInfo[nGGKCdItem][01] := "GAQ"
 Endif

EndIf
Return(.T.)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DescA18บ Autor ณ Gilson da Silva    บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao dos campos de descricao.               บฑฑ
ฑฑบ          ณ Chamada do X3_RELACAO do campo GA4_DESDES.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_DescA18(cAlias)
 Local cGa4_OriDes := ""
 Local cGa4_CodDes := ""
 Local cGa5_CodGpa := ""
 Local cGa6_CodLoc := ""
 Local cGac_ArqOri := ""
 Local cGac_CodPro := ""                                      
 Local cGc6_CodTab := ""
 Local cGcr_CodPro := ""
 Local cGd8_CodTxd := ""
 Local cGd9_CodMat := ""   
 Local cGda_CodMed := ""
 Local cGGK_CdItem := ""
 Local cGGK_TpItem := ""
 Local cDescri     := ""  
 
 If cAlias = "GA4"
  cGa4_OriDes := IIf(Inclui, M->GA4_ORIDES, IIf(Alias() == "TMPGA4", (Alias())->GA4_ORIDES, ""/*GA4->GA4_ORIDES*/))
  cGa4_CodDes := IIf(Inclui, M->GA4_CODDES, IIf(Alias() == "TMPGA4", (Alias())->GA4_CODDES, ""/*GA4->GA4_CODDES*/))
  If !EMPTY(cGa4_CodDes)
   If     cGa4_OriDes $ "0/3"  // Mat/Med ou Mat/Med Especial
    cDescri := HS_IniPadr("SB1", 1, PadR(AllTrim(cGa4_CodDes), Len(SB1->B1_COD)), "B1_DESC")
   ElseIf cGa4_OriDes $ "1/4/5" // Procedimentos ou Procedimento Especial ou Urgencia
    cDescri := HS_IniPadr("GA7", 1, PadR(AllTrim(cGa4_CodDes), Len(GA7->GA7_CODPRO)), "GA7_DESC")
   ElseIf cGa4_OriDes == "2" // Taxas / Diarias                                                                    	
    cDescri := HS_IniPadr("GAA", 1, PadR(AllTrim(cGa4_CodDes), Len(GAA->GAA_CODTXD)), "GAA_DESC")
   ElseIf cGa4_OriDes $ "6/7/9" // Grupo de Procedimentos
    cDescri := HS_IniPadr("GAQ", 1, PadR(AllTrim(cGa4_CodDes), Len(GAQ->GAQ_GRUPRO)), "GAQ_DESC")
   ElseIf cGa4_OriDes == "8"
    cDescri := HS_IniPadr("GCS", 1, PadR(AllTrim(cGa4_CodDes), Len(GCS->GCS_CODLOC)), "GCS_NOMLOC")
   EndIf
  EndIf 
  
 ElseIf cAlias == "GA5" 
  cGa5_CodGpa := IIf(Inclui, M->GA5_CODGPA, IIf(Alias() == "TMPGA5", (Alias())->GA5_CODGPA, ""))
  If !EMPTY(cGa5_CodGpa)
   cDescri := HS_IniPadr("GAQ", 1, cGa5_CodGpa, "GAQ_DESC")
  EndIf
  
 ElseIf cAlias == "GA6" 
  cGa6_CodLoc := IIf(Inclui, M->GA6_CODLOC, IIf(Alias() == "TMPGA6", (Alias())->GA6_CODLOC, ""))
  If !EMPTY(cGa6_CodLoc)
   cDescri := HS_IniPadr("GCS", 1, cGa6_CodLoc, "GCS_NOMLOC")
  EndIf
    
 ElseIf cAlias == "GAC" 
  cGac_ArqOri := IIf(Inclui, M->GAC_ARQORI, IIf(Alias() == "TMPGAC", (Alias())->GAC_ARQORI, ""/*GAC->GAC_ARQORI*/))
  cGac_CodPro := IIf(Inclui, M->GAC_CODPRO, IIf(Alias() == "TMPGAC", (Alias())->GAC_CODPRO, ""/*GAC->GAC_CODPRO*/))
  If !EMPTY(cGac_CodPro)
   If     cGac_ArqOri == "0" // Mat / Med
    cDescri := HS_IniPadr("SB1", 1, PadR(AllTrim(cGac_CodPro), Len(SB1->B1_COD)), "B1_DESC")
   ElseIf cGac_ArqOri == "1" // Procedimentos                              
    cDescri := HS_IniPadr("GA7", 1, PadR(AllTrim(cGac_CodPro), Len(GA7->GA7_CODPRO)), "GA7_DESC")
   ElseIf cGac_ArqOri == "2" // Kit                              
    cDescri := HS_IniPadr("GAF", 1, PadR(AllTrim(cGac_CodPro), Len(GAF->GAF_CODKIT)), "GAF_DESKIT")
   ElseIf cGac_ArqOri == "3" // TAXAS/DIARIAS                              
    cDescri := HS_IniPadr("GAA", 1, PadR(AllTrim(cGac_CodPro), Len(GAA->GAA_CODTXD)), "GAA_DESC") 
   ElseIf cGac_ArqOri == "4" // Procedimento Padrao
    cDescri := HS_IniPadr("GA1", 1, PadR(AllTrim(cGac_CodPro), Len(GA1->GA1_CODPCT)), "GA1_DESC")
   EndIf
  EndIf 
 
 ElseIf cAlias == "GCR" 
  cGcr_CodPro := IIf(Inclui, M->GCR_CODPRO, IIf(Alias() == "TMPGCR", (Alias())->GCR_CODPRO, ""))
  If !EMPTY(cGcr_CodPro)
   cDescri := HS_IniPadr("GA7", 1, cGcr_CodPro, "GA7_DESC") 
  EndIf     
  
 ElseIf cAlias == "GC6"
  cGc6_CodTab := IIf(Inclui, "", IIf(Alias() == "TMPGC6", (Alias())->GC6_TABPRO, ""))
 If !EMPTY(cGc6_CodTab)
   cDescri := HS_IniPadr("GDB", 1, cGc6_CodTab, "GDB_DESCRI")
 EndIf 
  
 ElseIf cAlias == "GD8" 
  cGd8_CodTxd := IIf(Inclui, M->GD8_CODTXD, IIf(Alias() == "TMPGD8", (Alias())->GD8_CODTXD, ""))
  If !EMPTY(cGd8_CodTxd)
   cDescri := HS_IniPadr("GD2", 1, cGd8_CodTxd, "GD2_DESCRI")
  EndIf
  
 ElseIf cAlias == "GD9" 
  cGd9_CodMat := IIf(Inclui, M->GD9_CODMAT, IIf(Alias() == "TMPGD9", (Alias())->GD9_CODMAT, ""))
  If !EMPTY(cGd9_CodMat)
   cDescri := HS_IniPadr("GCA", 1, cGd9_CodMat, "GCA_DESCRI")
  EndIf  
 
 ElseIf cAlias == "GDA" 
  cGda_CodMed := IIf(Inclui, M->GDA_CODMED, IIf(Alias() == "TMPGDA", (Alias())->GDA_CODMED, ""))
  If !EMPTY(cGda_CodMed)
   cDescri := HS_IniPadr("GCA", 1, cGda_CodMed, "GCA_DESCRI")
  EndIf
  
 ElseIf cAlias == "GDF" 
  cGdf_CodRes := IIf(Inclui, M->GDF_CODRES, IIf(Alias() == "TMPGDF", (Alias())->GDF_CODRES, ""))
  If !EMPTY(cGdf_CodRes)
   cDescri := HS_IniPadr("GCA", 1, cGdf_CodRes, "GCA_DESCRI")
  EndIf
  
 ElseIf cAlias == "GGK" 
  cGGK_TpItem := IIf(Inclui, M->GGK_TpItem, IIf(Alias() == "TMPGGK", (Alias())->GGK_TpItem, ""))
  cGGK_CdItem := IIf(Inclui, M->GGK_CdItem, IIf(Alias() == "TMPGGK", (Alias())->GGK_CdItem, ""))
  If !EMPTY(cGGK_TpItem) .And. !EMPTY(cGGK_CdItem)
   If cGGK_TpItem == "1"
    cDescri := HS_IniPadr("GA7", 1, Padr(AllTrim(cGGK_CdItem), Len(GA7->GA7_CODPRO)), "GA7_DESC")    
   ElseIf cGGK_TpItem == "2"
    cDescri := HS_IniPadr("GFR", 1, Padr(AllTrim(cGGK_CdItem), Len(GFR->GFR_CDESPE)), "GFR_DSESPE")        
   Else
    cDescri := HS_IniPadr("GAQ", 1, Padr(AllTrim(cGGK_CdItem), Len(GAQ->GAQ_GRUPRO)), "GAQ_DESC")           
   Endif 
  EndIf

 EndIf
  
Return(cDescri)         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_GERAACOLS บ Autor ณ Gilson da Silva บ Data ณ  02/12/04   บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera AHEADER E Acols das Tabelas GA4-GA5-GA6-GAC-GCR-GC6   บฑฑ
ฑฑบ          ณ                                  GD8-GD9-GAD-GFV-GGK       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function HS_GERACOLS(nOpc)  
 Local nX := 0 
 Local nPos := 0
 Local lExclui := .F.  
 Local nCt := 0
 
 If ValType(oGa4) == "O"
  nCont++ 
  If nCont > 1
	  //Verifica se foi marcada para exclusao alguma linha do aCols. 
 	 
	  For nCt := 1 To Len(oGA4:aCols)
		  If oGA4:aCols[nCt, Len(oGA4:aHeader) + 1]
		 	 lExclui := .T.
		 	 Exit
		 	EndIf
		 Next	 
   
   If !lExclui
    For nCt := 1 To Len(oGA5:aCols)
  		 If oGA5:aCols[nCt, Len(oGA5:aHeader) + 1]
		  	 lExclui := .T.
		  	 Exit
		 	 EndIf
 		 Next
	  EndIf
	  	 
		 If !lExclui
		  For nCt := 1 To Len(oGA6:aCols)	 
 		  If oGA6:aCols[nCt, Len(oGA6:aHeader) + 1]
			   lExclui := .T.
 			  Exit
	 		 EndIf
		 	Next   
		 EndIf	
			
			If !lExclui
			 For nCt := 1 To Len(oGAC:aCols)
 			 If oGAC:aCols[nCt, Len(oGAC:aHeader) + 1]
	 		  lExclui := .T.
 	 		 Exit
	  		EndIf
	  	Next
	  EndIf	
	 		 
			If !lExclui
		  For nCt := 1 To Len(oGCR:aCols)
		   If oGCR:aCols[nCt, Len(oGCR:aHeader) + 1]
 	 		 lExclui := .T. 
	  		 Exit
	  		EndIf
	 	 Next
	 	EndIf
	 	
	 	If !lExclui
 	 	For nCt := 1 To Len(oGC6:aCols)	  
	 	  If oGC6:aCols[nCt, Len(oGC6:aHeader) + 1]
	  		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			 
	  If !lExclui
 	 	For nCt := 1 To Len(oGD8:aCols)	  
	 	  If oGD8:aCols[nCt, Len(oGD8:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(oGD9:aCols)	  
	 	  If oGD9:aCols[nCt, Len(oGD9:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(oGDA:aCols)	  
	 	  If oGDA:aCols[nCt, Len(oGDA:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf

			If !lExclui
 	 	For nCt := 1 To Len(oGDF:aCols)	  
	 	  If oGDF:aCols[nCt, Len(oGDF:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(oGDG:aCols)	  
	 	  If oGDG:aCols[nCt, Len(oGDG:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
			
			If !lExclui
 	 	For nCt := 1 To Len(oGC1:aCols)	  
	 	  If oGC1:aCols[nCt, Len(oGC1:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf
   
   If !lExclui
 	 	For nCt := 1 To Len(oGFV:aCols)	  
	 	  If oGFV:aCols[nCt, Len(oGFV:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf

   If !lExclui
 	 	For nCt := 1 To Len(oGGK:aCols)	  
	 	  If oGGK:aCols[nCt, Len(oGGK:aHeader) + 1] 
 	 		 lExclui := .T.
			  EndIf        
			 Next
			EndIf

   If oGa4:lChgField .Or. oGa5:lChgField .Or. oGa6:lChgField .Or. oGaC:lChgField .Or. oGCR:lChgField .Or. ;
      oGC6:lChgField .Or. oGD8:lChgField .Or. oGD9:lChgField .Or. oGDA:lChgField .Or. oGDF:lChgField .Or. ;
      oGDG:lChgField .Or. oGC1:lChgField .Or. oGFV:lChgField .Or. oGGK:lChgField .Or. lExclui //Verifica se houve modificacao em uma das linhas dos acols.
    If MsgYesNo(STR0035) //"Deseja Atualizar os Registro(s)? "
     FS_GrvA18(nOpc)
     oGa4:lChgField := .F.   //Retorna o status de nao modificado para as linhas dos acols.
     oGa5:lChgField := .F.
					oGa6:lChgField := .F.
					oGaC:lChgField := .F. 
					oGcR:lChgField := .F. 
					oGc6:lChgField := .F.  
					oGd8:lChgField := .F.  
					oGd9:lChgField := .F.  
					oGda:lChgField := .F.  										
					oGdf:lChgField := .F.  										
					oGdG:lChgField := .F.  										
					oGC1:lChgField := .F.  										
					oGFV:lChgField := .F.
					oGGK:lChgField := .F.
 	  EndIf  
 	 EndIf 
  EndIf	
 EndIf
  
 aCGCM	:= {}
 aHGCM := {}
 nUGCM := 0
 nLGCM := 0
 aCGA4	:= {}
 aHGA4 := {}
 nUGA4 := 0
 nLGA4 := 0
 aCGA5	:= {}
 aHGA5 := {}
 nUGA5 := 0
 nLGA5 := 0
 aCGA6	:= {}
 aHGA6 := {}
 nUGA6 := 0
 nLGA6 := 0
 aCGAC	:= {}
 aHGAC := {}
 nUGAC := 0
 nLGAC := 0
 aCGCR	:= {}
 aHGCR := {}
 nUGCR := 0
 nLGCR := 0 
 aCGC6	:= {}
 aHGC6 := {}
 nUGC6 := 0
 nLGC6 := 0 
 aCGD8	:= {}
 aHGD8 := {}
 nUGD8 := 0
 nLGD8 := 0 
 aCGD9	:= {}
 aHGD9 := {}
 nUGD9 := 0
 nLGD9 := 0 
 aCGDA	:= {}
 aHGDA := {}
 nUGDA := 0
 nLGDA := 0 
 aCGDF	:= {}
 aHGDF := {}
 nUGDF := 0
 nLGDF := 0 
 aCGDG	:= {}
 aHGDG := {}
 nUGDG := 0
 nLGDG := 0 
 aCGC1	:= {}
 aHGC1 := {}
 nUGC1 := 0
 nLGC1 := 0 
 aCGFV	:= {}
 aHGFV := {}
 nUGFV := 0
 nLGFV := 0 
 aCGGK	:= {}
 aHGGK := {}
 nUGGK := 0
 nLGGK := 0 
 
 RegToMemory("GCM") // Gera variavies de memoria para o GCM 
 
 HS_BDados("GA4", @aHGA4, @aCGA4, @nUGA4, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GA4->GA4_CODCON .AND. '" + M->GCM_CODPLA + "' == GA4->GA4_CODPLA", Nil))
 nGA4ORIDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_ORIDES"}) 
 nGA4CODDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_CODDES"})
 nGA4DESDES := aScan(aHGA4, {| aVet | aVet[2] == "GA4_DESDES"})
 nGA4DATVIG := aScan(aHGA4, {| aVet | aVet[2] == "GA4_DATVIG"})
 nLGA4 := IIF(Len(aCGA4) == 1 .And. Empty(aCGA4[1, nGA4CODDES]), 0, Len(aCGA4))

 HS_BDados("GA5", @aHGA5, @aCGA5, @nUGA5, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GA5->GA5_CODCON .And. '" + M->GCM_CODPLA + "' == GA5->GA5_CODPLA", Nil))
 nGA5CODGPA := aScan(aHGA5, {| aVet | aVet[2] == "GA5_CODGPA"})
 nGA5DESGPA := aScan(aHGA5, {| aVet | aVet[2] == "GA5_DESGPA"})
 nGA5VDIFCH := aScan(aHGA5, {| aVet | aVet[2] == "GA5_VDIFCH"})
 nGA5VDIFCO := aScan(aHGA5, {| aVet | aVet[2] == "GA5_VDIFCO"})
 nGA5DATVIG := aScan(aHGA5, {| aVet | aVet[2] == "GA5_DATVIG"})
 nLGA5 := IIF(Len(aCGA5) == 1 .And. Empty(aCGA5[1, nGA5VDIFCH]) .And. Empty(aCGA5[1, nGA5VDIFCO]), 0, Len(aCGA5))

 HS_BDados("GA6", @aHGA6, @aCGA6, @nUGA6, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GA6->GA6_CODCON .And. '" + M->GCM_CODPLA + "' == GA6->GA6_CODPLA", Nil))
 nGA6TIPCHF := aScan(aHGA6, {| aVet | aVet[2] == "GA6_TIPCHF"})  
 nGA6DATVIG := aScan(aHGA6, {| aVet | aVet[2] == "GA6_DATVIG"})
 nGA6CHSVAL := aScan(aHGA6, {| aVet | aVet[2] == "GA6_CHSVAL"})
 nGA6MODLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_MODLOC"})
 nGA6CODLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_CODLOC"})
 nGA6NOMLOC := aScan(aHGA6, {| aVet | aVet[2] == "GA6_NOMLOC"})
 nLGA6 := IIF(Len(aCGA6) == 1 .And. (aCGA6[1, nGA6CHSVAL]) == 0, 0, Len(aCGA6))

 HS_BDados("GAC", @aHGAC, @aCGAC, @nUGAC, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GAC->GAC_CODCON .And. '" + M->GCM_CODPLA + "' == GAC->GAC_CODPLA", Nil))
 nGACARQORI := aScan(aHGAC, {| aVet | aVet[2] == "GAC_ARQORI"})  
 nGACCODPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_CODPRO"})
 nGACDESPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_DESPRO"})
 nGACVALPRO := aScan(aHGAC, {| aVet | aVet[2] == "GAC_VALPRO"})
 nGACCODPRE := aScan(aHGAC, {| aVet | aVet[2] == "GAC_CODPRE"})
 nGACNOMPRE := aScan(aHGAC, {| aVet | aVet[2] == "GAC_NOMPRE"})
 nGACDATVIG := aScan(aHGAC, {| aVet | aVet[2] == "GAC_DATVIG"})
 nLGAC := IIF(Len(aCGAC) == 1 .And. Empty(aCGAC[1, nGACCODPRO]), 0, Len(aCGAC))

 HS_BDados("GCR", @aHGCR, @aCGCR, @nUGCR, 3,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GCR->GCR_CODCON .And. '" + M->GCM_CODPLA + "' == GCR->GCR_CODPLA", Nil))
 nGCRITEM   := aScan(aHGCR, {| aVet | aVet[2] == "GCR_ITEM  "})
 nGCRCODPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODPRO"})
 nGCRDESPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DESPRO"})
 nGCRCODESP := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODESP"})
 nGCRNOMESP := aScan(aHGCR, {| aVet | aVet[2] == "GCR_NOMESP"})
 nGCRHORPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_HORPRO"})
 nGCRCODLOC := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CODLOC"})
 nGCRNOMLOC := aScan(aHGCR, {| aVet | aVet[2] == "GCR_NOMLOC"})
 nGCRCPROUT := aScan(aHGCR, {| aVet | aVet[2] == "GCR_CPROUT"})
 nGCRDPROUT := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DPROUT"})
 nGCRVLRPRO := aScan(aHGCR, {| aVet | aVet[2] == "GCR_VLRPRO"})
 nGCRDATVIG := aScan(aHGCR, {| aVet | aVet[2] == "GCR_DATVIG"})
 If Empty(aCGCR[1, nGCRITEM])
  aCGCR[1, nGCRITEM]	:= StrZero(1, Len(aCGCR[1, nGCRITEM]))
 EndIf
 nLGCR := IIF(Len(aCGCR) == 1 .And. Empty(aCGCR[1, nGCRCODPRO]), 0, Len(aCGCR)) 
 
 HS_BDados("GC6", @aHGC6, @aCGC6, @nUGC6, 2,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GC6->GC6_CODCON .And. '" + M->GCM_CODPLA + "' == GC6->GC6_CODPLA", Nil))
 nGC6TABPRO := aScan(aHGC6, {| aVet | aVet[2] == "GC6_TABPRO"})
 nGC6PRIORI := aScan(aHGC6, {| aVet | aVet[2] == "GC6_PRIORI"})
 nGC6DATVIG := aScan(aHGC6, {| aVet | aVet[2] == "GC6_DATVIG"}) 
 nGC6ITEPLA := aScan(aHGC6, {| aVet | aVet[2] == "GC6_ITEPLA"}) 
 If Empty(aCGC6[1, nGC6ITEPLA])
  aCGC6[1, nGC6ITEPLA]	:= StrZero(1, Len(aCGC6[1, nGC6ITEPLA]))
 EndIf
 nLGC6 := IIF(Len(aCGC6) == 1 .And. Empty(aCGC6[1, nGC6TABPRO]), 0, Len(aCGc6))
    
 HS_BDados("GD8", @aHGD8, @aCGD8, @nUGD8, 2,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GD8->GD8_CODCON .And. '" + M->GCM_CODPLA + "' == GD8->GD8_CODPLA", Nil))
 nGD8CODTXD := aScan(aHGD8, {| aVet | aVet[2] == "GD8_CODTXD"})
 nGD8PRIORI := aScan(aHGD8, {| aVet | aVet[2] == "GD8_PRIORI"})
 nGD8DATVIG := aScan(aHGD8, {| aVet | aVet[2] == "GD8_DATVIG"})
 nGD8ITEPLA := aScan(aHGD8, {| aVet | aVet[2] == "GD8_ITEPLA"})
 If Empty(aCGD8[1, nGD8ITEPLA])
  aCGD8[1, nGD8ITEPLA]	:= StrZero(1, Len(aCGD8[1, nGD8ITEPLA]))
 EndIf
 nLGD8 := IIF(Len(aCGD8) == 1 .And. Empty(aCGD8[1, nGD8CODTXD]), 0, Len(aCGd8))
 
 HS_BDados("GD9", @aHGD9, @aCGD9, @nUGD9, 2,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GD9->GD9_CODCON .And. '" + M->GCM_CODPLA + "' == GD9->GD9_CODPLA", Nil))
 nGD9CODMAT := aScan(aHGD9, {| aVet | aVet[2] == "GD9_CODMAT"})  
 nGD9PRIORI := aScan(aHGD9, {| aVet | aVet[2] == "GD9_PRIORI"})
 nGD9DATVIG := aScan(aHGD9, {| aVet | aVet[2] == "GD9_DATVIG"})
 nGD9ITEPLA := aScan(aHGD9, {| aVet | aVet[2] == "GD9_ITEPLA"})
 If Empty(aCGD9[1, nGD9ITEPLA])
  aCGD9[1, nGD9ITEPLA]	:= StrZero(1, Len(aCGD9[1, nGD9ITEPLA]))
 EndIf
 nLGD9 := IIF(Len(aCGD9) == 1 .And. Empty(aCGD9[1, nGD9CODMAT]), 0, Len(aCGd9))

 HS_BDados("GDA", @aHGDA, @aCGDA, @nUGDA, 2,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GDA->GDA_CODCON .And. '" + M->GCM_CODPLA + "' == GDA->GDA_CODPLA", Nil))
 nGDACODMED := aScan(aHGDA, {| aVet | aVet[2] == "GDA_CODMED"}) 
 nGDAPRIORI := aScan(aHGDA, {| aVet | aVet[2] == "GDA_PRIORI"})
 nGDADATVIG := aScan(aHGDA, {| aVet | aVet[2] == "GDA_DATVIG"})
 nGDAITEPLA := aScan(aHGDA, {| aVet | aVet[2] == "GDA_ITEPLA"})
 If Empty(aCGDA[1, nGDAITEPLA])
  aCGDA[1,nGDAITEPLA]	:= StrZero(1, Len(aCGDA[1, nGDAITEPLA]))
 EndIf
 nLGDA := IIF(Len(aCGDA) == 1 .And. Empty(aCGDA[1, nGDACODMED]), 0, Len(aCGdA))
 
 HS_BDados("GDF", @aHGDF, @aCGDF, @nUGDF, 2,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GDF->GDF_CODCON .And. '" + M->GCM_CODPLA + "' == GDF->GDF_CODPLA", Nil))
 nGDFCODRES := aScan(aHGDF, {| aVet | aVet[2] == "GDF_CODRES"}) 
 nGDFPRIORI := aScan(aHGDF, {| aVet | aVet[2] == "GDF_PRIORI"})
 nGDFDATVIG := aScan(aHGDF, {| aVet | aVet[2] == "GDF_DATVIG"})
 nGDFITEPLA := aScan(aHGDF, {| aVet | aVet[2] == "GDF_ITEPLA"})
 If Empty(aCGDF[1, nGDFITEPLA])
  aCGDF[1, nGDFITEPLA]	:= StrZero(1, Len(aCGDF[1, nGDFITEPLA]))
 EndIf
 nLGDF := IIF(Len(aCGDF) == 1 .And. Empty(aCGDF[1, nGDFCODRES]), 0, Len(aCGdF))

 HS_BDados("GDG", @aHGDG, @aCGDG, @nUGDG, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GDG->GDG_CODCON .And. '" + M->GCM_CODPLA + "' == GDG->GDG_CODPLA", Nil))
 nGDGDIASEM := aScan(aHGDG, {| aVet | aVet[2] == "GDG_DIASEM"})  
 nGDGHINACR := aScan(aHGDG, {| aVet | aVet[2] == "GDG_HINACR"})
 nGDGHFIACR := aScan(aHGDG, {| aVet | aVet[2] == "GDG_HFIACR"})
 nLGDG := IIF(Len(aCGDG) == 1 .And. Empty(aCGDG[1, nGDGHINACR]), 0, Len(aCGdG))
 
 HS_BDados("GC1", @aHGC1, @aCGC1, @nUGC1, 1,, IIf(nOpc # 3, "'" + M->GCM_CODPLA + "' == GC1->GC1_CODPLA", Nil))
 nGC1ITEPLA := aScan(aHGC1, {| aVet | aVet[2] == "GC1_ITEPLA"})  
 nGC1DATVIG := aScan(aHGC1, {| aVet | aVet[2] == "GC1_DATVIG"})
 nGC1TPMMED := aScan(aHGC1, {| aVet | aVet[2] == "GC1_TPMMED"})
 If Empty(aCGC1[1, nGC1ITEPLA])
  aCGC1[1, nGC1ITEPLA]	:= StrZero(1, Len(aCGC1[1, nGC1ITEPLA]))
 EndIf
 nLGC1 := IIF(Len(aCGC1) == 1 .And. Empty(aCGC1[1, nGC1DATVIG]), 0, Len(aCGC1))

 HS_BDados("GFV", @aHGFV, @aCGFV, @nUGFV, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GFV->GFV_CODCON .And. '" + M->GCM_CODPLA + "' == GFV->GFV_CODPLA", Nil))
 nGFVCODCAT := aScan(aHGFV, {| aVet | aVet[2] == "GFV_CODCAT"})
 nGFVITEPLA := aScan(aHGFV, {| aVet | aVet[2] == "GFV_ITEPLA"}) 
 If Empty(aCGFV[1, nGFVITEPLA])
  aCGFV[1,nGFVITEPLA]	:= StrZero(1, Len(aCGC6[1, nGFVITEPLA]))
 EndIf
 nLGFV := IIF(Len(aCGFV) == 1 .And. Empty(aCGFV[1, nGFVCODCAT]), 0, Len(aCGFV))

 HS_BDados("GGK", @aHGGK, @aCGGK, @nUGGK, 1,, IIf(nOpc # 3, "'" + GA9->GA9_CODCON + "' == GGK->GGK_CODCON .And. '" + M->GCM_CODPLA + "' == GGK->GGK_CODPLA", Nil))
 nGGKITEMTO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_ITEMTO"})
 nGGKTPITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_TPITEM"}) 
 nGGKCDITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_CDITEM"}) 
 nGGKDSITEM := aScan(aHGGK, {| aVet | aVet[2] == "GGK_DSITEM"}) 
 nGGKQTTETO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_QTTETO"}) 
 nGGKVLTETO := aScan(aHGGK, {| aVet | aVet[2] == "GGK_VLTETO"}) 
 If Empty(aCGGK[1, nGGKITEMTO])
  aCGGK[1, nGGKITEMTO]	:= StrZero(1, Len(aCGGK[1, nGGKITEMTO]))
 EndIf
 nLGGK := IIF(Len(aCGGK) == 1 .And. Empty(aCGGK[1, nGGKCDITEM]), 0, Len(aCGGK))

 If ValType(oGa4) == "O"
  oGa4:Acols := aClone(ACGA4)
  oGa5:Acols := aClone(ACGA5)  
  oGa6:Acols := aClone(ACGA6)
  oGac:Acols := aClone(ACGAC)
  oGcr:Acols := aClone(ACGCR)
  oGc6:Acols := aClone(ACGC6)
  oGd8:Acols := aClone(ACGD8)
  oGd9:Acols := aClone(ACGD9)
  oGda:Acols := aClone(ACGDA)
  oGdf:Acols := aClone(ACGDF)
  oGdg:Acols := aClone(ACGDG)
  oGC1:Acols := aClone(ACGC1)
  oGFV:Acols := aClone(ACGFV)
  oGGK:Acols := aClone(ACGGK)
  
  oGa4:oBrowse:Refresh()      
  oGa5:oBrowse:Refresh()      
  oGa6:oBrowse:Refresh()      
  oGaC:oBrowse:Refresh()      
  oGcR:oBrowse:Refresh() 
  oGc6:oBrowse:Refresh() 
  oGd8:oBrowse:Refresh() 
  oGd9:oBrowse:Refresh() 
  oGdA:oBrowse:Refresh() 
  oGdF:oBrowse:Refresh() 
  oGdG:oBrowse:Refresh() 
  oGC1:oBrowse:Refresh() 
  oGFV:oBrowse:Refresh() 
  oGGK:oBrowse:Refresh() 
 EndIf 
 cCodPla := GCM->GCM_CODPLA
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FacDif บ Autor ณ Cibele Peria       บ Data ณ  17/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Facilitador: copia os diferenciados de um plano qualquer,  บฑฑ
ฑฑบ          ณ de qualquer convenio, para um plano do convenio posiciona  บฑฑ
ฑฑบ          ณ do.                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_FacDif(nOpc)
 Local aAlias     := {"GA4","GA5","GA6","GAC","GCR","GC6","GD8","GD9","GDA","GDF","GDG","GC1","GFV","GGK"}
 Local aParm      := {}
 Local nNum       := 0
 Local lSai       := .F.
 Local lCancel    := .F.
 
 Private cCodCon_Pa := GCM->GCM_CODCON 
 Private cCodPla_Pa := GCM->GCM_CODPLA
 Private cCodCon_De := ""
 Private cCodPla_De := ""
 Private nRegGCM    := 0  
 Private cErros     := ""
 
 DbSelectArea("GCM")
 nRegGCM    := RecNo()
 If Empty(GCM->GCM_CODPLA)
  HS_MsgInf(STR0036, STR0009, STR0057) //"Nenhum plano foi cadastrado. Verifique!"###"Atencao"###"Facilitador, copia os diferenciados"
  Return()
 EndIf
  
 If !MsgYesNo(STR0037 + GCM->GCM_CODPLA + STR0038) //"Tem certeza que deseja copiar os diferenciados para o plano "###"?"
  Return()
 EndIf
                         
 While !lSai

  If !Pergunte("HSPA18", .T.)
   lCancel := .T.
   lSai    := .T.
  Else
   If mv_par02 == 2 .and. mv_par03 == 2 .and. mv_par04 == 2 .and. mv_par05 == 2 .and. ;
      mv_par06 == 2 .and. mv_par07 == 2 .and. mv_par08 == 2 .and. mv_par09 == 2 .and. ;
      mv_par10 == 2 .and. mv_par11 == 2 .and. mv_par12 == 2 .and. mv_par13 == 2 .and. ;
      mv_par14 == 2 .and. mv_par15 == 2 .And.                                           ;  
      HS_MsgInf(STR0052, STR0009, STR0057) //"Selecione pelo menos un dos itens de diferenciados!"###"Atencao"###"Facilitador, copia os diferenciados"
   Else
    lSai := .T.
   EndIf    
  EndIf
 End
 If lCancel
  Return()
 EndIf
  
 aParm := {mv_par02, mv_par03, mv_par04, mv_par05, mv_par06, mv_par07, mv_par08, mv_par09, mv_par10, mv_par11, mv_par12,mv_par13,mv_par14, mv_par15}
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Copia os diferenciados do plano De para o plano selecionado ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 For nNum := 1 To Len(aAlias)
  
  If aParm[nNum] == 1   //1=Sim   2=Nao
   FS_ACopiar(aAlias[nNum])
  EndIf
 
 Next nNum   
 
 If !EMPTY(cErros)
  HS_MsgInf(STR0064 + CHR(13) + CHR(10) + cErros,; //"Alguns itens nใo foram gravados pois existe(m) prioridade(s) no Plano de origem jแ cadastrada(s) no Plano de destino"
            STR0009, STR0065) //"Aten็ใo"###"Verifique as Prioridades"
 EndIf
              
 DbSelectArea("GCM")
 DbSetOrder(1) // GCM_FILIAL + GCM_CODCON + GCM_CODPLA

 HS_GERACOLS(nOpc)

 DbSelectArea("GCM")
 
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_FILA18 บ Autor ณ Cibele Peria       บ Data ณ  17/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao das perguntas.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_FilA18()
 Local   cAliasOld := Alias(), lRet := .T.

 cCodPla_De := MV_PAR01
 cCodCon_De := HS_IniPadr("GCM", 2, MV_PAR01, "GCM_CODCON") 
 DbSelectArea("GCM")
 DbGoTo(nRegGCM)

 If Empty(cCodPla_De)
  HS_MsgInf(STR0010, STR0009, STR0058) //"Plano Invalido"###"Atencao"###"Rotina de valida็ใo das perguntas"
  lRet := .F.

 ElseIf cCodPla_De == GCM->GCM_CODPLA
  HS_MsgInf(STR0039, STR0009, STR0058) //"Planos informados iguais. Verifique!"###"Atencao"###"Rotina de valida็ใo das perguntas"
  lRet := .F.

 ElseIf Empty(cCodCon_De)
  HS_MsgInf(STR0040, STR0009, STR0058) //"Plano nao cadastrado"###"Atencao"###"Rotina de valida็ใo das perguntas"
  lRet := .F.
    
 EndIf
 
 DbSelectArea(cAliasOld)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ACopiarบ Autor ณ Cibele Peria       บ Data ณ  20/06/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Copia as ocorrencias de diferenciado do plano de para o    บฑฑ
ฑฑบ          ณ plano selecionado                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_ACopiar(cAlias)
 Local nLCop    := 0
 Local aCCop    := {}
 Local aHCop    := {}
 Local nUCop    := 0
 Local cPref    := cAlias + "->" + PrefixoCpo(cAlias)
 Local nForL    := 0
 Local nForC    := 0
 Local nNroSeq  := 0
 Local nChave   := ""
 Local cCond    := IIF(cAlias <> "GC1", cPref + "_CODCON == '" + cCodCon_De + "' .AND. " + cPref + "_CODPLA == '" + cCodPla_De + "'", cPref + "_CODPLA == '" + cCodPla_De + "'")
 Local lRet     := .F.
 
 nLCop := HS_BDados(cAlias, @aHCop, @aCCop, @nUCop, 1,, cCond,,,,,, .F.)

 If cAlias == "GA4"
  nChave := nGA4CodDes
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGA4OriDes] + aVet[nGA4CodDes] + DTOS(aVet[nGA4DatVig]) == aCCop[nForL, nGA4OriDes] + aCCop[nForL, nGA4CodDes] + DTOS(aCCop[nForL, nGA4DatVig]) }) > 0
    aCCop[nForL, nUCop+1] := .T.
   EndIf
  Next nForL

 ElseIf cAlias == "GA5"
  nChave := nGA5CodGpa
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGA5CodGpa] + DTOS(aVet[nGA5DatVig]) == aCCop[nForL, nGA5CodGpa] + DTOS(aCCop[nForL, nGA5DatVig]) }) > 0
    aCCop[nForL, nUCop+1] := .T.
   EndIf
  Next nForL

 ElseIf cAlias == "GA6"
  nChave := nGA6TipChf
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGA6TipChf] + aVet[nGA6CodLoc] + DTOS(aVet[nGA6DatVig]) == aCCop[nForL, nGA6TipChf] + aCCop[nForL, nGA6CodLoc]+ DTOS(aCCop[nForL, nGA6DatVig]) }) > 0
    aCCop[nForL, nUCop+1] := .T.
   EndIf
  Next nForL

 ElseIf cAlias == "GAC"
  nChave := nGACCodPro
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGACArqOri] + aVet[nGACCodPro] + DTOS(aVet[nGACDatVig]) == aCCop[nForL, nGACArqOri] + aCCop[nForL, nGACCodPro]+ DTOS(aCCop[nForL, nGACDatVig]) }) > 0
    aCCop[nForL, nUCop+1] := .T.
   EndIf
  Next nForL

 ElseIf cAlias == "GCR"
  nChave  := nGCRCodPro
  nNroSeq := nGCRItem
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGCRCodPro] + DTOS(aVet[nGCRDatVig]) == aCCop[nForL, nGCRCodPro] + DTOS(aCCop[nForL, nGCRDatVig]) }) > 0
    aCCop[nForL, nUCop + 1] := .T.
   EndIf
  Next nForL
  
 ElseIf cAlias == "GC6"  //"Tab. Procedimento"      
  nChave  := nGC6TabPro
  nNroSeq := nGC6ITEPLA
  If !(lRet := FS_PriRep(STR0044, aCCop, &("o"+cAlias+":aCols"), nGC6PRIORI)) 
   For nForL := 1 To nLCop
    If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGC6TabPro] + DTOS(aVet[nGC6DATVIG]) == aCCop[nForL, nGC6TabPro] + DTOS(aCCop[nForL, nGC6DatVig]) }) > 0
     aCCop[nForL, nUCop + 1] := .T.
    EndIf 
   Next nForL
  EndIf 
 
 ElseIf cAlias == "GD8"
  nChave  := nGD8CodTxD 
  nNroSeq := nGD8ITEPLA
  If !(lRet := FS_PriRep(STR0024, aCCop, &("o" + cAlias + ":aCols"), nGD8PRIORI)) //"Tab. Tax/Dia"
   For nForL := 1 To nLCop
    If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGD8CodTxD] + DTOS(aVet[nGD8DATVIG]) == aCCop[nForL, nGD8CodTxD] + DTOS(aCCop[nForL, nGD8DatVig]) }) > 0
     aCCop[nForL, nUCop + 1] := .T.
    EndIf 
   Next nForL
  EndIf
  
 ElseIf cAlias == "GD9"
  nChave  := nGD9CodMat 
  nNroSeq := nGD9ITEPLA
  If !(lRet := FS_PriRep(STR0061, aCCop, &("o" + cAlias + ":aCols"), nGD9PRIORI)) //"Tab. Materiais"
   For nForL := 1 To nLCop
    If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGD9CodMat] + DTOS(aVet[nGD9DATVIG]) == aCCop[nForL, nGD9CodMat] + DTOS(aCCop[nForL, nGD9DatVig]) }) > 0
     aCCop[nForL, nUCop + 1] := .T.
    EndIf 
   Next nForL
  EndIf 
 
 ElseIf cAlias == "GDA"
  nChave  := nGDACodMed
  nNroSeq := nGDAITEPLA
  If !(lRet := FS_PriRep(STR0062, aCCop, &("o" + cAlias + ":aCols"), nGDAPRIORI)) //"Tab. Medicamentos"
   For nForL := 1 To nLCop
    If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGDACodMed] + DTOS(aVet[nGDADATVIG]) == aCCop[nForL, nGDACodMed] + DTOS(aCCop[nForL, nGDADatVig]) }) > 0
     aCCop[nForL, nUCop + 1] := .T.
    EndIf 
   Next nForL
  EndIf 
 
 ElseIf cAlias == "GDF"
  nChave  := nGDFCodRes 
  nNroSeq := nGDFITEPLA
  If !(lRet := FS_PriRep(STR0032, aCCop, &("o" + cAlias + ":aCols"), nGDFPRIORI)) //"Rest/Frig"
   For nForL := 1 To nLCop
    If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGDFCodRes] + DTOS(aVet[nGDFDATVIG]) == aCCop[nForL, nGDFCodRes] + DTOS(aCCop[nForL, nGDFDatVig]) }) > 0
     aCCop[nForL, nUCop + 1] := .T.
    EndIf 
   Next nForL
  EndIf 

 ElseIf cAlias == "GDG"
  nChave  := nGDGHFIACR
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGDGDiaSem] + aVet[nGDGHINACR] + aVet[nGDGHFIACR] == aCCop[nForL, nGDGDiaSem] + aCCop[nForL, nGDGHINACR] + aCCop[nForL, nGDGHFIACR] }) > 0
    aCCop[nForL, nUCop + 1] := .T.
   EndIf 
  Next nForL
  
 ElseIf cAlias == "GC1"
  nChave  := nGC1TpmMed
  nNroSeq := nGC1ITEPLA
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| DTOS(aVet[nGC1DatVig]) + aVet[nGC1TpmMed] == DTOS(aCCop[nForL, nGC1DatVig]) + aCCop[nForL, nGC1TpmMed] }) > 0
    aCCop[nForL, nUCop + 1] := .T.
   EndIf 
  Next nForL
 
 ElseIf cAlias == "GFV"
  nChave  := nGFVCodCat
  nNroSeq := nGFVITEPLA
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGFVCodCat] == aCCop[nForL, nGFVCodCat] }) > 0
    aCCop[nForL, nUCop + 1] := .T.
   EndIf 
  Next nForL
  
 ElseIf cAlias == "GGK"
  nChave  := nGGKCDItem         
  nNroSeq := nGGKITEMTO
  For nForL := 1 To nLCop
   If aScan(&("o" + cAlias):aCols, {|aVet| aVet[nGGKTPItem] + aVet[nGGKCDItem] == aCCop[nForL, nGGKTPITem] + aCCop[nForL, nGGKCDITem] }) > 0
    aCCop[nForL, nUCop + 1] := .T.
   EndIf 
  Next nForL
 EndIf 
 
 If !lRet .And. nLCop > 0
  If LEN(&("o" + cAlias):aCols) > 0 .And. EMPTY(&("o" + cAlias):aCols[1, nChave])
   &("o" + cAlias):aCols := {}
   &("nL" + cAlias) := 0
  EndIf
  
  For nForL := 1 To Len(aCCop) 
   If !aCCop[nForL, nUCop + 1] .And. !EMPTY(aCCop[nForL, nChave])
    &("o" + cAlias):AddLine(.F., .F.)
    &("o" + cAlias):lNewLine := .F.
    &("nL" + cAlias) += 1
    
    For nForC := 1 To Len(aCCop[nForL])
     If nForC <> nNroSeq
      &("o" + cAlias):aCols[&("nL" + cAlias), nForC] := aCCop[nForL, nForC]
     EndIf 
    Next
   EndIf 
  Next
   
  &("o" + cAlias):lChgField := .T.
  &("o" + cAlias):oBrowse:Refresh()
 EndIf  
 
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_PRIREP บAutor  ณDaniel Peixoto      บ Data ณ  11/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se existe alguma prioridade ja cadastrada no planoบฑฑ
ฑฑบ          ณ destino igual a do plano origem                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FS_PriRep(cDescTab, aColsOri, aColsDst, nColItem)
Local nCont   := 1, nContFor := 0
Local lRet    := .F.

 While nCont <= Len(aColsOri) .And. !lRet
  For nContFor := 1 To Len(aColsDst)
   If STRZERO(Val(aColsOri[nCont, nColItem]), 2) == STRZERO(Val(aColsDst[nContFor, nColItem]), 2)
    cErros += cDescTab + STR0066 + STRZERO(Val(aColsOri[nCont, nColItem]), 2) + "]" + CHR(13) + CHR(10) //": Prioridade ["
    lRet := .T.
    Exit
   EndIf 
  Next
  nCont ++
 EndDo  

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_VldDelบ Autor ณ MARIO ARIZONO      บ Data ณ  03/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida exclusao de uma linha                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldDel(Alias, cCodPla)
 Local lRet := .T.
 If !Empty(oGFV:aCols[oGFV:nAt, nGFVCODCAT])
	 If HS_CountTB("GD4", "GD4_CODPLA  = '" + cCodPla + "' AND GD4_SQCATP = '" + oGFV:aCols[oGFV:nAt, nGFVITEPLA] +"' ")  > 0
	 	HS_MsgInf(STR0068, STR0009, STR0069) //"Categoria do plano possui relacionamento com paciente"###"Aten็ใo!"###"Valida็ใo de Exclusใo"
	 	lRet := .F.
	 EndIf
 EndIf
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Teto   บ Autor ณ Antonio Carlos     บ Data ณ  19/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Teto Orcamentario:                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Teto(nOpc)

 Local lSai  := .T.
 Local cPerg := "HSA18A" 
 Local cSql  := "" 
	Local aArea := GetArea()
 Local nPos  := 0

 If oFolder:nOption == 14 // So executa se for Teto Orcamentario

  If !Pergunte(cPerg, .T.)
   lSai := .F.                                      		
   Return(lSai)
  EndIf

  /*   Abrir tela de perguntas:
  1.Do  Procedimento ?       - MV_PAR01
  2.At้ Procedimento ?       - MV_PAR02
  3.Da  Especialidade ?      - MV_PAR03
  4.At้  Especialidade ?     - MV_PAR04
  5.Do  Grupo Procedimento ? - MV_PAR05
  6.At้ Grupo Procedimento ? - MV_PAR06*/
 
  cSQL := "SELECT GA7.GA7_CODPRO QRY_CODPRO, GA7.GA7_DESC QRY_DESC, '1' AS QRY_TIPO "
  cSQL += " FROM " + RetSQLName("GA7") + " GA7"
  cSQL += " WHERE " 
  cSQL += "     GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*' "
  cSQL += " AND GA7.GA7_CODPRO BETWEEN '" + MV_PAR01 + "' AND '" + MV_PAR02 + "' "
  cSQL += " UNION "

  cSQL += "SELECT GFR.GFR_CDESPE QRY_CODPRO, GFR.GFR_DSESPE QRY_DESC, '2' AS QRY_TIPO "
  cSQL += " FROM " + RetSQLName("GFR") + " GFR"
  cSQL += " WHERE " 
  cSQL += "     GFR.GFR_FILIAL = '" + xFilial("GFR") + "' AND GFR.D_E_L_E_T_ <> '*' "
  cSQL += " AND GFR.GFR_CDESPE BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' "
  cSQL += " UNION "

  cSQL += "SELECT GAQ.GAQ_GRUPRO QRY_CODPRO, GAQ.GAQ_DESC QRY_DESC, '3' AS QRY_TIPO "
  cSQL += " FROM " + RetSQLName("GAQ") + " GAQ"
  cSQL += " WHERE " 
  cSQL += "     GAQ.GAQ_FILIAL = '" + xFilial("GAQ") + "' AND GAQ.D_E_L_E_T_ <> '*' "
  cSQL += " AND GAQ.GAQ_GRUPRO BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' "
  cSQL += " ORDER BY QRY_TIPO, QRY_CODPRO "
  cSQL :=  ChangeQuery(cSQL)
  TCQUERY cSQL NEW ALIAS "QRY"
 
  DbSelectArea("QRY")
  DbGoTop()

  While !Eof()

   nPos := aScan(oGGK:aCols, {| aVet | aVet[nGGKTPITEM]+ aVet[nGGKCDITEM] == QRY->QRY_TIPO + QRY->QRY_CODPRO})
   If nPos > 0
    DbSkip()  
   EndIf

   oGGK:AddLine(.T.,.F.)
   oGGK:lNewLine := .F.

   oGGK:aCols[oGGK:nAt, nGGKCDITEM] := QRY->QRY_CODPRO
   oGGK:aCols[oGGK:nAt, nGGKDSITEM] := QRY->QRY_DESC
   oGGK:aCols[oGGK:nAt, nGGKTPITEM] := QRY->QRY_TIPO
 
   oGGK:oBrowse:Refresh() 

   DbSkip()
  
  Enddo

  DbCloseArea()
  
 Else
 	HS_MsgInf("Op็ใo disponํvel somente p/Teto Or็amentแrio", STR0009, STR0070) //###"Aten็ใo!"###"Teto Or็amentario"
 EndIf

 RestArea(aArea)
 
Return(lSai)


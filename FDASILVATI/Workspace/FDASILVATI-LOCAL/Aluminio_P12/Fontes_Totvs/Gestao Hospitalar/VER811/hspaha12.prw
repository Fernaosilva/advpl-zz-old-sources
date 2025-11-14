#INCLUDE "HSPAHA12.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA12  บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cadastro de Setor                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HSPAHA12()

 Private aRotina := {{OemtoAnsi(STR0001), "axPesqui", 0, 1}, ;  //"Pesquisar"
                     {OemtoAnsi(STR0002), "HS_A12"	  , 0, 2}, ; 	//"Visualizar"
                     {OemtoAnsi(STR0003), "HS_A12"	  , 0, 3}, ; //"Incluir"
 					 														{OemtoAnsi(STR0004), "HS_A12"	  , 0, 4}, ; 	//"Alterar"
 					 														{OemtoAnsi(STR0005), "HS_A12"	  , 0, 5}} 	 //"Excluir"

 Private cGCSClasse := "2"
 Private cGsDCtrl   := ""

	Private lGFR := HS_LocTab("GFR", .F.)

 mBrowse(06, 01, 22, 75, "GCS")
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_A12    บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tratamento das Funcoes                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_A12(cAlias, nReg, nOpc)

 Local nOpcA := 0, nGDOpc := IIF(nOpc == 2 .Or. nOpc == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE)
 Local bKeyF4, aJoin := {}

 Private oEscolhe
 Private aCGM0	:= {}, aHGM0 := {}, nUGM0 := 0, nLGM0 := 0
 Private aCGM1	:= {}, aHGM1 := {}, nUGM1 := 0, nLGM1 := 0
 Private aCGM2	:= {}, aHGM2 := {}, nUGM2 := 0, nLGM2 := 0
 Private aCGMB	:= {}, aHGMB := {}, nUGMB := 0, nLGMB := 0
 Private aCGDN	:= {}, aHGDN := {}, nUGDN := 0, nLGDN := 0       
 Private aCGMN	:= {}, aHGMN := {}, nUGMN := 0, nLGMN := 0        
 Private aTela := {}, aGets := {} 
 Private nGM0_CODLOC := 0, nGM0_CODPLA := 0, nGM0_DESPLA := 0
 Private nGM1_CODLOC := 0, nGM1_CODUSU := 0
 Private nGM2_CODLOC := 0, nGM2_CODPRO := 0, nGM2_NOMPRO := 0
 Private nGMB_CODLOC := 0, nGMB_CODTXD := 0, nGMB_DESTXD := 0
 Private nGDN_CODLOC := 0, nGDN_CODFIC := 0, nGDN_NOMFIC := 0, nGDN_NVIAS  := 0,  nGDN_FUNCAO := 0
 Private nGMN_DIASEM := 0
 
 Private oGM0, oGM1, oGM2, oGMB, oGDN, oGMN, oFolder, pForACols := 0
 Private cEndOld := ""

	RegToMemory("GCS",(nOpc == 3)) // Gera variavies de memoria para o GCS
 cGsDCtrl := M->GCS_ENDTIP
 cEndOld  := M->GCS_CODEND
 	
 HS_BDados("GM0", @aHGM0, @aCGM0, @nUGM0, 1, M->GCS_CODLOC, IIF(nOpc # 3, "'" + M->GCS_CODLOC + "' == GM0->GM0_CODLOC", Nil))
 nGM0_CODLOC := aScan(aHGM0, {| aVet | aVet[2] == "GM0_CODLOC"})
 nGM0_CODPLA := aScan(aHGM0, {| aVet | aVet[2] == "GM0_CODPLA"})
 nGM0_DESPLA := aScan(aHGM0, {| aVet | aVet[2] == "GM0_DESPLA"})
 nLGM0 := IIF(Len(aCGM0) == 1 .And. Empty(aCGM0[1, nGM0_CODPLA]), 0, Len(aCGM0))

 HS_BDados("GM1", @aHGM1, @aCGM1, @nUGM1, 1, M->GCS_CODLOC, IIF(nOpc # 3, "'" + M->GCS_CODLOC + "' == GM1->GM1_CODLOC", Nil))
 nGM1_CODLOC := aScan(aHGM1, {| aVet | aVet[2] == "GM1_CODLOC"})
 nGM1_CODUSU := aScan(aHGM1, {| aVet | aVet[2] == "GM1_CODUSU"})
 nLGM1 := IIF(Len(aCGM1) == 1 .And. Empty(aCGM1[1, nGM1_CODUSU]), 0, Len(aCGM1))
 
 aJoin := {{" LEFT JOIN " + RetSqlName("GA7") + " GA7", "GA7.GA7_DESC", "GA7.GA7_FILIAL = '" + xFilial("GA7") + "' AND GA7.D_E_L_E_T_ <> '*' AND GA7.GA7_CODPRO = GM2.GM2_CODPRO", "GM2_DESPRO"}}
         
 HS_BDados("GM2", @aHGM2, @aCGM2, @nUGM2, 1, M->GCS_CODLOC, IIF(nOpc # 3, "'" + M->GCS_CODLOC + "' == GM2->GM2_CODLOC", Nil),,,,,,,,,,,,,,,, aJoin)
 nGM2_CODLOC := aScan(aHGM2, {| aVet | aVet[2] == "GM2_CODLOC"})
 nGM2_CODPRO := aScan(aHGM2, {| aVet | aVet[2] == "GM2_CODPRO"})
 nGM2_DESPRO := aScan(aHGM2, {| aVet | aVet[2] == "GM2_DESPRO"})
 nLGM2 := IIF(Len(aCGM2) == 1 .And. Empty(aCGM2[1, nGM2_CODPRO]), 0, Len(aCGM2))
      
 aJoin := {{" LEFT JOIN " + RetSqlName("GAA") + " GAA", "GAA.GAA_DESC", "GAA.GAA_FILIAL = '" + xFilial("GAA") + "' AND GAA.D_E_L_E_T_ <> '*' AND GAA.GAA_CODTXD = GMB.GMB_CODTXD", "GMB_DESTXD"}}

 HS_BDados("GMB", @aHGMB, @aCGMB, @nUGMB, 1, M->GCS_CODLOC, IIF(nOpc # 3, "'" + M->GCS_CODLOC + "' == GMB->GMB_CODLOC", Nil),,,,,,,,,,,,,,,, aJoin)
 nGMB_CODLOC := aScan(aHGMB, {| aVet | aVet[2] == "GMB_CODLOC"})
 nGMB_CODTXD := aScan(aHGMB, {| aVet | aVet[2] == "GMB_CODTXD"})
 nGMB_DESTXD := aScan(aHGMB, {| aVet | aVet[2] == "GMB_DESTXD"})
 nLGMB := IIF(Len(aCGMB) == 1 .And. Empty(aCGMB[1, nGMB_CODTXD]), 0, Len(aCGMB))
 
 HS_BDados("GDN", @aHGDN, @aCGDN, @nUGDN, 1, M->GCS_CODLOC, IIF(nOpc # 3, "'" + M->GCS_CODLOC + "' == GDN->GDN_CODLOC", Nil))
 nGDN_CODFIC := aScan(aHGDN, {| aVet | aVet[2] == "GDN_CODFIC"})
 nGDN_NOMFIC := aScan(aHGDN, {| aVet | aVet[2] == "GDN_NOMFIC"})
 nGDN_NVIAS  := aScan(aHGDN, {| aVet | aVet[2] == "GDN_NVIAS "})
 nGDN_FUNCAO := aScan(aHGDN, {| aVet | aVet[2] == "GDN_FUNCAO"})
	nGDN_CODFIC := aScan(aHGDN, {|aVet| AllTrim(aVet[2]) == "GDN_CODFIC"})

 nLGDN := IIF(Len(aCGDN) == 1 .And. Empty(aCGDN[1, nGDN_CODFIC]), 0, Len(aCGDN))
 If nLGDN == 0 
  aCGDN[1, nGDN_CODFIC] := StrZero(1, Len(GDN->GDN_CODFIC))
 EndIf 
 
 HS_BDados("GMN", @aHGMN, @aCGMN, @nUGMN, 1, M->GCS_CODLOC, IIF(nOpc <> 3, "'" + M->GCS_CODLOC + "' == GMN->GMN_CODLOC", Nil))
 nGMN_DIASEM := aScan(aHGMN, {|x| AllTrim(x[2]) == "GMN_DIASEM"})

 nOpcA := 0      
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 050, .T., .T. } )	
 AAdd( aObjects, { 100, 050, .T., .T.,.T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )  
 
 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
 
 aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
 aPGDs := MsObjSize( aInfo, aObjects, .T. )   

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From aSize[7], 0 To aSize[6], aSize[5]	PIXEL Of oMainWnd //"Setor"

  // Monta a Enchoice 
  oEncGcs := MsMGet():New("GCS", nReg, nOpc,,,,, aPObjs[1],, 2,,,, oDlg) 
  oEncGcs :oBox:Align := CONTROL_ALIGN_ALLCLIENT
  // Monta o Folder 
  @ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel Of oDlg Prompts STR0007, STR0008, STR0009, STR0010, STR0043, STR0046  //"Planos nใo permitidos"###"Usuแrios permitidos"###"Procedimentos permitidos"###"Taxas Diแrias permitidas"###"Fichas"###"Cirurgias x Dia"
  oFolder:Align := CONTROL_ALIGN_BOTTOM    
  
  oGM0 := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc, "HS_DuplAC(oGM0:oBrowse:nAt, oGM0:aCols, {nGM0_CODPLA})",,,,, 99999,,,, oFolder:aDialogs[1], aHGM0, aCGM0)
  oGM0:oBrowse:align := CONTROL_ALIGN_ALLCLIENT
  
  oGM1 := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc, "HS_DuplAC(oGM1:oBrowse:nAt, oGM1:aCols, {nGM1_CODUSU})",,,,, 99999,,,, oFolder:aDialogs[2], aHGM1, aCGM1)  
  oGM1:oBrowse:align := CONTROL_ALIGN_ALLCLIENT  
  
  oGM2 := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc, "HS_DuplAC(oGM2:oBrowse:nAt, oGM2:aCols, {nGM2_CODPRO})",,,,, 99999,,,, oFolder:aDialogs[3], aHGM2, aCGM2)
  oGM2:oBrowse:align := CONTROL_ALIGN_ALLCLIENT 
  oGM2:oBrowse:bDelOk := {|| FS_VlExGM2()}
 
  oGMB := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc, "HS_DuplAC(oGMB:oBrowse:nAt, oGMB:aCols, {nGMB_CODTXD})",,,,,99999,,,, oFolder:aDialogs[4], aHGMB, aCGMB)
  oGMB:oBrowse:align := CONTROL_ALIGN_ALLCLIENT     
  
  oGDN := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,, "+GDN_CODFIC",,, 99999,,,, oFolder:aDialogs[5], aHGDN, aCGDN)
  oGDN:oBrowse:align := CONTROL_ALIGN_ALLCLIENT    
  
  oGMN := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc, "HS_DuplAC(oGMN:oBrowse:nAt, oGMN:aCols, {nGMN_DIASEM})",,,,, 99999,,,, oFolder:aDialogs[6], aHGMN, aCGMN)
  oGMN:oBrowse:align := CONTROL_ALIGN_ALLCLIENT  
  
  oEscolhe :={{"parametros", {|| FS_Busca(oFolder:NOPTION) }, STR0011, STR0047}} //"Busca Dados"###"Dados"

  bKeyF4 := SetKey( VK_F4, { || FS_Busca(oFolder:NOPTION)} ) //"Busca Dados"

  
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, ;
                                                                IIF(Obrigatorio(aGets, aTela) .And. ;
                                                                    HS_TudoOK("GM0", oGM0, nGM0_CODPLA) .And. ;
                                                                    HS_TudoOK("GM1", oGM1, nGM1_CODUSU) .And. ;
                                                                    HS_TudoOK("GM2", oGM2, nGM2_CODPRO) .And. ;
                                                                    HS_TudoOK("GMB", oGMB, nGMB_CODTXD) .And. ;
                                                                    HS_TudoOK("GDN", oGDN, nGDN_NOMFIC) .And. ;  
                                                                    HS_TudoOK("GMN", oGMN, nGMN_DIASEM) .And. ;  
                                                                    FS_VLDTIP() .And.;
                                                                    FS_VldExcL(M->GCS_CODLOC, M->GCS_CODEND, nOpc), ;
                                                                     oDlg:End(), nOpcA := 0)}, ;  
                                                            {|| nOpcA := 0, oDlg:End()},, oEscolhe)

 SetKey(VK_F4, bKeyF4)

 If nOpcA == 1
  FS_GrvA12(nOpc)
 EndIf
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvA12 บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de Atualizacao das tabelas                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GrvA12(nOpc)

 Local wProcura := .F.
 Local lRet := .T.
 
 aCGM0 := aClone(oGM0:aCols)
 aCGM1 := aClone(oGM1:aCols)
 aCGM2 := aClone(oGM2:aCols)
 aCGMB := aClone(oGMB:aCols)
 aCGDN := aClone(oGDN:aCols)
 aCGMN	:= aClone(oGMN:aCols)
 
 If nOpc # 2 // nao for consulta
  DbSelectArea("GCS")
  DbSetOrder(1)  // GCS_FILIAL + GCS_CODLOC
  wProcura := DbSeek(xFilial("GCS") + M->GCS_CODLOC)
  If Inclui .Or. Altera 
   RecLock("GCS", If(Altera, .F., .T.))
    HS_GRVCPO("GCS")
   MsUnlock()
   ConfirmSx8()
   
   FS_GrvGM("GM0", 1, "M->GCS_CODLOC + aCGM0[pForACols, nGM0_CODPLA]", aHGM0, aCGM0, nUGM0, nGM0_CODPLA)
   FS_GrvGM("GM1", 1, "M->GCS_CODLOC + aCGM1[pForACols, nGM1_CODUSU]", aHGM1, aCGM1, nUGM1, nGM1_CODUSU)
   FS_GrvGM("GM2", 1, "M->GCS_CODLOC + aCGM2[pForACols, nGM2_CODPRO]", aHGM2, aCGM2, nUGM2, nGM2_CODPRO)
   FS_GrvGM("GMB", 1, "M->GCS_CODLOC + aCGMB[pForACols, nGMB_CODTXD]", aHGMB, aCGMB, nUGMB, nGMB_CODTXD)
   FS_GrvGM("GDN", 1, "M->GCS_CODLOC + aCGDN[pForACols, nGDN_CODFIC]", aHGDN, aCGDN, nUGDN, nGDN_FUNCAO)
   FS_GrvGM("GMN", 1, "M->GCS_CODLOC + aCGMN[pForACols, nGMN_DIASEM]", aHGMN, aCGMN, nUGMN, nGMN_DIASEM)
  Else  // exclusao
   If wProcura
    FS_DelGM("GM0", 1, "M->GCS_CODLOC + aCGM0[pForACols, nGM0_CODPLA]", aCGM0, nGM0_CODPLA)  // Excluir relacionamento GM0
    FS_DelGM("GM1", 1, "M->GCS_CODLOC + aCGM1[pForACols, nGM1_CODUSU]", aCGM1, nGM2_CODPRO)  // Excluir relacionamento GM1
    FS_DelGM("GM2", 1, "M->GCS_CODLOC + aCGM2[pForACols, nGM2_CODPRO]", aCGM2, nGM2_CODPRO)  // Excluir relacionamento GM2
    FS_DelGM("GMB", 1, "M->GCS_CODLOC + aCGMB[pForACols, nGMB_CODTXD]", aCGMB, nGMB_CODTXD)  // Excluir relacionamento GMB
    FS_DelGM("GDN", 1, "M->GCS_CODLOC + aCGDN[pForACols, nGDN_CODFIC]", aCGDN, nGDN_CODFIC)  // Excluir relacionamento GDN
    FS_DelGM("GMN", 1, "M->GCS_CODLOC + aCGMN[pForACols, nGMN_DIASEM]", aCGMN, nGMN_DIASEM)

    DbSelectArea("GCS")
    RecLock("GCS", .F., .T.)
    	DBDelete()
     MsUnlock()
   EndIf
  EndIf
 EndIf 
              
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldA12 บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao dos campos chave dos relacionamentos             บฑฑ
ฑฑบ          ณ para inclusao                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldA12(cAlias)

 Local lRet := .T., cAliasOld := Alias()
 Local _daduser :=_grupo:={}
 Local cTipEnd  := ""
                                                                                          
 If cAlias == "GCS" 
  If ReadVar() == "M->GCS_CODUNC"
   If !HS_SeekRet("GCT", "M->GCS_CODUNC", 1, .F., "GCS_DESUNC", "GCT_DESUNC",,, .T.) 
    HS_MsgInf(STR0012, STR0013, STR0048) //"Unidade de Consumo invแlida"###"Aten็ใo"###"Cadastro de Setores"
    lRet := .F.    
   EndIf 
  ElseIf ReadVar() == "M->GCS_CODCCU"
   lRet := HS_VldCCU(M->GCS_CODCCU, "M->GCS_DESCCU", .T.)
  ElseIf ReadVar() == "M->GCS_ARMSET"
   If !Empty(M->GCS_ARMSET) .And. !HS_SeekRet("SX5", "'AL'+M->GCS_ARMSET", 1, .F., "GCS_DESASE", "X5_DESCRI",,, .T.)
    HS_MsgInf(STR0041, STR0013, STR0048) //"Armaz้m invแlido."###"Aten็ใo"###"Cadastro de Setores"
    lRet := .F.
   EndIf
  ElseIf ReadVar() == "M->GCS_ARMFAR"  
   If !Empty(M->GCS_ARMFAR) .And. !HS_SeekRet("SX5", "'AL'+M->GCS_ARMFAR", 1, .F., "GCS_DESAFA", "X5_DESCRI",,, .T.) 
    HS_MsgInf(STR0041, STR0013, STR0048) //"Armaz้m invแlido."###"Aten็ใo"###"Cadastro de Setores"
    lRet := .F.
   EndIf 
  ElseIf ReadVar() == "M->GCS_ARMFA2"  
   If !Empty(M->GCS_ARMFA2) .And. !HS_SeekRet("SX5", "'AL'+M->GCS_ARMFA2", 1, .F., "GCS_DESAF2", "X5_DESCRI",,, .T.) 
    HS_MsgInf(STR0041, STR0013, STR0048) //"Armaz้m invแlido."###"Aten็ใo"###"Cadastro de Setores"
    lRet := .F.
   EndIf  
  ElseIf ReadVar() == "M->GCS_PREEST"
   If !Empty(M->GCS_PREEST) .And. !HS_SeekRet("SX5", "'AL'+M->GCS_PREEST", 1, .F., "GCS_DPREST", "X5_DESCRI",,, .T.) 
    HS_MsgInf(STR0041, STR0013, STR0048) //"Armaz้m invแlido."###"Aten็ใo"###"Cadastro de Setores"
    lRet := .F.
   EndIf  
  ElseIf ReadVar() == "M->GCS_ENDTIP"
   cGsDCtrl := M->GCS_ENDTIP
   If M->GCS_ENDTIP <> "0" //Multi
    M->GCS_CODEND := Space(Len(GCS->GCS_CODEND))
    M->GCS_NOMEND := Space(Len(GSD->GSD_DESEND))  
   EndIf  
  ElseIf ReadVar() == "M->GCS_CODEND"
   If !HS_SeekRet("GSD", "M->GCS_CODEND", 1, .F., "M->GCS_NOMEND", "GSD_DESEND")
    HS_MsgInf(STR0052, STR0013, STR0048) //"C๓digo do endere็o padrใo invแlido."##"Aten็ใo"##"Cadastro de Setores"
    lRet := .F.
   Else
    If GSD->GSD_ENDTIP <> "0"
     HS_MsgInf(STR0053, STR0013, STR0048) //"Endere็o nใo ้ do tipo multi-prontuแrio."##"Aten็ใo"##"Cadastro de Setores"
     lRet := .F.  
    Else
     cTipEnd := IIF(M->GCS_TIPLOC == "0", "3", IIF(M->GCS_TIPLOC == "2", "1/2", M->GCS_TIPLOC))
     If !GSD->GSD_TIPEND $ cTipEnd
      HS_MsgInf(STR0054 + ALLTRIM(HS_RDescrB("GSD_TIPEND", GSD->GSD_TIPEND)) + STR0055 + ALLTRIM(HS_RDescrB("GCS_TIPLOC", M->GCS_TIPLOC)) + "]", STR0013, STR0048) //"Tipo do endere็o ["###"] diferente do tipo do setor ["###"Aten็ใo"###"Cadastro de Setores"
      lRet := .F.   
     EndIf 
    EndIf 
   EndIf
   If !lRet
    M->GCS_NOMEND := Space(Len(GSD->GSD_DESEND))
   EndIf 
  EndIf 
 ElseIf cAlias = "GM0"
  DbSelectArea("GCM")
  DbSetOrder(2)	//GCM_FILIAL + GCM_CODPLA
  lRet := DbSeek(xFilial("GCM") + M->GM0_CODPLA) 
  GDFieldPut("GM0_DESPLA", GCM->GCM_DESPLA)
  If !lRet
   HS_MsgInf(STR0014, STR0013, STR0048) //"Plano invแlido"###"Aten็ใo"###"Cadastro de Setores"
  Else  
   DbSelectArea("GM4") //Verifica se existe pelo menos uma disponibilidade ambulatorial ativa com este Plano
   DbSetOrder(2)  // GM4_CODLOC + GM4_CODPLA + GM4_IDEATI
   If DbSeek(xFilial("GM4") + GCS->GCS_CODLOC + M->GM0_CODPLA + "1") 
    HS_MsgInf(STR0016 + GM4->GM4_CODDIS + ")", STR0017, STR0048) //"Plano existente em disponibilidade ambulatorial ativa ("###"Identifica็ใo nใo permitida."###"Cadastro de Setores"
    lRet := .F.
   Else
    DbSelectArea("GMH") //Verifica se existe pelo menos uma disponibilidade ambulatorial ativa com este Plano
    DbSetOrder(2) // GM4_CODLOC + GM4_CODPLA + GM4_IDEATI
    If DbSeek(xFilial("GMH") + GCS->GCS_CODLOC + M->GM0_CODPLA + "1") 
     HS_MsgInf(STR0018 + GMH->GMH_CODDIS + ")", STR0017, STR0048) //"Plano existente em disponibilidade cir๚rgica ativa ("###"Identifica็ใo nใo permitida."###"Cadastro de Setores"
     lRet := .F.
    EndIf
   EndIf
  EndIf
  
 ElseIf cAlias == "GM1" 
  PswOrder(2)  // Nome do usuario (tam=15)
  If !PswSeek(M->GM1_CODUSU, .T.)
   HS_MsgInf(STR0019, STR0013, STR0048) //"Usuแrio invแlido."###"Aten็ใo"###"Cadastro de Setores"
  EndIf
  
 ElseIF cAlias == "GM2"
  If Empty(M->GM2_CODPRO)
   lRet := .F.
  Else 
   DbSelectArea("GA7")     //Cadastro de Procedimento
   DbSetOrder(1) // GA7_FILIAL + GA7_CODPRO
   lRet := DbSeek(xFilial("GA7") + M->GM2_CODPRO)
   GDFieldPut("GM2_DESPRO", GA7->GA7_DESC)
  EndIf 
  If !lRet
   HS_MsgInf(STR0020, STR0013, STR0048) //"Procedimento invแlido."###"Aten็ใo"###"Cadastro de Setores"
  EndIf 
 
 ElseIF cAlias == "GMB"
  DbSelectArea("GAA")       // Cadastro de Taxas Diarias
  DbSetOrder(1) // GAA_FILIAL + GAA_CODTXD
  lRet := DbSeek(xFilial("GAA") + M->GMB_CODTXD)
  GDFieldPut("GMB_DESTXD", GAA->GAA_DESC)
  If !lRet
   HS_MsgInf(STR0021, STR0013, STR0048) //"Taxa diแria invแlida."###"Aten็ใo"###"Cadastro de Setores"
  EndIf 
 
 EndIf
 
 DbSelectArea(cAliasOld)
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldExcLบ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de Validacao do DELETE de um Setor                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldExcL(cCodLoc, cCodend, nOpc)

 Local lRet := .T., cAliasOld := Alias()

 If nOpc # 2 .And. !Inclui .And. !Altera     //Nao consulta nao inclusao nao alteracao
  DbSelectArea("GM6")
  DbSetOrder(2) // GM6_FILIAL + GM6_CODLOC + GM6_CODCRM
  If DbSeek(xFilial("GM6") + cCodLoc) //GM6_FILIAL + GM6_CODLOC + GM6_CODCRM
   HS_MsgInf(STR0022 + GM6->GM6_CODDIS + ")", STR0023, STR0048) //"Setor existente em disponibilidade ambulatorial ativa ("###")"###"Exclusใo nใo permitida."###"Cadastro de Setores"
   lRet := .F.
  Else
   DbSelectArea("GMD")
   DbSetOrder(2) // GMD_FILIAL + GMD_QUARTO + GMD_LEITO
   If DbSeek(xFilial("GMD") + cCodLoc) //GMD_FILIAL + GMD_CODLOC + GMD_QUARTO + GMD_LEITO
    HS_MsgInf(STR0024 + GMD->GMD_CODDIS + ")", STR0023, STR0048) //"Setor existente em Disponibilidade Cir๚rgica ativa ("###"Exclusใo nใo permitida."###"Cadastro de Setores"
    lRet := .F.
   Else
    DbSelectArea("GCY")
    DbSetOrder(8) // GCY_FILIAL + GCY_CODLOC + GCY_QUAINT + GCY_LEIINT
    If DbSeek(xFilial("GCY") + cCodLoc)
     HS_MsgInf(STR0025 + GCY->GCY_REGATE + ")", STR0023, STR0048) //"Setor existente em atendimento ("###")"###"Exclusใo nใo permitida."###"Cadastro de Setores"
     lRet := .F.
    Else
     DbSelectArea("GSB")
     DbSetOrder(2) // GSB_FILIAL + GSB_CODEND 
     If DbSeek(xFilial("GSB") + cCodEnd)//filial+codend
      HS_MsgInf(STR0056, STR0023, STR0048) //"Endere็o possui relacionamento"###"Exclusใo nใo permitida."###"Cadastro de Setores"
      lRet := .F.  
     EndIf 
    EndIf 
   EndIf
  EndIf 
  
  // Verifica se o setor esta relacionado ao Profissional //
  If lRet
  	If !(lRet := !(HS_CountTB("GBJ", "GBJ_CODLOC  = '" + cCodLoc + "'")  > 0))
  		HS_MsgInf(STR0058, STR0023, STR0048) //"Setor possui relacionamento. Existe(m) profissional(is) que utiliza(m) este setor para realizar agendamento(s) atrav้s da Anamnese"###"Exclusใo nใo permitida."###"Cadastro de Setores"	
  	EndIf
  EndIf
  
 EndIf
 
 DbSelectArea(cAliasOld)
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VlExGM บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao a exclusao de um relacionamento do Local (um pro-บฑฑ
ฑฑบ          ณ cedimento ou um convenio                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial) 
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VlExGM2()

 Local lRet := .T., cAliasOld := Alias()

 DbSelectArea("GM3")
 DbSetOrder(2) // GM3_FILIAL + GM3_CODLOC + GM3_CODPRO + GM3_IDEATI
 If !Empty(oGm2:aCols[oGm2:oBrowse:nAt, nGm2_CodPro]) .And. ;
  DbSeek(xFilial("GM3") + GCS->GCS_CODLOC + oGm2:aCols[oGm2:oBrowse:nAt, nGm2_CodPro] + "1")
  
  HS_MsgInf(STR0026 + GM3->GM3_CODDIS + ")", STR0023, STR0048) //"Procedimento existente em Disponibilidade Ambulatorial ativa ("###")"###"Exclusใo nใo permitida."###"Cadastro de Setores"
  lRet := .F.
  oGm2:aCols[oGm2:oBrowse:nAt, nUGm2 + 1] := .F.
  oGm2:oBrowse:Refresh()
 Else
  DbSelectArea("GMI")
  DbSetOrder(2) // GMI_FILIAL + GMI_CODLOC + GMI_CODPRO + GMI_IDEATI
  If !Empty(oGm2:aCols[oGm2:oBrowse:nAt, nGm2_CodPro]) .And. ;
   DbSeek(xFilial("GMI") + GCS->GCS_CODLOC + oGm2:aCols[oGm2:oBrowse:nAt, nGm2_CodPro] + "1")
   HS_MsgInf(STR0027 + GMI->GMI_CODDIS + ")", STR0023, STR0048) //"Procedimento existente em Cir๚rgica ativa ("###")"###"Exclusใo nใo permitida."###"Cadastro de Setores"
   lRet := .F.
   oGm2:aCols[oGm2:oBrowse:nAt, nUGm2 + 1] := .F.
   oGm2:oBrowse:Refresh()
  EndIf 
    
 EndIf
 
 DbSelectArea(cAliasOld)
 
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvGM  บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Grava arquivos de relacionamento - GM0, GM1 e GM2          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GrvGM(cAlias, nOrd, cChave, aHGrv, aCGrv, nUGrv, nPos)

 Local nForACols := 0, cAliasOld := Alias(), lAchou := .F.
 Local cPref := cAlias + "->" + PrefixoCpo(cAlias)

 If !(Len(aCGrv) == 1 .And. Empty(aCGrv[1, nPos]))  
  For nForACols := 1 To Len(aCGrv)
   pForACols := nForACols
  
   DbSelectArea(cAlias)
   DbSetOrder(nOrd)
   lAchou := DbSeek(xFilial(cAlias) + &(cChave))
   If aCGrv[nForACols, nUGrv + 1] .And. lAchou // exclusao
    RecLock(cAlias, .F., .T.)
     DbDelete()
    MsUnlock()
   Else
    If !aCGrv[nForACols, nUGrv + 1]
     RecLock(cAlias, !lAchou)
      HS_GRVCPO(cAlias, aCGrv, aHGrv, nForACols)
      &(cPref + "_FILIAL") := xFilial(cAlias)
      &(cPref + "_CODLOC") := M->GCS_CODLOC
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
ฑฑบPrograma  ณFS_DelGM  บ Autor ณ Cibele Peria       บ Data ณ  12/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de DELETE dos relacionamentos do Local              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DelGM(cAlias, nOrd, cChave, aCGrv,nPos)

 Local nForDel := 0, cAliasOld := Alias()
 
 If !(Len(aCGrv) == 1 .And. Empty(aCGrv[1, nPos])) 
  For nForDel := 1 To Len(aCGrv)
   pForACols := nForDel
  
   DbSelectArea(cAlias)
   DbSetOrder(nOrd)
   If DbSeek(xFilial(cAlias) + &(cChave))
    RecLock(cAlias, .F., .T.)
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
ฑฑบPrograma  ณHS_TudoOK บ Autor ณ Cibele Peria       บ Data ณ  01/04/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verificacao de validade da confirmacao de atualizacao      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_TudoOK(cAlias, oOK, nPos)

Return(IIF(Len(oOk:aCols) <> 1 .Or. !Empty(oOK:aCols[1, nPos]), oOk:TudoOk(), .T.))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Busca  บ Autor ณ Marcelo Jose       บ Data ณ  21/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para selecionar dados ( facilitadores )             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_Busca(nVem)

 Local oSay1, oSay2,oSay3,oSay4, oSay5,oSay6, oGet1, oGet2, oGet3, oGet4, oGet5, oGet6
 Local cFraseOp1 := "", cFraseOp2 := "", cFraseOp3 := "", cFraseOp4 := "", cFraseOp5 := "", cFraseOp6 := ""
 Local nRespoOp1 := "", nRespoOp2 := "", nRespoOp3 := "", nRespoOp4 := "", nRespoOp5 := "", nRespoOp6 := ""

 If nVem == 1
  cFraseOp1 := STR0028 //"Do Plano    "
  cFraseOp2 := STR0029 //"At้ o Plano "
  nRespoOp1 := Space(6); nRespoOp2 := Space(6)
 ElseIf nVem == 2
  cFraseOp1 := STR0030 //"Do Usuแrio   "
  cFraseOp2 := STR0031 //"At้ o Usuแrio"
  nRespoOp1 := Space(15); nRespoOp2 := Space(15)
 ElseIf nVem == 3
  cFraseOp1 := STR0032 //"Do Procedimento    "
  cFraseOp2 := STR0033 //"At้ o Procedimento "
  cFraseOp3 := STR0034 //"Da Especialidade   "
  cFraseOp4 := STR0035 //"At้ a Especialidade"
  cFraseOp5 := STR0049 //"Do Grp Procedimento"
  cFraseOp6 := STR0050 //"At้ Grp Procedimento"
  nRespoOp1 := Space(9); nRespoOp2 := Space(9)
  nRespoOp3 := Space(2); nRespoOp4 := Space(2)
  nRespoOp5 := Space(9); nRespoOp6 := Space(9)
 ElseIf nVem == 4
  cFraseOp1 := STR0036 //"Da Taxa   "
  cFraseOp2 := STR0037 //"At้ a Taxa"
  cFraseOp3 := STR0038 //"Da Categoria"
  cFraseOp4 := STR0039 //"At้ a Categoria"
  nRespoOp1 := Space(10); nRespoOp2 := Space(10)
  nRespoOp3 := Space(2); nRespoOp4 := Space(2)
 EndIf
 
 DEFINE MSDIALOG oDlgBus TITLE STR0040 + cFraseOp1 From 01, 01 To 250, 500	Of oMainWnd PIXEL  //"Sele็ใo "
  oSay1 := tSay():New(22, 10, {||cFraseOp1}, oDlgBus,,,,,, .T.,,, 130, 10) 
  oSay2 := tSay():New(37, 10, {||cFraseOp2}, oDlgBus,,,,,, .T.,,, 130, 10) 
  If nVem == 1
   oGet1 := tGet():New(20, 70, {|u| If(PCount() > 0, nRespoOp1 := u , nRespoOp1)}, oDlgBus, 50, 10, "@!",,,,,,,.T.,,,,,,,,, "GCM", "nRespoOp1")    
   oGet2 := tGet():New(35, 70, {|u| If(PCount() > 0, nRespoOp2 := u , nRespoOp2)}, oDlgBus, 50, 10, "@!",,,,,,,.T.,,,,,,,,, "GCM", "nRespoOp2")   
  ElseIf nVem == 2
   oGet1 := tGet():New(20, 70, {|u| If(PCount() > 0, nRespoOp1 := u , nRespoOp1)}, oDlgBus, 100, 10, "@!",,,,,,,.T.,,,,,,,,, "US3", "nRespoOp1")    
   oGet2 := tGet():New(35, 70, {|u| If(PCount() > 0, nRespoOp2 := u , nRespoOp2)}, oDlgBus, 100, 10, "@!",,,,,,,.T.,,,,,,,,, "US3", "nRespoOp2")     
  ElseIf nVem == 3
   oSay3 := tSay():New(82, 10, {||cFraseOp3}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oSay4 := tSay():New(97, 10, {||cFraseOp4}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oSay5 := tSay():New(52, 10, {||cFraseOp5}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oSay6 := tSay():New(67, 10, {||cFraseOp6}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oGet1 := tGet():New(20, 70, {|u| If(PCount() > 0, nRespoOp1 := u , nRespoOp1)}, oDlgBus, 50, 10, "@!",,,,,,, .T.,,,,,,,,, "GA7", "nRespoOp1")    
   oGet2 := tGet():New(35, 70, {|u| If(PCount() > 0, nRespoOp2 := u , nRespoOp2)}, oDlgBus, 50, 10, "@!",,,,,,, .T.,,,,,,,,, "GA7", "nRespoOp2") 
   oGet5 := tGet():New(50, 70, {|u| If(PCount() > 0, nRespoOp5 := u , nRespoOp5)}, oDlgBus, 50, 10, "@!",,,,,,, .T.,,,,,,,,, "GAQ", "nRespoOp5")    
   oGet6 := tGet():New(65, 70, {|u| If(PCount() > 0, nRespoOp6 := u , nRespoOp6)}, oDlgBus, 50, 10, "@!",,,,,,, .T.,,,,,,,,, "GAQ", "nRespoOp6") 
   
   If lGFR
   	oGet3 := tGet():New(80, 70, {|u| If(PCount() > 0, nRespoOp3 := u , nRespoOp3)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "GFR001", "nRespoOp3")    
   	oGet4 := tGet():New(95, 70, {|u| If(PCount() > 0, nRespoOp4 := u , nRespoOp4 )}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "GFR001", "nRespoOp4")
   Else
   	oGet3 := tGet():New(80, 70, {|u| If(PCount() > 0, nRespoOp3 := u , nRespoOp3)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "EM" , "nRespoOp3")    
   	oGet4 := tGet():New(95, 70, {|u| If(PCount() > 0, nRespoOp4 := u , nRespoOp4)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "EM" , "nRespoOp4")
   EndIf
   
  ElseIf nVem == 4
   oSay3 := tSay():New(52, 10, {||cFraseOp3}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oSay4 := tSay():New(67, 10, {||cFraseOp4}, oDlgBus,,,,,, .T.,,, 130, 10) 
   oGet1 := tGet():New(20, 70, {|u| If(PCount() > 0, nRespoOp1 := u, nRespoOp1)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "GAA","nRespoOp1")    
   oGet2 := tGet():New(35, 70, {|u| If(PCount() > 0, nRespoOp2 := u, nRespoOp2)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "GAA","nRespoOp2")     
   oGet3 := tGet():New(50, 70, {|u| If(PCount() > 0, nRespoOp3 := u, nRespoOp3)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "CT" , "nRespoOp3")    
   oGet4 := tGet():New(65, 70, {|u| If(PCount() > 0, nRespoOp4 := u, nRespoOp4)}, oDlgBus, 30, 10, "@!",,,,,,, .T.,,,,,,,,, "CT" , "nRespoOp4")   
  EndIf

 ACTIVATE MSDIALOG oDlgBus CENTERED ON INIT EnchoiceBar (oDlgBus, {|| Processa({||FS_Monta(nVem, nRespoOp1, nRespoOp2, nRespoOp3, nRespoOp4, nRespoOp5, nRespoOp6)}), oDlgBus:End()}, {|| oDlgBus:End()})
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_Monta  บ Autor ณ Marcelo Jose       บ Data ณ  21/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para Gerar dados (facilitadores)                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_Monta(nVem, cParvem1, cParvem2, cParvem3, cParvem4, cParvem5, cParvem6)

 Local aVetUsr := {}, nCtaFor := 0, lValida := .T.

 If nVem == 1 /*PLANOS*/
  DbSelectArea("GCM")
  DbSetOrder(2) // GCM_FILIAL + GCM_CODPLA
  ProcRegua(reccount())
  DbSeek(xFilial("GCM") + cParvem1, .T. )
  While GCM->GCM_FILIAL == xFilial("GCM") .And. GCM->GCM_CODPLA <= cParvem2 .And. !Eof()
   IncProc(STR0042 + GCM->GCM_CODPLA) //"Aguarde, processando dados "
   IF !Empty(aCGM0[Len(aCGM0), nGM0_CODPLA	])
    aAdd(aCGM0, oGM0:aCols[1])
   EndIf
   aCGM0[Len(aCGM0), nGM0_CODPLA	] := GCM->GCM_CODPLA
   aCGM0[Len(aCGM0), nGM0_DESPLA	] := GCM->GCM_DESPLA 
   oGM0:SetArray(aCGM0)
   DbSkip()
  EndDo
  If Len(aCGM0) > 0
   oGM0:oBrowse:Refresh()
  EndIf 
  
 ElseIf nVem == 2 /*USUARIOS*/
  aVetUsr := AllUsers()
  If Len(aVetUsr) > 0
   For nCtaFor := 1 To Len(aVetUsr)

    If !Empty(cParvem1)
     If aVetUsr[nCtafor, 1, 2] == cParvem1
      lValida := .T.
     Else
      lValida := .F.
     EndIf
    EndIf
 
    If aVetUsr[nCtafor, 1, 2] == cParvem2
     IF Empty(aCGM1[Len(aCGM1), 1	])
      aCGM1[Len(aCGM1), 1] := aVetUsr[nCtafor, 1, 2]
     Else
      aAdd(aCGM1, {aVetUsr[nCtafor, 1, 2], .F.})
     EndIf
     lValida := .F.
    EndIf

    If lValida
     IF Empty(aCGM1[Len(aCGM1), 1	])
      aCGM1[Len(aCGM1), 1] := aVetUsr[nCtafor, 1, 2]
     Else
      aAdd(aCGM1, {aVetUsr[nCtafor, 1, 2], .F.})
     EndIf
    EndIf 
   Next
  EndIf
  If Len(aCGM1) > 0
   oGM1:SetArray(aCGM1)
   oGM1:oBrowse:Refresh()
  EndIf 
 ElseIf nVem == 3 /*PROCEDIMENTOS*/
  DbSelectArea("GA7")
  DbSetOrder(1) // GA7_FILIAL + GA7_CODPRO
  ProcRegua(RecCount())
  DbSeek(xFilial("GA7") + cParvem1, .T. )
  While GA7->GA7_FILIAL == xFilial("GA7") .And. GA7->GA7_CODPRO <= cParvem2 .And. !Eof()
   IncProc(STR0042 + GA7->GA7_CODPRO) //"Aguarde, processando dados "

   If GA7->GA7_CODESP < cParvem3 .Or. GA7->GA7_CODESP > cParvem4 .OR. GA7->GA7_CODGPP < cParvem5 .Or. GA7->GA7_CODGPP > cParvem6
    DbSkip()
    Loop
   EndIf

   If !Empty(aCGM2[Len(aCGM2), nGM2_CODPRO	])
    aAdd(aCGM2, oGM2:aCols[1])
   EndIf
   
   aCGM2[Len(aCGM2), nGM2_CODPRO	] := GA7->GA7_CODPRO
   aCGM2[Len(aCGM2), nGM2_DESPRO	] := GA7->GA7_DESC
   oGM2:SetArray(aCGM2)
   DbSkip()
  EndDo
  If Len(aCGM2) > 0
   oGM2:oBrowse:Refresh()
  EndIf 
 ElseIf nVem == 4 /*TAXAS*/

  DbSelectArea("GAA")
  DbSetOrder(1) // GAA_FILIAL + GAA_CODTXD
  ProcRegua(reccount())
  DbSeek(xFilial("GAA") + cParvem1, .T. )
  While GAA->GAA_FILIAL == xFilial("GAA") .And. GAA->GAA_CODTXD <= cParvem2 .And. !Eof()
   IncProc(STR0042 + GAA->GAA_CODTXD) //"Aguarde, processando dados "
   If !Empty(GAA->GAA_CODCTD) 
    If GAA->GAA_CODCTD < cParvem3 .Or. GAA->GAA_CODCTD > cParvem4
     DbSkip()
     Loop
    EndIf
   EndIf 
   IF !Empty(aCGMB[Len(aCGMB), nGMB_CODTXD	])
    aAdd(aCGMB, oGMB:aCols[1])
   EndIf
   aCGMB[Len(aCGMB), nGMB_CODTXD] := GAA->GAA_CODTXD
   aCGMB[Len(aCGMB), nGMB_DESTXD] := GAA->GAA_DESC 
   oGMB:SetArray(aCGMB)
   DbSkip()
  EndDo
  If Len(aCGMB) > 0
   oGMB:oBrowse:Refresh()
  EndIf 
 
 EndIf
 
Return(Nil)                         


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_A12FUNCบ Autor ณ Gilson da Silva    บ Data ณ  08/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao do campo GDN_FUNCAO, verifica se a funcao        บฑฑ
ฑฑบ          ณ digitada existe no sistema.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_A12FUNC(cNomFunc, lFicha)

 Local lRet := .T.
 Default lficha := .T.

 If !Empty(cNomFunc)
  If !FindFunction(cNomFunc)
   HS_MsgInf(STR0044, STR0015, STR0059) //"Fun็ใo nใo encontrada."###"Verifique"###"Valida็ใo de fun็ใo"
   lRet := .F.
  ElseIf lficha .And. Substr(cNomFunc, 1, 6) <> "HSPAHF" .And. ! Substr(cNomFunc, 1, 8) $ "|HSPFITXT|HSPAHR71"
   HS_MsgInf(STR0045, STR0051, STR0059) //"Funcใo invแlida para impressใo das fichas."###"Verifique a padroniza็ใo"###"Valida็ใo de fun็ใo"
   lRet := .F. 
  EndIf 
 EndIf 
Return(lRet)


/*
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_DescA12บ Autor ณ Daniel Peixoto     บ Data ณ  17/10/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de validacao dos campos de descricao.               บฑฑ
ฑฑบ          ณ Chamada do X3_RELACAO do campo de Acordo com o Parametro   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_DescA12(cAlias, nCpo)

 Local cCodChave := ""
 Local cDescri     := ""  
 
 If cAlias == "GM0"
  cCodChave := IIF(Inclui, "", IIF(Alias() == "TMPGM0", (Alias())->GM0_CODPLA, ""))
  If !Empty(cCodChave)
   cDescri := HS_IniPadr("GCM", 2, cCodChave, "GCM_DESPLA",, .F.)
  EndIf 
  
 ElseIf cAlias == "GM2"     
   cCodChave := IIF(Inclui, "", IIF(Alias() == "TMPGM2", (Alias())->GM2_CODPRO, ""))
   If !Empty(cCodChave)
    cDescri := HS_IniPadr("GA7", 1, cCodChave, "GA7_DESC",, .F.)
   EndIf 
   
 ElseIf cAlias == "GMB"     
   cCodChave := IIF(Inclui, "", IIF(Alias() == "TMPGMB", (Alias())->GMB_CODTXD, ""))
   If !Empty(cCodChave)
    cDescri := HS_IniPadr("GAA", 1, cCodChave, "GAA_DESC",, .F.)
   EndIf 
  
 EndIf
 
Return(cDescri)    

     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VLDTIP บ Autor ณ Mario Arizono      บ Data ณ  20/06/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se o campo enderco padrao esta preenchido caso      บฑฑ
ฑฑบ          ณ tenha sido escolhido multi-prontuario no campo controle.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar 																					             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FS_VLDTIP()

 Local lRet := .T.

 If M->GCS_ENDTIP == "0" .And. (Inclui .Or. Altera)
  If Empty(M->GCS_CODEND)
   HS_MsgInf(STR0057, STR0013, STR0048) //"Para Controle de Endere็o Multi-Prontuario ้ obrigat๓rio preencher o campo endere็o padrใo."##"Aten็ใo"##"Cadastro de Setores"
   lRet := .F.
  EndIf
 EndIf
  
Return(lRet)          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_TipLoc บ Autor ณ Patricia Queiroz   บ Data ณ  05/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao utilizada para tratar a descricao do campo combo.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar 																					             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_TipLoc()

Local cDescri := ""

cDescri := "0=Intern; 1=Ambulat; 2=P. Atendto; 3=Enferm; 4=C. Cirug; 5=Marcacao; 6=Reserva C. C.; 7=Administ; "
cDescri += "8=Bercario; 9=Laudo; A=Farmac; B=Espera; C=Doacao; D=Consult๓rio; E=Coleta"
 
Return(cDescri) 
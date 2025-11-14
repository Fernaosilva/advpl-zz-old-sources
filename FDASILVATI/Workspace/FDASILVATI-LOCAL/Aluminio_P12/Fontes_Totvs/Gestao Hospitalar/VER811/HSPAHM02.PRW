#INCLUDE "HSPAHM02.ch"
#INCLUDE "Protheus.CH"
#INCLUDE "Colors.CH"
#INCLUDE "TopConn.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHM02  บ Autor ณ Patricia Queiroz   บ Data ณ  25/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Amostras                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                  
Function HSPAHM02()
                         
 Local aCposMB := {}
 Local bKeyF12 := SetKey(VK_F12, {|| FS_FilM02(.T.)})
  
 Local aCor     := {{"GGP->GGP_CDSITA == '0'", "BR_AMARELO"} , ;                     
                    {"GGP->GGP_CDSITA == '1'", "BR_AZUL"}    , ;
                    {"GGP->GGP_CDSITA == '2'", "BR_CINZA"}   , ;                
                    {"GGP->GGP_CDSITA == '3'", "BR_VERMELHO"}, ;
                    {"GGP->GGP_CDSITA == '4'", "BR_VERDE"}   , ;                   
                    {"GGP->GGP_CDSITA == '5'", "BR_LARANJA"}}                                          

 Local aRotLote := {{OemtoAnsi(STR0025), "HS_MntLote", 0, 3}, ;   //"Gerar Lote"  
                    {OemtoAnsi(STR0026), "HS_MntLote", 0, 4}}     //"Atrib. Amostra"
 
 Private aRotina := {{OemtoAnsi(STR0001), "axPesqui"  , 0, 1}, ;  //"Pesquisar"
                     {OemtoAnsi(STR0002), "HS_MntM02" , 0, 2}, ;  //"Visualizar"
                     {OemtoAnsi(STR0027) , aRotLote    , 0, 1}, ; //"Lote" 
                     {OemtoAnsi(STR0003), "HS_MntM02" , 0, 4}, ;  //"Saํda"
                     {OemtoAnsi(STR0017), "HS_MntM02" , 0, 4}, ;  //"Recebimento"
                     {OemtoAnsi(STR0018), "HS_EtqM02" , 0, 1}, ;  //"Etiquetas"                                            
                     {OemtoAnsi(STR0024), "HSPAHR13()", 0, 1},;   //"Impressใo"
                     {OemtoAnsi(STR0004), "HS_LegM02" , 0, 1}}    //"Legenda"
                                                      
 Private __aMarkBrow := {}
 Private cCadastro   := STR0005 //"Amostras"
 Private cFilM02     := ""            
 Private cCODPROT    := ""
 Private cLote       := Space(Len(GGP->GGP_CDPROT)) 
 
 
 If GGP->(FieldPos("GGP_UNICOL")) == 0
  HS_MsgInf(STR0051, STR0007, STR0052)//"Por favor, para executar esta rotina, utilize o Atualizador para criar o campo GGP_UNICOL."###"Aten็ใo"###"Valida็ใo de Campos"
  Return(.F.)
 EndIf 
 
 If GGP->(FieldPos("GGP_REGGER")) == 0
  HS_MsgInf(STR0053, STR0007, STR0052)//"Por favor, para executar esta rotina, utilize o Atualizador para criar o campo GGP_REGGER."###"Aten็ใo"###"Valida็ใo de Campos"
  Return(.F.)
 EndIf                                 
 
 If GGQ->(FieldPos("GGQ_SITLOT")) == 0
  HS_MsgInf(STR0054, STR0007, STR0052)//"Por favor, para executar esta rotina, utilize o Atualizador para criar o campo GGQ_SITLOT."###"Aten็ใo"###"Valida็ใo de Campos"
  Return(.F.)
 EndIf 
 
 If FS_FilM02()                            
 
  aAdd(aCposMB, { "GGP_IDMARK",, "", "" })
  aAdd(aCposMB, { HS_CfgSx3("GGP_UNICOL")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_UNICOL")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_UNICOL")[SX3->(FieldPos("X3_PICTURE"))] })
  aAdd(aCposMB, { HS_CfgSx3("GGP_REGGER")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_REGGER")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_REGGER")[SX3->(FieldPos("X3_PICTURE"))] })
  aAdd(aCposMB, { HS_CfgSx3("GGP_REGATE")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_REGATE")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_REGATE")[SX3->(FieldPos("X3_PICTURE"))] })
  aAdd(aCposMB, { HS_CfgSx3("GGP_CDAMOT")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_CDAMOT")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_CDAMOT")[SX3->(FieldPos("X3_PICTURE"))] })
  aAdd(aCposMB, { HS_CfgSx3("GGP_CDITEM")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_CDITEM")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_CDITEM")[SX3->(FieldPos("X3_PICTURE"))] })
  aAdd(aCposMB, { HS_CfgSx3("GGP_CDPROT")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GGP_CDPROT")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GGP_CDPROT")[SX3->(FieldPos("X3_PICTURE"))] })  

  DbSelectArea("SX3")
  DbSetOrder(1) //X3_ARQUIVO + X3_ORDEM
  DbSeek("GGP")
  While !Eof() .And. SX3->X3_ARQUIVO == "GGP"
	  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" .And. SX3->X3_CONTEXT <> "V" .And. ;
		  aScan(aCposMB, {| aVet | SX3->X3_CAMPO == aVet[1]}) == 0
	  	aAdd(aCposMB, { SX3->X3_CAMPO,, SX3->X3_TITULO, SX3->X3_PICTURE })
	  EndIf	
	  DbSkip()
  End
  
  MarkBrowse("GGP", "GGP_IDMARK",, aCposMB, .F., GetMark(), "HS_M02MBA('GGP', 'GGP_CDAMOT', @__aMarkBrow, cFilM02)",,,,, {|| oMB := GetMarkBrow(), oMB:bMark := {|| HS_M02MBU("GGP_IDMARK", "GGP_CDAMOT", @__aMarkBrow)}}, cFilM02, .T., aCor)
  
 EndIf 
 
 SetKey(VK_F12, bKeyF12)
 
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_MntM02 บ Autor ณ Patricia Queiroz   บ Data ณ  25/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tratamento das funcoes                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
                                                                            */
Function HS_MntM02(cAliasM02, nRegM02, nOpcM02)   

 Local nOpcA  := 0
 Local aSize  := {}, aObjects := {}, aInfo := {}, aPObjs := {}, aPGGs := {}
 Local nGGOpc	:= GD_DELETE
 Local aCGGP := {}, aHGGP := {}                
 Local nOpcLote := 0 

 Private nOpcCol  := nOpcM02
 Private aTela 		 := {}
 Private aGets    := {}
 Private aHeader  := {}
 Private aCols    := {}
 Private oGGQ, oGGP
 Private nUGGP := 0
 Private nGGPCODBAR := 0, nGGPCDTIPA := 0, nGGPDSTIPA := 0
 Private cCamposN := "", cCampos := ""
 
 
 If nOpcM02 <> 2
  DEFINE MSDIALOG oDlgLote TITLE STR0005 + " - " + STR0027 FROM 000, 000 TO 070, 400  OF oMainWnd PIXEL //"Amostras###Lote" 
 
   @ 018, 003 Say OemToAnsi(STR0028) Size 075, 009 OF oDlgLote PIXEL COLOR CLR_BLACK //"Informe o Lote :"
   @ 016, 045 MSGet oLote Var cLote Valid FS_VldLote(cLote,, nOpcM02) Size 020, 009 OF oDlgLote PIXEL COLOR CLR_BLACK 

  ACTIVATE MSDIALOG oDlgLote CENTERED ON INIT EnchoiceBar(oDlgLote, {|| nOpcLote := 1, oDlgLote:End()}, {|| nOpcLote := 0, oDlgLote:End()})
 EndIf 
 
 RegToMemory("GGQ", nOpcM02 == 4) 
 nOpcA := 0
 
 If nOpcM02 <> 2
  M->GGQ_CDPROT := cLote
 EndIf 
 
 If nOpcLote == 1 .Or. nOpcM02 == 2
  cCamposN := "GGP_CDCOLE/GGP_DATEMI/GGP_USUEMI/GGP_CDSITA/GGP_CDPROT/GGP_CDAMOT/GGP_REGATE/GGP_CDMOTI/GGP_DSMOTI/GGP_NOME  /GGP_DATATE/GGP_CDITEM"
  cCamposN += "GGP_REGGER/GGP_UNICOL" 
  cCampos  := "GGP_CODBAR/GGP_CDTIPA/GGP_DSTIPA" 
 
  HS_BDados("GGP", @aHGGP, @aCGGP, @nUGGP, 1,, IIF(nOpcM02 == 4, "GGP->GGP_CDPROT == '" + cLote + "'", Nil),,, cCampos,, cCamposN, .F.)
  nGGPCODBAR := aScan(aHGGP, {| aVet | aVet[2] == "GGP_CODBAR"})
  nGGPCDTIPA := aScan(aHGGP, {| aVet | aVet[2] == "GGP_CDTIPA"})
  nGGPDSTIPA := aScan(aHGGP, {| aVet | aVet[2] == "GGP_DSTIPA"})    
  
  aSize := MsAdvSize(.T.)
  aObjects := {}
  AAdd(aObjects, {100, 050, .T., .T.})
  AAdd(aObjects, {100, 050, .T., .T.})

  aInfo  := {aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0}
  aPObjs := MsObjSize(aInfo, aObjects, .T.) 
  
  DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0005) From aSize[7], 0 To aSize[6], aSize[5]	PIXEL Of oMainWnd  //"Amostras"
                                
   oGGQ := MsMGet():New("GGQ", nRegM02, nOpcM02,,,,, {aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]},,,,,, oDlg)
   oGGQ:oBox:align := CONTROL_ALIGN_ALLCLIENT
  
   oGGP := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2],aPObjs[2, 3], aPObjs[2, 4], nGGOpc,,,,,,,,,,, aHGGP, aCGGP)
   oGGP:oBrowse:Align := CONTROL_ALIGN_BOTTOM
   
   If nOpcM02 == 5
    oGGP:aCols[oGGP:nAt, nGGPDSTIPA] := ""
    oGGP:oBrowse:Refresh()
   EndIf
    
   FS_AdiItem(oGGP)
   FS_VldUsu(nOpcM02)   
     
  ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, IIF(FS_GrvM02(nOpcM02, , oGGP), oDlg:End(), nOpcA == 0)}, ;
                                                    {|| nOpcA := 0, oDlg:End()}) 
 EndIf                                                    
  
 If nOpcA == 1 .And. aRotina[nOpcM02, 4] <> 2
  HSPAHR13(cCODPROT)     
 EndIf
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_MntLote บ Autor ณ Patricia Queiroz   บ Data ณ  05/01/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta a tela de lote para lan็ar as amostras.              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
                                                                            */
Function HS_MntLote(cAliasML, nRegML, nOpcML)

 Local nOpcA    := 0
 Local aSize    := {}, aObjects := {}, aInfo := {}, aPObjs := {}, aPGGs := {}
 Local nGGOpc	  := GD_DELETE
 Local aCGGP    := {}, aHGGP := {}
 Local oLote, oDlgLote  
 Local nOpcLote := 0  

 Private aTela 		 := {}
 Private aGets    := {}
 Private aHeader  := {}
 Private aCols    := {}
 Private oGGP, oDlgS
 Private nUGGP := 0
 Private nGGPCODBAR := 0, nGGPCDTIPA := 0, nGGPDSTIPA := 0
 Private cCamposN := "", cCampos := ""
 Private cCodBar  := Space(8)
 
 nOpcA := 0 
 
 If nOpcML == 2
  DEFINE MSDIALOG oDlgLote TITLE STR0005 + " - " + STR0027 FROM 000, 000 TO 070, 400  OF oMainWnd PIXEL //"Amostras###Lote"
 
   @ 018, 003 Say OemToAnsi(STR0028) Size 075, 009 OF oDlgLote PIXEL COLOR CLR_BLACK //"Informe o Lote :"
   @ 016, 045 MSGet oLote Var cLote Valid FS_VldLote(cLote, nOpcML,) Size 020, 009 OF oDlgLote PIXEL COLOR CLR_BLACK 

  ACTIVATE MSDIALOG oDlgLote CENTERED ON INIT EnchoiceBar(oDlgLote, {|| nOpcLote := 1, oDlgLote:End()}, {|| nOpcLote := 0, oDlgLote:End()})
 EndIf 
 
 If nOpcLote == 1 .Or. nOpcML == 1
  cCamposN := "GGP_CDCOLE/GGP_DATEMI/GGP_USUEMI/GGP_CDSITA/GGP_CDPROT/GGP_CDAMOT/GGP_REGATE/GGP_CDMOTI/GGP_DSMOTI/GGP_NOME  /GGP_DATATE/GGP_CDITEM"
  cCamposN += "GGP_REGGER/GGP_UNICOL" 
  cCampos  := "GGP_CODBAR/GGP_CDTIPA/GGP_DSTIPA" 
 
  HS_BDados("GGP", @aHGGP, @aCGGP, @nUGGP, 1,, IIF(nOpcML == 2, "GGP->GGP_CDPROT == '" + cLote + "'", Nil),,, cCampos,, cCamposN, .F.)
  nGGPCODBAR := aScan(aHGGP, {| aVet | aVet[2] == "GGP_CODBAR"})
  nGGPCDTIPA := aScan(aHGGP, {| aVet | aVet[2] == "GGP_CDTIPA"})
  nGGPDSTIPA := aScan(aHGGP, {| aVet | aVet[2] == "GGP_DSTIPA"})

  aSize := MsAdvSize(.T.)
  aObjects := {}
  AAdd(aObjects, {100, 050, .T., .T.})
  AAdd(aObjects, {100, 050, .T., .T.})

  aInfo  := {aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0}
  aPObjs := MsObjSize(aInfo, aObjects, .T.) 

  DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0005) From aSize[7], 0 To aSize[6], aSize[5]	PIXEL Of oMainWnd  //"Amostras"
   @ 15, 005 SAY OemToAnsi(STR0029) OF oDlgS PIXEL COLOR CLR_BLUE //"Cod. Barra"
   @ 15, 035 MSGET oCodBar VAR cCodBar Valid FS_VldML() SIZE 060, 4 OF oDlgS PIXEL COLOR CLR_BLACK
  
   oGGP := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2],aPObjs[2, 3], aPObjs[2, 4], nGGOpc,,,,,,,,,,, aHGGP, aCGGP)
   oGGP:oBrowse:Align := CONTROL_ALIGN_BOTTOM
   
   FS_AdiItem(oGGP)

  ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, IIF(FS_GrvM02(, nOpcML, oGGP), oDlg:End(), nOpcA == 0)}, ;
                                                    {|| nOpcA := 0, oDlg:End()})
 EndIf                                                     
                                                    

 If nOpcA == 1 
  While __lSx8
   ConfirmSx8()
  EndDo  
 Else
  While __lSx8
   RollBackSx8()
  EndDo
 EndIf    
                                                                       
Return(Nil)                                                                            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvM02 บAutor  ณPatricia Queiroz    บ Data ณ  26/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณTrava tabela para Inclusao, Alteracao e Exclusao.           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_GrvM02(nOpcM02, nOpcML, oGGP)

Local nFor := 0
Local lRet := .T.

Default nOpcM02 := 0
Default nOpcML  := 0

If (lRet := Obrigatorio(aGets, aTela) .And. FS_VldGrv())

 Begin Transaction  
  If nOpcM02 == 4 .Or. nOpcM02 == 5 .Or. nOpcML == 1 .Or. nOpcML == 2//Opcao Saida ou Recebimento ou Gerar Lote
	   cCODPROT := IIF(nOpcML == 1, GetSXENum("GGQ", "GGQ_CDPROT",, 1), cLote)
   For nFor := 1 To Len(oGGP:aCols)
    DbSelectArea("GGP")
    DbSetOrder(1) // GGP_FILIAL + GGP_CDAMOT + GGP_CDSITA
    If DbSeek(xFilial("GGP") + SubStr(oGGP:aCols[nFor, nGGPCODBAR], 1, 6))
     RecLock("GGP", .F.)
      GGP->GGP_CDPROT := cCODPROT
      GGP->GGP_CDSITA := IIF(nOpcML == 1 .Or. nOpcML == 2, "5", IIF(nOpcM02 == 4, "1", "2"))     
     MsUnLock() 
    EndIf
   Next() 
  EndIf

  RecLock("GGQ", nOpcML == 1)
   HS_GrvCpo("GGQ")
   GGQ->GGQ_CDPROT := cCODPROT
   If nOpcML == 1 .Or. nOpcM02 == 4 .Or. nOpcM02 == 5 
    GGQ->GGQ_SITLOT := IIF(nOpcML == 1, "0", IIF(nOpcM02 == 4, "1", "2"))
   EndIf
  MsUnlock()	   
  
  If nOpcML == 1
   HS_MsgInf(STR0030 + cCODPROT, STR0007, STR0031)//"O n๚mero do lote gerado ้ "###"Aten็ใo"###"Gera็ใo de Lote"   
  EndIf
  
 End Transaction  
EndIf 

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldM02 บAutor  ณPatricia Queiroz    บ Data ณ  26/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValidacao lanca o codigo do tipo de amostra e a descricao   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_VldM02()

Local aArea := GetArea()
Local lRet  := .T.
Local aVet  := {}
Local nPos  := 0

If ReadVar() == "M->GGQ_CODBAR"
 If !Empty(M->GGQ_CODBAR)
  If !(lRet := (aScan(oGGP:aCols, {|aVet| aVet[nGGPCODBAR] == M->GGQ_CODBAR}) == 0 ))
   HS_MsgInf(STR0009, STR0007, STR0010)  //"Esta amostra jแ foi adicionada para a saํda."###"Aten็ใo"###"Valida็ใo de Amostras"
  ElseIf !(lRet := (HS_SeekRet("GGP", "SubStr(M->GGQ_CODBAR, 1, 6)", 1, .F.)))
   HS_MsgInf(STR0011, STR0007, STR0010) //"Esta amostra nใo existe."###"Aten็ใo"###"Valida็ใo de Amostras"
  ElseIf nOpcCol == 4 .And. !(lRet := GGP->GGP_CDSITA == "0") 
   HS_MsgInf(STR0019, STR0007, STR0010) //"Nใo ้ permitida a saํda desta amostra, pois nใo se encontra Coletada."###"Aten็ใo"###"Valida็ใo de Amostras"
  ElseIf nOpcCol == 5 .And. !(lRet := GGP->GGP_CDSITA == "1") 
   HS_MsgInf(STR0020, STR0007, STR0010) //"Nใo ้ permitido o recebimento desta amostra, pois nใo se encontra Em Trโnsito."###"Aten็ใo"###"Valida็ใo de Amostras"
  ElseIf nOpcCol == 5 .And. !(lRet := HS_IniPadr("GGP", 1, SubStr(M->GGQ_CODBAR, 1, 6), "GGP_CDPROT", .F.) == M->GGQ_CDPROT)
   HS_MsgInf(STR0021, STR0007, STR0010) //"Nใo ้ permitido o lan็amento de amostras com protocolo diferente."###"Aten็ใo"###"Valida็ใo de Amostras"
  ElseIf !Empty(oGGP:aCols[oGGP:nAt, nGGPCODBAR])
   oGGP:AddLine(.F., .F.)                    
   oGGP:lNewLine := .F.
   nPos := Len(oGGP:aCols)
  Else
   nPos := oGGP:nAt
  EndIf
  If lRet
   oGGP:aCols[nPos, nGGPCODBAR] := M->GGQ_CODBAR
   oGGP:aCols[nPos, nGGPCDTIPA] := HS_IniPadr("GGP", 1, SubStr(M->GGQ_CODBAR, 1, 6), "GGP_CDTIPA",, .F.)
   oGGP:aCols[nPos, nGGPDSTIPA] := HS_IniPadr("GGG", 1, GGP->GGP_CDTIPA, "GGG_DSTIPA",, .F.)
  EndIf
   oGGP:oBrowse:Refresh()
  
  M->GGQ_CODBAR := Space(Len(M->GGQ_CODBAR))
  oGGQ:AENTRYCTRLS[aScan(oGGQ:aGets, {| aVet | "GGQ_CODBAR" 				$ aVet})]:SetFocus()
  lRet := .T.   
  
 EndIf 
EndIf 

 RestArea(aArea)

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldML บAutor  ณPatricia Queiroz    บ Data ณ  08/01/07    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida as amostras lan็adas no lote.                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VldML()

Local aArea := GetArea()
Local lRet  := .T.
Local aVet  := {}
Local nPos  := 0

If !Empty(cCodBar)
 If !(lRet := (aScan(oGGP:aCols, {|aVet| aVet[nGGPCODBAR] == cCodBar}) == 0 ))
  HS_MsgInf(STR0009, STR0007, STR0010)  //"Esta amostra jแ foi adicionada para a saํda."###"Aten็ใo"###"Valida็ใo de Amostras"
 ElseIf !(lRet := (HS_SeekRet("GGP", "cCodBar", 1, .F.)))
  HS_MsgInf(STR0011, STR0007, STR0010) //"Esta amostra nใo existe."###"Aten็ใo"###"Valida็ใo de Amostras"
 ElseIf !(lRet := GGP->GGP_CDSITA == "0") 
  HS_MsgInf(STR0032, STR0007, STR0010) //"Nใo ้ permitido o lan็amento desta amostra, pois nใo se encontra Coletada."###"Aten็ใo"###"Valida็ใo de Amostras"
 ElseIf !Empty(oGGP:aCols[oGGP:nAt, nGGPCODBAR])
  oGGP:AddLine(.F., .F.)                    
  oGGP:lNewLine := .F.
  nPos := Len(oGGP:aCols)
 Else
  nPos := oGGP:nAt
 EndIf
 If lRet
  oGGP:aCols[nPos, nGGPCODBAR] := cCodBar
  oGGP:aCols[nPos, nGGPCDTIPA] := HS_IniPadr("GGP", 1, cCodBar, "GGP_CDTIPA",, .F.)
  oGGP:aCols[nPos, nGGPDSTIPA] := HS_IniPadr("GGG", 1, GGP->GGP_CDTIPA, "GGG_DSTIPA",, .F.)
 EndIf
  oGGP:oBrowse:Refresh()
 
  cCodBar := Space(Len(GGP->GGP_CDPROT))
  oCodBar:SetFocus()
  lRet := .T.     
EndIf 

RestArea(aArea)

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldGrv บAutor  ณPatricia Queiroz    บ Data ณ  27/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณValidacao os dados para gravacao                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FS_VldGrv()

Local nFor  := 0
Local lRet  := .F.  

If Len(oGGP:aCols) == 1 .And. Empty(oGGp:aCols[1, nGGPCODBAR])
 HS_MsgInf(STR0006, STR0007, STR0008) //"Nใo hแ amostras para saํda. Cancele a saํda ou inclua novas amostras."###"Aten็ใo"###"Valida็ใo de Saํda de Amostras"
Else
 For nFor := 1 To Len(oGGP:aCols)
  If lRet := !oGGP:aCols[nFor, nUGGP + 1]
   Exit
  Else
   Loop
  EndIf
 Next() 
EndIf   

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_LegM01 บAutor  ณPatricia Queiroz    บ Data ณ  25/10/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณMonta Legenda                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_LegM02()

BrwLegenda(STR0005, STR0004, {{'BR_AMARELO'  , STR0012} ,; //Amostras###"Legenda"###"Coletada"
                              {'BR_AZUL'    , STR0013} ,;  //"Em Trโnsito"
                              {'BR_CINZA'   ,	STR0014} ,;  //"Em Anแlise"
                              {'BR_VERMELHO',	STR0015} ,;	 //"Descartada"
                              {'BR_VERDE'   ,	STR0016} ,;  //"Liberada"
                              {'BR_LARANJA' ,	STR0027}})   //"Lote"
Return(.T.)                                                            




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M02MBA บAutor  ณPatricia Queiroz    บ Data ณ  16/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณMarca todos os campos                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function HS_M02MBA(cAliasM02, cCpos, aMBrow, cCondSql, lDesmarca)

 Local cSql  := "", cIndexKey := (cAliasM02)->(IndexKey()), cCposSql := cCpos, cCposTmp := cIndexKey
 Local aArea := GetArea(), nPCpo := 0

 Default cCondSql := PrefixoCpo(cAliasM02) + "_FILIAL = '" + xFilial(cAliasM02) + "' AND D_E_L_E_T_ <> '*'"
 Default lDesmarca := ThisInv()

 CursorWait()

 NewMark()
 
 SetInvert(!lDesmarca)
        
 If !lDesmarca
  aMBrow := {}            
  
  cCposSql := cCpos
  
  While !Empty(cCposTmp)         
   nPCpo := At("+", cCposTmp)    
   nPCpo := IIf(nPCpo > 0, nPCpo, Len(cCposTmp) + 1)
   If !(SubStr(cCposTmp, 1, nPCpo - 1) $ cCposSql)
    cCposSql += ", " + SubStr(cCposTmp, 1, nPCpo - 1)
   EndIf                                  
   
   cCposTmp := SubStr(cCposTmp, nPCpo + 1)
  End
  
  cSql := "SELECT " + cCposSql + " FROM " + RetSqlName("GGP") + " WHERE " + cCondSql
  cSql += " ORDER BY " + SqlOrder((cAliasM02)->(IndexKey()))
  
  cCpos := StrTran(cCpos, cAliasM02 + "_", "QRYMRK->" + cAliasM02 + "_")
  cCpos := StrTran(cCpos, ",", "+")
  
  cIndexKey := StrTran(cIndexKey, cAliasM02 + "_", "QRYMRK->" + cAliasM02 + "_")
  
  TCQUERY cSql NEW ALIAS "QRYMRK"
  
  While !Eof()                                        
   aAdd(aMBrow, {&(cCpos), &(cIndexKey)})
     
   DbSkip()
  End
  
  DbCloseArea()
 Else
  aMBrow := {}
 EndIf 
  
 CursorArrow()        
 
 RestArea(aArea)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M02MBU บAutor  ณPatricia Queiroz    บ Data ณ  16/11/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณMarca apenas um registro                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                     
Function HS_M02MBU(cCpoMrk, cCposChv, aMBrow)
 Local nPMark := 0
 
 IF IsMark(cCpoMrk, ThisMark(), ThisInv())
  aAdd(aMBrow, {&(cCposChv), &(indexkey())})
 ElseIf (nPMark := aScan(aMBrow, {| aVet | aVet[1] == &(cCposChv)})) > 0
  aDel(aMBrow, nPMark)
  aSize(aMBrow, Len(aMBrow) - 1)
 EndIf
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_EtqM02  บAutor  ณPatricia Queiroz    บ Data ณ  16/11/06  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณImprimi as etiquetas de acordo com as amostras selecionadas.บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                     
Function HS_EtqM02()

 Local aArea    := GetArea()
 Local cCodEtq  := ""
 Local cCodTipa := ""
 Local cCodBar  := ""
 
 If !Empty(__aMarkBrow)
  aSort(__aMarkBrow,,, {|x,y| x[1] < y[1]})
 
  cCodBar := __aMarkBrow[1, 1]
 
  cCodTipa := HS_IniPadr("GGP", 1, cCodBar, "GGP_CDTIPA",, .F.)
  If Empty(cCodEtq  := HS_IniPadr("GGG", 1, cCodTipa, "GGG_CDETIQ",, .F.))
   HS_MsgInf(STR0023, STR0007, STR0010)//"Nใo hแ etiquetas para as amostras."###"Aten็ใo"###"Valida็ใo de Amostras"
   Return(.F.)
  EndIf 
  HSPAHR71(AllTrim(cCodEtq), { 1, __aMarkBrow[1, 1], __aMarkBrow[Len(__aMarkBrow), 1]})
 Else
  HS_MsgInf(STR0022, STR0007, STR0010) //"Nใo hแ amostras selecionadas."###"Aten็ใo"###"Valida็ใo de Amostras"
  Return(.F.)
 EndIf 

 RestArea(aArea)
 
Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_FilM02  บAutor  ณPatricia Queiroz    บ Data ณ  05/01/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณFuncao para filtrar as amostras.                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/     
Static Function FS_FilM02()

 Local lRet    := .F.
 Local oDlgPar
 Local nOpcPar := 0, nAtSit := 0
 Local cLocCol := Space(Len(GCS->GCS_CODLOC)), dDatIni := CTOD("  /  /  "), dDatFin := CTOD("  /  /  "), cLote := Space(Len(GGP->GGP_CDPROT)), cSitA := "5"
 Local oLocCol, oDatIni, oDatFin, oLote, oSitA
 Local aSitA   := {STR0033, STR0034, STR0035, STR0036, STR0037, STR0038, STR0039} //"0-Coletada"###"1-Em Transito"###"2-Em Analise"###"3-Descartada"###"4-Liberada"###"5-Lote"###"6-Todos"

 
 DEFINE MSDIALOG oDlgPar TITLE STR0005 + " - " + STR0040 FROM 000, 000 TO 170, 390 OF oMainWnd PIXEL //"Amostra"###"Parโmetros"
 
  @ 018, 003 Say OemToAnsi(STR0041) Size 075, 009 OF oDlgPar PIXEL COLOR CLR_BLACK  //"Setor Coleta :"
  @ 016, 045 MSGet oLocCol var cLocCol Size 020, 009 OF oDlgPar F3 "GCS" PIXEL COLOR CLR_BLACK
 
  @ 032, 003 Say OemToAnsi(STR0042) Size 075, 009 OF oDlgPar PIXEL COLOR CLR_BLACK //"Data Inicial :"
  @ 030, 045 MSGet oDatIni var dDatIni Size 040, 009 OF oDlgPar PIXEL COLOR CLR_BLACK
  
  @ 046, 003 Say OemToAnsi(STR0043) Size 075, 009 OF oDlgPar PIXEL COLOR CLR_BLACK //"Data Final :"
  @ 044, 045 MSGet oDatFin var dDatFin Size 040, 009 OF oDlgPar PIXEL COLOR CLR_BLACK  
  
  @ 060, 003 Say OemToAnsi(STR0044) Size 075, 009 OF oDlgPar PIXEL COLOR CLR_BLACK //"Lote :"
  @ 058, 045 MSGet oLote VAR cLote Size 050, 009 OF oDlgPar PIXEL COLOR CLR_BLACK  
  
  @ 072, 003 Say OemToAnsi(STR0045) Size 075, 009 OF oDlgPar PIXEL COLOR CLR_BLACK //"Situa็ใo :"
  @ 070, 045 MsComboBox oSitA VAR cSitA Size 050, 009 ITEMS aSitA OF oDlgPar PIXEL
  oSitA:nAt := 7 // Todos
  
 ACTIVATE MSDIALOG oDlgPar CENTERED ON INIT EnchoiceBar(oDlgPar, {|| nOpcPar := 1, nAtSit := oSitA:nAt, oDlgPar:End()}, {|| nOpcPar := 0, oDlgPar:End()})
 
 If nOpcPar == 1
   
  lRet := .T.
  
  If SubStr(cSitA, 1, 1) == "0"
   cSQL := " GGP_CDSITA = '0' " 
  ElseIf SubStr(cSitA, 1, 1) == "1"
   cSQL := " GGP_CDSITA = '1' "    
  ElseIf SubStr(cSitA, 1, 1) == "2"
   cSQL := " GGP_CDSITA = '2' "       
  ElseIf SubStr(cSitA, 1, 1) == "3"
   cSQL := " GGP_CDSITA = '3' "       
  ElseIf SubStr(cSitA, 1, 1) == "4"
   cSQL := " GGP_CDSITA = '4' "       
  ElseIf SubStr(cSitA, 1, 1) == "5"
   cSQL := " GGP_CDSITA = '5' "       
  ElseIf SubStr(cSitA, 1, 1) == "6"
   cSQL := " GGP_CDSITA IN ('0','1','2','3','4','5') "       
  EndIf
  
  cFilM02 := "GGP_FILIAL = '" + xFilial("GGP") + "' AND D_E_L_E_T_ <> '*' " +;
             "AND GGP_CDPROT = '" + cLote + "' AND " + cSQL + " " +;
             "AND GGP_CDCOLE IN (SELECT GGO_CDCOLE FROM " + RetSqlname("GGO") + " GGO " +;
                                    "WHERE GGO_FILIAL = '" + xFilial("GGO") + "' AND GGO.D_E_L_E_T_ <> '*' " +;
                                    "AND GGO_CDCOLE = GGP_CDCOLE " +;
                                    "AND GGO_DATINI BETWEEN '" + DTOS(dDatIni) + "' AND '" + DTOS(dDatFin) + "' " +;
                                    "AND GGO_UNICOL = '" + cLocCol + "')"  
  
 EndIf
 
Return(lRet)
            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldLote บAutor  ณPatricia Queiroz    บ Data ณ  08/01/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se o lote informado existe.                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VldLote(cLote, nOpcML, nOpcM02)

 Local aArea := GetArea()
 Local lRet  := .T. 
 Local cSql  := ""
 
 Default nOpcM02 := 0
 Default nOpcML  := 0
 
 cSql := "SELECT COUNT(*) NTOTAL "
 cSql += "FROM " + RetSqlName("GGP") + " GGP "
 cSql += "WHERE GGP.GGP_FILIAL = '" + xFilial("GGP") + "' AND GGP.D_E_L_E_T_ <> '*' "
 cSql += "AND GGP.GGP_CDPROT = '" + cLote + "'"
 
 cSQL := ChangeQuery(cSQL)
 TCQUERY cSQL NEW ALIAS "QRY"
 
 DbSelectArea("QRY")
 If QRY->NTOTAL == 0
  HS_MsgInf(STR0046, STR0007, STR0047) //"Este lote nใo existe."###"Aten็ใo"###"Valida็ใo de Lote"
  lRet := .F.
 EndIf 
 
 If lRet 
  If !(lRet := HS_IniPadr("GGQ", 1, cLote, "GGQ_SITLOT", .F.) <> "2")  
   HS_MsgInf(STR0048, STR0007, STR0047)//"Este lote nใo pode ser utilizado, pois estแ encerrado."###"Aten็ใo"###"Valida็ใo de Lote"
  ElseIf (nOpcML == 2 .Or. nOpcM02 == 4) .And. !(lRet := HS_IniPadr("GGQ", 1, cLote, "GGQ_SITLOT", .F.) == "0")
   HS_MsgInf(STR0049, STR0007, STR0047) //"Este lote nใo pode ser utilizado, pois nใo estแ Liberado."###"Aten็ใo"###"Valida็ใo de Lote"
  ElseIf  nOpcM02 == 5 .And. !(lRet := HS_IniPadr("GGQ", 1, cLote, "GGQ_SITLOT", .F.) == "1")  
   HS_MsgInf(STR0050, STR0007, STR0047)//"Este lote nใo pode ser utilizado, pois nใo foi efetuada a saํda."###"Aten็ใo"###"Valida็ใo de Lote"
  EndIf 
 EndIf
 
 DbCloseArea()

 RestArea(aArea)

Return(lRet)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_AdiItem บAutor  ณPatricia Queiroz    บ Data ณ  08/01/07  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Adiciona o item ao codigo da amostra.                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_AdiItem(oGGP)
 
 Local aArea := GetArea()
 Local nFor  := 0
 
 For nFor := 1 To Len(oGGP:aCols)
  oGGP:aCols[nFor, nGGPCODBAR] := AllTrim(oGGP:aCols[nFor, nGGPCODBAR]) + HS_IniPadr("GGP", 1, AllTrim(oGGP:aCols[nFor, nGGPCODBAR]), "GGP_CDITEM",, .F.)
 Next
                                                                        
 oGGP:oBrowse:Refresh() 
 RestArea(aArea) 

Return(Nil)
                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_VldUsu บAutor  ณPatricia Queiroz    บ Data ณ  09/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida o usuario adicionado para o protocolo de saํda e    บฑฑ
ฑฑ             recebimento.                                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FS_VldUsu(nOpc)

 Local aArea := GetArea()
 
 If nOpc == 4  
  M->GGQ_RESLIB := SubStr(cUsuario, 7, 15) 
 ElseIf nOpc == 5
  M->GGQ_RESREC := SubStr(cUsuario, 7, 15)   
 EndIf
 
 RestArea(aArea) 

Return(Nil)
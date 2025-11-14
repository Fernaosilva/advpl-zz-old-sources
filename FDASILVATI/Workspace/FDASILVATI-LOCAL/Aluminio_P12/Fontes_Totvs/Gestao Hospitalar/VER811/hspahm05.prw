#INCLUDE "HSPAHM05.ch"
#include "protheus.CH" 
#include "TopConn.ch"

Function HSPAHM05()                        
 Local aCores := {{"GAI->GAI_FLGATE == '0' .And. GAI->GAI_URGENC == '0'", 'BR_VERDE'  },;
                  {"GAI->GAI_FLGATE == '1'                             ", 'BR_AMARELO'},;
                  {"GAI->GAI_FLGATE == '2'                             ", 'BR_VERMELHO'},;
                  {"GAI->GAI_FLGATE == '3'                             ", 'BR_MARRON'},; 
                  {"GAI->GAI_FLGATE == '4'                             ", 'BR_CINZA'},; 
                  {"GAI->GAI_FLGATE == '0' .And. GAI->GAI_URGENC == '1'", 'BR_PRETO'}}   
                  
 Private cCadastro := STR0001 //"Atendimento de solicita็oes Mat/Med"
 
 Private aRotina := {{OemtoAnsi(STR0002), "axPesqui" , 0, 1}, ; //1 "Pesquisar"
                     {OemToAnsi(STR0003), "HS_AteM05", 0, 2}, ; //2 "Visualizar"
                   	 {OemToAnsi(STR0004), "HS_AteM05", 0, 3}, ; //3 "Solicitar"
                   	 {OemToAnsi(STR0005), "HS_AteM05", 0, 4}, ; //4 "Atender"
                   	 {OemToAnsi(STR0040), "HS_AteM05", 0, 4}, ; //5 "Dev. por Solic."
                   	 {OemToAnsi(STR0041), "HS_AteM05", 0, 4}, ; //6 "Dev. por Atend."  
                   	 {OemToAnsi(STR0045), "HS_TraM05", 0, 4},;  //7 "Transferencia"
             	       {OemtoAnsi(STR0036), "HS_RelM05", 0, 3}, ; //8 "Reimpressao"
              	      {OemtoAnsi(STR0033), "HS_FicM05", 0, 3}, ; //9 "Docs/Relat."
             	       {OemtoAnsi(STR0007), "HS_LegM05", 0, 1}}   //10 "Legenda"

 Private cFilM05     := "", lFilGM1 := .T. //Utilizada para filtro e consistencia de SETOR/USUARIO
 Private cGcsTipLoc  := ""  
 Private cG1RTipo    := "014"
 Private cCodLoc_Far := ""
 Private cCodArmFar  := ""
 Private dDatSol_De  := ""
 Private dDatSol_Ate := ""
 Private lVldSet     := .F.
 DbSelectArea("GAI")
 DbSetOrder(1)                              

 If FS_FilM05("HSPM5B", .F.)
  cCodArmFar := HS_IniPadr("GCS", 1, cCodLoc_Far, "GCS_ARMSET",, .F.)
  SetKey(VK_F12, {|| FS_FilM05("HSPM5B", .T.) })            
  mBrowse(06, 01, 22, 75, "GAI",,,,,, aCores,,,,,,,,cFilM05)
 Endif 
 
 SetKey(VK_F12)
Return(Nil)            	
              
Function HS_AteM05(cAliasM05, nRegM05, nOpcM05)
 Local bKeyF4, bKeyF5
 Local aSize := {}, aObjects := {}, aInfo := {}, aPObjs := {}
 Local aCpos := {}, aCposAlt := IIF(nOpcM05 == 6, {"GCY_QATEND", "GCY_CBMATM", "GCY_CBLOTE"},{"GAI_USUDIS", "GAI_USUCON", "GAI_QATEND", "GAI_CBMATM", "GAI_CBLOTE"})
 Local oDlgM05, nOpcDlg := 0, aHGaj := {}, aCGaj := {}, cCpoNao := "", aCpoIni := {}
 Local cGbdNumDev := "", nGDOpc := IIf(nOpcM05 == 3, GD_UPDATE+GD_DELETE, IIF(nOpcM05 == 5 .Or. nOpcM05 == 6, GD_UPDATE, 0))
 Local aMLocksSb2 := {}, aMLocksSb3 := {}, aMLocksSb8 := {}, cCodPMov := "", nItens := 0
 Local cSolici    := ""
 Private oEnchoice
 Private cAlias := IIF(nOpcM05 == 6, "GCY", "GAI")
 Private aTela := {}, aGets := {}, cPerg1 := "HSPM05"
 Private nUGaj := 0, oGDGaj, oGDMM, aMatClone := {}
 Private dHSDataLD := dDataBase
 Private nGajIteSol := 0, nGajQAtend := 0, nGajQtdSol := 0, nGajProSol := 0, nGajDesPro := 0, nGajQtdAte := 0
 Private nGajCodJus := 0, nGajJustif := 0, nGajCodKit := 0, nGajDesKit := 0, nGajLoteFo := 0, nGajLoteCt := 0
 Private nGajNumLot := 0, nGajDtVali := 0, nGajProAlt := 0, nGajDPrAlt := 0, nGajQDevol := 0, nGajQtdDev := 0
 Private nGajCbMatm := 0
 Private aHMM := {}, aCMM := {}, nUMM := 0
 Private nMMCodDes  := 0, nMMQtdDes  := 0, nMMQDevol := 0, nMMSeqDes := 0, nMMIteSol := 0, nMMProAlt := 0
 Private nMMNumLot := 0, nMMLoteCt := 0, nMMDtVali := 0, nMMSolici := 0, nMMDatDes := 0, nMMHordes := 0 
 Private cLctCodLoc := Space(Len(GCS->GCS_CODLOC))
	Private nHdlPrv 			// Endereco do arquivo de contra prova dos lanctos cont.
	Private lCriaHeader := .T.	// Para criar o header do arquivo Contra Prova
	Private cLoteEst 			// Numero do lote para lancamentos do estoque
 Private nTotal := 0 	// Total dos lancamentos contabeis
	Private cArquivo		// Nome do arquivo contra prova
	                         
 Private lMV_ProdAlt := GetMV("MV_PRODALT")
 Private __fVMatMed  := "HS_M05VMM(M->GAJ_PROSOL, " + AllTrim(Str(nOpcM05)) + ")"     
 Private __cProAlt   := ""
 Private __aProMov   := "HS_M05VPRO(IIF('"+ AllTrim(Str(nOpcM05))+ "' <> '6', M->GAI_CBMATM, M->GCY_CBMATM)," + AllTrim(Str(nOpcM05)) + ")"
 Private cCusMed := GetMv("MV_CUSMED"), aRegSD3  := {}      
 
 Private FHS_M05    := CriaVar(cAlias+"_QATEND")
 Private __MMQtdDe  := FHS_M05 
 
 Private __nOpcM05 := aRotina[nOpcM05, 4]
 
 Private __cFCBLote := "HS_M24Lote(SB8->B8_PRODUTO, SB8->B8_SALDO, M->"+cAlias+"_QATEND)"

 Private __cLOTEFO := Space(Len(GAJ->GAJ_LOTEFO))
 Private __cLOTECT := Space(Len(GAJ->GAJ_LOTECT))
 Private __cNUMLOT := Space(Len(GAJ->GAJ_NUMLOT))
 Private __dDTVALI := CriaVar("GAJ_DTVALI")
 Private __lCBLote := .T.
 Private __aRLote   := {{"__cNUMLOT", "SB8->B8_NUMLOTE"}, ;
                        {"__cLOTEFO", "SB8->B8_LOTEFOR"}, ;
                        {"__cLOTECT", "SB8->B8_LOTECTL"}, ;
                        {"__dDTVALI", "SB8->B8_DTVALID"}}
                     

 Private __aRProSel := {{"oGDGaj:aCols[oGDGaj:nAt, nGajNumLot]", "Space(Len(SB8->B8_NUMLOTE))"}, ;
                        {"oGDGaj:aCols[oGDGaj:nAt, nGajLoteFo]", "Space(Len(SB8->B8_LOTEFOR))"}, ;
                        {"oGDGaj:aCols[oGDGaj:nAt, nGajLoteCt]", "Space(Len(SB8->B8_LOTECTL))"}, ;
                        {"oGDGaj:aCols[oGDGaj:nAt, nGajDtVali]", "CToD('')"                   }, ;
                        {"oGDGaj:aCols[oGDGaj:nAt, nGajProAlt]", "GBI->GBI_PRODUT"            }, ;
                        {"oGDGaj:aCols[oGDGaj:nAt, nGajDPrAlt]", "HS_IniPadr('SB1', 1, GBI->GBI_PRODUT, 'B1_DESC',,.F.)"}}
 
 Private dDatMov := ctod("  /  /  ")
 Private cHorMov := ""
 Private __nOpcFar := nOpcM05
 
 If !HS_VldPar(StrTran(aRotina[nOpcM05, 1], "&", ""))
  Return()
 Endif 

If nOpcM05 # 5 .And. nOpcM05 # 6
  bKeyF4 := SetKey(VK_F4, {|| HS_SelLote(oGDGaj:aCols[oGDGaj:nAt, IIf(lMV_ProdAlt .And. !Empty(oGDGaj:aCols[oGDGaj:nAt, nGajProAlt]), nGajProAlt, nGajProSol)], M->GAI_ALMORI, oGDGaj:aCols[oGDGaj:nAt, nGajQAtend])})
  bKeyF5 := SetKey(VK_F5, {|| HS_SelPAlt(oGDGaj:aCols[oGDGaj:nAt, nGajProSol])})
 EndIf

 If     nOpcM05 == 4 .And. (GAI->GAI_FLGATE == "2" .OR. GAI->GAI_FLGATE == "3") // Atendimento de solicita็ใo // Atendimento total
  HS_MsgInf(STR0009, STR0008, STR0001) //"A solicita็ใo selecionada foi totalmente atendida"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"  
  Return(Nil)   
 ElseIf     nOpcM05 == 4 .And. GAI->GAI_FLGATE == "4" // Atendimento Encerrado
  HS_MsgInf(STR0044, STR0008, STR0001) //"A solicitacao selecionada esta encerrada e nao pode ser atendida"###"Atencao"###//"Atendimento de solicita็oes Mat/Med" 
  Return(Nil)   
 ElseIf nOpcM05 == 5 .And. GAI->GAI_FLGATE == "0" // Devolu็ใo de itens atendidos // Nใo atendida
  HS_MsgInf(STR0010, STR0008, STR0001) //"A solicita็ใo selecionada nใo foi atendida"###"Atencao"###//"Atendimento de solicita็oes Mat/Med" 
  Return(Nil)                      
 ElseIf nOpcM05 == 5 .And. GAI->GAI_REQUIS <> "1" // Devolu็ใo de itens atendidos // Paciente
  HS_MsgInf(STR0011 + STR0012, STR0008, STR0001) //"Somente as solicita็๕es requisitadas"###"para paciente podem ser devolvidas"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"  
  Return(Nil)                      
 ElseIf nOpcM05 == 5
  DbSelectArea("GD5") 
  DbSetOrder(4)
  If !DbSeek(xFilial("GD5") + GAI->GAI_SOLICI)
   HS_MsgInf(STR0013 + STR0014, STR0008,STR0001) //"Nใo foi encontrada nenhuma despesa "###"para ser devolvida nesta solicita็ใo"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"   
   DbSelectArea("GAI")
   DbSetOrder(1)   
   Return(Nil)
  EndIf
 EndIf 
 
 If nOpcM05 # 6 
  DbSelectArea("GAI")
  DbSetOrder(1)
  If GAI->GAI_REQUIS == "0"
   DbSelectArea("GCY")
   DbSetOrder(1)
   DbSeek(xFilial("GCY") + GAI->GAI_REGATE)
   DbSelectArea("GAI")
   DbSetOrder(1)  
   If GCY->GCY_TPALTA == "99"
    HS_MsgInf(STR0015, STR0008, StrTran(aRotina[nOpcM05, 1], "&", "")) //"Atendimento ja foi cancelado"###"Aten็ใo"
    Return(.T.)
   EndIf 
  EndIf   
 Else //nOpcM05 == 6  Dev. por Atend.
   If !Pergunte("HSPM5A",.T.)
    Return(Nil)
   EndIf
   DbSelectArea("GCY")
   DbSetOrder(1)
   DbSeek(xFilial("GCY") + MV_PAR01)
   If GCY->GCY_TPALTA == "99"
    HS_MsgInf(STR0015, STR0008, StrTran(aRotina[nOpcM05, 1], "&", "")) //"Atendimento ja foi cancelado"###"Aten็ใo"
    Return(.T.)
   EndIf 
 EndIf 

 DbSelectArea("SX3")
 DbSetOrder(1)                             
 DbSeek(cAlias)
 While !Eof() .And. SX3->X3_ARQUIVO == cAlias
  If (X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL) .Or. (aScan(aCposAlt, SX3->X3_CAMPO) > 0)
   If SX3->X3_CAMPO <> "GAI_URGENC" //so mostrado no Posto/solicitacao
    aAdd(aCpos, SX3->X3_CAMPO)
   EndIf 
  EndIf 
  
  If aRotina[nOpcM05, 4] == 3                                                                  
   &("M->" + SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
  Else             
   If nOpcM05 == 6
    &("M->" + SX3->X3_CAMPO) := IIf(SX3->X3_CONTEXT == "V", CriaVar(SX3->X3_CAMPO), GCY->(FieldGet(GCY->(FieldPos(SX3->X3_CAMPO)))))
   Else
    &("M->" + SX3->X3_CAMPO) := IIf(SX3->X3_CONTEXT == "V", CriaVar(SX3->X3_CAMPO), GAI->(FieldGet(GAI->(FieldPos(SX3->X3_CAMPO)))))
   EndIf 
  EndIf 
    
  DbSkip()
 End

 If nOpcM05 == 5 .Or. nOpcM05 == 6 // Devolucao por solic. ou atend.
  cCpoNao := "GD5_CODBAR"
  aCpoIni := IIF(nOpcM05 == 6, {"GD5_SOLICI","GD5_SEQDES", "GD5_ITESOL", "GD5_QDEVOL"},{"GD5_SEQDES", "GD5_ITESOL", "GD5_QDEVOL"})
  cCond   := IIF(nOpcM05 == 6, "GD5->GD5_REGATE == '" + MV_PAR01 + "' .And. GD5->GD5_DATDES >= '" + DTOS(MV_PAR02) + "' .And. GD5->GD5_DATDES <= '" + DTOS(MV_PAR03) + "' " ,;
                                "GD5->GD5_SOLICI == '" + M->GAI_SOLICI + "'")
  HS_BDados("GD5", @aHMM, @aCMM, @nUMM, 4, IIF(nOpcM05 == 6, MV_PAR01, M->GAI_SOLICI), cCond,,,,, cCpoNao,,,,,,,,,, aCpoIni)
  
  nMMDatDes := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_DATDES"})
  nMMHorDes := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_HORDES"})  
  nMMCodDes := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_CODDES"})
  nMMQtdDes := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_QTDDES"})
  nMMQDevol := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_QDEVOL"})
  nMMSeqDes := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_SEQDES"})
  nMMIteSol := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_ITESOL"})
  nMMProAlt := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_PROALT"})
  nMMNumLot := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_NUMLOT"})
  nMMLoteCt := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_LOTECT"})
  nMMDtVali := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_DTVALI"})
  nMMSolici := aScan(aHMM, {|aVet| AllTrim(aVet[2]) == "GD5_SOLICI"})
 Else
  HS_BDados("GAJ", @aHGaj, @aCGaj, @nUGaj, 1, M->GAI_SOLICI, "GAJ->GAJ_SOLICI == '" + M->GAI_SOLICI + "'")

  nGajIteSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_ITESOL"})
  nGajQAtend := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QATEND"})
  nGajQDevol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QDEVOL"})
  nGAJQtdSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QTDSOL"})
  nGAJProSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_PROSOL"})
  nGajDesPro := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DESPRO"})
  nGajCbMatm := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_CBMATM"})
  nGajQtdAte := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QTDATE"})
  nGajQtdDev := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QTDDEV"})
  nGajCodJus := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_CODJUS"})
  nGajJustif := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_JUSTIF"})
  nGajCodKit := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_CODKIT"})
  nGajDesKit := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DESKIT"})
  nGajLoteFo := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_LOTEFO"})
  nGajLoteCt := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_LOTECT"})
  nGajNumLot := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_NUMLOT"})
  nGajDtVali := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DTVALI"})
  nGajProAlt := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_PROALT"})
  nGajDPrAlt := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DPRALT"})

  If aRotina[nOpcM05, 4] == 3
   aCGaj[1, nGajIteSol] := Soma1(aCGaj[1, nGajIteSol], Len(aCGaj[1, nGajIteSol]))
  EndIf 
 EndIf 

 aMatClone  := aClone(aCGaj) 
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 040, .T., .T. } )	
 AAdd( aObjects, { 100, 060, .T., .T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )
  
 DEFINE MSDIALOG oDlgM05 TITLE cCadastro From aSize[7], 000 To aSize[6], aSize[5]	Of oMainWnd Pixel
  
  oEnchoice:= MsMGet():New(cAlias, RecNo()/*nRegM05*/, nOpcM05,,,, aCpos, aPObjs[1], IIf(aRotina[nOpcM05, 4] == 3, Nil, aCposAlt), 2)
  oEnchoice:oBox:align := CONTROL_ALIGN_TOP
  
  If nOpcM05 == 5 .Or. nOpcM05 == 6 // Devolucoes
   oGDMM := MsNewGetDados():New(aPObjs[2, 1]+05, aPObjs[2, 2], aPObjs[2, 3]+10, aPObjs[2, 4], nGDOpc,,,,{"GD5_QDEVOL"},, Len(aCMM),,,,, aHMM, aCMM)
   oGDMM:oBrowse:align := CONTROL_ALIGN_ALLCLIENT                                   
   
  Else
   oGDGaj := MsNewGetDados():New(aPObjs[2, 1]+05, aPObjs[2, 2], aPObjs[2, 3]+10, aPObjs[2, 4], nGDOpc,,, "+GAJ_ITESOL",IIF(nOpcM05==3, {"GAJ_QTDSOL"}, "") ,, 99999,,,,, aHGaj, aCGaj)
   oGDGaj:oBrowse:align := CONTROL_ALIGN_ALLCLIENT                                   
  EndIf 
 ACTIVATE MSDIALOG oDlgM05 ON INIT (EnchoiceBar(oDlgM05, {|| nOpcDlg := 1, IIf( IIF( nOpcM05 == 5 .Or. nOpcM05 == 6,FS_VLDDEV(),(Obrigatorio(aGets, aTela) .And. oGDGaj:TudoOk() .And. FS_VerGuia() .And. HS_ValSet() ) ), oDlgM05:End(), nOpcDlg := 0)}, ;
                                                         {|| nOpcDlg := 0, oDlgM05:End()}))
 
 If     nOpcDlg == 0
  While __lSx8
   RollBackSxe()
  End
 ElseIf nOpcDlg == 1
  If nOpcM05 == 5 .Or. nOpcM05 == 6 

   If nOpcM05 == 5
    aSort(oGDMM:aCols,,, {| X, Y| X[nMMCodDes]  + X[nMMLoteCt] + X[nMMNumLot] + DToS(X[nMMDtVali]) ;
                                 < Y[nMMCodDes]  + Y[nMMLoteCt] + Y[nMMNumLot] + DToS(X[nMMDtVali]) })
   Else
    aSort(oGDMM:aCols,,, {| X, Y| X[nMMSolici] + X[nMMCodDes]  + X[nMMLoteCt] + X[nMMNumLot] + DToS(X[nMMDtVali]) ;
                                 < Y[nMMSolici] + Y[nMMCodDes]  + Y[nMMLoteCt] + Y[nMMNumLot] + DToS(X[nMMDtVali]) })
   Endif
   
   For nItens := 1 To Len(oGDMM:aCols)
    If nOpcM05 == 6 .And. cSolici <> oGDMM:aCols[nItens, nMMSolici]
     DbSelectArea("GAI")
     DbSetOrder(1)
     DbSeek(xFilial("GAI") + oGDMM:aCols[nItens, nMMSolici])
     cSolici := oGDMM:aCols[nItens, nMMSolici]
    EndIf
    
    If Rastro(oGDMM:aCols[nItens, nMMCodDes])
     If aScan(aMLocksSb8, oGDMM:aCols[nItens, nMMCodDes] + GAI->GAI_ALMORI + DToS(oGDMM:aCols[nItens, nMMDtVali]) + oGDMM:aCols[nItens, nMMLoteCt] + oGDMM:aCols[nItens, nMMNumLot]) == 0    
      aAdd(aMLocksSb8, oGDMM:aCols[nItens, nMMCodDes] + GAI->GAI_ALMORI + DToS(oGDMM:aCols[nItens, nMMDtVali]) + oGDMM:aCols[nItens, nMMLoteCt] + oGDMM:aCols[nItens, nMMNumLot])
     EndIf   
    
    ElseIf aScan(aMLocksSb2, oGDMM:aCols[nItens, nMMCodDes] + GAI->GAI_ALMORI) == 0
     aAdd(aMLocksSb2, oGDMM:aCols[nItens, nMMCodDes] + GAI->GAI_ALMORI)
    EndIf
    
    If aScan(aMLocksSb3, oGDMM:aCols[nItens, nMMCodDes]) == 0 
     aAdd(aMLocksSb3, oGDMM:aCols[nItens, nMMCodDes])
    EndIf 
  
   Next

  Else                                                        
   aSort(oGDGaj:aCols,,, {| X, Y| X[nGajProSol] < Y[nGajProSol]})
   
   For nItens := 1 To Len(oGDGaj:aCols)
    cCodPMov := PadR(AllTrim(oGDGaj:aCols[nItens, IIf(lMV_ProdAlt .And. !Empty(oGDGaj:aCols[nItens, nGajProAlt]), nGajProAlt, nGajProSol)]), Len(SB1->B1_COD))
    
    If Rastro(cCodPMov)
     If aScan(aMLocksSb8, cCodPMov + GAI->GAI_ALMORI + DToS(oGDGaj:aCols[nItens, nGajDtVali]) + oGDGaj:aCols[nItens, nGajLoteCt] + oGDGaj:aCols[nItens, nGajNumLot]) == 0    
      aAdd(aMLocksSb8, cCodPMov + GAI->GAI_ALMORI + DToS(oGDGaj:aCols[nItens, nGajDtVali]) + oGDGaj:aCols[nItens, nGajLoteCt] + oGDGaj:aCols[nItens, nGajNumLot])
     EndIf   
    
    ElseIf aScan(aMLocksSb2, cCodPMov + GAI->GAI_ALMORI) == 0
     aAdd(aMLocksSb2, cCodPMov + GAI->GAI_ALMORI)
    EndIf
     
    If aScan(aMLocksSb3, cCodPMov) == 0
     aAdd(aMLocksSb3, cCodPMov)
    EndIf
   Next
  EndIf
  
  If MultLock("SB2", aMLocksSb2, 1) .And. MultLock("SB3", aMLocksSb3, 1) .And. MultLock("SB8", aMLocksSb8, 1)
    
   Begin Transaction
   
    If nOpcM05 == 5 .Or. nOpcM05 == 6 // Devolucao
     cGbdNumDev := FS_DevM05()
    Else
     FS_GrvM05(nOpcM05, aCGaj)
    EndIf          
    
   End Transaction 
     
   While __lSx8
    ConfirmSx8()
   End  
   
   If nOpcM05 == 5 .Or. nOpcM05 == 6 // Devolucao
    HSPAHR04(cGbdNumDev,cCodLoc_Far)
   Else  
    HSPAHR03(GAI->GAI_SOLICI,"","",Posicione("SX1", 1, "HSPR0302", "X1_PRESEL"),cCodLoc_Far)
   EndIf 
   
  EndIf 
 Endif

 DbSelectArea("GAI")
 DbSetOrder(1) 

 SetKey(VK_F4, bKeyF4)
 SetKey(VK_F5, bKeyF5)

Return(Nil)

Function HS_VldM05()
 Local lRet := .T.                           
 Local cMovAlta := GetNewPar("MV_DEVALTA","S")
 Local dMvUlmes := GETMV("MV_ULMES")
 Local aArea    := GetArea()
  
 If     ReadVar() == "M->GAI_QATEND" 
  lRet := HS_VQtdMM(M->GAI_QATEND)

 ElseIf ReadVar() == "M->GCY_QATEND" 
  lRet := HS_VQtdMM(M->GCY_QATEND)
 
 ElseIf ReadVar() == "M->GAJ_CODJUS"
  If !Empty(M->GAJ_CODJUS) .And. !(lRet := HS_SeekRet("SX5", "'JV'+M->GAJ_CODJUS", 1, .F., "GAJ_JUSTIF", "X5_DESCRI"))
   HS_MsgInf(STR0017, STR0008, STR0001) //"Justificativa nao encontrada"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"   
  EndIf
 
 ElseIf ReadVar() == "M->GD5_QDEVOL"
  dDatMov := dDatabase
  cHorMov := Time()
   
  DbSelectArea("GD5")
  DbSetOrder(1)
  DbSeek(xFilial("GD5")+ oGDMM:aCols[oGDMM:nAt, nMMSeqDes])

  DbSelectArea("GCY")
  DbSetOrder(1)
  DbSeek(xFilial("GCY")+ GD5->GD5_REGATE)
  If FunName() <> "HSPAHP12" 
   DbSelectArea("GCZ")
   DbSetOrder(2) //filial+regate
   If DbSeek(xFilial("GCZ")+ GCY->GCY_REGATE + "0"+ GD5->GD5_NRSEQG) 
    If !EMPTY(GCY->GCY_TPALTA)
     If cMovAlta == "N"
      HS_MsgInf(STR0066, STR0008, STR0071) //"O atendimento jแ estแ em alta"##"Atencao"##"Dev. Despesa"
      lRet:=.F.
     Else
      If FunName() == "HSPAHM05"
       dDatMov := GCY->GCY_DATALT
       cHorMov := GCY->GCY_HORALT
      Else
       If !Empty(GCY->GCY_DATALT) .And. dDatMov == GCY->GCY_DATALT .And. cHorMov > GCY->GCY_HORALT
        cHorMov := GCY->GCY_HORALT   
       Endif
      Endif 
     Endif  
    Endif
   Else
    HS_MsgInf(STR0069, STR0008, STR0070)//"Nใo existe nenhuma guia em aberto para este atendimento"##"Atencao"##"Inconsist๊ncia do status da guia"
    lRet := .F.
   Endif 
  Else
   If !Empty(GCY->GCY_DATALT) .And. dDatMov == GCY->GCY_DATALT .And. cHorMov > GCY->GCY_HORALT
    cHorMov := GCY->GCY_HORALT   
   Endif
  Endif
  If lRet
   If !(lRet := !(dDatMov <  oGDMM:aCols[oGDMM:nAt, nMMDatDes] .Or. (dDatMov == oGDMM:aCols[oGDMM:nAt, nMMDatDes] .And. cHorMov < oGDMM:aCols[oGDMM:nAt, nMMHorDes])))
    HS_MsgInf(STR0073, STR0008, STR0061) //"A data da devolu็ใo nใo pode ser anterior a data do atendimento"###"Aten็ใo"###"Inconsist๊ncia de data/ hora"
   ElseIf !(lRet := !(dDatMov > dDataBase .Or. (dDatMov == dDataBase .And. cHorMov > Time())))
    HS_MsgInf(STR0072, STR0008, STR0061) //"A data da devolu็ใo nใo pode ser posterior a data corrente"###"Aten็ใo"###"Inconsist๊ncia de data/ hora"
   ElseIf !Empty(dMvUlmes) .AND. !(lRet := !(!(dDatMov > dMvUlmes)))
    HS_MsgInf(STR0075, STR0008, STR0068) //"A Data da devolu็ใo ้ menor ou igual ao ๚ltimo fechamento de estoque, nใo serแ possํvel efetuar o lan็amento."###"###"Atencao" 
   ElseIf !Empty(GCY->GCY_DATALT) .And. !(lRet := !(dDatMov > GCY->GCY_DATALT .Or. (dDatMov == GCY->GCY_DATALT .And. cHorMov > GCY->GCY_HORALT)))
    HS_MsgInf(STR0074, STR0008, STR0061) //"A data da devolu็ใo nใo pode ser posterior a data da alta"###"Aten็ใo"###"Inconsist๊ncia de data/ hora"
   ElseIf (lRet := HS_VQtdMM(M->GD5_QDEVOL,, oGDMM:aCols[oGDMM:nAt, nMMCodDes]))
    If !(lRet := !(M->GD5_QDEVOL > oGDMM:aCols[oGDMM:nAt, nMMQtdDes]))
     HS_MsgInf(STR0018, STR0008, STR0071) //##"Quantidade informada maior que a quantidade lan็ada"###"Atencao"###"Dev. Despesa"
    Else
     oGDMM:aCols[oGDMM:nAt, Len(oGDMM:aHeader) + 1] := M->GD5_QDEVOL == oGDMM:aCols[oGDMM:nAt, nMMQtdDes]
     oGDMM:oBrowse:Refresh()
    EndIf
   EndIf 
  Endif 
 EndIf 
 RestArea(aArea)
Return(lRet)           

Function HS_M05VMM(cProSol, nOpcM05)
 Local cProEst := IIf(Empty(__cProAlt), cProSol, __cProAlt)
 Local nPosGD  := 0, nForACols := 0, nQtdJaDev := 0, nItens := 1
 Local lLote   := .T.

 M->GAJ_PROALT := __cProAlt
                  
 DbSelectArea("SB1")
 DbSetOrder(1)
 DbSeek(xFilial("SB1") + cProEst)
  
 lLote   := (Posicione("GBI", 1, xFilial("GBI") + SB1->B1_COD, "GBI_MOVEST") <> "0") .And. Rastro(SB1->B1_COD)

 If nOpcM05 == 3 // 3-Solicita็ใo
  If lLote
   nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] + DToS(aVet[nGajDtVali]) == cProSol + __cLoteFo + __cLoteCt + __cNumLot + DToS(__dDtVali)})
  Else 
   nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] == cProSol})
  Endif 
  nPosGD := IIf(nPosGD == 0, aScan(oGDGaj:aCols, {| aVet | Empty(aVet[nGajProSol])}), nPosGD)

  If HS_VldM04(IIf(Empty(M->GAJ_PROALT), "M->GAJ_PROSOL", "M->GAJ_PROALT"))
   If !HS_M04Kit(cProEst, M->GAI_QATEND, .T., M->GAI_ALMORI) .And. IIf(GBI->GBI_MOVEST <> "0", HS_M05VSld(cProEst, M->GAI_ALMORI, IIf(nPosGD > 0 .And. !Empty(oGDGaj:aCols[nPosGD, nGajProSol]), oGDGaj:aCols[nPosGD, nGajQAtend], 0) + M->GAI_QATEND,__cLoteFo, __cLoteCt, __cNumLot, __dDtVali), .T.)
    If nPosGD == 0
     oGDGaj:AddLine(.T.,.F.)
     oGDGaj:lNewLine := .F.
     nPosGD := Len(oGDGaj:aCols)
    EndIf 

    If Empty(oGDGaj:aCols[nPosGD, nGajProSol])
     oGDGaj:aCols[nPosGD, nGajQtdSol] := 0
     oGDGaj:aCols[nPosGD, nGajLoteFo] := IIf(lLote, __cLOTEFO, Space(len(GAJ->GAJ_LOTEFO)))
     oGDGaj:aCols[nPosGD, nGajLoteCt] := IIf(lLote, __cLOTECT, Space(len(GAJ->GAJ_LOTECT)))
     oGDGaj:aCols[nPosGD, nGajNumLot] := IIf(lLote, __cNUMLOT, Space(len(GAJ->GAJ_NUMLOT)))
     oGDGaj:aCols[nPosGD, nGajDtVali] := IIf(lLote, __dDTVALI, CriaVar("GAJ_DTVALI"))
    Endif
    If oGDGaj:aCols[nPosGD, nUGAJ+1]
     oGDGaj:aCols[nPosGD, nUGAJ+1]    := .F.
     oGDGaj:aCols[nPosGD, nGajQAtend] := 0
     oGDGaj:aCols[nPosGD, nGajQtdSol] := 0 
     oGDGaj:aCols[nPosGD, nGajQtdAte] := 0
    Endif 
    oGDGaj:aCols[nPosGD, nGajQAtend] += M->GAI_QATEND
    oGDGaj:aCols[nPosGD, nGajQtdSol] += M->GAI_QATEND
    oGDGaj:aCols[nPosGD, nGajProSol] := M->GAJ_PROSOL
    oGDGaj:aCols[nPosGD, nGajDesPro] := Posicione("SB1", 1, xFilial("SB1") + M->GAJ_PROSOL, "B1_DESC")
    oGDGaj:aCols[nPosGD, nGajQtdAte] += M->GAI_QATEND
    oGDGaj:aCols[nPosGD, nGajCbMatm] := Posicione("SB1", 1, xFilial("SB1") + M->GAJ_PROSOL, "B1_CODBAR")
   
    oGDGaj:aCols[nPosGD, nGajProAlt] := IIf(Empty(M->GAJ_PROALT), Space(Len(B1_COD)), M->GAJ_PROALT)
    oGDGaj:aCols[nPosGD, nGajDPrAlt] := IIf(Empty(M->GAJ_PROALT), Space(Len(B1_DESC)), HS_INIPADR("SB1",1, M->GAJ_PROALT, "B1_DESC",,.F.))

   Endif 
   dDatMov := M->GAI_DATSOL
   cHorMov := M->GAI_HORSOL
   M->GAI_CBMATM := Space(len(M->GAI_CBMATM))
   M->GAI_CBLOTE := Space(len(M->GAI_CBLOTE))
   M->GAI_QATEND := CriaVar("GAI_QATEND")  
   __MMQtdDe   := M->GAI_QATEND 
   __cLOTEFO   := Space(Len(GAJ->GAJ_LOTEFO))
   __cLOTECT   := Space(Len(GAJ->GAJ_LOTECT))
   __cNUMLOT   := Space(Len(GAJ->GAJ_NUMLOT))
   __dDTVALI   := CriaVar("GAJ_DTVALI") 

   oEnchoice:Refresh()
   oGDGaj:oBrowse:Refresh()
  EndIf                 
 
 ElseIf nOpcM05 == 4 // 4-Atendimento de solicita็ใo
  If lLote
   nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProAlt] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] + DToS(aVet[nGajDtVali]) == cProSol + __cLoteFo + __cLoteCt + __cNumLot + DToS(__dDtVali) .And. !aVet[nUGaj + 1]})
   If nPosGD == 0
    nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] + DToS(aVet[nGajDtVali]) == cProSol + __cLoteFo + __cLoteCt + __cNumLot + DToS(__dDtVali) .And. !aVet[nUGaj + 1]})
    If nPosGD == 0
     nPosGD := FS_VLDLOTE(cProsol)
    Endif  
   Endif
  Else 
   nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProAlt] == cProSol .And. aVet[nGajQtdSol] > aVet[nGajQtdAte] .And. !aVet[nUGaj + 1]})   
   If nPosGD == 0
    nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] == cProSol .And. aVet[nGajQtdSol] > aVet[nGajQtdAte] .And. !aVet[nUGaj + 1]})
   Endif
  Endif 
  nPosGD := IIf(nPosGD == 0, aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] == cProSol + Space(Len(GAJ->GAJ_LOTEFO) + Len(GAJ->GAJ_LOTECT) + Len(GAJ->GAJ_NUMLOT)) .And. !aVet[nUGaj + 1] }), nPosGD)
  
      
  If nPosGD == 0 
   HS_MsgInf(STR0019, STR0008, STR0001) //"###"Produto nao encontrado na solicita็ao"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"   
  ElseIf M->GAI_QATEND > (oGDGaj:aCols[nPosGD, nGajQtdSol] - oGDGaj:aCols[nPosGD, nGajQtdAte])
   HS_MsgInf(STR0020, STR0008, STR0001) //"###"Quantida informada e maior que a quantidade solicitada"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"   
  ElseIf HS_ValDat(nOpcM05,M->GAI_REGATE,,,,STR0079) .AND. HS_M05VSld(cProEst, M->GAI_ALMORI, oGDGaj:aCols[nPosGD, nGajQAtend] + M->GAI_QATEND, __cLoteFo, __cLoteCt, __cNumLot, __dDtVali)
   
   oGDGaj:aCols[nPosGD, nGajQAtend] += M->GAI_QATEND
   oGDGaj:aCols[nPosGD, nGajQtdAte] += M->GAI_QATEND
    
   If oGDGaj:aCols[nPosGD, nGajQtdAte] == oGDGaj:aCols[nPosGD, nGajQtdSol]
    oGDGaj:aCols[nPosGD, nUGaj + 1] := .T.
   EndIf
   
   If Empty(oGDGaj:aCols[nPosGD, nGajLoteFo]) .Or. Empty(oGDGaj:aCols[nPosGD, nGajLoteCt]) .Or. Empty(oGDGaj:aCols[nPosGD, nGajNumLot])
    oGDGaj:aCols[nPosGD, nGajLoteFo] := __cLOTEFO
    oGDGaj:aCols[nPosGD, nGajLoteCt] := __cLOTECT
    oGDGaj:aCols[nPosGD, nGajNumLot] := __cNUMLOT
    oGDGaj:aCols[nPosGD, nGajDtVali] := __dDTVALI
   Endif
   
   oGDGaj:aCols[nPosGD, nGajProAlt] := IIf(Empty(M->GAJ_PROALT), Space(Len(B1_COD)), M->GAJ_PROALT)
   oGDGaj:aCols[nPosGD, nGajDPrAlt] := IIf(Empty(M->GAJ_PROALT), Space(Len(B1_DESC)), HS_INIPADR("SB1",1, M->GAJ_PROALT, "B1_DESC",,.F.))
   
   M->GAI_CBMATM := Space(len(M->GAI_CBMATM))
   M->GAI_CBLOTE := Space(len(M->GAI_CBLOTE))
   M->GAI_QATEND := CriaVar("GAI_QATEND")     
   __cLOTEFO   := Space(Len(GAJ->GAJ_LOTEFO))
   __cLOTECT   := Space(Len(GAJ->GAJ_LOTECT))
   __cNUMLOT   := Space(Len(GAJ->GAJ_NUMLOT))
   __dDTVALI   := CriaVar("GAJ_DTVALI")       
                                       
   oGDGaj:oBrowse:nAt := nPosGD
   oGDGaj:oBrowse:Refresh()
  
  EndIf

 ElseIf nOpcM05 == 5 // Devolucao por Solic.
  If __lCBLote
   If (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMProalt] + aVet[nMMLoteCt]+ aVet[nMMNumLot] == cProSol + __cLoteCT + __cNumLot .And. !aVet[nUMM + 1] })) == 0 
    If (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMCodDes] + aVet[nMMLoteCt]+ aVet[nMMNumLot] == cProSol + __cLoteCT + __cNumLot .And. !aVet[nUMM + 1] })) == 0 
     HS_MsgInf(STR0046, STR0008,STR0001) //"Atencao"###"Lote nao encontrado na solicitacao"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"    
    Endif
   Endif
  ElseIf (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMProalt] == cProSol .And. !aVet[nUMM + 1]})) == 0
   If (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMCodDes] == cProSol .And. !aVet[nUMM + 1]})) == 0
    HS_MsgInf(STR0019, STR0008,STR0001) //"###"Produto nao encontrado na solicita็ao"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
   Endif
  Endif
  
  If nPosGD > 0 .AND. HS_ValDat(nOpcM05,M->GAI_REGATE,oGDMM:aCols[nPosGD, nMMDatDes],oGDMM:aCols[nPosGD, nMMHordes],oGDMM:aCols[nPosGD, nMMSeqDes], STR0078)
   If M->GAI_QATEND > (oGDMM:aCols[nPosGD, nMMQtdDes] - oGDMM:aCols[nPosGD, nMMQDevol])
    HS_MsgInf(STR0021, STR0008, STR0001) //"###"Quantida informada e maior que a quantidade atendida"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
   Else
    oGDMM:aCols[nPosGD, nMMQDevol] += M->GAI_QATEND
   Endif
    
   If oGDMM:aCols[nPosGD, nMMQtdDes] == oGDMM:aCols[nPosGD, nMMQDevol]
    oGDMM:aCols[nPosGD, Len(oGDMM:aHeader) + 1] := .T.
   EndIf
   
   M->GAI_CBMATM := Space(len(M->GAI_CBMATM))
   M->GAI_CBLOTE := Space(len(M->GAI_CBLOTE))
                                             
   oGDMM:oBrowse:nAt := nPosGD
   oGDMM:oBrowse:Refresh()
  EndIf
 ElseIf nOpcM05 == 6 // Devolucao por Atend.
  If __lCBLote
   If (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMProalt] + aVet[nMMLoteCt]+ aVet[nMMNumLot] == cProSol + __cLoteCT + __cNumLot .And. !aVet[nUMM + 1] })) == 0 
    If (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMCodDes] + aVet[nMMLoteCt]+ aVet[nMMNumLot] == cProSol + __cLoteCT + __cNumLot .And. !aVet[nUMM + 1] })) == 0 
     HS_MsgInf(STR0046, STR0008,STR0001) //"###"Lote nao encontrado na solicitacao"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
    Endif
   Endif
  ElseIf (nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMProalt] == cProSol .And. !aVet[nUMM + 1]})) == 0
   If(nPosGD := aScan(oGDMM:aCols, {| aVet | aVet[nMMCodDes] == cProSol .And. !aVet[nUMM + 1]})) == 0
    HS_MsgInf(STR0019, STR0008, STR0001) //"###"Produto nao encontrado na solicita็ao"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
   Endif
  Endif

  If nPosGD > 0 .AND. HS_ValDat(nOpcM05,M->GCY_REGATE,oGDMM:aCols[nPosGD, nMMDatDes],oGDMM:aCols[nPosGD, nMMHordes],oGDMM:aCols[nPosGD, nMMSeqDes],STR0078)
   If M->GCY_QATEND > FS_TotQDev(cProSol, lLote, oGDMM:aCols[nItens, nMMLoteCt], oGDMM:aCols[nItens, nMMNumLot], oGDMM:aCols[nItens, nMMDtVali])
    HS_MsgInf(STR0021, STR0008, STR0001) //"Atencao"###"Quantida informada e maior que a quantidade atendida"
   Else
    While nQtdJaDev < M->GCY_QATEND .And. nItens <= Len(oGDMM:aCols)
     If __lCBLote .And. !(!oGDMM:aCols[nItens, nUMM+1] .And. oGDMM:aCols[nItens, nMMLoteCt] == SB8->B8_LOTECTL ;
                                                      .And. oGDMM:aCols[nItens, nMMNumLot] == SB8->B8_NUMLOTE ;
                                                      .And. oGDMM:aCols[nItens, nMMDtVali] == SB8->B8_DTVALID)

 		 		nItens ++
 		 		Loop
 		 	ElseIF !__lCBLote .And. !oGDMM:aCols[nItens, nUMM+1] .And.	oGDMM:aCols[nItens, nMMCodDes] <> cProSol
 		 	 nItens ++
 		 	 Loop
 		 	Endif 
     If oGDMM:aCols[nItens, nMMQtdDes] > oGDMM:aCols[nItens, nMMQDevol]
			 		If oGDMM:aCols[nItens, nMMQtdDes] - oGDMM:aCols[nItens, nMMQDevol] > M->GCY_QATEND - nQtdJaDev
 		 			oGDMM:aCols[nItens, nMMQDevol] += M->GCY_QATEND - nQtdJaDev
			 			nQtdJaDev += M->GCY_QATEND - nQtdJaDev
			 		Else
 		 			nQtdJaDev += oGDMM:aCols[nItens, nMMQtdDes] - oGDMM:aCols[nItens, nMMQDevol] 
			 			oGDMM:aCols[nItens, nMMQDevol] += oGDMM:aCols[nItens, nMMQtdDes] - oGDMM:aCols[nItens, nMMQDevol] 
			 		EndIf	
		    If oGDMM:aCols[nItens, nMMQtdDes] == oGDMM:aCols[nItens, nMMQDevol]
       oGDMM:aCols[nItens, Len(oGDMM:aHeader) + 1] := .T.
      EndIf
			 	EndIf
			 	nItens ++
			 EndDo	
   
    M->GCY_CBMATM := Space(len(M->GCY_CBMATM))
    M->GCY_CBLOTE := Space(len(M->GCY_CBLOTE))
                                             
    oGDMM:oBrowse:nAt := nItens - 1
    oGDMM:oBrowse:Refresh()
   
   Endif
  EndIf
 
 EndIf
 
Return(.F.)

Function HS_M05VSld(cProSol, cAlmOri, nQAtend, cLoteFo, cLoteCt, cNumLot, dDtVali)
 Local lRet := .T., aArea := GetArea()
 Local cEstNeg := GETMV("MV_ESTNEG")
  
 If Empty(cLoteFo) .And. Empty(cLoteCt) .And. Empty(cNumLot) .AND. cEstNeg <> "S"
  DbSelectArea("SB2")
  DbSetOrder(1)   //B2_FILIAL + B2_COD + B2_LOCAL
  If     !(lRet := DbSeek(xFilial("SB2") + cProSol + cAlmOri))
   HS_MsgInf(STR0022 + AllTrim(cProSol) + STR0023 + cAlmOri + "] (SB2)", STR0008, STR0001) //"###"Item ["###" ] nao possui saldo cadastrado para o armazem ["###"Atencao"###//"Atendimento de solicita็oes Mat/Med"   
  ElseIf !(lRet := (SB2->B2_QATU >= IIf(M->GAI_REQUIS == "1" .OR. (EMPTY(SB1->B1_SEGUM) .AND. SB1->B1_CONV == 0) , nQAtend, ConvUm(cProSol, nQAtend, 0, 2))))
   HS_MsgInf(STR0022 + AllTrim(cProSol) + STR0024 + cAlmOri + "] (SB2)", STR0008,STR0001) //"###"Item ["###" ] nao possui saldo suficiente no armazem ["###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
  EndIf

 ElseIf Rastro(cProsol)
  DbSelectArea("SB8")
  DbSetOrder(1)
  If     !(lRet := DbSeek(xFilial("SB8") + cProSol + cAlmOri + DToS(dDtVali) + cLoteCt + cNumLot))
   HS_MsgInf(STR0022 + AllTrim(cProSol) + STR0023 + cAlmOri + "] (SB8)", STR0008, STR0001) //"###"Item ["###" ] nao possui saldo cadastrado para o armazem ["###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
  ElseIf !(lRet := (SB8->B8_SALDO >= IIf(M->GAI_REQUIS == "1" .OR. (EMPTY(SB1->B1_SEGUM) .AND. SB1->B1_CONV == 0), nQAtend, ConvUm(cProSol, nQAtend, 0, 2))))
   HS_MsgInf(STR0022 + AllTrim(cProSol) + STR0024 + cAlmOri + "] (SB8)", STR0008, STR0001) //"###"Item ["###" ] nao possui saldo suficiente no armazem ["###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
  EndIf   
   
 Endif           
 
 RestArea(aArea)
Return(lRet)
                                    
Function FS_GrvM05(nOpcM05, aCols)
 Local nTQtdAte := 0, nTQtdSol := 0
 Local cCodPMov := "", cDPrPMov := "", nItens := 0
 Local lMovEst := .F., lAchouGaj := .F.
  
 DbSelectArea("GCS")
 DbSetOrder(1)
 DbSeek(xFilial("GCS") + M->GAI_CODLOC)
                                                       
 DbSelectArea("GAI")
 DbSetOrder(1)
 If aRotina[nOpcM05, 4] == 3
  M->GAI_SOLICI := HS_VSxeNum("GAI", "M->GAI_SOLICI", 1)
  ConfirmSx8()
  
  RecLock("GAI", .T.)
   HS_GrvCpo("GAI")
   GAI->GAI_FILIAL := xFilial("GAI")
   GAI->GAI_FLGATE := "2"        
   GAI->GAI_LOGARQ := HS_LogArq()
  MsUnLock()
 EndIf

 For nItens := 1 To Len(oGDGaj:aCols)
  If oGDGaj:aCols[nItens, nGajQAtend] > 0 .AND. IIf(nOpcM05 == 3, !oGDGaj:aCols[nItens, nUGAJ+1], .T.) 
   cCodPMov := PadR(AllTrim(oGDGaj:aCols[nItens, IIf(lMV_ProdAlt .And. !Empty(oGDGaj:aCols[nItens, nGajProAlt]), nGajProAlt, nGajProSol)]), Len(SB1->B1_COD))
   cDPrPMov := oGDGaj:aCols[nItens, IIf(lMV_ProdAlt .And. !Empty(oGDGaj:aCols[nItens, nGajProAlt]), nGajDPrAlt, nGajDesPro)]
    			     
  
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1") + cCodPMov)			              
		     

   DbSelectArea("GBI")
   DbSetOrder(1)
   DbSeek(xFilial("GBI") + cCodPMov)			              

   If     M->GAI_REQUIS == "3" // Transferencia entre armazens
    lMovEst := a260Processa(cCodPMov, M->GAI_ALMORI, oGDGaj:aCols[nItens, nGajQAtend], M->GAI_SOLICI, dDataBase, IIF(EMPTY(SB1->B1_SEGUM) .AND. SB1->B1_CONV == 0,oGDGaj:aCols[nItens, nGajQAtend],ConvUm(cCodPMov, oGDGaj:aCols[nItens, nGajQAtend], 0, 2)), ;
                 oGDGaj:aCols[nItens, nGajNumLot], oGDGaj:aCols[nItens, nGajLoteCt], oGDGaj:aCols[nItens, nGajDtVali], SB1->B1_SERIE, SB1->B1_LOCPAD, ;
   	             cCodPMov, M->GAI_ALMSOL, SB1->B1_LOCPAD, .F.,,, "MATA260")
   ElseIf M->GAI_REQUIS == "2" // Transferencia para consumo pr๓prio                                                                                               
    aMovEst:= HS_MovEst("C", cCodPMov, oGDGaj:aCols[nItens, nGajQAtend], M->GAI_ALMORI, cUserName, GCS->GCS_CODCCU, M->GAI_SOLICI, oGDGaj:aCols[nItens, nGajNumLot], oGDGaj:aCols[nItens, nGajLoteCt], oGDGaj:aCols[nItens, nGajDtVali])
    lMovEst := aMovEst[1]
   Else
    aMovEst := {.T., Space(Len(SD3->D3_NUMSEQ))}
    If GBI->GBI_MOVEST <> "0"
     aMovEst := HS_MovEst("S", cCodPMov, oGDGaj:aCols[nItens, nGajQAtend], M->GAI_ALMORI, cUserName, GCS->GCS_CODCCU, M->GAI_SOLICI, oGDGaj:aCols[nItens, nGajNumLot], oGDGaj:aCols[nItens, nGajLoteCt], oGDGaj:aCols[nItens, nGajDtVali],,, dDatMov)
     lMovEst := aMovEst[1]
    Endif 
    If aMovEst[1]
     FS_GrvMM(aMovEst[2], nItens)
    EndIf
   EndIf
   If lMovEst 
   
    DbSelectArea("GAJ")
    DbSetOrder(1)
    lAchouGaj := DbSeek(xFilial("GAJ") + M->GAI_SOLICI + oGDGaj:aCols[nItens, nGajIteSol])
       
    RecLock("GAJ", !lAchouGaj)
     HS_GRVCPO("GAJ", oGDGaj:aCols, oGDGaj:aHeader, nItens)
     GAJ->GAJ_LOGATE := HS_LogArq() 
     If !lAchouGaj
      GAJ->GAJ_FILIAL := xFilial("GAJ")
      GAJ->GAJ_SOLICI := M->GAI_SOLICI
      GAJ->GAJ_LOGARQ := HS_LogArq()
     EndIf 
    MsUnlock() 
   
   Endif 
  Else  
   If oGDGaj:aCols[nItens, nGajQAtend] == 0 .And. !Empty(oGDGaj:aCols[nItens, nGajNumLote])
    If (nPosItem := aScan(aCols, {| aVet | aVet[nGajIteSol]  == oGDGaj:aCols[nItens, nGajIteSol] })) > 0 
     If aCols[nPosItem, nGajQtdSol] <> oGDGaj:aCols[nItens, nGajQtdSol]
     
      DbSelectArea("GAJ")
      DbSetOrder(1)
      DbSeek(xFilial("GAJ") + M->GAI_SOLICI + oGDGaj:aCols[nItens, nGajIteSol])
      RecLock("GAJ", .F.)
       GAJ->GAJ_QTDSOL := oGDGaj:aCols[nItens, nGajQtdSol]
      MsUnlock() 
     Endif
    Endif 
   Endif 
  
  EndIf
 
  nTQtdAte += oGDGaj:aCols[nItens, nGajQtdAte]
  nTQtdSol += oGDGaj:aCols[nItens, nGajQtdSol]
 Next           

 DbSelectArea("GAI") 
 DbSetOrder(1)
 If DbSeek(xFilial("GAI") + M->GAI_SOLICI)  
  RecLock("GAI", .F.)
   If nTQtdAte == 0
    GAI->GAI_FLGATE := "0" // Nใo Atendida
   ElseIf nTQtdAte > 0 .And. nTQtdAte < nTQtdSol
    GAI->GAI_FLGATE := "1" // Atendimento parcial
   Else   
    GAI->GAI_FLGATE := "2" // Atendimento total
   EndIf
  
   If GAI->GAI_FLGATE < "2"
    If Pergunte(cPerg1,.T.) .And. MV_PAR01 == 2
     If GAI->GAI_FLGATE == "1"
      GAI->GAI_FLGATE := "3" // Atendimento pacial fechado
     ElseIf GAI->GAI_FLGATE == "0"
      GAI->GAI_FLGATE := "4" // Atendimento Encerrado
     Endif
      GAI->GAI_CODENC := MV_PAR02    
    EndIf
   EndIf 
  MsUnLock()
 Endif           
 
Return(.T.)

Static Function FS_GrvMM(cD3NumSeq, nItens)
 Local aArea    := GetArea()
 Local aRValDes := {}
 Local aRValTD  := {}
 
 DbSelectArea("GCZ")
 DbSetOrder(9)            
 DbSeek(xFilial("GCZ") + "0" + M->GAI_REGATE) // Procura primeira guia em aberto.
 
 aRValDes := HS_RValMM(GCZ->GCZ_CODPLA, oGDGaj:aCols[nItens, nGajProSol],,, dDatMov)

 DbSelectArea("GD5")
 DbSetOrder(1)
 
 M->GD5_SEQDES := HS_VSxeNum("GD5", "M->GD5_SEQDES", 1)
 ConfirmSx8()
 
 RecLock("GD5", .T.)
  GD5->GD5_FILIAL := xFilial("GD5")
  GD5->GD5_CODLOC := M->GAI_CODLOC
  GD5->GD5_DATDES := dDatMov
  GD5->GD5_HORDES := cHorMov
  GD5->GD5_QTDDES := oGDGaj:aCols[nItens, nGajQAtend]
  GD5->GD5_CODDES := oGDGaj:aCols[nItens, nGajProSol]
  GD5->GD5_VALDES := aRValDes[2]
  GD5->GD5_PCUDES := aRValDes[3]
  GD5->GD5_LOTEFO := oGDGaj:aCols[nItens, nGajLoteFo]
  GD5->GD5_LOTECT := oGDGaj:aCols[nItens, nGajLoteCt]
  GD5->GD5_NUMLOT := oGDGaj:aCols[nItens, nGajNumLot]
  GD5->GD5_DTVALI := oGDGaj:aCols[nItens, nGajDTVali]
  GD5->GD5_PERTRO := "0"
  GD5->GD5_PROALT := oGDGaj:aCols[nItens, nGajProAlt]
  GD5->GD5_GLODES := IIf(aRValDes[4][1], "2", "0")
  GD5->GD5_CODKIT := oGDGaj:aCols[nItens, nGajCodKit]
  GD5->GD5_SEQDES := M->GD5_SEQDES
  GD5->GD5_NRSEQG := GCZ->GCZ_NRSEQG
  GD5->GD5_NUMSEQ := cD3NumSeq
  GD5->GD5_REGATE := M->GAI_REGATE
  GD5->GD5_SOLICI := M->GAI_SOLICI
  GD5->GD5_ITESOL := oGDGaj:aCols[nItens, nGajIteSol]
  GD5->GD5_FATPAR := aRValDes[4][2] 
  GD5->GD5_CODPRO := aRValDes[9]
  GD5->GD5_DESPRO := aRValDes[10]
  GD5->GD5_LOGARQ := HS_LogArq()
 MsUnLock()

 If !Empty(oGDGaj:aCols[nItens, nGajCodKit]) //Se tiver Kit
  DbSelectArea("GAF")
  DbSetOrder(1)
  DbSeek(xFilial("GAF") + oGDGaj:aCols[nItens, nGajCodKit])
  If GAF->GAF_CCOKIT == oGDGaj:aCols[nItens, nGajProSol]
   DbSelectArea("GFC")
   DbSetOrder(1)
   DbSeek(xFilial("GFC") + GAF->GAF_CODKIT + M->GAI_CODLOC)
   While !Eof() .and. GFC->GFC_FILIAL == xFilial("GFC") .and. GFC->GFC_CODKIT == GAF->GAF_CODKIT .and. GFC->GFC_CODLOC == M->GAI_CODLOC

    aRValTD := HS_RValTD(GFC->GFC_CCOKIT, GCZ->GCZ_CODPLA, M->GAI_CODLOC,, dDatMov)
    
    M->GD6_SEQDES := HS_VSxeNum("GD6", "M->GD6_SEQDES", 1)
    ConfirmSx8()
 
    DbSelectArea("GD6")
    DbSetOrder(1)
    RecLock("GD6", .T.)
     GD6->GD6_FILIAL := xFilial("GD6")
     GD6->GD6_CODLOC := M->GAI_CODLOC
     GD6->GD6_DATDES := dDatMov
     GD6->GD6_HORDES := cHorMov
     GD6->GD6_QTDDES := GFC->GFC_QTDKIT
     GD6->GD6_CODDES := GFC->GFC_CCOKIT
     GD6->GD6_VALDES := aRValTD[2]
     GD6->GD6_PCUDES := aRValTD[3]
     GD6->GD6_GLODES := IIf(aRValTD[4][1], "2", "0")
     GD6->GD6_CODKIT := oGDGaj:aCols[nItens, nGajCodKit]
     GD6->GD6_SEQDES := M->GD6_SEQDES
     GD6->GD6_NRSEQG := GCZ->GCZ_NRSEQG
     GD6->GD6_REGATE := M->GAI_REGATE
     GD6->GD6_FATPAR := aRValTD[4][2] 
     GD6->GD6_CODTXC := aRValTD[7]
     GD6->GD6_DESTXC := aRValTD[8]    
     GD6->GD6_LOGARQ := HS_LogArq()
    MsUnLock()
    DbSelectArea("GFC")
    DbSkip()    
   End
   
  Endif
 Endif  
 
 RestArea(aArea)
Return(Nil)

Static Function FS_DevM05()
 Local nForMM := 0, nIteDev := 1, cCodPMov := "", cAliasOld := Alias()
 Local lAchouGd5 := .T.

 DbselectArea("GBD")
 DbSetOrder(1)      
 
 M->GBD_NUMDEV := HS_VSxeNum("GBD", "M->GBD_NUMDEV", 1)
 ConfirmSx8()
  
 RecLock("GBD", .T.)
  GBD->GBD_FILIAL := xFilial("GBD")
  GBD->GBD_NUMDEV := M->GBD_NUMDEV
  GBD->GBD_REGATE := GAI->GAI_REGATE
  GBD->GBD_CODLOC := GAI->GAI_CODLOC
  GBD->GBD_DATDEV := dDatMov
  GBD->GBD_FLGDEV := "2"
  GBD->GBD_LOGARQ := HS_LogArq()
 MsUnLock()


 For nForMM := 1 To Len(oGDMM:aCols)  
  DbSelectArea("GD5")
  DbSetOrder(1)//GD5_FILIAL+GD5_SEQDES
  lAchouGd5 := DbSeek(xFilial("GD5") + oGDMM:aCols[nForMM, nMMSeqDes])    
  DbSelectArea("SD3")
  DbSetOrder(4)  //D3_FILIAL+D3_NUMSEQ+D3_CHAVE+D3_COD
  Dbseek(xFilial("SD3")+GD5->GD5_NUMSEQ)
  If oGDMM:aCols[nForMM, nMMQDevol] > 0
   cCodPMov := PadR(AllTrim(oGDMM:aCols[nForMM, IIf(lMV_ProdAlt .And. !Empty(oGDMM:aCols[nForMM, nMMProAlt]), nMMProAlt, nMMCodDes)]), Len(SB1->B1_COD))
   aMovest:= HS_MovEst("E", cCodPMov, oGDMM:aCols[nForMM, nMMQDevol], SD3->D3_LOCAL, cUserName, SD3->D3_CC,M->GBD_NUMDEV, oGDMM:aCols[nForMM, nMMNumLot], oGDMM:aCols[nForMM, nMMLoteCt], oGDMM:aCols[nForMM, nMMDtVali])
   If aMovEst[1]
    If lAchouGd5  
  	  RecLock("GD5", .F., .F.)
      If oGDMM:aCols[nForMM, nMMQDevol] == GD5->GD5_QTDDES
       DbDelete()
     	Else
       GD5->GD5_QTDDES -= oGDMM:aCols[nForMM, nMMQDevol]        
       
      EndIf
  	  MsUnlock()
    EndIf                                                               
   
    DbSelectArea("GAJ")
    DbSetOrder(1)
    If DbSeek(xFilial("GAJ") + GAI->GAI_SOLICI + oGDMM:aCols[nForMM, nMMIteSol])
     RecLock("GAJ", .F.)
      GAJ->GAJ_QTDDEV += oGDMM:aCols[nForMM, nMMQDevol]
     MsUnLock()
    Endif
   
    DbSelectArea("GBE")
    DbSetOrder(1)
    RecLock("GBE", .T.)
     GBE->GBE_FILIAL := xFilial("GBE")
     GBE->GBE_NUMDEV := M->GBD_NUMDEV
     GBE->GBE_ITEDEV := StrZero(nIteDev++, Len(GBE->GBE_ITEDEV))
     GBE->GBE_SOLICI := GAI->GAI_SOLICI
     GBE->GBE_ITESOL := oGDMM:aCols[nForMM, nMMIteSol]
     GBE->GBE_DATSOL := dDatMov  
     GBE->GBE_PRODEV := oGDMM:aCols[nForMM, nMMCodDes]
     GBE->GBE_QTDADV := oGDMM:aCols[nForMM, nMMQDevol]
     GBE->GBE_QTDDEV := oGDMM:aCols[nForMM, nMMQDevol]
     GBE->GBE_SEQDES := GD5->GD5_SEQDES
     GBE->GBE_LOGDEV := HS_LogArq()
     GBE->GBE_LOGARQ := HS_LogArq()
    MsUnlock()
          
   Endif
  Endif 
 Next
 
 DbSelectArea(cAliasOld)
Return(M->GBD_NUMDEV)

Function HS_LegM05()
 BrwLegenda(cCadastro, STR0007, {{"BR_VERDE"   , STR0025}, ; //"Legenda"###"Nใo atendida"
                                 {"BR_AMARELO" , STR0026}, ; //"Atendimento parcial"
                                 {"BR_VERMELHO", STR0027},;  //"Atendimento Total"
                                 {"BR_MARRON", STR0034},; //ATENDIMENTO PARCIAL FECHADO //"Atendimento Parcial Fechado"
                                 {"BR_CINZA", STR0043},; // Atendimento Encerrado
                                 {"BR_PRETO", STR0037}}) //"Urgente"
                                 
Return(.T.)

Static Function FS_VerGuia()
 Local cAliasOld := Alias()
 Local lRet := .T.
 If M->GAI_REQUIS == "1"
  DbSelectArea("GCZ")
  DbSetOrder(9)            
  If !(lRet := DbSeek(xFilial("GCZ") + "0" + M->GAI_REGATE)) // Procura primeira guia em aberto.
  	HS_MsgInf(STR0028, STR0008, STR0001) //"Nใo foi encontrada nenhuma guia em aberto para confirmar o atendimento da solicita็ใo"###"###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
  EndIf
  DbSelectArea(cAliasOld)
 EndIf
Return(lRet)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ      ATIVA FILTRO DO BROWSE                                             ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function HS_ValP1()
 Local lRet := .F.
 If MV_PAR01 == 2
  If !Empty(MV_PAR02)
   lRet := .T.
  Else
  	HS_MsgInf(STR0035, STR0008, STR0001) //"Se Finaliza Solicitacao o Motivo e Obrigatorio..."###"Atencao"###//"Atendimento de solicita็oes Mat/Med"
  EndIf
 Else
  lRet := .T.
 EndIf
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ      ATIVA FILTRO DO BROWSE                                             ฑฑ
ฑฑ      AUTHOR: MARCELO JOSE 06/09/2005                                    ฑฑ
ฑฑ      Alterado : Cibele Peria 13/09/2005                                 ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FS_FilM05(cPerg, lSetFilter)
 Local lRet        := .F.
 Local oObjMBrw    := GetObjBrow()
 Local cCodLoc_Sol := ""
   
 cGCSTipLoc := "A" 
 
 DbSelectArea("SX1")
 DbSetOrder(1)
 DbSeek(cPerg + "01")
 RecLock("SX1", .F.)
  SX1->X1_CNT01 := SPACE(SX1->X1_TAMANHO)
 MsUnLock()                
 DbSeek(cPerg + "02")
 RecLock("SX1", .F.)
  SX1->X1_CNT01 := SPACE(SX1->X1_TAMANHO)
 MsUnLock()                

 If (lRet := Pergunte(cPerg))
  cCodLoc_Far := mv_par01
  cCodLoc_Sol := mv_par02  
  dDatSol_De  := mv_par03
  dDatSol_Ate := mv_par04

  cFilM05 := "GAI_FILIAL = '" + xFilial("GAI") + "'"

  DbSelectArea("GCS")
  DbSetOrder(1)
  DbSeek(xFilial("GCS") + cCodLoc_Far)
  
  If !Empty(GCS->GCS_ARMSET)
   cFilM05 += " AND GAI_ALMORI = '" + GCS->GCS_ARMSET + "'"
  Endif 

  If !Empty(cCodLoc_Sol)
   cFilM05 += " AND GAI_CODLOC = '" + cCodLoc_Sol + "'"
  Endif
  cFilM05 += " AND GAI_DATSOL BETWEEN '" + DTOS(dDatSol_De) + "' AND '" + DTOS(dDatSol_Ate) + "'"
  
  If lSetFilter
   SetMBTopFilter("GAI", cFilM05)
   oObjMBrw:GoTop()
   oObjMBrw:Refresh()
  EndIf
 EndIf
 DbSelectArea("GAI")
 
 cGCSTipLoc := "0123456789C"
    
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑ      Valida as perguntas do grupo HSPM5B                                ฑฑ
ฑฑ      AUTHOR: Cibele Peria - 21/09/05                                    ฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function HS_VHSPM5B(nPar)
 Local cCodLoc := IIF(nPar==1, mv_par01, mv_par02)
 Local lRet    := .T.
 
 If nPar == 1 .and. Empty(cCodLoc)
  HS_MsgInf(STR0029,STR0008,STR0057 ) //"Por favor, informe o codigo do setor."###"Atencao" //"Valida็ใo de perguntas"
  lRet := .F.
   
 ElseIf !Empty(cCodLoc)
  DbSelectArea("GCS")
  DbSetORder(1)
  If !DbSeek(xFilial("GCS") + cCodLoc)
   HS_MsgInf(STR0030,STR0008,STR0057) //"Setor nao cadastrado"###"Atencao" //"Valida็ใo de perguntas"
   lRet := .F.
              
  ElseIf nPar == 1 .and. GCS->GCS_TIPLOC <> "A" //Diferente de setor do tipo FARMACIA
   HS_MsgInf(STR0031,STR0008,STR0057) //"Setor invalido. Informe um setor do tipo 'Farmacia'."###"Atencao" //"Valida็ใo de perguntas"
   lRet := .F.

  ElseIf nPar == 2 .and. GCS->GCS_TIPLOC == "A"
   HS_MsgInf(STR0032,STR0008,STR0057) //"Tipo do setor invalido (Farmacia).""###"Atencao" //"Valida็ใo de perguntas"
   lRet := .F.
  
  Endif
 Endif
 
 cGCSTipLoc := IIF(lRet, IIF(nPar==1, "0123456789C", "A"), cGCSTipLoc)
  
Return(lRet)                                                                   

/************************************************************************************************************/
Function HS_RelM05() 

  HSPAHR03(GAI->GAI_SOLICI,,,,cCodLoc_Far)

Return            

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHฟ
//ณFuncao que fara a chamada da Rotina de Fichas de atendimentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤHู
Function HS_FicM05() 

  HSPAHP44(.F., cCodLoc_Far)

Return                                                          

Function HS_GrvNPac()
                
 If MsgyesNo(STR0038) //"Confirma processamento"
  Processa({|| FS_GrvNPac()})          
 EndIf 
 
Return(Nil)                 

Static Function FS_GrvNPac()

  /* Grava o nome do paciente na GAI */
 DBSelectArea("GAI")
 DBSetOrder(1)
 DBSeek(xFilial("GAI"))     
 
 ProcRegua(GAI->(RecCount()))

 While !Eof() .And. GAI->GAI_FILIAL == xFilial("GAI")
 
  IncProc(STR0039 + GAI->GAI_REGATE + "]") //"Grv. nome do paciente na GAI ["
 
  If !Empty(GAI->GAI_REGATE)
  
   RecLock("GAI", .F.)
    GAI->GAI_NOMPAC := HS_IniPadr("GCY", 1, GAI->GAI_REGATE, "GCY_NOME",, .F.)
   MsUnLock()
   
  EndIf 
                                                     
  DBSkip()
 End
 
 /* Grava o nome do paciente na GCZ */
 DBSelectArea("GCZ")
 DBSetOrder(1)
 DBSeek(xFilial("GCZ"))     
 
 ProcRegua(GCZ->(RecCount()))
 While !Eof() .And. GCZ->GCZ_FILIAL == xFilial("GCZ")
 
  IncProc(STR0042 + GCZ->GCZ_REGGER + "]")  //"Grv. nome do paciente na GCZ ["
   
  If Empty(GCZ->GCZ_NOME) 
   RecLock("GCZ", .F.)
    GCZ->GCZ_NOME := HS_IniPadr("GBH", 1, GCZ->GCZ_REGGER, "GBH_NOME",, .F.)
   MsUnLock()
  Endif 
   
  DBSkip()
 End
Return(Nil)

Function HS_ProAlt(cCodProSol)
Local aAreaOld := GetArea()
Local cCodProAlt := ""

DbSelectArea("GBI")
DbSetorder(1)//GBI/1
DbSeek(xFilial("GBI") + PadR(AllTrim(cCodProSol), Len(GBI->GBI_PRODUT)))
If !EMPTY(GBI->GBI_FARMAC)
 DbSelectArea("GA0")
 DbSetorder(1)//GA0/1
 DbSeek(xFilial("GA0") + GBI->GBI_FARMAC)
 If !EMPTY(GA0->GA0_PROPAD)
  cCodProAlt := GA0->GA0_PROPAD
 EndIf
EndIf

RestArea(aAreaOld)

Return(cCodProAlt)

Static Function FS_TotQDev(cProSol, lLote, cLoteCt, cNumLot, dDtVali)
Local nItens := 0, nQtdTot := 0

 For nItens := 1 to Len(oGDMM:aCols)
 
  If lLote 
   If !(oGDMM:aCols[nItens, nMMCodDes] == cProSol .And. ;
        oGDMM:aCols[nItens, nMMLoteCt] == cLoteCt .And. ;
        oGDMM:aCols[nItens, nMMNumLot] == cNumLot .And. ;
        oGDMM:aCols[nItens, nMMDtVali] == dDtVali)
    Loop
   Endif
  ElseIf oGDMM:aCols[nItens, nMMCodDes] <> cProSol
   Loop
  Endif 
  
  nQtdTot += oGDMM:aCols[nItens, nMMQtdDes] - oGDMM:aCols[nItens, nMMQDevol]

 Next

Return(nQtdTot)       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | HS_TraM05บ Autor ณ Mario Arizono      บ Data ณ15/02/06     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Transferencia de Produtos entre farmacias                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_TraM05(cAliasM05, nRegM05, nOpcM05)
 Local cChave    := ""
 Local cCond     := ""
 Local cLstCpo   := ""
 Local cElimina  := ""
 Local cDespesas := ""
 Local aCampos   := {}
 Local cSQL      := ""     
 Local aSize     := {}, aObjects := {}, aInfo := {}, aPObjs := {}
 Private oCodSet, oDesSet, oCodAlm, oDesAlm
 Private cCodTra     := ""
 Private cNomTra     := ""
 Private cCodAlm     := ""
 Private cDesAlm     := ""
 Private lCbTra      := .F.
 Private aHeader     := {}
 Private aCols       := {}
 Private nUPro       := 0
 Private aRecNo      := {}
 Private oGAI
 

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Montar o aHeader das despesas         ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 aCampos := {"GAI_IDMARC","GAI_SOLICI", "GAI_REQUIS", "GAI_REGATE", "GCY_NOME", "GAI_CODLOC", "GCS_NOMLOC",;
             "GAI_ALMORI","GAI_DSALMO"}   
 aHeader := FS_GerHead(aCampos, aHeader)
 nUDes   := len(aCampos)

 cSQL  := "SELECT GAI_FLGATE, GAI_IDMARC, GAI_SOLICI, GAI_REQUIS, GAI_REGATE, GAI_CODLOC, GAI_ALMORI, GAI_ALMSOL, "
 cSQL  += " GAI_URGENC, GAI_NOMPAC, GAI.R_E_C_N_O_, GCS_NOMLOC, SX5.X5_DESCRI"
 cSQL  += " FROM " + RetSQLName("GAI") + " GAI"
 cSQL  += " JOIN " + RetSQLName("GCS") + " GCS ON GCS.GCS_CODLOC = GAI.GAI_CODLOC AND GCS.GCS_FILIAL = '" + xFilial("GCS") + "' AND GCS.D_E_L_E_T_ <> '*' "
 cSQL  += " JOIN " + RetSQLName("SX5")+ "  SX5 ON SX5.X5_TABELA = 'AL' AND SX5.X5_CHAVE = GAI.GAI_ALMORI AND SX5.X5_FILIAL = '" + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ <> '*' "
 cSQL  += " WHERE GAI.GAI_FILIAL = '" + xFilial("GAI") + "' AND GAI.D_E_L_E_T_ <> '*'"
 cSQL  += " AND GAI.GAI_FLGATE IN ('0','1') " 
 cSQL  += " AND GAI.GAI_DATSOL BETWEEN '" + DTOS(dDatSol_De) + "' AND '" + DTOS(dDatSol_Ate) + "' " 
 cSQL  += " AND GAI.GAI_ALMORI IN (SELECT GCS_ARMSET FROM " + RetSQLName ("GCS")+ " GCS"
 cSQL  += " WHERE GCS.GCS_FILIAL = '" + xFilial("GCS") + "' AND GCS.D_E_L_E_T_ <> '*'"
 cSQL  += " AND GCS.GCS_CODLOC = '" + cCodLoc_Far + "')"
 cSQL  += " ORDER BY GAI_SOLICI "
 
 TCQUERY cSQL NEW ALIAS "QRY"  
 
 DbSelectArea("QRY")
 DbGoTop()

 While !Eof()
 
  aAdd(aCols, {"LBNO", QRY->GAI_SOLICI, QRY->GAI_REQUIS, QRY->GAI_REGATE,QRY->GAI_NOMPAC, QRY->GAI_CODLOC,;
  QRY->GCS_NOMLOC, QRY->GAI_ALMORI, QRY->X5_DESCRI,QRY->GAI_FLGATE, QRY->GAI_ALMSOL, QRY->GAI_URGENC})
  aAdd(aRecNo, QRY->R_E_C_N_O_)

  DbSkip()
 End
 
 If len(aCols) == 0
  HS_MsgInf(STR0047,STR0008,STR0048)//"Nao existem registros para serem mostrados"###"Atencao"###"Transferencia entre farmacias"  
  DbSelectArea("QRY")
  DbCloseArea()
  Return()
 Endif
 cGCSTipLoc := "A"
 cCodTra := Space(LEN(QRY->GAI_CODLOC))
 cNomTra := Space(LEN(QRY->GCS_NOMLOC))
 cCodAlm := Space(LEN(QRY->GAI_ALMORI))
 cDesAlm := Space(50) 
 nOpcA := 0    
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 020, .T., .T. } )	                            
 AAdd( aObjects, { 100, 080, .T., .T. } )	
  
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )
 
 
 DEFINE MSDIALOG oDlgG TITLE OemToAnsi(STR0048) From aSize[7], 0 To aSize[6], aSize[5]	PIXEL of oMainWnd //"Transferencia entre farmacias"  

  @ 25,250 CheckBox oCbG Var lCbTra Prompt STR0049 SIZE 50, 10 OF oDlgG PIXEL On Click (FS_MarcT(lCbTra)) //"Marca Todos"
  
  @ 20,004 SAY OemToAnsi(STR0050) OF oDlgG PIXEL COLOR CLR_BLUE   //"Setor Transf."
  
  @ 20,044 MSGET oCodSet VAR cCodTra PICTURE "@!" F3 "GCS" VALID FS_VLDTRA() SIZE 25,9  OF oDlgG PIXEL COLOR CLR_BLACK                                            
  @ 20,085 MSGET oDesSet VAR cNomTra PICTURE "@!" SIZE 120,9 OF oDlgG PIXEL COLOR CLR_BLACK WHEN .F.   
  
  @ 35,004 SAY OemToAnsi(STR0051) OF oDlgG PIXEL COLOR CLR_BLUE  //"Almox. Transf."
  
  @ 35,044 MSGET oCodAlm VAR cCodAlm PICTURE "@!" SIZE 18,9  OF oDlgG PIXEL COLOR CLR_BLACK WHEN .F.                                           
  @ 35,085 MSGET oDesAlm VAR cDesAlm PICTURE "@!" SIZE 120,9 OF oDlgG PIXEL COLOR CLR_BLACK WHEN .F. 
  oGAI := MsGetDados():New(aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], nOpcM05, , ,"",.F.,"GAI_IDMARC",,,len(aCols))
  
  oGAI:oBrowse:align := CONTROL_ALIGN_BOTTOM 
  oGAI:oBrowse:BlDblClick := {|| FS_Marc(oGAI:oBrowse:nAt)}   
  
   
 ACTIVATE MSDIALOG oDlgG CENTERED ON INIT EnchoiceBar(oDlgG, {|| nOpcA := 1,;
 																																																												IIF(FS_TUDOOK(), oDlgG:End(),nOpcA := 0)},;
 																																																											 {|| nOpcA := 0, oDlgG:End()})

 DbSelectArea("QRY")
 DbCloseArea()

 If nOpcA == 1
  FS_GerTra()
 Endif
 nOpcA := 0  
  
Return()
             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GerHead  บ Autor ณ Mario Arizono      บ Data ณ 15/02/06    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao que monta aHeader                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   
Static Function FS_GerHead(aCampos, aHeader)
 Local nForCampos := 0
       
                       
 DbSelectArea("SX3")
 DbSetOrder(2)

 For nForCampos := 1 to len(aCampos)
   DbSeek(aCampos[nForCampos])
   aAdd(aHeader, { IIF (aCampos[nForCampos]<> "GAI_IDMARC",TRIM(X3Titulo())," ")	, ;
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
                
 Next nForCampos

Return(aHeader)    


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_MarcT บ Autor ณ Mario Arizono      บ Data ณ  15/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca todas as solicitacoes no browse             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MarcT(lMar)
 Local cVal := IIF(lMar, "LBTIK", "LBNO"), nForaCols := 0

 For nForACols := 1 to len(aCols)
  aCols[nForACols,1] := cVal
 Next
  
 oGAI:oBrowse:Refresh()   

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_Marc  บ Autor ณ Mario Arizono      บ Data ณ  15/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca solicitacoes                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Marc(nMar)
                         
 IF aCols[nMar,1]== "LBNO"
  aCols[nMar,1]:= "LBTIK"
 Else
  aCols[nMar,1]:= "LBNO"
 Endif     
  
 oGAI:oBrowse:Refresh()

Return() 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_GerTraบ Autor ณ Mario Arizono      บ Data ณ  15/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza Transferencia de produtos                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
      
Static Function FS_GerTra()
 Local nFor     := 0 , nGaj := 0
 Local oObjMBrw := GetObjBrow()
 Local aColGaj  := {}
   
 DbSelectArea("GAI") 
 DbSetOrder(1)    
    
 For nFor := 1 to len(aCols)
  If aCols[nFor,1] == "LBTIK"
   Dbseek(xFilial("GAI")+aCols[nFor,2])
   Begin Transaction
    If aCols[nFor,10] <> "0"
     RecLock("GAI",.F.)
      GAI->GAI_FLGATE := "2"
  		 MsUnlock()
  		 
  		 DbSelectArea("GAJ") 
     DbSetOrder(1)
  		 Dbseek(xFilial("GAJ")+aCols[nFor,2])
  		 While GAJ->GAJ_SOLICI == aCols[nFor,2]  
  		  AADD(aColGaj,{GAJ->GAJ_SOLICI,GAJ->GAJ_QTDDEV, GAJ->GAJ_PROSOL, GAJ->GAJ_QTDSOL, GAJ->GAJ_QTDATE,;
      GAJ->GAJ_PROALT, GAJ->GAJ_CODJUS, GAJ->GAJ_CODKIT, GAJ->GAJ_LOTEFO, GAJ->GAJ_LOTECT, GAJ->GAJ_NUMLOT,;
      GAJ->GAJ_DTVALI, GAJ->GAJ_ITESOL})
  	
  		  DbSkip()
  		 EndDo
  		 DbSelectArea("GAI") 
     M->GAI_SOLICI := HS_VSxeNum("GAI", "M->GAI_SOLICI", 1)
     ConfirmSx8()
     RecLock("GAI",.T.)
      GAI->GAI_FILIAL := xFilial("GAI")
  		 	GAI->GAI_SOLICI := M->GAI_SOLICI
  			 GAI->GAI_ALMORI := cCodAlm
  			 GAI->GAI_REQUIS := aCols[nFor,3] 
  			 GAI->GAI_ALMSOL := aCols[nFor,11]
  			 GAI->GAI_REGATE := aCols[nFor,4]
  			 GAI->GAI_NOMPAC := aCols[nFor,5]
  			 GAI->GAI_CODLOC := aCols[nFor,6]
  			 GAI->GAI_DATSOL := dDataBase
  		 	GAI->GAI_HORSOL := Time()
  			 GAI->GAI_FLGATE := "0"
  			 GAI->GAI_URGENC := aCols[nFor,11]     
  			 GAI->GAI_CDLOCT := cCodLoc_Far
      GAI->GAI_ALMORT := aCols[nFor,8]
  			 GAI->GAI_LOGARQ := HS_LogArq()
 		  MsUnLock() 
      
     DbSelectArea("GAJ") 
     DbSetOrder(1)   
     For nGaj := 1 to len(aColGaj)                      
      Dbseek(xFilial("GAJ")+aColGaj[nGaj,1]+aColGaj[nGaj,13])   
      If acolGaj[nGaj,5] == 0
       Reclock("GAJ",.F.)
        GAJ->GAJ_SOLICI := M->GAI_SOLICI
        GAJ->GAJ_ITESOL := StrZero(nGaj, Len(GAJ->GAJ_ITESOL)) 
       MsUnlock()
      Else
       If acolGaj[nGaj,4] > acolGaj[nGaj,5]
        Reclock("GAJ",.F.)
         GAJ->GAJ_QTDSOL := acolGaj[nGaj,5]
        MsUnlock()
                 
        RecLock("GAJ",.T.)
         GAJ->GAJ_FILIAL := xFilial("GAJ")
   					 GAJ->GAJ_SOLICI := M->GAI_SOLICI
   					 GAJ->GAJ_ITESOL := StrZero(nGaj, Len(GAJ->GAJ_ITESOL)) 
  					  GAJ->GAJ_PROSOL := acolGaj[nGaj,3]
   					 GAJ->GAJ_QTDSOL := acolGaj[nGaj,4] - acolGaj[nGaj,5]
         GAJ->GAJ_CODJUS := acolGaj[nGaj,7]
   					 GAJ->GAJ_CODKIT := acolGaj[nGaj,8]
   					 GAJ->GAJ_LOTEFO := acolGaj[nGaj,9]
   			 	 GAJ->GAJ_LOTECT := acolGaj[nGaj,10]
   					 GAJ->GAJ_NUMLOT := acolGaj[nGaj,11]
   					 GAJ->GAJ_DTVALI := acolGaj[nGaj,12]
   					 GAJ->GAJ_PROALT := acolGaj[nGaj,6]
   					 GAJ->GAJ_QTDDEV := acolGaj[nGaj,2]   
   					 GAJ->GAJ_LOGARQ := HS_LogArq()
        MsUnlock()                         
       Endif
      Endif 
     Next nGaj      	
    Else 
     RecLock("GAI", .F.)
      GAI->GAI_ALMORI := cCodAlm
      GAI->GAI_CDLOCT := cCodLoc_Far
      GAI->GAI_ALMORT := aCols[nFor,8]
      GAI->GAI_LOGTRA := HS_LogArq()
     MsUnlock()
    Endif
   
   End Transaction
  Endif 
  aColGaj := {} 
  DbSelectArea("GAI") 
 Next nFor
  
  
  SetMBTopFilter("GAI", cFilM05)
  oObjMBrw:GoTop()
  oObjMBrw:Refresh()
Return()                           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FS_VLDTRAบ Autor ณ Mario Arizono      บ Data ณ  16/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida setor de transferencia                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/                                                       
Static Function FS_VLDTRA()
 Local lRet := .T.
 Local aArea:= GetArea()
  
 DbSelectArea("GCS")
 DbSetORder(1)
 If !DbSeek(xFilial("GCS") + cCodTra)
  HS_MsgInf(STR0030, STR0008, STR0058) //"Setor nao cadastrado"###"Atencao" //"Valida setor de transferencia"
  lRet := .F.   
 ElseIf GCS->GCS_TIPLOC <> "A" //Diferente de setor do tipo FARMACIA
  HS_MsgInf(STR0031, STR0008,STR0058)//"Setor invalido. Informe um setor do tipo 'Farmacia'."###"Atencao" //"Valida setor de transferencia"
  lRet := .F.
 Else
  If cCodLoc_Far <> cCodTra
   HS_SeekRet("GCS","cCodTra",1,.F.,{"cNomTra","cCodAlm"},{"GCS_NOMLOC","GCS_ARMSET"})
   If !HS_SeekRet("SX5","'AL'+cCodAlm",1,.F.,"cDesAlm","X5_DESCRI") 
    HS_MsgInf(STR0052, STR0008, STR0058) //"Amoxarifado nao encontrado para este setor"###"Atencao"  //"Valida setor de transferencia"
    lRet := .F.
   Endif 
  Else
   HS_MsgInfo(STR0053, STR0008, STR0058) //"Transferencia nao permitida pois setor escolhido e igual ao setor atual"###Atencao //"Valida setor de transferencia"
   lRet := .F.
  Endif
 Endif
  If !lRet
   cNomtra := Space(len(cNomTra))
   cCodAlm := Space(len(cCodAlm))
   cDesAlm := Space(len(cDesAlm))  
   oCodAlm:Refresh()
   oDesalm:Refresh()
   oDesSet:Refresh()
  Endif 
  RestArea(aArea)  
Return(lRet)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_TudoOK บ Autor ณ Mario Arizono      บ Data ณ  17/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verificacao de validade da confirmacao                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Agenda Ambulatorial)             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_TudoOK()
 Local lRet := .T., nForaCols := 1, nPos := 0

 nPos := aScan(aCols, {| aVet | aVet[1] == "LBTIK"})
 If len(aCols) <> 0
  If nPos == 0 .AND. !Empty(cCodTra) 
   HS_MsgInfo(STR0054, STR0008, STR0059)  //"Nenhuma solicitacao selecionada"###"Atencao" //"Verificacao de validade da confirmacao"
   lRet := .F.
  ElseIf nPos <> 0 .AND. Empty(cCodTra)
   HS_MsgInfo(STR0055, STR0008, STR0059)  //"Selecione um setor para transferencia"###"Atencao" //"Verificacao de validade da confirmacao"
   lRet := .F.
  ElseIf nPos == 0 .AND. Empty(cCodTra)
   HS_MsgInfo(STR0056, STR0008,STR0059)  //"Nenhuma solicitacao e setor selecionado"###"Atencao" //"Verificacao de validade da confirmacao"
   lRet := .F.
  Endif
 Endif 
   
Return(lRet)   

Function HS_M05VSKit(aKit, cLocal, nQtdSol)
 Local aArea   := GetArea()
 Local lRet    := .T.
 Local cProdut := ""
 Local nQtdKit := 0
 Local nForK   := 0

 Private aLotes     := Array(len(aKit), 4) 
 Private nPosPK     := 0
 Private __aRLote   := {{"aLotes[nPosPK, 1]", "SB8->B8_NUMLOTE"}, ;
                        {"aLotes[nPosPK,, 2]", "SB8->B8_LOTEFOR"}, ;
                        {"aLotes[nPosPK, 3]", "SB8->B8_LOTECTL"}, ;
                        {"aLotes[nPosPK, 4]", "SB8->B8_DTVALID"}}


 For nForK := 1 to len(aKit)
  nPosPK  := nForK
  cProdut := aKit[nFork, 1]
  nQtdKit := aKit[nFork, 2] * nQtdSol
  
  DbSelectArea("GBI")
  DbSetOrder(1)
  DbSeek(xFilial("GBI") + cProdut)
  
  If GBI->GBI_MOVEST == "0"  //0=Nao movimenta estoque
   Loop
  Endif
  
  If Rastro(cProdut, cLocal)
   If !(lRet := HS_SelLote(cProdut, cLocal, nQtdSol, .T.))
    HS_MsgInf(STR0022 + cProdut + STR0060, STR0008, STR0059) //"Item ["###"] do Kit nao possui saldo suficiente no armazem"###"Atencao"###"Verificacao de validade da confirmacao"    
    Exit
   Endif
  
  ElseIf !HS_M05VSld(cProdut, cLocal, nQtdSol)
   Exit
   
  Endif 

 Next nForK
 
 If !lRet
  aLotes := {}
 Endif 
 
 RestArea(aArea)
Return({lRet, aLotes})
           
Function HS_ValDat(nOpcM05,cRegate, dDatAte, cHorAte,cSeqDes, cMsg)
 Local cMovAlta := IIf(nOpcM05 <> 4, GetNewPar("MV_DEVALTA","S"),AllTrim(GetMv("MV_LMMALTA")))
 Local dMvUlmes := GETMV("MV_ULMES")
 Local lRet     := .T.
 Local aArea    := GetArea()

 If M->GAI_REQUIS == "1"

  dDatMov := dDatabase
  cHorMov := Time()
    
  DbSelectArea("GCY")
  DbSetOrder(1)// filial+ regate
  DbSeek(xFilial("GCY")+ cRegate)
 
  If nOpcM05 == 4 
   If GCY->GCY_ATENDI == "2"
    dDatMov := GCY->GCY_DATATE
    cHorMov := GCY->GCY_HORATE
   Endif 
   dDatAte := GCY->GCY_DATATE
   cHorAte := GCY->GCY_HORATE
  Else
   DbSelectArea("GD5")
   DbSetOrder(1)
   DbSeek(xFilial("GD5")+ cSeqDes)
  Endif 
 
  DbSelectArea("GCZ")
  DbSetOrder(2) //filial+regate
  If DbSeek(xFilial("GCZ")+ GCY->GCY_REGATE + "0"+IIf(nOpcM05 == 4,"", GD5->GD5_NRSEQG))  
   If !EMPTY(GCY->GCY_TPALTA)
    If cMovAlta == "N"
     HS_MsgInf(STR0066, STR0008, STR0001) //"O atendimento jแ estแ em alta"##"Atencao"##"Atendimento de solicita็oes Mat/Med"
     lRet:=.F.
    Else
     If GCY->GCY_ATENDI <> "2" 
      dDatMov := GCY->GCY_DATALT
      cHorMov := GCY->GCY_HORALT   
     Else
      If nOpcM05 <> 4
       dDatMov := GCY->GCY_DATALT
       cHorMov := GCY->GCY_HORALT   
      Endif 
     Endif 
    Endif 
   Endif
   If !(lRet := !(dDatMov < dDatAte .Or. (dDatMov == dDatAte .And. cHorMov < cHorAte)))
    HS_MsgInf(cMsg + STR0064, STR0008, STR0061) //"Inconsist๊ncia de data/ hora"###"Aten็ใo"###"nใo pode ser anterior a data do atendimento"
   ElseIf !(lRet := !(dDatMov > dDataBase .Or. (dDatMov == dDataBase .And. cHorMov > Time())))
    HS_MsgInf(cMsg + STR0062, STR0008, STR0061) //"Inconsist๊ncia de data/ hora"###"Aten็ใo"###" nใo pode ser posterior a data corrente"
   ElseIf !Empty(dMvUlmes) .AND. !(lRet := !(!(dDatMov > dMvUlmes)))
    HS_MsgInf(cMsg + STR0067, STR0008, STR0068) //" ้ menor ou igual ao ๚ltimo fechamento de estoque, nใo serแ possํvel efetuar o lan็amento."###"###"Atencao" 
   ElseIf !Empty(GCY->GCY_DATALT) .And. !(lRet := !(dDatMov > GCY->GCY_DATALT .Or. (dDatMov == GCY->GCY_DATALT .And. cHorMov > GCY->GCY_HORALT)))
    HS_MsgInf(cMsg + STR0065, STR0008, STR0061) //"Inconsist๊ncia de data/ hora"###"Aten็ใo"###" nใo pode ser posterior a data da alta"    
   Endif
  Else
   HS_MsgInf(STR0069, STR0008, STR0070)//"Nใo existe nenhuma guia em aberto para este atendimento"##"Atencao"##"Inconsist๊ncia do status da guia"
   lRet := .F.
  Endif   
 EndIf

 RestArea(aArea)
Return(lRet)  

  /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldDev บ Autor ณ Mario Arizono      บ Data ณ  30/05/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validacao quando nenhum item for devolvido.                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldDev(aDev)
 Local lRet := .T.
 Local nPos := 0
 
 nPos := Ascan(oGDMM:aCols,{|aVet| aVet[nMMQdevol] > 0})
 If nPos == 0   
  HS_MsgInf( STR0076, STR0008, STR0077) //"Nenhum item foi devolvido!"##"Atencao"##"Devolu็ใo mat/med"
  lRet := .F.
 Endif  
   
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_M05VPROบ Autor ณ Mario Arizono      บ Data ณ  05/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica no acols dos itens se o produto digitado, e o     บฑฑ
ฑฑบ          ณ produto principal ou alternativo, para validacao do estoqueบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Farmacia)                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_M05VPRO(cCodBar, nOpcM05)
 
 Local nPosGD  := 0
 Local aArea   := GetArea()
 Local cProMov := "" 
 Local cProAlt := "", cProPri := ""
 Local aMovPro := {}
 Local nProsol := IIf (StrZero(nOpcM05,2) $ ("05/06"), nMMCodDes, nGajProsol)
 Local nProAlt := IIf (StrZero(nOpcM05,2) $ ("05/06"), nMMProalt, nGajProalt)
 Local oMov    := IIf (StrZero(nOpcM05,2) $ ("05/06"), oGDMM, oGDGaj)
 Local nUMov   := IIf (StrZero(nOpcM05,2) $ ("05/06"), nUMM, nUGaj)
 If!HS_SeekRet("SB1", "'" + cCodBar + "'", 5, .F.)
		If HS_SeekRet("GAP", "'" + cCodBar + "'", 1, .F.)
   HS_SeekRet("SB1", "GAP->GAP_CODIGO", 1, .F.)
  Endif
 Endif
 cProMov := SB1->B1_COD
 If nOpcM05 <> 3
  nPosGD := aScan(oMov:aCols, {| aVet | aVet[nProAlt] == cProMov .And. !aVet[nUMov + 1]})
  If nPosGD == 0   
   If (nPosGD := aScan(oMov:aCols, {| aVet | aVet[nProSol] == cProMov .And. !aVet[nUMov + 1]})) > 0
    cProPri :=  oMov:aCols[nPosGD, nProsol]
    cProAlt :=  IIF(EMPTY(oMov:aCols[nPosGD, nProAlt]), HS_PROALT(cProPri), oMov:aCols[nPosGD, nProAlt])
   Endif
  Else
   cProPri :=  oMov:aCols[nPosGD, nProsol]
   cProAlt :=  oMov:aCols[nPosGD, nProAlt]     
  Endif     
 Else
  If !Empty(cProalt := HS_PROALT(cProMov))
   AADD(aMovPro,{cProMov, cProAlt})
  Endif 
 Endif 
 If nPosGD <> 0
  AADD(aMovPro,{cProPri, cProAlt})
 Endif
 RestArea(aArea)  
Return(aMovPro)                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VLDLOTEบ Autor ณ Mario Arizono      บ Data ณ  10/01/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida se o produto podera ser atendido por outro lote     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar (Farmacia)                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/  	                          	                                         

Static Function FS_VLDLOTE(cCodPro)
 Local aArea  := GetArea()
 Local nPosGD := 0, nResto := 0, nPosIni := 0
 Local cProsol:= "" , cProalt := "", cDProsol := "", cDProalt := "", cCbMatm := ""

 If (nPosIni :=  aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] == cCodPro + Space(Len(GAJ->GAJ_LOTEFO) + Len(GAJ->GAJ_LOTECT) + Len(GAJ->GAJ_NUMLOT)) .And. !aVet[nUGaj + 1] })) == 0
  If (nPosIni :=  aScan(oGDGaj:aCols, {| aVet | aVet[nGajProAlt] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] + DToS(aVet[nGajDtVali]) == cCodPro + __cLoteFo + __cLoteCt + __cNumLot + DToS(__dDtVali) .And. aVet[nGajQAtend] > 0})) == 0
   nPosIni :=  aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] + aVet[nGajLoteFo] + aVet[nGajLoteCt] + aVet[nGajNumLot] + DToS(aVet[nGajDtVali]) == cCodPro + __cLoteFo + __cLoteCt + __cNumLot + DToS(__dDtVali) .And. aVet[nGajQAtend] > 0}) 
  Endif
 Endif
  
 If nPosIni == 0 
  If (nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProAlt] == cCodPro .And.  !aVet[nUGaj + 1] .And. aVet[nGajQtdSol] > aVet[nGajQtdAte]})) == 0
   nPosGD := aScan(oGDGaj:aCols, {| aVet | aVet[nGajProSol] == cCodPro .And.  !aVet[nUGaj + 1] .And. aVet[nGajQtdSol] > aVet[nGajQtdAte]})
  Endif
 Endif
 
 If nPosGD <> 0
  nResto  := oGdGaj:aCols[nPosGD,nGAJQtdSol] - oGdGaj:aCols[nPosGD,nGAJQtdAte]
  cProsol := oGdGaj:aCols[nPosGD,nGAJProSol]
  cProalt := oGdGaj:aCols[nPosGD,nGAJProalt]
  cDProsol:= oGdGaj:aCols[nPosGD,nGajDesPro]
  cDProalt:= oGdGaj:aCols[nPosGD,nGajDPralt]
  cCbMatM := oGdGaj:aCols[nPosGD,nGajCbMatm]
  oGdGaj:aCols[nPosGD,nGAJQtdSol] := oGdGaj:aCols[nPosGD,nGAJQtdAte]      
  
  If  !Empty(oGdGaj:aCols[nPosGD,nGAJQAtend])
   oGDGaj:aCols[nPosGD, nUGaj + 1] := .T.
  Endif
  oGDGaj:AddLine(.T.,.F.)
  oGDGaj:lNewLine := .F.
  nPosGD := Len(oGDGaj:aCols)            
  
  oGDGaj:aCols[nPosGD, nGajQtdSol] := nResto
  oGDGaj:aCols[nPosGD, nGajProSol] := cProsol
  oGDGaj:aCols[nPosGD, nGajDesPro] := cDProsol
  oGDGaj:aCols[nPosGD, nGajCbMatm] := cCbMatM
  oGdGaj:oBrowse:Refresh()

 Endif

 RestArea(aArea)
Return(nPosGd)
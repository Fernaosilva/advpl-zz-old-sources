#INCLUDE "HSPAHM04.ch"
#include "protheus.CH"

Function HSPAHM04()
 Local bKeyF12   := SetKey(VK_F12, {|| FS_FilM04(.T.) } )
 Local aCores := {{"GAI->GAI_FLGATE == '0'", 'BR_VERDE'   }, ;	    
                  {"GAI->GAI_FLGATE == '1'", 'BR_AMARELO' }, ;
                  {"GAI->GAI_FLGATE == '2'", 'BR_VERMELHO'}, ;
                  {"GAI->GAI_FLGATE == '4'", 'BR_CINZA'   }}

 Private cCadastro := STR0001 //"Solicitacao de materiais e medicamentos"
 Private cFilM04 := ""
 Private cPerg      := "HSPM04"
 Private cSetPerg    := "  "
 Private lFilGm1     := .T.  /* SELECIONA FUNCIONARIO QUE PODE ENTRAR NO SETOR */
 Private cGcsTipLoc  := "38" /* SELECIONA SETOR DE ENFERMAGEM E CIRURGICO      */
 Private cGcyAtendi  := "0"
 Private cGcsCodLoc  := ""

 Private aRotina := {{OemtoAnsi(STR0002), "axPesqui" , 0, 1}, ; //"Pesquisar"
                     {OemToAnsi(STR0003), "HS_MntM04", 0, 2}, ; //"Visualizar"
                     {OemToAnsi(STR0004), "HS_MntM04", 0, 3}, ; //"Incluir"
                     {OemToAnsi(STR0005), "HS_MntM04", 0, 4}, ; //"Alterar"
                     {OemToAnsi(STR0006), "HS_MntM04", 0, 5}, ; //"Excluir"
                     {OemtoAnsi(STR0007), "HS_LegM04", 0, 1}}   //"Legenda"

 If !HS_Vldpar()
  Return(nil)
 EndIf 
 
 DbSelectArea("GAI")
 If FS_FilM04(.F.) 
  mBrowse(06, 01, 22, 75, "GAI",,,,,, aCores,,,,,,,,cFilM04)
 Endif 

Return(Nil)
/******************************************************************************************************************/
Function HS_LegM04()
 BrwLegenda(cCadastro, STR0007, {{"BR_VERDE"   , STR0020}, ; //"Legenda"###"Não atendida"
                                 {"BR_AMARELO" , STR0021}, ; //"Atendimento parcial"
                               	 {"BR_VERMELHO", STR0022}, ;  //"Atendimento Total"     
                               	 {"BR_CINZA", STR0023}}) // "Atendimento Encerrado"
Return(.T.)
/******************************************************************************************************************/
Function HS_MntM04(cAliasM04, nRegM04, nOpcM04)
 Local nGDOpc := IIf(StrZero(aRotina[nOpcM04, 4], 2) $ "03/04", GD_INSERT + GD_UPDATE + GD_DELETE, 0)
 Local nOpcDlg := 0
 Local aSize := {}, aObjects := {}, aInfo := {}, aPObjs := {}

 Private aHGaj := {}, aCGaj := {}, oEnGai, cCpoNao := "", aMatClone := {}
 Private aTela := {}, aGets := {}, oGDGaj, nUGaj := 0
 
 Private nGajProSol := 0, nGajDesPro := 0, nGajQtdSol := 0, nGajPerTro := 0, nGajLoteFo := 0, nGajLoteCt := 0
 Private nGajNumLot := 0, nGajDtVali := 0, nGajPctKit := 0, nGajProAlt := 0, nGajDPrAlt := 0, nGajCodKit := 0
 Private nGajDesKit := 0, nGajCbMatM := 0
 
 If     nOpcM04 == 4 .And. GAI->GAI_FLGATE <> "0"
  HS_MsgInf(STR0009 + Chr(13) + Chr(10) + ; //"A solicitacao selecionada nao pode ser alterada "
                                 STR0010 + IIf(GAI->GAI_FLGATE == "1", STR0011, STR0012), STR0008, STR0001) //"porque ja foi atendida "###"parcialmente"###"totalmente"###"Atencao"###"Solicitacao de materiais e medicamentos"
  Return(Nil)                                    
 ElseIf nOpcM04 == 5 .And. GAI->GAI_FLGATE <> "0"
  HS_MsgInf(STR0013 + Chr(13) + Chr(10) + ; //"A solicitacao selecionada nao pode ser exluida "
                                 STR0010 + IIf(GAI->GAI_FLGATE == "1", STR0011, STR0012), STR0008, STR0001) //"porque ja foi atendida "###"parcialmente"###"totalmente"###"Atencao"###"Solicitacao de materiais e medicamentos"

  Return(Nil)                                    
 EndIf
 
 RegToMemory("GAI", IIf(aRotina[nOpcM04, 4] == 3, .T., .F.))      
 
 cCpoNao := "GAJ_QATEND/GAJ_QTDATE/GAJ_QDEVOL/GAJ_QTDDEV/GAJ_CODJUS/GAJ_JUSTIF/GAJ_LOTEFO/GAJ_LOTECT/GAJ_NUMLOT/GAJ_DTVALI/GAJ_PROALT/GAJ_DPRALT"
 
 HS_BDados("GAJ", @aHGaj, @aCGaj, @nUGaj, 1, M->GAI_SOLICI, IIf(aRotina[nOpcM04, 4] == 3, Nil, "GAJ->GAJ_SOLICI == '" + M->GAI_SOLICI + "'"),,,,, cCpoNao)

 nGajIteSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_ITESOL"})
 nGAJProSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_PROSOL"})
 nGajDesPro := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DESPRO"})
 nGajCbMatm := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_CBMATM"})
 nGAJQtdSol := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_QTDSOL"})
 nGAJCodKit := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_CODKIT"})
 nGAJDesKit := aScan(aHGaj, {|aVet| AllTrim(aVet[2]) == "GAJ_DESKIT"})
       
 If aRotina[nOpcM04, 4] == 3
  aCGaj[1, nGajIteSol] := Soma1(aCGaj[1, nGajIteSol], Len(aCGaj[1, nGajIteSol]))
 EndIf 
 
 aMatClone := aClone(aCGaj) 
   
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 040, .T., .T. } )	
 AAdd( aObjects, { 100, 060, .T., .T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7], 000 To aSize[6], aSize[5] Of oMainWnd Pixel
  oEnGai := MsMGet():New("GAI", nRegM04, nOpcM04,,,,, aPObjs[1],, 2)                          
  oEnGai:oBox:align := CONTROL_ALIGN_TOP

  oGDGaj := MsNewGetDados():New(aPObjs[2, 1]+05, aPObjs[2, 2], aPObjs[2, 3]+10, aPObjs[2, 4], nGDOpc,,, "+GAJ_ITESOL",,, 99999,,,,, aHGaj, aCGaj)
  oGDGaj:oBrowse:align := CONTROL_ALIGN_ALLCLIENT
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| nOpcDlg := 1, IIf(Obrigatorio(aGets, aTela) .And. oGDGaj:TudoOk() .And. HS_ValSet(), oDlg:End(), nOpcDlg := 0)}, ;
                                                  {|| nOpcDlg := 0, oDlg:End()})
 
 If nOpcDlg == 0
  While __lSx8
   RollBackSxe()
  End
 Else     
  Begin Transaction
   FS_GrvM04(nOpcM04, aHGaj, oGDGaj, nUGaj)
  End Transaction 
  
  While __lSx8
   ConfirmSx8()
  End

		If ExistBlock("HSGCFM04")
			Execblock("HSGCFM04", .F., .F.,Nil)
		Endif
  
  If aRotina[nOpcM04, 4] == 3 .Or. aRotina[nOpcM04, 4] ==4
   // Programa que Imprime Solicitacao
   HSPAHR03(GAI->GAI_SOLICI,"","",Posicione("SX1", 1, "HSPR0302", "X1_PRESEL"))
  Endif   
 EndIf
Return(Nil)
/******************************************************************************************************************/
Function HS_GFRequi(cGaiRequis, cCpo)
 Local lRet := .T.
 If     cGaiRequis == "1"
  If cCpo $ "GAI_ALMORI/GAI_ALMSOL/GAI_ALMORI" .Or. (cCpo == "GAI_CODLOC" .And. FunName() <> "HSPAHM05")
   lRet := .F.
  EndIf 
 ElseIf cGaiRequis == "2" // Consulmo Próprio
  If cCpo $ "GAI_REGATE/GAI_ALMORI/GAI_ALMSOL/GAI_ALMORI"
   lRet := .F.
  EndIf 
 ElseIf cGaiRequis == "3" // Transferencia                                             
  If cCpo $ "GAI_REGATE/GAI_CODLOC/GAI_ALMORI"
   lRet := .F.
  EndIf 
 EndIf                                   
Return(lRet)
/******************************************************************************************************************/
Static Function FS_GrvM04(nOpcM04, aHGaj, oGDGaj, nUGaj)
 Local nForItens	:= 0, lFoundGai := .F., lFoundGaj := .F.

 If aRotina[nOpcM04, 4] <> 2
	 Begin Transaction
	  DbSelectArea("GAI")
	  DbSetOrder(1)
	  If aRotina[nOpcM04, 4] == 3 // Incluisão
    M->GAI_SOLICI := HS_VSxeNum("GAI", "M->GAI_SOLICI", 1)
   Else
    lFoundGai := DbSeek(xFilial("GAI") + M->GAI_SOLICI)
   EndIf
   
   If aRotina[nOpcM04, 4] <> 5
    RecLock("GAI", !lFoundGai)
	    HS_GRVCPO("GAI")
	    GAI->GAI_FILIAL := xFilial("GAI")
	    GAI->GAI_FLGATE := "0"
	    GAI->GAI_LOGARQ := HS_LogArq()
	   MsUnLock()

  	 For nForItens := 1 To Len(oGDGaj:aCols)
	   	If !oGDGaj:aCols[nForItens, nUGaj + 1]
 		  	DbSelectArea("GAJ")
 		  	DbSetOrder(1)
 		  	lFoundGaj := DbSeek(xFilial("GAJ") + M->GAI_SOLICI + oGDGaj:aCols[nForItens, nGajIteSol])
	    	RecLock("GAJ", !lFoundGaj)
    	 	HS_GRVCPO("GAJ", oGDGaj:aCols, aHGaj, nForItens)
    			GAJ->GAJ_FILIAL := xFilial("GAJ")
			    GAJ->GAJ_SOLICI := M->GAI_SOLICI
    			GAJ->GAJ_LOGARQ := HS_LogArq()
  	 		MsUnlock()
  	 	Else
  	 	 DbSelectArea("GAJ")
 		  	DbSetOrder(1)
 		  	If DbSeek(xFilial("GAJ") + M->GAI_SOLICI + oGDGaj:aCols[nForItens, nGajIteSol])
 	    	RecLock("GAJ", .F.)
 	    	 DbDelete()
   	 		MsUnlock()
   	 		WriteSx2("GAJ")
  	   Endif	
 	   Endif
  	 Next
  	Else 
  	 If lFoundGai
  	  RecLock("GAI", .F.)
	     DbDelete()
	    MsUnLock() 
	    WriteSx2("GAI")
	   EndIf 

  	 For nForItens := 1 To Len(oGDGaj:aCols)
		  	DbSelectArea("GAJ")
		  	DbSetOrder(1)
		  	If DbSeek(xFilial("GAJ") + M->GAI_SOLICI + oGDGaj:aCols[nForItens, nGajIteSol])
	    	RecLock("GAJ", .F.)
	    	 DbDelete()
  	 		MsUnlock()
  	 		WriteSx2("GAJ")
 	   Endif
  	 Next
  	EndIf 
	 End Transaction
 EndIf
 
 DbSelectArea("GAI")
Return(Nil)            
/******************************************************************************************************************/
Function HS_VldM04(cM04RVar)
 Local lRet := .T.      
 Local bClean := {|| M->GAI_REGATE := Space(6), M->GAI_NOMPAC := Space(40), M->GAI_CODLOC := Space(2), M->GAI_NOMLOC := Space(30), oGDGaj:aCols := {}, oGDGaj:aCols := aClone(aMatClone), oGDGaj:oBrowse:Refresh() }
 Local dMvUlmes := GETMV("MV_ULMES")
 If cM04RVar == Nil
  cM04RVar := ReadVar()
 EndIf
 
 If cM04RVar == "M->GAI_REGATE"
  If !(lRet := !Empty(M->GAI_REGATE))
   HS_MsgInf(STR0014, STR0008, STR0001) //"O registro de atendimento é obrigatório","Atencao", "Solicitacao de materiais e medicamentos"
  ElseIf !(lRet := HS_SeekRet("GCY", "M->GAI_REGATE", 1, .F., {"GAI_NOMPAC", "GAI_CODLOC"}, {"GCY_NOME", "GCY_CODLOC"}))
   HS_MsgInf(STR0015, STR0008, STR0001) //"Registro de atendimento não encontrado","Atencao", "Solicitacao de materiais e medicamentos"
  ElseIf !(lRet := HS_SeekRet("GCS", "M->GAI_CODLOC", 1, .F., {"M->GAI_NOMLOC", "M->GAI_ALMORI", "M->GAI_ALMSOL"}, {"GCS_NOMLOC", HS_ArmFarS(.F.), "GCS_ARMSET"}))
   HS_MsgInf(STR0026, STR0008, STR0001) //"Setor nao encontrado"###"Atencao"###"Solicitacao de materiais e medicamentos"
  ElseIf !(lRet := IIf(FunName() == "HSPAHM04", cSetPerg == M->GAI_CODLOC, .T.))
   HS_MsgInf(STR0027, STR0008, STR0001) //"Setor do Atendimento diferente do setor inicial"###"Atencao"###"Solicitacao de materiais e medicamentos"
  Else
   M->GAI_DATSOL := dDatabase
   M->GAI_HORSOL := Time()   
   If !(lRet := !(M->GAI_DATSOL > dDataBase .Or. (M->GAI_DATSOL == dDataBase .And. M->GAI_HORSOL > Substr(Time(), 1, 50))))
    HS_MsgInf(STR0045, STR0044, STR0001) //"Solicitação não pode ser gerada com data posterior a data base"###"Verifique"
   ElseIf !(lRet := !(M->GAI_DATSOL < GCY->GCY_DATATE .Or. (M->GAI_DATSOL == GCY->GCY_DATATE .And. M->GAI_HORSOL < GCY->GCY_HORATE)))
    HS_MsgInf(STR0046, STR0044, STR0001) //"Solicitação não pode ser gerada com data anterior a data do atendimento" data da movimentação da solicitação não pode ser anterior a data do atendimento"###"Verifique"
   ElseIf !(lRet := !(GCY->GCY_TPALTA == "99"))
    HS_MsgInf(STR0024, STR0008, STR0001) //"Solicitacao de materiais e medicamentos", "Atencao", "Atendimento cancelado"
   ElseIf !Empty(GCY->GCY_DATALT) .And. !(lRet := Alltrim(GetMv("MV_LMMALTA")) == "S" )
    HS_MsgInf(STR0025, STR0008, STR0001) //"Solicitacao de materiais e medicamentos", "Atencao", "Este atendimento ja teve alta"
   ElseIf !Empty(GCY->GCY_DATALT) .And. Alltrim(GetMv("MV_LMMALTA")) == "S"
    If M->GAI_DATSOL == GCY->GCY_DATALT .And. M->GAI_HORSOL > GCY->GCY_HORALT
     M->GAI_HORSOL := GCY->GCY_HORALT
    Endif 
    If !(lRet := !(M->GAI_DATSOL > GCY->GCY_DATALT .Or. (M->GAI_DATSOL == GCY->GCY_DATALT .And. M->GAI_HORSOL > GCY->GCY_HORALT)))
     HS_MsgInf(STR0047, STR0044, STR0001) //"Solicitação não pode ser gerada com data posterior a data da alta"###"Verifique"
    Endif
   ElseIf FunName()== "HSPAHM05"
    DbSelectArea("GCZ")
    DbSetOrder(2)
    If !(lRet := DbSeek(xFilial("GCZ")+ M->GAI_REGATE + "0"))
     HS_MsgInf(STR0049, STR0044, STR0001) //"Não existe nenhuma guia em aberto para este atendimento"##"Atencao"##"Solicitacao de materiais e medicamentos"
    ElseIf !(lRet:= !Empty(dMvUlmes) .AND. (M->GAI_DATSOL > dMvUlmes))
     HS_MsgInf(STR0050, STR0044, STR0001) //"A Data do lançamento é menor ou igual ao último fechamento de estoque, não será possível efetuar o lançamento."##"Atencao"##"Solicitacao de materiais e medicamentos"
    Endif 
   Endif
  Endif 
 
  If lRet                                    
   If !(IIf(FunName() == "HSPAHM04", .T., cCodArmFar == M->GAI_ALMORI))
    HS_MsgInf(STR0028, STR0008, STR0001) //"Armazem do atendimento diferente do armazem da farmacia"###"Atencao"###"Solicitacao de materiais e medicamentos"
    M->GAI_CODLOC := Space(Len(M->GAI_CODLOC))
    M->GAI_NOMLOC := Space(Len(M->GAI_NOMLOC))
    M->GAI_ALMORI := Space(Len(M->GAI_ALMORI))
    M->GAI_ALMSOL := Space(Len(M->GAI_ALMORI))
   Else 
    M->GAI_DSALMO := HS_IniPadr("SX5", 1, "AL" + M->GAI_ALMORI, "X5_DESCRI",, .F.)
    M->GAI_DSASOL := HS_IniPadr("SX5", 1, "AL" + M->GAI_ALMSOL, "X5_DESCRI",, .F.)    
   Endif
  
  Else
   M->GAI_DATSOL := CToD("")
   M->GAI_HORSOL := Space(Len(M->GAI_HORSOL))
  Endif
 
 ElseIf cM04RVar == "M->GAI_ALMORI" /* valida armazem de origem */
  If !(lRet := HS_SeekRet("SX5","'AL'+M->GAI_ALMORI", 1, .F., "M->GAI_DSALMO", "X5_DESCRI"))
   HS_MsgInf(STR0029, STR0008, STR0001)  //"Almoxarifado de Origem nao encontrado"###"Atencao"###"Solicitacao de materiais e medicamentos"
  Endif  
 
 ElseIf cM04RVar == "M->GAI_ALMSOL" /* valida armazem solicitante*/
  If !(lRet := HS_SeekRet("SX5","'AL'+M->GAI_ALMSOL", 1, .F., "M->GAI_DSASOL", "X5_DESCRI"))
   HS_MsgInf(STR0030, STR0008, STR0001) //"Almoxarifado de Destino nao encontrado"###"Atencao"###"Solicitacao de materiais e medicamentos"
  ElseIf FunName() == "HSPAHM05" .And. M->GAI_REQUIS == "3" .And. M->GAI_ALMORI == M->GAI_ALMSOL
   lRet := .F.
   HS_MsgInf(STR0031,STR0008,STR0001)  //"Almoxarifado de Destino invalido"###"Atencao"###"Solicitacao de materiais e medicamentos"
  Endif   

 ElseIf cM04RVar == "M->GAI_CODLOC" /* valida setor */
  If !(lRet := HS_SeekRet("GCS", "M->GAI_CODLOC", 1, .F., {"M->GAI_NOMLOC", "M->GAI_ALMORI", "M->GAI_ALMSOL"}, {"GCS_NOMLOC", HS_ArmFarS(.F.), "GCS_ARMSET"}))
   HS_MsgInf(STR0032, STR0008, STR0001) //"Setor de atendimento não encontrado"###"Atencao"###"Solicitacao de materiais e medicamentos"
   Return(.F.)
  Endif 
  If FunName() == "HSPAHM05" .And. M->GAI_REQUIS == "1" //Paciente
   If M->GAI_ALMORI <> cCodArmFar 
    M->GAI_ALMORI := Space(len(GAI->GAI_ALMORI))
    M->GAI_ALMSOL := Space(len(GAI->GAI_ALMSOL))
    HS_MsgInf(STR0033,STR0008,STR0001) //"Armazem do setor selecionado diferente do armazem da farmacia"###"Atencao"###"Solicitacao de materiais e medicamentos"
    Return(.F.)
   EndIf 
  Endif
  M->GAI_DSALMO := Posicione("SX5", 1, xFilial("SX5")+"AL"+M->GAI_ALMORI, "X5_DESCRI")
  M->GAI_DSASOL := Posicione("SX5", 1, xFilial("SX5")+"AL"+M->GAI_ALMSOL, "X5_DESCRI")
 
 ElseIf cM04RVar == "M->GAI_REQUIS" /*zera getdados e nome regger do paciente se muda o combur REQUISITA PARA*/
   lRet := PERTENCE("123")
  	IF MsgYesNo(STR0034, STR0008) //"Ao se alterar o destino da requisicao, todos os dados ja informados na mesma serao perdidos. Confirma? "###"ATENCAO"
    Eval( bclean )      
    If M->GAI_REQUIS == "3"
	    M->GAI_CODLOC := IIf(FunName() == "HSPAHM04", cGCSCodLoc, cCodLoc_Far)
     HS_SeekRet("GCS", "M->GAI_CODLOC", 1, .F., {"M->GAI_NOMLOC", "M->GAI_ALMORI"}, {"GCS_NOMLOC", "GCS_ARMSET"})
     M->GAI_DSALMO := Posicione("SX5", 1, xFilial("SX5")+"AL"+M->GAI_ALMORI, "X5_DESCRI")     
    Endif
 	 EndIf 
 
 ElseIf cM04RVar == "M->GAJ_QTDSOL" /* valida quantidade solicitada */
  If (lRet := HS_VQtdMM(M->GAJ_QTDSOL,, oGDGaj:aCols[oGDGaj:nAt, nGajProSol]))
   If FunName() == "HSPAHM05" .And. (lRet := HS_M05VSld(oGDGaj:aCols[oGDGaj:nAt, nGajProSol], M->GAI_ALMORI, ;
                                                         M->GAJ_QTDSOL, oGDGaj:aCols[oGDGaj:nAt, nGajLoteFo], ;
                                                         oGDGaj:aCols[oGDGaj:nAt, nGajLoteCt], oGDGaj:aCols[oGDGaj:nAt, nGajNumLot], ;
                                                         oGDGaj:aCols[oGDGaj:nAt, nGajDtVali]))
    oGDGaj:aCols[oGDGaj:nAt, nGajQAtend] := M->GAJ_QTDSOL
    oGDGaj:aCols[oGDGaj:nAt, nGajQtdAte] := M->GAJ_QTDSOL
   Endif 
  Endif
 
 ElseIf cM04RVar == "M->GAJ_PROSOL"
  If !(lRet := !Empty(M->GAJ_PROSOL))
   HS_MsgInf(STR0018,STR0008,STR0001 ) //"###"O código do mat/med é obrigatório", "Atencao", "Solicitacao de materiais e medicamentos"
  ElseIf !( lRet := HS_SeekRet("SB1", "M->GAJ_PROSOL", 1, .F., {"GAJ_DESPRO","GAJ_CBMATM"}, {"B1_DESC","B1_CODBAR"}) )
   HS_MsgInf(STR0019, STR0008, STR0001) //"###"Mat/Med não encontrado","Atencao", "Solicitacao de materiais e medicamentos"
  ElseIf !(lRet := HS_VQtdMM(IIF(FunName() == "HSPAHM04", oGDGaj:aCols[oGDGaj:nAt, nGajQtdSol], M->GAI_QATEND),, M->GAJ_PROSOL))
  ElseIf FunName() == "HSPAHM04"
   HS_M04Kit(M->GAJ_PROSOL, oGDGaj:aCols[oGDGaj:nAt, nGajQtdSol])
  EndIf

 ElseIf cM04RVar == "M->GAJ_PROALT"
  lRet := HS_VQtdMM(oGDGaj:aCols[oGDGaj:nAt, nGajQtdSol],, M->GAJ_PROALT)

 EndIf
Return(lRet)
/******************************************************************************************************************/
Function HS_M04Kit(cProSol, nQtdSol, lVldSaldo, cLocal)
 Local aKit    := {}, nFKit := 0, nPKit := 0, aArea := GetArea()
 Local lRetSld := .T.
 
 Default lVldSaldo := .F.
 
 aKit := HS_RKitMMP(cProSol)[1]
 
 For nFKit := 1 To Len(aKit)
  nPKit := aScan(oGDGaj:aCols, {| aVet | !aVet[nUGaj + 1] .And. aVet[nGajProSol] == PadR(aKit[nFKit, 1], Len(GAJ->GAJ_PROSOL))})
  nPKit := IIf(nPKit == 0, aScan(oGDGaj:aCols, {| aVet | !aVet[nUGaj + 1] .And. Empty(aVet[nGajProSol])}), nPKit)
  
  If lVldSaldo
   DbSelectArea("GBI")
   DbSetOrder(1)
   DbSeek(xFilial("GBI") + aKit[nFKit, 1])
   
   If GBI->GBI_MOVEST == "0"  //0=Nao movimenta estoque
    Loop
   Endif
  
   If (lRastro := Rastro(aKit[nFKit, 1]))
    If !(lRetSld := HS_SelLote(aKit[nFKit, 1], cLocal, ((nQtdSol * aKit[nFKit, 2]) + IIF(nPKit == 0, 0, oGDGaj:aCols[nPKit, nGajQAtend])), .T.))
     HS_MsgInf(STR0035 + cProSol + STR0036, STR0008, STR0001) //"O item ["###"] do Kit nao possui saldo suficiente no armazem"###"Atencao"###"Solicitacao de materiais e medicamentos"
     Loop
    Endif
  
   ElseIf !(lRetSld := HS_M05VSld(aKit[nFKit, 1], cLocal, ((nQtdSol * aKit[nFKit, 2]) + IIf(nPKit == 0, 0, oGDGaj:aCols[nPKit, nGajQAtend])) ))
    Loop
   Endif 
  Endif

  If nPKit == 0
   oGDGaj:AddLine(.F., .F.)
   oGDGaj:lNewLine := .F.
   nPKit := Len(oGDGaj:aCols)
  EndIf
  
  If !Empty(oGDGaj:aCols[nPKit, nGajProSol])
   oGDGaj:aCols[nPKit, nGajQtdSol] += (nQtdSol * aKit[nFKit, 2])
  Else 
   oGDGaj:aCols[nPKit, nGajQtdSol] := (nQtdSol * aKit[nFKit, 2])
  EndIf           
  
  If FunName() == "HSPAHM05"
   oGDGaj:aCols[nPKit, nGajQAtend] := oGDGaj:aCols[nPKit, nGajQtdSol]
   oGDGaj:aCols[nPKit, nGajQtdAte] := oGDGaj:aCols[nPKit, nGajQtdSol]
   oGDGaj:aCols[nPKit, nGajLoteFo] := IIf(lRastro, __cLOTEFO, Space(len(GAJ->GAJ_LOTEFO)))
   oGDGaj:aCols[nPKit, nGajLoteCt] := IIf(lRastro, __cLOTECT, Space(len(GAJ->GAJ_LOTECT)))
   oGDGaj:aCols[nPKit, nGajNumLot] := IIf(lRastro, __cNUMLOT, Space(len(GAJ->GAJ_NUMLOT)))
   oGDGaj:aCols[nPKit, nGajDtVali] := IIf(lRastro, __dDTVALI, CriaVar("GAJ_DTVALI"))
  EndIf
  __cLOTEFO  := Space(Len(GAJ->GAJ_LOTEFO))
  __cLOTECT  := Space(Len(GAJ->GAJ_LOTECT))
  __cNUMLOT  := Space(Len(GAJ->GAJ_NUMLOT))
  __dDTVALI  := CriaVar("GAJ_DTVALI") 
                
  DbSelectArea("SB1")
  DbSetOrder(1)
  DbSeek(xFilial("SB1") + PadR(aKit[nFKit, 1], Len(GAJ->GAJ_PROSOL)))
  oGDGaj:aCols[nPKit, nGajProSol] := PadR(aKit[nFKit, 1], Len(GAJ->GAJ_PROSOL))
  oGDGaj:aCols[nPKit, nGajDesPro] := SB1->B1_DESC
  oGDGaj:aCols[nPKit, nGajCodKit] := aKit[nFKit, 3]
  oGDGaj:aCols[nPKit, nGajDesKit] := aKit[nFKit, 4]
  oGDGaj:aCols[nPKit, nGajCBMatM] := SB1->B1_CODBAR
 Next
 
 oGDGaj:oBrowse:Refresh()
 RestArea(aArea)
Return(Len(aKit) > 0)
/*****************************************************************************************************************/
Function HS_ValSet()
 Local lRet := .T.           
 If M->GAI_REQUIS == "1" 
  If Empty(M->GAI_REGATE)
   HS_MsgInf(STR0037, STR0008, STR0001)  //"Registro de Atendimento obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
   lRet := .F.
  Else
   If Empty(M->GAI_CODLOC)
    HS_MsgInf(STR0038, STR0008, STR0001)  //"Setor e obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
    lRet := .F.
   Else
    If Empty(M->GAI_ALMORI)
     HS_MsgInf(STR0039, STR0008, STR0001)  //"Almoxarifado de Origem obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
     lRet := .F.
    EndIf     
   EndIf    
  Endif 
 ElseIf M->GAI_REQUIS == "2"
  If Empty(M->GAI_CODLOC)
   HS_MsgInf(STR0038, STR0008, STR0001)  //"Setor e obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
   lRet := .F.
  Else
   If Empty(M->GAI_ALMORI)
    HS_MsgInf(STR0039, STR0008, STR0001)  //"Almoxarifado de Origem obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
    lRet := .F.
   EndIf     
  EndIf     
 ElseIf M->GAI_REQUIS == "3"
  If Empty(M->GAI_ALMORI)
   HS_MsgInf(STR0039, STR0008, STR0001)  //"Almoxarifado de Origem obrigatorio."###"Atencao"###"Solicitacao de materiais e medicamentos"
   lRet := .F.
  EndIf     
 EndIf
Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±      FILTRO DA TECLA F12                                                ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FS_FilM04(lSetFilter)
 Local oObjMBrw     := ""
 Local lRet         := .T.
 
 Default lSetFilter := .T.
 
 oObjMBrw           := IIf(lSetFilter, GetObjBrow(), Nil) 

 If (lRet := Pergunte(cPerg,.T.))
  cSetPerg := MV_PAR01
  cGcsCodLoc := MV_PAR01
 
  cFilM04 := "GAI_FILIAL = '" + xFilial("GAI") + "' "
  cFilM04 += "AND GAI_CODLOC = '" + cSetPerg + "' "
 Endif

 If lSetFilter .And. lRet
  SetMBTopFilter("GAI", cFilM04)
  oObjMBrw:GoTop()
  oObjMBrw:Refresh()
 EndIf
Return(lRet)                           

Function HS_ArmFarS(lRetVal)
 Local lRet := .T.
           
 If !(lRet := Empty(GCS->GCS_ARMFA2))
  lRet := (Empty(GCS->GCS_HORINI) .Or. SubStr(Time(), 1, 5) >= GCS->GCS_HORINI) .And. ;
          (Empty(GCS->GCS_HORFIN) .Or. SubStr(Time(), 1, 5) <= GCS->GCS_HORFIN)
 EndIf 

Return(IIf(lRet, IIf(lRetVal, GCS->GCS_ARMFAR, "GCS_ARMFAR"), IIf(lRetVal, GCS->GCS_ARMFA2, "GCS_ARMFA2")))

Function HS_VldPar(cRotina)
 Local lRet  := .T.
 Local aArea := GetArea()
 Local aMV   := {"MV_TPMADM", "MV_TPMVSA", "MV_TPMVEN", "MV_TMESSAI", "MV_TMESENT", "MV_TMEESAI", "MV_TMEEENT"}
 Local nMV   := 0
 Local cCont := ""  //Conteudo do parametro

 Default cRotina := STR0040 //"Solicitações de Mat/Med"
 
 DbSelectArea("SF5")
 DbSetOrder(1)
 For nMV := 1 to Len(aMV)
  If Empty(cCont := AllTrim(GetMv(aMV[nMV]))) .Or. !DbSeek(xFilial("SF5") + cCont)
   lRet := .F.
   Exit
  Endif 
 Next nMV
 
 If !lRet
  HS_MsgInf(STR0041 + IIf(Empty(cCont), STR0042, STR0043	)	+ aMV[nMV], ; //"Tipo de movimentação"###" não cadastrado no parâmetro "###" invalido no parâmetro "
            STR0044, cRotina) //"Verifique!"
 Endif
                            
 RestArea(aArea)
Return(lRet)
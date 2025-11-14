#INCLUDE "HSPaha53.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA53  º Autor ³ Manoel             º Data ³  18/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE MATERIAIS / MEDICAMENTOS                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                
Function HSPAHA53()
 aRotina   := {{OemtoAnsi(STR0001), "axPesqui()"  , 0, 1}, ; //"Pesquisar" // HS_PESQ()
               {OemtoAnsi(STR0002), "HSPAH531(2)", 0, 2}, ;  //"Visualizar"
      		       {OemtoAnsi(STR0003), "HSPAH531(3)", 0, 3}, ;  //"Incluir"
		             {OemtoAnsi(STR0004), "HSPAH531(4)", 0, 4 , 1}, ; //"Alterar"
		             {OemtoAnsi(STR0005), "HSPAH531(5)", 0, 5 , 2}, ; //"Excluir"
		             {OemtoAnsi("Docs/Relat."), "HS_RelA53", 0, 2}}  

 cCadastro := OemToAnsi(STR0006) //"Cadastro de Produtos"
 cTitulo   := cCadastro
 cAlias    := "SB1"
 mBrowse(06, 01, 22, 75, cAlias)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAH531  º Autor ³ Manoel             º Data ³ 18/08/02    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Chama a Funcao de Cadastro de Mat/Med                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH531(nOpcao)
 Local bCampo := {|nCPO| Field(nCPO)}
 Local nCntFor := 0
 Private aTela[0][0], aGets[0], nReg := 0
 Private aSvaTela := {{},{},{},{},{}}, aSvaGets := {{},{},{},{},{}} 
 Private nOpc := nOpcao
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

 aCpoSB1 := {}
 DbSelectArea("SX3")
 dbSetOrder(1)
 DbSeek("SB1")
 While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "SB1")
  If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
   Aadd(aCpoSB1, SX3->X3_CAMPO)
   wVar := "M->" + x3_campo
   &wVar:= CriaVar(x3_campo) // executa x3_relacao
  Endif
  dbSkip()
 Enddo
 
 aCpoGBI := {}
 DbSelectArea("SX3")
 dbSetOrder(1)
 DbSeek("GBI")
 While SX3->(!Eof()) .And. (SX3->X3_ARQUIVO == "GBI")
  If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL) .And. !(SX3->X3_CAMPO $ "GBI_PRODUT/GBI_DESC  ")
   Aadd(aCpoGBI, SX3->X3_CAMPO)                   
   wVar := "M->" + x3_campo
   &wVar:= CriaVar(x3_campo) // executa x3_relacao
  Endif
  dbSkip()
 Enddo
 
 If !Inclui
  DbSelectArea("SB1")
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
  Next  

  DbSelectArea("GBI")
  DbSetOrder(1)
  DbSeek(xFilial("GBI") + M->B1_COD)
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
  Next
 Endif
  
 nOpca := 0  
 
 aSize := MsAdvSize(.T.)
 aObjects := {}	
 AAdd( aObjects, { 100, 040, .T., .T. } )	
 AAdd( aObjects, { 100, 060, .T., .T.,.T. } )	
 
 aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
 aPObjs := MsObjSize( aInfo, aObjects, .T. )    
 
 aObjects := {}	
 AAdd( aObjects, { 100, 100, .T., .T. } )	
 
 aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
 aPEnc := MsObjSize( aInfo, aObjects, .T. )
 
 DEFINE MSDIALOG oDlg TITLE cTitulo From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd 
  @ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder2 SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel OF oDlg Prompts STR0007 //"Dados Complementares"
  oFolder2:Align := CONTROL_ALIGN_BOTTOM
 
  SetEnch("")
  aGets := {}
  aTela := {}
  DbSelectArea("SB1")         
  cAliasEnchoice := "SB1"
  oSB1 := MsMGet():New(cAliasEnchoice,nReg,nOpcE,,,,aCpoSB1,aPOBjs[1],,3,,,,/*oFolder1:aDialogs[1]*/,,,.F.,"aSvaTela[1]",.F.)
  oSB1:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  aSvaTela[1] := aClone(aTela)
  aSvaGets[1] := aClone(aGets)
  aGets := {}
  aTela := {}
  
  
  DbSelectArea("GBI")    
  cAliasEnchoice := "GBI"
  oGBI := MsMGet():New(cAliasEnchoice,nReg,nOpcE,,,,aCpoGBI,{aPEnc[1, 1], aPEnc[1, 2], aPEnc[1, 3], aPEnc[1, 4]},,3,,,,oFolder2:aDialogs[1],,,.F.,"aSvaTela[2]",.F.)
  oGBI:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  aSvaTela[2] := aClone(aTela)
  aSvaGets[2] := aClone(aGets)
 ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| IIf(Obrigatorio(aSvaGets[1],aSvaTela[1]) .And. Obrigatorio(aSvaGets[2],aSvaTela[2]) ,nOpca := 1, .F.), If(nOpca == 1, oDlg:End(), .F.)}, {|| oDlg:End()})
 If nOpca == 1
  GrvHSP53()

  While __lSx8
   ConfirmSx8()
  End  
 Else
  While __lSx8
   RollBackSxe()
  End             
 EndIf

Return(.T.)

Static Function GrvHSP53()
 If nOpc # 2 // nao for consulta
  dbselectArea("SB1")
  DBSetOrder(1)
  wProcura := dbseek(xFilial("SB1")+M->B1_COD)
  If Inclui .or. Altera 
   //GRAVA CADASTRO DE PRODUTOS - SB1
   RecLock("SB1", If(Altera, .F., .T.))
   HS_GRVCPO("SB1")
   SB1->B1_FILIAL := xFilial("SB1")
   MsUnlock()
                                                              
   If !Empty(AllTrim(M->B1_COD))
    //GRAVA DADOS ADICIONAIS DO CADASTRO DE PRODUTOS - GBI
    DbSelectArea("GBI")
    wProcura := dbSeek(xFilial("SB1") + M->B1_COD)
    RecLock("GBI", !wProcura)
    HS_GRVCPO("GBI")
    GBI->GBI_FILIAL := xFilial("GBI")
    GBI->GBI_PRODUT := M->B1_COD
    MsUnlock()
    DbSelectArea("SB1")
   EndIf 
  Else  // exclusao      
   If wProcura
    // verifica se funcionario tem dados adicionais (GBJ) se tiver exclui
    DbSelectArea("GBI")
    DbSetOrder(1)
    If DbSeek(xFilial("GBI") + M->B1_COD)
     RecLock("GBI", .F., .T.)
     DBDelete()
   	 MsUnlock()
     WriteSx2("GBI")
    EndIf 
                                       
    DbSelectArea("SB1")
    RecLock("SB1", .F., .T.)
	DBDelete()
	MsUnlock()
    WriteSx2("SB1") 
    DbSeek(xFilial(cAlias))
   Endif
  Endif
 Endif              
Return(.T.)                     

Function HS_RelA53(cAlias, nReg, nOpc)  
Private cGcsTipLoc := "A" //farmacia

 If !Pergunte("HSPA53",.T.)
 	Return(Nil)
 EndIf
 	
 GDN->(dbSetOrder(1))
 If GDN->(DbSeek(xFilial("GDN") + MV_PAR01))
  HSPAHP44(.F., MV_PAR01)
 EndIf 
 
Return
#INCLUDE "HSPAHAA7.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHAA7  º Autor ³ MARCELO JOSE       º Data ³  07/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ CADASTRO DE TABELA DE PRECOS TAXAS E DIARIAS               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Hospitalar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   
Function HSPAHAA7()

 Private AROTINA, CCADASTRO, CALIAS
 Private NOPCE, NOPCG, NUSADO
 Private CTITULO, CALIASENCHOICE, CLINOK, CTUDOK, CFIELDOK
 Private NREG, NOPC, cPerg := "HSPAA7", lCopiou := .F.

 nOpc := 0
                        
 aRotina :=	{	{OemToAnsi(STR0001), "axPesqui"  , 0, 1}, ;	 		//"Pesquisar"
             	{OemToAnsi(STR0002), 'HSPAA71(2)', 0, 2}, ; 			//"Visualizar"
             	{OemToAnsi(STR0003), 'HSPAA71(3)', 0, 3}, ; 			//"Incluir"
             	{OemToAnsi(STR0004), 'HSPAA71(4)', 0, 4, 2}, ; //"Alterar"
             	{OemToAnsi(STR0005), 'HSPAA71(5)', 0, 5}, ; 			//"Excluir"
             	{OemToAnsi(STR0006), 'HSPAA71(6)', 0, 3}, ; 			//"Gerar"
             	{OemToAnsi(STR0007), 'HSPAA71(7)', 0, 3}, ;   	//"Copiar"
             	{OemToAnsi(STR0018), "HS_AA7REA" , 0, 8}, ; 				//"Reajuste"
             	{OemToAnsi(STR0019), "HS_AA7ATU" , 0, 9} } 					//"Atualização"

 cAlias    := "GD2"
 cCadastro := STR0008 //"Tabela de Preços TAXAS/DIÁRIAS"

 DbSelectArea(cAlias)
 DbSetOrder(1) //GD2_FILIAL + GD2_CODTAB

 mBrowse(06, 01, 22, 75, cAlias)
Return(Nil)



/************************************************************************************************/
Function HSPAA71(nOpc)

 Local bCampo     := {|nCPO| Field(nCPO)}, nCntFor := 1, nReg, aCpoEnchoice := {}, lBTaxDia := .F.
 Local cAntCODTAB	:= GD2->GD2_CODTAB
	Local cAtuCODTAB	:= ""
	                            
	Private oGetDados
 Private aTELA[0][0], aGETS[0]
 Private AHEADER := {}, ACOLS := {}
 Private wVar
 Private nGD3_CODTAB := 0, nGD3_CODTXD := 0, nGD3_DESC := 0, nUsado := 0
	Private nGD3_DATVIG	:= 0
	Private aCGD3       := {}	
	Private nLGD3       := 0
                                                                    
 If nOpc == 7 .And. lCopiou
  lCopiou := .F.
  Return(.F.)
 ElseIf nOpc == 7 .And. !lCopiou 
  lCopiou := .T.
 EndIf 

 If nOpc == 6 
  cPerg := "HSPAA7"      
  GeraX1()
  If !Pergunte(cPerg, .T.)
   Return(.F.)
  EndIf
 EndIf
 
 nReg  := 0
 aGets := {}  /* matriz que contem os campos que vao receber digitacao na enchoice */
 aTela := {}  /* matriz que contem os campos que vao aparecer na enchoice          */

 If nOpc == 3 .Or. nOpc == 6 .Or. nOpc == 7 /* Incluir ou Gerar ou Copiar */
  nOpcE := 3 
  nOpcG := 7
 ElseIf nOpc == 4 /* Alterar */
  nOpcE := 4
  nOpcG := 7
 ElseIf nOpc == 2 /* Visualizar */
  nOpcE := 2
  nOpcG := 0
 Else             /* Excluir */
  nOpcE := 5
  nOpcG := 0
 EndIf

 aCpoEnchoice :={}
 DbSelectArea("SX3")
 DbSetOrder(1) // GD2_FILIAL + GD2_CODTAB
 DbSeek("GD2")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GD2")
  If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   aAdd(aCpoEnchoice, SX3->X3_CAMPO)
  EndIf
  
  wVar  := "M->" + SX3->X3_CAMPO
  &wVar := CriaVar(SX3->X3_CAMPO)
  
  DbSkip()
 EndDo        

 If nOpc # 3 .And. nOpc # 6 .And. nOpc # 7 /* se nao for inclusao ou Gerar ou Copiar */
  DbSelectArea("GD2")
  For nCntFor := 1 To FCount()
   M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)
  Next
 EndIf

	If nOpc == 7  // Salva codigo para retornar apos a criacao do acols
		cAtuCODTAB				:= M->GD2_CODTAB
		M->GD2_CODTAB	:= cAntCODTAB
	EndIf

 nLGD3 := HS_BDados("GD3", @aHeader, @aCols, @nUsado, 1, M->GD2_CODTAB,IIf(nOpc # 3, "'" + M->GD2_CODTAB + "' == GD3->GD3_CODTAB", Nil))
 //HS_BDados("GD3", @aHeader, @aCols, @nUsado, 1, M->GD2_CODTAB, Nil,,,"GD3_CODTAB",,, .F.)   
 nGD3_CODTAB := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_CODTAB"})
 nGD3_CODTXD := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_CODTXD"})
 nGD3CODTXC  := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_CODTXC"})
 nGD3_DESC   := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_DESC"})
 nGD3_VALVTX := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_VALVTX"})
 nGD3_DATVIG := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_DATVIG"})
 nGD3_VALCTX := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_VALCTX"})
 nGD3_TIPDES := aScan(aHeader, {|aVet| AllTrim(aVet[2]) == "GD3_TIPDES"})
 aCGD3 := aClone(aCols)
 
	If nOpc == 7  // Retorna codigo apos a criacao do acols
		M->GD2_CODTAB	:= cAtuCODTAB
	EndIf
	
 If nOpc == 6
  Processa({|| lBTaxDia := FS_BTaxDia()})
  If !lBTaxDia 
   HS_MsgInf(STR0009, STR0010, STR0008)  //"Nenhuma Taxa/Diária encontrada no período"###"Atenção"###"Tabela de Precos TAXAS/DIARIAS"
   Return(.F.)
  EndIf 
 EndIf

 DbSelectArea("GD2") 

 If Len(aHeader) > 0 
  cTitulo        := OemToAnsi(STR0008) //"Tabela de Preços TAXAS/DIÁRIAS"
  cAliasEnchoice := "GD2"
  cAliasGetd     := "GD3"
  cAlias         := "GD3"
  cLinOk         := "HS_LOKAA7()"
  cTudOk         := "AllwaysTrue()"
  cFieldOk       := "AllwaysTrue()"
  
  DbSelectArea("GD2")
  
  aSize := MsAdvSize(.T.)
  aObjects := {}	
  aAdd( aObjects, { 100, 040, .T., .T. } )	
  aAdd( aObjects, { 100, 048, .T., .T. } )	
  aAdd( aObjects, { 100, 012, .T., .T., .T. } )	 
  
  aInfo  := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
  aPObjs := MsObjSize( aInfo, aObjects, .T. )
  
  nOpcA := 0  
 
  DEFINE MSDIALOG oDlg TITLE cTitulo From 09, 00 To 32, 80 Of oMainWnd
  EnChoice(cAliasEnchoice, nReg, nOpcE,,,, aCpoEnchoice, {aPObjs[1, 1], aPObjs[1, 2], aPObjs[1, 3], aPObjs[1, 4]},, 3,,,,,, .F.)
   
  oGetDados := MsNewGetDados():New(aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3]+25, aPObjs[2, 4], nOpcG, cLinOk, cTudOk,,,,99999, cFieldOk,,, oDlg, aHeader, aCols)
   
  oPPesq	:=	tPanel():New(aPObjs[3, 1], aPObjs[3, 2],, oDlg,,,,,, aPObjs[3, 3], aPObjs[3, 4])
  oPPesq:Align := CONTROL_ALIGN_BOTTOM
  
  HS_GDPesqu( , , oGetDados, oPPesq, 002)
 
  ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| IIf(oGetDados:TudoOk() .And. Obrigatorio(aGets, aTela), oDlg:End(), .F.), nOpca := 1}, ;
                                                            {|| oDlg:End(), nOpcA := 0})
 EndIf

 If nOpcA == 1
  GrvHSAA7()
 Else
  RollBackSX8()
 EndIf
Return(.T.)


/************************************************************************************/
Function HS_LOKAA7()

 Local lRet := .T.
 
 If !(Len(aCols) == Len(aCGD3) .And. ; 
  aCols[oGetDados:oBrowse:nAt, nGD3_CODTXD] == aCGD3[oGetDados:oBrowse:nAt, nGD3_CODTXD] .and. ;
  aCols[oGetDados:oBrowse:nAt, nGD3_DATVIG] == aCGD3[oGetDados:oBrowse:nAt, nGD3_DATVIG])
  lRet := HS_DuplAC(oGetDados:oBrowse:nAt, aCols, {nGD3_CODTXD, nGD3_DATVIG})
  If lRet
   aCGD3 := aClone(aCols)
  EndIf
 EndIf 
                         
Return(lRet)


/************************************************************************************/
Static Function GrvHSAA7()

 Local lAchou := .F., nCntFor := 1
 
 Begin Transaction
 
  If nOpcG # 2 /* nao for consulta */
   If Inclui .Or. Altera
    RecLock("GD2", Inclui)
     HS_GrvCpo("GD2")
     GD2->GD2_DATATU := dDataBase
     GD2->GD2_LOGARQ := HS_LogArq()
    MsUnLock()
   Else  /* exclusao */
    RecLock("GD2", .F., .T.)
    Dbdelete()
    MsUnlock()
    WriteSx2("GD2") 
   EndIf
                   
   For nCntFor := 1 To Len(oGetDados:aCols)
    DbSelectArea("GD3")
    lAchou := DbSeek(xFilial("GD3") + M->GD2_CODTAB + oGetDados:aCols[nCntFor, nGD3_CODTXD] + DtoS(oGetDados:aCols[nCntFor, nGD3_DATVIG]))
    If Inclui .Or. Altera
     If oGetDados:aCols[nCntFor, Len(oGetDados:aCols[nCntFor])] .And. lAchou /* exclusao */
      RecLock("GD3", .F., .T.)
      DbDelete()
      MsUnlock()
      WriteSx2("GD3")
     Else
      If !oGetDados:aCols[nCntFor, Len(oGetDados:aCols[nCntFor])]
  	   RecLock("GD3", !lAchou)
  	   HS_GrvCpo("GD3", oGetDados:aCols, oGetDados:aHeader, nCntFor)
  	   GD3->GD3_FILIAL := xFilial("GD3")                                              	   
  	   GD3->GD3_CODTAB := M->GD2_CODTAB
  	   GD3->GD3_LOGARQ := HS_LOGARQ()
  	   MsUnlock()
  	  EndIf 
  	 EndIf
    Else  	
     If lAchou  /* opcao exclusao do menu */
      RecLock("GD3", .F., .T.)
      Dbdelete()
      MsUnlock()
      WriteSx2("GD3")
     EndIf   
    EndIf
   Next
  EndIf
  
  ConfirmSX8()
 End Transaction 
Return(.T.)


/********************************************************************************************/
Static Function FS_BTaxDia()

 Local nOrdSb1 := GAA->(IndexOrd())
 
 aCols := {}
 
 ProcRegua(GAA->(RecCount()))
 
 DbSelectArea("GAA")
 DbSetOrder(1) //GAA_FILIAL + GAA_CODTXD
 DbSeek(xFilial("GAA") + MV_PAR03, .T.)
 While GAA->GAA_FILIAL == xFilial("GAA") .And. GAA->GAA_CODTXD <= MV_PAR04 .And. !Eof()
 
  If GAA->GAA_CODCTD < MV_PAR01 .Or. GAA->GAA_CODCTD > MV_PAR02
   DbSkip()
   Loop
  EndIF 
    
  aAdd(aCols, Array(nUsado + 1))
    
  If nGD3_CODTAB > 0
   aCols[Len(aCols)][nGD3_CODTAB] := M->GD2_CODTAB
  EndIf             
    
  If nGD3_CODTXD > 0 
   aCols[Len(aCols)][nGD3_CODTXD] := GAA->GAA_CODTXD
  EndIf
  
  If nGD3CODTXC > 0 
   aCols[Len(aCols)][nGD3CODTXC] := GAA->GAA_CODTXD
  EndIf
  
  If nGD3_DESC > 0
   aCols[Len(aCols)][nGD3_DESC] := GAA->GAA_DESC
  EndIf

  If nGD3_VALVTX > 0
   If MV_PAR05 > 0.00
    aCols[Len(aCols)][nGD3_VALVTX] := GAA->GAA_CUSCTD + ( ( GAA->GAA_CUSCTD * MV_PAR05 ) / 100 )
   Else
    aCols[Len(aCols)][nGD3_VALVTX] := GAA->GAA_CUSCTD
   EndIf 
  EndIf

  If nGD3_VALCTX > 0
   aCols[Len(aCols)][nGD3_VALCTX] := GAA->GAA_CUSCTD
  EndIf
  
  If nGD3_DATVIG > 0
   aCols[Len(aCols)][nGD3_DATVIG] := MV_PAR06
  EndIf
  
  If nGD3_TIPDES > 0
   aCols[Len(aCols)][nGD3_TIPDES] := "3"
  EndIf
  
  aCols[Len(aCols), nUsado + 1 ] := .F.
  IncProc(STR0011 + GAA->GAA_CODTXD) //" Taxa/Diária - "
  DbSkip()
 EndDo

 DbSelectArea("GAA")
 DbSetOrder(nOrdSb1)
 
 DbSelectArea(cAlias)
Return(Len(aCols) > 0)


/******************************************************************************************/
Static Function GeraX1()

 Local _sAlias := Alias()
 Local j := 0, i := 0
 
 DbSelectArea("SX1")
 DbSetOrder(1)
 cPerg := PADR(cPerg, 6)
 aRegs :={}

 aAdd(aRegs,{cPerg, "01", STR0012, "", "", "mv_ch1", "C", 02, 0, 0, "G", "", "mv_par01", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CT" , "S"}) //"Da Categoria  "
 aAdd(aRegs,{cPerg, "02", STR0013, "", "", "mv_ch2", "C", 02, 0, 0, "G", "", "mv_par02", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "CT" , "S"}) //"Até Categoria "
 aAdd(aRegs,{cPerg, "03", STR0014, "", "", "mv_ch3", "C", 10, 0, 0, "G", "", "mv_par03", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "GAA", "S"}) //"Da Taxa       "
 aAdd(aRegs,{cPerg, "04", STR0015, "", "", "mv_ch4", "C", 10, 0, 0, "G", "", "mv_par04", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "GAA", "S"}) //"Até a Taxa    "
 aAdd(aRegs,{cPerg, "05", STR0016, "", "", "mv_ch5", "N", 06, 2, 0, "G", "", "mv_par05", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""   , "S"})  //"% Aplicado    "
 aAdd(aRegs,{cPerg, "06", STR0017, "", "", "mv_ch6", "D", 08, 2, 0, "G", "", "mv_par06", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", "", ""   , "S"})  //"Vigência      "
 
 For I := 1 To Len(aRegs)
  If !DbSeek(cPerg + aRegs[I, 2])
   RecLock("SX1", .T.)
   For j:=1 To FCount()
    If j <= Len(aRegs[i])
     FieldPut(j, aRegs[i, j])
    EndIf
   Next
   MsUnlock()
  EndIf
 Next
 DbSelectArea(_sAlias)
Return(Nil)


/************************************************************************************/
Function HS_VldAA7()

 Local lRet := .F.     
 
 lRet:= HS_SeekRet("GAA", "M->GD3_CODTXD", 1, .F., "GD3_DESC", "GAA_DESC")
 
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ HS_AA7REA ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 06.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rejuste da tabela de taxas diarias                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_AA7REA                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

Function HS_AA7REA

Local aArea := GetArea()

If !Pergunte("HSAA7R", .T.)
 Return .F.
EndIf     

If MsgYesNo(OemToAnsi(STR0020) + GD2->GD2_CODTAB) //"Confirma reajuste Tabela de Taxas Diárias "
 Processa({|| FS_GerRea()}, OemToAnsi(STR0021) + GD2->GD2_CODTAB) //"Processando tabela "
EndIf

RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GerRea ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 06.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a reajuste da tabela de taxas diarias              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS_GerRea                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/    

Static Function FS_GerRea

Local nValNovo := 0
Local cQuery			:= ""
Local nCont				:= 0
Local bCampo			:=	{|nCpo| Field(nCpo)}

cQuery := "SELECT GD3.GD3_CODTXC, MAX(GD3.GD3_DATVIG) GD3_DATVIG, GD3.R_E_C_N_O_ GD3_RECNO "
cQuery += "FROM " + RetSQLName("GD3") + " GD3 "
cQuery += "WHERE GD3.GD3_FILIAL = '" + xFilial("GD3") + "' "	
cQuery += "AND GD3.GD3_CODTAB = '" + GD2->GD2_CODTAB + "' "	
cQuery += "AND GD3.D_E_L_E_T_ <> '*' "
cQuery += "GROUP BY GD3.GD3_CODTXC, GD3.R_E_C_N_O_"

cQuery := ChangeQuery(cQuery)

DbUseArea(.T., "TOPCONN", TcGenQry(,, cQuery), "TRB", .F., .F.)

Begin Transaction 

DbSelectArea("GD2")
RecLock("GD2", .F.)
GD2->GD2_LOGARQ := HS_LOGARQ()
MsUnLock()
 
DbSelectArea("TRB")
ProcRegua(TRB->(RecCount()))
 
Do While !Eof()
	IncProc(OemToAnsi(STR0022) + TRB->GD3_CODTXC) //"Atualizando "

	DbSelectArea("GD3")
 DbGoTo(TRB->GD3_RECNO)
 RegToMemory("GD3")

	nValNovo := GD3->GD3_VALVTX + ((GD3->GD3_VALVTX * MV_PAR01) / 100)

 RecLock("GD3", .T.)

	For nCont := 1 To FCount()  // Copia dados do registro original
		If "FILIAL"$Field(nCont)
			FieldPut(nCont, xFilial("GD3"))
		Else
			FieldPut(nCont, M->&(Eval(bCampo, nCont)))
		EndIf
	Next nCont

	GD3->GD3_VALVTX := nValNovo  // Atribui dados novos
	GD3->GD3_DATVIG := MV_PAR02
	GD3->GD3_LOGARQ := HS_LOGARQ()
 MsUnLock()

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
±±³Funcao    ³ HS_AA7ATU ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 06.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualizacao da tabela de procedimentos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ HS_AA7ATU                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

Function HS_AA7ATU

Local aArea := GetArea()

If !Pergunte("HSAA7A", .T.)
 Return(.F.)
EndIf     

If MsgYesNo(OemToAnsi(STR0023) + GD2->GD2_CODTAB) //"Confirma atualização da Tabela de Taxas Diárias "
 Processa({|| FS_GerAtu()}, OemToAnsi(STR0021) + GD2->GD2_CODTAB) //"Processando tabela "
EndIf

RestArea(aArea)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GerAtu ³ Autor ³ Robson Ramiro A. Olive³ Data ³ 07.04.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa a atualizacao da tabela de procedimentos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FS_GerAtu                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HSP                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
*/

Static Function FS_GerAtu

Local nTamLin := GD2->(GD2_TAMCOD + GD2_TAMVLR)
Local cArq    := Trim(GD2->GD2_NOMARQ)
Local nHdl    := Nil
Local cBuffer := Space(nTamLin + 2)
Local nBytes  := 0
Local cCOD				:= ""
Local nVLR				:= 0
Local nCont				:= 0
Local bCampo			:=	{|nCpo| Field(nCpo)}

nHdl := fOpen(cArq, 2) // Abre o arquivo

If nHdl == -1
	HS_MsgInf(OemToAnsi(STR0024), STR0010, STR0008) //"Arquivo não pode ser aberto!"###"Atenção"###"Tabela de Preços TAXAS/DIÁRIAS"
	Return
EndIf

Begin Transaction 

DbSelectArea("GD2")
RecLock("GD2", .F.)
GD2->GD2_LOGARQ := HS_LOGARQ()
MsUnLock()

nBytes := fRead(nHdl, @cBuffer, nTamLin+2)

ProcRegua(nBytes)

Do While nBytes == nTamLin+2

	cCOD	:= Substr(cBuffer, GD2->GD2_COLINI, GD2->GD2_TAMCOD)
	nVLR := SuperVal(Substr(cBuffer, GD2->GD2_COLINV, GD2->GD2_TAMVLR))  // Funcao que pega os valores com decimais

	DbSelectArea("GD3")
	DbSetOrder(2) // GD3_FILIAL + GD3_CODTAB + GD3_CODTXC + DTOS(GD3_DATVIG)
	If DbSeek(xFilial("GD3") + GD2->GD2_CODTAB + cCOD) .And. !Empty(cCOD)
		
		IncProc(OemToAnsi(STR0022) + GD3->GD3_CODTXC) //"Atualizando "

 	DbSelectArea("GD3")
 	RegToMemory("GD3", .F.)
 	
 	RecLock("GD3", .T.)
 	
		For nCont := 1 To FCount()  // Copia dados do registro original
			If "FILIAL" $ Field(nCont)
				FieldPut(nCont, xFilial("GD3"))
			Else
				FieldPut(nCont, M->&(Eval(bCampo, nCont)))
			EndIf
		Next nCont

		GD3->GD3_VALVTX := nVLR  // Atribui novos valores
		GD3->GD3_DATVIG := MV_PAR01
		GD3->GD3_LOGARQ := HS_LOGARQ()
 	MsUnLock()

	EndIf

 nBytes := fRead(nHdl, @cBuffer, nTamLin+2)

EndDo

End Transaction

fClose(nHdl)
          
Return(.T.)


/*
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_DescAA7º Autor ³ Daniel Peixoto     º Data ³  23/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de validacao dos campos de descricao.               º±±
±±º          ³ Chamada do X3_RELACAO do campo de Acordo com o Parametro   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function HS_DescAA7(cAlias, nCpo)

 Local cCodChave := ""
 Local cDescri   := ""  
 
 If cAlias == "GD3"
 
  cCodChave := IIf(Inclui, "", IIf(Alias() == "TMPGD3", (Alias())->GD3_CODTXD, ""))
  
  If !Empty(cCodChave)
   cDescri := HS_IniPadr("GAA", 1, cCodChave, "GAA_DESC")
  EndIf 
 
 EndIf
 
Return(cDescri) 
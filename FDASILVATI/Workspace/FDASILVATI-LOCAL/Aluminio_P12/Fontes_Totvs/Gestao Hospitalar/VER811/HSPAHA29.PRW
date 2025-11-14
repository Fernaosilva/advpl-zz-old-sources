#INCLUDE "HSPAHA29.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA29  º Autor ³ Manoel Filho       º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ VALORES DIFERENCIADOS DE PROCEDIMENTOS E HONORARIOS        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA29()
 Private aRotina := {{OemToAnsi(STR0001), "axPesqui"  , 0, 1   }, ; //"Pesquisar"
                     {OemToAnsi(STR0008), 'HSPAH291()', 0, 4, 2}} //"Plano"
                     
 Private cCadastro := STR0005 //"Valores Diferenciados de Procedimentos/Honorarios"
 
 DbSelectArea("GA9")
 DbSetOrder(1)
 mBrowse(006, 001, 022, 075, "GA9")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAH291 ³ Autor ³ Manoel Filho          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento dos Valores Difer. de Proced/Honorario³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH291(nOpc)
 Local nCntFor := 0, oDlg, nOpcA := 0
 
 Private nUsado := 0, aHeader := {}, aCols := {}, wVar, aRotOld := aRotina, cGac_ArqOri := "0"
 Private nGac_CodPla := 0, nGac_ArqOri := 0, nGac_CodPro := 0, nGac_DesPro := 0, nGac_DatVig := 0
 Private __cFilPla := GA9->GA9_CODCON
 
 aRotina := {{"", '', 0, 1}, ;    
             {"", '', 0, 2}, ;    
             {"", '', 0, 3}, ;    
             {"", '', 0, 4, 2}, ; 
             {"", '', 0, 5, 1}}      
             
 M->GAC_CODCON := GA9->GA9_CODCON
 
 DbSelectArea("SX3")
 DBSetOrder(1)
 DbSeek("GAC")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GAC")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   nUsado++
   aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, ;
                  SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                  SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, ;
                  SX3->X3_RELACAO, SX3->X3_RESERV})
  Endif

  If SX3->X3_CAMPO # "GAC_CODCON"
   wVar  := "M->" + SX3->X3_CAMPO
   &wVar := CriaVar(SX3->X3_CAMPO)
  EndIf 

  DbSkip()
 End                
 
 nGac_CodPla := aScan(aHeader, {| aVet | aVet[2] == "GAC_CODPLA"})
 nGac_ArqOri := aScan(aHeader, {| aVet | aVet[2] == "GAC_ARQORI"})
 nGac_CodPro := aScan(aHeader, {| aVet | aVet[2] == "GAC_CODPRO"})
 nGac_DesPro := aScan(aHeader, {| aVet | aVet[2] == "GAC_DESPRO"})
 nGac_DatVig := aScan(aHeader, {| aVet | aVet[2] == "GAC_DATVIG"})
 
 DbSelectArea("GAC")

 aCols:={}
 DbSelectArea("GAC")
 DbSetOrder(1)
 DbSeek(xFilial("GAC") + GA9->GA9_CODCON)
 While GAC->GAC_FILIAL == xFilial("GAC") .And. GAC->GAC_CODCON == GA9->GA9_CODCON .And. !Eof()
  aAdd(aCols, Array(nUsado + 1))
  For nCntFor := 1 to nUsado
   aCols[Len(aCols), nCntFor] := If(aHeader[nCntFor, 10] # "V", FieldGet(FieldPos(aHeader[nCntFor, 2])), CriaVar(aHeader[nCntFor, 2]))
  Next                                  
  aCols[Len(aCols), nUsado + 1] := .F.
  
  DbSelectArea("GAC")
  DbSkip()
 End

 DEFINE MSDIALOG oDlg TITLE STR0005 From 009, 000 To 028, 085	Of oMainWnd //"Valores Diferenciados de Procedimentos/Honorarios"
  oGetDados := MsGetDados():New(015, 001, 143, 335, 4,,,, .T.,,,,,)
  oGetDados:oBrowse:bChange := {|| HS_F3A29()}
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGetDados:TudoOk(), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})

 If nOpcA == 1
  GrvHSP29()
 EndIf
 
 aRotina := aRotOld
Return(Nil)

Static Function GrvHSP29()
 Local nItem := 0, lAchou := .F.

 For nItem :=1 To len(aCols)
  DbSelectArea("GAC")
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GAC") + GA9->GA9_CODCON + aCols[nItem, nGac_CodPla] + aCols[nItem, nGac_ArqOri] + aCols[nItem, nGac_CodPro] + DToS(aCols[nItem, nGac_DatVig]))
  If aCols[nItem, Len(aCols[nItem])] .And. lAchou // exclusao
   RecLock("GAC", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GAC")
  Else
   If !aCols[nItem, Len(aCols[nItem])]
    RecLock("GAC", !lAchou)
    HS_GRVCPO("GAC", aCols, aHeader, nItem) 
    GAC->GAC_FILIAL := xFilial("GAC")
    GAC->GAC_CODCON  := GA9->GA9_CODCON
    GAC->GAC_LOGARQ := HS_LogArq()
    MsUnlock()                  
   EndIf 
  EndIf
 Next   
Return(.T.)

Function HS_F3A29()
 If !(ReadVar() == "M->GAC_ARQORI")
  M->GAC_ARQORI := aCols[n][nGac_ArqOri]
 EndIf  

 cGac_ArqOri := IIF(ReadVar() == "M->GAC_ARQORI", M->GAC_ARQORI, aCols[n][nGac_ArqOri])
 
 If     cGac_ArqOri == "0" // Mat/Med
  oGetDados:aInfo[nGac_CodPro][01] := "SB1"
 ElseIf cGac_ArqOri == "1" // Procedimento/Honorario 
  oGetDados:aInfo[nGac_CodPro][01] := "GA7"
 EndIf
 
 oGetDados:oBrowse:Refresh()
Return(.T.)

Function HS_VldA29(cGac_ArqOri)
 Local lRet := .F., cAliasOld := Alias()
 
 If     cGac_ArqOri == "0"
  DbSelectArea("SB1")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("SB1") + PadR(AllTrim(M->GAC_CODPRO), Len(SB1->B1_COD)))
  If lRet
   M->GAC_DESPRO         := SB1->B1_DESC
   aCols[n, nGac_DesPro] := SB1->B1_DESC
  EndIf  
 ElseIf cGac_ArqOri == "1"
  DbSelectArea("GA7")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GA7") + PadR(AllTrim(M->GAC_CODPRO), Len(GA7->GA7_CODPRO)))
  If lRet
   M->GAC_DESPRO         := GA7->GA7_DESC
   aCols[n, nGac_DesPro] := GA7->GA7_DESC
  EndIf  
 EndIf                  
                                    
 If !lRet
  HS_MsgInf(STR0009, STR0007, STR0005) //"Item inválido"###"Atenção"###"Valores Diferenciados de Procedimentos/Honorarios"
  M->GAC_DESPRO         := Space(aHeader[nGac_DesPro, 4])
  aCols[n, nGac_DesPro] := Space(aHeader[nGac_DesPro, 4])
 EndIf
  
 DbSelectArea(cAliasOld)
Return(lRet)

Function HS_DesGac()
 Local cGac_ArqOri := IIf(Inclui, M->GAC_ARQORI, GAC->GAC_ARQORI)
 Local cGac_CodPro := IIf(Inclui, M->GAC_CODPRO, GAC->GAC_CODPRO)
 Local cDesGac := ""
 
 If     cGac_ArqOri == "0" // Mat / Med
  cDesGac := Posicione("SB1", 1, xFilial("SB1") + PadR(AllTrim(cGac_CodPro), Len(SB1->B1_COD))    , "B1_DESC")
 ElseIf cGac_ArqOri == "1" // Procedimentos                              
  cDesGac := Posicione("GA7", 1, xFilial("GA7") + PadR(AllTrim(cGac_CodPro), Len(GA7->GA7_CODPRO)), "GA7_DESC")
 EndIf
Return(cDesGac)
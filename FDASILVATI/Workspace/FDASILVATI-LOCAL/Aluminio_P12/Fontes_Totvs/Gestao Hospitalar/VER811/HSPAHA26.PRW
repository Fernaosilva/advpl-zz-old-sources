#include "HSPAHA26.CH"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA26  º Autor ³ Manoel Filho       º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ EXCECCOES DE LANCAMENTOS DE DESPESAS POR CONVÊNIO          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±± 
±±ºAlterações³ L.Gustavo Caloi 28/03/06 -> Padronização da HS_MsgInf()    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA26()
 Private aRotina := {{OemToAnsi(STR0001), "axPesqui"  , 0, 1   }, ; //"Pesquisar"
                     {OemToAnsi(STR0008), 'HSPAH261()', 0, 4, 2}  } //"Plano"

 Private cCadastro := STR0005 //"Excecoes de Lancamentos de Despesas Por Convenio"
 
 DbSelectArea("GA9")
 DbSetOrder(1)
 
 mBrowse(006, 001, 022, 075, "GA9")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAH261 ³ Autor ³ Manoel Filho          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento das Excecoes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH261(nOpc)
 Local nCntFor := 0, oDlg, nOpcA := 0
 
 Private nUsado := 0, aHeader := {}, aCols := {}, wVar, aRotOld := aRotina, cGa4_OriDes := "0"
 Private nGa4_CodPla := 0, nGa4_OriDes := 0, nGa4_CodDes := 0, nGa4_DesDes := 0, nGa4_DatVig := 0
 Private __cFilPla := GA9->GA9_CODCON
 
 aRotina := {{"", '', 0, 1}, ;    
             {"", '', 0, 2}, ;    
             {"", '', 0, 3}, ;    
             {"", '', 0, 4, 2}, ; 
             {"", '', 0, 5, 1}}
  
 M->GA4_CODCON := GA9->GA9_CODCON
             
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GA4")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GA4")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   nUsado++
   aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, ;
                  SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                  SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, ;
                  SX3->X3_RELACAO, SX3->X3_RESERV})
  Endif
                                 
  If SX3->X3_CAMPO # "GA4_CODCON"
   wVar  := "M->" + SX3->X3_CAMPO
   &wVar := CriaVar(SX3->X3_CAMPO)
  EndIf
   
  DbSkip()
 End                
          
 nGa4_CodPla := aScan(aHeader, {| aVet | aVet[2] == "GA4_CODPLA"})
 nGa4_OriDes := aScan(aHeader, {| aVet | aVet[2] == "GA4_ORIDES"})
 nGa4_CodDes := aScan(aHeader, {| aVet | aVet[2] == "GA4_CODDES"})
 nGa4_DesDes := aScan(aHeader, {| aVet | aVet[2] == "GA4_DESDES"})
 nGa4_DatVig := aScan(aHeader, {| aVet | aVet[2] == "GA4_DATVIG"})
 
 DbSelectArea("GA4")             

 aCols := {}
 DbSelectArea("GA4")
 DbSetOrder(1)
 DbSeek(xFilial("GA4") + GA9->GA9_CODCON)
 While GA4->GA4_FILIAL == xFilial("GA4") .And. GA4->GA4_CODCON == GA9->GA9_CODCON .And. !Eof()
  aAdd(aCols, Array(nUsado + 1))
  For nCntFor := 1 to nUsado
   aCols[Len(aCols), nCntFor] := If(aHeader[nCntFor, 10] # "V", FieldGet(FieldPos(aHeader[nCntFor, 2])), CriaVar(aHeader[nCntFor, 2]))
  Next                                  
  aCols[Len(aCols), nUsado + 1] := .F.
  
  DbSelectArea("GA4")
  DbSkip()
 End
 
 DEFINE MSDIALOG oDlg TITLE STR0005 From 009, 000 To 028, 085 Of oMainWnd //"Excecoes de Lancamentos de Despesas Por Convenio"
  oGetDados := MsGetDados():New(015, 001, 143, 335, 4,,,, .T.,,,,,)
  oGetDados:oBrowse:bChange := {|| HS_F3A26()}
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGetDados:TudoOk(), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
 If nOpcA == 1
  GrvHSP26()
 EndIf
 
 aRotina := aRotOld
Return(Nil)

Static Function GrvHSP26()
 Local nItem := 0, lAchou := .F.
 
 For nItem := 1 To Len(aCols)
  DbSelectArea("GA4")
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GA4") + GA9->GA9_CODCON + aCols[nItem, nGa4_CodPla] + aCols[nItem, nGa4_OriDes] + aCols[nItem, nGa4_CodDes] + DToS(aCols[nItem, nGa4_DatVig]))
  If aCols[nItem, Len(aCols[nItem])] .And. lAchou // exclusao
   RecLock("GA4", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GA4")
  Else
   If !aCols[nItem, Len(aCols[nItem])]
    RecLock("GA4", !lAchou)
    HS_GRVCPO("GA4", aCols, aHeader, nItem)
    GA4->GA4_FILIAL := xFilial("GA4")
    GA4->GA4_CODCON := GA9->GA9_CODCON
    GA4->GA4_LOGARQ := HS_LogArq()
    MsUnlock()                  
   Endif 
  Endif
 Next   
Return(.T.)

Function HS_F3A26()
 If !(ReadVar() == "M->GA4_ORIDES")
  M->GA4_ORIDES := aCols[n][nGa4_OriDes]
 EndIf  

 cGa4_OriDes := IIF(ReadVar() == "M->GA4_ORIDES", M->GA4_ORIDES, aCols[n][nGa4_OriDes])
 
 If     cGa4_OriDes == "0" // Mat/Med
  oGetDados:aInfo[nGa4_CodDes][01] := "SB1"
 ElseIf cGa4_OriDes == "1" .Or. cGa4_OriDes == "5" // Procedimento/Honorario 
  oGetDados:aInfo[nGa4_CodDes][01] := "GA7"
 ElseIf cGa4_OriDes == "3" // Procedimento Padrao
  oGetDados:aInfo[nGa4_CodDes][01] := "GA1"
 ElseIf cGa4_OriDes == "6" .Or. cGa4_OriDes == "7" // Grupo de Procedimentos
  oGetDados:aInfo[nGa4_CodDes][01] := "GAQ"
 ElseIf cGa4_OriDes == "8" // Centro de Custo
  oGetDados:aInfo[nGa4_CodDes][01] := "CTT"
 EndIf
 
 oGetDados:oBrowse:Refresh()
Return(.T.)

Function HS_VldA26(cGa4_OriDes)
 Local lRet := .F., cAliasOld := Alias()
 
 If     cGa4_OriDes == "0"
  DbSelectArea("SB1")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("SB1") + PadR(AllTrim(M->GA4_CODDES), Len(SB1->B1_COD)))
  If lRet
   M->GA4_DESDES         := SB1->B1_DESC
   aCols[n, nGa4_DesDes] := SB1->B1_DESC
  EndIf  
 ElseIf cGa4_OriDes $ "1/5"
  DbSelectArea("GA7")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GA7") + AllTrim(M->GA4_CODDES))
  If lRet .And. AllTrim(GA7->GA7_CODPRO) == AllTrim(M->GA4_CODDES)
   M->GA4_DESDES         := GA7->GA7_DESC
   aCols[n, nGa4_DesDes] := GA7->GA7_DESC
  EndIf
 ElseIf cGa4_OriDes $ "6/7"
  DbSelectArea("GAQ")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GAQ") + PadR(AllTrim(M->GA4_CODDES), Len(GAQ->GAQ_GRUPRO)))
  If lRet
   M->GA4_DESDES         := GAQ->GAQ_DESC
   aCols[n, nGa4_DesDes] := GAQ->GAQ_DESC
  EndIf 
 ElseIf cGa4_OriDes == "3"
  DbSelectArea("GA1")
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GA1") + PadR(AllTrim(M->GA4_CODDES), Len(GA1->GA1_CODPCT)))
  If lRet
   M->GA4_DESDES         := GA1->GA1_DESC
   aCols[n, nGa4_DesDes] := GA1->GA1_DESC
  EndIf
 ElseIf cGa4_OriDes == "8"
  lRet := HS_VldCCu(M->GA4_CODDES, "M->GA4_DESDES")
  If lRet
   aCols[n, nGa4_DesDes] := M->GA4_DESDES
  EndIf 
 EndIf                  
                                    
 If !lRet
  HS_MsgInf(STR0009, STR0007, STR0010) //"Item inválido"###"Atenção"####"Tratamento das Exceções"
  M->GA4_DESDES         := Space(aHeader[nGa4_DesDes, 4])
  aCols[n, nGa4_DesDes] := Space(aHeader[nGa4_DesDes, 4])
 EndIf
  
 DbSelectArea(cAliasOld)
Return(lRet)

Function HS_DesGa4()
 Local cGa4_OriDes := IIf(Inclui, M->GA4_ORIDES, GA4->GA4_ORIDES)
 Local cGa4_CodDes := IIf(Inclui, M->GA4_CODDES, GA4->GA4_CODDES)
 Local cDesGa4 := ""
 
 If     cGa4_OriDes == "0" // Mat / Med
  cDesGa4 := Posicione("SB1", 1, xFilial("SB1") + PadR(AllTrim(cGa4_CodDes), Len(SB1->B1_COD))    , "B1_DESC")
 ElseIf cGa4_OriDes == "1" .Or. cGa4_OriDes == "5" // Procedimentos                              
  cDesGa4 := Posicione("GA7", 1, xFilial("GA7") + PadR(AllTrim(cGa4_CodDes), Len(GA7->GA7_CODPRO)), "GA7_DESC")
 ElseIf cGa4_OriDes == "3" // Procedimento Padrao
  cDesGa4 := Posicione("GA1", 1, xFilial("GA1") + PadR(AllTrim(cGa4_CodDes), Len(GA1->GA1_CODPCT)), "GA1_DESC")
 ElseIf cGa4_OriDes == "6" .Or. cGa4_OriDes == "7" // Grupo de Procedimentos
  cDesGa4 := Posicione("GAQ", 1, xFilial("GAQ") + PadR(AllTrim(cGa4_CodDes), Len(GAQ->GAQ_GRUPRO)), "GAQ_DESC")
 ElseIf cGa4_OriDes == "8"
  cDesGa4 := HS_RDescCC(cGa4_CodDes)
 EndIf
Return(cDesGa4)
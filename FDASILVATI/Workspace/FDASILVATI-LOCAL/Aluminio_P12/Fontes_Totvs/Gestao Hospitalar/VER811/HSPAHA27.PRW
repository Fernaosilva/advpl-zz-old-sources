#include "HSPAHA27.CH"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA27  º Autor ³ Manoel Filho       º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ PRECOS DE CH'S E FILMES                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA27()
 Private aRotina := {{OemToAnsi(STR0001), "axPesqui"  , 0, 1   }, ; //"Pesquisar"
                     {OemToAnsi(STR0008), 'HSPAH271()', 0, 4, 2}} //"Plano"
                     
 Private cCadastro := STR0005 //"Precos de CH'S e Filmes Por Convenio"
 
 DbSelectArea("GA9")
 DbSetOrder(1)

 mBrowse(06, 01, 22, 75, "GA9")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAH271 ³ Autor ³ Manoel Filho          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento das Excecoes                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH271()
 Local nCntFor := 0, oDlg, nOpcA := 0
 
 Private nUsado := 0, aHeader := {}, aCols := {}, wVar, aRotOld := aRotina
 Private nGa6_CodPla := 0, nGa6_TipChF := 0, nGa6_DatVig := 0
 Private nGa6_CodCCu := 0, nGa6_DesCCu := 0
 Private __cFilPla := GA9->GA9_CODCON 
 
 aRotina := {{"", '', 0, 1},;    && Pesquisar
             {"", '', 0, 2},;    && Visualizar
             {"", '', 0, 3},;    && Incluir
             {"", '', 0, 4, 2},; && Alterar
             {"", '', 0, 5, 1} } && Excluir             
             
 M->GA6_CODCON := GA9->GA9_CODCON
 
 DbSelectArea("SX3")
 DBSetOrder(1)
 DbSeek("GA6")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GA6")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   nUsado++
   aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, ;
                  SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                  SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, ;
                  SX3->X3_RELACAO, SX3->X3_RESERV})
  Endif
                                  
  If SX3->X3_CAMPO # "GA6_CODCON"
   wVar  := "M->" + SX3->X3_CAMPO
   &wVar := CriaVar(SX3->X3_CAMPO)
  EndIf 

  DbSkip()
 End                                                   
 
 nGa6_CodPla := aScan(aHeader, {| aVet | aVet[2] == "GA6_CODPLA"})
 nGa6_TipChF := aScan(aHeader, {| aVet | aVet[2] == "GA6_TIPCHF"})
 nGa6_DatVig := aScan(aHeader, {| aVet | aVet[2] == "GA6_DATVIG"})
 nGa6_CodCCu := aScan(aHeader, {| aVet | aVet[2] == "GA6_CODCCU"})
 nGa6_DesCCu := aScan(aHeader, {| aVet | aVet[2] == "GA6_DESCCU"})
 
 aCols := {}
 DbSelectArea("GA6")
 DbSetOrder(1)
 DbSeek(xFilial("GA6") + GA9->GA9_CODCON)
 While GA6->GA6_FILIAL == xFilial("GA6") .And. GA6->GA6_CODCON == GA9->GA9_CODCON .And. !Eof()
  aAdd(aCols, Array(nUsado + 1))
  For nCntFor := 1 to nUsado
   aCols[Len(aCols), nCntFor] := If(aHeader[nCntFor, 10] # "V", FieldGet(FieldPos(aHeader[nCntFor, 2])), CriaVar(aHeader[nCntFor, 2]))
  Next                                  
  aCols[Len(aCols), nUsado + 1] := .F.

  DbSelectArea("GA6")
  DbSkip()
 End
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From 009, 000 To 028, 085 Of oMainWnd
  oGetDados := MsGetDados():New(015, 001, 143, 335, 4,,,, .T.,,,,,)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, IIf(oGetDados:TudoOk(), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
  
 If nOpcA == 1
  GrvHSP27()
 EndIf      
 
 aRotina := aRotOld
Return(Nil)

Static Function GrvHSP27()
 Local nItem := 0, lAchou := .F.

 For nItem := 1 to Len(aCols)
  DbSelectArea("GA6")                                                                               
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GA6") + GA9->GA9_CODCON + aCols[nItem, nGa6_CodPla] + aCols[nItem, nGa6_TipChF] + aCols[nItem, nGa6_CodCCu] + DToS(aCols[nItem, nGa6_DatVig]))
  If aCols[nItem, Len(aCols[nItem])] .And. lAchou // exclusao
   RecLock("GA6", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GA6")
  Else
   If !aCols[nItem, Len(aCols[nItem])]
    RecLock("GA6", !lAchou)
    HS_GRVCPO("GA6", aCols, aHeader, nItem)
    GA6->GA6_FILIAL := xFilial("GA6")
    GA6->GA6_CODCON := GA9->GA9_CODCON
    GA6->GA6_LOGARQ := HS_LogArq()
    MsUnlock()                  
   EndIf 
  EndIf
 Next   
Return(.T.)
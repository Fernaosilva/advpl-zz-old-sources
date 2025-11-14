#INCLUDE "HSPAHA30.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA30  º Autor ³ Manoel Filho       º Data ³  27/11/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ VALORES DE CH'S DIFERENCIADOS POR CONVENIO/GRUPO AMB       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function HSPAHA30()
 Private aRotina := {}, cCadastro := STR0005 //"Valores Diferenciados Por Grupo AMB"
                        
 aRotina := {{OemToAnsi(STR0001), "axPesqui"  , 0, 1}, ; //"Pesquisar"
             {OemToAnsi(STR0009), 'HSPAH301()', 0, 4, 2}} //"Plano"

 DbSelectArea("GA9")
 DbSetOrder(1)

 mBrowse(06, 01, 22, 75, "GA9")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ HSPAH301 ³ Autor ³ Manoel Filho          ³ Data ³30/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de Tratamento dos Valores Difer. Por Grupo AMB      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAH301()
 Local nCntFor := 0, oDlg, nOpcA := 0

 Private nUsado := 0, aHeader := {}, aCols := {}, wVar, aRotOld := aRotina
 Private nGa5_CodPla := 0, nGa5_CodGpa := 0, nGa5_DatVig := 0
 Private __cFilPla := GA9->GA9_CODCON 
 
 aRotina := {{"", '', 0, 1},;    && Pesquisar
             {"", '', 0, 2},;    && Visualizar
             {"", '', 0, 3},;    && Incluir
             {"", '', 0, 4, 2},; && Alterar
             {"", '', 0, 5, 1} } && Excluir             
             
 M->GA5_CODCON := GA9->GA9_CODCON

 DbSelectArea("SX3")
 DBSetOrder(1)
 DbSeek("GA5")
 While !Eof() .And. (SX3->X3_ARQUIVO == "GA5")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   nUsado++
   aAdd(aHeader, {TRIM(X3Titulo()), SX3->X3_CAMPO, SX3->X3_PICTURE, ;
                  SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_VALID, ;
                  SX3->X3_USADO, SX3->X3_TIPO, SX3->X3_ARQUIVO, SX3->X3_CONTEXT, ;
                  SX3->X3_RELACAO, SX3->X3_RESERV})
  Endif

  If SX3->X3_CAMPO # "GA5_CODCON"  
   wVar  := "M->" + SX3->X3_CAMPO
   &wVar := CriaVar(SX3->X3_CAMPO)
  EndIf 

  DbSkip()
 End
 DbSelectArea("GA5")             

 nGa5_CodPla := aScan(aHeader, {| aVet | aVet[2] == "GA5_CODPLA"})
 nGa5_CodGpa := aScan(aHeader, {| aVet | aVet[2] == "GA5_CODGPA"})
 nGa5_DatVig := aScan(aHeader, {| aVet | aVet[2] == "GA5_DATVIG"})
 
 aCols := {}
 DbSelectArea("GA5")
 DbSetOrder(1)
 DbSeek(xFilial("GA5") + GA9->GA9_CODCON)
 While GA5->GA5_FILIAL == xFilial("GA5") .And. GA5->GA5_CODCON == GA9->GA9_CODCON .And. !Eof()
  aAdd(aCols, Array(nUsado + 1))
  For nCntFor := 1 To nUsado
   aCols[Len(aCols), nCntFor] := If(aHeader[nCntFor, 10] # "V", FieldGet(FieldPos(aHeader[nCntFor, 2])), CriaVar(aHeader[nCntFor, 2]))
  Next

  aCols[Len(aCols), nUsado + 1] := .F.

  DbSelectArea("GA5")
  DbSkip()
 End

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0008) From 009, 000 To 028, 085 Of oMainWnd //"Valores Diferenciados de Grupos AMB"
  oGetDados := MsGetDados():New(015, 001, 143, 335, 4,,,, .T.,,,,,)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| nOpcA := 1, If(oGetDados:TudoOk(), oDlg:End(), nOpcA := 0)}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
  
 If nOpcA == 1
  GrvHSP30()
 EndIf
Return(Nil)

Static Function GrvHSP30()
 Local nItem := 0, lAchou := .F.

 For nItem := 1 To Len(aCols)
  DbSelectArea("GA5")    
  DbSetOrder(1)
  lAchou := DbSeek(xFilial("GA5") + GA9->GA9_CODCON + aCols[nItem, nGa5_CodPla] + aCols[nItem, nGa5_CodGpa] + DToS(aCols[nItem, nGa5_DatVig]))
  If aCols[nItem, Len(aCols[nItem])] .And. lAchou // exclusao
   RecLock("GA5", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GA5")
  Else
   If !aCols[nItem, Len(aCols[nItem])]
    RecLock("GA5", !lAchou)
    HS_GRVCPO("GA5", aCols, aHeader, nItem) 
    GA5->GA5_FILIAL := xFilial("GA5")
    GA5->GA5_CODCON := GA9->GA9_CODCON
    GA5->GA5_LOGARQ := HS_LogArq()
    MsUnlock()                  
   Endif 
  Endif
 Next   
Return(.T.)
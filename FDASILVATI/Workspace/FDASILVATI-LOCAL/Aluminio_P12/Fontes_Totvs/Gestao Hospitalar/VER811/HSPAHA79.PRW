#INCLUDE "HSPAHA79.ch"
#include "protheus.CH"
#include "colors.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA79  º Autor ³ José Orfeu         º Data ³  18/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Controle de Guias                                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHA79()
 Local aCores := {{"GC9->GC9_STATUS == '0'", 'BR_VERDE'   }, ;	    
                  {"GC9->GC9_STATUS == '1'", 'BR_VERMELHO'}}

 Private aRotina, cCadastro
 Private nOpcE, nOpcG
 Private cAliasEnchoice := "GC9"
 Private lConfGuia := .F. // Utilizado na inicialização padrão dos campos define se o campo podera ser editado ou não

 aRotina := {{OemtoAnsi(STR0002), "axPesqui"   , 0, 1}, ; // "Pesquisar"
             {OemToAnsi(STR0003), "axVisual"   , 0, 2}, ; // "Visualizar"
             {OemToAnsi(STR0004), "HS_AHA79(3)", 0, 3}, ; // "Incluir"
             {OemToAnsi(STR0005), "HS_AHA79(4)", 0, 4}, ; // "Alterar"
             {OemToAnsi(STR0006), "HS_AHA79(6)", 0, 4}, ; // "Confirmar"
             {OemToAnsi(STR0007), "HS_AHA79(5)", 0, 5}, ; // "Excluir"
             {OemtoAnsi(STR0008), "HS_LEGA79"  , 0, 1}}   // "Legenda"
                     
 cCadastro := STR0001 //"Controle de Guias"

 dbSelectArea("GC9")
 dbSetOrder(1)
                          
 mBrowse(06, 01, 22, 75, "GC9",,,,,, aCores)
Return(Nil)

Function HS_AHA79(nOpc)
 Local bCampo := {|nCPO| Field(nCPO)}
 Local nCntFor := 0
 Private aGets := {}  // matriz que contem os campos que vao receber digitacao na enchoice
 Private aTela := {}  // matriz que contem os campos que vao aparecer na enchoice
 Private wVar
 
 If nOpc == 6
  lConfGuia := .T.
 Else
  lConfGuia := .F.
 EndIf 
 
 If nOpc == 3 // Incluir
  nOpcE := 3 
  nOpcG := 3
 ElseIf nOpc == 4 .Or. nOpc == 6 // Alterar ou Confirmar
  nOpcE := 4
  nOpcG := 3
 ElseIf nOpc == 2 // Visualizar
  nOpcE := 2
  nOpcG := 2
 Else             // Excluir
  nOpcE := 5
  nOpcG := 5
 EndIf

 aCpoEnchoice  :={}
 DbSelectArea("SX3")
 DbSetOrder(1)
 DbSeek("GC9")
 While !Eof() .and. (SX3->X3_ARQUIVO == "GC9")
  If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
   AADD(aCpoEnchoice, SX3->X3_CAMPO)
  
   wVar  := "M->" + SX3->X3_CAMPO
   &wVar := CriaVar(SX3->X3_CAMPO)
  EndIf 
  dbSkip()
 End        

 If nOpc # 3 // se nao for inclusao
  DbSelectArea("GC9")
  For nCntFor := 1 TO FCount()
   M->&(EVAL(bCampo, nCntFor)) := FieldGet(nCntFor)                                                              
  Next
 Endif
 
 If nOpc == 6
  M->GC9_STATUS := "1"
 Else
  If nOpc == 3
   M->GC9_STATUS := "0"
   M->GC9_DATENT := CToD(" ")
   M->GC9_DATVAL := CToD(" ")
  EndIf  
 EndIf

 nOpcA := 0

 DEFINE MSDIALOG oDlg TITLE cCadastro From 09, 00 to 25, 80 of oMainWnd
  EnChoice(cAliasEnchoice,, nOpcE,,,, aCpoEnchoice, {13, 01, 122, 316},, 3,,,,,, .F.)
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| Obrigatorio(aGets, aTela), nOpca := 1, oDlg:End()}, ;
                                                           {|| nOpcA := 0, oDlg:End()})
 
 If nOpcA == 1
  GrvAHA79()
 EndIf                                   
Return

Static Function GrvAHA79()
 If nOpcG # 2 // nao for consulta
  If Inclui .or. Altera
   RecLock("GC9", Inclui)
   HS_GRVCPO("GC9")
   MsUnLock()
  Else  // exclusao
   RecLock("GC9", .F., .T.)
   DbDelete()
   MsUnlock()
   WriteSx2("GC9") 
  Endif
 EndIf 
Return(.T.)

Function HS_LEGA79()
 BrwLegenda(cCadastro, "Legenda", {{'BR_VERDE'   , STR0009}, ; // "Pendente"
                                   {'BR_VERMELHO', STR0010}})  // "Entregue"
Return(.T.)
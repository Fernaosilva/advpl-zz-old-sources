#INCLUDE "HSPAHP09.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP09  º Autor ³ Manoel/Jose Robertoº Data ³  04/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Fechamento / Reabertura de Contas                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP09() 
Local aTipOpe := {STR0001,STR0002} //"Fechamento"###"Reabertura"
Local aCores   := {{ "GAD->GAD_DATFEC == Ctod(' ')",'BR_VERDE' },;	    
                   { "GAD->GAD_DATFEC <> Ctod(' ')",'BR_VERMELHO'}}    

nOpca   := 0
cTipOpe := STR0001 //"Fechamento"

DEFINE MSDIALOG oDlg TITLE OemtoAnsi("") FROM  02,04 TO 08,28 OF oMainWnd 

@  02, 02 TO 22,94 LABEL OemtoAnsi(STR0003) OF oDlg PIXEL //"Tipo de Operacao"
@  07, 04 MSCOMBOBOX oTipOpe VAR cTipOpe SIZE 88,50 COLOR CLR_BLACK ITEMS aTipOpe OF oDlg PIXEL

DEFINE SBUTTON FROM 25,25 TYPE 1 ACTION (nOpca := 1,oDlg:End());
ENABLE OF oDlg
DEFINE SBUTTON FROM 25,56 TYPE 2 ACTION (nOpca := 2,oDlg:End());
ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

if nOpca # 1
	Return
Endif

                   
If  Subs(cTipOpe,1,1) == "F" // Fechamento
	cCadastro := OemToAnsi(STR0004) //"Fechamento de Contas"

 aRotina   := {	{OemtoAnsi(STR0005),"axPesqui"	, 		0, 1} ,; 	//"Pesquisar"
																{OemtoAnsi(STR0006),"HS_P09(2)", 		0, 2},; 		//"Fechar"
	       		   			{OemtoAnsi(STR0007),"HS_LEGFEC()",	0, 1}} 			//"Legenda"
	       		   
ElseIf Subs(cTipOpe,1,1) == "R" // Reabertura
	cCadastro	:= OemToAnsi(STR0008) //"Reabertura de Contas"

 aRotina 		:= {	{OemtoAnsi(STR0005),"axPesqui", 			0, 1} ,;	//"Pesquisar"
																{OemtoAnsi(STR0009),"HS_P09(2)"	,	 	0, 2},; 	//"Reabrir"
			       						{OemtoAnsi(STR0007),"HS_LEGFEC()",	0, 1}} 		//"Legenda"
Endif

dbSelectArea("GAD")

mBrowse( 6, 1,22,75,"GAD",,,,,,aCores)


Return nil

Function HS_P09()
 Local cRegAte := GAD->GAD_REGATE, cNomPac := GAD->GAD_NOME, cCodCon := GAD->GAD_CODCON
 Local cNomCon := Posicione("GA9", 1, xFilial("GA9") + cCodCon, "GA9_NREDUZ")
 Local cCodPla := GAD->GAD_CODPLA, cDesPla := AllTrim(HS_DesPla(GAD->GAD_CODCON, GAD->GAD_CODPLA))
 Local cNroLot := GAD->GAD_NUMLOT, cNovLot := Space(Len(GAD->GAD_NUMLOT)), nOpcA := 0
 Local o01, o02, o03, o04, o05, o06, o07, oDlg
 Local cMV_LocCont := AllTrim(GetMV("MV_LOCCONT"))

 If Subs(cTipOpe,1,1) == "F" // Fechamento
  If GAD->GAD_DATALT == Ctod(" ")
   MsgStop(STR0012+cTipOpe+STR0013,STR0014) //"Não é Possível Fazer "###" , o Paciente Não teve Alta."###"Atenção"
   Return(.F.)
  Endif

  If GAD->GAD_DATFEC # CTOD(" ")
   MsgStop(STR0015+Dtoc(GAD->GAD_DATFEC)+STR0016,STR0014) //"Esta Conta já se encontra Fechada desde "###"! Não poderá ser Fechada novamente!"###"Atenção"
   Return(.F.)
  Endif
   
  If !MsgYesNo(STR0010+cTipOpe+STR0011) //"Confirma "###" da Conta?"
   Return(.F.)
  Endif

  DbSelectArea("GA9")
  DbSeek(xFilial("GA9") + GAD->GAD_CODCON)
  
  RecLock("GAD", .F.)
  GAD->GAD_DATFEC := dDataBase
  MsUnlock()

  nOpca := 0

  DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 09, 14 to 26, 93	Of oMainWnd
   @ 022, 008 Say OemToAnsi(STR0018) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Nro Registro"
   @ 022, 065 MSGet o01 var cRegAte Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
   @ 033, 008 Say OemToAnsi(STR0019) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nome"
   @ 033, 065 MSGet o02 var cNomPac Picture "@!" Size 130,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
   @ 044, 008 Say OemToAnsi(STR0020) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Convenio"
   @ 044, 065 MSGet o03 var cCodCon Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
   @ 044, 110 MSGet o04 var cNomCon Picture "@!" Size 130,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
   @ 055, 008 Say OemToAnsi(STR0021) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Plano"
   @ 055, 065 MSGet o05 var cCodPla Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
   @ 055, 110 MSGet o06 var cDesPla Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.

   @ 066, 008 Say OemToAnsi(STR0022) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nro do Lote"
   @ 066, 065 MSGet o07 var cNroLot Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.

   @ 089, 008 Say OemToAnsi(STR0023) Size 170,7 PIXEL COLOR CLR_RED OF oDlg //"Informe o Novo Numero do Lote"

   @ 100, 008 Say OemToAnsi(STR0024) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Novo Nro do Lote"
   @ 100, 065 MSGet o09 var cNovLot Picture "@!" F3 "GAT" Valid HS_VLotFat(cNovLot) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,{|| nOpca := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()})
   
  If nOpcA # 1
   Return(.F.)
  Endif
         
  RecLock("GAD",.f.)
  GAD->GAD_NUMLOT := cNovLot
  MsUnlock()
                               
  DbSelectArea("GA9")
  DBSetOrder(1)
  DbSeek(xFilial("GA9") + GAD->GAD_CODCON)
  If HS_RCfgCP(GAD->GAD_CODCON, GAD->GAD_CODPLA, "_TIPCON") == "1" // Somente para atendimentos particulares
   HS_IntLoja(GAD->GAD_REGATE) // Gera integração com o SigaLoja
  EndIf
 ElseIf Subs(cTipOpe,1,1) == "R" // Reabertura
  If GAD->GAD_DATFEC == CTOD(" ")
   MsgStop(STR0017,STR0014) //"Esta Conta já se encontra Aberta! Não poderá ser Aberta novamente!"###"Atenção"
   Return .f.
  Endif                  
  
  If GAD->GAD_STATUS > "2"
   MsgStop(STR0025, STR0014) //"Esta conta já foi gerado fatura e não pode ser reaberta"
   Return .f.
  Endif     
  
  If GAD->GAD_STATUS == "2"
   If !MsgYesNo(STR0026, STR0014) //"Conta ja foi faturada, deseja desfazer o faturamento"
    Return(.F.)
   EndIf 
  EndIf
  
  RecLock("GAD",.f.)         
  GAD->GAD_NUMLOT := Space(Len(GAD->GAD_NUMLOT))
  GAD->GAD_DATFEC := CToD("")
  If GAD->GAD_STATUS == "2"
   GAD->GAD_DATFAT := CToD("")
   GAD->GAD_DATTRA := CToD("")
   GAD->GAD_STATUS := IIf(cMV_LocCont == "0", "0", "1")
   GAD->GAD_DATSTA := dDataBase
  EndIf 
  MsUnlock()

  If GAD->GAD_STATUS == "2"
   Processa({|| HS_DelFat(GAD->GAD_REGATE)})
  EndIf
 Endif
Return(.T.)
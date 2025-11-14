#INCLUDE "HSPAHP10.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP10  º Autor ³ Manoel/Jose Robertoº Data ³  04/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atribuicao de Lotes                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP10() 
 Local aCores := {{"GAD->GAD_NUMLOT == Space(4)",'BR_VERDE'   }, ;	    
                  {"GAD->GAD_NUMLOT <> Space(4)",'BR_VERMELHO'}}

 cCadastro := OemToAnsi(STR0001) //"Atribuicao de Lotes"

 aRotina   := {{OemtoAnsi(STR0002), "HS_PESQ()"  , 0, 1}, ; //"Pesquisar"
       		   {OemtoAnsi(STR0003), "HSAHP101()" , 0, 2}, ; //"Atribuir"
       		   {OemtoAnsi(STR0020), "HSAHP102()" , 0, 2}, ; //"Automatica"
       		   {OemtoAnsi(STR0004), "HS_LEGLOT()", 0, 1}}   //"Legenda"

 DbSelectArea("GAD")

 mBrowse(06, 01, 22, 75, "GAD",,,,,, aCores)
Return(Nil)


//////////////////////////////////
Function HSAHP101()
 If !MsgYesNo(STR0005) //"Confirma a Atribuição do Lote?"
  Return(Nil)
 Endif

 DbSelectArea("GA9")
 DbSeek(xFilial("GA9") + GAD->GAD_CODCON)

 M->RegAte := GAD->GAD_REGATE
 M->NomPac := GAD->GAD_NOME
 M->CodCon := GA9->GA9_CODCON
 M->NomCon := GA9->GA9_NREDUZ
 M->CodPla := GAD->GAD_CODPLA
 M->DesPla := AllTrim(HS_DesPla(GAD->GAD_CODCON, GAD->GAD_CODPLA))
 M->NroLot := GAD->GAD_NUMLOT
 M->NovLot := Space(4)
 
 nOpca := 0

 DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 09, 14 to 26, 93	Of oMainWnd
  @ 022, 008 Say OemToAnsi(STR0008) Size 60,0  PIXEL COLOR CLR_BLUE OF oDlg //"Nro Registro"
  @ 022, 065 MSGet o01 var M->RegAte Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
  @ 033, 008 Say OemToAnsi(STR0009) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nome"
  @ 033, 065 MSGet o02 var M->NomPac Picture "@!" Size 130,7 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
  @ 044, 008 Say OemToAnsi(STR0010) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Convenio"
  @ 044, 065 MSGet o03 var M->CodCon Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 044, 110 MSGet o04 var M->NomCon Picture "@!" Size 130,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
	
  @ 055, 008 Say OemToAnsi(STR0011) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Padrao de Conforto"
  @ 055, 065 MSGet o05 var M->CodPla Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.
  @ 055, 110 MSGet o06 var M->DesPla Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.

  @ 066, 008 Say OemToAnsi(STR0012) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Nro do Lote"
  @ 066, 065 MSGet o07 var M->NroLot Picture "@!" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg When .f.

  @ 089, 008 Say OemToAnsi(STR0014) Size 170,7 PIXEL COLOR CLR_RED OF oDlg //"Informe o Novo Numero do Lote"

  @ 100, 008 Say OemToAnsi(STR0015) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Novo Nro do Lote"
  @ 100, 065 MSGet o09 var M->NovLot Picture "@!" F3 "GAT" Valid HS_VLotFat(M->NovLot) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg,{|| nOpca := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()})
   
 If nOpcA # 1
  Return(Nil)
 Endif
         
 RecLock("GAD",.f.)
 GAD->GAD_NUMLOT := M->NovLot
 MsUnlock()
Return(Nil)

Function HsAhp102()
 Local oDlg, nOpcA := 0
 Local cNovLot := Space(4)

 Private lAtrbAuto := .T. // Variavel utilizada na função HS_FilLote() que é utilizada na consulta padrão GAT
 
 DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 09, 14 to 15, 93	Of oMainWnd
  @ 22, 008 Say OemToAnsi(STR0015) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Novo Nro do Lote"
  @ 22, 065 MSGet o09 var cNovLot Picture "@!" F3 "GAT" Size  45,9 PIXEL COLOR CLR_BLACK OF oDlg
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, {|| nOpca := 1, oDlg:End()}, {|| nOpca := 0, oDlg:End()})
   
 If nOpcA == 1
  FS_ListaCnt(cNovLot)
 Endif
Return(Nil)

Static Function FS_ListaCnt(cLote)
 Local cAliasOld := Alias(), cIndOld := IndexOrd()
 Local oDlg, lRet := .F.       
 Local cMarca := GetMark()
 Local nOpcA := 0, oHS_MBrw, nFor := 1
 Local aItensMar := {}, cCpoChave := "GAD_REGATE"
 Local cCodPla := IIf(!Empty(GAT->GAT_CODPLA), "GAD->GAD_CODPLA == GAT->GAT_CODPLA", ".T.")
 Local cTipAte := IIf(GAT->GAT_TIPATE == "0", "GAD->GAD_ATENDI $ '06'", IIf(GAT->GAT_TIPATE == "1", "!(GAD->GAD_ATENDI $ '06')", "!Empty(GAD->GAD_ATENDI)"))
 Local cDatAte := "GAD->GAD_DATFEC >= GAT->GAT_DTILOT .And. GAD->GAD_DATFEC <= GAT->GAT_DTFLOT"
 
 DbSelectArea("GAD") 
 DbSetOrder(12) //GAD_FILIAL + GAD_CODCON + GAD_NUMLOT
 lRet := DbSeek(xFilial("GAD") + GAT->GAT_CODCON + Space(Len(GAD->GAD_NUMLOT)))
 If lRet
  HS_AtvFilt("GAD", "xFilial('GAD') == GAD->GAD_FILIAL .And. GAD->GAD_CODCON == GAT->GAT_CODCON .And. Empty(GAD->GAD_NUMLOT) .And. " + cDatAte + " .And. " + cCodPla + " .And. " + cTipAte)
  DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0021) From 09, 14 to 38, 94 of oMainWnd //"Guias Pendentes"
   oHS_MBrw := HS_MBrow(oDlg, "GAD", {013, 000, 317, 182},,,,, "GAD_OK",, @aItensMar, cCpoChave,, .T.)
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnChoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()}))
  HS_DtvFilt("GAD")                                     
 Else
  MsgStop(STR0022, STR0019) //"Nenhuma conta foi encontrada para o lote selecionando"###"Atenção"
 EndIf              
 
 If nOpcA == 1
  DbSelectArea("GAD")
  DbSetOrder(1)
  For nFor := 1 To Len(aItensMar)
   If aItensMar[nFor] # Nil                   
    If DbSeek(xFilial("GAD") + aItensMar[nFor][1])
     RecLock("GAD",.f.)
     GAD->GAD_NUMLOT := cLote
     MsUnlock()
    EndIf
   EndIf 
  Next
 EndIf
 
 DbSelectArea(cAliasOld)
 DbSetOrder(cIndOld)
Return(Nil)

Function HS_VLotFat(cNumLot)
 Local cAliasOld := Alias()
 
 If !Empty(cNumLot)
  cNumLot := PadR(AllTrim(cNumLot), 04, "0")
  DbSelectArea("GAT")
  DbSetOrder(2)
  If !DbSeek(xFilial("GAT") + GAD->GAD_CODCON + cNumLot)
   MsgStop(STR0017) //"Lote Invalido!"
   DbSelectArea(cAliasOld)
   Return(.F.)
  EndIf
  
  If IIf(!Empty(GAT->GAT_CODPLA), GAD->GAD_CODPLA # GAT->GAT_CODPLA, .F.)
   MsgStop(STR0023, STR0019) //"Padrão de conforto do lote não valido para este atendimento"###"Atenção"
   DbSelectArea(cAliasOld)
   Return(.F.)
  EndIf
    
  If IIf(GAT->GAT_TIPATE == "0", !(GAD->GAD_ATENDI $ "06"), IIF(GAT->GAT_TIPATE == "1", GAD->GAD_ATENDI $ "06", .F.))
   MsgStop(STR0024, STR0019) //"Tipo de atendimento do lote não valido para este atendimento"###"Atenção"
   DbSelectArea(cAliasOld)
   Return(.F.)
  EndIf
  
  If GAD->GAD_DATFEC < GAT->GAT_DTILOT .Or. GAD->GAD_DATFEC > GAT->GAT_DTFLOT
   MsgStop(STR0025, STR0019) //"A data de fechamento da conta não esta compreendida no período informado no lote"###"Atenção"
   DbSelectArea(cAliasOld)
   Return(.F.)	
  EndIf
 Endif                    
 DbSelectArea(cAliasOld)
Return(.T.)
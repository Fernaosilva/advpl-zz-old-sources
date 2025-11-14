#INCLUDE "HSPAHP04.ch"
#include "protheus.CH"
#include "colors.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHP04  º Autor ³ Jose Orfeu         º Data ³  11/11/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Revalorizacao de Contas                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HSPAHP04()
 Local aTipRev  := {"1=Paciente", "2=Convenio", "3=Convenio Lote", "4=Geral"}

 Private aRotina := {{OemtoAnsi(STR0003), "axPesqui"   , 0, 1}, ; //"Pesquisar" //"Pesquisar"
                     {OemtoAnsi(STR0004), "HS_RP04(2)", 0, 2}}   //"Revalorizar"
 Private nOpca   := 0
 Private cTipRev := "1=Paciente"

 DEFINE MSDIALOG oDlg TITLE OemtoAnsi("") FROM  02,04 TO 08,28 OF oMainWnd
  @  02, 02 TO 22,94 LABEL OemtoAnsi(STR0005) OF oDlg PIXEL //"Tipo de Revalorizacao"
  @  07, 04 MSCOMBOBOX oTipRev VAR cTipRev SIZE 88,50 COLOR CLR_BLACK ITEMS aTipRev OF oDlg PIXEL
  DEFINE SBUTTON FROM 25, 25 TYPE 1 ACTION (nOpca := 1, oDlg:End()) ENABLE OF oDlg
  DEFINE SBUTTON FROM 25, 56 TYPE 2 ACTION (nOpca := 2, oDlg:End()) ENABLE OF oDlg
 ACTIVATE MSDIALOG oDlg CENTER

 If nOpca # 1
  Return(Nil)
 Endif

 cTipRev := Subs(cTipRev, 01, 01)

 If cTipRev == "1" // Paciente
  cCadastro := OemToAnsi(STR0006) //"Revalorizacao por Paciente"
  DbSelectArea("GCY")                          
  DbSetOrder(1)
  mBrowse(06, 01, 22, 75, "GCY",, "GCY_TPALTA")
 ElseIf cTipRev == "2" // Convenio
  cCadastro := OemToAnsi(STR0037)//"Revalorizacao por Convenio"
  DbSelectArea("GA9")
  DbSetOrder(1)
  mBrowse(06, 01, 22, 75, "GA9") 
 ElseIf cTipRev == "3" // Convenio/Lote
  cCadastro := OemToAnsi(STR0007) //"Revalorizacao por Convenio/Lote"
  DbSelectArea("GAT")
  DbSetOrder(1)
  mBrowse(06, 01, 22, 75, "GAT")
 ElseIf cTipRev == "4"
  FS_Revalor()
 Endif
Return(Nil)

Function HS_RP04()
 If MsgYesNo(STR0013,STR0010) //"O Processo de Revalorização será iniciado! Confirma?"###"Atenção"
  FS_Revalor()
 Endif
Return(Nil)

Static Function FS_Revalor()
 Local aTipPdc := {STR0014, STR0015} //"0=Standard"###"1=Executivo"
 Local aRValPro := {}, lProExc := .F., cGlosa := "0"
 Local cCondGcz := ""

 If cTipRev == "1" // Paciente
  DbSelectArea("GCZ")
  DbSetOrder(2)
  DbSeek(xFilial("GCZ") + GCY->GCY_REGATE)
  
  M->RegAte := GCY->GCY_REGATE
  M->NomPac := GCY->GCY_NOME
  M->CodPla := GCZ->GCZ_CODPLA
  M->DesPla := HS_DesPla(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA)
	
  M->NovPla := Space(Len(GCZ->GCZ_CODPLA))
  M->NovDes := Space(Len(M->DesPla))
  M->DatIni := GCY->GCY_DATATE
  M->DatFin := IIf(Empty(GCY->GCY_DATALT), dDataBase, GCY->GCY_DATALT)
  
  nOpca := 0
	
  DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 9,14 to 30,93	of oMainWnd
   @ 015,008 Say OemToAnsi(STR0019) PIXEL OF oDlg //"Nro Registro"
   @ 015,065 MSGet o01 var M->RegAte Picture "@!" PIXEL OF oDlg When .f.
	
   @ 026,008 Say OemToAnsi(STR0020) PIXEL OF oDlg //"Nome"
   @ 026,065 MSGet o02 var M->NomPac Picture "@!" PIXEL OF oDlg When .f.
	
   @ 048,008 Say OemToAnsi(STR0038) PIXEL OF oDlg //"Plano"
   @ 048,065 MSGet o05 var M->CodPla Picture "@!" PIXEL OF oDlg When .f.
   @ 048,110 MSGet o06 var M->DesPla Picture "@!" PIXEL OF oDlg When .f.
   
   @ 083,008 Say OemToAnsi(STR0039) PIXEL OF oDlg //"Informe o novo plano do paciente"
	
   @ 111,008 Say OemToAnsi(STR0040) PIXEL OF oDlg //"Novo Plano"
   @ 111,065 MSGet o11 VAR M->NovPla Picture "@!" F3 "GCM" Valid FS_Get(1) OF oDlg PIXEL
   @ 111,110 MSGet o12 var M->NovDes Picture "@!" PIXEL OF oDlg When .f.
   
   @ 143,008 Say OemToAnsi(STR0041) PIXEL OF oDlg //"Período"
   @ 143,065 MSGet o15 var M->DatIni Picture "@D" Valid FS_Get(2) PIXEL OF oDlg
   @ 143,110 MSGet o16 var M->DatFin Picture "@D" Valid FS_Get(3) PIXEL OF oDlg
   
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, {|| nOpcA := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()})
  
  If nOpca == 1
   Begin Transaction
    Processa({|| HS_RevCnt(GCY->GCY_REGATE, M->NovPla, M->DatIni, M->DatFin, "R")}) // Revaloriza os arquivos GD5, GE5, GD6, GE6, GD7 e GE7

    //Arquivando a Mudança de Convênio no Arquivo de Log (GB7)
    DbSelectArea("GB7")
    RecLock("GB7", .T.)
     GB7->GB7_FILIAL := xFILIAL("GB7")
     GB7->GB7_REGATE := GCY->GCY_REGATE
     GB7->GB7_DATREV := dDatabase
     GB7->GB7_CPLAAN := M->CODPLA
     GB7->GB7_CPLAAT := M->NovPla
     GB7->GB7_LOGARQ := HS_LogArq()
    MsUnlock()
    
    DbSelectArea("GCY")
   End Transaction
  EndIf 
 Else // 2=Convenio ou 3=Convenio-Lote ou 4=Geral
  M->DatIni := dDataBase
  M->DatFin := dDataBase
  nOpcA := 0
	
  DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 09, 14 to 16,47 Of oMainWnd
   @ 22,008 Say OemToAnsi(STR0041) Size 60,0 PIXEL COLOR CLR_BLUE OF oDlg //"Período"
   @ 22,028 MSGet o15 var M->DatIni Picture "@D" Valid FS_Get(2) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
   @ 22,078 MSGet o16 var M->DatFin Picture "@D" Valid FS_Get(3) Size 45,9 PIXEL COLOR CLR_BLACK OF oDlg
  ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnChoiceBar(oDlg, {|| nOpca := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()})
  
  If nOpca == 1
   Begin Transaction      
    If cTipRev == "3" // Convenio Lote
    	cCondGcz := "xFilial('GCZ') == GCZ->GCZ_FILIAL .And. GCZ->GCZ_STATUS < '4' .And. GCZ->GCZ_CODCON == GAT->GAT_CODCON .And. GCZ->GCZ_NUMLOT == GAT->GAT_NUMLOT"
    ElseIf cTipRev == "2" // Convenio
    	cCondGcz := "xFilial('GCZ') == GCZ->GCZ_FILIAL .And. GCZ->GCZ_STATUS < '4' .And. GCZ->GCZ_CODCON == GA9->GA9_CODCON"
    Else // Geral
  	  cCondGcz := "xFilial('GCZ') == GCZ->GCZ_FILIAL .And. GCZ->GCZ_STATUS < '4'"
    EndIf

   	Processa({|| HS_RevCnt(,,,,,, M->DatIni, M->DatFin, "P", cCondGcz)}) // Revaloriza os arquivos GAK, GBK, GAL, GBL, GAO e GBO
   
   End Transaction
  EndIf 
 Endif
Return(Nil)
 
/////////////////////////////////////////////////////////////////
// Funcao de Validacao do Novo Convenio e Novo Padrao de Conforto
Static Function FS_Get(cPar)
 If cPar == 1
  DbSelectArea("GCM")
  DbSetOrder(2)
  If !DbSeek(xFilial("GCM") + M->NovPla)
   HS_MsgInf(STR0034, STR0010, STR0035) //"Plano Inválido!"###"Atenção"###"Validação de Novo Convênio e Novo Padrão de Conforto"
   Return(.F.)
  Endif
  M->NovDes := GCM->GCM_DESPLA
 ElseIf cPar == 2
  If Empty(M->DatIni) .Or. IIf(cTipRev == "1", M->DatIni < GCY->GCY_DATATE, M->DatIni > M->DatFin)
   HS_MsgInf(STR0036, STR0010, STR0035)//"Data invalida"###"Atenção"###"Validação de Novo Convênio e Novo Padrão de Conforto"
   Return(.F.)
  EndIf
 ElseIf cPar == 3
  If Empty(M->DatFin) .Or. M->DatFin > IIF(IIf(cTipRev = "1", Empty(GCY->GCY_DATALT), .T.), dDataBase, GCY->GCY_DATALT)
   HS_MsgInf(STR0036, STR0010, STR0035)//"Data invalida"###"Atenção"###"Validação de Novo Convênio e Novo Padrão de Conforto"
   Return(.F.)
  EndIf
 Endif
Return(.T.)
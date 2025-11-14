#INCLUDE "HSPAHA80.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHA80  บ Autor ณ Robson Ramiro Oliv.บ Data ณ  24/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Controle para localizacao de contas (Atendimentos)         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHA80()

Local aCposMB := {}
Local bKeyF12 := SetKey(VK_F12, {|| HS_FILHA80(.F., .T.)})

Private __aMarkBrow := {} // Usado na funcao de marca็ใo e desmarca็ao da MarkBrowse
Private lFilGm1     := .T. // Nao retirar essa variavel, esta sendo utilizada para validar o setor na funcao HS_VLDCSET no fonte HSPFUNCA.PRW, ESTA SENDO CHAMADA DO X1_VALID DO GRUPO DE PERGUNTAS HSP80A, 1a pergunta.

Private aCores := {	{"GCZ->GCZ_STATUS == '0'", 'BR_VERDE'   },;
{"GCZ->GCZ_STATUS == '1'",	'BR_VERMELHO'}}

Private aRotina, cCadastro
Private cPerg1    := "HSP80A"
Private cCodConv  := ""
Private cCodPla   := ""
Private cGuiaIni  := ""
Private cCodLoc   := ""
Private dDtAteIni := Ctod("  /  /  ")
Private dDtAteFin := Ctod("  /  /  ")
Private nTpAtend  := 0
Private nTpGuia   := 0
Private dDtLimite := Ctod("  /  /  ")
Private nStatus   := 0
Private cFilA80   := ""

aRotina := {	{OemtoAnsi(STR0001), "axPesqui",						0, 1},;	//"Pesquisar"
{OemToAnsi(STR0002), "axVisual('GCZ',GCZ->(Recno()),2)", 					0, 2},;	//"Visualizar"
{OemToAnsi(STR0003), "HS_A80Roti(1)",	0, 2},;	//"Ctrl. Contas"
{OemToAnsi(STR0004), "HS_A80Roti(2)",	0, 2},;	//"Ctrl. Faturamento"
{OemToAnsi(STR0040), "HS_A80Roti(3)",	0, 2},;	//"Impressao"
{OemtoAnsi(STR0005), "HS_A80Lege", 			0,	1}}  //"Legenda"

cCadastro := STR0006 //"Controle de Localiza็ใo de Contas"

If !Pergunte(cPerg1,.T.)
	Return()
EndIf

cCodLoc   := mv_par01
cCodConv  := mv_par02
cCodPla   := mv_par03
cGuiaIni  := mv_par04
cGuiaFin  := mv_par05
dDtAteIni := mv_par06
dDtAteFin := mv_par07
nTpAtend  := mv_par08
nTpGuia   := mv_par09
nStatus   := mv_par10

FS_Filtro(.F.)  //Monta o filtro

aAdd(aCposMB, { "GCZ_IDMARC",, "", "" })
aAdd(aCposMB, { HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_REGATE")[SX3->(FieldPos("X3_PICTURE"))] })
aAdd(aCposMB, { HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_CAMPO"))],, HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_TITULO"))], HS_CfgSx3("GCZ_NOME  ")[SX3->(FieldPos("X3_PICTURE"))] })

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("GCZ")
While !Eof() .And. SX3->X3_ARQUIVO == "GCZ"
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" .And. SX3->X3_CONTEXT <> "V" .And. ;
		aScan(aCposMB, {| aVet | SX3->X3_CAMPO == aVet[1]}) == 0
		aAdd(aCposMB, { SX3->X3_CAMPO,, SX3->X3_TITULO, SX3->X3_PICTURE })
	EndIf
	
	DbSkip()
End

dbSelectArea("GCZ")
dbSetOrder(1)

MarkBrowse("GCZ", "GCZ_IDMARC",, aCposMB, .F., GetMark(), "HS_MMarkB(@__aMarkBrow, cFilA80)",,,,, {|| oMB := GetMarkBrow(), oMB:bMark := {|| HS_BMark(@__aMarkBrow)} }, cFilA80, .T., aCores)

SetKey(VK_F12, bKeyF12)
Return(nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_A80Rotiบ Autor ณ                    บ Data ณ  23/02/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para montagem do browse de sele็ใo de contas        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_A80Roti(nOpc)

Local oDlg
Local nOpcA	    		:= 0
Local nFor		    		:= 0
Local	cGB3_NRPROT	:= Space(Len(GB3->GB3_NRPROT))
Local aArea							:= GetArea()
Local cUserRec				:= Space(15)
Local nCont       := 0
Local cNrProt     := 0
Local cRegAte     := ""
Local nGuiaAtu    := 0
Local nGuiaTot    := Len(__aMarkBrow)
Local cTpAltAM    := GETMV("MV_TPALTAM")
Local cTpAltPA    := GETMV("MV_TPALTPA")

If nOpc == 3 // Impressao
	If ! MsgYesNo(STR0078, STR0010) //"Confirma Relatorio ?  "###"Aten็ใo"
		Return(nil)
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE OemToAnsi("") From 00, 00 to 17, 50 of oMainWnd
	
	@ 015, 010 Say OemToAnsi(STR0037) OF oDlg PIXEL COLOR CLR_RED //"Nro. Protocolo"
	@ 015, 060 MSGet o01 var cGB3_NRPROT Valid FS_VldNC(cGB3_NRPROT) F3 "GB3" OF oDlg PIXEL COLOR CLR_BLACK
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, oDlg:End()}, {|| nOpcA := 0, oDlg:End()})
	
	If nOpcA == 1
		If GB3->GB3_TIPTRF == "0"
			RlTransf(cGB3_NRPROT, STR0008, STR0004) //"Ctrl. Contas"###"Ctrl. Faturamento"
		Else
			RlTransf(cGB3_NRPROT, STR0004, STR0008) //"Ctrl. Faturamento"###"Ctrl. Contas"
		Endif
	Endif
Else
	If ! MsgYesNo(STR0079, STR0010) //"Confirma Transferencia de Contas ?  "###"Aten็ใo"
		Return(nil)
	EndIf
	
	ProcRegua(nGuiaTot)
	
	Begin Transaction
	
	DbSelectArea("GB3")
	M->GB3_NRPROT := HS_VSxeNum("GB3", "M->GB3_NRPROT", 1)
	ConfirmSx8()
	
	For nGuiaAtu := 1 To nGuiaTot
		
		If Alias() <> "GCZ"
			DBSelectArea("GCZ")
		EndIf
		
		If IndexOrd() <> 1
			DBSetOrder(1)
		EndIf
		
		DBSeek(xFilial("GCZ") + __aMarkBrow[nGuiaAtu][1])
		
		IncProc(STR0086 + GCZ->GCZ_NRSEQG + "]") //"Aguarde, transferindo guia ["
		
		If GCZ->GCZ_REGATE <> GCY->GCY_REGATE
			DbSelectArea("GCY")
			DbSetOrder(1)
			DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE)
		EndIf
		
		If nOpc == 1 .And. GCZ->GCZ_ATENDI == "0" .AND. Empty(GCY->GCY_TPALTA)
			cRegAte += IIf(!Empty(cRegAte), ",", "") + GCZ->GCZ_REGATE
		ElseIf (nOpc == 1 .And. GCZ->GCZ_STATUS == "0") .Or. (nOpc == 2 .And. GCZ->GCZ_STATUS == "1")
			
			If GCY->GCY_ATENDI $ '12' .AND. EMPTY(GCY->GCY_DATALT) .AND. EMPTY(GCY->GCY_HORALT) .AND. EMPTY(GCY->GCY_TPALTA)
				If Empty(cTpAltAM)  .AND. GCY->GCY_ATENDI = "1"
				 HS_MsgInf(STR0083, STR0010, STR0085) //"Preencha o parametro MV_TPALTAM para atualizacao do campo tipo de alta para atendimento ambulatorial"##"Loc. Contas"##"Atencao"
				 Return()
				ElseIf Empty(cTpAltPA)  .AND. GCY->GCY_ATENDI = "2"
				 HS_MsgInf(STR0084, STR0010, STR0085) //"Preencha o parametro MV_TPALTPA para atualizacao do campo tipo de alta para Pronto Atendimento"##"Loc. Contas"##"Atencao"
				 Return()
				Endif 
				
				If GCY->GCY_ATENDI = "1" //Ambulatorio - da Alta
 				RecLock("GCY", .F.)
  				GCY->GCY_DATALT := GCY->GCY_DATATE
		  		GCY->GCY_HORALT := GCY->GCY_HORATE  
					 GCY->GCY_TPALTA := cTpAltAM
					MsUnlock()
 			Else	//Pronto Atend. 
  			If !EMPTY(GCY->GCY_QUAINT) .AND. !EMPTY(GCY->GCY_LEIINT) // Da Alta , Saida e Libera Leito
   			HS_GrvMovH(GCY->GCY_REGATE, GCY->GCY_CODLOC, GCY->GCY_QUAINT, GCY->GCY_LEIINT, "1", GCY->GCY_DATATE, GCY->GCY_HORATE, cTpAltPA)
   			HS_GrvMovH(GCY->GCY_REGATE, GCY->GCY_CODLOC, GCY->GCY_QUAINT, GCY->GCY_LEIINT, "2", GCY->GCY_DATATE, GCY->GCY_HORATE)
      HS_GrvMovH("", GCY->GCY_CODLOC, GCY->GCY_QUAINT, GCY->GCY_LEIINT, "5", GCY->GCY_DATATE, GCY->GCY_HORATE)
  		 Else
   		 RecLock("GCY", .F.)
   				GCY->GCY_DATALT := GCY->GCY_DATATE
	 	  		GCY->GCY_HORALT := GCY->GCY_HORATE  
	 				 GCY->GCY_TPALTA := cTpAltPA
	 				MsUnlock()
  		 EndIf
  		EndIf
			EndIf
			
			DbSelectArea("GCZ")
			RecLock("GCZ", .F.)
			GCZ->GCZ_STATUS := Iif(nOpc == 1, "1", "0")
			GCZ->GCZ_DATSTA := dDataBase
			GCZ->GCZ_NRPROT := M->GB3_NRPROT
			GCZ->GCZ_LOGARQ := HS_LOGARQ()
			MsUnlock()
			
			nCont++
		EndIf
		
	Next
	
	If nCont > 0
		DbSelectArea("GB3")
		RecLock("GB3", .T.)
		GB3->GB3_FILIAL	:= xFilial("GB3")
		GB3->GB3_NRPROT	:= M->GB3_NRPROT
		GB3->GB3_DATPRO	:= dDataBase
		GB3->GB3_USEREN	:= SubStr(cUsuario, 7, 15)
		GB3->GB3_USERRE	:= cUserRec
		GB3->GB3_TIPTRF := IIf(nOpc == 1, "0", "1")
		GB3->GB3_LOGARQ	:= HS_LOGARQ()
		MsUnLock()
		
		DbSelectArea("GCZ")
	EndIf
	
	End Transaction
	
	If !Empty(cRegAte)
		HS_MsgInf(STR0080 + cRegAte + STR0081, STR0010,STR0085) //"Os atendimentos ["###"] nao podem ser enviado para o faturamento porque nao tiveram alta"###"Atencao"
	EndIf
	
	HS_MMarkB(@__aMarkBrow, cFilA80, .T.) // Desmarca Guias
	
	If nCont > 0
		If nOpc == 1
			RlTransf(GB3->GB3_NRPROT, STR0008, STR0004) //"Ctrl. Contas"###"Ctrl. Faturamento"
		Elseif nOpc == 2
			RlTransf(GB3->GB3_NRPROT, STR0004, STR0008) //"Ctrl. Faturamento"###"Ctrl. Contas"
		Endif
	EndIf
EndIf

RestArea(aArea)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHS_A80Lege บ Autor ณ Rogerio Faro      บ Data ณ  24/09/03   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Fun็ใo para exibi็ใo das Legendas                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_A80Lege()

BrwLegenda(cCadastro, STR0005, {	{'BR_VERDE'   ,	STR0008},;		//"Legenda"###"Controle de Contas"
{'BR_VERMELHO'    ,	STR0004}})		//"Ctrl. Faturamento"
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ RlTransf บ Autor ณ Rogerio Faro       บ Data ณ  24/09/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina par impressใo do Relatorio de transfer๊ncia         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function RlTransf(cGB3_NRPROT, aTit1, aTit2)

Local cDesc1         := STR0019 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2         := STR0020 //"de acordo com os parametros informados pelo usuario."
Local cDesc3         := STR0021 //"Transferencia de Contas"
Local cPict          := ""
Local titulo         := STR0022 + aTit1 + STR0023 + aTit2 + STR0038 + cGB3_NRPROT //"Tranferencia do "###" para o " //" Nro. Protocolo "
//         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//Nome do Paciente                               Registro  Data      Hora   Motivo      Medico                          Plano                             Tp. Guia                          Nro Guia               Sequencia

Local nLin           := 80
Local Cabec1         :=STR0024
Local Cabec2         :=""   //STR0082
Local imprime        := .T.
Local aOrd           := {}

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite       := 132
Private tamanho      := "G"
Private nomeprog     := "HSPAHA80"
Private nTipo        := 15
Private aReturn      := { STR0025, 1, STR0026, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "HSPAHA80"
Private cString      := "GCZ"
Private cPerg        := "HSPA80"

If !Pergunte(cPerg,.T.)
	Return
Endif

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,cGB3_NRPROT) },Titulo)

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ ROGERIO FARO       บ Data ณ  25/09/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,cGB3_NRPROT)

Local nOrdem
Local I,P
Local aRegAte := {}
Local cCodCon := ""

SetRegua(RecCount()) 

If MV_PAR03==1
 Cabec2:=STR0082
EndIf 
 
DbSelectArea("GCZ")
DbSetOrder(7)
DbSeek(xFilial("GCZ") + cGB3_NRPROT)

Do While !Eof() .and. xFilial("GCZ") == GCZ->GCZ_FILIAL .and. cGB3_NRPROT == GCZ->GCZ_NRPROT
	GCY->(DbSetOrder(1))
	GCY->(DbSeek(xFilial("GCY") + GCZ->GCZ_REGATE))
	
	If GCZ->GCZ_CANCEL == '1'
		dbSkip()
		Loop
	EndIf
	
	aAdd(aRegAte, {GCZ->GCZ_CODCON, GCY->GCY_NOME, GCZ->GCZ_REGATE, GCY->GCY_DATATE, GCY->GCY_HORATE, GCY->GCY_ATENDI, GCY->GCY_CODCRM, GCZ->GCZ_CODPLA, GCZ->GCZ_CODTPG, GCZ->GCZ_NRGUIA, GCZ->GCZ_NRSEQG})

 DbSelectArea("GCZ")
	
	DbSkip()
End

If MV_PAR02 == 1
	aSort(aRegAte,,,{|x,y| x[1]+X[3] < y[1]+Y[3]})
Elseif MV_PAR02 == 2
	aSort(aRegAte,,,{|x,y| x[1]+X[2] < y[1]+Y[2]})
Elseif MV_PAR02 == 3
	aSort(aRegAte,,,{|x,y| x[3]+X[2] < y[3]+Y[2]})
Elseif MV_PAR02 == 4
	aSort(aRegAte,,,{|x,y| x[2] < y[2]})
Endif

For P := 1 to MV_PAR01
	I := 1
	
	For I := 1 to Len(aRegate)
		
		If lAbortPrint
			@nLin,00 PSAY STR0027 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		If nLin > 55
				Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin := 9
		Endif
		
		If I == 1
			nLin := nLin + 1
			@nLin,00 PSAY STR0047 + AllTrim(Str(Len(aRegAte))) //"Total de atendimentos do protocolo : "
			nLin := nLin + 2
		EndIf
		
		IF MV_PAR02 == 1  .OR. MV_PAR02 == 2
			if cCodCon <> aRegAte[I,1]
				nLin := nLin + 1
				@nLin,00 PSAY aRegAte[I,1] + "-" + POSICIONE("GA9",1, XFILIAL("GA9") + aRegAte[I,1], "GA9_NOME")
				nLin := nLin + 1
			Endif
		ENDIF
		
		@nLin,00 PSAY aRegAte[I,2]
		@nLin,47 PSAY aRegAte[I,3]
		@nLin,57 PSAY aRegAte[I,4]
		@nLin,67 PSAY aRegAte[I,5]
		
		If aRegAte[I,5] = "0"
			@nLin,74 PSAY STR0028 //"Internacao"
		Elseif aRegAte[I,5] = "1"
			@nLin,74 PSAY STR0029 //"Consulta"
		Elseif aRegAte[I,5] = "2"
			@nLin,74 PSAY STR0030 //"Exame"
		Elseif aRegAte[I,5] = "3"
			@nLin,74 PSAY STR0031 //"Retorno"
		Elseif aRegAte[I,5] = "4"
			@nLin,74 PSAY STR0032 //"Procedimento"
		Elseif aRegAte[I,5] = "5"
			@nLin,74 PSAY STR0033 //"Cur.Cardiaco"
		Elseif aRegAte[I,5] = "6"
			@nLin,74 PSAY STR0034 //"Rec. Nascido"
		Endif
		         
		@nLin,086 PSAY HS_INIPADR("SRA",  11, aRegAte[I,7], "RA_NOME",, .F.)
		@nLin,118 PSAY HS_INIPADR("GCM", 2 , aRegAte[I,8], "GCM_DESPLA",, .F. )
		@nLin,152 PSAY Substr (HS_INIPADR("GCU", 1 , aRegAte[I,9] , "GCU_DESTPG",, .F. ), 1, 30)
		@nLin,186 PSAY aRegAte[I,10]
		@nLin,209 PSAY aRegAte[I,11]
		
		If MV_PAR03==1
			
			nlin++
			
			DbSelectArea("GD7")
			DbSetOrder(3)  //GD7_FILIAL+GD7_REGATE+GD7_NRSEQG+GD7_CODDES+GD7_CODATO+GD7_SEQGE7
			DbSeek(xFilial("GD7") + aRegAte[I,3] + aRegAte[I,11])
			
			Do While !Eof() .and. xFilial("GD7") == xFilial("GCZ") .and. GD7->GD7_REGATE == aRegAte[I,3] .And.  GD7_NRSEQG== aRegAte[I,11]
				
				@nLin, 10 PSAY GD7->GD7_CODDES
				@nLin, 25 PSAY HS_INIPADR("GA7", 1 , GD7->GD7_CODDES , "GA7_DESC",, .F. )
				@nLin, 80 PSAY TRANSFORM(GD7->GD7_QTDDES,"@E 99,999.9999")
				nlin++
				
				If nLin > 55
					Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
					nLin := 9
				Endif
				
				DbSkip()
			End
		EndIf
		
		IIf(nLin>9,nLin+=2,nil)
		
		IF MV_PAR02 == 1 .OR. MV_PAR02 == 2
			cCodCon := aRegAte[I,1]
		ENDIF
		
	Next
	
	nLin := 80
	@058,40 PSAY "_____________________________________"
	nLin := nLin + 1
	@059,40 PSAY STR0035 //"      Assinatura do Responsavel"
Next

SET DEVICE TO SCREEN

If aReturn[5]==1
	DbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_VldNC  บ Autor ณ                    บ Data ณ    /  /     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Valida protocolo                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldNC(cGB3_NRPROT)
Local lRet

DbSelectArea("GB3")
DbSetOrder(1)
If !(DbSeek(xFilial("GB3") + cGB3_NRPROT))
	HS_MsgInf(STR0039, STR0010,STR0087) //"Protocolo nใo encontrado","Atencao" //"Protocolo"
	lRet := .F.
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	   ณ FS_FILTROณ Autor ณGilson da Silva        ณ Data ณ03/05/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Monta o Filtro para a Tabela GCZ                									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ EXPC1 = Filtro                                  									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ Filtro                                     														  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSPAHP12 											                                    	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_Filtro(lDesativa)

cFilA80 := "GCZ_FILIAL = '" + xFilial("GCZ")+"' AND D_E_L_E_T_ <> '*' "

If !lDesativa
	If !Empty(cCodConv)
		cFilA80 := cFilA80 + " And GCZ_CODCON = '" + cCodConv + "'"
	EndIf
	
	If !Empty(cCodPla)
		cFilA80 := cFilA80 + " And GCZ_CODPLA = '" + cCodPla + "'"
	EndIf
	
	If !Empty(cGuiaIni)
		cFilA80 := cFilA80 + " And GCZ_NRSEQG >= '" + cGuiaIni + "'"
	EndIf
	
	If !Empty(cGuiaFin)
		cFilA80 := cFilA80 + " And GCZ_NRSEQG <= '" + cGuiaFin + "'"
	EndIf
	
	cFilA80 += " And GCZ_CANCEL <> '1'"
	
	If !Empty(nTpGuia)
		cFilA80 := cFilA80 + " And GCZ_CODTPG = '" + nTpGuia + "'"
	EndIf
	
	If  nStatus == 1 // Localizacao de Contas, visualiza todas as guias com status 0
		cFilA80 += " AND GCZ_STATUS = '0' "
	ElseIf nStatus == 2 // Faturamento
		cFilA80 += " AND GCZ_STATUS = '1' "
	ElseIf nStatus == 3 // AMBOS
		cFilA80 += " AND GCZ_STATUS IN ('0', '1') "
	EndIf
	
	cFilA80 += " AND GCZ_DATATE BETWEEN '" + Dtos(dDtAteIni) + "' AND '" + Dtos(dDtAteFin) + "'"
	
	If !Empty(cCodLoc)
		cFilA80 += " AND GCZ_LOCATE = '" + cCodLoc + "'"
	EndIf
	
	If  nTpAtend == 1 // Hospitalar, nao respeita o Controle de Localizacao de Contas, visualiza todas as guias com status 0, 1 e 2.
		cFilA80 += " AND GCZ_ATENDI = '0' "
	ElseIf nTpAtend == 2 // Ambulatorio/Pre Atendimento
		cFilA80 += " AND GCZ_ATENDI IN ('1', '2') "
	EndIf
EndIf

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao	   ณHS_FILHA80ณ Autor ณGilson da Silva        ณ Data ณ25/02/2005ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Chama o  Grupo de perguntas "HSP80A"                					  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ                                                 									  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno 	 ณ                                            														  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		    ณ HSPAHA80 											                                    	  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_FILHA80(lDesativa, lPergunta)
Local oObjMBrw := GetMarkBrow()

If Pergunte(cPerg1, lPergunta) .Or. !lPergunta
	cCodLoc   := mv_par01
	cCodConv  := mv_par02
	cCodPla   := mv_par03
	cGuiaIni  := mv_par04
	cGuiaFin  := mv_par05
	dDtAteIni := mv_par06
	dDtAteFin := mv_par07
	nTpAtend  := mv_par08
	nTpGuia   := mv_par09
	nStatus   := mv_par10
	
	FS_Filtro(lDesativa)
	
	SetMBTopFilter("GCZ", cFilA80)
	oObjMBrw:oBrowse:GoTop()
	oObjMBrw:oBrowse:Refresh()
EndIf

Return(Nil)

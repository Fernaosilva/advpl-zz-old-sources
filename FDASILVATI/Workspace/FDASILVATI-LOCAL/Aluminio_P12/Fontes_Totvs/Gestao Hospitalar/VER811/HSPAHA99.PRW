#INCLUDE "HSPAHA99.ch"
#include "protheus.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HSPAHA99  º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Tipo de Guia                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HSPAHA99()
Private aRotina := {{OemtoAnsi(STR0001)	, "axPesqui" , 0, 1}, ; //"Pesquisar"
                     {OemtoAnsi(STR0002), "HS_A99"			, 0, 2}, ; //"Visualizar"
 												 	     	{OemtoAnsi(STR0003), "HS_A99"			, 0, 3}, ; //"Incluir"
 												      		{OemtoAnsi(STR0004), "HS_A99"			, 0, 4}, ; //"Alterar"
 												      		{OemtoAnsi(STR0005), "HS_A99"			, 0, 5} } //"Excluir"


mBrowse(06, 01, 22, 75, "GCU")
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_A99    º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Tipo de Guia - Tratamento das funcoes          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HS_A99(cAlias,nReg,nOpc)
Local nOpcA := 0, nGDOpc := IIf(nOpc == 2 .Or. nOpc == 5, 0, GD_INSERT + GD_UPDATE + GD_DELETE) 
Local aButtons := {}, bVK_F4

Private aCGCV	:= {}, aHGCV := {}, nUGCV := 0, nLGCV := 0
Private aCGCX	:= {}, aHGCX := {}, nUGCX := 0, nLGCX := 0


Private aTela := {}, aGets := {}
Private nGCV_CODTPG := 0, nGCV_CODPLA := 0, nGCV_DESPLA := 0
Private nGCX_CODTPG := 0, nGCX_CODPRO := 0, nGCX_DESPRO := 0

Private oGCV, oGCX, oFolder, pForACols := 0 

bVK_F4 := SetKey( VK_F4, { || FS_Busca(oFolder:NOPTION)} )
RegToMemory("GCU",(nOpc == 3)) // Gera variavies de memoria para o GCU

HS_BDados("GCV", @aHGCV, @aCGCV, @nUGCV, 1, M->GCU_CODTPG, IIf(nOpc # 3, "'" + M->GCU_CODTPG + "' == GCV->GCV_CODTPG", Nil))

nGCV_CODTPG := aScan(aHGCV, {| aVet | aVet[2] == "GCV_CODTPG"})
nGCV_CODPLA := aScan(aHGCV, {| aVet | aVet[2] == "GCV_CODPLA"})
nGCV_DESPLA := aScan(aHGCV, {| aVet | aVet[2] == "GCV_DESPLA"})
nLGCV := IIF(len(aCGCV) == 1 .And. Empty(aCGCV[1,nGCV_CODPLA]),0,len(aCGCV))

HS_BDados("GCX", @aHGCX, @aCGCX, @nUGCX, 1, M->GCU_CODTPG, IIf(nOpc # 3, "'" + M->GCU_CODTPG + "' == GCX->GCX_CODTPG", Nil))
nGCX_CODTPG := aScan(aHGCX, {| aVet | aVet[2] == "GCX_CODTPG"})
nGCX_CODPRO := aScan(aHGCX, {| aVet | aVet[2] == "GCX_CODPRO"})
nGCX_DESPRO := aScan(aHGCX, {| aVet | aVet[2] == "GCX_DESPRO"})
nLGCX := IIF(len(aCGCX) == 1 .And. Empty(aCGCX[1,nGCX_CODPRO]),0,len(aCGCX))

nOpcA := 0   

aSize    := MsAdvSize(.T.) 
aObjects := {}
AAdd( aObjects, {100, 30, .T., .T. } ) 
AAdd( aObjects, {100, 70, .T., .T., .T. } )      

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 0, 0 }
aPObjs   := MsObjSize( aInfo, aObjects, .T. )  

aObjects := {}	
AAdd( aObjects, { 100, 100, .T., .T. } )	

aInfo := { aPObjs[2, 1], aPObjs[2, 2], aPObjs[2, 3], aPObjs[2, 4], 0, 0 }
aPGDs := MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From aSize[7],0 TO aSize[6], aSize[5]	PIXEL of oMainWnd  //"Tipo de Guia"
// Monta a Enchoice
oEncGcu := MsMGet():New("GCU", nReg, nOpc,,,,, aPObjs[1],,2,,,,oDlg)
oEncGCU:oBox:Align := CONTROL_ALIGN_ALLCLIENT
  
// Monta o Folder   
@ aPObjs[2, 1], aPObjs[2, 2] FOLDER oFolder SIZE aPObjs[2, 3], aPObjs[2, 4] Pixel OF oDlg Prompts STR0007, STR0008 //"Convenios permitidos"###"Procedimentos permitidos"
oFolder:Align := CONTROL_ALIGN_BOTTOM
  
oGCV := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,,,,,99999,,,, oFolder:aDialogs[1], aHGCV, aCGCV)
oGCV:oBrowse:align := CONTROL_ALIGN_ALLCLIENT   
           
oGCX := MsNewGetDados():New(aPGDs[1, 1], aPGDs[1, 2], aPGDs[1, 3], aPGDs[1, 4], nGDOpc,,,,,,99999,,,, oFolder:aDialogs[2], aHGCX, aCGCX)
oGCX:oBrowse:align := CONTROL_ALIGN_ALLCLIENT    

oEscolhe :={{"Parametros", {|| FS_Busca(oFolder:NOPTION) }, STR0025, "Dados"}} //"Parametros"###"F4 - Busca Dados"

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar (oDlg, {|| nOpcA := 1, IIF(Obrigatorio(aGets, aTela) .And.;
                                                                   FS_TudoOK("GCV", oGCV, nGCV_CODPLA) .And. ;
                                                                     FS_TudoOK("GCX", oGCX, nGCX_CODPRO) .And. ;
                                                                     FS_VldExcL(M->GCU_CODTPG),;
                                                                     oDlg:End(), nOpcA == 0)}, ;
                                                                     {|| nOpcA := 0, oDlg:End()},,oEscolhe)
If nOpcA == 1
	FS_GrvA99(nOpc)
Else     
  While __lSx8
   RollBackSx8() 
  End 
EndIf

SetKey(VK_F4, bVK_F4)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GrvA99 º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cadastro de Tipo de Guia                                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GrvA99(nOpc)
Local wProcura := .F.
Local lRet := .T.

aCGCV := aClone(oGCV:aCols)
aCGCX := aClone(oGCX:aCols)

If nOpc # 2 // nao for consulta
	DbSelectArea("GCU")
	DBSetOrder(1)
	wProcura := dbseek(xFilial("GCU") + M->GCU_CODTPG)
	If Inclui .or. Altera
		//GRAVA CADASTRO TIPO DE GUIA - GCU
		RecLock("GCU", If(Altera, .F., .T.))
		HS_GRVCPO("GCU")
		MsUnlock()
		ConfirmSx8()
		
		FS_GrvGCU("GCV", 1, "M->GCU_CODTPG + aCGCV[pForACols, nGCV_CODPLA]", aHGCV, aCGCV, nUGCV, nGCV_CODPLA)
		FS_GrvGCU("GCX", 1, "M->GCU_CODTPG + aCGCX[pForACols, nGCX_CODPRO]", aHGCX, aCGCX, nUGCX, nGCX_CODPRO)
	Else  // exclusao
		If wProcura
			FS_DelGCU("GCV", 1, "M->GCU_CODTPG + aCGCV[pForACols, nGCV_CODPLA]", aCGCV, nGCV_CODPLA)  // Excluir relacionamento GCV
			FS_DelGCU("GCX", 1, "M->GCU_CODTPG + aCGCX[pForACols, nGCX_CODPRO]", aCGCX, nGCX_CODPRO)  // Excluir relacionamento GCX
			
			DbSelectArea("GCU")
			RecLock("GCU", .F., .T.)
			DBDelete()
			MsUnlock()
			WriteSx2("GCU")
		Endif
	Endif
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_VldA99 º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao dos campos chave dos relacionamentos             º±±
±±º          ³ para inclusao                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function HS_VldA99(cAlias)
Local lRet := .T., nPos := 0, cAliasW := Substr(cAlias,1,3)
Local aArea:=GetArea()
 
If cAlias $ "GCVP"
 DbSelectArea("GCM") //Cadastro de Planos X Convenios
 DbSetOrder(2)
 lRet := DbSeek(xFilial("GCM") + M->GCV_CODPLA)
 GDFieldPut("GCV_DESPLA", GCM->GCM_DESPLA)
 If !lRet
  HS_MsgInf(STR0011, STR0010, STR0033) //"Plano invalido"###"Atencao"###"Validação do Campos"
 Endif
  
 If lRet .And. !Empty(M->GCV_CODPLA)
  nPos := aScan(oGcv:aCols, {| aVet | aVet[nGcv_CodPla] ==  M->GCV_CODPLA})
  If nPos > 0 .And. nPos # oGcv:oBrowse:nAt  // Verifica se este Plano ja foi cadastrado para o Tipo de Guia 
   HS_MsgInf(STR0012, STR0010, STR0033) //"Convenio/Plano ja cadastrado para este Tipo de Guia"###"Atencao"###"Validação do Campos"
   lRet := .F.     
  Else
   DbSelectArea("GCM")    //Verifica se existe o relacionamento Convenio/Plano
   DbSetOrder(2)
   If !DbSeek(xFilial("GCM") + M->GCV_CODPLA) 
    HS_MsgInf(STR0013, STR0014, STR0033) //"Nao existe o relacionamento Convenio/Plano informado"###"Verifique"###"Validação do Campos"
    lRet := .F.
   Endif
  Endif
 EndIf 
ElseIF cAlias == "GCX"     
  DbSelectArea("GA7")     //Cadastro de Procedimento
  DbSetOrder(1)
  lRet := DbSeek(xFilial("GA7") + M->GCX_CODPRO)
  GDFieldPut("GCX_DESPRO", GA7->GA7_DESC)
  If !lRet
   HS_MsgInf(STR0015, STR0010, STR0033) //"Procedimento invalido"###"Atencao"###"Validação do Campos"
   lRet := .F.
  Else
   nPos := aScan(oGcx:aCols, {| aVet | aVet[nGcx_CODPRO] == M->GCX_CODPRO})
   If nPos > 0 .And. nPos # oGcx:oBrowse:nAt
    HS_MsgInf(STR0016, STR0010, STR0033) //"Procedimento ja cadastrado para este Tipo de Guia"###"Atencao"###"Validação do Campos"
    lRet := .F.
   EndIf
  Endif 
 Endif
 
	RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VldExcLº Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de Validacao do DELETE de um Tipo de Guia           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_VldExcL(cCodTpg)
Local lRet := .T.
Local aArea:= GetArea()

If !Inclui .And. !Altera     //Exclusao
 DbSelectArea("GC9")
 DbSetOrder(5)
 If DbSeek(xFilial("GC9") + cCodTpg)
  HS_MsgInf(STR0017, STR0010, STR0034)     //"Tipo de guia utilizado na tabela de controle de guia. Exclusão não permitida"###"Atencao"###"Exclusão de Tipo de Guia"
  lRet := .F.
 Endif
EndIf 
RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GrvGCU º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava arquivos de relacionamento - GCV, GCX                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_GrvGCU(cAlias, nOrd, cChave, aHGrv, aCGrv, nUGrv, nPos)
Local nForACols := 0, lAchou := .F.
Local cPref := cAlias + "->" + PrefixoCpo(cAlias)
Local aArea := GetArea() 
Local lCond   := .F.
 
If ValType(aCGrv[1,nPos])=="C"
 lCond :=  !Empty(aCGrv[1,nPos]) 
ElseIf ValType(aCGrv[1,nPos])=="N"  
 lCond :=   !aCGrv[1,nPos]==0 
ElseIf ValType(aCGrv[1,nPos])=="D"  
 lCond :=   !aCGrv[1,nPos]==CTOD("  /  /  ")
EndIf   	 
 
If len(aCGrv) > 1 .Or. lCond   
 For nForACols := 1 To Len(aCGrv)
	 pForACols := nForACols
	
 	DbSelectArea(cAlias)
	 DbSetOrder(nOrd)
 	lAchou := DbSeek(xFilial(cAlias) + &(cChave))
	 If aCGrv[nForACols, nUGrv + 1] .And. lAchou // exclusao
 		RecLock(cAlias, .F., .T.)
	 	DbDelete()
		 MsUnlock()
 	Else
	 	If !aCGrv[nForACols, nUGrv + 1]
		 	RecLock(cAlias, !lAchou)
			 HS_GRVCPO(cAlias, aCGrv, aHGrv, nForACols)
 			&(cPref + "_FILIAL") := xFilial(cAlias)
	 		&(cPref + "_CODTPG") := M->GCU_CODTPG
		 	&(cPref + "_LOGARQ") := HS_LogArq() 
		 	
		  MsUnlock()
 		Endif
	 Endif
 Next
EndIf 

RestArea(aArea)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_DelGCU º Autor ³ Gilson da Silva    º Data ³  21/11/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de DELETE dos relacionamentos do Local              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_DelGCU(cAlias, nOrd, cChave, aCGrv, nPos)
Local nForDel := 0
Local aArea := GetArea()
Local lCond   := .F.
 
If ValType(aCGrv[1,nPos])=="C"
 lCond :=  !Empty(aCGrv[1,nPos]) 
ElseIf ValType(aCGrv[1,nPos])=="N"  
 lCond :=   !aCGrv[1,nPos]==0 
ElseIf ValType(aCGrv[1,nPos])=="D"  
 lCond :=   !aCGrv[1,nPos]==CTOD("  /  /  ")
EndIf   	 
 
If len(aCGrv) > 1 .Or. lCond   
 For nForDel := 1 To Len(aCGrv)
	 pForACols := nForDel
	
  DbSelectArea(cAlias)
 	DbSetOrder(nOrd)
 	If DbSeek(xFilial(cAlias) + &(cChave))
	 	RecLock(cAlias, .F., .T.)
		 DbDelete()
 		MsUnlock()
	 	WriteSx2(cAlias)
 	Endif
 Next
EndIf
RestArea(aArea)
Return(Nil)                 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³HS_TudoOK º Autor ³ Gilson da Silva    º Data ³  16/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verificacao de validade da confirmacao de atualizacao      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_TudoOK(cAlias,oOK,nPos)
 Local lRet 			:= .T. 
 Local lCond   := .F.
 
 If ValType(oOK:aCols[1,nPos])=="C"
  lCond :=  !Empty(oOK:aCols[1,nPos]) 
 ElseIf ValType(oOK:aCols[1,nPos])=="N"  
	 lCond :=   !oOK:aCols[1,nPos]==0 
 ElseIf ValType(oOK:aCols[1,nPos])=="D"  
	 lCond :=   !oOK:aCols[1,nPos]==CTOD("  /  /  ")
	EndIf   	 

 If Len(oOk:aCols) == 1 .And. lCond
  lRet := oOk:TudoOK()
 Endif
Return(lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_Busca  º Autor ³ Gilson da Silva    º Data ³  28/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para montar os facilitadores                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_Busca(nVem)  
If nVem == 1
	FS_FACPLA()
ElseIf nVem == 2
	FS_FACPRO()
EndIf
Return(Nil)	
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FACPLA º Autor ³ Gilson da Silva    º Data ³  15/12/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Facilitador P/incluir Planos na Tabela Tipo Guia X Planos  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_FACPLA()
Local aArea := GetArea()

If Empty(M->GCU_CODTPG)
 HS_MsgInf(STR0022, STR0010, STR0035) //"Por Favor, Informe o Codigo do Tipo de Guia"###"Atencao"###"Facilitador para Inclusão de Planos na Tabela Tipo Guia X Planos"
Else 
 If Pergunte("HSP99A", .T.)
	 DbSelectArea("GCM") //Cadastro de Planos X Convenios
  DbSetOrder(2)
  DbSeek(xFilial("GCM") + mv_par01,.T.)
  While !Eof() .And. (GCM_CODPLA <= mv_par02) 
  	If GCV->(DbSeek(GCM->GCM_CODPLA))
  	 HS_MsgInf(STR0023, STR0010, STR0035) //"Plano ja cadastrado"###"Atencao"###"Facilitador para Inclusão de Planos na Tabela Tipo Guia X Planos"
  	 dbSkip()
  	 Loop
  	EndIf
   aCGCV := oGCV:aCols   	
  	If Empty(aCGCV[oGCV:nAt,1])
  		aCGCV[oGCV:nAt,1] := GCM->GCM_CODPLA
   	aCGCV[oGCV:nAt,2] := GCM->GCM_DESPLA
  		aCGCV[oGCV:nAt,3] := .F.
 		ElseIf aScan(aCGCV, {| aVet | aVet[1] == GCM_CODPLA})	== 0 
  		aAdd(aCGCV,{GCM->GCM_CODPLA, GCM->GCM_DESPLA, .F.})
  	EndIf
  		
   dbSkip()
  End 
 EndIf
EndIf 
oGCV:aCols:= aCGCV       
oGCV:Refresh()
RestArea(aArea)
Return(Nil) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_FACPLA  º Autor ³ Gilson da Silva    º Data ³  15/12/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Facilitador P/incluir Planos na Tabela Tipo Guia X Planos  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Administracao Hospitalar (Agenda Ambulatorial)             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FS_FACPRO()
Local aArea := GetArea() 

If Empty(M->GCU_CODTPG)
 HS_MsgInf(STR0022, STR0010, STR0035) //"Por Favor, Informe o Codigo do Tipo de Guia"###"Atencao"###"Facilitador para Inclusão de Planos na Tabela Tipo Guia X Planos"
Else 
 If Pergunte("HSP99B", .T.)
	 DbSelectArea("GA7") //Cadastro de Procedimentos
  DbSetOrder(1)
  DbSeek(xFilial("GA7") + mv_par01,.T.)
  While !Eof() .And. (GA7->GA7_CODPRO <= mv_par02) 

   If !Empty(GA7->GA7_CODGPP)
    If GA7->GA7_CODGPP < mv_par03 .Or. GA7->GA7_CODGPP > mv_par04 //Consiste Grupo de Procedimento
	    dbSkip()
  	  Loop
  	 EndIf 
   EndIf

  	If !Empty(GA7->GA7_CODGDE)
   	If GA7->GA7_CODGDE < mv_par05 .Or. GA7->GA7_CODGDE > mv_par06 //Consiste Grupo de Despesa
 	   dbSkip()
   	 Loop
   	EndIf 
  	EndIf
 
  	If !Empty(GA7->GA7_CODESP)
    If GA7->GA7_CODESP < mv_par07 .Or. GA7->GA7_CODESP > mv_par08 //Consiste eSPECIALIDADE
 	   dbSkip()
   	 Loop
   	EndIf 
  	EndIf
 
  	If GCX->(DbSeek(GA7->GA7_CODPRO))
  	 HS_MsgInf(STR0024, STR0010, STR0035) //"Procedimento ja cadastrado"###"Atencao"###"Facilitador para Inclusão de Planos na Tabela Tipo Guia X Planos"
  	 dbSkip()
  	 Loop
  	EndIf 
   aCGCX := oGCX:aCols   	
	 	If Empty(aCGCX[oGCX:nAt,1])
  		aCGCX[oGCX:nAt,1] := GA7->GA7_CODPRO 
  		aCGCX[oGCX:nAt,2] := GA7->GA7_DESC
  		aCGCX[oGCX:nAt,3] := .F.
  	ElseIf aScan(aCGCX, {| aVet | aVet[1] == GA7_CODPRO})	== 0 
	  	aAdd(aCGCX,{GA7->GA7_CODPRO, GA7->GA7_DESC, .F.})
	  EndIf	
   dbSkip()
  End 
 EndIf
EndIf  
oGCX:aCols := aCGCX
oGCX:Refresh()
RestArea(aArea)
Return(Nil)
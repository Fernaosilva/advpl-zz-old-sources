#INCLUDE 'PROTHEUS.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX17

Programa de acerto para excluir registros de cálculo de frete que
geram erro de chave duplicada nas tabelas GWF, GWI e GWH.

@author  Guilherme A. Metzger
@since   03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEFIX17()
Local oDlg     := Nil
Local oCancel  := Nil
Local oConfirm := Nil
Local cCalculo := CriaVar('GWF_NRCALC',.F.)

	DEFINE MSDIALOG oDlg FROM 0, 0 TO 115, 250 TITLE 'Exclusão de Cálculo de Frete' PIXEL

	@ 10, 10  SAY 'Número do Cálculo:' OF oDlg PIXEL
	@ 08, 65  MSGET cCalculo VALID Iif(!Empty(cCalculo),GFEFIX17_Valida(cCalculo),.T.) OF oDlg PICTURE '@!' PIXEL

	@ 30, 20 BUTTON oConfirm PROMPT "Confirmar" SIZE 040,012 OF oDlg PIXEL ACTION (GFEFIX17_Exclui(cCalculo),oDlg:End())
	@ 30, 65 BUTTON oCancel  PROMPT "Cancelar"  SIZE 040,012 OF oDlg PIXEL ACTION oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTERED

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX17_Valida

Valida a existência do cálculo informado.

@author  Guilherme A. Metzger
@since   03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEFIX17_Valida(cCalculo)

	GWF->(DbSetOrder(1)) // GWF_FILIAL+GWF_NRCALC
	If !(GWF->(DbSeek(xFilial('GWF')+cCalculo)))
		MsgStop("Cálculo não encontrado! Verifique o número informado.","GFEFIX17")
		Return .F.
	EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEFIX17_Exclui

Efetiva a exclusão dos registros do cálculo informado.

@author  Guilherme A. Metzger
@since   03/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GFEFIX17_Exclui(cCalculo)

	cCalculo := PadR(cCalculo,TamSX3("GWF_NRCALC")[1])

	// Cálculo de Frete
	GWF->(DbSetOrder(1)) // GWF_FILIAL+GWF_NRCALC
	If GWF->(DbSeek(xFilial('GWF')+cCalculo))
		RecLock('GWF',.F.)
		GWF->(DbDelete())
		GWF->(MsUnlock())
	EndIf

	// Componentes do Cálculo de Frete
	GWI->(DbSetOrder(1)) // GWI_FILIAL+GWI_NRCALC+GWI_CDCLFR+GWI_CDTPOP+GWI_CDCOMP
	GWI->(DbSeek(xFilial('GWI')+cCalculo))
	While !GWI->(Eof()) .And. xFilial('GWI')+cCalculo == GWI->GWI_FILIAL+GWI->GWI_NRCALC
		RecLock('GWI',.F.)
		GWI->(DbDelete())
		GWI->(MsUnlock())
		GWI->(DbSkip())
	EndDo

	// Documentos do Cálculo de Frete
	GWH->(DbSetOrder(1)) // GWH_FILIAL+GWH_NRCALC+GWH_CDTPDC+GWH_EMISDC+GWH_SERDC+GWH_NRDC
	GWH->(DbSeek(xFilial('GWH')+cCalculo))
	While !GWH->(Eof()) .And. xFilial('GWH')+cCalculo == GWH->GWH_FILIAL+GWH->GWH_NRCALC
		RecLock('GWH',.F.)
		GWH->(DbDelete())
		GWH->(MsUnlock())
		GWH->(DbSkip())
	EndDo

	MsgInfo("Registros excluídos com sucesso!","GFEFIX17")

Return
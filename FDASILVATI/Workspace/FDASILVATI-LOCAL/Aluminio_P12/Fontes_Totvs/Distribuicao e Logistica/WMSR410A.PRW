#INCLUDE "PROTHEUS.CH"
#include "RWMAKE.CH"
#INCLUDE "WMSR410A.CH"
#INCLUDE "APVT100.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

#DEFINE WMSR41001 "WMSR41001"

//-----------------------------------------------------------
/*/{Protheus.doc} WmsR410A (cVolume,lMontagem,oView)
Impressao de Etiquetas de Embalagem

@author  Leandro Paulino
@since   05/17/11
/*/
//-----------------------------------------------------------
User Function WmsR410A(cVolume,lMontagem,oView)

Local aItens	:= {}
Local aDCUArea	:= DCU->(GetArea())
Local aDCVArea	:= DCV->(GetArea())
Local cCliente	:= ""
Local cLoja   	:= ""
Local oDlgVol
Local oGetVol
Local lRet 		:= .T.
Local lWmsNew   := SuperGetMV("MV_WMSNEW",.F.,.F.)

Private lRasLot	:= (AllTrim(SuperGetMV("MV_RASTRO",.F.,"N")) == "S") .And. SuperGetMV("MV_WMSLOTE",.F.,.F.)

Default lMontagem	:= .F.
Default cVolume	:= Space(Len(DCU->DCU_CODVOL))
	// Se a impressão não for chamada após a montagem do Volume será necessário solicitar qual volume será impresso
	If !lMontagem

		If IsTelNet()
			VtClear()
			@ 0,0 VtSay STR0001 // Informe o Volume:
			@ 1,0 VtGet cVolume Picture "@!" Valid VldVolume(cVolume)
			VtRead
			If VtLastkey() == 27
				Return ( .F. )
			EndIf
		Else
			If oView:AFOLDERS[1][5]:NOPTION <> 2
				oView:AFOLDERS[1][5]:NOPTION := 2
				WMSAviso(STR0015) // Selecione o volume para realizar impressão
				lRet := .F.
			EndIf

			If lRet
				cVolume := oView:GetModel('A390DCU'):GetValue('DCU_CODVOL')
			EndIf
		EndIf
	EndIf

	If lRet
		DCU->(DbSetOrder(1))// DCU_FILIAL+DCU_CODVOL
		DCV->(DbSetOrder(1))// DCV_FILIAL+DCV_CODVOL+DCV_PRODUT

		DBSelectArea("DCU")
		If DbSeek(xFilial("DCU")+cVolume)
			DBSelectArea("DCV")
			If DbSeek(xFilial("DCV")+DCU->DCU_CODVOL)
				While !Eof() .and. DCV_FILIAL+DCV_CODVOL == xFilial("DCV")+DCU->DCU_CODVOL
					If lRasLot
						If (nPos := Ascan(aItens,{|x|x[1]+x[4]+x[5]+x[3] == DCV->DCV_CODPRO+DCV->DCV_LOTE+DCV->DCV_SUBLOT+DCV_CODVOL})) = 0
							Aadd(aItens,{DCV_CODPRO,DCV_QUANT,DCV_CODVOL,DCV_LOTE,DCV_SUBLOT})
						Else
							aItens[nPos,2] += DCV->DCV_QUANT
						EndIf
					Else
						If (nPos := Ascan(aItens,{|x|x[1]+x[3] == DCV->DCV_CODPRO+DCV_CODVOL})) = 0
							Aadd(aItens,{DCV_CODPRO,DCV_QUANT,DCV_CODVOL})
						Else
							aItens[nPos,2] += DCV->DCV_QUANT
						EndIf
					EndIf
					DBSelectArea("DCV")
					DbSkip()
				EndDo
			EndIf
		EndIf
		DbSelectArea("SC5")
		DbSetOrder(1)
		DbSeek(xFilial("SC5")+DCU->DCU_PEDIDO)

		WMS410ETI(aItens,SC5->C5_CLIENTE,SC5->C5_LOJACLI,SC5->C5_NUM,lMontagem)

		RestArea(aDCUArea)
		RestArea(aDCVArea)
	EndIf
Return ( Nil )

Static Function VldVolume(cVolume)
Local lRet := .T.
	If !DCU->(DbSeek(xFilial('DCU')+cVolume))
		WMSVTAviso(WMSR41001,STR0016) // Volume Inexistente
		lRet := .F.
	EndIf
Return lRet

//-------------------------------------------------------
// WMS410ETI
// Efetiva a impressão da etiqueta
//-------------------------------------------------------
Static Function WMS410ETI(aItens,cCliente,cLoja,cPedido,lMontagem)
Local nQuebr := If(Len(aItens) < 11,Len(aItens),11)
Local nVol			:= 1
Local nVolAtu		:= 1
Local nItens 		:= 1
Local nTotVol		:= 0
Local nlinha 		:= 0
Local cVolAtu		:= ""
Local cDescricao	:= ""
Local oDlgLI
Local oGetLI
Local nOpcLI      := 0
Local cLocImp     := Space(TamSX3("CB5_CODIGO")[01])

	For nVol:= 1 to len(aItens)
	  If aItens[nVol,3] <> cVolAtu
		 nTotVol++
		  cVolAtu:= aItens[nvol,3]
	  Endif
	Next

	// Posiciona no Cliente
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+cCliente+cLoja))
	cNomeCli := Alltrim(SA1->A1_NOME)
	cEnderec := Alltrim(SA1->A1_END)
	cBairro  := Alltrim(SA1->A1_BAIRRO)
	cCidade  := Alltrim(SA1->A1_MUN)
	cUf	   := Alltrim(SA1->A1_EST)
	cCedp    := Alltrim(SA1->A1_CEP)

	// Pergunta qual o volume terá a etiqueta impressa
	If !lMontagem
		If IsTelNet()
			If Empty(SuperGetMV("MV_WMSLOCI",.F.,""))        // Solicita o Local de Impressão
				VtClear()
				@ 0,00 VTSAY STR0003 // Informe o Local
				@ 1,00 VTSAY STR0004// de Impressao:
				@ 2,00 VTGET cLocImp PICTURE '@!' F3 "CB5"
				VtRead
				If VtLastkey() == 27
					Return ( .F. )
				EndIf
				If !CB5SetImp(cLocImp,IsTelNet())
					VtAlert(STR0005,STR0006,.t.,3000,2) // Local de impressao invalido! // Aviso
					Return .F.
				EndIf
			ElseIf !CB5SetImp(CBRLocImp("MV_WMSLOCI"),IsTelNet())
				VtAlert(STR0005,STR0006,.t.,3000,2) // Local de impressao invalido!
				Return .F.
			EndIf
		Else
			If Empty(SuperGetMV("MV_WMSLOCI",.F.,""))

				DEFINE MSDIALOG oDlgLI TITLE STR0003 + " " + STR0004 From 50,50 to 120,280 PIXEL // Informe o Local // de Impressão

					@ 06,05 SAY STR0007 SIZE 50,8 OF oDlgLI PIXEL // Local de Impressao:
					@ 05,60 MSGET oGetLI VAR cLocImp F3 "CB5" SIZE 50,06 WHEN .T. PICTURE "@!" OF oDlgLI PIXEL
					DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION (nOpcLI := 1,oDlgLI:End()) ENABLE Of oDlgLI

				ACTIVATE DIALOG oDlgLI CENTERED

				If !CB5SetImp(cLocImp,IsTelNet())
					Alert(STR0005,STR0006,.t.,3000,2)
					Return .F.
				EndIf
			ElseIf !CB5SetImp(CBRLocImp("MV_WMSLOCI"),IsTelNet())
				Alert(STR0005,STR0006,.t.,3000,2)
				Return .F.
			EndIf
		EndIf
	EndIf
	While nItens <= Len(aItens) // Trata todos os Itens do Volume
		MSCBINFOETI(STR0012,"30X100") // Etiqueta de Volume.

		cVolAtu:= Alltrim(aItens[nItens,3])
		MSCBBEGIN(1,6,70)
		MSCBLineH(00,16,150,3)	   // Primeira Linha	H
		MSCBLineH(35,26,150,3)	   // Segunda Linha	H

		MSCBLineV(34,00,16,3)	   // Linha um V
		MSCBLineV(29,16,40,3)	   // Linha dois V
		MSCBLineV(35,16,40,3)	   // Linha tres V

		MSCBSAY(005,005, NoAcentoCte(SUBSTR(cNomeCli,1,77)),"N","C","1,2", , , ,.T.)
		MSCBSAY(005,009, NoAcentoCte(SUBSTR(cEnderec,1,77)),"N","C","1,2", , , ,.T.)
		MSCBSAY(005,013, SUBSTR(cCidade +' - '+ cUf ,1,77),	"N","C","1,2", , , ,.T.)

		MSCBSAY(005,017, STR0008,				   			"N","C","1,2", , , ,.T.) // Codigo
		MSCBSAY(030,017, STR0009,				   			"N","C","1,2", , , ,.T.)	 // Qtde.
		If lRasLot
			MSCBSAY(068,017, STR0013,		      			"N","C","1,2", , , ,.T.) // Lote
			MSCBSAY(080,017, STR0014,		   			"N","C","1,2", , , ,.T.)	    // SubLote
		EndIf

		nl	  := 021
		nLinh := 005
		For nlinha:= 1 to nQuebr
			cDescricao := Posicione("SB1",1,xFilial("SB1")+aItens[nItens,1],"B1_DESC")  // Descricao

			MSCBSAY(nLinh,nl,SUBSTR(aItens[nItens,1],1,08)+' '+SUBSTR(cDescricao,1,29),	"N","C","1,2", , , ,.T.) // Item
			MSCBSAY(nLinh+27,nl,Transform(aItens[nItens,2],'@E 99999'),"N","C","1,2", , , ,.T.) // Qtde.
			If lRasLot
				MSCBSAY(nLinh+63,nl,aItens[nItens,4],	"N","C","1,2", , , ,.T.) // Lote
				MSCBSAY(nLinh+75,nl,aItens[nItens,5],	"N","C","1,2", , , ,.T.) // Sublote
			EndIf

			nItens++
			nl+=4
			If nItens > Len(aItens) .Or. Alltrim(aItens[nItens,3]) <> cVolAtu
				Exit
			Endif
		Next

		MSCBSAY(037,017,	STR0010,				   						  	"N","C","1,2", , , ,.T.) 	// Documento
		MSCBSAY(037,021,cPedido,				   						  	"N","E","1,2", , , ,.T.)

		If nItens <= Len(aItens)
			If Alltrim(aItens[nItens,3]) <> cVolAtu
				nVolAtu++
			EndIf
		EndIf

		MSCBSAY(037,005, STR0002,				   						 	"N","F","1,2", , , ,.T.)// Volume
		MSCBSAY(037,009, cVolAtu,				   						 	"N","F","1,2", , , ,.T.)
		MSCBSAYBAR(036,028,ALLTRIM(cVolAtu),'N','MB07',9,.F.,.F.,,'B',2.3,2,) // Opcao B -> Utilizado no code128/ para aceitar letras e numeros.

		MSCBEND()
	EndDo

	If !lMontagem
		MSCBCLOSEPRINTER()
	EndIf
	// Atualiza campo DCU_IMPETI (Flag de Impressao)
	DCU->(DbSetOrder(1))
	If DCU->(DbSeek(xFilial("DCU")+cVolAtu))
		RecLock("DCU",.F.)
		DCU->DCU_IMPETI := '1'
		DCU->(MsUnlock())
	EndIf
Return ( Nil )
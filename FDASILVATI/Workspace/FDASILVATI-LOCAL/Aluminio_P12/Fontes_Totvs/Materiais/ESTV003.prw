#INCLUDE "protheus.ch"
#INCLUDE "apvt100.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} ESTV003
Função responsavel por efetuar a digitação do inventário 

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function ESTV003(cArmazem,cEndereco)
Local cArmazem	:=	Space(Tamsx3("IN2_LOCAL")[1])
Local cEndereco	:=	Space(Tamsx3("IN2_LOCALI")[1])
Local cProduto	:=	Space(Tamsx3("IN2_CODPRO")[1])
Local lLocaliz	:= IIF(GetMV("MV_LOCALIZ")=='S',.T.,.F.)
Local nQtd		:=	0

Private cLote	:=	Space(Tamsx3("IN2_LOTECT")[1])
Private cSubLote	:=	Space(Tamsx3("IN2_NUMLOT")[1])

VTClear()
@ 1,0 VTSay "Armazem" 
@ 2,0 VTGet cArmazem  pict "@!"

@ 3,0 VTSay "Produto" 
@ 4,0 VTGet cProduto Valid V003ProdVld(cProduto,cArmazem) pict "@!"

If lLocaliz
	@ 5,0 VTSay "Endereco" 
	@ 6,0 VTGet cEndereco Valid V003EndVld(cProduto,cArmazem,cEndereco) pict "@!"
	@ 7,0 VTSay "Quantidade" 
	@ 8,0 VTGet nQtd pict CBPictQtde()
Else	
	@ 5,0 VTSay "Quantidade" 
	@ 6,0 VTGet nQtd pict CBPictQtde()
EndIf

VtRead


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} V003ProdVld
Função responsavel porveriicar se o produto existe e se controla lote
se controlar abrir uma tela para informar o lote e sublote se houver

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function V003ProdVld(cProduto,cArmazem)
Local lRet := .F.
Local lRastro		:= IIF(GetMV("MV_RASTRO" )=='S',.T.,.F.)

SB1->(dbSetOrder(1)) 
If	SB1->(dbSeek(xFilial("SB1") + cProduto)) 
	If lRastro 
		If SB1->B1_RASTRO == "S"
			//Produto controla lote e sublote
			aTela := VTSave()
			VTClear()
			@ 1,0 VTSay "Lote" 
			@ 2,0 VTGet cLote Valid V003LteVld(cProduto,cArmazem,cLote,"") pict "@!"
			
			@ 3,0 VTSay "Sub-Lote" 
			@ 4,0 VTGet cSubLote Valid V003LteVld(cProduto,cArmazem,cLote,cSubLote) pict "@!"
			VtRead
			VtRestore(,,,,aTela)
		EndIf
	EndIf	
	lRet	:= .T.
Else
	VTAlert("Produto informado não existe","[-]",.T.,1000)
	lRet	:= .F.
EndIf


Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} V003EndVld
Função responsavel por verificar se o endereço existe

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function V003EndVld(cProduto,cArmazem,cEndereco)
Local lRet := .T.
Local aAreaSBE := Getarea()

SBE->(dbSetOrder(A)) 
If	!SB1->(dbSeek(xFilial("SBE") + cProduto + cArmazem + cEndereco ))
	VTAlert("Endereço informado não existe","[-]",.T.,1000)
	lRet := .F.
EndIf

RestArea(aAreaSBE)
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} V003EndVld
Função responsavel por verificar se o Lote e Sublote existe

@author Bruno.Schmidt
@since  18/05/2016
@version 11.80
@return 
/*/
//-------------------------------------------------------------------	
Function V003LteVld(cProduto,cArmazem,cLote,cSubLote)
Local lRet := .T.
Local aAreaSBJ := Getarea()

SBJ->(dbSetOrder(1)) 
If	!SB1->(dbSeek(xFilial("SBJ") + cProduto + cArmazem + cLote + cSubLote ))
	VTAlert("Lote/SubLote informado não existe","[-]",.T.,1000)
	lRet := .F.
EndIf

RestArea(aAreaSBE)
Return lRet
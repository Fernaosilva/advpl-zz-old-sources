#INCLUDE 'PROTHEUS.CH'

Function GFEPainelRequisicao()
Return Nil
//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc}GFEPainelRequisicao()

@author
@since 10/4/2018
@version 1.0
/*/
//---------------------------------------------------------------------------------------------------
CLASS GFEPainelRequisicao FROM LongClassName 

   DATA cIdReq
   DATA cUsuNegoc
   DATA cSitReq
   DATA lStatus
   DATA cMensagem
   DATA cCdTrp
   DATA cNrTab
   DATA cNrNeg	
   DATA lSel
   DATA cJustifSel
   DATA cResulSeq
   DATA cFilTabelaFrete
   DATA cFilReferencia
   DATA cFilContrato
   DATA cNrContrato
   DATA cNrReferencia

   METHOD New() CONSTRUCTOR
   METHOD ClearData()
   METHOD Destroy()

   METHOD ValidarAssociarRequisicao()
   METHOD ValidarDesassociarRequisicao()
   METHOD ValidarConcluirRequisicao()
   METHOD ValidarAlterarDados()
   METHOD ValidarResultado()
   METHOD AlterarSituacao()

   METHOD setIdReq(cIdReq)
   METHOD setUsuNegoc(cUsuNegoc)
   METHOD setSitReq(cSitReq)
   METHOD setStatus(lStatus)
   METHOD setMensagem(cMensagem)
   METHOD setCdTrp(cCdTrp)
   METHOD setNrTab(cNrTab)
   METHOD setNrNeg(cNrNeg)
   METHOD setSel(lSel)
   METHOD setJustifSel(cJustifSel)
   METHOD setResulSeq(cResulSeq)
   METHOD setFilTabelaFrete(cFilTabelaFrete)
   METHOD setFilReferencia(cFilReferencia)
   METHOD setFilContrato(cFilContrato)
   METHOD setNrContrato(cNrContrato)
   METHOD setNrReferencia(cNrReferencia)
   
   METHOD getIdReq()
   METHOD getUsuNegoc()
   METHOD getSitReq()
   METHOD getStatus()
   METHOD getMensagem()
   METHOD getCdTrp()
   METHOD getNrTab()
   METHOD getNrNeg()
   METHOD getSel()
   METHOD getJustifSel()
   METHOD getResulSeq()
   METHOD getFilTabelaFrete()
   METHOD getFilReferencia()
   METHOD getFilContrato()
   METHOD getNrContrato()
   METHOD getNrReferencia()  
ENDCLASS

METHOD New() Class GFEPainelRequisicao
   Self:ClearData()
Return

METHOD Destroy() CLASS GFEPainelRequisicao
   FreeObj(Self)
Return

METHOD ClearData() Class GFEPainelRequisicao
	Self:setIdReq("")
	Self:setUsuNegoc("")
	Self:setStatus(.F.)
	Self:setMensagem("")
Return

//-----------------------------------
// Métodos de Negócio
//-----------------------------------
METHOD ValidarAssociarRequisicao() Class GFEPainelRequisicao
	If (!Empty(Self:getIdReq()))
		GXR->(dbSetOrder(1))
		If GXR->(dbSeek(xFilial("GXR") + Self:getIdReq()))
			If GXR->GXR_SIT == "3" .And. (AllTrim(GXR->(GXR_USUNEG)) == Self:getUsuNegoc())
				Self:setStatus(.F.)
				Self:setMensagem("Esta requisição já está em Negociação com o seu usuário.")
				Return
			EndIf
			
			If !Empty(GXR->GXR_USUNEG) .And. (AllTrim(GXR->(GXR_USUNEG)) <> Self:getUsuNegoc())
				Self:setStatus(.F.)
				Self:setMensagem("Esta requisição já está em Negociação com outro usuário.")
				Return
			EndIf
			
			If GXR->(GXR_SIT <> "2")
				Self:setStatus(.F.)
				Self:setMensagem("A requisição não está na situação Requisitada. Apenas requisições nesta situação podem ser associadas.")
				Return
			EndIf
			
			Self:setStatus(.T.)
			Self:setMensagem("")
		EndIf
	EndIf	
Return

METHOD ValidarDesassociarRequisicao() Class GFEPainelRequisicao
	If (!Empty(Self:getIdReq()))
		GXR->(dbSetOrder(1))
		If GXR->(dbSeek(xFilial("GXR") + Self:getIdReq()))
			If !Empty(GXR->GXR_USUNEG) .And. (AllTrim(GXR->(GXR_USUNEG)) <> Self:getUsuNegoc())
				Self:setStatus(.F.)
				Self:setMensagem("Esta requisição não está vinculada ao seu usuário.")
				Return
			EndIf
			
			If GXR->(GXR_SIT <> "3")
				Self:setStatus(.F.)
				Self:setMensagem("A requisição não está na situação Em negociação. Apenas requisições nesta situação podem ser desassociadas.")
				Return
			EndIf
			
			Self:setStatus(.T.)
			Self:setMensagem("")
		EndIf
	EndIf	
Return

METHOD ValidarConcluirRequisicao() Class GFEPainelRequisicao
	Local nCount := 0
	If (!Empty(Self:getIdReq()))
		GXR->(dbSetOrder(1))
		If GXR->(dbSeek(xFilial("GXR") + Self:getIdReq()))
			If !Empty(GXR->GXR_USUNEG) .And. (AllTrim(GXR->(GXR_USUNEG)) <> Self:getUsuNegoc())
				Self:setStatus(.F.)
				Self:setMensagem("Esta requisição não está vinculada ao seu usuário.")
				Return
			EndIf
			If GXR->(GXR_SIT <> "3")
				Self:setStatus(.F.)
				Self:setMensagem("A requisição não está na situação Em negociação. Apenas requisições nesta situação podem ser desassociadas.")
				Return
			EndIf
		EndIf
		GXS->(dbSetOrder())
		If GXS->(dbSeek(xFilial("GXS") + Self:getIdReq()))
			While !GXS->(Eof()) .And. GXS->GXS_IDREQ == Self:getIdReq()  
				If GXS->GXS_MRKBR
					nCount += 1
				EndIf 
				GXS->(dbSkip())
			EndDo
		Else
			Self:setStatus(.F.)				
			Self:setMensagem("Não existe nenhuma cotação para esta requisição. É necessário selecionar uma cotação para poder concluir a requisição.")
			Return
		EndIf
		If nCount == 0
			Self:setStatus(.F.)				
			Self:setMensagem("É necessário selecionar uma cotação para poder concluir a requisição.")
			Return
		EndIf
		Self:setStatus(.T.)
		Self:setMensagem("")
	EndIf	
Return

METHOD ValidarAlterarDados() Class GFEPainelRequisicao
	If Self:getSitReq() <> '3'
		Self:setStatus(.F.)
		Self:setMensagem("A requisição não está na situação Em negociação. Apenas requisições nesta situação podem ser alteradas.")
		Return
	EndIf
	
	If Self:getUsuNegoc() <> AllTrim(GXR->GXR_USUNEG)
		Self:setStatus(.F.)
		Self:setMensagem("A requisição não está assumida pelo seu usuário. Apenas requisições assumidas pelo seu usuário podem ser alteradas.")
		Return
	EndIf
	
	Self:setStatus(.T.)
	Self:setMensagem("")
Return

METHOD ValidarResultado() Class GFEPainelRequisicao
	Local cFilBkp := cFilAnt
	
	cFilAnt := Self:getFilTabelaFrete()
	
	If(!Empty(Self:getNrTab()))
		If !GFEExistC("GVA", , Self:getCdTrp()+Self:getNrTab(),)
			Self:setStatus(.F.)
			Self:setMensagem("A tabela de frete informada para o resultado " + Self:getResulSeq() + " não é válida. Favor informar uma tabela válida.")
			Return
		EndIf
	EndIf
	
	If(!Empty(Self:getNrNeg()))
		If !GFEExistC("GV9", , Self:getCdTrp()+Self:getNrTab()+Self:getNrNeg(),"GV9->GV9_SIT=='2'")
			Self:setStatus(.F.)
			Self:setMensagem("A negociação de frete informada para o resultado " + Self:getResulSeq() + " não é válida. Favor informar uma negociação válida.")
			Return
		EndIf
	EndIf
	
	cFilAnt := Self:getFilContrato()
	
	If(!Empty(Self:getNrContrato()))
		If !GFEExistC("GXT", , Self:getNrContrato(),"GXT->GXT_CDTRP=='" + Self:getCdTrp() + "'")
			Self:setStatus(.F.)
			Self:setMensagem("O contrato de frete informado para o resultado " + Self:getResulSeq() + " não é válido. Favor informar um contrato válido.")
			Return
		EndIf
	EndIf
	
	cFilAnt := Self:getFilReferencia()
	
	If(!Empty(Self:getNrReferencia()))
		If !GFEExistC("GUN", , Self:getNrReferencia(),"GUN->GUN_TPTAB=='4' .AND. GUN->GUN_CDTRP=='" + Self:getCdTrp() + "'")
			Self:setStatus(.F.)
			Self:setMensagem("O registro de frete referência informado para o resultado " + Self:getResulSeq() + " não é válido. Favor informar um registro de frete referência válido.")
			Return
		EndIf
	EndIf
	
	cFilAnt := cFilBkp
	
	If(Self:getSel() == .T. .And. Empty(Self:getJustifSel()))
		Self:setStatus(.F.)
		Self:setMensagem("O resultado " + Self:getResulSeq() + " está selecionado, porém a Justificativa não está preenchida. Favor informar uma justificativa para a seleção do resultado.")
		Return
	EndIf
	
	Self:setStatus(.T.)
	Self:setMensagem("")
Return

METHOD AlterarSituacao() Class GFEPainelRequisicao
	If (!Empty(Self:getIdReq()))
		GXR->(dbSetOrder(1))
		If GXR->(dbSeek(xFilial("GXR") + Self:getIdReq()))
			RecLock("GXR", .F.)
				GXR->GXR_SIT    := Self:getSitReq()
				GXR->GXR_USUNEG := Self:getUsuNegoc()
			GXR->(MsUnlock())
		EndIf
	EndIf
Return

//-----------------------------------
//Setters
//-----------------------------------
METHOD setIdReq(cIdReq) CLASS GFEPainelRequisicao
   Self:cIdReq := cIdReq
Return

METHOD setUsuNegoc(cUsuNegoc) CLASS GFEPainelRequisicao
   Self:cUsuNegoc := cUsuNegoc
Return

METHOD setSitReq(cSitReq) CLASS GFEPainelRequisicao
   Self:cSitReq := cSitReq
Return

METHOD setStatus(lStatus) CLASS GFEPainelRequisicao
   Self:lStatus := lStatus
Return

METHOD setMensagem(cMensagem) CLASS GFEPainelRequisicao
   Self:cMensagem := cMensagem
Return

METHOD setCdTrp(cCdTrp) CLASS GFEPainelRequisicao
   Self:cCdTrp := cCdTrp
Return

METHOD setNrTab(cNrTab) CLASS GFEPainelRequisicao
   Self:cNrTab := cNrTab
Return

METHOD setNrNeg(cNrNeg) CLASS GFEPainelRequisicao
   Self:cNrNeg := cNrNeg
Return

METHOD setSel(lSel) CLASS GFEPainelRequisicao
   Self:lSel := lSel
Return

METHOD setJustifSel(cJustifSel) CLASS GFEPainelRequisicao
   Self:cJustifSel := cJustifSel
Return

METHOD setResulSeq(cResulSeq) CLASS GFEPainelRequisicao
   Self:cResulSeq := cResulSeq
Return

METHOD setFilTabelaFrete(cFilTabelaFrete) CLASS GFEPainelRequisicao
   Self:cFilTabelaFrete := cFilTabelaFrete
Return

METHOD setFilReferencia(cFilReferencia) CLASS GFEPainelRequisicao
   Self:cFilReferencia := cFilReferencia
Return

METHOD setFilContrato(cFilContrato) CLASS GFEPainelRequisicao
   Self:cFilContrato := cFilContrato
Return

METHOD setNrContrato(cNrContrato) CLASS GFEPainelRequisicao
   Self:cNrContrato := cNrContrato
Return

METHOD setNrReferencia(cNrReferencia) CLASS GFEPainelRequisicao
   Self:cNrReferencia := cNrReferencia
Return

//-----------------------------------
//Getters
//-----------------------------------
METHOD getIdReq() CLASS GFEPainelRequisicao
Return Self:cIdReq

METHOD getUsuNegoc() CLASS GFEPainelRequisicao
Return Self:cUsuNegoc

METHOD getSitReq() CLASS GFEPainelRequisicao
Return Self:cSitReq

METHOD getStatus() CLASS GFEPainelRequisicao
Return Self:lStatus

METHOD getMensagem() CLASS GFEPainelRequisicao
Return Self:cMensagem

METHOD getCdTrp() CLASS GFEPainelRequisicao
Return Self:cCdTrp

METHOD getNrTab() CLASS GFEPainelRequisicao
Return Self:cNrTab

METHOD getNrNeg() CLASS GFEPainelRequisicao
Return Self:cNrNeg

METHOD getSel() CLASS GFEPainelRequisicao
Return Self:lSel

METHOD getJustifSel() CLASS GFEPainelRequisicao
Return Self:cJustifSel

METHOD getResulSeq() CLASS GFEPainelRequisicao
Return Self:cResulSeq

METHOD getFilTabelaFrete() CLASS GFEPainelRequisicao
Return Self:cFilTabelaFrete

METHOD getFilReferencia() CLASS GFEPainelRequisicao
Return Self:cFilReferencia

METHOD getFilContrato() CLASS GFEPainelRequisicao
Return Self:cFilContrato

METHOD getNrContrato() CLASS GFEPainelRequisicao
Return Self:cNrContrato

METHOD getNrReferencia() CLASS GFEPainelRequisicao
Return Self:cNrReferencia
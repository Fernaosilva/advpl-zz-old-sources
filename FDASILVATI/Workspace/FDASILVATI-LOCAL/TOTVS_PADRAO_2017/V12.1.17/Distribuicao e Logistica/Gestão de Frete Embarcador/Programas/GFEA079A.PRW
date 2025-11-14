#INCLUDE "PROTHEUS.CH"
 
Function GFEA079A(cContrato)
	Local oGerarTabelaFrete := GFEGerarTabelaFrete():New()
	Local cCompVlFix 		:= ""	
	Local cCompVlUni 		:= ""
	Local cCompVlPer 		:= ""
	Local aTrechos			:= {}
	Local cUniFai			:= ""
	Local aCompTre			:= {}
	Local cAddImp			:= ""

	GXT->(dbSetOrder(1))
	If GXT->(dbSeek(xFilial("GXT")+cContrato))
		// Verificando se o contrato já está relacionado a uma tabela de frete
		If !Empty(GXT->GXT_NRTAB) .And. !Empty(GXT->GXT_NRNEG)
			GFEHelp("Este contrato já está vinculado a uma negociação de frete. Neste caso não é possível gerar uma nova negociação.";
			       ,"A tabela vinculada a este contrato é a " + GXT->GXT_NRTAB + " e a negociação é " + GXT->GXT_NRNEG,"Não é possível gerar Tabela/Negociação de Frete!")
			oGerarTabelaFrete:Destroy()
			Return
		EndIf
		
		If Empty(GXT->GXT_DTIRET)
			GFEHelp("Para gerar tabela de frete é necessário preencher o campo Dt Ini Retir!";
			       ,"Para prosseguir com a geração preencha o  campo Dt Ini Retir com a data de Início  do transporte da mercadoria.","Não é possível gerar Tabela/Negociação de Frete!")
			oGerarTabelaFrete:Destroy()
			Return
		EndIf
		
		// Validando a existência de componentes para o tipo de valor informado
		GXU->(dbSetorder(1))
		GXU->(dbSeek(xFilial("GXU")+cContrato))
		While(GXU->GXU_FILIAL == xFilial("GXU") .And. GXU->GXU_NRCT == cContrato)
			If !Empty(GXU->GXU_VLFIX) .And. Empty(cCompVlFix)
				oGerarTabelaFrete:VlFixBuscarComp()
				
				If oGerarTabelaFrete:getStatus() == .F.
					GFEHelp(oGerarTabelaFrete:getMensagem(),oGerarTabelaFrete:getSolucao(),"Não é possível gerar Tabela/Negociação de Frete!")
					oGerarTabelaFrete:Destroy()
					Return
				Else
					cCompVlFix := oGerarTabelaFrete:getComp()
				EndIf
			EndIf
		
			If !Empty(GXU->GXU_VLUNI) .And. Empty(cCompVlUni)
				oGerarTabelaFrete:VlUniBuscarComp()
				
				If oGerarTabelaFrete:getStatus() == .F.
					GFEHelp(oGerarTabelaFrete:getMensagem(),oGerarTabelaFrete:getSolucao(),"Não é possível gerar Tabela/Negociação de Frete!")
					oGerarTabelaFrete:Destroy()
					Return
				Else
					cCompVlUni := oGerarTabelaFrete:getComp()
				EndIf
			EndIf
			
			If !Empty(GXU->GXU_VLPER) .And. Empty(cCompVlPer)
				oGerarTabelaFrete:VlPerBuscarComp()
				
				If oGerarTabelaFrete:getStatus() == .F.
					GFEHelp(oGerarTabelaFrete:getMensagem(),oGerarTabelaFrete:getSolucao(),"Não é possível gerar Tabela/Negociação de Frete!")
					oGerarTabelaFrete:Destroy()
					Return
				Else
					cCompVlPer := oGerarTabelaFrete:getComp()
				EndIf
			EndIf
			
			GXU->(dbSkip())
		EndDo
	
		// Definindo os valores para criação da tabela de frete
		oGerarTabelaFrete:setCodTransp(GXT->GXT_CDTRP)
		oGerarTabelaFrete:setDtContrato(DToS(GXT->GXT_DTCT))
		oGerarTabelaFrete:setDsTab("TABELA REFERENTE AO CONTRATO " + cContrato)
		oGerarTabelaFrete:setTpTab("1")
		
		// Execução do método responsável por criar a tabela de frete (GVA)
		oGerarTabelaFrete:TabCriaReg()
		
		If oGerarTabelaFrete:getStatus() == .F.
			GFEHelp(oGerarTabelaFrete:getMensagem(),,"Não é possível gerar Tabela/Negociação de Frete!")
			oGerarTabelaFrete:Destroy()
			Return
		EndIf
		
		// Definindo os valores para a criação das negociações de frete, componentes, faixa e rotas
		oGerarTabelaFrete:setCdClFr(GXT->GXT_CDCLFR)
		oGerarTabelaFrete:setCdTpOp(GXT->GXT_CDTPOP)
		oGerarTabelaFrete:setDtIniVal(DToS(GXT->GXT_DTIRET))
		oGerarTabelaFrete:setTpLota("1")
		
		If !Empty(cCompVlFix)
			oGerarTabelaFrete:setCompFreMin(cCompVlFix)
		ElseIf !Empty(cCompVlUni)
			oGerarTabelaFrete:setCompFreMin(cCompVlUni)
		Else
			oGerarTabelaFrete:setCompFreMin(cCompVlPer)
		EndIf
		
		GXU->(dbSetorder(1))
		GXU->(dbSeek(xFilial("GXU")+cContrato))
		While(GXU->GXU_FILIAL == xFilial("GXU") .And. GXU->GXU_NRCT == cContrato)
			aTrechos := {}
			
			Aadd(aTrechos,GXU->GXU_NRCIDO)
			Aadd(aTrechos,GXU->GXU_NRCIDD)
			
			oGerarTabelaFrete:setAddTrechos(aTrechos)		
			
			If Empty(cUnifai)
				If !Empty(GXU->GXU_UNIMED)
					cUnifai := GXU->GXU_UNIMED
					oGerarTabelaFrete:setUniFai(GXU->GXU_UNIMED)
				EndIf
			EndIf
			
			If Empty(cAddImp)
				If !Empty(GXU->GXU_IMPINC)
					cAddImp := Iif(GXU->GXU_IMPINC == "1","2","1")
					oGerarTabelaFrete:setAdiImp(cAddImp)
				EndIf
			EndIf
			GXU->(dbSkip())
		EndDo
		
		If !Empty(cCompVlFix)
			oGerarTabelaFrete:setAddComponentes(cCompVlFix)
		EndIf
		If !Empty(cCompVlUni)
			oGerarTabelaFrete:setAddComponentes(cCompVlUni)
		EndIf
		If !Empty(cCompVlPer)
			oGerarTabelaFrete:setAddComponentes(cCompVlPer)
		EndIf
		
		oGerarTabelaFrete:NegCriaReg()
		
		If oGerarTabelaFrete:getStatus() == .F.
			GFEHelp(oGerarTabelaFrete:getMensagem(),,"Não é possível gerar Tabela/Negociação de Frete!")
			oGerarTabelaFrete:Destroy()
			Return
		EndIf
		
		GXU->(dbSetorder(1))
		GXU->(dbSeek(xFilial("GXU")+cContrato))
		While(GXU->GXU_FILIAL == xFilial("GXU") .And. GXU->GXU_NRCT == cContrato)
			If !Empty(GXU->GXU_VLFIX)
				aCompTre := {}
				
				Aadd(aCompTre,GXU->GXU_SEQ)
				Aadd(aCompTre,cCompVlFix)
				Aadd(aCompTre,GXU->GXU_VLFIX)
				Aadd(aCompTre,"")
				Aadd(aCompTre,"")
				
				oGerarTabelaFrete:setAddCpTre(aCompTre)
			EndIf
			If !Empty(GXU->GXU_VLUNI)
				aCompTre := {}
				
				Aadd(aCompTre,GXU->GXU_SEQ)
				Aadd(aCompTre,cCompVlUni)
				Aadd(aCompTre,"")
				Aadd(aCompTre,GXU->GXU_VLUNI)
				Aadd(aCompTre,"")
				
				oGerarTabelaFrete:setAddCpTre(aCompTre)
			EndIf
			If !Empty(GXU->GXU_VLPER)
				aCompTre := {}
				
				Aadd(aCompTre,GXU->GXU_SEQ)
				Aadd(aCompTre,cCompVlPer)
				Aadd(aCompTre,"")
				Aadd(aCompTre,"")
				Aadd(aCompTre,GXU->GXU_VLPER)
				
				oGerarTabelaFrete:setAddCpTre(aCompTre)
			EndIf
			
			GXU->(dbSkip())
		EndDo
		
		// Definindo os valores para a criação da Tarifa e dos componentes da tarifa
		oGerarTabelaFrete:TarifCriaReg()
		
		If oGerarTabelaFrete:getStatus() == .F.
			GFEHelp(oGerarTabelaFrete:getMensagem(),,"Não é possível gerar Tabela/Negociação de Frete!")
			oGerarTabelaFrete:Destroy()
			Return
		EndIf
		
		RecLock("GXT",.F.)
			GXT->GXT_NRTAB := oGerarTabelaFrete:getNrTab()
			GXT->GXT_NRNEG := oGerarTabelaFrete:getNrNeg()
		GXT->(MsUnlock())
		
		MsgInfo("Foi gerada a tabela " + oGerarTabelaFrete:getNrTab() + " e a negociação " + oGerarTabelaFrete:getNrNeg() + " para este Contrato.","Tabela de Frete Gerada com sucesso!")
	EndIf
	
	oGerarTabelaFrete:Destroy()
Return
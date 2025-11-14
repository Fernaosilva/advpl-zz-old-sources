#include "TECA581.CH"
#include "PROTHEUS.CH"
#include "FWMVCDEF.CH"

//----------------------------------------------------------
/*/{Protheus.doc} TECA581
@description	Rota de cobertura do Almocista/Jantista
@return	 	NIL
@author	 	Serviços
@since			19/06/2015
@version		P12
/*/
//----------------------------------------------------------
Function TECA581()
Local oMBrowse

oMBrowse	:= FWmBrowse():New()
oMBrowse:SetAlias("TW0")
oMBrowse:SetDescription(STR0001)   // "Rota de Cobertura"
oMBrowse:Activate()
Return


//----------------------------------------------------------
/*/{Protheus.doc} ModelDef
@description	Model - Relacionamentos - Rota de cobertura 
@return		oExp1: Modelo MVC da Rota de cobertura
@author		Serviços
@since			19/06/2015
@version		P12
/*/
//----------------------------------------------------------
Static Function ModelDef()

Local oModel		:= Nil
Local oStrTW0 	:= FWFormStruct(1,"TW0")
Local oStrTW1 	:= FWFormStruct(1,"TW1")
Local bPosValid	:= {|oModel| At581PosVl(oModel)}

oModel := MPFormModel():New("TECA581", /*bPreValidacao*/, bPosValid, /*bCommit*/, /*bCancel*/ )
oModel:AddFields("TW0MASTER", /*cOwner*/, oStrTW0, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

//Relacionamento das tabelas
oModel:AddGrid("TW1DETAIL", "TW0MASTER", oStrTW1,/*bLinePre*/,,/*bPreVal*/ , , /*bLoad*/)
oModel:SetRelation("TW1DETAIL", {{"TW1_FILIAL", "xFilial('TW0')"}, {"TW1_CODTW0", "TW0_COD"}}, TW1->(IndexKey(1)))
oModel:SetDescription(STR0001)	//"Rota de Cobertura"
 	
oStrTW0:SetProperty("TW0_COD",    MODEL_FIELD_WHEN,  {||.F.})
oStrTW1:SetProperty("TW1_COD",    MODEL_FIELD_WHEN,  {||.F.})
oStrTW1:SetProperty("TW1_CODTFF", MODEL_FIELD_VALID, {|oModTW1| At581VlTFF(oModTW1)})
oStrTW1:SetProperty("TW1_CODTGX", MODEL_FIELD_VALID, {|oModTW1| At581VlEsc(oModTW1)})
oStrTW1:SetProperty("TW1_GRUPO",  MODEL_FIELD_VALID, {|oModTW1| At581VlGrp(oModTW1)})
oStrTW1:SetProperty("TW1_CODTW0", MODEL_FIELD_INIT,  {|oMdl| oMdl:GetModel():GetModel("TW0MASTER"):GetValue("TW0_COD")})

oModel:GetModel("TW1DETAIL"):SetOptional(.T.)

oModel:GetModel("TW1DETAIL"):SetUniqueLine({"TW1_CODTFF", "TW1_CODTGX", "TW1_GRUPO"})

oModel:SetActivate({|oModel| InitDados(oModel)})
Return oModel


//----------------------------------------------------------
/*/{Protheus.doc} ViewDef
@description	View - Relacionamentos - Gestão de Escalas 
@sample		ViewDef()
@return		oExp1: View da Rota de cobertura
@author		Serviços
@since			19/06/2015
@version		P12
/*/
//----------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel  := FWLoadModel("TECA581")
Local oStrTW0 := FWFormStruct(2, "TW0")
Local oStrTW1 := FWFormStruct(2, "TW1", {|cCpo| !( AllTrim(cCpo)$"TW1_CODTW0")})

oStrTW0:SetNoFolder()

oView	:= FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_TW0", oStrTW0, 'TW0MASTER')
oView:AddGrid("VIEW_TW1", oStrTW1, 'TW1DETAIL')
oView:CreateHorizontalBox("SUPERIOR", 20)
oView:CreateHorizontalBox("INFERIOR", 80)
oView:SetOwnerView("VIEW_TW0", "SUPERIOR")
oView:SetOwnerView("VIEW_TW1", "INFERIOR")
oView:AddUserButton(STR0002, STR0002, {|oView| At581FilRegiao()}) // "Filtra Região" ## "Filtra Região"
oView:AddUserButton(STR0003, STR0003, {|oView| At581PostoFun()})  // "Vis. Posto X Func." ## "Vis. Posto X Func."
Return oView


//----------------------------------------------------------
/*/{Protheus.doc} MenuDef()
@description	MenuDef da Rota de cobertura 
@sample		MenuDef()
@return 		aExp1: Array com as rotinas específicas
@author 		Serviços
@since 			03/08/2015
@version		P12
/*/
//----------------------------------------------------------
Static Function MenuDef()

Local aRotina := FwMVCMenu("TECA581")

ADD OPTION aRotina Title STR0023 ACTION "At581MvRmv('MV')" OPERATION 2 ACCESS 0 // "Movimentar"
ADD OPTION aRotina Title STR0024 ACTION "At581MvRmv('RE')" OPERATION 2 ACCESS 0 // "Remover "
Return aRotina


//------------------------------------------------------------------------------
/*/{Protheus.doc} InitDados
@description	Inicializa as informações de status dos contratos
@sample		InitDados(oMdlGer)
@param			oExp1: Objeto geral do model que será alterado
@return		Nil 
@author		Serviços
@since			07/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Static Function InitDados(oMdlGer)

Local oMdlTW1		:= oMdlGer:GetModel('TW1DETAIL')
Local aSaveRows	:= {}
Local nI			:= 0
Local cCodTFF		:= ""
Local cLocal		:= ""
Local cABSDescr	:= ""
Local cCodTDW		:= ""
Local cEscala		:= ""
Local cRegiao		:= ""
Local cCodSup		:= ""
Local cNomSup		:= ""

If Empty(oMdlGer:GetValue('TW0MASTER','TW0_ATEND'))
	oMdlTW1:SetNoInsertLine(.F.)
	oMdlTW1:SetNoDeleteLine(.F.)
Else
	oMdlTW1:SetNoInsertLine(.T.)
	oMdlTW1:SetNoDeleteLine(.T.)
EndIf

If	oMdlGer:GetOperation() == MODEL_OPERATION_UPDATE .OR.;
	oMdlGer:GetOperation() == MODEL_OPERATION_VIEW
	// Esse próximo looping de inicializador dos campos da tabela TW1 deverá ser executado apenas quando a operação 
	// do modelo (MVC)  estiver definido como ALTERAÇÃO ou VISUALIZAÇÃO.  O tratamento para a inicialização  desses 
	// campos da tabela TW1 para a operação de EXCLUSÃO está sendo realizado no controle do dicionário de dados SX3 
	// e a função At581GInit(), pois na operação de EXCLUSÃO não são permitidos os métodos SETVALUE e LOADVALUE.
	aSaveRows	:= FwSaveRows()
	For nI := 1 to oMdlTW1:Length()
		oMdlTW1:GoLine(nI)
		cCodTFF	:= oMdlTW1:GetValue("TW1_CODTFF")
		If !Empty(cCodTFF)
			cLocal		:= Posicione("TFF",1,xFilial("TFF")+cCodTFF,"TFF_LOCAL")
			cABSDescr	:= Posicione("ABS",1,xFilial("ABS")+cLocal, "ABS_DESCRI")
			cCodTDW	:= Posicione("TFF",1,xFilial("TFF")+cCodTFF,"TFF_ESCALA")
			cEscala	:= Posicione("TDW",1,xFilial("TDW")+cCodTDW,"TDW_DESC")
			cRegiao	:= Posicione("ABS",1,xFilial("ABS")+cLocal, "ABS_REGIAO")
			cCodSup	:= Posicione("TGS",3,xFilial("TGS")+cRegiao,"TGS_SUPERV")
			cNomSup	:= Posicione("AA1",1,xFilial("AA1")+cCodSup,"AA1_NOMTEC")
			If	oMdlGer:GetOperation() == MODEL_OPERATION_UPDATE
				oMdlTW1:SetValue("TW1_CODABS", cLocal)			//Local
				oMdlTW1:SetValue("TW1_LOCAL",  cABSDescr)		//Descrição do local
				oMdlTW1:SetValue("TW1_CODTDW", cCodTDW)		//Código da escala
				oMdlTW1:SetValue("TW1_ESCALA", cEscala)		//Descrição da escala
				oMdlTW1:SetValue("TW1_CODSUP", cCodSup)		//Código do supervisor
				oMdlTW1:SetValue("TW1_SUPERV", cNomSup)		//Nome do supervisor
			Else
				oMdlTW1:LoadValue("TW1_CODABS", cLocal)		//Local
				oMdlTW1:LoadValue("TW1_LOCAL",  cABSDescr)	//Descrição do local
				oMdlTW1:LoadValue("TW1_CODTDW", cCodTDW)		//Código da escala
				oMdlTW1:LoadValue("TW1_ESCALA", cEscala)		//Descrição da escala
				oMdlTW1:LoadValue("TW1_CODSUP", cCodSup)		//Código do supervisor
				oMdlTW1:LoadValue("TW1_SUPERV", cNomSup)		//Nome do supervisor
			EndIf
		EndIf
	Next nI
	FwRestRows(aSaveRows)
EndIf
Return Nil


//------------------------------------------------------------------------------
/*/{Protheus.doc} At581GInit
@description	Inicializa as informações dos detalhes da rota de cobertura para a operação de EXCLUSÃO
@sample		At581GInit(cCampo)
@param			cExp1: Campo a ser inicializado com o conteúdo
@return		cExp1: Conteúdo do inicializador do campo a ser exibido ao usuário
@author		Serviços
@since			07/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Function At581GInit(cCampo)
Local oMdlGer	:= FwModelActive()
Local xAux		:= ""
Local cRet		:= ""

Default cCampo	:= ""

If	oMdlGer:GetOperation() == MODEL_OPERATION_DELETE
	// Esses inicializadores dos campos da tabela TW1 deverá ser executado apenas quando a operação do modelo (MVC) 
	// estiver definido como EXCLUSÃO,  pois quando a mesma dor ALTERAÇÃO ou VISUALIZAÇÃO,  o preenchimento  desses
	// campos estão sendo realizados pela InitDados()
	Do Case
		Case	cCampo == "TW1_LOCAL"
			xAux	:= Posicione("TFF",1,xFilial("TFF")+TW1->TW1_CODTFF,"TFF_LOCAL")
			cRet	:= Posicione("ABS",1,xFilial("ABS")+xAux,           "ABS_DESCRI")
		Case	cCampo == "TW1_ESCALA"
			xAux	:= Posicione("TFF",1,xFilial("TFF")+TW1->TW1_CODTFF,"TFF_ESCALA")
			cRet	:= Posicione("TDW",1,xFilial("TDW")+xAux,           "TDW_DESC")
		Case	cCampo == "TW1_CODSUP"
			xAux	:= Posicione("TFF",1,xFilial("TFF")+TW1->TW1_CODTFF,"TFF_LOCAL")
			xAux	:= Posicione("ABS",1,xFilial("ABS")+xAux,           "ABS_REGIAO")
			cRet	:= Posicione("TGS",3,xFilial("TGS")+xAux,           "TGS_SUPERV")
		Case	cCampo == "TW1_SUPERV"
			xAux	:= At581GInit("TW1_CODSUP")
			cRet	:= Posicione("AA1",1,xFilial("AA1")+xAux,"AA1_NOMTEC")
	EndCase
EndIf
Return cRet


//-----------------------------------------------------------------------------
/*/{Protheus.doc} At581PosVl
@description	Movimentação ou Remoção da rota de cobertura
@sample		At581PosVl(oModel)
@param			oExp1: Objeto geral do model que será alterado
@return		lExp1: .T.=Pós-validação do modelo OK // .F.=Pós-validação do modelo possui inconsistências
@author		Serviços
@since			15/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Function At581PosVl(oModel)

Local aOldAlias	:= (Alias())->(GetArea())
Local oMdlTW0		:= oModel:GetModel("TW0MASTER")
Local cRota		:= oMdlTW0:GetValue("TW0_COD")
Local cCodTec		:= oMdlTW0:GetValue("TW0_ATEND")
Local cTmpQry		:= ""
Local lRet			:= .T.

If	oModel:GetOperation() == MODEL_OPERATION_DELETE

	// Verifica se a rota de cobertura está sendo utilizada por alguma gestão de escalas
	cTmpQry	:= GetNextAlias()
	BeginSql Alias cTmpQry
		SELECT count(*) as REGTGZ
		  FROM %table:TGZ% TGZ
		 WHERE TGZ.TGZ_FILIAL = %xFilial:TGZ%
		   AND TGZ.%NotDel%
		   AND TGZ.TGZ_CODTW0 = %Exp:cRota% 
	EndSql
	If (cTmpQry)->REGTGZ > 0 //Foram encontrados registros de cobertura na Gestão de Escalas que participam do histórico da rota de cobertura
		Help( ,, "At581PosVl",, STR0037, 1, 0 ) // "Não é permitida a exclusão de uma rota de cobertura que tenha sido utilizada em alguma Gestão de Escalas."
		lRet	:= .F.
	EndIf
	&(cTmpQry)->(DbCloseArea())
	RestArea(aOldAlias)

	If	lRet
		// Verifica se a rota de cobertura possui um atendente associado
		If	!( Empty(cCodTec) )
			Help( ,, "At581PosVl",, STR0038, 1, 0 ) // "Não é permitida a exclusão de uma rota de cobertura que possua um atendente associado a ela."
			lRet	:= .F.
		EndIf
	EndIf

EndIf
Return	lRet


//-----------------------------------------------------------------------------
/*/{Protheus.doc} At581MvRmv
@description	Movimentação ou Remoção da rota de cobertura
@sample		At581MvRmv(cTpOper, cRota, cAtuAtend)
@param			cExp1: Tipo de operação ("MV"=Movimentação p/rota de cobertura, ou "RE"=Remoção da rota de cobertura)
@param			cExp2: Rota em que o atendente estará ou está alocado
@param			cExp3: Código do atendente
@return		lExp1: .T.=Processamento realizado // .F.=Processamento não realizado 
@author		Serviços
@since			07/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Function At581MvRmv(cTpOper, cRota, cAtuAtend, lAutomato, cAtend)

Local cAtdMvRmv	:= CriaVar("AA1_CODTEC", .F.)
Local cPictAtd	:= PesqPict("AA1", "AA1_CODTEC")
Local cTitAtend	:= Posicione("SX3",2,"AA1_CODTEC","X3Titulo()")
Local cTitNAtend	:= Posicione("SX3",2,"AA1_NOMTEC","X3Titulo()")
Local oDlg			:= ""
Local cTitulo		:= ""
Local cDesAten	:= ""
Local lWhenAtd	:= .F.
Local lOk			:= .F.
Local lRet			:= .F.

Default cTpOper	:= "MV"
Default cRota		:= TW0->TW0_COD
Default cAtuAtend	:= TW0->TW0_ATEND
Default lAtutomato 	:= .F.
Default cAtend		:= ""

If cTpOper == "MV"
	lWhenAtd	:= .T.
	cTitulo	:= STR0022	//"Movimentação da Rota de Cobertura"
Else
	lWhenAtd	:= .F.
	cTitulo	:= STR0029 //"Remoção da Rota de Cobertura"
EndIf

If !Empty(cAtuAtend)
	cAtdMvRmv	:= cAtuAtend
	cDesAten	:= Posicione("AA1", 1, xFilial("AA1")+cAtdMvRmv, "AA1_NOMTEC")
EndIf

If !lAutomato
	Define Dialog oDlg Title cTitulo From 167,115 to 270,630 Pixel
	@ 005,005 Say cTitAtend of oDlg Pixel
	@ 005,045 MsGet cAtdMvRmv Picture cPictAtd F3 "AA1" Valid If(ExistCpo("AA1", cAtdMvRmv),;
                                                            Eval({|| cDesAten := Posicione("AA1", 1, xFilial("AA1")+cAtdMvRmv, "AA1_NOMTEC"),;
                                                                     oDesAten:Refresh()}),;
                                                            "") When lWhenAtd of oDlg Pixel
	@ 020,005 Say cTitNAtend of oDlg Pixel
	@ 020,045 MsGet oDesAten Var cDesAten Size 210,0                When .F.      of oDlg Pixel
	Define SButton From 037,200 Type 1 Enable of oDlg Action ( lOk := .T., oDlg:End() )
	Define SButton From 037,230 Type 2 Enable of oDlg Action ( lOk := .F., oDlg:End() )
	Activate Dialog oDlg Centered
Else 
	cDesAten := Posicione("AA1", 1, xFilial("AA1")+cAtend, "AA1_NOMTEC")
	cAtdMvRmv := cAtend
	lOk := .T.
EndIf

If	lOk
	If	cTpOper == "MV" .AND. cAtdMvRmv == cAtuAtend
		Help( ,, "At581MvRmv",, STR0032, 1, 0 ) //"Não é possível realizar a movimentação para o mesmo atendente."
		lRet := .F.
	Else
		If	cTpOper == "RE" .AND. Empty(cAtdMvRmv)
			Help( ,, "At581MvRmv",, STR0028, 1, 0 ) //"Não existe atendente preenchido na rota de cobertura. Remoção permitida apenas para rotas que já tenham atendente"
			lRet	:= .F.
		Else
			( lRet := At581Efet(cTpOper, cRota, dDatabase, cAtdMvRmv, lAutomato) )
		EndIf
	EndIf
EndIf
Return	lRet


//------------------------------------------------------------------------
/*/{Protheus.doc} At581F3TFF
@description	Montagem da consulta específica para o campo TW1_CODTFF (Código RH)
@sample		At581F3TFF()
@return		lExp1: .T.=Registro selecionado na consulta específica // .F.=Registro não selecionado na consulta específica. 
@author		Serviços
@since			03/08/2015 
@version		P12
/*/
//---------------------------
Function At581F3TFF()

Local aOldAlias	:= (Alias())->(GetArea())
Local aOldTFF		:= TFF->(GetArea())
Local oMdlTW1		:= FWModelActive()
Local oViewTW1	:= FWViewActive()
Local cRegiao		:= At670FilSql(__cUserId, .F., 'SX5', 'A2_')	//Buscar Query do filtro da região
Local cFilReg		:= If(Empty(cRegiao), "%%", "%"+cRegiao+"%")
Local cTitCodTFF	:= AllTrim(Posicione("SX3",2,"TW1_CODTFF","X3Titulo()"))
Local cTmpTFF		:= ""
Local cRetCodTFF	:= ""
Local aHeader		:= {}
Local aCmpTFF		:= {}
Local lOk			:= .F.
Local oDlgTFF 	//Dialog
Local oPanel 		//Objeto Panel
Local oFooter		//Rodapé
Local oListBox	//Grid campos
Local oOk			//Objeto Confirma
Local oCancel		//Objeto Cancel

//montar query
TFF->(DbSetOrder(2))	//TFF_FILIAL+TFF_LOCAL
cTmpTFF	:= GetNextAlias()
BeginSql Alias cTmpTFF
	SELECT DISTINCT TFF.TFF_FILIAL, TFF.TFF_COD, TFF.TFF_LOCAL, ABS.ABS_DESCRI,
	                TFF.TFF_PRODUT, SB1.B1_DESC, TFF.TFF_ESCALA, TDW.TDW_DESC 
	  FROM %table:TFF% TFF
	       Inner join %table:TDW% TDW ON TDW.TDW_FILIAL = %xFilial:TDW%
	                                 AND TDW.%NotDel%
	                                 AND TDW.TDW_COD = TFF.TFF_ESCALA
	       Inner join %table:TGX% TGX ON TGX.TGX_FILIAL = %xFilial:TGX%
	                                 AND TGX.%NotDel%
	                                 AND TGX.TGX_CODTDW = TDW.TDW_COD
	                                 AND TGX.TGX_TIPO IN ('2','3')
	       Inner join %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1%
	                                 AND SB1.%NotDel%
	                                 AND SB1.B1_COD = TFF.TFF_PRODUT
	       Inner join %table:ABS% ABS ON ABS.ABS_FILIAL = %xFilial:ABS%
	                                 AND ABS.%NotDel%
	                                 AND ABS.ABS_LOCAL = TFF.TFF_LOCAL
	       Left join  %table:SX5% SX5 ON SX5.X5_FILIAL = %xFilial:SX5%
	                                 AND SX5.%NotDel%
	                                 AND SX5.X5_TABELA = 'A2'
	                                 AND SX5.X5_CHAVE = ABS.ABS_REGIAO
	 WHERE TFF.TFF_FILIAL = %xFilial:TFF%
	   AND TFF.%NotDel%
	   %Exp:cFilReg%
	 ORDER BY %Order:TFF%
EndSql

DbSelectArea(cTmpTFF)
While &(cTmpTFF)->(! Eof())
	aAdd(aCmpTFF,{(cTmpTFF)->TFF_COD,;		//itemRh
					(cTmpTFF)->TFF_LOCAL,;	//local
					(cTmpTFF)->ABS_DESCRI,;	//descricao local
					(cTmpTFF)->TFF_PRODUT,;	//produto
					(cTmpTFF)->B1_DESC,;		//desc. prodtuto
					(cTmpTFF)->TFF_ESCALA,;	//escala
					(cTmpTFF)->TDW_DESC,;	//desc. escala
					""})
	&(cTmpTFF)->(DbSkip())
Enddo
&(cTmpTFF)->(DbCloseArea())

RestArea(aOldTFF)
RestArea(aOldAlias)

//Verificar se existe ifnormação para o filtro
If len(aCmpTFF) > 0
	lOK := .T.
	//	Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
	Define MsDialog oDlgTFF Title cTitCodTFF From 000, 000 To 300, 800 Pixel

		//Cria o panel principal
		@ 000, 000 MsPanel oPanel Of oDlgTFF Size 350, 550 // Coordenada para o panel
		oPanel:Align	:= CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
		aHeader		:= {STR0004, STR0005, STR0006, STR0007, STR0008, STR0009, STR0010} //"Item RH"#"Local"#"Desc. Local"#"Produto"#"Desc. Produto"#"Escala"#"Desc. Escala"
		// Criação do grid para o panel	
		oListBox		:= TWBrowse():New( 40,05,204,100, ,aHeader,,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,) // Campo#Descricao
		oListBox:SetArray(aCmpTFF) // Atrela os dados do grid com a matriz
		oListBox:bLine		:= {|| {	aCmpTFF[oListBox:nAT][1],;
											aCmpTFF[oListBox:nAT][2],;
											aCmpTFF[oListBox:nAT][3],;
											aCmpTFF[oListBox:nAT][4],;
											aCmpTFF[oListBox:nAT][5],;
											aCmpTFF[oListBox:nAT][6],;
											aCmpTFF[oListBox:nAT][7]}} // Indica as linhas do grid
		oListBox:bLDblClick	:= {|| Eval(oOk:bAction), oDlgTFF:End()} // Duplo clique executa a ação do objeto indicado
		oListBox:Align		:= CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse

		// Cria o panel para os botoes	
		@ 000, 000 MsPanel oFooter Of oDlgTFF Size 000, 010 // Corrdenada para o panel dos botoes (size)
		oFooter:Align	:= CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)

		// Botoes para o grid auxiliar	
		@ 000, 000 Button oCancel Prompt STR0011  Of oFooter Size 030, 000 Pixel //Cancelar
		oCancel:bAction	:= {|| lOk := .F., oDlgTFF:End() }
		oCancel:Align		:= CONTROL_ALIGN_RIGHT

		@ 000, 000 Button oOk     Prompt STR0012 Of oFooter Size 030, 000 Pixel //Confirmar
		oOk:bAction		:= {|| lOk := .T., cRetCodTFF := aCmpTFF[oListBox:nAT][1], oDlgTFF:End() } // Acao ao clicar no botao
		oOk:Align			:= CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel

	// Ativa a tela exibindo conforme a coordenada
	Activate MsDialog oDlgTFF Centered

	If INCLUI .or. ALTERA  // Consiste para nao abrir a consulta na visualização
		If lOk
			oMdlTW1:SetValue("TW1DETAIL", "TW1_CODTFF", cRetCodTFF)
			oViewTW1:Refresh()
		EndIf
	Else
		lOk := .F.
	EndIf
Else
	Aviso(STR0013, STR0014, {"OK"}, 2)			//"Atenção", "Não existe informação para este contrato"
	lOK := .F.
EndIf

Return lOk


//---------------------------------------------
/*/{Protheus.doc} At581GF3TFF 
@description	Retornar o código do item selecionado no browser. 
@sample		At581GF3TFF()
@return		cExp1: Retornará o 'Código RH' selecionado na consulta padrão. 
@author		Serviços
@since			25/06/2015 
@version		P12
/*/
//---------------------------------------------
Function At581GF3TFF()

Local oMdlTW1 := FWModelActive()

Return oMdlTW1:GetValue("TW1DETAIL","TW1_CODTFF")


//-----------------------------------------------------------------
/*/{Protheus.doc} At581FilRegiao 
@description	Apresentar a tela de filtro das regiões
@sample		At581FilRegiao()
@return		NIL
@author		Serviços
@since			25/06/2015 
@version		P12
/*/
//--------------------------------------------------------------------
Function At581FilRegiao()

Local aParams		:= {}
Local lUseCombo	:= .F.

//Carrega as regiões do usuário
aParams	:= {'SX5', 'A2_', 'Região', 1, 'X5_FILIAL+X5_TABELA+X5_CHAVE', 'A2', {{'SX5', 1, 'X5_DESCRI'}}, {}, {||.F.}, 'A2', /*VldExtra*/ }  // 'Região'
TECA670(aParams, lUseCombo)
Return


//--------------------------------------------------------------------
/*/{Protheus.doc} At581PostoFun 
@description	Relação de Posto X Funcionário
@sample		At581PostoFun()
@return		NIL
@author		Serviços
@since			03/07/2015 
@version		P12
/*/
//--------------------------------------------------------------------
Function At581PostoFun()

//Carrega amarracao Posto X Funcionário
If !Empty(FwFldGet("TW1_CODTFF"))
	DbSelectArea("TFF")
	TFF->(DbSetOrder(1))
	TFF->(DbSeek(xFilial("TFF")+FwFldGet("TW1_CODTFF")))
	FWExecView(STR0017, "VIEWDEF.TECA580E", MODEL_OPERATION_VIEW, /*oDlg*/, {||.T.},{||.T.},/*nReducao*/, /*aButtons*/, {||.T.}/*bCancel*/) //"Posto X Funcionário"
Else
	Aviso(STR0013, STR0018, {"OK"}, 2) //"Atenção"#"Informe o campo codigo RH "
EndIf
Return


//--------------------------------------------------------------------
/*/{Protheus.doc} At581VlTFF
@description	Validação do código RH para tipo Almocista ou Jantista.
@sample		At581VlTFF(oModTW1)
@param			oExp1: Objeto Model
@return		lExp1: .T.=Código RH é válido, pois é referente à Almocista ou Jantista // .F.=Código RH não é válido, pois não é referente à Almocista ou Jantista
@author		Serviços
@since			16/06/2016 
@version		P12
/*/
//--------------------------------------------------------------------
Function At581VlTFF(oModTW1)

Local aOldAlias	:= (Alias())->(GetArea())
Local cCodTFF		:= oModTW1:GetValue("TW1_CODTFF")
Local cRegiao		:= At670FilSql(__cUserId, .F., 'SX5', 'A2_')	//Buscar Query do filtro da região
Local cFilReg		:= If(Empty(cRegiao), "%%", "%"+cRegiao+"%")
Local cTmpTFF		:= ""
Local lRet			:= .T.

//verificar se existe escala para este item cobertura TFF
cTmpTFF	:= GetNextAlias()
BeginSql Alias cTmpTFF
	SELECT Count(*) as REGTFF 
	  FROM %table:TFF% TFF
	       Inner join %table:TDW% TDW ON TDW.TDW_FILIAL = %xFilial:TDW%
	                                 AND TDW.%NotDel%
	                                 AND TDW.TDW_COD = TFF.TFF_ESCALA
	       Inner join %table:TGX% TGX ON TGX.TGX_FILIAL = %xFilial:TGX%
	                                 AND TGX.%NotDel%
	                                 AND TGX.TGX_CODTDW = TDW.TDW_COD
	                                 AND TGX.TGX_TIPO IN ('2','3')
	       Inner join %table:SB1% SB1 ON SB1.B1_FILIAL = %xFilial:SB1%
	                                 AND SB1.%NotDel%
	                                 AND SB1.B1_COD = TFF.TFF_PRODUT
	       Inner join %table:ABS% ABS ON ABS.ABS_FILIAL = %xFilial:ABS%
	                                 AND ABS.%NotDel%
	                                 AND ABS.ABS_LOCAL = TFF.TFF_LOCAL
	       Left join  %table:SX5% SX5 ON SX5.X5_FILIAL = %xFilial:SX5%
	                                 AND SX5.%NotDel%
	                                 AND SX5.X5_TABELA = 'A2'
	                                 AND SX5.X5_CHAVE = ABS.ABS_REGIAO
	 WHERE TFF.TFF_FILIAL = %xFilial:TFF%
	   AND TFF.%NotDel%
	   %Exp:cFilReg%
	   AND TFF.TFF_COD = %Exp:cCodTFF%
EndSql
DbSelectArea(cTmpTFF)
If (cTmpTFF)->REGTFF == 0
	Help( , , "At581VlTFF", , STR0039, 1, 0 )	//"O Código RH informado não está associado a uma escala com o tipo de cobertura de 'ALMOCISTA' ou 'JANTISTA'."
	lRet := .F.					
EndIf
&(cTmpTFF)->(DbCloseArea())

RestArea(aOldAlias)
Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} At581VlEsc
@description	Validação do código da escala de cobertura  
@sample		At581VlEsc(oModTW1)
@param			oExp1: Objeto Model
@return		lExp1: .T.=Código da escala é válido // .F.=Código da escala não é válido
@author		Serviços
@since			03/08/2015 
@version		P12
/*/
//--------------------------------------------------------------------
Function At581VlEsc(oModTW1)

Local aOldAlias	:= (Alias())->(GetArea())
Local cCodTFF		:= oModTW1:GetValue("TW1_CODTFF")
Local cCodTGX		:= oModTW1:GetValue("TW1_CODTGX")
Local cTmpTGX		:= ""
Local lRet			:= .T.

//verificar se campo esta vazio
If Empty(cCodTFF)
	Help( , , "At581VlEsc", , STR0015, 1, 0 )	//"Informe o Código RH"
	lRet	:= .F.
EndIf

If	lRet
	//verificar se existe escala para este item cobertura TFF
	cTmpTGX	:= GetNextAlias()
	BeginSql Alias cTmpTGX
		SELECT count(*) as REGTGX
		  FROM %table:TGX% TGX
		      INNER JOIN %table:TFF% TFF ON TFF.TFF_FILIAL = %xFilial:TFF%
		                           AND TFF.%NotDel%
		                           AND TFF.TFF_COD = %Exp:cCodTFF%
		                           AND TFF.TFF_ESCALA = TGX.TGX_CODTDW
		 WHERE TGX.TGX_FILIAL = %xFilial:TGX%
		   AND TGX.%NotDel%
		   AND TGX.TGX_COD = %Exp:cCodTGX%
		   AND TGX.TGX_TIPO IN ('2','3')
	EndSql
	DbSelectArea(cTmpTGX)
	If (cTmpTGX)->REGTGX == 0
		Help( , , "At581VlEsc", , STR0016, 1, 0 )	//"Não existe escala de cobertura para este item "
		lRet := .F.					
	EndIf
	&(cTmpTGX)->(DbCloseArea())
EndIf

RestArea(aOldAlias)
Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} At581VlGrp
@description	Validação do grupo da escala  
@sample		At581VlGrp(oModTW1)
@param			oExp1: Objeto Model
@return		lExp1: .T.=Grupo é válido // .F.=Grupo não é válido
@author		Serviços
@since			17/06/2016 
@version		P12
/*/
//--------------------------------------------------------------------
Function At581VlGrp(oModTW1)

Local aOldAlias	:= (Alias())->(GetArea())
Local cCodTFF		:= oModTW1:GetValue("TW1_CODTFF")
Local nGrupo		:= oModTW1:GetValue("TW1_GRUPO")
Local nGrpLimite	:= Posicione("TFF",1,xFilial("TFF")+cCodTFF,"TFF_QTDVEN")
Local lRet			:= .T.

If nGrupo > nGrpLimite
	Help( , , "At581VlGrp", , STR0040, 1, 0 )	//"A quantidade de atendentes (Grupos) ultrapassou o permitido no contrato!"
	lRet := .F.					
EndIf

RestArea(aOldAlias)
Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At581Efet
@description	Realiza a efetivação da movimentação ou remoção da rota de cobertura na gestão de escalas
@sample		At581Efet(cTpOper, cRota, cAtuAtend, dData, cAtdMvRmv)
@param			cExp1 - Tipo de operação ("MV"=Movimentar; "RE"=Remover")
@param			cExp2 - Rota em que o atendente estará alocado
@param			dExp3 - Data da efetivação do atendente na rota de cobertura
@param			cExp4 - Código do atendente que será associado ou removido da associação à rota de cobertura
@param			cExp5 - Controle de execução do robô da Automação para execução dos testes
@return		lExp1: .T.=Movimentação/Remoção executada com sucesso // .F.=Movimentação/Remoção não executada
@author		Serviços
@since			15/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Function At581Efet(cTpOper, cRota, dData, cAtdMvRmv, lAutomato)

Local aOldAlias	:= (Alias())->(GetArea())
Local cTitCodTFF	:= AllTrim(Posicione("SX3",2,"TW1_CODTFF","X3Titulo()"))
Local cTitAtend	:= AllTrim(Posicione("SX3",2,"TW0_ATEND","X3Titulo()"))
Local cTitCodTGX	:= AllTrim(Posicione("SX3",2,"TW1_CODTGX","X3Titulo()"))
Local oModel		:= Nil
Local oMdlTW0		:= Nil
Local oMdlTW1		:= Nil
Local oMdlTFF		:= Nil
Local oMdlTGX		:= Nil
Local oMdlTGZ		:= Nil
Local nInd1		:= 0
Local nInd2		:= 0
Local nTotHrsTrb	:= 0
Local nGrupo		:= 0
Local nDelLine	:= 0
Local cAtuAtend	:= ""
Local cTmpAgenda	:= ""
Local cItem		:= ""
Local cCodTFF		:= ""
Local cCodTGX		:= ""
Local cCodTec		:= ""
Local cLogTGX		:= ""
Local cLogABB		:= ""
Local cMsgShwLog	:= ""
Local aOldAlias2	:= {}
Local aDesalocar	:= {}
Local aAgenda		:= {}
Local aCalAtd		:= {}
Local aErro		:= {}
Local aArrAtend	:= {}
Local aAgCodTec	:= {}
Local aNoExcCTec	:= {}
Local lFoundTGZ	:= .F.
Local lDelLine	:= .F.
Local lRet			:= .T.

Default cTpOper	:= "MV"
Default cRota		:= TW0->TW0_COD
Default cAtdMvRmv	:= ""
Default dData		:= dDataBase

//posicionar na TW0
DbSelectArea("TW0")
DbSetOrder(1)	//TW0_FILIAL+TW0_COD
DbSeek(xFilial("TW0")+cRota)

cAtuAtend	:= TW0->TW0_ATEND
If	Empty(cAtdMvRmv) .AND. (cTpOper == "MV" .OR. cTpOper == "RE") 
	cAtdMvRmv	:= TW0->TW0_ATEND
EndIf

If	cTpOper == "MV" .AND. cAtdMvRmv == cAtuAtend

	Help( ,, "At581Efet",, STR0032, 1, 0 ) //"Não é possível realizar a movimentação para o mesmo atendente."
	lRet := .F.

ElseIf	cTpOper == "RE" .AND. Empty(cAtdMvRmv)

	Help( ,, "At581Efet",, STR0028, 1, 0 ) //"Não existe atendente preenchido na rota de cobertura. Remoção permitida apenas para rotas que já tenham atendente"
	lRet	:= .F.

Else

	oModel		:= FWLoadModel("TECA581")	//Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()

	oMdlTW0	:= oModel:GetModel("TW0MASTER")
	oMdlTW1	:= oModel:GetModel("TW1DETAIL")

	If	(! Empty(cAtuAtend)) .AND. aScan(aArrAtend,{|x| x == cAtuAtend}) == 0
		aAdd(aArrAtend, cAtuAtend)
	EndIf
	If	(! Empty(cAtdMvRmv)) .AND. aScan(aArrAtend,{|x| x == cAtdMvRmv}) == 0
		aAdd(aArrAtend, cAtdMvRmv)
	EndIf

	//===========================================================================================================================
	// Análise geral dos itens da rota "TW1", avaliando se todos os registros são válidos para efetivar a movimentação/remoção...
	//===========================================================================================================================
	For nInd1 := 1 to oMdlTW1:Length()

		oMdlTW1:GoLine(nInd1)
		cCodTFF	:= oMdlTW1:GetValue("TW1_CODTFF")
		cCodTGX	:= oMdlTW1:GetValue("TW1_CODTGX")

		DbSelectArea("TFF")
		TFF->(DbSetOrder(1)) //TFF_FILIAL+TFF_COD
		TFF->(DbSeek(xFilial("TFF")+cCodTFF))
		oMdlTFF	:= FWLoadModel("TECA580E")	//Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
		oMdlTFF:SetOperation(MODEL_OPERATION_VIEW)
		oMdlTFF:Activate()

		oMdlTGX	:= oMdlTFF:GetModel("TGXDETAIL")

		// Verifica se existe na Gestão de Escalas a configuração para ALMOCISTA ou JANTISTA
		// Posicionar na linha da TGX
		If ! ( oMdlTGX:SeekLine({{"TGX_COD",cCodTGX}}) )
			cLogTGX	+= "- ("+cTitCodTGX+" = '"+cCodTGX+"')"+CRLF
			lRet		:= .F.
		EndIf

		// Verifica se existe agenda atendida ou com manutenção para o atendente com data posterior à atual
		For nInd2 := 1 to	Len(aArrAtend)
			cCodTec := aArrAtend[nInd2]
			If	!( At581GAgMA(cCodTFF, cCodTec, dData) )
				If	!( cCodTec $ cLogABB )
					cLogABB	+= "- ("+cTitCodTFF+" = '"+cCodTFF+"') "+cTitAtend+" = '"+cCodTec+"'-"+AllTrim(Posicione("AA1",1,xFilial("AA1")+cCodTec,"AA1_NOMTEC"))+CRLF
				EndIf
				lRet	:= .F.
			EndIf
		Next nInd2

	Next nInd1

	If	Len(aArrAtend) == 0
		cLogABB	+= "- " + STR0033 + CRLF	//"Não foram encontrados atendentes configurados para a execução deste procedimento."
		lRet		:= .F.
	EndIf

	//===========================================================================================================================
	// Inicia a efetivação da movimentação/remoção após a análise geral dos itens da rota "TW1" e da confirmação de que todos os
	// registros são válidos
	//===========================================================================================================================
	If	lRet

		aAgCodTec	:= {}
		aNoExcCTec	:= {}
		cCodTec	:= If(! Empty(cAtuAtend), cAtuAtend, cAtdMvRmv)
		aOldAlias2	:= (Alias())->(GetArea())
		cTmpAgenda	:= GetNextAlias()

		// Levantamento das agendas pendentes do atendente.
		For nInd1 := 1 to oMdlTW1:Length()	// Lê os itens da rota TW1

			oMdlTW1:GoLine(nInd1)

			cCodTFF		:= oMdlTW1:GetValue("TW1_CODTFF")
			BeginSql Alias cTmpAgenda
				SELECT ABB.R_E_C_N_O_ as RECABB
				  FROM %table:ABB% ABB
				       LEFT JOIN %table:ABQ% ABQ on %xFilial:ABQ% = ABQ.ABQ_FILIAL
				                                AND ABQ.%NotDel%
				                                AND %xFilial:ABB% = ABQ.ABQ_FILTFF
				                                AND ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM
				       LEFT JOIN %table:TFF% TFF on TFF.TFF_FILIAL = %xFilial:TFF%
				                                AND TFF.%NotDel%
				                                AND TFF.TFF_COD = %Exp:cCodTFF%
				                                AND TFF.TFF_COD = ABQ.ABQ_CODTFF
				 WHERE ABB.ABB_FILIAL = %xFilial:ABB%
				   AND ABB.%NotDel%
				   AND ABB.ABB_MANUT = '2'
				   AND ABB.ABB_ATENDE = '2'
				   AND ABB.ABB_CODTEC = %Exp:cCodTec%
				   AND ABB.ABB_DTINI >= %Exp:dData%
			EndSql

			While &(cTmpAgenda)->(! Eof())
				If	aScan(aAgCodTec, {|x| x == (cTmpAgenda)->RECABB}) == 0
					aAdd(aAgCodTec,(cTmpAgenda)->RECABB)
				EndIf
				&(cTmpAgenda)->(DbSkip())
			EndDo
			&(cTmpAgenda)->(DbCloseArea())

			BeginSql Alias cTmpAgenda
				SELECT ABB.R_E_C_N_O_ as RECABB
				  FROM %table:ABB% ABB
				       LEFT JOIN %table:ABQ% ABQ on %xFilial:ABQ% = ABQ.ABQ_FILIAL
				                                AND ABQ.%NotDel%
				                                AND %xFilial:ABB% = ABQ.ABQ_FILTFF
				                                AND ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM
				       LEFT JOIN %table:TFF% TFF on TFF.TFF_FILIAL = %xFilial:TFF%
				                                AND TFF.%NotDel%
				                                AND TFF.TFF_COD = %Exp:cCodTFF%
				                                AND TFF.TFF_COD = ABQ.ABQ_CODTFF
				 WHERE ABB.ABB_FILIAL = %xFilial:ABB%
				   AND ABB.%NotDel%
				   AND ( ABB.ABB_MANUT = '1' OR ABB.ABB_ATENDE = '1' )
				   AND ABB.ABB_CODTEC = %Exp:cCodTec%
				   AND ABB.ABB_DTINI <= %Exp:dData%
			EndSql

			If	&(cTmpAgenda)->(! Eof())
				aAdd(aNoExcCTec, {cCodTec, cCodTFF})
			EndIf

			&(cTmpAgenda)->(DbCloseArea())
			RestArea(aOldAlias2)
		Next nInd1

		BEGIN TRANSACTION

			DbSelectArea("TFF")
			// Le os itens da rota TW1
			For nInd1 := 1 to oMdlTW1:Length()

				oMdlTW1:GoLine(nInd1)

				cCodTFF	:= oMdlTW1:GetValue("TW1_CODTFF")
				cCodTGX	:= oMdlTW1:GetValue("TW1_CODTGX")
				nGrupo		:= oMdlTW1:GetValue("TW1_GRUPO")

				// Posiciona na TFF através da TW1 (TW1_CODTFF)
				DbSelectArea("TFF")
				TFF->(DbSetOrder(1)) //TFF_FILIAL+TFF_COD
				TFF->(DbSeek(xFilial("TFF")+oMdlTW1:GetValue("TW1_CODTFF")))
				oMdlTFF	:= FWLoadModel("TECA580E")	//Cria um objeto de Modelo de dados baseado no ModelDef do fonte informado
				oMdlTFF:SetOperation(MODEL_OPERATION_UPDATE)
				oMdlTFF:Activate()

				oMdlTGX	:= oMdlTFF:GetModel("TGXDETAIL")

				// Posiciona na linha da TGX
				oMdlTGX:SeekLine({{"TGX_COD",cCodTGX}})

				// Verificar regras de gravacao e ou alteracao
				// modelo Grid TGZ
				oMdlTGZ	:= oMdlTFF:GetModel("TGZDETAIL")

				lFoundTGZ	:= .F.
				lDelLine	:= .F.
				nDelLine	:= 0
				If	!( oMdlTGZ:IsEmpty() ) .AND. !( Empty(cCodTec) )
					lFoundTGZ := oMdlTGZ:SeekLine({ {"TGZ_ATEND",  cCodTec},;
					                                {"TGZ_DTFIM",  CtoD(Space(08))},;
					                                {"TGZ_GRUPO",  nGrupo},;
					                                {"TGZ_CODTW0", cRota} })
					If	lFoundTGZ	// Se encontrou o atendente atual sem data final de agendamento no Gestão de Escalas,
									// então verificará se deve ser atualizada a sua data final de alocação 
						If	aScan(aNoExcCTec, {|x| x[01] == cCodTec .AND. x[02] == cCodTFF}) > 0
							// Se o atendente possuir agenda com manutenção ou atendida, então o registro de cobertura
							// do atendente no Gestão de Escalas não será deletado, e sim finalizado.
							oMdlTGZ:SetValue("TGZ_DTFIM", DaySub(dData, 1))
						Else
							lDelLine	:= .T.
							nDelLine	:= oMdlTGZ:GetLine()
						EndIf
					EndIf
				EndIf

				If	cTpOper == "MV"	// Movimentar

					If	( oMdlTGZ:IsEmpty() ) .OR. !( lFoundTGZ )
						cItem		:= "00"
						For nInd2 := 1 to oMdlTGZ:Length()
							oMdlTGZ:GoLine(nInd2)
							cItem	:= If(!Empty(oMdlTGZ:GetValue("TGZ_ITEM")), oMdlTGZ:GetValue("TGZ_ITEM"), cItem)
						Next nInd2
						If	!( oMdlTGZ:IsEmpty() )
							oMdlTGZ:AddLine()
						EndIf
						oMdlTGZ:SetValue("TGZ_ITEM",   Soma1(cItem))
						oMdlTGZ:SetValue("TGZ_CODTW0", cRota)
						oMdlTGZ:SetValue("TGZ_DTINI",  dData)
						oMdlTGZ:SetValue("TGZ_GRUPO",  nGrupo)
						oMdlTGZ:SetValue("TGZ_CODTDX", cCodTGX)
						oMdlTGZ:SetValue("TGZ_ESCALA", oMdlTW1:GetValue("TW1_CODTDW"))
					EndIf
					oMdlTGZ:SetValue("TGZ_ATEND",  cAtdMvRmv)
					oMdlTGZ:SetValue("TGZ_HORINI", oMdlTW1:GetValue("TW1_HORINI"))
					oMdlTGZ:SetValue("TGZ_HORFIM", oMdlTW1:GetValue("TW1_HORFIM"))

				Else

					aDesalocar	:= {}
					For nInd2 := 1 to Len(aAgCodTec)

						ABB->(DbGoTo(aAgCodTec[nInd2]))

						nTotHrsTrb	:= SubtHoras(ABB->ABB_DTINI, ABB->ABB_HRINI, ABB->ABB_DTFIM, ABB->ABB_HRFIM)
						aCalAtd	:= { {	ABB->ABB_DTINI,;
											ABB->ABB_DTINI,;
											ABB->ABB_HRINI,;
											ABB->ABB_DTFIM,;
											ABB->ABB_HRFIM,;
											TxRtDiaSem(ABB->ABB_DTINI),;
											nTotHrsTrb,;
											Posicione("TFF", 1, xFilial("TFF")+cCodTFF, "TFF_SEQTRN") } }

						aAgenda	:= {aCalAtd, nTotHrsTrb, 1}

						aAdd(aDesalocar, {cCodTec,;
						                  "",;
						                  Posicione("AA1", 1, xFilial("AA1")+cAtuAtend, "AA1_CDFUNC"),;
						                  oMdlTGZ:GetValue("TGZ_TURNO"),;
						                  Posicione("TFF", 1, xFilial("TFF")+cCodTFF, "TFF_FUNCAO"),;
						                  Posicione("TFF", 1, xFilial("TFF")+cCodTFF, "TFF_CARGO"),;
						                  aAgenda[1],;
						                  aAgenda[2],;
						                  aAgenda[3]})

					Next nInd2

					//funcao At330GvDes - desalocar o atendente
					If !lAutomato//Tratativa para execução do robô
						MsgRun(STR0030,STR0031,{|| At330GvDes(aDesalocar)}) // "Removendo Agenda..." ### "Aguarde"
					Else
						At330GvDes(aDesalocar)
					EndIf
				EndIf
			
				If	lDelLine
					oMdlTGZ:GoLine(nDelLine)
					If	! ( lRet := oMdlTGZ:DeleteLine() )
						oMdlTFF:DeActivate()
						EXIT
					EndIf
				EndIf

				If ( lRet := ( oMdlTFF:VldData() .And. oMdlTFF:CommitData() ) )
					oMdlTFF:DeActivate()
				Else
					aErro	:= oMdlTFF:GetErrorMessage()
					Help( , , "At581Efet", , aErro[MODEL_MSGERR_MESSAGE], 1, 0 )
					EXIT
				EndIf
			Next nInd1

			If	lRet
				// Atualiza a agenda com o novo atendente na ABB
				If	cTpOper == "MV" // Movimentar
					For nInd2 := 1 to Len(aAgCodTec)
						ABB->(DbGoTo(aAgCodTec[nInd2]))
						ABB->(Reclock("ABB",.F.))
						ABB->ABB_CODTEC := cAtdMvRmv
						ABB->(MsUnlock())
					Next nInd2
				EndIf

				// Atualiza o atendente da TW0
				oMdlTW0:SetValue("TW0_ATEND", If( cTpOper == "MV", cAtdMvRmv, "" ))
				If ( lRet := ( oModel:VldData() .And. oModel:CommitData() ) )
					oModel:DeActivate()
				Else
					aErro	:= oModel:GetErrorMessage()
					Help( , , "At581Efet", , aErro[MODEL_MSGERR_MESSAGE], 1, 0 )
					DisarmTransaction()
				EndIf
			Else
				DisarmTransaction()
			EndIf

		END TRANSACTION

		If	lRet .And. !lAutomato
			MsgInfo(STR0026) //"Rota de cobertura atualizada com sucesso!"
		Else
			Help( , , "At581Efet", , STR0027, 1, 0,,,,,,{STR0036})	// "Durante a execução deste procedimento foram encontradas situações que impedem a sua efetivação." ## "Corrija as inconsistências para efetivar o processamento desejado."	
		EndIf
	Else
		If	!Empty(cLogTGX) .And. !lAutomato
			cMsgShwLog		+= STR0020 + ":" + CRLF + cLogTGX + CRLF + CRLF	// "Não existe item relacionado na configuração da escala de cobertura"
		EndIf
		
		If	!Empty(cLogABB) .And. !lAutomato
			cMsgShwLog		+= STR0019 + CRLF + cLogABB + CRLF + CRLF // "Foi encontrada uma ou mais agendas atendidas ou com manutenção realizada numa data posterior a este processamento da rota de cobertura:"
		EndIf
		
		If !lAutomato
			cMsgShwLog	:=	If(!(Empty(cMsgShwLog)), STR0034 + CRLF + CRLF + cMsgShwLog, "")	// "Inconsistências"
		EndIf
		
		If	!Empty(cMsgShwLog) .And. !lAutomato
			AtShowLog(cMsgShwLog /*<cMemoLog>*/, STR0001 /*<cTitle>*/, /*<lVScroll>*/, /*<lHScroll>*/, .T. /*<lWrdWrap>*/)	//"Rota de Cobertura"
			Help( , , "At581Efet", , STR0035, 1, 0,,,,,,{STR0036})	//	"Não é permitido movimentar ou remover uma rota de cobertura que possua inconsistências." ## "Corrija as inconsistências para efetivar o processamento desejado."
		EndIf
	EndIf
EndIf

RestArea(aOldAlias)
Return	lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At581GAgMA
@description	Verifica se existe agenda posterior com manutenção ou atendida para o atendente...
@sample		At581GAgMA(cCodTFF, cCodTec, dData)
@param			cExp1 - Código RH
@param			cExp2 - Código do Atendente
@param			dExp3 - Data de efetivação do atendente na Rota de Cobertura
@return		lExp1 - .T.=Atendente não possui agenda posterior com manutenção ou atendida // .F.=Atendente possui agenda posterior com manutenção ou atendida
@author		Serviços
@since			13/06/2016
@version		P12
/*/
//------------------------------------------------------------------------------
Static Function At581GAgMA(cCodTFF, cCodTec, dData)

Local	aOldAlias	:= (Alias())->(GetArea())
Local	cTmpAgenda	:= ""
Local	lRet		:= .T.

//Verifica se existe agenda posterior atendida ou com manutenção para o atendente...
cTmpAgenda	:= GetNextAlias()
BeginSql Alias cTmpAgenda
	SELECT count(*) as REGABB
	  FROM %table:ABB% ABB
	       LEFT JOIN %table:ABQ% ABQ on %xFilial:ABQ% = ABQ.ABQ_FILIAL
	                                AND ABQ.%NotDel%
	                                AND %xFilial:ABB% = ABQ.ABQ_FILTFF
	                                AND ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM
	       LEFT JOIN %table:TFF% TFF on TFF.TFF_FILIAL = %xFilial:TFF%
	                                AND TFF.%NotDel%
	                                AND TFF.TFF_COD = %Exp:cCodTFF%
	                                AND TFF.TFF_COD = ABQ.ABQ_CODTFF
	 WHERE ABB.ABB_FILIAL = %xFilial:ABB%
	   AND ABB.%NotDel%
	   AND ( ABB.ABB_MANUT = '1' OR ABB.ABB_ATENDE = '1' )
	   AND ABB.ABB_CODTEC = %Exp:cCodTec%
	   AND ABB.ABB_DTINI >= %Exp:dData%
EndSql

lRet	:= ( (cTmpAgenda)->REGABB == 0 )	//Foi encontrada uma ou mais agendas posterior(es) atendida(s) ou com manutenção para o atendente

&(cTmpAgenda)->(DbCloseArea())
RestArea(aOldAlias)
Return	lRet
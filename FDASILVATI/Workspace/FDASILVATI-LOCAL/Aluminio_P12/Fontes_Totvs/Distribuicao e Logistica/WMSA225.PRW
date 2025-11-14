#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "WMSA225.CH"

#DEFINE WMSA22501 "WMSA22501"
#DEFINE WMSA22502 "WMSA22502"
#DEFINE WMSA22503 "WMSA22503"
#DEFINE WMSA22504 "WMSA22504"
#DEFINE WMSA22505 "WMSA22505"
#DEFINE WMSA22506 "WMSA22506"
#DEFINE WMSA22507 "WMSA22507"
#DEFINE WMSA22508 "WMSA22508"
#DEFINE WMSA22509 "WMSA22509"
#DEFINE WMSA22510 "WMSA22510"
#DEFINE WMSA22111 "WMSA22111"
#DEFINE WMSA22112 "WMSA22112"
#DEFINE WMSA22113 "WMSA22113"
#DEFINE WMSA22514 "WMSA22514"
#DEFINE WMSA22515 "WMSA22515"

//-------------------------------------
/*/{Protheus.doc} WMSA225
Tranferencia entre endereços e entre armazéns
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------
Function WMSA225()
Local oBrw
Private nOperation := 0
	oBrw := FWMBrowse():New()
	oBrw:SetAlias("DCF")
	oBrw:SetDescription(STR0001) // Tranferência WMS
	oBrw:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='1'","GREEN" ,STR0002) // O.S. Não Executada
	oBrw:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='2'","YELLOW",STR0003) // O.S. Interrompida
	oBrw:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='3'","RED"   ,STR0004) // O.S. Executada
	oBrw:AddLegend("Empty(DCF_SERVIC)"                     ,"BLACK" ,STR0005) // O.S. Sem Serviço
	oBrw:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='0'","WHITE" ,STR0006) // O.S. Cancelada
	oBrw:SetFilterDeafult("@ DCF_ORIGEM = 'DCF' OR (DCF_ORIGEM = 'DH1' AND DCF_LOCAL <> DCF_LOCDES)")
	oBrw:Activate()
Return

//-------------------------------------
/*/{Protheus.doc} MenuDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------
Static Function MenuDef()
Private aRotina := {}
	ADD OPTION aRotina TITLE STR0007 ACTION 'PesqBrw'       OPERATION 1 ACCESS 0 // Pesquisar
	ADD OPTION aRotina TITLE STR0008 ACTION 'WMSA225MEN(2)' OPERATION 1 ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0009 ACTION 'WMSA225MEN(3)' OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina TITLE STR0011 ACTION 'WMSA225MEN(4)' OPERATION 4 ACCESS 0 // Excluir
Return aRotina
//-------------------------------------
/*/{Protheus.doc} ModelDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------
Static Function ModelDef()
Local oModel
Local oStrDCF    := FWFormStruct(1,'DCF')
Local oStructTab := FWFormModelStruct():New()
Local aColsSx3   := {}  

	
	oModel := MPFormModel():New('WMSA225',,{|oModel| ValidModel(oModel) },{|oModel| CommitMdl(oModel) })
	oModel:AddFields('DCFMASTER',,oStrDCF)
	oModel:SetDescription(STR0001) // Tranferência WMS
	oModel:GetModel('DCFMASTER'):SetDescription(STR0001) // Tranferência WMS

	oStrDCF:SetProperty('*' ,MODEL_FIELD_OBRIGAT,.F.)
	If nOperation == MODEL_OPERATION_INSERT
		oStrDCF:SetProperty('DCF_DOCTO',MODEL_FIELD_INIT,{|| GetSX8Num('DCF','DCF_DOCTO') })
	
		// Monta Struct
		oStructTab:AddTable('MULTDCF', {'CODPRO'},'Mult. DCF')
		oStructTab:AddIndex(1,'1','CODPRO',STR0023,'','',.T.) // Produto

		buscarSX3("B1_COD",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0012,'CODPRO' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.F.},Nil,.F.,,.F.,.F.,.F.) // cTitulo ,cTooltip,cIdField,cTipo,nTamanho,nDecimal,bValid,bWhen,aValues,lObrigat,bInit,lKey,lNoUpd,lVirtual,cValid // Código do Produto 
		buscarSX3("DCF_QUANT",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0013,'QUANT'  ,'N',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Quantidade
		buscarSX3("B5_SERVINT",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0014,'SERVINT','C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Serviço de Transferência
		buscarSX3("DCF_LOCDES",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0015,'LOCDES' ,'C',aColsSX3[3],aColsSX3[4],{|A,B,C,D,E| SeekLocal(A,B,C,D,E) },{||.T.},Nil,.F.,,.F.,.T.,.F.) // Armazém Destino
		buscarSX3("DCF_ENDDES",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0016,'ENDDES' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Endereço Destino
		
		buscarSX3("D14_LOCAL",,aColsSX3)
		oStructTab:AddField(aColsSX3[1],STR0017,'LOCAL'  ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Armazém Origem
		buscarSX3("D14_ENDER",,aColsSX3)                                                                                   
		oStructTab:AddField(aColsSX3[1],STR0016,'ENDER'  ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Endereço Destino
		buscarSX3("D14_LOTECTL",,aColsSX3)                                                                                 
		oStructTab:AddField(aColsSX3[1],STR0019,'LOTECTL','C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Lote
		buscarSX3("D14_NUMLOTE",,aColsSX3)                                                                                 
		oStructTab:AddField(aColsSX3[1],STR0020,'NUMLOTE','C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Sub-Lote
		                                                                                                                   
		buscarSX3("D14_PRDORI",,aColsSX3)                                                                                  
		oStructTab:AddField(aColsSX3[1],STR0021,'PRDORI' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Produto Origem
		buscarSX3("D14_NUMSER",,aColsSX3)                                                                                  
		oStructTab:AddField(aColsSX3[1],STR0022,'NUMSER' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.T.,.F.) // Número de Serie
	
		oModel:AddGrid('MULTDCF','DCFMASTER',oStructTab)
		oModel:GetModel('MULTDCF'):SetOnlyQuery(.T.)
		oModel:GetModel('MULTDCF'):SetOptional(.T.)
		oModel:GetModel('MULTDCF'):SetNoInsertLine(.T.)
		oModel:GetModel('MULTDCF'):SetNoDeleteLine(.T.)
	EndIf
	oModel:SetActivate({|oModel| ActiveModel(oModel) } )
Return oModel
//-------------------------------------
/*/{Protheus.doc} ViewDef
(long_description)
@author felipe.m
@since 11/12/2014
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
//-------------------------------------
Static Function ViewDef()
Local nOper := 0
Local nI := 1
Local oModel  :=  ModelDef()
Local oStrDCF := FWFormStruct(2,'DCF')
Local oStructTab := FWFormViewStruct():New()
Local oView
Local aColsSX3 := {}
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	If nOperation == MODEL_OPERATION_INSERT
		buscarSX3("B1_COD",,aColsSX3)
		oStructTab:AddField('CODPRO' ,'01',aColsSX3[1],STR0012,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Código do Produto
		buscarSX3("DCF_QUANT",,aColsSX3)
		oStructTab:AddField('QUANT'  ,'02',aColsSX3[1],STR0013,Nil,'GET',aColsSX3[2],Nil,Nil  ,.T.,Nil,Nil,Nil,Nil,Nil,.F.) // Quantidade
		buscarSX3("B5_SERVINT",,aColsSX3)                                                                                      
		oStructTab:AddField('SERVINT','03',aColsSX3[1],STR0014,Nil,'GET',aColsSX3[2],Nil,"DC5",.T.,Nil,Nil,Nil,Nil,Nil,.F.) // Serviço de Transferência
		buscarSX3("DCF_LOCDES",,aColsSX3)                                                                                      
		oStructTab:AddField('LOCDES' ,'04',aColsSX3[1],STR0015,Nil,'GET',aColsSX3[2],Nil,"NNR",.T.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Armazém Destino
		buscarSX3("DCF_ENDDES",,aColsSX3)                                                                                                                                                                                                                                                                          // 
		oStructTab:AddField('ENDDES' ,'05',aColsSX3[1],STR0016,Nil,'GET',aColsSX3[2],Nil,"SBE",.T.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Endereço Destino
		                                                                                                                                                                                                                                                                                                           // 
		buscarSX3("D14_LOCAL",,aColsSX3)                                                                                                                                                                                                                                                                           // 
		oStructTab:AddField('LOCAL'  ,'06',aColsSX3[1],STR0017,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Armazém Origem
		buscarSX3("D14_ENDER",,aColsSX3)                                                                                                                                                                                                                                                                           // 
		oStructTab:AddField('ENDER'  ,'07',aColsSX3[1],STR0018,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Endereço Origem
		buscarSX3("D14_LOTECTL",,aColsSX3)                                                                                                                                                                                                                                                                         // 
		oStructTab:AddField('LOTECTL','08',aColsSX3[1],STR0019,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Lote
		buscarSX3("D14_NUMLOTE",,aColsSX3)                                                                                                                                                                                                                                                                         // 
		oStructTab:AddField('NUMLOTE','09',aColsSX3[1],STR0020,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Sub-Lote
		
		buscarSX3("D14_PRDORI",,aColsSX3)
		oStructTab:AddField('PRDORI' ,'10',aColsSX3[1],STR0021,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted // Produto Origem
		buscarSX3("D14_NUMSER",,aColsSX3)
		oStructTab:AddField('NUMSER' ,'11',aColsSX3[1],STR0022,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.F.) // cIdField,cOrdem,cTitulo,cDescric,aHelp,cType,cPicture,bPictVar,cLookUp,lCanChange,cFolder,cGroup,aComboValues,nMaxLenCombo,cIniBrow,lVirtual,cPictVar,lInsertLine,nWidth,lIsDeleted ##"Número de Serie"
		
		For nI := 1 To Len(oStrDCF:aFields)
			If nI > Len(oStrDCF:aFields)
				Exit
			EndIf
			// Campos que podem aparecer em tela
			If oStrDCF:aFields[nI][1] $ "DCF_DOCTO/DCF_ORIGEM/DCF_DATA"
				Loop
			EndIf
			
			oStrDCF:RemoveField(oStrDCF:aFields[nI][1])
			nI--
		Next nI 
	EndIf
	
	oStrDCF:SetProperty('*' ,MVC_VIEW_ORDEM,'99')
	oStrDCF:SetProperty('DCF_DOCTO' ,MVC_VIEW_ORDEM,'01')
	oStrDCF:SetProperty('DCF_ORIGEM',MVC_VIEW_ORDEM,'02')
	oStrDCF:SetProperty('DCF_DATA'  ,MVC_VIEW_ORDEM,'03')
	
	If nOperation == MODEL_OPERATION_INSERT
		oStrDCF:SetProperty('DCF_DOCTO' ,MVC_VIEW_CANCHANGE,.F.)
		oStrDCF:SetProperty('DCF_ORIGEM',MVC_VIEW_CANCHANGE,.F.)
		oStrDCF:SetProperty('DCF_DATA'  ,MVC_VIEW_CANCHANGE,.F.)
	ElseIf nOperation == MODEL_OPERATION_UPDATE
		oStrDCF:SetProperty('*' ,MVC_VIEW_CANCHANGE,.F.)  
	EndIf
	
	oView:AddField('DCFFORM',oStrDCF,'DCFMASTER')

	If nOperation == MODEL_OPERATION_INSERT
		oView:AddOtherObject('DCFPRODS',{|oPainel| MarkProds(oPainel,oModel,oView) })
		oView:AddGrid('MULTDCF',oStructTab,'MULTDCF')
		oView:EnableTitleView('MULTDCF', STR0024) // Produtos Selecionados
		
		oView:CreateHorizontalBox('DCF_DADOS',10)
		oView:CreateHorizontalBox('ITENS_DADOS',45)
		oView:CreateHorizontalBox('TRANSF_DADOS',45)
		
		oView:SetOwnerView('DCFFORM','DCF_DADOS')
		oView:SetOwnerView('DCFPRODS','ITENS_DADOS')
		oView:SetOwnerView('MULTDCF','TRANSF_DADOS')
	Else
		oView:CreateHorizontalBox('DCFFIELDS',100)
		oView:SetOwnerView('DCFFORM','DCFFIELDS')
	EndIf
Return oView

Function WMSA225MEN(nPos)
Local lRet      := .T.
Local aRotina   := MenuDef()
Local cQuery    := ""
Local cAliasDC5 := ""
	
	nOperation := aRotina[nPos][4]
	
	If nOperation == MODEL_OPERATION_INSERT
		lRet := Pergunte("WMSA225",.T.)
	EndIf
	
	If lRet .And. (nOperation == MODEL_OPERATION_UPDATE )
		If DCF->DCF_STSERV != '1'
			WmsMessage(STR0025,WMSA22506) // Serviço não pode ser excluído!
			lRet := .F.
		ElseIf !Empty(DCF->DCF_IDORI)
			cQuery := "SELECT DC5.DC5_SERVIC"
			cQuery +=  " FROM "+RETSQLNAME("DC5")+" DC5"
			cQuery += " WHERE DC5.DC5_FILIAL = '"+xFilial("DC5")+"'"
			cQuery +=   " AND DC5.DC5_SERVIC = '"+DCF->DCF_SERVIC+"'"
			cQuery +=   " AND DC5.DC5_OPERAC <> '5'"
			cQuery +=   " AND DC5.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDC5 := GetNextAlias()
			DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasDC5,.F.,.T.)
			If (cAliasDC5)->(!Eof())
				WmsMessage(STR0025,WMSA22515) // Serviço não pode ser excluído!
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
Return Iif(lRet,FWExecView(aRotina[nPos][1],"WMSA225",aRotina[nPos][4],,{ || .T. },{ || .T. },0,,{ || .T. },,, ),.F.)

Static Function RetFiltro()
Local cFiltro := ""
	cFiltro := "D14_LOCAL  >= '"+MV_PAR01+"' AND D14_LOCAL  <= '"+MV_PAR02+"' AND "
	cFiltro += "D14_PRODUT >= '"+MV_PAR03+"' AND D14_PRODUT <= '"+MV_PAR04+"' AND "
	cFiltro += "D14_ENDER  >= '"+MV_PAR05+"' AND D14_ENDER  <= '"+MV_PAR06+"' AND "
	cFiltro += "(D14_QTDEST - (D14_QTDSPR+D14_QTDEMP+D14_QTDBLQ)) > 0"
Return cFiltro

Static Function ValidModel(oModel)
Local aAreaAnt   := GetArea()
local lRet       := .T.
Local nI         := 0
Local oModelDCF  := oModel:GetModel('DCFMASTER')
Local oModelMDCF := oModel:GetModel('MULTDCF')
Local oServTare
Local oMovimento := WMSBCCTransferencia():New()

	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		
		// O modelo principal precisa sofrer alguma alteração.
		oModelDCF:LoadValue("DCF_SERVIC",oModelMDCF:GetValue('SERVINT',1))
		
		For nI := 1 To oModelMDCF:Length()
			oModelMDCF:GoLine(nI)
			
			If oModelMDCF:IsDeleted(nI)
				Loop
			EndIf
			
			If oModelMDCF:GetValue('QUANT',nI) <= 0
				WmsMessagem(WmsFmtMsg(STR0026,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22501,5/*MSG_HELP*/) // Informe quantidade maior que zero para o produto [VAR01].
				lRet := .F.
				Exit
			EndIf
			
			If Empty(oModelMDCF:GetValue('SERVINT',nI))
				WmsMessagem(WmsFmtMsg(STR0027,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22502,5/*MSG_HELP*/) // É obrigatório informar um serviço de transferência para o produto [VAR01].
				lRet := .F.
				Exit
			EndIf
				
			oServTare := WMSDTCServicoTarefa():New()
			oServTare:SetServico( oModelMDCF:GetValue('SERVINT',nI) )
			If oServTare:LoadData()
				If !oServTare:ChkTransf()
					WmsMessagem(WmsFmtMsg(STR0028,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22503,5/*MSG_HELP*/) // Serviço informado deve ser de transferência para o produto [VAR01].
					lRet := .F.
					Exit
				EndIf
			Else
				WmsMessagem(WmsFmtMsg(STR0029,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22505,5/*MSG_HELP*/) // Serviço informado para o produto [VAR01] não existe no cadastro DC5 (Serviço x Tarefa).
				lRet := .F.
				Exit
			EndIf
					
			If Empty(oModelMDCF:GetValue('LOCDES',nI))
				WmsMessagem(WmsFmtMsg(STR0030,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22507,5/*MSG_HELP*/) // É obrigatório informar o armazém destino para o produto [VAR01].
				lRet := .F.
				Exit
			Else
				If Empty( Posicione("NNR",1,xFilial("NNR")+oModelMDCF:GetValue('LOCDES',nI),"NNR_CODIGO") )
					WmsMessagem(WmsFmtMsg(STR0031,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22508,5/*MSG_HELP*/) // Armazém destino informado para o produto [VAR01] não existe no cadastro NNR (Locais de Estoque).
					lRet := .F.
					Exit
				EndIf
			EndIf
			
			If oModelMDCF:GetValue('CODPRO',nI) != oModelMDCF:GetValue('PRDORI',nI)
				If oModelMDCF:GetValue('LOCDES',nI) != oModelMDCF:GetValue('LOCAL',nI)
					WmsMessagem(WmsFmtMsg(STR0037,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22514,5/*MSG_HELP*/,,,STR0038) //"Não é permitido tranferir o produto [VAR01] entre armazéns diferentes, pois possui estrutura."###"Realize a desmontagem do produto com estrutura (WMSA510)."
					lRet := .F.
					Exit
				EndIf
			EndIf
			
			If oModelMDCF:GetValue("LOCAL",nI) != oModelMDCF:GetValue("LOCDES",nI)
				If Empty(oModelMDCF:GetValue('ENDDES',nI))
					WmsMessagem(WmsFmtMsg(STR0032,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22509,5/*MSG_HELP*/) // É obrigatório informar o endereço destino para o produto [VAR01].
					lRet := .F.
					Exit
				Else
					If Empty( Posicione("SBE",1,xFilial("SBE")+oModelMDCF:GetValue('LOCDES',nI)+oModelMDCF:GetValue('ENDDES',nI),"BE_LOCALIZ") )
						WmsMessagem(WmsFmtMsg(STR0033,{{"[VAR01]",oModelMDCF:GetValue('CODPRO',nI)}}),WMSA22510,5/*MSG_HELP*/) // Endereço destino informado para o produto [VAR01] não existe no cadastro SBE (Endereços).
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf		
			// Verifica saldo para transferência
			oMovimento:oMovPrdLot:SetArmazem(oModelMDCF:GetValue('LOCAL',nI))
			oMovimento:oMovPrdLot:SetPrdOri(oModelMDCF:GetValue('PRDORI',nI))
			oMovimento:oMovPrdLot:SetProduto(oModelMDCF:GetValue('CODPRO',nI))
			oMovimento:oMovPrdLot:SetLoteCtl(oModelMDCF:GetValue('LOTECTL',nI))
			oMovimento:oMovPrdLot:SetNumLote(oModelMDCF:GetValue('NUMLOTE',nI))
			oMovimento:oMovPrdLot:SetNumSer("")
			oMovimento:oMovPrdLot:LoadData()
			// Dados Endereço
			oMovimento:oMovEndOri:SetArmazem(oModelMDCF:GetValue('LOCAL',nI))
			oMovimento:oMovEndOri:SetEnder(oModelMDCF:GetValue('ENDER',nI))
			oMovimento:oMovEndDes:SetArmazem(oModelMDCF:GetValue('LOCDES',nI))
			oMovimento:oMovEndDes:SetEnder(oModelMDCF:GetValue('ENDDES',nI))
			oMovimento:SetQuant(oModelMDCF:GetValue('QUANT',nI))
			If !oMovimento:ChkEndOri()
				WmsMessagem(oMovimento:GetErro(),WMSA22113,5/*MSG_HELP*/)
				lRet := .F.
				Exit
			EndIf
			If !Empty(oMovimento:oMovEndDes:GetEnder())
				If !oMovimento:ChkEndDes()
					WmsMessagem(oMovimento:GetErro(),WMSA22113,5/*MSG_HELP*/)
					lRet := .F.
					Exit
				EndIf
			EndIf
		Next nI		
		If Empty(oModelMDCF:GetValue('CODPRO',1))
			lRet := .F.
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet

Static Function CommitMdl(oModel)
Local lRet      := .T.
Local oModelDCF := oModel:GetModel('DCFMASTER')
Local oModelMDCF:= oModel:GetModel('MULTDCF')
Local oRegraConv:= Nil
Local oOrdServ  := Nil
Local oOrdSerExe:= Nil
Local oFuncao   := Nil
Local aItenDH1  := {{}}
Local nI        := 0 
Local nX        := 0
Local cNumSeq   := ""
	
	If oModel:GetOperation() == MODEL_OPERATION_INSERT
		oRegraConv := WMSBCCRegraConvocacao():New()
		oOrdServ   := WMSDTCOrdemServicoCreate():New()
		oOrdSerExe := WMSDTCOrdemServicoExecute():New()
		SB1->(dbSetOrder(1))
		For nI := 1 To oModelMDCF:Length()
			
			If oModelMDCF:IsDeleted(nI)
				Loop
			EndIf
			// Criação do serviço com origem DCF quando o armazém destino é o mesmo
			If oModelMDCF:GetValue('LOCAL',nI) == oModelMDCF:GetValue('LOCDES',nI)
				
				oOrdServ:oServico:SetServico(oModelMDCF:GetValue('SERVINT',nI))
				oOrdServ:oServico:LoadData()
			
				oOrdServ:SetArrLib(oRegraConv:GetArrLib())
				// Atribui servico
				oOrdServ:oServico:SetServico(oModelMDCF:GetValue('SERVINT',nI))
				// Atribui produto/Lote/Sublote
				oOrdServ:oProdLote:SetArmazem(oModelMDCF:GetValue('LOCAL',nI))
				oOrdServ:oProdLote:SetProduto(oModelMDCF:GetValue('CODPRO',nI))
				oOrdServ:oProdLote:SetPrdOri(oModelMDCF:GetValue('PRDORI',nI))
				oOrdServ:oProdLote:SetLoteCtl(oModelMDCF:GetValue('LOTECTL',nI))
				oOrdServ:oProdLote:SetNumLote(oModelMDCF:GetValue('NUMLOTE',nI))
				oOrdServ:oProdLote:SetNumSer("")
				// Atribui endereco origem
				oOrdServ:oOrdEndOri:SetArmazem(oModelMDCF:GetValue('LOCAL',nI))
				oOrdServ:oOrdEndOri:SetEnder(oModelMDCF:GetValue('ENDER',nI))
				// Atribui endereco destino
				oOrdServ:oOrdEndDes:SetArmazem(oModelMDCF:GetValue('LOCDES',nI))
				oOrdServ:oOrdEndDes:SetEnder(oModelMDCF:GetValue('ENDDES',nI))
				// Atribui quantidade
				oOrdServ:SetQuant(oModelMDCF:GetValue('QUANT',nI))
				oOrdServ:SetOrigem(oModelDCF:GetValue("DCF_ORIGEM"))
				oOrdServ:SetDocto(oModelDCF:GetValue("DCF_DOCTO"))
				If !Empty(oOrdServ:oOrdEndDes:GetEnder()) 
					oFuncao := WMSBCCTransferencia():New()
					// Endereco Origem
					oFuncao:oMovEndOri:SetArmazem(oOrdServ:oOrdEndOri:GetArmazem())
					oFuncao:oMovEndOri:SetEnder(oOrdServ:oOrdEndOri:GetEnder())
					// Endereco Destino
					oFuncao:oMovEndDes:SetArmazem(oOrdServ:oOrdEndDes:GetArmazem())
					oFuncao:oMovEndDes:SetEnder(oOrdServ:oOrdEndDes:GetEnder())
				Else
					oFuncao := WMSBCCEnderecamento():New()
					// Endereco Origem
					oFuncao:oMovEndOri:SetArmazem(oOrdServ:oOrdEndOri:GetArmazem())
					oFuncao:oMovEndOri:SetEnder(oOrdServ:oOrdEndOri:GetEnder())
					// Endereco Destino
					oFuncao:oMovEndDes:SetArmazem(oOrdServ:oOrdEndDes:GetArmazem())
				EndIf			
				// Produto/Lote
				oFuncao:oMovPrdLot:SetArmazem(oOrdServ:oProdLote:GetArmazem())
				oFuncao:oMovPrdLot:SetPrdOri(oOrdServ:oProdLote:GetPrdOri())
				oFuncao:oMovPrdLot:SetProduto(oOrdServ:oProdLote:GetProduto())
				oFuncao:oMovPrdLot:SetLoteCtl(oOrdServ:oProdLote:GetLoteCtl())
				oFuncao:oMovPrdLot:SetNumLote(oOrdServ:oProdLote:GetNumLote())
				oFuncao:oMovPrdLot:SetNumSer(oOrdServ:oProdLote:GetNumSer())
				oFuncao:oMovPrdLot:LoadData()
				oFuncao:oMovServic:SetServico(oOrdServ:oServico:GetServico())
				oFuncao:oOrdServ:SetDocto(oOrdServ:GetDocto())
				oFuncao:oMovPrdLot:SetPrdOri(oOrdServ:oProdLote:GetPrdOri())
				oFuncao:SetQuant(oModelMDCF:GetValue('QUANT',nI))
				If !oFuncao:ChkEndOri()
					oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", oFuncao:GetErro(), "", "", "")
					lRet := .F.
					Exit
				EndIf
				If lRet .And. !Empty(oOrdServ:oOrdEndDes:GetEnder())
					If !oFuncao:ChkEndDes()
						oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", oFuncao:GetErro(), "", "", "")
						lRet := .F.
						Exit
					EndIf				
				EndIf
				If lRet
					If !oOrdServ:CreateDCF()
						lRet := .F.
						Exit
					EndIf
				EndIf
			Else
				// Criação do serviço com origem DH1 quando o armazém é diferente
				cNumSeq := ProxNum()
				For nX:= 1 to 2
					// Gerar a movimentacao de REQUISICAO = 1 / DEVOLUCAO = 2
					aAdd(aItenDH1[Len(aItenDH1)],xFilial("SD3"))                                        //-- D3_FILIAL
					aAdd(aItenDH1[Len(aItenDH1)],IIf(nX == 1,"999","499") )                             //-- D3_TM
					aAdd(aItenDH1[Len(aItenDH1)],dDataBase)                                             //-- D3_EMISSAO
					aAdd(aItenDH1[Len(aItenDH1)],cNumSeq)                                               //-- D3_NUMSEQ
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue("CODPRO",nI))                      //-- D3_COD
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue("LOTECTL",nI))                     //-- D3_LOTECTL
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue(IIf(nX == 1,"LOCAL","LOCDES"),nI)) //-- D3_LOCAL
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue(IIf(nX == 1,"ENDER","ENDDES"),nI)) //-- D3_LOCALIZ
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue('QUANT',nI))                       //-- D3_Quant
					aAdd(aItenDH1[Len(aItenDH1)],ConvUm(oModelMDCF:GetValue("CODPRO",nI),oModelMDCF:GetValue('QUANT',nI),0,2)) //-- D3_QTSEGUM
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_TRT
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_PROJPMS
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_TASKPMS
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_CLVL
					aAdd(aItenDH1[Len(aItenDH1)],oModelMDCF:GetValue('SERVINT',nI)) //-- D3_SERVIC
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_CC
					
					SB1->(dbSeek(xFilial("SB1")+oModelMDCF:GetValue("CODPRO",nI)))
					aAdd(aItenDH1[Len(aItenDH1)],SB1->B1_CONTA)                     //-- D3_CONTA
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_ITEMCTA
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_STATUS
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_OP
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_NUMSA
					aAdd(aItenDH1[Len(aItenDH1)],"")                                //-- D3_ITEMSA
					aAdd(aItenDH1[Len(aItenDH1)],oModelDCF:GetValue("DCF_DOCTO"))   //-- D3_DOC
					aAdd(aItenDH1[Len(aItenDH1)],IIf(nX == 1,"RE4","DE4"))          //-- D3_CF
					aAdd(aItenDH1[Len(aItenDH1)],IIf(Rastro(oModelMDCF:GetValue("CODPRO",nI),'S'),oModelMDCF:GetValue('NUMLOTE',nI),CriaVar('D3_NUMLOTE'))) //-- D3_NUMLOTE
					aAdd(aItenDH1[Len(aItenDH1)],CriaVar('D3_NUMSERI'))             //-- D3_NUMSERI
					// Funcao que grava a DH1 gera servico WMS e efetua a movimentacoao de lote
					EspDH1Wms(aItenDH1,"MATA261",oModelMDCF:GetValue('ENDDES',nI),IIf(nX == 1,"2","1"),oOrdServ)
					aDel(aItenDH1[1],1)
					aSize(aItenDH1[1],1)
					aItenDH1[1] := {}
				Next nX
			EndIf
		Next nI
		If lRet
			// Verifica as Ordens de servico geradas para execução automatica
			If Len(oOrdServ:aLibDCF) > 0
				For nX := 1 To Len(oOrdServ:aLibDCF)
					oOrdSerExe:SetIdDCF(oOrdServ:aLibDCF[nX])
					If oOrdSerExe:LoadData()
						oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
						oOrdSerExe:ExecuteDCF()
					EndIf
				Next nX
			EndIf
			If !Empty(oRegraConv:GetArrLib())
				oRegraConv:LawExecute()
			EndIf
			// Aviso
			oOrdServ:ShowWarnig()
		EndIf
	ElseIf oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oOrdServ := WMSDTCOrdemServicoDelete():New()
		If oOrdServ:GoToDCF(DCF->(Recno()))
			If oOrdServ:CanDelete()
				oOrdServ:DeleteDCF()
			Else
				lRet := .F.
			EndIf
		Else
			lRet := .F.
		EndIf
		If !lRet
			oModel:GetModel():SetErrorMessage( , , oModel:GetId() , "", "", oOrdServ:GetErro(), "", "", "")
		EndIf
	EndIf
	// Confirmação do número sequencial do documento DCF (GetSX8Num('DCF','DCF_DOCTO')).
	If lRet .And. __lSX8
		ConfirmSX8()
	EndIf
Return lRet

Static Function MarkProds(oPainel,oModel,oView)
Local aAreaAnt := GetArea()
Local oMarkBrw
Local lMarcar  := .F.
Local aColsSX3 := {}
	
	oMarkBrw := FWMarkBrowse():New()
	oMarkBrw:SetDescription(STR0036) // Saldo por endereço WMS
	oMarkBrw:SetOwner(oPainel)
	oMarkBrw:SetAlias("D14")
	oMarkBrw:oBrowse:SetDBFFilter(.T.) 
	oMarkBrw:oBrowse:SetUseFilter(.T.)
	oMarkBrw:oBrowse:SetFixedBrowse(.T.)
	oMarkBrw:oBrowse:SetFilterDefault("@ "+RetFiltro())
	oMarkBrw:SetFieldMark('D14_OK')
	oMarkBrw:bAllMark := { || SetMarkAll(oMarkBrw:Mark(),lMarcar := !lMarcar,oMarkBrw,oModel ), oMarkBrw:Refresh(.T.),oView:Refresh()  }
	oMarkBrw:SetAfterMark({|| SetAfter(oMarkBrw,oModel), oView:Refresh() })
	oMarkBrw:SetMenuDef('')
	oMarkBrw:Activate()
	
	RestArea(aAreaAnt)
Return 

Static Function SetMarkAll(cMarca,lMarcar,oMarkBrw,oModel)
Local aAreaTable := D14->(GetArea())
	D14->(dbSetOrder(1))
	D14->(dbGoTop() )
	While !D14->(Eof())
		RecLock( "D14", .F. )
		D14->D14_OK := IIf( lMarcar, cMarca, '  ' )
		SetAfter(oMarkBrw,oModel)
		MsUnLock()		
		D14->(dbSkip())
	EndDo	
	RestArea( aAreaTable )
Return .T.

Static Function SetAfter(oMarkBrw,oModel)
Local aAreaAnt := GetArea()
Local nI := 0
Local aMultDcf := {}

	oModel:GetModel('MULTDCF'):SetNoInsertLine(.F.)
	oModel:GetModel('MULTDCF'):SetNoDeleteLine(.F.)	
	If oMarkBrw:IsMark()
		If !oModel:GetModel('MULTDCF'):SeekLine( { {"LOCAL",D14->D14_LOCAL},{"ENDER",D14->D14_ENDER},{"PRDORI",D14->D14_PRDORI},{"CODPRO",D14->D14_PRODUT},{"LOTECTL",D14->D14_LOTECT},{"NUMLOTE",D14->D14_NUMLOT},{"NUMSER",D14->D14_NUMSER} } )	
			If !Empty(oModel:GetModel('MULTDCF'):GetValue('CODPRO'))
				oModel:GetModel('MULTDCF'):AddLine()
			EndIf
		
			oModel:GetModel('MULTDCF'):LoadValue('SERVINT',Posicione("SB5",1,xFilial("SB5")+D14->D14_PRODUT,"B5_SERVINT") )
			oModel:GetModel('MULTDCF'):LoadValue('LOCDES' ,D14->D14_LOCAL)
			oModel:GetModel('MULTDCF'):LoadValue('QUANT'  ,Iif(D14->D14_QTDEST > 0,D14->D14_QTDEST - ( D14->D14_QTDSPR + D14->D14_QTDEMP ),0) )
		
			oModel:GetModel('MULTDCF'):LoadValue('LOCAL'  ,D14->D14_LOCAL)
			oModel:GetModel('MULTDCF'):LoadValue('ENDER'  ,D14->D14_ENDER)
			oModel:GetModel('MULTDCF'):LoadValue('PRDORI' ,D14->D14_PRDORI)
			oModel:GetModel('MULTDCF'):LoadValue('CODPRO' ,D14->D14_PRODUT)
			oModel:GetModel('MULTDCF'):LoadValue('LOTECTL',D14->D14_LOTECT)
			oModel:GetModel('MULTDCF'):LoadValue('NUMLOTE',D14->D14_NUMLOT)
			oModel:GetModel('MULTDCF'):LoadValue('NUMSER' ,D14->D14_NUMSER)
		EndIf
	Else
		If oModel:GetModel('MULTDCF'):SeekLine( { {"LOCAL",D14->D14_LOCAL},{"ENDER",D14->D14_ENDER},{"PRDORI",D14->D14_PRDORI},{"CODPRO",D14->D14_PRODUT},{"LOTECTL",D14->D14_LOTECT},{"NUMLOTE",D14->D14_NUMLOT},{"NUMSER",D14->D14_NUMSER} } )
			oModel:GetModel('MULTDCF'):DeleteLine()
		EndIf
		
		For nI := 1 To oModel:GetModel("MULTDCF"):Length()
			oModel:GetModel('MULTDCF'):GoLine(nI)
			If !oModel:GetModel('MULTDCF'):IsDeleted()
				aAdd(aMultDcf,{ oModel:GetModel("MULTDCF"):GetValue("CODPRO" ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("QUANT"  ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("SERVINT",nI),;
								oModel:GetModel("MULTDCF"):GetValue("LOCDES" ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("ENDDES" ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("LOCAL"  ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("ENDER"  ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("LOTECTL",nI),;
								oModel:GetModel("MULTDCF"):GetValue("NUMLOTE",nI),;
								oModel:GetModel("MULTDCF"):GetValue("PRDORI" ,nI),;
								oModel:GetModel("MULTDCF"):GetValue("NUMSER" ,nI)})
			EndIf
		Next nI
		
		oModel:GetModel("MULTDCF"):ClearData()
		oModel:GetModel("MULTDCF"):InitLine()
		oModel:GetModel("MULTDCF"):GoLine(1)
		
		For nI := 1 To Len(aMultDCF)
			If !Empty(oModel:GetModel('MULTDCF'):GetValue('CODPRO'))
				oModel:GetModel('MULTDCF'):AddLine()
				oModel:GetModel('MULTDCF'):GoLine(nI)
			EndIf
			
			oModel:GetModel("MULTDCF"):LoadValue("CODPRO" ,aMultDCF[nI][1])
			oModel:GetModel("MULTDCF"):LoadValue("QUANT"  ,aMultDCF[nI][2])
			oModel:GetModel("MULTDCF"):LoadValue("SERVINT",aMultDCF[nI][3])
			oModel:GetModel("MULTDCF"):SetValue("LOCDES" ,aMultDCF[nI][4])
			oModel:GetModel("MULTDCF"):LoadValue("ENDDES" ,aMultDCF[nI][5])
			oModel:GetModel("MULTDCF"):LoadValue("LOCAL"  ,aMultDCF[nI][6])
			oModel:GetModel("MULTDCF"):LoadValue("ENDER"  ,aMultDCF[nI][7])
			oModel:GetModel("MULTDCF"):LoadValue("LOTECTL",aMultDCF[nI][8])
			oModel:GetModel("MULTDCF"):LoadValue("NUMLOTE",aMultDCF[nI][9])
			oModel:GetModel("MULTDCF"):LoadValue("PRDORI" ,aMultDCF[nI][10])
			oModel:GetModel("MULTDCF"):LoadValue("NUMSER" ,aMultDCF[nI][11])
		Next nI
	EndIf
	
	oModel:GetModel('MULTDCF'):SetNoInsertLine(.T.)
	oModel:GetModel('MULTDCF'):SetNoDeleteLine(.T.)
	oModel:GetModel('MULTDCF'):GoLine(1)
	
	RestArea(aAreaAnt)
Return

Static Function SeekLocal(oModel,cField,cLocal,nLinha,cLocalAnt)
NNR->(dbSetOrder(1))
Return IIf((!Empty(cLocal) .And. cLocal != cLocalAnt),NNR->(dbSeek(xFilial("NNR")+cLocal)),NNR->(dbSeek(xFilial("NNR")+cLocalAnt)))

Static Function ActiveModel(oModel)
	If oModel:getOperation() == 4
		// O modelo precisa sofrer alteração
		oModel:LoadValue('DCFMASTER','DCF_DOCTO',oModel:GetValue('DCFMASTER','DCF_DOCTO'))
	EndIf
Return .T.
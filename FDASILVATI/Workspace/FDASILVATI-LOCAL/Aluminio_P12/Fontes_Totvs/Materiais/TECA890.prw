#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TECA890.CH'

Static lLegend	:= .T.

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TECA890

Realiza apontamento dos materiais de Recursos Humanos do Local de Atencimento
@author Serviços
@since 31/10/13
@version P11 R9

@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TECA890()
Local oBrowse
Local aColumns	:= {}
Local cQuery		:= ""
Local cAliasPro	:= "MNTPRO2"
Local oDlg 		:= Nil   							// Janela Principal.
Local aSize	 	:= FWGetDialogSize( oMainWnd ) 	// Array com tamanho da janela.

Local cCadastro
Local aRotina	:= {}


oBrowse := FWFormBrowse():New()

aColumns := At890Cols(cAliasPro)
cQuery   := At890Query()

DEFINE DIALOG oDlg TITLE STR0001 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL // "Apontamento de Materiais"
	
// Cria um Form Browse
oBrowse := FWFormBrowse():New()
// Atrela o browse ao Dialog form nao abre sozinho
oBrowse:SetOwner(oDlg)
// Indica que vai utilizar query
oBrowse:SetAlias(cAliasPro)
oBrowse:SetDataQuery(.T.)
oBrowse:SetQuery(cQuery)

oBrowse:SetColumns(aColumns)
	
oBrowse:AddButton(STR0001,; //"Alocação de atendentes"
		{|| MsgRun(STR0024,STR0025,{|| At890Apon((cAliasPro)->TFL_CODIGO)} ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde" 						 

oBrowse:AddButton( STR0023, { || oDlg:End() },,,, .F., 2 )	//'Sair'

oBrowse:SetDescription(STR0001)	//"Apontamento de Materiais"

oBrowse:Activate()

ACTIVATE DIALOG oDlg CENTERED

Return(.T.)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

MenuDef do Fonte TECA890
@author Serviços
@since 31/10/13
@version P11 R9

@return  .T. 
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.TECA890'	OPERATION 4	ACCESS 0 //"Apontamento"

Return (aRotina)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Criação do Modelo de Dados conforme arquitetura MVC
@author Serviços
@since 31/10/13
@version P11 R9
@return oModel: Modelo de Dados
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oStruTFL := FwFormStruct(1,'TFL',/*bAvalCampo*/,/*lViewUsado*/)
Local oStrGrdMtCn := FwFormStruct(1,'TFT',/*bAvalCampo*/,/*lViewUsado*/)
Local oStGrdMtImp := FwFormStruct(1,'TFS',/*bAvalCampo*/,/*lViewUsado*/)
Local oModel
Local bDcommit 		:= {|oModel| At890Commit(oModel)}
Local aAux4	:=	{}
lLegend	:= .T.


aAux4 := FwStruTrigger("TFT_CODTFH","TFT_PRODUT","At890DcTFT(),At890SlTFH(),At890PrTFT()",.F.,Nil,Nil,Nil) 					//Gatilho do material de consumo, preenche produto, descrição do produto e saldo
oStrGrdMtCn:AddTrigger(aAux4[1],aAux4[2],aAux4[3],aAux4[4])

aAux4 := FwStruTrigger("TFS_CODTFG","TFS_PRODUT","At890DcTFS(),At890SlTFG(),At890PrTFS()",.F.,Nil,Nil,Nil) 					//Gatilho do material de consumo, preenche produto, descrição do produto e saldo
oStGrdMtImp:AddTrigger(aAux4[1],aAux4[2],aAux4[3],aAux4[4])

oStrGrdMtCn:AddField(STR0003,STR0003,'TFT_SIT','BT',1,0,{||At890GetLg()}/*bValid*/,/*bWhen*/, /*aValues*/, .F., {|| At890LgTFT()},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Status"
oStGrdMtImp:AddField(STR0003,STR0003,'TFS_SIT','BT',1,0,{||At890GetLg()}/*bValid*/,/*bWhen*/, /*aValues*/, .F., {|| At890LgTFS()},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Status"

oStrGrdMtCn:AddField(STR0004,STR0004,'TFT_SLDTTL','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At890SdTFT(oModel)},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Saldo"
oStGrdMtImp:AddField(STR0004,STR0004,'TFS_SLDTTL','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., {|| At890SdTFS(oModel)},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Saldo"


oModel := MPFormModel():New('TECA890',/*bPreValidacao*/,/*bPosValidacao*/,bDcommit,/*bCancel*/)
oModel:AddFields('TFLMASTER',/*cOwner*/,oStruTFL,/*bPreValidacao*/,/*bPosValidacao*/,/*bFieldAbp*/,/*bCarga*/,/*bFieldTfl*/)
 
oModel:AddGrid('TFTGRID', 'TFLMASTER',oStrGrdMtCn,{|oMdlG,nLine,cAcao,cCampo| At890PosVal(oMdlG,nLine,cAcao,"TFT_ITAPUR","TFT")}/*bPreValidacao*/,{|| At890LinhaOK()},/*bCarga*/,/*bPost*/,/*bLoad*/)
oModel:SetRelation('TFTGRID', {{'TFT_FILIAL', 'xFilial("TFT")'}, {'TFT_CODTFL', 'TFL_CODIGO'}}, TFT->(IndexKey(1)))

oModel:AddGrid('TFSGRID', 'TFLMASTER',oStGrdMtImp,{|oMdlG,nLine,cAcao,cCampo| At890PosVal(oMdlG,nLine,cAcao,"TFS_ITAPUR","TFS")}/*bPreValidacao*/,{|| At890LnOKTFS()},/*bCarga*/,/*bPost*/,/*bLoad*/)
oModel:SetRelation('TFSGRID', {{'TFS_FILIAL', 'xFilial("TFS")'}, {'TFS_CODTFL', 'TFL_CODIGO'}}, TFS->(IndexKey(1)))

oModel:GetModel('TFLMASTER'):SetDescription('TFL')
oModel:GetModel('TFLMASTER'):SetOnlyView(.T.)

oModel:GetModel('TFSGRID'):SetDescription('TFS')
oModel:GetModel('TFTGRID'):SetDescription('TFT')
oModel:GetModel('TFSGRID'):SetOptional(.T.)
oModel:GetModel('TFTGRID'):SetOptional(.T.)

oModel:setDescription(STR0001)//"Apontamento de Materiais"

oModel:SetActivate( {|oModel| InitDados( oModel ) } )

oStGrdMtImp:SetProperty("*",MODEL_FIELD_WHEN,{|| Empty(FwFldGet("TFS_ITAPUR")) })
oStGrdMtImp:SetProperty("TFS_PRODUT",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFS_ITAPUR")) .OR.  Empty(FwFldGet("TFS_ITAPUR")) })
oStGrdMtImp:SetProperty("TFS_DPROD",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFS_ITAPUR")) .OR.  Empty(FwFldGet("TFS_ITAPUR"))})
oStrGrdMtCn:SetProperty("*",MODEL_FIELD_WHEN,{|| Empty(FwFldGet("TFT_ITAPUR")) })
oStrGrdMtCn:SetProperty("TFT_PRODUT",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFT_ITAPUR")) .OR.  Empty(FwFldGet("TFT_ITAPUR"))})
oStrGrdMtCn:SetProperty("TFT_DPROD",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFT_ITAPUR")) .OR. Empty(FwFldGet("TFT_ITAPUR"))})

oStrGrdMtCn:SetProperty("TFT_TM",MODEL_FIELD_VALID,{|oMdlVld,cCampo,xValueNew,nLine,xValueOld| Teca890VLV(oMdlVld,cCampo,xValueNew,nLine,xValueOld) })
oStrGrdMtCn:SetProperty("TFT_QUANT",MODEL_FIELD_VALID,{|| At890ValdQnt(FWFLDGET("TFT_QUANT"), "TFH", FWFLDGET("TFT_CODTFH")) })
oStGrdMtImp:SetProperty("TFS_QUANT",MODEL_FIELD_VALID,{|| At890ValdQnt(FWFLDGET("TFS_QUANT"), "TFG", FWFLDGET("TFS_CODTFG")) })

oStrGrdMtCn:SetProperty("TFT_LOCALI",MODEL_FIELD_VALID,{|| .T. /*ExistCpo("SBE",FwFldGet("TFT_LOCAL")+FwFldGet("TFT_LOCALI"),1)*/ })

Return (oModel)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Criação da View da Tela de Cadastro
@author Serviços
@since 31/10/13
@version P11 R9
@return ExpO: View criada para o cadastro
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function ViewDef()
Local oView	
Local oModel	:= FwLoadModel('TECA890')
Local oStruTFL	:= FwFormStruct(2,'TFL')
Local oStrGrdMtCn	:= FwFormStruct(2,'TFT')
Local oStrGrdImp	:= FwFormStruct(2,'TFS')
Local oMdlGrid	:= oModel:GetModel('oStruGrid')
Local nOperation 	:= oModel:GetOperation()

oView := FWFormView():New()
oView:SetModel(oModel)

//Campo virtual que indicará se o apontamento do material de consumo foi ou não apurado. 
oStrGrdMtCn:AddField( 'TFT_SIT', ; // cIdField
       				'01', ; // cOrdem
                    STR0003, ; // cTitulo
                    STR0003, ; // cDescric
                    {}, ; // aHelp
                   	'BT', ; // cType
                   	'', ; // cPicture
       				Nil, ; // nPictVar
                    Nil, ; // Consulta F3
                    .F., ; // lCanChange
                    '', ; // cFolder
                    Nil, ; // cGroup
                    Nil, ; // aComboValues
                    Nil, ; // nMaxLenCombo
                    Nil, ; // cIniBrow
                    .T., ; // lVirtual
                    Nil ) // cPictVar
//Campo virtual para visualização do saldo do material de consumo.    
oStrGrdMtCn:AddField( 'TFT_SLDTTL', ; // cIdField
       				'06', ; // cOrdem
                    	STR0004, ; // cTitulo
                     STR0004, ; // cDescric
                     {}, ; // aHelp
                   	'N', ; // cType
                   	'@E 99,999,999.99', ; // cPicture
       				Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .F., ; // lCanChange
                    	'', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar
//Campo virtual que indicará se o apontamento do material operacional foi ou não apurado.                    
oStrGrdImp:AddField( 'TFS_SIT', ; // cIdField
       				'01', ; // cOrdem
                    	STR0003, ; // cTitulo
                     STR0003, ; // cDescric
                     {}, ; // aHelp
                   	'BT', ; // cType
                   	'', ; // cPicture
       				Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .F., ; // lCanChange
                    	'', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar 
//Campo virtual para visualização do saldo do material operacional.                      
oStrGrdImp:AddField( 'TFS_SLDTTL', ; // cIdField
       				'06', ; // cOrdem
                     STR0004, ; // cTitulo
                     STR0004, ; // cDescric
                     {}, ; // aHelp
                   	'N', ; // cType
                   	'@E 99,999,999.99', ; // cPicture
       				Nil, ; // nPictVar
                     Nil, ; // Consulta F3
                     .F., ; // lCanChange
                    	'', ; // cFolder
                     Nil, ; // cGroup
                     Nil, ; // aComboValues
                     Nil, ; // nMaxLenCombo
                     Nil, ; // cIniBrow
                     .T., ; // lVirtual
                     Nil ) // cPictVar

oView:AddField('VIEW_GERAL', oStruTFL, 'TFLMASTER') 	//View geral onde será o cabeçalho, tabela TFL

oView:AddGrid('VIEW_MAIMP', oStrGrdImp, 'TFSGRID')
oView:AddGrid('VIEW_MACONS', oStrGrdMtCn, 'TFTGRID')

oView:CreateHorizontalBox('TELAGERAL',30)
oView:CreateHorizontalBox('METADE',70)

oView:CreateFolder('PASTA','METADE')
oView:AddSheet('PASTA','ABA01',STR0028)//"Material de Implantação"
oView:AddSheet('PASTA','ABA02',STR0029)//"Material de Consumo"

oView:CreateHorizontalBox('INFERIOR', 100,,,'PASTA','ABA01')
oView:CreateHorizontalBox('MAXINFERIOR', 100,,,'PASTA','ABA02')


oView:SetOwnerView( 'VIEW_GERAL','TELAGERAL' )
oView:SetOwnerView( 'VIEW_MAIMP', 'INFERIOR' )
oView:SetOwnerView( 'VIEW_MACONS', 'MAXINFERIOR' )

oView:SetCloseOnOk({|| .T.} )

Return (oView)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890ConsMC

Realiza a Consulta especifica para os Materiais de Consumo do local de atendimento
@sample  At890ConsMC() 
@author  Serviços
@since 	  31/10/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890ConsMC()
Local lRet              := .T.
Local aCmpBco           := {}
Local cQuery            := ""
Local cDscCmp           := ""
Local cConteudo   	   := ""
Local cCodigo           := ""
Local cEntida           := ""
Local cLocal            := ""
Local lOk               := .F.

Local oModel                       //Modelo atual
Local oDlgCmp                      //Dialog
Local oPanel                       //Objeto Panel
Local oFooter                      //Rodapé
Local oListBox               		//Grid campos
Local oOk                          //Objeto Confirma 
Local oCancel                      //Objeto Cancel

aCmpBco := At890QryMC()

If !Empty(aCmpBco)

      //    Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
      Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
                  
      // Cria o panel principal
      @ 000, 000 MsPanel oPanel Of oDlgCmp Size 250, 340 // Coordenada para o panel
      oPanel:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
            
      // Criação do grid para o panel    
      oListBox := TWBrowse():New( 40,05,204,100,,{STR0005,STR0006,STR0007},,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Código"###"Produto"###"Desc Produto"
      oListBox:SetArray(aCmpBco) // Atrela os dados do grid com a matriz
      oListBox:bLine := { ||{aCmpBco[oListBox:nAT][1], aCmpBco[oListBox:nAT][2], aCmpBco[oListBox:nAT][3]}} // Indica as linhas do grid
      oListBox:bLDblClick := { ||Eval(oOk:bAction), oDlgCmp:End()} // Duplo clique executa a ação do objeto indicado
      oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
            
      // Cria o panel para os botoes     
      @ 000, 000 MsPanel oFooter Of oDlgCmp Size 000, 010 // Corrdenada para o panel dos botoes (size)
      oFooter:Align   := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
                  
      // Botoes para o grid auxiliar     
      @ 000, 000 Button oCancel Prompt STR0008  Of oFooter Size 030, 000 Pixel //"Cancelar"
      oCancel:bAction := { || lOk := .F., oDlgCmp:End() }
      oCancel:Align   := CONTROL_ALIGN_RIGHT
            
      @ 000, 000 Button oOk     Prompt STR0009 Of oFooter Size 030, 000 Pixel //"Confirmar"
      oOk:bAction     := { || lOk := .T.,cCodigo:=aCmpBco[oListBox:nAT][1],oDlgCmp:End() } // Acao ao clicar no botao
      oOk:Align       := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel
     	cProdut:= aCmpBco[oListBox:nAT][2]
            // Ativa a tela exibindo conforme a coordenada
      Activate MsDialog oDlgCmp Centered
                  
      //Utilizar o modelo ativo para substituir os valores das variaves de memoria      
      oModel      := FWModelActive()
            
	If lOk 
    	oModel:SetValue("TFTGRID","TFT_CODTFH", cCodigo)
    	oModel:SetValue("TFTGRID","TFT_PRODUT", "")
    	oModel:SetValue("TFTGRID","TFT_DPROD", "")
    	oModel:SetValue("TFTGRID","TFT_SLDTTL", 0)
	EndIf
Else
      Help( ,, 'Help',, STR0010, 1, 0 )//"Não há Materiais de Consumo para este Local de Atendimento"
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AT890RetMC

Retorna a variavel da memoria do model, para a consulta especifica
@sample     At890RetMC() 
@since      31/10/2013
@version 	 P11 R9
     
@return     cCodigo, CHARACTER, conteudo da variavel de memoria.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890RetMC()
Return (FwFldGet("TFT_CODTFH"))

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890QryMC

Realiza a Query para a consulta especifica para trazer somentete materiais de consumo que o local de atendimento possua.
@sample     At890QryMC() 
@since      31/10/2013 
@version 	 P11 R9
     
@return     aRet, Array com os Responsaveis
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890QryMC()
Local aRet        := {}
Local aArea	:= GetArea()
Local cAliasTFL   := ("TFL")
Local cCond := FwFldGet("TFL_CODIGO")

DbSelectArea("TFL")
DbsetOrder(1)
	
cAliasTFL	:= GetNextAlias()
cQuery		:= "SELECT TFH_COD, TFH_PRODUT"
cQuery		+= " FROM " + RetSQLName("TFL") + " TFL"
cQuery		+= " INNER JOIN " + RetSQLName("TFF") + " TFF" 	  
cQuery		+= " ON TFF.TFF_FILIAL = '" + xFilial("TFF") + "' AND "
cQuery    	+= " TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND "
cQuery		+= " TFF.D_E_L_E_T_ = ' ' "
cQuery		+= " INNER JOIN " + RetSQLName("TFH") + " TFH"
cQuery		+= " ON TFH.TFH_FILIAL = '" + xFilial("TFH") + "' AND "
cQuery		+= " TFF.TFF_COD = TFH.TFH_CODPAI AND "
cQuery		+= " TFH.D_E_L_E_T_ = ' ' "
cQuery		+= " WHERE TFL.TFL_FILIAL = '" + xFilial("TFL") + "' AND "
cQuery		+= " TFL.TFL_CODIGO = '" + cCond + "' AND "
cQuery		+= " TFL.D_E_L_E_T_ = ' ' "

cQuery		:= ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasTFL, .T., .T.)

ConOut(cQuery)

While !(cAliasTFL)->(Eof())					 

	//fazer dbseek na SB1 e ve se o produto existe lá para que seja aceito.
	DbSelectArea("SB1")
	DbSetOrder(1)
	If SB1->(DbSeek(xFilial("SB1")+(cAliasTFL)->TFH_PRODUT))
		aAdd(aRet,{(cAliasTFL)->TFH_COD 	,;
			    	(cAliasTFL)->TFH_PRODUT	,;
			    	Posicione("SB1", 1, xFilial("SB1") + (cAliasTFL)->TFH_PRODUT, "B1_DESC")})	
	EndIf			
	(cAliasTFL)->(DbSkip())	
End

(cAliasTFL)->(DbCloseArea())
RestArea(aArea)
Return(aRet)



//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890ConsMI

Realiza a Consulta especifica para os Materiais operacionais do local de atendimento

@sample  At890ConsMI() 
@author  Serviços
@since 	  31/10/13
@version P11 R9

@return ExpL:Retorna .T. quando houve sucesso na operação
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890ConMI()
Local lRet              := .T.
Local aCmpBco           := {}
Local cQuery            := ""
Local cDscCmp           := ""
Local cConteudo   		:= ""
Local cCodigo           := ""
Local cEntida           := ""
Local cLocal            := ""
Local lOk               := .F.

Local oModel                       //Modelo atual
Local oDlgCmp                      //Dialog
Local oPanel                       //Objeto Panel
Local oFooter                      //Rodapé
Local oListBox               		//Grid campos
Local oOk                          //Objeto Confirma 
Local oCancel                      //Objeto Cancel

aCmpBco := At890QryMI()

If !Empty(aCmpBco)

      //    Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
      Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
                  
      // Cria o panel principal
      @ 000, 000 MsPanel oPanel Of oDlgCmp Size 250, 340 // Coordenada para o panel
      oPanel:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
            
      // Criação do grid para o panel    
      oListBox := TWBrowse():New( 40,05,204,100,,{STR0005,STR0006,STR0007},,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,) //"Código"###"Produto"###"Desc Produto"
      oListBox:SetArray(aCmpBco) // Atrela os dados do grid com a matriz
      oListBox:bLine := { ||{aCmpBco[oListBox:nAT][1], aCmpBco[oListBox:nAT][2], aCmpBco[oListBox:nAT][3]}} // Indica as linhas do grid
      oListBox:bLDblClick := { ||Eval(oOk:bAction), oDlgCmp:End()} // Duplo clique executa a ação do objeto indicado
      oListBox:Align := CONTROL_ALIGN_ALLCLIENT //Indica o preenchimento e alinhamento do browse
            
      // Cria o panel para os botoes     
      @ 000, 000 MsPanel oFooter Of oDlgCmp Size 000, 010 // Corrdenada para o panel dos botoes (size)
      oFooter:Align   := CONTROL_ALIGN_BOTTOM //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
                  
      // Botoes para o grid auxiliar     
      @ 000, 000 Button oCancel Prompt STR0008  Of oFooter Size 030, 000 Pixel //"Cancelar"
      oCancel:bAction := { || lOk := .F., oDlgCmp:End() }
      oCancel:Align   := CONTROL_ALIGN_RIGHT
            
      @ 000, 000 Button oOk     Prompt STR0009 Of oFooter Size 030, 000 Pixel //"Confirmar"
      oOk:bAction     := { || lOk := .T.,cCodigo:=aCmpBco[oListBox:nAT][1],oDlgCmp:End() } // Acao ao clicar no botao
      oOk:Align       := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel
     	cProdut:= aCmpBco[oListBox:nAT][2]
            // Ativa a tela exibindo conforme a coordenada
      Activate MsDialog oDlgCmp Centered
                  
      //Utilizar o modelo ativo para substituir os valores das variaves de memoria      
      oModel      := FWModelActive()
            
	If lOk 
    	oModel:SetValue("TFSGRID","TFS_CODTFG", cCodigo)
    	oModel:SetValue("TFSGRID","TFS_PRODUT", "")
    	oModel:SetValue("TFSGRID","TFS_DPROD", "")
    	oModel:SetValue("TFSGRID","TFS_SLDTTL", 0)
	EndIf
Else
      Help( ,, 'Help',, STR0011, 1, 0 )//"Não há Materiais operacionais para este Local de Atendimento"
EndIf

Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} AT890RetMI

Retorna a variavel da memoria do model, para a consulta especifica

@sample  AT890RetMI() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
     
@return     cCodigo, CHARACTER, conteudo da variavel de memoria.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890RetMI()
Return (FwFldGet("TFS_CODTFG"))

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890QryMI

Realiza a Query para a consulta especifica do Material Operacional especifico do local de atendimento.

@sample  At890QryMI() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
    
@return     aRet, Array com os Responsaveis
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890QryMI()
Local aRet       	:= {}
Local aArea		:= GetArea()
Local cAliasTFL  	:= ("TFL")
Local cCond 		:= FwFldGet("TFL_CODIGO")

DbSelectArea("TFL")
DbSetOrder(1)
	
cAliasTFL	:= GetNextAlias()
cQuery		:= "SELECT TFG_COD, TFG_PRODUT"
cQuery		+= " FROM " + RetSQLName("TFL") + " TFL"
cQuery		+= " INNER JOIN " + RetSQLName("TFF") + " TFF" 	  
cQuery		+= " ON TFF.TFF_FILIAL = '" + xFilial("TFF") + "' AND "
cQuery    	+= " TFL.TFL_CODIGO = TFF.TFF_CODPAI  AND "
cQuery		+= " TFF.D_E_L_E_T_ = ' ' "
cQuery		+= " INNER JOIN " + RetSQLName("TFG") + " TFG"
cQuery		+= " ON TFG.TFG_FILIAL = '" + xFilial("TFG") + "' AND "	  
cQuery		+= " TFF.TFF_COD = TFG.TFG_CODPAI AND "
cQuery		+= " TFG.D_E_L_E_T_ = ' ' "	
cQuery		+= " WHERE TFL.TFL_FILIAL = '" + xFilial("TFL") + "' AND "
cQuery		+= " TFL.TFL_CODIGO = '" + cCond + "' AND "
cQuery		+= " TFL.D_E_L_E_T_ = ' ' "		

cQuery		:= ChangeQuery(cQuery)
DbUseArea(.T., "TOPCONN",TcGenQry(,,cQuery), cAliasTFL, .T., .T.)

While !(cAliasTFL)->(Eof())					 

	//faz dbseek na SB1 e ve se o produto existe lá para que seja aceito.
	DbSelectArea("SB1")
	DbSetOrder(1)
	If SB1->(DbSeek(xFilial("SB1")+(cAliasTFL)->TFG_PRODUT))
		aAdd(aRet,{(cAliasTFL)->TFG_COD 	,;
			 (cAliasTFL)->TFG_PRODUT 		,;
			 Posicione("SB1", 1, xFilial("SB1") + (cAliasTFL)->TFG_PRODUT, "B1_DESC")})	
	EndIf				
	(cAliasTFL)->(DbSkip())	
End

(cAliasTFL)->(DbCloseArea())
RestArea(aArea)
Return(aRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890PrTFS

Realiza busca do produto para preenchimento no gatilho

@sample  At890PrTFS() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
    
@return     cFinal, Valor do Produto
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890PrTFS()
Local cFinal	:= ""
Local aArea	:=	GetArea()
DbSelectArea("TFG")
DbSetOrder(1)
If TFG->(DbSeek(xFilial("TFG")+(FwFldGet("TFS_CODTFG"))))
	cFinal:=TFG->TFG_PRODUT
EndIf
RestArea(aArea)
Return cFinal

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890DcTFS

Realiza busca do produto para preenchimento no gatilho

@sample  At890PrTFS() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
    
@return     cDesc, Descrição do Produto
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890DcTFS()
Local cFinal		:= ""
Local cDesc		:= ""
Local aAreaSB1	:= SB1->(GetArea())  
Local oModel		:= FWModelActive()

DbSelectArea("TFG")
DbSetOrder(1)
If TFG->(DbSeek(xFilial("TFG")+(FwFldGet("TFS_CODTFG"))))
	cFinal:=TFG->TFG_PRODUT
EndIf

cDesc := Posicione("SB1",1,xFilial("SB1") + cFinal,"B1_DESC") 
At890Set(oModel:GetModel("TFSGRID"), "TFS_DPROD", cDesc )  
RestArea(aAreaSB1) 

Return cDesc 

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890SlTFG

Busca saldo atual, quando ouver o disparo do gatilho do campo quantidade.

@sample  At890SlTFG() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@return nSld: Retorna saldo atual do material Operacional posicionado
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890SlTFG()
Local nSld		:= 0
Local oModel	:= FWModelActive()
Local oModelTFS	:= oModel:GetModel("TFSGRID")
Local nX
Local lSeExist:=.F.

cProdut:=FWFLDGET("TFS_CODTFG")
For nX := 1 To oModel:GetModel( "TFSGRID" ):Length() 
	oModel:GetModel( "TFSGRID" ):GoLine(nX)
	If  oModel:GetModel("TFSGRID"):GetValue("TFS_CODTFG")=cProdut .AND. !(oModel:GetModel("TFSGRID"):GetValue("TFS_SLDTTL")=0).AND.!oModelTFS:IsDeleted().OR.oModel:GetModel("TFSGRID"):GetValue("TFS_CODTFG")=cProdut .AND. (oModel:GetModel("TFSGRID"):GetValue("TFS_SLDTTL")=0).AND.(oModel:GetModel("TFSGRID"):GetValue("TFS_QUANT")>0)
		nSld:=oModel:GetModel("TFSGRID"):GetValue("TFS_SLDTTL")
		lSeExist := .T.
	EndIf
Next nX

If !lSeExist
	DbSelectArea("TFG")
	DbSetOrder(1)
	If TFG->(DbSeek(xFilial("TFG")+(FwFldGet("TFS_CODTFG"))))
		nSld:=TFG->TFG_SLD
	EndIf
EndIf

oModel:SetValue("TFSGRID","TFS_SLDTTL", nSld)

Return nSld

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890PrTFT

Busca produto, quando ouver o disparo do gatilho do campo material.
@sample  At890PrTFT() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@return cFinal: Retorna produto relacionado ao material do local de atendimento.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890PrTFT()
Local cFinal	:= ""
Local aArea	:=GetArea()
DbSelectArea("TFH")
DbSetOrder(1)
If TFH->(DbSeek(xFilial("TFH")+(FwFldGet("TFT_CODTFH"))))
	cFinal:=TFH->TFH_PRODUT
EndIf
RestArea(aArea)
Return cFinal

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890DcTFT

Busca produto, quando ouver o disparo do gatilho do campo material.

@sample  At890DcTFT() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@return cFinal: Retorna a descrição do produto relacionado ao material do local de atendimento.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890DcTFT()
Local cFinal		:= ""
Local cDesc		:= ""
Local aAreaSB1	:= SB1->(GetArea()) 
Local oModel		:= FwModelActive() 

DbSelectArea("TFH")
DbSetOrder(1)
If TFH->(DbSeek(xFilial("TFH")+(FwFldGet("TFT_CODTFH"))))
	cFinal:=TFH->TFH_PRODUT
EndIf

cDesc := Posicione("SB1",1,xFilial("SB1") + cFinal,"SB1->B1_DESC") 
At890Set(oModel:GetModel("TFTGRID"), "TFT_DPROD", cDesc )
RestArea(aAreaSB1) 

Return cDesc
///

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890SlTFH

Busca saldo atual, quando ouver o disparo do gatilho do campo quantidade.
@sample  At890DcTFT() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@return nSld: Retorna saldo atual do material de consumo posicionado
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890SlTFH()
Local aArea	:= GetArea()
Local nSld		:= 0
Local oModel	:= FwModelActive()
Local oModelTFT	:= oModel:GetModel("TFTGRID")
Local cProdut	:= ""
Local nX
Local lSeExist := .F.


cProdut:=FWFLDGET("TFT_CODTFH")
For nX := 1 To oModel:GetModel( "TFTGRID" ):Length() 
	oModel:GetModel( "TFTGRID" ):GoLine(nX)
	If  oModel:GetModel("TFTGRID"):GetValue("TFT_CODTFH")=cProdut .AND. !(oModel:GetModel("TFTGRID"):GetValue("TFT_SLDTTL")=0).AND.!oModelTFT:IsDeleted().OR. oModel:GetModel("TFTGRID"):GetValue("TFT_CODTFH")=cProdut .AND. (oModel:GetModel("TFTGRID"):GetValue("TFT_SLDTTL")=0).AND. (oModel:GetModel("TFTGRID"):GetValue("TFT_QUANT")>0)
		nSld:=oModel:GetModel("TFTGRID"):GetValue("TFT_SLDTTL")
		lSeExist := .T.
	EndIf
Next nX

If !lSeExist
	DbSelectArea("TFH")
	DbSetOrder(1)
	If TFH->(DbSeek(xFilial("TFH")+(FwFldGet("TFT_CODTFH"))))
		nSld:=TFH->TFH_SLD
	EndIf	
EndIf

oModel:SetValue("TFTGRID","TFT_SLDTTL", nSld)

RestArea(aArea)
Return nSld

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890Commit

Realiza a Gravação dos Dados utilizando o Model
@sample  At890DcTFT() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param ExpO:Modelo de Dados da Tela de Locais de Atendimento

@return ExpL: Retorna .T. quando houve sucesso na Gravação
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890Commit(oModel)

Local lRetorno 	:= .T.
Local lConfirm 
Local nOperation	:= oModel:GetOperation()
//A operação no momento só permite alteração e não entrará no caso de exclusão.
If nOperation == 5					// Quando a operação for de exclusão, questionará se realmente deseja excluir a exceção por cliente junto as exceções por periodo que estão relacionadas.
	If !IsBlind()
		lConfirm:= MsgYesNo(STR0012) //"Deseja realmente desfazer o apontamento?"
	Else
		lConfirm	:= .T.
	EndIf
		
	If lConfirm == .T.
		Begin Transaction
	
		If !(lRetorno := At890ExcAt(oModel))
			DisarmTransacation()
		Else
			FWFormCommit(oModel)
		EndIf
	
		End Transaction
	EndIf
Else								//Senão for exclusão, não haverá questionamento.
	Begin Transaction
	
		If !(lRetorno := At890ExcAt(oModel))
			DisarmTransacation()
		Else
			lLegend	:= .F.
			FWFormCommit(oModel)			
		EndIf
	
	End Transaction
EndIf

Return( lRetorno )

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890ExcAt

Realiza a Gravação dos dados utilizando a ExecAuto MATA240 para inclusão e extorno de apontamentos.
no Modulo Estoque
@sample  At890ExcAt() 
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param ExpO:Modelo de Dados da Tela de Locais de Atendimento

@return ExpL: Retorna .T. quando houve sucesso na ExecAuto
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890ExcAt(oModel)
Local aLinha		:= {}				//array que será passado com os valores no execauto para preencher a tabela PS2
Local aLinha2		:= {}
Local lRetorno	:= .T.				//validador de retorno, caso ocorra algum erro, ele retorna false, evitando que seja adicionado dados na tabela ABV
Local lAlter		:= .T.				// Será quem definirá se houve ou não alteração em alguma linha do grid
Local nCntFor		:= 0

Local aArea		:= GetArea()		//Pega posição GetArea()
Local aSaveLines	:= FWSaveRows()
Local aDados		:= {}
Local oModelTFS	:= oModel:GetModel("TFSGRID")
Local oModelTFT	:= oModel:GetModel("TFTGRID")

Private lMsHelpAuto 	:= .T. 			// Controle interno do ExecAuto
Private lMsErroAuto 	:= .F. 			// Informa a ocorrência de erros no ExecAuto
Private INCLUI 		:= .T. 			// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão
Private ALTERA 		:= .F. 			// Variavel necessária para o ExecAuto identificar que se trata de uma alteração
PRIVATE VISUA			:= .T.

For nCntFor := 1 To oModelTFS:Length()											//Percorrerá todo grid do material Operacional
	aLinha2:={}
	aLinha:={}
	oModelTFS:GoLine(nCntFor)				
	aSaveLines	:= FWSaveRows()
	aDados	:= aClone(oModelTFS:GetOldData())
	If Empty(oModelTFS:GetValue("TFS_ITAPUR"))											// Verifica se o apontamento ainda não foi apurado
		If (!oModelTFS:IsDeleted() .AND. !Empty(oModelTFS:GetValue("TFS_CODTFG")))		//	Verifica se é uma linha deletada e se tem código de apontamento
			aadd(aLinha,{"D3_FILIAL"    ,xFilial("SD3")			,NIL})		//	aLinha array que será enviado pelo execauto MATA240
			aadd(aLinha,{"D3_TM"     	,oModelTFS:GetValue("TFS_TM")/*aDados[2][nCntFor][13]*/	,NIL})
			aadd(aLinha,{"D3_COD"     	,oModelTFS:GetValue("TFS_PRODUT")/*aDados[2][nCntFor][4]*/ 	,NIL})
			aadd(aLinha,{"D3_QUANT"     ,oModelTFS:GetValue("TFS_QUANT")/*aDados[2][nCntFor][6] 	*/,NIL})
			aadd(aLinha,{"D3_LOCAL"		,oModelTFS:GetValue("TFS_LOCAL")/*aDados[2][nCntFor][8]*/ 	,NIL})
			aadd(aLinha,{"D3_LOCALIZ"   ,oModelTFS:GetValue("TFS_LOCALI")/*aDados[2][nCntFor][9]*/ 	,NIL})
			aadd(aLinha,{"D3_CC"      	,oModelTFS:GetValue("TFS_CC")/*aDados[2][nCntFor][7]*/	,NIL})
			aadd(aLinha,{"D3_LOTECTL"   ,oModelTFS:GetValue("TFS_LOTECT")/*aDados[2][nCntFor][10]*/ ,NIL})
			aadd(aLinha,{"D3_NUMLOTE"   ,oModelTFS:GetValue("TFS_NUMLOT")/*aDados[2][nCntFor][11]*/ ,NIL})
			aadd(aLinha,{"D3_NUMSERI"   ,oModelTFS:GetValue("TFS_NUMSER")/*aDados[2][nCntFor][12]*/ ,NIL})			
			FwRestRows(aSaveLines)
			
			// Verifica se a linha do apontamento do material operacional possui movimentação	
			If !Empty(oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/)
				aadd(aLinha,{"D3_NUMSEQ"   ,oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/ ,NIL})
				DbSelectArea("TFS")
				DbSetOrder(1)
				If TFS->(DbSeek(xFilial("TFS")+oModelTFS:GetValue("TFS_CODIGO")/*aDados[2][nCntFor][2]*/))		//Verifica se a linha teve alteração
					aLinha2:={}													//array que receberá o valores da tabela para comparação com o linha atual
					aadd(aLinha2,{TFS->TFS_FILIAL		})		
					aadd(aLinha2,{TFS->TFS_TM			})
					aadd(aLinha2,{Posicione("TFG", 1, xFilial("TFG") + TFS->TFS_CODTFG, "TFG_PRODUT")})
					aadd(aLinha2,{TFS->TFS_QUANT		})
					aadd(aLinha2,{TFS->TFS_LOCAL	 	})
					aadd(aLinha2,{TFS->TFS_LOCALI	 	})
					aadd(aLinha2,{TFS->TFS_CC			})
					aadd(aLinha2,{TFS->TFS_LOTECT	 	})
					aadd(aLinha2,{TFS->TFS_NUMLOT	 	})
					aadd(aLinha2,{TFS->TFS_NUMSER	 	})
					aadd(aLinha2,{TFS->TFS_NUMMOV	 	})		
				EndIf
				lAlter	:=	At890Alt(aLinha2, aLinha)
				If lAlter															//Verifica se a linha sofreu alteração
					DbSelectArea("SD3")
					DbSetOrder(6)
					If SD3->(DbSeek(xFilial("SD3")+Dtos(oModelTFS:GetValue("TFS_DTAPON")/*aDados[2][nCntFor][15]*/)+ oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/))
						aadd(aLinha,{"D3_EMISSAO"   ,SD3->D3_EMISSAO ,NIL})
						aadd(aLinha,{"INDEX"			,6						, NIL})
						MATA240(aLinha,5)											// Quando teve alteração a movimentação atual será extornada.
						If !lMsErroAuto
							DbSelectArea("TFS")
							DbSetOrder(1)
							If TFS->(DbSeek(xFilial("TFS")+FWFLDGET("TFS_CODIGO")))
								lRetorno	:=	At890Extrn(TFS->TFS_QUANT, "TFG", TFS->TFS_CODTFG)
							EndIf
							If lRetorno
								aLinha[12][2]:=dDataBase
								MATA240(aLinha,3)									// Depois do movimento ter sido extornado ele irá gerar uma nova movimentação
								If !lMsErroAuto
									lRetorno	:=	At890Apont(FWFLDGET("TFS_QUANT"), "TFG", FWFLDGET("TFS_CODTFG"))
									If lRetorno
										ConOut(STR0013) //"Inclusao com sucesso!"
										oModelTFS:GoLine(nCntFor)
										oModelTFS:LoadValue("TFS_NUMMOV",SD3->D3_NUMSEQ)
										oModelTFS:LoadValue("TFS_DTAPON",dDataBase)
									EndIf
								Else
									ConOut(STR0014) //"Erro na inclusao!"
									MostraErro()
									lRetorno	:=	.F.
								EndIf
							EndIf
						Else
							ConOut(STR0015) //"Erro na Alteração!"
							MostraErro()
							lRetorno	:=	.F.
						EndIf
					EndIf
				EndIf
			Else						//Se for a primeira inclusão
				MATA240(aLinha,3)		//Irá gerar a movimentação
				If !lMsErroAuto
					lRetorno	:=	At890Apont(FWFLDGET("TFS_QUANT"), "TFG", FWFLDGET("TFS_CODTFG"))
					If lRetorno
						ConOut(STR0013) //"Inclusao com sucesso! "
						oModelTFS:GoLine(nCntFor)
						oModelTFS:LoadValue("TFS_NUMMOV",SD3->D3_NUMSEQ)
					EndIf
				Else
					ConOut(STR0014) //"Erro na inclusao!"
					MostraErro()
					lRetorno	:=	.F.
				EndIf		
			EndIf	
		Else		//Se for um delete
					///tratamento de extorno por delete
			If !Empty(oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/) .AND. !Empty(oModelTFS:GetValue("TFS_CODTFG")/*aDados[2][nCntFor][3]*/)//Valida se é uma linha que já possuia movimentação
				aadd(aLinha,{"D3_FILIAL"    ,xFilial("SD3")			,NIL})		
				aadd(aLinha,{"D3_TM"     	,oModelTFS:GetValue("TFS_TM")/*aDados[2][nCntFor][13]*/	,NIL})
				aadd(aLinha,{"D3_COD"     	,oModelTFS:GetValue("TFS_PRODUT")/*aDados[2][nCntFor][4]*/ 	,NIL})
				aadd(aLinha,{"D3_QUANT"     ,oModelTFS:GetValue("TFS_QUANT")/*aDados[2][nCntFor][6] 	*/,NIL})
				aadd(aLinha,{"D3_LOCAL"		,oModelTFS:GetValue("TFS_LOCAL")/*aDados[2][nCntFor][8]*/ 	,NIL})
				aadd(aLinha,{"D3_LOCALIZ"   ,oModelTFS:GetValue("TFS_LOCALI")/*aDados[2][nCntFor][9]*/ 	,NIL})
				aadd(aLinha,{"D3_CC"      	,oModelTFS:GetValue("TFS_CC")/*aDados[2][nCntFor][7]*/	,NIL})
				aadd(aLinha,{"D3_LOTECTL"   ,oModelTFS:GetValue("TFS_LOTECT")/*aDados[2][nCntFor][10]*/ ,NIL})
				aadd(aLinha,{"D3_NUMLOTE"   ,oModelTFS:GetValue("TFS_NUMLOT")/*aDados[2][nCntFor][11]*/ ,NIL})
				aadd(aLinha,{"D3_NUMSERI"   ,oModelTFS:GetValue("TFS_NUMSER")/*aDados[2][nCntFor][12]*/ ,NIL})	
				aadd(aLinha,{"D3_NUMSEQ"   ,oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/ ,NIL})
				DbSelectArea("SD3")
				DbSetOrder(6)
				If SD3->(DbSeek(xFilial("SD3")+Dtos(oModelTFS:GetValue("TFS_DTAPON")/*aDados[2][nCntFor][15]*/)+ oModelTFS:GetValue("TFS_NUMMOV")/*aDados[2][nCntFor][14]*/))	//Posiciona na movimentação
					aadd(aLinha,{"D3_EMISSAO"   ,SD3->D3_EMISSAO ,NIL})										//recebe no array a data de movimentação
					aadd(aLinha,{"INDEX"			,6					, NIL})
					MATA240(aLinha,5)		//Executa extorno da movimentação
					If !lMsErroAuto
						DbSelectArea("TFS")
						DbSetOrder(1)
						If TFS->(DbSeek(xFilial("TFS")+FWFLDGET("TFS_CODIGO")))
							lRetorno	:=	At890Extrn(TFS->TFS_QUANT, "TFG", TFS->TFS_CODTFG)
						EndIf
						ConOut(STR0016) //"Estorno com sucesso!"
					Else
						ConOut(STR0017) //"Erro no Estorno!"
						MostraErro()
						lRetorno	:=	.F.
					EndIf
				EndIf
			EndIf
		EndIf
		aLinha := {}
	Else		//Se a linha foi deletada e já foi apurado.
		oModelTFS:UnDeleteLine()
		Help(,, STR0002,, STR0018+ oModelTFS:GetValue("TFS_CODTFG")/*aDados[2][nCntFor][3]*/+STR0019, 1, 0)//"Apontamento"###"O Apontamento "###já foi apurado e não sofrerá alterações e nem movimentações
	EndIf
	FwRestRows( aSaveLines )	
Next nCntFor

For nCntFor := 1 To oModelTFT:Length()									//Percorrerá todo grid do material Operacional
	aLinha2:={}
	aLinha:={}
	oModelTFT:GoLine(nCntFor)
	aSaveLines	:= FWSaveRows()
	aDados	:= aClone(oModelTFT:GetOldData())
	If Empty(oModelTFT:GetValue("TFT_ITAPUR")/*aDados[2][nCntFor][16]*/)									//Verifica se ja foi apurado
		If (!oModelTFT:IsDeleted() .AND. !Empty(oModelTFT:GetValue("TFT_CODTFH")/*aDados[2][nCntFor][3]*/))
			aadd(aLinha,{"D3_FILIAL"    ,xFilial("SD3")			,NIL})		
			aadd(aLinha,{"D3_TM"     	,oModelTFT:GetValue("TFT_TM")/*aDados[2][nCntFor][13]*/	,NIL})
			aadd(aLinha,{"D3_COD"     	,oModelTFT:GetValue("TFT_PRODUT")/*aDados[2][nCntFor][4]*/ 	,NIL})
			aadd(aLinha,{"D3_QUANT"     ,oModelTFT:GetValue("TFT_QUANT")/*aDados[2][nCntFor][6]*/ 	,NIL})
			aadd(aLinha,{"D3_LOCAL"		,oModelTFT:GetValue("TFT_LOCAL")/*aDados[2][nCntFor][8]*/ 	,NIL})
			aadd(aLinha,{"D3_LOCALIZ"   ,oModelTFT:GetValue("TFT_LOCALI")/*aDados[2][nCntFor][9]*/ 	,NIL})
			aadd(aLinha,{"D3_CC"      	,oModelTFT:GetValue("TFT_CC")/*aDados[2][nCntFor][7]*/	,NIL})
			aadd(aLinha,{"D3_LOTECTL"   ,oModelTFT:GetValue("TFT_LOTECT")/*aDados[2][nCntFor][10]*/ ,NIL})
			aadd(aLinha,{"D3_NUMLOTE"   ,oModelTFT:GetValue("TFT_NUMLOT")/*aDados[2][nCntFor][11]*/ ,NIL})
			aadd(aLinha,{"D3_NUMSERI"   ,oModelTFT:GetValue("TFT_NUMSER")/*aDados[2][nCntFor][12]*/ ,NIL})	
			
			If !Empty(oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/)						//Verifica se tem número de movimentação-
				aadd(aLinha,{"D3_NUMSEQ"   ,oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/ ,NIL})
				DbSelectArea("TFT")
				DbSetOrder(1)
				If TFT->(DbSeek(xFilial("TFT")+ oModelTFT:GetValue("TFT_CODIGO")/*aDados[2][nCntFor][2]*/)) //busca TFT pelo código
					aLinha2:={}
					aadd(aLinha2,{TFT->TFT_FILIAL		})		
					aadd(aLinha2,{TFT->TFT_TM			})
					aadd(aLinha2,{Posicione("TFH", 1, xFilial("TFH") + TFT->TFT_CODTFH, "TFH_PRODUT")})
					aadd(aLinha2,{TFT->TFT_QUANT		})
					aadd(aLinha2,{TFT->TFT_LOCAL	 	})
					aadd(aLinha2,{TFT->TFT_LOCALI	 	})
					aadd(aLinha2,{TFT->TFT_CC			})
					aadd(aLinha2,{TFT->TFT_LOTECT	 	})
					aadd(aLinha2,{TFT->TFT_NUMLOT	 	})
					aadd(aLinha2,{TFT->TFT_NUMSER	 	})	
					aadd(aLinha2,{TFT->TFT_NUMMOV	 	})	
				EndIf
				lAlter	:=	At890Alt(aLinha2, aLinha)					//Se houve alteração 
				If lAlter
					DbSelectArea("SD3")
					DbSetOrder(6)
					If SD3->(DbSeek(xFilial("SD3")+Dtos(oModelTFT:GetValue("TFT_DTAPON")/*aDados[2][nCntFor][15]*/)+ oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/))
						aadd(aLinha,{"D3_EMISSAO"   ,SD3->D3_EMISSAO ,NIL})
						aadd(aLinha,{"INDEX"			,6						, NIL})
						MATA240(aLinha,5)
						If !lMsErroAuto
							DbSelectArea("TFT")
							DbSetOrder(1)
							If TFT->(DbSeek(xFilial("TFT")+FWFLDGET("TFT_CODIGO")))
								lRetorno	:=	At890Extrn(TFT->TFT_QUANT, "TFH", TFT->TFT_CODTFH)
							EndIf
							If lRetorno
								aLinha[12][2]:=dDataBase
								MATA240(aLinha,3)	
								If !lMsErroAuto
									lRetorno	:=	At890Apont(FWFLDGET("TFT_QUANT"), "TFH", FWFLDGET("TFT_CODTFH"))
									If lRetorno
										ConOut(STR0013) //"Inclusao com sucesso!"
										oModelTFT:GoLine(nCntFor)
										oModelTFT:LoadValue("TFT_NUMMOV",SD3->D3_NUMSEQ)
										oModelTFT:LoadValue("TFT_DTAPON",dDataBase)
									EndIf
								Else
									ConOut(STR0014) //"Erro na inclusão!"
									MostraErro()
									lRetorno	:=	.F.
								EndIf
							EndIf
						Else
							ConOut(STR0015) //"Erro na Alteração!"
							MostraErro()
							lRetorno	:=	.F.
						EndIf
					EndIf
				EndIf
			Else
				MATA240(aLinha,3)	
				If !lMsErroAuto
					lRetorno	:=	At890Apont(FWFLDGET("TFT_QUANT"), "TFH", FWFLDGET("TFT_CODTFH"))
					If lRetorno
						ConOut(STR0013) //"Inclusao com sucesso!"
						oModelTFT:GoLine(nCntFor)
						oModelTFT:LoadValue("TFT_NUMMOV",SD3->D3_NUMSEQ)
					EndIf
				Else
					ConOut(STR0014) //"Erro na inclusão!"
					MostraErro()
					lRetorno	:=	.F.
				EndIf		
			EndIf
		Else
		///tratar extorno aqui.
			If !Empty(oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/) .AND. !Empty(oModelTFT:GetValue("TFT_CODTFH")/*aDados[2][nCntFor][3]*/)
				aadd(aLinha,{"D3_FILIAL"    ,xFilial("SD3")			,NIL})		
				aadd(aLinha,{"D3_TM"     	,oModelTFT:GetValue("TFT_TM")/*aDados[2][nCntFor][13]*/	,NIL})
				aadd(aLinha,{"D3_COD"     	,oModelTFT:GetValue("TFT_PRODUT")/*aDados[2][nCntFor][4]*/ 	,NIL})
				aadd(aLinha,{"D3_QUANT"     ,oModelTFT:GetValue("TFT_QUANT")/*aDados[2][nCntFor][6]*/ 	,NIL})
				aadd(aLinha,{"D3_LOCAL"		,oModelTFT:GetValue("TFT_LOCAL")/*aDados[2][nCntFor][8]*/ 	,NIL})
				aadd(aLinha,{"D3_LOCALIZ"   ,oModelTFT:GetValue("TFT_LOCALI")/*aDados[2][nCntFor][9]*/ 	,NIL})
				aadd(aLinha,{"D3_CC"      	,oModelTFT:GetValue("TFT_CC")/*aDados[2][nCntFor][7]*/	,NIL})
				aadd(aLinha,{"D3_LOTECTL"   ,oModelTFT:GetValue("TFT_LOTECT")/*aDados[2][nCntFor][10]*/ ,NIL})
				aadd(aLinha,{"D3_NUMLOTE"   ,oModelTFT:GetValue("TFT_NUMLOT")/*aDados[2][nCntFor][11]*/ ,NIL})
				aadd(aLinha,{"D3_NUMSERI"   ,oModelTFT:GetValue("TFT_NUMSER")/*aDados[2][nCntFor][12]*/ ,NIL})	
				aadd(aLinha,{"D3_NUMSEQ"   ,oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/ ,NIL})
				DbSelectArea("SD3")
				DbSetOrder(6)
				If SD3->(DbSeek(xFilial("SD3")+Dtos(oModelTFT:GetValue("TFT_DTAPON")/*aDados[2][nCntFor][15]*/)+ oModelTFT:GetValue("TFT_NUMMOV")/*aDados[2][nCntFor][14]*/))
					aadd(aLinha,{"D3_EMISSAO"   ,SD3->D3_EMISSAO ,NIL})
					aadd(aLinha,{"INDEX"			,6						, NIL})
					MATA240(aLinha,5)
					If !lMsErroAuto
						DbSelectArea("TFT")
						DbSetOrder(1)
						If TFT->(DbSeek(xFilial("TFT")+FWFLDGET("TFT_CODIGO")))
							lRetorno	:=	At890Extrn(TFT->TFT_QUANT, "TFH", TFT->TFT_CODTFH)
						EndIf
						ConOut(STR0016) //"Estorno com sucesso!"
					Else
						ConOut(STR0017) //"Erro no Estorno!"
						MostraErro()
						lRetorno	:=	.F.
					EndIf
				EndIf
			EndIf
		EndIf
		aLinha := {}
	Else
		oModelTFT:UnDeleteLine()
		Help(,, STR0002,, STR0018+ oModelTFT:GetValue("TFT_CODTFH")/*aDados[2][nCntFor][3]*/+STR0019, 1, 0)//"Apontamento"###"O Apontamento "###" já foi apurado e não sofrerá alterações e nem movimentações
	EndIf
	FwRestRows( aSaveLines )	
Next nCntFor	 
RestArea(aArea)
Return (lRetorno)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890Apont

Realiza a Gravação dos dados utilizando a ExecAuto MATA240 para inclusão de apontamentos
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param nQuApnt: Quantidade que se deseja apontar.
@param cAliasMat: O "alias" que se deseja, podendo ser da TFG para matériais operacionais e TFH para os matériais de Consumo.
@param cCodMat: Código do Material a ser apontado.

@return lRet: Retorna .T. quando o saldo do material foi suficiente para suprir a quantidade do apontamento.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890Apont(nQuApnt, cAliasMat, cCodMat)
Local aArea	:= GetArea()
Local nQuApont	:=	nQuApnt
Local cCodigo		:=	cCodMat
Local lRet			:= .F.

DbSelectArea(cAliasMat)
DbSetOrder(1)
If (cAliasMat)->(DbSeek(xFilial(cAliasMat)+cCodigo))
	If cAliasMat == "TFG" .AND. (cAliasMat)->TFG_SLD >= nQuApont
		RecLock(cAliasMat,.F.)
		(cAliasMat)->TFG_SLD	:=	(cAliasMat)->TFG_SLD - nQuApont
		MsUnlock()
		lRet:=.T.
	ElseIf cAliasMat == "TFH" .AND. (cAliasMat)->TFH_SLD >= nQuApont
		RecLock(cAliasMat,.F.)
		(cAliasMat)->TFH_SLD	:=	(cAliasMat)->TFH_SLD - nQuApont
		MsUnlock()
		lRet:=.T.
	Else
		HELP(,,'Saldo',,STR0020)//"Saldo insuficiente para esta quantidade!"
		lRet:= .F.
	EndIf
EndIf
RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890Extrn

Realiza a Gravação dos dados utilizando a ExecAuto MATA240 para extorno de apontamentos
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param nQuApnt: Quantidade que se deseja apontar.
@param cAliasMat: O "alias" que se deseja, podendo ser da TFG para matériais operacionais e TFH para os matériais de Consumo.
@param cCodMat: Código do Material a ser apontado.

@return lRet: Retorna .T. quando o extorno for realizado.
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890Extrn(nQuApnt, cAliasMat, cCodMat)
Local aArea	:= GetArea()	
Local nQuApont	:=	nQuApnt
Local cCodigo		:=	cCodMat
Local lRet			:= .F.
DbSelectArea(cAliasMat)
DbSetOrder(1)
If (cAliasMat)->(DbSeek(xFilial(cAliasMat)+cCodigo))
	If cAliasMat == "TFG"
		RecLock(cAliasMat,.F.)
		(cAliasMat)->TFG_SLD	:=	(cAliasMat)->TFG_SLD + nQuApont 	
		MsUnlock()
		lRet:=.T.
	ElseIf cAliasMat == "TFH"
		RecLock(cAliasMat,.F.)
		(cAliasMat)->TFH_SLD	:=	(cAliasMat)->TFH_SLD + nQuApont
		MsUnlock()
		lRet:=.T.
	EndIf
EndIf
RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890Alt

Realiza a Gravação dos dados utilizando a ExecAuto MATA240 para extorno de apontamentos
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param aDdBnc: Array com informações do Banco
@param aDdGrid:Array com informações da linha do Grid

@return lRet: Retorna .T. quando encontrou valores diferentes nos arrays.
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890Alt(aDdBnc, aDdGrid)//Teve alteração
Local nCont	:= 0
Local lRet	:= .F.
For nCont := 1 To Len(aDdBnc)
	If	aDdBnc[nCont][1]!=aDdGrid[nCont][2]
		lRet	:= .T.
	EndIf
Next nCont

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890GetLegend

Cria as informações referentes a legenda do grid de material de consumo.

@author  Serviços
@since 	  31/10/13
@version P11 R9
@return lRet: Retorna .T. quando a criação foi bem sucedida.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890GetLg()
Local	oLegenda := FwLegend():New()
       If	lLegend         
               oLegenda:Add('','GREEN',STR0021)	//"Apontamento não apurado"
               oLegenda:Add('','RED',STR0022)			//"Apontamento Apurado"
               oLegenda:View()
               DelClassIntf()
       EndIf                                                                                                                                   
Return .T.

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890LgTFT

Atribui a cor verde nos apontamento do material de consumo que não foram apurados e vermelho no que já foram apurados.
@author  	Serviços
@since 	  	31/10/13
@version	P11 R9
@return 	br_verde para o apontamento que não foi apurado
@return 	br_vermelho par ao apontamento já apurado
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890LgTFT()
Local cCor
If Empty(TFT->TFT_ITAPUR)
	cCor	:= 'br_verde'
Else
	cCor	:=  'br_vermelho'
EndIf
Return cCor
//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890LgTFS

Atribui a cor verde nos apontamento do material operacional que não foram apurados e vermelho no que já foram apurados.
@author 	Serviços
@since 		31/10/13
@version 	P11 R9
@return 	br_verde para o apontamento que não foi apurado
@return 	br_vermelho par ao apontamento já apurado
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890LgTFS()
Local cCor
If Empty(TFS->TFS_ITAPUR)
	cCor	:=	'br_verde'
Else
	cCor	:=	'br_vermelho'
EndIf
return cCor

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890SdTFT

Inicializador do campo Saldo do material de consumo
@author 	Serviços
@since 		31/10/13
@version 	P11 R9
@Param		ExpO:Modelo de Dados da Tela de Locais de Atendimento

@return O saldo atual do material selecionado
/*/
//-------------------------------------------------

Function At890SdTFT(oModel)
Local nSld	:= 0
Local aArea	:= GetArea()
Local cProdut	:= ""
If oModel:GetModel( "TFTGRID" ):Length()>0
	cProdut:=FWFLDGET("TFT_CODTFH")
Else
	DbSelectArea("TFH")
	DbSetOrder(1)
	If TFH->(DbSeek(xFilial("TFH")+TFT->TFT_CODTFH))	
		nSld:=TFH->TFH_SLD
	EndIf
EndIf
RestArea(aArea)
Return nSld

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890SdTFS()

Inicializador do campo Saldo do material operacional
@author 	Serviços
@since 		31/10/13
@version 	P11 R9
@Param		ExpO:Modelo de Dados da Tela de Locais de Atendimento

@return O saldo atual do material selecionado
/*/
//-------------------------------------------------

Function At890SdTFS(oModel)
Local nSld	:= 0
Local aArea	:= GetArea()
Local cProdut	:= ""

If oModel:GetModel( "TFSGRID" ):Length()>0
	cProdut:=FWFLDGET("TFS_CODTFG")
Else
	DbSelectArea("TFG")
	DbSetOrder(1)
	If TFG->(DbSeek(xFilial("TFG")+TFS->TFS_CODTFG))	
		nSld:=TFG->TFG_SLD
	EndIf
EndIf
RestArea(aArea)
Return nSld

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890SdTFS()

Inicializador do campo Saldo do material operacional
@author 	Serviços
@since 		31/10/13
@version 	P11 R9
@Param		ExpO:Modelo de Dados da Tela de Locais de Atendimento

@return O saldo atual do material selecionado
/*/
//-------------------------------------------------
Static Function InitDados( oModel )
Local cProdTFT:=""
Local cProdTFS:=""
Local cDescTFT:=""
Local cDescTFS:=""
Local nX:=""
Local cDesLoc	:= ""
Local cMunic	:= ""
Local cEstado	:= ""

cDesLoc	:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_DESCRI")
cMunic		:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_MUNIC" )
cEstado	:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_ESTADO" )

oModel:LoadValue("TFLMASTER", "TFL_DESLOC", cDesLoc)               
oModel:LoadValue("TFLMASTER", "TFL_MUNIC", cMunic)                
oModel:LoadValue("TFLMASTER", "TFL_ESTADO", cEstado)               

For nX := 1 To oModel:GetModel( "TFSGRID" ):Length()        	
	oModel:GetModel( "TFSGRID" ):GoLine(nX)
	If !Empty(FwFldGet("TFS_CODTFG"))  
		cProdTFS:=At890PrTFS()
	    At890Set(oModel:GetModel("TFSGRID"), "TFS_PRODUT", cProdTFS )
	    cDescTFS:=At890DcTFS()
	    At890Set(oModel:GetModel("TFSGRID"), "TFS_DPROD", cDescTFS )	
	EndIf     	
Next nX	

For nX := 1 To oModel:GetModel( "TFTGRID" ):Length()  
	oModel:GetModel( "TFTGRID" ):GoLine(nX)
	If !Empty(FwFldGet("TFT_CODTFH"))      	 
	    cProdTFT:=At890PrTFT() 
		At890Set(oModel:GetModel("TFTGRID"), "TFT_PRODUT", cProdTFT )
		cDescTFT:=	At890DcTFT()
		At890Set(oModel:GetModel("TFTGRID"), "TFT_DPROD", cDescTFT )   		
	EndIf     	
Next nX	

Return (Nil)

Static Function At890Set(oModel, cField, xValue)
	Local lRet := .T.
	If oModel:GetOperation() == MODEL_OPERATION_VIEW
		oModel:LoadValue( cField, xValue )
	Else
		lRet := oModel:SetValue( cField, xValue )
	EndIf
Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At870Cols

Colunas para o browse com os dados do Local x Orçamento
@author Serviços
@since 02/12/2013
@version P11 R9

@param		ExpC1 - Alias utilizado para o retorno das colunas	
@return	nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890Cols(cAliasPro)

Local nI			:= 0 
Local aArea		:= GetArea()
Local aColumns	:= {}

Local aCampos 	:= { 	"ADY_OPORTU", "TFL_CONTRT", "TFL_LOCAL", "ABS_DESCRI", "ABS_MUNIC",;
							"ABS_ESTADO", "TFL_DTINI","TFL_DTFIM" }
							
DbSelectArea("SX3")
SX3->(DbSetOrder(2))

For nI:=1 To Len(aCampos)

	If SX3->(dbSeek(aCampos[nI]))
	
		cCampo := AllTrim(SX3->X3_CAMPO)
		
		AAdd(aColumns,FWBrwColumn():New())
		nLinha := Len(aColumns)
	   	aColumns[nLinha]:SetType(SX3->X3_TIPO)
	   	aColumns[nLinha]:SetTitle(X3Titulo())
		aColumns[nLinha]:SetSize(SX3->X3_TAMANHO)
		aColumns[nLinha]:SetDecimal(SX3->X3_DECIMAL)
		
		If SX3->X3_TIPO == "D"
			aColumns[nLinha]:SetData(&("{|| sTod(" + cCampo + ")}"))		
		Else
			aColumns[nLinha]:SetData(&("{||" + cCampo + "}"))	
		EndIf
		
	EndIf
	
Next nI

SX3->(dbCloseArea())

RestArea(aArea)

Return(aColumns)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890Query

Query com os dados do Local x Orçamento
@author Serviços
@since 02/12/2013
@version P11 R9
	
@return	nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890Query

Local cQuery := ""

cQuery += "SELECT ADY_OPORTU, TFL_CONTRT,TFL_CODIGO, TFL_LOCAL, ABS_DESCRI, ABS_MUNIC, ABS_ESTADO, TFL_DTINI,TFL_DTFIM"
 
cQuery += " FROM " + RetSqlName("TFL")

cQuery += " INNER JOIN " + RetSqlName("CN9")
cQuery += " ON CN9_FILIAL = '" + xFilial("CN9") + "' AND"
cQuery += " TFL_CONTRT = CN9_NUMERO  AND"  
cQuery += " TFL_CONREV = CN9_REVISA"

cQuery += " INNER JOIN " + RetSqlName("TFJ")
cQuery += " ON TFJ_FILIAL = '" + xFilial("TFJ") + "' AND"
cQuery += " TFL_CODPAI = TFJ_CODIGO"  
 
cQuery += " INNER JOIN " + RetSqlName("ABS")
cQuery += " ON ABS_FILIAL = '" + xFilial("ABS") + "' AND"
cQuery += " TFL_LOCAL = ABS_LOCAL" 

cQuery += " INNER JOIN " + RetSqlName("ADY")
cQuery += " ON ADY_FILIAL = '" + xFilial("ADY") + "' AND"
cQuery += " TFJ_PROPOS = ADY_PROPOS"  
 
cQuery += " WHERE CN9_SITUAC = '05'"
cQuery += " AND TFJ_STATUS = 1"
cQuery += " AND "+RetSqlName("TFL")+".D_E_L_E_T_ = ''"
cQuery += " AND "+RetSqlName("CN9")+".D_E_L_E_T_ = ''"
cQuery += " AND "+RetSqlName("TFJ")+".D_E_L_E_T_ = ''"
cQuery += " AND "+RetSqlName("ABS")+".D_E_L_E_T_ = ''"
cQuery += " AND "+RetSqlName("ADY")+".D_E_L_E_T_ = ''"

cQuery += " ORDER BY ADY_OPORTU"


Return(cQuery)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890Apon

Inícia a página de apontamento
@author Serviços
@param cCodTFL - Código a ser buscado na tabela TFL
@since 02/12/2013
@version P11 R9
	
@return	lRet- valor true quando tudo ocorrer de acordo
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890Apon(cCodTFL)	
Local aArea := GetArea()
Local cAliasTFL	:="TFL"
Local lRet := .F.

Private INCLUI := .F.
Private ALTERA := .T.
PRIVATE EXCLUI := .F.

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea(cAliasTFL)
TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
If (cAliasTFL)->(DbSeek(xFilial("TFL")+cCodTFL))			
	FWExecView(Upper(STR0001),"VIEWDEF.TECA890",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)//"Apontamento de Materiais"
	lRet:=.T.
Else
	Help( ' ', 1, 'TECA890', , STR0026, 1, 0 )	//
EndIf
RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890PosVal

Inícia a página de apontamento
@author Serviços
@param cCodTFL - Código a ser buscado na tabela TFL
@since 02/12/2013
@version P11 R9
	
@return	lRet- valor true quando tudo ocorrer de acordo
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890PosVal(oMdlG,nLine,cAcao,cCampo,cIdent)
Local lRet := .T.
Local aSaveLines := FWSaveRows() 
	
If !Empty(FwFldGet(cCampo)) .AND.  cAcao == "DELETE"
	lRet:=.F.
	Help(,,'AT890DEL',,STR0027,1,0)//"Apontamento já apurado! Não pode ser deletado"
EndIf

FwRestRows( aSaveLines )		
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890ValdQnt

Valida campo quantidade
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9
@param nQuApnt: Quantidade que se deseja apontar.
@param cAliasMat: O "alias" que se deseja, podendo ser da TFG para matériais operacionais e TFH para os matériais de Consumo.
@param cCodMat: Código do Material a ser apontado.

@return lRet: Retorna .T. quando o saldo do material foi suficiente para suprir a quantidade do apontamento.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890ValdQnt(nQuApnt, cAliasMat, cCodMat)
Local aArea	:= GetArea()
Local cCodigo		:=	cCodMat
Local lRet			:= .F.
Local oModel	:= FWModelActive()
Local oModelTFS	:= oModel:GetModel("TFSGRID")
Local oModelTFT	:= oModel:GetModel("TFTGRID")
Local nQuant	:=0
Local nQuantant	:= 0
Local nX:=1
Local nSld:=0
Local cProdut:=""
Local aSaveLines := FWSaveRows()

DbSelectArea(cAliasMat)
DbSetOrder(1)
If (cAliasMat)->(DbSeek(xFilial(cAliasMat)+cCodigo))
	If cAliasMat == "TFG" 
		cProdut:= oModelTFS:GetValue("TFS_CODTFG")	
		For nX := 1 To oModelTFS:Length() 
			oModelTFS:GoLine(nX)
			If oModelTFS:GetValue("TFS_CODTFG")==cProdut .AND. !oModelTFS:IsDeleted()
				nQuant:=nQuant+oModel:GetModel("TFSGRID"):GetValue("TFS_QUANT")
				nQuantant:= nQuantant+Posicione("TFS", 1, xFilial("TFS") + oModelTFS:GetValue("TFS_CODIGO"), "TFS_QUANT")
			EndIf
		Next nX
		If (cAliasMat)->TFG_SLD + nQuantant - nQuant >= 0
			lRet:=.T.
			nSld:= (cAliasMat)->TFG_SLD + nQuantant - nQuant 
			For nX := 1 To oModelTFS:Length() 
				oModelTFS:GoLine(nX)
				If oModelTFS:GetValue("TFS_CODTFG")=cProdut 
					 oModelTFS:LoadValue("TFS_SLDTTL", nSld )
				EndIf
			Next nX	
		Else
			HELP(,,'Saldo',,STR0020)//"Saldo insuficiente para esta quantidade!"
			lRet:= .F.
		EndIf		
	ElseIf cAliasMat == "TFH" 
		cProdut:=oModelTFT:GetValue("TFT_CODTFH")
		For nX := 1 To oModel:GetModel( "TFTGRID" ):Length() 
			oModelTFT:GoLine(nX)
			If oModelTFT:GetValue("TFT_CODTFH")=cProdut .AND. !oModelTFT:IsDeleted()
				nQuant:=nQuant+oModel:GetModel("TFTGRID"):GetValue("TFT_QUANT")
				nQuantant:= nQuantant+Posicione("TFT", 1, xFilial("TFT") + FWFLDGET("TFT_CODIGO"), "TFT_QUANT")
			EndIf
		Next nX
		If (cAliasMat)->TFH_SLD + nQuantant - nQuant >= 0
			lRet:=.T.
			nSld:= (cAliasMat)->TFH_SLD + nQuantant - nQuant 
			For nX := 1 To oModel:GetModel( "TFTGRID" ):Length() 
				oModelTFT:GoLine(nX)
				If oModelTFT:GetValue("TFT_CODTFH")=cProdut
					oModel:LoadValue("TFTGRID", "TFT_SLDTTL", nSld )
				EndIf
			Next nX	
		Else
			HELP(,,'Saldo',,STR0020)//"Saldo insuficiente para esta quantidade!"
			lRet:= .F.
		EndIf
	EndIf
EndIf
FwRestRows( aSaveLines )
RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890LinhaOK

Valida campos referentes a estoque
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9

@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------


Function At890LinhaOK()
Local aArray		:= {}
Local nX			:= 0
Local lRet			:= .T.
Local nQtd			:= 0
Local aArea		:= GetArea()

If	!Empty(FWFLDGET("TFT_LOTECT")) .OR.; 
	!Empty(FWFLDGET("TFT_NUMLOT")) .OR.;
	!Empty(FWFLDGET("TFT_LOCALI")) .OR.;
	!Empty(FWFLDGET("TFT_NUMSER"))
 
	aArray := SldPorLote(FWFLDGET("TFT_PRODUT"),FWFLDGET("TFT_LOCAL"),FWFLDGET("TFT_QUANT"),NIL,FWFLDGET("TFT_LOTECT"),FWFLDGET("TFT_NUMLOT"),FWFLDGET("TFT_LOCALI"),FWFLDGET("TFT_NUMSER"))
	For nX := 1 to Len(aArray)
		nQtd += aArray[nX, 5]
	Next nX
	
Else
	dbSelectArea("SB2")
	dbSetOrder(1)	
	If (!DbSeek(xFilial("SB2")+FWFLDGET("TFT_PRODUT")+FWFLDGET("TFT_LOCAL")) )
		lRet := .F.
	Else
		nQtd := SaldoSB2()
	EndIf
EndIf
				      
If nQtd < FWFLDGET("TFT_QUANT") 
	lRet := .F.
	Help(,,STR0030,,STR0031,1,0)//"Saldo Insuficiente" #	"Saldo Insuficiente para realizar a movimentação com estas informações de estoque"
EndIf

RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890LnOKTFS

Valida campos referentes a estoque
no Modulo Estoque
@author  Serviços
@since 	  31/10/13
@version P11 R9

@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890LnOKTFS()
Local aArray		:= {}
Local nX			:= 0
Local lRet			:= .T.
Local nQtd			:= 0
Local aArea		:= GetArea()

If	!Empty(FWFLDGET("TFS_LOTECT")) .OR.; 
	!Empty(FWFLDGET("TFS_NUMLOT")) .OR.;
	!Empty(FWFLDGET("TFS_LOCALI")) .OR.;
	!Empty(FWFLDGET("TFS_NUMSER"))
 
	aArray := SldPorLote(FWFLDGET("TFS_PRODUT"),FWFLDGET("TFS_LOCAL"),FWFLDGET("TFS_QUANT"),NIL,FWFLDGET("TFS_LOTECT"),FWFLDGET("TFS_NUMLOT"),FWFLDGET("TFS_LOCALI"),FWFLDGET("TFS_NUMSER"))
	For nX := 1 to Len(aArray)
		nQtd += aArray[nX, 5]
	Next nX
	
Else
	dbSelectArea("SB2")
	dbSetOrder(1)	
	If (!DbSeek(xFilial("SB2")+FWFLDGET("TFS_PRODUT")+FWFLDGET("TFS_LOCAL")) )
		lRet := .F.
	Else
		nQtd := SaldoSB2()
	EndIf
EndIf
				      
If nQtd < FWFLDGET("TFS_QUANT") 
	lRet := .F.
	Help(,,STR0030,,STR0031,1,0)//"Saldo Insuficiente" #	"Saldo Insuficiente para realizar a movimentação com estas informações de estoque"
EndIf

RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  Teca890VLV

Valida campos 
@author  Serviços
@since 	  06/08/14
@version P11 R9

@return lRet: Retorna .T. estiver ok.
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function Teca890VLV(oMdlVld,cCampo,xValueNew,nLine,xValueOld)
Local lRet := .F.

If cCampo == "TFT_TM"
	lRet := ExistCpo("SF5", xValueNew, 1)
EndIf 

Return lRet
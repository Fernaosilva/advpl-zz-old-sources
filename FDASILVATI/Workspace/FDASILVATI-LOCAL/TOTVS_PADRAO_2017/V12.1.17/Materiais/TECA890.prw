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
Local cQuery	:= ""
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

//Filtros
oBrowse:SetUseFilter(.T.)
oBrowse:SetFieldFilter(aColumns[2])

oBrowse:SetColumns(aColumns[1])
	
oBrowse:AddButton(STR0001,; //"Alocação de atendentes"
		{|| MsgRun(STR0024,STR0025,{|| At890Apon((cAliasPro)->TFL_CODIGO, (cAliasPro)->TFJ_GESMAT)} ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde" 						 

oBrowse:AddButton(STR0032,; //"Retorno Material de Implantação" 
		{|| MsgRun(STR0024,STR0025,{|| At890RtMip((cAliasPro)->TFL_CODIGO, (cAliasPro)->TFL_CONTRT, (cAliasPro)->TFJ_GESMAT) } ) },,,,.F.,1)// "Montando os componentes visuais..."##"Aguarde" 						 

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
Local bDcommit 	  := {|oModel| At890Commit(oModel)}
Local aAux4	      :=	{}
lLegend			  := .T.

//Criação dos Campos
oStrGrdMtCn:AddField(STR0003,STR0003,'TFT_SIT','BT',1,0,{||At890GetLg()}/*bValid*/,/*bWhen*/, /*aValues*/, .F., {|| At890LgTFT()},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Status"
oStGrdMtImp:AddField(STR0003,STR0003,'TFS_SIT','BT',1,0,{||At890GetLg()}/*bValid*/,/*bWhen*/, /*aValues*/, .F., {|| At890LgTFS()},/*lKey*/, /*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Status"

oStrGrdMtCn:AddField(STR0004,STR0004,'TFT_SLDTTL','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., /* */,/*lKey*/, .F./*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Saldo"
oStGrdMtImp:AddField(STR0004,STR0004,'TFS_SLDTTL','N',11,2,/* */,/*bValid*/, /*bWhen*/, .F., /* */,/*lKey*/, .F./*lNoUpd*/, .T./*lVirtual*/,/*cValid*/)//"Saldo"

//When dos campos
oStGrdMtImp:SetProperty("*",MODEL_FIELD_WHEN,{|| Empty(FwFldGet("TFS_ITAPUR")) })
oStGrdMtImp:SetProperty("TFS_PRODUT",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFS_ITAPUR")) .OR.  Empty(FwFldGet("TFS_ITAPUR")) })
oStGrdMtImp:SetProperty("TFS_DPROD",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFS_ITAPUR")) .OR.  Empty(FwFldGet("TFS_ITAPUR"))})

oStrGrdMtCn:SetProperty("*",MODEL_FIELD_WHEN,{|| Empty(FwFldGet("TFT_ITAPUR")) })
oStrGrdMtCn:SetProperty("TFT_PRODUT",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFT_ITAPUR")) .OR.  Empty(FwFldGet("TFT_ITAPUR"))})
oStrGrdMtCn:SetProperty("TFT_DPROD",MODEL_FIELD_WHEN,{|| !Empty(FwFldGet("TFT_ITAPUR")) .OR. Empty(FwFldGet("TFT_ITAPUR"))})

//Validação dos campos
oStrGrdMtCn:SetProperty("TFT_PRODUT",MODEL_FIELD_VALID,{|| At890TWYVld(FWFLDGET("TFT_PRODUT")) })
oStGrdMtImp:SetProperty("TFS_PRODUT",MODEL_FIELD_VALID,{|| At890TWYVld(FWFLDGET("TFS_PRODUT")) })

oStrGrdMtCn:SetProperty("TFT_LOCALI",MODEL_FIELD_VALID,{|| .T. /*ExistCpo("SBE",FwFldGet("TFT_LOCAL")+FwFldGet("TFT_LOCALI"),1)*/ })

oStrGrdMtCn:SetProperty("TFT_QUANT",MODEL_FIELD_VALID,{|| At890ValdQnt(FWFLDGET("TFT_QUANT"), "TFH", FWFLDGET("TFT_CODTFH")) })
oStGrdMtImp:SetProperty("TFS_QUANT",MODEL_FIELD_VALID,{|| At890ValdQnt(FWFLDGET("TFS_QUANT"), "TFG", FWFLDGET("TFS_CODTFG")) })
oStGrdMtImp:SetProperty( "TFS_DPROD", MODEL_FIELD_INIT, {|oMdl| Posicione("SB1", 1, xFilial("SB1") + TFS->TFS_PRODUT ,"B1_DESC")}  )



//Criação dos Gatilhos
aAux4 := FwStruTrigger("TFT_CODTFH","TFT_PRODUT","At890DcTFT(),At890SlTFH(),At890PrTFT()",.F.,Nil,Nil,Nil) 					//Gatilho do material de consumo, preenche produto, descrição do produto e saldo
oStrGrdMtCn:AddTrigger(aAux4[1],aAux4[2],aAux4[3],aAux4[4])

aAux4 := FwStruTrigger("TFS_CODTFG","TFS_PRODUT","At890DcTFS(),At890SlTFG(),At890PrTFS()",.F.,Nil,Nil,Nil) 					//Gatilho do material de consumo, preenche produto, descrição do produto e saldo
oStGrdMtImp:AddTrigger(aAux4[1],aAux4[2],aAux4[3],aAux4[4])

oModel := MPFormModel():New('TECA890',/*bPreValidacao*/,/*bPosValidacao*/,bDcommit,/*bCancel*/)
oModel:AddFields('TFLMASTER',/*cOwner*/,oStruTFL,/*bPreValidacao*/,/*bPosValidacao*/,/*bFieldAbp*/,/*bCarga*/,/*bFieldTfl*/)
 
oModel:AddGrid('TFTGRID', 'TFLMASTER',oStrGrdMtCn,{|oMdlG,nLine,cAcao,cCampo| At890PosVal(oMdlG,nLine,cAcao,"TFT_ITAPUR","TFT",cCampo)}/*bPreValidacao*/,{|| At890LinhaOK()},/*bCarga*/,/*bPost*/,/*bLoad*/)
oModel:SetRelation('TFTGRID', {{'TFT_FILIAL', 'xFilial("TFT")'}, {'TFT_CODTFL', 'TFL_CODIGO'}}, TFT->(IndexKey(1)))

oModel:AddGrid('TFSGRID', 'TFLMASTER',oStGrdMtImp,{|oMdlG,nLine,cAcao,cCampo| At890PosVal(oMdlG,nLine,cAcao,"TFS_ITAPUR","TFS",cCampo)}/*bPreValidacao*/,{|| At890LnOKTFS()},/*bCarga*/,/*bPost*/,/*bLoad*/)
oModel:SetRelation('TFSGRID', {{'TFS_FILIAL', 'xFilial("TFS")'}, {'TFS_CODTFL', 'TFL_CODIGO'}}, TFS->(IndexKey(1)))

oModel:GetModel('TFLMASTER'):SetDescription('TFL')
oModel:GetModel('TFLMASTER'):SetOnlyView(.T.)

oModel:GetModel('TFSGRID'):SetDescription('TFS')
oModel:GetModel('TFTGRID'):SetDescription('TFT')
oModel:GetModel('TFSGRID'):SetOptional(.T.)
oModel:GetModel('TFTGRID'):SetOptional(.T.)

oModel:setDescription(STR0001)//"Apontamento de Materiais"

//Filtra o grid de implantação pra não carregar movimentos de devolução
oModel:GetModel('TFSGRID'):SetLoadFilter({{'TFS_MOV',"'1'",MVC_LOADFILTER_EQUAL}})

oModel:SetActivate( {|oModel| InitDados( oModel ) } )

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
Local nOperation 	:= oModel:GetOperation()

oView := FWFormView():New()
oView:SetModel(oModel)

//Remove o campo da View
oStrGrdImp:RemoveField("TFS_MOV")

//Campo virtual que indicará se o apontamento do material de consumo foi ou não apurado. 
oStrGrdMtCn:AddField( 'TFT_SIT', ;	// cIdField
       				'01', ; 		// cOrdem
                    STR0003, ;		// cTitulo
                    STR0003, ;		// cDescric
                    {}, ;			// aHelp
                   	'BT', ; 		// cType
                   	'', ; 			// cPicture
       				Nil, ; 			// nPictVar
                    Nil, ; 			// Consulta F3
                    .T., ; 			// lCanChange
                    '', ; 			// cFolder
                    Nil, ; 			// cGroup
                    Nil, ; 			// aComboValues
                    Nil, ; 			// nMaxLenCombo
                    Nil, ; 			// cIniBrow
                    .T., ; 			// lVirtual
                    Nil ) 			// cPictVar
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
Local cProdut 			:= ""
Local cPesq				:= Space(TamSX3("TFT_CODTFH")[1])
Local oPesqui			:= Nil //Objeto Pesquisa
Local oModel            := Nil //Modelo atual
Local oDlgCmp           := Nil //Dialog
Local oPanel            := Nil //Objeto Panel
Local oFooter           := Nil //Rodapé
Local oListBox          := Nil //Grid campos
Local oOk               := Nil //Objeto Confirma 
Local oCancel           := Nil //Objeto Cancel

aCmpBco := At890QryMC()

If !Empty(aCmpBco)

      //  Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
      Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
                  
      //Cria o Panel de pesquisa
      @ 000, 000 MsPanel oPesqui Of oDlgCmp Size 000, 012 // Coordenada para o panel
      oPesqui:Align   := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
       
      @ 02,147 SAY STR0063 SIZE 70,30 PIXEL OF oPesqui//"Cod. Mat. Cons: " 
      
      @ 001,190 GET oPesqui VAR cPesq SIZE 25,03 OF oDlgCmp PIXEL
            
      @ 001,227 BUTTON STR0055 SIZE 50,10 ACTION {|| At890Find(cPesq, oListBox, 1) } OF oDlgCmp PIXEL //"Pesquisar"
                  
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

Return FwFldGet("TFT_CODTFH")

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


	Local aArea		:= GetArea()
	Local aAreaSB1	:= SB1->(GetArea())
	Local aRet      := {}
	
	Local oModel    := FwModelActive()
	Local oMdlTFL	:= nil
	
	Local cAlias := GetNextAlias()
	Local cCond 	:= ''
	
	Local lOrcPrc := SuperGetMv("MV_ORCPRC",,.F.) 

	If ValType(oModel) == 'O' .and. oModel:GetId() == 'TECA890'
		
		oMdlTFL := oModel:GetModel('TFLMASTER')
		cCond	:= oMdlTFL:GetValue('TFL_CODIGO')
		
		If lOrcPrc //Orçamento com tabela de Precificação
			
			BeginSql Alias cAlias

				SELECT
					TFH_COD, 
					TFH_PRODUT
				
				FROM %table:TFL% TFL
				
				INNER JOIN %table:TFH% TFH
					 ON TFH.TFH_FILIAL = %xFilial:TFH%   
					AND TFH.TFH_CODPAI = TFL.TFL_CODIGO
				
				WHERE
					TFL.TFL_FILIAL = %xFilial:TFL% AND
					TFL.TFL_CODIGO = %Exp:cCond% AND  	
					TFL.%NotDel% AND
					TFH.%NotDel% 
			
			EndSql
			
		Else //orçamento Sem tabela de Precificação

			BeginSql Alias cAlias
				
				SELECT
					TFH_COD, 
					TFH_PRODUT
				
				FROM %table:TFL% TFL
				
				INNER JOIN %table:TFF% TFF
					 ON TFF.TFF_FILIAL = %xFilial:TFF%  
					AND TFF.TFF_CODPAI = TFL.TFL_CODIGO
				
				INNER JOIN %table:TFH% TFH
					 ON TFH.TFH_FILIAL = %xFilial:TFH%   
					AND TFH.TFH_CODPAI = TFF.TFF_COD
				
				WHERE
					TFL.TFL_FILIAL = %xFilial:TFL% AND
					TFL.TFL_CODIGO = %Exp:cCond% AND  	
					TFF.TFF_ENCE <> '1' AND
					TFL.%NotDel% AND
					TFF.%NotDel% AND
					TFH.%NotDel%  
					
			EndSql
		
		EndIf
			
	EndIf
	
	While !(cAlias)->(Eof())					 
	
		//faz dbseek na SB1 e ve se o produto existe lá para que seja aceito.
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		
		If SB1->(DbSeek(xFilial("SB1") + (cAlias)->TFH_PRODUT))
			
			aAdd(aRet,{(cAlias)->TFH_COD 	,;
				 (cAlias)->TFH_PRODUT 		,;
				 Posicione("SB1", 1, xFilial("SB1") + (cAlias)->TFH_PRODUT, "B1_DESC")})	
		EndIf				
		
		(cAlias)->(DbSkip())	

	EndDo
	
	(cAlias)->(DbCloseArea())
	
	RestArea(aAreaSB1)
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
Local cPesq				:= Space(TamSX3("TFS_CODTFG")[1])
Local oModel			:= Nil //Modelo atual
Local oDlgCmp			:= Nil //Dialog
Local oPanel			:= Nil //Objeto Panel
Local oFooter			:= Nil //Rodapé
Local oListBox			:= Nil //Grid campos
Local oOk				:= Nil //Objeto Confirma 
Local oCancel			:= Nil //Objeto Cancel
Local oPesqui			:= Nil //Objeto Pesquisa

aCmpBco := At890QryMI()

If !Empty(aCmpBco)

      //    Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela 
      Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
                  
      //Cria o Panel de pesquisa
      @ 000, 000 MsPanel oPesqui Of oDlgCmp Size 000, 012 // Coordenada para o panel
      oPesqui:Align   := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
      
      @ 02,150 SAY STR0064 SIZE 70,030 PIXEL OF oPesqui  //"Cod. Mat. Imp: " 
      
      @ 001,190 GET oPesqui VAR cPesq SIZE 25,03 OF oDlgCmp PIXEL
            
      @ 001,227 BUTTON STR0055 SIZE 50,10 ACTION {|| At890Find(cPesq, oListBox, 1) } OF oDlgCmp PIXEL //"Pesquisar"
                  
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

	Local aArea		:= GetArea()
	Local aAreaSB1	:= SB1->(GetArea())
	Local aRet      := {}
	
	Local oModel    := FwModelActive()
	Local oMdlTFL	:= nil
	
	Local cAlias := GetNextAlias()
	Local cCond 	:= ''
	
	Local lOrcPrc := SuperGetMv("MV_ORCPRC",,.F.) 
	
	If ValType(oModel) == 'O' .and. oModel:GetId() == 'TECA890'
		
		oMdlTFL := oModel:GetModel('TFLMASTER')
		cCond	:= oMdlTFL:GetValue('TFL_CODIGO')
		
		If lOrcPrc //Orçamento com tabela de Precificação
			
			BeginSql Alias cAlias

				SELECT
					TFG_COD, 
					TFG_PRODUT
				
				FROM %table:TFL% TFL
				
				INNER JOIN %table:TFG% TFG
					 ON TFG.TFG_FILIAL = %xFilial:TFG%   
					AND TFG.TFG_CODPAI = TFL.TFL_CODIGO
				
				WHERE
					TFL.TFL_FILIAL = %xFilial:TFL% AND
					TFL.TFL_CODIGO = %Exp:cCond% AND  	
					TFL.%NotDel% AND
					TFG.%NotDel% 
			
			EndSql
			
		Else //orçamento Sem tabela de Precificação

			BeginSql Alias cAlias
				
				SELECT
					TFG_COD, 
					TFG_PRODUT
				
				FROM %table:TFL% TFL
				
				INNER JOIN %table:TFF% TFF
					 ON TFF.TFF_FILIAL = %xFilial:TFF%  
					AND TFF.TFF_CODPAI = TFL.TFL_CODIGO
				
				INNER JOIN %table:TFG% TFG
					 ON TFG.TFG_FILIAL = %xFilial:TFG%   
					AND TFG.TFG_CODPAI = TFF.TFF_COD
				
				WHERE
					TFL.TFL_FILIAL = %xFilial:TFL% AND
					TFL.TFL_CODIGO = %Exp:cCond% AND  	
					TFL.%NotDel% AND
					TFF.%NotDel% AND
					TFG.%NotDel%  
					
			EndSql
		
		EndIf
			
	EndIf
	
	While !(cAlias)->(Eof())					 
	
		//faz dbseek na SB1 e ve se o produto existe lá para que seja aceito.
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		
		If SB1->(DbSeek(xFilial("SB1") + (cAlias)->TFG_PRODUT))
			
			aAdd(aRet,{(cAlias)->TFG_COD 	,;
				 (cAlias)->TFG_PRODUT 		,;
				 Posicione("SB1", 1, xFilial("SB1") + (cAlias)->TFG_PRODUT, "B1_DESC")})	
		EndIf				
		
		(cAlias)->(DbSkip())	

	EndDo
	
	(cAlias)->(DbCloseArea())
	
	RestArea(aAreaSB1)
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

	Local aArea		:= GetArea()
	Local aAreaTFG	:= TFG->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea()) 
	Local aSaveLines	:= FWSaveRows()
	
	Local cFinal	:= ""
	Local cDesc		:= ""
	
	Local oModel	:= FwModelActive() 
	Local oMdlTFS	:= Nil

	If ValType(oModel)=='O' .and. oModel:GetId()=='TECA890'
		
		oMdlTFS := oModel:GetModel('TFSGRID') 
		
		DbSelectArea("TFG")
		TFG->(DbSetOrder(1))

		If TFG->(DbSeek(xFilial("TFG") + (oMdlTFS:GetValue("TFS_CODTFG"))))
			cFinal := TFG->TFG_PRODUT
		EndIf
		
		cDesc := Posicione("SB1",1,xFilial("SB1") + cFinal,"B1_DESC") 
		At890Set(oModel:GetModel("TFSGRID"), "TFS_DPROD", cDesc )
		
	EndIf

	FWRestRows(aSaveLines)
	RestArea(aAreaSB1)
	RestArea(aAreaTFG)
	RestArea(aArea)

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

	Local aArea		:= GetArea()
	Local aAreaTFG 	:= TFG->(GetArea())
	Local aSaveLines:= FWSaveRows()
	
	Local oModel	:= FwModelActive()
	Local oModelTFS	:= nil//oModel:GetModel("TFTGRID")
	Local cProdut	:= ""
	Local cCodTFG	:= ""
	Local nSld		:= 0
	Local nX		:= 0
	Local nLAt		:= 0 
	Local lSeExist 	:= .F.
	
	If ValType(oModel)=='O' .and. oModel:GetId()== 'TECA890'	
		
		oModelTFS := oModel:GetModel("TFSGRID") 
		
		cCodTFG := oModelTFS:GetValue("TFS_CODTFG")//FWFLDGET("TFT_CODTFH")
		
		nLAt := oModelTFS:GetLine() //Captura Linha Atual
		
		//Caso já Exista o Produto na Grid Ele Pega o Ultimo Valor do (Saldo - Saldo)
		For nX := 1 To oModelTFS:Length() 
			oModelTFS:GoLine(nX)
			
			If  !oModelTFS:IsDeleted() .and.;
				oModelTFS:GetValue("TFS_CODTFG") = cCodTFG .and.;
				oModelTFS:GetValue("TFS_SLDTTL") > 0
				
				nSld := oModelTFS:GetValue("TFS_SLDTTL")
				lSeExist := .T.
			EndIf
		Next nX
		
		If !lSeExist
			DbSelectArea("TFG")
			TFG->(DbSetOrder(1))//TFH_FILIAL + TFH_COD
			If TFG->(DbSeek(xFilial("TFG") + cCodTFG))
				nSld := TFG->TFG_SLD
			EndIf	
		EndIf
		
		oModelTFS:GoLine(nLAt)//Retorna para linha Atual
		
		oModel:LoadValue("TFSGRID","TFS_SLDTTL", nSld)
		
		
		
	
	EndIf
	
	FWRestRows(aSaveLines)	
	RestArea(aAreaTFG)
	RestArea(aArea)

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

	Local aArea		:= GetArea()
	Local aAreaTFH	:= TFH->(GetArea())
	Local aAreaSB1	:= SB1->(GetArea()) 
	Local aSaveLines	:= FWSaveRows()
	
	Local cFinal	:= ""
	Local cDesc		:= ""
	
	Local oModel	:= FwModelActive() 
	Local oMdlTFT	:= Nil
	
	If ValType(oModel)=='O' .and. oModel:GetId()=='TECA890'
		
		oMdlTFT := oModel:GetModel('TFTGRID') 
		
		DbSelectArea("TFH")
		TFH->(DbSetOrder(1))

		If TFH->(DbSeek(xFilial("TFH") + (oMdlTFT:GetValue("TFT_CODTFH"))))
			cFinal := TFH->TFH_PRODUT
		EndIf
		
		cDesc := Posicione("SB1",1,xFilial("SB1") + cFinal,"B1_DESC") 
		At890Set(oModel:GetModel("TFTGRID"), "TFT_DPROD", cDesc )
		
	EndIf
	
	FWRestRows(aSaveLines)
	RestArea(aAreaSB1)
	RestArea(aAreaTFH)
	RestArea(aArea) 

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

	Local aArea		:= GetArea()
	Local aAreaTFH 	:= TFH->(GetArea())
	Local aSaveLines:= FWSaveRows()
	
	Local oModel	:= FwModelActive()
	Local oModelTFT	:= nil//oModel:GetModel("TFTGRID")
	Local cProdut	:= ""
	Local cCodTFH	:= ""
	Local nSld		:= 0
	Local nX		:= 0
	Local nLAt		:= 0 
	Local lSeExist 	:= .F.
	
	If ValType(oModel)=='O' .and. oModel:GetId()== 'TECA890'	
		
		oModelTFT := oModel:GetModel("TFTGRID") 
		
		cCodTFH := oModelTFT:GetValue("TFT_CODTFH")//FWFLDGET("TFT_CODTFH")
		
		nLAt := oModelTFT:GetLine() //Captura Linha Atual
		
		//Caso já Exista o Produto na Grid Ele Pega o Ultimo Valor do (Saldo - Saldo)
		For nX := 1 To oModelTFT:Length() 
			oModelTFT:GoLine(nX)
			
			If  !oModelTFT:IsDeleted() .and.;
				oModelTFT:GetValue("TFT_CODTFH") = cCodTFH .and.;
				oModelTFT:GetValue("TFT_SLDTTL") > 0
				
				nSld := oModelTFT:GetValue("TFT_SLDTTL")
				lSeExist := .T.
			EndIf
		Next nX
		
		If !lSeExist
			DbSelectArea("TFH")
			TFH->(DbSetOrder(1))//TFH_FILIAL + TFH_COD
			If TFH->(DbSeek(xFilial("TFH") + cCodTFH))
				nSld := TFH->TFH_SLD
			EndIf	
		EndIf
		
		oModelTFT:GoLine(nLAt)//Retorna para linha Atual
		
		oModel:SetValue("TFTGRID","TFT_SLDTTL", nSld)
	
	EndIf
	
	FWRestRows(aSaveLines)	
	RestArea(aAreaTFH)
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
Local oMdlTFL 	:= oModel:GetModel('TFLMASTER')
Local cCodTWZ	:= ""

Private lMsErroAuto 	:= .F. 			// Informa a ocorrência de erros no ExecAuto
Private INCLUI 		:= .T. 			// Variavel necessária para o ExecAuto identificar que se trata de uma inclusão
Private ALTERA 		:= .F. 			// Variavel necessária para o ExecAuto identificar que se trata de uma alteração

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
								At995ExcC(oMdlTFL:GetValue("TFL_CODPAI"),TFS->TFS_CODTWZ)
								aLinha[12][2]:=dDataBase
								MATA240(aLinha,3)									// Depois do movimento ter sido extornado ele irá gerar uma nova movimentação
								If !lMsErroAuto
									lRetorno	:=	At890Apont(FWFLDGET("TFS_QUANT"), "TFG", FWFLDGET("TFS_CODTFG"))
									If lRetorno
										ConOut(STR0013) //"Inclusao com sucesso!"
										oModelTFS:GoLine(nCntFor)
										oModelTFS:LoadValue("TFS_NUMMOV",SD3->D3_NUMSEQ)
										oModelTFS:LoadValue("TFS_DTAPON",dDataBase)
										cCodTWZ := At995Custo(oMdlTFL:GetValue("TFL_CODPAI"),;
															oModelTFS:GetValue("TFS_CODTFG"),;
															oMdlTFL:GetValue("TFL_CODIGO"),;
															oModelTFS:GetValue("TFS_PRODUT"),;
															"2",SD3->D3_CUSTO1,"TECA890")
										If !Empty(cCodTWZ)
											oModelTFS:LoadValue("TFS_CODTWZ",cCodTWZ)
										EndIf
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
						cCodTWZ := At995Custo(oMdlTFL:GetValue("TFL_CODPAI"),;
											oModelTFS:GetValue("TFS_CODTFG"),;
											oMdlTFL:GetValue("TFL_CODIGO"),;
											oModelTFS:GetValue("TFS_PRODUT"),;
											"2",SD3->D3_CUSTO1,"TECA890")
						If !Empty(cCodTWZ)
							oModelTFS:LoadValue("TFS_CODTWZ",cCodTWZ)
						EndIf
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
							If lRetorno
								At995ExcC(oMdlTFL:GetValue("TFL_CODPAI"),TFS->TFS_CODTWZ)
							EndIf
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
								At995ExcC(oMdlTFL:GetValue("TFL_CODPAI"),TFT->TFT_CODTWZ)
								aLinha[12][2]:=dDataBase
								MATA240(aLinha,3)	
								If !lMsErroAuto
									lRetorno	:=	At890Apont(FWFLDGET("TFT_QUANT"), "TFH", FWFLDGET("TFT_CODTFH"))
									If lRetorno
										ConOut(STR0013) //"Inclusao com sucesso!"
										oModelTFT:GoLine(nCntFor)
										oModelTFT:LoadValue("TFT_NUMMOV",SD3->D3_NUMSEQ)
										oModelTFT:LoadValue("TFT_DTAPON",dDataBase)
										cCodTWZ := At995Custo(oMdlTFL:GetValue("TFL_CODPAI"),;
													oModelTFT:GetValue("TFT_CODTFH"),;
													oMdlTFL:GetValue("TFL_CODIGO"),;
													oModelTFT:GetValue("TFT_PRODUT"),;
													"3",SD3->D3_CUSTO1,"TECA890")
										If !Empty(cCodTWZ)
											oModelTFT:LoadValue("TFT_CODTWZ",cCodTWZ)
										EndIf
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
					lRetorno	:=	At890Apont(oModelTFT:GetValue("TFT_QUANT"), "TFH", oModelTFT:GetValue("TFT_CODTFH"))
					If lRetorno
						ConOut(STR0013) //"Inclusao com sucesso!"
						oModelTFT:GoLine(nCntFor)
						oModelTFT:LoadValue("TFT_NUMMOV",SD3->D3_NUMSEQ)
						cCodTWZ := At995Custo(oMdlTFL:GetValue("TFL_CODPAI"),;
									oModelTFT:GetValue("TFT_CODTFH"),;
									oMdlTFL:GetValue("TFL_CODIGO"),;
									oModelTFT:GetValue("TFT_PRODUT"),;
									"3",SD3->D3_CUSTO1,"TECA890")
						If !Empty(cCodTWZ)
							oModelTFT:LoadValue("TFT_CODTWZ",cCodTWZ)
						EndIf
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
							At995ExcC(oMdlTFL:GetValue("TFL_CODPAI"),TFT->TFT_CODTWZ)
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
Local oModel		:= FWModelActive()
Local oModelTFT	:=	oModel:GetModel("TFTGRID")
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
Local oModel		:= FWModelActive()
Local oModelTFS	:=	oModel:GetModel("TFSGRID")
Local cCor
If Empty(TFS->TFS_ITAPUR)
	cCor	:=	'br_verde'
Else
	cCor	:=	'br_vermelho'
EndIf
return cCor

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

Local cDesLoc	:= ""
Local cMunic	:= ""
Local cEstado	:= ""
Local oMdlTFS := oModel:GetModel("TFSGRID")
Local oMdlTFT := oModel:GetModel("TFTGRID")
Local nX := 0
Local nPos := 0
Local nPosP := 0
Local nVal := 0
Local aRetTFG := {}
Local aRetTFH := {}
Local aQtdTFG := {}
Local aQtdTFH := {}

cDesLoc	:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_DESCRI")
cMunic	:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_MUNIC" )
cEstado	:= Posicione("ABS", 1, xFilial("ABS")+FWFLDGET("TFL_LOCAL"), "ABS_ESTADO" )

oModel:LoadValue("TFLMASTER", "TFL_DESLOC", cDesLoc)               
oModel:LoadValue("TFLMASTER", "TFL_MUNIC", cMunic)                
oModel:LoadValue("TFLMASTER", "TFL_ESTADO", cEstado)               

aRetTFH := At890TFHRetAr(oModel:GetModel('TFLMASTER'):GetValue('TFL_CODIGO'))
aRetTFG := At890TFGRetAr(oModel:GetModel('TFLMASTER'):GetValue('TFL_CODIGO'))

// Inicialização do saldo para material de implantação

	For nX := 1 To oMdlTFS:Length()
	
		oMdlTFS:GoLine(nX) 
		
		If !Empty(oMdlTFS:GetValue('TFS_CODTFG'))
			 
			 If Len(aQtdTFG) == 0 
			 	Aadd(aQtdTFG,  { oMdlTFS:GetValue('TFS_CODTFG'), oMdlTFS:GetValue('TFS_QUANT')})
			 Else
				 nPos := Ascan(aQtdTFG, {|x| x[1]  == oMdlTFS:GetValue('TFS_CODTFG')})
				 If nPos == 0 			
				 	Aadd(aQtdTFG,  { oMdlTFS:GetValue('TFS_CODTFG'), oMdlTFS:GetValue('TFS_QUANT')})
				 Else
				 	aQtdTFG[nPos,2] += oMdlTFS:GetValue('TFS_QUANT')
				 EndIf
			EndIf	 	 
		EndIf
		
	Next nx

For nX := 1 To oMdlTFS:Length()        	

	oMdlTFS:GoLine(nX)

	If !Empty(oMdlTFS:GetValue('TFS_CODTFG'))  
		
		nPos := ASCAN(aQtdTFG, { |x| Alltrim(x[1]) == Alltrim(oMdlTFS:GetValue('TFS_CODTFG')) })
		nPosP := ASCAN(aRetTFG, {|X| Alltrim(x[1]) == Alltrim(oMdlTFS:GetValue('TFS_CODTFG')) })
		
		nVal:= aRetTFG[nPosP,2] - aQtdTFG[nPos,2] 
		
		At890Set(oMdlTFS, "TFS_SLDTTL", nVal )
		
	EndIf     	
Next nX	


// Inicialização do saldo para material de Consumo

For nX := 1 To oMdlTFT:Length()
	
		oMdlTFT:GoLine(nX) 
		
		If !Empty(oMdlTFT:GetValue('TFT_CODTFH'))
			 
			 If Len(aQtdTFH) == 0 
			 	Aadd(aQtdTFH,  { oMdlTFT:GetValue('TFT_CODTFH'), oMdlTFT:GetValue('TFT_QUANT')})
			 Else
				 nPos := Ascan(aQtdTFH, {|x| x[1]  == oMdlTFT:GetValue('TFT_CODTFH')})
				 If nPos == 0 			
				 	Aadd(aQtdTFH,  { oMdlTFT:GetValue('TFT_CODTFH'), oMdlTFT:GetValue('TFT_QUANT')})
				 Else
				 	aQtdTFH[nPos,2] += oMdlTFT:GetValue('TFT_QUANT')
				 EndIf
			EndIf	 	 
		EndIf
		
	Next nx

For nX := 1 To oMdlTFT:Length()  

	oMdlTFT:GoLine(nX)

	If !Empty(oMdlTFT:GetValue('TFT_CODTFH')) 
		
		nPos := ASCAN(aQtdTFH, { |x| Alltrim(x[1]) == Alltrim(oMdlTFT:GetValue('TFT_CODTFH')) })
		nPosP := ASCAN(aRetTFH, {|X| Alltrim(x[1]) == Alltrim(oMdlTFT:GetValue('TFT_CODTFH')) })
		
		nVal:= aRetTFH[nPosP,2] - aQtdTFH[nPos,2] 
		At890Set(oMdlTFT, "TFT_SLDTTL", nVal )
		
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
Return lRet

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
Local aFiltros	:= {}
Local cCampo 	:= ""
Local nLinha 	:= 0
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
		
		aAdd(aFiltros,{cCampo,X3Titulo(),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
	EndIf
	
Next nI

SX3->(dbCloseArea())

RestArea(aArea)

Return({aColumns, aFiltros})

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

cQuery += "SELECT ADY_OPORTU, TFL_CONTRT,TFL_CODIGO, TFL_LOCAL, ABS_DESCRI, ABS_MUNIC, ABS_ESTADO, TFL_DTINI,TFL_DTFIM, TFJ_GESMAT"
 
cQuery += " FROM " + RetSqlName("TFL") + " TFL"

cQuery += " INNER JOIN " + RetSqlName("CN9") + " CN9"
cQuery += " ON CN9_FILIAL = '" + xFilial("CN9") + "' AND"
cQuery += " TFL_CONTRT = CN9_NUMERO  AND"  
cQuery += " TFL_CONREV = CN9_REVISA"
cQuery += " AND CN9.D_E_L_E_T_ = ' '"

cQuery += " INNER JOIN " + RetSqlName("TFJ")+ " TFJ"
cQuery += " ON TFJ_FILIAL = '" + xFilial("TFJ") + "' AND"
cQuery += " TFL_CODPAI = TFJ_CODIGO"  
cQuery += " AND TFJ.D_E_L_E_T_ = ' '"
 
cQuery += " INNER JOIN " + RetSqlName("ABS")+ " ABS"
cQuery += " ON ABS_FILIAL = '" + xFilial("ABS") + "' AND"
cQuery += " TFL_LOCAL = ABS_LOCAL" 
cQuery += " AND ABS.D_E_L_E_T_ = ' '"

cQuery += " INNER JOIN " + RetSqlName("ADY")+ " ADY"
cQuery += " ON ADY_FILIAL = '" + xFilial("ADY") + "' AND"
cQuery += " TFJ_PROPOS = ADY_PROPOS"  
cQuery += " AND ADY.D_E_L_E_T_ = ' '"
 
cQuery += " WHERE TFL_FILIAL = '"+xFilial("TFL")+"' "
cQuery += " AND CN9_SITUAC = '05'"
cQuery += " AND TFJ_STATUS = 1"
cQuery += " AND TFL.D_E_L_E_T_ = ' '"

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

Function At890Apon(cCodTFL,cCodGesMat)	
Local aArea := GetArea()
Local cAliasTFL	:="TFL"
Local lRet := .F.

Private INCLUI := .F.
Private ALTERA := .T.
PRIVATE EXCLUI := .F.

Default cCodGesMat := ""

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea(cAliasTFL)
TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
If (cAliasTFL)->(DbSeek(xFilial("TFL")+cCodTFL))
	//verificar se local está encerrado - TFL_ENCE = 1
	If 	(cAliasTFL)->TFL_ENCE <> "1"	
		//Quando o codigo gestão de materiais for igual a 2 ou 3 deve-se chamar a rotina de apontamento de materiais TECA891
		if cCodGesMat == '2' .or. cCodGesMat == '3' 
			DbSelectArea(cAliasTFL)
			TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
			If (cAliasTFL)->(DbSeek(xFilial("TFL")+cCodTFL))	
							
				FWExecView(Upper(STR0001),"VIEWDEF.TECA891",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)//"Apontamento de Materiais"
				lRet:=.T.
			Else
				Help( ' ', 1, 'TECA891', , STR0026, 1, 0 )	
			EndIf
		
		Else
		
			DbSelectArea(cAliasTFL)
			TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
			If (cAliasTFL)->(DbSeek(xFilial("TFL")+cCodTFL))			
				FWExecView(Upper(STR0001),"VIEWDEF.TECA890",MODEL_OPERATION_UPDATE,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)//"Apontamento de Materiais"
				lRet:=.T.
			Else
				Help( ' ', 1, 'TECA890', , STR0026, 1, 0 )	
			EndIf
			
			endif
	Elseif (cAliasTFL)->TFL_ENCE == "1" // local ja encerrado
		lRet:= .F.
		Aviso( STR0033, STR0034, { STR0035 }, 2 )	//"Atenção", "Local já encerrado. Não permitido gerar movimentação", { "OK" } 
	Endif
Else
	Aviso( STR0036, STR0037, {STR0038 }, 2 )	//"Atenção", "Registro não encontrado. Favor verificar", { "OK" } 
Endif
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

Function At890PosVal(oMdlG,nLine,cAcao,cCampo,cIdent,cCampoMVC)

Local oView		:= FWViewActive()
Local lRet		 := .T.
Local aSaveLines := FWSaveRows() 
Local cCpoVal	:= ""
Local cPrdPrin  := ""
Local cTab		:= IIF(cCampoMVC <> nil, SubStr(cCampoMVC,1,3),'')
Local ctabAlias

	If cTab = 'TFS'
		cCpoVal	:= 'TFS_CODTFG'
		
	ElseIf cTab = 'TFT'
		
		cCpoVal	:= 'TFT_CODTFH'
	
	Endif
	
	if(cIdent=="TFS")
	
		ctabAlias := "TFG"
	Else
		
		ctabAlias := "TFH"
	
	EndIf
	
	If cAcao == "UNDELETE" 
		
		At890Undel(ctabAlias, oMdlG, oMdlG:GetValue(cIdent+"_QUANT"), oMdlG:GetValue(cIdent+"_COD"+ctabAlias),nLine)
	
	EndIf
	
	if cAcao == "DELETE"
			
		At890Delete(ctabAlias, oMdlG, oMdlG:GetValue(cIdent+"_QUANT"), oMdlG:GetValue(cIdent+"_COD"+ctabAlias))
	
	EndIf
	
	If !Empty(cCpoVal)
		
		cPrdPrin :=	At890PrdPad(oMdlG:GetValue(cCpoVal),cTab)
	
	EndIf	
	
	If (cCampoMVC == 'TFS_PRODUT' .Or. cCampoMVC == 'TFT_PRODUT')  .And. cAcao == 'CANSETVALUE' .And. !(!Empty(FwFldGet("TFS_ITAPUR")) .OR.  AT890VldTWY(cPrdPrin))
		
		lRet := .F.
	
	EndIf
	
	If !Empty(FwFldGet(cCampo)) .AND.  cAcao == "DELETE"
	
		lRet:=.F.
		Help(,,'AT890DEL',,STR0027,1,0)//"Apontamento já apurado! Não pode ser deletado"
	
	EndIf
	
	
	If cAcao == "SETVALUE" .AND. cCampoMVC == "TFS_CODTFG" .And. lRet
		
		oMdlG:SetValue("TFS_QUANT", 0)
	
	EndIf
	
	If cAcao == "SETVALUE" .AND. cCampoMVC == "TFT_CODTFH" .And. lRet
		
		oMdlG:SetValue("TFT_QUANT", 0)
		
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

Function At890ValdQnt(nQuApnt, cAliasMat, cCodMat, cAcao)
Local aArea		:= GetArea()
Local cCodigo	:=	cCodMat
Local lRet			:= .F.
Local oModel	:= FWModelActive()
Local oView		:= FwViewActive()
Local oModelTFS	:= oModel:GetModel("TFSGRID")
Local oModelTFT	:= oModel:GetModel("TFTGRID")
Local nQuant	:= 0
Local nQuantant	:= 0
Local nX		:= 1
Local nSld		:= 0
Local cProdut:=""
Local aSaveLines := FWSaveRows()
Local oMdl893TFS := oModel:GetModel("TFSDETAIL")
Local nTpMov:="" //tipo de movimento - envio / retorno
Local tmpQry1:=""
Local cProduto:= ""
Local nQtTFS:=0
Local cCodTFG 	:= ""
Local lRestoreLine := .F.


If POSITIVO(nQuApnt)
	//verificar rotina chamada
	If !IsInCallStack("At890RtMip")
		DbSelectArea(cAliasMat)
		DbSetOrder(1)
		If (cAliasMat)->(DbSeek(xFilial(cAliasMat)+cCodigo))
			If cAliasMat == "TFG" 
				
				cProdut:= oModelTFS:GetValue("TFS_CODTFG")	
				For nX := 1 To oModelTFS:Length() 
					oModelTFS:GoLine(nX)
					If oModelTFS:GetValue("TFS_CODTFG")==cProdut .AND. !oModelTFS:IsDeleted() 
						nQuant := nQuant + oModel:GetModel("TFSGRID"):GetValue("TFS_QUANT")
						nQuantant:= nQuantant+Posicione("TFS", 1, xFilial("TFS") + oModelTFS:GetValue("TFS_CODIGO"), "TFS_QUANT")
					EndIf
				Next nX
			
				If (cAliasMat)->TFG_SLD + nQuantant - nQuant >= 0
					lRet := .T.
					
					if(cAcao == "UNDELETE")
						
						nSld:= (cAliasMat)->TFG_SLD + nQuantant - nQuant -  nQuApnt
						
					Else	
						
						nSld:= (cAliasMat)->TFG_SLD + nQuantant - nQuant
					
					EndIf
					
					For nX := 1 To oModelTFS:Length() 
						oModelTFS:GoLine(nX)
						If oModelTFS:GetValue("TFS_CODTFG") == cProdut 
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
					If oModelTFT:GetValue("TFT_CODTFH")==cProdut .AND. !oModelTFT:IsDeleted() 
						nQuant := nQuant+oModel:GetModel("TFTGRID"):GetValue("TFT_QUANT")
						nQuantant:= nQuantant+Posicione("TFT", 1, xFilial("TFT") + FWFLDGET("TFT_CODIGO"), "TFT_QUANT")
					EndIf
				Next nX
				
				
				If (cAliasMat)->TFH_SLD + nQuantant - nQuant >= 0
					lRet:=.T.
					
					
					if(cAcao == "UNDELETE")
						
						nSld:= (cAliasMat)->TFH_SLD + nQuantant - nQuant -  nQuApnt
						
					Else	
						
						nSld:= (cAliasMat)->TFH_SLD + nQuantant - nQuant
					
					EndIf
					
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
		lRestoreLine := .T.
		FwRestRows( aSaveLines )
		RestArea(aArea)
		
	Else	//rotina de retorno material implantação TECA893
		nSld:=0
		nQuant:=0
		cCodTFG:= oMdl893TFS:GetValue("TFS_CODTFG")
		CProduto:= oMdl893TFS:GetValue("TFS_PRODUT")
		nQtTFS:= oMdl893TFS:GetValue("TFS_QUANT")
		
		//montar query
		tmpQry1:=GetNextAlias()
		BeginSql Alias tmpQry1
			SELECT  TFS.TFS_PRODUT, TFS.TFS_QUANT, TFS.TFS_MOV 
			FROM %Table:TFS% TFS
			WHERE	TFS.TFS_FILIAL = %xFilial:TFS% 	
			AND TFS_CODTFG = %Exp:cCodTFG%
			AND TFS_PRODUT = %Exp:cProduto% 
			AND TFS.%NotDel%
		EndSql
	
		While (tmpQry1)->(!EOF())
	
			//verificar saldo
			nQuant:= (tmpQry1)->TFS_QUANT
			nTpMov:= (tmpQry1)->TFS_MOV
			If nTpMov == "1"
				nSld:= nSld + nQuant
			Elseif nTpMov == "2"
				 nSld:= nSld - nQuant
			Endif	  
		
			(tmpQry1)->(DbSkip())
		Enddo
	
	(tmpQry1)->(DbCloseArea())
	
		//verificar se saldo e positivo
		If (nSld - nQtTFS) >= 0 
			lRet:= .T.
		Else
			HELP(,,'Saldo',,STR0039) //"Saldo insuficiente para retornar esta quantidade, verifique!" 
			lRet:= .F.
		Endif
	Endif
	
	If VALTYPE(oView) == 'O' .AND. oView:isActive()
		oView:Refresh()
	EndIf
	
	If lRestoreLine
		FwRestRows( aSaveLines )
	EndIf

Else
	lRet := .F.
EndIf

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
Local oModel	:= FWModelActive()
Local oModelTFT	:= oModel:GetModel("TFTGRID")

If	!Empty(oModelTFT:GetValue("TFT_LOTECT")) .OR.; 
	!Empty(oModelTFT:GetValue("TFT_NUMLOT")) .OR.;
	!Empty(oModelTFT:GetValue("TFT_LOCALI")) .OR.;
	!Empty(oModelTFT:GetValue("TFT_NUMSER"))
 
	aArray := SldPorLote(oModelTFT:GetValue("TFT_PRODUT"),oModelTFT:GetValue("TFT_LOCAL"),oModelTFT:GetValue("TFT_QUANT"),NIL,oModelTFT:GetValue("TFT_LOTECT"),;
						oModelTFT:GetValue("TFT_NUMLOT"),oModelTFT:GetValue("TFT_LOCALI"),oModelTFT:GetValue("TFT_NUMSER"))
	For nX := 1 to Len(aArray)
		nQtd += aArray[nX, 5]
	Next nX
	
Else
	dbSelectArea("SB2")
	dbSetOrder(1)	
	If (!DbSeek(xFilial("SB2")+oModelTFT:GetValue("TFT_PRODUT")+oModelTFT:GetValue("TFT_LOCAL")) )
		lRet := .F.
	Else
		nQtd := SaldoSB2()
	EndIf
EndIf
				      
If nQtd < oModelTFT:GetValue("TFT_QUANT") .And. Empty(oModelTFT:GetValue("TFT_NUMMOV"))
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
Local oModel	:= FWModelActive()
Local oModelTFS	:= oModel:GetModel("TFSGRID")

If	!Empty(oModelTFS:GetValue("TFS_LOTECT")) .OR.; 
	!Empty(oModelTFS:GetValue("TFS_NUMLOT")) .OR.;
	!Empty(oModelTFS:GetValue("TFS_LOCALI")) .OR.;
	!Empty(oModelTFS:GetValue("TFS_NUMSER"))
 
	aArray := SldPorLote(oModelTFS:GetValue("TFS_PRODUT"),oModelTFS:GetValue("TFS_LOCAL"),oModelTFS:GetValue("TFS_QUANT"),NIL,oModelTFS:GetValue("TFS_LOTECT"),;
							oModelTFS:GetValue("TFS_NUMLOT"),oModelTFS:GetValue("TFS_LOCALI"),oModelTFS:GetValue("TFS_NUMSER"))
	For nX := 1 to Len(aArray)
		nQtd += aArray[nX, 5]
	Next nX
	
Else
	dbSelectArea("SB2")
	dbSetOrder(1)	
	If (!DbSeek(xFilial("SB2")+oModelTFS:GetValue("TFS_PRODUT")+oModelTFS:GetValue("TFS_LOCAL")) )
		lRet := .F.
	Else
		nQtd := SaldoSB2()
	EndIf
EndIf
				      
If nQtd < oModelTFS:GetValue("TFS_QUANT") .And. Empty(oModelTFS:GetValue("TFS_NUMMOV"))
	lRet := .F.
	Help(,,STR0030,,STR0031,1,0)//"Saldo Insuficiente" #	"Saldo Insuficiente para realizar a movimentação com estas informações de estoque"
EndIf

RestArea(aArea)
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890RetMi

Função para retornar material de implantação do contrato 
no Modulo Estoque
@author  Serviços
@since 	  17/08/15
@version P12

@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890RtMip(cCodTFL,cConTrt,cCodGesMat)

Local aArea 	:= {}
Local oModel 	:= Nil
Local aArea 	:= GetArea()
Local lRet 		:= .F.

Default cConTrt 	:= ""
Default cCodGesMat := ""

//Foi necessario abrir o SX3
DbSelectArea("SX3")
SX3->(DbSetOrder(1))

DbSelectArea("TFL")
TFL->(DbSetOrder(1))//TFL_FILIAL+TFL_CODIGO
If TFL->(DbSeek(xFilial("TFL")+cCodTFL))
	If TFL->TFL_ENCE <> "1"
		If cCodGesMat == '2' .or. cCodGesMat == '3'  
			lRet := .F.
			Aviso(STR0033,STR0065, {STR0042}, 2) //"Atenção","O Contrato/Orçamento escolhido utiliza apontamento por valor, onde não há retorno"
		Else
			lRet := .T.
			FWExecView( STR0043, "VIEWDEF.TECA893", MODEL_OPERATION_UPDATE, /*oDlg*/, {||.T.} /*bCloseOk*/,	{||.T.}/*bOk*/,/*nReducao*/, /*aButtons*/, {||.T.}/*bCancel*/ ) //"Retorno Material de Implantação"		
		EndIf
	Elseif TFL->TFL_ENCE == "1" // local ja encerrado
		lRet := .F.
		Aviso( STR0033, STR0041, { STR0042 }, 2 )	//"Atenção", "Local já encerrado. Não permitido gerar movimentação", { "OK" } 
	Endif
Endif	

RestArea(aArea)

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890VdSld

Função Para fazer validação do Material
@author  Joni Lima
@since 	  19/08/16
@version P12

@param oMdlGrid, Objeto, FwFormGrid
@param cCampo  , Caractre, Campo 
@param xValue  , x       , Valor a ser validado
@param nLin    , numerico, Linha Posicionada
@param xOldValue, x      , Valor Anterior do Campo

@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------
Function At890VdSld(oMdlGrid,cCampo,xValue,nLin,xOldValue)

	Local aArea		:= GetArea()
	Local aSaveLines:= FWSaveRows()
	
	Local oModel	:= oMdlGrid:GetModel()

	Local cTab		:= LEFT(cCampo,3)

	Local cCodField := cTab + '_COD' + IIF(cTab=='TFT','TFH','TFG')
	Local cSldField := cTab + '_SLDTTL'
	Local cProdut	:= ""
	Local cCodMat	:= ""
	
	Local nX		:= 0

	Local lRet		:= .T.
	
	If ValType(oModel)=='O' .and. oModel:GetId()== 'TECA890'	 
		
		cCodMat := oMdlGrid:GetValue(cCampo)
		
		For nX := 1 To oMdlGrid:Length() 
			oMdlGrid:GoLine(nX)
			
			If  !oMdlGrid:IsDeleted() .and.;
				oMdlGrid:GetValue(cCodField) = cCodMat .and.;
				oMdlGrid:GetValue(cSldField) == 0 .and. nLin<>nX
				
				lRet := .F.
				
				oModel:GetModel():SetErrorMessage(oModel:GetId(),cCampo,oModel:GetModel():GetId(),cCampo,cCampo,; 
					STR0044, STR0045 ) //# 'Material não possui mais Saldo para apontamento' #'Verificar Material'  
			
			EndIf
		Next nX
		
		oMdlGrid:GoLine(nLin)//Volta para Linha 
		
	EndIf
	
	FWRestRows(aSaveLines)	
	RestArea(aArea)

Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890TFHRetAr

Função que executa query para trazer valores iniciais para tela
@author  Joni Lima
@since 	  19/08/16
@version P12

@param cCond  , Caractere, Codigo para filtro 

@return lRet: Retorna array contendo os dados para {COdigo,Saldo,Saldo}
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890TFHRetAr(cCond)
	
	Local aArea := GetArea()
	Local aRet	:= {}
	
	Local cAlias := GetNextAlias()
	Local lOrcPrc := SuperGetMv("MV_ORCPRC",,.F.)
	
	If lOrcPrc //Orçamento com tabela de Precificação
		
		BeginSql Alias cAlias
			
			SELECT
			TFH_COD,
			TFH_QTDVEN
			
			FROM %table:TFL% TFL
			
			INNER JOIN %table:TFH% TFH
			ON TFH.TFH_FILIAL = %xFilial:TFH%
			AND TFH.TFH_CODPAI = TFL.TFL_CODIGO
			
			WHERE
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODIGO = %Exp:cCond% AND
			TFL.%NotDel% AND
			TFH.%NotDel%
			
		EndSql
		
	Else //orçamento Sem tabela de Precificação
		
		BeginSql Alias cAlias
			
			SELECT
			TFH_COD,
			TFH_QTDVEN
			
			FROM %table:TFL% TFL
			
			INNER JOIN %table:TFF% TFF
			ON TFF.TFF_FILIAL = %xFilial:TFF%
			AND TFF.TFF_CODPAI = TFL.TFL_CODIGO
			
			INNER JOIN %table:TFH% TFH
			ON TFH.TFH_FILIAL = %xFilial:TFH%
			AND TFH.TFH_CODPAI = TFF.TFF_COD
			
			WHERE
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODIGO = %Exp:cCond% AND
			TFF.TFF_ENCE <> '1' AND
			TFL.%NotDel% AND
			TFF.%NotDel% AND
			TFH.%NotDel%
			
		EndSql
	EndIf
	
	While !(cAlias)->(Eof())
		
		AADD(aRet,{(cAlias)->TFH_COD ,(cAlias)->TFH_QTDVEN,(cAlias)->TFH_QTDVEN})

		(cAlias)->(DbSkip())
		
	EndDo
	
	(cAlias)->(DbCloseArea())
	
	RestArea(aArea)
	
Return aRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890TFGRetAr

Função que executa query para trazer valores iniciais para tela
@author  Joni Lima
@since 	  19/08/16
@version P12

@param cCond  , Caractere, Codigo para filtro 

@return lRet: Retorna array contendo os dados para {COdigo,Saldo,Saldo}
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890TFGRetAr(cCond)
	
	Local aArea := GetArea()
	Local aRet	:= {}
	
	Local cAlias := GetNextAlias()
	Local lOrcPrc := SuperGetMv("MV_ORCPRC",,.F.)
	
	If lOrcPrc //Orçamento com tabela de Precificação
		
		BeginSql Alias cAlias
			
			SELECT
			TFG_COD,
			TFG_QTDVEN
			
			FROM %table:TFL% TFL
			
			INNER JOIN %table:TFG% TFG
			ON TFG.TFG_FILIAL = %xFilial:TFG%
			AND TFG.TFG_CODPAI = TFL.TFL_CODIGO
			
			WHERE
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODIGO = %Exp:cCond% AND
			TFL.%NotDel% AND
			TFG.%NotDel%
			
		EndSql
		
	Else //orçamento Sem tabela de Precificação
		
		BeginSql Alias cAlias
			
			SELECT
			TFG_COD,
			TFG_QTDVEN
			
			FROM %table:TFL% TFL
			
			INNER JOIN %table:TFF% TFF
			ON TFF.TFF_FILIAL = %xFilial:TFF%
			AND TFF.TFF_CODPAI = TFL.TFL_CODIGO
			
			INNER JOIN %table:TFG% TFG
			ON TFG.TFG_FILIAL = %xFilial:TFG%
			AND TFG.TFG_CODPAI = TFF.TFF_COD
			
			WHERE
			TFL.TFL_FILIAL = %xFilial:TFL% AND
			TFL.TFL_CODIGO = %Exp:cCond% AND
			TFL.%NotDel% AND
			TFF.%NotDel% AND
			TFG.%NotDel%
			
		EndSql
	EndIf
	
	While !(cAlias)->(Eof())
		
		AADD(aRet,{(cAlias)->TFG_COD ,(cAlias)->TFG_QTDVEN,(cAlias)->TFG_QTDVEN})
		
		(cAlias)->(DbSkip())
		
	EndDo
	
	(cAlias)->(DbCloseArea())
	
	RestArea(aArea)
	
Return aRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  AT890VldTWY
Valida campos referentes a itens intercambiaveis
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function AT890VldTWY(cCodProd)
	
	Local lRet			:= .T.
	Local aAreaTWY	:= TWY->(GetArea())
	
	DbSelectArea("TWY")
	TWY->(DbSetOrder(1))
	
	If !TWY->(DbSeek(FwxFilial("TWY") + cCodProd))
		lRet	:= .F.
	Else
		If TWY->TWY_ATIVO != "1"
			lRet	:= .F.
		Endif
	Endif
	
	RestArea(aAreaTWY)
	
Return lRet

Static Function At890PrdPad(cCod,cTab)

	Local aArea    := GetArea()
	Local aAreaTFG := TFG->(GetArea())
	local aAreaTFH := TFH->(GetArea())
	 
	Local cRet := ''
	
	Default cTab := ''
	
	If !Empty(cTab)
		
		If cTab == 'TFS'
			
			dbSelectArea('TFG')
			TFG->(DbSetOrder(1)) //TFG_FILIAL + TFG_COD
			
			If (TFG->(dbSeek(xFilial('TFG') + cCod)))
				cRet := TFG->TFG_PRODUT					
			EndIf
		
		ElseIf cTab == 'TFT'

			dbSelectArea('TFH')
			TFH->(DbSetOrder(1)) //TFH_FILIAL + TFH_COD
			
			If (TFH->(dbSeek(xFilial('TFH') + cCod)))
				cRet := TFH->TFH_PRODUT					
			EndIf
		
		EndIf
		
	EndIf
	
	RestArea(aAreaTFH)
	RestArea(aAreaTFG)
	RestArea(aArea)
	
Return cRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890ConsTWY
Monta tela de consulta padrão com dados da TWY
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890ConsTWY()
Local lRet			:= .T.
Local aCmpBco		:= {}
Local cQuery		:= ""
Local cDscCmp		:= ""
Local cConteudo	:= ""
Local cEntida		:= ""
Local cLocal		:= ""
Local cCdPrdTWY	:= ""
Local lOk			:= .F.
Local cPesq			:= Space(TamSX3("TFS_PRODUT")[1])
Local oPesqui		:= Nil //Objeto Pesquisa
Local oModel        := Nil //Modelo atual
Local oDlgCmp       := Nil //Dialog
Local oPanel        := Nil //Objeto Panel
Local oFooter       := Nil //Rodapé
Local oListBox      := Nil //Grid campos
Local oOk           := Nil //Objeto Confirma
Local oCancel       := Nil //Objeto Cancel
Local aSaveLines	:= {}
	
	aCmpBco := At890RtTWY()
	
	If !Empty(aCmpBco)
		
		//    Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela
		Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
		
	//Cria o Panel de pesquisa
	@ 000, 000 MsPanel oPesqui Of oDlgCmp Size 000, 012 // Coordenada para o panel
	oPesqui:Align   := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	      
	@ 02,00 SAY STR0058 SIZE 70,10 PIXEL OF oPesqui//"Cod. Prod. Imp: "
	      
	@ 001,075 GET oPesqui VAR cPesq SIZE 30,03 OF oDlgCmp PIXEL
	            
	@ 001,247 BUTTON STR0055 SIZE 30,10 ACTION {|| At890Find(cPesq, oListBox, 2) } OF oDlgCmp PIXEL //"Pesquisar"
		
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
		oOk:bAction     := { || lOk := .T.,cCdPrdTWY:=aCmpBco[oListBox:nAT][2],oDlgCmp:End() } // Acao ao clicar no botao
		oOk:Align       := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel
		cProdut:= aCmpBco[oListBox:nAT][2]
		// Ativa a tela exibindo conforme a coordenada
		Activate MsDialog oDlgCmp Centered
		
		//Utilizar o modelo ativo para substituir os valores das variaves de memoria
		oModel      := FWModelActive()
		
		If lOk
			aSaveLines	:= FWSaveRows()
			oModel:SetValue("TFSGRID","TFS_PRODUT", cCdPrdTWY)
			oModel:SetValue("TFSGRID","TFS_DPROD", Alltrim(Posicione("SB1", 1, FwxFilial("SB1") + Alltrim(cCdPrdTWY), "B1_DESC" )))
			FwRestRows( aSaveLines )
		EndIf
	Else
		Help( ,, 'Help',, STR0010, 1, 0 )//"Não há Materiais de Consumo para este Local de Atendimento"
	EndIf
	
Return(lRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890RtTWY
Monta array com dados da TWY
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890RtTWY()
	
	Local aRet       	:= {}
	Local aAreaTWY		:= TWY->(GetArea())
	Local oModel 		:= FwModelActive()
	Local oMdlTFS		:= oModel:GetModel('TFSGRID')
	Local cCond 		:= oMdlTFS:GetValue('TFS_CODTFG')//&(READVAR())//FwFldGet("TFS_CODTFG")
	Local cProdPdr		:= At890PrdPad(cCond,'TFS')
	
	DbSelectArea("TWY")
	DbsetOrder(1)
	
	If TWY->(DbSeek(FwxFilial("TWY") + cProdPdr ))
		While TWY->(!Eof()) .And. Alltrim(TWY->TWY_CODPRO) == Alltrim(cProdPdr)
			If TWY->TWY_ATIVO == "1"
				aAdd(aRet,{TWY->TWY_CODPRO, TWY->TWY_CODINT, Posicione("SB1", 1, xFilial("SB1") + TWY->TWY_CODINT, "B1_DESC")})
				TWY->(DbSkip())
			Endif
		EndDo
	Endif
	RestArea(aAreaTWY)
Return(aRet)

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890RetII
Retorna informação para campo TFS_PRODUT
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890RetII()
	Local oModel	:= FWModelActive()
Return (oModel:GetValue( 'TFSGRID', 'TFS_PRODUT' ))


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890TWYTFT
Monta tela de consulta padrão com dados da TWY
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890TWYTFT()
	
Local lRet			:= .T.
Local aCmpBco		:= {}
Local cQuery		:= ""
Local cDscCmp		:= ""
Local cConteudo	:= ""
Local cEntida		:= ""
Local cLocal		:= ""
Local cCdPrdTWY	:= ""
Local lOk			:= .F.
Local cPesq			:= Space(TamSX3("TFT_PRODUT")[1])
Local oPesqui		:= Nil //Objeto Pesquisa
Local oModel        := Nil //Modelo atual
Local oDlgCmp       := Nil //Dialog
Local oPanel        := Nil //Objeto Panel
Local oFooter       := Nil //Rodapé
Local oListBox      := Nil //Grid campos
Local oOk           := Nil //Objeto Confirma
Local oCancel       := Nil //Objeto Cancel
Local aSaveLines	:= {}
	
	aCmpBco := At890TWYRet()
	
	If !Empty(aCmpBco)
		
		//    Cria a tela para a pesquisa dos campos e define a area a ser utilizada na tela
		Define MsDialog oDlgCmp FROM 000, 000 To 350, 550 Pixel
		
	//Cria o Panel de pesquisa
	@ 000, 000 MsPanel oPesqui Of oDlgCmp Size 000, 012 // Coordenada para o panel
	oPesqui:Align   := CONTROL_ALIGN_TOP //Indica o preenchimento e alinhamento do panel (nao necessita das coordenadas)
	      
	@ 02,00 SAY STR0059 SIZE 70,10 PIXEL OF oPesqui//"Cod. Prod. Cons: "
	      
	@ 001,065 GET oPesqui VAR cPesq SIZE 25,03 OF oDlgCmp PIXEL
	            
	@ 001,247 BUTTON STR0055 SIZE 30,10 ACTION {|| At890Find(cPesq, oListBox, 2) } OF oDlgCmp PIXEL //"Pesquisar"	
	
	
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
		oOk:bAction     := { || lOk := .T.,cCdPrdTWY:=aCmpBco[oListBox:nAT][2],oDlgCmp:End() } // Acao ao clicar no botao
		oOk:Align       := CONTROL_ALIGN_RIGHT // Alinhamento do botao referente ao panel
		cProdut:= aCmpBco[oListBox:nAT][2]
		// Ativa a tela exibindo conforme a coordenada
		Activate MsDialog oDlgCmp Centered
		
		//Utilizar o modelo ativo para substituir os valores das variaves de memoria
		oModel      := FWModelActive()
		
		If lOk
			aSaveLines	:= FWSaveRows()
			oModel:SetValue("TFTGRID","TFT_PRODUT", cCdPrdTWY)
			oModel:SetValue("TFTGRID","TFT_DPROD", Alltrim(Posicione("SB1", 1, FwxFilial("SB1") + Alltrim(cCdPrdTWY), "B1_DESC" )))
			FwRestRows( aSaveLines )
		EndIf
	Else
		Help( ,, 'Help',, STR0010, 1, 0 )//"Não há Materiais de Consumo para este Local de Atendimento"
	EndIf
	
Return(lRet)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890TWYTFT
Monta array com dados da TWY
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890TWYRet()
	
	Local aRet      := {}
	Local aAreaTWY	:= TWY->(GetArea())
	Local aArea		:= GetArea()
	Local oModel 		:= FwModelActive()
	Local oMdlTFT		:= oModel:GetModel('TFTGRID')
	Local cCond 		:= oMdlTFT:GetValue('TFT_CODTFH')
	Local cProdPdr		:= At890PrdPad(cCond,'TFT')
	
	DbSelectArea("TWY")
	TWY->(DbsetOrder(1))
	
	If TWY->(DbSeek(FwxFilial("TWY") + cProdPdr ))
		While TWY->(!Eof()) .And. Alltrim(TWY->TWY_CODPRO) == Alltrim(cProdPdr)
			If TWY->TWY_ATIVO == "1"
				aAdd(aRet,{TWY->TWY_CODPRO, TWY->TWY_CODINT, Posicione("SB1", 1, xFilial("SB1") + TWY->TWY_CODINT, "B1_DESC")})
				TWY->(DbSkip())
			Endif
		EndDo
	Endif
	RestArea(aArea)
	RestArea(aAreaTWY)
Return(aRet)


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890RtTFT
Retorna informação para campo TFS_PRODUT
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Function At890RtTFT()
	Local oModel	:= FWModelActive()
Return (oModel:GetValue( 'TFTGRID', 'TFT_PRODUT' ))

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890TWYVld
Valida campos referentes a itens intercambiaveis
no Modulo Gestão Serviços
@author  Serviços
@since 	  05/09/2016
@version P12
@return lRet: Retorna .T. quando os campos estiverem ok.
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890TWYVld(cCodPrd)
	
Local aAreaTWY := TWY->(GetArea())
Local aArea	 := GetArea()
Local lRet		 := .T.
Local lChk		 := .T.
Local oModel 	 := FwModelActive()
Local oView 	 := FwViewActive()
Local cCpoGrd	 := ReadVar()
Local cCpoOrig := ""
Local cCodori 	:= cCodPrd 

Default cCodPrd  := ""

If SubStr(cCpoGrd,4,3) == "TFT"
	cCpoGrd	:=  SubStr(cCpoGrd,4,10)
	If cCpoGrd	 != "TFT_PRODUT"
		Return lRet
	Else
		cCpoOrig	:= oModel:GetModel('TFTGRID'):GetValue('TFT_CODTFH') //FWFLDGET("TFT_CODTFH")
		cCodPrd	:= oModel:GetModel('TFTGRID'):GetValue('TFT_PRODUT')
		lChk	:= .F.
	Endif
ElseIf SubStr(cCpoGrd,4,3) == "TFS"
	cCpoGrd	:=  SubStr(cCpoGrd,4,10)
	If cCpoGrd	 != "TFS_PRODUT"
		Return lRet
	Else
		cCpoOrig	:= oModel:GetModel('TFSGRID'):GetValue('TFS_CODTFG') //FWFLDGET("TFS_CODTFG")
		cCodPrd	:= oModel:GetModel('TFSGRID'):GetValue('TFS_PRODUT')
		lChk	:= .F.
	Endif
Endif
	
If !lChk .And. lRet
	DbSelectArea("TWY")
	TWY->(DbSetOrder(2))//TWY_FILIAL+TWY_CODINT
	If !TWY->(DbSeek(FwxFilial("TWY") + cCodPrd)) .And. cCodori <> cCodPrd
		Help( ,, 'AT890TWY',, STR0047, 1, 0 ) // "Produto escolhido não tem Itens Intercambiaveis cadastrados."
			lRet	:= .F.
	Else
		If TWY->TWY_ATIVO == "2"
			Help( ,, 'AT890ATIVO',, STR0046, 1, 0 ) // Este Produto esta Bloqueado para uso.
			lRet	:= .F.
		Endif
	Endif
Endif
	
If lRet
	dbSelectArea("SB5")
	SB5->(dbSetOrder(1))
	If SB5->(dbSeek(xFilial("SB5")+cCodPrd))
		If cCpoGrd == "TFS_PRODUT" //MI
			If SB5->B5_GSMI <> "1"
				Help( ,, 'AT890NOMI',, STR0038, 1, 0 ) //"Produto selecionado não é um Material de implantação. Escolha um produto MI! "
				lRet := .F.
			EndIf
		ElseIf cCpoGrd == "TFT_PRODUT" //MC
			If SB5->B5_GSMC <> "1"
				Help( ,, 'AT890NOMC',, STR0040, 1, 0 ) //"Produto selecionado não é um Material de consumo. Escolha um produto MC! "
				lRet := .F.			
			EndIf
		EndIf
	Else
		Help( ,, 'AT890SB5',, STR0036, 1, 0 ) //"Produto selecionado possui cadastro na rotina de complemento de produto (SB5), escolha um produto que já esteja cadastrado. "
		lRet := .F.
	EndIf
EndIf
	
	RestArea(aArea)
	RestArea(aAreaTWY)
	
	If !IsBlind() .AND. VALTYPE(oView) == 'O'
		oView:Refresh()
	EndIf
	
Return lRet

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc}  At890Find
Posiciona no registro das consultas especificas do apontamento de materiais
@author  Serviços
@param cPesq	, Caracter	, conteudo do Get de pesquisa
@param oListBox	, objeto	, Grid com os produtos 
@param nOpc		, numérico	, Valor quando é a consulta dos códigos ou produtos 
@since 	  15/12/2016
@version P12
@return nil
/*/
//--------------------------------------------------------------------------------------------------------------------
Static Function At890Find(cPesq, oListBox, nOpc)
Local nPos := 0

If !Empty(cPesq)
	If nOpc == 1
		nPos := ASCAN(oListBox:aArray,{|x| alltrim(x[1]) == alltrim(cPesq)})
	ElseIf nOpc == 2
		nPos := ASCAN(oListBox:aArray,{|x| alltrim(x[2]) == alltrim(cPesq)})
	EndIf
	
	If nPos <> 0 
		oListBox:GoPosition(nPos)
		oListBox:Refresh()
	EndIf
EndIf

Return

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890Delete
Cálcula o saldo nas ações de Delete
@author diego.bezerra
@since 	  21/02/2018
@version P12
@return nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890Delet(ctabAlias, oAtModel, nVlDel, cCodigo)

Local nX
Local aSaveLines := FwSaveRows()
Local cCodUniq
Local nValue
Local nChangedLine
Local nSld := 0
Local cCodigo
Local lRet := .T.
Local nQuant := 0
Local nQuantant := 0
Local oView		:= FwViewActive()
Local nTSld := 0

If (ctabAlias)->(DbSeek(xFilial(ctabAlias)+cCodigo))

	If ctabAlias == "TFG"
		
	cProdut:= oAtModel:GetValue("TFS_CODTFG")	
		For nX := 1 To oAtModel:Length() 
			
			oAtModel:GoLine(nX)
			
			If oAtModel:GetValue("TFS_CODTFG") == cProdut
				
				nQuant := nQuant + oAtModel:GetValue("TFS_QUANT")
				nQuantant:= nQuantant+Posicione("TFS", 1, xFilial("TFS") + oAtModel:GetValue("TFS_CODIGO"), "TFS_QUANT")
				
				if !oAtModel:IsDeleted()
					
					nTSld = oAtModel:GetValue("TFS_SLDTTL")
					
				EndIf
				
			EndIf
			
		Next nX

	If (ctabAlias)->TFG_SLD + nQuantant - nQuant >= 0
			
			lRet := .T.
			nSld:= nTSld + nVlDel
			
			For nX := 1 To oAtModel:Length() 
				
				oAtModel:GoLine(nX)
				
				If oAtModel:GetValue("TFS_CODTFG") == cProdut 
					 
					 oAtModel:LoadValue("TFS_SLDTTL", nSld )
					 
				EndIf
				
			Next nX	
	Else
		HELP(,,'Saldo',,STR0020) //"Saldo insuficiente para esta quantidade!"
		lRet:= .F.
	EndIf
	
	Elseif ctabAlias == "TFH"
	
		cProdut:= oAtModel:GetValue("TFT_CODTFH")	
		
		For nX := 1 To oAtModel:Length() 
			
			oAtModel:GoLine(nX)
			
			If oAtModel:GetValue("TFT_CODTFH") == cProdut
				
				nQuant := nQuant + oAtModel:GetValue("TFT_QUANT")
				nQuantant:= nQuantant+Posicione("TFT", 1, xFilial("TFT") + oAtModel:GetValue("TFT_CODIGO"), "TFT_QUANT")
				
				if !oAtModel:IsDeleted()
					
					nTSld = oAtModel:GetValue("TFT_SLDTTL")
					
				EndIf
				
			EndIf
			
		Next nX

		If (ctabAlias)->TFH_SLD + nQuantant - nQuant >= 0
			
			lRet := .T.
			nSld:= nTSld + nVlDel
			
			For nX := 1 To oAtModel:Length() 
				
				oAtModel:GoLine(nX)
				
				If oAtModel:GetValue("TFT_CODTFH") == cProdut 
					 
					 oAtModel:LoadValue("TFT_SLDTTL", nSld )
					 
				EndIf
				
			Next nX
				
		Else
		
			HELP(,,'Saldo',,STR0020) //"Saldo insuficiente para esta quantidade!"
			lRet:= .F.
			
		EndIf	
		
	EndIf	
	
EndIf

FWRestRows(aSaveLines)
oView:Refresh()

Return Nil


//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} At890Undel
Cálcula o saldo nas ações de Undelete
@author diego.bezerra
@since 	  21/02/2018
@version P12
@return nil
/*/
//--------------------------------------------------------------------------------------------------------------------

Static Function At890Undel(ctabAlias, oAtModel, nVlDel, cCodigo, nLine)

Local nX
Local aSaveLines := FwSaveRows()
Local cCodUniq
Local nValue
Local nChangedLine
Local nSld := 0
Local cCodigo
Local lRet := .T.
Local nQuant := 0
Local nQuantant := 0
Local nTSld := 0
Local oView		:= FwViewActive()

If (ctabAlias)->(DbSeek(xFilial(ctabAlias)+cCodigo))
	If ctabAlias == "TFG" 
		
		cProdut:= oAtModel:GetValue("TFS_CODTFG")	
		
		For nX := 1 To oAtModel:Length() 
			
			oAtModel:GoLine(nX)
			
			If oAtModel:GetValue("TFS_CODTFG") == cProdut
				
				nQuant := nQuant + oAtModel:GetValue("TFS_QUANT")
				nQuantant:= nQuantant + Posicione("TFS", 1, xFilial("TFS") + oAtModel:GetValue("TFS_CODIGO"), "TFS_QUANT")
				nTSld = oAtModel:GetValue("TFS_SLDTTL")
			
			EndIf
			
		Next nX

	If nTSld + nQuantant - nQuant >= 0
			
			lRet := .T.
			nSld:= nTSld - nVlDel
			
			For nX := 1 To oAtModel:Length() 
				
				oAtModel:GoLine(nX)
				
				If oAtModel:GetValue("TFS_CODTFG") == cProdut 
					 oAtModel:LoadValue("TFS_SLDTTL", nSld )
				EndIf
				
			Next nX	
		Else
			oAtModel:GoLine(nLine)
			oAtModel:LoadValue("TFS_QUANT", 0)
			HELP(,,'Saldo',,STR0020) //"Saldo insuficiente para esta quantidade!"
			lRet:= .F.
			oView:Refresh()
			
	EndIf
		
	ElseIf ctabAlias == "TFH" 
	
		cProdut:= oAtModel:GetValue("TFT_CODTFH")	
		
		For nX := 1 To oAtModel:Length() 
			
			oAtModel:GoLine(nX)
			
			If oAtModel:GetValue("TFT_CODTFH") == cProdut
				
				nQuant := nQuant + oAtModel:GetValue("TFT_QUANT")
				nQuantant := nQuantant + Posicione("TFT", 1, xFilial("TFT") + oAtModel:GetValue("TFT_CODIGO"), "TFT_QUANT")
				nTSld = oAtModel:GetValue("TFT_SLDTTL")
				
			EndIf
			
		Next nX
		

		If nTSld + nQuantant - nQuant >= 0
			
			lRet := .T.
			nSld:= nTSld - nVlDel
			
			For nX := 1 To oAtModel:Length() 
				
				oAtModel:GoLine(nX)
				
				If oAtModel:GetValue("TFT_CODTFH") == cProdut 
					 oAtModel:LoadValue("TFT_SLDTTL", nSld )
				EndIf
				
			Next nX
				
		Else
		
			oAtModel:GoLine(nLine)
			oAtModel:LoadValue("TFT_QUANT", 0)
			oView:Refresh()
			HELP(,,'Saldo',,STR0020) //"Saldo insuficiente para esta quantidade!"
			lRet:= .F.
			
			
		EndIf
		
	EndIf
	
EndIf

FWRestRows(aSaveLines)
oView:Refresh()

Return lRet
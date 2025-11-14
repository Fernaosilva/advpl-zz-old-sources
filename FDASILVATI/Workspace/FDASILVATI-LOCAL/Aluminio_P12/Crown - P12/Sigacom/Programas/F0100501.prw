#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100501
// Param         : 
// Return        : NIL
// Ponto Entrada : 
// Menu          : Miscelanea / Totvs Colaboração
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Rotina de conferência de notas fiscais      | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
user function F0100501()
	Local nTime 	:= SuperGetMV('FS_TMPATU', .F., 300) //-- Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
	Local lInverte  := .F.	
	Local cFiltro	:= Filtro()
	Local cAcesso	:= Acesso()
	Private oBrowse
	Private cMarca	:= GetMark()
	Private aRotina := MenuDef()

	If !(cAcesso $ "PAF")
		MsgAlert("Usuário sem privilégio para acesso a esta rotina, consulte o administrador de sistema se necessário.")
		Return nil
	EndIf

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( 'SDS' )
	oBrowse:SetDescription( 'Totvs Colaboração' )
	oBrowse:SetFilterDefault(cFiltro)
	oBrowse:SetTimer({|| SelFiltro() }, Iif(nTime<=0, 3600, nTime) * 1000)
	oBrowse:SetFixedBrowse(.T.)

	oBrowse:AddLegend( "DS_XANDAM=='1'", "GREEN", "Pendente Totvs Colaboração" )
	oBrowse:AddLegend( "DS_XANDAM=='2'", "YELLOW" , "Pendente Portaria" )
	oBrowse:AddLegend( "DS_XANDAM=='3'", "RED" , "Pendente Almoxarifado" )
	oBrowse:AddLegend( "DS_XANDAM=='4'", "BLUE" , "Pendente Recebimento Fiscal" )
	oBrowse:AddLegend( "DS_XANDAM=='5'", "PINK" , "Rejeitado Almoxarifado" )
	oBrowse:AddLegend( "DS_XANDAM=='6'", "WHITE" , "Nota Fiscal Gerada" )
	oBrowse:Activate()

Return NIL



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : F0100501
// Param         : 
// Return        : aRotina
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Gera a definicao dos menus da aplicação     | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function MenuDef()
	Local aRotina := {}
	Local cGrp		:= Acesso()

	ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.F0100501' OPERATION 2 ACCESS 0

	If "P" $ cGrp
		ADD OPTION aRotina Title 'Portaria' 	Action "U_F0100301(SDS->(Recno()),1)" OPERATION 4 ACCESS 0	
	EndIf
	If "A" $ cGrp
		ADD OPTION aRotina Title 'Informar Divergência' Action "U_F0100301(SDS->(Recno()),2)" OPERATION 4 ACCESS 0
		ADD OPTION aRotina Title 'Liberar Pré-nota' Action "U_F0100301(SDS->(Recno()),3)" OPERATION 4 ACCESS 0
		ADD OPTION aRotina Title 'Rejeitar Pré-nota' Action "U_F0100301(SDS->(Recno()),4)" OPERATION 4 ACCESS 0
	EndIf
	If "F" $ cGrp
		ADD OPTION aRotina Title 'Classificar Pré-nota' Action "U_F0100301(SDS->(Recno()),5)" OPERATION 4 ACCESS 0
		ADD OPTION aRotina Title 'Retornar para Almoxarifado' Action "U_F0100301(SDS->(Recno()),6)" OPERATION 4 ACCESS 0
	EndIf

Return aRotina



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ModelDef
// Param         : 
// Return        : oModel
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Define o modelo de dados                    | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ModelDef()
	Local oStruSDS := FWFormStruct( 1, 'SDS', { |cCampo| VldCpo(cCampo) }, .t., .t. )
	Local oStruSDT := FWFormStruct( 1, 'SDT', { |cCampo| VldCpo(cCampo) }, /*lViewUsado*/ )
	Local oStruZA0 := FWFormStruct( 1, 'ZA0', { |cCampo| VldCpo(cCampo) }, /*lViewUsado*/ )
	Local oModel

	oModel := MPFormModel():New( 'M0100501', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'SDSMASTER', /*cOwner*/, oStruSDS )
	oModel:AddGrid( 'SDTDETAIL', 'SDSMASTER', oStruSDT, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:AddGrid( 'ZA0DETAIL', 'SDSMASTER', oStruZA0, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
	oModel:SetRelation( 'SDTDETAIL', { { 'DT_FILIAL', 'xFilial( "SDT" )' }, { 'DT_FORNEC' , 'DS_FORNEC'  } , { 'DT_LOJA' , 'DS_LOJA'  }, { 'DT_DOC' , 'DS_DOC'  }, { 'DT_SERIE' , 'DS_SERIE'  }} , SDT->( IndexKey( 2 ) )  )
	oModel:SetRelation( 'ZA0DETAIL', { { 'ZA0_FILIAL', 'xFilial( "ZA0" )' }, { 'ZA0_XCHAVE' , 'DS_CHAVENF'  } } , ZA0->( IndexKey( 1 ) )  )
	oModel:GetModel( 'SDSMASTER' ):SetDescription( 'Dados do XML' )
	oModel:GetModel( 'SDTDETAIL' ):SetDescription( 'Itens'  )
	oModel:GetModel( 'ZA0DETAIL' ):SetDescription( 'Duplicatas'  )


Return oModel



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : ViewDef
// Param         : 
// Return        : oView
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Define a view                               | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function ViewDef()
	Local oStruSDS := FWFormStruct( 2, 'SDS',{ |cCampo| VldCpo(cCampo) }, .T.,.T. )
	Local oStruSDT := FWFormStruct( 2, 'SDT',{ |cCampo| VldCpo(cCampo) })
	Local oStruZA0 := FWFormStruct( 2, 'ZA0',{ |cCampo| VldCpo(cCampo) } )
	Local oModel   := FWLoadModel( 'F0100501' )
	Local oView

	oStruSDS:RemoveField( 'DS_XANDAM' )
	oStruSDS:RemoveField( 'DS_XINCONS' )

	oStruSDS:AddGroup( 'GRUPO01', 'Dados Gerais', '', 1 )
	oStruSDS:SetProperty( 'DS_TIPO'   , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_EMISSA' , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_DOC'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_SERIE'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_FORNEC'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_LOJA'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_NOMEFOR'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )
	oStruSDS:SetProperty( 'DS_CNPJ'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )

	oStruSDS:SetProperty( 'DS_TIPO'   , MVC_VIEW_ORDEM, '1' )
	oStruSDS:SetProperty( 'DS_EMISSA' , MVC_VIEW_ORDEM, '2' )
	oStruSDS:SetProperty( 'DS_DOC'  , MVC_VIEW_ORDEM, '3' )
	oStruSDS:SetProperty( 'DS_SERIE'  , MVC_VIEW_ORDEM, '4' )
	oStruSDS:SetProperty( 'DS_FORNEC'  , MVC_VIEW_ORDEM, '5' )
	oStruSDS:SetProperty( 'DS_LOJA'  , MVC_VIEW_ORDEM, '6' )
	oStruSDS:SetProperty( 'DS_NOMEFOR'  , MVC_VIEW_ORDEM, '7' )
	oStruSDS:SetProperty( 'DS_CNPJ'  , MVC_VIEW_ORDEM, '8' )

	//oStruSDS:SetProperty( 'DS_FRETE'  , MVC_VIEW_GROUP_NUMBER, 'GRUPO02' )
	//oStruSDS:SetProperty( 'DS_SEGURO' , MVC_VIEW_GROUP_NUMBER, 'GRUPO02' )
	//oStruSDS:SetProperty( 'DS_DESPESA', MVC_VIEW_GROUP_NUMBER, 'GRUPO02' )
	//oStruSDS:SetProperty( 'DS_DESCONT', MVC_VIEW_GROUP_NUMBER, 'GRUPO02' )
	//oStruSDS:SetProperty( 'DS_VALMERC', MVC_VIEW_GROUP_NUMBER, 'GRUPO02' )

	oStruSDS:AddGroup( 'GrpNFE', 'Dados NFE', '', 2 )
	oStruSDS:AddField("DS_CHAVENF", '44', "Chave Acess.", "Chave de Acesso da NF", GetHlpSoluc( 'DS_CHAVENF' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:SetProperty( 'DS_CHAVENF', MVC_VIEW_GROUP_NUMBER, 'GrpNFE' )
	oStruSDS:AddField("DS_VERSAO", '5', "Versao da Nf", "Versao Layout da NFe", GetHlpSoluc( 'DS_VERSAO' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:SetProperty( 'DS_VERSAO' , MVC_VIEW_GROUP_NUMBER, 'GrpNFE' )
	oStruSDS:AddField("DS_ARQUIVO", '80', "Arquivo", "Nome do Arquivo XML      ", GetHlpSoluc( 'DS_ARQUIVO' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:SetProperty( 'DS_ARQUIVO', MVC_VIEW_GROUP_NUMBER, 'GrpNFE' )

	oStruSDS:SetProperty( 'DS_CHAVENF'  , MVC_VIEW_ORDEM, '9' )
	oStruSDS:SetProperty( 'DS_VERSAO'  , MVC_VIEW_ORDEM, '10' )
	oStruSDS:SetProperty( 'DS_ARQUIVO'  , MVC_VIEW_ORDEM, '11' )

	oStruSDS:AddGroup( 'GrpTransp', 'Dados de Transporte', '', 3 )

	oStruSDS:AddField("DS_TRANSP", '40', "Transportadora", "Transportadora", GetHlpSoluc( 'DS_TRANSP' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_PLACA", '8', "Placa", "Placa Veiculo", GetHlpSoluc( 'DS_PLACA' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_TPFRETE", '1', "Tipo de fret", "Indica tipo de frete", GetHlpSoluc( 'DS_TPFRETE' ), "C", "@!",nIL, '', .F., '', '', {"C=CIF","F=FOB","T=Por Terceiros","S=Sem Frete"}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_PLIQUI", '40', "Peso Liquido", "Peso Liquido da N.F.", GetHlpSoluc( 'DS_PLIQUI' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_PBRUTO", '40', "Peso Bruto", "Peso Bruto da N.F.", GetHlpSoluc( 'DS_PBRUTO' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_ESPECI1", '10', "Especie 1", "Especie 1", GetHlpSoluc( 'DS_ESPECI1' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_VOLUME1", '6', "Volume 1", "Volume 1", GetHlpSoluc( 'DS_VOLUME1' ), "N", "@E 999999",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_ESPECI2", '10', "Especie 2", "Especie 2", GetHlpSoluc( 'DS_ESPECI2' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_VOLUME2", '6', "Volume 2", "Volume 2", GetHlpSoluc( 'DS_VOLUME2' ), "N", "@E 999999",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_ESPECI3", '10', "Especie 3", "Especie 3", GetHlpSoluc( 'DS_ESPECI3' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_VOLUME3", '6', "Volume 3", "Volume 3", GetHlpSoluc( 'DS_VOLUME3' ), "N", "@E 999999",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_ESPECI4", '10', "Especie 4", "Especie 4", GetHlpSoluc( 'DS_ESPECI4' ), "C", "@!",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )
	oStruSDS:AddField("DS_VOLUME4", '6', "Volume 4", "Volume 4", GetHlpSoluc( 'DS_VOLUME4' ), "N", "@E 999999",nIL, '', .F., '', '', {}, 0, '',.F., '', .F. )

	oStruSDS:SetProperty( 'DS_TRANSP', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_PLACA'  , MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_TPFRETE', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_PLIQUI' , MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_PBRUTO' , MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_ESPECI1', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_VOLUME1', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_ESPECI2', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_VOLUME2', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_ESPECI3', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_VOLUME3', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_ESPECI4', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )
	oStruSDS:SetProperty( 'DS_VOLUME4', MVC_VIEW_GROUP_NUMBER, 'GrpTransp' )

	oStruSDS:SetProperty( 'DS_TRANSP', MVC_VIEW_ORDEM, '12' )
	oStruSDS:SetProperty( 'DS_PLACA'  , MVC_VIEW_ORDEM, '13' )
	oStruSDS:SetProperty( 'DS_TPFRETE', MVC_VIEW_ORDEM, '14' )
	oStruSDS:SetProperty( 'DS_PLIQUI' , MVC_VIEW_ORDEM, '15' )
	oStruSDS:SetProperty( 'DS_PBRUTO' , MVC_VIEW_ORDEM, '16' )
	oStruSDS:SetProperty( 'DS_ESPECI1', MVC_VIEW_ORDEM, '17' )
	oStruSDS:SetProperty( 'DS_VOLUME1', MVC_VIEW_ORDEM, '18' )
	oStruSDS:SetProperty( 'DS_ESPECI2', MVC_VIEW_ORDEM, '19' )
	oStruSDS:SetProperty( 'DS_VOLUME2', MVC_VIEW_ORDEM, '20' )
	oStruSDS:SetProperty( 'DS_ESPECI3', MVC_VIEW_ORDEM, '21' )
	oStruSDS:SetProperty( 'DS_VOLUME3', MVC_VIEW_ORDEM, '22' )
	oStruSDS:SetProperty( 'DS_ESPECI4', MVC_VIEW_ORDEM, '23' )
	oStruSDS:SetProperty( 'DS_VOLUME4', MVC_VIEW_ORDEM, '24' )

	oStruSDS:AddGroup( 'GrpImp', 'Impostos', '', 4 )
	oStruSDS:SetProperty( 'DS_XBSICM' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_VALICM' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XBSSOL' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVALSOL' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XTOTAL' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVII' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVALIPI' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVALPIS' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVALCOF' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XTOTNFE' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_BASEICM' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_VALICM' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	oStruSDS:SetProperty( 'DS_XVALICM' , MVC_VIEW_GROUP_NUMBER, 'GrpImp' )
	 
	oView := FWFormView():New()
	oView:SetModel( oModel )

	oView:AddField( 'VIEW_SDS', oStruSDS, 'SDSMASTER' )
	oView:AddGrid(  'VIEW_SDT', oStruSDT, 'SDTDETAIL' )
	oView:AddGrid(  'VIEW_ZA0', oStruZA0, 'ZA0DETAIL' )

	oView:CreateHorizontalBox( 'EMCIMA' , 50 )
	oView:CreateHorizontalBox( 'MEIO'   , 30 )
	oView:CreateHorizontalBox( 'EMBAIXO', 20 )

	oView:SetOwnerView( 'VIEW_SDS', 'EMCIMA'   )
	oView:SetOwnerView( 'VIEW_SDT', 'MEIO'     )
	oView:SetOwnerView( 'VIEW_ZA0', 'EMBAIXO'  )

	oView:EnableTitleView( 'VIEW_SDS', "Dados Gerais" )
	oView:EnableTitleView( 'VIEW_SDT', "Dados dos Produtos / Serviços", RGB( 224, 30, 43 )  )
	oView:EnableTitleView( 'VIEW_ZA0', "DUPLICATAS", 0 )

Return oView



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : VldCpo
// Param         : cCampo
// Return        : lRet
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Descricao da funcao                         | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function VldCpo( cCampo ) 
	Local lRet := .T. 

Return lRet 



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : Acesso
// Param         : 
// Return        : cRet
// Ponto Entrada : 
// Menu          : Posição no menu
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Retorna os grupos de usuario que o usuario  | 365934
//          | TOTVS             | atual possui                                | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function Acesso()
	Local aUsr	  	:= PswRet()
	Local cPort		:= AllTrim(SuperGetMV("FS_PORT", .F., ""))
	Local cAlmox	:= AllTrim(SuperGetMV("FS_ALMOX", .F., ""))
	Local cFisc		:= AllTrim(SuperGetMV("FS_FISC", .F., "")) 
	Local cRet		:= ""
				  
	If aUsr[1][1] $ cPort 
		cRet += "P"
	EndIf
	If aUsr[1][1] $ cAlmox
		cRet += "A"
	EndIf
	If aUsr[1][1] $ cFisc
		cRet += "F"
	EndIf

Return cRet



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : SelFiltro
// Param         : 
// Return        : .T.
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza o filtro dos registros              | 365934
//          | TOTVS             |                                             | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function SelFiltro()
	//Local nPos 		:= oBrowse:At()
	//Local cFiltro	:= Filtro()

	//	oBrowse:SetFilterDefault(cFiltro)
		oBrowse:Refresh(.T.)
	//	oBrowse:GoTo(nPos)
Return .T.



// ##########################################################################################
// Projeto: A007/15 - XML Nota Fiscal Entrada TOTVS Colaboração - Chamado Projeto : 359059
// Modulo        : SIGACOM
// Fonte         : Filtro
// Param         : 
// Return        : cFiltro
// Ponto Entrada : 
// Menu          : 
// Obs           : 
// ---------+-------------------+---------------------------------------------+---------------
// Data     | Autor             | Descricao                                   | Chamado
// ---------+-------------------+---------------------------------------------+---------------
// 01/06/15 | eduardo.hubsch    | Realiza a composicao do filtro dos registros| 365934
//          | TOTVS             | conforme o grupo de acesso                  | 
// ---------+-------------------+---------------------------------------------+---------------
// ##########################################################################################
Static Function Filtro()
	Local cFiltro	:= ""
	Local cGrp		:= Acesso()
	Local cPerm		:= ""
	Local nX		:= 0

	cFiltro += " DS_FILIAL == '" + cFilAnt + "' .AND. "
	cFiltro += " DS_TIPO == 'N' "
	If AllTrim(cGrp)<>""
		cFiltro += " .AND. "
		For nX := 1 to Len(cGrp)
			cPerm	:= SubStr( cGrp, nX, 1 ) 
			IIf(nX == 1, cFiltro += " ( ", cFiltro += " .OR. ")
			If "P" == cPerm
				cFiltro	+= " DS_XANDAM == '2' "
			ElseIf "A" == cPerm
				cFiltro	+= " DS_XANDAM == '3' "
			ElseIf "F" == cPerm
				cFiltro	+= " DS_XANDAM == '4' "
			EndIf
			IIf(nX == Len(cGrp), cFiltro += " ) ", )
		Next nX
	Endif
		
Return cFiltro

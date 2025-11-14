#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "CRMA210.CH"
#INCLUDE "FWTABLEATTACH.CH"

Static _F3CodCargo		:= ""
Static __cF3UserRole	:= ""

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Cadastro de Usuários do CRM

@sample	CRMA210( aAutoAO3, nOpcAuto, aAutoAZS )

@param		aAutoAO3 - Usuario do CRM
			nOpcAuto - Numero de identificacao da operacao
			aAutoAZS - Papeis do Usuario
			
@return	ExpL - Verdadeiro / Falso  

@author	Thiago Tavares
@since		11/03/2014
@version	P12
/*/
//-------------------------------------------------------------------
Function CRMA210( aAutoAO3, nOpcAuto, aAutoAZS )
	Local oBrowse   := Nil
	Local oTableAtt	:= TableAttDef()
	Local lRetorno 	:= .T.

	Default aAutoAO3	:= {}
	Default aAutoAZS	:= {}
	Default nOpcAuto	:= 0

	Private lMsErroAuto := .F.

	If Empty( aAutoAO3 )

		oBrowse := FWMBrowse():New()	
		oBrowse:SetCanSaveArea(.T.) 
		oBrowse:SetAlias( "AO3" ) 
		oBrowse:SetDescription( STR0001 )   //  Usuários do CRM	  
		oBrowse:SetAttach( .T. ) 			// Habilita as visões do Browse

		If oTableAtt <> Nil
			oBrowse:SetViewsDefault( oTableAtt:aViews ) 
			oBrowse:SetChartsDefault( oTableAtt:aCharts ) 					// Passa o gráfico para o Browse
		EndIf
		
		oBrowse:SetTotalDefault( "AO3_CODUSR", "COUNT", STR0016, ) 		// "Total de Registros"
		oBrowse:Activate()

	Else

		FWMVCRotAuto( ModelDef(), "AO3", nOpcAuto, { { "AO3MASTER", aAutoAO3 }, {"AZSDETAIL", aAutoAZS} }, /*lSeek*/, .T. )

		If lMsErroAuto  
			MostraErro()
			lRetorno := .F.
		EndIf 

	EndIf

Return( lRetorno )

//------------------------------------------------------------------------------
/*/	{Protheus.doc} TableAttDef

Cria as visões e gráficos.

@sample	TableAttDef()

@param		Nenhum

@return	ExpO - Objetos com as Visoes e Gráficos.

@author	Cristiane Nishizaka
@since		28/04/2014
@version	12
/*/
//------------------------------------------------------------------------------
Static Function TableAttDef()
	Local oTableAtt 	:= FWTableAtt():New()

	// Visões  
	Local oAtivos		:= Nil // Usuários do CRM Ativos 
	Local oInativos		:= Nil // Usuários do CRM Inativos

	//Gráficos
	Local oPorUnNeg		:= Nil	// Colunas: Usuários Por Unidade de Negócio
	Local oPorEqVend	:= Nil // Colunas: Usuários Por Equipe de Venda

	oTableAtt:SetAlias( "AO3" )
		
	//----------
	// Visões
	//---------- 

	// Usuários do CRM Ativos 
	oAtivos := FWDSView():New()
	oAtivos:SetName( STR0012 )			// "Usuários do CRM Ativos"
	oAtivos:SetID( "Ativos" )			
	oAtivos:SetOrder(1) 				// AO3_FILIAL+ AO3_CODUSR
	oAtivos:SetCollumns( {"AO3_CODUSR", "AO3_NOMUSR", "AO3_CODUND", "AO3_NOMUND", "AO3_CODEQP", "AO3_NOMEQP" } )
	oAtivos:SetPublic( .T. )
	oAtivos:AddFilter( STR0012, "AO3_MSBLQL == '2'" ) // "Usuários do CRM Ativos"

	oTableAtt:AddView( oAtivos )

	// Usuários do CRM Inativos
	oInativos := FWDSView():New()
	oInativos:SetName( STR0013 ) 	// "Usuários do CRM Inativos"
	oInativos:SetID( "Inativos" )			
	oInativos:SetOrder(1) 			// AO3_FILIAL+ AO3_CODUSR
	oInativos:SetCollumns( { "AO3_CODUSR", "AO3_NOMUSR", "AO3_CODUND", "AO3_NOMUND", "AO3_CODEQP", "AO3_NOMEQP" } )
	oInativos:SetPublic( .T. )
	oInativos:AddFilter( STR0013, "AO3_MSBLQL == '1'" ) // "Usuários do CRM Inativos"

	oTableAtt:AddView( oInativos )

	//------------
	// Gráficos
	//------------
		
	// Colunas: Usuários Por Unidade de Negócio
	oPorUnNeg := FWDSChart():New()
	oPorUnNeg:SetName( STR0014 ) 	// "Usuários Por Unidade de Negócio"
	oPorUnNeg:SetTitle( STR0014 ) 	// "Usuários Por Unidade de Negócio"
	oPorUnNeg:SetID( "PorUnNeg" )			
	oPorUnNeg:SetType( "BARCOMPCHART" )
	oPorUnNeg:SetSeries( { { "AO3", "AO3_CODUSR", "COUNT" } } )
	oPorUnNeg:SetCategory( { {"AO3", "AO3_CODUND"} } )
	oPorUnNeg:SetPublic( .T. )
	oPorUnNeg:SetLegend( CONTROL_ALIGN_BOTTOM ) 	//Inferior
	oPorUnNeg:SetTitleAlign( CONTROL_ALIGN_CENTER ) 	

	oTableAtt:AddChart( oPorUnNeg )	

	// Colunas: Usuários Por Equipe de Venda
	oPorEqVend := FWDSChart():New()
	oPorEqVend:SetName( STR0015 ) 	//"Usuários Por Equipe de Venda"
	oPorEqVend:SetTitle( STR0015 )	// "Usuários Por Equipe de Venda"
	oPorEqVend:SetID( "PorEqVend" )			
	oPorEqVend:SetType( "BARCOMPCHART" )
	oPorEqVend:SetSeries( { { "AO3", "AO3_CODUSR", "COUNT" } } )
	oPorEqVend:SetCategory( { {"AO3", "AO3_CODEQP"} } )
	oPorEqVend:SetPublic( .T. )
	oPorEqVend:SetLegend( CONTROL_ALIGN_BOTTOM ) //Inferior
	oPorEqVend:SetTitleAlign( CONTROL_ALIGN_CENTER ) 

	oTableAtt:AddChart( oPorEqVend )	

Return ( oTableAtt )	

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definição do modelo de Dados

@sample		ModelDef()

@param		Nenhum
			
@return		ExpO - Objeto do modelo de dados  

@author		Thiago Tavares
@since		11/03/2014
@version	P12
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel		:= Nil
	Local oStructAO3	:= FWFormStruct( 1, "AO3", /*bAvalCampo*/, /*lViewUsado*/ )
	Local oStructAZS	:= FWFormStruct( 1, "AZS", /*bAvalCampo*/, /*lViewUsado*/ )
	Local bPosValid		:= {|oModel| CRM210BPosVld( oModel )}
	Local bCommit		:= {|oModel| CA210ACmm( oModel ) }
	Local bActivate		:= {|oModel| CRM210Active( oModel )}
	Local bPreAZS 		:= { |oModel, nLine, cAction, cField| CRMA210AZSPre(oModel, nLine, cAction, cField) }
	Local aAux			:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Criacao da Trigger. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAux := FwStruTrigger("AO3_CODUSR","AO3_VEND","Posicione('SA3',7,xFilial('SA3')+FwFldGet('AO3_CODUSR'),'A3_COD')",.F.,Nil,Nil,Nil)
	oStructAO3:AddTrigger(aAux[1],aAux[2],aAux[3],aAux[4])

	oModel := MPFormModel():New( "CRMA210", /*bPreValidacao*/, bPosValid, bCommit, /*bCancel*/ )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fields - Usuário do CRM.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:AddFields("AO3MASTER", /*cOwner*/, oStructAO3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grid - Papeis do Usuário.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:AddGrid("AZSDETAIL","AO3MASTER",oStructAZS,bPreAZS,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/,/*bLoad*/)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Relacionamento - Papeis do Usuário.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oModel:SetRelation("AZSDETAIL",{{"AZS_FILIAL","xFilial('AZS')"},{"AZS_CODUSR","AO3_CODUSR"}},AZS->( IndexKey(1) ))
	oModel:GetModel("AZSDETAIL"):SetOptional(.T.)

	oModel:SetDescription( STR0001 )

	oModel:SetActivate( bActivate )

Return( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definição da interface

@sample		ViewDef()

@param		Nenhum
			
@return		ExpO - Objeto do modelo da interface  

@author		Thiago Tavares
@since		11/03/2014
@version	P12
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oView			:= Nil 
	Local oModel		:= ModelDef()
	Local oStructAO3	:= FWFormStruct( 2, "AO3", /*bAvalCampo*/, /*lViewUsado*/ )
	Local oStructAZS	:= FWFormStruct( 2, "AZS", /*bAvalCampo*/, /*lViewUsado*/ )

	//Remove os campos da View
	oStructAO3:RemoveField("AO3_CODUND") 	//Unidade de Negocio
	oStructAO3:RemoveField("AO3_NOMUND") 	//Nome da Unidade de Negocio
	oStructAO3:RemoveField("AO3_CODEQP")  	//Equipe
	oStructAO3:RemoveField("AO3_NOMEQP")  	//Nome da Equipe
	oStructAO3:RemoveField("AO3_IDESTN")	//Id. Inteligente da Estrutura de negocio
	oStructAO3:RemoveField("AO3_NVESTN")	//Nivel da Estrutura de Negocio
	oStructAO3:RemoveField("AO3_VEND")		//Vendedor
	oStructAO3:RemoveField("AO3_NVEND")		//Vendedor
	oStructAZS:RemoveField("AZS_CODUSR")	//Usuario

	oView := FWFormView():New()
	oView:SetModel( oModel, "AO3MASTER" )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fields - Usuário do CRM.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oView:AddField("VIEW_AO3", oStructAO3, "AO3MASTER" ) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grid - Time de Vendas. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oView:AddGrid("VIEW_AZS",oStructAZS,"AZSDETAIL")
	oView:AddIncrementField("VIEW_AZS",'AZS_SEQUEN')

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grid - Montagem dos Boxs da Inteface. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oView:CreateHorizontalBox( "TOP", 60 )
	oView:SetOwnerView( "VIEW_AO3", "TOP" )

	oView:CreateHorizontalBox( "BOTTOM", 40 )
	oView:SetOwnerView( "VIEW_AZS", "BOTTOM" )

	oView:EnableTitleView("VIEW_AZS",STR0022)	//"Papéis do Usuário"

Return( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definição das rotinas do Menu

@sample	MenuDef()

@param		Nenhum
			
@return	ExpA - Array de rotinas   

@author	Thiago Tavares
@since		11/03/2014
@version	P12
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title STR0002 Action "VIEWDEF.CRMA210" OPERATION 2 ACCESS 0		// Visualizar		
	ADD OPTION aRotina Title STR0003 Action "VIEWDEF.CRMA210" OPERATION 3 ACCESS 0		// Incluir
	ADD OPTION aRotina Title STR0004 Action "VIEWDEF.CRMA210" OPERATION 4 ACCESS 0		// Alterar
	ADD OPTION aRotina Title STR0005 Action "VIEWDEF.CRMA210" OPERATION 5 ACCESS 0		// Excluir
	ADD OPTION aRotina Title STR0008 Action "CA210TfPrv" 	  OPERATION 6 ACCESS 0		// Transf. Priv.

Return ( aRotina )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CA210ACmm

Faz a gravação do Model 

@sample		CA210ACmm( oMdl )

@param		oMdl - Objeto Model

@return		ExpL - Gravação realizada com sucesso Sim (.T.) ou Não (.F.)

@author		Thiago Tavares
@since		19/03/2014
@version	P12
/*/
//---------------------------------------------------------------------------------------------------------------
Static Function CA210ACmm( oMdl )
	Local aArea	  	:= GetArea()
	Local aAreaAO5  := AO5->( GetArea() )
	Local aAreaSA3  := {}
	Local nOpc		:= oMdl:GetOperation()
	Local lRet		:= .T.
	Local cTpStruc	:= SuperGetMv("MV_CRMESTR",.F.,"1") //1-AO3 / 2-vendedor / 3-Papel
	Local cFilAZS	:= xFilial("AZS")
	Local cFilAO5	:= xFilial( "AO5" ) 
	
	If FWFormCommit( oMdl, Nil, { || } )
		
		// verificando se é exclusão e se o usuário tem controle total sobre algum registro
		If nOpc == MODEL_OPERATION_DELETE
			AZS->( DBSetOrder( 1 ) )
			
			If ( AZS->( MSSeek( cFilAZS + FWFldGet( "AO3_CODUSR" ) ) ) )
				While ( ! AZS->( Eof() ) .And. AZS->AZS_FILIAL == cFilAZS .And.  AZS->AZS_CODUSR == FWFldGet( "AO3_CODUSR" ) )	
					AO5->( DbSetOrder( 2 ) ) // AO5_FILIAL+AO5_ENTANE+AO5_CODANE+AO5_ENTPAI+AO5_CODPAI
					
					If ( AO5->( DbSeek( cFilAO5 + "AZS" + AZS->AZS_CODUSR + AZS->AZS_SEQUEN + AZS->AZS_PAPEL ) ) )
						RecLock( "AO5", .F. )
						AO5->( DbDelete() )
						AO5->( MsUnLock() )
					EndIf
					
					AO5->( DbCloseArea() )
				Enddo
			EndIf
		Else
			//-----------------------------------------------------------------------------
			// Atualiza o cargo do vendedor de acordo com o cadastro de usuário
			//-----------------------------------------------------------------------------
			
			If cTpStruc <> "2"  // Se prioriza cargo do vendedor, não atualiza SA3 com cargo da AO3
				aAreaSA3 := GetArea()
				
				DbSelectArea( "SA3" )
				DbSetOrder( 7 )//A3_FILIAL+A3_CODUSR                                                                                                                                             
				If SA3->( DbSeek( xFilial( "SA3" ) + FwFldGet( "AO3_CODUSR" ) ) )
					If FwFldGet( "AO3_CARGO" ) != SA3->A3_CARGO
						RecLock( "SA3", .F. )
						SA3->A3_CARGO := FwFldGet( "AO3_CARGO" )
						SA3->( MsUnlock() )
					EndIf
				EndIf
				RestArea( aAreaSA3 )
			EndIf
		
		EndIf
	EndIf


	RestArea( aAreaAO5 )
	RestArea( aArea )

Return ( lRet )

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CA210TfPrv

Faz a transferencia de privilegios entre usuarios 

@sample		CA210TfPrv( )

@param		Nenhum

@return		Nenhum

@author		Thiago Tavares
@since		22/04/2014
@version	P12
/*/
//---------------------------------------------------------------------------------------------------------------
Function CA210TfPrv()

	Local aArea	  	:= {}
	Local aAreaAO4  := {}
	Local cAliasTmp := ''
	Local cCodUsr	:= ''
	Local cFilAO4	:= ''

	If Aviso( STR0007, STR0009, { STR0010, STR0011 }, 2 ) == 1		// "Atenção"    "Esse processo irá transferir os privilégios dos registros desse usuário e, com isso, ele não terá mais acesso a esses registros. Confirma transferir ?"    "Sim"    "Não"
		aArea	  	:= GetArea()
		aAreaAO4  := AO4->( GetArea() )
		cAliasTmp := GetNextAlias()
		cCodUsr	:= AO3->AO3_CODUSR 
		cFilAO4	:= xFilial( "AO4" )
		
		// Atualizando os registros nos quais o usuário tem o controle total
		BeginSql Alias cAliasTmp
			SELECT AO4.AO4_ENTIDA, AO4.AO4_CODUSR, AO4.AO4_CHVREG, AO4.AO4_CTRLTT, AO4.AO4_USRCOM 
			FROM %Table:AO4% AO4 WHERE AO4.AO4_CODUSR = %Exp:AO3_CODUSR% AND AO4.%NotDel%
		EndSql

		If !( cAliasTmp )->( Eof() )   
			If ConPad1( , , , "AO3" , , , .F. )
				
				Begin Transaction
				
					DbSelectArea( "AO4" )	// Estrutura de Negócio
					DbSetOrder( 1 )    		// AO4_FILIAL+AO4_ENTIDA+AO4_CHVREG+AO4_CODUSR 
					While !( cAliasTmp )->( Eof() )
						
						If AO4->( DbSeek( cFilAO4 + ( cAliasTmp )->AO4_ENTIDA + ( cAliasTmp )->AO4_CHVREG ) )
						
							// Atualizando os registros nos quais o usuário tem controle total	
							TCSetField( ( cAliasTmp ), "AO4_CTRLTT", "L", 1, 0 )  
							If ( cAliasTmp )->AO4_CODUSR == cCodUsr .And. ( cAliasTmp )->AO4_CTRLTT
								RecLock( "AO4", .F. )	
								AO4->AO4_CODUSR := AO3->AO3_CODUSR
								AO4->( MsUnLock() )
							EndIf
		
							// Atualizando os registros que o usuário compartilhou	
							If ( cAliasTmp )->AO4_USRCOM == cCodUsr .And. !( cAliasTmp )->AO4_CTRLTT
								RecLock( "AO4", .F. )	
								AO4->AO4_USRCOM := AO3->AO3_CODUSR
								AO4->( MsUnLock() )
							EndIf
		
						EndIf
						
						(cAliasTmp)->( dbSkip() )
		
					EndDo
					DbCloseArea()
				
				End Transaction

			EndIf
		EndIf
	
		RestArea( aAreaAO4 )
		RestArea( aArea )
	EndIf
Return Nil

//---------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CA210RetNm

Retorna o nome completo do usuário

@sample		CA210RetNm( cCodUsr )

@param			cCodUsr - Codigo do Usuario

@return		ExpC - Nome completo do Usuário

@author		Thiago Tavares
@since			09/06/2014
@version		P12
/*/
//---------------------------------------------------------------------------------------------------------------
Function CA210RetNm( cCodUsr )
	Local aUsers   := FWSFAllUsers()		// Array com todos os usuarios do sistema
	Local nPos     := 0
	Local cRetorno := ""

	nPos := aScan( aUsers, { |x| x[2] == cCodUsr } )
	If nPos > 0 
		cRetorno := aUsers[nPos, 4]	
	Else
		cRetorno := UsrRetName( cCodUsr )
	EndIf

Return cRetorno


//-------------------------------------------------------------------
/*/{Protheus.doc} CA210HieCar

Consulta especifica de cargos. 
Caso os campos de hierarquie (AO3_CDHIER)e nivel (AO3_NVHIER) estejam preenchidos a consulta exibida será a especifica (dessa rotina), caso contrario a
consulta padrao da tabela SUM (CARGOS) será exibida.

@param Nenhum 
 
@return lRet, Verdadeiro caso ocorra retorno do codigo do vendedor

@author  Eduardo Gomes Junior 
@version P12
@since   16/10/2015  
/*/
//-------------------------------------------------------------------
Function CA210HieCar()
	Local lRet		  		:= .F.
	Local aCampos   		:= {}
	Local cAliasCar 		:= GetNextAlias()
	Local oDlg      		:= Nil
	Local oColEnt   		:= Nil
	Local oBrwMark  		:= Nil
	Local oPanel    		:= Nil
	Local cHierarUs			:= M->AO3_CDHIER + M->AO3_NVHIER
	Local cIdiomaSUM		:= ""

	If	!Empty(cHierarUs)

		BeginSQL Alias cAliasCar

			Select AZE.AZE_CODCAR Cargo, 
				SUM.UM_DESC	DescrPor
				
			From %Table:AZE% AZE
		
			Inner Join 
				%Table:SUM% SUM on 
								SUM.UM_FILIAL = %xFilial:SUM%  AND 
								AZE.AZE_CODCAR = SUM.UM_CARGO And
								SUM.%NotDel%   
			Where AZE.AZE_FILIAL = %xFilial:AZE%
			And AZE.AZE_CODIGO = %Exp:M->AO3_CDHIER% 
			And AZE.AZE_NIVEL = %Exp:M->AO3_NVHIER%
			And AZE.%NotDel%  
		
		EndSql  

		While !(cAliasCar)->(Eof())
		
			AAdd( aCampos,{(cAliasCar)->Cargo,(cAliasCar)->DescrPor} )
			
			(cAliasCar)->(DbSkip())  
		EndDo

		(cAliasCar)->(DbCloseArea())

		oDlg := FWDialogModal():New()
		oDlg:SetBackground(.F.)	// .T. -> escurece o fundo da janela 
		oDlg:SetTitle(STR0017)	//"Consulta de Cargos x Nível x Hierarquia"  
		oDlg:SetEscClose(.T.)	//permite fechar a tela com o ESC
		oDlg:SetSize(200,300) 	//cria a tela maximizada (chamar sempre antes do CreateDialog)
		oDlg:EnableFormBar(.T.) 
		oDlg:CreateDialog() 	//cria a janela (cria os paineis)
		
		oPanel := oDlg:getPanelMain()
		oDlg:createFormBar()//cria barra de botoes

		oDlg:AddButton( STR0018 , {|| _F3CodCargo := IIF(Len(aCampos) > 0, AllTrim(aCampos[oBrwMark:At()][1]), Space(TamSX3("AO3_CARGO")[1])) , lRet := .T. , oDlg:Deactivate() }, STR0018, , .T., .F., .T., )	//"Ok"
		oDlg:AddButton( STR0019 , {|| _F3CodCargo :="" , lRet:= .F., oDlg:Deactivate() }, STR0019 , , .T., .F., .T., )	//"Cancelar"

		DEFINE FWBROWSE oBrwMark  DATA ARRAY ARRAY aCampos LINE BEGIN 1 OF oPanel
		ADD COLUMN oColEnt DATA &("{ || aCampos[oBrwMark:At()][1] }") TITLE STR0020 TYPE "C" SIZE 11 OF oBrwMark	//"Cargo"
		ADD COLUMN oColEnt DATA &("{ || aCampos[oBrwMark:At()][2] }") TITLE STR0021 TYPE "C" SIZE 30 OF oBrwMark	//"Descrição"
		ACTIVATE FWBROWSE oBrwMark	
		oDlg:Activate()

	Else	

		lRet := ConPad1( , , , "SUM", , , .F. )

		If	lRet
			_F3CodCargo := SUM->UM_CARGO
		EndIf
		
	EndIf		 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} CA210HieRet
Retorna codigo do cargo selecionado na funcao CA210HieCar() para o campo AO3_CARGO

@param Nenhum 
 
@return _F3CodCargo, Codigo do cargo selecionado

@author  Eduardo Gomes Junior 
@version P12
@since   16/10/2015  
/*/
//-------------------------------------------------------------------
Function CA210HieRet() 
Return(_F3CodCargo) 

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210BPosVld

Bloco executado para validar o formulario antes da gravação.

@sample	CRM210BPosVld( oModel )

@param		oModel, objeto, Model usuários do CRM

@return	Nenhum

@author	Anderson Silva
@since		11/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM210BPosVld( oModel )
	Local nOperation	:= 0
	Local lRet 			:= .T.

	Default oModel := FwModelActive()

	nOperation := oModel:GetOperation()

	If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
		//Valida se existe um papel principal para usuario.  
		lRet := CRM210VPPr( oModel )
		
		If lRet
			//Valida se o codigo do vendedor está sendo utilizando por outro papel de usuario.    
			lRet := CRM210VVen( oModel ) 
		EndIf
	EndIf

Return( lRet )


//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210Active

Bloco executado ao iniciar o formulario MVC para inclusao, alteracao, exclusao e 
visualizacao.                       

@sample	CRM210Active( oModel )

@param		oModel, objeto, Model usuários do CRM

@return	Nenhum

@author	Anderson Silva
@since		11/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM210Active( oModel )
	Local nOperation := oModel:GetOperation()
	
	If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
		//Inicia um papel padrão para o usuario do CRM na inclusão.   
		CRM210InitPap( oModel )	
	EndIf
Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210InitPap()

Inicia um papel padrão para o usuario do CRM caso o mesmo não possui nenhum.                  

@sample	CRM210InitPap( oModel ))

@param		oModel, objeto, Model usuários do CRM

@return	Nenhum

@author	Anderson Silva
@since		11/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM210InitPap( oModel )
	Local cUserRole	:= SuperGetMv("MV_CRMUSRP",,"000001") 
	Local oMdlAO3	:= oModel:GetModel("AO3MASTER")
	Local oMdlAZS 	:= oModel:GetModel("AZSDETAIL")

	//Cadastro de vendedor inicializa automaticamente o papel do padrão.
	If !Empty( cUserRole ) .And. !IsInCallStack("MATA040")
		DbSelectArea("AZR")
		AZR->( DbSetOrder(1) ) //AZR_FILIAL+AZR_PAPEL
		
		If AZR->( DbSeek( xFilial("AZR") + cUserRole ) )  
			If oMdlAZS:IsEmpty()
			
				oMdlAZS:SetValue("AZS_PAPEL" 	, cUserRole )						//Papel do Usuario
				oMdlAZS:SetValue("AZS_CODUND"	, oMdlAO3:GetValue("AO3_CODUND"	) )	//Unidade de Negocio
				oMdlAZS:SetValue("AZS_CODEQP"	, oMdlAO3:GetValue("AO3_CODEQP"	) ) //Equipe
				oMdlAZS:SetValue("AZS_IDESTN"	, oMdlAO3:GetValue("AO3_IDESTN"	) ) //Id. Inteligente da Estrutura de negocio
				oMdlAZS:SetValue("AZS_NVESTN"	, oMdlAO3:GetValue("AO3_NVESTN"	) ) //Nivel da Estrutura de Negocio
				oMdlAZS:SetValue("AZS_VEND"		, oMdlAO3:GetValue("AO3_VEND"	) ) //Vendedor
				oMdlAZS:SetValue("AZS_PAPPRI"	, "1" ) 								 //Papel Principal?
				
				//Limpa os dados da AO3 para evitar duplicidade nos dados
				oMdlAO3:LoadValue("AO3_CODUND"	,""	)	//Unidade de Negocio
				oMdlAO3:LoadValue("AO3_CODEQP"	,""	)	//Equipe
				oMdlAO3:LoadValue("AO3_IDESTN"	,""	)	//Id. Inteligente da Estrutura de negocio
				oMdlAO3:LoadValue("AO3_NVESTN"	,0	)	//Nivel da Estrutura de Negocio
				oMdlAO3:LoadValue("AO3_VEND"	,""	)	//Vendedor
			
			EndIf
		EndIf
		
	EndIf

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210NUPap

Retorna o nome do usuario + nome do seu papel.          

@sample	CRM210NUPap( cIdUserRole )

@param		cIdUserRole	,caracter	,Código do Usuário + Sequencia + Papel
 
@return	cName			,caracter	, Nome do Usuario + [ Nome do Papel ]

@author	Anderson Silva
@since		28/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRM210NUPap( cIdUserRole )
	Local cCodUser	:= ""
	Local cSeqRole	:= ""
	Local cName		:= ""

	Default cIdUserRole	:= ""

	If !Empty( cIdUserRole ) 
		cCodUser	:= SubStr( cIdUserRole, 1, 6 )
		cSeqRole	:= SubStr( cIdUserRole, 7, Len(cIdUserRole) )
		cName		:= AllTrim( CRMXLoadUser( cCodUser )[4] + " [ " + CRM210NRole( cSeqRole, .T. ) + " ] " )
	EndIf

Return( cName )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210NPAPER()

Função Legado
@return	CRM210NRole( cRole, lSequence )

@version	12
/*/
//-----------------------------------------------------------------------------
Function CRM210NPAPER( cRole, lSequence )
Return CRM210NRole( cRole, lSequence )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210NRole()

Retorna o nome do papel vinculado uma sequencia do usuario ou não.                

@sample	CRM210NRole( cRole, lSequence )

@param		cRole		, caracter	, Código do Papel
			lSequence	, logico	, Define se codigo do papel possui sequencia de usuario. 
 

@return	cName		,caracter	, Nome do Papel		

@author	Anderson Silva
@since		12/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRM210NRole( cRole, lSequence )
	Local aAreaAZR	:= {}
	Local cName 	:= ""
	Local nTamSeq	:= 0 
	Local nTamPap	:= 0

	Default cRole 	:= ""
	Default lSequence	:= .F.

	If !Empty( cRole )
		nTamSeq	:= TamSX3("AZS_SEQUEN")[1]
		nTamPap	:= TamSX3("AZR_PAPEL")[1]

		If lSequence 
			cRole := SubStr( cRole, nTamSeq+1, nTamPap ) 
		EndIf
		
		If Len( cRole ) == nTamPap 
		
			aAreaAZR := AZR->(GetArea())
			
			DbSelectArea("AZR")
			AZR->( DbSetOrder(1) ) //AZR_FILIAL+AZR_PAPEL
			
			If AZR->( DbSeek(xFilial("AZR") + cRole) )
				cName := AllTrim( AZR->AZR_NOMPAP )
			EndIf
			
			RestArea( aAreaAZR )
			
		EndIf	
	EndIf

Return( cName )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210VdSP()

Valida a sequencia + papel atribuida para um usuario do CRM.              

@sample	CRM210VdSP( cIdUserRole )

@param		cIdUserRole	, caracter	, Id do papel do usuario sendo: Código do usuario + Sequencia + Papel
		
@return	lRetorno	, logico	, Retorna verdadeiro se a sequencia + papel foi atribuido para usuario.

@author	Anderson Silva
@since		12/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRM210VdSP( cIdUserRole )
	Local aAreaAZS		:= {}
	Local lRet 			:= .T.

	Default cIdUserRole := ""

	If !Empty( cIdUserRole )
		aAreaAZS := AZS->(GetArea())
		
		DbSelectArea("AZS")
		AZS->( DbSetOrder(1) ) //AZS_FILIAL+AZS_CODUSR+AZS_SEQUEN+AZS_PAPEL
			
		If !AZS->( DbSeek(xFilial("AZS") + cIdUserRole ) )
			lRet := .F.
			Help( " ", 1, "CRM210VDSP", , OemToAnsi( STR0023 ), 3, 0)  //"Papel não existe ou não foi atribuido para este usuario."
		EndIf
			
		RestArea( aAreaAZS )

	EndIf

Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210VPPr()

Valida se existe um papel principal para usuario.            

@sample	CRM210VPPr()

@param		Nenhum
		
@return	lRetorno	, logico	, Retorna verdadeiro se já existe um papel principal.

@author	Anderson Silva
@since		12/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM210VPPr( oModel )
	Local lRet 		:= .T.
	Local oMdlAZS	:= Nil
	Local nLinAtu	:= 0
	Local nX		:= 0

	Default oModel:= FwModelActive()
	
	oMdlAZS := oModel:GetModel("AZSDETAIL")
	
	If oMdlAZS:GetValue("AZS_PAPPRI") == "1"
		nLinAtu := oMdlAZS:GetLine()
		For nX := 1 To oMdlAZS:Length()
			oMdlAZS:GoLine( nX )
			If ( !oMdlAZS:IsDeleted() .And. nX <> nLinAtu .And. oMdlAZS:GetValue("AZS_PAPPRI") == "1" )
				Help(" ",1,"CRM210VPPr", , OemToAnsi( STR0024 ), 3, 0) //"Já existe um papel definido como principal."
				lRet := .F.
				Exit
			EndIf
		Next nX
		oMdlAZS:GoLine( nLinAtu )
	EndIf
	
Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM210VVen()

Valida se o codigo do vendedor está sendo utilizando por outro papel de usuario.           

@sample	CRM210VVen()

@param		Nenhum
		
@return	lRetorno	, logico	, Retorna verdadeiro se já existe um 
									  outro papel de usuario vinculado a este vendedor.

@author	Anderson Silva
@since		12/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Static Function CRM210VVen( oModel ) 
	Local aAreaAZS		:= {}
	Local lRet			:= .T.
	Local oMdlAO3		:= Nil
	Local oMdlAZS		:= Nil
	Local cCodUser		:= Nil
	Local cCodVend		:= Nil
	Local nLinAtu		:= 0 
	Local nX			:= 0
	
	Default oModel	:= FwModelActive()
	
	oMdlAO3		:= oModel:GetModel("AO3MASTER")
	oMdlAZS		:= oModel:GetModel("AZSDETAIL")
	cCodUser	:= oMdlAO3:GetValue("AO3_CODUSR")
	cCodVend	:= oMdlAZS:GetValue("AZS_VEND")
	
	If !Empty( cCodVend ) 
		aAreaAZS		:= AZS->( GetArea() )
		nLinAtu 	:= oMdlAZS:GetLine()
			
		For nX := 1 To oMdlAZS:Length()
			oMdlAZS:GoLine( nX )
			If ( !oMdlAZS:IsDeleted() .And. nX <> nLinAtu .And. oMdlAZS:GetValue("AZS_VEND") == cCodVend )
				Help(" ",1,"CRM210VVen", , OemToAnsi( STR0025 ), 3, 0) //"Este vendedor está sendo utilizado por outro papel de usuário!"	
				lRet := .F.
				Exit
			EndIf
		Next nX
	
		oMdlAZS:GoLine( nLinAtu )
			
		If lRet	
			DBSelectArea("AZS")
			AZS->(DBSetOrder(4)) //AZS_FILIAL + AZS_VEND
			
			If ( AZS->( DBSeek( xFilial("AZS") + cCodVend ) ) .And. AZS->AZS_CODUSR <> cCodUser	)
				Help(" ",1,"CRM210VVen", , OemToAnsi( STR0025 ), 3, 0) //"Este vendedor está sendo utilizado por outro papel de usuário!"
				lRet := .F.
			EndIf
		EndIf
		RestArea( aAreaAZS )
	EndIf
Return( lRet ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} CRMA210AZSPre
Pré validação da lista de papeis de usuários. 

@param oModel, objeto, Estrutura de negócio. 
@param nLine, numérico, Linha selecionada na lista.
@param cAction, objeto, Ação realizada na linha. 
@return lOk, lógico, Indica se a ação é válida.

@author  Valdiney V GOMES
@version P12
@since 	 21/01/2015
/*/
//-------------------------------------------------------------------
Static Function CRMA210AZSPre( oModel, nLine, cAction ) 
	Local cUser 	:= ""
	Local cSequence	:= ""
	Local cRole		:= ""
	Local lOk 		:= .T. 

	Default nLine 	:= 0
	Default cAction	:= ""

	If ( cAction == "DELETE" )
	 	cUser 		:= oModel:GetValue("AZS_CODUSR")
	 	cSequence	:= oModel:GetValue("AZS_SEQUEN")	
	 	cRole		:= oModel:GetValue("AZS_PAPEL") 
	
		//-------------------------------------------------------------------
		// Localiza a entidade na estrutura de negócio.  
		//-------------------------------------------------------------------		
		AO5->( DBSetOrder( 2 ) )
		
		If ( AO5->( DBSeek( xFilial("AO5") + "AZS" + cUser + cSequence + cRole ) ) ) 
			Help( ,, "HELP",, STR0026, 1, 0 ) //"Não é possivel excluir papeis vinculados na estrutura de negócio!"
			lOk := .F.
		EndIf
	EndIf
	
Return lOk

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM240F3PAP

Consulta padrão especifica Papeis de Usuário - USRPAP.        

@sample	CRM240F3PAP()

@param		Nenhum
		
@return	lRetorno	, logico	, Retorna verdadeiro para encerrar a consulta apos a utilizacao.

@author	Anderson Silva
@since		27/01/2016
@version	12
/*/
//------------------------------------------------------------------------------
Function CRM240F3PAP()	
	__cF3UserRole := CRMXUIRole(/*cCodUser*/, .T., /*cTitle*/, .T., /*lBtnNewRole*/ )
Return( .T. )

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRM240RF3P

Retorna id do papel Código do Usuário + Sequencia + Papel selecionado no F3-USRPAP

@sample	CRM240F3PAP()

@param		Nenhum
		
@return	__cF3UserRole ,caracter	,Código do Usuário + Sequencia + Papel

@author	Anderson Silva
@since		27/01/2016
@version	12
/*/
//-----------------------------------------------------------------------------
Function CRM240RF3P()
Return( __cF3UserRole )
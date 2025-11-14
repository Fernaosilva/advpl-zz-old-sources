#INCLUDE 'PROTHEUS.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSA153.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA153C()
MVC Contrato de demandas 
@author  Gustavo Krug
@since   13/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function TMSA153C()
PRIVATE lMsErroAuto := .F.
Return

/*---------------------------------------------------
MenuDef
---------------------------------------------------*/
Static Function Menudef()
Local aRotina := {}

	aAdd(aRotina, {STR0026,'VIEWDEF.TMSA153C', 0, 3, 0, NIL}) //Incluir
	aAdd(aRotina, {STR0027,'VIEWDEF.TMSA153C', 0, 4, 0, NIL}) //Alterar
	aAdd(aRotina, {STR0028,'VIEWDEF.TMSA153C', 0, 2, 0, NIL}) //Visualizar
	aAdd(aRotina, {STR0029,'VIEWDEF.TMSA153C', 0, 5, 0, NIL}) //Excluir
	aAdd(aRotina, {STR0060,'VIEWDEF.TMSA153C', 0, 9, 0, NIL}) //Copiar
	aAdd(aRotina, {STR0038,'T153SUSP()', 0, 4, 0, NIL}) //Suspender Contrato
	aAdd(aRotina, {STR0044,'T153RETM()', 0, 4, 0, NIL}) //Retomar Contrato
	aAdd(aRotina, {STR0045,'T153ENCE()', 0, 4, 0, NIL}) //Encerrar Contrato
	aAdd(aRotina, {STR0062,'TMCONDEM()', 0, 4, 0, NIL}) //Gerar Demandas
	aAdd(aRotina, {STR0063,'TMA154Par(3, DL7->DL7_COD, , , , DL7->DL7_CLIDEV, DL7->DL7_LOJDEV, 1)', 0, 4, 0, NIL}) //Tracking 
	
Return aRotina

/*---------------------------------------------------
ModelDef
---------------------------------------------------*/
Static Function ModelDef()
Local oModel  := MPFormModel():New('TMSA153C',,,{|oModel| TMA153CGRV(oModel)},)
Local oStruDL7 := FWFormStruct(1, "DL7")
Local oStrDLA1 := FWFormStruct(1, "DLA")
Local oStrDLA2 := FWFormStruct(1, "DLA")

	oModel:SetDescription(STR0030) //Contratos de demandas
	
	oStruDL7:AddTrigger("DL7_UM", "DL7_UM", {||.T.}, {|oModel|T153DL7UM(oModel)})
	
	//Seta inicializador padrão para cada grid
	oStrDLA1:SetProperty("DLA_TIPREG",MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,"1"))
	oStrDLA2:SetProperty("DLA_TIPREG",MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,"2"))
	
	oModel:AddFields('MASTER_DL7',nil,oStruDL7)
	oModel:SetPrimaryKey({"DL7_FILIAL","DL7_COD"})	
	oModel:GetModel('MASTER_DL7'):SetFldNoCopy({'DL7_COD','DL7_INIVIG','DL7_FIMVIG','DL7_QTDDEM','DL7_QTDPLN','DL7_QTDPRG','DL7_QTDVIA','DL7_QTDDEX','DL7_QTDREC','DL7_STATUS'})

	oModel:AddGrid('GRID_ORI','MASTER_DL7',oStrDLA1, /*bLinePre*/,  { | oDlOri | T153REGVLD( oDlOri, '1') } ,  { | oDlOri,nLine,cOpera | T153PREVAL( oDlOri, nLine, cOpera) } ,{ | oDlOri | T153RPOSVL(oDlOri,'1') } )
	oModel:AddGrid('GRID_DES','MASTER_DL7',oStrDLA2, /*bLinePre*/,  { | oDlDes | T153REGVLD( oDlDes, '2') } , /*bPreVal*/                                                     ,{ | oDlOri | T153RPOSVL(oDlOri,'2') } )
	
	oModel:GetModel('GRID_ORI'):SetOptional(.T.)
	oModel:GetModel('GRID_DES'):SetOptional(.T.)
	
	// Faz relacionamento entre os compomentes do model
	oModel:SetRelation( 'GRID_ORI', { { 'DLA_FILIAL', 'xFilial( "DLA" )' }, { 'DLA_CRTDMD', 'DL7_COD' },{ 'DLA_TIPREG', '"1"' }}, DLA->( IndexKey( 1 ) ) )
	// Liga o controle de nao repeticao de linha
	oModel:GetModel( 'GRID_ORI' ):SetUniqueLine( { 'DLA_TIPREG', "DLA_CODREG"} )	
	
	// Faz relacionamento entre os compomentes do model
	oModel:SetRelation( 'GRID_DES', { { 'DLA_FILIAL', 'xFilial( "DLA" )' }, { 'DLA_CRTDMD', 'DL7_COD' },{ 'DLA_TIPREG', '"2"' }}, DLA->( IndexKey( 1 ) ) )
	// Liga o controle de nao repeticao de linha
	oModel:GetModel( 'GRID_DES' ):SetUniqueLine( { 'DLA_TIPREG', "DLA_CODREG" } )
	
Return oModel

/*---------------------------------------------------
ViewDef
---------------------------------------------------*/
Static Function ViewDef()
Local oModel   := FWLoadModel('TMSA153C')
Local oStruDL7 := FWFormStruct(2,'DL7')
Local oStrDLA1 := FWFormStruct(2,'DLA')
Local oStrDLA2 := FWFormStruct(2,'DLA')

	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados sera utilizado
	oView:SetModel( oModel )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField( 'VIEW_DL7', oStruDL7, 'MASTER_DL7' )	
	
	oStrDLA1:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	oStrDLA2:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	
	//remove o campo da grid desejada
	oStrDLA1:RemoveField( 'DLA_TIPREG' )
	oStrDLA2:RemoveField( 'DLA_TIPREG' )	
	oStrDLA1:RemoveField( 'DLA_CODDMD' )
	oStrDLA2:RemoveField( 'DLA_CODDMD' )
	oStrDLA1:RemoveField( 'DLA_SEQDMD' )
	oStrDLA2:RemoveField( 'DLA_SEQDMD' )
	oStrDLA1:RemoveField( 'DLA_CRTDMD' )
	oStrDLA2:RemoveField( 'DLA_CRTDMD' )		
	oStrDLA2:RemoveField( 'DLA_QUANT' )
			
	oView:CreateHorizontalBox('BOX_FORM',45)
	oView:CreateHorizontalBox('BOX_DOWN',55)

	
	oView:CreateVerticalBox('BOX_VER', 100 ,'BOX_DOWN')
	
	oView:CreateHorizontalBox('BOX_ORI',50,'BOX_VER')	
	oView:CreateHorizontalBox('BOX_DES',50,'BOX_VER')	

	oView:AddGrid('GRID_ORI', oStrDLA1, 'GRID_ORI')
	oView:AddGrid('GRID_DES', oStrDLA2, 'GRID_DES')
	
	oView:AddIncrementField( 'GRID_ORI', 'DLA_SEQREG' )
	oView:AddIncrementField( 'GRID_DES', 'DLA_SEQREG' )
	
	oView:EnableTitleView('GRID_ORI', STR0031) //Região Origem 
	oView:EnableTitleView('GRID_DES', STR0032) //Região Destino
	
	oView:SetOwnerView( 'VIEW_DL7', 'BOX_FORM')
	oView:SetOwnerView( 'GRID_ORI', 'BOX_ORI')
	oView:SetOwnerView( 'GRID_DES', 'BOX_DES')

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} T153C_QTOT()
Ao alterar, valida se Quantidade Total informada é menor que quantidade cadastrada préviamente
@author  Gustavo Krug
@since   13/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153C_QTOT()
Local lRet := .T.
Local aAreaDL7 := DL7->(GetArea("DL7"))

	DbSelectArea("DL7")
	DBSetOrder(1)
	If DL7->(MsSeek(xFilial("DL7")+M->DL7_COD))
		If M->DL7_QTDTOT < DL7->DL7_QTDTOT                                                                                                 
			Help( ,1, 'TMSA153C3',, '', 1, 0 )
			lRet := .F.
		EndIf
	EndIf

	RestArea(aAreaDL7)	
	
Return lRet
                                                                                           
//-------------------------------------------------------------------
/*/{Protheus.doc} T153C_DATA()
Valida se data informada é inferior a data atual
@author  author
@since   date
@version version
/*/
//-------------------------------------------------------------------
Function T153C_DATA()
	Local lRet := .T.
	if !Empty(M->DL7_FIMVIG) .AND. !Empty(M->DL7_INIVIG)
		if M->DL7_FIMVIG < M->DL7_INIVIG                                                                                                                                                                                                       
			Help( ,1, 'TMSA153C4',, '', 1, 0 )
			lRet := .F.
		EndIf
		if lRet
			lRet:= TMA153CVLD()
		endif
	endif
 Return lRet
 
//-------------------------------------------------------------------
/*/{Protheus.doc} T153DL7UM()
Gatilho do campo DL7_UM para apagar dados das quantidades de acordo com o tipo de unidade informado.
@author  Marlon Augusto Heiber
@since   11/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153DL7UM(oModel)
	Local oModelAux := oModel:GetModel( 'MASTER_DL7' )
	Local oModelDLA	:= oModelAux:GetModel('GRID_ORI')
	Local nX := 0
	Local nLintemp := oModelDLA:GetLine()
	
	If M->DL7_UM <> "2"
		oModel:LoadValue("DL7_QTDSLD",TMCalcQtd("SALDO", 0, 1))
		oModel:LoadValue("DL7_QTDDEX",TMCalcQtd("EXTRA", 0, 1))
		oModel:LoadValue("DL7_QTDTOT",0)
		oModel:GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.F.})
	ElseIf M->DL7_UM == "2"
		oModel:GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.T.})
		For nX := 1 to oModelDLA:GetQtdLine()
			oModelDLA:GoLine(nX)  // Vai pra primeira linha para varrer o grid de regiao.
			If !oModelDLA:IsDeleted(nX) 
				oModelDLA:LoadValue("DLA_QUANT",0)
				oModelDLA:ClearField("DLA_QUANT",nX)
			EndIf
		Next nx
		oModelDLA:GoLine(nLintemp)

		oModel:LoadValue("DL7_QTDTOT",0)
		oModel:LoadValue("DL7_QTDSLD",TMCalcQtd("SALDO", 0, 1))
		oModel:LoadValue("DL7_QTDDEX",TMCalcQtd("EXTRA", 0, 1))
	
	EndIf
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} T153PREVAL()
Função de pré-validação do submodelo, é invocado na deleção de linha, no undelete da linha, na inserção de uma linha e nas tentativas de atribuição de valor.
@author  Marlon Augusto Heiber
@since   10/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153PREVAL( oModelGrid, nLine, cOpera)
	Local lRet       := .T.
	Local oModelDL7 := oModelGrid:GetModel( 'MASTER_DL7' )//FWLoadModel('TMSA153C') 
	Local nOperation :=  oModelGrid:GetOperation()
	Local nQtdTot := 0
	Local nX := 0
	Local nLintemp := oModelGrid:GetLine()
	Local lQuant:= .F.

	if Type("M->DLA_QUANT") <> "U"
		lQuant:= .T.
	endif

	//Efetua a soma da quantidade do grid de regiao de origem quando a unidade do contrato for diferente de 2
	If (M->DL7_UM <> "2") .AND. !EMPTY(M->DL7_UM) .And. (nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE)		
		If cOpera == "SETVALUE"	
			For nX := 1 to oModelGrid:GetQtdLine()
				oModelGrid:GoLine(nX)  // Vai pra primeira linha para varrer o grid de regiao.
				If !oModelGrid:IsDeleted(nX) .AND. lQuant 
					If !(nLine == nX )  //Como a função é chamada na pré validação, o valor do campo é o anterior, por isso aqui é validade par apegar da memória
						nQtdTot += oModelGrid:GetValue("DLA_QUANT")
					Else
						nQtdTot += M->DLA_QUANT 
					EndIf
					
				EndIf
			Next nx
			if !(nQtdTot<0) .AND. lQuant
				oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.T.})
				if !oModelDL7:SetValue("MASTER_DL7","DL7_QTDTOT",nQtdTot)
					lRet:= .F.
				endif
				oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.F.})
			endif
			
			oModelGrid:GoLine(nLintemp)  //Retorna para a linha que estava possionado		
		Elseif  cOpera == "DELETE" 	
		
			nQtdTot := oModelDL7:GetValue("MASTER_DL7","DL7_QTDTOT") - oModelGrid:GetValue("DLA_QUANT")

			oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.T.})
			if !oModelDL7:SetValue("MASTER_DL7","DL7_QTDTOT",nQtdTot)
				lRet:= .F.
			endif
			oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.F.})
			
			
		Elseif cOpera == "UNDELETE"

			nQtdTot := oModelDL7:GetValue("MASTER_DL7","DL7_QTDTOT") + oModelGrid:GetValue("DLA_QUANT")

			oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.T.})
			if !oModelDL7:SetValue("MASTER_DL7","DL7_QTDTOT",nQtdTot)
				lRet:= .F.
			endif
			oModelDL7:GetModel('MASTER_DL7'):GetStruct():SetProperty("DL7_QTDTOT", MODEL_FIELD_WHEN,{||.F.})
			
			
		EndIf
		
	Endif
	
Return lRet                    
      
//-------------------------------------------------------------------
/*/{Protheus.doc} TMA153CGRV
Realiza a validação tudo OK após clicar em confirmar e grava registros.
@author  Marlon Augusto Heiber	
@since   08/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function TMA153CGRV(oModel)
Local lRet		:= .T.
Local lRegiao 	:= .F.
Local oModelDLA := oModel:GetModel('GRID_ORI')
Local nOperation:= oModel:GetOperation()
Local nX		:= 0
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
		For nX := 1 to oModelDLA:GetQtdLine()
			oModelDLA:GoLine(nX)
			If !oModelDLA:IsDeleted(nX) .AND. !Empty(oModelDLA:GetValue("DLA_CODREG"))
				lRegiao := .T.//Encontrada uma linha não deletada com a regiao de origem informada	
				Exit		
			Endif
		Next nX
		If !lRegiao 
			oModel:SetErrorMessage (,,,,,"Contrato de demanda não possui região de origem cadastrada. Favor realizar o cadastro no grid Região Origem.")//STR0057
			lRet := .F.
		Endif
	Endif
	//Efetua a gravação dos registros no banco
	Begin Transaction
		If lRet
			If oModel:GetOperation() == MODEL_OPERATION_INSERT
				If __lSX8
					ConfirmSX8()
				EndIf
			EndIf 
			If oModel:GetOperation() == MODEL_OPERATION_DELETE 
				TmIncTrk('1', DL7->DL7_FILIAL, DL7->DL7_COD, , , 'X', , )//Tracking da Exclusão de Contrato de Demanda
			EndIf
			
			lRet := FwFormCommit(oModel)
			
			If lRet .AND. oModel:GetOperation() == MODEL_OPERATION_INSERT
				TmIncTrk('1', DL7->DL7_FILIAL, DL7->DL7_COD, , , 'I', , ) //Tracking da Inclusão de Contrato de Demanda
			EndIf
			If !lRet
				VarInfo("",oModel:GetErrorMessage())
				DisarmTransaction()
				lRet := .F.
				Break
			EndIf				
		EndIf
	End Transaction
Return lRet

//-------------------------------------------------------------------	
/*/{Protheus.doc} T153REGVLD()
Realiza pós validação da linha (Grids origem e Destino)
@author  Gustavo Baptista
@since   13/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153REGVLD( oModelGrid, cTipo )
	Local lRet       := .T.
	Local nX := 0
	Local oModel
	Local nOperation
	
	If cTipo == '1'
		oModel     := oModelGrid:GetModel( 'GRID_ORI' )
	Else
		oModel     := oModelGrid:GetModel( 'GRID_DES' )
	EndIf
	nOperation := oModel:GetOperation()
	
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

		if !Empty(oModelGrid:GetValue('DLA_HRPREV'))
			lRet:= AtVldHora(oModelGrid:GetValue('DLA_HRPREV')) //valida se o formato da hora está ok
			if lRet .AND. len(Alltrim(oModelGrid:GetValue('DLA_HRPREV'))) < 4
				Help( ,, 'HELP',, STR0022, 1, 0 ) //Hora inválida
				lRet:= .F.
			endif
			if lRet .AND. Empty(oModelGrid:GetValue('DLA_DTPREV' ))
				Help( ,, 'HELP',, STR0023, 1, 0 ) //Preencher a data
				lRet:= .F.
			endif
		else
			if !Empty(oModelGrid:GetValue('DLA_DTPREV' ))
				Help( ,, 'HELP',, STR0024, 1, 0 ) //Obrigatório informar o campo de hora
				lRet:= .F.
			endif
		endif
		
		if  !Empty(oModelGrid:GetValue('DLA_DTPREV' )) .AND. oModelGrid:GetValue('DLA_DTPREV' ) < DATE() .and. lRet
			Help( ,, 'HELP',, STR0025, 1, 0 ) //Data não pode ser menor que o dia de hoje
			lRet:= .F.
		endif
		
		
		if  !Empty(oModelGrid:GetValue('DLA_DTPREV' )) .AND. oModelGrid:GetValue('DLA_DTPREV' ) == DATE() .and. lRet
		
			if  !Empty(oModelGrid:GetValue('DLA_HRPREV' )) .AND. oModelGrid:GetValue('DLA_HRPREV' ) < Substr( TIME(),1,2  )+ Substr( TIME(),4,2  ) .and. lRet
				Help( ,, 'HELP',, STR0037, 1, 0 ) //Hora não pode ser menor que hora atual
				lRet:= .F.
			endif
		
	   endif 
		
		
		//Se a data/hora for informada, deve ser validada
		if !Empty(oModelGrid:GetValue('DLA_HRPREV')) .AND. !Empty(oModelGrid:GetValue('DLA_DTPREV'))
	
			//Verifica se existe alguma linha anterior onde a data prevista é menor que a data da linha atual
			if oModelGrid:GetLine() > 1 .AND. lRet
				for nX:= oModelGrid:GetLine()-1 to 1 Step -1
					if !oModelGrid:IsDeleted(nX ) .AND. (!Empty(oModelGrid:GetValue('DLA_HRPREV', nx)) .AND. !Empty(oModelGrid:GetValue('DLA_DTPREV', nx)))
			
						if  oModelGrid:GetValue('DLA_DTPREV' ) < DATE()
							Help( ,, 'HELP',, STR0025, 1, 0 ) //Data não pode ser menor que o dia de hoje
							lRet:= .F.
						endif
			
						//valida se a data da linha atual é menor ou igual a data da linha anterior
						if  oModelGrid:GetValue('DLA_DTPREV' ) < oModelGrid:GetValue('DLA_DTPREV',nX ) .and. lRet
						
							Help( ,, 'HELP',, STR0033 + " " + oModelGrid:GetValue('DLA_CODREG',nX ) , 1, 0 )  //Data prevista não pode ser menor do que a data da região
							
							lRet:= .F.
						elseif oModelGrid:GetValue('DLA_DTPREV' ) == oModelGrid:GetValue('DLA_DTPREV',nX )
		
							if !Empty(oModelGrid:GetValue('DLA_HRPREV')) .AND. (oModelGrid:GetValue('DLA_HRPREV' ) <= oModelGrid:GetValue('DLA_HRPREV',nX ))
								Help( ,, 'HELP',, STR0034 + " " + oModelGrid:GetValue('DLA_CODREG',nX ), 1, 0 )  //Hora prevista precisa ser maior do que a hora prevista da região
								
								lRet:= .F.
							endif
						endif
						exit
					endif
				next nX
			elseif lRet
				if  oModelGrid:GetValue('DLA_DTPREV' ) < DATE()
					Help( ,, 'HELP',, STR0025, 1, 0 ) //Data não pode ser menor que o dia de hoje
					lRet:= .F.
				endif
			endif
			
			if nOperation == MODEL_OPERATION_UPDATE .AND. lRet
			//Verifica se existe alguma linha posterior onde a data prevista é maior que a data da linha atual
				for nX:= oModelGrid:GetLine() to oModelGrid:GetQTDLine()
					if !oModelGrid:IsDeleted(nX ) .AND. nX <> oModelGrid:GetLine()  
						//
						
						//valida se a data da linha atual é menor ou igual a data da linha posterior
						if oModelGrid:GetValue( 'DLA_DTPREV' ) > oModelGrid:GetValue( 'DLA_DTPREV',nX ) .AND. !Empty(oModelGrid:GetValue( 'DLA_DTPREV',nX ))
						
							Help( ,, 'HELP',, STR0035 + " " + oModelGrid:GetValue('DLA_CODREG',nX ), 1, 0 )  //Data prevista não pode ser maior do que a data da região 
						
							lRet:= .F.
						elseif oModelGrid:GetValue( 'DLA_DTPREV' ) == oModelGrid:GetValue( 'DLA_DTPREV',nX ) .AND. !Empty(oModelGrid:GetValue( 'DLA_DTPREV',nX ))
		
							if !Empty(oModelGrid:GetValue('DLA_HRPREV')) .AND. (oModelGrid:GetValue( 'DLA_HRPREV' ) >= oModelGrid:GetValue( 'DLA_HRPREV',nX ))
								Help( ,, 'HELP',, STR0036 + " " + oModelGrid:GetValue('DLA_CODREG',nX ), 1, 0 ) //Hora prevista precisa ser menor do que a hora prevista da região 
								
								lRet:= .F.
							endif
						endif
						exit
					endif
				next nX
			endif
		endif
	EndIf
	
Return lRet

//-------------------------------------------------------------------	
/*/{Protheus.doc} T153RPOSVL()
Realiza pós validação das grids referente a regiões
@author  Marcelo Radulski Nunes
@since   30/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T153RPOSVL( oModelGrid , cTipo )
	Local lRet       := .T.
	Local nX := 0
	Local oModel
	Local nOperation
	Local cTemp:= GetNextAlias()
	Local cQuery := ''
	Local nCont := 0
	
	if cTipo == '1'
		oModel     := oModelGrid:GetModel( 'GRID_ORI' )
	else
		oModel     := oModelGrid:GetModel( 'GRID_DES' )
	endif
	
	nOperation := oModel:GetOperation()
	
	If nOperation == MODEL_OPERATION_UPDATE
		for nX:= oModelGrid:GetLine() to oModelGrid:GetQTDLine()
			if oModelGrid:IsDeleted(nX)
				cQuery:= " SELECT COUNT(DL8_COD) as Contador "
				cQuery+= " FROM "+RetSqlName('DL8')+ " DL8, " + RetSqlName('DLA')+ " DLA " 
				cQuery+= " WHERE DL8.DL8_FILIAL = '" + xFilial('DL8') + "'"
				cQuery+= " AND DL8.DL8_CRTDMD = '"+ oModelGrid:GetValue('DLA_CRTDMD') +"'"
				cQuery+= " AND DL8.D_E_L_E_T_ = ' ' "
				cQuery+= " AND DLA.DLA_FILIAL = '" + xFilial('DLA') + "'"
				cQuery+= " AND DLA.DLA_CODDMD = DL8.DL8_COD "
				cQuery+= " AND DLA.DLA_SEQDMD = DL8.DL8_SEQ "
				cQuery+= " AND DLA.DLA_TIPREG = '" + cTipo + "'"
				cQuery+= " AND DLA.DLA_CODREG = '"+ oModelGrid:GetValue('DLA_CODREG') +"'"
				cQuery+= " AND DLA.D_E_L_E_T_ = ' ' "
			
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
		    
		    	nCont:= (cTemp)->Contador
		
				(cTemp)->(DBCLOSEAREA())
				
				if nCont > 0 //Não é possível excluir a região AAAAAA, pois existe(m) demanda(s) vinculada(s) a essa região.
					Help( ,, 'HELP',, STR0053+' '+ AllTrim(oModelGrid:GetValue('DLA_CODREG'))+ ', '+STR0054, 1, 0 )
					Return .F.
				EndIf
			EndIf	
		next nX
	EndIf

Return lRet

Function T153SUSP()

	Local cTemp:= GetNextAlias()
	Local nCont:= 0
	Local cQuery:=''
	Local aJustif:= {}
	Local oModelDL7
	
	if DL7->DL7_STATUS <> '1' //O Contrato de Demandas não pode estar suspenso ou encerrado.

		Help( ,, 'HELP',, STR0039 , 1, 0 ) //"Não é possível suspender um contrato que não está ativo."

	else
	
		cQuery:= " SELECT COUNT(DL8_COD) as Contador "
		cQuery+= " FROM "+RetSqlName('DL8')+ " DL8 "
		cQuery+= " WHERE DL8.DL8_FILIAL = '" + xFilial('DL8') + "'"
		cQuery+= " AND DL8.DL8_CRTDMD = '"+ DL7->DL7_COD +"'"
		cQuery+= " AND DL8.DL8_PLNDMD = '' "
		cQuery+= " AND DL8.D_E_L_E_T_ = '' "

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
		
		nCont:= (cTemp)->Contador
		
		(cTemp)->(DBCLOSEAREA())
		
		if nCont > 0 //Não pode existir demanda em aberto (Demanda sem Planejamento de Demanda)
			Help( ,, 'HELP',, STR0040, 1, 0 )//"Não é possível suspender um contrato que possui demandas sem planejamento."
		else 
		
			if MSGYESNO(STR0042,STR0043)//"Deseja realmente suspender o contrato? " "Confirmação"
			
				aJustif:= TMSMotDmd() //chamar tela de justificativa
				if Len(aJustif) > 0
					TmIncTrk('1', DL7->DL7_FILIAL, DL7->DL7_COD, '', , 'S', aJustif[1], aJustif[2])
					
					oModelDL7 := FWLoadModel('TMSA153C')
					oModelDL7:SetOperation(MODEL_OPERATION_UPDATE)
					oModelDL7:Activate()
					oModelDL7:SetValue("MASTER_DL7","DL7_STATUS",'2')	
					If oModelDL7:VldData()        
						oModelDL7:CommitData()  
						
						MsgInfo(STR0041) //"Contrato foi suspenso."
			
					Else
						VarInfo("",oModelDL7:GetErrorMessage())  
					EndIf 
					oModelDL7:DeActivate()
				endif
			
			endif
		
		endif
		
	endif

Return

Function T153RETM()

	Local oModelDL7
	
	if DL7->DL7_STATUS <> '2' //O Contrato de Demandas só pode estar suspenso.

		Help( ,, 'HELP',, STR0046 , 1, 0 ) //"Não é possível retomar um contrato que não está suspenso."

	else
	
		if MSGYESNO(STR0047,STR0043)//"Deseja realmente retomar o contrato? " "Confirmação"

			aJustif:= TMSMotDmd() //chamar tela de justificativa
			if Len(aJustif) > 0
				TmIncTrk('1', DL7->DL7_FILIAL, DL7->DL7_COD, '', , 'R', aJustif[1], aJustif[2])
				
				oModelDL7 := FWLoadModel('TMSA153C')
				oModelDL7:SetOperation(MODEL_OPERATION_UPDATE)
				oModelDL7:Activate()
				oModelDL7:SetValue("MASTER_DL7","DL7_STATUS",'1')	
				If oModelDL7:VldData()        
					oModelDL7:CommitData()  
			
					MsgInfo(STR0048) //"Contrato foi retomado."
		
				Else
					VarInfo("",oModelDL7:GetErrorMessage())  
				EndIf 
				oModelDL7:DeActivate()
			endif
		endif

	endif
Return


Function T153ENCE()

	Local cTemp:= GetNextAlias()
	Local nCont:= 0
	Local cQuery:=''
	Local aJustif:= {}
	Local oModelDL7
	
	if DL7->DL7_STATUS == '3' //O Contrato de Demandas não pode estar encerrado.

		Help( ,, 'HELP',, STR0049, 1, 0 ) //"Não é possível encerrar um contrato que já está encerrado"

	else
	
		cQuery:= " SELECT COUNT(DL8_COD) as Contador "
		cQuery+= " FROM "+RetSqlName('DL8')+ " DL8 "
		cQuery+= " WHERE DL8.DL8_FILIAL = '" + xFilial('DL8') + "'"
		cQuery+= " AND DL8.DL8_CRTDMD = '"+ DL7->DL7_COD +"'"
		cQuery+= " AND DL8.DL8_PLNDMD = '' "
		cQuery+= " AND DL8.D_E_L_E_T_ = '' "

		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )
		
		nCont:= (cTemp)->Contador
		
		(cTemp)->(DBCLOSEAREA())
		
		if nCont > 0 //Não pode existir demanda em aberto (Demanda sem Planejamento de Demanda)
			Help( ,, 'HELP',, STR0050, 1, 0 )//"Não é possível encerrar um contrato que possui demandas sem planejamento."
		else 
		
			if MSGYESNO(STR0051,STR0043)//"Deseja realmente encerrar o contrato? " "Confirmação"
			
				aJustif:= TMSMotDmd() //chamar tela de justificativa
				if Len(aJustif) > 0
					TmIncTrk('1', DL7->DL7_FILIAL, DL7->DL7_COD, '', , 'E', aJustif[1], aJustif[2])
					
					oModelDL7 := FWLoadModel('TMSA153C')
					oModelDL7:SetOperation(MODEL_OPERATION_UPDATE)
					oModelDL7:Activate()
					oModelDL7:SetValue("MASTER_DL7","DL7_STATUS",'3')	
					If oModelDL7:VldData()        
						oModelDL7:CommitData()  
						
						MsgInfo(STR0052)//"Contrato foi encerrado."
			
					Else
						VarInfo("",oModelDL7:GetErrorMessage())  
					EndIf 
					oModelDL7:DeActivate()
				endif
			
			endif
		
		endif
		
	endif

Return


/*/{Protheus.doc} TMA153CVLD
//Valida os intervalos de datas de vigência
@author gustavo.baptista
@since 09/05/2018
@version 1.0
@return ${return}, ${true or false}

@type function
/*/
Static Function TMA153CVLD()
	Local cQuery := ''
	Local cAliasQry := GetNextAlias()	
	Local lRet := .T.
	Local cCod
	Local cStatus

	if !Empty(M->DL7_FIMVIG) .AND. !Empty(M->DL7_INIVIG)
		if INCLUI
			//verificar se existe um contrato ativo para o mesmo cliente/ tipo de contrato e no mesmo período
			cQuery:= " select DL7_COD, DL7_INIVIG, DL7_FIMVIG, DL7_STATUS from " + RetSqlName('DL7')+ " DL7 "
			cQuery+= " where DL7.DL7_FILIAL = '" + xFilial('DL7') + "'"
			cQuery+= "   and DL7.DL7_CLIDEV = '" + M->DL7_CLIDEV  + "'"
			cQuery+= "   and DL7.DL7_LOJDEV = '" + M->DL7_LOJDEV + "'"
			cQuery+= "   and DL7.DL7_TIPCTR = '" + M->DL7_TIPCTR + "'"
			cQuery+= "   and DL7.DL7_COD <> '" + M->DL7_COD + "'"
			cQuery+= " and (( '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_INIVIG) "
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_FIMVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_FIMVIG) " 
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_FIMVIG) "
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' >= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' <= DL7.DL7_FIMVIG)) "
			cQuery+= " and D_E_L_E_T_ = '' "

			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQry, .F., .T. )

			cCod   := (cAliasQry)->DL7_COD
			dIniVig:= (cAliasQry)->DL7_INIVIG
			dFimVig:= (cAliasQry)->DL7_FIMVIG 
			cStatus:= (cAliasQry)->DL7_STATUS

			(cAliasQry)->(DBCLOSEAREA())

			if !Empty(cCod)
				if cStatus <> '3'
					Help( ,, 'HELP',, STR0055+ cCod +STR0056+ DtoC(StoD(dIniVig)) +' - '+ DtoC(StoD(dFimVig))+".", 1, 0 ) //O período de vigência do contrato atual coincidiu com contrato: 
					lRet := .F.
				endif
			endif

		elseIf ALTERA

			//verificar se existe um contrato ativo para o mesmo cliente/ tipo de contrato e no mesmo período
			cQuery:= " select DL7_COD, DL7_INIVIG, DL7_FIMVIG, DL7_STATUS from " + RetSqlName('DL7')+ " DL7 "
			cQuery+= " where DL7.DL7_FILIAL = '" + xFilial('DL7') + "'"
			cQuery+= "   and DL7.DL7_CLIDEV = '" + M->DL7_CLIDEV  + "'"
			cQuery+= "   and DL7.DL7_LOJDEV = '" + M->DL7_LOJDEV + "'"
			cQuery+= "   and DL7.DL7_STATUS <> '3'"		
			cQuery+= "   and DL7.DL7_TIPCTR = '" + M->DL7_TIPCTR + "'"	
			cQuery+= "   and DL7.DL7_COD <> '" + M->DL7_COD + "'"
			cQuery+= " and (( '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_INIVIG) "
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_FIMVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_FIMVIG) " 
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' <= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' >= DL7.DL7_FIMVIG) "
			cQuery+= "	or (  '"+ DTOS(M->DL7_INIVIG) +"' >= DL7.DL7_INIVIG AND  '"+ DTOS(M->DL7_FIMVIG) +"' <= DL7.DL7_FIMVIG)) "
			cQuery+= " and D_E_L_E_T_ = '' "

			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQry, .F., .T. )

			cCod   := (cAliasQry)->DL7_COD
			dIniVig:= (cAliasQry)->DL7_INIVIG
			dFimVig:= (cAliasQry)->DL7_FIMVIG 

			(cAliasQry)->(DBCLOSEAREA())		

			if !Empty(cCod) // se encontrou algum registro nos intervalos, dá alerta
				Help( ,, 'HELP',, STR0055+ cCod +STR0056+ DtoC(StoD(dIniVig)) +' - '+ DtoC(StoD(dFimVig))+".", 1, 0 ) //O período de vigência do contrato atual coincidiu com contrato: 
				lRet := .F.
			else // se não encontrou, altera o status para ativo ( se a data for maior que hoje, senão, desabilita)
				if M->DL7_INIVIG <= dDataBase .AND. M->DL7_FIMVIG >= dDataBase
					if M->DL7_STATUS == '4'
						M->DL7_STATUS := '1'
					endif
				else
					M->DL7_STATUS := '4'
				endif
			endif
		endif
	endif

RETURN lRet
#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'TmsA149.ch'
//-------------------------------------------------------------------
/*/{Protheus.doc} TmsA141SU
Tela para Retorno de Unitizadores

@author rodrigo.pirolo

@since 22/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function TmsA149() 
	
Local oBrws

Local aRotina	:= MenuDef()

oBrws := FWMBrowse():New()
oBrws:SetAlias( 'DIZ' )
oBrws:SetDescription( STR0001 )//'Retorno de Unitizadores'
oBrws:SetCacheView( .F. )
oBrws:Activate()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Tela para Retorno de Unitizadores

@author rodrigo.pirolo

@since 22/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
	
Local aRotina := {{ STR0018 ,"AxPesqui"         	,0 , 1 },;    //"Pesquisar"
                  { STR0002 ,"VIEWDEF.TMSA149"   ,0 , 2 },;    //"Visualizar" 
                  { STR0004 ,"VIEWDEF.TMSA149"   ,0 , 4 },;    //"Alterar"
                  { STR0005 ,"VIEWDEF.TMSA149"   ,0 , 5 }}     //"Excluir"
                   
Return(aRotina)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author rodrigo.pirolo

@since 28/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
	
Local oView
Local oModel	:= ModelDef()
Local oStr1	:= FWFormStruct(2, 'DIZ')
Local oStr2	:= FWFormStruct(2, 'DIZ')
Local oStr3	:= FWFormStruct(2, 'DIZ')

oView := FWFormView():New()

oView:SetModel(oModel)

oView:AddField('VwFieldDIZ', oStr1, 'MdFieldDIZ' )

oView:AddGrid('VwGridDIZ1', oStr2, 'MdGridDIZ1')
oView:AddGrid('VwGridDIZ2', oStr3, 'MdGridDIZ2')

oView:AddOtherObject('FORM3', {|oButton| T149BUTRU( oButton )}, {|| })

oStr1:RemoveField( 'DIZ_CODCLI' )	
oStr1:RemoveField( 'DIZ_LOJCLI' )	
oStr1:RemoveField( 'DIZ_NOMCLI' )  
oStr1:RemoveField( 'DIZ_CODFOR' )	
oStr1:RemoveField( 'DIZ_LOJFOR' )	
oStr1:RemoveField( 'DIZ_NOMFOR' )
oStr1:RemoveField( 'DIZ_DESUNI' )
oStr1:RemoveField( 'DIZ_CODANA' )
oStr1:RemoveField( 'DIZ_CODUNI' )
oStr1:RemoveField( 'DIZ_STATUS' )
oStr1:RemoveField( 'DIZ_DATA' )
oStr1:RemoveField( 'DIZ_HORA' )
oStr1:RemoveField( 'DIZ_FILATU' )
oStr1:RemoveField( 'DIZ_STADCO' )

oStr1:SetProperty('DIZ_FILORI', MVC_VIEW_CANCHANGE, .F.)
oStr1:SetProperty('DIZ_VIAGEM', MVC_VIEW_CANCHANGE, .F.)

oView:CreateHorizontalBox( 'BOXFORM1', 9)

oStr2:RemoveField( 'DIZ_CODCLI' )	
oStr2:RemoveField( 'DIZ_LOJCLI' )	
oStr2:RemoveField( 'DIZ_NOMCLI' )	 
oStr2:RemoveField( 'DIZ_CODFOR' )	
oStr2:RemoveField( 'DIZ_LOJFOR' )	
oStr2:RemoveField( 'DIZ_NOMFOR' )
oStr2:RemoveField( 'DIZ_VIAGEM' )
oStr2:RemoveField( 'DIZ_FILORI' )
oStr2:RemoveField( 'DIZ_STATUS' )
oStr2:RemoveField( 'DIZ_DATA' )
oStr2:RemoveField( 'DIZ_HORA' )
oStr2:RemoveField( 'DIZ_FILATU' )
oStr2:RemoveField( 'DIZ_STADCO' )

oStr3:RemoveField( 'DIZ_VIAGEM' )
oStr3:RemoveField( 'DIZ_FILORI' )
oStr3:RemoveField( 'DIZ_STATUS' )
oStr3:RemoveField( 'DIZ_DATA' )
oStr3:RemoveField( 'DIZ_HORA' )
oStr3:RemoveField( 'DIZ_FILATU' )
oStr3:RemoveField( 'DIZ_STADCO' )

oView:CreateHorizontalBox( 'BOXFORM2', 40)
oView:CreateHorizontalBox( 'BOX9', 10)

oStr3:SetProperty('DIZ_CODUNI', MVC_VIEW_CANCHANGE, .F.)
oStr3:SetProperty('DIZ_CODANA', MVC_VIEW_CANCHANGE, .F.)
oStr3:SetProperty('DIZ_DESUNI', MVC_VIEW_CANCHANGE, .F.)

oView:CreateHorizontalBox( 'BOXFORM4', 40)

oView:SetOwnerView('VwGridDIZ2','BOXFORM4')
oView:SetOwnerView('FORM3','BOX9')
oView:SetOwnerView('VwGridDIZ1','BOXFORM2')

oView:SetOwnerView('VwFieldDIZ','BOXFORM1')

oView:EnableTitleView('VwGridDIZ2' , STR0006 )//'Unitizadores Não Retornados'
oView:EnableTitleView('VwGridDIZ1' , STR0007 )// 'Unitizadores Retornados'
oView:EnableTitleView('VwFieldDIZ' , STR0008 )//'Viagem'     

oView:SetFieldAction( 'DIZ_CODUNI', { |oView| A149VldUni(),oView:Refresh() } )//validação se o unitizador esta em uso no cliente/parceiro
oView:SetFieldAction( 'DIZ_CODANA', { |oView| A149VldUni(),oView:Refresh()  } )//validação se o unitizador esta em uso no cliente/parceiro


Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author rodrigo.pirolo

@since 28/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
	
Local oModel
Local oStr1		:= FWFormStruct(1,'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_FILIAL|DIZ_FILORI|DIZ_VIAGEM|"})
Local oStr2		:= FWFormStruct(1,'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_CODUNI|DIZ_CODANA|DIZ_DESUNI|DIZ_STATUS|DIZ_CODCLI|"})
Local oStr3		:= FWFormStruct(1,'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_CODUNI|DIZ_CODANA|DIZ_DESUNI|DIZ_CODCLI|DIZ_LOJCLI|DIZ_NOMCLI|DIZ_CODFOR|DIZ_LOJFOR|DIZ_NOMFOR|DIZ_STATUS|"})
Local bCommit		:= { | oModel | GravaTRU( oModel ) }
Local bPosVldL	:= { | oModelGrid | PosVldLin( oModelGrid ) }
Local bPreVld		:= { | oModelGrid, nLine, cAcao | PreVldLin( oModelGrid, nLine, cAcao ) }
Local aArea		:= GetArea()

oModel := MPFormModel():New('ModelName', , , bCommit )

oModel:addFields('MdFieldDIZ',,oStr1)

oModel:SetPrimaryKey({ 'DIZ_FILIAL', 'DIZ_FILORI', 'DIZ_VIAGEM' })

oModel:addGrid('MdGridDIZ1','MdFieldDIZ', oStr2, bPreVld, bPosVldL, /*bPre*/, /*bLinePost*/, /*bLoad*/)
oModel:GetModel('MdGridDIZ1'):SetUniqueLine( { 'DIZ_CODUNI', 'DIZ_CODANA' } )

oModel:SetRelation('MdGridDIZ1', { { 'DIZ_FILIAL', "FWxFilial('DIZ')" }, { 'DIZ_FILORI', 'DIZ_FILORI' }, { 'DIZ_VIAGEM', 'DIZ_VIAGEM' } }, DIZ->(IndexKey(1)) )

oModel:addGrid('MdGridDIZ2','MdFieldDIZ',oStr3, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bLinePost*/, /*bLoad*/)
oModel:GetModel('MdGridDIZ2')

oModel:SetRelation('MdGridDIZ2', { { 'DIZ_FILIAL', "FWxFilial('DIZ')" }, { 'DIZ_FILORI', 'DIZ_FILORI' }, { 'DIZ_VIAGEM', 'DIZ_VIAGEM' } }, DIZ->(IndexKey(1)) )

oModel:GetModel('MdFieldDIZ'):SetDescription(STR0008)//'Viagem'
oModel:GetModel('MdGridDIZ1'):SetDescription(STR0007)//'Unitizadores Retornados'
oModel:GetModel('MdGridDIZ2'):SetDescription(STR0006)//'Unitizadores Não Retornados'

// Filtro do grid de unitizadores que retornaram.
oModel:GetModel('MdGridDIZ1'):SetLoadFilter( { {"DIZ_STATUS", "'2'"}/*, {"DIZ_CODCLI",  "' '"}*/ } )

// Filtro do grid de divergência.
oModel:GetModel('MdGridDIZ2'):SetLoadFilter( { {"DIZ_STATUS", "'1'"}, {"DIZ_CODCLI",  "' '", MVC_LOADFILTER_NOT_EQUAL} } )

oModel:GetModel('MdGridDIZ1'):SetOptional(.T.) //Preenchimento do Grid é opcional. 

oModel:GetModel('MdGridDIZ2'):SetOptional(.T.) //Preenchimento do Grid é opcional.
oModel:GetModel('MdGridDIZ2'):SetNoInsertLine(.T.) //Não permite inserção de linha no Grid.
oModel:GetModel('MdGridDIZ2'):SetNoDeleteLine(.T.) //Não permite exclusão de linha no Grid.

oModel:SetActivate({ |oModel| ActiveMdl( oModel ) })

RestArea( aArea )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} PreVldLin
Verifica se é possível ou não deletar um unitizador retornado.

@class
@author	Alexandre Yukio Arume
@version	1.0
@since		13/11/2014
@return	lRet: Excluiu ou não
@param		oModelGrid: Grid de Unitizadores retornados
@param		nLine: Linha selecionada do grid
@param		cAcao: Ação realizada na linha do grid
@sample

/*/
//-------------------------------------------------------------------
Static Function PreVldLin(oModelGrid, nLine, cAcao)
	
Local lRet 		:= .T.
Local oModel		:= oModelGrid:GetModel()
Local nOperation	:= oModel:GetOperation()

Local cFilOri		:= DTQ->DTQ_FILORI
Local cViagem		:= DTQ->DTQ_VIAGEM
Local cCodUni		:= ""
Local cCodAna		:= ""

// Se estiver deletando uma linha e for a tela de Manutenção de Retorno de Unitizadores
If cAcao == "DELETE" .AND. nOperation == 4

	oModelGrid:GoLine(nLine)
	
	cCodAna := oModelGrid:GetValue("DIZ_CODANA")
	cCodUni := oModelGrid:GetValue("DIZ_CODUNI")
	
	A149DelUni(cFilOri, cViagem, cCodUni, cCodAna)
		
EndIf   
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A149DelUni
Verifica se é possível ou não deletar um unitizador retornado.

@class
@author	Alexandre Yukio Arume
@version	1.0
@since		14/11/2014
@return	lRet: Excluiu ou não
@param		cFilOri: Filial de Origem
@param		cViagem: Código da viagem
@param		cCodUni: Código do Unitizador
@param		cCodAna: Código Analitico
@sample

/*/
//-------------------------------------------------------------------
Function A149DelUni(cFilOri, cViagem, cCodUni, cCodAna, aRet)
	
Local lRet 	   	:= .T.
Local cQuery		:= ""
Local cAliasQry 	:= GetNextAlias()
Local nCount		:= 0     
Local aArea      := GetArea()

Default aRet		:= {}

If !Empty(cCodUni) .AND. !Empty(cCodAna)

	// Seleciono o registro do último RECNO menor do que o do unitizador deletado.				
	cQuery := "SELECT DIZ.DIZ_FILORI, DIZ.DIZ_VIAGEM, DIZ.DIZ_CODCLI, DIZ.DIZ_LOJCLI, DIZ.DIZ_CODFOR, DIZ.DIZ_LOJFOR, DIZ.DIZ_DATA, DIZ.DIZ_HORA, DIZ_STADCO "
	cQuery += "FROM " + RetSqlName("DIZ") + " DIZ "
	cQuery += "WHERE DIZ.DIZ_FILIAL = '" + xFilial("DIZ") + "' "
	cQuery += "AND DIZ.DIZ_CODUNI = '" + cCodUni + "' "
	cQuery += "AND DIZ.DIZ_CODANA = '" + cCodAna + "' "
	cQuery += "AND DIZ.D_E_L_E_T_ = ' ' "
	cQuery += "AND DIZ.R_E_C_N_O_ = "
	cQuery += "(SELECT MAX(R_E_C_N_O_)FROM " + RetSqlName("DIZ") + " "    
	cQuery += "WHERE DIZ_CODUNI = '" + cCodUni + "' "
	cQuery += "AND DIZ_CODANA = '" + cCodAna + "' "  
	cQuery += "AND DIZ_VIAGEM <> '" + cViagem + "' " 
	cQuery += "AND D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->(!Eof())
                                                         
		AAdd( aRet , {;				
	  		(cAliasQry)->DIZ_FILORI,;
	  		(cAliasQry)->DIZ_VIAGEM,;
			(cAliasQry)->DIZ_CODCLI,;
			(cAliasQry)->DIZ_LOJCLI,; 
			(cAliasQry)->DIZ_CODFOR,;
			(cAliasQry)->DIZ_LOJFOR,;
			(cAliasQry)->DIZ_DATA,;
			(cAliasQry)->DIZ_HORA,;                   
			(cAliasQry)->DIZ_STADCO} )
	
	EndIf
	
	(cAliasQry)->(DbCloseArea())
	cAliasQry 	:= GetNextAlias()
Else
	// Verifico os unitizadores que existem na viagem que esta posicionada.
	cQuery := "SELECT DIZ.DIZ_CODUNI, DIZ.DIZ_CODANA "
	cQuery += "FROM " + RetSqlName("DIZ") + " DIZ "
	cQuery += "WHERE DIZ.DIZ_FILIAL = '" + xFilial("DIZ") + "' "
	cQuery += "AND DIZ.DIZ_FILORI = '" + cFilOri + "' "
	cQuery += "AND DIZ.DIZ_VIAGEM = '" + cViagem + "' "  
   	cQuery += "AND DIZ.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->(!Eof())
	
		While (cAliasQry)->(!Eof())
		
			AAdd( aRet , {;				
				(cAliasQry)->DIZ_CODUNI,;
				(cAliasQry)->DIZ_CODANA})
			
			(cAliasQry)->(DbSkip())	
			
		EndDo
		(cAliasQry)->(DbCloseArea())
		cAliasQry 	:= GetNextAlias()
		
		For nCount := 1 To Len (aRet)  
		
			cAliasQry 	:= GetNextAlias() 
			
			// Verifico os unitizadores selecionados anteriormente, estão presentes em outras viagens.
			cQuery := "SELECT Max(DIZ.DIZ_VIAGEM) Viagem "
			cQuery += "FROM " + RetSqlName("DIZ") + " DIZ "
			cQuery += "WHERE DIZ.DIZ_FILIAL = '" + xFilial("DIZ") + "' "
			cQuery += "AND DIZ.DIZ_FILORI = '" + cFilOri + "' "
			cQuery += "AND DIZ.DIZ_CODUNI = '" + aRet[nCount][1] + "' "
			cQuery += "AND DIZ.DIZ_CODANA = '" + aRet[nCount][2]  + "' "
			cQuery += "AND DIZ.D_E_L_E_T_ = ' ' " 
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)	
						
			If (cAliasQry)->(!Eof()) 
				If (cAliasQry)->VIAGEM <> cViagem
					Help(' ', 1, 'TMSA14901') //Este Unitizador já está sendo utilizado em outras viagens. Favor realizar as exclusões subsequentes.
					lRet := .F.
					Exit
				Endif
			Endif			
			
			(cAliasQry)->(DbCloseArea())    
		
		Next nCount
					
	Else	
		(cAliasQry)->(DbCloseArea())
	Endif
				
EndIf

RestArea(aArea)

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} GravaTRU
Bloco executado na gravacao dos dados.

@class
@author	Rodrigo A. Pirolo
@version	1.0
@since		19/02/2014
@return	lRet, Gravou ou Não Gravou
@Param		oModel, Modelo ativo
@sample

/*/
//-------------------------------------------------------------------

Static Function GravaTRU( oModel )
	
Local lRet		:= .T.

Local oMdlGrid1	:= oModel:GetModel('MdGridDIZ1')	// Recebe o Model do GRID1
Local oMdlGrid2	:= oModel:GetModel('MdGridDIZ2')	// Recebe o Model do GRID2

Local aArea		:= GetArea()
Local nCount	:= 0

DbSelectArea("DIZ")
DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA

// Validação dos dados inseridos no Grid1.
lRet := T149VldRU(.T.)  

For nCount := 1 to oMdlGrid2:Length() // verifica 	
	oMdlGrid2:GoLine(nCount) 
	If !oMdlGrid2:IsDeleted() .AND. !Empty(oMdlGrid2:GetValue("DIZ_CODUNI")) .AND.;
	   ((Empty(oMdlGrid2:GetValue("DIZ_CODCLI")) .OR. Empty(oMdlGrid2:GetValue("DIZ_LOJCLI"))) .AND.;
	    (Empty(oMdlGrid2:GetValue("DIZ_CODFOR")) .OR. Empty(oMdlGrid2:GetValue("DIZ_LOJFOR")))) 
	   		oModel:GetModel():SetErrorMessage(,,,,,STR0016) //'Por favor, identifique em qual Cliente/Parceiro o Unitizador Divergente ficou.'     
	   		lRet := .F. 
			Exit  	
	Endif 
Next nCount

If lRet
	
	DbSelectArea("DCO")
	DCO->(DbSetOrder(1)) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
	
	Begin Transaction
		
		// Grid com unitizadores que voltaram da viagem.
		For nCount := 1 To oMdlGrid1:Length()
			
			oMdlGrid1:GoLine( nCount )
			
			If oMdlGrid1:IsInserted() .AND. !oMdlGrid1:IsDeleted()
			
				// Atualiza DCO para os Unitizadores Retornados QUE VOLTARAM da viagem
				If DCO->(DbSeek( FWxFilial('DCO') + oMdlGrid1:GetValue("DIZ_CODUNI") + oMdlGrid1:GetValue("DIZ_CODANA")))
					
					If RecLock('DCO', .F.)
						
						DCO->DCO_STATUS := "1"  //Disponível
						DCO->DCO_FILORI := FwFldGet("DIZ_FILORI", , oModel)
						DCO->DCO_VIAGEM := FwFldGet("DIZ_VIAGEM", , oModel)
						DCO->DCO_DTFIM  := Date()
						DCO->DCO_HRFIM  := Padr(Time(), TamSx3("DCO_HRFIM")[1]) 
						DCO->DCO_CODCLI	:= Space(Len(DCO->DCO_CODCLI))
						DCO->DCO_LOJCLI	:= Space(Len(DCO->DCO_lOJCLI))    
						DCO->DCO_CODCLI	:= Space(Len(DCO->DCO_CODFOR))
						DCO->DCO_LOJCLI	:= Space(Len(DCO->DCO_LOJFOR))
						DCO->(DbCommit())
						DCO->(MsUnLock())
						
					EndIf
					
				EndIf
				
				If DIZ->(DbSeek( FWxFilial('DIZ') + FwFldGet("DIZ_FILORI",,oModel) +;
						FwFldGet("DIZ_VIAGEM",,oModel) + oMdlGrid1:GetValue("DIZ_CODUNI") + oMdlGrid1:GetValue("DIZ_CODANA")))
					// Para unitizadores que retornaram, adicionamos um novo registro para mantermos o historio.
					If RecLock('DIZ', .T.)
							               
						DIZ->DIZ_FILORI := FwFldGet("DIZ_FILORI", , oModel) 
						DIZ->DIZ_VIAGEM := FwFldGet("DIZ_VIAGEM", , oModel)
						DIZ->DIZ_CODUNI := FwFldGet("DIZ_CODUNI", , oModel)
						DIZ->DIZ_CODANA := FwFldGet("DIZ_CODANA", , oModel)    
						DIZ->DIZ_STATUS := "2" //Chegada
						DIZ->DIZ_DATA := Date()
						DIZ->DIZ_HORA := Padr(Time(), TamSx3("DIZ_HORA")[1])
						DIZ->DIZ_STADCO := "1" //Disponível
						DIZ->(DbCommit())
						DIZ->(MsUnLock())
							
					EndIf
					
				EndIf
				
			EndIf
			
		Next nCount
		
		// Grid com os unitizadores que ficaram em clientes
		For nCount := 1 To oMdlGrid2:Length()
			
			oMdlGrid2:GoLine(nCount)
			
			If !oMdlGrid2:IsDeleted() .AND. DIZ->(DbSeek( FWxFilial('DIZ') + FwFldGet("DIZ_FILORI", , oModel) +;
					FwFldGet("DIZ_VIAGEM", , oModel) + oMdlGrid2:GetValue("DIZ_CODUNI") + oMdlGrid2:GetValue("DIZ_CODANA")))
				
				If RecLock('DIZ', .F.)
					
					DIZ->DIZ_CODCLI := oMdlGrid2:GetValue("DIZ_CODCLI")
					DIZ->DIZ_LOJCLI := oMdlGrid2:GetValue("DIZ_LOJCLI") 
					DIZ->DIZ_CODFOR := oMdlGrid2:GetValue("DIZ_CODFOR")
					DIZ->DIZ_LOJFOR := oMdlGrid2:GetValue("DIZ_LOJFOR") 
					DIZ->DIZ_DATA := Date()
					DIZ->DIZ_HORA := Padr(Time(), TamSx3("DIZ_HORA")[1])
					DIZ->(DbCommit())
					DIZ->(MsUnLock())
					
				EndIf
				
				If DCO->( DbSeek( FWxFilial('DCO') + oMdlGrid2:GetValue("DIZ_CODUNI") + oMdlGrid2:GetValue("DIZ_CODANA")))
					
					If RecLock('DCO', .F.)
						
						DCO->DCO_CODCLI := oMdlGrid2:GetValue("DIZ_CODCLI")
						DCO->DCO_LOJCLI := oMdlGrid2:GetValue("DIZ_LOJCLI")
						DCO->DCO_CODFOR := oMdlGrid2:GetValue("DIZ_CODFOR")
						DCO->DCO_LOJFOR := oMdlGrid2:GetValue("DIZ_LOJFOR")
						DCO->(DbCommit())
						DCO->(MsUnLock())
						
					EndIf
					
				EndIf
				
			EndIf
			
		Next nCount
		
	End Transaction
	
	DCO->(DbCloseArea())
	
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} T149BUTRU
Adição do botão para validar o dados inseridos.

@author rodrigo.pirolo

@since 28/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function T149BUTRU( oButton )
	
Local lOk := .F.

// Ancoramos os objetos no oPanel passado
@ 010, 010 Button STR0009 Size 36, 13 Message STR0010 Pixel Action T149VldRU() Of oButton
	
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} T149VldRU
Validação para os dados inseridos na Grid1.

@author rodrigo.pirolo

@since 28/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function T149VldRU(lGrava)
	
Local oView		:= FWViewActive()
Local oModel		:= FWModelActive()					// Recebe o Model Ativo
Local oMdlGrid1	:= oModel:GetModel('MdGridDIZ1')	// Recebe o Model do GRID1
Local oMdlGrid2	:= oModel:GetModel('MdGridDIZ2')	// Recebe o Model do GRID2

Local aURetVPos	:= {}	// Neste array serão adicionados todos os Unitizadores da GRID1 que o usuario informou
Local aTodosUVP	:= {}	// Neste array serão adicionados todos os Unitizadores que percente à Viagem que esta Posicionada
Local aNRetgrd2	:= {}	// Neste array serão adicionados os unitizadores retornados que ja estiverem com clientes/parceiros preenchidos no grid2

Local cSeekDIZ	:= ""
Local cFilOriP	:= FwFldGet("DIZ_FILORI",,oModel)	// Variavel para Filial de Origem da Viagem Posicionada
Local cViagemP	:= FwFldGet("DIZ_VIAGEM",,oModel)	// Variavel para Viagem Posicionada

Local nCount		:= 0
Local nCount2		:= 0
Local nCount3		:= 0 

Local lRet	   		:= .T.
Local nNret		:= 0  
Local aSaveLine	:= FWSaveRows()

Default lGrava 	:= .F.

If !Empty(oMdlGrid2:GetValue("DIZ_CODANA"))
	For nCount3 := 1 To oMdlGrid2:Length()      //guarda somente os registros no grid2 que estão com clientes ou parceiros preenchidos
		oMdlGrid2:GoLine(nCount3)               //(nao retornados) quando ocorre a primeira validação de tela
		
		AAdd( aNRetgrd2 , {oMdlGrid2:GetValue("DIZ_CODUNI"),;
							oMdlGrid2:GetValue("DIZ_CODANA"),;
							oMdlGrid2:GetValue("DIZ_DESUNI"),;
							oMdlGrid2:GetValue("DIZ_CODCLI"),;
							oMdlGrid2:GetValue("DIZ_LOJCLI"),;
							oMdlGrid2:GetValue("DIZ_NOMCLI"),;
							oMdlGrid2:GetValue("DIZ_CODFOR"),;
							oMdlGrid2:GetValue("DIZ_LOJFOR"),;
							oMdlGrid2:GetValue("DIZ_NOMFOR")} )
	Next nCount3
Endif	
	
oMdlGrid2:SetNoInsertLine(.F.) //Permite inserção de linha no Grid2
oMdlGrid2:SetNoDeleteLine(.F.) //Permite exclusão de linha no Grid2
oMdlGrid2:ClearData(.F.)   	   // Limpa o Grid2

DbSelectArea("DIZ")
DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA

For nCount := 1 To oMdlGrid1:Length() //processo de informar manualmente o unitizador no grid1
	
	oMdlGrid1:GoLine( nCount )
	
	// Procuro na Tabela DIZ pelo unitizador informado manualmente pelo usuario de acordo com  
	// a Viagem selecionada e adiciona no array aURetVPos;
	//caso não encontre procuro na DCO pelo unitizador e verifico se esta "Indisponivel"
	//e se esta em alguma Viagem 
	
	If !oMdlGrid1:IsDeleted() .AND. DIZ->( DbSeek( FWxFilial('DIZ') + cFilOriP + cViagemP +;
			oMdlGrid1:GetValue("DIZ_CODUNI") + oMdlGrid1:GetValue("DIZ_CODANA") ) ) //pesquisa o unitizador na DIZ para a viagem posicionada
		
		If DCO->( DbSeek( FWxFilial('DCO') + oMdlGrid1:GetValue("DIZ_CODUNI") + oMdlGrid1:GetValue("DIZ_CODANA") ) )
		
			If	DCO->DCO_FILORI == cFilOriP .AND. DCO->DCO_VIAGEM == cViagemP .AND.;
					DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM)
			
	           		AAdd( aURetVPos , {DCO->DCO_FILORI, DCO->DCO_VIAGEM, DCO->DCO_UNITIZ, DCO->DCO_CODANA, .F.} )
				
			EndIf
			
		EndIf
	// verifica a DCO se o unitizador informado esta em cliente/parceiro.
	Elseif !oMdlGrid1:IsDeleted() .AND. DCO->DCO_FILORI == cFilOriP .AND. DCO->( DbSeek( FWxFilial('DCO') + oMdlGrid1:GetValue("DIZ_CODUNI");
			 + oMdlGrid1:GetValue("DIZ_CODANA"))) .AND. !Empty(DCO->DCO_VIAGEM) .AND. DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND.;
			  !Empty(DCO->DCO_HRFIM) .AND. ( !Empty(DCO->DCO_CODCLI) .OR. !Empty(DCO->DCO_CODFOR))      
			
			AAdd( aURetVPos , {DCO->DCO_FILORI, DCO->DCO_VIAGEM, DCO->DCO_UNITIZ, DCO->DCO_CODANA, .F.} )		
		
	EndIf
	
Next nCount

DIZ->( DbGoTop() )

// Adiciono no array todos os unitizadores da viagem posicionada
If DIZ->( DbSeek(cSeekDIZ := FWxFilial('DIZ') + cFilOriP + cViagemP ))
	
	While DIZ->( !Eof() ) .AND. DIZ->(DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM) == cSeekDIZ
		
		DCO->( DbSeek(xFilial("DCO") + DIZ->(DIZ_CODUNI + DIZ_CODANA)) )
		
		If	DCO->DCO_FILORI == cFilOriP .AND. DCO->DCO_VIAGEM == cViagemP .AND.;
				DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM)
			
			AAdd( aTodosUVP , {DCO->DCO_FILORI, DCO->DCO_VIAGEM, DCO->DCO_UNITIZ, DCO->DCO_CODANA, .F.} )
					
		EndIf
		
		DIZ->( DbSkip() )
		
	EndDo                               
	
EndIf
     
If Len(aTodosUVP) > 0  // limpa o grid1 e depois carrega denovo, para casos de linhas deletadas 
   	oMdlGrid1:ClearData(.F.)   	   // Limpa o Grid1  
	nNret:=0
	For nCount := 1 To Len(aURetVPos) 
		nNret++
		If nNret > 1      //adiciona uma nova linha no acols no grid1         
			oMdlGrid1:AddLine()
		Endif	
		
		If !oMdlGrid1:IsDeleted() 
		   
			oMdlGrid1:GoLine(nNret) 
			oMdlGrid1:LoadValue('DIZ_CODUNI', aURetVPos[nCount][3] )
			oMdlGrid1:LoadValue('DIZ_CODANA', aURetVPos[nCount][4] )
			oMdlGrid1:LoadValue('DIZ_DESUNI', IIF( Empty(oMdlGrid1:GetValue('DIZ_CODUNI')), '',;
			Posicione('DC1',1, xFilial('DC1') + oMdlGrid1:GetValue('DIZ_CODUNI'),'DC1_DESUNI')) )
	
		Endif	
	Next nCount
	oView:Refresh('MdGridDIZ1')
Endif

//Comparo aTodosUVP com aURetVPos para verificar se o Grid2 precisa ser populado
//com os Unitizadores que não estão presentes no Grid1

If Len(aTodosUVP) > 0
	
	For nCount := 1 To Len(aTodosUVP)
		
		For nCount2 := 1 To Len(aURetVPos)
			
			If	aTodosUVP[nCount][1] == aURetVPos[nCount2][1] .AND. aTodosUVP[nCount][2] == aURetVPos[nCount2][2] .AND.;
					aTodosUVP[nCount][3] == aURetVPos[nCount2][3] .AND. aTodosUVP[nCount][4] == aURetVPos[nCount2][4]
				
				aTodosUVP[nCount][5] := .T. // posição para indicar que o unitizador retornou da viagem
				
			EndIf
			
		Next nCount2
		
	Next nCount
	
	nNret := 0 
	For nCount := 1 To Len(aTodosUVP) // ate todos os unitizadores da viagem   
		If aTodosUVP[nCount][5] == .F.    // verifica os Unitizadores que não retornaram na viagem
			nNret++
			If nNret > 1      //adiciona uma nova linha no acols no grid2         
				oMdlGrid2:AddLine()
			Endif	
			
			If !oMdlGrid2:IsDeleted() 
				oMdlGrid2:GoLine(nNret)              
			
				If Len(aNRetgrd2) > 0
					For nCount3 := 1 to Len(aNRetgrd2)
						If aNRetgrd2[nCount3][1] == aTodosUVP[nCount][3] .AND. aNRetgrd2[nCount3][2] == aTodosUVP[nCount][4]
							oMdlGrid2:LoadValue('DIZ_CODUNI', aNRetgrd2[nCount3][1] )
							oMdlGrid2:LoadValue('DIZ_CODANA', aNRetgrd2[nCount3][2] )
							oMdlGrid2:LoadValue('DIZ_DESUNI',  IIF( Empty(oMdlGrid2:GetValue('DIZ_CODUNI')), '',;  
							Posicione('DC1',1, xFilial('DC1') + oMdlGrid2:GetValue('DIZ_CODUNI'),'DC1_DESUNI')) )  
							oMdlGrid2:LoadValue('DIZ_CODCLI', aNRetgrd2[nCount3][4] )  
							oMdlGrid2:LoadValue('DIZ_LOJCLI', aNRetgrd2[nCount3][5] )
							oMdlGrid2:LoadValue('DIZ_NOMCLI', aNRetgrd2[nCount3][6] )
							oMdlGrid2:LoadValue('DIZ_CODFOR', aNRetgrd2[nCount3][7] )
							oMdlGrid2:LoadValue('DIZ_LOJFOR', aNRetgrd2[nCount3][8] )
					   		oMdlGrid2:LoadValue('DIZ_NOMFOR', aNRetgrd2[nCount3][9] )       

					    Else	
							oMdlGrid2:LoadValue('DIZ_CODUNI', aTodosUVP[nCount][3] )
							oMdlGrid2:LoadValue('DIZ_CODANA', aTodosUVP[nCount][4] )
							oMdlGrid2:LoadValue('DIZ_DESUNI', IIF( Empty(oMdlGrid2:GetValue('DIZ_CODUNI')), '',;  
							Posicione('DC1',1, xFilial('DC1') + oMdlGrid2:GetValue('DIZ_CODUNI'),'DC1_DESUNI')) )  
						
						Endif
					Next nCount3
				Else	
					oMdlGrid2:LoadValue('DIZ_CODUNI', aTodosUVP[nCount][3] )
					oMdlGrid2:LoadValue('DIZ_CODANA', aTodosUVP[nCount][4] )
					oMdlGrid2:LoadValue('DIZ_DESUNI', IIF( Empty(oMdlGrid2:GetValue('DIZ_CODUNI')), '',;
					Posicione('DC1',1, xFilial('DC1') + oMdlGrid2:GetValue('DIZ_CODUNI'),'DC1_DESUNI')) )
				Endif
			Endif
		Endif	
	Next nCount	

Endif

FWRestRows( aSaveLine )

oMdlGrid2:SetNoInsertLine(.T.) //Não permite inserção de linha no Grid.
oMdlGrid2:SetNoDeleteLine(.T.) //Não permite exclusão de linha no Grid.

oView:Refresh()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} PosVldLin
Pos Validacao da Linha.

@class
@author	Rodrigo A. Pirolo
@version	1.0
@since		24/07/2014
@return	lRet, Existe ou Não Existe
@Param		oModel, Modelo ativo
@sample
...
PosVldLin( oModel )
...
/*/
//-------------------------------------------------------------------

Static Function PosVldLin( oModelGrid )
	
Local cFilOriP	:= DTQ->DTQ_FILORI//T149RetFil()//M->DTQ_FILORI//oModelGrid:GetValue("DIZ_FILORI")
Local cViagemP	:= DTQ->DTQ_VIAGEM//T149RetVia()//M->DTQ_VIAGEM//oModelGrid:GetValue("DIZ_VIAGEM")
Local lRet			:= .T. 
Local cStatus		:= ""  
Local aAreaDTQ	:= DTQ->(GetArea())

//Não informar Unitizador utilizados em outras viagens que não estejam encerradas      
If !oModelGrid:IsDeleted()

	DCO->(DbSetOrder(1)) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
	If DCO->( DbSeek( FWxFilial('DCO') + oModelGrid:GetValue("DIZ_CODUNI") + oModelGrid:GetValue("DIZ_CODANA")))
	    
	   	DTQ->(DbSetOrder(1)) 
		If DTQ->( DbSeek( FWxFilial('DCO') + DCO->DCO_VIAGEM)) 
			cStatus := DTQ->DTQ_STATUS
		Endif	
		
		If cViagemP <> DCO->DCO_VIAGEM .AND. cStatus $ "1|2|5"
			Help(' ', 1, 'TMSA14904')	  //Unitizador em uso em outra Viagem			
			lRet := .F.
		EndIf 
		
	   restarea (aAreaDTQ)
	EndIf          
	
	// Procuro na Tabela DIZ pelo unitizador utilizando a Viagem selecionada e adiciona no array aUniRet
	//caso não encontre procuro na DCO pelo unitizador e verifico se esta "Indisponivel"
	//e se esta em alguma Viagem
	If lRet
		
		DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
		DIZ->( DbGoTop() )
		
		If !oModelGrid:IsDeleted() .AND.; 
				DIZ->( DbSeek( FWxFilial('DIZ') + cFilOriP + cViagemP +; 
				oModelGrid:GetValue("DIZ_CODUNI") + oModelGrid:GetValue("DIZ_CODANA") ) )
			
			If DCO->( DbSeek( FWxFilial('DCO') + oModelGrid:GetValue("DIZ_CODUNI") + oModelGrid:GetValue("DIZ_CODANA") ) )
			
				If	DCO->DCO_FILORI == cFilOriP .AND. DCO->DCO_VIAGEM == cViagemP .AND.;
						DCO->DCO_STATUS $ "1|3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM)
					
					lRet := .T.
					
				EndIf
				
			EndIf
			
		ElseIf !oModelGrid:IsDeleted() .AND.; 
				DCO->( DbSeek( FWxFilial('DCO') + oModelGrid:GetValue("DIZ_CODUNI") + oModelGrid:GetValue("DIZ_CODANA") ) )
			
			If DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM) .AND.;
					!Empty(DCO->DCO_FILORI) .AND. !Empty(DCO->DCO_VIAGEM)
				
				Help(' ', 1, 'TMSA14902',,DCO->DCO_VIAGEM) //Este Unitizador selecionado para retorno de viagem, pertence à viagem de número
				lRet := .T.
				
			ElseIf DCO->DCO_STATUS $ "1|2" .AND. Empty(DCO->DCO_DTFIM) .AND. Empty(DCO->DCO_HRFIM) .AND.;
					Empty(DCO->DCO_FILORI) .AND. Empty(DCO->DCO_VIAGEM)
				Help(' ', 1, 'TMSA14903',,oModelGrid:GetValue("DIZ_CODUNI"))  // O Unitizador não possui uma Viagem, por este motivo não pode ser incluido na Seleção.
				lRet := .F.
				
			EndIf
		EndIf
	EndIf 
EndIf	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} T149RetFil
Retorna valor para o campo DIZ_FILORI.

@class
@author	Rodrigo A. Pirolo
@version	1.0
@since		24/07/2014
@return	cFilOri
@Param
@sample
...
T149RetFil()
...
/*/
//-------------------------------------------------------------------

Function T149RetFil()
	
Local cFilOri	:= ""

If INCLUI .AND. ( IsInCallStack( "TMSA141" ,  ) .OR. IsInCallStack( "TMSA144" ,  ) )
	cFilOri := M->DTQ_FILORI

ElseIf ALTERA .AND. (IsInCallStack( "TMSA141" ,  ) .OR. IsInCallStack( "TMSA144" ,  ) .OR. IsInCallStack( "TMSA340" ,  ) .OR. IsInCallStack( "TMS350" ,  ))
	cFilOri := DTQ->DTQ_FILORI

EndIf

Return cFilOri

//-------------------------------------------------------------------
/*/{Protheus.doc} T149RetVia
Retorna valor para o campo DIZ_VIAGEM

@class
@author	Rodrigo A. Pirolo
@version	1.0
@since		24/07/2014
@return	cViagem
@Param
@sample
...
T149RetVia()
...
/*/
//-------------------------------------------------------------------

Function T149RetVia()
	
Local cViagem	:= ""

If INCLUI .AND. ( IsInCallStack( "TMSA141" ,  ) .OR. IsInCallStack( "TMSA144" ,  ) )
	cViagem := M->DTQ_VIAGEM

ElseIf ALTERA .AND. (IsInCallStack( "TMSA141" ,  ) .OR. IsInCallStack( "TMSA144" ,  ) .OR. IsInCallStack( "TMSA340" ,  ) .OR. IsInCallStack( "TMS350" ,  ))
	cViagem := DTQ->DTQ_VIAGEM

EndIf

Return cViagem

//-------------------------------------------------------------------
/*/{Protheus.doc} ActiveMdl
Definição do interface

@author rodrigo.pirolo

@since 23/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ActiveMdl( oModel )

If !IsInCallStack( "TMSA149")
	FwFldPut("DIZ_FILORI",DTQ->DTQ_FILORI/*FWfldGet("DIZ_FILORI")*/,,oModel,,.T.)
	FwFldPut("DIZ_VIAGEM",DTQ->DTQ_VIAGEM/*FWfldGet("DIZ_VIAGEM")*/,,oModel,,.T.)
EndIf

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} 
Definição do interface 

Função para validar se o unitizador esta em uso em clientes/parceiros chamada no retorno do unitizador

@author gianni.furlan

@since 17/03/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A149VldUni()  
   
Local cFilOriP	:= DTQ->DTQ_FILORI      
Local cCoduni		:= FWfldGet("DIZ_CODUNI")
Local cCodana		:= FWfldGet("DIZ_CODANA")
Local oView 		:= FwViewActive()
Local oModel 		:= FwModelActive()
Local oMdlGrd		:= oModel:GetModel("MdGridDIZ1")   

If !Empty(cCoduni) .AND. !Empty(cCodana)
	// Verifico se o unitizador esta em cliente/parceiro.               
	DCO->(DbSetOrder(1)) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
	If DCO->( DbSeek( FWxFilial('DCO') + cCoduni + cCodana))
	
		If DCO->DCO_FILORI == cFilOriP .AND. !Empty(DCO->DCO_VIAGEM) .AND. DCO->DCO_STATUS == "3" .AND.;
	 		!Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM) .AND. ( !Empty(DCO->DCO_CODCLI) .OR. !Empty(DCO->DCO_CODFOR))  
		
			If !(MsgYesNo(STR0013 + Alltrim(cCodana)+STR0020 ))//"O Unitizador de codigo XXX esta em uso em cliente. Deseja continuar? 	

		   		oMdlGrd:DeleteLine()
		   		
			EndIf
		Endif   
	Endif	        
Endif	
oView:Refresh()	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} 
Definição do interface 

Function A149vldret()

Função para validar o retorno dos unitizadores, se o unitizador ficou em cliente não pode preencher o parceiro
ou se o unitizador ficou em parceiro, não pode preencher o cliente.
Função esta sendo chamada pelo X3_WHEN diz_codcli, lojcli e diz_codfor, lojfor

@author gianni.furlan

@since 24/03/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
Function A149vldret()	

Local oModel 	:= FwModelActive()
Local oMdlGrd	:= oModel:GetModel("MdGridDIZ2")
Local cCodcli	:= oMdlGrd:GetValue("DIZ_CODCLI")  
Local cLojcli	:= oMdlGrd:GetValue("DIZ_LOJCLI")
Local cCodfor	:= oMdlGrd:GetValue("DIZ_CODFOR")
Local cLojfor	:= oMdlGrd:GetValue("DIZ_LOJFOR")
Local lRet		:= .T. 
Local cCampo	:= ReadVar() 

If (cCampo =="M->DIZ_CODCLI" .OR. cCampo =="M->DIZ_LOJCLI") .AND. !Empty(cCodfor) .AND. !Empty(cLojfor)
	lRet := .F.
ElseIf (cCampo =="M->DIZ_CODFOR" .OR. cCampo =="M->DIZ_LOJFOR") .AND. !Empty(cCodcli) .AND. !Empty(cLojcli)
	lRet := .F.	
Endif

Return lRet

//------------------------------------------------------------------- 
/* {Protheus.doc} 
Definição do interface

Function A149vldcod() 

Função para validar o codigo+loja do cliente ou parceiro no retorno do Unitizador e na Manutenção do Unitizador
Função esta sendo chamada pelo X3_Valid diz_lojcli e diz_lojfor, dco_lojcli e dco_lojfor,

@author gianni.furlan

@since 22/05/2015
@version 1.0
-------------------------------------------------------------------*/
Function A149vldcod()  

Local lRet		:= .T. 
Local cCampo	:= ReadVar() 
Local oModel 	:= Nil
Local oMdlGrd	:= Nil
Local cCodcli	:= ""  
Local cLojcli	:= ""
Local cCodfor	:= ""
Local cLojfor	:= ""

If IsInCallStack("DLGA015")

	oModel 	:= FwModelActive()
	oMdlGrd	:= oModel:GetModel("MdFieldDCO")
	cCodcli	:= oMdlGrd:GetValue("DCO_CODCLI")  
	cLojcli	:= oMdlGrd:GetValue("DCO_LOJCLI")
	cCodfor	:= oMdlGrd:GetValue("DCO_CODFOR")
	cLojfor	:= oMdlGrd:GetValue("DCO_LOJFOR") 
	
	If (cCampo =="M->DCO_CODCLI" .OR. cCampo =="M->DCO_LOJCLI")
		If !(ExistCpo("SA1",cCodcli+cLojcli) )
   			lRet := .F. 	
   		Endif

	ElseIf (cCampo =="M->DCO_CODFOR" .OR. cCampo =="M->DCO_LOJFOR")   		
		If !(ExistCpo("SA2",cCodfor+cLojfor) ) 
			lRet := .F. 	
		Endif
	Endif 

Else

	oModel 	:= FwModelActive()
	oMdlGrd	:= oModel:GetModel("MdGridDIZ2")
	cCodcli	:= oMdlGrd:GetValue("DIZ_CODCLI")  
	cLojcli	:= oMdlGrd:GetValue("DIZ_LOJCLI")
	cCodfor	:= oMdlGrd:GetValue("DIZ_CODFOR")
	cLojfor	:= oMdlGrd:GetValue("DIZ_LOJFOR")
	
	If (cCampo =="M->DIZ_CODCLI" .OR. cCampo =="M->DIZ_LOJCLI")
		If !(ExistCpo("SA1",cCodcli+cLojcli) )
	   		lRet := .F. 	
	   	Endif
	
	ElseIf (cCampo =="M->DIZ_CODFOR" .OR. cCampo =="M->DIZ_LOJFOR")   		
		If !(ExistCpo("SA2",cCodfor+cLojfor) ) 
			lRet := .F. 	
		Endif
	Endif 

Endif
	
Return lRet

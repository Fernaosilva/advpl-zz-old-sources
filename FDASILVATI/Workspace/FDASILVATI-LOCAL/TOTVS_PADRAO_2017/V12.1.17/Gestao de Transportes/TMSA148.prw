#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include 'TmsA148.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} TmsA148
Tela para Seleção de Unitizadores

@author rodrigo.pirolo

@since 22/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function TmsA148()
	
Local oBrws
Local aArea	:= GetArea()
Local aRotina := Menu148()

oBrws := FWMBrowse():New()
oBrws:SetAlias( 'DIZ' )
oBrws:SetDescription( STR0001 )//STR0001 'Seleção de Unitizadores'
oBrws:Activate()

RestArea(aArea)

Return Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Tela para Seleção de Unitizadores

@author rodrigo.pirolo

@since 22/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function Menu148()
	
Local aRotina := {}

ADD OPTION aRotina Title STR0002	Action 'VIEWDEF.TMSA148' OPERATION 2 ACCESS 0//STR0002 'Visualizar'
ADD OPTION aRotina Title STR0003	Action "VIEWDEF.TMSA148" OPERATION 3 ACCESS 0//STR0003 'Incluir'
ADD OPTION aRotina Title STR0004	Action "VIEWDEF.TMSA148" OPERATION 4 ACCESS 0//STR0004 'Alterar'
ADD OPTION aRotina TITLE STR0005	Action 'VIEWDEF.TMSA148' OPERATION 5 ACCESS 0//STR0005 'Excluir'

Return(aRotina)

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author rodrigo.pirolo

@since 23/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	
Local oModel
Local oStr1		:= FWFormStruct(1,'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_FILIAL|DIZ_FILORI|DIZ_VIAGEM|"})
Local oStr2		:= FWFormStruct(1,'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_CODUNI|DIZ_CODANA|DIZ_DESUNI|DIZ_STATUS|DIZ_DATA|DIZ_HORA|DIZ_STADCO|"})
Local bPosVldL	:= { |oModelGrid| PosVldL148( oModelGrid ) } //Pós-validação 
	
oModel	:= MPFormModel():New('TMSA148',/*bPreValidacao*/ ,, /*bCommit*/, /*bCancel*/  ) 

oModel:addFields('MdFieldDIZ', ,oStr1)

oModel:addGrid('MdGridDIZ', 'MdFieldDIZ', oStr2,, bPosVldL)
	
oModel:GetModel('MdGridDIZ'):SetUniqueLine( { 'DIZ_CODUNI', 'DIZ_CODANA' } )

//Faz relacionamento entre os compomentes do model
oModel:SetRelation('MdGridDIZ', { { 'DIZ_FILIAL', "xFilial('DIZ')" }, { 'DIZ_FILORI', 'DIZ->DIZ_FILORI' }, { 'DIZ_VIAGEM', 'DIZ->DIZ_VIAGEM' } }, DIZ->(IndexKey(1)) )

oModel:SetPrimaryKey({"DIZ_FILIAL", "DIZ_FILORI", "DIZ_VIAGEM", "DIZ_CODUNI", "DIZ_CODANA"}) //Necessario para identificar a estrutura do oStr1

If IsInCallStack("A141IncUni") // Inclusão de Unitizadores

	oModel:getModel('MdGridDIZ'):SetDescription(STR0001) //STR0001 'Seleção de Unitizadores'
	oModel:GetModel('MdGridDIZ'):SetLoadFilter({{'DIZ_STATUS', "'1'"}})

Else // A141MntChu (Manutenção Chegada Unitizadores)
	
	oModel:getModel('MdGridDIZ'):SetDescription(STR0008) // 'Manutenção de Retorno de Unitizadores'
	oModel:GetModel('MdGridDIZ'):SetLoadFilter({{'DIZ_STATUS', "'2'"}})

EndIf

oModel:GetModel('MdGridDIZ'):SetDelAllLine(.T.) // determina se todas as linha do grid podem ser apagadas.

oModel:SetActivate({ |oModel| ActiveMdl( oModel ) })

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author rodrigo.pirolo

@since 23/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	
Local oView
Local oModel   	:= FWLoadModel( 'TMSA148' )
Local oStr1		:= FWFormStruct(2, 'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_FILIAL|DIZ_FILORI|DIZ_VIAGEM|"})
Local oStr2		:= FWFormStruct(2, 'DIZ', {|cCampo| AllTrim(cCampo) + "|" $ "DIZ_CODUNI|DIZ_CODANA|DIZ_DESUNI|"})

oView := FWFormView():New()

oView:SetModel(oModel)

oView:AddField('VwFieldDIZ', oStr1, 'MdFieldDIZ') //Adiciona os campos no cabeçalho Viagem.

oStr1:SetProperty('DIZ_FILORI', MVC_VIEW_CANCHANGE, .F.) //Deixar o campo como ReadOnly.
oStr1:SetProperty('DIZ_VIAGEM', MVC_VIEW_CANCHANGE, .F.) //Deixar o campo como ReadOnly.

oView:AddGrid('VwGridDIZ', oStr2, 'MdGridDIZ') //Adiciona os campos no grid Seleção de Unitizadores.

oView:CreateHorizontalBox('BOXFORM1', 18) //Define o tamanho do cabeçalho.
oView:CreateHorizontalBox('BOXFORM3', 82) //Define o tamanho da grid.

oView:SetOwnerView('VwFieldDIZ', 'BOXFORM1')
oView:SetOwnerView('VwGridDIZ', 'BOXFORM3')

oView:EnableTitleView('VwFieldDIZ', STR0006) //STR0006 'Viagem'.
oView:EnableTitleView('VwGridDIZ', STR0001) //STR0001 'Seleção de Unitizadores'.

oView:SetCloseOnOk({|| .T. })

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ActiveMdl
Definição do interface

@author rodrigo.pirolo

@since 23/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ActiveMdl( oModel )
	
Local nOperation	:= oModel:GetOperation()

If !IsInCallStack("TMSA148")
	If nOperation == 3
		If IsInCallStack('TMSA215')
			oModel:SetValue('MdFieldDIZ', 'DIZ_FILORI', M->DDK_FILORI) 
			oModel:SetValue('MdFieldDIZ', 'DIZ_VIAGEM', M->DDK_VIAGEM)
		Else
			oModel:SetValue('MdFieldDIZ', 'DIZ_FILORI', M->DTQ_FILORI) 
			oModel:SetValue('MdFieldDIZ', 'DIZ_VIAGEM', M->DTQ_VIAGEM)
		EndIf	
	Else
		If nOperation <> 1 .And. nOperation <> 5   
			oModel:SetValue('MdFieldDIZ', 'DIZ_FILORI', DTQ->DTQ_FILORI) 
			oModel:SetValue('MdFieldDIZ', 'DIZ_VIAGEM', DTQ->DTQ_VIAGEM)
		EndIf	
	EndIf	 
EndIf
	
Return


//-------------------------------------------------------------------
Static Function PosVldL148(oModelGrid) //PosVldLin(oModelGrid)
	
Local lRet			:= .T.
Local nOperation	:= oModelGrid:GetOperation()
Local cCodUni		:= oModelGrid:GetValue("DIZ_CODUNI")
Local cCodAna		:= Iif(Empty(oModelGrid:GetValue("DIZ_CODANA")),DCO->DCO_CODANA,oModelGrid:GetValue("DIZ_CODANA"))
Local cChvDiz		:= ''
Local cChvDco		:= ''
Local oModel	  	:= FwModelActive()

DCO->(DbSetOrder(1)) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
// Valida se pode ou não Selecionar o Unitizador

oModel:GetModel('MdFieldDIZ'):SetOnlyView(.T.)  

If nOperation == 3   //Inclusão
	If DCO->( DbSeek( FWxFilial('DCO') + cCodUni + cCodAna))
			
		// Status em Uso ou Indisponível      
		If DCO->DCO_STATUS == "3" .AND. DTQ->DTQ_VIAGEM <> DCO->DCO_VIAGEM
			Help(' ', 1, 'TMSA14801',,IIf(DCO->DCO_STATUS == "2", STR0012 , STR0013) ,5,1)	  //Unitizador Indisponivel			
			lRet := .F.
		EndIf
	
	Else
		Help(' ', 1, 'TMSA14802') // Unitizador não cadastrado.  
		lRet := .F.
	Endif        
				
ElseIf nOperation == 4  // alteração
	
	DIZ->(DbSetOrder(1)) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
	DIZ->(DbGoTop())
	
	If DIZ->( DbSeek( FWxFilial('DIZ') + M->DTQ_FILORI + M->DTQ_VIAGEM))
		cChvDiz := M->DTQ_FILORI + M->DTQ_VIAGEM
		lRet := .T.
	EndIf	
	If DCO->( DbSeek( FWxFilial('DCO') + cCodUni + cCodAna))
		cChvDco := DCO->DCO_FILORI + DCO->DCO_VIAGEM
		If DCO->DCO_STATUS == "3" .And. cChvDiz <> cChvDco
			Help(' ', 1, 'TMSA14801',,IIf(DCO->DCO_STATUS == "2", STR0012 , STR0013) ,5,1) //Unitizador Indisponivel				
			lRet:= .F.
		Else
			lRet := .T.
		EndIf
	EndIf
	
EndIf

DCO->(DbCloseArea())

Return lRet

//-------------------------------------------------------------------

Function PreVldL148(oModelGrid) 
	
Local lRet				:= .T.
Local nOperation		:= oModelGrid:GetOperation()                          
Local cCodUni			:= oModelGrid:GetValue("DIZ_CODUNI")
Local cCodAna			:= oModelGrid:GetValue("DIZ_CODANA")
                                 
If !Empty(cCodUni) .And. !Empty(cCodAna)
	DCO->(DbSetOrder(1)) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
	// Valida se pode ou não Selecionar o Unitizador
	If nOperation == 3
	
		If DCO->( DbSeek( FWxFilial('DCO') + cCodUni + cCodAna))
			// Status em Uso ou Indisponível
			If DCO->DCO_STATUS == "3"	
				Help(' ', 1, 'TMSA14801',,IIf(DCO->DCO_STATUS == "2", STR0012 , STR0013) ,5,1) //Unitizador Indisponivel				
				lRet := .F.
			Else
				lRet := .T.
			EndIf
		EndIf
		
	ElseIf nOperation == 4
	
		DIZ->(DbSetOrder(1)) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
		DIZ->(DbGoTop())
		
		If DIZ->( DbSeek( FWxFilial('DIZ') + M->DTQ_FILORI + M->DTQ_VIAGEM +  cCodUni + cCodAna ))
			lRet := .T.
		ElseIf DCO->( DbSeek( FWxFilial('DCO') + cCodUni + cCodAna ))
			If DCO->DCO_STATUS == "3"
				Help(' ', 1, 'TMSA14801',,STR0013 ,5,1)	 //Unitizador Indisponivel			
				lRet:= .F.
			Else
				lRet := .T.
			EndIf
		EndIf
		
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA148Grv
Bloco executado na gravacao dos dados.

@class
@author	Rodrigo A. Pirolo
@version	1.0
@since		19/02/2014
@return	lRet, Gravou ou Não Gravou
@Param		oModel, Modelo ativo
@sample
...
TMSA148Grv( oModel )
...
/*/
//-------------------------------------------------------------------

Function TMSA148Grv( oModel )
	
Local lRet			:= .T.
Local aArea	   		:= GetArea()
Local oModelItem	:= Nil
Local nCount		:= 0
Local aRet			:={}
	
oModelItem := oModel:GetModel( 'MdGridDIZ' )

DbSelectArea("DCO")
DCO->( DbSetOrder(1) ) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
	
For nCount := 1 To oModelItem:Length()
	
	oModelItem:GoLine( nCount )
					
	If !oModelItem:IsEmpty()
					
		// Atualiza DCO Para todos os Unitizadores selecionados na viagem
		If !oModelItem:IsDeleted() .AND. DCO->( DbSeek( FWxFilial('DCO') + oModelItem:GetValue("DIZ_CODUNI") + oModelItem:GetValue("DIZ_CODANA") ) )
			
			RecLock('DCO', .F.)
			
			DCO->DCO_STATUS	:= "3"  // Indisponivel
			DCO->DCO_DTFIM	:= Date()
			DCO->DCO_HRFIM	:= Padr( Time(), TamSx3("DCO_HRFIM")[1] )
			DCO->DCO_FILORI	:= FwFldGet("DIZ_FILORI",,oModel)
			DCO->DCO_VIAGEM	:= FwFldGet("DIZ_VIAGEM",,oModel)
			
			DCO->( MsUnLock() )
			
		ElseIf oModelItem:IsDeleted() .AND. DCO->( DbSeek( FWxFilial('DCO') + oModelItem:GetValue("DIZ_CODUNI") + oModelItem:GetValue("DIZ_CODANA") ) )
		    // para casos onde deletamos o unitizador na tela de seleção
			A149DelUni(FwFldGet("DIZ_FILORI",,oModel), FwFldGet("DIZ_VIAGEM",,oModel), oModelItem:GetValue("DIZ_CODUNI"), oModelItem:GetValue("DIZ_CODANA"), @aRet)

			RecLock('DCO', .F.) //no retorno da função 149deluni, temos o aret com as informações da ultima viagem do unitizador, se eles estiver preenchido
								// assumimos os seus valores, senão, sera a primeira viagem para o unitizador e voltamos ao seu estado de origem.
										
			DCO->DCO_STATUS	:= "1"  // Disponivel
			DCO->DCO_DTFIM	:= Iif ( Len(aRet)> 0, Stod(aRet[1][7]),CtoD(''))  
			DCO->DCO_HRFIM	:= Iif ( Len(aRet)> 0, aRet[1][8],"")
			DCO->DCO_FILORI	:= Iif ( Len(aRet)> 0, aRet[1][1],"")
			DCO->DCO_VIAGEM	:= Iif ( Len(aRet)> 0, aRet[1][2],"")
			
			DCO->( MsUnLock() )
			
		IIf(DCO->DCO_STATUS == "2", STR0012 , STR0013)
			
		EndIf
		
	Endif	
Next nCount
	

DCO->( DbCloseArea() )

RestArea( aArea )
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA148INI
Inicializacao do campo

@author Katia

@since 02/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function Tmsa148Ini(cCampo)

Local aArea	:= GetArea()
Local cRet 	:= ""

Default cCampo:= ""

If cCampo == 'DIZ_STATUS'
	cRet:= StrZero(1,Len(DIZ->DIZ_STATUS))
EndIf

RestArea(aArea)

Return cRet               

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA148PESQ
Consulta padrão para o campo DIZ_CODUNI

@author Gianni

@since 02/12/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function Tmsa148Pesq()
Local lRet := .F.	

If IsInCallStack("TMSA141RU").Or. IsInCallStack("TMSA144SUB") .Or. IsInCallStack("TMSA340GRV") //TMSA141RU -RETORNO MANUAL ; TMSA144SUB - Chegada; TMSA340GRV -encerramento
	If DCO->DCO_STATUS=="3" 
   		lRet:= .T.
 	EndIf               
Else                         
	If IsInCallStack("TMSA144MNT") .Or. IsInCallStack("TMSA141C") //inclusão da viagem, "TMSA144MNT" - mod2; "TMSA141C" - mod1
  		If DCO->DCO_STATUS=="1" .Or. DCO->DCO_STATUS=="2"
  			lRet:= .T.
  		EndIf	
    Endif
Endif	                                        

Return lRet       
                                                                                  
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsAtuUnit  ³ Autor ³ Leandro Paulino Data ³16.06.2015	³  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza os unitizadores da viagem. Tabela DIZ             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³						                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                              						      ³±±
±±³          ³ 								                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TmsAtuUnit (aUnitiz, nOpcX, oModelCopia)

Local lRet			:= .T.
Local aAreaDIZ   	:= DIZ->(GetArea())
Local nX			:= 0
Local cQuery 		:= ''
Local cAliasUnit	:= ''
Local oModel		:= FwLoadModel('TMSA148')

Default aDocto		:= {}
Default nOpcx		:= 0               
Default aUnitiz 	:= {}
Default oMOdelCopia	:= Nil

If oModelCopia <> Nil
	oModel := oModelCopia

	If ValType(oModel) == "O"
	 	// Salva os Unitizadores selecionados.
		If oModel:VldData()

			If FWFormCommit(oModel)
				TMSA148Grv(oModel)
			EndIf
		Else
				cRet := oModel:GetErrorMessage()[6]
		EndIf
	EndIf	

	A141LmpMdl()
	
ElseIf ValType(oModel) == "O" .And. !Empty(aUnitiz) //--Verifica se no acols anterior já existia os unitizadores//--Caso exista não usará na gravação da DIZ.	   					 
	If (nOpcX == 3 .Or. nOpcX == 4)
		oModel := FwLoadModel("TMSA148")
		oModel:SetOperation(3)
		oModel:Activate()
		oModel:GetModel( 'MdFieldDIZ' ):SetValue( 'DIZ_FILORI', M->DTQ_FILORI )
		oModel:GetModel( 'MdFieldDIZ' ):SetValue( 'DIZ_VIAGEM', M->DTQ_VIAGEM )
			 
		For nX:= 1 To Len(aUnitiz)                      
			If 	oModel:GetModel("MdGridDIZ"):AddLine() > 0						
				oModel:GetModel( 'MdGridDIZ' ):SetValue( 'DIZ_CODUNI', aUnitiz[nX,1] )
				oModel:GetModel( 'MdGridDIZ' ):SetValue( 'DIZ_CODANA', aUnitiz[nX,2] )
			EndIf	
		Next				
	
		If ValType(oModel) == "O"
			//--Verifica se os unitizadores informados nos documentos da viagem, constam na DIZ.
		 	
		 	// Salva os Unitizadores selecionados.
			If oModel:VldData()
				
				If FWFormCommit(oModel)
					TMSA148Grv(oModel)
				EndIf
			Else
				cRet := oModel:GetErrorMessage()[6]
			EndIf
						
		EndIf
	ElseIf nOpcx == 5
		For nX:= 1 To Len(aUnitiz)
	
			oModel := FwLoadModel("TMSA148")
			cAliasUnit := GetNextAlias()
			cQuery := " SELECT Max(DIZ.R_E_C_N_O_) DIZRECNO"
			cQuery += "  FROM " + RetSqlName('DIZ') + " DIZ "
			cQuery += "  WHERE DIZ.DIZ_FILIAL	 = '" + FwxFilial("DIZ") 	+ "'" + CRLF
			cQuery += "    AND DIZ.DIZ_CODUNI	 = '" + aUnitiz[nX,1]	 	+ "'" + CRLF
			cQuery += "    AND DIZ.DIZ_CODANA	 = '" + aUnitiz[nX,2] + "'" + CRLF		
			cQuery += "    AND DIZ.D_E_L_E_T_ 	 = '' "
			cQuery := ChangeQuery(cQuery)
			DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasUnit, .F., .T.)
			If (cAliasUnit)->(!Eof())
						
				If ValType(oModel) == "O"
			
					oModel:SetOperation(5)
					//--Verifica se os unitizadores informados nos documentos da viagem, constam na DIZ.
			 		oModel:Activate()
			 		// Salva os Unitizadores selecionados.
					If oModel:VldData()
					
						If FWFormCommit(oModel)
							TMSA148Grv(oModel)
						EndIf
					Else
						cRet := oModel:GetErrorMessage()[6]
					EndIf
				EndIf	
				
			EndIf
			(cAliasUnit)->(dbCloseArea())
		Next	
	EndIf	
EndIf

If ValType(oModel) <> 'U'			
	//--Destruir o modelo			
	oModel:Destroy()
EndIf
RestArea(aAreaDIZ)

Return lRet                                                                                                        
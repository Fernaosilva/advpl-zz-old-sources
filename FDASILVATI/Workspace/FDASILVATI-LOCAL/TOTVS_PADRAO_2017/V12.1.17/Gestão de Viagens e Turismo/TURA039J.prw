#Include "TURA039J.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"


/*/{Protheus.doc} TA39JCAlFO
Função para cancelamento do acerto da FOP
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Function TA39JCAlFO( lForce, lAssocia, lDelRecurs )
	Local aRV			:= {}
	Local aDadosUsr		:= {}
	Local aArea			:= GetArea()
	Local aAreaG6J		:= G6J->( GetArea() )
	Local aAtuSts 		:= {}
	Local aItemG6I		:= {}
	Local aManAss		:= {}
	local cBkpFil		:= cFilAnt
	Local lRet			:= .T.
	Local nX 			:= 1
	Local nY			:= 1
	Local oModel		:= FwModelActive()
	Local oMdlG6I		:= oModel:GetModel( 'G6I_ITENS' )
	Local oMdlG3R		:= oModel:GetModel( 'G3R_ITENS' )
	Local oMdlT34		:= nil

	
	Local cNumFat 	:= oMdlG6I:GetValue('G6I_FATURA') 
	Local cConcil	:= oMdlG6I:GetValue('G6I_CONCIL')

	DEFAULT lForce		:= .F.
	DEFAULT lAssocia	:= .T.
	DEFAULT lDelRecurs  := .F.
		
	If lForce .Or. FwAlertYesNo( STR0001, STR0002) //"Todas alterações em registros de acertos serão perdidas. Deseja prosseguir com o cancelamento da alteração da FOP no Registro de Vendas?"###"Atenção"
		
		If lForce
			aAdd( aRV, { oMdlG3R:GetValue( 'G3R_MSFIL' ), oMdlG3R:GetValue( 'G3R_NUMID' ), oMdlG3R:GetValue( 'G3R_IDITEM' ), oMdlG6I:GetLine() } )			
			
		Else
			For nX := 1 to oMdlG6I:Length()
				oMdlG6I:GoLine( nX )
		
				//Armazena Filial, Num. RV e Id Item de todos os RV's que serão alterados
				If oMdlG6I:GetValue('TMP_OK') .And. oMdlG6I:GetValue( 'G6I_SITUAC' ) == '2' .And. oMdlG6I:GetValue('G6I_META') <> '1' 
					If T39HasAltFOP( oModel )
						aAdd( aRV, { oMdlG3R:GetValue( 'G3R_MSFIL' ), oMdlG3R:GetValue( 'G3R_NUMID' ), oMdlG3R:GetValue( 'G3R_IDITEM' ), oMdlG6I:GetLine() } )			
					EndIf	
				
				EndIf 
		
			Next
		
		EndIf
		
		If len( aRV ) > 0
			
			G3P->( dbSetOrder(1) )
			For nX := 1 to len( aRV )		
				cFilAnt := aRV[nX][1]
				
				//realiza a chamada da rotina de alteração do registro de venda, apresentando somente o item selecionado
				If G3P->( dbSeek( xFilial('G3P') + aRV[nX][2]  ) )
					
					T34Segmento( Val( G3P->G3P_SEGNEG ) )
					TURA34HierAces(__cUserId,@aDadosUsr)
					
					If Empty(aDadosUsr[1])
						Help(,,"Tura39SemAcesso",,STR0003,1,0) //"Seu código de usuário não esta relacionado com um vendedor ou agente. Nao será possível acessar essa rotina." 
					
					Else
						BEGIN TRANSACTION
								
						FwModelActive( oModel )
						oMdlG6I:GoLine( aRV[nX][4] )					
							
						If TA39JVldAl( 	oMdlG6I:GetValue( 'G6I_FILIAL' 	)	,;
										oMdlG6I:GetValue( 'G6I_CONCIL' 	)	,;
										oMdlG6I:GetValue( 'G6I_NUMID' 	)	,;
										oMdlG6I:GetValue( 'G6I_IDITEM' 	)	 )
										 
							//Indica se irá realizar a associação dos itens após o estorno da alteração da FOP  
							If lAssocia		
							If oMdlG6I:GetValue('G6I_ASSAUT') == '2'
								//Armazena as informações necessárias para a associação manual
								aAdd( aManAss, { 	oMdlG6I:GetValue('G6I_ITEM')	,;
								 					oMdlG6I:GetValue('G6I_FILDR')	,;
								 					oMdlG6I:GetValue('G6I_NUMID')	,;
								 					oMdlG6I:GetValue('G6I_IDITEM')	,;
								 					oMdlG6I:GetValue('G6I_NUMSEQ')	 }   ) 	
					
							Else 
								//Armazena o Item do G6I que foi desassociado, para realizar a associação automática somente destes itens
								aAdd( aItemG6I, oMdlG6I:GetValue('G6I_ITEM') )
							EndIf

							EndIf
										 			 			 	
						 	//Desassocia todos os RV's selecionados
							If !lDelRecurs //Não desassocia porque 
								Tur039Des( .T. )
							EndIf
							
							T34DadosUsr( aDadosUsr )
						
							oMdlT34 := FwLoadModel( 'TURA034' )
							oMdlT34:SetOperation( MODEL_OPERATION_UPDATE  )
									
							oMdlT34:GetModel( 'G3Q_ITENS' ):SetLoadFilter( { { 'G3Q_IDITEM', "'" + aRV[nX][3] + "'", MVC_LOADFILTER_EQUAL } } )
							oMdlT34:GetModel( 'G3Q_ITENS' ):SetNoInsertLine( .T. )
														
							T39JSetPre( oMdlT34, 'G3P_FIELDS' )							
																			
							oMdlT34:Activate()				

							T39AtuIV( oMdlT34 )	
								
								aAtuSts := {}
							
								For nY := 1 to oMdlT34:GetModel( 'G3Q_ITENS' ):Length() 	
									oMdlT34:GetModel( 'G3Q_ITENS' ):GoLine( nY )
									
									aAdd( aAtuSts, {	oMdlT34:GetValue( 'G3Q_ITENS','G3Q_FILIAL' 	)	,; 
														oMdlT34:GetValue( 'G3Q_ITENS','G3Q_NUMID' 	)   ,; 
														oMdlT34:GetValue( 'G3Q_ITENS','G3Q_IDITEM' 	)	,;
														oMdlT34:GetValue( 'G3Q_ITENS','G3Q_NUMSEQ' 	) 	} )
								Next
							
								oMdlT34:GetModel( 'G3Q_ITENS' ):GoLine( 1 )
									
							//Não permite apagar linhas
							T39INoDelL( oMdlT34, 'G3Q_ITENS' )
											
							If lForce	
								If oMdlT34:VldData()
									oMdlT34:CommitData()
								Else
									lRet := .F.
									DisarmTransaction()
								EndIf
									
							ElseIf FWExecView(STR0004, "TURA034",4,,{|| .T.},,,,,,,oMdlT34) <> 0	//"Registro de Vendas" 			
								lRet := .F.
								DisarmTransaction()
									
							EndIf
								
							If lRet	
									For nY := 1 to len(aAtuSts)
										TurAtuStRV( aAtuSts[nY][1]	,;
													aAtuSts[nY][2]	,; 
													aAtuSts[nY][3]	,; 
													aAtuSts[nY][4]	,; 
													''				,;
													'3'				,;
													.T. 			)
									Next				
											
								EndIf

							oMdlT34:DeActivate()
							oMdlT34:Destroy()
							
						EndIf
			
						END TRANSACTION
				
						T34Segmento( 0 )
						T34DadosUsr( {"","","",""} )
							
					EndIf	
													
				EndIf
				
			Next
			
			cFilAnt := cBkpFil 
			
			
			//Indica se irá realizar a associação dos itens após o estorno da alteração da FOP  
			If lAssocia		
			
			//Realiza a associação automática do registro de venda
			G6H->( dbSetOrder(1) )
			If G6H->( dbSeek( xFilial( 'G6H' ) + cNumFat ) )
			
				//Caso algum item de associação manual tenha sido alterado, é refeita a associação
				If len( aManAss ) > 0
					T39IAssMan( cConcil, aManAss )
				EndIf 
			
				If len( aItemG6I ) > 0
					Tu038Asso( .T., aItemG6I )
				EndIf				
			
				//Restaura a area original
				RestArea( aAreaG6J )
				RestArea( aArea )
				
			EndIf
			
		EndIf
		
	EndIf
	
	EndIf
	
	FwModelActive( oModel )
	
Return lRet

/*/{Protheus.doc} TA39JVldAl
Função para validação do status da G3Q
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Static Function TA39JVldAl( cFilCon, cConcil, cNumId, cIdItem  )
	Local cAlias 	:= GetNextAlias()
	Local nTotal	:= 0	

	BeginSql Alias cAlias

		SELECT COUNT(*) TOTAL 
			FROM %Table:G3R% G3R
			INNER JOIN %Table:G3Q% G3Q
				ON G3Q_NUMID = G3R_NUMID
					AND G3Q_NUMID = G3R_NUMID
					AND G3Q_NUMSEQ = G3R_NUMSEQ
					AND G3Q_FILIAL = G3R_FILIAL
					AND G3Q_ACRFOP = '1'
					AND G3Q.%notDel%
			WHERE G3R_NUMID = %Exp:cNumId%
				AND G3R_IDITEM =  %Exp:cIdItem%
				AND G3R_CONCIL = %Exp:cConcil%
				AND G3R_FILCON = %Exp:cFilCon%
				AND G3R.%notDel%       

	EndSql

	nTotal := (cAlias)->TOTAL
	
	(cAlias)->( dbCloseArea() )

Return nTotal > 0


/*/{Protheus.doc} T39JSetPre
Função para adicionar a rotina de pré-validação nos modelos
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Static Function T39JSetPre( oModel, cIdModel )
	Local aDependency 	:= oModel:GetDependency( cIdModel )
	Local oModelAux		:= oModel:GetModel( cIdModel )
	Local nX				:= 0
	
	If oModelAux:ClassName() == "FWFORMGRID"	
		oModelAux:SetLPre( { |oModelGrid, nLine, cAction, cField| TA039JLPre(oModelGrid, nLine, cAction, cField) } )
		oModelAux:SetNoInsertLine( .T. )
	Else
		oModelAux:SetOnlyView( .T. )
	EndIf

	For nX := 1 to len(aDependency)
		T39JSetPre( oModel, aDependency[nX][2] )
	Next

Return


/*/{Protheus.doc} T39JSetPre
Função para pré-validação nos modelos
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Static Function TA039JLPre(oModelGrid, nLine, cAction, cField)
	Local lRet		:= .T.	
	Local oModel 	:= oModelGrid:GetModel()

	If cAction == 'CANSETVALUE'
		lRet := .F.
	EndIf
	
Return lRet


/*/{Protheus.doc} T39AtuIV
Função para atualização dos itens de venda
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Static Function T39AtuIV( oModel )
	Local nX		:= 0
	Local oModelG3Q	:= oModel:GetModel( 'G3Q_ITENS' )
	Local oModelG3R	:= oModel:GetModel( 'G3R_ITENS' )
	
	oModelG3Q:SetNoDeleteLine( .F. )
	
	For nX := 1 to oModelG3Q:Length()
		If Val( oModelG3Q:GetValue( 'G3Q_CANFOP' ) ) > 0
			T39JEsCaAc(oModel, '1')
			T39JEsCaAc(oModel, '2')
		
			oModelG3Q:SetValue( 'G3Q_VLAFOP', 0 ) 
			oModelG3Q:SetValue( 'G3Q_ACRFOP', '2'	)
			oModelG3Q:SetValue( 'G3Q_CANFOP', '0' )
			oModelG3Q:LoadValue( 'G3Q_ATUIF', '3'	)
			oModelG3Q:LoadValue( 'G3Q_ATUIFA','3'	)
			
			oModelG3Q:LoadValue( 'G3Q_STATUS'	, '1'	)
			oModelG3R:LoadValue( 'G3R_STATUS'	, '1'	)
		
		ElseIf oModelG3Q:GetValue( 'G3Q_ACRFOP' ) == '1'
			oModelG3Q:DeleteLine()
			
		EndIf
		
	
		//Recalcula acordos de fornecedor e cliente
		If !oModel:GetModel("G48B_ITENS"):IsEmpty()
			T34CalcAco( , , "2", "0", .T.)
		EndIf

		If !oModel:GetModel("G48A_ITENS"):IsEmpty()
			T34CalcAco( , , "1", "0", .T.)
		EndIf
		
	Next

	oModelG3Q:SetNoDeleteLine( .F. )
	
Return


/*/{Protheus.doc} T39JEsCaAc
Função para estornar o cancelamento dos acordos aplicados
@type function
@author Anderson toledo
@since 16/02/2017
@version 1.0
/*/
Static Function T39JEsCaAc( oModel, cTipo )
	Local nX := 0
	Local oModelG48 := IIF( cTipo == '1', oModel:GetModel( 'G48A_ITENS' ), oModel:GetModel( 'G48B_ITENS' ) )
	
	For nX := 1 to oModelG48:Length() 
		oModelG48:GoLine( nX )

		If oModelG48:GetValue( 'G48_CANFOP' ) == '1' 	// 1-Aberto
			oModelG48:LoadValue( 'G48_STATUS', '1' ) 	// 3-Cancelado
			oModelG48:SetValue( 'G48_CANFOP', '' ) 	// 1-Sim
			
		EndIf
		
	Next

Return
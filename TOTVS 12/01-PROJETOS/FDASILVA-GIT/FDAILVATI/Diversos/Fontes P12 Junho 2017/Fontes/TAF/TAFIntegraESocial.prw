#Include 'Protheus.ch'
#Include 'FwMvcDef.ch'

//-----------------------------------------------------------------
/*/{Protheus.doc} IntESocial
Motor de Integração dos registros do E-Social
  
@Param	oModel    -> Model do cadastro 
		aModels   -> Nome dos modelos utilizados no cadastro e a informação se são Fields ou Grids
		nOrder    -> Ordem de busca do registro PAI ( FILIAL + ID + STATUS )

@Return nil

@Author Rodrigo Aguilar
@Since 20/05/2015
@Version 1.0 
/*/
//-------------------------------------------------------------------
Function IntESocial( oModel, aModels, nOrder, lInteg, aLayDePara, oXml )

Local cVerAnt    := ''
Local cProtocolo := ''
Local cEvento    := ''
Local cChvRegAnt := ''
Local cReg 	   := ''
Local cChvSeek   := ''
Local cAliasFlh	:= ''

Local nI, nY, nZ, nJ := 0

Local MainModel  := oModel:aDependency[1][1]
Local cAliasMdl  := Right( MainModel, 3 )

Local lFirstReg := .T.

Local aRegs  := {}
Local aGrava := {}

Local oModelAux  := Nil

Local nOperation := oModel:GetOperation()

Default lInteg := .F.
	
//Operação de Inclusão
if nOperation == MODEL_OPERATION_INSERT
		
	//Caso a origem da chamada seja via integração preciso carregar as informações do Model
	if lInteg
		FLoadInfo( oModel, aLayDePara, oXml )	
	endif
		
	oModel:LoadValue( ( MainModel ), ( cAliasMdl + '_VERSAO') , xFunGetVer() )
	
	//Trecho adicionado para excessão do fonte TAFA256
	If oModel:Cid == "TAFA256"
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )
	EndIf
	FwFormCommit( oModel )

//Operação de Alteração e Exclusão
elseIf nOperation == MODEL_OPERATION_UPDATE .or. nOperation == MODEL_OPERATION_DELETE

	//Monta a chave para pesquisa
	If Empty( (cAliasMdl)->&(cAliasMdl + '_ID') )
		cChvSeek := M->&(cAliasMdl + '_ID')
	Else
		cChvSeek := (cAliasMdl)->&(cAliasMdl + '_ID')
	EndIf
	
	 //Busco se registro ja existe no banco de dados                               
    (cAliasMdl)->( DbSetOrder( nOrder ) )
    if (cAliasMdl)->( MsSeek( xFilial( cAliasMdl ) + cChvSeek + '1' ) )
    
		//Se o registro ja foi transmitido ao Ret		
		if (cAliasMdl)->&(cAliasMdl + '_STATUS' ) $ ( '2|3|4' )

			//Registro ja transmitido não pode ser excluido mas sim alterado para que seja inativado
			if nOperation == MODEL_OPERATION_DELETE
				oModel:DeActivate()
				oModel:SetOperation( 4 )
				oModel:Activate()
	        endif
						
			//Busco as informações correntes do registro
			oModelAux  := oModel:GetModel( MainModel )
			
			//Guardo as informações do registro corrente no banco de dados						
			cVerAnt    := oModelAux:GetValue( cAliasMdl + "_VERSAO"   )
			cProtocolo := oModelAux:GetValue( cAliasMdl + "_PROTUL"  )
			cEvento    := oModelAux:GetValue( cAliasMdl + "_EVENTO"  )
	
			//Neste momento o usuário já realizou as alterações que deseja no cadastro, sendo assim guardo as informações deste cadastro
			//ja alterado, no caso da integração não preciso realizar o processo abaixo pois as iformações não estão carregadas no model
			//mas sim no objeto oXML
			if !lInteg
			
				for nI := 1 to len( aModels )
					
					oModelAux := oModel:GetModel( aModels[nI][1] )
					cAliasFlh := Right(aModels[nI][1],3)
					
					//Fields
					if aModels[nI][2] == 1					
						
						for nY := 1 to Len( oModelAux:aDataModel[ 1 ] )
							aAdd( aGrava, { aModels[nI][1], aModels[nI][2], { oModelAux:aDataModel[ 1, nY, 1 ], oModelAux:aDataModel[ 1, nY, 2 ] } } )
						next nY
						
						//Alimento Array com as informações gravadas em aGrava
						aAdd( aRegs, aGrava )
						aGrava := {}
					
					//Grids
					else
	
						for nY := 1 to oModelAux:Length()
							
							oModelAux:GoLine(nY)
							
							if !oModelAux:IsEmpty()
								if !oModelAux:IsDeleted()
									
									for nZ := 2 to Len( oModelAux:oFormModelStruct:afields )									
										if valtype(oModelAux:oFormModelStruct:afields[nZ][11]) == "U"									
											aAdd( aGrava, { aModels[nI][1], aModels[nI][2], { oModelAux:oFormModelStruct:afields[nZ,3], oModelAux:GetValue( oModelAux:oFormModelStruct:afields[nZ,3] ) } } )
										endif									
									next
									
									//Alimento Array com as informações gravadas em aGrava
									aAdd( aRegs, aGrava )
									aGrava := {}	
																	
								endIf
							endIf
							
							If cAliasFlh =="CR9" .OR. cAliasFlh =="C1F" .OR. cAliasFlh =="CUW" .OR. cAliasFlh =="CZR" 
							
								(cAliasFlh)->( DbSetOrder(3) )
								For nJ := 1 to Len( oModelAux:aDataModel )
    								If (cAliasFlh)->( MsSeek( xFilial( cAliasFlh ) + cChvSeek + '1' ) )
    						
										//Seto como inativo o registro corrente da tabela                                                              
										FAltRegAnt( cAliasFlh, "2" )
							
									EndIf
								Next nJ
							EndIf
							
						next nY								
					
					endif								
				next						
			
			endif
			
			//Seto como inativo o registro corrente da tabela                                                              
			FAltRegAnt( cAliasMdl, "2" )
			
			//Neste momento eu preciso setar a operacao do model como Inclusao para o novo registro considerando as alterações 
			//realizadas pelo usuário que guardamos acima
			oModel:DeActivate()
			oModel:SetOperation( 3 )
			oModel:Activate()								
			
			//Carrego as informações para o Model para realizar a sua inclusão, quando a função é chamada pela rotina MVC 
			//busco as informações do array alimentado no laço acima, caso contrário eu busco a informação do objeto oXML
			//enviado pela rotina de integração                   
			If !lInteg
				
				For nI := 1 to Len( aRegs )
					
					lFirstReg := .T.
					
					If ! Empty( aRegs[nI] )
								
						//Fields
						If aRegs[nI][1][2] == 1
							For nY := 1 to len( aRegs[nI] )	
								cAliasAux := Right( aRegs[nI][1][1], 3 )										
								oModel:LoadValue( aRegs[nI][1][1], aRegs[nI][nY][3][1], aRegs[nI][nY][3][2] )
							Next
						
						//Grids
						Elseif aRegs[nI][1][2] == 2
																
							//Verifico se o próximo registro faz parte da mesma grid
							If cReg == aRegs[nI][1][1]		
								lFirstReg := .F. //Informo que para o proximo registro eh necessário incluir uma nova linha
							EndIf  
						
							//Após o primeiro registro devo realizar a inclusao de uma nova linha na GRID
							If !lFirstReg
								oModel:GetModel( aRegs[nI][1][1] ):AddLine()
							EndIf
													
							For ny := 1 to Len( aRegs[nI] )
								oModel:LoadValue( aRegs[nI][1][1], aRegs[nI][nY][3][1], aRegs[nI][nY][3][2] )
				           Next ny
				           
				           cReg:= aRegs[nI][1][1]		
				           	
						Endif
						
					Endif
					
				Next nI 
			
			Else
				If lInteg
					FLoadInfo( oModel, aLayDePara, oXml )	
				EndIf
			EndIf

			//Busco a versao que sera gravada
			cVersao := xFunGetVer()

			//Gravando os valores das variaveis de controle do TAF
			oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_VERSAO" ), cVersao )
			oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_VERANT" ), cVerAnt )
			oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_PROTPN" ), cProtocolo )
			oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_PROTUL" ), "" )

			//Trecho adicionado para excessão do fonte TAFA256
			If oModel:Cid == "TAFA256"
				oModel:LoadValue( "MODEL_C9V", "C9V_NOMEVE", "S2100" )
			EndIf

			//Exclusão
			if nOperation == MODEL_OPERATION_DELETE
				oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_EVENTO" ), "E" )
				
			else
				
				//Se o registro ja estava como deletado no TAF seu status deve ser considerado
				//como Inclusão independente da operação desejada 
				if cEvento == "E"
					oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_EVENTO" ), "I" )
					
				//Caso contrário seu status deve ser tratado como uma alteração	
				else
					oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_EVENTO" ), "A" )
					
				endif
				
			endif
			FwFormCommit( oModel )
			
		else
			if lInteg
				FLoadInfo( oModel, aLayDePara, oXml )
			endif
			//Caso o registro nao tenha sido transmitido ainda eu gravo sua chave
			cChvRegAnt := (cAliasMdl)->( &( cAliasMdl + "_ID" ) + &( cAliasMdl + "_VERANT" ) )

			//No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se
			//perguntar ao usuario se ele  realmente deseja realizar a inclusao.            
			if (cAliasMdl)->&( cAliasMdl + "_EVENTO" ) == "E"
			
				if nOperation == MODEL_OPERATION_DELETE
					if Aviso( "Registro Excluído", "O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?", { "Excuir", "Manter" }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
						cChvRegAnt := ""
					endif
					
				Else
					oModel:LoadValue( "MODEL_" + cAliasMdl, ( cAliasMdl + "_EVENTO" ), "A" )
					
				endif
			endif

			//Executo a operacao escolhida
			if !Empty( cChvRegAnt )

				//Funcao responsavel por setar o Status do registro para Branco
				TAFAltStat( cAliasMdl, " " )
				FwFormCommit( oModel )

				//Caso a operacao seja uma exclusao...
				if nOperation == MODEL_OPERATION_DELETE

					//...de um registro com status de alterado/excluido
					if (cAliasMdl)->&(cAliasMdl+"_EVENTO") == "A" .or. (cAliasMdl)->&(cAliasMdl+"_EVENTO") == "E"

						//Funcao para setar o registro anterior como Ativo
						TAFRastro( cAliasMdl, 1, cChvRegAnt, .T. )
						
					endif
				endif
			endif
		endif   
	endif
endif

Return ( nil )

//Integração de XMLs enviados pela tabela TAFST2
Function TafPrepInt( cFilOri, cXml )

Local cFilTAF := ''

Local nOper         := 0
Local nOrderChvNeg  := 0
Local nOrderChvUnc  := 0

Local aLayout := {}
Local aErros  := {} 
Local aModels := {}

Local oXml    := TXmlManager():New()
Local oModel  := Nil
				
//Realiza o Parser do XML enviado
if !Empty( cXml ) 
	
	//Tratamento para integracao Oracle onde o XML vem com o ultimo caracter faltando( Mantido do formato de integração anterior )
	if Substr( Alltrim( cXml ), Len( cXml ), 1 ) <> ">"
		cXml += ">"
	endif 
	
	if oXML:Parse( cXml )
		
		//Busco a filial onde as informações devem serem integradas no TAF
		cFilTAF := FTafGetFil( cFilOri, @aErros )
		
		//Verifico se não ocorreu problemas na validação da Filial De/Para
		if Empty( aErros )
		
			//Verifico qual o evento que esta sendo integado de acordo com a TAG 
			if oXml:XPathHasNode( "/eSocial/evtTabRubrica" ) //Rubricas
				cFonte        := 'TAFA232'
				cAliasEv      := 'C8R'
				nOrderChvNeg  := 2
				nOrderChvUnc  := 5
				aLayout  := FLayRubric( oXml, @nOper, @aModels )
			endif
			
			//Verifico se as Tags referentes a operação desejada foram informadas( Inclusão/Alteração/Exclusão )
			if nOper <> 0
				
				//Verifico se o evento que esta sendo integrado ja existe no TAF
				if FSeekChv( oXml, cFilTAF, cAliasEv, aLayout, nOrderChvNeg, @aErros )
				
					//Caso ja exista a chave no TAF deve realizar uma operação de alteração
					if nOper == 3
						nOper := 4										
					endif
						
				else
					
					//Caso não exista a chave e o usuário mandou uma inclusão eu altero para inclusão
					if nOper == 4
						nOper := 3
					
					//Caso seja uma exclusao a chave do registro ja deve existir no TAF
					elseif nOper == 5
						aAdd( aErros, ' As informações constantes no XML enviado não existem no TAF, sendo assim é impossível realizar a exclusão. ' + cXml )
					
					endif
				endif
				
				if empty( aErros )								
					//Preparo o Model do MVC para realizar a operação desejada
					oModel := FWLoadModel( cFonte )
					oModel:SetOperation( nOper )
					oModel:Activate()
					
					//Executo o motor de integração do E-Social
					IntESocial( oModel, aModels, nOrderChvUnc, .T., aLayout, oXml )
				endif
										
			else
				aAdd( aErros, ' Não foi possível realizar o Parser do Xml enviado, ocorreu o seguinte erro: ' + ' TAG referente a operação desejada não informada ( Inclusão/Alteração/Exclusão/Retificação )' )
					
			endif
		endif
	
	else
		aAdd( aErros, ' Não foi possível realizar o Parser do Xml enviado, ocorreu o seguinte erro: ' + oXml:Error()  )
		
	endif		
else	
	aAdd( aErros, ' Não foi possível realizar o Parser do Xml enviado, ocorreu o seguinte erro: ' + 'Arquivo de XML enviado está vazio'  )
	
endif
	
Return ( aErros )

Static Function FSeekChv( oXml, cFilTAF, cAliasEv, aLayout, nOrder, aErros )

Local cChave := ''
Local cReg   := ''

Local nI     := 0
Local lFind  := .F.

//Monto a chave do registro para busca
for nI := 1 to len( aLayout )
	
	//Enquanto .T. sei que ainda estou nas Tags referentes a chave unica do registro
	if aLayout[ nI, 4 ]
		
		//Verifico se a TAG da chave unica foi informada
		if oXml:XPathHasNode( aLayout[nI,1] )
			
			//Busco a informação do nó referente a chave unica
			cReg := Padr( oXml:XPathGetNodeValue( aLayout[nI,1] ), TamSX3( aLayout[nI,2] )[1] )

			//Verifico se no XML foi enviada a informação						
			if !empty( cReg ) 
				cChave += cReg
				
			else
				
				//Caso a informação não tenha sido enviada verifico se a TAG é obrigatória
				if aLayout[nI,5] 
					aAdd( aErros, ' Não foi possível realizar o Parser do Xml enviado, ocorreu o seguinte erro: ' + 'A TAG ' + aLayout[nI,1] + ' foi informada sem conteúdo e essa informação é obrigatória'  )
						
				endif
				
			endif  
		
		else
			
			//Verifico se a TAG da chave única não informada faz é obrigatória, se sim retorno o erro ao usuário
			if aLayout[nI,5] 
				aAdd( aErros, ' Não foi possível realizar o Parser do Xml enviado, ocorreu o seguinte erro: ' + 'A TAG ' + aLayout[nI,1] + ' pertence a chave única do evento e não foi informada'  )
				
			endif
			
		endif
	
	//Todas as TAGs referentes a chave unica da tabela são as primeiras a serem informadas no array aLayout, caso
	//seja .F. podemos entender que a chave já está completa e encerrar o processamento
	else
		exit				
		
	endif
next

//Verifico se não existem erros
if empty( aErros )

	//Posiciono no registro que será manutenido
	(cAliasEv)->( dbSetOrder( nOrder ) )
	if (cAliasEv)->( msseek( cFilTAF + cChave + "1" ) ) // FILIAL + CHAVE DO EVENTO + ATIVO 
		lFind := .T.
	endif
	
endif

Return ( lFind )

Static Function FLoadInfo( oModel, aLayDePara, oXml )

Local xInfo := ''

Local nI := 0

for nI := 1 to len( aLayDePara )
		
	if oXml:XPathHasNode( aLayDePara[nI,1] )
		
		if aLayDePara[nI,3] == 'D'
			xInfo := TAFGetData( oXml:XPathGetNodeValue( aLayDePara[nI,1] ), 'AAAAMM', '-' )
		
		elseif aLayDePara[nI,3] == 'N'
			xInfo := Val( oXml:XPathGetNodeValue( aLayDePara[nI,1] ) )

		else
			xInfo := oXml:XPathGetNodeValue( aLayDePara[nI,1] ) 

			if !empty( aLayDePara[nI,7] )
				xInfo := &( 	aLayDePara[nI,7] )
			endif
					
		endif
							
		oModel:LoadValue( aLayDePara[nI,6], aLayDePara[nI,2], xInfo )
		
		Conout( '*** Gravando TAG ' + aLayDePara[nI,1] + ' com o valor ' +  xInfo + '*** ' )						
	endif
	
next

Return ( nil )





 

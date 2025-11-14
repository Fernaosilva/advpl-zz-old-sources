#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"

#DEFINE INSERT_LIMIT_DIM  	100
#DEFINE INSERT_LIMIT_FACT  	50

Static cBuild	:= GetBuild()

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEInsert
Responsável por iterar pelos registros recuperados do Protheus, criando
um comando Insert e executando-o na base do Stage
@param oSelf			Objeto do extrator.
@param cAlias			Alias usado para abrir o cursor
@param cTablename		Nome da tabela no Protheus
@param aPKOrig			Array contendo as Primary Keys com o campo único no SX2 de Origem (Protheus)
	aPKOrig[x][1] -> contém o nome da tabela Protheus (Ex: SA1, SB1, etc.)
	aPKOrig[x][2] -> contém os campos chaves da tabela Protheus (Ex: A1_FILIAL, A1_COD, A1_LOJA)
@param cPrimaryKey		Primary Key com o campo único no SX2 de Destino (Stage)
@param aFields			Definição dos campos da tabela
@param aFldsKeys		Array contendo os campos de chave única
@param lWithoutConcept	Define se a dimensão/fato é sem conceito no Protheus

@protected
@author  BI TEAM
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEInsert( oSelf, cAlias, cTablename, aPKOrig, cPrimaryKey, aFields, aFldsKeys, lWithoutConcept, aUnifier, cLogEmpty, cLogInsert ) 
  	Local oMapFK 		:= THashMap():New()
	Local aArea 		:= getArea()
	Local aDimension	:= BIXGetDimensao()
	Local aKeys			:= {}
  	Local aCustomiz 	:= {}
	Local aFieldsList	:= {}
	Local aFieldsValue  := {}
	Local aFK			:= {}
	Local aBIEXTENT		:= {}
	Local cFieldname	:= ""
  	Local cKeyValue		:= ""
  	Local cValorChave 	:= ""
	Local cFields		:= ""
  	Local cSeek			:= ""
  	Local cCompProt  	:= ""
  	Local cBixFil    	:= ""
	Local cAux		 	:= ""
	Local cCodEmp	 	:= ""
	Local cCodUneg		:= ""
	Local cCodFil	 	:= ""
	Local cContent		:= ""
	Local cValues		:= ""
	Local cInsert		:= ""
	Local cTable		:= ""
	Local cKey			:= ""
	Local cEntity		:= ""
	Local cTime			:= Time()
	Local cDatabase 	:= TCGetDB()
  	Local cBixIstcia 	:= BIXBEInstancia()
  	Local cBixLinPro 	:= BIXBELinPro()
  	Local cBixEstabl 	:= FWFilial() + '|'
  	Local cBixUndNeg 	:= FWUnitBusiness() + '|'
  	Local cBixEmpres 	:= FWGrpCompany() + '|' + FWCompany() + '|'
  	Local cBixGrpEmp 	:= FWGrpCompany()
  	Local cBixCDUneg 	:= FWUnitBusiness()
  	Local cBixCDEmpr 	:= FWCompany()
  	Local cBixDtExtr 	:= oSelf:dDataExtract
	Local cLayEmp	 	:= FWSM0Layout(, 1) 
	Local cLayUni	 	:= FWSM0Layout(, 2) 
	Local cOrigAlias	:= BIXMainTable( cTableName )
  	Local xValue		:= Nil
  	Local xValor 		:= Nil	
  	Local nInd			:= 0
  	Local nInd3			:= 0
  	Local nInd4			:= 0
  	Local nIndC			:= 0
  	Local nCount 		:= 0
  	Local nUndefined	:= 0
	Local nTmpSeek  	:= 0
	Local nRow 			:= 0  	
	Local nKey			:= 0
  	Local lIsCustom 	:= .F.
  	Local lDimension	:= ! Empty( aScan( aDimension,{|x| x[1] == cTableName } ) )
  	Local lBIExtGrv  	:= Existblock("BIEXTGRV") 
	Local lEmpty     	:= .F.
	Local lOk			:= .T.
	Local lUnify		:= .F.
	Local lLog			:= .F.  
	Local lMultInsert	:= BIXSQLNewVersion()	
	Local lRejected		:= .F. 

	Default aPKOrig			:= {}
	Default aFields			:= {}
	Default aUnifier		:= {}
	Default aFldsKeys		:= {}
	Default cAlias			:= ""
	Default cTablename		:= ""
	Default cPrimaryKey		:= ""
	Default cLogEmpty		:= ""
	Default cLogInsert		:= ""
	Default lWithoutConcept	:= .T.

  	If ( lDimension )
		nTmpSeek := aScan( aPKOrig,{|x|  x[3] != LK_EMPTY} )
	   
	   	If ! ( Empty( nTmpSeek ) ) 
			cBIXFil 	:= xFilial( aPKOrig[nTmpSeek, 3] )
			cBixCDEmpr	:= FWCompany( aPKOrig[nTmpSeek, 3] )
			cBixCDUneg	:= FWUnitBusiness( aPKOrig[nTmpSeek, 3] )	
		Else
			cBIXFil 	:= Space( fwSizeFilial() )
			cBixCDEmpr	:= ""
			cBixCDUneg	:= ""
		EndIf

    	If ( cTableName == "HKK")
    		cBIXFil := cFilAnt
	    EndIf

		If ( cTableName $ "HJ4|HJ1|HKK" )
			cCodEmp		:= FWCompany()
			cBixCDEmpr 	:= cCodEmp
			cCodUneg	:= FWUnitBusiness()
			cBixCDUneg 	:= cCodUneg
			cCodFil		:= FWFilial() + "|"
		EndIf
		
		//-------------------------------------------------------------------
		// Verifica se foi informado atributo para consolidação.  
		//------------------------------------------------------------------- 
		If ! ( Empty( aUnifier ) ) 
			cBixGrpEmp	:= ""
			cBixCDUneg	:= ""
			cBixCDEmpr	:= ""
			cBIXFil		:= ""
		EndIf
  	Else
		//-------------------------------------------------------------------
		// Se não tiver conceito não é necessário realizar o processamento
		//------------------------------------------------------------------- 
		If ( lWithoutConcept )
			Return 
		EndIf
	  	
  		// Tratamento para obter a filial da tabela fato, conforme compartilhamento do Protheus
    	cCompProt	:= IIf( !Empty( xFilial(cOrigAlias) ), xFilial( cOrigAlias ), cFilAnt )
    	cBIXFil		:= IIf( Empty(cCompProt), "__", cCompProt )		
		cCodEmp		:= FWCompany( cOrigAlias )
		cCodUneg	:= FWUnitBusiness(  cOrigAlias )
		cCodFil		:= FWFilial( cOrigAlias ) + "|"
	   	cBixEstabl 	:= Iif( Empty(cCompProt), cBIXFil + "|", cBixEstabl)   	
  	EndIf

	//-------------------------------------------------------------------
	// Se não tiver conceito não loga as mensagens no console 
	//------------------------------------------------------------------- 
	IF ! ( lWithoutConcept )
		//-------------------------------------------------------------------
		// Loga a quantidade de registros extraídos. 
		//-------------------------------------------------------------------
		BIXSysOut("BIXINSERTSTAGE", I18n( STR0040, { cBIStr( (cAlias)->( RecCount() ) ) } ) ) //"Incluindo #1 registros na Fluig Smart Data"
	EndIf
	
  	(cAlias)->( DBGoTop() )

   	//Verifica se o estabelecimento é indefinido
  	If empty( trim( Replace(cBixEstabl, '|', '')))
    	cBixEstabl := LK_EMPTY
  	EndIf

	//Verifica se a unidade de negócio é indefinida
  	If empty( trim( Replace(cBixUndNeg, '|', '')))
    	cBixUndNeg := LK_EMPTY
  	EndIf

	//Verifica se a empresa é indefinida
  	If empty( trim( Replace(cBixEmpres, '|', '')))
    	cBixEmpres := LK_EMPTY
  	EndIf

	//Altera da data de extração para as fatos exceções
  	if (cTableName == 'HKV' .OR. cTableName == 'HKU' .OR. cTableName == 'HQB')
    	cBixDtExtr := LastDay(date())
  	EndIf

	BEGIN SEQUENCE
		//-------------------------------------------------------------------
		// Inclui o registros INDEFINIDO, FORMULA e COMPARTILHADO.
		//------------------------------------------------------------------- 
		cLogEmpty := BIXBEEmpty( cTablename, cPrimaryKey, aFields )

		//-------------------------------------------------------------------
		// Monta o HashMap de pesquisa rápida de FK.
		//------------------------------------------------------------------- 
		For nInd := 1 To Len( aPKOrig )
			If ( lDimension .Or. ( ! lDimension .And. aPKOrig[nInd][3] != "SX5") )
				oMapFK:Set( aPKOrig[nInd][1], { aPKOrig[nInd][2], aPKOrig[nInd][3] } )
			EndIf  
		Next nInd 
		
		//-------------------------------------------------------------------
		// Identifica as entidades customizadas.
		//------------------------------------------------------------------- 		
	   	If ( lBIExtGrv )
			If ( ExistBlock( "BIEXTENT" ) )
				aBIEXTENT := ExecBlock( "BIEXTENT" )
			EndIf
		EndIf		
	
		//-------------------------------------------------------------------
		// Seleciona o alias temporário.
		//------------------------------------------------------------------- 	
		DBSelectArea( cAlias )
	
		//-------------------------------------------------------------------
		// Inclui os demais registros.
		//------------------------------------------------------------------- 
		While ! (cAlias)->( EoF() )
      		aFieldsValue	:= {}
      		lRejected		:= .F. 

      		If ( lBIExtGrv )
      			If ( Empty( aBIEXTENT ) .Or. ! ( aScan( aBIEXTENT, {|x| AllTrim( x ) == AllTrim( cTableName ) } ) == 0 )  )      		
	        		aCustomiz := {}
	
	           		// Add no array de customização os campos para consulta e alteração
	        		For nIndC := 1 To Len( aFldsKeys )
	          			aAdd(aCustomiz, { aFldsKeys[nIndC, FIELD_NAME], (cAlias)->&(aFldsKeys[nIndC, FIELD_NAME] ) } )
	        		Next nIndC
	
	        		aCustomiz := Execblock("BIEXTGRV", .F., .F., {cTableName, aCustomiz, lDimension}) //Executa ponto de entrada
	        		lIsCustom := .T. //Sinaliza que o Array de Customização esta preenchido para uso
        		Else
        			lBIExtGrv := .F. 
        		EndIf 
      		EndIf

			// itera pela definição de campos
      		For nInd := 1 to len(aFields)
        		cFieldname 	:= aFields[nInd, FIELD_NAME]
				lEmpty   	:= .F.
				cAux	 	:= ""
        		xValue 		:= ""
        		nIndC		:= 0
        		
        		// Verifica se há customização e não houve alteração no nome do campo durante customização
        		If ( lBIExtGrv )
        			nIndC  := aScan(aCustomiz, {|x| x[1] == aFields[nInd, FIELD_NAME]})
        		EndIf

        		Do Case
  					//-------------------------------------------------------------------
					// Campos instância.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_ISTCIA" )
          				xValue := cBixIstcia
  					//-------------------------------------------------------------------
					// Campos linha de produto.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_LINPRO" ) 
          				xValue := cBixLinPro
  					//-------------------------------------------------------------------
					// Campos filial.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_FILIAL" ) 
          				xValue := cBIXFil
  					//-------------------------------------------------------------------
					// Campos estabelecimento - chave.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_ESTABL" )
			 		    If ( LK_EMPTY $ cBixEstabl )
			 		    	cCodFil := cBixEstabl
			 		    EndIf

						//---------------------------------------------------------------------------
						// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
						// informações do grupo de empresas, empresa, unidade de negócio e filial
						// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
						//---------------------------------------------------------------------------
						If !Empty(cLayEmp) .Or. !Empty(cLayUni)
							If ! ( Empty( cCodEmp ) )
								cAux += cCodEmp + "|"
							EndIf

							If ! ( Empty( cCodUneg ) )
								cAux += cCodUneg + "|"
							EndIf
						EndIf

						If ! ( Empty( AllTrim( StrTran(cCodFil, "|", "" ) ) ) )
							cAux += cCodFil
						Else
							cAux += "__|" 
						EndIf

			 			xValue := cAux
          				xValue := BIXBEDoKey( xValue,,, lEmpty ) 
  					//-------------------------------------------------------------------
					// Campos unidade de negócio.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_UNDNEG" )
		 		    	//---------------------------------------------------------------------------
						// Se estiver utilizando gestão de empresa, a chave gerada deve conter as
						// informações do grupo de empresas, empresa, unidade de negócio e filial
						// seguindo a definição do layout no SIGAMAT.EMP (M0_LEIAUTE)
						//---------------------------------------------------------------------------
						If ( LK_EMPTY $ cBixUndNeg )
							lEmpty := .T.
							cAux += cBixUndNeg
						Else
							If ! ( Empty( cBixCDEmpr ) )
								cAux += cBixCDEmpr + "|"
							EndIf

							If ! ( Empty( cBixCDUneg ) )
								cAux += cBixCDUneg + "|"
							EndIf
			 		    EndIf

			 			xValue := cAux
						xValue := BIXBEDoKey( xValue,,, lEmpty ) 
  					//-------------------------------------------------------------------
					// Campos empresa.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_EMPRES" )
			 		    If ( LK_EMPTY $ cBixEmpres )
			 		    	lEmpty := .T.
			 		    EndIf

				 		xValue := cBixEmpres
						xValue := BIXBEDoKey( xValue,,, lEmpty ) 
  					//-------------------------------------------------------------------
					// Campos código do grupo de empresas.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_GRPEMP" )
          				xValue := cBixGrpEmp
  					//-------------------------------------------------------------------
					// Campos código da unidade de negócio.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_CDUNEG" )
          				xValue := cBixCDUneg
  					//-------------------------------------------------------------------
					// Campos código da empresa.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_CDEMPR" )  
          				xValue := cBixCDEmpr
  					//-------------------------------------------------------------------
					// Campos data de extração.
					//-------------------------------------------------------------------
        			Case ( cFieldname == cTablename + "_DTEXTR" )
          				xValue := cBixDtExtr
  					//-------------------------------------------------------------------
					// Campos do tipo FK.
					//-------------------------------------------------------------------
					Case ( oMapFK:Get( cFieldname, @aFK ) ) .Or. ( ( nInd3 := Iif( lDimension, aScan(aPKOrig,{|x| cFieldname == x[1] }), aScan(aPKOrig,{|x| cFieldname == x[1] .And. x[3] != "SX5" }))) > 0 )
						aKeys 		:= aFK[1]
						cTable		:= aFK[2]
						cKeyValue 	:= ""
						cKey		:= ""
						lUnify 		:= .F.
	
          				//-------------------------------------------------------------------
          				// Recupera os campos da PK da tabela relacionada com o atruibuto.  
          				//------------------------------------------------------------------- 
          				If ! ( Empty( aKeys ) )
          				    //-------------------------------------------------------------------
                			// Identifica o tipo de entidade.  
                			//------------------------------------------------------------------- 
          					If ( lDimension )
          					    //-------------------------------------------------------------------
                				// Identifica se deve consolidar.  
                				//------------------------------------------------------------------- 
          						If ( ! Empty( aUnifier ) )
                					//-------------------------------------------------------------------
                					// Verifica se campo processado deve ser consolidado.  
                					//------------------------------------------------------------------- 
	                				If ( AllTrim( cFieldname ) == AllTrim( aUnifier[1] ) )	 
	                					//-------------------------------------------------------------------
	                					// Recupera o conteúdo do campo.  
	                					//------------------------------------------------------------------- 
	                					cKeyValue 	:= BIXKeyUnified( cAlias, cFieldname, cTable, aUnifier[2], aKeys )	
	                				
	                					//-------------------------------------------------------------------
	                					// Identifica se a chave consolidada foi recuperada.  
	                					//------------------------------------------------------------------- 	                					
	                					lRejected := ( Empty( Trim( Replace( cKeyValue, "|", "" ) ) ) )
	                					
	                				   	//-------------------------------------------------------------------
	                				   	// Identifica se deve consolidar.  
	                				   	//------------------------------------------------------------------- 
                						lUnify 		:= .T.	 
	                				EndIf
          						EndIf
          					Else
          					    //-------------------------------------------------------------------
								// Recupera a tabela da dimensão relacionada com o atributo.  
								//------------------------------------------------------------------- 
          						cEntity 	:= BIXMainTable( cTablename, cFieldname, .T. )

          						//-------------------------------------------------------------------
								// Recupera o atributo consolidador para o dimensão.  
								//------------------------------------------------------------------- 
								aUnifier 	:= BIXGetUnifier( cEntity )
            					
            					//-------------------------------------------------------------------
                				// Identifica se deve consolidar.  
                				//-------------------------------------------------------------------           						
          						If ( ! Empty( aUnifier ) )    
	            					//-------------------------------------------------------------------
									// Recupera o conteúdo do campo.  
									//------------------------------------------------------------------- 
	            					cKeyValue 	:= BIXKeyUnified( cAlias, cFieldname, cTable, aUnifier[2], aKeys )
	            					
	               				   	//-------------------------------------------------------------------
	               				   	// Identifica se deve consolidar.  
                					//------------------------------------------------------------------- 
                					lUnify 		:= .T.	  
            					EndIf       					       					
            				EndIf 
          					
          					//-------------------------------------------------------------------
          					// Identifica se deve montar a chave normal.  
                			//-------------------------------------------------------------------            				
            				If ! ( lUnify )
          						For nKey := 1 to Len( aKeys )
	            					//-------------------------------------------------------------------
	            					// Recupera a filial da tabela no Protheus.  
	            					//------------------------------------------------------------------- 
	            					If ( "_FILIAL" $ aKeys[nKey] )
	            						If ! ( ( cFieldname == cTablename + '_FAMCOM' .And. lFamCom ) .Or. ( cFieldname == cTablename + '_UNITEM' .And. lUnItem ) )
	            							xValue += RTrim( xFilial( aFK[2] ) ) + "|"
	            						EndIf
	            					Else
	            						//-------------------------------------------------------------------
	            						// Recupera o conteúdos dos campos da PK da tabela.  
	            						//-------------------------------------------------------------------
	            						cKeyValue += RTrim( cBIStr( (cAlias)->&( aKeys[nKey] ) ) ) + "|"
	            					EndIf
	            				Next          				
            				EndIf            				
          				Else          				
        	            	//-------------------------------------------------------------------
	            			// Identifica o registro como indefinido.  
	            			//-------------------------------------------------------------------
            				cKeyValue 	:= LK_EMPTY + "|"
            				
          				   	//-------------------------------------------------------------------
                			// Identifica se deve consolidar.  
                			//------------------------------------------------------------------- 
                			lUnify 		:= .T.	  
          				EndIf

          				cValorChave := Trim( Replace( cKeyValue, "|", "" ) )
          				
						// verifica se as CHAVES (cKeyValue) estão VAZIAS, significando que não possue ligação
		  				If (empty(cValorChave) .OR. cValorChave == LK_EMPTY) .And. (cFieldname != cTablename+'_SITCLB' .And. cFieldname != cTablename+'_MOTMOV')
            				xValue := LK_EMPTY + "|"
							lEmpty := .T. 
          				Else
            				xValue += cKeyValue
          				EndIf

						// Verifica se for FORMULA
						If cValorChave == LK_FORM_EMPTY
							xValue := LK_FORM_EMPTY + "|"
							lEmpty := .T. 
						EndIf
         				
						//Tratamento para chave composta com os dois valores indefinidos ou formula
          				If Len(cValorChave) > 1 .AND. ( SubStr(cKeyValue, 1, 1) == LK_EMPTY .OR. SubStr(cKeyValue, 1, 1) == LK_FORM_EMPTY )
          					xValue := BIXCompKeyUnd(cValorChave)
							lEmpty := .T. 
          				EndIf

  						//--------------------------------------------------------------------
  						// Se não for campo da 'Família Comercial / Unid. Medida Item' e estiver configurado para
  						// usar a chave de identificação padrão, cria a chave genérica
  						//--------------------------------------------------------------------
          				If ( ( cFieldname == cTablename + '_FAMCOM' .And. lFamCom ) .Or. ( cFieldname == cTablename + '_UNITEM' .And. lUnItem ) )
            				xValue := StrTran(xValue, "|", "") 
          				Else
            				xValue := BIXBEDoKey( xValue, cTablename, cFieldname, lEmpty, lUnify ) 
          				EndIf
  					//-------------------------------------------------------------------
					// Campos do tipo UK.
					//-------------------------------------------------------------------       			
        			Case ( aFields[nInd, FIELD_SIZE] == 32 .And. cFieldname $ cPrimaryKey )
						aKeys 		:= {}
						cTable		:= ""
						cKey		:= ""
						lUnify 		:= .F.
						
						//-------------------------------------------------------------------
            			// Identifica o tipo de entidade.  
            			//------------------------------------------------------------------- 
      					If ( lDimension )
      					    //-------------------------------------------------------------------
            				// Identifica se deve consolidar.  
            				//------------------------------------------------------------------- 
      						If ( ! Empty( aUnifier ) )
      							//-------------------------------------------------------------------
            					// Recupera a tabela do fluxo principal da dimensão.  
            					//------------------------------------------------------------------- 
      							cTable := BIXMainTable( cTablename )
      						
      						  	//-------------------------------------------------------------------
								// Recupera a chave primária da tabela.  
								//------------------------------------------------------------------- 	
	  							If ( ! Empty( cTable ) .And. ! AllTrim( cTable ) $ "|SX5|BIX|" )
									aKeys := aBIToken( BIXBEX2Unico( cTable ), "+", .F.) 	 								
								EndIf 	

            					//-------------------------------------------------------------------
            					// Verifica se campo processado deve ser consolidado.  
            					//------------------------------------------------------------------- 
                				If ( AllTrim( cFieldname ) == AllTrim( aUnifier[1] ) )	    
                					//-------------------------------------------------------------------
                					// Recupera o conteúdo do campo.  
                					//------------------------------------------------------------------- 
                					xValue 	:= BIXKeyUnified( cAlias, cFieldname, cTable, aUnifier[2], aKeys )	

                				   	//-------------------------------------------------------------------
                				   	// Identifica se deve consolidar.  
                				   	//------------------------------------------------------------------- 
            						lUnify 		:= .T.	 
                				EndIf
      						EndIf
      					Else
	  					    //-------------------------------------------------------------------
							// Recupera a tabela da dimensão relacionada com o atributo.  
							//------------------------------------------------------------------- 
	  						cEntity 	:= BIXMainTable( cTablename, cFieldname, .T. )
	
	  						//-------------------------------------------------------------------
							// Recupera o atributo consolidador para o dimensão.  
							//------------------------------------------------------------------- 
							aUnifier 	:= BIXGetUnifier( cEntity )
	    					
	    					//-------------------------------------------------------------------
	        				// Identifica se deve consolidar.  
	        				//------------------------------------------------------------------- 
	  						If ( ! Empty( aUnifier ) )  
	  						    //-------------------------------------------------------------------
            					// Recupera a tabela do fluxo principal da dimensão.  
            					//------------------------------------------------------------------- 
	  							cTable 	:= BIXMainTable( cEntity )
	  							
	  							//-------------------------------------------------------------------
								// Recupera a chave primária da tabela.  
								//------------------------------------------------------------------- 	
	  							If ( ! Empty( cTable ) .And. ! AllTrim( cTable ) $ "|SX5|BIX|" )
									aKeys := aBIToken( BIXBEX2Unico( cTable ), "+", .F.) 	 								
								EndIf 
								
            					//-------------------------------------------------------------------
								// Recupera o conteúdo do campo.  
								//------------------------------------------------------------------- 
            					xValue 	:= BIXKeyUnified( cAlias, cFieldname, cTable, aUnifier[2], aKeys )	
            					
            					//-------------------------------------------------------------------
                				// Identifica se deve consolidar.  
                				//------------------------------------------------------------------- 
            					lUnify 		:= .T.	           					
	    					EndIf       					
      					EndIf
					
						//-------------------------------------------------------------------
	  					// Recupera o valor normal do atributo.  
	  					//------------------------------------------------------------------- 	
						If ! ( lUnify )
	        				xValue 	:= RTrim( (cAlias)->&( aFields[nInd, FIELD_NAME] ) ) + "|"	
						EndIf

          				xValor := Trim( Replace( xValue, "|", "" ) )

						If ( ( Empty( xValor ) .OR. xValor == LK_EMPTY ) .And. ( cFieldname != cTablename+'_SITCLB' .And. cFieldname != cTablename+'_MOTMOV' ) )
							xValue := LK_EMPTY + "|"
							lEmpty := .T. 
						Else
							//--------------------------------------------------------------------
	          				// Verifica se o campo é baseado na tabela SX5 e adiciona a informação 
	          				// da filial para montagem da chave
				          	//--------------------------------------------------------------------
			          		If ! ( lUnify )
				          		If ( Ascan( aPkOrig, {|x| x[1] == cFieldname .And. x[3] = "SX5"}) > 0 )
									xValue := LTrim( xFilial( "SX5" ) ) + "|" + xValue
								EndIf
							EndIf
         				EndIf

						// Verifica se é FORMULA
						If ( xValor == LK_FORM_EMPTY )
							xValue := LK_FORM_EMPTY + "|"
							lEmpty := .T.
						EndIf

          				//--------------------------------------------------------------------
          				// Se não for campo da 'Moeda Consolidada' e estiver configurado para
          				// usar a chave de identificação padrão, cria a chave genérica
			          	//--------------------------------------------------------------------
			          	If ! lUnify .And. ( cFieldname == cTablename + '_MOEDA' .And. lCMoeda )
			            	xValue := StrTran(xValue, "|", "") 
			          	Else
			            	xValue := BIXBEDoKey( xValue, cTablename, cFieldname, lEmpty, lUnify  ) 
			          	EndIf
					//-------------------------------------------------------------------
					// Campos do tipo data.
					//-------------------------------------------------------------------   
        			Case aFields[nInd, FIELD_TYPE] 	== "D"
		          		xValue := (cAlias)->( &( aFields[nInd, FIELD_NAME] ) )

		          		If ( "_LIVRE" $ aFields[nInd, FIELD_NAME] .And. lIsCustom .And. nIndC > 0 )
		            		xValue := aCustomiz[nIndC, 2] 
		          		EndIf
					//-------------------------------------------------------------------
					// Demais campos.
					//-------------------------------------------------------------------      			
        			OtherWise
          				xValue := (cAlias)->( &( aFields[nInd, FIELD_NAME] ) )  

          				If ( lIsCustom .And. nIndC > 0 )
            				xValue := aCustomiz[nIndC, 2] 
          				EndIf
        		EndCase

				//-------------------------------------------------------------------
				// Monta a lista de campos quando for o primeiro registro.
				//-------------------------------------------------------------------
				If ( nCount == 0 .And. nUndefined == 0 )
					aAdd( aFieldsList, aFields[nInd, FIELD_NAME] ) 
				EndIf
				
				//-------------------------------------------------------------------
				// Lista de valores.
				//-------------------------------------------------------------------
				If ( aFields[nInd, FIELD_TYPE] == "C" ) 
					If aFields[nInd, FIELD_SIZE] != 32 .And. !"_LINPRO" $ aFields[nInd, FIELD_NAME] 
						aAdd( aFieldsValue, "'" + StrTran( iif( Empty( BIXBEClChar(  Rtrim( xValue ) ) ), ' ', BIXBEClChar(  Rtrim( xValue ) ) ) , "'", "''" ) + "'" )						
					Else
						aAdd( aFieldsValue, "'" + StrTran( PadR( BIXBEClChar( xValue ), aFields[nInd, 3] ) , "'", "''" ) + "'" )
					EndIf
				Else
					If ( ValType( xValue ) == "D" )
						aAdd( aFieldsValue, "'" + PadR( DToS( xValue ), aFields[nInd, 3] ) + "'" ) 
					Else
						aAdd( aFieldsValue, cBIStr( xValue ) ) 
					EndIf 
				EndIf	
			Next
	
			//-------------------------------------------------------------------
			// Adiciona o R_E_C_N_O_ a lista de campos 
			//-------------------------------------------------------------------
			If ( nCount == 0 .And. nUndefined == 0 )
        		cFields := cBIConcatWSep( ",", aFieldsList )
      		EndIf	
			
			If ! ( lRejected )
				//-------------------------------------------------------------------
				// Formata os valores para a instrução.
				//-------------------------------------------------------------------
				cValues := cBIConcatWSep( ",", aFieldsValue )		   			
	      	
	  			//-------------------------------------------------------------------
				// Identifica o banco de dados.
				//-------------------------------------------------------------------    	
	      		If ( cDatabase $ "ORACLE" )
		      		//-------------------------------------------------------------------
					// Formata os campos para a instrução em ORACLE.
					//-------------------------------------------------------------------	  
		      		If ( Empty( cInsert ) )	      			      			
		      			cInsert 	:= " INSERT ALL "      			
		      		EndIf	      		
		    			      		
		      		cInsert += " INTO " + cTablename 
		      		cInsert += " (" + cFields + ")"
					cInsert += " VALUES (" + cValues + ")"		       
		      	Else	 
		      		//-------------------------------------------------------------------
					// Formata os campos para a instrução nos demais bancos.
					//-------------------------------------------------------------------     		
		      		If ( Empty( cInsert ) )
			      		cInsert := " INSERT INTO " + cTablename 
			      		cInsert += " (" + cFields + ")"
			      		cInsert += If( lMultInsert, " VALUES (" + cValues + ")",  " SELECT " + cValues  )
			       Else
			       		cInsert += If( lMultInsert, ",(" + cValues + ")",  " UNION ALL SELECT " + cValues )		       
			       EndIf	      				      	      	
		      	EndIf
		      	
		      	//-------------------------------------------------------------------
				// Limita o número de linhas em um mesma instrução.
				//------------------------------------------------------------------- 
				If ( nRow == Iif(lDimension, INSERT_LIMIT_DIM, INSERT_LIMIT_FACT ) )	   
		       		//-------------------------------------------------------------------
					// Inclui Instrução final para executar o INSERT ALL.
					//-------------------------------------------------------------------     	
		       		If (cDatabase $ "ORACLE")
		       			cInsert += " SELECT 1 FROM DUAL" 
		       		EndIf
		       
		      		//--------------------------------------------------------------------
	     			// Mantém a uma instrução SQL de amostra para o log. 
	    	       	//--------------------------------------------------------------------				
	  				If ! ( lLog )
	  					cLogInsert 	:= cInsert
	  					lLog 		:= .T. 
	  				EndIf    		       
		       
		       		//--------------------------------------------------------------------
					// Executa a instrução. 
					//--------------------------------------------------------------------
	      			If ( TCSQLExec( cInsert ) < 0 )
	      				lOk := .F. 
	      				Exit
	      			EndIf 
					
					//--------------------------------------------------------------------
					// Inicia um novo conjunto de intruções. 
					//--------------------------------------------------------------------
	      			cInsert := ""
	      			nRow	:= 0      			
	      		EndIf
	
				//--------------------------------------------------------------------
				// Incrementa o contador de registros e instruções. 
				//--------------------------------------------------------------------
	      		nRow ++
	      		nCount ++
	      	Else
	      		nUndefined ++
      		EndIf
      		
			(cAlias)->( DbSkip())			
		EndDo

		If ( lOk )
			//-------------------------------------------------------------------
			// Inclui as linhas restantes.
			//-------------------------------------------------------------------   	
	      	If ( ! Empty( cInsert ) )   
	      		//-------------------------------------------------------------------
				// Inclui Instrução final para executar o INSERT ALL.
				//-------------------------------------------------------------------    		
	      		If (cDatabase $ "ORACLE")
	      			cInsert += " SELECT 1 FROM DUAL"
	      		EndIf
	      		
	      		//--------------------------------------------------------------------
     			// Mantém a uma instrução SQL de amostra para o log. 
    	       	//--------------------------------------------------------------------				
  				If ! ( lLog )
  					cLogInsert 	:= cInsert
  					lLog 		:= .T. 
  				EndIf  	      		    		
	      		
	 			//--------------------------------------------------------------------
				// Executa a instrução. 
				//--------------------------------------------------------------------     		
	      		lOk := ! ( TCSQLExec( cInsert ) < 0 )
	      	EndIf 
      	EndIf 
      	
		//--------------------------------------------------------------------
		// Dispara a mensagem de erro na inclusão. 
		//--------------------------------------------------------------------   
      	If ! ( lOk )
      		__bixerror:setError( TCSQLError() )
      		BIXSysOut("BIXBEInsert", TCSQLError() )
      		MemoWrite( CriaTrab( , .F. ) + "_" + cTablename + ".log", cInsert )
      	EndIf       	
	END SEQUENCE
	
	//-------------------------------------------------------------------
	// Libera a memória alocada pelo HashMap. 
	//-------------------------------------------------------------------
	oMapFK:Clean()
	
	//-------------------------------------------------------------------
	// Se não tiver conceito não loga as mensagens no console 
	//------------------------------------------------------------------- 
	If ! ( lWithoutConcept )
		//-------------------------------------------------------------------
		// Loga o total de registros incluídos.
		//-------------------------------------------------------------------
	  	BIXSysOut("BIXBEInsert", cBIStr( nCount ) + I18n( STR0041, { cBIStr( ElapTime( cTime, Time() ) ) } ) ) // " registros incluídos em: #1 na Fluig Smart Data")  	
		
		//-------------------------------------------------------------------
		// Loga o total de registros rejeitados.
		//-------------------------------------------------------------------	
	  	BIXSysOut("BIXBEInsert", cBIStr( nUndefined ) + STR0043 ) //" registros rejeitados"	
	EndIf
	  	
  	//-------------------------------------------------------------------
	// Fecha os alias utilizados. 
	//-------------------------------------------------------------------
	If ! ( Select( cAlias ) == 0 )
		(cAlias)->( DbCloseArea() )
	EndIf

	//-------------------------------------------------------------------
	// Verifica se ocorreu erro no processamento. 
	//-------------------------------------------------------------------
	If ( __bixerror:hasError() )
		break
	EndIf

	restArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXKeyUnified
Retorna o valor da chave utlizada para consolidação de registros. 

@param cAlias, caracter, Alias da tabela temporária.
@param cAttribute, caracter, Atributo da dimensão ou FK da fato. 
@param cTable, caracter, Tabela para consolidação.
@param cField, caracter, Campo da tabela para consolidação
@param aKey, array, Lista de índices da tabela. 
@return cValue, Chave utlizada para consolidação de registros. 

@author  Valdiney V GOMES
@since   08/03/2016
/*/
//-------------------------------------------------------------------
Static Function BIXKeyUnified( cAlias, cAttribute, cTable, cField, aKey )
	Local aField		:= {}
	Local cValue		:= ""
	Local cKey 			:= ""
	Local nKey			:= 0
	Local nField		:= 0
	Local lField		:= .T. 
	
	Default aKey		:= {}
	Default cAttribute	:= ""	
	Default cAlias		:= ""
	Default cTable		:= ""
	Default cField		:= ""

    //-------------------------------------------------------------------
	// Recupera os campos para consolidação.  
	//------------------------------------------------------------------- 	
	aField := aBIToken( cField, "+", .F.) 

	For nField := 1 To Len( aField )
		If ( ( cAlias )->( FieldPos( aField[nField] ) ) == 0 )
			lField := .F. 
		EndIf 	
	Next aField 

    //-------------------------------------------------------------------
	// Verifica se o campo consolidador faz parte da chave.  
	//-------------------------------------------------------------------                 					
	If ( lField )
		For nField := 1 To Len( aField )
			cValue += RTrim( (cAlias)->&( aField[nField] ) ) + "|" 
		Next nField
	Else
		If ( ! Empty( cTable ) .And. ! AllTrim( cTable ) $ "|SX5|BIX|" )
			//-------------------------------------------------------------------
			// Altera a conexão para o ERP.  
			//------------------------------------------------------------------- 
			BIXBEUnlinkFSD()
			
			//-------------------------------------------------------------------
			// Seleciona a tabela do fluxo principal da dimensão.  
			//------------------------------------------------------------------- 
			DBSelectArea( cTable ) 				
		
			//-------------------------------------------------------------------
			// Define a ordem de pesquisa.  
			//-------------------------------------------------------------------  
			( cTable )->( DBSetOrder( 1 ) )
				
			//-------------------------------------------------------------------
			// Monta a chave de pesquisa.  
			//------------------------------------------------------------------- 
			For nKey := 1 To Len( aKey ) 
				If ( ! ( cAlias )->( FieldPos( aKey[nKey] ) ) == 0)
				  	If ! ( "_FILIAL" $ aKey[nKey] )
				  		cKey += (cAlias)->&( aKey[nKey] )
					EndIf
				EndIf
			Next nKey 
		
			//-------------------------------------------------------------------
			// Localiza o registro e retorna o valor encontrado.  
			//-------------------------------------------------------------------  			
			If ( ( cTable )->( MSSeek( xFilial( cTable ) + cKey ) ) ) 
				For nField := 1 To Len( aField )
					If ( ! ( cTable )->( FieldPos( aField[nField] ) ) == 0)
						cValue += RTrim( AllTrim( ( cTable )->&( aField[nField] ) ) ) + "|" 
					EndIf 
				Next nField
			Else
				For nKey := 1 to Len( aKey )
					If ! ( "_FILIAL" $ aKey[nKey] )
						cValue += "|"
					EndIf
				Next			
			EndIf
			
			//-------------------------------------------------------------------
			// Altera a conexão para a Fluig Smart Data.  
			//------------------------------------------------------------------- 			
			BIXBELinkFSD()
		Else
			//-------------------------------------------------------------------
			// Recupera o valor original do atributo no temporário.   
			//-------------------------------------------------------------------
			If ( ! ( cAlias )->( FieldPos( cAttribute ) ) == 0)
				cValue := RTrim( (cAlias)->&( cAttribute ) ) + "|"  
			EndIf
		EndIf
	EndIf
Return cValue

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSQLNewVersion
Verifica se a versão do SQL é 2000 ou 2005 para adequar a instrução de 
insert.

@return lRet	Define se está utilizando uma versão atualizada do SQL 
					
@author  Marcia Junko
@version P12
@since   11/08/2015
/*/
//-------------------------------------------------------------------
Static Function BIXSQLNewVersion( )
	Local cQuery 	:= ""
	Local lRet 		:= .T.
	Local cDatabase := TCGetDB()
	Local cRetAlias := GetNextAlias()
	
	If cDatabase $ "MSSQL"
		cQuery := "SELECT @@VERSION VERSION"
	
		dbUseArea(.T., "TOPCONN", TcGenQry( , , cQuery), cRetAlias, .T., .T.)
		
		IF !(cRetAlias)->(Eof())
			If (" 2000" $ (cRetAlias)->VERSION) .Or. (" 2005" $ (cRetAlias)->VERSION)
				lRet := .F.
			EndIf
		EndIf
		(cRetAlias)->(DbCloseArea())
	EndIf
Return lRet
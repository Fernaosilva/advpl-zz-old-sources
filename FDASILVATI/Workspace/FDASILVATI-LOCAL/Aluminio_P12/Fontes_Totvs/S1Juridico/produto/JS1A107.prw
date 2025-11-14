#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A107
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A107()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NUQ" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NUQ" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A107", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A107", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A107", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A107", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA068", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JS1A107" )
Local oStruct := FWFormStruct( 2, "NUQ" )

JurSetAgrp( 'NUQ',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NUQMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA501_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NUQMASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NUQ" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A107", /*Pre-Validacao*/, {|oModel|JS1A107TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUQMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NUQMASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetRelation( "NUQMASTER", { { "NUQ_FILIAL", "XFILIAL('NQC')" }, {"NUQ_CCOMAR","NQ6_COD"},{ "NUQ_CLOC2N", "NQC_COD" } }, NUQ->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NUQMASTER',, 'NUQ' )


Return oModel  

Function JS1A107TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NUQ")
	DbSetOrder(8)

	If DbSeek(xFilial("NUQ")+NUQ->NUQ_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NUQ->NUQ_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
Function ImpNUQ(  cMaster, aCpoMaster  )
Local  oModel, oAux, oStruct
Local  nI        := 0   
Local  nII  	 := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.   
Local  cCnpj	 := ""     
Local  cCodigo   	:= ""    
Local  cCodCliente 	:= ""   
Local  cInestimavel := "" 
Local  cSituacao 	:= ""   
Local  cCancel		:= ""     
Local  cInstancia   := ""    // Qual o numero da Instancia.
Local  cProcesso 	:= ""    // Numero do Processo
Local  cInstAtu     := ""    // se instancia atual       
Local  cTipoAcao    := ""    // Tipo de Ação      
Local  cComarca		:= ""  	// Codigo da Comarca   
Local  cCod2nivel   := ""   // codigo de segundo Nivel
Local  cCod3nivel   := ""   // codigo de terceiro Nivel       
Local  cObs			:= ""   
Local  cMsg			:= "Registro já existen"

cMaster := "NUQ"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A107' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To Len( aCpoMaster )   
		
				lRet    := .T.                   		
				
				If Len(aCpoMaster[nI]) < 171  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NUQ","Faltam campos na linha esta menor 171")
				Endif				
               
 				If lRet                         
 				   
 				   nIII:= 1
 				   
 				   Do While nIII <= 3
 				
						lRet     := .T.    
						lRet1	 := .T. // controle de instancia.
						
						cInstAtu := "2"    // instancia atual =2 Não.

						If nIII == 1
							cInstancia := "1" 
							
							If aCpoMaster[nI][80] == "1"    // se INSTANCIA1 = 1 então ela é atual.    1=Sim;2=Não  - Instância Atual  
								cInstAtu :="1" 
							EndIf
							
							If ALLTRIM(aCpoMaster[nI][19]) ==""           // processo1
								lRet1 := .F.
							Endif   
							
							       
							
						ElseIf nIII == 2
							cInstancia := "2" 	

							If aCpoMaster[nI][81] == "2"    // se INSTANCIA1 = 2 então ela é atual.    1=Sim;2=Não  - Instância Atual  
								cInstAtu :="1" 
							EndIf
																			
							If ALLTRIM(aCpoMaster[nI][20]) ==""           // processo2
								lRet1 := .F.
							Endif          

						Else
							cInstancia := "3" 					

							If aCpoMaster[nI][82] == "3"    // se INSTANCIA1 = 3 então ela é atual.    1=Sim;2=Não  - Instância Atual  
								cInstAtu :="1" 
							EndIf

							If ALLTRIM(aCpoMaster[nI][21]) ==""           // processo3
								lRet1 := .F.
							Endif          
							
						EndIf     



					If lRet .And. lRet1  // Se processo estiver em Branco não gera instância   
					
					
						cCodigo := GetSXENum("NUQ","NUQ_COD")  // contador
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_COD', substr(cCodigo,2,9) ) )  .And. lRet // Novo código contador Da Instância
							lRet    := .F.  
							LogErro(oModel,cCodigo,,aCpoMaster[nI][1])
						EndIf              

						
						If ALLTRIM(aCpoMaster[nI][80]) == "1"
							cProcesso := subSTR(aCpoMaster[nI][19],0,30)      // a instância atual é o PROCESSO1
						ElseIf ALLTRIM(aCpoMaster[nI][81]) == "2" 
							cProcesso := Substr(aCpoMaster[nI][20],0,30)      // a instância atual é o PROCESSO2
						ElseIf ALLTRIM(aCpoMaster[nI][82]) == "3" 
							cProcesso := Substr(aCpoMaster[nI][21],0,30)      // a instância atual é o PROCESSO3
						EndIf


						DbSelectArea( "NSZ" ) 
						DbSetOrder( 15 ) 
		
						If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][1]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
							LogErro(oModel,cProcesso,"NUQ","Processo não encontrado na NSZ " + aCpoMaster[nI][1])
							lRet:=.F.    
						Endif                                                             
	
						
						/// Valida se o registro não será duplicado... não pode encontrar dois NUQ_CAJURI para a mesma instância
						
						dbSelectArea( cMaster )
						dbSetOrder( 2 )   //  Filial + NUQ_CAJURI                         
						
						If DbSeek(xFilial("NUQ")+NSZ->NSZ_COD)  

							While NUQ->(!Eof()) .And. lRet
	
	                            If (NUQ->NUQ_CAJURI == NSZ->NSZ_COD) .And. (NUQ->NUQ_INSTAN == cInstancia)
	       							LogErro(oModel,aCpoMaster[nI][1],"NUQ",cMsg)
									lRet:=.F.  
									Exit
	                            Endif
	
								NUQ->(dbSkip())
							End						
		

						Endif  								
						
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CAJURI', NSZ->NSZ_COD ) )   .And. lRet // Novo código Cód do Assunto Jurídico
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf              
						
								                            
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_INSTAN', ALLTRIM(cInstancia) ) )  .And. lRet // 1=1a Instância;2=2a Instância;3=Tribunal Superior
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf            
                                
								cProcesso := ""
								If nIII == 1	
										cProcesso := subSTR(aCpoMaster[nI][19],0,30)      //  é o PROCESSO1
								ElseIF nIII == 2						
										cProcesso := subSTR(aCpoMaster[nI][20],0,30)      //  é o PROCESSO2								
								ElseIF nIII == 3
										cProcesso := subSTR(aCpoMaster[nI][21],0,30)      //  é o PROCESSO3								
								Endif
																
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_NUMPRO', cProcesso ) )  .And. lRet // PROCESSO
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf            											
							
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_INSATU', cInstAtu ) )  .And. lRet // 1=Sim;2=Não  - Instância Atual  
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1],,cInstAtu)
								EndIf								
                                            
                                If ALLTRIM(aCpoMaster[nI][31]) == ""      // se Natureza juridica estiver em branco deixa como (1) Judicial, é um campo obrigatorio.
                                	cNatJuri := "1"
                                Else
                                	cNatJuri := aCpoMaster[nI][31]                                	
                                Endif            
								                                  
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CNATUR', STRZERO(val(cNatJuri),3) ) )  .And. lRet // Natureza jurídica: Judicial, ADM, extra, Civil
									lRet    := .F.  
									LogErro(oModel,cCodigo,,cNatJuri)
								EndIf				
								
                                If ALLTRIM(aCpoMaster[nI][32]) == ""      // se TIPO DE ACAO estiver em branco deixar (1), campo obrigatorio.
                                	cTipoAcao := "1"
                                Else
                                	cTipoAcao := aCpoMaster[nI][32]                                	
                                Endif            

								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CTIPAC', STRZERO(val(cTipoAcao),3) ) )  .And. lRet //  TIPO DE ACAO 
									lRet    := .F.  
									LogErro(oModel,cCodigo,,cTipoAcao)        
								EndIf
                                
								cComarca := ""
								If ALLTRIM(aCpoMaster[nI][23]) == ""
									cComarca:= ""
								Else
									cComarca := STRZERO(val(Substr(aCpoMaster[nI][23],0,4)),4)								
								EndIf       
								
								If cComarca == ""       /// campo obrigatório , deverá utilizar a padrão.
									cComarca := "9999" 
								Endif	
								
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CCOMAR', cComarca ) )  .And. lRet // Comarca
									lRet    := .F.  
									LogErro(oModel,cCodigo)        
								EndIf

				                		/////////////////// Busca no Tribunal o Código da Comarca----> Localiza o Segundo NIvel com o código origial e retorna o novo código
				                
				   				DbSelectArea( "NQC" ) // tabela de TRIBUNAL e FORO
								DbSetOrder( 7 )       // NQC_FILIAL+NQC_CODWEB
				                
								cCod2nivel := ""
								
								If ALLTRIM(aCpoMaster[nI][24])  <> ""    // Se Código do  FORO  for diferente de Branco, buscar o FORO na tabela NQC
									cCod2nivel := ALLTRIM(aCpoMaster[nI][24])  
								Else                                            // localiza o Tribunal 
									If ALLTRIM(aCpoMaster[nI][26]) <> ""  
										cCod2nivel := ALLTRIM(aCpoMaster[nI][26])  // Tribunal2
									Else
										cCod2nivel := ALLTRIM(aCpoMaster[nI][28])  // Tribunal3 																		
									Endif
								Endif  
								
								If ALLTRIM(cCod2nivel) == ""
									cCod2nivel := "W99999"
								Endif

								If !DbSeek(xFilial("NQC")+cCod2nivel) // Localiza na table NQC de segundo nivel o codigo do tribunal origem 
									cMsg:="Não localizado o registro do 2º nivel"
									LogErro(oModel,cCod2nivel,,cMsg)
									lRet:=.F.    
								Endif  								
								
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CLOC2N', NQC->NQC_COD ) ) .And. lRet // Cód Localização 2o Nivel "NQC"
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1],,cCod2nivel)        
								EndIf
								
				                		///////////////////  Localiza o Terceiro NIvel com o código origial e retorna o novo código
				                
				   				DbSelectArea( "NQE" ) // tabela de TRIBUNAL e FORO
								DbSetOrder( 5 )       // NQE_CCOMAR + NQE_CODWEB
				                
								cCod3nivel := ""
								If ALLTRIM(aCpoMaster[nI][25])  <> ""    // Se Código do  COD_VARA   for diferente de Branco, buscar o COD_VARA  na tabela NQE
									cCod3nivel := "V"+ALLTRIM(aCpoMaster[nI][25])  
								Else                                            // localiza a CAMARA 
									If ALLTRIM(aCpoMaster[nI][27]) <> ""  
										cCod3nivel := ALLTRIM(aCpoMaster[nI][27])  // Camara2
									Else
										cCod3nivel := ALLTRIM(aCpoMaster[nI][29])  // Camara3 																		
									Endif
								Endif

								If !DbSeek(xFilial("NQE")+cComarca+NQC->NQC_COD+cCod3nivel)  
							//		LogErro(oModel,cCod3nivel,"Nivel 3")
							//		lRet:=.F.    
								Endif  								
								
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_CLOC3N', ALLTRIM(NQE->NQE_COD)  ) ) .And. lRet // Cód Localização 3o Nivel "NQe"
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])        
								EndIf


								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_EXECUC', "2" ) ) .And. lRet // Execução    ,  2= nao
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])        
								EndIf                                
                                                   
															
								If nIII == 1	   /// Data de distribuição é apenas para primeira instancia.       
									If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NUQ_DTDIST', CtoD(aCpoMaster[nI][44]) ) ) .And. lRet // Execução    ,  2= nao
										lRet    := .F.  
										LogErro(oModel,aCpoMaster[nI][1])        
									EndIf                        
								Endif						
				
								If lRet
									If ( lRet := oModel:VldData() ) 
											lRet := oModel:CommitData() 
									else
											LogErro(oModel,aCpoMaster[nI][1])
									EndIf
								EndIf	   
								
				   				If !lRet 
									ApagaTabelaNUQ()
									lRet    := .F.
									Exit		
								Endif								
								
											
							
						EndIf	
							        
						nIII++
						
				      EndDo
				      
				      
				Endif		
			
			IF !lRet
				Exit
			Endif  
				
		Next nI    
		
	EndIf
EndIf     



// Apaga numeração de sequência para assumir a nova numeração
	//Numero inicial
	DbSelectArea("SXF")
	DbGoTop()
	While !Eof()
		If XF_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()
	End
	
	//Proximo numero
	DbSelectArea("SXE")
	DbGoTop()
	While !Eof()
		If XE_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()	
	End
	
oModel:DeActivate()
Return lRet
                                                   

//-------------------------------------------------
// Gera Log de erro.
Static Function LogErro(oModel,cCodigo, cTabela , cMsg)  

		Default cTabela := ""  
		Default cMsg	:= ""

		
		aErro   := oModel:GetErrorMessage()
		//fazer a gravação do erro no arquivo de log
		//criar estrutura para gerar um arquivo (DBF) de log.   
		AutoGrLog( "Código do registro         :" + ' [' + AllToChar( cCodigo  ) + ']' )
		AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] + cTabela  ) + ']' )
		AutoGrLog( "Id do campo de origem:     " + ' [' + AllToChar( aErro[2]  ) + ']' )
		AutoGrLog( "Id do formulário de erro:  " + ' [' + AllToChar( aErro[3]  ) + ']' )
		AutoGrLog( "Id do campo de erro:       " + ' [' + AllToChar( aErro[4]  ) + ']' )
		AutoGrLog( "Id do erro:                " + ' [' + AllToChar( aErro[5]  ) + ']' )
		AutoGrLog( "Mensagem do erro:          " + ' [' + AllToChar( aErro[6] + cMsg  ) + ']' )
		AutoGrLog( "Mensagem da solução:       " + ' [' + AllToChar( aErro[7]  ) + ']' )
		AutoGrLog( "Valor atribuido:           " + ' [' + AllToChar( aErro[8]  ) + ']' )
		AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )

ApagaTabelaNUQ()

Return

//-------------------------------------------------
Static Function ApagaTabelaNUQ 

	DbSelectArea( "NUQ" ) 
	DbSetOrder( 1 )      
	DbGoTop("NUQ")      
	
		
	DO While NUQ->(!EOF()) 
		RecLock("NUQ",.F.) // Define que será realizada uma alteração no registro posicionado
	   NUQ->(DbDelete()) // Efetua a exclusão lógica do registro posicionado.
		NUQ->(MsUnLock()) // Confirma e finaliza a operação
		NUQ->(DbSkip())
	EndDo 
Return     

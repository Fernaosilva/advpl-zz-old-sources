#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A105
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A105()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NSZ" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NSZ" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A105", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A105", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A105", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A105", 0, 5, 0, NIL } ) // "Excluir"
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
Local oModel  := FWLoadModel( "JS1A105" )
Local oStruct := FWFormStruct( 2, "NSZ" )

JurSetAgrp( 'NSZ',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NSZMASTER"  )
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

@obs NSZMASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NSZ" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A105", /*Pre-Validacao*/, {|oModel|JS1A105TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NSZMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NSZMASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetRelation( "NSZMASTER", { { "NSZ_FILIAL", "XFILIAL('NQC')" }, {"NSZ_CCOMAR","NQ6_COD"},{ "NSZ_CLOC2N", "NQC_COD" } }, NSZ->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NSZMASTER',, 'NSZ' )


Return oModel  

Function JS1A105TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(8)

	If DbSeek(xFilial("NSZ")+NSZ->NSZ_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NSZ->NSZ_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
Function ImpNSZ(  cMaster, aCpoMaster  )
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
Local  cObs			:= ""    
Local  cCodPart		:= ""                                         
Local  cProcesso    := ""
Local  cMsg			:= "Registro já existente""
Local  cTombo		:= ""                               
Local  cObjeto		:= ""          
Local 	cArea		:= ""

cMaster := "NSZ"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A105' )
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
				cCodigo := GetSXENum("NSZ","NSZ_COD")  // contador
				
  				If Len(aCpoMaster[nI]) < 178  // numero de colunas do TXT
  					lRet    := .F. 
  					LogErro(oModel,aCpoMaster[nI][1],"NSZ","Colunas menor que 178 ")
				Endif				

				cProcesso:= ""
								
 				If lRet
					If Alltrim(aCpoMaster[nI][80]) == "1"
						cProcesso := subSTR(aCpoMaster[nI][19],0,30)      // a instância atual é o PROCESSO1
					ElseIf Alltrim(aCpoMaster[nI][81]) $ "1|2" 
						cProcesso := Substr(aCpoMaster[nI][20],0,30)      // a instância atual é o PROCESSO2
					ElseIf Alltrim(aCpoMaster[nI][82]) $ "1|3" 
						cProcesso := Substr(aCpoMaster[nI][21],0,30)      // a instância atual é o PROCESSO3
					EndIf
					
					If Empty(cProcesso)
					   lRet:=.F.
					   	cProcesso:=STRZERO(val(aCpoMaster[nI][1]),10)  
					   	LogErro(oModel,aCpoMaster[nI][1], "NSZ" , "Numero do processo não informado.")
					Endif   	

					DbSelectArea( "NSZ" ) 
					DbSetOrder( 15 ) 
	
					If DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][1]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
						LogErro(oModel,aCpoMaster[nI][1], "NSZ" , cMsg + " Processo ->" + STRZERO(VAL(aCpoMaster[nI][1]),10))
						lRet:=.F.    
					Endif                                                             
						
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_COD', cCodigo ) )  .And. lRet // Novo código contador para o Código Assunto Jurídico .
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1])
							EndIf     
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_TIPOAS', "01" ) )  .And. lRet // Código do tipo de assunto. *****(não é para ser FIXO 01))
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1])
							EndIf     
							
							cCodCliente :=""           
							                                                  
							If ALLTRIM(aCpoMaster[nI][9]) == "S"  // Se AUTOR_CLIENTE igual a "S" o cliente é o autor AUTOR_CO_EMPRESA 
								cCodCliente := STRZERO(val(SUBSTR(aCpoMaster[nI][11],0,6)),6)
							ElseIf ALLTRIM(aCpoMaster[nI][12]) == "S"   // diferente de "S", o Cliente é o Réu: REU_CO_EMPRESA 
								cCodCliente := STRZERO(val(SUBSTR(aCpoMaster[nI][14],0,6)),6)
							EndIf      
							
							If Empty(cCodCliente) .Or. cCodCliente=="000000"
								cCodCliente := "999999"
							Endif
								
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CCLIEN', cCodCliente ) ) .And. lRet // Código do cliente
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1],,cCodCliente)
							EndIf     
							
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_LCLIEN', "01" ) ) .And. lRet// LOJA
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1])
							EndIf     
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_NUMPRO', cProcesso ) ) .And. lRet // Número do Processo *** ver com o DENIS porque existe PROCESSO1, PROC2, PROC3
								lRet    := .F.                                                                                   // O tamanho do campo é 85 no WEB
								LogErro(oModel,aCpoMaster[nI][1])
							EndIf                                                 

							If ALLTRIM(aCpoMaster[nI][7]) == ""
								cEscritorio := ""
								Else
								cEscritorio := STRZERO(val(SUBSTR(aCpoMaster[nI][7],0,5)),5)
							Endif							
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CESCRI', cEscritorio ) ).And. lRet  // Código do escritório NS7
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1],,cEscritorio)
							EndIf  
                            
							cArea := ""
							If ALLTRIM(aCpoMaster[nI][153]) == ""
								cArea := "00001"
							Else 
								
								If ALLTRIM(aCpoMaster[nI][153]) == "CIV"
									cArea := "00001"								
								ElseIF ALLTRIM(aCpoMaster[nI][153]) == "TRAB"
									cArea := "00002"																
								ElseIf ALLTRIM(aCpoMaster[nI][153]) == "TRIB"
									cArea := "00003"																
								Endif

								IF cArea == ""
									cArea := "00001"
								EndIf								
						
							Endif							
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CAREAJ', cArea ) ) .And. lRet //Código área jurídica NRB *** (Atenção: não é fixo)
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1],,cArea)
							EndIf              
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DETALH', aCpoMaster[nI][108] ) ) .And. lRet // Descricao do OBJETO
  								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1])
	  						EndIf  
							
							cCodPart :=""
							If ALLTRIM(aCpoMaster[nI][4]) <> ""     /// codigo do Socio
								
								cCodPart :=""
								dbSelectArea( "RD0" )
								dbSetOrder( 1 )       
								DbGoTop("RD0")
		
								DO While RD0->(!EOF()) 
									If ALLTRIM(RD0->RD0_USRNAM) == ALLTRIM(aCpoMaster[nI][4])     
									   cCodPart := STRZERO(VAL(SUBSTR(RD0->RD0_CODIGO,0,6)),6)
									   Exit
									Endif
									RD0->(DbSkip())
								End
							Else
								cCodPart :=""
							Endif							

							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CPART1', cCodPart ) ) .And. lRet  //Cód Sócio RD0 (ENVOLVIDOS) *** (Atenção: não é fixo)
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1],,aCpoMaster[nI][4])
							EndIf  
	
							           
	
							cCodPart :=""
							           
							If aCpoMaster[nI][5] <>""     /// Cód advogado responsável
								dbSelectArea( "RD0" )
								dbSetOrder( 1 )
								DbGoTop()
								DO While RD0->(!EOF())
								   
									If ALLTRIM(RD0->RD0_USRNAM) == ALLTRIM(aCpoMaster[nI][5])     
									   cCodPart := RD0->RD0_CODIGO
									   Exit
									Endif
									RD0->(DbSkip())
								End
							Else
								cCodPart :=""
							Endif							
	
							If !Empty(cCodPart)
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CPART2', 	STRZERO(VAL(SUBSTR(cCodPart,0,6)),6) ) ) .And. lRet  //Cód advogado responsável RD0 (ENVOLVIDOS) *** (Atenção: não é fixo)
									lRet    := .F.  
									LogErro(oModel,cCodigo)                                                                                                                                                                   
								EndIf
							EndIf          
	
	
							If aCpoMaster[nI][6] <>""     /// Cód estagiário responsável
								dbSelectArea( "RD0" )
								dbSetOrder( 1 )
		                        DbGoTop()
								DO While RD0->(!EOF())
								   
									If ALLTRIM(RD0->RD0_USRNAM) == ALLTRIM(aCpoMaster[nI][6])     
									   cCodPart := RD0->RD0_CODIGO
									   Exit
									Endif
									RD0->(DbSkip())
								End
							Else
								cCodPart :=""
							Endif							
	
	                     	If !Empty(cCodPart)
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CPART3', 	STRZERO(VAL(SUBSTR(cCodPart,0,6)),6) ) )  .And. lRet  //Cód estagiário responsável RD0 (ENVOLVIDOS) *** (Atenção: não é fixo)
									lRet    := .F.  
									LogErro(oModel,cCodigo)
								EndIf            
	                        EndIf
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DTENTR', CTOD(aCpoMaster[nI][43]) ) ).And. lRet  // Data de Entrada  
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 						
	
							// Valida se o RITO esta informado.	   
							If ALLTRIM(aCpoMaster[nI][34]) == "" 
								cRITO := ""
							Else
								cRITO := STRZERO(val(aCpoMaster[nI][34]),3)
							Endif
												
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CRITO', cRITO ) ).And. lRet  // Código do Rito NQO    
								lRet    := .F.  
								LogErro(oModel,cCodigo)							
							EndIf 

							
							// Valida se o Objeto esta informado.		  

							If ALLTRIM(aCpoMaster[nI][36]) == ""   
								cObjeto := ""
								Else
 								cObjeto := STRZERO(val(SUBSTR(aCpoMaster[nI][36],0,3)),3)
							Endif
																	
							If Empty(POSICIONE("NQ4",1,xFilial("NQ4")+cObjeto,"NQ4_COD"))
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_COBJET', cObjeto) ) .And. lRet  // Código do Objeto NQ4                                                          
									lRet    := .F.  
									LogErro(oModel,cCodigo,,cObjeto)
								EndIf                
                            Else 
                            	If !( lAux := oModel:LoadValue( cMaster + 'MASTER', 'NSZ_COBJET', cObjeto) ) .And. lRet  // Código do Objeto NQ4                                                          
									lRet    := .F.  
									LogErro(oModel,cCodigo,,cObjeto)
                            	Endif
                            Endif
	                        
							// Valida se o TOMBO esta informado
							If ALLTRIM(aCpoMaster[nI][56]) == ""   
								cTombo := ""
								Else
 								cTombo := SUBSTR(aCpoMaster[nI][56],0,100)
							Endif

							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_TOMBO', cTombo  ) ) .And. lRet  // Tombo                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 					   
							
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_PASTA', aCpoMaster[nI][67] ) ) .And. lRet  // Pasta                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 						
	
							If aCpoMaster[nI][64] == "S"												
							   	cInestimavel := "1" 
							Else
								cInestimavel := "2" 
							Endif   
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VLINES', cInestimavel ) ) .And. lRet // Valor Inestimável                                                            
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf		   
							
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DTCAUS', CTOD(aCpoMaster[nI][41]) ) ) .And. lRet  // Data do Valor Da Causa                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 					
								
							nVlCaus:=aCpoMaster[nI][39]
						   //	nvlCaus := strtran(nvlCaus, ".", "")
							nvlCaus := strtran(nvlCaus, ",", ".")
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VLCAUS',Val(nVlCaus)  ) ) .And. lRet  // Valor da Causa                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 					
	 
							nVaCaus:=aCpoMaster[nI][84]
//							nvaCaus := strtran(nvaCaus, ".", "")
							nvaCaus := strtran(nvaCaus, ",", ".")
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VACAUS', Val(nVaCaus) ) ) .And. lRet  // Valor da causa atualizado                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf 					
							
							If cInestimavel == "2"		
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DTENVO', CTOD(aCpoMaster[nI][42]) ) ) .And. lRet  // Data do Valor Envolvido                                                          
									lRet    := .F.  
									LogErro(oModel,cCodigo)
								EndIf 											 
							
	
								nvlEnvo:=aCpoMaster[nI][40]
//								nvlEnvo := strtran(nvlEnvo, ".", "")
								nvlEnvo := strtran(nvlEnvo, ",", ".")
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VLENVO', Val(nvlEnvo) ) ) .And. lRet  // Valor Envolvido                                                          
									lRet    := .F.  
									LogErro(oModel,cCodigo)
								EndIf	
	
							Endif	
							
							
							nvaEnvo:=aCpoMaster[nI][87]
//							nvaEnvo := strtran(nvaEnvo, ".", "")
							nvaEnvo := strtran(nvaEnvo, ",", ".")
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VAENVO', Val(nvaEnvo) ) ) .And. lRet  // Valor envolvido atualizado                                                          
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf						   
							
						                    
	
							//If aCpoMaster[nI][45] == "" // se DATA de encerramento estiver em branco o processo está em "ANDAMENTO"												
							If Empty(aCpoMaster[nI][45])// == "" // se DATA de encerramento estiver em branco o processo está em "ANDAMENTO"												
							   	cSituacao := "1"   // em andamento
							Else
								cSituacao := "2"   // Encerrado
							Endif                                 
							
							If cSituacao == "2" //Caso o processo esteja encerrado traz o Detalhamento e o Valor final da causa
								//Detalhamento
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DETENC', aCpoMaster[nI][108] ) ) .And. lRet
									lRet    := .F.  
									LogErro(oModel,cCodigo)
								EndIf
								//Valor
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VLFINA', Val(aCpoMaster[nI][39]) ) ) .And. lRet
									lRet    := .F.  
									LogErro(oModel,cCodigo)
								EndIf
							EndIf
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_SITUAC', cSituacao ) ) .And. lRet // Situação                                                            
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf						
	
							If aCpoMaster[nI][123] == "S" // se "SIM" será UM, se Não é Dois		 //  Cancelado  										
							   	cCancel := "1"   // sim
							Else
								cCancel := "2"   // Nao
							Endif   
																			
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CANCEL', cCancel ) ) .And. lRet // Cancelado                                                              
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf  
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DTENCE', CTOD(aCpoMaster[nI][45]) ) ) .And. lRet // Data de Encerramento                                                               
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf												
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_PERENC', val(aCpoMaster[nI][76]) ) ) .And. lRet // % Encerramento                                                                
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf												
	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_DTHIST', CTOD(aCpoMaster[nI][140]) ) ) .And. lRet // % Data do Valor
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf                  

							cProg := ""
							If ALLTRIM(aCpoMaster[nI][143]) == "" 
								cProg := ""
							Else
								cProg := STRZERO(val(aCpoMaster[nI][143]),2) //// correto 2
							Endif

							// Valida se exist codigo do prognostico

							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CPRHIS', cProg ) ) .And. lRet  // Cód Prognóstico Vlr Hist - F2  
								lRet    := .F.  
								LogErro(oModel,cCodigo,,cProg)
							EndIf                       

		
							
							nVlHist:=aCpoMaster[nI][142]
//							nVlHist := strtran(nVlHist, ".", "")
							nVlHist := strtran(nVlHist, ",", ".")
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_VLHIST', val(nVlHist) ) ) .And. lRet // Valor Histórico                                                                  
								lRet    := .F.  
								LogErro(oModel,cCodigo,,aCpoMaster[nI][142])
							EndIf    
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_CODWEB', STRZERO(val(aCpoMaster[nI][1]),10)  ) ) .And. lRet // histórico do CODIGO INTERNO DO JURIDICOWEB
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf                  
							
							cObs := " Acordo ->" + aCpoMaster[nI][176] + " Setor -> " + aCpoMaster[nI][2] + " Motivo -> " + aCpoMaster[nI][107] + " Objeto -> " + aCpoMaster[nI][108] + " Processo Antigo ->" + aCpoMaster[nI][178] + "  Advogado Resp. ->" + aCpoMaster[nI][5] + " Estagiario ->" + aCpoMaster[nI][6]
							cObs1 := aCpoMaster[nI][109]      //  Observacao 1 instancia
							If !Empty(cObs1)
								cObs += Chr(13)+Chr(10)
								cObs +="Observação 1ª Inst.: "+cObs1
							Endif	
							cObs2 := aCpoMaster[nI][110]      //  Observacao 2 instancia
							If !Empty(cObs2)
								cObs += Chr(13)+Chr(10)
								cObs +="Observação 2ª Inst.: "+cObs2
							Endif	
							cObs3 := aCpoMaster[nI][111]      //  Observacao 3 instancia
							If !Empty(cObs3)
								cObs += Chr(13)+Chr(10)
								cObs +="Observação 3ª Inst.: "+cObs3
							Endif	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NSZ_OBSERV', cObs ) ) .And. lRet // Valor Histórico                                                                  
								lRet    := .F.  
								LogErro(oModel,cCodigo)
							EndIf                  	                                      
							
							
	
							If lRet
								If ( lRet := oModel:VldData() ) 
									lRet := oModel:CommitData()          
									If lRet
										JA095NCaso()	  // Gerar a tabela NVE							
									Endif 
								Else
										LogErro(oModel,aCpoMaster[nI][1],,"Valida Model.")   
								EndIf  
							EndIf	

				Endif		
		  	
				If !lRet 
					ApagaTabelaNSZ()
					lRet    := .F.
					Exit		
				Endif							
	        
		Next         
		
	EndIf
	
EndIf     

ApagaSeq()	

oModel:DeActivate()
Return lRet



//------------------------------------------------------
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
		
		
			
Return

//---------------------------------------------------
Static Function ApagaTabelaNSZ 

	DbSelectArea( "NSZ" ) 
	DbSetOrder( 15 )      
	DbGoTop("NSZ")      
	
		
	DO While NSZ->(!EOF()) 
		RecLock("NSZ",.F.) // Define que será realizada uma alteração no registro posicionado
		NSZ->(DbDelete()) // Efetua a exclusão lógica do registro posicionado.
		NSZ->(MsUnLock()) // Confirma e finaliza a operação
		NSZ->(DbSkip())
	End


	DbSelectArea( "NVE" ) 
	DbSetOrder( 1 )      
	DbGoTop("NVE")      
	
		
	DO While NVE->(!EOF()) 
		RecLock("NVE",.F.) // Define que será realizada uma alteração no registro posicionado
		NVE->(DbDelete()) // Efetua a exclusão lógica do registro posicionado.
		NVE->(MsUnLock()) // Confirma e finaliza a operação
		NVE->(DbSkip())
	End 
	
Return               

//---------------------------------------------------                    
Static Function ApagaSeq

// Apaga numeração de sequência para assumir a nova numeração

	//Numero inicial
	DbSelectArea("SXF")
	DbGoTop()
	While !Eof()
		If XF_ALIAS == "NSZ"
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
		If XE_ALIAS == "NSZ"
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()	
	End
Return
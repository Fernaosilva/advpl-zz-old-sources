#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A106
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A106()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT9" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NT9" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A106", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A106", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A106", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A106", 0, 5, 0, NIL } ) // "Excluir"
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
Local oModel  := FWLoadModel( "JS1A106" )
Local oStruct := FWFormStruct( 2, "NT9" )

JurSetAgrp( 'NT9',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JS1A106_VIEW", oStruct, "NT9MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JS1A106_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NT9MASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NT9" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A106", /*Pre-Validacao*/, {|oModel|JS1A106TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NT9MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NT9MASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetRelation( "NT9MASTER", { { "NT9_FILIAL", "XFILIAL('NQC')" }, {"NT9_CCOMAR","NQ6_COD"},{ "NT9_CLOC2N", "NQC_COD" } }, NT9->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NT9MASTER',, 'NT9' )
JurSetRules( oModel, 'NQZMASTER',, 'NQZ' )


Return oModel  

Function JS1A106TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NT9")
	DbSetOrder(8)

	If DbSeek(xFilial("NT9")+NT9->NT9_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NT9->NT9_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
Function ImpNT9(  cMaster, aCpoMaster  )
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

Local  cProcesso 	:= ""    // Numero do Processo
Local  cInstAtu     := ""    // se instancia atual       

Local  cPolo		:= ""  
Local  cCliente		:= ""    
Local  cCodCliente  := ""  
Local  cNomeCli		:= ""        
Local  cTipoEnvolvido:= ""       
Local  cMsg			:= "Registro já existente""

cMaster := "NT9"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A106' )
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
					LogErro(oModel,aCpoMaster[nI][1],"NT9","Colunas menor que 171")
				Endif				
               
 				If lRet                         
 				   
 				   nIII:= 1
 				   
 				   If Empty(aCpoMaster[nI][15])
 				      nEnv:=2
 				   Else      
 				      nEnv:=3
 				   Endif   
 				   
 				   Do While nIII <= nEnv//dois envolvidos principais (AUTOR e RéU)	ou TRES envolvidos principais (AUTOR e RéU E TERCEIRO INTERESSADO)
 				   
						lRet     	:= .T. 
						cCliente	:= ""
						cCodCliente := ""
						cNomeCli	:= "" 
						cTipoEnvolvido := ""

						If nIII == 1
						 	cPolo := "1"                       //  1=Polo Ativo;2=Polo Passivo  
						 	If ALLTRIM(aCpoMaster[nI][9]) == "S"        // AUTOR_CLIENTE
						 	   cCliente := "1"         
						 	   cCodCliente 	:= Substr(aCpoMaster[nI][11],0,6)    //Se for cliente grava o Codigo - AUTOR_CO_EMPRESA - no web é Numero de 10
						 	   Else
						 	   cCliente 	:= "2"  
						 	   cNomeCli		:= Substr(aCpoMaster[nI][10],0,99)	// se não for cliente grava o NOME.
						 	Endif   
							
							cTipoEnvolvido 	:= Substr(aCpoMaster[nI][164],0,2)	// Tipo de envolvido do polo Ativo  POLO_ATIVO_TIPOENV 
							
							If ALLTRIM(aCpoMaster[nI][164]) == ""      // se tipo de envolvido em branco será  6= AUTOR - NO FIRST É CAMPO OBRIGATORIO
	   							cTipoEnvolvido := "6"
							Endif
							
						ElseIf nIII == 2
						 	cPolo := "2"                       //  1=Polo Ativo;2=Polo Passivo     

						 	If ALLTRIM(aCpoMaster[nI][12]) == "S"        // REU_CLIENTE
						 	   cCliente := "1"                                                      
   						 	   cCodCliente := Substr(aCpoMaster[nI][14],0,6)    //Se for cliente grava o Codigo - REU_CO_EMPRESA - no web é Numero de 10
						 	   Else
						 	   cCliente := "2"                                                                     
						 	   cNomeCli		:= Substr(aCpoMaster[nI][13],0,99)	// se não for cliente grava o NOME.						 	   
						 	Endif   
							cTipoEnvolvido 	:= Substr(aCpoMaster[nI][165],0,2)	// Tipo de envolvido do polo Passivo  POLO_PASSIVO_TIPOENV 						 	

							If ALLTRIM(aCpoMaster[nI][165]) == ""      // se tipo de envolvido em branco será  20= REU- NO FIRST É CAMPO OBRIGATORIO
	   							cTipoEnvolvido := "20"
							Endif
						
						ElseIf nIII == 3
						 	cPolo := "3"                       //  Terceiro interessado

						 	If ALLTRIM(aCpoMaster[nI][15]) == "S"        // REU_CLIENTE
						 	   cCliente := "1"                                                      
   						 	   cCodCliente := Substr(aCpoMaster[nI][17],0,6)    //Se for cliente grava o Codigo - REU_CO_EMPRESA - no web é Numero de 10
						 	   Else
						 	   cCliente := "2"                                                                     
						 	   cNomeCli		:= Substr(aCpoMaster[nI][16],0,99)	// se não for cliente grava o NOME.						 	   
						 	Endif   
							cTipoEnvolvido := "21"
							
							
						EndIf     
						

						If aCpoMaster[nI][80] == "1"
							cProcesso := subSTR(aCpoMaster[nI][19],0,30)      // a instância atual é o PROCESSO1
						ElseIf aCpoMaster[nI][81] == "2" 
							cProcesso := Substr(aCpoMaster[nI][20],0,30)      // a instância atual é o PROCESSO2
						ElseIf aCpoMaster[nI][82] == "3 
							cProcesso := Substr(aCpoMaster[nI][21],0,30)      // a instância atual é o PROCESSO3
						EndIf
						                  
						DbSelectArea( "NSZ" ) 
						DbSetOrder( 15 ) 
		
						If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][1]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
							LogErro(oModel,cProcesso,"NT9","Processo não encontrado na NSZ " + aCpoMaster[nI][1])
							lRet:=.F.    
						Endif                                                             
	

						
						/// Valida se o registro não será duplicado.
						
						dbSelectArea( cMaster )
						dbSetOrder( 3 )   //  Filial + NT9_CAJURI + NT9_TIPOEN  (numero interno do processo + POLO
						
						If DbSeek(xFilial("NT9")+NSZ->NSZ_COD+ALLTRIM(cPolo))    /// se encontrar o registro não poderá duplicar
							LogErro(oModel,aCpoMaster[nI][1],"NT9", cMsg)
							lRet:=.F.    
						Endif  								
						
						If lRet  // Se processo estiver em Branco não gera instância   
						
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_CAJURI', NSZ->NSZ_COD ) ) .And. lRet // Novo código Cód do Assunto Jurídico
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf              
						
								cCodigo := GetSXENum("NT9","NT9_COD")  // contador
		 				
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_COD', cCodigo ) ) .And. lRet // Novo código contador dos envolvidos.
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf              
								                            
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_TIPOEN', ALLTRIM(cPolo) ) )  .And. lRet // 1=Polo Ativo;2=Polo;3=terceiro interessado 
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf            

								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_TIPOCL', ALLTRIM(cCliente) ) )  .And. lRet // Cliente? 1=Sim;2=Não
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf 
																								
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_PRINCI', "1" ) )  .And. lRet // Sempre 1=principal polo ATIVO/PASSIVO.
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf   
								
								IF cCliente == "1"   ///

									If !( lAux := oModel:LoadValue( cMaster + 'MASTER', 'NT9_CEMPCL', STRZERO(val(cCodCliente),6) ) )  .And. lRet // Se for cliente grava o código do cliente
										lRet    := .F.  
										LogErro(oModel,aCpoMaster[nI][1])
									Else
										oModel:LoadValue( cMaster + 'MASTER', 'NT9_LOJACL',"01")
										
										oModel:LoadValue( cMaster + 'MASTER', 'NT9_NOME',POSICIONE("SA1",1,XFILIAL("SA1")+STRZERO(val(cCodCliente),6)+"01","A1_NOME") )
										oModel:LoadValue( cMaster + 'MASTER', 'NT9_ENDECL',POSICIONE("SA1",1,XFILIAL("SA1")+STRZERO(val(cCodCliente),6)+"01","A1_END") )
										oModel:LoadValue( cMaster + 'MASTER', 'NT9_EMAICL',SUBSTR(POSICIONE("SA1",1,XFILIAL("SA1")+STRZERO(val(cCodCliente),6)+"01","A1_EMAIL"),1,30) )
										oModel:LoadValue( cMaster + 'MASTER', 'NT9_TELECL',POSICIONE("SA1",1,XFILIAL("SA1")+STRZERO(val(cCodCliente),6)+"01","A1_TEL") )
										
										
									EndIf    
									
									
								Else      /// se não for cliente grava o NOME
									If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_NOME', cNomeCli ) )  .And. lRet 
										lRet    := .F.  
										LogErro(oModel,aCpoMaster[nI][1])
									EndIf   
								Endif

								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_TIPOP', "2" ) )  .And. lRet // Tipo Pessoa : 1=Fisica;2=Juridica
									lRet    := .F.  
									LogErro(oModel,cCodigo,aCpoMaster[nI][1])
								EndIf   

								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_CTPENV', STRZERO(VAL(cTipoEnvolvido),2) ) )  .And. lRet // Tipo Pessoa : 1=Fisica;2=Juridica
									lRet    := .F.  
									LogErro(oModel,cCodigo,aCpoMaster[nI][1])
								EndIf   


								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT9_OBSERV', aCpoMaster[nI][1] ) )  .And. lRet // guarda o número INTERNO do processo do WEB como histórico
									lRet    := .F.  
									LogErro(oModel,aCpoMaster[nI][1])
								EndIf   

				
								If lRet
									If ( lRet := oModel:VldData() ) 
										lRet := oModel:CommitData() 
										else
										LogErro(oModel,aCpoMaster[nI][1])
									EndIf

								EndIf 
								
				   				If !lRet 
							 		ApagaTabelaNT9()
							  		lRet    := .F.
							  		Exit		
					 			Endif								
												
							
						EndIf	
							        
						nIII++
						
				      EndDo
				      
				      
				Endif	 
                
				If !lRet 
					ApagaTabelaNT9()
					lRet    := .F.
					Exit		
	 			Endif	
   	
   				If !lRet 
			  		lRet    := .F.
			  		Exit		
	 			Endif								

		Next
	EndIf
EndIf     

ApagaSeq()

oModel:DeActivate()
Return lRet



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

///---------------------------------------------------------------------

Static Function ApagaTabelaNT9 

Local cQuery := ""

	DbSelectArea( "NT9" ) 
	DbSetOrder(1)      
	DbGoTop("NT9")      
	
		
	DO While NT9->(!EOF()) 
		RecLock("NT9",.F.) // Define que será realizada uma alteração no registro posicionado
		NT9->(DbDelete()) // Efetua a exclusão lógica do registro posicionado.
		NT9->(MsUnLock()) // Confirma e finaliza a operação
		NT9->(DbSkip())
	EndDo 
Return     



// Apaga numeração de sequência para assumir a nova numeração
//----------------------------------------------------------------------------
Static Function ApagaSeq 


	//Numero inicial
	DbSelectArea("SXF")
	DbGoTop()
	While !Eof()
		If XF_ALIAS == "NT9"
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
		If XE_ALIAS == "NT9"
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()	
	End
Return	


#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A110
CoNTAm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A110()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NTA" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NTA" )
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
2 - SimplesmeNTA Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro correNTA
5 - Remove o registro correNTA do Banco de Dados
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A110", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A110", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A110", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A110", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de CoNTAm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JS1A110" )
Local oStruct := FWFormStruct( 2, "NTA" )

JurSetAgrp( 'NTA',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NTAMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA501_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "CoNTAm As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de CoNTAm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NTAMASTER - Dados do CoNTAm As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NTA" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A110", /*Pre-Validacao*/, {|oModel|JS1A110TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NTAMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de CoNTAm As Informacoes Escrit."
oModel:GetModel( "NTAMASTER" ):SetDescription( STR0009 ) // "Dados de CoNTAm As Informacoes Escrit."
//oModel:SetRelation( "NTAMASTER", { { "NTA_FILIAL", "XFILIAL('NQC')" }, {"NTA_CCOMAR","NQ6_COD"},{ "NTA_CLOC2N", "NQC_COD" } }, NTA->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NTAMASTER',, 'NTA' )


Return oModel  

Function JS1A110TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()



RestArea(aArea)
Return lRet

// Respostas Follow-up- DO CLIENTE.
//-------------------------------------------------------------------
Function ImpNTA(  cMaster, aCpoMaster  )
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
Local  cCodigo   := ""    
Local  cCodTribunal	 := ""       
Local  nTipo := ""

cMaster := "NTA"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A110' )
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
							
				If Len(aCpoMaster[nI]) < 15  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NTA", "Colunas menor que 15" )
				Endif				
               
 				If lRet
					cCodigo := STRZERO(val(SUBSTR(aCpoMaster[nI][15],0,10)),10)
				Endif
					
 				If lRet     
 				
						DbSelectArea( "NSZ" ) 
						DbSetOrder( 15 ) 
	
                                               
						If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][9]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
							LogErro(oModel,aCpoMaster[nI][9],"NTA","Processo não encontrado!")
							lRet:=.F.    
						else
				               	cCodInterno     	:= NSZ->NSZ_COD      // novo codigo interno
		                        cProcesso     		:= NSZ->NSZ_NUMPRO   // numero do processo					
						Endif                                                             

                        If lRet
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_CAJURI', cCodInterno ) )  .And. lRet // Código Assunto Juridico
								lRet    := .F.  
								LogErro(oModel,cCodigo,"NTA",cCodInterno)
							EndIf
                	
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_NUMPRO', cProcesso ) )  .And. lRet // Núm Processo
								lRet    := .F.  
								LogErro(oModel,cCodigo,"NTA",cProcesso)
							EndIf
		 				
 				
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_COD', cCodigo ) )  .And. lRet // Código do Follow-up
								lRet    := .F.  
								LogErro(oModel,cCodigo,"NTA",cCodigo)
							EndIf                                                  
						
							nTipo := ""                 				// obrigatorio
							IF ALLTRIM(aCpoMaster[nI][7]) == ""
								nTipo := STRZERO(val(SUBSTR("1",0,2)),5)
							Else
								nTipo := STRZERO(val(SUBSTR(aCpoMaster[nI][7],0,2)),5)
							Endif
						
						
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_CTIPO', nTipo ) )  .And. lRet // Código do Follow-up
								lRet    := .F.  
								LogErro(oModel,cCodigo,,nTipo)
							EndIf                                                  
						
					
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_DTFLWP', CTOD(alltrim(aCpoMaster[nI][1]))   ) )  .And. lRet  //Data do Follow-up
								lRet    := .F.  
								LogErro(oModel,cCodigo,,aCpoMaster[nI][1])
							EndIf                                                  
						
   
   							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_DCASO', SUBSTR(alltrim(aCpoMaster[nI][2]),0,200)    ) )  .And. lRet //Titulo Caso
								lRet    := .F.  
								LogErro(oModel,cCodigo,,aCpoMaster[nI][2])    
						
							EndIf                                                  
						

							nTipo := "001"                 				// obrigatorio
							IF ALLTRIM(aCpoMaster[nI][10]) == "P"
								nTipo := "001"
							ElseiF ALLTRIM(aCpoMaster[nI][10]) == "E"
								nTipo := "002"                       
							ElseiF ALLTRIM(aCpoMaster[nI][10]) == "C"							
								nTipo := "003" 						
							Endif

   
   							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_CRESUL', nTipo  ) )  .And. lRet //Código do Resultado
								lRet    := .F.  
								LogErro(oModel,cCodigo,,nTipo)    
							
							EndIf                                                  
						
							nTipo :=  "  DT_INCLUSAO ==> " + ALLTRIM(aCpoMaster[nI][3]) + "Descricao=>  " + ALLTRIM(aCpoMaster[nI][2]) 
						
	   						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NTA_DESC', nTipo  ) )  .And. lRet //OBSERVACAO
								lRet    := .F.  
								LogErro(oModel,cCodigo,,nTipo)    
							
							EndIf 						
                                                                                                                                                
	                    Endif
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][1],"NTA")
							EndIf
						EndIf	   
				
				Endif	
		   		If !lRet 
					ApagaTabelaNTA()
					lRet    := .F.
					Exit		
				Endif	

		Next
	EndIf
EndIf     

oModel:DeActivate()
Return lRet

/// --------------------------------------------------------------------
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
		AutoGrLog( "Valor aNTArior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )
Return

/// --------------------------------------------------------------------

Static Function ApagaTabelaNTA 

	DbSelectArea( "NTA" ) 
	DbSetOrder( 1 )      
	DbGoTop("NTA")      
	
		
	DO While NTA->(!EOF()) 
		RecLock("NTA",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NTA->(DbSkip())
	EndDo 
Return       

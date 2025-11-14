#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A111
CoNQNm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A111()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQN" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQN" )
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
2 - SimplesmeNQN Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro correNQN
5 - Remove o registro correNQN do Banco de Dados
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A111", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A111", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A111", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A111", 0, 5, 0, NIL } ) // "Excluir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de CoNQNm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JS1A111" )
Local oStruct := FWFormStruct( 2, "NQN" )

JurSetAgrp( 'NQN',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NQNMASTER"  )
oView:CreateHorizoNQNlBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA501_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "CoNQNm As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de CoNQNm As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NQNMASTER - Dados do CoNQNm As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQN" )

//-----------------------------------------
//MoNQN o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A111", /*Pre-Validacao*/, {|oModel|JS1A111TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQNMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de CoNQNm As Informacoes Escrit."
oModel:GetModel( "NQNMASTER" ):SetDescription( STR0009 ) // "Dados de CoNQNm As Informacoes Escrit."
//oModel:SetRelation( "NQNMASTER", { { "NQN_FILIAL", "XFILIAL('NQC')" }, {"NQN_CCOMAR","NQ6_COD"},{ "NQN_CLOC2N", "NQC_COD" } }, NQN->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NQNMASTER',, 'NQN' )


Return oModel  

Function JS1A111TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()



RestArea(aArea)
Return lRet


// Resultado de Follow-up
//-------------------------------------------------------------------
Function ImpNQN(  cMaster, aCpoMaster  )
Local  oModel, oAux, oStruct
Local  nI        := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A111' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To 1 //Len( aCpoMaster )        
		
		
				lRet    := .T.				
				                                          	
			/// INCLUIR 3 REGISTROS PADRÃO - NÃO IMPORTAR DO JURIDICOWEB.
			
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_COD', "001" ) )      ///Cód Resultado Follow-up
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_DESC', "PENDENTE" ) )  // Desc Resultado Follow-up   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    

					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_TIPO', "1" ) )  // 1=Pendente;2=Concluído;3=Cancelado   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                             
					                                                    
                    
					                  
					If lRet
						If ( lRet := oModel:VldData() )   
							lRet := oModel:CommitData() 
							else
							LogErro(oModel,aCpoMaster[nI][1],"NQN")
						EndIf
					EndIf				

			////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_COD', "002" ) )      ///Cód Resultado Follow-up
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_DESC', "CONCLUIDO" ) )  // Desc Resultado Follow-up   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    

					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_TIPO', "2" ) )  // 1=Pendente;2=Concluído;3=Cancelado   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                             
					                                                    
                    
					                  
					If lRet
						If ( lRet := oModel:VldData() )   
							lRet := oModel:CommitData() 
							else
							LogErro(oModel,aCpoMaster[nI][1],"NQN")
						EndIf
					EndIf				
			
			////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_COD', "003" ) )      ///Cód Resultado Follow-up
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_DESC', "CANCELADO" ) )  // Desc Resultado Follow-up   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    

					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQN_TIPO', "3" ) )  // 1=Pendente;2=Concluído;3=Cancelado   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                             
					                                                    
                    
					                  
					If lRet
						If ( lRet := oModel:VldData() )   
							lRet := oModel:CommitData() 
							else
							LogErro(oModel,aCpoMaster[nI][1],"NQN")
						EndIf
					EndIf







		Next
	EndIf
EndIf


oModel:DeActivate()
Return lRet

//-----------------------------------------------------------------------------------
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


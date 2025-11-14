#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A109
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A109()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQS" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQS" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A109", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A109", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A109", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A109", 0, 5, 0, NIL } ) // "Excluir"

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
Local oModel  := FWLoadModel( "JS1A109" )
Local oStruct := FWFormStruct( 2, "NQS" )

JurSetAgrp( 'NQS',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NQSMASTER"  )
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

@obs NQSMASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQS" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A109", /*Pre-Validacao*/, {|oModel|JS1A109TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQSMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NQSMASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetRelation( "NQSMASTER", { { "NQS_FILIAL", "XFILIAL('NQC')" }, {"NQS_CCOMAR","NQ6_COD"},{ "NQS_CLOC2N", "NQC_COD" } }, NQS->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NQSMASTER',, 'NQS' )


Return oModel  

Function JS1A109TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()



RestArea(aArea)
Return lRet

// Tipos de FollowUP
//-------------------------------------------------------------------
Function ImpNQS(  cMaster, aCpoMaster  )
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

cMaster := "NQS"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A109' )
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
				cCodigo := STRZERO(val(SUBSTR(aCpoMaster[nI][1],0,5)),5)
				
				If Len(aCpoMaster[nI]) < 18  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NQS", "Colunas menor que 18" )
				Endif				
               
 				If lRet
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_COD', cCodigo ) ) // Código Tipo Follow-up
							lRet    := .F.  
							LogErro(oModel,cCodigo,,cCodigo)
						EndIf                  

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_DESC', Substr(aCpoMaster[nI][2],0,50) ) ) // 1= Acompanhamento;2=Audiência;3=Julgamento;4=Prazo;5=Outros
							lRet    := .F.  
							LogErro(oModel,cCodigo,,aCpoMaster[nI][2])
						EndIf                                                  
						
						nTipo := ""
						
						If ALLTRIM(aCpoMaster[nI][4]) == "A"
							nTipo := "1"
							
						ElseIF ALLTRIM(aCpoMaster[nI][4]) == "P"
							nTipo := "4"
													
						ElseIF ALLTRIM(aCpoMaster[nI][4]) == "U"
							nTipo := "2"

						ElseIF ALLTRIM(aCpoMaster[nI][4]) == "O"
							nTipo := "5"

						ElseIF ALLTRIM(aCpoMaster[nI][4]) == "J"
							nTipo := "3"
												
						EndIf
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_TIPO', nTipo ) ) // 
							lRet    := .F.  
							LogErro(oModel,cCodigo,,nTipo)
						EndIf      
						

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_SUGERE', '2' ) ) // 1=Sim;2=Não -Sugere Andamento
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf                  
                
						nTipo := ""
						If ALLTRIM(aCpoMaster[nI][8]) == ""
							nTipo := ""
						ELSE
							nTipo := STRZERO(val(SUBSTR(aCpoMaster[nI][1],0,3)), 3 )  						
						ENDIF

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_CSUGES', nTipo) ) // Cód Sugestão Ato  
							lRet    := .F.  
							LogErro(oModel,cCodigo,,nTipo)
						EndIf                  
                                                                                                         

						nTipo := "N"                                           //COMBOBOX#1=Sim;2=Não  
						
						If ALLTRIM(aCpoMaster[nI][11]) == "S"
							nTipo := "1"
							
						ElseIF ALLTRIM(aCpoMaster[nI][11]) == "N"
							nTipo := "2"
													
						Endif

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_HORAM', nTipo  ) ) //Hora Marcada  -COMBOBOX#1=Sim;2=Não  
							lRet    := .F.  
							LogErro(oModel,cCodigo,,nTipo)
						EndIf                  


						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_DURACA', ALLTRIM(SUBSTR(aCpoMaster[nI][17],0,5))     ) ) //Duração Tipo de Follow-up
							lRet    := .F.  
							LogErro(oModel,cCodigo,,aCpoMaster[nI][17])
						EndIf                  

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_DESCR', ALLTRIM(SUBSTR(aCpoMaster[nI][5],0,5))     ) ) //Descrição Abreviada    
							lRet    := .F.  
							LogErro(oModel,cCodigo,,aCpoMaster[nI][5])
						EndIf                  

						nTipo := "2"                                           //COMBOBOX#1=Sim;2=Não  
						
						If ALLTRIM(aCpoMaster[nI][18]) == "S"
							nTipo := "1"
							
						ElseIF ALLTRIM(aCpoMaster[nI][18]) == "N"
							nTipo := "2"
													
						Endif

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_AVALIA', nTipo  ) ) //Descrição Abreviada    
							lRet    := .F.  
							LogErro(oModel,cCodigo,,nTipo)
						EndIf        
						

						nTipo := "2"                                           //COMBOBOX#1=Sim;2=Não  
						
						If ALLTRIM(aCpoMaster[nI][13]) == "S"
							nTipo := "1"
							
						ElseIF ALLTRIM(aCpoMaster[nI][13]) == "N"
							nTipo := "2"
													
						Endif

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_SUGDES', nTipo  ) ) //Sugere Descrição Padrão? -#1=Sim;2=Não
							lRet    := .F.  
							LogErro(oModel,cCodigo,,nTipo)
						EndIf  						          
                                  

			  //			If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQS_DESPAD', ALLTRIM(aCpoMaster[nI][14])  ) ) //Sugere Descrição Padrão? -#1=Sim;2=Não
		//					lRet    := .F.  
		//					LogErro(oModel,cCodigo)
		 //				EndIf  						          


		
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][1],"NQS")
							EndIf
						EndIf	   
				
				Endif	
		   		If !lRet 
					ApagaTabelaNQS()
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
		AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )
Return

/// --------------------------------------------------------------------

Static Function ApagaTabelaNQS 

	DbSelectArea( "NQS" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQS")      
	
		
	DO While NQS->(!EOF()) 
		RecLock("NQS",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQS->(DbSkip())
	EndDo 
Return       

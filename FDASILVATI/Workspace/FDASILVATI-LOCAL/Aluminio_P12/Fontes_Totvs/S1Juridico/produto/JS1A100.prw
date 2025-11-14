#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A100
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A100()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQ6" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQ6" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A100", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A100", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A100", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A100", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JS1A100", 0, 8, 0, NIL } ) // "Imprimir"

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
Local oModel  := FWLoadModel( "JS1A100" )
Local oStruct := FWFormStruct( 2, "NQ6" )

JurSetAgrp( 'NQ6',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JS1A100_VIEW", oStruct, "NQ6MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JS1A100_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NQ6MASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQ6" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A100", /*Pre-Validacao*/, {|oModel|JS1A100TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQ6MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NQ6MASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."

JurSetRules( oModel, 'NQ6MASTER',, 'NQ6' )

Return oModel  

Function JS1A100TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(8)

	If DbSeek(xFilial("NSZ")+NQ6->NQ6_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NQ6->NQ6_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet


// Importa a COMARCA
//-------------------------------------------------------------------
Function ImpNQ6(  cMaster, aCpoMaster  )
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
Local  cUF 		 := ""

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A100' )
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
				
				If Len(aCpoMaster[nI]) < 2  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NQ6","Faltam colunas !!! ")
				Endif  
    
		        If lRet
						// adicionar zeros a esquerda do código
						cCodigo := STRZERO(val(aCpoMaster[nI][1]), 4 )
		
		
						// Valida se já existe
		   				DbSelectArea( cMaster )
						DbSetOrder( 1 )    // NQG_FILIAL+NQG_COD
					
						If DbSeek(xFilial("NQ6")+cCodigo)
							lRet:=.F.    
						Endif                                                     
		
				
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_COD', cCodigo ) ) // código
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_DESC', aCpoMaster[nI][2] ) ) .And. lRet // Descricao
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 
		                
		                // valida se existe a última coluna do TXT (coluna 3) para ADD
		                If Len(aCpoMaster[nI]) == 3       
		                	cUF := aCpoMaster[nI][3]
		                	Else
		                	cUF := "SP"/// é campo obrigatório no first
		                Endif      

	                	If ALLTRIM(cUF) == ""
		                	cUF :="SP"   /// é campo obrigatório no first
	                	Endif

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_UF', cUF ) ) .And. lRet // UF
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf                
		
						If lRet
							If ( lRet := oModel:VldData() )   
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,cCodigo)
							EndIf
						EndIf	  
						
				If !lRet 
						ApagaTabelaNQ6()
						lRet    := .F.
						Exit		
				Endif
									
				Endif		

		Next


				////// grava uma comarca padrao
				If lRet

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_COD', "9999" ) ) // código
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_DESC', "COMARCA PADRAO" ) ) .And. lRet // Descricao
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ6_UF', "SP" ) ) .And. lRet // UF
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf                
		
						If lRet
							If ( lRet := oModel:VldData() )   
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,cCodigo)
							EndIf
						EndIf				
				EndIf				
				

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


//--------------------------------------------------------------------------------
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
Static Function ApagaTabelaNQ6 

	DbSelectArea( "NQ6" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQ6")      
		
	DO While NQ6->(!EOF()) 
		RecLock("NQ6",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQ6->(DbSkip())
	EndDo 
Return
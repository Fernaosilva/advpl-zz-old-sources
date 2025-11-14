#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A101
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A101()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQC" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQC" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A101", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A101", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A101", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A101", 0, 5, 0, NIL } ) // "Excluir"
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
Local oModel  := FWLoadModel( "JS1A101" )
Local oStruct := FWFormStruct( 2, "NQC" )

JurSetAgrp( 'NQC',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JS1A101_VIEW", oStruct, "NQCMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JS1A101_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NQCMASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQC" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A101", /*Pre-Validacao*/, {|oModel|JS1A101TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQCMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NQCMASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetPrimaryKey( {} )
JurSetRules( oModel, 'NQCMASTER',, 'NQC' )

Return oModel  

Function JS1A101TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(8)

	If DbSeek(xFilial("NSZ")+NQC->NQC_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NQC->NQC_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet


//-------------------------------------------------------------------
Function ImpNQC(  cMaster, aCpoMaster  )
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
Local  cCCOMAR	 := "" 
Local  nColTxt   := 0

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A101' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet :=omodel:lactivate                 

//aSort (aCpoMaster,,,{|x, y| VAL(x[3])<VAL(y[3])}) // ordena por COMARCA para quebrar sequencial.

If lRet
	oAux    := oModel:GetModel( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To Len( aCpoMaster )       
		
				lRet    := .T.                   
				cCodigo := GetSXENum("NQC","NQC_COD") 
				
				//If Len(aCpoMaster[nI]) < 4  // numero de colunas do TXT
				If Len(aCpoMaster[nI]) < 3  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NQC","Colunas menor que 4")
				Endif    
				
                
				If lRet 
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_COD', cCodigo ) ) .And. lRet // grava o código novo código. 
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf				
				
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_CODWEB', aCpoMaster[nI][1] ) ) .And. lRet // grava o código chave do juridicoWEB
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_DESC', aCpoMaster[nI][2]  ) ) .And. lRet // Descricao
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_CCOMAR', STRZERO(val(aCpoMaster[nI][3]), 4 ) ) ) .And. lRet // codigo da comarca
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	                
					// Tribunal 95% são de segunda, apenas os superiores de terceira (STF, TST..etc)
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_INSTAN', "2" ) ) .And. lRet // Instancia 1=1ª Instância;2=2ª Instância;3=Tribunal Superior
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf                
	            Endif
	
				If lRet
					If ( lRet := oModel:VldData() ) 
						lRet := oModel:CommitData() 
						else
						LogErro(oModel,cCodigo)
					EndIf
				EndIf		 
	
				If !lRet 
					ApagaTabelaNQC()
					lRet    := .F.
					Exit		
				Endif				
		Next


				//////////////////////// TRIBUNAL PADRAO   
				
				If lRet 
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_COD', "99999" ) ) .And. lRet // grava o código novo código. 
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf				
				
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_CODWEB', "W99999" ) ) .And. lRet // grava o código chave do juridicoWEB
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_DESC', "TRIBUNAL PADRAO"  ) ) .And. lRet // Descricao
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_CCOMAR', "9999" ) ) .And. lRet // codigo da comarca
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf 
	                
					// Tribunal 95% são de segunda, apenas os superiores de terceira (STF, TST..etc)
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQC_INSTAN', "2" ) ) .And. lRet // Instancia 1=1ª Instância;2=2ª Instância;3=Tribunal Superior
						lRet    := .F.  
						LogErro(oModel,cCodigo)
					EndIf                
	            Endif         

				If lRet
					If ( lRet := oModel:VldData() ) 
						lRet := oModel:CommitData() 
						else
						LogErro(oModel,cCodigo)
					EndIf
				EndIf	            
		
		//////////////////////////////////////////////				



	EndIf
EndIf                   

// trata a sequência da NQC por comarca.
dbSelectArea( cMaster )
dbSetOrder( 4 )    

NQC->(DbGotop())     

nComarcaINI := NQC->NQC_CCOMAR 
nCont := 0

WHILE !NQC->(EOF())
	
	If nComarcaINI == NQC->NQC_CCOMAR
	   nCont++
	Else    
	   nComarcaINI := NQC->NQC_CCOMAR	
	   nCont := 1
	Endif
	
	cCodigo := STRZERO(nCont, 5 )
	
	Reclock(cMaster,.F.)  // Alteração

	NQC->NQC_COD := cCodigo    // grava a nova sequencia por comarca

	MsUnlock()
	NQC->(dbSkip())
ENDDO 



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


/// --------------------------------------------------------------------

Static Function ApagaTabelaNQC 

	DbSelectArea( "NQC" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQC")      
	
		
	DO While NQC->(!EOF()) 
		RecLock("NQC",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQC->(DbSkip())
	EndDo 
Return      
#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A104
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A104()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQE" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQE" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JS1A104", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JS1A104", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JS1A104", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JS1A104", 0, 5, 0, NIL } ) // "Excluir"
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
Local oModel  := FWLoadModel( "JS1A104" )
Local oStruct := FWFormStruct( 2, "NQE" )

JurSetAgrp( 'NQE',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA501_VIEW", oStruct, "NQEMASTER"  )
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

@obs NQEMASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQE" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JS1A104", /*Pre-Validacao*/, {|oModel|JS1A104TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQEMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NQEMASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."
//oModel:SetRelation( "NQEMASTER", { { "NQE_FILIAL", "XFILIAL('NQC')" }, {"NQE_CCOMAR","NQ6_COD"},{ "NQE_CLOC2N", "NQC_COD" } }, NQE->( IndexKey( 1 ) ) )

JurSetRules( oModel, 'NQEMASTER',, 'NQE' )


Return oModel  

Function JS1A104TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(8)

	If DbSeek(xFilial("NSZ")+NQE->NQE_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com ess        comarca.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NQE->NQE_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    comarca.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet

// Importa a VARA - JuridicoWeb
//-------------------------------------------------------------------
Function ImpNQEVARA(  cMaster, aCpoMaster  )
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

cMaster := "NQE"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JS1A104' )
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
				cCodigo := GetSXENum("NQE","NQE_COD")  
				
				//If Len(aCpoMaster[nI]) < 5  // numero de colunas do TXT
				If Len(aCpoMaster[nI]) < 3  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][3],"NQE","Colunas menor que 5")
				Endif				
               
 				If lRet
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQE_COD', cCodigo ) ) .And. lRet // Novo código da vara código vara
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][3])
						EndIf                  
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQE_CODWEB', 'V'+aCpoMaster[nI][1] ) ) .And. lRet // grava o código chave do juridicoWEB
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][3])
						EndIf 				
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQE_DESC', aCpoMaster[nI][2] ) ) .And. lRet // Descricao vara
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][3])
						EndIf   
						
		
		                // Busca no Foro o Código da Comarca.
		   				DbSelectArea( "NQC" ) // tabela de TRIBUNAL e FORO
						DbSetOrder( 7 )       
		                
       					cCodForo := ALLTRIM(aCpoMaster[nI][3]) // o tamnho no jurico web é char 10 
		
						If !DbSeek(xFilial("NQC")+cCodForo) 
							LogErro(oModel,cCodForo)
							lRet:=.F.    
						Endif  
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQE_CLOC2N', NQC->NQC_COD ) ) .And. lRet // grava o novo cod do FORO
							lRet    := .F.  
							LogErro(oModel,NQC->NQC_COD,,cCodForo)
						EndIf   
					                                                   
					
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQE_CCOMAR', NQC->NQC_CCOMAR ) ) .And. lRet // codigo da comarca
							lRet    := .F.  
							LogErro(oModel,NQC->NQC_CCOMAR,,cCodForo)
						EndIf 
		
		
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][3],,NQC->NQC_CCOMAR + "-" + NQC->NQC_COD + "-" + cCodForo)
							EndIf
						EndIf	 

								
				Endif		
				If !lRet 
					ApagaTabelaNQE()
					lRet    := .F.
					Exit		
				Endif	

		Next
	EndIf
EndIf     



// trata a sequência (novo código) da NQE por comarca.
dbSelectArea( cMaster )
dbSetOrder( 7 )    

NQE->(DbGotop())     

nComarcaINI := NQE->NQE_CCOMAR 
nTribINI	:= NQE->NQE_CLOC2N
nCont := 0

WHILE !NQE->(EOF())
	
	If (nComarcaINI == NQE->NQE_CCOMAR) .And. (nTribINI == NQE->NQE_CLOC2N)
	   nCont++
	Else      

		nComarcaINI := NQE->NQE_CCOMAR 
		nTribINI	:= NQE->NQE_CLOC2N	
	   	nCont := 1
	Endif
	
	cCodigo := STRZERO(nCont, 5 )
	
	Reclock(cMaster,.F.)  // Alteração

	NQE->NQE_COD := cCodigo    // grava a nova sequencia por  COMARCA + TRIBUNAL "seg nivel".

	MsUnlock()
	NQE->(dbSkip())
ENDDO 

oModel:DeActivate()
Return lRet


//----------------------------------------------------------------------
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
Static Function ApagaTabelaNQE 

	DbSelectArea( "NQE" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQE")      
	
		
	DO While NQE->(!EOF()) 
		RecLock("NQE",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQE->(DbSkip())
	EndDo 
Return  
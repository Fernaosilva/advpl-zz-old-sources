#INCLUDE "JURA068.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA068
Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA068()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NS7" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NS7" )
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
aAdd( aRotina, { STR0002, "VIEWDEF.JURA068", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA068", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA068", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA068", 0, 5, 0, NIL } ) // "Excluir"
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
Local oModel  := FWLoadModel( "JURA068" )
Local oStruct := FWFormStruct( 2, "NS7" )

JurSetAgrp( 'NS7',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA068_VIEW", oStruct, "NS7MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA068_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Contem As Informacoes Escrit."
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Contem As Informacoes Escrit.

@author Fabio Crespo Arruda
@since 12/05/09
@version 1.0

@obs NS7MASTER - Dados do Contem As Informacoes Escrit.

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NS7" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA068", /*Pre-Validacao*/, {|oModel|JURA068TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NS7MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Contem As Informacoes Escrit."
oModel:GetModel( "NS7MASTER" ):SetDescription( STR0009 ) // "Dados de Contem As Informacoes Escrit."

JurSetRules( oModel, 'NS7MASTER',, 'NS7' )

Return oModel  

Function JURA068TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(8)

	If DbSeek(xFilial("NSZ")+NS7->NS7_COD)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com esse        escritório.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NUR")
		DbSetOrder(4)

		If DbSeek(xFilial("NUR")+NS7->NS7_COD)
			lRet:=.F.    
			Help(2,'','Há participante relacionado com esse    escritório.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif

Endif

RestArea(aArea)
Return lRet




// Importação - Escritório - JuridicoWeb
//-------------------------------------------------------------------
Function ImpNS7(  cMaster, aCpoMaster  )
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

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JURA068' )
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
				
				//If Len(aCpoMaster[nI]) < 30  // numero de colunas do TXT
				If Len(aCpoMaster[nI]) < 5  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NS7","Colunas menor que 30 !!! ")
				Endif				
               
 				If lRet     

						// adicionar zeros a esquerda do código
						cCodigo := STRZERO(val(aCpoMaster[nI][1]), 5 )
		
						// Valida se já existe
		   				DbSelectArea( cMaster )
						DbSetOrder( 1 )    // NQG_FILIAL+NQG_COD
					
						If DbSeek(xFilial("NS7")+cCodigo)
							lRet:=.F.    
							LogErro(oModel,cCodigo,"NS7","Código já exite!!")
						Endif                                                     
		
				
		   			    // atenção ::  fazer tratamento para identificar apenas o CNPJ ativo.
				
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NS7_COD', cCodigo ) ) .And. lRet // código
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NS7_NOME', aCpoMaster[nI][2] ) ) .And. lRet // Descricao
							lRet    := .F.  
							LogErro(oModel,cCodigo)
						EndIf 
		
						// tratar CNPJ 
						
						If aCpoMaster[nI][4] == "J"
						    cCnpj := ""
							For nII := 1 To len(aCpoMaster[nI][5] ) 
			
								If Substr(aCpoMaster[nI][5], nII, nII) <> "." .And. Substr(aCpoMaster[nI][5], nII, nII) <> "/" .And. Substr(aCpoMaster[nI][5], nII, nII) <> "-".And. Substr(aCpoMaster[nI][5], nII, nII) <> " "
									cCnpj := cCnpj + Substr(aCpoMaster[nI][5], nII, 1)
							    Endif
							
							Next
							
							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NS7_CNPJ', cCnpj ) ) .And. lRet // Trata para incluir o Registro, mesmo que o CNPJ em branco ou com erro
								
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NS7_CNPJ', "00000000000000" ) ) .And. lRet
							   		lRet    := .F.       
									LogErro(oModel,aCpoMaster[nI][1],"NS7",cCnpj)
								Endif
							EndIf 
						Endif	
						
						If lRet
							If ( lRet := oModel:VldData() )  //
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][1],"NS7")

							EndIf
						EndIf
						
						If !lRet
							lRet := .F.	
							ApagaTabelaNS7()   
							Exit
						Endif
				
						
				
				EndIf
			//EndIf
		Next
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


//-------------------------------------------------------------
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

//-------------------------------------------------------------
Static Function ApagaTabelaNS7 
Local cQuery := ""

	DbSelectArea( "NS7" ) 
	DbSetOrder( 1 )      
	DbGoTop("NS7")      
	
	DO While NS7->(!EOF()) 
		RecLock("NS7",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NS7->(DbSkip())
	EndDo 
Return         

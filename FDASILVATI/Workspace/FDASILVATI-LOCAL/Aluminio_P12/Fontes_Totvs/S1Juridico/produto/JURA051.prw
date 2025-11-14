#INCLUDE "JURA051.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA051
Ato Processual

@author Raphael Zei Cartaxo Silva
@since 30/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA051()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NRO" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NRO" )
JurSetBSize( oBrowse )
oBrowse:SetaRotina(MenuDef())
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

@author Raphael Zei Cartaxo Silva
@since 30/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA051", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA051", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA051", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA051", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA051", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Ato Processual

@author Raphael Zei Cartaxo Silva
@since 30/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA051" )
Local oStruct := FWFormStruct( 2, "NRO" )

JurSetAgrp( 'NRO',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA051_VIEW", oStruct, "NROMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA051_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Ato Processual"
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Ato Processual

@author Raphael Zei Cartaxo Silva
@since 30/04/09
@version 1.0

@obs NROMASTER - Dados do Ato Processual

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NRO" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA051", /*Pre-Validacao*/,  {|oModel|JURA051TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NROMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Ato Processual"
oModel:GetModel( "NROMASTER" ):SetDescription( STR0009 ) // "Dados de Ato Processual"

//JurSetRules( oModel, 'NROMASTER',, 'NRO' )

Return oModel

Function JURA051TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NQS")
	DbSetOrder(3)

	If DbSeek(xFilial("NQS")+NRO->NRO_COD)
		lRet:=.F.    
		Help(2,'','Há tipo de follow-up relacionado com esse ato processual.','Efetue primeiramente a exclusão do relacionamento.')
	Endif  
	
	If lRet
		DbSelectArea("NRT")
		DbSetOrder(5)

		If DbSeek(xFilial("NQS")+NRO->NRO_COD)
			lRet:=.F.    
			Help(2,'','Há modelo de follow-up relacionado com esse ato processual.','Efetue primeiramente a exclusão do relacionamento.')
		Endif  
	Endif
	
	If lRet
		DbSelectArea("NT4")
		DbSetOrder(4)

		If DbSeek(xFilial("NT4")+NRO->NRO_COD)
			lRet:=.F.    
			Help(2,'','Há andamento relacionado com esse ato   processual.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif                          
	
	If lRet
		DbSelectArea("NTA")
		DbSetOrder(7)

		If DbSeek(xFilial("NTA")+NRO->NRO_COD)
			lRet:=.F.    
			Help(2,'','Há Follow-up relacionado com esse ato   processual.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif  
	Endif
	
Endif

RestArea(aArea)
Return lRet

// Ato Processual
//-------------------------------------------------------------------
Function ImpNRO(  cMaster, aCpoMaster  )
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
Local  cTipo	 := ""
Local  cPrazo    := ""


dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JURA051' )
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
			If Len(aCpoMaster[nI]) < 2  // numero de colunas do TXT
				lRet    := .F. 
				LogErro(oModel,aCpoMaster[nI][1],"NRO","Colunas menor que 30 !!! ")
			Endif				

            If lRet
					// adicionar zeros a esquerda do código
					cCodigo := STRZERO(val(aCpoMaster[nI][1]), 3 )
	
					// Valida se já existe
	   				DbSelectArea( cMaster )
					DbSetOrder( 1 )    
				
					If DbSeek(xFilial(cMaster)+cCodigo)
						lRet:=.F.    
					Endif		
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NRO_COD', cCodigo ) ) // Cód Ato processual. 
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NRO_DESC', aCpoMaster[nI][2]  ) ) .And. lRet // Descrição do ato processual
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

			Endif	

			If !lRet 
				ApagaTabelaNRO()
				lRet    := .F.
				Exit		
			Endif					
	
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

//-------------------------------------------------------------------------------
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

Static Function ApagaTabelaNRO 

	DbSelectArea( "NRO" ) 
	DbSetOrder( 1 )      
	DbGoTop("NRO")      
		
	DO While NRO->(!EOF()) 
		RecLock("NRO",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NRO->(DbSkip())
	EndDo 
Return 
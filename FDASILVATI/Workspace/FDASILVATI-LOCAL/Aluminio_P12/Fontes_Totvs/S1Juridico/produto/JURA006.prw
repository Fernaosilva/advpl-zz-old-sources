#INCLUDE "JURA006.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA006
Prognostico

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA006()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( "Prognóstico" )
oBrowse:SetAlias( "NQ7" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NQ7" )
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

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA006", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA006", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA006", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA006", 0, 5, 0, NIL } ) //"Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA006", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Prognostico

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA006" )
Local oStruct := FWFormStruct( 2, "NQ7" )

JurSetAgrp( 'NQ7',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA006_VIEW", oStruct, "NQ7MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA006_VIEW", "FORMFIELD" )
oView:SetDescription( "Prognóstico" ) //"Prognostico"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Prognostico

@author Raphael Zei Cartaxo Silva
@since 23/04/09
@version 1.0

@obs NQ7MASTER - Dados do Prognostico

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNQ7 := FWFormStruct( 1, "NQ7" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA006", /*Pre-Validacao*/, {|oModel|JURA006TOK(oModel)} /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQ7MASTER", NIL, oStructNQ7, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) //"Modelo de Dados de Prognostico"
oModel:GetModel( "NQ7MASTER" ):SetDescription( STR0009 ) //"Dados de Prognostico"

JurSetRules( oModel, 'NQ7MASTER',, 'NQ7' )

Return oModel    


Function JURA006TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NQ4")
	DbSetOrder(3)

	If DbSeek(xFilial("NQ4")+NQ7->NQ7_COD)
		lRet:=.F.    
		Help(2,'','Há Objeto Jurídico relacionado com esse prognóstico.','Efetue primeiramente a exclusão do objeto jurídico.')
	Endif          
	
	If lRet                
		DbSelectArea("NSZ")
		DbSetOrder(7)
		If DbSeek(xFilial("NSZ")+NQ7->NQ7_COD)
			lRet:=.F.                
			Help(2,'','Há Processo relacionado com esse        prognóstico.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif	 
	
	If lRet                
		DbSelectArea("NSY")
		DbSetOrder(4)
		If DbSeek(xFilial("NSY")+NQ7->NQ7_COD)
			lRet:=.F.                
			Help(2,'','Há valores em discussão relacionado com esse prognóstico.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif
	Endif	 
Endif

RestArea(aArea)
Return lRet



// Importa a tabela de Prognóstigo JuridicoWEB
//-------------------------------------------------------------------
Function ImpNQ7(  cMaster, aCpoMaster  )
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

oModel := FWLoadModel( 'JURA006' )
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
				// adicionar zeros a esquerda do código
				cCodigo := STRZERO(val(aCpoMaster[nI][1]), 2 )

				// Valida se já existe
   				DbSelectArea( cMaster )
				DbSetOrder( 1 )    
			
				If DbSeek(xFilial(cMaster)+cCodigo)
					lRet:=.F.    
				Endif		
	
				If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ7_COD', cCodigo ) ) // código do prognóstico 
					lRet    := .F.
					LogErro(oModel,cCodigo)
				EndIf 

				If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ7_DESC', aCpoMaster[nI][2] ) ) .And. lRet // Descricao do prognóstico
					lRet    := .F.
					LogErro(oModel,cCodigo)
				EndIf 

				If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQ7_PORCEN', val(aCpoMaster[nI][3]) ) )  .And. lRet // Porcentagem
					lRet    := .F.
					LogErro(oModel,cCodigo)
				EndIf 
				                  
				If lRet
					If ( lRet := oModel:VldData() ) 
						lRet := oModel:CommitData() 
						else
						LogErro(oModel,aCpoMaster[nI][1],"NQ7")
					EndIf
				EndIf	


				If !lRet			
					ApagaTabelaNQ7()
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


//-------------------------------------------------------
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


//-------------------------------------------------------
Static Function ApagaTabelaNQ7 

	DbSelectArea( "NQ7" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQ7")      
	
		
	DO While NQ7->(!EOF()) 
		RecLock("NQ7",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQ7->(DbSkip())
	EndDo 
Return 
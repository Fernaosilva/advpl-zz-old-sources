#INCLUDE "JURA024.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA024
Tipo de Garantia

@author Clovis E. Teixeira dos Santos
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA024()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQW" )
oBrowse:SetLocate()
//oBrowse:DisableDetails()
JurSetLeg( oBrowse, "NQW" )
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

@author Clovis E. Teixeira dos Santos
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA024", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA024", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA024", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA024", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA024", 0, 8, 0, NIL } ) // "Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Tipo de Garantia

@author Clovis E. Teixeira dos Santos
@since 28/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA024" )
Local oStruct := FWFormStruct( 2, "NQW" )

JurSetAgrp( 'NQW',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA024_VIEW", oStruct, "NQWMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA024_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Tipo de Garantia"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Tipo de Garantia

@author Clovis E. Teixeira dos Santos
@since 28/04/09
@version 1.0

@obs NQWMASTER - Dados do Tipo de Garantia

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NQW" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA024", /*Pre-Validacao*/,{|oModel|JURA024TOK(oModel)} /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQWMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Tipo de Garantia"
oModel:GetModel( "NQWMASTER" ):SetDescription( STR0009 ) // "Dados de Tipo de Garantia"

JurSetRules( oModel, 'NQWMASTER',, 'NQW' )

Return oModel

Function JURA024TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NT2")
	DbSetOrder(4)

	If DbSeek(xFilial("NT2")+NQW->NQW_COD)
		lRet:=.F.    
		Help(2,'','Há garantia relacionada com esse tipo.' ,'Efetue primeiramente a exclusão dos     relacionamentos.')
	Endif   
	
Endif

RestArea(aArea) 
Return lRet 


// Importação do Tipo de garantia - JuridicoWEb
//-------------------------------------------------------------------
Function ImpNQW(  cMaster, aCpoMaster  )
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

oModel := FWLoadModel( 'JURA024' )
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
				
			If Len(aCpoMaster[nI]) < 4  // numero de colunas do TXT
				lRet    := .F. 
				LogErro(oModel,aCpoMaster[nI][1],"NQW","Faltam colunas !!! ")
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
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQW_COD', cCodigo ) ) // Cód Tipo de Garantia. 
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf 
	
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQW_DESC', UPPER(aCpoMaster[nI][2])  ) ) .And. lRet // Descrição Tipo Garantia.
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                           
	                
					// Se prazo igual S então é 1=Determinado    
					If aCpoMaster[nI][4] == "S"
						cPrazo := "1"
					Else
						cPrazo := "2"				
					Endif
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQW_PRAZO', cPrazo ) ) .And. lRet // Prazo: 1=Determinado;2=Indeterminado.
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                           
					
					// Se igual a G então é 1=Garantia  
					If aCpoMaster[nI][3] == "G"
						cTipo := "1"
					Else
						cTipo := "2"				
					Endif
					
					
					If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQW_TIPO', cTipo ) ) .And. lRet // Tipo Movimentação - 1=Garantia;2=Alvara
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
				ApagaTabelaNQW()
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


// -------------------------------------------------------------------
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

Static Function ApagaTabelaNQW 

	DbSelectArea( "NQW" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQW")      
		
	DO While NQW->(!EOF()) 
		RecLock("NQW",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQW->(DbSkip())
	EndDo 
Return 
#INCLUDE "JURA011.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA011
Fase Processual

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA011()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NQG" )
oBrowse:SetLocate()
oBrowse:SetaRotina(MenuDef())
//JurSetLeg( oBrowse, "NQG" )
//JurSetBSize( oBrowse )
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

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA011", 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA011", 0, 3, 0, NIL } ) //"Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA011", 0, 4, 0, NIL } ) //"Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA011", 0, 5, 0, NIL } ) //"Excluir"
//aAdd( aRotina, { STR0006, "VIEWDEF.JURA011", 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Fase Processual

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA011" )
Local oStruct := FWFormStruct( 2, "NQG" )

//JurSetAgrp( 'NQG',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA011_VIEW", oStruct, "NQGMASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA011_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) //"Fase Processual"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Fase Processual

@author Juliana Iwayama Velho
@since 23/04/09
@version 1.0

@obs NQGMASTER - Dados do Fase Processual

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNQG := FWFormStruct( 1, "NQG" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA011", /*Pre-Validacao*/,  {|oModel|JURA011TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NQGMASTER", NIL, oStructNQG, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) //"Modelo de Dados de Fase Processual"
oModel:GetModel( "NQGMASTER" ):SetDescription( STR0009 ) //"Dados de Fase Processual"

//JurSetRules( oModel, 'NQGMASTER',, 'NQG' )

Return oModel

Function JURA011TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NRO")
	DbSetOrder(3)

	If DbSeek(xFilial("NQ4")+NQG->NQG_COD)
		lRet:=.F.    
		Help(2,'','Há Ato processual relacionada com essa fase processual.','Efetue primeiramente a exclusão do relacionamento.')
	Endif 
	
	If lRet
		DbSelectArea("NRT")
		DbSetOrder(6)

		If DbSeek(xFilial("NRT")+NQG->NQG_COD)
			lRet:=.F.    
			Help(2,'','Há modelo de follow-up relacionado com essa fase processual.','Efetue primeiramente a exclusão do relacionamento.')
		Endif 	
	Endif	
	
	If lRet
		DbSelectArea("NT4")
		DbSetOrder(6)

		If DbSeek(xFilial("NT4")+NQG->NQG_COD)
			lRet:=.F.    
			Help(2,'','Há Andamento relacionado com essa fase  processual.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif 	
	Endif	                       
	
	If lRet
		DbSelectArea("NTA")
		DbSetOrder(6)

		If DbSeek(xFilial("NTA")+NQG->NQG_COD)
			lRet:=.F.    
			Help(2,'','Há Follow-up relacionado com essa fase  processual.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif 	
	Endif	
Endif

RestArea(aArea)
Return lRet

// Tipo de Envolvimento
//-------------------------------------------------------------------
Function ImpNQG(  cMaster, aCpoMaster  )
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

oModel := FWLoadModel( 'JURA011' )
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
					LogErro(oModel,aCpoMaster[nI][1],"NQG","Faltam colunas !!! ")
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
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQG_COD', cCodigo ) ) // código do Tipo de envolvimento. 
							lRet    := .F.
							LogErro(oModel,cCodigo)
						EndIf 
		
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NQG_DESC', aCpoMaster[nI][2] ) ) .And. lRet // Descricao do Tipo de envolvimento.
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
					ApagaTabelaNQG()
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

// --------------------------------------------------------------------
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

Static Function ApagaTabelaNQG 

	DbSelectArea( "NQG" ) 
	DbSetOrder( 1 )      
	DbGoTop("NQG")      
	
		
	DO While NQG->(!EOF()) 
		RecLock("NQG",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NQG->(DbSkip())
	EndDo 
Return 
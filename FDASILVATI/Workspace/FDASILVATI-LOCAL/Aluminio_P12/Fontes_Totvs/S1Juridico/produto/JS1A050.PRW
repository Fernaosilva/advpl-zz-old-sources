#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JS1A050
Cadastro de Moedas

@author Sandro Constancio Ferreira	
@since 30/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JS1A050(xRotAuto,nOpcAuto)
Local oMBrowse

If xRotAuto == Nil
	DEFINE FWMBROWSE oMBrowse ALIAS "CTO" DESCRIPTION "Cadastro de Moedas"
	ACTIVATE FWMBROWSE oMBrowse
Else  
	aRotina := MenuDef()
	FWMVCRotAuto(ModelDef(),"CTO",nOpcAuto,{{"JS1A050_CTO",xRotAuto}})
Endif

Return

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

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.JS1A050" OPERATION MODEL_OPERATION_VIEW 	ACCESS 0
ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.JS1A050" OPERATION MODEL_OPERATION_INSERT ACCESS 0
ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.JS1A050" OPERATION MODEL_OPERATION_UPDATE ACCESS 143
ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.JS1A050" OPERATION MODEL_OPERATION_DELETE ACCESS 144

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de Moedas

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := Nil

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New("JS1A050",/*Pre-Validacao*/,{|oModel|JS1050TOK(oModel)} /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields("JS1A050_CTO", Nil , FWFormStruct(1,"CTO"),/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)

Return(oModel)


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Visualizador de dados do Cadastro de Moedas

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FWLoadModel("JS1A050")

oView := FWFormView():New()     
oView:SetModel(oModel)
oView:AddField( "JS1A050_CTO" , FWFormStruct(2,"CTO"))   
oView:CreateHorizontalBox("ALL",100)
oView:SetOwnerView("JS1A050_CTO","ALL")

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewWebDef
Gera o XML para o Portal

@param  nOperation	Tipo da operação
@param  cPk					Chave primaria para busca
@param	cFormMVC		Nome do View
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewWebDef(nOperation, cPk, cFormMVC)
Local	oView := ViewDef()
Return( oView:GetXML2Web(nOperation, cPk, cFormMVC) )   


//-------------------------------------------------------------------
/*/{Protheus.doc} MYTESTCTO
Teste para rotina automatica usando MSEXECAUTO

@version 1.0
/*/
//-------------------------------------------------------------------
User Function MYTESTCTO() 
Local aDadosCli := {} 

RpcSetType( 3 ) 
RpcSetEnv( '01', '01'  ) 
 
// Teste Inclusao 
aDados := {}
aAdd( aDados, { "CTO_MOEDA"     , "01"           , NIL } ) 
aAdd( aDados, { "CTO_DESC"    , "TESTE MOEDA"    , NIL } ) 
aAdd( aDados, { "CTO_SIM"  , "R$"    , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A050( x, y ) } , aDados, 3 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Moeda inserida com sucesso.')
EndIf


//
// Teste Alteracao 
//
aDados := {}
aAdd( aDados, { "CTO_MOEDA"     , "01"           , NIL } ) 
aAdd( aDados, { "CTO_DESC"    , "TESTE MOEDA ALTERADA"    , NIL } ) 
aAdd( aDados, { "CTO_SIM"  , "R$"    , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A050( x, y ) } , aDados, 4 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Moeda alterada com sucesso.')
EndIf


// 
// Teste Exclusao
//
aDados := {}
aAdd( aDados, { "CTO_MOEDA"     , "01"           , NIL } ) 
aAdd( aDados, { "CTO_DESC"    , "TESTE MOEDA"    , NIL } ) 


lMsErroAuto := .F.
MSExecAuto( { | x, y | JS1A050( x, y ) } , aDados, 5 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Moeda excluida com sucesso.')
EndIf

RpcClearEnv() 

Return NIL


Function JS1050TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NSZ")
	DbSetOrder(13)

	If DbSeek(xFilial("NSZ")+CTO->CTO_MOEDA)
		lRet:=.F.    
		Help(2,'','Há processo relacionado com essa moeda.','Efetue primeiramente a exclusão do      relacionamento.')
	Endif                                                     
	
	If lRet
		DbSelectArea("NT2")
		DbSetOrder(6)

		If DbSeek(xFilial("NT2")+CTO->CTO_MOEDA)
			lRet:=.F.    
			Help(2,'','Há garantia relacionada com essa moeda.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif 	
	Endif	
	
	If lRet
		DbSelectArea("NT3")
		DbSetOrder(5)

		If DbSeek(xFilial("NT3")+CTO->CTO_MOEDA)
			lRet:=.F.    
			Help(2,'','Há despesa relacionada com essa moeda.','Efetue primeiramente a exclusão do      relacionamento.')
		Endif 	
	Endif	

Endif

RestArea(aArea)
Return lRet



// Inclui Moeda - Juridico WEB
//-------------------------------------------------------------------
Function ImpCTO(  cMaster, aCpoMaster  )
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

oModel := FWLoadModel( 'JS1A050' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel("JS1A050_CTO")//( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To 1 //Len( aCpoMaster )        
		
		
				lRet    := .T.				
				

					If !( lAux := oModel:SetValue( "JS1A050_CTO", 'CTO_MOEDA', "01" ) ) 
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    
					
					If !( lAux := oModel:SetValue( "JS1A050_CTO", 'CTO_DESC', "R$" ) )  // Símbolo da Moeda  
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                                                                    

					If !( lAux := oModel:SetValue( "JS1A050_CTO", 'CTO_SIMB', "R$" ) )  // Símbolo da Moeda   
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                             
					                                                    
					If !( lAux := oModel:SetValue( "JS1A050_CTO", 'CTO_BLOQ', "1" ) )    // 1=Sim;2=Não
						lRet    := .F.
						LogErro(oModel,cCodigo)
					EndIf                             
					                  
					If lRet
						If ( lRet := oModel:VldData() )   
							lRet := oModel:CommitData() 
							else
							LogErro(oModel,aCpoMaster[nI][1],"CTO")
						EndIf
					EndIf				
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

//-----------------------------------------------------------------------------------
// Gera Log de erro.
Static Function LogErro(oModel,cCodigo, cTabela , cMsg)  

	
		aErro   := oModel:GetErrorMessage()
		//fazer a gravação do erro no arquivo de log
		//criar estrutura para gerar um arquivo (DBF) de log.   
		AutoGrLog( "Código do registro         :" + ' [' + AllToChar( cCodigo  ) + ']' )
		AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1]  ) + ']' )
		AutoGrLog( "Id do campo de origem:     " + ' [' + AllToChar( aErro[2]  ) + ']' )
		AutoGrLog( "Id do formulário de erro:  " + ' [' + AllToChar( aErro[3]  ) + ']' )
		AutoGrLog( "Id do campo de erro:       " + ' [' + AllToChar( aErro[4]  ) + ']' )
		AutoGrLog( "Id do erro:                " + ' [' + AllToChar( aErro[5]  ) + ']' )
		AutoGrLog( "Mensagem do erro:          " + ' [' + AllToChar( aErro[6]  ) + ']' )
		AutoGrLog( "Mensagem da solução:       " + ' [' + AllToChar( aErro[7]  ) + ']' )
		AutoGrLog( "Valor atribuido:           " + ' [' + AllToChar( aErro[8]  ) + ']' )
		AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )

Return        
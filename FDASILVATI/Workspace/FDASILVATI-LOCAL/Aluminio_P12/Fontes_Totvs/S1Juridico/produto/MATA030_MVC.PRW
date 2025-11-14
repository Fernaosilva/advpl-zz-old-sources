#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"           
# INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATA030_MVC
Cadastro de Clientes

@author Eduardo Souza
@since 02/03/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Function MATA030_MVC(xRotAuto,nOpcAuto)
Local oMBrowse

If xRotAuto == Nil
	DEFINE FWMBROWSE oMBrowse ALIAS "SA1" DESCRIPTION "Cadastro de Clientes"
	ACTIVATE FWMBROWSE oMBrowse
Else  
	aRotina := MenuDef()
	FWMVCRotAuto(ModelDef(),"SA1",nOpcAuto,{{"MATA030_SA1",xRotAuto}})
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

@author Eduardo Souza
@since 02/03/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.MATA030_MVC" OPERATION MODEL_OPERATION_VIEW 	ACCESS 0
ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.MATA030_MVC" OPERATION MODEL_OPERATION_INSERT ACCESS 0
ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.MATA030_MVC" OPERATION MODEL_OPERATION_UPDATE ACCESS 143
ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.MATA030_MVC" OPERATION MODEL_OPERATION_DELETE ACCESS 144

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados do Cadastro de Clientes

@author Eduardo Riera
@since 02/03/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := Nil

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New("MATA030",/*Pre-Validacao*/, {|oModel|MATA030TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields("MATA030_SA1", Nil , FWFormStruct(1,"SA1"),/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)

Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Visualizador de dados do Cadastro de Clientes

@author Eduardo Souza
@since 02/03/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FWLoadModel("MATA030_MVC")

oView := FWFormView():New()     
oView:SetModel(oModel)
oView:AddField( "MATA030_SA1" , FWFormStruct(2,"SA1"))   
oView:CreateHorizontalBox("ALL",100)
oView:SetOwnerView("MATA030_SA1","ALL")

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewWebDef
Gera o XML para o Portal

@param  nOperation	Tipo da operação
@param  cPk					Chave primaria para busca
@param	cFormMVC		Nome do View
@author Ricardo Mansano
@since 29/06/2009
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewWebDef(nOperation, cPk, cFormMVC)
Local	oView := ViewDef()
Return( oView:GetXML2Web(nOperation, cPk, cFormMVC) )   


//-------------------------------------------------------------------
/*/{Protheus.doc} MYTESTSA1
Teste para rotina automatica usando MSEXECAUTO

@author Ernani Forastieri
@since 19/01/2011
@version 1.0
/*/
//-------------------------------------------------------------------
User Function MYTESTSA1() 
Local aDadosCli := {} 

RpcSetType( 3 ) 
RpcSetEnv( '01', '01'  ) 
 
// Teste Inclusao 
aDadosCli := {}
aAdd( aDadosCli, { "A1_COD"     , "001002"           , NIL } ) 
aAdd( aDadosCli, { "A1_LOJA"    , "01"               , NIL } ) 
aAdd( aDadosCli, { "A1_TIPO"    , "F"                , NIL } ) 
aAdd( aDadosCli, { "A1_PESSOA"  , "F"                , NIL } ) 
aAdd( aDadosCli, { "A1_NOME"    , "TESTE CLIENTE"    , NIL } ) 
aAdd( aDadosCli, { "A1_NREDUZ"  , "TESTE CLIENTE"    , NIL } ) 
aAdd( aDadosCli, { "A1_END"     , "R. DO CLIENTE, 99", NIL } ) 
aAdd( aDadosCli, { "A1_MUN"     , "SAO PAULO"        , NIL } ) 
aAdd( aDadosCli, { "A1_EST"     , "SP"               , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | MATA030_MVC( x, y ) } , aDadosCli, 3 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Cliente inserido com sucesso.')
EndIf


//
// Teste Alteracao 
//
aDadosCli := {}
aAdd( aDadosCli, { "A1_COD"     , "001002"           , NIL } ) 
aAdd( aDadosCli, { "A1_LOJA"    , "01"               , NIL } ) 
aAdd( aDadosCli, { "A1_NOME"    , "TESTE CLIENTE ALTERADO"    , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | MATA030_MVC( x, y ) } , aDadosCli, 4 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Cliente alterado com sucesso.')
EndIf


// 
// Teste Exclusao
//
aDadosCli := {}
aAdd( aDadosCli, { "A1_COD"     , '001002'           , NIL } ) 
aAdd( aDadosCli, { "A1_LOJA"    , '01'               , NIL } ) 

lMsErroAuto := .F.
MSExecAuto( { | x, y | MATA030_MVC( x, y ) } , aDadosCli, 5 ) 

If lMsErroAuto
	If __lSX8
		RollBackSX8() 
	EndIf
	
	MostraErro() 
Else
	If __lSX8
		ConFirmSX8() 
	EndIf
	
	MsgInfo('Cliente excluido com sucesso.')
EndIf

RpcClearEnv() 

Return NIL

Function MATA030TOK(oModel)
Local lRet  :=.T.
Local aArea :=GetArea()


If oModel:GetOperation() == 5
	DbSelectArea("NTB")
	DbSetOrder(2)

	If DbSeek(xFilial("NTB")+SA1->A1_COD+SA1->A1_LOJA)
		lRet:=.F.    
		Help(2,'','Há local de trabalho relacionado com esse cliente.','Efetue primeiramente a exclusão do local de trabalho.')
	Endif
	
	If lRet
		DbSelectArea("NU0")
		DbSetOrder(2)

		If DbSeek(xFilial("NU0")+SA1->A1_COD+SA1->A1_LOJA)
			lRet:=.F.    
			Help(2,'','Há cargo relacionado com esse cliente.','Efetue primeiramente a exclusão do cargo.')
		Endif
	Endif
	
	If lRet
		DbSelectArea("NSZ")
		DbSetOrder(3)

		If DbSeek(xFilial("NSZ")+SA1->A1_COD+SA1->A1_LOJA)
			lRet:=.F.    
			Help(2,'','Há processo relacionado com esse cliente.','Efetue primeiramente a exclusão do      processo.')
		Endif
	Endif
Endif

RestArea(aArea)
Return lRet

// Importa Clientes - JuridicoWEb
//-------------------------------------------------------------------
Function ImpSA1(  cMaster, aCpoMaster  )
Local  oModel, oAux, oStruct
Local  nI        := 0  
Local  nII		 := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.
Local  cCnpj	 := ""         
Local  cTPCGC    := ""        
Local  cEND 	 := ""

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'MATA030_MVC' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel( "MATA030_SA1" )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()  
	

	
	If lRet
		For nI := 1 To Len( aCpoMaster )          

				lRet    := .T.       
				
				
				//If Len(aCpoMaster[nI]) < 13 // numero de colunas do TXT
				If Len(aCpoMaster[nI]) < 2 // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"SA1", "Colunas menor que 13" )
				Endif				
               
 				If lRet

						// adicionar zeros a esquerda do código
						cCodigo := STRZERO(val(aCpoMaster[nI][1]), 6 )
		
						// Valida se já existe
		   				DbSelectArea( cMaster )
						DbSetOrder( 1 )    
					
						If DbSeek(xFilial(cMaster)+cCodigo)
							lRet:=.F.    
						Endif		
			
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_COD', cCodigo ) ) // código do Cliente 
							lRet    := .F.
							LogErro(oModel,cCodigo)
						EndIf 
		                                        
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_LOJA', "01" ) ) // Loja do Cliente 
							lRet    := .F.
							LogErro(oModel,cCodigo)
						EndIf 
						
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_NOME', SubStr(aCpoMaster[nI][2],0,40)  ) ) .And. lRet // Descricao do Cliente
							lRet    := .F.
							LogErro(oModel,cCodigo)
						EndIf                         
						
		                If Len(aCpoMaster[nI]) > 12
		                	cEND := aCpoMaster[nI][13]
			            
							If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_END', SubStr(cEND,0,49)  ) ) .And. lRet // Endereço do Cliente
									lRet    := .F.
									LogErro(oModel,cCodigo)
							EndIf 			  
						Endif	
						
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_COMPLEM', SubStr(cEND,50,49)  ) ) .And. lRet // Endereço do Cliente
								lRet    := .F.
								LogErro(oModel,cCodigo)
						EndIf 	              
		                
						cCGC:=SubStr(aCpoMaster[nI][8],0,80)
						
						
						If !Empty(cCGC)
							cCGC := strtran(cCGC, ".", "")
							cCGC := strtran(cCGC, "-", "")
							cCGC := strtran(cCGC, "/", "")
							If CGC(cCGC,,.F.)
								If Len(cCGC) > 11
									If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_TPCGC',"J" ) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
										lRet    := .F.
										LogErro(oModel,cCodigo)
									EndIf
									
									If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_CGC',TRANSFORM (cCGC,"@R 99.999.999/9999-99" )) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
										lRet    := .F.
										LogErro(oModel,cCodigo)
									EndIf
								Else 
									If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_TPCGC',"F" ) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
										lRet    := .F.
										LogErro(oModel,cCodigo)
									EndIf
									
									If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_CGC',TRANSFORM (cCGC,"@R 999.999.999-99" ) ) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
										lRet    := .F.
										LogErro(oModel,cCodigo)
									EndIf
								Endif	
							Else
							   //	If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_OBSERV',"CNPJ/CPF: "+ SubStr(aCpoMaster[nI][8],0,80) ) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
								 //	lRet    := .F.
								   //	LogErro(oModel,cCodigo)
							   //	EndIf
							Endif	
						Else
							If !( lAux := oModel:LoadValue( "MATA030_SA1", 'A1_TPCGC',"" ) ) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
								lRet    := .F.
								LogErro(oModel,cCodigo)
							EndIf
									
							If !( lAux := oModel:LoadValue( "MATA030_SA1", 'A1_CGC',cCGC )) .And. lRet // grava o CNPJ e CPF incorreto na oberservacao.
								lRet    := .F.
								LogErro(oModel,cCodigo)
							EndIf
						Endif	
					    cCGC:=""             
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_TEL', SubStr(aCpoMaster[nI][11],0,14) ) ) .And. lRet // Telefone do Cliente
							lRet    := .F.
							LogErro(oModel,cCodigo)
						EndIf 
		
						If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_EMAIL', SubStr(aCpoMaster[nI][12],0,69)  ) ) .And. lRet // Email do Cliente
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
				If !lRet 
					ApagaTabelaSA1()
					lRet    := .F.
					Exit		
				Endif
				
		Next      
		
	
		////// grava o cliente padrão.	 
		
		
		If lRet
			If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_COD', "999999" ) ) // código do Cliente 
	 			lRet    := .F.
				LogErro(oModel,cCodigo)
			EndIf 
		
			If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_LOJA', "01" ) ) // Loja do Cliente 
				lRet    := .F.
				LogErro(oModel,cCodigo)
			EndIf 
	
			If !( lAux := oModel:SetValue( "MATA030_SA1", 'A1_NOME', "CLIENTE PADRAO"  ) ) .And. lRet // Descricao do Cliente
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


//---------------------------------------------------------------------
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

Static Function ApagaTabelaSA1 

	DbSelectArea( "SA1" ) 
	DbSetOrder( 1 )      
	DbGoTop("SA1")      
	
		
	DO While SA1->(!EOF()) 
		RecLock("SA1",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		SA1->(DbSkip())
	EndDo 
Return       

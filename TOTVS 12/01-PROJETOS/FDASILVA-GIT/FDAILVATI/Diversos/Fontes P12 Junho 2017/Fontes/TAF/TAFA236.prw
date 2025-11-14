#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA236.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA236
Cadastro de Funções

@author Anderson Costa
@since 20/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA236()

Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Cadastro de Funções"
oBrw:SetAlias( "C8X" )
oBrw:SetMenuDef( "TAFA236" )
oBrw:SetFilterDefault( "C8X_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "C8X_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
oBrw:AddLegend( "C8X_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
oBrw:AddLegend( "C8X_EVENTO == 'E' ", "RED", "Registro Excluído" )

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF236Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf236Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8X', 'TAFA236' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA236' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA236" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8X := FWFormStruct( 1, 'C8X' )
Local oModel   := MPFormModel():New( 'TAFA236' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC8X:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_C8X', /*cOwner*/, oStruC8X)
oModel:GetModel('MODEL_C8X'):SetPrimaryKey({'C8X_FILIAL', 'C8X_CODIGO', 'C8X_DTINI', 'C8X_DTFIN'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 20/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA236' )
Local oStruC8X := FWFormStruct( 2, 'C8X' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C8X', oStruC8X, 'MODEL_C8X' )

oView:EnableTitleView( 'VIEW_C8X', STR0001 )    //"Cadastro de Funções"
oView:CreateHorizontalBox( 'FIELDSC8X', 100 )
oView:SetOwnerView( 'VIEW_C8X', 'FIELDSC8X' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8X, 'C8X')
EndIf

Return oView

//-------------------------------------------------------------------
/*
{Protheus.doc} TAF236Grv    
Funcao de gravacao para atender o registro S-1040 (Tabela de Funcoes)

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Anderson Costa
@since 04/10/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function TAF236Grv( cLayout, nOpc, cFilEv, oXML )    

Local cCabec     := "/eSocial/evtTabFuncao/infoFuncao"
Local cCmpsNoUpd := "|C8X_FILIAL|C8X_ID|C8X_VERSAO|C8X_DTINI|C8X_DTFIN|C8X_VERANT|C8X_PROTUL|C8X_PROTPN|C8X_EVENTO|C8X_STATUS|C8X_ATIVO|"
Local cValChv    := ""
Local cNewDtIni  := ""
Local cNewDtFin  := ""
Local nIndChv    := 2
Local nIndIDVer  := 1
Local nlI        := 0
Local lRet       := .F.
Local aIncons    := {}
Local aRules     := {}
Local aChave     := {}
Local aNewData   := { Nil, Nil }
Local oModel     := Nil 

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  := {}

Default cLayout := ""
Default nOpc 	:= 1 			
Default cFilEv  := ""			
Default oXML	:= Nil 			

oDados := oXML

If nOpc == 3
	cTagOper := "/inclusao"  
ElseIf nOpc == 4        
	cTagOper := "/alteracao"    
ElseIf nOpc == 5
	cTagOper := "/exclusao"     
EndIf

//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/codFuncao", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_CODIGO", cValChv, .T.} )
	nIndChv := 4
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/iniValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_DTINI", cValChv, .T. } )
	nIndChv := 5
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideFuncao/fimValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8X_DTFIN", cValChv, .T.} )
	nIndChv := 2
EndIf

If nOpc == 4	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )	
		aAdd( aNewData, cNewDtIni )
	EndIf

	If oDados:XPathHasNode( ccCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtFin )
	EndIf
EndIf

Begin Transaction											
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "C8X", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA236", cCmpsNoUpd, nIndIDVer, .T., aNewData )
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF236Rul( cTagOper )

		   	oModel:LoadValue( "MODEL_C8X", "C8X_FILIAL", C8X->C8X_FILIAL )
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C8X", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
			Next			        							
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetiva a operacao desejada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FWFormCommit( oModel )	 
		lRet := .T.							 			   
		
		oModel:DeActivate()		         			    							
	EndIf  
End Transaction  	 				

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil

oModel     := Nil
      
Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Rul           

Regras para gravacao das informacoes do registro S-1040 do E-Social

@Param
cTagOper - Qual a estrutura de Tags que serao lidas para
gravacao das informacoes

@Return	
aRull  - Regras para a gravacao das informacoes

@author Anderson Costa
@since 04/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF236Rul( cTagOper )

Local aRull  := {}
Local cCabec := "/eSocial/evtTabFuncao/infoFuncao"

aAdd( aRull, { "C8X_CODIGO", cCabec + cTagOper + "/ideFuncao/codFuncao"   , "C", .F. } ) //codFuncao
aAdd( aRull, { "C8X_DESCRI", cCabec + cTagOper + "/dadosFuncao/dscFuncao", "C", .F. } ) //dscFuncao

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Vitor Henrique Ferreira
@Since 04/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )
	
	Local aModels := {}
	Begin Transaction 
	
	//1 FIELDS, 2 GRID
	aAdd( aModels,{'MODEL_C8X',1})
	
	IntESocial( oModel, aModels, 3)
	End Transaction
	
Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF236Xml
Funcao de geracao do XML para atender o registro S-1040
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1040

@author Anderson Costa
@since 04/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF236Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1040"
Local cReg     := "TabFuncao"
Local cEvento  := ""
Local cDtIni   := ""
Local cDtFin   := ""

Local aAreaC8X := {}
Local cId := ""
Local cVerAnt := ""

Default lJob   := .F.

If C8X->C8X_EVENTO $ "I|A"

	If C8X->C8X_EVENTO == "A"
		cEvento := "alteracao"

		cId := C8X->C8X_ID 
		cVerAnt := C8X->C8X_VERANT
		
		BeginSql alias 'C8XTEMP'
			SELECT C8X.C8X_DTINI,C8X.C8X_DTFIN
			FROM %table:C8X% C8X
			WHERE C8X.C8X_FILIAL= %xfilial:C8X% AND
			C8X.C8X_ID = %exp:cId% AND C8X.C8X_VERSAO = %exp:cVerAnt% AND 
			C8X.%notDel%
		EndSql
		
		cDtIni := Iif(!Empty(('C8XTEMP')->C8X_DTINI), Substr( ('C8XTEMP')->C8X_DTINI,3,4 ) + "-" + Substr( ('C8XTEMP')->C8X_DTINI,1,2 ), "" )
		cDtFIN := Iif(!Empty(('C8XTEMP')->C8X_DTFIN), Substr( ('C8XTEMP')->C8X_DTFIN,3,4 ) + "-" + Substr( ('C8XTEMP')->C8X_DTFIN,1,2 ), "" )
		
		('C8XTEMP')->( DbCloseArea() )

	Else
		cEvento := "inclusao"
		cDtIni := Iif(!Empty(C8X->C8X_DTINI), Substr( C8X->C8X_DTINI,3,4 ) + "-" + Substr( C8X->C8X_DTINI,1,2 ), "" )
		cDtFIN := Iif(!Empty(C8X->C8X_DTFIN), Substr( C8X->C8X_DTFIN,3,4 ) + "-" + Substr( C8X->C8X_DTFIN,1,2 ), "" )
	EndIf

	cXml +=			"<infoFuncao>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideFuncao>"
	cXml +=						xTafTag("codFuncao",C8X->C8X_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)
	
	If !Empty(cDtFin)
		cXml +=						xTafTag("fimValid",cDtFin)
	EndIf

	cXml +=					"</ideFuncao>"
	cXml +=					"<dadosFuncao>"
	cXml +=						xTafTag("dscFuncao",C8X->C8X_DESCRI)
	cXml +=						xTafTag("codCBO",C8X->C8X_CODCBO)
	cXml +=					"</dadosFuncao>"

	If C8X->C8X_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",C8X->C8X_DTINI)
		
		If !Empty(C8X->C8X_DTFIN)
			cXml +=						xTafTag("fimValid",C8X->C8X_DTFIN)
		EndIf
		
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoFuncao>"

ElseIf C8X->C8X_EVENTO == "E"
	cXml +=			"<infoFuncao>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideFuncao>"
	cXml +=						xTafTag("codFuncao",C8X->C8X_CODIGO)
	cXml +=						xTafTag("iniValid",C8X->C8X_DTINI)
	
	If !Empty(C8X->C8X_DTFIN)
		cXml +=						xTafTag("fimValid",C8X->C8X_DTFIN)
	EndIf

	cXml +=					"</ideFuncao>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoFuncao>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8X",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf236Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 07/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf236Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   := {} 
Local cStatus    := ""
Local lValida    := .F.
Local aDadosUtil := {} 
                 
Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8X->( Recno() )

lValida := ( C8X->C8X_STATUS $ ( " |1" ) )

If lValida
	If C8X->C8X_EVENTO == "I"
		xVldRegra( "C8X","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8X" )		

	ElseIf C8X->C8X_EVENTO == "A"
		xVldRegra( "C8X", "REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO", @aLogErro,,"C8X" )
		xVldRegra( "C8X", "REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE", @aLogErro,,"C8X" )

	ElseIf C8X->C8X_EVENTO == "E"
		xVldRegra( "C8X", "REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO", @aLogErro,,"C8X" )
	EndIf
	
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8X->C8X_DTINI,1,2) + "/" + Substr(C8X->C8X_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8X->C8X_DTFIN,1,2) + "/" + Substr(C8X->C8X_DTFIN,3,4))), C8X->C8X_FILIAL})
		 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil,"C8X")       
		    
	//Tag obrigatoria para a geracao do XML

	//Codigo obrigatorio para a geracao do XML
	If Empty(C8X->C8X_CODIGO)                                           
		AADD(aLogErro,{"C8X_CODIGO","000010","C8X",nRecno}) 	//STR000010 - "Campo Inconsistente ou Vazio" 
	Else
		If Upper(Substr(C8X->C8X_CODIGO,1,7)) = "ESOCIAL"
			AADD(aLogErro,{"C8X_CODIGO","000597","C8X",nRecno }) // "O código atribuído não pode conter a expressão 'eSocial' nas 7 (sete) primeiras posições." 
		EndIf
	EndIf
	
	//Descricao obrigatoria para a geracao do XML
	If Empty(C8X->C8X_DESCRI)                                           
		AADD(aLogErro,{"C8X_DESCRI","000010","C8X",nRecno}) 	//STR000010 - "Campo Inconsistente ou Vazio" 
	EndIf
	
	//Validacao da data inicial      
	If Empty(C8X->C8X_DTINI)                                            
		Aadd( aLogErro, {"C8X_DTINI","000009","C8X",nRecno} ) //000009 - "Data Inconsistente ou Vazia" 
	ElseIf !xVldFormDt(C8X->C8X_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C8X_DTINI", "000432", "C8X", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	//Campos nao obrigatorios serao validados somente se nao estiverem vazios

	//Validacao se a data Final eh menor que a data Inicial
	If !Empty(C8X->C8X_DTFIN)
		If xFunDtPer(C8X->C8X_DTFIN,.T.) < xFunDtPer(C8X->C8X_DTINI)                         
			Aadd( aLogErro, {"C8X_DTINI","000294","C8X",nRecno} ) //000294 - A Data Final ( Se Informada ) deve ser posterior a Data Inicial
		EndIf 
		If !xVldFormDt(C8X->C8X_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C8X_DTFIN", "000432", "C8X", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C8X",.F.)
		C8X->C8X_STATUS := cStatus
		C8X->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"C8X_ID","000305","C8X",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)   
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA235.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA235

Cadastro MVC de Tabela de Cargos do eSocial

@author Felipe C. Seolin
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAFA235()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Cadastro de Tabelas de Cargos"
oBrw:SetAlias("C8V")
oBrw:SetMenuDef("TAFA235")
oBrw:SetFilterDefault( "C8V_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
oBrw:AddLegend( "C8V_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C8V_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C8V_EVENTO == 'E' ", "RED"   , STR0008 ) //"Registro Excluído"

oBrw:Activate()

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao := { { "" , "TAF235Xml" , "1" }, { "" , "TAF235Vld" , "2" }, { "" , "xFunHisAlt( 'C8V' , 'TAFA235' )", "3" } }

Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA235' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA235" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruC8V  := FwFormStruct(1,"C8V")
Local oStruT10  := FwFormStruct(1,"T10") // Cargos e Empregos Públicos 
Local oStruT11  := FwFormStruct(1,"T11") // Lei que criou/extingiu/reestruturou o cargos 

Local oModel    := MPFormModel():New("TAFA235",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC8V:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_C8V",/*cOwner*/,oStruC8V)

oModel:AddGrid("MODEL_T10", "MODEL_C8V", oStruT10)
oModel:GetModel( "MODEL_T10" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T10" ):SetUniqueLine( { "T10_ACUMCG" } )

oModel:AddGrid("MODEL_T11", "MODEL_T10", oStruT11)
oModel:GetModel( "MODEL_T11" ):SetOptional( .T. )
oModel:GetModel( "MODEL_T11" ):SetUniqueLine( { "T11_NRLEI" } )

oModel:GetModel("MODEL_C8V" ):SetPrimaryKey({"C8V_CODIGO","C8V_DTINI","C8V_DTFIN"})

oModel:SetRelation("MODEL_T10", { { "T10_FILIAL", 'xFilial( "T10" )' }, { 'T10_ID' , "C8V_ID" }, { "T10_VERSAO" , "C8V_VERSAO" } }, T10->(IndexKey( 1 )))
oModel:SetRelation("MODEL_T11", { { "T11_FILIAL", 'xFilial( "T11" )' }, { 'T11_ID' , "C8V_ID" }, { "T11_VERSAO" , "C8V_VERSAO" }, { "T11_ACUMCG" , "T10_ACUMCG" } }, T11->(IndexKey( 1 )))
	
Return(oModel)

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 19/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA235")
Local oStruC8V := FwFormStruct(2,"C8V")
Local oStruT10 := FwFormStruct(2,"T10")
Local oStruT11 := FwFormStruct(2,"T11")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_C8V",oStruC8V,"MODEL_C8V")
oView:EnableTitleView("VIEW_C8V", STR0001 )

oView:AddGrid ("VIEW_T10", oStruT10,"MODEL_T10")
oView:EnableTitleView("VIEW_T10", STR0010)	//Cargos e Empregos Públicos
oModel:GetModel("MODEL_T10"):SetNoInsertLine(.T.)

oView:AddGrid ("VIEW_T11", oStruT11,"MODEL_T11")
oView:EnableTitleView("VIEW_T11", STR0011)	//Lei que criou/extingiu/reestruturou o cargos 
oModel:GetModel("MODEL_T11"):SetNoInsertLine(.T.)

oView:CreateHorizontalBox("FIELDSC8V",44)

oView:CreateHorizontalBox("GRIDT10",28)
oView:CreateHorizontalBox("GRIDT11",28)

oView:SetOwnerView("VIEW_C8V","FIELDSC8V")

oView:SetOwnerView("VIEW_T10","GRIDT10")
oView:SetOwnerView("VIEW_T11","GRIDT11")

/*-----------------------------------------------------------------------------------
Esconde campos de controle interno
-------------------------------------------------------------------------------------*/
oStruT10:RemoveField('T10_ID')
oStruT11:RemoveField('T11_ID')

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8V,"C8V")
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel

Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Felipe C. Seolin
@Since 24/09/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local aModels := {}

Begin Transaction

	aAdd(aModels, {'MODEL_C8V',1})
	aAdd(aModels, {'MODEL_T10',2})
	aAdd(aModels, {'MODEL_T11',2})
	IntESocial(oModel,aModels,4)
	
End Transaction

Return( .T. )

//-------------------------------------------------------------------
/*
{Protheus.doc} TAF235Grv

Funcao de gravacao para atender o registro S-1030 (Tabela de Cargos)

@Parametros:
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP, de onde as informacoes deverao ser importadas
oXML   -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )

@Return
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as
          informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao

@author Felipe C. Seolin
@since 26/09/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function TAF235Grv( cLayout, nOpc, cFilEv, oXML )

Local cTagOper   := ""
Local cCmpsNoUpd := "|C8V_FILIAL|C8V_ID|C8V_VERSAO|C8V_DTINI|C8V_DTFIN|C8V_VERANT|C8V_PROTUL|C8V_PROTPN|C8V_EVENTO|C8V_STATUS|C8V_ATIVO|"
Local cCabec     := "/eSocial/evtTabCargo/infoCargo"
Local cValChv    := ""
Local cNewDtIni  := ""
Local cNewDtFin  := ""
Local nIndChv    := 2
Local nIndIDVer  := 1
Local nI         := 0
Local lRet       := .F.
Local aIncons    := {}
Local aRules     := {}
Local aChave     := {}
Local aNewData   := { Nil, Nil }
Local oModel     := Nil

Private oDados    := {}
Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

oDados := oXML

If nOpc == 3
	cTagOper := "/inclusao"
ElseIf nOpc == 4
	cTagOper := "/alteracao"
ElseIf nOpc == 5
	cTagOper := "/exclusao"
EndIf

//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideCargo/codCargo", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	aAdd( aChave, { "C", "C8V_CODIGO", cValChv, .T.} )
	nIndChv := 5
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideCargo/iniValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	aAdd( aChave, { "C", "C8V_DTINI", cValChv, .T. } )
	nIndChv := 6
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideCargo/fimValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	aAdd( aChave, { "C", "C8V_DTFIN", cValChv, .T.} )
	nIndChv := 2
EndIf

If nOpc == 4
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )		
		aNewData[1] := cNewDtIni 
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '', 'C', .F., @aIncons, .F., '', '' )		
		aNewData[2] := cNewDtFin 
	EndIf			
EndIf

Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "C8V", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA235", cCmpsNoUpd, nIndIDVer, .T., aNewData )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF235Rul( cTagOper )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
			 	oModel:LoadValue( "MODEL_C8V", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., , aRules[ nI, 01 ] ) )
			Next nI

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
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil

Return{ lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF235Rul

Regras para gravacao das informacoes do registro S-1030 do E-Social

@Param
cTagOper - Tag de indicacao da operacao

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 26/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF235Rul( cTagOper )

Local aRull  := {}
Local cCabec := "/eSocial/evtTabCargo/infoCargo"

aAdd( aRull, { "C8V_CODIGO", cCabec + cTagOper + "/ideCargo/codCargo"                          , "C", .F. } ) //codCargo
aAdd( aRull, { "C8V_DESCRI", cCabec + cTagOper + "/dadosCargo/nmCargo"                       , "C", .F. } ) //nmCargo

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF235Xml

Funcao de geracao do XML para atender o registro S-1030
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1030

@author Felipe C. Seolin
@since 23/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF235Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1030"
Local cReg     := "TabCargo"
Local cEvento  := ""
Local cDtIni   := ""
Local cDtFin   := ""
Local cId := ""
Local cVerAnt := ""

Default lJob := .F.

If C8V->C8V_EVENTO $ "I|A"

	If C8V->C8V_EVENTO == "A"
		cEvento := "alteracao"


		cId := C8V->C8V_ID 
		cVerAnt := C8V->C8V_VERANT
		
		BeginSql alias 'C8VTEMP'
			SELECT C8V.C8V_DTINI,C8V.C8V_DTFIN
			FROM %table:C8V% C8V
			WHERE C8V.C8V_FILIAL= %xfilial:C8V% AND
			C8V.C8V_ID = %exp:cId% AND C8V.C8V_VERSAO = %exp:cVerAnt% AND 
			C8V.%notDel%
		EndSql  
		
		//***********************************************************************************
		//Tratamento do formato da data (C8V_DTINI e C8V_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(('C8VTEMP')->C8V_DTINI,3,4) +"-"+ Substr(('C8VTEMP')->C8V_DTINI,1,2)
		
		If ! Empty(('C8VTEMP')->C8V_DTFIN)
			cDtFin := Substr(('C8VTEMP')->C8V_DTFIN,3,4) +"-"+ Substr(('C8VTEMP')->C8V_DTFIN,1,2)
		EndIF
		//-----------

		
		('C8VTEMP')->( DbCloseArea() )

	Else
		cEvento := "inclusao"

	
		//***********************************************************************************
		//Tratamento do formato da data (C8V_DTINI e C8V_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(C8V->C8V_DTINI,3,4) +"-"+ Substr(C8V->C8V_DTINI,1,2)
		
		if ! Empty(C8V->C8V_DTFIN)
			cDtFin := Substr(C8V->C8V_DTFIN,3,4) +"-"+ Substr(C8V->C8V_DTFIN,1,2)
		EndIF
		//-----------
		
	EndIf

	cXml +=			"<infoCargo>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideCargo>"
	cXml +=						xTafTag("codCargo",C8V->C8V_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)
	
	If ! Empty(cDtFin)
		cXml +=				xTafTag("fimValid",cDtFin)
	EndIf
	
	cXml +=					"</ideCargo>"
	cXml +=					"<dadosCargo>"
	cXml +=						xTafTag("nmCargo",C8V->C8V_DESCRI)
	cXml +=						xTafTag("codCBO",C8V->C8V_CODCBO)
	
	T10->(DbSetOrder(1))
	If T10->(MsSeek(xFilial("T10") + C8V->C8V_ID + C8V->C8V_VERSAO))	

		cXml +=						"<cargoPublico>"
		cXml +=							xTafTag("acumCargo",T10->T10_ACUMCG)
		cXml +=							xTafTag("contagemEsp",T10->T10_CONESP)
		cXml +=							xTafTag("dedicExcl",T10->T10_DEDEXC)
		T11->(DbSetOrder(1))
		If T11->(MsSeek(xFilial("T11") + T10->T10_ID + T10->T10_VERSAO + T10->T10_ACUMCG))	
			cXml +=							"<leiCargo>"
			cXml +=								xTafTag("nrLei",T11->T11_NRLEI)
			cXml +=								xTafTag("dtLei",T11->T11_DTLEI)	
			cXml +=								xTafTag("sitCargo",T11->T11_SITCGO)
			cXml +=							"</leiCargo>"
		EndIf
	
		cXml +=						"</cargoPublico>"
	EndIf
	
	cXml +=					"</dadosCargo>"

	If C8V->C8V_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",Substr(C8V->C8V_DTINI,3,4) +"-"+ Substr(C8V->C8V_DTINI,1,2))
		If ! Empty(C8V->C8V_DTFIN)
			cXml +=					xTafTag("fimValid",Substr(C8V->C8V_DTFIN,3,4) +"-"+ Substr(C8V->C8V_DTFIN,1,2))
		EndIF
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoCargo>"

ElseIf C8V->C8V_EVENTO == "E"



	cXml +=			"<infoCargo>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideCargo>"
	cXml +=						xTafTag("codCargo",C8V->C8V_CODIGO)
	cXml +=						xTafTag("iniValid",Substr(C8V->C8V_DTINI,3,4) +"-"+ Substr(C8V->C8V_DTINI,1,2))
	If ! Empty(C8V->C8V_DTFIN)
			cXml +=					xTafTag("fimValid",Substr(C8V->C8V_DTFIN,3,4) +"-"+ Substr(C8V->C8V_DTFIN,1,2))
	EndIF
	cXml +=					"</ideCargo>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoCargo>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8V",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF235Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF235Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local cChave   := ""
Local cStatus  := ""
Local lValida  := .F.
Local aDadosUtil := {} 

Local cT10Key := ""
Local cT11Key := ""

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8V->( Recno() )

lValida := ( C8V->C8V_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C8V_ID", "000305", "C8V", nRecno }) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else

	If C8V->C8V_EVENTO == "I"
		xVldRegra("C8V","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8V")
	ElseIf C8V->C8V_EVENTO == "A"
		xVldRegra("C8V","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C8V")
		xVldRegra("C8V","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C8V")

	ElseIf C8V->C8V_EVENTO == "E"
		xVldRegra("C8V","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C8V")

	EndIf
	
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C8V->C8V_DTINI,1,2) + "/" + Substr(C8V->C8V_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C8V->C8V_DTFIN,1,2) + "/" + Substr(C8V->C8V_DTFIN,3,4))), C8V->C8V_FILIAL})
		 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",aLogErro, aDadosUtil,"C8V")       
	     
	//Tag obrigatoria para a geracao do XML

	If Empty(C8V->C8V_DTINI)
		aAdd(aLogErro,{"C8V_DTINI","000009","C8V",nRecno}) //STR0009 - "Data Inconsistente ou Vazia"
	ElseIf !xVldFormDt(C8V->C8V_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C8V_DTINI", "000432", "C8V", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	If Empty(C8V->C8V_DESCRI)
		aAdd(aLogErro,{"C8V_DESCRI","000010","C8V",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf    

	//Campos nao obrigatorios serao validados somente se nao estiverem vazios
	If !Empty(C8V->C8V_DTFIN)
		If C8V->C8V_DTFIN < C8V->C8V_DTINI
			aAdd(aLogErro,{"C8V_DTFIN","000294","C8V",nRecno}) //STR0294 - "A Data Final ( Se Informada ) deve ser posterior a Data Inicial"
		EndIf
		If !xVldFormDt(C8V->C8V_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C8V_DTFIN", "000432", "C8V", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	If Empty(C8V->C8V_CODIGO)
		AADD(aLogErro,{"C8V_CODIGO","000010","C8V",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If Upper(Substr(C8V->C8V_CODIGO,1,7)) = "ESOCIAL"
			AADD(aLogErro,{"C8V_CODIGO","000597","C8V",nRecno }) // "O código atribuído não pode conter a expressão 'eSocial' nas 7 (sete) primeiras posições." 
		EndIf
	EndIf

	//Consulta padrão
	If Empty(C8V->C8V_CODCBO)
		Aadd(aLogErro,{"C8V_CODCBO","000001","C8V",nRecno}) //STR0001 - "Campo inconsistente ou vazio."
	Else
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C8V->C8V_CODCBO
		xVldECFTab("C8Z",cChave,1,,@aLogErro,{ "C8V","C8V_CODCBO", nRecno })
	EndIf

	
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³INICIO T10³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
	
	T10->(DBSetOrder(1))
	cT10Key := C8V->C8V_ID
	If T10->( MsSeek( xFilial("T10") + cT10Key ) )
	
		If Empty(T10->T10_ACUMCG)
				Aadd(aLogErro,{"T10_ACUMCG","000010","T10",nRecno}) //STR000010 - "Campo inconsistente ou vazio."
		Else 
			If !(T10->T10_ACUMCG $ "1|2|3|4")
				AADD(aLogErro,{"T10_ACUMCG","000006", "T10", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
			EndIf	
		EndIf 
		
		If Empty(T10->T10_CONESP)
				Aadd(aLogErro,{"T10_CONESP","000010","T10",nRecno}) //STR000010 - "Campo inconsistente ou vazio."
		Else 
			If !(T10->T10_CONESP $ "1|2|3")
				AADD(aLogErro,{"T10_CONESP","000006", "T10", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
			EndIf	
		EndIf	 		
		
		If Empty(T10->T10_DEDEXC)
				Aadd(aLogErro,{"T10_DEDEXC","000010","T10",nRecno}) //STR000010 - "Campo inconsistente ou vazio."
		Else 
			If !(T10->T10_DEDEXC $ "1|2")
				AADD(aLogErro,{"T10_DEDEXC","000006", "T10", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
			EndIf	
		EndIf	
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄ¿
	//³INICIO T11³
	//ÀÄÄÄÄÄÄÄÄÄÄÙ
	
	T11->( DBSetOrder(1))
	cT11Key := T10->T10_ID
	If T11->( MsSeek( xFilial("T11") + cT11Key ) )
		If Empty(T11->T11_NRLEI)
				Aadd(aLogErro,{"T11_NRLEI","000010","T11",nRecno}) //STR000010 - "Campo inconsistente ou vazio."
		EndIf 
		
		If Empty(T11->T11_DTLEI)
				Aadd(aLogErro,{"T11_DTLEI","000009","T11",nRecno}) //STR000009 - "Data inconsistente ou vazia."
		EndIf	 		
		
		If Empty(T11->T11_SITCGO)
				Aadd(aLogErro,{"T11_SITCGO","000010","T11",nRecno}) //STR000010 - "Campo inconsistente ou vazio."
		Else 
			If !(T11->T11_SITCGO $ "1|2|3")
				AADD(aLogErro,{"SITCGO","000006", "T11", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
			EndIf	
		EndIf	
	
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C8V",.F.)
		C8V->C8V_STATUS := cStatus
		C8V->(MsUnlock())
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar³
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

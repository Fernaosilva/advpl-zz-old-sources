#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA253.CH'

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA253
Cadastro MVC para atender o registro S - 1005 (Tabela de Estabelecimentos) do e-Social.

@author Leandro Prado 
@since 26/08/2013adm
@version 1.0
/*/
//----------------------------------------------------------------------
Function TAFA253()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Tabela de Estabelecimentos
oBrw:SetAlias( 'C92' )
oBrw:SetMenuDef( 'TAFA253' )
oBrw:SetFilterDefault( "C92_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)

oBrw:AddLegend( "C92_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C92_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C92_EVENTO == 'E' ", "RED"   , STR0008 ) //"Registro Excluído"

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 26/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF253Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf253Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C92', 'TAFA253' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA253' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA253" , , aFuncao ) 
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 26/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC92 := FWFormStruct( 1, 'C92' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel   := MPFormModel():New("TAFA235",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC92:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C92', /*cOwner*/, oStruC92)
oModel:GetModel( 'MODEL_C92' ):SetPrimaryKey({ 'C92_TPINSC' , 'C92_NRINSC' , 'C92_DTINI' , 'C92_DTFIN' })

Return oModel             

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 26/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA253' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC92 := FWFormStruct( 2, 'C92' )// Cria a estrutura a ser usada na View
Local oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C92', oStruC92, 'MODEL_C92' )

oView:EnableTitleView( 'VIEW_C92',  STR0001 ) //Tabela de Estabelecimentos

oView:CreateHorizontalBox( 'FIELDSC92', 100 )

oView:SetOwnerView( 'VIEW_C92', 'FIELDSC92' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC92, 'C92')
EndIf

Return oView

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

	aAdd(aModels, {'MODEL_C92',1})
	IntESocial(oModel,aModels,5)
	
End Transaction

Return (.T.)


//-------------------------------------------------------------------
/*
{Protheus.doc} TAF253Grv
Funcao de gravacao para atender o registro S-1005 (Tabela de Estabelecimentos)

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


Function TAF253Grv( cLayout, nOpc, cFilEv, oXML )

Local cTagOper    := ""
Local cCmpsNoUpd  := "|C92_FILIAL|C92_ID|C92_VERSAO|C92_DTINI|C92_DTFIN|C92_VERANT|C92_PROTUL|C92_PROTPN|C92_EVENTO|C92_STATUS|C92_ATIVO|"
Local cCabec      := "/eSocial/evtTabEstab/infoEstab"
Local cValChv     := ""
Local cNewDtIni   := ""
Local cNewDtFin   := ""
Local nIndex      := 2
Local nIndIDVer   := 1
Local nI          := 0
Local lRet        := .F.
Local aIncons     := {}
Local aRules      := {}
Local aChave      := {}
Local aNewData   := { Nil, Nil }
Local oModel      := Nil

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

//Verificar se o tipo de inscricao foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/tpInscricao', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C92_TPINSC", cValChv, .T.} )
	nIndex := 6 //C92_FILIAL+C92_TPINSC+C92_NRINSC+C92_ATIVO                                                                                                                      
EndIf

//Verificar se o numero de inscricao foi informado para a chave( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/nrInscricao', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C92_NRINSC", cValChv, .T. } )
	nIndex := 6 //C92_FILIAL+C92_TPINSC+C92_NRINSC+C92_ATIVO                                                                                                                      
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/iniValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C92_DTINI", cValChv, .T. } )
	nIndex := 7 //C92_FILIAL+C92_TPINSC+C92_NRINSC+C92_DTINI+C92_ATIVO                                                                                                      
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideEstab/fimValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C92_DTFIN", cValChv, .T.} )
	nIndex := 2 //C92_FILIAL+ C92_TPINSC+ C92_NRINSC+C92_DTINI+C92_DTFIN+C92_ATIVO                                                                                    
EndIf

If nOpc == 4
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtIni )
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtFin )
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Funcao para validar se a operacao desejada pode ser realizada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Begin Transaction
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "C92", nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA253", cCmpsNoUpd, nIndIDVer, .T., aNewData )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF253Rul( cTagOper )
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
			 	oModel:LoadValue( "MODEL_C92", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., ,aRules[ nI, 01 ] ) )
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
/*/{Protheus.doc} TAF253Rul

Regras para gravacao das informacoes do registro S-1005 do E-Social

@Param
cTagOper - Tag de indicacao da operacao

@Return
aRull - Regras para a gravacao das informacoes

@author Felipe C. Seolin
@since 26/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF253Rul( cTagOper )

Local aRull   := {}
Local cCabec  := "/eSocial/evtTabEstab/infoEstab"

aAdd( aRull, { "C92_TPINSC", cCabec + cTagOper + "/ideEstab/tpInscricao"      , "C", .F. } ) //tpInscricao
aAdd( aRull, { "C92_NRINSC", cCabec + cTagOper + "/ideEstab/nrInscricao"      , "C", .F. } ) //nrInscricao

aAdd( aRull, { "C92_CNAE"  , cCabec + cTagOper + "/dadosEstab/cnaePrep", "C", .F. } ) //cnaePrep
aAdd( aRull, { "C92_ALQRAT", cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRat", "N", .F. } ) //aliqRat
aAdd( aRull, { "C92_AJURAT", cCabec + cTagOper + "/dadosEstab/aliqGilrat/aliqRatAjustada", "N", .F. } ) //aliqRatAjustada
aAdd( aRull, { "C92_FAP", cCabec + cTagOper + "/dadosEstab/aliqGilrat/fap", "N", .F. } ) //fap
aAdd( aRull, { "C92_SUBPAT", cCabec + cTagOper + "/dadosEstab/infoObra/indSubstPatrObra", "C", .F. } ) //indSubstPatronalObra 



Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Xml
Funcao de geracao do XML para atender o registro S-1005
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1005

@author Felipe C. Seolin
@since 24/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF253Xml(cAlias,nRecno,nOpc,lJob)	

Local cXml     := ""
Local cLayout  := "1005"
Local cReg     := "TabEstab"
Local cEvento  := ""
Local cDtIni   := ""
Local cDtFin   := ""
Local cId 		:= ""
Local cVerAnt := ""
Local cTpProc	:= ""


Default lJob := .F.

If C92->C92_EVENTO $ "I|A"

	If C92->C92_EVENTO == "A"
		cEvento := "alteracao"

		cId := C92->C92_ID 
		cVerAnt := C92->C92_VERANT
		
		BeginSql alias 'C92TEMP'
			SELECT C92.C92_DTINI,C92.C92_DTFIN
			FROM %table:C92% C92
			WHERE C92.C92_FILIAL= %xfilial:C92% AND
			C92.C92_ID = %exp:cId% AND C92.C92_VERSAO = %exp:cVerAnt% AND 
			C92.%notDel%
		EndSql  
		
		//***********************************************************************************
		//Tratamento do formato da data (C92_DTINI e C92_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(('C92TEMP')->C92_DTINI,3,4) +"-"+ Substr(('C92TEMP')->C92_DTINI,1,2)
		If ! Empty(('C92TEMP')->C92_DTFIN)
			cDtFin := Substr(('C92TEMP')->C92_DTFIN,3,4) +"-"+ Substr(('C92TEMP')->C92_DTFIN,1,2)
		EndIf
		//-----------

		('C92TEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
			
		//***********************************************************************************
		//Tratamento do formato da data (C92_DTINI e C92_DTFIN) para geração do XML de acordo 
		//com a nova fomulação do eSocial. Formato: AAAA-MM 
		//***********************************************************************************
		cDtIni := Substr(C92->C92_DTINI,3,4) +"-"+ Substr(C92->C92_DTINI,1,2)
		If ! Empty(C92->C92_DTFIN)
			cDtFin := Substr(C92->C92_DTFIN,3,4) +"-"+ Substr(C92->C92_DTFIN,1,2)
		EndIF
		//-----------
		
	EndIf
	
	cXml +=			"<infoEstab>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideEstab>"
	cXml +=						xTafTag("tpInsc",C92->C92_TPINSC)
	cXml +=						xTafTag("nrInsc",C92->C92_NRINSC)
	cXml +=						xTafTag("iniValid",cDtIni)

	If ! Empty(cDtFin)
		cXml +=				xTafTag("fimValid",cDtFin)
	EndIf
	
	cXml +=					"</ideEstab>"
	cXml +=					"<dadosEstab>"
	cXml +=							xTafTag("cnaePrep",C92->C92_CNAE)
	cXml +=						"<aliqGilrat>"
	cXml +=							xTafTag("aliqRat",C92->C92_ALQRAT)
	If ! Empty(C92->C92_FAP)
		cXml +=							xTafTag("fap",C92->C92_FAP,PesqPict("C92","C92_FAP"))
	EndIf
	
	If ! Empty(C92->C92_AJURAT)
		cXml +=							xTafTag("aliqRatAjust",C92->C92_AJURAT,PesqPict("C92","C92_AJURAT"))
	EndIf
	
	If ! Empty(C92->C92_PRORAT)
		cTpProc:= Posicione("C93",5,xFilial("C93")+C92->C92_PRORAT+"1","C93_TPPROC")
		cXml +=								"<procAdmJudRat>"
		cXml +=									xTafTag("tpProc",Iif(cTpProc == "A", "1", "2"))																						
		cXml +=									xTafTag("nrProc",alltrim(Posicione("C93",5,xFilial("C93")+C92->C92_PRORAT+"1","C93_NRPROC")))
		cXml +=								"</procAdmJudRat>"
	EndIf
			
	If 	! Empty(C92->C92_PROFAP)	
		cTpProc:= Posicione("C93",5,xFilial("C93")+C92->C92_PROFAP+"1","C93_TPPROC")
		cXml +=								"<procAdmJudFap>"
		cXml +=									xTafTag("tpProc",Iif(cTpProc == "A", "1", "2"))
		cXml +=									xTafTag("nrProc",alltrim(Posicione("C93",5,xFilial("C93")+C92->C92_PROFAP+"1","C93_NRPROC")))
		cXml +=								"</procAdmJudFap>"		
	EndIf
	
	cXml +=						"</aliqGilrat>"
	
	If ! Empty(C92->C92_SUBPAT)	
		cXml +=						"<infoObra>"
		cXml +=							xTafTag("indSubstPatrObra",C92->C92_SUBPAT)
		cXml +=						"</infoObra>"	
	EndIf
	
	cXml +=					"</dadosEstab>"
	
	If C92->C92_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",Substr(C92->C92_DTINI,3,4) +"-"+ Substr(C92->C92_DTINI,1,2))
		
		If ! Empty(C92->C92_DTFIN)
			cXml +=					xTafTag("fimValid",Substr(C92->C92_DTFIN,3,4) +"-"+ Substr(C92->C92_DTFIN,1,2))
		EndIf
		
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoEstab>"

ElseIf C92->C92_EVENTO == "E"		
	cXml +=			"<infoEstab>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideEstab>"
	cXml +=						xTafTag("tpInsc",C92->C92_TPINSC)
	cXml +=						xTafTag("nrInsc",C92->C92_NRINSC)
	cXml +=						xTafTag("iniValid",Substr(C92->C92_DTINI,3,4) +"-"+ Substr(C92->C92_DTINI,1,2))
	
	If ! Empty(C92->C92_DTFIN)
		cXml +=						xTafTag("fimValid",Substr(C92->C92_DTFIN,3,4) +"-"+ Substr(C92->C92_DTFIN,1,2))
	EndIf
	
	cXml +=					"</ideEstab>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoEstab>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C92",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF253Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 09/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF253Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro  := {}
Local cChave    := ""
Local cStatus   := ""
Local lValida   := .F.
Local aDadosUtil	:= {}

Default lJob    := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C92->( Recno() )

lValida := ( C92->C92_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"C92","000305", "C92", nRecno }) //STR305 - "Registros que já foram transmitidos ao Fisco, não podem ser validados"
Else

	If C92->C92_EVENTO == "I"
		xVldRegra("C92","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C92")
	ElseIf C92->C92_EVENTO == "A"
		xVldRegra("C92","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C92",)
		xVldRegra("C92","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,, "C92")
	ElseIf C92->C92_EVENTO == "E"
		xVldRegra("C92","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C92")
	EndIf

	aAdd(aDadosUtil, {xFunDtPer(C92->C92_DTINI), xFunDtPer(C92->C92_DTFIN,.T.), C92->C92_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil,"C92") 

	//Tag obrigatoria para a geracao do XML
	If Empty(C92->C92_TPINSC)
		aAdd(aLogErro,{"C92_TPINSC","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	Else
		If !(C92->C92_TPINSC $ "1234")
			aAdd(aLogErro,{"C92_TPINSC","000006","C92",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
	EndIf

	If Empty(C92->C92_NRINSC)
		aAdd(aLogErro,{"C92_NRINSC","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
	EndIf

	If Empty(C92->C92_DTINI)
		aAdd(aLogErro,{"C92_DTINI","000009","C92",nRecno}) //STR0009 - "Data Inconsistente ou Vazia"
	ElseIf !xVldFormDt(C92->C92_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C92_DTINI", "000432", "C92", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf

	If AllTrim(C92->C92_TPINSC) == "4"
		If Empty(C92->C92_CNAE)
			aAdd(aLogErro,{"C92_CNAE","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf

		If Empty(C92->C92_ALQRAT)
			aAdd(aLogErro,{"C92_ALQRAT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		EndIf

		If Empty(C92->C92_AJURAT)
			aAdd(aLogErro,{"C92_AJURAT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
		Else
			If !(C92->C92_AJURAT == C92->C92_ALQRAT * C92->C92_FAP)
				aAdd(aLogErro,{"C92_AJURAT","000010","C92",nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"
			EndIf
		EndIf
	EndIf

	//Campos nao obrigatorios serao validados somente se nao estiverem vazios

	If !Empty(C92->C92_DTFIN)
		If (Len(C92->C92_DTFIN) < 6) .Or. (xFunDtPer(C92->C92_DTFIN,.T.) < xFunDtPer(C92->C92_DTINI))
			AADD(aLogErro,{"C92_DTFIN","000004", "C92", nRecno}) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C92->C92_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C92_DTFIN", "000432", "C92", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C92",.F.)
		C92->C92_STATUS := cStatus
		C92->(MsUnlock())
	EndIf
EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

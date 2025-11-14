#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TAFA246.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA246
Tabela de Lotações - S-1020

@author Leandro Prado
@since 23/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAFA246()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription( STR0001 ) //Tabela de Lotações
oBrw:SetAlias( 'C99')
oBrw:SetMenuDef( 'TAFA246' )
oBrw:SetFilterDefault( "C99_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "C99_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C99_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C99_EVENTO == 'E' ", "RED"   , STR0008 ) //"Registro Excluído"

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Leandro Prado
@since 23/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                                            
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF246Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf246Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C99', 'TAFA246' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA246' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA246" , , aFuncao)
EndIf                                                                     
Return( aRotina )      
//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Leandro Prado
@since 23/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------     
Static Function ModelDef()	
Local oStruC99 := FWFormStruct( 1, 'C99' )// Cria a estrutura a ser usada no Modelo de Dados
Local oStruT03 := FWFormStruct( 1, 'T03' )// Cria a estrutura a ser usada no Modelo de Dados
Local oModel := MPFormModel():New('TAFA246',,,{|oModel| SaveModel(oModel)} )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC99:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'MODEL_C99', /*cOwner*/, oStruC99)
oModel:AddGrid("MODEL_T03","MODEL_C99",oStruT03)

oModel:GetModel("MODEL_T03"):SetOptional(.T.)

oModel:GetModel("MODEL_T03"):SetUniqueLine({"T03_FPAS","T03_IDPROC"})

oModel:SetRelation("MODEL_T03",{ {"T03_FILIAL","xFilial('T03')"}, {"T03_ID","C99_ID"}, {"T03_VERSAO","C99_VERSAO"} },T03->(IndexKey(1)) )

oModel:GetModel( 'MODEL_C99' ):SetPrimaryKey( { 'C99_FILIAL', 'C99_CODIGO' , 'C99_DTINI', 'C99_DTFIN' } )


Return oModel             


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Leandro Prado
@since 23/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel		:= FWLoadModel( 'TAFA246' )// objeto de Modelo de dados baseado no ModelDef() do fonte informado
Local oStruC99		:= FWFormStruct( 2, 'C99' )// Cria a estrutura a ser usada na View
Local oStruT03		:= FWFormStruct( 2, 'T03' )// Cria a estrutura a ser usada na View
Local oView		:= FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_C99', oStruC99, 'MODEL_C99' )
oView:EnableTitleView( 'VIEW_C99',  STR0001 ) //Tabela de Lotações

oView:AddGrid("VIEW_T03",oStruT03,"MODEL_T03")
oView:EnableTitleView("VIEW_T03",STR0010) //"Processos Judiciais Terceiros"

oView:CreateHorizontalBox( 'FIELDSC99',40 )
oView:CreateHorizontalBox("T03",60)

oView:SetOwnerView('VIEW_C99', 'FIELDSC99' )
oView:SetOwnerView("VIEW_T03","T03")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC99, 'C99')
EndIf

Return oView
///-------------------------------------------------------------------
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
	aAdd( aModels,{'MODEL_C99',1})
	aAdd( aModels,{'MODEL_T03',2})
	
	IntESocial( oModel, aModels, 4)
	End Transaction
	
Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF246Xml
Funcao de geracao do XML para atender o registro S-1020
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Leandro Prado
@since 20/09/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF246Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "1020"
Local cEvento	:= ""
Local cReg		:= "TabLotacao"
Local cDtIni	:= ""
Local cDtFin	:= ""
Local cRecno	:= ""
Local cInfEvt	:= C99->C99_VERSAO
Local cId := ""
Local cVerAnt := ""


If C99->C99_EVENTO $ "I|A"

	If C99->C99_EVENTO == "A"
		cEvento := "alteracao"

		cId := C99->C99_ID 
		cVerAnt := C99->C99_VERANT
		
		BeginSql alias 'C99TEMP'
			SELECT C99.C99_DTINI,C99.C99_DTFIN
			FROM %table:C99% C99
			WHERE C99.C99_FILIAL= %xfilial:C99% AND
			C99.C99_ID = %exp:cId% AND C99.C99_VERSAO = %exp:cVerAnt% AND 
			C99.%notDel%
		EndSql  
		cDtIni := ('C99TEMP')->C99_DTINI
		cDtFIN := ('C99TEMP')->C99_DTFIN
		
		('C99TEMP')->( DbCloseArea() )

	Else
		cEvento := "inclusao"
		cDtIni  := C99->C99_DTINI
		cDtFin  := Iif(Empty(C99->C99_DTFIN), "", C99->C99_DTFIN) //Faço o Iif pois se a data estiver vazia a string recebia '  -  -   '
	EndIf

	cXml +=			"<infoLotacao>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideLotacao>"
	cXml +=						xTafTag("codLotacao",C99->C99_CODIGO)
	cXml +=						xTafTag("iniValid",SubStr(cDtIni,3,4) + "-" + SubStr(cDtIni,1,2))
	
	If !Empty(cDtFin)
		cXml +=						xTafTag("fimValid",SubStr(cDtFin,3,4) + "-" + SubStr(cDtFin,1,2))
	EndIf
	
	cXml +=					"</ideLotacao>"
	cXml +=					"<dadosLotacao>"
	cXml +=						xTafTag("tpLotacao",POSICIONE("C8F",1, xFilial("C8F")+C99->C99_TPLOT ,"C8F_CODIGO") )
	
	If !Empty(C99->C99_TPINES)
		cXml +=						xTafTag("tpInsc",C99->C99_TPINES)
	EndIf
	
	If !Empty(C99->C99_NRINES)
		cXml +=						xTafTag("nrInsc",C99->C99_NRINES)	
	EndIf
	
	cXml +=						"<fpasLotacao>"
	C8A->( DbSetOrder( 1 ) )// No caso do FPAS faz o seek para evitar que sejam efetuados dois posicione.
	C8A->( DbSeek ( xFilial("C8A")+C99->C99_FPAS) )
	cXml +=							xTafTag("fpas",C8A->C8A_CDFPAS)
	cXml +=							xTafTag("codTercs",C8A->C8A_CODTER)
	
	
	
	("T03")->( DbSetOrder( 1 ) )
	("T03")->( DbSeek ( xFilial("T03")+C99->C99_ID+C99->C99_VERSAO) )
	
	//Laço para geração dos registros filhos
	While T03->( !Eof()) .And. (xFilial("T03")+T03->T03_ID+T03->T03_VERSAO == xFilial("C99")+C99->C99_ID+C99->C99_VERSAO)
		
	cXml +=							"<infoProcJudTerceiros>"
	cXml +=								"<procJudTerceiro>"
	cXml +=									xTafTag("codTerc", POSICIONE("C8A",1, xFilial("C8A")+T03->T03_FPAS ,"C8A_CODTER"))
	cXml +=									xTafTag("nrProcJud", POSICIONE("C93",1, xFilial("C93")+T03->T03_IDPROC  ,"C93_NRPROC"))
	cXml +=								"</procJudTerceiro>"
	cXml +=							"</infoProcJudTerceiros>"
		
		T03->( dbSkip() )
	EndDo
	
	cXml +=						"</fpasLotacao>"
	
	If POSICIONE("C8F",1, xFilial("C8F")+C99->C99_TPLOT ,"C8F_CODIGO") == "03"
		cXml +=						"<infoEmprParcial>"
		cXml +=							xTafTag("tpInscContrat",C99->C99_TPINCT)
		cXml +=							xTafTag("nrInscContrat",C99->C99_NRINCT)
		cXml +=							xTafTag("tpInscProp",C99->C99_TPINPR)
		cXml +=							xTafTag("nrInscProp",C99->C99_NRINPR)
		cXml +=						"</infoEmprParcial>"
	EndIf
	
		cXml +=					"</dadosLotacao>"
	
	If C99->C99_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",SubStr(C99->C99_DTINI,3,4) + "-" + SubStr(C99->C99_DTINI,1,2))
		
		If !Empty(C99->C99_DTFIN)
			cXml +=					xTafTag("fimValid",SubStr(C99->C99_DTFIN,3,4) + "-" + SubStr(C99->C99_DTFIN,1,2))
		EndIf
		
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoLotacao>"

ElseIf C99->C99_EVENTO == "E"
	cXml +=			"<infoLotacao>"
	cXml +=				"<exclusao>"
	cXml +=					xTafTag("codLotacao",C99->C99_CODIGO)
	cXml +=					xTafTag("iniValid",SubStr(C99->C99_DTINI,3,4) + "-" + SubStr(C99->C99_DTINI,1,2))
	
	If !Empty(C99->C99_DTFIN)
		cXml +=					xTafTag("fimValid",SubStr(C99->C99_DTFIN,3,4) + "-" + SubStr(C99->C99_DTFIN,1,2))
	EndIf
	
	cXml +=				"</exclusao>"
	cXml +=			"</infoLotacao>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C99", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf


Return(cXml)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF246Grv    
Funcao de gravacao para atender o registro S-1020

@parametros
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

@author Leandro Prado
@since 26/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF246Grv( cLayout, nOpc, cFilEv, oXML )    

Local cCmpsNoUpd	:= "|C99_FILIAL|C99_ID|C99_VERSAO|C99_DTINI|C99_DTFIN|C99_VERANT|C99_PROTUL|C99_PROTPN|C99_EVENTO|C99_STATUS|C99_ATIVO|"
Local cValChv		:= ""
Local cNewDtIni	:= ""
Local cNewDtFin	:= ""
Local nIndChv		:= 2
Local nIndIDVer	:= 1
Local nlI       	:= 0
Local lRet			:= .F. 			
Local aIncons		:= {} 			
Local aRules		:= {} 
Local aChave		:= {}
Local aNewData   := { Nil, Nil }
Local oModel		:= Nil 

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 		:= 1 			
Default cFilEv 	:= ""			
Default oXML		:= Nil 			

oDados := oXML	

If nOpc == 3
	cTagOper := "/inclusao"	
ElseIf nOpc == 4
	cTagOper := "/alteracao"	
ElseIf nOpc == 5	
	cTagOper := "/exclusao"
EndIf

//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/ideLotacao/codLotacao", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C99_CODIGO", cValChv, .T.} )
	nIndChv := 5
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/ideLotacao/iniValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C99_DTINI", cValChv, .T. } )
	nIndChv := 6
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/ideLotacao/fimValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C99_DTFIN", cValChv, .T.} )
	nIndChv := 2
EndIf

If nOpc == 4	
	If oDados:XPathHasNode( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtIni )
	EndIf
	
	If oDados:XPathHasNode( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtFin )
	EndIf
EndIf

Begin Transaction	
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( "C99", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA246", cCmpsNoUpd, nIndIDVer, .T., aNewData )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF246Rul( cTagOper )

		   	oModel:LoadValue( "MODEL_C99", "C99_FILIAL", C99->C99_FILIAL )															
	            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_C99", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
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
/*/{Protheus.doc} TAF246Rul           

Regras para gravacao das informacoes do registro S-1020 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Leandro Prado
@since 26/09/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------

Static Function TAF246Rul( cTagOper )
                                 
Local aRull := {}          

Aadd( aRull, { "C99_CODIGO", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/ideLotacao/codLotacao", "C", .F. } )    
Aadd( aRull, { "C99_TPLOT",  +;
				 FGetIdInt( "tpLotacao", "",+;
				 "/eSocial/evtTabLotacao/infoLotacao/" + cTagOper + "/dadosLotacao/tpLotacao"), "C", .T. } )   
Aadd( aRull, { "C99_TPINES", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/tpInsc", "C", .F. } )
Aadd( aRull, { "C99_NRINES", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/nrInsc", "C", .F. } )    	 
  	
Aadd( aRull, {"C99_FPAS",  +;
				FGetIdInt( "fpas", "codTercs", +;
				"/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/fpasLotacao/fpas", +;
				"/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/fpasLotacao/codTercs"), "C", .T. } ) 
Aadd( aRull, { "C99_TPINCT", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/infoEmprParcial/tpInscContrat", "C", .F. } ) 	
Aadd( aRull, { "C99_NRINCT", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/infoEmprParcial/nrInscContrat", "C", .F. } ) 	
Aadd( aRull, { "C99_TPINPR", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/infoEmprParcial/tpInscProp", "C", .F. } ) 	
Aadd( aRull, { "C99_NRINPR", "/eSocial/evtTabLotacao/infoLotacao" + cTagOper + "/dadosLotacao/infoEmprParcial/nrInscProp", "C", .F. } ) 	

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf246Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacões caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Leandro Prado
@since 07/09/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf246Vld(cAlias,nRecno,nOpc,lJob)

Local aCampos    := {} //{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
Local aLogErro   := {} 
Local cChave     := ""
Local aDadosUtil := {}

                 
Default lJob		:= .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C99->( Recno() )
                 
If (C99->C99_STATUS $ (' 1'))                  
	//Validações das regras genéricas:    
	If C99->C99_EVENTO == "E"
		xVldRegra("C99","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C99")
	ElseIF C99->C99_EVENTO == "A"  
		xVldRegra("C99","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C99") 
		xVldRegra("C99","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C99") 
	ElseIF C99->C99_EVENTO == "I"  
		xVldRegra("C99","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C99")
	EndIf  

    aAdd(aDadosUtil, {xFunDtPer(C99->C99_DTINI), xFunDtPer(C99->C99_DTFIN,.T.), C99->C99_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "C99") 
	
	("C8F")->(DBSetOrder(1))
	("C8F")->( MsSeek(xFilial("C8F") + C99->C99_TPLOT) )
	
	If (C8F->C8F_CODIGO $ "0222")
		/***********************REGRA_TABLOTACAO_VALIDA_CNO_PROPRIO*********************************************	
		**Se o tipo de lotação indicar obra própria [02,22], o CNO informado no campo {nrInsc} deve      ** 
		**pertencer ao contribuinte. 			    																    **
		*******************************************************************************************************/
		//Não temos certeza dessa regra. Demétrio aconselhou a verificar se C99_NRINES está contido em C99_NRINCT.
		If (C99->C99_TPINES $ "4") .And. !(ALLTRIM(C99->C99_NRINES) $ C99->C99_NRINCT)  
			AADD(aLogErro,{"C99_NRINES","000006", "C99",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
		
		/***********************REGRA_TABLOTACAO_EXISTE_TABESTAB*********************************************	
		**Para os TIPOS DE LOTAÇÃO correspondentes a "obra própria" (02, 22), o CNO indicado no campo 
		*tpInscricaoEstab deve existir na tabela de ESTABELECIMENTOS/OBRAS.  **
		*******************************************************************************************************/
		("C92")->(DBSetOrder(6))
		If !Empty(C99->C99_NRINES) .AND.  !("C92")->( MsSeek(xFilial("C92") + "4" + C99->C99_NRINES + "1" )) 
			AADD(aLogErro,{"C99_NRINES","000333", "C99",nRecno}) //STR0333 - "Não existe registro correspondente na tabela de estabelecimentos." 
		EndIf
			
	ElseIf (C8F->C8F_CODIGO $ "03")	
		/***********************REGRA_TABLOTACAO_VALIDA_CNO_PARCIAL*********************************************	
		**Se o tipo de lotação indicar empreitada parcial [03], o CNO informado no campo {nrInsc} deve 
		**pertencer ao CNPJ/CPF indicado no campo {nrInscProp}			    																    **
		*******************************************************************************************************/
		//Não temos certeza dessa regra. Demétrio aconselhou a verificar se C99_NRINES está contido em C99_NRINPR.
		If (C99->C99_TPINES $ "4") .And. !(ALLTRIM(C99->C99_NRINES) $ C99->C99_NRINPR)
			AADD(aLogErro,{"C99_NRINES","000006", "C99",nRecno}) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
		

	ElseIf (C8F->C8F_CODIGO $ "0111")
	
		/***********************REGRA_TABLOTACAO_EXISTE_TABESTAB*********************************************	
		**Para os tipos de lotação 01 e 11 (estab da própria empresa), o CNPJ indicado
		* em tpInscricaoEstab devem existir na tabela. 			    																    **
		*******************************************************************************************************/
		("C92")->(DBSetOrder(6))
		If !("C92")->( MsSeek(xFilial("C92") + "1" + C99->C99_NRINES + "1" ))
			AADD(aLogErro,{"C99_NRINES","000333", "C99",nRecno}) //STR0333 - "Não existe registro correspondente na tabela de estabelecimentos." 
		EndIf
	
	ElseIf (C8F->C8F_CODIGO $ "08")
	
		/***********************REGRA_TABLOTACAO_EXISTE_TABOPERPORTUARIO*********************************************	
		**Para o tipo de lotação 08, o CNPJ indicado no campo tpInscricaoEstab deve existir na tabela de
						 OPERADORES PORTUÁRIOS	    																    **
		*******************************************************************************************************/
		("C8W")->(DBSetOrder(2))
		If !("C8W")->( MsSeek(xFilial("C8W") + C99->C99_NRINES ) )
			AADD(aLogErro,{"C99_NRINES","000334", "C99",nRecno}) //STR0334 - "Não existe registro correspondente na tabela de operadores portuários." 
		EndIf
	
	EndIf 
	
	
	If Empty(C99->C99_DTINI)                                           
		//Data obrigatoria para a geracao do XML
		AADD(aLogErro,{"C99_DTINI","000003","C99",nRecno }) 	//STR0003 - "Verifique a data Inicial do Registro" 
	ElseIf !xVldFormDt(C99->C99_DTINI, "MMAAAA")
			Aadd( aLogErro, { "C99_DTINI", "000432", "C99", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	//Valido o campo do tipo DATA
	If !Empty(C99->C99_DTFIN) 
		If (Len(C99->C99_DTFIN) < 6) .Or. (xFunDtPer(C99->C99_DTFIN,.T.) < xFunDtPer(C99->C99_DTINI))
			AADD(aLogErro,{"C99_DTFIN","000004", "C99", nRecno}) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C99->C99_DTFIN, "MMAAAA")
			Aadd( aLogErro, { "C99_DTFIN", "000432", "C99", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf		
	EndIf    
	
	//Valido se campos estão preenchidos
	If Empty(C99->C99_CODIGO) 
		AADD(aLogErro,{"C99_CODIGO","000010", "C99",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"    
	EndIf    
	
	If ((!Empty(C99->C99_NRINCT)) .Or. (!Empty(C99->C99_TPINCT)) .Or. (!Empty(C99->C99_NRINPR)) .Or. (!Empty(C99->C99_TPINPR)))
		//Só valida os campos se pelo menos um deles for diferente de vazio.
		If Empty(C99->C99_NRINCT) 
			AADD(aLogErro,{"C99_NRINCT","000010", "C99", nRecno}) //STR0010 - "Campo Inconsistente ou Vazio"    
		EndIf    
	
		If !(C99->C99_TPINCT $ "1234")
			AADD(aLogErro,{"C99_TPINCT","000006", "C99", nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
		EndIf
		
		If Empty(C99->C99_NRINPR) 
			AADD(aLogErro,{"C99_NRINPR","000010", "C99",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"    
		EndIf    
	
		If !(C99->C99_TPINPR $ "1234")
			AADD(aLogErro,{"C99_TPINPR","000006", "C99",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
		EndIf
	EndIf
	
	//Valido as opçoes dos campos tipo COMBO
	
	If !Empty(C99->C99_TPINES) .AND. !(C99->C99_TPINES $ "13")
		AADD(aLogErro,{"C99_TPINES","000006", "C99",nRecno }) //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"   
	EndIf
	               
	//{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
	aCampos  := {} 
	AADD(aCampos,{"C06_CESOCI",3})	//Valida CAMPO VAZIO
	
	lTpInsc := Empty(Alltrim(C99->C99_TPINES))
	
	cCodLotacao := POSICIONE("C8F",1, xFilial("C8F")+C99->C99_TPLOT ,"C8F_CODIGO")
	If (cCodLotacao == "01" .or. cCodLotacao == "02" .or. cCodLotacao == "07" .or. cCodLotacao == "10";
	.or. cCodLotacao == "22" .or. cCodLotacao == "24" .or. cCodLotacao == "90") .AND. lTpInsc == .F. 

		AADD(aLogErro,{"C99_TPINES","000600", "C99",nRecno }) //STR0600 - "O campo não deve ser preenchido se {tpLotacao} for igual a [01, 02, 07, 10, 22, 24, 90]. "   

	EndIf	
	               
	//{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
	aCampos  := {} 
	AADD(aCampos,{"C8F_CODIGO",3})	//Valida CAMPO VAZIO
	
	If !Empty(C99->C99_TPLOT)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C99->C99_TPLOT
		//xValRegTab("C8F",cChave,1,aCampos,@aLogErro, xFunDtPer(C99->C99_DTINI), { "C99", "C99_TPLOT", nRecno } )
	EndIf	
	               
	//{Campo do registro filho/consulta padrao , opcao de validacao , opcao do combo(opcional)}
	aCampos  := {} 
	AADD(aCampos,{"C8A_CDFPAS",3})	//Valida CAMPO VAZIO
	
	If !Empty(C99->C99_FPAS)
		//Chave de busca na tabela FILHO ou Consulta padrao
		cChave := C99->C99_FPAS
		xValRegTab("C8A",cChave,1,aCampos,@aLogErro, xFunDtPer(C99->C99_DTINI), { "C99", "C99_FPAS", nRecno } )
	EndIf	
	
	//ATUALIZO O STATUS DO REGISTRO
	If Len(aLogErro)>0	
		
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C99",.F.)
	    	C99->C99_STATUS := "1" 
	    C99->( MsUnlock() )    
	Else
		RecLock("C99",.F.)
	    	C99->C99_STATUS := "0" 
	    C99->( MsUnlock() )        
	EndIf

Else
	AADD(aLogErro,{"C99_ID","000305", "C99", nRecno })   
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

	
Return(aLogErro)

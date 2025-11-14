#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA248.CH" 

//--------------------------------------------------------------------
/*/{Protheus.doc} TAFA248
Cadastro de Operadores Portuários - S-1080

@author Anderson Costa
@since 27/08/2013
@version 1.0

/*/ 
//--------------------------------------------------------------------
Function TAFA248()

Local oBrw	:= FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Operadores Portuários"
oBrw:SetAlias( 'C8W')
oBrw:SetMenuDef( 'TAFA248' )
oBrw:SetFilterDefault( "C8W_ATIVO == '1' .Or. (C8W_EVENTO == 'E' .And. C8W_STATUS = '4' .And. C8W_ATIVO = '2')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "C8W_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C8W_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C8W_EVENTO == 'E' .And. C8W_STATUS <> '4' ", "RED"   , STR0008 ) //"Registro excluído não transmitido"
oBrw:AddLegend( "C8W_EVENTO == 'E' .And. C8W_STATUS == '4' .And. C8W_ATIVO = '2' ", "BLACK"   , STR0008 ) //"Registro excluído não transmitido"

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 27/08/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF248Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf248Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C8W', 'TAFA248' )" , "3" } )
aAdd( aFuncao, { "" , "TAFXmlLote( 'C8W', 'S-1080' , 'evtTabOperPort' , 'TAF248Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'C8W' )" , "10" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0009 Action 'VIEWDEF.TAFA248' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA248" , , aFuncao)
EndIf

Return( aRotina )
//------------------------------------------------------------------- 
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC8W  :=  FWFormStruct( 1, 'C8W' )
Local oModel 	:= MPFormModel():New( 'TAFA248' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruC8W:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_C8W', /*cOwner*/, oStruC8W)
oModel:GetModel("MODEL_C8W"):SetPrimaryKey({"C8W_CNPJOP","C8W_DTINI","C8W_DTFIN"})

Return oModel   
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA248")
Local oStruC8W := FwFormStruct(2,"C8W")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_C8W",oStruC8W,"MODEL_C8W")

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruC8W,"C8W")
EndIf

oView:EnableTitleView("VIEW_C8W",STR0001) //"Cadastro de Tabelas de Cargos"
oView:CreateHorizontalBox("FIELDSC8W",100)
oView:SetOwnerView("VIEW_C8W","FIELDSC8W")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC8W,"C8W")
EndIf

Return(oView)
//-------------------------------------------------------------------
/*/{Protheus.doc} TAF248Xml
Funcao de geracao do XML para atender o registro S-1080
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1080

@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF248Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "1080"
Local cEvento	:= ""
Local cReg		:= "TabOperPort"
Local cDtIni  	:= ""
Local cDtFin  	:= ""
Local cRecno  	:= ""
Local cInfEvt 	:= C8W->C8W_VERSAO
Local cId := ""
Local cVerAnt := ""

If C8W->C8W_EVENTO $ "I|A"

	If C8W->C8W_EVENTO == "A"
		cEvento := "alteracao"

		cId := C8W->C8W_ID 
		cVerAnt := C8W->C8W_VERANT
		
		BeginSql alias 'C8WTEMP'
			SELECT C8W.C8W_DTINI,C8W.C8W_DTFIN
			FROM %table:C8W% C8W
			WHERE C8W.C8W_FILIAL= %xfilial:C8W% AND
			C8W.C8W_ID = %exp:cId% AND C8W.C8W_VERSAO = %exp:cVerAnt% AND 
			C8W.%notDel%
		EndSql  
		cDtIni := Substr(('C8WTEMP')->C8W_DTINI,3,4) +"-"+ Substr(('C8WTEMP')->C8W_DTINI,1,2)
		cDtFin := Iif(Empty(('C8WTEMP')->C8W_DTFIN), "",Substr(('C8WTEMP')->C8W_DTFIN,3,4) +"-"+ Substr(('C8WTEMP')->C8W_DTFIN,1,2))

		('C8WTEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
		cDtIni  := Substr(C8W->C8W_DTINI,3,4) +"-"+ Substr(C8W->C8W_DTINI,1,2)
		cDtFin  := Iif(Empty(C8W->C8W_DTFIN), "", Substr(C8W->C8W_DTFIN,3,4) +"-"+ Substr(C8W->C8W_DTFIN,1,2)) //Faço o Iif pois se a data estiver vazia a string recebia '  -  -   '
	EndIf

	cXml +=			"<infoOperPortuario>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideOperPortuario>"	
	cXml +=						xTafTag("cnpjOpPortuario",C8W->C8W_CNPJOP)
	cXml +=						xTafTag("iniValid",cDtIni)
	cXml +=						xTafTag("fimValid",cDtFin,,.T.)	
	cXml +=					"</ideOperPortuario>"
	cXml +=					"<dadosOperPortuario>"	
	cXml +=						xTafTag("aliqRat",C8W->C8W_ALQRAT,PesqPict("C8W","C8W_ALQRAT"))
	cXml +=						xTafTag("fap",C8W->C8W_FAP,PesqPict("C8W","C8W_FAP"))
	cXml +=						xTafTag("aliqRatAjust",C8W->C8W_ALQAJU,PesqPict("C8W","C8W_ALQAJU"))
	cXml +=					"</dadosOperPortuario>"
	
	If C8W->C8W_EVENTO == "A"		
		If TafAtDtVld("C8W", C8W->C8W_ID, C8W->C8W_DTINI, C8W->C8W_DTFIN, C8W->C8W_VERANT)
			cXml +=			"<novaValidade>"		
			cXml +=				TafGetDtTab(C8W->C8W_DTINI,C8W->C8W_DTFIN)							
			cXml +=			"</novaValidade>"
		EndIf     		
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoOperPortuario>"

ElseIf C8W->C8W_EVENTO == "E"
	cXml +=			"<infoOperPortuario>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideOperPortuario>"
	cXml += 					xTafTag("cnpjOpPortuario",C8W->C8W_CNPJOP)
	cXml +=						TafGetDtTab(C8W->C8W_DTINI,C8W->C8W_DTFIN)	
	cXml +=					"</ideOperPortuario>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoOperPortuario>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C8W", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml) 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF248Grv    
Funcao de gravacao para atender o registro S-1080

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

@author Fabio V. Santana
@since 07/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF248Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    
        
Local cCmpsNoUpd	:= "|C8W_FILIAL|C8W_ID|C8W_VERSAO|C8W_VERANT|C8W_PROTPN|C8W_EVENTO|C8W_STATUS|C8W_ATIVO|"
Local cCabec		:= "/eSocial/evtTabOperPort/infoOperPortuario"
Local cValChv   	:= ""
Local cNewDtIni 	:= ""
Local cNewDtFin 	:= ""
Local cInconMsg 	:= ""
Local cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
Local cChave	 	:= ""
Local cPerIni	 	:= ""
Local cPerFin	 	:= ""
Local cPerIniOri	:= ""

Local nIndChv   	:= 2
Local nIndIDVer 	:= 1
Local nlI       	:= 0  
Local nTamCod	 	:= TamSx3("C8W_CNPJOP")[1]  

Local lRet 		:= .F. 			

Local aIncons		:= {} 			
Local aRules    	:= {} 
Local aChave    	:= {}
Local aNewData  	:= { Nil, Nil }

Local oModel  	:= Nil 


Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= Nil

Default cLayout 	:= ""
Default nOpc 		:= 1 			
Default cFilEv  	:= ""			
Default oXML		:= Nil 			
Default cOwner	:= ""

oDados := oXML

If nOpc == 3
	cTagOper := "/inclusao"  
	
ElseIf nOpc == 4 
	cTagOper := "/alteracao"    
	
ElseIf nOpc == 5 
	cTagOper := "/exclusao"     
	
EndIf


//Verificar se o codigo foi informado para a chave ( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideOperPortuario/cnpjOpPortuario", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8W_CNPJOP", cValChv, .T.} )
	nIndChv	:= 4
	cChave 	:= Padr(cValChv,nTamCod)
EndIf	

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideOperPortuario/iniValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := TAF248Format("C8W_DTINI", cValChv)
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8W_DTINI", cValChv, .T. } )
	nIndChv 	:= 5
	cPerIni 	:= cValChv
	cPerIniOri	:= cPerIni
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideOperPortuario/fimValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := TAF248Format("C8W_DTFIN", cValChv)
If !Empty(cValChv)		
	Aadd( aChave, { "C", "C8W_DTFIN", cValChv, .T.} )
	nIndChv	:= 2
	cPerFin 	:= cValChv
EndIf

If nOpc == 4	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni 		:= TAF248Format("C8W_DTINI", FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' ))	
		aNewData[1]	:= cNewDtIni
		cPerIni 		:= cNewDtIni
	EndIf

	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := TAF248Format("C8W_DTFIN", FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' ))
		aNewData[2]	:= cNewDtFin
		cPerFin		:= cNewDtFin
	EndIf
EndIf

//Valida as regras da nova validade
If Empty(aIncons)	
	VldEvTab( "C8W", 5, cChave, cPerIni, cPerFin, 2, nOpc, @aIncons, cPerIniOri )	
EndIf

If Empty(aIncons)
	
	Begin Transaction
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "C8W", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA248", cCmpsNoUpd, nIndIDVer, .T., aNewData )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TAF248Rul( cTagOper, @aRules, cCodEvent, cOwner )
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )
					oModel:LoadValue( "MODEL_C8W", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
				Next
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Efetiva a operacao desejada³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(cInconMsg)
				If TafFormCommit( oModel )
					Aadd(aIncons, "ERRO19")
				Else
					lRet := .T.
				EndIf
			Else
				Aadd(aIncons, cInconMsg)
				DisarmTransaction()
			EndIf
	
			oModel:DeActivate()
			If FindFunction('TafClearModel')
				TafClearModel(oModel)
			EndIf
		EndIf

	End Transaction

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 ) 
aRules	:= Nil

aSize( aChave, 0 ) 
aChave	:= Nil    

oModel	:= Nil
    
Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF248Rul           

Regras para gravacao das informacoes do registro S-1080 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Fabio V. Santana
@since 07/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF248Rul( cTagOper, aRull, cCodEvent, cOwner )

Default cTagOper	:= ""
Default aRull		:= ""
Default cCodEvent	:= ""
Default cOwner	:= ""

if TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/ideOperPortuario/cnpjOpPortuario") )
	Aadd( aRull, { "C8W_CNPJOP", "/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/ideOperPortuario/cnpjOpPortuario", "C", .F. } )
EndIf

if TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRat") )
	Aadd( aRull, { "C8W_ALQRAT", "/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRat"        , "N", .F. } )
EndIf

if TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/fap"))
	Aadd( aRull, { "C8W_FAP"   , "/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/fap"            , "N", .F. } )
EndIf

if TafXNode( oDados, cCodEvent, cOwner,("/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRatAjust") )
	Aadd( aRull, { "C8W_ALQAJU", "/eSocial/evtTabOperPort/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRatAjust", "N", .F. } )
EndIf

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf248Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Fabio V. Santana
@since 07/10/2013
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf248Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {} 
Local aDadosUtil	:= {}
                
Default lJob   	:= .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C8W->( Recno() )

If (C8W->C8W_STATUS) $ " 1"

	If C8W->C8W_EVENTO == "I"
	
		xVldRegra("C8W","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C8W")
	
	ElseIf C8W->C8W_EVENTO == "A"
	
		xVldRegra("C8W","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"C8W")
		xVldRegra("C8W","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,,"C8W")
	
	ElseIf C8W->C8W_EVENTO == "E"
	
		xVldRegra("C8W","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"C8W")
	
	EndIf
	
	aAdd(aDadosUtil, {xFunDtPer(C8W->C8W_DTINI), xFunDtPer(C8W->C8W_DTFIN,.T.), C8W->C8W_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",aLogErro,aDadosUtil,"C8W") 
	
	//Valido se a Data Final é posterior a Data Inicial
	If !Empty(C8W->C8W_DTFIN)
		If (Len(C8W->C8W_DTFIN) < 6) .Or. (xFunDtPer(C8W->C8W_DTFIN,.T.) < xFunDtPer(C8W->C8W_DTINI))
			AADD(aLogErro,{"C8W_DTFIN","000004", "C8W", nRecno}) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(C8W->C8W_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C8W_DTFIN", "000432", "C8W", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	//Campos obrigatorios para a geracao do XML
	If Empty(C8W->C8W_DTINI)                                           
		//aLogErro{Campo invalido  ,Codigo do erro,Alias,Chave do registro invalido}
		AADD(aLogErro,{"C8W_DTINI","000009", "C8W",nRecno })
	ElseIf !xVldFormDt(C8W->C8W_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C8W_DTINI", "000432", "C8W", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	//Valido o campo de CNPJ, passando o terceiro parametro da funcao CGC como .F.
	//Para que nao seja apresentado o alert de validacao                          
	If !CGC( ( C8W->C8W_CNPJOP),,.F. ) 
		AADD(aLogErro,{"C8W_CNPJOP", "000005", "C8W", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"     
	EndIf
	
	If Empty(C8W->C8W_ALQRAT)
		AADD(aLogErro,{"C8W_ALQRAT","000010","C8W",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"   
	EndIf
		                         
	If Empty(C8W->C8W_FAP)
		AADD(aLogErro,{"C8W_FAP","000010","C8W",nRecno }) //STR0010 - "Campo Inconsistente ou Vazio"   
	EndIf
	
	If C8W->C8W_ALQAJU < 1 .AND. C8W->C8W_ALQAJU > 3 
		AADD(aLogErro,{"C8W_ALQAJU","000936","C8W",nRecno }) //STR0936 - "O valor do campo deve ser igual a 1, 2 ou 3." 
	EndIf
	
	//Valida se o campo C8W_ALQAJU é o resultado de C8W_ALRAT * C8W_FAP
	If (Round(C8W->C8W_ALQAJU, 4) <> Round(C8W->C8W_ALQRAT * C8W->C8W_FAP, 4))  
		AADD(aLogErro,{"C8W_ALQAJU","000439","C8W",nRecno }) //"O valor do campo deve corresponder ao resultado da multiplicação dos campos Alíquota RAT e FAP."
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO³
	If Len(aLogErro)>0	
		
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("C8W",.F.)
		C8W->C8W_STATUS := "1" 
		C8W->( MsUnlock() )    
	Else
		RecLock("C8W",.F.)
		C8W->C8W_STATUS := "0" 
		C8W->( MsUnlock() )        
	EndIf
Else
	//O registro não precisa ser validado
	AADD(aLogErro,{"C8W_ID", "000305", "C8W", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Fabio V. Santana
@Since 08/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local cVerAnt    	:= ""  
Local cProtocolo 	:= ""
Local cVersao    	:= ""  
Local cChvRegAnt 	:= ""
Local cEvento	 	:= ""
Local nOperation 	:= oModel:GetOperation()

Local nlI, nlY   	:= 0   
Local aGrava     	:= {}

Local oModelC8W  	:= Nil
Local lRetorno 	:= .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_C8W', 'C8W_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    C8W->( DbSetOrder( 6 ) )
	    If C8W->( MsSeek( xFilial( 'C8W' ) + C8W->C8W_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If C8W->C8W_STATUS == "4" 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelC8W := oModel:GetModel( 'MODEL_C8W' )     
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelC8W:GetValue( "C8W_VERSAO" )				
				cProtocolo := oModelC8W:GetValue( "C8W_PROTUL" )
				cEvento	   := oModelC8W:GetValue( "C8W_EVENTO" )
				
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelC8W:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelC8W:aDataModel[ nlI, nlY, 1 ], oModelC8W:aDataModel[ nlI, nlY, 2 ] } )									
						Next
					Next	       						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_C8W', aGrava[ nlI, 1 ], C8W->&( aGrava[ nlI, 1 ] ) )
					Next                        
							
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³ 
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'C8W', '2' ,.F.,FwFldGet("C8W_DTFIN"),FwFldGet("C8W_DTINI"),C8W->C8W_DTINI )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To Len( aGrava )	
						oModel:LoadValue( 'MODEL_C8W', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
					Next        
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_C8W', 'C8W_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_C8W', 'C8W_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_C8W', 'C8W_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_C8W', 'C8W_PROTUL', "" )									          				
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "C8W"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf
					
					If nOperation == MODEL_OPERATION_DELETE 		
						oModel:LoadValue( 'MODEL_C8W', 'C8W_EVENTO', "E" )                                               		                    		
					Else
						If cEvento == "E"
							oModel:LoadValue( 'MODEL_C8W', 'C8W_EVENTO', "I" )
						Else
							oModel:LoadValue( 'MODEL_C8W', 'C8W_EVENTO', "A" )
						EndIf			
					EndIf
					    
					FwFormCommit( oModel )
				EndIf
			
			Elseif C8W->C8W_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F.		
			
			Else         
				cChvRegAnt := C8W->C8W_ID + C8W_VERANT             
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If C8W->C8W_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
		            Else
	                	oModel:LoadValue( "MODEL_C8W", "C8W_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'C8W', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If C8W->C8W_EVENTO == "A" .Or. C8W->C8W_EVENTO == "E"
							TAFRastro( 'C8W', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf
		Elseif TafIndexInDic("C8W", 7, .T.)

			C8W->( DbSetOrder( 7 ) )
	    	If C8W->( MsSeek( xFilial( 'C8W' ) + FwFldGet('C8W_ID')+ 'E42' ) ) 

				If nOperation == MODEL_OPERATION_DELETE 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				EndIf

			EndIF

		EndIf			
	EndIf      
			
End Transaction 

Return (lRetorno)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF248Format

Formata os campos do registro S-1080 do E-Social

@Param
cCampo 	  - Campo que deve ser formatado
cValorXml - Valor a ser formatado

@Return
cFormatValue - Valor já formatado

@author Vitor Siqueira
@since 12/01/2017
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF248Format(cCampo, cValorXml)

Local cFormatValue, cRet := ''

If (cCampo == 'C8W_DTINI' .OR. cCampo == 'C8W_DTFIN')
	cFormatValue := StrTran( StrTran( cValorXml, "-", "" ), "/", "")
	cRet := Substr(cFormatValue, 5, 2) + Substr(cFormatValue, 1,4)
Else
	cRet := cValorXml
EndIf

Return( cRet )

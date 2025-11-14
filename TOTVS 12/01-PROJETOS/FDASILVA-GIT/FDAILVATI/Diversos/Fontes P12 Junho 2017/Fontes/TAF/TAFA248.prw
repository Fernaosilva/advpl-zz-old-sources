#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA248.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA248
Cadastro de Operadores Portuários - S-1080

@author Anderson Costa
@since 27/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA248()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Operadores Portuários"
oBrw:SetAlias( 'C8W')
oBrw:SetMenuDef( 'TAFA248' )
oBrw:SetFilterDefault( "C8W_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "C8W_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "C8W_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "C8W_EVENTO == 'E' ", "RED"   , STR0008 ) //"Registro Excluído"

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
Local cReg		:= "TabOperPortuario"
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
	
	If ! Empty(cDtFin)
		cXml +=					xTafTag("fimValid",cDtFin)	
	EndIf
	
	cXml +=					"</ideOperPortuario>"

	cXml +=					"<dadosOperPortuario>"	
	cXml +=						xTafTag("aliqRat",C8W->C8W_ALQRAT,PesqPict("C8W","C8W_ALQRAT"))
	cXml +=						xTafTag("fap",C8W->C8W_FAP,PesqPict("C8W","C8W_FAP"))
	cXml +=						xTafTag("aliqRatAjust",C8W->C8W_ALQAJU,PesqPict("C8W","C8W_ALQAJU"))
	cXml +=					"</dadosOperPortuario>"
	
	If C8W->C8W_EVENTO == "A"		
		cXml +=				"<novaValidade>"		
		cXml +=					xTafTag("iniValid",Substr(C8W->C8W_DTINI,3,4) +"-"+ Substr(C8W->C8W_DTINI,1,2))
	
		If ! Empty(C8W->C8W_DTFIN)	
			cXml +=				xTafTag("fimValid",Substr(C8W->C8W_DTFIN,3,4) +"-"+ Substr(C8W->C8W_DTFIN,1,2))
		EndIf					
	
		cXml +=				"</novaValidade>"     		
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoOperPortuario>"

ElseIf C8W->C8W_EVENTO == "E"
	cXml +=			"<infoOperPortuario>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideOperPortuario>"
	cXml += 						xTafTag("cnpjOpPortuario",C8W->C8W_CNPJOP)
	cXml +=						xTafTag("iniValid",Substr(C8W->C8W_DTINI,3,4) +"-"+ Substr(C8W->C8W_DTINI,1,2))
	
	If ! Empty(C8W->C8W_DTFIN)	
		cXml +=					xTafTag("fimValid",Substr(C8W->C8W_DTFIN,3,4) +"-"+ Substr(C8W->C8W_DTFIN,1,2))
	EndIf
	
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
Function TAF248Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd:= "|C8W_FILIAL|C8W_ID|C8W_VERSAO|C8W_VERANT|C8W_PROTPN|C8W_EVENTO|C8W_STATUS|C8W_ATIVO|"
Local cCabec	:= "/eSocial/evtTabOperPortuario/infoOperPortuario"
Local cValChv   := ""
Local cNewDtIni := ""
Local cNewDtFin := ""

Local nIndex    := 2
Local nIndIDVer := 1
Local nlI       := 0  

Local lRet 		:= .F. 			

Local aIncons	:= {} 			
Local aRules    := {} 
Local aChave    := {}
Local aNewData   := { Nil, Nil }

Local oModel  	:= Nil 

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


//Verificar se o numero de inscricao foi informado para a chave( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideOperPortuario/cnpjOpPortuario', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8W_CNPJOP", cValChv, .T. } )
	nIndex := 4  //C8W_FILIAL+C8W_CNPJOP+C8W_ATIVO 
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideOperPortuario/iniValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8W_DTINI", cValChv, .T. } )
	nIndex := 5  //C8W_FILIAL+C8W_CNPJOP+C8W_DTINI+C8W_ATIVO
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideOperPortuario/fimValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C8W_DTFIN", cValChv, .T.} )
	nIndex := 2 //C8W_FILIAL+C8W_CNPJOP+C8W_DTINI+C8W_DTFIN+C8W_ATIVO                                                                                                 
EndIf

If nOpc == 4
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtIni )
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		aAdd( aNewData, cNewDtFin )
	EndIf
EndIf
	
Begin Transaction	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "C8W", nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA248", cCmpsNoUpd, nIndIDVer, .T., aNewData )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF248Rul( cTagOper )

			oModel:LoadValue( "MODEL_C8W", "C8W_CNPJOP", C8W->C8W_CNPJOP)              
	            			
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
Static Function TAF248Rul( cTagOper )

Local aRull := {}

Aadd( aRull, { "C8W_CNPJOP", "/eSocial/evtTabOperPortuario/infoOperPortuario" + cTagOper + "/ideOperPortuario/cnpjOpPortuario"  , "C", .F. } ) //cnpjOpPortuario
Aadd( aRull, { "C8W_ALQRAT", "/eSocial/evtTabOperPortuario/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRat"        , "N", .F. } )
Aadd( aRull, { "C8W_FAP"   , "/eSocial/evtTabOperPortuario/infoOperPortuario" + cTagOper + "/dadosOperPortuario/fap"            , "N", .F. } )
Aadd( aRull, { "C8W_ALQAJU", "/eSocial/evtTabOperPortuario/infoOperPortuario" + cTagOper + "/dadosOperPortuario/aliqRatAjust", "N", .F. } )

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
		AADD(aLogErro,{"C8W_CNPJOP", "000005", "C8W", nRecno }) 
	EndIf
	
	If Empty(C8W->C8W_ALQRAT)
		AADD(aLogErro,{"C8W_ALQRAT","000010","C8W",nRecno })
	EndIf
	                         
	If Empty(C8W->C8W_FAP)
		AADD(aLogErro,{"C8W_FAP","000010","C8W",nRecno })
	EndIf
	
	If Empty(C8W->C8W_ALQAJU)
		AADD(aLogErro,{"C8W_ALQAJU","000010","C8W",nRecno })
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

Local aModels := {}

Begin Transaction

	aAdd(aModels, {'MODEL_C8W', 1} )
	
	IntESocial(oModel, aModels, 6)
			
End Transaction 

Return ( .T. )

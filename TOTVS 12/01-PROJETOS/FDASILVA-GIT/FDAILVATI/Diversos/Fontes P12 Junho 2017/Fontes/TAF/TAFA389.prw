#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA389.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA389
Cadastro de Ambientes de Trabalho - S-1060

@author Anderson Costa
@since 29/05/2015
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA389()
Local	oBrw	:= FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Cadastro de Ambientes de Trabalho"
oBrw:SetAlias( 'T04')
oBrw:SetMenuDef( 'TAFA389' )
oBrw:SetFilterDefault( "T04_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "T04_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "T04_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "T04_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"

oBrw:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 29/05/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF389Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF389Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T04', 'TAFA389' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA389' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA389" , , aFuncao)
EndIf

Return( aRotina )

//------------------------------------------------------------------- 
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 29/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruT04 := FWFormStruct( 1, 'T04' )
Local oStruT09 := FWFormStruct( 1, 'T09' )
Local oModel := MPFormModel():New( 'TAFA389' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )
            
If lVldModel
	oStruT04:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_T04', /*cOwner*/, oStruT04)

oModel:AddGrid("MODEL_T09","MODEL_T04",oStruT09)
//oModel:GetModel("MODEL_T09"):SetOptional(.T.)
oModel:GetModel("MODEL_T09"):SetUniqueLine({"T09_FATRIS", "T09_UTIEPC"})

oModel:SetRelation("MODEL_T09",{ {"T09_FILIAL","xFilial('T09')"}, {"T09_ID","T04_ID"}, {"T09_VERSAO","T04_VERSAO"} },T09->(IndexKey(1)) )

oModel:GetModel("MODEL_T04"):SetPrimaryKey({"T04_CODIGO","T04_DTINI","T04_DTFIN"})

Return oModel   

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 29/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FwLoadModel("TAFA389")
Local oStruT04 := FwFormStruct(2,"T04")
Local oStruT09 := FWFormStruct(2,"T09")
Local oView    := FwFormView():New()

oView:SetModel(oModel)
oView:AddField("VIEW_T04",oStruT04,"MODEL_T04")

oView:EnableTitleView("VIEW_T04",STR0001) //"Cadastro de Ambientes de Trabalho"

oView:AddGrid("VIEW_T09",oStruT09,"MODEL_T09")
oView:EnableTitleView("VIEW_T09",STR0006) //"Fatores Risco do Amb Trabalho"

oView:CreateHorizontalBox("FIELDST04",40)
oView:CreateHorizontalBox("T09",60)

oView:SetOwnerView("VIEW_T04","FIELDST04")
oView:SetOwnerView("VIEW_T09","T09")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruT04,"T04")
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF389Xml
Funcao de geracao do XML para atender o registro S-1060
Quando a rotina for chamada o registro deve estar posicionado

@Param:

@Return:
cXml - Estrutura do Xml do Layout S-1060

@author Anderson Costa
@since 29/05/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF389Xml(cAlias,nRecno,nOpc,lJob)

Local cXml		:= ""
Local cLayout	:= "1060"
Local cEvento	:= ""
Local cReg		:= "TabAmbiente"
Local cDtIni	:= ""
Local cDtFin	:= ""
Local cRecno	:= ""
Local cInfEvt	:= T04->T04_VERSAO
Local cId		:= ""
Local cVerAnt	:= ""
Local cCodFat	:= ""

If T04->T04_EVENTO $ "I|A"

	If T04->T04_EVENTO == "A"
		cEvento := "alteracao"

		cId := T04->T04_ID 
		cVerAnt := T04->T04_VERANT
		
		BeginSql alias 'T04TEMP'
			SELECT T04.T04_DTINI,T04.T04_DTFIN
			FROM %table:T04% T04
			WHERE T04.T04_FILIAL= %xfilial:T04% AND
			T04.T04_ID = %exp:cId% AND T04.T04_VERSAO = %exp:cVerAnt% AND 
			T04.%notDel%
		EndSql  
		cDtIni := ('T04TEMP')->T04_DTINI
		cDtFIN := ('T04TEMP')->T04_DTFIN

		('T04TEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
		cDtIni  := T04->T04_DTINI
		cDtFin  := Iif(Empty(T04->T04_DTFIN), "", T04->T04_DTFIN) //Faço o Iif pois se a data estiver vazia a string recebia '  -  -   '
	EndIf

	cXml +=			"<infoAmbiente>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideAmbiente>"	
	cXml +=						xTafTag("codAmb",T04->T04_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)
	cXml +=						xTafTag("fimValid",cDtFin,,.T.)	
	cXml +=					"</ideAmbiente>"

	cXml +=					"<dadosAmbiente>"	
	cXml +=						xTafTag("dscAmb",T04->T04_DESCRI)
	cXml +=						xTafTag("localAmb",T04->T04_LOCAMB)
	cXml +=						xTafTag("tpInsc",T04->T04_TPINSC)
	cXml +=						xTafTag("nrInsc",T04->T04_NRINSC,PesqPict("T04","T04_NRINSC"))

	("T09")->( DbSetOrder( 1 ) )
	("T09")->( DbSeek ( xFilial("T09")+T04->T04_ID+T04->T04_VERSAO) )
	//Laço para geração dos registros filhos
	While T09->( !Eof()) .And. (xFilial("T09")+T04->T04_ID+T04->T04_VERSAO == xFilial("T09")+T09->T09_ID+T09->T09_VERSAO)
		cCodFat := Alltrim(Posicione("T12",1,xFilial("T12")+T09->T09_FATRIS,"T12_CODFAT"))
		
		cXml +=					"<fatorRisco>"
		cXml +=						xTafTag("codFatRis",cCodFat)
		cXml +=						xTafTag("utilizEPC",T09->T09_UTIEPC)
		cXml +=					"</fatorRisco>"	
		
		T09->( dbSkip() )
	EndDo

	cXml +=					"</dadosAmbiente>"
	
	If T04->T04_EVENTO == "A"		
		cXml +=				"<novaValidade>"		
		cXml +=					xTafTag("iniValid",T04->T04_DTINI)
		cXml +=					xTafTag("fimValid",T04->T04_DTFIN,,.T.)				
		cXml +=				"</novaValidade>"     		
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoAmbiente>"

ElseIf T04->T04_EVENTO == "E"
	cXml +=			"<infoAmbiente>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideAmbiente>"
	cXml += 						xTafTag("codAmb",T04->T04_CODIGO)
	cXml +=						xTafTag("iniValid",T04->T04_DTINI)
	cXml +=						xTafTag("fimValid",T04->T04_DTFIN,,.T.)
	cXml +=					"</ideAmbiente>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoAmbiente>"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T04", cLayout,cReg, cInfEvt)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml) 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF389Grv    
Funcao de gravacao para atender o registro S-1060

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

@author Anderson Costa
@since 29/05/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF389Grv( cLayout, nOpc, cFilEv, oXML )    
        
Local cCmpsNoUpd	:= "|T04_FILIAL|T04_ID|T04_VERSAO|T04_VERANT|T04_PROTPN|T04_EVENTO|T04_STATUS|T04_ATIVO|"
Local cCabec		:= "/eSocial/evtTabAmbiente/infoAmbiente"
Local cValChv		:= ""
Local cNewDtIni	:= ""
Local cNewDtFin	:= ""
Local nT09			:= 0
Local nJ			:= 0

Local nIndex		:= 2
Local nIndIDVer	:= 1
Local nlI			:= 0  

Local lRet			:= .F.

Local aIncons		:= {} 			
Local aRules		:= {} 
Local aChave		:= {}
Local aNewData	:= { Nil, Nil }

Local oModel  	:= Nil

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados	:= {}

Default cLayout	:= ""
Default nOpc		:= 1
Default cFilEv	:= ""
Default oXML		:= Nil

oDados := oXML

If nOpc == 3
	cTagOper := "/inclusao"  
	
ElseIf nOpc == 4 
	cTagOper := "/alteracao"    
	
ElseIf nOpc == 5 
	cTagOper := "/exclusao"     
	
EndIf


//Verificar se o numero de inscricao foi informado para a chave( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideAmbiente/codAmb', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "T04_CODIGO", cValChv, .T. } )
	nIndex := 4  //T04_FILIAL+T04_CODIGO+T04_ATIVO 
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideAmbiente/iniValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "T04_DTINI", cValChv, .T. } )
	nIndex := 5  //T04_FILIAL+T04_CODIGO+T04_DTINI+T04_ATIVO
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideAmbiente/fimValid', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "T04_DTFIN", cValChv, .T.} )
	nIndex := 2 //T04_FILIAL+T04_CODIGO+T04_DTINI+T04_DTFIN+T04_ATIVO                                                                                                 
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
	If FTafVldOpe( "T04", nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA389", cCmpsNoUpd, nIndIDVer, .T., aNewData )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF389Rul( cTagOper )

			oModel:LoadValue( "MODEL_T04", "T04_CODIGO", T04->T04_CODIGO)              
	            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	oModel:LoadValue( "MODEL_T04", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
			Next			        							

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc == 4) 
				For nJ := 1 to oModel:GetModel( 'MODEL_T09' ):Length()
					oModel:GetModel( 'MODEL_T09' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_T09' ):DeleteLine()
				Next nJ
			EndIf	
			
			
			/* Esse layout, possui registros 'filhos'. Então faço o controle para salvar
		 	a quantidade de nós que estiverem no xml para os 'filhos'.*/
		 	//T09
		 	nT09 := 1
		 	
			While oDados:XPathHasNode(cCabec + cTagOper + "/dadosAmbiente/fatorRisco[" + CVALTOCHAR(nT09) + "]"  )
				If (nT09 > 1) .Or. (nOpc == 4)			
					// é necessário atribuir LVALID para que permita o addline();
		          	oModel:GetModel( "MODEL_T09" ):LVALID := .T.            			
					oModel:GetModel( "MODEL_T09" ):AddLine()
					
				EndIf
				//Começa a salvar as informações;
				
				oModel:LoadValue( "MODEL_T09", "T09_FATRIS", ;
						FTafGetVal( FGetIdInt("codFatRis", "", cCabec + cTagOper + "/dadosAmbiente/fatorRisco[" + CVALTOCHAR(nT09) + "]/codFatRis"), "C", .F., @aIncons, .F. ))

				oModel:LoadValue( "MODEL_T09", "T09_UTIEPC", ;
						FTafGetVal( cCabec + cTagOper + "/dadosAmbiente/fatorRisco[" + CVALTOCHAR(nT09) + "]/utilizEPC", "C", .F. , @aIncons, .F. ))
				
				nT09 := nT09 + 1
				
			EndDo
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
/*/{Protheus.doc} TAF389Rul           

Regras para gravacao das informacoes do registro S-1060 do E-Social

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes


@author Anderson Costa
@since 29/05/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF389Rul( cTagOper )

Local aRull := {}

Aadd( aRull, { "T04_DESCRI", "/eSocial/evtTabAmbiente/infoAmbiente" + cTagOper + "/dadosAmbiente/dscAmb", "C", .F. } )
Aadd( aRull, { "T04_LOCAMB"   , "/eSocial/evtTabAmbiente/infoAmbiente" + cTagOper + "/dadosAmbiente/localAmb", "C", .F. } )
Aadd( aRull, { "T04_TPINSC", "/eSocial/evtTabAmbiente/infoAmbiente" + cTagOper + "/dadosAmbiente/tpinsc", "C", .F. } )
Aadd( aRull, { "T04_NRINSC", "/eSocial/evtTabAmbiente/infoAmbiente" + cTagOper + "/dadosAmbiente/nrinsc", "C", .F. } )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF389Vld

Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Anderson Costa
@since 29/05/2015
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function TAF389Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro		:= {} 
Local aDadosUtil	:= {}
Local nX        	:= 0
                
Default lJob   	:= .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T04->( Recno() )

If (T04->T04_STATUS) $ " 1"

	If T04->T04_EVENTO == "I"
	
		xVldRegra("T04","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"T04")
	
	ElseIf T04->T04_EVENTO == "A"
	
		xVldRegra("T04","REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO",@aLogErro,,"T04")
		xVldRegra("T04","REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE",@aLogErro,, "T04")
	
	ElseIf T04->T04_EVENTO == "E"
	
		xVldRegra("T04","REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO",@aLogErro,,"T04")
	
	EndIf
	
	aAdd(aDadosUtil, {xFunDtPer(T04->T04_DTINI), xFunDtPer(T04->T04_DTFIN,.T.), T04->T04_FILIAL}) 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",aLogErro, aDadosUtil, "T04") 
	
	//Valido se a Data Final é posterior a Data Inicial
	If !Empty(T04->T04_DTFIN)
		If (Len(T04->T04_DTFIN) < 6) .Or. (xFunDtPer(T04->T04_DTFIN,.T.) < xFunDtPer(T04->T04_DTINI))
			AADD(aLogErro,{"T04_DTFIN","000004", "T04", nRecno}) //STR0004 - "Verifique a data Final do Registro"    
		EndIf
		If !xVldFormDt(T04->T04_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "T04_DTFIN", "000432", "T04", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	//Campos obrigatorios para a geracao do XML
	If Empty(T04->T04_DTINI)                                           
		//aLogErro{Campo invalido  ,Codigo do erro,Alias,Chave do registro invalido}
		AADD(aLogErro,{"T04_DTINI","000009", "T04",nRecno })
	ElseIf !xVldFormDt(T04->T04_DTINI, "MMAAAA")
		aAdd( aLogErro, { "T04_DTINI", "000432", "T04", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	If Empty(T04->T04_CODIGO)
		AADD(aLogErro,{"T04_CODIGO","000010","T04",nRecno })
	Else
		If Upper(Substr(T04->T04_CODIGO,1,7)) = "ESOCIAL"
			AADD(aLogErro,{"T04_CODIGO","000597","T04",nRecno })
		EndIf
	EndIf
	
	If Empty(T04->T04_DESCRI)
		AADD(aLogErro,{"T04_DESCRI","000010","T04",nRecno })
	EndIf
	                         
	If Empty(T04->T04_LOCAMB)
		AADD(aLogErro,{"T04_LOCAMB","000010","T04",nRecno })
	EndIf
	
	If Empty(T04->T04_TPINSC)
		AADD(aLogErro,{"T04_TPINSC","000010","T04",nRecno })
	EndIf
	
	//Valido o campo de CNPJ, passando o terceiro parametro da funcao CGC como .F.
	//Para que nao seja apresentado o alert de validacao                          
	If !CGC( ( T04->T04_NRINSC),,.F. ) 
		AADD(aLogErro,{"T04_NRINSC", "000005", "T04", nRecno }) 
	EndIf
	
	//ATUALIZO O STATUS DO REGISTRO³
	If Len(aLogErro)>0	
		
		//Utilizo RecLock, pois o SETVALUE somente funciona em campos USADOS
		RecLock("T04",.F.)
		T04->T04_STATUS := "1" 
		T04->( MsUnlock() )    
	Else
		RecLock("T04",.F.)
		T04->T04_STATUS := "0" 
		T04->( MsUnlock() )        
	EndIf
Else
	//O registro não precisa ser validado
	AADD(aLogErro,{"T04_ID", "000305", "T04", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

// Tratamento para garantir que a geração da mensagem de inconistencia 
// na função xValLogEr, não seja comprometida pela quantidade de posições do aLogErro;
If Len(aLogErro) > 0	
	For nX := 1 to Len(aLogErro)
		If Len(aLogErro[nX]) > 4
			While Len(aLogErro[nX]) < 7								
				aAdd(aLogErro[nX], "") 
			EndDo							
		EndIf	
	Next nX 		 	
EndIf
*/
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

@Author Anderson Costa
@Since 29/05/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )

Local aModels := {}

Begin Transaction

	aAdd(aModels, {'MODEL_T04', 1} )
	aAdd(aModels, {'MODEL_T09', 2} )
	
	IntESocial(oModel, aModels, 3)

End Transaction

Return ( .T. )

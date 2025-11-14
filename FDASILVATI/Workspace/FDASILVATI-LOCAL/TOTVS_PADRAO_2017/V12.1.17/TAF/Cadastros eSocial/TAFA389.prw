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
oBrw:SetFilterDefault( "T04_ATIVO == '1' .Or. (T04_EVENTO == 'E' .And. T04_STATUS = '4' .And. T04_ATIVO = '2')" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )

oBrw:AddLegend( "T04_EVENTO == 'I' ", "GREEN" , STR0006 ) //"Registro Incluído"
oBrw:AddLegend( "T04_EVENTO == 'A' ", "YELLOW", STR0007 ) //"Registro Alterado"
oBrw:AddLegend( "T04_EVENTO == 'E' .And. T04_STATUS <> '4' ", "RED"   , STR0008 ) //"Registro excluído não transmitido"
oBrw:AddLegend( "T04_EVENTO == 'E' .And. T04_STATUS == '4' .And. T04_ATIVO = '2' ", "BLACK"   , STR0008 ) //"Registro excluído não transmitido"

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
aAdd( aFuncao, { "" , "TAFXmlLote( 'T04', 'S-1060' , 'evtTabAmbiente' , 'TAF389Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T04' )" , "10" } )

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
//--------------------------------------------------------------------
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
oModel:GetModel("MODEL_T09"):SetUniqueLine({"T09_FATRIS"})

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

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT04,"T04")
EndIf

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
Local cDtIni  := ""
Local cDtFin  := ""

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

		cDtIni := Iif(!Empty(('T04TEMP')->T04_DTINI),Substr(('T04TEMP')->T04_DTINI,3,4) + "-" + Substr(('T04TEMP')->T04_DTINI,1,2),"")
		cDtFin := Iif(!Empty(('T04TEMP')->T04_DTFIN),Substr(('T04TEMP')->T04_DTFIN,3,4) + "-" + Substr(('T04TEMP')->T04_DTFIN,1,2),"")

		('T04TEMP')->( DbCloseArea() )
		
	Else

		cEvento := "inclusao"
		cDtIni  := Iif(!Empty(T04->T04_DTINI),Substr(T04->T04_DTINI,3,4) + "-" + Substr(T04->T04_DTINI,1,2),"") //Faço o Iif pois se a data estiver vazia a string recebia '-'
		cDtFin  := Iif(!Empty(T04->T04_DTFIN),Substr(T04->T04_DTFIN,3,4) + "-" + Substr(T04->T04_DTFIN,1,2),"")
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
		cCodFat := Alltrim(Posicione("T3E",1,xFilial("T3E")+T09->T09_FATRIS,"T3E_CODIGO"))
		
		cXml +=					"<fatorRisco>"
		cXml +=						xTafTag("codFatRis",cCodFat)
		cXml +=					"</fatorRisco>"	
		
		T09->( dbSkip() )
	EndDo

	cXml +=					"</dadosAmbiente>"
	
	If T04->T04_EVENTO == "A"		
		If TafAtDtVld("T04", T04->T04_ID, T04->T04_DTINI, T04->T04_DTFIN, T04->T04_VERANT)
			cXml +=			"<novaValidade>"		
			cXml +=				TafGetDtTab(T04->T04_DTINI,T04->T04_DTFIN)
			cXml +=			"</novaValidade>"
		EndIf     		
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoAmbiente>"

ElseIf T04->T04_EVENTO == "E"

	cXml +=			"<infoAmbiente>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideAmbiente>"
	cXml += 					xTafTag("codAmb",T04->T04_CODIGO)
	cXml +=						TafGetDtTab(T04->T04_DTINI,T04->T04_DTFIN)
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
Function TAF389Grv( cLayout, nOpc, cFilEv, oXML, cOwner )    
        
Local cCmpsNoUpd	:= "|T04_FILIAL|T04_ID|T04_VERSAO|T04_VERANT|T04_PROTPN|T04_EVENTO|T04_STATUS|T04_ATIVO|"
Local cCabec		:= "/eSocial/evtTabAmbiente/infoAmbiente"
Local cValChv		:= ""
Local cNewDtIni	:= ""
Local cNewDtFin	:= ""
Local cT09Path 	:= ""
Local cInconMsg 	:= ""
Local cCodEvent 	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")
Local cChave	 	:= ""
Local cPerIni	 	:= ""
Local cPerFin	 	:= ""
Local cPerIniOri	:= ""

Local nT09			:= 0
Local nIndex		:= 2
Local nIndIDVer	:= 1
Local nlI			:= 0  
Local nSeqErrGrv 	:= 0
Local nTamCod	 	:= TamSx3("T04_CODIGO")[1]

Local lRet			:= .F.

Local aIncons		:= {} 			
Local aRules		:= {} 
Local aChave		:= {}
Local aNewData	:= { Nil, Nil }

Local oModel  	:= Nil

Private lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados	:= Nil

Default cLayout	:= ""
Default nOpc		:= 1
Default cFilEv	:= ""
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

//Verificar se o numero de inscricao foi informado para a chave( Obrigatorio ser informado )
cValChv := FTafGetVal( cCabec + cTagOper + '/ideAmbiente/codAmb', 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "T04_CODIGO", cValChv, .T. } )
	nIndex := 4  //T04_FILIAL+T04_CODIGO+T04_ATIVO 
	cChave += Padr(cValChv,nTamCod)
EndIf


//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideAmbiente/iniValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := StrTran( cValChv, "-", "" )
cValChv := Substr(cValChv, 5, 2) + Substr(cValChv, 1,4) 
If !Empty( cValChv )
	aAdd( aChave, { "C", "T04_DTINI", cValChv, .T. } )
	nIndex := 5  //T04_FILIAL+T04_CODIGO+T04_DTINI+T04_ATIVO
	cPerIni := cValChv
	cPerIniOri := cValChv
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideAmbiente/fimValid", 'C', .F., @aIncons, .F., '', '' )
cValChv := StrTran( cValChv, "-", "" )
cValChv := Substr(cValChv, 5, 2) + Substr(cValChv, 1,4) 
If !Empty( cValChv )
	aAdd( aChave, { "C", "T04_DTFIN", cValChv, .T.} )
	nIndex := 2 //T04_FILIAL+T04_CODIGO+T04_DTINI+T04_DTFIN+T04_ATIVO
	cPerFin := cValChv      
EndIf

If nOpc == 4
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/iniValid", 'C', 'C', .F., @aIncons, .F., '', ''  )
		cNewDtIni := FTafGetVal( cCabec + cTagOper + "/novaValidade/iniValid", 'C', .F., @aIncons, .F., '', '' )
		cNewDtIni := StrTran( cNewDtIni, "-", "" )
		cNewDtIni := Substr(cNewDtIni, 5, 2) + Substr(cNewDtIni, 1,4) 
		aNewData[1] := cNewDtIni
		cPerIni := cNewDtIni
	EndIf
	
	If oDados:XPathHasNode( cCabec + cTagOper + "/novaValidade/fimValid", 'C', 'C', .F., @aIncons, .F., '', ''  )
		cNewDtFin := FTafGetVal( cCabec + cTagOper + "/novaValidade/fimValid", 'C', .F., @aIncons, .F., '', '' )
		cNewDtFin := StrTran( cNewDtFin, "-", "" )
		cNewDtFin := Substr(cNewDtFin, 5, 2) + Substr(cNewDtFin, 1,4) 
		aNewData[2] := cNewDtFin
		cPerFin := cNewDtFin  
	EndIf
EndIf

//Valida as regras da nova validade	
If Empty(aIncons)
	VldEvTab( "T04", 5, cChave, cPerIni, cPerFin, 2, nOpc, @aIncons, cPerIniOri )
EndIf

If Empty(aIncons)	

	Begin Transaction	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "T04", nIndex, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA389", cCmpsNoUpd, nIndIDVer, .T., aNewData )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF389Rul( cTagOper, cCodEvent, cOwner )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
	
				oModel:LoadValue( "MODEL_T04", "T04_FILIAL", T04->T04_FILIAL)              
		            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To Len( aRules )                 					
				 	oModel:LoadValue( "MODEL_T04", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
				Next			        							
	
			 	cT09Path := cCabec + cTagOper + "/dadosAmbiente/fatorRisco[1]" 
			 			 	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (nOpc == 4) 
					For nT09 := 1 to oModel:GetModel( 'MODEL_T09' ):Length()
						oModel:GetModel( 'MODEL_T09' ):GoLine(nT09)
						oModel:GetModel( 'MODEL_T09' ):DeleteLine()
					Next nT09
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
					
					//Começa a salvar as informações			
					If oDados:XPathHasNode(cCabec + cTagOper + "/dadosAmbiente/fatorRisco[" + CVALTOCHAR(nT09) + "]"  + "/codFatRis")
						oModel:LoadValue( "MODEL_T09", "T09_FATRIS", FGetIdInt("codFatRis", "", cCabec + cTagOper + "/dadosAmbiente/fatorRisco[" + CVALTOCHAR(nT09) + "]"  + "/codFatRis",,,,@cInconMsg, @nSeqErrGrv)	, "C", .T., @aIncons, .F. )
				 	EndIf
				 					
					nT09++
				EndDo
	                    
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
aRules     := Nil

aSize( aChave, 0 ) 
aChave     := Nil    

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
Static Function TAF389Rul( cTagOper, cCodEvent, cOwner )

Local aRull      	:= {}
Local cCabec     	:= "/eSocial/evtTabAmbiente/infoAmbiente"

Default cTagOper	:= ""
Default cCodEvent	:= ""
Default cOwner 	:= ""

	if TafXNode(oDados , cCodEvent, cOwner,(cCabec + cTagOper + "/ideAmbiente/codAmb"))
		Aadd( aRull, { "T04_CODIGO", cCabec + cTagOper + "/ideAmbiente/codAmb"		    					 				, "C", .F. } ) //codAmb	
	EndIf
	
	if TafXNode(oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosAmbiente/dscAmb"))
		Aadd( aRull, { "T04_DESCRI", cCabec + cTagOper + "/dadosAmbiente/dscAmb"		    									, "C", .F. } ) //dscAmb	
	EndIf
	
	if TafXNode(oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosAmbiente/localAmb"))
		Aadd( aRull, { "T04_LOCAMB", cCabec + cTagOper + "/dadosAmbiente/localAmb"				 							, "C", .F. } ) //localAmb
	EndIf
	
	if TafXNode(oDados , cCodEvent, cOwner,( cCabec + cTagOper + "/dadosAmbiente/tpInsc"))
		Aadd( aRull, { "T04_TPINSC", cCabec + cTagOper + "/dadosAmbiente/tpInsc"				  								, "C", .F. } ) //tpInsc
	EndIf
	
	if TafXNode(oDados , cCodEvent, cOwner,(cCabec + cTagOper + "/dadosAmbiente/nrInsc"))
		Aadd( aRull, { "T04_NRINSC", cCabec + cTagOper + "/dadosAmbiente/nrInsc"				  								, "C", .F. } ) //nrInsc	
	EndIf
	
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
		AADD(aLogErro,{"T04_CODIGO","000010","T04",nRecno }) //"Campo Inconsistente ou Vazio."	
	Else
		If Upper(Substr(T04->T04_CODIGO,1,7)) = "ESOCIAL"
			AADD(aLogErro,{"T04_CODIGO","000597","T04",nRecno })
		EndIf
	EndIf
	
	If Empty(T04->T04_TPINSC)
		AADD(aLogErro,{"T04_TPINSC","000010","T04",nRecno }) //"Campo Inconsistente ou Vazio."	
	EndIf
	
	If Empty(T04->T04_DESCRI)
		AADD(aLogErro,{"T04_DESCRI","000010","T04",nRecno }) //"Campo Inconsistente ou Vazio."	
	EndIf
                     
	If Empty(T04->T04_LOCAMB)
		AADD(aLogErro,{"T04_LOCAMB","000010","T04",nRecno })	//"Campo Inconsistente ou Vazio."	
	EndIf
	
	//****************************************
	//Validação do campo de tipod e inscrição - tpInsc
	//----------------------------------------
	//Preencher com o código correspondente ao tipo de inscrição, conforme tabela 5.
	//Validação: Se {localAmb} igual a 1:
		//a) Se empregador PJ deve ser igual a [1] (CNPJ);
		//b) Se empregador PF deve ser igual a [3] (CAEPF).
		//Valores Válidos: 1, 3.
	If T04->T04_LOCAMB == "1"
			if SM0->M0_TPINSC == 2 
				if  !( T04->T04_TPINSC == "1" )
					AADD(aLogErro,{"T04_TPINSC","000692","T04",nRecno })	//"Se empregador PJ, o campo tipo de inscrição deve ser CNPJ (1)."
				EndIf
			Elseif SM0->M0_TPINSC == 1 .or. SM0->M0_TPINSC == 3 
				if  !(T04->T04_TPINSC == "3")
					AADD(aLogErro,{"T04_TPINSC","000696","T04",nRecno })	//"Se empregador PF, o campo tipo de inscrição deve ser CAEPF (3)."
				EndIf
			EndIf
	EndIf
	//****************************************

	//****************************************
	//Validação do campo de inscrição - nrInsc
	//----------------------------------------
	//Valido o campo de CNPJ, passando o terceiro parametro da funcao CGC como .F.
	//Para que nao seja apresentado o alert de validacao                          
	If !CGC( ( T04->T04_NRINSC),,.F. ) 
		AADD(aLogErro,{"T04_NRINSC", "000005", "T04", nRecno }) 
	EndIf
		
	//Número de inscrição onde está localizado o ambiente.Validação: 
		//a) Se {localAmb} = [1], o estabelecimento deve pertencer ao empregador e constar da tabela S-1005;
 		//b) Se {localAmb} = [2], a raiz do CNPJ pode ser diferente da constante no S-1000, porém deve constar na Tabela de Lotações Tributárias (S-1020).
	If T04->T04_LOCAMB == "1"
	
 		DBSelectArea( "C92" )
		C92->( DBSetOrder( 6 ))
 		//if !(DbSeek( xFilial("C92") + T04->T04_TPINSC + alltrim(T04->T04_NRINSC) + "1"))
 		If !(C92->( DbSeek( xFilial("C92") + T04->T04_TPINSC + T04->T04_NRINSC + "1") ))
    		AADD(aLogErro,{"T04_NRINSC","000693","T04",nRecno })//"Se o Local Amb. for proprio do empregador ({localAmb} = [1]), o estabelecimento deve pertencer ao empregador e constar da tabela S-1005."
 		EndIf
 		
 		If C92->( DbSeek( xFilial("C92") + T04->T04_TPINSC + T04->T04_NRINSC + "1" ) )
			If !(C92->C92_STATUS == "0" .or. C92->C92_STATUS == "2")
				AADD(aLogErro,{"T04_NRINSC","000724","T04",nRecno }) //"Número de inscrição não válido. Faça a validação do registro S-1005 (Tabela de Estabelecimentos e Obras)."
			EndIf  
		EndIf  
 		
	Elseif T04->T04_LOCAMB == "2"
	
		If T04->T04_TPINSC == "1"
				DBSelectArea("C99")
   				C99->( DbSetOrder( 7 ) )
				If !( DbSeek( xFilial("C99") + "1" + T04->T04_NRINSC + "1" ) ) 
     				AADD(aLogErro,{"T04_NRINSC","000694","T04",nRecno }) //Se o Local Amb. de terceiros ({localAmb} = [2]), a raiz do CNPJ pode ser diferente da constante no S-1000, porém deve constar na Tabela de Lotações Tributárias (S-1020).
  				Endif
  		Endif
  		
  		If DbSeek( xFilial("C99") + T04->T04_TPINSC + T04->T04_NRINSC + "1")
			If C99->C99_STATUS $ (" |1|") 
				AADD(aLogErro,{"T04_NRINSC","000701","T04",nRecno }) //"Número de inscrição não válido. Faça a validação do registro S-1020 (Tabela de Lotações Tributárias)."
			EndIf  
		EndIf
		  		
	EndIf
	
	//****************************************
	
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
Static Function SaveModel(oModel)

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""
Local cEvento	   := ""  
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()

Local nT04, nT09 := 0   

Local aGrava     := {}
Local aGravaT09  := {}

Local oModelT04  := Nil
Local oModelT09  := Nil

Local lRetorno   := .T.

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T04', 'T04_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    T04->( DbSetOrder( 3 ) )
	    If T04->( MsSeek( xFilial( 'T04' ) + FwFldGet('T04_ID') + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T04->T04_STATUS == "4" 
		        
				oModelT04 := oModel:GetModel( 'MODEL_T04' )     
				oModelT09 := oModel:GetModel( 'MODEL_T09' )     
					
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    	:= oModelT04:GetValue( "T04_VERSAO" )				
				cProtocolo		:= oModelT04:GetValue( "T04_PROTUL" )				
				cEvento	 	:= oModelT04:GetValue( "T04_EVENTO" )				
				
				
				If nOperation == MODEL_OPERATION_DELETE .And. cEvento == "E" 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				Else
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas na tela³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nT04 := 1 to Len( oModelT04:aDataModel[ 1 ] )
						aAdd( aGrava, { oModelT04:aDataModel[ 1, nT04, 1 ], oModelT04:aDataModel[ 1, nT04, 2 ] } )
					Next nT04

					If !oModel:GetModel('MODEL_T09'):IsEmpty()
						For nT09 := 1 To oModel:GetModel( 'MODEL_T09' ):Length()
							oModel:GetModel( 'MODEL_T09' ):GoLine(nT09)
							If !oModel:GetModel( 'MODEL_T09' ):IsDeleted()
								aAdd (aGravaT09 ,{oModelT09:GetValue('T09_FATRIS');
												, oModelT09:GetValue('T09_DFATRI')} )
							EndIf
						Next nT09   
					EndIf             
					      	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seto o campo como Inativo e gravo a versao do novo registro³
					//³no registro anterior                                       ³
					//|                                                           |
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					FAltRegAnt( 'T04', '2' ,.F.,FwFldGet("T04_DTFIN"),FwFldGet("T04_DTINI"),T04->T04_DTINI )
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu preciso setar a operacao do model³
					//³como Inclusao                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					oModel:DeActivate()
					oModel:SetOperation( 3 ) 	
					oModel:Activate()		
									
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento o usuario ja fez as modificacoes que          ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,³
					//³nao devem ser consideradas agora                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nT04 := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_T04", aGrava[ nT04, 1 ], aGrava[ nT04, 2 ] )
					Next nT04
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu realizo a inclusao do novo registro ja³
					//³contemplando as informacoes alteradas pelo usuario     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nT04 := 1 to Len( aGrava )
						oModel:LoadValue( "MODEL_T04", aGrava[ nT04, 1 ], aGrava[ nT04, 2 ] )
					Next nT04
					
					For nT09 := 1 To Len( aGravaT09 )
						If nT09 > 1
							oModel:GetModel( 'MODEL_T09' ):AddLine()
						EndIf

						oModel:LoadValue( "MODEL_T09", "T09_FATRIS", aGravaT09[nT09][1] )
						oModel:LoadValue( "MODEL_T09", "T09_DFATRI", aGravaT09[nT09][2] )

		           Next nT09
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao que sera gravada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVersao := xFunGetVer()		 
					                                   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
					//|ATENCAO -> A alteracao destes campos deve sempre estar     |
					//|abaixo do Loop do For, pois devem substituir as informacoes|
					//|que foram armazenadas no Loop acima                        |
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                                      				         
					oModel:LoadValue( 'MODEL_T04', 'T04_VERSAO', cVersao )  
					oModel:LoadValue( 'MODEL_T04', 'T04_VERANT', cVerAnt )									          				    
					oModel:LoadValue( 'MODEL_T04', 'T04_PROTPN', cProtocolo )									          						
					oModel:LoadValue( 'MODEL_T04', 'T04_PROTUL', "" )									          				
					// Tratamento para limpar o ID unico do xml
					cAliasPai := "T04"
					If TAFColumnPos( cAliasPai+"_XMLID" )
						oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
					EndIf
					
					If nOperation == MODEL_OPERATION_DELETE
						oModel:LoadValue( 'MODEL_T04', 'T04_EVENTO', "E" )
					ElseIf cEvento == "E"
						oModel:LoadValue( 'MODEL_T04', 'T04_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_T04', 'T04_EVENTO', "A" )
					EndIf   					
						FwFormCommit( oModel )
				EndIF
			
			Elseif T04->T04_STATUS == "2"
				//Não é possível alterar um registro com aguardando validação
				TAFMsgVldOp(oModel,"2")
				lRetorno := .F.
							
			Else         
		
		    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso o registro nao tenha sido transmitido ainda, gravo sua chave³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChvRegAnt := T04->( T04_ID + T04_VERANT )
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If T04->T04_EVENTO == "E"
					If nOperation == MODEL_OPERATION_DELETE
						If Aviso( xValStrEr("000754"), xValStrEr("000755"), { xValStrEr("000756"), xValStrEr("000757") }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
								cChvRegAnt := ""
						EndIf
					Else
							oModel:LoadValue( "MODEL_T04", "T04_EVENTO", "A" )
					EndIf
				EndIf
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executo a operacao escolhida³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty( cChvRegAnt )
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao responsavel por setar o Status do registro para Branco³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TAFAltStat( "T04", " " )
					FwFormCommit( oModel )			
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso a operacao seja uma exclusao...³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If nOperation == MODEL_OPERATION_DELETE
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Funcao para setar o registro anterior como Ativo³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						TAFRastro( "T04", 1, cChvRegAnt, .T. )
					EndIf
	
				EndIf
	
			EndIf 
		
		Elseif TafIndexInDic("T04", 6, .T.)

			T04->( DbSetOrder( 6 ) )
	    	If T04->( MsSeek( xFilial( 'T04' ) + FwFldGet('T04_ID')+ 'E42' ) ) 

				If nOperation == MODEL_OPERATION_DELETE 
					// Não é possível excluir um evento de exclusão já transmitido
					TAFMsgVldOp(oModel,"4")
					lRetorno := .F.
				EndIf

			EndIF

		EndIf
	EndIf

End Transaction

Return( lRetorno )
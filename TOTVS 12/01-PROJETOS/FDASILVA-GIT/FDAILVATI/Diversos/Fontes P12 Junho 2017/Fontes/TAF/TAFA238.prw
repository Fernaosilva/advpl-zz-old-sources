#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA238.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA238
Cadastro de Horários / Turnos de Trabalho

@author Anderson Costa
@since 23/08/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA238()

Local oBrw := FWmBrowse():New()

oBrw:SetDescription(STR0001) //"Cadastro de Horários / Turnos de Trabalho"
oBrw:SetAlias('C90')
oBrw:SetMenuDef( 'TAFA238' )
oBrw:SetFilterDefault( "C90_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
oBrw:AddLegend( "C90_EVENTO == 'I' ", "GREEN", "Registro Incluído" )
oBrw:AddLegend( "C90_EVENTO == 'A' ", "YELLOW", "Registro Alterado" )
oBrw:AddLegend( "C90_EVENTO == 'E' ", "RED", "Registro Excluído" )

oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 23/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF238Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf238Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'C90', 'TAFA238' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA238' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA238" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 23/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruC90 := FWFormStruct( 1, 'C90' )
Local oStruCRL := FWFormStruct( 1, 'CRL' )
Local oModel := MPFormModel():New( 'TAFA238' , , , {|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruC90:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_C90', /*cOwner*/, oStruC90)

oModel:AddGrid("MODEL_CRL","MODEL_C90",oStruCRL)
oModel:GetModel("MODEL_CRL"):SetOptional(.T.)
oModel:GetModel("MODEL_CRL"):SetUniqueLine({"CRL_TPINTE","CRL_DURINT","CRL_INIINT","CRL_FIMINT"})

oModel:SetRelation("MODEL_CRL",{ {"CRL_FILIAL","xFilial('CRL')"}, {"CRL_ID","C90_ID"}, {"CRL_VERSAO","C90_VERSAO"} },CRL->(IndexKey(1)) )

oModel:GetModel('MODEL_C90'):SetPrimaryKey({'C90_FILIAL', 'C90_ID', 'C90_VERSAO'})


Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 23/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel   := FWLoadModel( 'TAFA238' )
Local oStruC90 := FWFormStruct( 2, 'C90' )
Local oStruCRL := FWFormStruct( 2, 'CRL' )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_C90', oStruC90, 'MODEL_C90' )

oView:EnableTitleView( 'VIEW_C90', STR0001 )    //"Cadastro de Horários / Turnos de Trabalho"

oView:AddGrid("VIEW_CRL",oStruCRL,"MODEL_CRL")
oView:EnableTitleView("VIEW_CRL",STR0010) //"Horários de Intervalo"

oView:CreateHorizontalBox( 'FIELDSC90', 40 )
oView:CreateHorizontalBox("CRL",60)

oView:SetOwnerView( 'VIEW_C90', 'FIELDSC90' )
oView:SetOwnerView("VIEW_CRL","CRL")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruC90, 'C90')
EndIf

Return oView

//-------------------------------------------------------------------
/*
{Protheus.doc} TAF238Grv    
Funcao de gravacao para atender o registro S-1050 (Tabela de Horarios e turnos de trabalho)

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
Function TAF238Grv( cLayout, nOpc, cFilEv, oXML )    

Local cCabec     := "/eSocial/evtTabHorTur/infoHorContratual"
Local cCmpsNoUpd := "|C90_FILIAL|C90_ID|C90_VERSAO|C90_DTINI|C90_DTFIN|C90_VERANT|C90_PROTUL|C90_PROTPN|C90_EVENTO|C90_STATUS|C90_ATIVO|"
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
Local nCRL       := 0
Local nJ         := 0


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
cValChv := FTafGetVal( cCabec + cTagOper + "/ideHorContratual/codHorContrat", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C90_CODIGO", cValChv, .T.} )
	nIndChv := 4
EndIf

//Verificar se a data inicial foi informado para a chave( Se nao informado sera adotada a database internamente )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideHorContratual/iniValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C90_DTINI", cValChv, .T. } )
	nIndChv := 5
EndIf

//Verificar se a data final foi informado para a chave( Se nao informado sera adotado vazio )
cValChv := FTafGetVal( cCabec + cTagOper + "/ideHorContratual/fimValid", 'C', .F., @aIncons, .F., '', '' )
If !Empty( cValChv )
	Aadd( aChave, { "C", "C90_DTFIN", cValChv, .T.} )
	nIndChv := 2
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

Begin Transaction											
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Funcao para validar se a operacao desejada pode ser realizada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FTafVldOpe( "C90", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA238", cCmpsNoUpd, nIndIDVer, .T., aNewData )		    	      				     		    	      	    		    		    		    		    																					
								                
        		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5 
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Carrego array com os campos De/Para de gravacao das informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRules := TAF238Rul( cTagOper )		
		
		   	oModel:LoadValue( "MODEL_C90", "C90_FILIAL", C90->C90_FILIAL )
            			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )                 					
			 	
				// Faço o Tratamento para salvar a hora corretamente, 
				//usando o formato mm:ss, nos campos que não são de hora segue o padrão de gravação.		 
			 	If (aRules[ nlI, 01 ] == "C90_HRENT") 
					oModel:LoadValue( "MODEL_C90", aRules[ nlI, 01 ],;
						SubStr(FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ), 1,2 ) + ':' +;
						SubStr(FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ), 3,2 ))
				ElseIf (aRules[ nlI, 01 ] == "C90_HRSAI") 
					oModel:LoadValue( "MODEL_C90", aRules[ nlI, 01 ],;
						SubStr(FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ), 1,2 ) + ':' +;
						SubStr(FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ), 3,2 ))
				Else
				 	oModel:LoadValue( "MODEL_C90", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F., ,aRules[ nlI, 01 ] ) )
				EndIf
			Next	
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se trata de uma alteracao deleto todas as linhas do Grid³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc == 4) 
				For nJ := 1 to oModel:GetModel( 'MODEL_CRL' ):Length()
					oModel:GetModel( 'MODEL_CRL' ):GoLine(nJ)
					oModel:GetModel( 'MODEL_CRL' ):DeleteLine()
				Next nJ
			EndIf	
			
			
			/* Esse layout, possui registros 'filhos'(horarioIntervalo). Então faço o controle para salvar
		 	a quantidade de nós que estiverem no xml para os 'filhos'.*/
		 	//CRL
		 	nCRL := 1
		 	
			While oDados:XPathHasNode(cCabec + cTagOper + "/dadosHorContratual/horarioIntervalo[" + CVALTOCHAR(nCRL) + "]"  )
				If (nCRL > 1) .Or. (nOpc == 4)			
					// é necessário atribuir LVALID para que permita o addline();
		          	oModel:GetModel( "MODEL_CRL" ):LVALID := .T.            			
					oModel:GetModel( "MODEL_CRL" ):AddLine()
					
				EndIf
				//Começa a salvar as informações;
				
				// Faço o Tratamento para salvar a hora corretamente, usando o formato mm:ss
				oModel:LoadValue( "MODEL_CRL", "CRL_INIINT", ;
						SubStr(FTafGetVal( cCabec + cTagOper + "/dadosHorContratual/horarioIntervalo[" + CVALTOCHAR(nCRL) + "]/inicioInterv", "C", .F., @aIncons, .F. ), 1,2 ) + ':' +;
						SubStr(FTafGetVal( cCabec + cTagOper + "/dadosHorContratual/horarioIntervalo[" + CVALTOCHAR(nCRL) + "]/inicioInterv", "C", .F., @aIncons, .F. ), 3,2 ))
				// Faço o Tratamento para salvar a hora corretamente, usando o formato mm:ss						
				oModel:LoadValue( "MODEL_CRL", "CRL_FIMINT", ;
						SubStr(FTafGetVal( cCabec + cTagOper + "/dadosHorContratual/horarioIntervalo[" + CVALTOCHAR(nCRL) + "]/terminoInterv", "C", .F. , @aIncons, .F. ) , 1,2 ) + ':' +;
						SubStr(FTafGetVal( cCabec + cTagOper + "/dadosHorContratual/horarioIntervalo[" + CVALTOCHAR(nCRL) + "]/terminoInterv", "C", .F. , @aIncons, .F. ) , 3,2 ))
				
				nCRL := nCRL + 1
				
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
/*/{Protheus.doc} TAF238Rul           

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
Static Function TAF238Rul( cTagOper )
                                 
Local aRull := {}     
Local cCabec := "/eSocial/evtTabHorTur/infoHorContratual"

aAdd( aRull, { "C90_CODIGO", cCabec + cTagOper + "/ideHorContratual/codHorContrat"   , "C", .F. } ) //codJornada
aAdd( aRull, { "C90_DESCRI", cCabec + cTagOper + "/ideHorContratual/codHorContrat"   , "C", .F. } ) //codJornada
Aadd( aRull, { "C90_HRENT", cCabec + cTagOper + "/dadosHorContratual/hrEntr", "C", .F. } ) //hrEntr
Aadd( aRull, { "C90_HRSAI", cCabec + cTagOper + "/dadosHorContratual/hrSaida", "C", .F. } ) //hrSaida
Aadd( aRull, { "C90_TPINT", cCabec + cTagOper + "/dadosHorContratual/tpInterv", "C", .F. } ) //tpInterv
Aadd( aRull, { "C90_DURINT",cCabec + cTagOper + "/dadosHorContratual/durInterv", "C", .F. } ) //durInterv
Aadd( aRull, { "C90_DURJOR",cCabec + cTagOper + "/dadosHorContratual/durJornada", "C", .F. } ) //durJornada
Aadd( aRull, { "C90_TPJORN",cCabec + cTagOper + "/dadosHorContratual/tpJornada", "C", .F. } ) //tpJornada
Aadd( aRull, { "C90_DTPJOR",cCabec + cTagOper + "/dadosHorContratual/descTpJornada", "C", .F. } ) //descTpJornada
Aadd( aRull, { "C90_DELENT",cCabec + cTagOper + "/dadosHorContratual/varHorario/deltaEntrada", "C", .F. } ) //deltaEntrada
Aadd( aRull, { "C90_DELSAI",cCabec + cTagOper + "/dadosHorContratual/varHorario/deltaSaida", "C", .F. } ) //deltaSaida

	                      
Return ( aRull )          

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param  oModel -> Modelo de dados

@Return .T.

@Author Anderson Costa
@Since 07/10/2013
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel )                              
Local aModels := {}
	Begin Transaction 
	
	//1 FIELDS, 2 GRID
	aAdd( aModels,{'MODEL_C90',1})
	aAdd( aModels,{'MODEL_CRL',2})
	
	IntESocial( oModel, aModels, 3)
	End Transaction
	

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF238Xml
Funcao de geracao do XML para atender o registro S-1050
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1000

@author Anderson Costa
@since 04/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF238Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "1050"
Local cReg     := "TabHorTur"
Local cEvento  := ""
Local cDtIni   := ""
Local cDtFin   := ""
Local cId := ""
Local cVerAnt := ""

Local aAreaC90 := {}

Default lJob   := .F.

If C90->C90_EVENTO $ "I|A"

	If C90->C90_EVENTO == "A"
		cEvento := "alteracao"

		cId := C90->C90_ID 
		cVerAnt := C90->C90_VERANT
		
		BeginSql alias 'C90TEMP'
			SELECT C90.C90_DTINI,C90.C90_DTFIN
			FROM %table:C90% C90
			WHERE C90.C90_FILIAL= %xfilial:C90% AND
			C90.C90_ID = %exp:cId% AND C90.C90_VERSAO = %exp:cVerAnt% AND 
			C90.%notDel%
		EndSql  
		cDtIni := Iif(!Empty(('C90TEMP')->C90_DTINI), Substr( ('C90TEMP')->C90_DTINI,3,4 ) + "-" + Substr( ('C90TEMP')->C90_DTINI,1,2 ), "" )
		cDtFIN := Iif(!Empty(('C90TEMP')->C90_DTFIN), Substr( ('C90TEMP')->C90_DTFIN,3,4 ) + "-" + Substr( ('C90TEMP')->C90_DTFIN,1,2 ), "" )
		
		('C90TEMP')->( DbCloseArea() )
	Else
		cEvento := "inclusao"
		cDtIni := Iif(!Empty(C90->C90_DTINI), Substr( C90->C90_DTINI,3,4 ) + "-" + Substr( C90->C90_DTINI,1,2 ), "" )
		cDtFIN := Iif(!Empty(C90->C90_DTFIN), Substr( C90->C90_DTFIN,3,4 ) + "-" + Substr( C90->C90_DTFIN,1,2 ), "" )
	EndIf

	cXml +=			"<infoHorContratual>"
	cXml +=				"<" + cEvento + ">"
	cXml +=					"<ideHorContratual>"
	cXml +=						xTafTag("codHorContrat",C90->C90_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)
	If !Empty(cDtFin)
		cXml +=						xTafTag("fimValid",cDtFin)
	Endif
	cXml +=					"</ideHorContratual>"
	cXml +=					"<dadosHorContratual>"
	cXml +=						xTafTag("hrEntr",StrTran(C90->C90_HRENT, ":", ""))
	cXml +=						xTafTag("hrSaida",StrTran(C90->C90_HRSAI, ":", ""))
	cXml +=						xTafTag("durJornada",Alltrim(C90->C90_DURJOR))
	cXml +=						xTafTag("perHorFlexivel",xFunTrcSN(C90->C90_PERFLH,1))
	
		
	("CRL")->( DbSetOrder( 1 ) )
	("CRL")->( DbSeek ( xFilial("CRL")+C90->C90_ID+C90->C90_VERSAO) )
	//Laço para geração dos registros filhos
	While CRL->( !Eof()) .And. (xFilial("CRL")+C90->C90_ID+C90->C90_VERSAO == xFilial("CRL")+CRL->CRL_ID+CRL->CRL_VERSAO)
		cXml +=					"<horarioIntervalo>"
		cXml +=						xTafTag("tpInterv",Alltrim(CRL->CRL_TPINTE))
		cXml +=						xTafTag("durInterv",Alltrim(CRL->CRL_DURINT))
		If !Empty(CRL->CRL_INIINT)
			cXml +=						xTafTag("iniInterv",StrTran(CRL->CRL_INIINT, ":", ""))
		Endif
		If !Empty(CRL->CRL_FIMINT)
			cXml +=						xTafTag("termInterv",StrTran(CRL->CRL_FIMINT, ":", ""))
		Endif
		cXml +=					"</horarioIntervalo>"	
		CRL->( dbSkip() )
	EndDo

	cXml +=					"</dadosHorContratual>"

	If C90->C90_EVENTO == "A"
		cXml +=				"<novaValidade>"
		cXml +=					xTafTag("iniValid",cDtIni)
		If !Empty(cDtFin)
			cXml +=					xTafTag("fimValid",cDtFin)
		Endif
		cXml +=				"</novaValidade>"
	EndIf

	cXml +=				"</" + cEvento + ">"
	cXml +=			"</infoHorContratual>"

ElseIf C90->C90_EVENTO == "E"
	cXml +=			"<infoHorContratual>"
	cXml +=				"<exclusao>"
	cXml +=					"<ideHorContratual>"
	cXml +=						xTafTag("codHorContrat",C90->C90_CODIGO)
	cXml +=						xTafTag("iniValid",cDtIni)
	If !Empty(cDtFin)
		cXml +=						xTafTag("fimValid",cDtFin)
	Endif
	cXml +=					"</ideHorContratual>"
	cXml +=				"</exclusao>"
	cXml +=			"</infoHorContratual>"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"C90",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf238Vld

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
Function Taf238Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	:= {}
Local aDadosUtil	:= {} 
Local cStatus		:= ""
Local lValida		:= .F.
                 
Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := C90->( Recno() )

lValida := ( C90->C90_STATUS $ ( " |1" ) )

If lValida
	If C90->C90_EVENTO == "I"
		xVldRegra( "C90","REGRA_TABGERAL_INCLUSAO_PERIODO_CONFLITANTE",@aLogErro,,"C90" )

	ElseIf C90->C90_EVENTO == "A"
		xVldRegra( "C90", "REGRA_TABGERAL_EXISTE_REGISTRO_ALTERADO", @aLogErro,, "C90"  )
		xVldRegra( "C90", "REGRA_TABGERAL_ALTERACAO_PERIODO_CONFLITANTE", @aLogErro,, "C90" )

	ElseIf C90->C90_EVENTO == "E"
		xVldRegra( "C90", "REGRA_TABGERAL_EXISTE_REGISTRO_EXCLUIDO", @aLogErro,,"C90" )

	EndIf
	
	aAdd(aDadosUtil, {CtoD("01/" + Substr(C90->C90_DTINI,1,2) + "/" + Substr(C90->C90_DTINI,3,4)), ;
		LastDate(CtoD("01/" + Substr(C90->C90_DTFIN,1,2) + "/" + Substr(C90->C90_DTFIN,3,4))), C90->C90_FILIAL}) 
	
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",aLogErro, aDadosUtil,"C90")       
	     
	//Tag obrigatoria para a geracao do XML

	//Codigo obrigatorio para a geracao do XML
	If Empty(C90->C90_CODIGO)                                           
		AADD(aLogErro,{"C90_CODIGO","000010","C90", nRecno }) 	//STR000010 - "Campo Inconsistente ou Vazio" 
	EndIf
	
	//Validacao da data inicial      
	If Empty(C90->C90_DTINI)                                            
		Aadd( aLogErro, { "C90_DTINI","000009", "C90", nRecno } ) //000009 - "Data Inconsistente ou Vazia" 
	ElseIf !xVldFormDt(C90->C90_DTINI, "MMAAAA")
		aAdd( aLogErro, { "C90_DTINI", "000432", "C90", nRecno } ) //000432 - O valor do campo difere do formato esperado.
	EndIf
	
	//Hora de Entrada
	If !Empty(C90->C90_HRENT) .And. !(xFunVldHor("C90->C90_HRENT")) 
		AADD(aLogErro,{"C90_HRENT","000007", "C90", nRecno }) //STR0007 - "Hora Inconsistente ou Vazia"     	    		
	EndIf
	
	//Hora de Saida
	If !Empty(C90->C90_HRSAI) .And. !(xFunVldHor("C90->C90_HRSAI")) 
		AADD(aLogErro,{"C90_HRSAI","000007", "C90", nRecno }) //STR0007 - "Hora Inconsistente ou Vazia"     	    		
	EndIf
	//Campos nao obrigatorios serao validados somente se nao estiverem vazios

	//Validacao se a data Final eh maior que a data Inicial
	If !Empty(C90->C90_DTFIN)
		If xFunDtPer(C90->C90_DTFIN, .T.) <= xFunDtPer(C90->C90_DTINI)                         
			Aadd( aLogErro, { "C90_DTINI","000294", "C90", nRecno } ) //000294 - "A Data Final ( Se Informada ) deve ser posterior a Data Inicial"
		EndIf 
		If !xVldFormDt(C90->C90_DTFIN, "MMAAAA")
			aAdd( aLogErro, { "C90_DTFIN", "000432", "C90", nRecno } ) //000432 - O valor do campo difere do formato esperado.
		EndIf
	EndIf
	
	("CRL")->( DbSetOrder( 1 ) )
	("CRL")->( DbSeek ( xFilial("CRL")+C90->C90_ID+C90->C90_VERSAO) )
	//Laço para geração dos registros filhos
	While CRL->( !Eof()) .And. (xFilial("CRL")+C90->C90_ID+C90->C90_VERSAO == xFilial("CRL")+CRL->CRL_ID+CRL->CRL_VERSAO)
	
	
		//Inicio intervalo
		If (AllTrim(CRL->CRL_TPINTE) == "1") .And. Empty(CRL->CRL_INIINT)
			AADD(aLogErro,{"CRL_INIINT","000306", "C90", nRecno }) //STR000306 - " 'Ini. Intervalo' e o 'Fim. Intervalo' devem ser informados apenas quando o 'Tipo de Intervalo' for igual a '1-Intervalo em Horário Fixo' "
			
		ElseIf Val(CRL->CRL_INIINT) < 0 .OR. Val(CRL->CRL_INIINT) > 2359 .OR. Val(right(CRL->CRL_INIINT,2)) > 59
				AADD(aLogErro,{"CRL_INIINT","000598", "C90", nRecno }) //STR000598 - "Campo Inconsistente ou Vazio"    			
		EndIf	    			
		
		//Termino intervalo
		If (AllTrim(CRL->CRL_TPINTE) == "1") .And. Empty(CRL->CRL_FIMINT)
			AADD(aLogErro,{"CRL_FIMINT","000306", "C90", nRecno }) //STR000306 - " 'Ini. Intervalo' e o 'Fim. Intervalo' devem ser informados apenas quando o 'Tipo de Intervalo' for igual a '1-Intervalo em Horário Fixo' " 
		ElseIf Val(CRL->CRL_FIMINT) < 0 .OR. Val(CRL->CRL_FIMINT) > 2359 .OR. Val(right(CRL->CRL_INIINT,2)) > 59
				AADD(aLogErro,{"CRL_INIINT","000599", "C90", nRecno }) //STR000599 - "Campo Inconsistente ou Vazio"        			
		EndIf
		
		CRL->( dbSkip() )
	EndDo	
				    	
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("C90",.F.)
		C90->C90_STATUS := cStatus
		C90->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"C90_ID","000305", "C90", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf
	
//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)
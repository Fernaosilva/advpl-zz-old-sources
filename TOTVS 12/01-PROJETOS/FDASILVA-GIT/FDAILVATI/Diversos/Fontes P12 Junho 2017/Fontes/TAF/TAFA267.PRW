#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA267.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA267

Cadastro MVC de Reintegracao

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA267()

Local oBrw := FwMBrowse():New()

oBrw:SetDescription(STR0001) //"Reintegração por Determinação Judicial"
oBrw:SetAlias("CMF")
oBrw:SetMenuDef("TAFA267")
oBrw:SetFilterDefault( "CMF_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
oBrw:AddLegend( "CMF_EVENTO == 'I' ", "GREEN" , STR0002 ) //"Registro Incluído"
oBrw:AddLegend( "CMF_EVENTO == 'A' ", "YELLOW", STR0003 ) //"Registro Alterado"
oBrw:AddLegend( "CMF_EVENTO == 'E' ", "RED"   , STR0004 ) //"Registro Excluído"
oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao := { { "" , "TAF267Xml" , "1" }, { "" , "TAF267Vld" , "2" }, { "" , "xFunHisAlt( 'CMF' , 'TAFA267' )", "3" } }
Local aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA267' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA267" , , aFuncao)
EndIf

Return( aRotina )

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()

Local oStruCMF := FwFormStruct(1,"CMF")
Local oModel   := MpFormModel():New("TAFA267",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMF:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_CMF",/*cOwner*/,oStruCMF)
oModel:GetModel("MODEL_CMF"):SetPrimaryKey({"CMF_FUNC","CMF_TPREIN","CMF_NRPROC"})

Return(oModel)

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()

Local oModel    := FWLoadModel("TAFA267")
Local oStruCMF  := FWFormStruct(2,"CMF")
Local oView     := FWFormView():New()

oView:SetModel(oModel)

oView:AddField("VIEW_CMF",oStruCMF,"MODEL_CMF")

oView:EnableTitleView("VIEW_CMF",STR0001) //"Reintegração por Determinação Judicial"
oView:CreateHorizontalBox("FIELDSCMF",100)
oView:SetOwnerView("VIEW_CMF","FIELDSCMF")

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	xFunRmFStr(@oStruCMF,"CMF")
EndIf

Return(oView)

//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@param  oModel -> Modelo de dados
@return .T.

@author Felipe C. Seolin
@since 09/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)


Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cChvRegAnt := ""
Local cEvento	 := ""
Local nOperation := oModel:GetOperation()

Local nlI, nlY   := 0 
Local aGrava     := {}

Local oModelCMF  := Nil

Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMF', 'CMF_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_DELETE 

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMF->( DbSetOrder( 3 ) )
	    If CMF->( MsSeek( xFilial( 'CMF' ) + M->CMF_ID + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If CMF->CMF_STATUS $ ( "2|3|4" ) 
				
				If nOperation == MODEL_OPERATION_DELETE 
					oModel:DeActivate()
					oModel:SetOperation( 4 ) 	
					oModel:Activate()
		        EndIf
		        
				oModelCMF := oModel:GetModel( 'MODEL_CMF' )     						
										
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    := oModelCMF:GetValue( "CMF_VERSAO" )				
				cProtocolo := oModelCMF:GetValue( "CMF_PROTUL" )
				cEvento	   := oModelCMF:GetValue( "CMF_EVENTO" )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Neste momento eu gravo as informacoes que foram carregadas       ³
				//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
				//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
				//³nao devem ser consideradas neste momento                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nlI := 1 To 1
					For nlY := 1 To Len( oModelCMF:aDataModel[ nlI ] )			
						Aadd( aGrava, { oModelCMF:aDataModel[ nlI, nlY, 1 ], oModelCMF:aDataModel[ nlI, nlY, 2 ] } )
					Next
				Next 
	
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seto o campo como Inativo e gravo a versao do novo registro³
				//³no registro anterior                                       ³ 
				//|                                                           |
				//|ATENCAO -> A alteracao destes campos deve sempre estar     |
				//|abaixo do Loop do For, pois devem substituir as informacoes|
				//|que foram armazenadas no Loop acima                        |
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				FAltRegAnt( 'CMF', '2' )
			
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
					oModel:LoadValue( 'MODEL_CMF', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
				oModel:LoadValue( 'MODEL_CMF', 'CMF_VERSAO', cVersao )
				oModel:LoadValue( 'MODEL_CMF', 'CMF_VERANT', cVerAnt )
				oModel:LoadValue( 'MODEL_CMF', 'CMF_PROTPN', cProtocolo )
				oModel:LoadValue( 'MODEL_CMF', 'CMF_PROTUL', "" )
				
				If nOperation == MODEL_OPERATION_DELETE 		
					oModel:LoadValue( 'MODEL_CMF', 'CMF_EVENTO', "E" )                                               		                    		
				Else
					If cEvento == "E"
						oModel:LoadValue( 'MODEL_CMF', 'CMF_EVENTO', "I" )
					Else
						oModel:LoadValue( 'MODEL_CMF', 'CMF_EVENTO', "A" )
					EndIf			
				EndIf
				    
				FwFormCommit( oModel )
				
			Else         
				cChvRegAnt := CMF->(CMF_ID + CMF_VERANT)              
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³No caso de um evento de Exclusao de um registro com status 'Excluido' deve-se³
				//³perguntar ao usuario se ele realmente deseja realizar a inclusao.            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If CMF->CMF_EVENTO == "E"
	                If nOperation == MODEL_OPERATION_DELETE
	                	If Aviso( STR0004, STR0006, { STR0007, STR0008 }, 1 ) == 2 //##"Registro Excluído" ##"O Evento de exclusão não foi transmitido. Deseja realmente exclui-lo ou manter o evento de exclusão para transmissão posterior ?" ##"Excuir" ##"Manter"
	                		cChvRegAnt := ""
	                	EndIf
		            Else
	                	oModel:LoadValue( "MODEL_CMF", "CMF_EVENTO", "A" )
	                EndIf
				EndIf
													
				If !Empty( cChvRegAnt )
					TAFAltStat( 'CMF', " " )
					FwFormCommit( oModel )				
					If nOperation == MODEL_OPERATION_DELETE
						If CMF->CMF_EVENTO == "A" .Or. CMF->CMF_EVENTO == "E"
							TAFRastro( 'CMF', 1, cChvRegAnt, .T. )
						EndIf
					EndIf
				EndIf
			EndIf	 
		EndIf			
	EndIf      
			
End Transaction 

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF267Xml

Funcao de geracao do XML para atender o registro S-2820
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-2820

@author Felipe C. Seolin
@since 21/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF267Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    := ""
Local cLayout := "2820"
Local cReg    := "Reintegracao"

Default lJob  := .F.

DBSelectArea("C9V")
C9V->(DBSetOrder(2))

cXml +=	"<ideVinculo>"

If C9V->( MSSeek( xFilial("C9V") + CMF->CMF_FUNC + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=	xTafTag("matricula",Posicione("CUP",1,xFilial("CUP")+CMF->CMF_FUNC,"CUP_MATRIC"))
EndIf

cXml +=	"</ideVinculo>"
cXml +=	"<infoReintegracao>"
cXml +=		xTafTag("tpReintegracao",CMF->CMF_TPREIN)
cXml +=		xTafTag("nrProcJud",Posicione("C93",5,xFilial("C93") + CMF->CMF_NRPROC + "1","C93_NRPROC"))
cXml +=		xTafTag("nrLeiAnistia",TrocVlrLei(CMF->CMF_NRLEIJ, 1))
cXml +=		xTafTag("dtEfeito",CMF->CMF_DTEFEI)
cXml +=		xTafTag("dtEfeitoRetorno",CMF->CMF_DTRET)
cXml +=	"</infoReintegracao>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"CMF",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF267Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Felipe C. Seolin
@since 21/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF267Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro := {}
Local aCampos  := {}
Local cChave   := ""
Local cStatus  := ""
Local lValida  := .F.

Default lJob   := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMF->( Recno() )

lValida := ( CMF->CMF_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CMF", "000305", "CMF", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else

	If Empty(CMF->CMF_FUNC)
		aAdd(aLogErro,{"CMF_FUNC","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
	Else

		aCampos := {}
		aAdd(aCampos,{"C9V_CPF"   ,1}) //Valida CPF
		aAdd(aCampos,{"C9V_NIS"   ,3}) //Valida campo vazio
		aAdd(aCampos,{"C9V_MATRIC",3}) //Valida campo vazio

		cChave := CMF->CMF_FUNC + "1"
		xValRegTab("C9V",cChave,2,aCampos,@aLogErro,/*CMD->CMD_DTDESL*/, { "CMF", "CMF_FUNC", nRecno } )
	EndIf

	If Empty(CMF->CMF_TPREIN)

		aAdd(aLogErro,{"CMF_TPREIN","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio

	Else

		If CMF->CMF_TPREIN == "1"

			If Empty(CMF->CMF_NRPROC)
				aAdd(aLogErro,{"CMF_NRPROC","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
			Else
				cChave := CMF->CMF_NRPROC + "1"
				xValRegTab("C93",cChave,5,,@aLogErro,/*C8V->C8V_DTINI,C8V->C8V_DTFIN*/, { "CMF", "CMF_NRPROC", nRecno } )
			EndIf

		ElseIf CMF->CMF_TPREIN == "2"

			If Empty(CMF->CMF_NRLEIJ)
				aAdd(aLogErro,{"CMF_NRLEIJ","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
			EndIf

		EndIf

	EndIf

	If Empty(CMF->CMF_DTEFEI)
		aAdd(aLogErro,{"CMF_DTEFEI","000009","CMF",nRecno}) //Data Inconsistente ou Vazia
	Else
		//Deve ser posterior a data de desligamento informado no evento de desligamento.
	EndIf

	If Empty(CMF->CMF_DTRET)
		aAdd(aLogErro,{"CMF_DTRET","000009","CMF",nRecno}) //Data Inconsistente ou Vazia
	Else
		If CMF->CMF_DTRET < CMF->CMF_DTEFEI
			aAdd(aLogErro,{"CMF_DTRET","000294","CMF",nRecno}) //A Data Final ( Se Informada ) deve ser posterior a Data Inicial
		EndIf
	EndIf

	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("CMF",.F.)
		CMF->CMF_STATUS := cStatus
		CMF->(MsUnlock())
	EndIf

EndIf

//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF267Grv    
Funcao de gravacao para atender o registro S-2365

@parametros:                
cLayout - Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
          alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
          tratamentos de acordo com o layout que esta sendo enviado.
nOpc   -  Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv -  Filial do ERP para onde as informacoes deverao ser importadas
oDados -  Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 

@author Leandro Prado
@since 28/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF267Grv( cLayout, nOpc, cFilEv, oXML )
       
Local cCmpsNoUpd	:= "|CMF_FILIAL|CMF_ID|CMF_VERSAO|CMF_VERANT|CMF_PROTPN|CMF_EVENTO|CMF_STATUS|CMF_ATIVO|"
Local nlI       	:= 0
Local lRet 		:= .F.
Local aIncons		:= {}
Local aRules 	   	:= {}
Local aChave  	:= {}
Local oModel  	:= Nil

Private lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
Private oDados  	:= {}

Default cLayout	:= ""
Default nOpc 		:= 1 
Default cFilEv 	:= ""
Default oXML		:= Nil

oDados := oXML

Aadd( aChave, { "C", "CMF_FUNC", FGetIdInt("cpfTrab", "matricula","/eSocial/evtReintegracao/ideVinculo/cpfTrab",;
	 																		"/eSocial/evtReintegracao/ideVinculo/matricula"), .T. } )
Aadd( aChave, { "C", "CMF_TPREIN", "/eSocial/evtReintegracao/infoReintegracao/tpReintegracao", .F.}  )	
	
Aadd( aChave, { "C", "CMF_NRPROC", +;
					FGetIdInt( "tpProcesso", "nrProcesso", +;
					"J", +;
					"/eSocial/evtReintegracao/infoReintegracao/nrProcJud"), .T. } )
	 
	
	
nIndice := 2	

Begin Transaction
//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'CMF', nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA267', cCmpsNoUpd,1 )
   	      				     		    	      	    		    		    		    		    					
															
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF267Rul( cLayout )
        		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5
			oModel:LoadValue( "MODEL_CMF", "CMF_FILIAL", CMF->CMF_FILIAL ) 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nlI := 1 To Len( aRules )
				oModel:LoadValue( "MODEL_CMF", aRules[ nlI, 01 ], FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. ) )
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
aRules	:= Nil

aSize( aChave, 0 )
aChave	:= Nil

oModel	:= Nil

Return { lRet, aIncons }

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF267Rul           

Regras para gravacao das informacoes do registro S-2365

@Param
nOper      - Operacao a ser realizada ( 3 = Inclusao / 4 = Alteracao / 5 = Exclusao )

@Return	
aRull  - Regras para a gravacao das informacoes

@author Leandro Prado
@since 28/10/2013
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF267Rul( cTagOper )
Local aRull	:= {}

// Campos da tabela CMF	
Aadd( aRull, { "CMF_FUNC", FGetIdInt( "cpfTrab","matricula","/eSocial/evtReintegracao/ideVinculo/cpfTrab",;
	 													"/eSocial/evtReintegracao/ideVinculo/matricula"), "C", .T. } ) //Funcionario
Aadd( aRull, { "CMF_TPREIN", "/eSocial/evtReintegracao/infoReintegracao/tpReintegracao", "C", .F. } )	//dtFimCondicao

Aadd( aRull, { "CMF_NRPROC", +;
					FGetIdInt( "tpProcesso", "nrProcesso", +;
					"J", +;
					"/eSocial/evtReintegracao/infoReintegracao/nrProcJud"), "C", .T. } )
	   
Aadd( aRull, { "CMF_NRLEIJ", TrocVlrLei( TAFExisTag("/eSocial/evtReintegracao/infoReintegracao/nrLeiAnistia" ),2), "C", .T. } )	//dtFimCondicao
Aadd( aRull, { "CMF_DTEFEI", "/eSocial/evtReintegracao/infoReintegracao/dtEfeito", "D", .F. } )	//dtFimCondicao
Aadd( aRull, { "CMF_DTRET",  "/eSocial/evtReintegracao/infoReintegracao/dtEfeitoRetorno", "D", .F. } )	//dtFimCondicao
   
Return ( aRull )


//-------------------------------------------------------------------
/*/{Protheus.doc} TrocVlrLei 

Função para interpretar os valores do como para o campo do nro da Lei de Anistia.



@param		cVlrOri: Valor original
			nTpTroca: Tipo de Troca;
						Se igual 1, troca de número por letra;
						Se igual 2, troca de letra por número;

@return cRet - Retorna o valor alterado.

@author Leandro Prado
@since 28/10/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function TrocVlrLei(cVlrOri, nTpTroca)   

Local cRet := ""

Default cVlrOri	:= ""
Default nTpTroca	:= 1

If !Empty( cVlrOri )
	Do Case
		Case nTpTroca == 1
			 If cVlrOri == '1' 
			 	cRet := "Lei 6.683/1979"
			 ElseIf cVlrOri == '2'
			 	cRet := "Lei 8.632/1993"			
			 ElseIf cVlrOri == '3'
			 	cRet := "Lei 10.559/2002"			 
			 ElseIf cVlrOri == '4'
			 	cRet := "Lei 10.790/2003"			 
			 ElseIf cVlrOri == '5'
			 	cRet := "Lei 11.282/2006"			 
			 EndIf
		Case nTpTroca == 2
			 If Upper(cVlrOri) == "LEI 6.683/1979" 
			 	cRet := "1"
			 ElseIf Upper(cVlrOri) == "LEI 8.632/1993"		
			 	cRet := "2"	
			 ElseIf Upper(cVlrOri) == "LEI 10.559/2002"			 
			 	cRet := "3"
			 ElseIf Upper(cVlrOri) == "LEI 10.790/2003"
			 	cRet := "4"		 
			 ElseIf Upper(cVlrOri) == "LEI 11.282/2006"
			 	cRet := "5"
			 EndIf
	EndCase
EndIf

Return ( cRet )
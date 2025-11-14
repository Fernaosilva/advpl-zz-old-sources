#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA403.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA403
Cadastro de Admissão Preliminar (S-2190)

@author Vitor Henrique
@since 23/10/2015
@version 1.0
/*/ 
//-------------------------------------------------------------------
Function TAFA403()

Local oBrw as object

If TafAtualizado()
	oBrw := FWmBrowse():New()

	oBrw:SetDescription(STR0001) //"Admissão Preliminar"
	oBrw:SetAlias( "T3A" )
	oBrw:SetMenuDef( "TAFA403" )

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T3A","TAFA403","S-2190"))
	Else
		oBrw:SetFilterDefault( "T3A_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf

	TafLegend(2,"T3A",@oBrw)

	oBrw:Activate()

EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Vitor Henrique
@since 23/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF403Xml" 																, "1" } )
Aadd( aFuncao, { "" , "Taf403Vld" 																, "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'T3A', 'TAFA403' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'T3A', 'TAFA403' )" , "3" } )
EndIf

aAdd( aFuncao, { "" , "TAFXmlLote( 'T3A', 'S-2190' , 'evtAdmPrelim' , 'TAF403Xml' )" 	, "5" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

Aadd( aFuncao, { "" , "xFunAltRec( 'T3A' )" , "10" } )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA403' OPERATION 2 ACCESS 0
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA403", "T3A" )
	EndIf
	
Else
	aRotina	:=	xFunMnuTAF( "TAFA403" , , aFuncao)
EndIf

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Vitor Henrique
@since 23/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruT3A as object
Local oModel   as object

oStruT3A 	:= FWFormStruct( 1, 'T3A' )
oModel   	:= MPFormModel():New( 'TAFA403' , , , {|oModel| SaveModel( oModel ) } )
lVldModel 	:= Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT3A:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel }) 		
EndIf

oModel:AddFields('MODEL_T3A', /*cOwner*/, oStruT3A)
oModel:GetModel('MODEL_T3A'):SetPrimaryKey({'T3A_FILIAL', 'T3A_CPF', 'T3A_DTADMI'})

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Vitor Henrique
@since 23/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   as object
Local oStruT3A as object
Local oView    as object

oModel   := FWLoadModel( 'TAFA403' )
oStruT3A := FWFormStruct( 2, 'T3A' )
oView    := FWFormView():New()

oStruT3A :RemoveField("T3A_ID")

oView:SetModel( oModel )
oView:AddField( 'VIEW_T3A', oStruT3A, 'MODEL_T3A' )

oView:EnableTitleView( 'VIEW_T3A', STR0001 )    //"Admissão Preliminar"
oView:CreateHorizontalBox( 'FIELDST3A', 100 )
oView:SetOwnerView( 'VIEW_T3A', 'FIELDST3A' )

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT3A,"T3A")
EndIf

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif .OR. ( FindFunction( "xTafExtmp" ) .And. xTafExtmp() )
	xFunRmFStr(@oStruT3A, 'T3A')
EndIf

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF403Grv
Funcao de gravacao para atender o registro S-2190 (Tabela de Admissão Preliminar)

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

@author Vitor Henrique
@since 04/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF403Grv( cLayout, nOpc, cFilEv, oXML )   
 
Local cTagOper   	as char
Local cCabec     	as char
Local cCmpsNoUpd 	as char
Local cValChv    	as char
Local cNewDtIni  	as char
Local cNewDtFin  	as char
Local cValorXml  	as char
Local cChave	   	as char
Local cInconMsg	as char

Local nIndChv    	as numeric
Local nIndIDVer  	as numeric
Local nI         	as numeric

Local lRet       	as logical

Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array
Local aArea      	as array

Local oModel     	as object

Private oDados   	as array
Private lVldModel	as logical

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil

cTagOper   	:= ""
cCabec     	:= "/eSocial/evtAdmPrelim/infoRegPrelim"
cCmpsNoUpd 	:= "|T3A_FILIAL|T3A_ID|T3A_VERSAO|T3A_VERANT|T3A_PROTUL|T3A_PROTPN|T3A_STATUS|T3A_ATIVO|"
cValChv    	:= ""
cNewDtIni  	:= ""
cNewDtFin  	:= ""
cValorXml  	:= ""
cChave	   		:= ""
cInconMsg  	:= ""

nIndChv    	:= 2
nIndIDVer  	:= 1
nI         	:= 0

lRet       	:= .F.

aIncons    	:= {}
aRules     	:= {}
aChave     	:= {}
aArea      	:= GetArea()

oModel     	:= Nil

oDados 		:= oXML
lVldModel  	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

/*---------------------------------------------------------
Verificar se o cpf foi informado para a chave
---------------------------------------------------------*/
cValChv := FTafGetVal( cCabec + "/cpfTrab", 'C', .F., @aIncons, .F., '', '' )

If !Empty( cValChv )
	Aadd( aChave, { "C", "T3A_CPF", cValChv, .T.} )
	cChave	+= Padr( cValChv, Tamsx3( aChave[ 1, 2 ])[1] )
EndIf

/*---------------------------------------------------------
Verificar se a data de admissao foi informada para a chave
---------------------------------------------------------*/
cValChv := FTafGetVal( cCabec + "/dtAdm", 'C', .F., @aIncons, .F., '', '' )
cValChv := StrTran( cValChv, "-", "" )
cValChv := Substr(cValChv, 1, 4) + Substr(cValChv, 5,2) + Substr(cValChv, 7,2)

If !Empty( cValChv ) 
	Aadd( aChave, { "C", "T3A_DTADMI", cValChv, .T. } )
	cChave += Padr( cValChv, Tamsx3( aChave[ 2, 2 ])[1] )
	nIndChv := 2
EndIf

/*---------------------------------------------------------
Verifica se o evento não foi transmitido
---------------------------------------------------------*/
If !T3A->T3A_STATUS $ ( "2|3|4" ) 

	("T3A")->( DbSetOrder( 2 ) )
	If ("T3A")->( MsSeek( xFilial("T3A") + cChave ) )
		nOpc := 4
	EndIf	

	RestArea(aArea)
EndIf

Begin Transaction

	//---------------------------------------------------------------
	//Funcao para validar se a operacao desejada pode ser realizada
	//---------------------------------------------------------------
	If FTafVldOpe( "T3A", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA403", cCmpsNoUpd, nIndIDVer, .F. )
							
		/*---------------------------------------------------------
		/Quando se tratar de uma Exclusao direta apenas preciso
		realizar o Commit(), nao eh necessaria nenhuma manutencao
		nas informacoes
		---------------------------------------------------------*/
		If nOpc <> 5 

			/*---------------------------------------------------------
			Carrego array com os campos De/Para de gravacao das informacoes
			---------------------------------------------------------*/
			aRules := TAF403Rul( cTagOper )

		   	oModel:LoadValue( "MODEL_T3A", "T3A_FILIAL", xFilial("T3A"))
            			
			/*---------------------------------------------------------
			Rodo o aRules para gravar as informacoes
			---------------------------------------------------------*/
			For nI := 1 To Len( aRules )    
				
				cValorXml := FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., , aRules[ nI, 01 ] )			 				 	
			 	oModel:LoadValue("MODEL_T3A", aRules[ nI, 01 ], cValorXml) 
			             					
			Next			        							
		EndIf
		
		/*---------------------------------------------------------
		Efetiva a operacao desejada
		---------------------------------------------------------*/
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

/*---------------------------------------------------------
Zerando os arrays e os Objetos utilizados no processamento
---------------------------------------------------------*/
aSize( aRules, 0 ) 
aRules     := Nil

aSize( aChave, 0 ) 

aChave     := Nil

Return { lRet, aIncons } 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF403Rul           
Regras para gravacao das informacoes do registro S-1040 do E-Social

@Param
cTagOper - Qual a estrutura de Tags que serao lidas para
gravacao das informacoes

@Return	
aRull  - Regras para a gravacao das informacoes

@author Vitor Henrique
@since 23/10/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF403Rul( cTagOper )

Local aRull  as array
Local cCabec as char

aRull  := {}
cCabec := "/eSocial/evtAdmPrelim/infoRegPrelim"

If oDados:XPathHasNode(cCabec + "/cpfTrab")
	aAdd( aRull, { "T3A_CPF"    , cCabec + "/cpfTrab"   , "C", .F. } ) 		//codFuncao
EndIf

If oDados:XPathHasNode(cCabec + "/dtNascto")
	aAdd( aRull, { "T3A_DTNASC" , cCabec + "/dtNascto"  , "D", .F. } ) 		//iniValid
EndIf

If oDados:XPathHasNode(cCabec + "/dtAdm")
	aAdd( aRull, { "T3A_DTADMI" , cCabec + "/dtAdm"     , "D", .F. } ) 		//fimValid
EndIf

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
Static Function SaveModel(oModel)

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cEvento		as char
Local cChvRegAnt 	as char
Local cAliasQry  	as char

Local nOperation 	as numeric
Local nlI	     	as numeric
Local nlY        	as numeric

Local lRetorno   	as logical

Local aGrava     	as array
Local aCampos    	as array

Local oModelT3A  	as object

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cEvento	:= ""
cChvRegAnt	:= ""
cAliasQry 	:= GetNextAlias()

nOperation	:= oModel:GetOperation()
nlI		   	:= 0
nlY   	   	:= 0

lRetorno  	:= .T.

aGrava    	:= {}
aCampos   	:= {}

oModelT3A 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction
	
	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( 'MODEL_T3A', 'T3A_VERSAO', xFunGetVer() ) 
		
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		/*---------------------------------------------------------
		Seek para posicionar no registro antes de realizar as
		validacoes visto que quando nao esta pocisionado nao eh
		possivel analisar os campos nao usados como _STATUS
		---------------------------------------------------------*/
		T3A->( DbSetOrder( 3 ) )	    	    
		If lGoExtemp .OR. T3A->( MsSeek( xFilial( 'T3A' ) + FwFldGet('T3A_ID') + '1' ) )
			
			//Gravo alteração para o Extemporâneo
			If lGoExtemp
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se o registro ja foi transmitido³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			  	If T3A->T3A_STATUS $ ( "4" ) 
			
					oModelT3A := oModel:GetModel( 'MODEL_T3A' )  
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Busco a versao anterior do registro para gravacao do rastro³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cVerAnt   	:= oModelT3A:GetValue( "T3A_VERSAO" )				
					cProtocolo	:= oModelT3A:GetValue( "T3A_PROTUL" )
					cEvento	:= oModelT3A:GetValue( "T3A_EVENTO" )
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Neste momento eu gravo as informacoes que foram carregadas       ³
					//³na tela, pois neste momento o usuario ja fez as modificacoes que ³
					//³precisava e as mesmas estao armazenadas em memoria, ou seja,     ³
					//³nao devem ser consideradas neste momento                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					For nlI := 1 To 1
						For nlY := 1 To Len( oModelT3A:aDataModel[ nlI ] )			
							Aadd( aGrava, { oModelT3A:aDataModel[ nlI, nlY, 1 ], oModelT3A:aDataModel[ nlI, nlY, 2 ] } )									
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
					FAltRegAnt( 'T3A', '2' )
					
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
						oModel:LoadValue( 'MODEL_T3A', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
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
					oModel:LoadValue( 'MODEL_T3A', 'T3A_VERSAO', cVersao )
					oModel:LoadValue( 'MODEL_T3A', 'T3A_VERANT', cVerAnt )
					oModel:LoadValue( 'MODEL_T3A', 'T3A_PROTPN', cProtocolo )
					oModel:LoadValue( 'MODEL_T3A', 'T3A_PROTUL', "" )
				
					TafGrvExt( oModel, 'MODEL_T3A', 'T3A' )			
				
				Endif	
		
			EndIf
			
			//Gravo a alteração
			FwFormCommit( oModel )
			TAFAltStat( 'T3A', " " ) 
			
		EndIf
						
	ElseIf nOperation == MODEL_OPERATION_DELETE
	
		oModel:DeActivate()
		oModel:SetOperation( 5 )
		oModel:Activate()

		FwFormCommit( oModel )
	EndIf
	
End Transaction 

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF403Xml
Funcao de geracao do XML para atender o registro S-1040
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias corrente (Parametro padrao MVC)
nRecno - Recno corrente (Parametro padrao MVC)
nOpc   - Opcao selecionada (Parametro padrao MVC)
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-1040

@author Vitor Henrique
@since 04/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF403Xml( cAlias, nRecno, nOpc, lJob )

Local cXml     as char
Local cLayout  as char
Local cReg     as char
Local cId      as char
Local cVerAnt  as char

Local aAreaT3A as array

Default lJob   := .F.

cXml     := ""
cLayout  := "2190"
cReg     := "AdmPrelim"
cId      := ""
cVerAnt  := ""

aAreaT3A := {}

cXml +=			"<infoRegPrelim>"
cXml +=				xTafTag("cpfTrab" ,T3A->T3A_CPF)
cXml +=				xTafTag("dtNascto",T3A->T3A_DTNASC)
cXml +=				xTafTag("dtAdm"   ,T3A->T3A_DTADMI)
cXml +=			"</infoRegPrelim>"

/*---------------------------------------------------------
Estrutura do cabecalho
---------------------------------------------------------*/
cXml := xTafCabXml(cXml,"T3A",cLayout,cReg)

/*---------------------------------------------------------
Executa gravacao do registro
---------------------------------------------------------*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

//-------------------------------------------------------------------
/*/{Protheus.doc} Taf403Vld
Funcao que valida os dados do registro posicionado,
verificando se ha incoerencias nas informacos 
caso seja necessario gerar um XML

lJob - Informa se foi chamado por Job

@return .T.

@author Vitor Henrique
@since 23/10/2015
@version 1.0
/*/                                                                                                                                          
//-------------------------------------------------------------------
Function Taf403Vld( cAlias, nRecno, nOpc, lJob )

Local cStatus    	as char

Local aLogErro   	as array 
Local aDadosUtil 	as array 

Local lValida    	as logical

Local dIniESoc  	as Date
Local dIniNPer	as Date
                 
Default lJob 		:= .F. 

cStatus    := ""

aLogErro   := {} 
aDadosUtil := {} 

lValida    := .F.

/*---------------------------------------------------------
Garanto que o Recno seja da tabela referente ao cadastro
principal
---------------------------------------------------------*/
nRecno 	:= T3A->( Recno() )
lValida 	:= ( T3A->T3A_STATUS $ ( " |1" ) )
dIniESoc 	:= TAFGetIniESocial()
dIniNPer	:= xIniNPer()

If lValida		

	aAdd(aDadosUtil, {T3A->T3A_DTADMI, T3A->T3A_DTADMI, T3A->T3A_FILIAL})
		 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil,"T3A")       
		    
	If T3A->T3A_DTADMI <= T3A->T3A_DTNASC                                           
		AADD(aLogErro,{"T3A_DTADMI","000699","T3A",nRecno}) //STR000699 - " A data de admissão deve ser posterior à data de nascimento do trabalhador" 
	EndIf
	
	/* Retirado Validação no 2.4.1	
	If T3A->T3A_DTADMI < dIniESoc
		AADD(aLogErro,{"T3A_DTADMI","000982","T3A",nRecno}) //STR0982 - "A data de admissão do trabalhador deve ser igual ou posterior à data de início da obrigatoriedade do empregador ao eSocial."
	EndIf
	*/
	If T3A->T3A_DTADMI < dIniNPer
		AADD(aLogErro,{"T3A_DTADMI","001087","T3A",nRecno}) //STR1087 - "A data de admissão do trabalhador deve ser igual ou posterior à data de início da obrigatoriedade dos eventos não periódicos para o empregador."
	EndIf

	/*---------------------------------------------------------
	ATUALIZO O STATUS DO REGISTRO
	---------------------------------------------------------*/
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T3A",.F.)
		T3A->T3A_STATUS := cStatus
		T3A->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"T3A_ID","000305","T3A",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

/*---------------------------------------------------------
Não apresento o alert quando utilizo o JOB para validar
---------------------------------------------------------*/
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	 	as char
Local cId		 	as char

Local nOperation 	as numeric
Local nlY        	as numeric
Local nlI		 	as numeric

Local aCampos    	as array
Local aGrava     	as array
Local aGravaT3A  	as array

Local oModelT3A 	as object

cVerAnt    	:= ""
cProtocolo 	:= ""
cVersao    	:= ""
cChvRegAnt 	:= ""
cEvento	   	:= ""
cId		   		:= ""

nOperation 	:= oModel:GetOperation()
nlY        	:= 0
nlI		   		:= 0

aCampos    	:= {}
aGrava     	:= {}
aGravaT3A  	:= {}

oModelT3A  	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	/*---------------------------------------------------------
	Posiciona o item
	---------------------------------------------------------*/
	("T3A")->( DBGoTo( nRecno ) )
	
	oModelT3A	:= oModel:GetModel( 'MODEL_T3A' )
										
	/*---------------------------------------------------------
	Busco a versao anterior do registro para gravacao do rastro
	---------------------------------------------------------*/
	cVerAnt   	:= oModelT3A:GetValue( "T3A_VERSAO" )
	cProtocolo	:= oModelT3A:GetValue( "T3A_PROTUL" )
	cEvento	:= oModelT3A:GetValue( "T3A_EVENTO" )
		       		        						
	/*---------------------------------------------------------
	Neste momento eu gravo as informacoes que foram carregadas
	na tela, pois neste momento o usuario ja fez as modificacoes
	que precisava e as mesmas estao armazenadas em memoria,
	ou seja, nao devem ser consideradas neste momento
	---------------------------------------------------------*/
	For nlI := 1 To 1
		For nlY := 1 To Len( oModelT3A:aDataModel[ nlI ] )
			Aadd( aGrava, { oModelT3A:aDataModel[ nlI, nlY, 1 ], oModelT3A:aDataModel[ nlI, nlY, 2 ] } )
		Next
	Next
	  																									                                                     
	/*---------------------------------------------------------
	Seto o campo como Inativo e gravo a versao do novo registro
	no registro anterior
	ATENCAO -> A alteracao destes campos deve sempre estar
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima
	---------------------------------------------------------*/
	FAltRegAnt( 'T3A', '2' )

	/*---------------------------------------------------------
	Neste momento eu preciso setar a operacao do modeL como
	Inclusao
	---------------------------------------------------------*/
	oModel:DeActivate()
	oModel:SetOperation( 3 )
	oModel:Activate()
					
	/*---------------------------------------------------------
	Neste momento eu realizo a inclusao do novo registro ja
	contemplando as informacoes alteradas pelo usuario
	---------------------------------------------------------*/
	For nlI := 1 To Len( aGrava )
		oModel:LoadValue( 'MODEL_T3A', aGrava[ nlI, 1 ], aGrava[ nlI, 2 ] )
	Next					         
	       
	/*---------------------------------------------------------
	Busco a nova versao do registro
	---------------------------------------------------------*/
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3A", "T3A_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3A", "T3A_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3A", "T3A_PROTPN", cProtocolo )
	oModel:LoadValue( "MODEL_T3A", "T3A_PROTUL", "" )
	// Tratamento para limpar o ID unico do xml
	cAliasPai := "T3A"
	If TAFColumnPos( cAliasPai+"_XMLID" )
		oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
	EndIf
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3A", "T3A_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3A", "T3A_ATIVO", "1" )		

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_T3A', 'T3A' )	
	EndIf
	
	FwFormCommit( oModel )
	TAFAltStat( 'T3A',"6" )
	
End Transaction
	
Return ( .T. )
//-------------------------------------------------------------------

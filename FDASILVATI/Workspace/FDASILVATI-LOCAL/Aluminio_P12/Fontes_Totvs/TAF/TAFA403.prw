#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA403.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA403
Cadastro de Admissão Preliminar

@author Vitor Henrique
@since 23/10/2015
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA403()

Local cTitulo, cMensagem := ""
Private oBrw := FWmBrowse():New()

If !TAFVldAmb( "2" , "S-2190" )
	
	cTitulo :=  STR0015	//"Dicionário Incompatível"
	cMensagem := TafAmbInvMsg()
	Aviso( cTitulo, cMensagem, { STR0016 }, 3 ) // #"Encerrar"

Else

	oBrw := FWmBrowse():New()
	
	oBrw:SetDescription(STR0001) //"Admissão Preliminar"
	oBrw:SetAlias( "T3A" )
	oBrw:SetMenuDef( "TAFA403" )
	oBrw:SetFilterDefault( "T3A_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	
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
Local aFuncao := {}
Local aRotina := {}

Aadd( aFuncao, { "" , "TAF403Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf403Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T3A', 'TAFA403' )" , "3" } )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA403' OPERATION 2 ACCESS 0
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
Local oStruT3A := FWFormStruct( 1, 'T3A' )
Local oModel   := MPFormModel():New( 'TAFA403' , , , {|oModel| SaveModel( oModel ) } )

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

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
Local oModel   := FWLoadModel( 'TAFA403' )
Local oStruT3A := FWFormStruct( 2, 'T3A' )
Local oView    := FWFormView():New()

oStruT3A :RemoveField("T3A_ID")

oView:SetModel( oModel )
oView:AddField( 'VIEW_T3A', oStruT3A, 'MODEL_T3A' )

oView:EnableTitleView( 'VIEW_T3A', STR0001 )    //"Admissão Preliminar"
oView:CreateHorizontalBox( 'FIELDST3A', 100 )
oView:SetOwnerView( 'VIEW_T3A', 'FIELDST3A' )

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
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

Local cTagOper   	:= ""
Local cCabec     	:= "/eSocial/evtAdmPrelim/infoRegPrelim"
Local cCmpsNoUpd 	:= "|T3A_FILIAL|T3A_ID|T3A_VERSAO|T3A_VERANT|T3A_PROTUL|T3A_PROTPN|T3A_STATUS|T3A_ATIVO|"
Local cValChv    	:= ""
Local cNewDtIni  	:= ""
Local cNewDtFin  	:= ""
Local cValorXml  	:= ""
Local cChave	    := ""
Local cMensagem		:= ""
Local cInconMsg 	:= ""
Local nIndChv    	:= 2
Local nIndIDVer  	:= 1
Local nI         	:= 0
Local lRet       	:= .F.
Local aIncons    	:= {}
Local aRules     	:= {}
Local aChave     	:= {}
Local aArea      	:= GetArea()
Local oModel     	:= Nil 
Local cEnter	    := Chr(13) + Chr(10)

Private oDados      := Nil
Private lVldModel   := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil


If !TAFVldAmb( "2" , "S-2190" )
	
	cMensagem := STR0015 + cEnter // #"Dicionário Incompatível"
	cMensagem += TafAmbInvMsg()

	Aadd(aIncons, cMensagem)

Else
	oDados := oXML
	
	//Verificar se o cpf foi informado para a chave 
	cValChv := FTafGetVal( cCabec + "/cpfTrab", 'C', .F., @aIncons, .F., '', '' )
	If !Empty( cValChv )
		Aadd( aChave, { "C", "T3A_CPF", cValChv, .T.} )
		cChave	+= Padr( cValChv, Tamsx3( aChave[ 1, 2 ])[1] )
	EndIf
	
	//Verificar se a data de admissao foi informada para a chave
	cValChv := FTafGetVal( cCabec + "/dtAdm", 'C', .F., @aIncons, .F., '', '' )
	cValChv := StrTran( cValChv, "-", "" )
	cValChv := Substr(cValChv, 1, 4) + Substr(cValChv, 5,2) + Substr(cValChv, 7,2)
	If !Empty( cValChv ) 
		Aadd( aChave, { "C", "T3A_DTADMI", cValChv, .T. } )
		cChave += Padr( cValChv, Tamsx3( aChave[ 2, 2 ])[1] )
		nIndChv := 2
	EndIf
	
	//Verifica se o evento não foi transmitido
	If !T3A->T3A_STATUS $ ( "2|3|4" ) 
	
		("T3A")->( DbSetOrder( 2 ) )
		If ("T3A")->( MsSeek( xFilial("T3A") + cChave ) )
			nOpc := 4
		EndIf	
		RestArea(aArea)
	EndIf
	
	Begin Transaction											
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para validar se a operacao desejada pode ser realizada³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If FTafVldOpe( "T3A", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA403", cCmpsNoUpd, nIndIDVer, .F. )
								
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
			//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nOpc <> 5 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Carrego array com os campos De/Para de gravacao das informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRules := TAF403Rul( cTagOper )
	
			   	oModel:LoadValue( "MODEL_T3A", "T3A_FILIAL", xFilial("T3A"))
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Rodo o aRules para gravar as informacoes³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nI := 1 To Len( aRules )    
					
					cValorXml := FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., , aRules[ nI, 01 ] )			 				 	
				 	oModel:LoadValue("MODEL_T3A", aRules[ nI, 01 ], cValorXml) 
				             					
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
			EndIf
		          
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
EndIf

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

Local aRull  := {}
Local cCabec := "/eSocial/evtAdmPrelim/infoRegPrelim"

if oDados:XPathHasNode(cCabec + "/cpfTrab")
	aAdd( aRull, { "T3A_CPF"    , cCabec + "/cpfTrab"   , "C", .F. } ) 		//codFuncao
EndIf
if oDados:XPathHasNode(cCabec + "/dtNascto")
	aAdd( aRull, { "T3A_DTNASC" , cCabec + "/dtNascto"  , "D", .F. } ) 		//iniValid
EndIf
if oDados:XPathHasNode(cCabec + "/dtAdm")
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

Local cVerAnt    := ""  
Local cProtocolo := ""
Local cVersao    := ""  
Local cEvento	 := ""
Local cChvRegAnt := ""
Local nOperation := oModel:GetOperation()
Local lRetorno   := .T.
Local lReturn    := .T.
Local nlI		  := 0
Local nlY   	 := 0   
Local aGrava     := {}
Local aCampos    := {}
Local oModelT3A  := Nil
Local cAliasQry  := GetNextAlias()


Begin Transaction 
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T3A', 'T3A_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    T3A->( DbSetOrder( 3 ) )
	    If T3A->( MsSeek( xFilial( 'T3A' ) + FwFldGet('T3A_ID') + '1' ) )
	    	    	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T3A->T3A_STATUS $ ( "4" ) 
				MsgAlert(xValStrEr("000749"))	        
				lReturn := .F.							          				
			
			ElseIf	T3A->T3A_STATUS == ( "2" )
				MsgAlert(xValStrEr("000727"))
				lReturn := .F.
											
			ElseIf T3A->T3A_STATUS == ( "6" )
				MsgAlert(xValStrEr("000728"))
				lReturn := .F.		
			Endif
				
			If lReturn
				FwFormCommit( oModel )
				TAFAltStat( 'T3A', " " ) 
			Endif                                       		                    			    								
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
Function TAF403Xml(cAlias,nRecno,nOpc,lJob)

Local cXml     := ""
Local cLayout  := "2190"
Local cReg     := "AdmPrelim"
Local aAreaT3A := {}
Local cId      := ""
Local cVerAnt  := ""

Default lJob   := .F.



cXml +=			"<infoRegPrelim>"
cXml +=				xTafTag("cpfTrab" ,T3A->T3A_CPF)
cXml +=				xTafTag("dtNascto",T3A->T3A_DTNASC)
cXml +=				xTafTag("dtAdm"   ,T3A->T3A_DTADMI)
cXml +=			"</infoRegPrelim>"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T3A",cLayout,cReg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
Function Taf403Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro   := {} 
Local cStatus    := ""
Local lValida    := .F.
Local aDadosUtil := {} 

Default lJob := .F. 

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T3A->( Recno() )

lValida := ( T3A->T3A_STATUS $ ( " |1" ) )

If lValida		

	aAdd(aDadosUtil, {T3A->T3A_DTADMI, T3A->T3A_DTADMI, T3A->T3A_FILIAL})
		 
	xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro,aDadosUtil,"T3A")       
		    
	If T3A->T3A_DTADMI <= T3A->T3A_DTNASC                                           
		AADD(aLogErro,{"T3A_DTADMI","000699","T3A",nRecno}) //STR000699 - " A data de admissão deve ser posterior à data de nascimento do trabalhador" 
	EndIf
		
	//ATUALIZO O STATUS DO REGISTRO
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T3A",.F.)
		T3A->T3A_STATUS := cStatus
		T3A->(MsUnlock())
	EndIf
Else
	AADD(aLogErro,{"T3A_ID","000305","T3A",nRecno}) //Registros que já foram transmitidos ao Fisco, não podem ser validados
EndIf

//Não apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@Author Vitor Henrique Ferreira
@Since 30/06/2015
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc  )

Local cVerAnt    := ""
Local cProtocolo := ""
Local cVersao    := ""
Local cChvRegAnt := ""
Local cEvento	   := ""
Local cId		   := ""
Local nOperation := oModel:GetOperation()
Local nlY        := 0
Local nlI		   := 0
Local aCampos    := {}
Local aGrava     := {}
Local aGravaT3A  := {}
Local oModelT3A  := Nil
Local lRetorno   := .T.

Begin Transaction

	//Posiciona o item
	("T3A")->( DBGoTo( nRecno ) )
	
	oModelT3A := oModel:GetModel( 'MODEL_T3A' )       
										
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    := oModelT3A:GetValue( "T3A_VERSAO" )				
	cProtocolo := oModelT3A:GetValue( "T3A_PROTUL" )
	cEvento	   := oModelT3A:GetValue( "T3A_EVENTO" )		
	
	       		        						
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
						         
	       
	//Busco a nova versao do registro
	cVersao := xFunGetVer()
	
	/*---------------------------------------------------------
	ATENCAO -> A alteracao destes campos deve sempre estar     
	abaixo do Loop do For, pois devem substituir as informacoes
	que foram armazenadas no Loop acima                        
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3A", "T3A_VERSAO", cVersao )
	oModel:LoadValue( "MODEL_T3A", "T3A_VERANT", cVerAnt )
	oModel:LoadValue( "MODEL_T3A", "T3A_PROTPN", cProtocolo )
	
	
	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_T3A", "T3A_EVENTO", "E" )
	oModel:LoadValue( "MODEL_T3A", "T3A_ATIVO", "1" )
		
	
	FwFormCommit( oModel )
	TAFAltStat( 'T3A',"6" )
	

End Transaction

Return ( .T. )
   
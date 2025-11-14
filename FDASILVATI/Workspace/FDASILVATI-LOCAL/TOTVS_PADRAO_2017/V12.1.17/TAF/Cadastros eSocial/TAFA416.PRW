#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA416.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA416
Reabertura dos Eventos Periódicos (S-1298)

@author Paulo Santana	
@since 04/01/2016
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA416()

Local oBrw as object

oBrw := FWmBrowse():New()

	oBrw:SetDescription(STR0001)    //"Reabertura dos Eventos Periódicos"
	oBrw:SetAlias( 'T1S')
	oBrw:SetMenuDef( 'TAFA416' )

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("T1S","TAFA416","S-1298"))
	Else
		oBrw:SetFilterDefault( "T1S_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
	EndIf

	TafLegend(2,"T1S",@oBrw)
	oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Paulo Santana	
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF416Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf416Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'T1S', 'TAFA416' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'T1S', 'S-1298' , 'evtReabreEvPer' , 'TAF416Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'T1S' )" , "10" } )
	
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA416' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA416" , , aFuncao)
EndIf

Return( aRotina )
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Paulo Santana	
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruT1S  as object
Local oModel    as object

oStruT1S  :=  FWFormStruct( 1, 'T1S' )
oModel    :=  MPFormModel():New( 'TAFA416' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_T1S', /*cOwner*/, oStruT1S)

oModel:GetModel('MODEL_T1S'):SetPrimaryKey({'T1S_FILIAL', 'T1S_ID', 'T1S_VERSAO'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Paulo Santana	
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   as object
Local oStruT1S as object
Local oView    as object

oModel   := FWLoadModel( 'TAFA416' )
oStruT1S := FWFormStruct( 2,'T1S' )
oView    := FWFormView():New()

oView:SetModel( oModel )

oView:AddField( 'VIEW_T1S', oStruT1S, 'MODEL_T1S' )
oView:EnableTitleView( 'VIEW_T1S', STR0001)//"Reabertura dos Eventos Periódicos"

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruT1S,"T1S")
EndIf
                                           
oView:CreateHorizontalBox( 'FIELDST1S', 100)  

oView:SetOwnerView( 'VIEW_T1S', 'FIELDST1S' )

xFunRmFStr(oStruT1S, 'T1S')//Retira campos de controle da visualização da tela

Return oView
//-------------------------------------------------------------------	
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo	

@author Paulo Santana	
@since 04/01/2016
@version 1.0
		
@param  oModel - Modelo de dados
@return .T.
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation	as numeric
Local oModelT1S		as object
Local cVerAnt		as char
Local cProtocolo	as char
Local cVersao		as char   
Local cEvento		as char
Local cChvRegAnt	as char
Local nX,nY			as numeric
Local aGrava	 	as array
Local lRetorno		as logical

nOperation	:= oModel:GetOperation()
oModelT1S	:= oModel:GetModel("MODEL_T1S") 
cVerAnt		:= ""  
cProtocolo	:= ""
cVersao		:= ""    
cEvento		:= "" 
cChvRegAnt	:= ""
nX := 0
nY		:= 0
aGrava	 	:= {}
lRetorno	:= .T.

Begin Transaction	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_T1S', 'T1S_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel ) 
	
	ElseIf nOperation == MODEL_OPERATION_UPDATE
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seek para posicionar no registro antes de realizar as validacoes,³
	//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
	//³os campos nao usados como _STATUS                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	T1S->( DbSetOrder( 3 ) )
	If T1S->( MsSeek( xFilial( 'T1S' ) + FwFldGet("T1S_ID") + '1' ) )
	    		
		If T1S->T1S_STATUS == "4"
				
			oModelT1S := oModel:GetModel( 'MODEL_T1S' )  
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busco a versao anterior do registro para gravacao do rastro³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cVerAnt   	:= oModelT1S:GetValue( "T1S_VERSAO" )				
			cProtocolo	:= oModelT1S:GetValue( "T1S_PROTUL" )
			cEvento		:= oModelT1S:GetValue( "T1S_EVENTO" )   
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Neste momento eu gravo as informacoes que foram carregadas    ³
			//³na tela, pois o usuario ja fez as modificacoes que precisava  ³
			//³mesmas estao armazenadas em memoria, ou seja, nao devem ser   ³
			//³consideradas agora.					                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nX := 1 To 1
				For nY := 1 To Len( oModelT1S:aDataModel[ nX ] )			
					Aadd( aGrava, { oModelT1S:aDataModel[ nX, nY, 1 ], oModelT1S:aDataModel[ nX, nY, 2 ] } )									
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
			FAltRegAnt( 'T1S', '2' ) 
						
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
			For nX := 1 To Len( aGrava )	
				oModel:LoadValue( 'MODEL_T1S', aGrava[ nX, 1 ], aGrava[ nX, 2 ] )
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
			oModel:LoadValue( 'MODEL_T1S', 'T1S_VERSAO', cVersao )
			oModel:LoadValue( 'MODEL_T1S', 'T1S_VERANT', cVerAnt )
			oModel:LoadValue( 'MODEL_T1S', 'T1S_PROTPN', cProtocolo )
			oModel:LoadValue( 'MODEL_T1S', 'T1S_PROTUL', "" )
						
			oModel:LoadValue( 'MODEL_T1S', 'T1S_EVENTO', "A" )
			// Tratamento para limpar o ID unico do xml
			cAliasPai := "T1S"
			If TAFColumnPos( cAliasPai+"_XMLID" )
				oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
			EndIf

			FwFormCommit( oModel )
			TAFAltStat( 'T1S', " " )

		ElseIf T1S->T1S_STATUS == "2"
			TAFMsgVldOp( oModel, "2" )//"Registro não pode ser alterado. Aguardando processo da transmissão."
			lRetorno := .F.

		Else
			FwFormCommit( oModel )
			TAFAltStat( 'T1S', " " )
		EndIf
	EndIf
		
	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE
	
		cChvRegAnt := T1S->(T1S_ID + T1S_VERANT)  	  

		If !Empty( cChvRegAnt ) 
			TAFAltStat( 'T1S', " " )
			FwFormCommit( oModel )				
			If nOperation == MODEL_OPERATION_DELETE
				If T1S->T1S_EVENTO == "A" .Or. T1S->T1S_EVENTO == "E"
					TAFRastro( 'T1S', 1, cChvRegAnt, .T. )
				EndIf
			EndIf
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		EndIf

	EndIf 
End Transaction     

Return ( lRetorno )	 
	
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF416Vld	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return: .T.
/*/
//-------------------------------------------------------------------
Function TAF416Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro 	as Array
Local lAberto	as logical
Local cAno		as char
Local aAreaT1S  as Array

Default lJob := .F.

aLogErro 	:= {}
lAberto		:= .F.
cAno		:= Substr(dtos(dDatabase),1,4)
aAreaT1S	:= T1S->( GetArea() )

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T1S->( Recno() )

if !(T1S->T1S_STATUS $ "0|4|")
	Begin Transaction
		dbSelectArea("CUO")
		dbSetOrder(2)
		If dbSeek(xFilial("CUO") + T1S->T1S_INDAPU + T1S->T1S_PERAPU + "1")  
			If CUO->CUO_STATUS == '4'
				lAberto := .F.
			Endif
		Endif

		RestArea(aAreaT1S)

		If !lAberto
			aAdd(aLogErro,{"T1S_ID","000814","T1S", nRecno }) //Campo Inconsistente ou Vazio
		Endif

		If ( val(Substr(T1S->T1S_PERAPU,1,4)) > Val(cAno) .Or. val(Substr(T1S->T1S_PERAPU,5,2)) > 12 .Or. val(Substr(T1S->T1S_PERAPU,5,2)) <= 0 ) .And. T1S->T1S_INDAPU  == "1"
			aAdd(aLogErro,{"T1S_PERAPU","000805","T1S", nRecno }) //"Deve ser um mês/ano válido e estar no formato AAAA-MM (Ano-Mês)."
		Endif
		
		If ( val(Substr(T1S->T1S_PERAPU,5,2)) <> 0 .Or. val(Substr(T1S->T1S_PERAPU,1,4)) > Val(cAno) ) .And. T1S->T1S_INDAPU  == "2" 
			aAdd(aLogErro,{"T1S_PERAPU","001078","T1S", nRecno }) //"Deve ser um ano válido e estar no formato AAAA (Ano)."			
		EndIf

		If (Len(Alltrim(T1S->T1S_PERAPU)) <> 4 .And. T1S->T1S_INDAPU == '2' ) .Or. (Len(Alltrim(T1S->T1S_PERAPU)) <> 6 .And. T1S->T1S_INDAPU == '1')
			aAdd(aLogErro,{"T1S_PERAPU","000816","T1S", nRecno }) //"Informar o mês/ano (formato AAAA-MM) de referência das informações, se {indApuracao} for igual a [1], ou apenas o ano (formato AAAA), se {indApuracao} for igual a [2]"
		Endif

		//ATUALIZO O STATUS DO REGISTRO
		cStatus := Iif(Len(aLogErro) > 0,"1","0")
				
		If RecLock("T1S",.F.)
			T1S->T1S_STATUS := cStatus
			T1S->(MsUnlock())
		EndIf
		
	End Transaction 
Else
	AADD(aLogErro,{"T1S","001077","T1S",nRecno}) //"Para os registros que já foram transmitidos ao Fisco ou validados, não é necessário refazer o processo de validação."
EndIf
		
//Nao apresento o alert quando utilizo o JOB para validar
If !lJob
	xValLogEr(aLogErro)
EndIf	

Return(aLogErro)


//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF416Xml
Retorna o Xml do Registro Posicionado 
	
@author Evandro dos Santos Oliveira
@since 28/10/2013
@version 1.0
		
@Param:
lJob - Informa se foi chamado por Job

@return
cXml - Estrutura do Xml do Layout S-1298 
/*/
//-------------------------------------------------------------------
Function TAF416Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    as char
Local cLayout  as char
Local cReg		 as char
Local aMensal  as array

cXml    := ""
cLayout := "1298"
cReg		:= "ReabreEvPer"

If T1S->T1S_INDAPUR == '1'
	aMensal := {T1S->T1S_INDAPU,substr(T1S->T1S_PERAPU,1,4) + "-" + substr(T1S->T1S_PERAPU,5,2)}
Else
	aMensal := {T1S->T1S_INDAPU,substr(T1S->T1S_PERAPU,1,4)}
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T1S", cLayout,cReg, aMensal)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf
	
Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF416Grv
	
@author Evandro dos Santos Oliveira
@since 25/10/2013
@version 1.0
		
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
/*/
//-------------------------------------------------------------------
Function TAF416Grv( cLayout, nOpc, cFilEv, oXML )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local lRet       	as logical
Local aIncons    	as array
Local aChave     	as array
Local oModel     	as object
Local IndApu		as char
Local PerApu		as char	
Private oDados   	as array
Private lVldModel 	as logical
	
Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil

cCmpsNoUpd 	:= "|T1S_FILIAL|T1S_ID|T1S_VERSAO|T1S_VERANT|T1S_PROTUL|T1S_PROTPN|T1S_EVENTO|T1S_STATUS|T1S_ATIVO|"
cCabec     	:= "/eSocial/evtReabreEvPer"
lRet       	:= .F.
aIncons    	:= {}
aChave     	:= {}
oModel     	:= Nil
IndApu		:= ""
PerApu		:= ""
oDados   	:= Nil
lVldModel := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

	oDados := oXML
	
	If nOpc <> 5
		Aadd( aChave, { "C", "T1S_INDAPU"	, cCabec + "/ideEvento/indApuracao", .F. } )
		aAdd( aChave, { "C", "T1S_PERAPU", StrTran(FTafGetVal( cCabec + "/ideEvento/perApur", "C", .F., @aIncons, .F. ),"-",""), .T. } )
		
		//Verifica se o evento ja existe na base
		IndApu		:= FTafGetVal( aChave[ 01, 03 ], aChave[01, 01], aChave[01, 04], @aIncons, .F. )
		PerApu		:= aChave[ 02, 03 ]
		
		/*
		FTafGetVal( aRules[ nlI, 02 ], aRules[nlI, 03], aRules[nlI, 04], @aIncons, .F. )
		Aadd( aRull, {"C91_INDAPU", "/eSocial/evtRemun/ideEvento/indApuracao","C",.F.} )  
		*/
	
		("T1S")->( DbSetOrder( 2 ) )
		If ("T1S")->( MsSeek( xFilial("T1S") + IndApu + PerApu + "1" ))
			nOpc := 4
		EndIf
		
		Begin Transaction 
			If FTafVldOpe( "T1S", 2, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA416", cCmpsNoUpd )
				
				oModel:LoadValue( "MODEL_T1S", "T1S_FILIAL", T1S->T1S_FILIAL )															
				oModel:LoadValue( "MODEL_T1S", "T1S_INDAPU", IndApu )
				oModel:LoadValue( "MODEL_T1S", "T1S_PERAPU", PerApu )
				
				/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				³Efetiva a operacao desejada³
				ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
				FWFormCommit( oModel )	 
				lRet := .T.							 			   
				oModel:DeActivate()
				If FindFunction('TafClearModel')
					TafClearModel(oModel)
				EndIf
		
			EndIf
		End Transaction	
	EndIf

Return { lRet, aIncons } 

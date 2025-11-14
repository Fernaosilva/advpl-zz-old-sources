#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "TAFA269.CH" 
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA269

Exclusão de Evento Enviado Indevidamente

@author Anderson Costa
@since 12/09/2013
@version 1.0

/*/ 
//-------------------------------------------------------------------
Function TAFA269()
Local oBrw  as object

oBrw  :=  FWmBrowse():New()

oBrw:SetDescription(STR0001)    //"Exclusão de Evento Enviado Indevidamente"
oBrw:SetAlias( 'CMJ')
oBrw:SetMenuDef( 'TAFA269' )
oBrw:SetFilterDefault( "CMJ_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos ( 1=Ativo, 2=Inativo )
TafLegend(2,"CMJ",@oBrw)
oBrw:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao as array
Local aRotina as array

aFuncao := {}
aRotina := {}

Aadd( aFuncao, { "" , "TAF269Xml" , "1" } )
Aadd( aFuncao, { "" , "Taf269Vld" , "2" } )
Aadd( aFuncao, { "" , "xFunHisAlt( 'CMJ', 'TAFA269' )" , "3" } )
Aadd( aFuncao, { "" , "TAFXmlLote( 'CMJ', 'S-3000' , 'evtExclusao' , 'TAF269Xml' )" , "5" } )
	
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )


If lMenuDif
	ADD OPTION aRotina Title "Visualizar"       Action 'VIEWDEF.TAFA269' OPERATION 2 ACCESS 0
Else
	aRotina	:=	xFunMnuTAF( "TAFA269" , , aFuncao)
EndIf

Return (aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStruCMJ  as object
Local oModel    as object

oStruCMJ  :=  FWFormStruct( 1, 'CMJ' )
oModel    :=  MPFormModel():New( 'TAFA269' ,,,{|oModel| SaveModel(oModel)})

oModel:AddFields('MODEL_CMJ', /*cOwner*/, oStruCMJ)
oModel:GetModel('MODEL_CMJ'):SetPrimaryKey({'CMJ_FILIAL', 'CMJ_ID', 'CMJ_VERSAO'})

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Anderson Costa
@since 12/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel      as object
Local oStruCMJ    as object
Local oView       as object

oModel      :=  FWLoadModel( 'TAFA269' )
oStruCMJ    :=  FWFormStruct( 2, 'CMJ' )
oView       :=  FWFormView():New()

oView:SetModel( oModel )
oView:AddField( 'VIEW_CMJ', oStruCMJ, 'MODEL_CMJ' )

oView:EnableTitleView( 'VIEW_CMJ', STR0001 )    //"Exclusão de Evento Enviado Indevidamente"
oView:CreateHorizontalBox( 'FIELDSCMJ', 100 )
oView:SetOwnerView( 'VIEW_CMJ', 'FIELDSCMJ' )

xFunRmFStr(@oStruCMJ, 'CMJ')
oStruCMJ:RemoveField('CMJ_REGREF') //Não mostra o campo que tem o R_E_C_N_O_ da origem.

Return oView
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF269Xml
@author Evandro dos Santos Oliveira
@since 23/10/2013
@version 1.0
		
@Param:
lJob   - Informa se foi chamado por Job
nOpc   - Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )

@return
cXml - Estrutura do Xml do Layout S-3000 
/*/
//-------------------------------------------------------------------
Function TAF269Xml(cAlias,nRecno,nOpc,lJob)

Local cXml    	as char
Local cLayout 	as char
Local cReg    	as char 
Local cPerApu   as char
	
Default lJob 	:= .F.
Default cAlias 	:= "CMJ"
Default nRecno	:= 1
Default nOpc	:= 1

cXml    	:= ""
cLayout 	:= "3000"
cReg    	:= "Exclusao" 
cPerApu   := ""

If CMJ->CMJ_INDAPU == '1' .AND. !Empty(CMJ->CMJ_PERAPU)
	If Len(Alltrim(CMJ->CMJ_PERAPU)) > 4
		cPerApu := substr(CMJ->CMJ_PERAPU,1,4) + '-' + substr(CMJ->CMJ_PERAPU,5,7)
	Else
		cPerApu := substr(CMJ->CMJ_PERAPU,1,4) 
	EndIf
ElseIf CMJ->CMJ_INDAPU == '2' .AND. !Empty(CMJ->CMJ_PERAPU)
	cPerApu := substr(CMJ->CMJ_PERAPU,1,4)
Else
	cPerApu := CMJ->CMJ_PERAPU
EndIf

cXml :=		"<infoExclusao>"    
cXml +=	 		xTafTag("tpEvento",Posicione("C8E",1,xFilial("C8E") + CMJ->CMJ_TPEVEN,"C8E_CODIGO"))
cXml +=			xTafTag("nrRecEvt",CMJ->CMJ_NRRECI)


xTafTagGroup("ideTrabalhador"	,{{"cpfTrab" 	,CMJ->CMJ_CPF,,.F.};
							    	, {"nisTrab"	,CMJ->CMJ_NIS,,.T.}};
									, @cXml)	

xTafTagGroup("ideFolhaPagto"	,{{"indApuracao" 	,CMJ->CMJ_INDAPU,,.F.};
							    	, {"perApur"		,cPerApu,,.F.}};
									, @cXml)	

cXml +=		"</infoExclusao>"

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Estrutura do cabecalho³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cXml := xTafCabXml(cXml,"CMJ",cLayout,cReg)

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³Executa gravacao do registro³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)
//-------------------------------------------------------------------	
/*/{Protheus.doc} TAF269Vld	
@author Evandro dos Santos Oliveira
@since 23/10/2013
@version 1.0

@param		
lJob   - Informa se foi chamado por Job
nOpc   - Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
/*/
//-------------------------------------------------------------------
Function TAF269Vld(cAlias,nRecno,nOpc,lJob)

Local aLogErro	as array
Local aCampos   as array
Local cStatus	as numeric
Local cIdTrab	as char
Local cIdCat	as char
Local cCodCat	as char

Default lJob := .F.

aLogErro:= {} 
aCampos := {}
cStatus	:= 0
cIdTrab	:= ''
cIdCat	:= ''
cCodCat	:= ''

DbselectArea('CMJ')

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMJ->( Recno() )
	
If (CMJ->CMJ_STATUS $ (' 1'))	
	
	//Valida o perApur
	If !Empty(CMJ->CMJ_PERAPU) .AND. Empty(CMJ->CMJ_INDAPU)
		AADD(aLogErro,{"CMJ_INDAPU","000010", "CMJ", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	EndIf
	
	If  Empty(CMJ->CMJ_PERAPU) .AND. !Empty(CMJ->CMJ_INDAPU)
		AADD(aLogErro,{"CMJ_PERAPU","000010", "CMJ", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	EndIf
	
	If !Empty(CMJ->CMJ_INDAPU)	
		If !Empty(CMJ->CMJ_PERAPU)
			If CMJ->CMJ_INDAPU == "1"
				If Left(CMJ->CMJ_PERAPU,2) < "01" .Or. Left(CMJ->CMJ_PERAPU,2) > "12" .Or. Len(AllTrim(CMJ->CMJ_PERAPU)) <> 6 //Formato MMAAAA
					AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mes/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
				EndIf
			ElseIf CMJ->CMJ_INDAPU == "2"
				If Len(AllTrim(CMJ->CMJ_PERAPU)) <> 4 //Formato AAAA
					AADD(aLogErro,{"CMJ_PERAPU","000318","CMJ", nRecno }) //STR0318 - "Informar o mes/ano (formato MMAAAA) da folha de pagamento, se {indApuracao} = [1], ou apenas o ano (formato AAAA), se {indApuracao} = [2]"
				EndIf
			EndIf
		EndIf
	EndIf
	
	//CPF
	If !Empty(CMJ->CMJ_NIS) .AND. Empty(CMJ->CMJ_CPF)
		AADD(aLogErro,{"CMJ_CPF","000010", "CMJ", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
	EndIf
	
	
	//Valida NIS
	/*If !Empty(CMJ->CMJ_CPF)
		C9V->( DbSetOrder( 3 ) )
		C9V->( MsSeek ( xFilial("C9V")+ CMJ->CMJ_CPF + '1') )
			
		cIdCat  := Posicione("CUP", 1, xFilial("CUP")+ C9V->C9V_ID ,"CUP_CODCAT")
		cCodCat := Posicione("C87", 1, xFilial("C87")+ cIdCat      ,"C87_CODIGO")
		
		If Empty(CMJ->CMJ_NIS) .AND. cCodCat != '901'
			AADD(aLogErro,{"CMJ_NIS","000010", "CMJ", nRecno }) //STR0010 - "Campo Inconsistente ou Vazio." 
		EndIf
		
		If CMJ->CMJ_NIS != C9V->C9V_NIS
			AADD(aLogErro,{"CMJ_NIS","000725", "CMJ", nRecno }) //STR0725 - "Deve ser um NIS válido e pertencente ao trabalhador" 
		EndIf
	EndIf*/
	

	//ATUALIZO O STATUS DO REGISTRO³
	cStatus := Iif(Len(aLogErro) > 0,"1","0")
	
	Begin Transaction 
		If RecLock("CMJ",.F.)
			CMJ->CMJ_STATUS := cStatus
			CMJ->(MsUnlock())
		EndIf
	End Transaction 

Else
	AADD(aLogErro,{"CMJ","000305", "CMJ", nRecno })   
EndIf
		
//Nao apresento o alert quando utilizo o JOB para validar³
If !lJob
	xValLogEr(aLogErro)
EndIf

	
Return(aLogErro)
//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@author Evandro dos Santos oliveira
@since 23/10/2013
@version 1.0

@param   oModel -  Modelo de dados
@return .T.
/*/
//-------------------------------------------------------------------
Static Function SaveModel(oModel)

Local nOperation 	as numeric
Local oModelCMJ  	as object
Local cVerAnt    	as char 
Local cChave		as char 
Local cProtocolo 	as char
Local cVersao    	as char    
Local cEvento	 	as char 
Local cChvRegAnt 	as char
Local cEvento		as char
Local cAlias		as char
Local cNmFun		as char
Local cInd			as char
Local cCmpExcl		as char
Local nX			as numeric
Local nY			as numeric
Local nReg			as numeric
Local lReturn   	as logical
Local aGrava	 	as array
Local aTafRotn		as array
Local aCampos		as array

nOperation 	:= oModel:GetOperation()
oModelCMJ  	:= oModel:GetModel("MODEL_CMJ")
cVerAnt    	:= "" 
cChave		:= "" 
cProtocolo 	:= ""
cVersao    	:= ""    
cEvento	 	:= "" 
cChvRegAnt 	:= ""
cEvento		:= ""
cAlias		:= ""
cNmFun		:= ""
cInd		:= ""
cCmpExcl	:= ""
nX			:= 0
nY			:= 0
nReg		:= 0
lReturn   	:= .T.
aGrava	 	:= {}
aTafRotn	:= {}
aCampos		:= {}


Begin Transaction	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue( 'MODEL_CMJ', 'CMJ_VERSAO', xFunGetVer() ) 
		FwFormCommit( oModel )  
		
		cEvento  := Posicione("C8E",1,xFilial("C8E") + CMJ->CMJ_TPEVEN,"C8E_CODIGO")
		GerarExclusao(cEvento, CMJ->CMJ_NRRECI, .T.)
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE 
	    

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    CMJ->( DbSetOrder( 3 ) )
	    If CMJ->( MsSeek( xFilial( 'CMJ' ) + CMJ->CMJ_ID + "1" ) )
	    	
			If CMJ->CMJ_STATUS $ ( "4" ) 
				MsgAlert(xValStrEr("000749"))	        
				lReturn := .F.							          				
			
			ElseIf	CMJ->CMJ_STATUS == ( "2" )
				MsgAlert(xValStrEr("000727"))
				lReturn := .F.									
			Endif
			If lReturn
				FwFormCommit( oModel )
				TAFAltStat( 'CMJ', " " ) 
			Endif 
		EndIf

		
	ElseIf nOperation == MODEL_OPERATION_DELETE 
		
		If CMJ->CMJ_STATUS $ ( "2|4" )
			Aviso( STR0002, STR0006, {STR0007}, 1 )
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
			
			//Restaura o registro que havia sido excluido
			cEvento  := Posicione("C8E",1,xFilial("C8E") + CMJ->CMJ_TPEVEN,"C8E_CODIGO")
			aTafRotn := TAFRotinas( cEvento ,4,.F.,2)
			
			If !Empty (aTafRotn)
				cAlias	 := aTafRotn[3]
				cNmFun	 := aTafRotn[1]
				cInd	 := aTafRotn[13]
			
				DbselectArea(cAlias)
				(cAlias)->( DbSetOrder( cInd ) )
		    	If (cAlias)->( MsSeek( xFilial( cAlias ) + CMJ->CMJ_NRRECI + '1'  ) )
					If &(cAlias+"->"+cAlias+"_STATUS") == "6"
						cChave := &(cAlias+"->"+cAlias+"_ID") + &(cAlias+"->"+cAlias+"_VERANT")
						oModel := FWLoadModel(cNmFun)
						oModel:SetOperation(5)
						oModel:Activate()
						FwFormCommit( oModel )
						TAFRastro(cAlias,1,cChave, .T. )
					EndIf
				EndIf
			EndIf
		EndIf
		
	EndIf 
	
End Transaction       
	    
Return (.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF269Grv
@author Vitor Siqueira
@since 16/11/2015
@version 1.0
		
@param
cLayout	- Nome do Layout que esta sendo enviado, existem situacoes onde o mesmo fonte
        		alimenta mais de um regsitro do E-Social, para estes casos serao necessarios
           		tratamentos de acordo com o layout que esta sendo enviado.
nOpc  		- Opcao a ser realizada ( 3 = Inclusao, 4 = Alteracao, 5 = Exclusao )
cFilEv 		- Filial do ERP para onde as informacoes deverao ser importadas
oXML   		- Objeto com as informacoes a serem manutenidas ( Outras Integracoes )  
cTafKey 	- Chave do registro que está sendo excluído.

@Return    
lRet    - Variavel que indica se a importacao foi realizada, ou seja, se as 
		  informacoes foram gravadas no banco de dados
aIncons - Array com as inconsistencias encontradas durante a importacao 
/*/
//-------------------------------------------------------------------
Function TAF269Grv( cLayout, nOpc, cFilEv, oXML, cTafKey )

Local cCmpsNoUpd 	as char
Local cCabec     	as char
Local cLaysOK		as char					
Local cValChv       as char
Local cValorXml     as char
Local cChave	    as char
Local nIndChv    	as numeric
Local nIndIDVer  	as numeric
Local nI         	as numeric
Local nSeqErrGrv  	as numeric
Local lRet       	as logical
Local aIncons    	as array
Local aRules     	as array
Local aChave     	as array
Local oModel     	as object
Local cRecChv	    as char
Local cIdFunc	    as char
Local cFldsIndex 	as char
Local aFldsIndex 	as array
Local cAlias	    as char
Local nIndExc	    as numeric
Local nIndProt	    as numeric
Local nIndApp	    as numeric
Local cTpOper	   	as char
Local cIdEvento  	as char
Local cMensagem  	as char
Local cEnter     	as char
Local cInconMsg  	as char

Local aArea      	as array
Local aTafRotn   	as array
Local cStatus	   	as char

Private oDados   	as array
Private lVldModel	as logical

Default cLayout 	:= ""
Default nOpc     	:= 1
Default cFilEv   	:= ""
Default oXML     	:= Nil
Default cTafKey  	:= ""

cCmpsNoUpd 	:=	"|CMJ_FILIAL|CMJ_ID|CMJ_VERSAO|CMJ_VERANT|CMJ_PROTUL|CMJ_PROTPN|CMJ_EVENTO|CMJ_STATUS|CMJ_ATIVO|"
cCabec     	:=	"/eSocial/evtExclusao/infoExclusao"

//Layouts que podem ser excluídos através desse evento.
cLaysOK		:=	"S-1200|S-1202|S-1207|S-1210|S-1250|S-1260|S-1270|S-1280|S-1300|" +;
				"S-2100|S-2190|S-2200|S-2205|S-2206|S-2210|S-2220|S-2230|S-2240|S-2241|S-2250|S-2298|S-2299|" +;
				"S-2300|S-2306|S-2399" 					
cValChv     := ""
cValorXml   := ""
cChave	    := ""
nIndChv    	:= 2
nIndIDVer  	:= 1
nI         	:= 0
nSeqErrGrv  := 0
lRet       	:= .F.
aIncons    	:= {}
aRules     	:= {}
aChave     	:= {}
oModel     	:= Nil
cRecChv	    := "" 
cIdFunc	    := ""
cFldsIndex 	:= ""
aFldsIndex 	:= {}
cAlias	    := ""
nIndExc	    := 0
nIndProt	:= 0
nIndApp		:= 0
cTpOper	   	:= ""
cIdEvento  	:= ""
cMensagem  	:= ""
cEnter     	:= Chr(13) + Chr(10)
cInconMsg  	:= ""

aArea      	:= GetArea()
aTafRotn   	:= {}
cStatus	   	:= ""

oDados   	:= {}
lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.

oDados  := oXML

cTpOper := TAFIdNfe(oDados:Save2String(),"tpOper") 

cEvento  := FTafGetVal( cCabec + "/tpEvento", "C", .F., @aIncons, .F. )

aTafRotn := TAFRotinas( cEvento,4,.F.,2)

//A informação enviada em nrRecEvt pode ser o protocolo do registro que deseja excluir ou
//a chave do registro ( alternativa de integração do TAF com o ERP de origem não tem o protocolo )
cRecChv  := oDados:XPathGetNodeValue( cCabec + "/nrRecEvt" )

If !Empty(AllTrim(cRecChv))
	If !Empty (aTafRotn)
		cAlias		:=	aTafRotn[ 3 ]
		cNmFun		:=	aTafRotn[ 1 ]
		nIndProt	:=	aTafRotn[ 13 ]
		nIndApp		:=	aTafRotn[ 10 ]
		
		dbSelectArea( cAlias )
		
		//Primeiro tentar encontrar o registro pelo indice e chave de protocolo.
		( cAlias )->( dbSetOrder( nIndProt ) )
		
		If ( cAlias )->( msSeek( xFilial( cAlias ) +Padr( cRecChv, TamSx3( cAlias + "_PROTUL" )[1] )  + '1' ) )
			cIdEvento	:= ( cAlias )->&( cAlias + "_ID" )
			cStatus		:= ( cAlias )->&( cAlias + "_STATUS" )
			nIndExc		:= nIndProt
		
		//Se não encontrou com o protocolo, tenta encontrar pelo indice e chave de negocio ( alternativa de integração do TAF com o ERP de origem não tem o protocolo )
		Else
		
			( cAlias )->( dbSetOrder( nIndApp ) )
		
			cFldsIndex := ( cAlias )->( IndexKey() ) 
			aFldsIndex := Str2Arr( cFldsIndex , "+" )
				
			For nI:= 1 To Len( aFldsIndex )
				
				If aFldsIndex[ nI ] == ( cAlias + "_IDTRAB" ) .or. aFldsIndex[ nI ] == ( cAlias + "_TRABAL" ) .or. aFldsIndex[ nI ]==( cAlias + "_FUNC" )
					cIdFunc := FGetIdInt( "cpfTrab/Recibo" , "matricula/Recibo" , cCabec + "/nrRecEvt" , cCabec + "/nrRecEvt" )
					cRecChv := cIdFunc + Substr( cRecChv , 42 )
				
				ElseIf aFldsIndex[ nI ] == cAlias + "_NOMEVE"
					cRecChv += StrTran( cEvento , "-" , "" )
				Endif
			Next
			
			If ( cAlias )->( msSeek( xFilial( cAlias ) + cRecChv + '1' ) )
				cIdEvento	:= ( cAlias )->&( cAlias + "_ID" )
				cStatus		:= ( cAlias )->&( cAlias + "_STATUS" )
				nIndExc		:= nIndApp
			Endif
		
		Endif
	EndIf
	
	If !empty( cIdEvento )
		
		cValChv := FGetIdInt( "tpEvento" , , cCabec + "/tpEvento" , , , , @cInconMsg , @nSeqErrGrv )
	
		If Empty( cValChv )
			
			If !Empty( cInconMsg )					
				aAdd( aIncons , cInconMsg )		
			EndIf
		
		ElseIf ( cEvento $ cLaysOK ) .And. ( nOpc <> 5 )// .And. cStatus == "4"
		
			//Quando o Evento que deseja excluir estiver com status diferente de '2' = Aguardando Retorno e '4' = Transmitido, devo realizar uma exclusão direta
			If !( cStatus $ '4|2' )
				
				//Utilizo a variável aIncons para fazer o controle de retorno para TAFPrepInt. Apesar de não se tratar de uma inconsistência ou erro
				// essa variável auxilia no processo de exclusão direta de registros no TAF através do Evento S-3000.
				//Através dela consigo identificar essa operação e setar o Status '5' na TAFXERP ( exclusão direta via S-3000 )
				GerarExclusao( cEvento , cRecChv , , @aIncons , nIndExc )
			
			//Quando o Evento que deseja excluir estiver com status '2' = Aguardando Retorno
			Elseif cStatus == '2'
				
				aAdd( aIncons , '000025' ) //'Não é permitido a integração deste evento, enquanto outro estiver pendente de transmissão.'
			
			Else
				/*----------------------------
				CAMPOS DA CHAVE
				-----------------------------*/
				If !Empty( cValChv ) 
					Aadd( aChave, { "C", "CMJ_TPEVEN", cValChv, .T. } )
					cChave	+= Padr( cValChv, Tamsx3( aChave[ 1, 2 ])[1] )
					nIndChv := 2
				EndIf
				
				cValChv := FTafGetVal( cCabec + "/nrRecEvt", "C", .F., @aIncons, .F. )
				If !Empty( cValChv )
					Aadd( aChave, { "C", "CMJ_NRRECI", cValChv, .T.} )
					cChave += Padr( cValChv, Tamsx3( aChave[ 2, 2 ])[1] )
					nIndChv := 2
				EndIf
				
				("CMJ")->( DbSetOrder( 2 ) )
				If ("CMJ")->( MsSeek( xFilial("CMJ") + cChave + "1" ) )
					nOpc := 4
				EndIf	
				RestArea(aArea)
				
				cAliasEvent := TafSelecEvt(cRecChv,cAlias,cIdEvento)
				          	
				Begin Transaction											
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Funcao para validar se a operacao desejada pode ser realizada³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If FTafVldOpe( "CMJ", nIndChv, @nOpc, cFilEv, @aIncons, aChave, @oModel, "TAFA269", cCmpsNoUpd, nIndIDVer, .F.)
											
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
						//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nOpc <> 5 
				
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Carrego array com os campos De/Para de gravacao das informacoes³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aRules := TAF269Rul(nOpc)
							oModel:LoadValue( "MODEL_CMJ", "CMJ_FILIAL", xFilial("CMJ"))
				          
						   	While (cAliasEvent)->(!EOF())
						   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Rodo o aRules para gravar as informacoes³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								For nI := 1 To Len( aRules )    
									If aRules[ nI, 01 ] == "CMJ_NRRECI"
										cValorXml := (cAliasEvent)->(RECIBO)
									Else
										cValorXml := FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F., , aRules[ nI, 01 ] )
									Endif
									oModel:LoadValue("MODEL_CMJ", aRules[ nI, 01 ], cValorXml) 
			 		 			Next
			 		 			(cAliasEvent)->(dbSkip())
			 		 		Enddo							        							
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Efetiva a operacao desejada³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
						If Empty (cInconMsg)
						    If TafFormCommit ( oModel )	
						    	Aadd(aIncons, "ERRO19")
					        Else
					            lRet  := .T.
					        Endif
				       	Else
				       		Aadd (aIncons, cInconMsg)
				       	EndIf
		 
				       	//Não gera registro de exclusão no evento
						If nOpc == 3 
							GerarExclusao(cEvento, cRecChv)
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
			Endif
		Endif
	Else
		lRet := .F.
		aAdd( aIncons , STR0012 + cEvento) //'Recibo/chave  não encontrado(a) no cadastro do evento '	
	Endif
Else
	lRet := .F.
	aAdd( aIncons ,STR0011)//'Para eventos S-3000 é obrigatório o envio da tag  nrRecEvt contendo o numero do recibo ou a chave do registro a ser excluido'	
EndIf
			
Return { lRet, aIncons }    


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF269Rul           

Regras para gravacao das informacoes do registro S-3000

@param nOpc - Número da operação

@Return	
aRull  - Regras para a gravacao das informacoes

@author Vitor Siqueira
@since 17/11/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TAF269Rul(nOpc)	
Local cCabec	as char
Local aRull	    as array
Local aIncons	as array 
Local cIndApu	as char
Local cPerApu   as char
Local cApu		as char

cCabec	:= "/eSocial/evtExclusao/infoExclusao"
aRull	:= {}
aIncons	:= {} 
cIndApu	:= FTafGetVal( cCabec + "/ideFolhaPagto/indApuracao", 'C', .F., @aIncons, .F. )
cPerApu := FTafGetVal( cCabec + "/ideFolhaPagto/perApur", 'C', .F., @aIncons, .F.)
cApu	:= ""

If cIndApu == '1' 
	cApu := substr(cPerApu,1,4) + substr(cPerApu,6,7)
ElseIf cIndApu == '2'
	cApu := substr(cPerApu,1,4) 
EndIf 

If nOpc == 3
	aAdd( aRull,{ "CMJ_NRRECI" , cCabec + "/nrRecEvt"   			 		    							   , "C", .F. } ) 	// Recibo
	aAdd( aRull,{ "CMJ_TPEVEN" , FGetIdInt( "tpEvento", ,cCabec + "/tpEvento",,,,)	   						   , "C", .T. } ) 	// Tipo do evento
EndIf
aAdd( aRull,{ "CMJ_CPF"    , cCabec + "/ideTrabalhador/cpfTrab"   											   , "C", .F. } ) 	// CPF do trabalhador
aAdd( aRull,{ "CMJ_NIS"    , cCabec + "/ideTrabalhador/nisTrab"   											   , "C", .F. } ) 	// NIS do trabalhador
aAdd( aRull,{ "CMJ_INDAPU" , cIndApu																		   , "C", .T. } ) 	// Ind. Per. Apuração 
aAdd( aRull,{ "CMJ_PERAPU" , cApu					    													   , "C", .T. } ) 	// Per. Apuração	
			 
Return ( aRull ) 
//-------------------------------------------------------------------
/*/{Protheus.doc} GerarExclusao()          

Function que gera o registro de exclusão para um determinado evento
 
@param cEvento - Tipo de evento a ser excluido
@param cRecChv - Chave que pode ser o protocolo ou a chave do evento
@param lSaveModel - 
@param aIncons - Array auxiliar de inconsistencias
@param nIndex - Indice para busca do registro
@Return	

@author Vitor Siqueira
@since 03/12/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Function GerarExclusao( cEvento , cRecChv , lSaveModel , aIncons , nIndex )
Local cVerAnt    	as char
Local cAlias		as char
Local cNmFun		as char
Local nInd			as numeric
Local lReturn   	as logical
Local aTafRotn		as array
Private nRecno		as numeric

Default lSaveModel  := .F.
Default aIncons		:= {}
Default nIndex		:= 0

cVerAnt    	:= "" 
cAlias		:= ""
cNmFun		:= ""
nInd		:= 0
lReturn   	:= .T.
nRecno		:= 0

aTafRotn := TAFRotinas( cEvento ,4,.F.,2)

If !Empty (aTafRotn)
	cAlias	 := aTafRotn[3]
	cNmFun	 := aTafRotn[1]
	
	//tratamento para quando o índice é enviado na chamada da função e não precisa ser pesquisado no TAFRotinas()
	if nIndex > 0
		nInd	 := nIndex
	else 
		nInd	 := IIf ( lSaveModel , aTafRotn[ 13 ] , aTafRotn[ 10 ] )
	endif
	
	DbselectArea(cAlias)
	(cAlias)->( DbSetOrder( nInd ) )
	If (cAlias)->( MsSeek( xFilial( cAlias ) + cRecChv + '1' ) )
		
		nRecno := (cAlias)->(Recno())	
		oModel := FWLoadModel(cNmFun)
		
		If ( cAlias )->&( cAlias + "_STATUS" ) == '4'
			oModel:SetOperation( 4 )
			oModel:Activate()
			&( "StaticCall( " + cNmFun + ", GerarEvtExc , oModel, nRecno ,.T. )" )
		Else
			oModel:SetOperation( 5 )
			oModel:Activate()
			FwFormCommit( oModel )
			TAFRastro( cAlias , nIndex , cRecChv , .T. , .F. )
			
			//Utilizo a variável aIncons para fazer o controle de retorno para TAFPrepInt. Apesar de não se tratar de uma inconsistência ou erro
			// essa variável auxilia no processo de exclusão direta de registros no TAF através do Evento S-3000.
			//Através dela consigo identificar essa operação e setar o Status '5' na TAFXERP ( exclusão direta via S-3000 )
			aAdd( aIncons , '000026' )
		Endif
	EndIf
EndIf				    		
			 
Return (.T.)  


//-------------------------------------------------------------------
/*/{Protheus.doc} xSelecEvent()          

Seleciona os registros a serem excluídos
 
@param cTpOper - Tipo de Operação de Exclusão
				   T = Todo Histórico
				   U = Ultimo Registro
				   
@param cAlias - Alias da Tabela do Evento que deve ser excluído
@param cIdEvento - Id do evento que deve ser excluído

@Return	

@author Paulo Santana
@since 03/12/2015
@version 1.0

/*/                        	
//-------------------------------------------------------------------
Static Function TafSelecEvt(cTpOper,cAlias,cIdEvento )
Local cSelect   as char
Local cAliasQry	as char

Default cTpOper	:= "U"

cSelect    	:= ""
cAliasQry	:= GetNextAlias()

cSelect:= cAlias + "_PROTUL RECIBO"
cFrom	:= RetSqlName(cAlias)
cWhere	:= cAlias + "_ID = " +  cIdEvento + " AND D_E_L_E_T_=''"
If cTpOper == "U"
	cWhere	+= cAlias + "_ATIVO = '1'"
Endif

cSelect  := "%" + cSelect  + "%"
cFrom    := "%" + cFrom    + "%"
cWhere   := "%" + cWhere   + "%"

BeginSql Alias cAliasQry
	SELECT
		%Exp:cSelect%
	FROM
		%Exp:cFrom%
	WHERE
		%EXP:cWhere%
EndSql
			 
Return (cAliasQry)  

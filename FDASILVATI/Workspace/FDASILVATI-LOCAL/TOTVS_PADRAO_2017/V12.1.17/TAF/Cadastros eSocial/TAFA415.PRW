#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE 'TAFA415.CH'

//----------------------------------------------------------------------
/*/{Protheus.doc} TAFA415

Solicitação de Totalização de Bases e Contribuições - Evento S-4000

@author Mick William da Silva
@since 04/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA415()
Local oBrw  as object 

oBrw := FwMBrowse():New()

oBrw:SetDescription( STR0001 )//"Solicitação de Totalização de Bases e Contribuições"
oBrw:SetAlias("T1R")
oBrw:SetMenuDef("TAFA415")
oBrw:SetFilterDefault( "T1R_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)

TafLegend(1,"T1R",@oBrw)
oBrw:Activate()

Return()

//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Funcao generica MVC com as opcoes de menu

@author Mick William da Silva
@since 04/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function MenuDef()
Local aFuncao as array
Local aRotina as array

aFuncao := { { "" , "TAF415Xml" , "1" }, { "" , "TAF415Vld" , "2" }, { "" , "xFunHisAlt( 'T1R' , 'TAFA415' )", "3" } }
aRotina := {}

lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If lMenuDif
	ADD OPTION aRotina Title "Visualizar" Action 'VIEWDEF.TAFA415' OPERATION 2 ACCESS 0 //"Visualizar"
Else
	aRotina	:=	xFunMnuTAF( "TAFA415" , , aFuncao)
	
	nPosDel	:=	aScan( aRotina , { | aX | AllTrim( aX[ 1 ] ) == "Exibir Histórico de Alterações" } )
	If nPosDel > 0
		aDel( aRotina , nPosDel )
		aSize( aRotina , Len( aRotina ) - 1 )
	EndIf
			
EndIf

Return( aRotina )

//---------------------------------------------------------------------

//---------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Funcao generica MVC do model

@return oModel - Objeto do Modelo MVC

@author Mick William da Silva
@since 04/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruT1R as object

// Cria o objeto do Modelo de Dados
Local oModel  as object

oStruT1R := FwFormStruct(1,"T1R")
oModel   := MpFormModel():New("TAFA415",,,{|oModel| SaveModel(oModel)})// Modelo de dados que será construído

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruT1R:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_T1R",/*cOwner*/,oStruT1R)
oModel:GetModel("MODEL_T1R"):SetPrimaryKey({"T1R_ID","T1R_VERSAO"})


Return oModel

//---------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Funcao generica MVC do View

@return oView - Objeto da View MVC

@author Mick William da Silva
@since 04/01/2016
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function ViewDef()
Local oModel   	as object
Local oStruT1R  as object
Local oStruT1Rb as object
Local oView	   	as object
Local cCmpFil   as char

oModel    := FWLoadModel( 'TAFA415' )
oStruT1R  := Nil
oStruT1Rb := Nil
oView	  := FWFormView():New()
cCmpFil   := ""

oView:SetModel(oModel)

// Campos do folder 
cCmpFil   := "T1R_ID|T1R_VERSAO|T1R_OPCONS|T1R_PERSOL|T1R_IDTRAB|T1R_CPFTRA|"
oStruT1R  := FwFormStruct(2,"T1R",{|x| AllTrim(x) + "|" $ cCmpFil } ) //Campos do folder Informacoes 

// Campos do folder do número do ultimo protocolo
cCmpFil   := 'T1R_PROTUL|'
oStruT1Rb := FwFormStruct( 2, 'T1R', {|x| AllTrim( x ) + "|" $ cCmpFil } )

oView:AddField( 'VIEW_T1R'  , oStruT1R, 'MODEL_T1R' )
oView:AddField( 'VIEW_T1Rb', oStruT1Rb, 'MODEL_T1R' )

oView:CreateHorizontalBox( 'PAINEL', 100 ) 

oView:CreateFolder( 'FOLDER_SUPERIOR', 'PAINEL' )
oView:AddSheet( "FOLDER_SUPERIOR", "ABA01", STR0002 ) //"Identificação do período e das informações
oView:CreateHorizontalBox( 'PAINEL_01', 100,,, 'FOLDER_SUPERIOR', 'ABA01' )

oView:AddSheet( 'FOLDER_SUPERIOR', 'ABA02', STR0003 )//"Protocolo
oView:CreateHorizontalBox( 'PAINEL_02', 100,,, 'FOLDER_SUPERIOR', 'ABA02' )

oView:SetOwnerView( 'VIEW_T1R' , 'PAINEL_01')
oView:SetOwnerView( 'VIEW_T1Rb' , 'PAINEL_02')

///Tratamento para que alguns campos de controle interno não sejam exibidos na tela
lMenuDif := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDif )

If !lMenuDif
	oStruT1R:RemoveField('T1R_VERSAO')
Endif

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} SaveModel
Funcao de gravacao dos dados, chamada no final, no momento da
confirmacao do modelo

@Param oModel -> Modelo de dados

@Return .T.

@Author Mick William da Silva
@Since 06/01/2016
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function SaveModel( oModel as object )
Local nOperation as object
Local oModelT1R  as object
Local lRetorno	 as logical

nOperation := oModel:GetOperation()
oModelT1R  := Nil
lRetorno   := .T.

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT
		
		oModelT1R := oModel:GetModel( "MODEL_T1R" )
		
		oModel:LoadValue( "MODEL_T1R", "T1R_VERSAO", xFunGetVer() )

		FwFormCommit( oModel )
		
	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   	T1R->( DbSetOrder( 3 ) )
	    If T1R->( MsSeek( xFilial( 'T1R' ) + T1R->T1R_ID + '1' ) )
	    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		    If T1R->T1R_STATUS $ ( "4" )		
				TAFMsgVldOp(oModel,"7")
				lRetorno := .F.
			ElseIf T1R->T1R_STATUS == ( "2" )
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno := .F.
			Endif
			
			If lRetorno
				FwFormCommit( oModel )
			Endif	
		Endif
		
	ElseIf nOperation == MODEL_OPERATION_DELETE 
	
		If T1R->T1R_STATUS == "4"
			oModel:SetErrorMessage(, , , , , xValStrEr("000783"), , , ) //"Registro não pode ser excluído, pois o evento já se encontra base do RET"  
			lRetorno := .F.
		Else
			oModel:DeActivate()
			oModel:SetOperation( 5 ) 	
			oModel:Activate()
			FwFormCommit( oModel )
		Endif
	
	EndIf   

End Transaction

Return ( lRetorno )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF415Rul

Regras para gravacao das informacoes do registro S-4000 do E-Social

@Param

@Return
aRull - Regras para a gravacao das informacoes

@author Mick William da Silva
@since 17/12/2015
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function TAF415Rul()
Local aRull		as array
Local cCabec	as char
Local cIdFunc	as char

aRull	:= {}
cCabec	:= "/eSocial/evtSolicTotal/infoSolicitacao/"
cIdFunc	:= ""

cIdFunc := oDados:XPathGetNodeValue( cCabec + "cpfTrab" )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chave do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aRull, {"T1R_OPCONS", cCabec + "opcConsult"	, "C", .F.} )
aAdd( aRull, {"T1R_PERSOL", cCabec + "perSolicit"	, "C", .F.} )
aAdd( aRull, {"T1R_IDTRAB", Posicione("C9V",3,xFilial("C9V") + cIdFunc +"1","C9V_ID"), "C", .T.} )

Return( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} TAF415Vld

Validacao dos dados do registro posicionado, verificando inconsistencias
nas informacos caso seja necessario gerar um XML

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Job / Aplicacao

@Return:

@author Mick William da Silva
@since 07/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF415Vld(cAlias as char, nRecno as numeric, nOpc as numeric, lJob as logical)
Local aLogErro 	 as array
Local aCampos  	 as array
Local aDadosUtil as array
Local aAreaT1R   as array
Local cStatus  	 as char
Local cDatAPU 	 as char
Local lValida  	 as logical
Local lValCPF	 as logical

Default lJob    := .F.

aLogErro 	:= {}
aCampos  	:= {}
cStatus  	:= ""
cDatAPU 	:= ""
lValida  	:= .F.
aAreaT1R  	:= T1R->(GetArea())
aDadosUtil	:= {}
lValCPF		:= .F.


//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := T1R->( Recno() )

lValida := ( T1R->T1R_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"T1R", "000305", "T1R", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	IF Empty(Substr(T1R->T1R_PERSOL,5,6))
		cDatAPU:= StoD(Substr(T1R->T1R_PERSOL,1,4)+ "01" + "01" )
	Else
		cDatAPU:= StoD(Substr(T1R->T1R_PERSOL,1,4)+ Substr(T1R->T1R_PERSOL,5,6) + "01" )
	Endif
	
    aAdd(aDadosUtil, {cDatAPU, cDatAPU, T1R->T1R_FILIAL}) 
    xVldRegra("C1E","REGRA_EXISTE_INFO_EMPREGADOR",@aLogErro, aDadosUtil, "T1R" )
	
	IF T1R->T1R_OPCONS $ ("2|4") .And. Empty(Substr(T1R->T1R_PERSOL,5,6))
		aAdd(aLogErro,{"T1R_PERSOL","000784","T1R",nRecno})//"Opção de Consulta igual à 2 ou 4,o formato do Período de Solicitação deve ser AAAA-MM (Ano e Mês)." 
	Elseif T1R->T1R_OPCONS $ ("1|3") .And. !(Empty(Substr(T1R->T1R_PERSOL,5,6)))
		aAdd(aLogErro,{"T1R_PERSOL","000785","T1R",nRecno})//"Opção de Consulta igual à 1 ou 3,o formato do Período de Solicitação deve ser AAAA (Ano)."
	EndIf
	
	IF !(T1R->T1R_OPCONS $ ("1|2")) .And. !(Empty(Alltrim(T1R->T1R_IDTRAB)))
		aAdd(aLogErro,{"T1R_IDTRAB","000786","T1R",nRecno})//"O CPF do Trabalhador só deve ser informado quando a Opção de Consulta for 1 ou 2."
	Else
		If Empty(Alltrim(T1R->T1R_IDTRAB))
			aAdd(aLogErro,{"T1R_IDTRAB","000787","T1R",nRecno})//"O CPF do Trabalhador deve ser informado quando a Opção de Consulta for 1 ou 2."
		Else
			//S-1200 - Remuneração do Trabalhador
			dbSelectArea('C91') 
			dbSetOrder(4)  
			dbSeek(xFilial('C91')+alltrim(T1R->T1R_IDTRAB))
			While C91->(!Eof()) .And. alltrim(C91->C91_TRABAL) == T1R->T1R_IDTRAB
				If C91->C91_STATUS =="4" .And. C91->C91_ATIVO == "1"  
					lValCPF := .T.
				EndIf			
				C91->(dbSkip())	
			EndDo    
			
			//S-1210 - Pagamentos de Rendimentos do Trabalho
			dbSelectArea('T3P') 
			dbSetOrder(2)  
			dbSeek(xFilial('T3P')+alltrim(T1R->T1R_IDTRAB))
			While T3P->(!Eof()) .And. alltrim(T3P->T3P_BENEFI) == T1R->T1R_IDTRAB
				If T3P->T3P_STATUS =="4" .And. T3P->T3P_ATIVO == "1"  
					lValCPF := .T.
				EndIf			
				T3P->(dbSkip())	
			EndDo   
			
			//S-2299 - Desligamento
			dbSelectArea('CMD') 
			dbSetOrder(2)  
			dbSeek(xFilial('CMD')+alltrim(T1R->T1R_IDTRAB))
			While CMD->(!Eof()) .And. alltrim(CMD->CMD_FUNC) == alltrim(T1R->T1R_IDTRAB)
				If CMD->CMD_STATUS =="4" .And. CMD->CMD_ATIVO == "1"  
					lValCPF := .T.
				EndIf			
				CMD->(dbSkip())				
			EndDo
			
			//S-2399 - Trabalhador Sem Vínculo - Término
			dbSelectArea('C9V') 
			dbSetOrder(4)  
			dbSeek(xFilial('C9V')+alltrim(T1R->T1R_IDTRAB)+'S2399')
			While C9V->(!Eof()) .And. alltrim(C9V->C9V_ID) == alltrim(T1R->T1R_IDTRAB)
				If C9V->C9V_STATUS =="4" .And. C9V->C9V_ATIVO == "1"  
					lValCPF := .T.
				EndIf			
				C9V->(dbSkip())				
			EndDo
			
			
			If !lValCPF 
				aAdd(aLogErro,{"T1R_IDTRAB","000788","T1R", nRecno})  //"Informar um CPF válido, para o qual tenha sido enviado evento de remuneração (S-1200 ou S-1202) e/ou de pagamento (S-1210) e/ou de desligamento (S-2299 ou S-2399)."
			Endif
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ATUALIZO O STATUS DO REGISTRO³
	//³1 = Registro Invalido        ³
	//³0 = Registro Valido          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cStatus := Iif(Len(aLogErro) > 0,"1","0")

	If RecLock("T1R",.F.)
		T1R->T1R_STATUS := cStatus
		T1R->(MsUnlock())
	EndIf	

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao apresento o alert quando utilizo o JOB para validar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xValLogEr(aLogErro)
EndIf

Return(aLogErro)


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF266Grv    

Funcao de gravacao para atender o registro S-4000

@Param:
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

@author Mick William da Silva
@since 06/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function TAF415Grv( cLayout as char, nOpc as numeric, cFilEv as char, oXML as object )
Local cCmpsNoUpd  as char
Local cCabec      as char
Local cIdFunc     as char
Local cMensagem	  as char
Local cEnter	  as char
Local nI          as numeric
Local lRet        as logical
Local aIncons     as array
Local aRules      as array
Local aChave      as array
Local oModel      as object
Local cInconMsg	as char

Private lVldModel  as logical 
Private oDados     as array

Default cLayout   := ""
Default nOpc      := 1
Default cFilEv    := ""
Default oXML      := Nil

cCmpsNoUpd  := "|T1R_FILIAL|T1R_ID|T1R_VERSAO|T1R_PROTUL|T1R_EVENTO|T1R_STATUS|T1R_ATIVO|"
nI          := 0
lRet        := .F.
cInconMsg	 := ""
aIncons     := {}
aRules      := {}
aChave      := {}
oModel      := Nil
cCabec      := "/eSocial/evtSolicTotal/infoSolicitacao/"
cIdFunc     := ""
cMensagem	:= ""
cEnter	    := Chr(13) + Chr(10)

lVldModel   := .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados      := {}

oDados := oXML

//Para o cadastro de complemento de empresa a chave de busca         
//de informacoes na tabela eh o codigo da filial, nao se considera a 
//data inicial e final constante no layout do E-Social               
cIdFunc := oDados:XPathGetNodeValue( cCabec + "cpfTrab" )

Aadd( aChave, { "C", "T1R_OPCONS", cCabec + "opcConsult"	, .F. } )
Aadd( aChave, { "C", "T1R_PERSOL", cCabec + "perSolicit"	, .F. } )
Aadd( aChave, { "C", "T1R_IDTRAB", Posicione("C9V",3,xFilial("C9V") + cIdFunc +"1","C9V_ID"), .T. } )
	
			
Begin Transaction
	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'T1R', 4, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA415', cCmpsNoUpd )
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF415Rul()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Quando se tratar de uma Exclusao direta apenas preciso realizar ³
		//³o Commit(), nao eh necessaria nenhuma manutencao nas informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpc <> 5

			oModel:LoadValue( "MODEL_T1R", "T1R_FILIAL", T1R->T1R_FILIAL )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rodo o aRules para gravar as informacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nI := 1 to Len( aRules )
				oModel:LoadValue( "MODEL_T1R", aRules[ nI, 01 ], FTafGetVal( aRules[ nI, 02 ], aRules[nI, 03], aRules[nI, 04], @aIncons, .F. ) )
			Next nI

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
		
		Endif
End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Zerando os arrays e os Objetos utilizados no processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize( aRules, 0 )
aRules := Nil

aSize( aChave, 0 )
aChave := Nil

oModel := Nil


Return { lRet, aIncons }


//-------------------------------------------------------------------
/*/{Protheus.doc} TAF415Xml

Funcao de geracao do XML para atender o registro S-4000
Quando a rotina for chamada o registro deve estar posicionado

@Param:
cAlias - Alias da Tabela
nRecno - Recno do Registro corrente
nOpc   - Operacao a ser realizada
lJob   - Informa se foi chamado por Job

@Return:
cXml - Estrutura do Xml do Layout S-4000

@author Mick William da Silva
@since 06/01/2016
@version 1.0

/*/
//-------------------------------------------------------------------
Function TAF415Xml(cAlias as char, nRecno as numeric, nOpc as numeric, lJob as logical)
Local cXml     as char
Local cLayout  as char
Local cReg     as char
Local aMensal  as array

Default lJob  := .F.

cXml    := ""
cLayout := "4000"
cReg    := "SolicTotal"
aMensal	:= {}

DBSelectArea("T1R")
T1R->(DBSetOrder(1))

	
cXml +=	"<infoSolicitacao>"

	cXml +=	xTafTag("opcConsult"	,T1R->T1R_OPCONS )
	cXml +=	xTafTag("perSolicit"	,T1R->T1R_PERSOL,PesqPict("T1R","T1R_PERSOL"))
	cXml +=	xTafTag("cpfTrab"		,Posicione("C9V",2,xFilial("C9V") + T1R->T1R_IDTRAB,"C9V_CPF"))
	
cXml +=	"</infoSolicitacao>"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Estrutura do cabecalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cXml := xTafCabXml(cXml,"T1R",cLayout,cReg,aMensal)

T1R->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa gravacao do registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lJob
	xTafGerXml(cXml,cLayout)
EndIf

Return(cXml)

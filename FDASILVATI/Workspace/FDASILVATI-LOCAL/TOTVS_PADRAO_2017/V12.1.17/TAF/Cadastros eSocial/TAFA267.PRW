#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TAFA267.CH"

//---------------------------------------------------------------------
/*/{Protheus.doc} TAFA267
Cadastro MVC de Reintegracao - S-2298

@author Felipe C. Seolin
@since 16/09/2013
@version 1.0
/*/
//---------------------------------------------------------------------
Function TAFA267()

Local oBrw as object

// Função que indica se o ambiente é válido para o eSocial 2.4
If TafAtualizado()

	oBrw := FwMBrowse():New()

	oBrw:SetDescription(STR0001) //"Reintegração por Determinação Judicial"
	oBrw:SetAlias("CMF")
	oBrw:SetMenuDef("TAFA267")

	If FindFunction('TAFSetFilter')
		oBrw:SetFilterDefault(TAFBrwSetFilter("CMF","TAFA267","S-2298"))
	Else
		oBrw:SetFilterDefault( "CMF_ATIVO == '1'" ) //Filtro para que apenas os registros ativos sejam exibidos (1 = Ativo, 2 = Inativo)
	EndIf

	TafLegend(2,"CMF",@oBrw)
	oBrw:Activate()

EndIf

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
	
Local aFuncao as array
Local aRotina as array

aFuncao := {} 
aRotina := {}

Aadd( aFuncao, { "" , "TAF267Xml" , "1" } )
Aadd( aFuncao, { "" , "TAF267Vld" , "2" } )

//Chamo a Browse do Histórico
If FindFunction( "xNewHisAlt" ) 
	Aadd( aFuncao, { "" , "xNewHisAlt( 'CMF', 'TAFA267' )" , "3" } )
Else
	Aadd( aFuncao, { "" , "xFunHisAlt( 'CMF', 'TAFA267' )" , "3" } )
EndIf

Aadd( aFuncao, { "" , "TAFXmlLote( 'CMF', 'S-2298' , 'evtReintegr' , 'TAF267Xml' )" , "5" } )
Aadd( aFuncao, { "" , "xFunAltRec( 'CMF' )" , "10" } )

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If lMenuDif
	ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.TAFA267' OPERATION 2 ACCESS 0 //"Visualizar"
	
	// Menu dos extemporâneos
	If FindFunction( "xNewHisAlt" ) .AND. FindFunction( "xTafExtmp" ) .And. xTafExtmp()
		aRotina	:= xMnuExtmp( "TAFA267", "CMF" )
	EndIf
	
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

Local oStruCMF as object
Local oModel   as object

oStruCMF := FwFormStruct(1,"CMF")
oModel   := MpFormModel():New("TAFA267",,,{|oModel| SaveModel(oModel)})

lVldModel := Iif( Type( "lVldModel" ) == "U", .F., lVldModel )

If lVldModel
	oStruCMF:SetProperty( "*", MODEL_FIELD_VALID, {|| lVldModel })
EndIf

oModel:AddFields("MODEL_CMF",/*cOwner*/,oStruCMF)
oModel:GetModel("MODEL_CMF"):SetPrimaryKey({"CMF_FUNC","CMF_DTRET"})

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

Local oModel    as object
Local oStruCMF  as object
Local oView     as object

oModel    := FWLoadModel("TAFA267")
oStruCMF  := FWFormStruct(2,"CMF")
oView     := FWFormView():New()

oView:SetModel(oModel)

If FindFunction("TafAjustRecibo")
	TafAjustRecibo(oStruCMF,"CMF")
EndIf

oView:AddField("VIEW_CMF",oStruCMF,"MODEL_CMF")

oView:EnableTitleView("VIEW_CMF",STR0001) //"Reintegração por Determinação Judicial"
oView:CreateHorizontalBox("FIELDSCMF",100)
oView:SetOwnerView("VIEW_CMF","FIELDSCMF")

lMenuDIf := Iif( Type( "lMenuDif" ) == "U", .F., lMenuDIf )

If !lMenuDif .OR. ( FindFunction( "xTafExtmp" ) .And. xTafExtmp() )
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

Local cVerAnt    	as char
Local cProtocolo 	as char
Local cVersao    	as char
Local cChvRegAnt 	as char
Local cEvento	 	as char

Local nOperation	as numeric
Local nlI, nlY   	as numeric

Local lRetorno	as logical
Local aGrava     	as array
Local oModelCMF  	as object

Default oModel	:= Nil

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	    := ""

nOperation	:= oModel:GetOperation()
nlI			:= 0
nlY   		:= 0

lRetorno	:= .T.
aGrava    	:= {}
oModelCMF 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	If nOperation == MODEL_OPERATION_INSERT

		oModel:LoadValue( 'MODEL_CMF', 'CMF_VERSAO', xFunGetVer() )
		
		FwFormCommit( oModel )

	ElseIf nOperation == MODEL_OPERATION_UPDATE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seek para posicionar no registro antes de realizar as validacoes,³
		//³visto que quando nao esta pocisionado nao eh possivel analisar   ³
		//³os campos nao usados como _STATUS                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		CMF->( DbSetOrder( 3 ) )
		If lGoExtemp .OR. CMF->( MsSeek( xFilial( 'CMF' ) + M->CMF_ID + '1' ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o registro ja foi transmitido com sucesso    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If CMF->CMF_STATUS ==  "4"

				oModelCMF := oModel:GetModel( 'MODEL_CMF' )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busco a versao anterior do registro para gravacao do rastro³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cVerAnt    	:= oModelCMF:GetValue( "CMF_VERSAO" )
				cProtocolo 	:= oModelCMF:GetValue( "CMF_PROTUL" )
				cEvento		:= oModelCMF:GetValue( "CMF_EVENTO" )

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
				oModel:LoadValue( "MODEL_CMF", "CMF_EVENTO", "A" )
				// Tratamento para limpar o ID unico do xml
				cAliasPai := "CMF"
				If TAFColumnPos( cAliasPai+"_XMLID" )
					oModel:LoadValue( 'MODEL_'+cAliasPai, cAliasPai+'_XMLID', "" )
				EndIf

				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CMF', 'CMF' )	
				Endif

				FwFormCommit( oModel )
				TAFAltStat( 'CMF', " " )

			ElseIf	CMF->CMF_STATUS == "2" 
				TAFMsgVldOp(oModel,"2")//"Registro não pode ser alterado. Aguardando processo da transmissão."
				lRetorno:= .F.
			ElseIf CMF->CMF_STATUS == "6"
				TAFMsgVldOp(oModel,"6")//"Registro não pode ser alterado. Aguardando proc. Transm. evento de Exclusão S-3000"
				lRetorno:= .F.
			ElseIf CMF->CMF_STATUS == "7"
				TAFMsgVldOp(oModel,"7") //"Registro não pode ser alterado, pois o evento já se encontra na base do RET"
				lRetorno:= .F.
			Else
			
				//Gravo alteração para o Extemporâneo
				If lGoExtemp
					TafGrvExt( oModel, 'MODEL_CMF', 'CMF' )	
				Endif	
			
				FwFormCommit( oModel )
				TAFAltStat( 'CMF', " " )
			EndIf
		EndIf

	//Exclusão Manual do Evento
	ElseIf nOperation == MODEL_OPERATION_DELETE

		cChvRegAnt := CMF->(CMF_ID + CMF_VERANT)

		If !Empty( cChvRegAnt )
			TAFAltStat( 'CMF', " " )
			FwFormCommit( oModel )
			If nOperation == MODEL_OPERATION_DELETE
				If CMF->CMF_EVENTO == "A" .Or. CMF->CMF_EVENTO == "E"
					TAFRastro( 'CMF', 1, cChvRegAnt, .T. )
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

Local cXml    as char
Local cLayout as char
Local cReg    as char

Default cAlias	:= ""
Default nRecno	:= 0
Default nOpc		:= 1
Default lJob		:= .F.

cXml    := ""
cLayout := "2298"
cReg    := "Reintegr"

DBSelectArea("C9V")
C9V->(DBSetOrder(2))

cXml +=	"<ideVinculo>"
If C9V->( MSSeek( xFilial("C9V") + CMF->CMF_FUNC + "1" ) )
	cXml +=	xTafTag("cpfTrab",C9V->C9V_CPF)
	cXml +=	xTafTag("nisTrab",C9V->C9V_NIS)
	cXml +=	xTafTag("matricula",C9V->C9V_MATRIC)
EndIf
cXml +=	"</ideVinculo>"

cXml +=	"<infoReintegr>"
cXml +=		xTafTag("tpReint",CMF->CMF_TPREIN)
cXml +=		xTafTag("nrProcJud",CMF->CMF_NRPROC,,.T.)
cXml +=		xTafTag("nrLeiAnistia",CMF->CMF_NRLEIJ,,.T.)
cXml +=		xTafTag("dtEfetRetorno",CMF->CMF_DTRET)
cXml +=		xTafTag("dtEfeito",CMF->CMF_DTEFEI)
cXml +=		xTafTag("indPagtoJuizo",xFunTrcSN(CMF->CMF_INDPGJ))
cXml +=	"</infoReintegr>"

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
Local aLogErro	as array
Local aCampos  	as array

Local cChave   	as char
Local cStatus   as char
Local cDtDeslg  as char

Local lValida  	as logical
Local lVldDslg  as logical

Default cAlias	:= ""
Default nRecno	:= 0
Default nOpc	:= 1
Default lJob	:= .F.

aLogErro := {}
aCampos  := {}

cChave   := ""
cStatus  := ""
cDtDeslg := ""

lValida  := .F.

//Garanto que o Recno seja da tabela referente ao cadastro principal
nRecno := CMF->( Recno() )

lValida := ( CMF->CMF_STATUS $ ( " |1" ) )

If !lValida
	aAdd(aLogErro,{"CMF", "000305", "CMF", nRecno }) //Registros que já foram transmitidos ao Fisco, não podem ser validados
Else
	//-- ideVinculo
	//cpfTrab-nisTrab-matricula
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

	//-- infoReintegr
	//tpReint
	If Empty(CMF->CMF_TPREIN)
		aAdd(aLogErro,{"CMF_TPREIN","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
	Else
		If !(CMF->CMF_TPREIN $ ' 123459')
			aAdd(aLogErro,{"CMF_TPREIN","000006","CMF",nRecno})  //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
		EndIf
	
		//nrProcJud
		If CMF->CMF_TPREIN == "1"

			If Empty(CMF->CMF_NRPROC)
				aAdd(aLogErro,{"CMF_NRPROC","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
			EndIf

		Else
			//nrLeiAnistia
			If CMF->CMF_TPREIN == "2"
				If Empty(CMF->CMF_NRLEIJ)
					aAdd(aLogErro,{"CMF_NRLEIJ","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
				EndIf
			EndIf
			
			//nrProcJud
			If !Empty(CMF->CMF_NRPROC)
				aAdd(aLogErro,{"CMF_NRPROC","001022","CMF",nRecno}) //Número do processo só pode ser informado para Reintegração por Determinação Judicial
			EndIf
		EndIf
	EndIf
	
	/*----------------------------------------------------------------------------------------
	eSocial layout 2.4.01
	REGRA_EXISTE_EVENTO_DESLIGAMENTO
	Se o trabalhador foi "desligado" antes do início dos eventos não periódicos para o empregador no eSocial, 
	é necessária a existência do evento S-2200 com o preenchimento do campo {dtDeslig}, 
	o qual dispensa a necessidade da existência do evento específico de desligamento.
	---------------------------------------------------------------------------------------- */
	cDtDeslg := Posicione("CMD",2,xFilial("CMD")+CMF->CMF_FUNC,"CMD_DTDESL")
	If Empty(cDtDeslg) .Or. (!Empty(cDtDeslg) .And. cDtDeslg < TAFGetIniNPeriod())
		lVldDslg := .F.
		If C9V->C9V_NOMEVE == 'S2200' .And. C9V->C9V_CADINI == '1'
			CUP->(dbSetOrder(4)) //CUP_FILIAL + CUP_ID + CUP_VERSAO + CUP_NOMEVE + CUP_MATRIC
			If CUP->(MsSeek( xFilial("CUP") + CMF->CMF_FUNC + C9V->C9V_VERSAO + 'S2200'))
				If !Empty(CUP->CUP_DTDESL)
					lVldDslg := .T.
					cDtDeslg := CUP->CUP_DTDESL
				EndIf
			EndIf
		EndIf
		If !lVldDslg
			aAdd(aLogErro,{"CUP_DTDESLT","001092","CUP",nRecno}) //Se o trabalhador foi "desligado" antes do início dos eventos não periódicos para o empregador no eSocial, é necessária a existência do evento S-2200 com o preenchimento do campo {dtDeslig}.
		EndIf
	EndIf

	//dtEfetRetorno
	If Empty(CMF->CMF_DTRET)
		aAdd(aLogErro,{"CMF_DTRET","000009","CMF",nRecno}) //Data Inconsistente ou Vazia
	Else
		If Empty(cDtDeslg)
			aAdd(aLogErro,{"CMF_DTRET","000726","CMF",nRecno}) //Não existe um registro de desligamento relacionado a este funcionario ou a data de desligamento está vazia ou inválida.
		Else
			If !(CMF->CMF_DTRET > cDtDeslg)
				aAdd(aLogErro,{"CMF_DTRET","000294","CMF",nRecno}) //Deve ser uma data válida, igual ou posterior a data  de desligamento do trabalhador.
			EndIf
		EndIf
	EndIf

	//dtEfeito
	If !Empty(CMF->CMF_DTEFEI)
		If TafLayESoc("02_04_02")
			If !(CMF->CMF_DTEFEI <= CMF->CMF_DTRET .AND. CMF->CMF_DTEFEI > cDtDeslg)
				aAdd(aLogErro,{"CMF_DTEFEI","000713","CMF",nRecno})	//Deve ser uma data igual ou anterior à data do efetivo retorno ao trabalho e posterior à data do desligamento.
			EndIf
		Else
			If !(CMF->CMF_DTEFEI <= CMF->CMF_DTRET)
				aAdd(aLogErro,{"CMF_DTEFEI","000713","CMF",nRecno})	//Se Tp. Reintegr for igual a 1 a data de efeito deve posterior a data de desligamento e anterior ou igual a data de retorno
			EndIf
		EndIf
	Else
		aAdd(aLogErro,{"CMF_DTEFEI","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
	EndIf

	//indPagtoJuizo
	If Empty(AllTrim(CMF->CMF_INDPGJ))
		aAdd(aLogErro,{"CMF_INDPGJ","000010","CMF",nRecno}) //Campo Inconsistente ou Vazio
	Else
		If !(CMF->CMF_INDPGJ $ ' 12')
			aAdd(aLogErro,{"CMF_INDPGJ","000006","CMF",nRecno})  //STR0006 - "Conteúdo do campo não condiz com as opções possíveis"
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
Function TAF267Grv( cLayout, nOpc, cFilEv, oXML, cOwner )

Local cCmpsNoUpd	as char
Local cChave		as char
Local cInconMsg  	as char
Local cCodEvent  	as char

Local nlI        	as numeric
Local nSeqErrGrv 	as numeric

Local lRet 		as logical

Local aIncons	 	as array
Local aRules 	 	as array
Local aChave  	as array

Local oModel  	as object

Private lVldModel	as logical
Private oDados   	as object

Default cLayout	:= ""
Default nOpc 		:= 1
Default cFilEv 	:= ""
Default oXML		:= Nil
Default cOwner	:= ""


cCmpsNoUpd	:= "|CMF_FILIAL|CMF_ID|CMF_VERSAO|CMF_VERANT|CMF_PROTPN|CMF_EVENTO|CMF_STATUS|CMF_ATIVO|"
cChave	 	:= ""
cInconMsg 	:= ""
cCodEvent	:= Posicione("C8E",2,xFilial("C8E")+"S-"+cLayout,"C8E->C8E_ID")

nlI       	:= 0
nSeqErrGrv	:= 0

lRet 		:= .F.

aIncons	:= {}
aRules 	:= {}
aChave  	:= {}

oModel  	:= Nil

lVldModel	:= .T. //Caso a chamada seja via integracao seto a variavel de controle de validacao como .T.
oDados    	:= Nil

oDados 	:= oXML

Aadd( aChave, { "C", "CMF_FUNC", FGetIdInt("cpfTrab", "matricula","/eSocial/evtReintegr/ideVinculo/cpfTrab",;
	"/eSocial/evtReintegr/ideVinculo/matricula"), .T. } )
cChave := 	aChave[1,3]

Aadd( aChave, { "D", "CMF_DTRET", FTafGetVal( "/eSocial/evtReintegr/infoReintegr/dtEfetRetorno", "D", .F., @aIncons, .F. ), .T.}  )

cChave 	+= 	DTOS(aChave[2,3])
nIndice 	:= 2

//Verifica se o evento ja existe na base
("CMF")->( DbSetOrder( 2 ) )
If ("CMF")->( MsSeek( xFilial("CMF") + cChave +'1' ) )
	If !CMF->CMF_STATUS $ ( "2|6" )
		nOpc := 4
	EndIf
EndIf

Begin Transaction

	//Funcao para validar se a operacao desejada pode ser realizada
	If FTafVldOpe( 'CMF', nIndice, @nOpc, cFilEv, @aIncons, aChave, @oModel, 'TAFA267', cCmpsNoUpd,1 )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrego array com os campos De/Para de gravacao das informacoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRules := TAF267Rul( cLayout, @cInconMsg, @nSeqErrGrv, cCodEvent, cOwner )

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
Static Function TAF267Rul( cTagOper, cInconMsg, nSeqErrGrv, cCodEvent, cOwner )
	
Local aRull	as array

Default cTagOper		:= ""
Default cInconMsg		:= ""
Default nSeqErrGrv	:= 0
Default cCodEvent		:= ""
Default cOwner		:= ""

aRull	:= {}

// Campos da tabela CMF
If TafXNode( oDados, cCodEvent, cOwner, ("matricula","/eSocial/evtReintegr/ideVinculo/cpfTrab")) .or. TafXNode( oDados , cCodEvent, cOwner, ("/eSocial/evtReintegr/ideVinculo/matricula"))
	Aadd( aRull, { "CMF_FUNC", FGetIdInt( "cpfTrab","matricula","/eSocial/evtReintegr/ideVinculo/cpfTrab",;
		"/eSocial/evtReintegr/ideVinculo/matricula",,,@cInconMsg, @nSeqErrGrv), "C", .T. } ) //Funcionario
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/tpReint"))
	Aadd( aRull, { "CMF_TPREIN", "/eSocial/evtReintegr/infoReintegr/tpReint", "C", .F. } )	//dtFimCondicao
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/nrProcJud"))
	Aadd( aRull, { "CMF_NRPROC", "/eSocial/evtReintegr/infoReintegr/nrProcJud", "C", .F. } )	//nrProcJud
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/nrLeiAnistia"))
	Aadd( aRull, { "CMF_NRLEIJ", "/eSocial/evtReintegr/infoReintegr/nrLeiAnistia", "C", .F. } )	//dtFimCondicao
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/dtEfeito"))
	Aadd( aRull, { "CMF_DTEFEI", "/eSocial/evtReintegr/infoReintegr/dtEfeito", "D", .F. } )		//dtFimCondicao
EndIf

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/dtEfetRetorno"))
	Aadd( aRull, { "CMF_DTRET",  "/eSocial/evtReintegr/infoReintegr/dtEfetRetorno", "D", .F. } )	//dtFimCondicao
EndIF

If TafXNode( oDados, cCodEvent, cOwner, ("/eSocial/evtReintegr/infoReintegr/indPagtoJuizo"))
	Aadd( aRull, { "CMF_INDPGJ", xFunTrcSN(TAFExisTag("/eSocial/evtReintegr/infoReintegr/indPagtoJuizo"),2), "C", .T. } )	//indPagtoJuizo
EndIf

Return ( aRull )

//-------------------------------------------------------------------
/*/{Protheus.doc} GerarEvtExc
Funcao que gera a exclusão do evento (S-3000)

@Param  oModel  -> Modelo de dados
@Param  nRecno  -> Numero do recno
@Param  lRotExc -> Variavel que controla se a function é chamada pelo TafIntegraESocial

@Return .T.

@author denis.oliveira
@since 29/06/2017
@Version 1.0
/*/
//-------------------------------------------------------------------
Static Function GerarEvtExc( oModel, nRecno, lRotExc )

Local cVerAnt    	as character
Local cProtocolo 	as character
Local cVersao    	as character
Local cChvRegAnt 	as character
Local cEvento	 	as character

Local nOperation	as numeric
Local nlI, nlY   	as numeric

Local aGrava     	as array
Local oModelCMF  	as object

Default oModel	:= Nil
Default nRecno	:= 0
Default lRotExc	:= .F.

cVerAnt   	:= ""
cProtocolo	:= ""
cVersao   	:= ""
cChvRegAnt	:= ""
cEvento	:= ""

nOperation	:= oModel:GetOperation()
nlI			:= 0
nlY   		:= 0

aGrava    	:= {}
oModelCMF 	:= Nil

//Controle se o evento é extemporâneo
lGoExtemp	:= Iif( Type( "lGoExtemp" ) == "U", .F., lGoExtemp )

Begin Transaction

	//Posiciona o item
	("CMF")->( DBGoTo( nRecno ) )

	oModelCMF := oModel:GetModel( 'MODEL_CMF' )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busco a versao anterior do registro para gravacao do rastro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cVerAnt    	:= oModelCMF:GetValue( "CMF_VERSAO" )
	cProtocolo 	:= oModelCMF:GetValue( "CMF_PROTUL" )
	cEvento		:= oModelCMF:GetValue( "CMF_EVENTO" )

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

	/*---------------------------------------------------------
	Tratamento para que caso o Evento Anterior fosse de exclusão
	seta-se o novo evento como uma "nova inclusão", caso contrário o
	evento passar a ser uma alteração
	-----------------------------------------------------------*/
	oModel:LoadValue( "MODEL_CMF", "CMF_EVENTO", "E" )
	oModel:LoadValue( "MODEL_CMF", "CMF_ATIVO" , "1" )

	//Gravo alteração para o Extemporâneo
	If lGoExtemp
		TafGrvExt( oModel, 'MODEL_CMF', 'CMF' )	
	EndIf

	FwFormCommit( oModel )
	TAFAltStat( 'CMF',"6" )

End Transaction

Return ( .T. )

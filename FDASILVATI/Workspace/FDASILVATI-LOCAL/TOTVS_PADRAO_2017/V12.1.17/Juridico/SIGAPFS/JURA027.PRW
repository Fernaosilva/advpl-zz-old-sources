#INCLUDE "JURA027.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PROTHEUS.CH"

Static lIsLancOk := .T.

//-------------------------------------------------------------------
/*{Protheus.doc} JURA027
Lançamento Tabelado.

@author Ernani Forastieri
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA027(cCliente, cLoja, cCaso)
Local cLojaAuto :=  SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription(STR0001) //'Lançamento Tabelado'
oBrowse:SetAlias('NV4')
Iif(cLojaAuto == "1" .And. FindFunction("JurBrwRev"), JurBrwRev(oBrowse, "NV4", {"NV4_CLOJA"}), ) //Proteção
oBrowse:SetLocate()

If !Empty(cCliente) .And. !Empty(cLoja) .And. !Empty(cCaso) .And. IsInCallStack('JURA162')

	oBrowse:SetFilterDefault(" NV4_CCLIEN == '" +cCliente+ "' .And. NV4_CLOJA == '" +cLoja+ "' .And. NV4_CCASO == '" +cCaso+ "' " )

EndIf
oBrowse:SetMenuDef( 'JURA027' )
JurSetLeg( oBrowse, "NV4" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Lançamento Tabelado

@author Ernani Forastieri
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
Local aCntPag := {}

aAdd( aRotina, { STR0002, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA027", 0, 2, 0, NIL } ) // "Visualizar"
If !IsInCallStack('JURA162')
	aAdd( aRotina, { STR0004, "VIEWDEF.JURA027", 0, 3, 0, NIL } ) // "Incluir"
	aAdd( aRotina, { STR0005, "VIEWDEF.JURA027", 0, 4, 0, NIL } ) // "Alterar"
	aAdd( aRotina, { STR0006, "VIEWDEF.JURA027", 0, 5, 0, NIL } ) // "Excluir"
	aAdd( aCntPag, { STR0007, 'J027GERPAG()'   , 0, 4, 0, NIL } ) // "Gerar CP"
	aAdd( aCntPag, { STR0053, 'JA027PaG()'     , 0, 2, 0, NIL } ) // "Visualizar CP"
	aAdd( aRotina, { STR0052, aCntPag          , 0, 0, 0, NIL } ) // "Contas a Pagar"
	aAdd( aRotina, { STR0039, "JCall142()"     , 0, 3, 0, NIL } ) // "Oper. em Lote"
	aAdd( aRotina, { STR0008, "VIEWDEF.JURA027", 0, 8, 0, NIL } ) // "Imprimir"
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Lançamento Tabelado

@author Ernani Forastieri
@since 01/02/10
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oStrNV4 := FWFormStruct(1, 'NV4')
Local oStrNW4 := FWFormStruct(1, 'NW4')
Local oModel  := Nil
Local oCommit := JA027COMMIT():New()

oStrNV4:RemoveField('NV4_TKRET')

oModel := MPFormModel():New('JURA027', /* bPreValidacao */, {|oAux| J027PosVal(oAux)} , /*bCommit*/, /*bCancel*/)

oModel:AddFields('NV4MASTER', /*cOwner*/ , oStrNV4,{|oM,cFun,cCamp|J027PreVld(oM,cFun,cCamp)} /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid('NW4DETAIL', 'NV4MASTER', oStrNW4, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation('NW4DETAIL', {{'NW4_FILIAL', 'xFilial("NW4")' }, {'NW4_CLTAB', 'NV4_COD'} }, 'R_E_C_N_O_' )

oModel:InstallEvent("JA027COMMIT", /*cOwner*/, oCommit)

oModel:SetDescription(STR0009) //'Modelo de Dados - Lançamento Tabelado'

oModel:GetModel('NV4MASTER'):SetDescription(STR0001) //'Lançamento Tabelado'
oModel:GetModel('NW4DETAIL'):SetDescription(STR0010) //'Lançamento Tabelado Faturamento'

oModel:SetOptional( "NW4DETAIL", .T.)

oModel:GetModel( 'NW4DETAIL' ):SetOnlyView ( .T. )

If NV4->(ColumnPos('NV4_COTAC')) > 0 //Proteção
	oStrNV4:SetProperty( 'NV4_COTAC'  , MODEL_FIELD_NOUPD, .T. )
	oStrNW4:SetProperty( 'NW4_COTAC'  , MODEL_FIELD_NOUPD, .T. )
EndIf

oModel:SetActivate( { |oModel| JA027ACT( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Lançamento Tabelado

@author Ernani Forastieri
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oStrNV4      := FWFormStruct(2, 'NV4')
Local oStrNW4      := FWFormStruct(2, 'NW4')
Local oModel       := FWLoadModel('JURA027')
Local oView        := Nil
Local lIntegracao  := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Sincronização com o Legal Desk.
Local cLojaAuto    := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStrNW4:RemoveField('NW4_CLTAB')
oStrNW4:RemoveField('NW4_CPART1')
oStrNW4:RemoveField('NW4_DTCONC')

If ! lIntegracao .And. NW4->(ColumnPos( "NW4_CCLICM" )) > 0
	oStrNW4:RemoveField( "NW4_CCLICM" )
	oStrNW4:RemoveField( "NW4_CLOJCM" )
	oStrNW4:RemoveField( "NW4_CCASCM" )
EndIf

If(cLojaAuto == "1")
	oStrNV4:RemoveField( "NV4_CLOJA" )
	oStrNW4:RemoveField( "NW4_CLOJA" )
EndIf

oStrNV4:RemoveField('NV4_TKRET')
oStrNV4:RemoveField('NV4_CPART')

If NV4->( FieldPos( "NV4_ACAOLD" )) > 0
	oStrNV4:RemoveField("NV4_ACAOLD")
	oStrNV4:RemoveField("NV4_CCLILD")
	oStrNV4:RemoveField("NV4_CLJLD")
	oStrNV4:RemoveField("NV4_CCSLD")
	oStrNV4:RemoveField("NV4_PARTLD")
	oStrNV4:RemoveField("NV4_CMOTWO")
	oStrNV4:RemoveField("NV4_OBSWO")
	oStrNV4:RemoveField("NV4_CDWOLD")
EndIf

If NV4->(ColumnPos('NV4_COTAC')) > 0 //Proteção
	oStrNV4:RemoveField("NV4_COTAC")
	oStrNW4:RemoveField("NW4_COTAC")
EndIf

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField( "JURA027_NV4", oStrNV4, "NV4MASTER"  )
oView:AddGrid(  "JURA027_NW4", oStrNW4, "NW4DETAIL"  )

oView:CreateHorizontalBox( "FORMFIELD" , 60,,,, )
oView:CreateHorizontalBox( "FORMFOLDER", 40,,,, )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")
oView:AddSheet('FOLDER_01','ABA_NW4', STR0011) // Faturamento do Time Sheet

oView:CreateHorizontalBox("FORMFOLDER_NW4",100,,,'FOLDER_01','ABA_NW4')

oView:SetOwnerView( "JURA027_NV4" , "FORMFIELD" )
oView:SetOwnerView( "JURA027_NW4" , "FORMFOLDER_NW4"	)

oView:SetDescription( STR0001 ) // "Time Sheets dos Profissionais"
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA027COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author Cristina Cintra Santos
@since 18/08/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA027COMMIT FROM FWModelEvent
	Method New()
	Method BeforeTTS()
	Method InTTS()
End Class

Method New() Class JA027COMMIT
Return

Method BeforeTTS(oSubModel, cModelId) Class JA027COMMIT
	JA027CM(oSubModel:GetModel())
Return

Method InTTS(oSubModel, cModelId) Class JA027COMMIT
	JFILASINC(oSubModel:GetModel(), "NV4", "NV4MASTER", "NV4_COD") //Fila de sincronização
Return  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA027ACT
Função de validação da ativação do modelo.

@author bruno.ritter
@since 27/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA027ACT(oModel)
Local lRet       := .T.
Local cClien     := NV4->NV4_CCLIEN
Local cLoja      := NV4->NV4_CLOJA
Local cCaso      := NV4->NV4_CCASO
Local dDataLC    := NV4->NV4_DTCONC
Local nOperation := oModel:GetOperation()

	If nOperation == MODEL_OPERATION_UPDATE .And. FindFunction("JurBlqLnc")
		lIsLancOk := JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TAB", "2" )
	EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} J027PreVld(oModel)
Função de pré validação do Model NV4.

@author bruno.ritter
@since 29/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J027PreVld(oModel,cFun,cCamp)
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

	If !lIsLancOk .AND. nOperation == MODEL_OPERATION_UPDATE

		If cCamp != "NV4_DESCRI" .AND. cCamp != "NV4MASTER"
			lRet := lIsLancOk
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J027PosVal
Validação da tela de Lançamento Tabelado

@Param    oModel   Model ativo

@Return   lRetFun  .T. ou .F.

@author Jacques Alves Xavier
@since 23/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027PosVal(oModel)
Local lRetFun   := .T.
Local dDemis    := CToD('  /  /  ')
Local oModelNV4 :=  oModel:GetModel("NV4MASTER")
Local cIDNV4    := IIf( oModel:GetId() == 'JURA202', "NV4DETAIL", "NV4MASTER" )
Local cCaso     := ""
Local cClien    := ""
Local cLoja     := ""
Local dDataLC   := CToD( '  /  /  ' )

If (oModel:GetOperation() == OP_INCLUIR .Or. oModel:GetOperation() == OP_ALTERAR) // Inclusão ou Alteração
	If lRetFun .AND. !Empty(oModelNV4:GetValue('NV4_VLDFAT')) .AND. Empty(oModelNV4:GetValue('NV4_CMOED'))
		JurMsgErro(I18N(STR0072, {AllTrim(RetTitle('NV4_CMOED'))}),, STR0044) //#"O campo '#1' não foi preenchido."  ##"Informe a moeda da taxa antes de confirmar."
		lRetFun :=  .F.
	EndIf

	If lRetFun .AND. Empty(oModelNV4:GetValue('NV4_VLHFAT')) .And. Empty(oModelNV4:GetValue('NV4_VLDFAT'))
		JurMsgErro(I18N(STR0073, {AllTrim(RetTitle('NV4_VLHFAT')), AllTrim(RetTitle('NV4_VLDFAT'))}),, STR0041)	//#"Os campos '#1' e '#2' não foram preenchidos." ##"É preciso haver valor de Honorários e de Taxa para incluir o lançamento Tabelado"
		lRetFun :=  .F.
	EndIf

	If oModelNV4:GetValue('NV4_CONC') == '1' .And. Empty(oModelNV4:GetValue('NV4_DTCONC'))
		JurMsgErro(I18N(STR0072, {AllTrim(RetTitle("NV4_DTCONC"))}),, STR0067) //#"O campo '#1' não foi preenchido."  ## "O preenchimento da 'Data de Conclusão' é obrigatório para lançamentos tabelados concluídos."
		lRetFun := .F.
	EndIf

	If !Empty(oModelNV4:GetValue('NV4_CPART'))
		dDemis := JurGetDados('RD0',1,xFilial('RD0')+oModelNV4:GetValue('NV4_CPART'), 'RD0_DTADEM') // Campo da data de demissão

		If !Empty(dDemis) .And. (dDemis < oModelNV4:GetValue('NV4_DTCONC'))
			lRetFun := .F.
			JurMsgErro(STR0058,, STR0073) //#"Não foi possível vincular o participante a este lançamento pois ele encontra-se demitido." ## "Verifique a situação do participante no cadastro ou selecione um participante válido."
		Endif
	Else
						lRetFun := .F.
		JurMsgErro(I18N(STR0072, {AllTrim(RetTitle('NV4_CPART'))}),, STR0068) // ##"Informe o participante antes de confirmar."
	EndIf

	//Verifica a alteração do titulo financeiro
	If oModel:GetOperation() == OP_ALTERAR
		If (oModel:IsFieldUpdated('NV4MASTER','NV4_CMOED') .Or.;
				oModel:IsFieldUpdated('NV4MASTER','NV4_VLDFAT')) .And. J027VerPag()
			If lRetFun := J027DelPag(Nil,Nil,Nil,4)
				//Gera o novo titulo com a alteração
				lRetFun := J027GerPag(Nil,Nil,Nil,4)
				If !lRetFun
					JurMsgErro(STR0043) // "O Financeiro não foi gerado novamente!"
				EndIf
			EndIf
		EndIf
	EndIf

EndIf

If (oModel:GetOperation() == OP_EXCLUIR) // Exclusão

	lRetFun := J027CanDel(oModel) //verificar se o Lançamento pode ser excluido.

	//Verifica se existe Contas a Pagar Gerado
	If lRetFun .AND. J027VerPag()
		//Verifica a exclusao do titulo financeiro
		lRetFun := J027DelPag()
	EndIf
Endif

If lRetFun .And. (oModel:GetOperation() == MODEL_OPERATION_DELETE .OR. oModel:GetOperation() == MODEL_OPERATION_INSERT)
	//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
	If lRetFun
		cClien  := oModel:GetValue(cIDNV4, 'NV4_CCLIEN')
		cLoja   := oModel:GetValue(cIDNV4, 'NV4_CLOJA' )
		cCaso   := oModel:GetValue(cIDNV4, 'NV4_CCASO' )
		dDataLC := oModel:GetValue(cIDNV4, 'NV4_DTCONC')

		lRetFun := Iif(FindFunction("JurBlqLnc"), JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TAB"), .T.)
	EndIf
EndIf

//Valida se o Lançamento Tabelado possui pré-fatura e valida
If lRetFun
	lRetFun := JA027VERPRE(oModelNV4:GetValue('NV4_CPREFT'), oModel)
EndIf

Return lRetFun


//-------------------------------------------------------------------
/*/{Protheus.doc} J027CanDel(oModel)
Rotina para  verificar se o Lançamento pode ser excluido.

@author Luciano Pereira dos Santos
@since 04/10/16
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J027CanDel(oModel)
Local lRet      := .T.
Local oModelNV4 := oModel:GetModel("NV4MASTER")
Local oModelNW4 := oModel:GetModel("NW4DETAIL")
Local cMsgSoluc := ""
Local nI        := 0

If oModel:GetOperation() == MODEL_OPERATION_DELETE .And. oModelNV4:GetValue('NV4_SITUAC') == "2"

	For  nI := 1 to oModelNW4:Length()
		If oModelNW4:GetValue('NW4_CANC',nI) == "2" .And. oModelNW4:GetValue('NW4_SITUAC',nI) $ "2|3"
			lRet := .F.
			If oModelNW4:GetValue('NW4_SITUAC',nI) == "2"
				cMsgSoluc := I18N(STR0070, {oModelNW4:GetValue('NW4_CFATUR',nI)}) //"Para excluir o lançamento é necessário cancelar a fatura #1 antes."
			ElseIf oModelNW4:GetValue('NW4_SITUAC',nI) == "3"
				cMsgSoluc := I18N(STR0071, {oModelNW4:GetValue('NW4_CWO',nI)}) //"Para excluir o lançamento é necessário cancelar o WO #1 antes."
			EndIf
			JurMsgErro(STR0055, , cMsgSoluc) // "O Lançamento Tabelado não pode ser excluído, pois existe faturamento/wo."
			Exit
		EndIf
	Next nI

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J027ValCpo
Validação dos campos

@Return   lRetFun  .T. ou .F.

@author Jacques Alves Xavier
@since 23/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027ValCpo()
Local oModel   := FwModelActive()
Local lRetFun  := .T.
Local aArea    := GetArea()
Local aAreNVE  := NVE->(GetArea())
Local cClien   := ''
Local cLoja    := ''
Local cCaso    := ''
Local cStruct  := IIf( oModel:GetId() == 'JURA202', "NV4DETAIL", "NV4MASTER" )
Local cGrupo   := ''
Local cCampo   := AllTrim(__ReadVar)
Local dDataLC  := CToD( '  /  /  ' )
Local cNomeCli := ''

cGrupo  := oModel:GetValue(cStruct, 'NV4_CGRUPO')
dDataLC := oModel:GetValue(cStruct, 'NV4_DTCONC')

If GetMv("MV_JLOJAUT", .T.) .And. FindFunction("JurVldCli") // PROTEÇÃO - Verifica se existe o parâmetro para saber qual versão é.
// 12.1.19

	If (cCampo == "M->NV4_CCLIEN") .Or. (cCampo == "M->NV4_CLOJA") .Or. (cCampo == "M->NV4_CCASO") .Or. (cCampo == "M->NV4_DTCONC")
		cClien  := oModel:GetValue(cStruct, 'NV4_CCLIEN')
		cLoja   := oModel:GetValue(cStruct, 'NV4_CLOJA' )
		cCaso   := oModel:GetValue(cStruct, 'NV4_CCASO' )
	Else
		cClien  := oModel:GetValue(cStruct, 'NV4_CCLILD')
		cLoja   := oModel:GetValue(cStruct, 'NV4_CLJLD' )
		cCaso   := oModel:GetValue(cStruct, 'NV4_CCSLD' )
	EndIf

	If cCampo == "M->NV4_CGRUPO"
		lRetFun := JurVldCli(cGrupo, cClien, cLoja,,,"GRP")

	ElseIf cCampo == 'M->NV4_CCLIEN' .Or. cCampo == "M->NV4_CCLILD"
		lRetFun := JurVldCli(cGrupo, cClien, cLoja,,,"CLI")

	ElseIf cCampo == 'M->NV4_CLOJA' .Or. cCampo == "M->NV4_CLJLD"
		lRetFun := JurVldCli(cGrupo, cClien, cLoja,,,"LOJ")

	ElseIf cCampo == 'M->NV4_CCASO' .Or. cCampo == "M->NV4_CCSLD" .Or. cCampo == 'M->NV4_DTCONC'
		lRetFun := JurVldCli(cGrupo, cClien, cLoja, cCaso, "NVE_LANTAB", "CAS",,, dDataLC)

	ElseIf cCampo == 'M->NV4_CMOEH'
		If lRetFun := Empty(FwFldGet('NV4_CMOEH')) .Or. ExistCpo('CTO',FwFldGet('NV4_CMOEH'),1)
			oModel:LoadValue(cStruct,'NV4_DMOEH', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue(cStruct, 'NV4_CMOEH'), 'CTO_SIMB'), TamSX3('NV4_DMOEH')[1]))
		Else
			oModel:ClearField(cStruct,'NV4_DMOEH')
		EndIf

	ElseIf cCampo == 'M->NV4_CMOED'
		If lRetFun := Empty(FwFldGet('NV4_CMOED')) .Or. ExistCpo('CTO',FwFldGet('NV4_CMOED'),1)
			oModel:LoadValue(cStruct,'NV4_DMOED', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue(cStruct, 'NV4_CMOED'), 'CTO_SIMB'), TamSX3('NV4_DMOED')[1]))
		Else
			oModel:ClearField(cStruct,'NV4_DMOED')
		EndIf

	ElseIf cCampo == 'M->NV4_CTPSRV'

		lRetFun := ExistCpo("NRD",FWFLDGET("NV4_CTPSRV"),1) .and.;
			(Posicione('NRD',1,XFilial('NRD')+FwFldGet("NV4_CTPSRV"), 'NRD_ATIVO') == "1")

		If lRetFun
			oModel:SetValue(cStruct, 'NV4_DTPSRV', JA027IdiTB('NV4_DTPSRV'))
			If Empty(FwFldGet('NV4_DESCRI'))
				oModel:SetValue(cStruct, 'NV4_DESCRI', JA027IdiTB('NV4_DESCRI'))
			EndIf
		EndIf

		If Empty(FwFldGet('NV4_CTPSRV'))
			JA027CLEAR(oModel)
		EndIf

		If lRetFun
			lRetFun := JA027SRVMOE(oModel, 1) .And. JA027SRVMOE(oModel, 2)
		EndIf

		If lRetFun
			aArrRet := FBusSrv(oModel:GetValue(cStruct,'NV4_CCLIEN'), oModel:GetValue(cStruct,'NV4_CLOJA'), oModel:GetValue(cStruct,'NV4_CCASO'), Left(DToS(oModel:GetValue(cStruct,'NV4_DTLANC')), 6))

			FVlrSrv(aArrRet[1], oModel:GetValue(cStruct,'NV4_CTPSRV'))
		EndIf

	ElseIf cCampo == 'M->NV4_QUANT'
		aArrRet := FBusSrv(oModel:GetValue(cStruct,'NV4_CCLIEN'), oModel:GetValue(cStruct,'NV4_CLOJA'), oModel:GetValue(cStruct,'NV4_CCASO'), Left(DToS(oModel:GetValue(cStruct,'NV4_DTLANC')), 6))
	
		FVlrSrv(aArrRet[1], oModel:GetValue(cStruct,'NV4_CTPSRV'))

	EndIf

	//Valida  a existência de Fatura Adicional faturada cujo período de referência englobe a data do Lançamento
	If lRetFun .AND. (cCampo == 'M->NV4_CCLIEN' .OR. cCampo == 'M->NV4_CLOJA' .OR. cCampo == 'M->NV4_CCASO' .OR. cCampo == 'M->NV4_DTCONC')
		lRetFun := JurBlqLnc( cClien, cLoja, cCaso, dDataLC, "TAB" )
	EndIf

Else
	cClien  := oModel:GetValue(cStruct, 'NV4_CCLIEN')
	cLoja   := oModel:GetValue(cStruct, 'NV4_CLOJA')
	cCaso   := oModel:GetValue(cStruct, 'NV4_CCASO')
	
	//NV4
	If lRetFun .And. __ReadVar $ 'M->NV4_CCLIEN'
	
		If !ExistCpo('SA1', oModel:GetValue(cStruct, 'NV4_CCLIEN'), 1 )
			lRetFun := .F.
			If !lRetFun
				JurMsgErro(STR0030) // Cliente não cadastrado
			EndIf
		EndIf
	EndIf
	
	If lRetFun .And. __ReadVar $ 'M->NV4_CLOJA'
		lRetFun := ExistCpo('SA1', FwFldGet('NV4_CCLIEN') + FwFldGet('NV4_CLOJA'),1)
		If !lRetFun
			JurMsgErro(STR0029) // Cliente/Loja não cadastrado
		Else
			lRetFun := Posicione('NUH',1,xFilial('NUH')+FwFldGet('NV4_CCLIEN')+FwFldGet('NV4_CLOJA'),'NUH_PERFIL') == '1'
	
			If !lRetFun
				JurMsgErro(STR0066) //"Perfil do cliente não é Cliente/Pagador!"
			Else
				lRetFun := JAEXECPLAN(cStruct, 'NV4_CGRUPO', 'NV4_CCLIEN', 'NV4_CLOJA', 'NV4_CCASO', 'NV4_CLOJA', 'NV4_CLOJA')
	
				oModel:SetValue(cStruct,'NV4_CCLIEN', cClien)
				oModel:SetValue(cStruct,'NV4_CLOJA', cLoja)
				oModel:SetValue(cStruct,'NV4_DCLIEN', Left( SA1->A1_NOME, TamSX3('NV4_DCLIEN')[1]))
	
				if !Empty( FWFldGet('NV4_CGRUPO') )
					oModel:LoadValue(cStruct, 'NV4_DGRUPO', Posicione('ACY',1,xFilial('ACY')+FWFldGet('NV4_CGRUPO') ,'ACY_DESCRI') )
				Else
					oModel:ClearField(cStruct, 'NV4_DGRUPO')
	
	
				EndIf
				if !Empty( FWFldGet("NV4_CCLIEN") )  .AND. !Empty( FWFldGet("NV4_CLOJA") )
					oModel:LoadValue(cStruct, "NV4_DCLIEN", Posicione('SA1',1,xFilial('SA1')+FWFldGet("NV4_CCLIEN")+FWFldGet("NV4_CLOJA") ,'A1_NOME') )
				Else
					oModel:ClearField(cStruct, "NV4_DCLIEN")
				EndIf
				if !Empty( FWFldGet("NV4_CCASO") )
					oModel:LoadValue(cStruct, "NV4_DCASO", Posicione('NVE',1,xFilial('NVE')+FWFldGet("NV4_CCLIEN")+FWFldGet("NV4_CLOJA")+FWFldGet("NV4_CCASO") ,'NVE_TITULO') )
				Else
					oModel:ClearField(cStruct, "NV4_DCASO")
				EndIf
			EndIf
	
		EndIf
	
	EndIf // 12.1.17
	
	If lRetFun .And. __ReadVar $ 'M->NV4_CGRUPO/M->NV4_CCLIEN/M->NV4_CLOJA'
		oModel:LoadValue(cStruct, 'NV4_DGRUPO', Posicione('ACY',1,xFilial('ACY')+FWFldGet('NV4_CGRUPO') ,'ACY_DESCRI') )
	EndIf
	
	If lRetFun .And. __ReadVar == 'M->NV4_CCASO'
	
		If !Empty( FWFldGet("NV4_CCASO"))
			Do Case
			Case GetMV('MV_JCASO1') == '2' // Independente de Cliente
	
				lRetFun := JAEXECPLAN("NV4MASTER", "NV4_CGRUPO", "NV4_CCLIEN", "NV4_CLOJA", "NV4_CCASO", "NV4_CCASO")
	
	
				If lRetFun
					cNomeCli := JurGetDados('SA1',1,xFilial('SA1')+FwFldGet('NV4_CCLIEN')+FwFldGet('NV4_CLOJA'), 'A1_NOME')
					cNomeCli := Left(cNomeCli, TamSX3('NV4_DCLIEN')[1])
					oModel:LoadValue(cStruct,'NV4_DCLIEN', cNomeCli)
				EndIf
	
				NVE->(dbSetOrder(3))
				If !NVE->(dbSeek(xFilial('NVE') + FwFldGet('NV4_CCASO')))
					JurMsgErro(STR0013) //'Caso nao localizado'
					lRetFun := .F.
				EndIf
	
			Case GetMV('MV_JCASO1') == '1' // Por Cliente
				NVE->(dbSetOrder(1))
				If !NVE->(dbSeek(xFilial('NVE') + FwFldGet('NV4_CCLIEN') + FwFldGet('NV4_CLOJA') + FwFldGet('NV4_CCASO')))
					JurMsgErro(STR0013) //'Caso nao localizado'
					lRetFun := .F.
				EndIf
			EndCase
	
	
			If lRetFun .And. NVE->NVE_LANTAB <> '1'
				JurMsgErro(STR0014) //'Caso nao permite Lançamento Tabelado'
				lRetFun := .F.
			EndIf
	
			If lRetFun
				lRetFun := JAVLDCPLAN("NV4MASTER", "NV4_CCLIEN", "NV4_CLOJA", "NV4_CCASO", "NV4_CCASO","NVE_LANTAB", "NV4_CPREFT")
	
				If !lRetFun
					JurMsgErro(STR0059 + Chr(13) + Chr(10) + STR0060 + Chr(13) + Chr(10) + STR0061)
				EndIf
			EndIf
	
			If lRetFun
				//oModel:SetValue(cStruct,'NV4_DCASO', Left(Posicione('NVE', 1, xFilial('NVE') + oModel:GetValue(cStruct, 'NV4_CCLIEN') + oModel:GetValue(cStruct, 'NV4_CLOJA') + cCaso, 'NVE_TITULO'), TamSX3('NV4_DCASO')[1]))
			Else
				oModel:ClearField(cStruct,'NV4_DCASO')
			EndIf
	
			If lRetFun
				lRetFun := JA027SRVMOE(oModel, 1) .And. JA027SRVMOE(oModel, 2)
			EndIf

		EndIf

		If lRetFun .and. (Empty( FWFldGet("NV4_CCASO") ) .Or. NV4->NV4_CCASO <> cCaso)
			oModel:LoadValue(cStruct, 'NV4_DCASO', CriaVar('NV4_DCASO'))
			If NV4->NV4_CCASO <> cCaso
				JA027Recalc()
			EndIf
		EndIf

	EndIf

	If lRetFun .And. __ReadVar == 'M->NV4_CMOEH'
		If lRetFun := Empty(FwFldGet('NV4_CMOEH')) .Or. ExistCpo('CTO',FwFldGet('NV4_CMOEH'),1)
			oModel:LoadValue(cStruct,'NV4_DMOEH', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue(cStruct, 'NV4_CMOEH'), 'CTO_SIMB'), TamSX3('NV4_DMOEH')[1]))
		Else
			oModel:ClearField(cStruct,'NV4_DMOEH')
		EndIf
	EndIf

	If lRetFun .And. __ReadVar == 'M->NV4_CMOED'
		If lRetFun := Empty(FwFldGet('NV4_CMOED')) .Or. ExistCpo('CTO',FwFldGet('NV4_CMOED'),1)
			oModel:LoadValue(cStruct,'NV4_DMOED', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue(cStruct, 'NV4_CMOED'), 'CTO_SIMB'), TamSX3('NV4_DMOED')[1]))
		Else
			oModel:ClearField(cStruct,'NV4_DMOED')
		EndIf
	EndIf

	If lRetFun .And. __ReadVar == 'M->NV4_CTPSRV'

		lRetFun := ExistCpo("NRD",FWFLDGET("NV4_CTPSRV"),1) .and.;
			(Posicione('NRD',1,XFilial('NRD')+FwFldGet("NV4_CTPSRV"), 'NRD_ATIVO') == "1")

		If lRetFun
			oModel:SetValue(cStruct, 'NV4_DTPSRV', JA027IdiTB('NV4_DTPSRV'))
			If Empty(FwFldGet('NV4_DESCRI'))
				oModel:SetValue(cStruct, 'NV4_DESCRI', JA027IdiTB('NV4_DESCRI'))
			EndIf
		EndIf

		If Empty(FwFldGet('NV4_CTPSRV'))
			JA027CLEAR(oModel)
		EndIf

		If lRetFun
			lRetFun := JA027SRVMOE(oModel, 1) .And. JA027SRVMOE(oModel, 2)
		EndIf

		If lRetFun
			aArrRet := FBusSrv(oModel:GetValue(cStruct,'NV4_CCLIEN'), oModel:GetValue(cStruct,'NV4_CLOJA'), oModel:GetValue(cStruct,'NV4_CCASO'), Left(DToS(oModel:GetValue(cStruct,'NV4_DTLANC')), 6))
	
			FVlrSrv(aArrRet[1], oModel:GetValue(cStruct,'NV4_CTPSRV'))
		EndIf
	
	EndIf

	If lRetFun .And. __ReadVar == 'M->NV4_QUANT'
		aArrRet := FBusSrv(oModel:GetValue(cStruct,'NV4_CCLIEN'), oModel:GetValue(cStruct,'NV4_CLOJA'), oModel:GetValue(cStruct,'NV4_CCASO'), Left(DToS(oModel:GetValue(cStruct,'NV4_DTLANC')), 6))
	
		FVlrSrv(aArrRet[1], oModel:GetValue(cStruct,'NV4_CTPSRV'))
	EndIf
EndIf
RestArea(aAreNVE)
RestArea(aArea)

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} J027IniCpo
Inicialização dos campos

@Param    cCpoRef  Campo a ser inicializado

@Return   lRetFun  .T. ou .F.

@author Jacques Alves Xavier
@since 23/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027IniCpo(cCpoRef)
Local xVlrCpo   := ''

Default cCpoRef := ''

//NV4
If cCpoRef == 'NV4_DCASO'
	xVlrCpo := Posicione('NVE', 1, xFilial('NV4') + NV4->(NV4_CCLIEN + NV4_CLOJA + NV4_CCASO), 'NVE_TITULO')
EndIf

Return xVlrCpo


//-------------------------------------------------------------------
/*/{Protheus.doc} J027FCli4
Filtro Cliente NV4

@Param    cCpoRef  Campo a ser inicializado

@Return   lRetFun  .T. ou .F.

@author Ernani Forastieri
@since 01/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027FCli4()
Local lRetFun := .T.
Local oModel

If IsPesquisa()
	lRetFun := .T.
Else
	oModel := FWModelActive()

	If !Empty(oModel:GetValue('NV4MASTER','NV4_CGRUPO'))
		lRetFun := SA1->A1_GRPVEN == oModel:GetValue('NV4MASTER','NV4_CGRUPO')
	Endif
EndIf

Return lRetFun


//-------------------------------------------------------------------
/*/{Protheus.doc} J027FCas4
Filtro Caso NV4

@Param    cCpoRef  Campo a ser inicializado

@Return   cRet     String para o filtro

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027FCas4()
Local cRet     := "@#@#"
Local oModel   := FWModelActive()
Local nLanc1   := SuperGetMV('MV_JLANC1',,0)
Local nSqNmCas := SuperGetMV('MV_JCASO1',,0) // Seqüencia da numeracao do caso: 1)por cliente ou 2)independente do cliente
Local lSituac  := JurGetDados("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN") == "1"
Local cCodCli  := oModel:GetValue('NV4MASTER','NV4_CCLIEN')
Local cLoja    := oModel:GetValue('NV4MASTER','NV4_CLOJA')
Local cGrupo   := oModel:GetValue('NV4MASTER','NV4_CGRUPO')

If IsPesquisa()
	lRetFun := .T.
Else

	Do Case
	Case Empty(cCodCli).And.nSqNmCas == '1'
		cRet   := "@#.F."

	Case Empty(cCodCli).And. nSqNmCas == '2'
		cRet   := "@#.T."

	Case Empty(cCodCli).And.Empty(cLoja).And.lSituac
		cRet   := "@#NVE->NVE_CGRPCL == '"+ cGrupo +"'"

	OTHERWISE
		cRet   := "@#.T."
	EndCase

	If !Empty(cCodCli)
		cRet += " .AND. NVE->NVE_CCLIEN == '"+ cCodCli +"'"
	EndIf

	If !Empty(cLoja)
		cRet += " .AND. NVE->NVE_LCLIEN == '"+cLoja+"'"
	EndIf

	If !lSituac
		cRet  += " .AND. ( NVE->NVE_SITUAC == '1' "
		cRet   += " .OR. (NVE->NVE_SITUAC == '2'"
		cRet   += " .AND. NVE->NVE_DTENCE >= '"+ DtoS(JRetDtEnc(Date(),nLanc1,.T.))+"' ))"
	EndIf

	cRet += " .AND. NVE->NVE_LANTAB == '1'@#"
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J027FSrv4
Filtro Servicos NV4

@Return   cRet     String para o filtro

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027FSrv4()
Local cRet    := "@#@#"
Local oModel  := FWModelActive()
Local aArrRet := {}

aArrRet := FBusSrv(oModel:GetValue('NV4MASTER','NV4_CCLIEN'), oModel:GetValue('NV4MASTER','NV4_CLOJA'), oModel:GetValue('NV4MASTER','NV4_CCASO'), Left(DToS(oModel:GetValue('NV4MASTER','NV4_DTLANC')), 6))

If !Empty(aArrRet[1])
	cRet := "@#NTS->NTS_CTAB == '" + aArrRet[2] + "' .AND.  NTS->NTS_CHIST == '" + aArrRet[1] + "'@#"
Else
	cRet := "@#.F.@#"
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FVlrSrv
Calcula os valores de Honorários e Taxas do Lançamento Tabelado

@Param    cCodHis  Código do Histórico do Serviço Tabelado
@Param		cLojCli  Código do Serviço Tabelado
@Param	  lRecHonFat  Indica se o valor de honorários faturado do Lançamento Tabelado deve ser recalculado
@Param	  lRecTaxFat  Indica se o valor de taxa faturada do Lançamento Tabelado deve ser recalculado
@Param	  cMdTabNovo  Indica a moeda da nova Tabela de Serviços

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FVlrSrv(cCodHis, cCodSrv, lRecHonFat, lRecTaxFat, cMdTabNovo)
Local oModel  := FWModelActive()
Local nHonQtd := 0
Local nTaxQtd := 0
Local nHonExt := 0
Local nTaxExt := 0
Local nVlrHon := 0
Local nVlrTax := 0

Default lRecHonFat := .T.
Default lRecTaxFat := .T.

NTS->(dbSetOrder(3))
If NTS->(dbSeek(xFilial('NTS') + cCodHis + cCodSrv))
	oModel:LoadValue('NV4MASTER', 'NV4_CMOED', NTS->NTS_MOEDAT)
	oModel:LoadValue('NV4MASTER','NV4_DMOED', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue('NV4MASTER', 'NV4_CMOED'), 'CTO_SIMB'), TamSX3('NV4_DMOED')[1]))
	If !Empty(cMdTabNovo)
		oModel:LoadValue('NV4MASTER', 'NV4_CMOEH', cMdTabNovo)
		oModel:LoadValue('NV4MASTER','NV4_DMOEH', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue('NV4MASTER', 'NV4_CMOEH'), 'CTO_SIMB'), TamSX3('NV4_DMOEH')[1]))
	EndIf

	If FWFldGet('NV4_QUANT') > 0
		nHonExt := oModel:GetValue('NV4MASTER', 'NV4_QUANT') - NTS->NTS_MAXSER
		nHonExt := IIf(nHonExt > 0, nHonExt, 0)
		nHonQtd := oModel:GetValue('NV4MASTER', 'NV4_QUANT') - nHonExt
		nVlrHon := NTS->NTS_VALORH + (NTS->NTS_ADISER * nHonExt)
		oModel:SetValue('NV4MASTER', 'NV4_VLHTAB', nVlrHon)
		If lRecHonFat
			oModel:SetValue('NV4MASTER', 'NV4_VLHFAT', nVlrHon)
		EndIf
	Else
		oModel:SetValue('NV4MASTER', 'NV4_VLHTAB', 0)
		If lRecHonFat
			oModel:SetValue('NV4MASTER', 'NV4_VLHFAT', 0)
		EndIf
	EndIf

	If FWFldGet('NV4_QUANT') > 0
		nTaxExt := oModel:GetValue('NV4MASTER', 'NV4_QUANT') - NTS->NTS_MAXTAX
		nTaxExt := IIf(nTaxExt > 0, nTaxExt, 0)
		nTaxQtd := oModel:GetValue('NV4MASTER', 'NV4_QUANT') - nTaxExt
		nVlrTax := NTS->NTS_VALORT + (NTS->NTS_ADITAX * nTaxExt)
		oModel:SetValue('NV4MASTER', 'NV4_VLDTAB', nVlrTax)
		If lRecTaxFat
			oModel:SetValue('NV4MASTER', 'NV4_VLDFAT', nVlrTax)
		EndIf
	Else
		oModel:SetValue('NV4MASTER', 'NV4_VLDTAB', 0)
		If lRecTaxFat
			oModel:SetValue('NV4MASTER', 'NV4_VLDFAT', 0)
		EndIf
	EndIf
Else
	oModel:SetValue('NV4MASTER', 'NV4_VLHTAB', 0)
	oModel:SetValue('NV4MASTER', 'NV4_VLDTAB', 0)
EndIf


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J027GerPag
Gerar Contas a Pagar

#Return  lRetFun  .T. ou .F.

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027GerPag(cAlias,nRecno,nOpc,nOper)
Local lRetFun := .T.
Local cMsgErr := ""
Local CFil    := xFilial('NV4')
Local aCabSE2 := {}
Local cChave  := ""
Local lExecCP := .T.

Local mvNaturez := GetMV('MV_JNATUCP',,"")
Local mvCodFav  := GetMV('MV_JCODFAV',,"")
Local mvLojaFav := GetMV('MV_JLOJFAV',,"")
Local mvTipoPag := GetMV('MV_JTIPOCP',,"")

Local cE2FILIAL  := ""
Local cE2FORNECE := ""
Local cE2LOJA    := ""
Local cE2PREFIXO := ""
Local cE2NUM     := ""
Local cE2PARCELA := ""
Local cE2TIPO    := ""
Local cE2NATUREZ := ""
Local dE2EMISSAO := CtoD("")
Local dE2VENCTO  := CtoD("")
Local nE2VALOR   := 0
Local aE2VLCRUZ  := {0,1,1}
Local nE2SALDO   := 0
Local cE2ORIGEM  := ""
Local nE2MOEDA   := 0
Local cMoedNac   := SuperGetMV( 'MV_JMOENAC',, '01' )
Local nVldfat    := 0
Local cSituac    := ""
Local cFinanc    := ""

Default nOper    := 3

If nOper == 4
	nVldfat := FwFldGet("NV4_VLDFAT")
	cSituac := FwFldGet("NV4_SITUAC")
	cFinanc := FwFldGet("NV4_FINANC")
Else
	nVldfat := NV4->NV4_VLDFAT
	cSituac := NV4->NV4_SITUAC
	cFinanc := NV4->NV4_FINANC
EndIf

If Empty(mvNaturez) .OR. Empty(mvCodFav) .OR. Empty(mvLojaFav) .OR. Empty(mvTipoPag)
	cMsgErr := STR0032
	lRetFun := .F.
Endif

If lRetFun .And. nVldfat == 0
	cMsgErr := STR0020 //'Valor de da Taxa deve ser maior que zero'
	lRetFun := .F.
EndIf

If lRetFun .And. cSituac <> "1"
	cMsgErr := STR0021 //'Lançamento deve estar pendente para que possa gerar CP'
	lRetFun := .F.
EndIf

If lRetFun .And. cFinanc <> "1"
	cMsgErr := STR0042 //"O Gerar Contas à Pagar esta como 'Não'!"
	lRetFun := .F.
EndIf

If lRetFun .And. nOper == 3
	lRetFun := APMsgYesNo(STR0022) //'Deseja gerar o financeiro?'

	If ! lRetFun
		cMsgErr := STR0023 //'Operaçao cancelada!'
	EndIf
EndIf

If lRetFun

	If J027VerPag()
		lExecCP := .F.
		lRetFun := .F.
		cMsgErr := IIf(nOper==4, STR0037, STR0036) //"Não foi possível efetuar a alteração no Financeiro!"###"Financeiro já gerado para este Lançamento Tabelado!"
	EndIf

	If lExecCP .And. lRetFun

		If nOper == 4
			//Ajusta a quantidade de digitos utilizada na numeracao do titulo
			cE2NUM     := StrZero( Val(FwFldGet("NV4_COD")), TamSX3("E2_NUM")[1] )

			cE2FILIAL  := xFilial("SE2")
			cE2FORNECE := AVKey( mvCodFav,            "E2_FORNECE" )
			cE2LOJA    := AVKey( mvLojaFav,           "E2_LOJA"    )
			cE2PREFIXO := AVKey( "NV4",               "E2_PREFIXO" )
			cE2NUM     := AVKey( cE2NUM,              "E2_NUM"     )
			cE2PARCELA := AVKey( "1",                 "E2_PARCELA" )
			cE2TIPO    := AVKey( mvTipoPag,           "E2_TIPO"    )
			cE2NATUREZ := AVKey( mvNaturez,           "E2_NATUREZ" )
			dE2EMISSAO := Date()
			dE2VENCTO  := Date()+1
			dE2VENCREA := Date()+1
			nE2VALOR   := FwFldGet("NV4_VLDFAT")
			nE2MOEDA   := Val(FwFldGet("NV4_CMOED"))
			aE2VLCRUZ  := JA201FConv(cMoedNac, FwFldGet("NV4_CMOED"), FwFldGet("NV4_VLDFAT"), "1", Date() )
			nE2SALDO   := FwFldGet("NV4_VLDFAT")
			cE2ORIGEM  := AVKey( "FINA050",           "E2_ORIGEM"  )
		Else
			//Ajusta a quantidade de digitos utilizada na numeracao do titulo
			cE2NUM     := StrZero( Val(NV4->NV4_COD), TamSX3("E2_NUM")[1] )

			cE2FILIAL  := xFilial("SE2")
			cE2FORNECE := AVKey( mvCodFav,     "E2_FORNECE" )
			cE2LOJA    := AVKey( mvLojaFav,    "E2_LOJA"    )
			cE2PREFIXO := AVKey( "NV4",        "E2_PREFIXO" )
			cE2NUM     := AVKey( cE2NUM,       "E2_NUM"     )
			cE2PARCELA := AVKey( "1",          "E2_PARCELA" )
			cE2TIPO    := AVKey( mvTipoPag,    "E2_TIPO"    )
			cE2NATUREZ := AVKey( mvNaturez,    "E2_NATUREZ" )
			dE2EMISSAO := Date()
			dE2VENCTO  := Date()+1
			nE2VALOR   := NV4->NV4_VLDFAT
			nE2MOEDA   := Val(NV4->NV4_CMOED)
			aE2VLCRUZ  := JA201FConv(cMoedNac, NV4->NV4_CMOED, NV4->NV4_VLDFAT, "1", Date() )
			nE2SALDO   := NV4->NV4_VLDFAT
			cE2ORIGEM  := AVKey( "FINA050",    "E2_ORIGEM"  )
		EndIf

		//Alimenta o array para geracao do titulo a pagar
		AAdd(aCabSE2, {"E2_FILIAL"  , cE2FILIAL  ,  Nil})
		AAdd(aCabSE2, {"E2_FORNECE" , cE2FORNECE ,  Nil})
		AAdd(aCabSE2, {"E2_LOJA"    , cE2LOJA    ,  Nil})
		AAdd(aCabSE2, {"E2_PREFIXO" , cE2PREFIXO ,  Nil})
		AAdd(aCabSE2, {"E2_NUM"     , cE2NUM     ,  Nil})
		AAdd(aCabSE2, {"E2_PARCELA" , cE2PARCELA ,  Nil})
		AAdd(aCabSE2, {"E2_TIPO"    , cE2TIPO    ,  Nil}) //tipo pagto - duplicata, pagamento, boleto
		AAdd(aCabSE2, {"E2_NATUREZ" , cE2NATUREZ ,  Nil}) //parâmetro para contas a pagar
		AAdd(aCabSE2, {"E2_EMISSAO" , dE2EMISSAO ,  Nil}) // data emissão
		AAdd(aCabSE2, {"E2_VENCTO"  , dE2VENCTO  ,  Nil}) //vencimento
		AAdd(aCabSE2, {"E2_ORIGEM"  , cE2ORIGEM  , 	Nil})

		If Val(cMoedNac) <> nE2MOEDA
			AAdd(aCabSE2, {"E2_MOEDA"   , nE2MOEDA 	  , Nil}) //moeda
			AAdd(aCabSE2, {"E2_TXMOEDA" , aE2VLCRUZ[2], Nil}) //Taxa da moeda
		EndIf

		AAdd(aCabSE2, {"E2_VALOR"   , nE2VALOR   ,  Nil}) //valor

		lMsErroAuto := .F.
		MSExecAuto({|x,y,z| FINA050(x,y,z)}, aCabSE2, Nil, 3)

		If lMsErroAuto
			MostraErro()
			cMsgErr += STR0024 + CRLF //"Erro na Execução Automática"

			lRetFun := .F.
		Else
			If nOper == 4
				APMsgInfo(STR0035) //"Financeiro alterado com sucesso!"
			Else
				APMsgInfo(STR0026) //'Financeiro gerado com sucesso!'
			EndIf
		EndIf

	EndIf
EndIf

If !lRetFun
	APMsgStop(cMsgErr)
EndIf

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} JA027ATLAM
Função para atualizar o anomes com base na data do lançamento

@Return cAM	 		AnoMes com base na data do lançamento

@author Jacques Alves Xavier
@since 12/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027ATLAM()
Local oModel := FWModelActive()
Local dData  := oModel:GetValue("NV4MASTER",'NV4_DTLANC')
Local cAM    := ' '

cAM := AnoMes(dData)

Return cAM


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027VLCLC
Função para bloquear o campo enquanto os campos Cliente, Loja e Caso estiverem em branco

@Param  cCampo   Campo a ser validado

@Return cRet	 		.T. ou .F.

@author Jacques Alves Xavier
@since 18/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027VLCLC(cCampo)
Local lRet   := .F.
Local aSQL   := {}
Local cSQL   := JA027SQL('1')
Local xValor := nil

Do Case
Case cCampo == 'NV4_CTPSRV'
	If !Empty(FWFldGet('NV4_CCLIEN')) .And. !Empty(FWFldGet('NV4_CLOJA')) .And. !Empty(FWFldGet('NV4_CCASO'))
		lRet := .T.
	EndIf

Case cCampo == 'NV4_CCASO'
	If GetMV('MV_JCASO1') == '1'
		If !Empty(FWFldGet('NV4_CCLIEN')) .And. !Empty(FWFldGet('NV4_CLOJA'))
			lRet := .T.
		EndIf
	Else
		lRet := .T.
	EndIf

Case cCampo == 'NV4_CMOEH'
	If IsInCallStack('JURA202')
		lRet := .F.
	Else
		aSQL := JurSQL(cSQL, {"MOEDA", "MOEDA_TAXA"})

		If Empty( aSQL ) //.And. Empty(aSQL[1][1])
			lRet := .T.

		ElseIf !Empty(aSQL[1][1])
			 xValor := &(READVAR())
			 lRet := aSQL[1][1] == xValor
		EndIf
	EndIF

Case cCampo == 'NV4_CMOED'
	If IsInCallStack('JURA202')
		lRet := .F.
	Else
		aSQL := JurSQL(cSQL, {"MOEDA", "MOEDA_TAXA"})

		If Empty( aSQL ) //.And. Empty(aSQL[1][2])
			lRet := .T.

		ElseIf !Empty(aSQL[1][2])
			 xValor := &(READVAR())
			 lRet := aSQL[1][2] == xValor
		EndIf

	EndIf
EndCase


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027IdiTB
Retorna o texto sugerido para a desrição do tabelado conforme o idioma do contrato

@Param  cCampo  O campo a ser retornado

@author Jacques Alves Xavier
@since 18/02/2010
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA027IdiTB(cCampo, cpCliente, cpLoja, cpCaso, cpTpSrv)
local cTexto    := ""
local cIdioma   := ""
local cCliente  := ""
local cCaso     := ""
local cLoja     := ""
local cCodTB    := ""
Local cQuery    := ""
Local cResQRY   := GetNextAlias()
Local aArea     := GetArea()

Default cpCliente := "NV4_CCLIEN"
Default cpLoja    := "NV4_CLOJA"
Default cpCaso    := "NV4_CCASO"
Default cpTpSrv   := "NV4_CTPSRV"

cCliente := FwFldGet(cpCliente)
cLoja    := FwFldGet(cpLoja)
cCaso    := FwFldGet(cpCaso)
cCodTB   := FwFldGet(cpTpSrv)

cIdioma :=  JurGetDados ("NVE",1,xFilial("NVE")+cCliente+cLoja+cCaso, 'NVE_CIDIO')

If !EMPTY(cIdioma)
	cQuery := " SELECT R_E_C_N_O_ NR3RECNO" + CRLF
	cQuery +=   " FROM " + RetSqlName("NR3") + " NR3 " + CRLF
	cQuery +=  " WHERE NR3.NR3_FILIAL = '"+xFilial("NTR")+"'" + CRLF
	cQuery +=    " AND NR3.NR3_CITABE =  '"+cCodTB+"'" + CRLF
	cQuery +=    " AND NR3.NR3_CIDIOM = '"+cIdioma+"'" + CRLF
	cQuery +=    " AND NR3.D_E_L_E_T_ = ' ' " + CRLF

	cQuery := ChangeQuery(cQuery)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)

	If (cResQRY)->NR3RECNO > 0
		NR3->( dbGoTo( (cResQRY)->NR3RECNO ) )
		Do Case
		Case cCampo == "NV4_DTPSRV" .Or. cCampo == "NWM_DESCRI"
			cTexto := NR3->NR3_DESCHO
		OtherWise
			cTexto := NR3->NR3_NARRAP
		End Case
	EndIf

	(cResQRY)->( dbCloseArea() )

EndIf

RestArea( aArea )

Return AllTrim(cTexto)


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027DESCS
Função para retornar a descrição dos campos:
Descricao Tipo Servico
Descricao do Lancamento
Melhoria de performace na abertura da tela de operaçoes de pré-fatura.


@param 	cCampo	"NV4_DTPSRV" ou "NV4_DESCRI"

@Return cRet	 	Retorna a descrição com base no idioma do caso do Lançamento Tabelado

@author Luciano Pereira dos Santos
@since 18/02/2010
@version 2.0
/*/
//-------------------------------------------------------------------
Function JA027DESCS(cCampo)
Local aArea     := GetArea()
Local cRet      := ""
Local cIdio     := ""
Local oModel    := Nil
Local oModelNX1 := Nil
Local cChav      := ""

If  NX1->(ColumnPos("NX1_CIDIO")) > 0 //Proteção 12.1.19
	Do Case
	Case cCampo == "NV4_DGRUPO"
		If !Empty(NV4->NV4_CGRUPO)
			cRet := POSICIONE('ACY', 1,XFILIAL('ACY')+NV4->NV4_CGRUPO,'ACY_DESCRI')
		EndIf

	Case cCampo == "NV4_DCLIEN"
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cRet      := oModelNX1:GetValue('NX1_DCLIEN')
		Else
			cRet := POSICIONE('SA1',1,xFilial('SA1')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA,'A1_NOME' )
		EndIf

	Case cCampo == "NV4_DCASO"
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cRet      := oModelNX1:GetValue('NX1_DCASO')
		Else
			cRet := POSICIONE('NVE',1,xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO,'NVE_TITULO')
		EndIF

	Case cCampo == 'NV4_DTPSRV'
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cIdio     := oModelNX1:GetValue('NX1_CIDIO')
		Else
			cIdio := POSICIONE('NVE',1,xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO,'NVE_CIDIO')
		EndIf
		If !Empty(cIdio)
			cRet  := POSICIONE('NR3',2,xFilial('NR3')+NV4->NV4_CTPSRV + cIdio ,'NR3_DESCHO')
		EndIf

	Case cCampo == 'NV4_DESCRI'
		oModel    := FWModelActive()
		If oModel != Nil .And. oModel:GetId() == "JURA202"
			oModelNX1 := oModel:GetModel('NX1DETAIL')
			cIdio     := oModelNX1:GetValue('NX1_CIDIO')
			Else
				cIdio := POSICIONE('NVE',1,xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO,'NVE_CIDIO')
			EndIF

		If !Empty(cIdio)
			cRet  := POSICIONE('NR3',2,xFilial('NR3')+NV4->NV4_CTPSRV + cIdio ,'NR3_NARRAP')
		EndIf

	Case cCampo == 'NWM_DTPSRV'
		cRet := POSICIONE('NRD',1,XFilial('NRD')+NWM->NWM_CTPSRV,'NRD_DESCH')

	EndCase

Else //12.1.17
	Do Case
	Case IsInCallStack('JURA027') .or. IsInCallStack('JURA202')
		NVE->(DbSetOrder(1))
		If NVE->(DbSeek(xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO))
			cChav := xFilial('NR3') + NV4->NV4_CTPSRV + NVE->NVE_CIDIO
		EndIf

		NR3->(DbSetOrder(2))
		If NR3->(DbSeek(cChav))

			Do Case
			Case cCampo == 'NV4_DTPSRV'
				cRet := NR3->NR3_DESCHO
			Case cCampo == "NWM_DTPSRV"
				cRet := NR3->NR3_DESCHO
			Case cCampo == 'NV4_DESCRI'
				cRet := NR3->NR3_NARRAP
			Otherwise
				cRet := ""
			EndCase

		Else
			cRet := ""
		EndIF

	Case IsInCallStack('JURA109')
		If AllTrim(cCampo) == "NWM_DTPSRV"
			NRD->(DbSetOrder(1))
			If NRD->(DbSeek(XFilial('NRD')+NWM->NWM_CTPSRV))
				cRet := NRD->NRD_DESCH
			EndIf
		ElseIf AllTrim(cCampo) == "NV4_DTPSRV"
			NVE->(DbSetOrder(1))
			If NVE->(DbSeek(xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO))
				cChav := xFilial('NR3') + NV4->NV4_CTPSRV + NVE->NVE_CIDIO
			EndIf

			NR3->(DbSetOrder(2))
			If NR3->(DbSeek(cChav))
				cRet := NR3->NR3_DESCHO
			Else
				cRet := ""
			EndIF
		EndIf

	EndCase
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNTS
Verifica se o valor do campo de tabelado é válido quando o mesmo o
digita no campo

@Return lRet	 	.T./.F. As informações são válidas ou não

@sample

@author Jacques Alves Xavier
@since 19/02/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNTS()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNTS := NTS->(GetArea())
Local cResQRY  := GetNextAlias()
Local cQuery   := ''
Local aArrRet  := {}

aArrRet := FBusSrv(FWFldGet('NV4_CCLIEN'), FWFldGet('NV4_CLOJA'), FWFldGet('NV4_CCASO'), Left(DToS(FWFldGet('NV4_DTLANC')), 6))

cQuery := "SELECT NTS.NTS_CSERV " + CRLF
cQuery +=  " FROM " + RetSqlName("NTS") +" NTS " + CRLF
cQuery += " WHERE D_E_L_E_T_ = ' ' " + CRLF
cQuery +=   " AND NTS.NTS_FILIAL = '" + xFilial("NTS") + "'" + CRLF
cQuery +=   " AND NTS_CHIST = '" + aArrRet[1] + "'" + CRLF

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery), cResQRY,.T.,.T.)


While !(cResQRY)->(EOF())
	If (cResQRY)->NTS_CSERV == FWFldGet('NV4_CTPSRV')
		lRet := .T.
		Exit
	EndIf
	(cResQRY)->( dbSkip() )
EndDo

If !lRet
	JurMsgErro(STR0027) // Não é permitido vincular este código de Serviço Tabelado para este Cliente/Loja/Caso
EndIf

(cResQRY)->( dbcloseArea() )
RestArea(aAreaNTS)
RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA027VERPRE
Rotina para validar se exite pré-fatura para o Lançamento Tabelado

@author Jacques Alves Xavier
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027VERPRE(cPreFat, oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local cPartLog := JurUsuario(__CUSERID)
Local dDtConc  := CToD( '  /  /  ' )
Local cStruct  := ""
Local lCobra   := .T.
Local lConclui := .T.
Local cCodTab  := ""

If oModel:GetId() == 'JURA202'
	cStruct := 'NV4DETAIL'
Else
	cStruct := 'NV4MASTER'
EndIF

If !Empty(cPartLog)
	cCodTab  := oModel:GetValue(cStruct, 'NV4_COD')
	lCobra   := oModel:GetValue(cStruct, 'NV4_COBRAR') == "1"
	lConclui := oModel:GetValue(cStruct, 'NV4_CONC') == "1"
	If !Empty(cPreFat)
		If (JurGetDados("NUR",1,xFilial("NUR")+cPartLog,"NUR_LCPRE") == '1')

			If NX0->(dbSeek(xFilial('NX0') + cPreFat))
				If NX0->NX0_SITUAC $ '2|3|D|E' //Pré-Fatura alterável
					dDtConc := oModel:GetValue(cStruct, 'NV4_DTCONC')

					If !(dDtConc >= NX0->NX0_DINITB .and. dDtConc <= NX0->NX0_DFIMTB) .or. !lCobra //fora do período da pré-fatura ou não cobrável, remove o lançamento
						If (lRet := oModel:LoadValue(cStruct, 'NV4_CPREFT', ''))

							JACanVinc('LT', cPreFat, cCodTab, .T.)

							If JurLancPre( cPreFat ) <= 1  // Verifica se era o último lançamento da pré para cancelar
								If JA202CANPF( cPreFat )
									J202HIST('5', cPreFat, cPartLog)	//Insere o Histórico na pré-fatura
									If oModel:GetId() != 'JURA202' .and. !IsInCallStack("JURA142")
										ApMsgInfo(I18N(STR0064, {cPreFat}))
									Else
										AutoGrLog(I18N(STR0064+CRLF, {cPreFat}))  //# "A pré-fatura #1 foi cancelada por não conter mais lançamentos."
									EndIf
								EndIf
							EndIf
						EndIf
					EndIf

				ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
					lRet := .F.
					JurMsgErro(STR0056, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui minuta!"
				ElseIf NX0->NX0_SITUAC == '4' //'Definitivo'
					lRet := .F.
					JurMsgErro(STR0057, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"
				ElseIf NX0->NX0_SITUAC $ 'C|F' .And. Iif(FindFunction("JurIsRest"), !JurIsRest(), .T.) // Em Revisão ou Aguardando Sincronização - permitir o ajuste quando partir do REST
					lRet := .F.
					JurMsgErro(STR0069, ,JMsgVerPre('1')) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				EndIf
			EndIf
		Else
			lRet := .F.
			JurMsgErro(STR0063, ,JMsgVerPre('2')) //"O participante não tem permissão para alterar Tabelado com Pré-faturas."
		EndIf
	Else
		If !lCobra .Or. !lConclui
			JACanVinc('LT', cPreFat, oModel:GetValue(cStruct, 'NV4_COD'), .T.)
		EndIf
	EndIf
Else
	lRet := .F.
	JurMsgErro(STR0062, ,JMsgVerPre('3')) //"O usuário logado não esta relacionado a nenhum participante."
EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027DTPS
Função para retornar a descrição do campo Descricao Tipo Servico na
consulta padrão
Uso Geral.

@Return cRet	 	Retorna a descrição com base no idioma do caso do Lançamento Tabelado

@author Juliana Iwayama Velho
@since 15/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027DTPS()
Local cRet     := ""
Local cIdio    := ""

cIdio := Posicione('NVE',1,xFilial('NVE')+NV4->NV4_CCLIEN+NV4->NV4_CLOJA+NV4->NV4_CCASO,'NVE_CIDIO')
cRet  := Posicione('NR3',2,xFilial('NR3')+NTS->NTS_CSERV +cIdio,'NR3_DESCHO')

Return cRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JA027CLEAR
Função para limpar os campos.
Uso Geral.

@Return lRet

@author André Godoi
@since 29/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027CLEAR(oModel)
Local lRet := .T.

oModel:ClearField('NV4MASTER', "NV4_CTPSRV")
oModel:ClearField('NV4MASTER', "NV4_DTPSRV")
oModel:ClearField('NV4MASTER', "NV4_QUANT")
oModel:ClearField('NV4MASTER', "NV4_CMOEH")
oModel:ClearField('NV4MASTER', "NV4_DMOEH")
oModel:ClearField('NV4MASTER', "NV4_VLHFAT")
oModel:ClearField('NV4MASTER', "NV4_VLHTAB")
oModel:ClearField('NV4MASTER', "NV4_CMOED")
oModel:ClearField('NV4MASTER', "NV4_DMOED")
oModel:ClearField('NV4MASTER', "NV4_VLDFAT")
oModel:ClearField('NV4MASTER', "NV4_VLDTAB")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J027DelPag
Exclusao do Contas a Pagar

#Return  lRetFun  .T. ou .F.

@author Daniel Magalhaes
@since 27/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027DelPag(cAlias,nRecno,nOpc,nOper)
Local aArea   := GetArea()
Local lRetFun := .T.
Local cMsgErr := ""
Local cE2Num  := ""
Local CFil    := xFilial("NV4")
Local aTitulo := {}
Local aCabSE2 := {}

Local mvNaturez := GetMV('MV_JNATUCP',,"")
Local mvCodFav  := GetMV('MV_JCODFAV',,"")
Local mvLojaFav := GetMV('MV_JLOJFAV',,"")
Local mvTipoPag := GetMV('MV_JTIPOCP',,"")

Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

Default nOper   := 5

If Empty(mvNaturez) .OR. Empty(mvCodFav) .OR. Empty(mvLojaFav) .OR. Empty(mvTipoPag)
	cMsgErr := STR0032 //'Os parâmetros para criação do compromisso a pagar não foram definidos corretamente'
	lRetFun := .F.
Endif

If lRetFun

	//Verifica se existe Contas a Pagar para este lancamento
	If J027VerPag(@aTitulo)

		// aTitulo[1] -> E2_PREFIXO
		// aTitulo[2] -> E2_NUM
		// aTitulo[3] -> E2_PARCELA
		// aTitulo[4] -> E2_TIPO
		// aTitulo[5] -> E2_NATUREZ
		// aTitulo[6] -> E2_FORNECE
		// aTitulo[7] -> E2_LOJA
		// aTitulo[8] -> lTitEmAberto

		If aTitulo[8] //Titulo em aberto
			//Ajusta a quantidade de digitos utilizada na numeracao do titulo
			cE2Num := StrZero( Val(NV4->NV4_COD), TamSX3("E2_NUM")[1] )

			//Alimenta o array para geracao do titulo a pagar
			AAdd(aCabSE2, {"E2_FILIAL"  , xFilial( "SE2" )                , Nil})
			AAdd(aCabSE2, {"E2_PREFIXO" , AVKey("NV4",       "E2_PREFIXO"), Nil})
			AAdd(aCabSE2, {"E2_NUM"     , AVKey(cE2Num,      "E2_NUM"    ), Nil})
			AAdd(aCabSE2, {"E2_PARCELA" , AVKey("1",         "E2_PARCELA"), Nil})
			AAdd(aCabSE2, {"E2_TIPO"    , AVKey(mvTipoPag,   "E2_TIPO"   ), Nil}) //tipo pagto - duplicata, pagamento, boleto
			AAdd(aCabSE2, {"E2_FORNECE" , AVKey(mvCodFav,    "E2_FORNECE"), Nil})
			AAdd(aCabSE2, {"E2_LOJA"    , AVKey(mvLojaFav,   "E2_LOJA"   ), Nil})

			MSExecAuto({|x,y,z| FINA050(x,y,z)}, aCabSE2, Nil, 5)

			If lMsErroAuto
				MostraErro()
				cMsgErr := STR0024 //"Erro de Execucao Automatica..."

				lRetFun := .F.
			Else
				If nOper == 5
					APMsgInfo(STR0034) //"Financeiro excluido com sucesso!"
				EndIf
			EndIf
		Else
			lRetFun := .F.
			Help(" ",1,"FA050BAIXA")
			cMsgErr := IIf(nOper == 4, STR0037, STR0038) //"Não foi possível efetuar a alteração no Financeiro!"###"Não foi possível excluir o título Financeiro!"
		EndIf
	EndIf
EndIf

If ! lRetFun
	APMsgStop(cMsgErr)
EndIf

RestArea( aArea )

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} J027VerPag
Verifica se existe o Contas a Pagar

#Return  lRetFun  .T. ou .F.

@author Daniel Magalhaes
@since 30/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027VerPag( aTitulo )
Local aArea        := GetArea()
Local lRetFun      := .T.
Local cChave       := ""
Local cE2Num       := ""
Local lTitEmAberto := .F.

Local mvNaturez := GetMV('MV_JNATUCP',,"")
Local mvCodFav  := GetMV('MV_JCODFAV',,"")
Local mvLojaFav := GetMV('MV_JLOJFAV',,"")
Local mvTipoPag := GetMV('MV_JTIPOCP',,"")

Default aTitulo := {}

If Empty(mvNaturez) .OR. Empty(mvCodFav) .OR. Empty(mvLojaFav) .OR. Empty(mvTipoPag)
	lRetFun := .F.
Endif

If lRetFun

	//Ajusta a quantidade de digitos utilizada na numeracao do titulo
	cE2Num := StrZero( Val(NV4->NV4_COD), TamSX3("E2_NUM")[1] )

	dbSelectArea( "SE2" )
	SE2->( dbSetOrder( 1 ) ) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

	//Define a chave de pesquisa na tabela de titulos a pagar (SE2)
	cChave := xFilial( "SE2" )
	cChave += AVKey("NV4",       "E2_PREFIXO")
	cChave += AVKey(cE2Num,      "E2_NUM"    )
	cChave += AVKey("1",         "E2_PARCELA")
	cChave += AVKey(mvTipoPag,   "E2_TIPO"   )
	cChave += AVKey(mvCodFav,    "E2_FORNECE")
	cChave += AVKey(mvLojaFav,   "E2_LOJA"   )

	//Verifica se existe Contas a Pagar para este lancamento
	If lRetFun := SE2->( dbSeek( cChave ) )

		lTitEmAberto := (Round(SE2->E2_SALDO,2)+Round(SE2->E2_SDACRES,2) == Round(SE2->E2_VALOR,2)+ Round(SE2->E2_ACRESC,2))

		aAdd( aTitulo, SE2->E2_PREFIXO )
		aAdd( aTitulo, SE2->E2_NUM     )
		aAdd( aTitulo, SE2->E2_PARCELA )
		aAdd( aTitulo, SE2->E2_TIPO    )
		aAdd( aTitulo, SE2->E2_NATUREZ )
		aAdd( aTitulo, SE2->E2_FORNECE )
		aAdd( aTitulo, SE2->E2_LOJA    )
		aAdd( aTitulo, lTitEmAberto    )

	EndIf
EndIf

RestArea( aArea )

Return lRetFun


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA027CM
Executa rotina ao comitar as alterações no Model

@author David G. Fernandes
@since 13/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA027CM(oModel)
Local lRet      := .T.
Local aCampos   := {}
Local oModelNV4 := oModel:Getmodel("NV4MASTER")
Local cCodLT    := oModelNV4:getvalue('NV4_COD')
Local cClient   := oModelNV4:getvalue('NV4_CCLIEN')
Local cLoja     := oModelNV4:getvalue('NV4_CLOJA')
Local cCaso     := oModelNV4:getvalue('NV4_CCASO')
Local cPrefat   := oModelNV4:getvalue('NV4_CPREFT')
Local lCobra    := (oModelNV4:getvalue('NV4_COBRAR') == '1' .And. oModelNV4:getvalue('NV4_CONC') == '1')

If oModel:GetOperation() != 5
	//Verifica se houve alteração no caso para ajustar ou excluir a pré-fatura / Ajusta o vínculo da conferência
	If cClient+cLoja+cCaso != NV4->(NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) .OR.;
	oModel:GetValue("NV4MASTER", "NV4_ACAOLD") == "1"
		JAALTCASO(cPrefat, "NV4MASTER" ,"NV4", cCodLT, cClient, cLoja, cCaso )
	EndIf

	//Limpar os campos de operação do Legal Desk
	JurClearLD(oModel, "NV4MASTER", "NV4")
EndIf

aAdd(aCampos,{NV4->NV4_CCLIEN, cClient})
aAdd(aCampos,{NV4->NV4_CLOJA,  cLoja})
aAdd(aCampos,{NV4->NV4_CCASO,  cCaso})
aAdd(aCampos,{NV4->NV4_DTLANC, oModelNV4:getvalue('NV4_DTLANC')})
aAdd(aCampos,{NV4->NV4_CPREFT, cPrefat})

JurShowPf('NV4', 'LT', oModel:GetOperation(), aCampos, ,lCobra, FWFldGet('NV4_COD')) //Informa se o LT esta sendo tirado/colocado em um caso que possui pré-fatura

If oModel:GetOperation() == 5 .And. !Empty(cPrefat)
	//Verifica se há outros lançamentos na pré-fatura para cancelá-la se necessário
	If (JurLancPre( cPrefat ) <= 1)
		JA202CANPF( cPrefat )
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA027SRVMOE
Executa rotina para o retorno/inserção da moeda e taxa

@param lGatilho - Se .T. Retorna o valor da volor da moeda/taxa
                     .F. (padrão) Insere o valor da moeda no moedel e retorna lógico se foi concluído com êxito

@author TOTVS
@since 10/01/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027SRVMOE(oModel, nTipo, lGatilho)
Local xRet := nil
Local cSQL := JA027SQL('1')
Local aSQL := {}
Local cVal := ""

Default  oModel := nil
Default lGatilho := .F.

aSQL := JurSQL(cSQL, {"MOEDA", "MOEDA_TAXA"})

If !Empty( aSQL ) .And. !Empty(aSQL[1][nTipo])
	cVal := aSQL[1][nTipo]

	Do Case
	Case !lGatilho .AND. nTipo == 1
		xRet := oModel:LoadValue('NV4MASTER','NV4_CMOEH', cVal)
		xRet := oModel:LoadValue('NV4MASTER','NV4_DMOEH', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue('NV4MASTER', 'NV4_CMOEH'), 'CTO_SIMB'), TamSX3('NV4_DMOEH')[1]))

	Case !lGatilho .AND. nTipo == 2
		xRet := oModel:LoadValue('NV4MASTER','NV4_CMOED', cVal)
		xRet := oModel:LoadValue('NV4MASTER','NV4_DMOED', Left(Posicione('CTO', 1, xFilial('CTO') + oModel:GetValue('NV4MASTER', 'NV4_CMOED'), 'CTO_SIMB'), TamSX3('NV4_DMOED')[1]))
	End Case

Else
	If(lGatilho)
		cVal := Iif(nTipo == 1, FwFldGet("NV4_CMOEH"), FwFldGet("NV4_CMOED"))
	Else
		xRet := .T.
	EndIf

EndIf

Iif(lGatilho,xRet := cVal,)

Return xRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA027SQL()
Retorna o Select

@Param cTipo: 1 - Retorna select para retornar as moedas do serviço tabelado

@author Jacques Alves Xavier
@since 20/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027SQL(cTipo)
Local cSQL   := ""

If cTipo == '1'
	cSQL += " SELECT NRE.NRE_MOEDA MOEDA, NS5.NS5_MOEDAT MOEDA_TAXA " + CRLF
	cSQL += "  FROM " + RetSqlName("NS5") +" NS5 " + CRLF
	cSQL += " INNER JOIN " + RetSqlName("NRE") +" NRE " + CRLF
	cSQL += "    ON NS5.NS5_CTAB = NRE.NRE_COD " + CRLF
	cSQL += "   AND NRE.NRE_FILIAL = '"+xFilial("NRE")+"' " + CRLF
	cSQL += "   AND NRE.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += " INNER JOIN " + RetSqlName("NVE") +" NVE " + CRLF
	cSQL += "    ON NRE.NRE_COD = NVE_CTABS " + CRLF
	cSQL += "   AND NVE.NVE_FILIAL = '"+xFilial("NVE")+"' " + CRLF
	cSQL += "   AND NVE.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += "   AND NVE.NVE_CCLIEN = '"+FwFldGet("NV4_CCLIEN")+"' " + CRLF
	cSQL += "   AND NVE.NVE_LCLIEN = '"+FwFldGet("NV4_CLOJA")+"' " + CRLF
	cSQL += "   AND NVE.NVE_NUMCAS = '"+FwFldGet("NV4_CCASO")+"' " + CRLF
	cSQL += " Where NS5.NS5_FILIAL = '"+xFilial("NS5")+"' " + CRLF
	cSQL += "   AND NS5.D_E_L_E_T_ = ' ' " + CRLF
	cSQL += "   AND NS5_CSERV = '"+FwFldGet("NV4_CTPSRV")+"'"
EndIf

Return cSQL

//-------------------------------------------------------------------
/*/ { Protheus.doc } J027CPW()
Rotina para validar o modo de edição do campo NV4_FINANC

@author Luciano Pereira dos Santos
@since 01/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027CPW()
Local lRet  := .T.
Local aArea := GetArea()

If !INCLUI
	lRet:= !(J027VerPag() .and. NV4->NV4_FINANC == '1')
EndIf

RestArea( aArea )
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027PaG()
Posição do contas a pagar para o Tabelado.

@author Luciano P. Santos
@since 12/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027PaG()
Local aArea      := GetArea()
Local aAreaSE2   := SE2->( GetArea() )
Local aCoors     := {}
Local aStruTit   := SE2->( dbStruct() )
Local cQuery     := ''
Local nI         := 0
Local cE2Num     := StrZero( Val(NV4->NV4_COD), TamSX3("E2_NUM")[1] )
Local aTabTmp    := {}
Local oTempTbCnt := Nil
Local aFields    := {}
Local aOrder     := {}
Local cTabTmp    := ''
Local aCampCnt   := {}
Local cCamposQry := ''
Local oDlg      := Nil
Local oBrowse   := Nil
Local oColumn   := Nil
Local cSX3Tmp   := GetNextAlias()

// Cria temporário do SX3
OpenSxs(,,,, cEmpAnt, cSX3Tmp, "SX3", , .F.)

//
// Obtem os campos da SE2
//
SE2->( dbSetOrder( 1 ) )  //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

If Select(cSX3Tmp) > 0 
	(cSX3Tmp)->( dbSetOrder( 2 ) )
	For nI := 1 To Len( aStruTit )
		If (cSX3Tmp)->( dbSeek( aStruTit[nI][1] ) ) ;
				.AND. ( (cSX3Tmp)->X3_CAMPO $ 'E2_FILIAL |E2_SALDO  ' ;
				.OR. ( (cSX3Tmp)->X3_BROWSE == 'S' .AND.  X3USO( (cSX3Tmp)->X3_USADO) .AND. (cSX3Tmp)->X3_CONTEXT != 'V' ) ) ;
				.AND. cNivel >= (cSX3Tmp)->X3_NIVEL
			aAdd( aCampCnt, aStruTit[nI][1] )
		EndIf
	Next
EndIf

//
// Obtem os titulos do contas a pagar do tabelado
//
For nI := 1 To Len(aCampCnt)
	cCamposQry += Iif(!Empty(cCamposQry), ", "+aCampCnt[nI], aCampCnt[nI] )
Next nI

cQuery := "SELECT "+ cCamposQry
cQuery += " FROM " + RetSqlName( "SE2" ) + " SE2 "
cQuery += " WHERE SE2.E2_FILIAL  = '" + xFilial( 'SE2' ) + "' "
cQuery +=   " AND SE2.E2_PREFIXO = 'NV4' "
cQuery +=   " AND SE2.E2_NUM     = '" + cE2Num + "' "
cQuery +=   " AND SE2.E2_PARCELA = '1' "
cQuery +=   " AND SE2.E2_TIPO    = 'DP ' "
cQuery +=   " AND SE2.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY " +  SQLOrder( SE2->( IndexKey( 1 ) ) )

//
// Cria tabela temporária
//
aTabTmp  := JurCriaTmp(GetNextAlias(),cQuery,"SE2", , ,{'E2_SALDO  '})

oTempTbCnt := aTabTmp[1]
aFields    := aTabTmp[2]
aOrder     := aTabTmp[3]
cTabTmp    := oTempTbCnt:GetAlias()

If !(cTabTmp)->(EOF())
	//
	// Montagem da tela de exibição
	//

	aCoors := FWGetDialogSize( oMainWnd )

	Define MsDialog oDlg Title STR0045 FROM aCoors[1], aCoors[2] To aCoors[3], aCoors[4] STYLE nOR( WS_VISIBLE, WS_POPUP ) Pixel //"Titulo CP Tabelado"
	Define FWFormBrowse oBrowse DATA TABLE ALIAS cTabTmp DESCRIPTION STR0045 + ' - ' + NV4->NV4_COD SEEK ORDER aOrder  Of oDlg //"Titulo CP Tabelado"

	oBrowse:SetAlias( cTabTmp )
	oBrowse:SetTemporary(.T.)
	oBrowse:SetDBFFilter(.T.)
	oBrowse:SetUseFilter()
	oBrowse:SetFieldFilter(aFields)

	//-------------------------------------------------------------------
	// Adiciona legenda
	//-------------------------------------------------------------------
	ADD LEGEND DATA 'E2_SALDO == 0'        COLOR 'RED'   TITLE STR0046 Of oBrowse //"Titulo Baixado"
	ADD LEGEND DATA 'E2_SALDO <> E2_VALOR' COLOR 'BLUE'  TITLE STR0047 Of oBrowse //"Baixado Parcialmente"
	ADD LEGEND DATA 'E2_SALDO == E2_VALOR' COLOR 'GREEN' TITLE STR0048 Of oBrowse //"Titulo em Aberto"

	//-------------------------------------------------------------------
	// Adiciona colunas
	//-------------------------------------------------------------------
	For nI := 1 To Len( aFields )
		ADD COLUMN oColumn DATA &('{|| ' + aFields[nI][1] + '}') Title aFields[nI][2]  PICTURE aFields[nI][6] Of oBrowse
	Next nI

	//-------------------------------------------------------------------
	// Adiciona os botoes do Browse
	//-------------------------------------------------------------------
	ADD Button oBtVisual Title STR0050 Action "JA027VSE2( '" + cTabTmp + "' ) " OPERATION MODEL_OPERATION_VIEW   Of oBrowse //"Visualizar"
	ADD Button oBtLegend Title STR0051 Action "J027LegPag()" OPERATION MODEL_OPERATION_VIEW   Of oBrowse //"Legenda"

	//-------------------------------------------------------------------
	// Ativação do Browse
	//-------------------------------------------------------------------
	Activate FWFORmBrowse oBrowse

	//-------------------------------------------------------------------
	// Ativação do janela
	//-------------------------------------------------------------------
	Activate MsDialog oDlg Centered

Else
	APMsgStop(STR0054)	//"Titulo não encontrado para visualização!"
EndIf

oTempTbCnt:Delete()

RestArea( aAreaSE2 )
RestArea( aArea    )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA027VSE2()
Visualizacao do contas a pagar tabelado.

@author Luciano P. Santos
@since 12/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------

Function JA027VSE2( TSE2 )
Local aArea    := GetArea()
Local aAreaSE2 := SE2->( GetArea() )

Private cCadastro := STR0045 //"Contas a Pagar - Lanc. Tabelado"

SE2->( dbSetOrder( 1 ) )

If SE2->( dbSeek( ( TSE2 )->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA ) ) )
	SE2->( AxVisual( "SE2", Recno() , 2 ) )
Else
	JurMsgErro( STR0054 ) //"Titulo não encontrado para visualização."
EndIf

RestArea( aAreaSE2 )
RestArea( aArea )

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} J204LegTit
Exibe a legenda da tela de Titulos da Fatura

@param 	Nil

@Return Nil

@author Luciano P. Santos
@since 12/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027LegPag(cCadastro)
Local aCores      := {}
Default cCadastro := STR0045 //"Contas a Pagar - Lanc. Tabelado"

aAdd( aCores, { "BR_VERMELHO" , STR0046 } )  // "Titulo Baixado"
aAdd( aCores, { "BR_AZUL"     , STR0047 } ) // "Baixado Parcialmente"
aAdd( aCores, { "BR_VERDE"    , STR0048 } ) // "Titulo em Aberto"

BrwLegenda( cCadastro, OemToAnsi(STR0049), aCores ) // "Status"

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} getSeek
Função para trazer a descrição dos campos de pesquisa da SE2

@author Luciano P. Santos
@since 12/06/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function getSeekSE2()
Local aSeek    := {}
Local aPesqIdx := {}
Local aPesqOrd := {}
Local nI

AxPesqOrd ("SE2", @aPesqIdx,,.t.,@aPesqOrd)
For nI:= 1 to 1
	If aPesqIdx[nI][2]
		aAdd( aSeek, { aPesqOrd[nI], {},aPesqIdx[nI][1],.T.})
	Endif
Next

Return aSeek

//-------------------------------------------------------------------
/*/{Protheus.doc} JCall142()
Função chamar a rotina JURA142 sem carregar as configurações de botão do XNU.

@author Jacques Alves Xavier
@since 02/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JCall142()
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA027 inserida no XNU.
AcBrowse := Replicate("x",10)
SetFunName( 'JURA142' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA142

JURA142()

SetFunName( cFunName )
AcBrowse := cAceAnt

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} J27CasNam
Gatilho preencher o campo Nome cliente

@author Rafael Rezende Costa
@since 14/06/13
@version 1.1
/*/
//-------------------------------------------------------------------
Function J27CasNam()
Local cRet     := ""
Local oModel   := FWModelActive()
Local aArea    := GetArea()
Local cClien   := oModel:GetValue("NV4MASTER", "NV4_CCLIEN")
Local cLoja    := oModel:GetValue("NV4MASTER", "NV4_CLOJA")

If !Empty(cClien) .and. !Empty(cLoja)
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	If ( SA1->(dbSeek(xFilial("SA1") + cClien + cLoja )) )
		cRet := SA1->A1_NOME
	EndIf

EndIf

RestArea(aArea)

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc}  JA027Recalc()
Função que levanta os dados necessários para que ao alterar o caso do
Lançamento Tabelado, os valores sejam recalculados (função FVlrSrv).

@author Cristina Cintra
@since 10/09/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027Recalc()
Local oModel     := FWModelActive()
Local aArea      := GetArea()
Local aAreaNU1   := NU1->(GetArea())
Local aAreaNUU   := NUU->(GetArea())
Local cCodTab    := ""  //Código do lançamento tabelado
Local cTpServ    := ""  //Código do tipo de serviço do lançamento tabelado
Local cTabNovo   := ""  //Código da Tabela de Serviços do novo caso
Local cCodHist   := ""  //Código do histórico da nova Tabela de Serviços
Local cAnoMes    := ""  //Ano-Mês do lançamento
Local cMdTabNovo := ""  //Moeda da Tabela de Serviços do novo caso
Local cCliNovo   := ""  //Cliente novo
Local cLojNovo   := ""  //Loja nova
Local cCasoNovo  := ""  //Caso novo
Local cTabLanc   := ""  //Código da Tabela de Serviços do caso do lançamento (original)
Local cCliLanc   := ""  //Cliente do lançamento (original)
Local cLojLanc   := ""  //Loja do lançamento (original)
Local cCasoLanc  := ""  //Caso do lançamento (original)
Local cMdTabLanc := ""  //Moeda da Tabela de Serviços do lançamento (original)
Local nVHonTab   := 0
Local nVHonFat   := 0
Local nVTaxTab   := 0
Local nVTaxFat   := 0
Local lRecHonFat := .T.
Local lRecTaxFat := .T.
Local lRet       := .T.

cCodTab   := oModel:GetValue("NV4MASTER","NV4_COD")
cTpServ   := oModel:GetValue("NV4MASTER","NV4_CTPSRV")

cCliNovo  := oModel:GetValue("NV4MASTER","NV4_CCLIEN")
cLojNovo  := oModel:GetValue("NV4MASTER","NV4_CLOJA")
cCasoNovo := oModel:GetValue("NV4MASTER","NV4_CCASO")

cCliLanc  := Posicione("NV4",1,xFilial("NV4")+cCodTab,"NV4_CCLIEN")
cLojLanc  := Posicione("NV4",1,xFilial("NV4")+cCodTab,"NV4_CLOJA")
cCasoLanc := Posicione("NV4",1,xFilial("NV4")+cCodTab,"NV4_CCASO")

If oModel:IsFieldUpdated('NV4MASTER','NV4_CCASO') .And. (Alltrim(cCliNovo+cLojNovo+cCasoNovo) <> Alltrim(cCliLanc+cLojLanc+cCasoLanc))

	cAnoMes := oModel:GetValue("NV4MASTER","NV4_ANOMES")

	//Verificação da Tabela de Serviços do novo caso
	NUU->(dbGoTop())
	NUU->(dbSetOrder(1))
	If !Empty(cAnoMes) .And. NUU->(dbSeek(xFilial('NUU') + cCliNovo + cLojNovo + cCasoNovo))
		While !NUU->(Eof()) .And. NUU->(NUU_FILIAL + NUU_CCLIEN + NUU_CLOJA + NUU_CCASO) ==  xFilial('NUU') + cCliNovo + cLojNovo + cCasoNovo
			If cAnoMes >= NUU->NUU_AMINI .And. (cAnoMes <= NUU->NUU_AMFIM .OR. Empty(NUU->NUU_AMFIM))
				cTabNovo := NUU->NUU_CTABS
				Exit
			EndIf
			NUU->(dbSkip())
		End
	EndIf

	//Verificação da Tabela de Serviços do caso do lançamento (original)
	NUU->(dbGoTop())
	NUU->(dbSetOrder(1))
	If !Empty(cAnoMes) .And. NUU->(dbSeek(xFilial('NUU') + cCliLanc + cLojLanc + cCasoLanc))
		While !NUU->(Eof()) .And. NUU->(NUU_FILIAL + NUU_CCLIEN + NUU_CLOJA + NUU_CCASO) ==  xFilial('NUU') + cCliLanc + cLojLanc + cCasoLanc
			If cAnoMes >= NUU->NUU_AMINI .And. (cAnoMes <= NUU->NUU_AMFIM .OR. Empty(NUU->NUU_AMFIM))
				cTabLanc := NUU->NUU_CTABS
				Exit
			EndIf
			NUU->(dbSkip())
		End
	EndIf

	//Quando houver alteração para caso sem Tabela de Serviços os campos NV4_VLHTAB e NV4_VLDTAB serão zerados
	If Empty(cTabNovo)
		lRet := oModel:SetValue("NV4MASTER","NV4_VLHTAB", 0)
		If lRet
			lRet := oModel:SetValue("NV4MASTER","NV4_VLDTAB", 0)
		EndIf
	EndIf

	//Quando houver alteração para caso com Tabela de Serviços diferente da que estava no lançamento será verificada a moeda de cada tabela
	If lRet .And. !Empty(cTabNovo) .And. (Alltrim(cTabNovo) <> Alltrim(cTabLanc))
		//Verificação da moeda Tabela de Serviços do caso do lançamento (original)
		NU1->(dbGoTop())
		NU1->(dbSetOrder(1))
		NU1->(dbSeek(xFilial('NU1') + cTabLanc))
		While !NU1->(Eof()) .And. NU1->(NU1_FILIAL + NU1_CTAB) == xFilial('NUU') + cTabLanc
			If cAnoMes >= NU1->NU1_AMINI .And. (cAnoMes <= NU1->NU1_AMFIM .Or. Empty(NU1->NU1_AMFIM))
				cMdTabLanc := NU1->NU1_CMOEDA
				Exit
			EndIf
			NU1->(dbSkip())
		EndDo

		//Verificação da moeda Tabela de Serviços do caso novo
		NU1->(dbGoTop())
		NU1->(dbSetOrder(1))
		NU1->(dbSeek(xFilial('NU1') + cTabNovo))
		While !NU1->(Eof()) .And. NU1->(NU1_FILIAL + NU1_CTAB) == xFilial('NUU') + cTabNovo
			If cAnoMes >= NU1->NU1_AMINI .And. (cAnoMes <= NU1->NU1_AMFIM .Or. Empty(NU1->NU1_AMFIM))
				cMdTabNovo := NU1->NU1_CMOEDA
				cCodHist   := NU1->NU1_COD
				Exit
			EndIf
			NU1->(dbSkip())
		EndDo

		nVHonTab := oModel:GetValue("NV4MASTER","NV4_VLHTAB")
		nVHonFat := oModel:GetValue("NV4MASTER","NV4_VLHFAT")
		nVTaxTab := oModel:GetValue("NV4MASTER","NV4_VLDTAB")
		nVTaxFat := oModel:GetValue("NV4MASTER","NV4_VLDFAT")

		If Alltrim(cMdTabLanc) == Alltrim(cMdTabNovo) .Or. Empty(cMdTabLanc)
			If nVHonTab <> nVHonFat //Só recalcular o valor faturado se ele estiver igual ao tabelado
				lRecHonFat := .F.
			EndIf
			If nVTaxTab <> nVTaxFat //Só recalcular a taxa faturada se ela estiver igual ao tabelado
				lRecTaxFat := .F.
			EndIf
			FVlrSrv(cCodHist,cTpServ,lRecHonFat,lRecTaxFat,cMdTabNovo) //Rotina de recálculo dos valores do lançamento tabelado
		Else
			FVlrSrv(cCodHist,cTpServ,lRecHonFat,lRecTaxFat,cMdTabNovo) //Rotina de recálculo dos valores do lançamento tabelado
		EndIf
	EndIf

EndIf

RestArea(aAreaNU1)
RestArea(aAreaNUU)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA027Gat
Gatilho da data de conclusão do tabelado

@author Cristina Cintra Santos
@since 05/02/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA027Gat()
Local aArea    := GetArea()
Local dRet     := CToD( '' )
Local lRet     := .T.
Local dDtDemis
Local dDtLanc

If M->NV4_CONC == '1'
	If !Empty(FWFLDGET("NV4_SIGLA"))
		lRet := (ExistCpo("RD0",FWFLDGET("NV4_SIGLA"),9,,,.F.).AND.JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_TPJUR')=="1")
		If lRet
			dDtDemis := JurGetDados('RD0',9,xFilial('RD0')+FWFLDGET("NV4_SIGLA"),'RD0_DTADEM')
			If !Empty(dDtDemis)

				dDtLanc := Date()

				If dDtDemis >= dDtLanc
					lRet := .T.
					dRet := Date()
				Else
					APMsgInfo(STR0065) //"Não foi possível sugerir a Data de Conclusão, pois o participante do lançamento encontra-se demitido."
					lRet := .F.
				EndIf
			Else
				dRet := Date()
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aArea )
Return dRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J027ClxCa()
Rotina para verificar se o cliente/loja pertece ao caso.
Utilizado para condição de gatilho

@Return - lRet  .T. quando o cliente PERTENCE ao caso informado OU
                .F. quando o cliente NÃO pertence ao caso informado

@author Bruno Ritter
@since 26/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027ClxCa()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cClien    := ""
Local cLoja     := ""
Local cCaso     := ""
Local cIDNV4    := IIf( oModel:GetId() == 'JURA202', "NV4DETAIL", "NV4MASTER" )

cClien    := oModel:GetValue(cIDNV4, "NV4_CCLIEN")
cCaso     := oModel:GetValue(cIDNV4, "NV4_CCASO")
cLoja     := oModel:GetValue(cIDNV4, "NV4_CLOJA")

lRet := JurClxCa(cClien, cLoja, cCaso)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J027ClxGr()
Rotina para verificar se o cliente/loja pertence ao grupo.
Usado nos gatilhos de Grupo

@Return - lRet  .T. quando o cliente PERTENCE ao grupo informado OU
                .F. quando o cliente NÃO pertence ao grupo informado

@author Bruno Ritter
@since 04/01/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027ClxGr()
Local lRet     := .T.
Local oModel   := FwModelActive()
Local cClien   := ''
Local cLoja    := ''
Local cGrupo   := ''
Local cStruct  := ''

IF oModel:GetId() == 'JURA202'
	cStruct := 'NV4DETAIL'
Else
	cStruct := 'NV4MASTER'
EndIF

cGrupo  := oModel:GetValue(cStruct, 'NV4_CGRUPO')
cClien  := oModel:GetValue(cStruct, 'NV4_CCLIEN')
cLoja   := oModel:GetValue(cStruct, 'NV4_CLOJA')

	lRet := JurClxGr(cClien, cLoja, cGrupo)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J027QryTmp()
Rotina para gerar uma query da NV4 para gerar a tabela temporária na função JurCriaTmp

@author bruno.ritter
@since 31/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027QryTmp(cNvCampos)
Local cQry      := ""
Local cCampos   := JurCmpSelc("NV4")
Local aCamposJL := {}
Local cCamposJL := ''

	cCampos := StrTran(cCampos, "NV4_OK    ,")
	Aadd(aCamposJL,{"ACY.ACY_DESCRI" , "NV4_DGRUPO" })
	Aadd(aCamposJL,{"SA1.A1_NOME"    , "NV4_DCLIEN" })
	Aadd(aCamposJL,{"NVE.NVE_TITULO" , "NV4_DCASO"  })
	Aadd(aCamposJL,{"RD0.RD0_SIGLA"  , "NV4_SIGLA"  })
	Aadd(aCamposJL,{"RD0.RD0_NOME"   , "NV4_DPART"  })
	Aadd(aCamposJL,{"CTOH.CTO_SIMB"  , "NV4_DMOEH"  })
	Aadd(aCamposJL,{"CTOD.CTO_SIMB"  , "NV4_DMOED"  })
	Aadd(aCamposJL,{"NR3.NR3_DESCHO" , "NV4_DTPSRV" })

	cCamposJL := JurCaseJL(aCamposJL)

	cQry := "SELECT "+ cCampos + cCamposJL + CRLF
	cQry += " ' ' NV4_OK" + cNvCampos
	cQry +=     " FROM " +RetSqlName( 'NV4' )+ " NV4 " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'ACY' ) + " ACY " + CRLF
	cQry +=                                         " ON  ACY.ACY_GRPVEN = NV4.NV4_CGRUPO " + CRLF
	cQry +=                                         " AND ACY.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND ACY.ACY_FILIAL = '" + xFilial("ACY") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'SA1' ) + " SA1 " + CRLF
	cQry +=                                         " ON  SA1.A1_COD = NV4.NV4_CCLIEN " + CRLF
	cQry +=                                         " AND SA1.A1_LOJA = NV4.NV4_CLOJA " + CRLF
	cQry +=                                         " AND SA1.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND SA1.A1_FILIAL = '" + xFilial("SA1") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NVE' ) + " NVE " + CRLF
	cQry +=                                         " ON  NVE.NVE_CCLIEN = NV4.NV4_CCLIEN " + CRLF
	cQry +=                                         " AND NVE.NVE_LCLIEN = NV4.NV4_CLOJA " + CRLF
	cQry +=                                         " AND NVE.NVE_NUMCAS = NV4.NV4_CCASO " + CRLF
	cQry +=                                         " AND NVE.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NVE.NVE_FILIAL = '" + xFilial("NVE") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'RD0' ) + " RD0 " + CRLF
	cQry +=                                         " ON  RD0.RD0_CODIGO = NV4.NV4_CPART " + CRLF
	cQry +=                                         " AND RD0.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND RD0.RD0_FILIAL = '" + xFilial("RD0") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'CTO' ) + " CTOH" + CRLF
	cQry +=                                         " ON  CTOH.CTO_MOEDA = NV4.NV4_CMOEH " + CRLF
	cQry +=                                         " AND CTOH.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND CTOH.CTO_FILIAL = '" + xFilial("CTO") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'CTO' ) + " CTOD" + CRLF
	cQry +=                                         " ON  CTOD.CTO_MOEDA = NV4.NV4_CMOED " + CRLF
	cQry +=                                         " AND CTOD.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND CTOD.CTO_FILIAL = '" + xFilial("CTO") + "' " + CRLF
	cQry += " LEFT JOIN "+ RetSqlName( 'NR3' ) + " NR3 " + CRLF
	cQry +=                                         " ON  NR3.NR3_CITABE = NV4.NV4_CTPSRV " + CRLF
	cQry +=                                         " AND NR3.NR3_CIDIOM = NVE.NVE_CIDIO " + CRLF
	cQry +=                                         " AND NR3.D_E_L_E_T_ = ' ' " + CRLF
	cQry +=                                         " AND NR3.NR3_FILIAL = '" + xFilial("NR3") + "' " + CRLF

Return cQry

//-------------------------------------------------------------------
/*/{Protheus.doc} J027DscCaso
Gatilho da descrição do caso, quando o usuário informa o numero do caso.

@author Julio de Paula Paz
@since 22/09/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J027DscCaso()
Local cRet     := ""
Local oModel   := FwModelActive()
Local aArea    := GetArea()
Local aAreNVE  := NVE->(GetArea())
Local cClien   := ''
Local cLoja    := ''
Local cCaso    := ''
Local cDescCaso := ""
Local cStruct   := ''

Begin Sequence
	If oModel:GetId() == 'JURA202'
		cStruct := 'NV4DETAIL'
	Else
		cStruct := 'NV4MASTER'
	EndIf

	cClien  := oModel:GetValue(cStruct, 'NV4_CCLIEN')
	cLoja   := oModel:GetValue(cStruct, 'NV4_CLOJA')
	cCaso   := oModel:GetValue(cStruct, 'NV4_CCASO')

	cDescCaso := Posicione('NVE', 1, xFilial('NVE') + oModel:GetValue(cStruct, 'NV4_CCLIEN') + oModel:GetValue(cStruct, 'NV4_CLOJA') + cCaso, 'NVE_TITULO')
	cDescCaso := AllTrim(cDescCaso)
	cRet := cDescCaso

End Sequence

RestArea(aAreNVE)
RestArea(aArea)

Return cRet
#INCLUDE "JURA049.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDef.ch"

Static lJ170GRAVA   := FindFunction("J170GRAVA") //Proteção em caso de atualização deste fonte sem os demais da integração com Legal Desk

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA049
Despesas

@author Rodrigo Antonio Godinho da Silva
@since 24/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA049()
Private oBrowse

If !J049LastUP()
	Return
EndIf

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0009 )
oBrowse:SetAlias( "NVY" )
oBrowse:SetLocate()
oBrowse:SetMenuDef( 'JURA049' )
//JurSetBSize( oBrowse, '50,50,50' )
JurSetLeg( oBrowse, "NVY"  )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Rodrigo Antonio Godinho da Silva
@since 24/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001	, "PesqBrw"        , 0, 1, 0, .T. } ) //pesquisar
aAdd( aRotina, { STR0002	, "VIEWDEF.JURA049", 0, 2, 0, NIL } ) //incluir
aAdd( aRotina, { STR0003	, "VIEWDEF.JURA049", 0, 3, 0, NIL } )
aAdd( aRotina, { STR0004	, "VIEWDEF.JURA049", 0, 4, 0, NIL } )
aAdd( aRotina, { STR0005	, "VIEWDEF.JURA049", 0, 5, 0, NIL } )
aAdd( aRotina, { STR0006	, "JURA049Agr", 0, 5, 0, NIL } )
//aAdd( aRotina, { STR0007	, "JURA049Nco", 0, 5, 0, NIL } )
//aAdd( aRotina, { STR0008	, "JURA049Cob", 0, 5, 0, NIL } )
//aAdd( aRotina, { STR0045	, "JURA049TLt", 0, 5, 0, NIL } )
aAdd( aRotina, { STR0045	, "JCall143", 0, 5, 0, NIL } )

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Despesas

@author Rodrigo Antonio Godinho da Silva
@since 24/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA049" )
Local oStruct    := FWFormStruct( 2, "NVY" )
Local oStructNVZ := FWFormStruct( 2, "NVZ" )

Local lIntegracao  := (SuperGetMV("MV_JFSINC",.F.,'2') == '1') //Sincronização com o Legal Desk.
Local lIntRevis    := lIntegracao .And. (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk

// Remove os campos da tela
oStruct:RemoveField("NVY_TKRET")
oStruct:RemoveField("NVY_CPART")
If !lIntRevis .And. NVY->( FieldPos( "NVY_ACAOLD" )) > 0
	oStruct:RemoveField("NVY_ACAOLD")
	oStruct:RemoveField("NVY_CCLILD")
	oStruct:RemoveField("NVY_CLJLD")
	oStruct:RemoveField("NVY_CCSLD")
	oStruct:RemoveField("NVY_PARTLD")
	oStruct:RemoveField("NVY_CMOTWO")
	oStruct:RemoveField("NVY_OBSWO")
	oStruct:RemoveField("NVY_CDWOLD")
EndIf

JurSetAgrp( "NVY",, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA049_VIEW" , oStruct    , "NVYMASTER"  )
oView:AddGrid(  "JURA049_NVZ"  , oStructNVZ , "NVZDETAIL"  )

oView:createHorizontalBox("FORMFIELD", 60)
oView:CreateHorizontalBox("FORMFOLDER", 40 )

oView:CreateFolder('FOLDER_01',"FORMFOLDER")

oView:AddSheet('FOLDER_01','ABA_NVZ', STR0044) // Despesa de Faturamento

oView:CreateHorizontalBox("FORMFOLDER_NVZ",100,,,'FOLDER_01','ABA_NVZ')

oView:SetOwnerView( "JURA049_VIEW","FORMFIELD" )
oView:SetOwnerView( "JURA049_NVZ" , "FORMFOLDER_NVZ" )

oView:SetDescription( STR0009 )
oView:SetViewCanActivate({|oView|JA049CANA(oView)})
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Despesas

@author Rodrigo Antonio Godinho da Silva
@since 24/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NVY" )
Local oStructNVZ := FWFormStruct( 1, "NVZ" )
Local bBlock049W := FwBuildFeature( STRUCT_FEATURE_WHEN, 'JA049WHEN()' )
Local bBlockTrue:= FwBuildFeature( STRUCT_FEATURE_WHEN , ".T." )
Local bBlockCaso:= FwBuildFeature( STRUCT_FEATURE_WHEN , "JA49VLCLI() .AND. JA049WHEN()" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA049", /*Pre-Validacao*/, {|x|JA049OK(x)}/*Pos-Validacao*/, {|oM| JA049CM(oM)} /*Commit*/,/*Cancel*/)

oModel:AddFields( "NVYMASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid( "NVZDETAIL" , "NVYMASTER" /*cOwner*/, oStructNVZ ,  /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:SetDescription(STR0009)
oModel:GetModel( "NVYMASTER" ):SetDescription( STR0010 )


oStruct:SetProperty( '*', MODEL_FIELD_WHEN, bBlock049W )
oStruct:SetProperty( 'NVY_DESCRI', MODEL_FIELD_WHEN, bBlockTrue )
oStruct:SetProperty( 'NVY_CCASO', MODEL_FIELD_WHEN, bBlockCaso )


oModel:SetRelation( "NVZDETAIL" , { { "NVZ_FILIAL", "xFilial('NVZ')" } , { "NVZ_CDESP", "NVY_COD" } } , "R_E_C_N_O_" )
oModel:GetModel( "NVZDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NVZDETAIL" ):SetUniqueLine( { "NVZ_CDESP" } )

oModel:GetModel( "NVZDETAIL" ):SetNoInsertLine()
oModel:GetModel( "NVZDETAIL" ):SetNoUpdateLine()
oModel:GetModel( "NVZDETAIL" ):SetNoDeleteLine()

oModel:SetOptional( "NVZDETAIL" , .T. )

JurSetRules( oModel, "NVYMASTER",, "NVY" )
JurSetRules( oModel, "NVZDETAIL",, "NVZ",,  )

Return oModel
//-------------------------------------------------------------------
/*/{Protheus.doc} JA049CANA
Modelo de dados de Despesas

@author Rodrigo Antonio Godinho da Silva
@since 24/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function JA049CANA(oView)
Local lRet := .T.
Local nOperation
Local lAltDesp	:= SuperGetMV("MV_JALTDSP", ,"2") == "1"  // Permite manipulação de despesas pelo SIGAPFS? "1" = Sim / "2" = Não


nOperation := oView:GetModel():GetOperation()

If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_DELETE
	If !lAltDesp
		JurMsgErro(STR0011)  //"O Sistema está bloqueado para a inclusão/exclusão de Despesas direto pelo Faturamento de Serviços."
		lRet := .F.
	Endif
Endif

Return  lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049OBS
Função para validação da observação nao cobravel(NVY_OBSCOB) baseado no MV_JCOBDSP e no campo NVY_COBRAR
Melhoria de performance para operaçoes de pré-fatura

@author Luciano Pereira dos Santos
@since 27/01/2017
@version 2.0

/*/
//-------------------------------------------------------------------
Function JA049OBS(nLine)
Local lRet      := .T.
Local lJcobDsp  := SuperGetMV('MV_JCOBDSP',,.F.)
Local oModel    := FWModelActive()
Local oModelNVY := Nil
Local cCobrar   := ''
Local cObsCob   := ''

Default nLine   := 1

If oModel:GetId() == 'JURA202'
	oModelNVY := oModel:GetModel("NVYDETAIL")
	cCobrar   := oModelNVY:GetValue("NVY_COBRAR", nLine)
	cObsCob   := oModelNVY:GetValue("NVY_OBSCOB", nLine)
Else
	oModelNVY := oModel:GetModel("NVYMASTER")
	cCobrar   := oModelNVY:GetValue("NVY_COBRAR")
	cObsCob   := oModelNVY:GetValue("NVY_OBSCOB")
EndIf

If lJcobDsp
	If cCobrar == "2" .And. Empty(cObsCob) // Nao cobra não tem justiticativa
		JurMsgErro( STR0012)
		lRet := .F.
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA49VLDCB
Função para validação do campo NVY_COBRAR

@author Rodrigo Antonio Godinho da Silva
@since 26/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA49VLDCB()
Local lRet := .T.
Local cCobrar
Local oModel := FWModelActive()
local cIdNVY := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL", "NVYMASTER" )

	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		cCobrar := oModel:GetValue(cIdNVY ,"NVY_COBRAR")
		cObs    := STR0020 + __cUserID + STR0041 + iif(cCobrar=="1",STR0042,STR0043) + CRLF
		If cCobrar == "1" // Sim
			oModel:GetModel( cIdNVY ):ClearField( "NVY_OBSCOB" )
			oModel:GetModel( cIdNVY ):ClearField( "NVY_USRNCB" )
		Else
			oModel:LoadValue(cIdNVY ,"NVY_USRNCB",__cUserID)
		Endif
		oModel:LoadValue(cIdNVY ,"NVY_OBS",cObs + oModel:GetValue(cIdNVY ,"NVY_OBS"))
	EndIF

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049OK
Tudo OK do Model

@author Felipe Bonvicini Conti
@since 26/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049OK(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNVZ := NVZ->( GetArea() )
Local cSigla   := ''
Local dDemis



	If oModel:GetOperation() == MODEL_OPERATION_DELETE

		NVZ->( dbSetOrder(3) )
		NVZ->( dbSeek(xFilial("NVZ")+NVY->NVY_COD) )

		While !NVZ->( EOF() ) .And. xFilial("NVZ")+NVZ->NVZ_CDESP == xFilial("NVY")+NVY->NVY_COD

			If NVZ->NVZ_SITUAC == "2" .Or. NVZ->NVZ_SITUAC == "3"
				lRet := .F.
				JurMsgErro(STR0062) // "A despesa não pode ser excluída, pois existe faturamento/wo."
				Exit
			EndIF

			NVZ->( dbSkip() )

		EndDo

	ElseIf oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
		lRet := JA049OBS()
	EndIF

	If lRet
		lRet := JA049VERPRE(FWFldGet('NVY_CPREFT'), oModel)
 	EndIf



// Valida o preenchimento do solicitante e se a data do cadastro da despesa é maior ou igual a data de demissão do solicitante
If lRet  .And. oModel:GetOperation() != MODEL_OPERATION_DELETE
	If !Empty(FwFldGet('NVY_CPART'))
		dDemis := JurGetDados('RD0',1,xFilial('RD0')+FwFldGet('NVY_CPART'), 'RD0_DTADEM')		// Campo da data de demissão
		cSigla := Alltrim(JurGetDados('RD0',1,xFilial('RD0')+FwFldGet('NVY_CPART'), 'RD0_SIGLA'))

		If !Empty(dDemis) .And. (dDemis < FWFldGet('NVY_DATA'))
			lRet := .F.
			JurMsgErro(i18N(STR0074 + '#1'+STR0075 ,{cSigla})) //"Não é possivel cadastrar uma despesa para o solicitante " + ", pois o mesmo esta com data de demissão anterior a data desta despesa!" + cSigla
		EndIf
	Else
		lRet := .F.
		JurMsgErro( STR0090 ) // "O campo Solicitante deve ser preenchido. Verifique!"
		EndIf
	EndIf

	RestArea(aAreaNVZ)
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049WHFIN
Avalia o WHen dos campos NVY_DATA,NVY_CMOEDA,NVY_VALOR

@author Rodrigo Antonio Godinho da Silva
@since 26/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA049WHFIN()
Local lRet
Local oModel
Local cIdNVY

oModel := FWModelActive()
cIdNVY := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL", "NVYMASTER" )

lRet := Empty(oModel:GetValue(cIdNVY ,"NVY_CDETRT")) //.And. Empty(oModel:GetValue("NVYMASTER" ,"NVY_CCP")) .AND. Empty(oModel:GetValue("NVYMASTER" ,"NVY_CCPI"))

Return  lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA049WHEN
Avalia a situação (NVY_SITUAC), para verificar se ira habilitar os campos.

@author Rodrigo Antonio Godinho da Silva
@since 27/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA049WHEN()
Local lRet
Local oModel
Local cIdNVY
Local lAltDesp	:= SuperGetMV("MV_JALTDSP", ,"2") == "1" .OR. IsInCallStack( 'JURA063' ) .OR. IsInCallStack( 'J063Remanj' ) // Permite manipulação de despesas pelo SIGAPFS? "1" = Sim / "2" = Não

oModel := FWModelActive()
cIdNVY := IIf( oModel:GetId() == "JURA202", "NVYDETAIL", "NVYMASTER" )
lRet := !(oModel:GetValue(cIdNVY ,"NVY_SITUAC") == "2") .AND. lAltDesp

Return  lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA049VALC

@author Rodrigo Antonio Godinho da Silva
@since 27/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA049VALC()
Local oModel    := FWModelActive()
Local cIdNVY    := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL", "NVYMASTER" )
Local aFields   := {{'NVY_CGRUPO',STR0013},{'NVY_CCLIEN',STR0014},{'NVY_CLOJA',STR0015},{'NVY_CCASO',STR0016},{'NVY_CTPDSP',STR0017}}
Local cMessage  := ""
Local nX        := 0
Local xValue    := Nil
Local xOldValue := Nil
Local lRet      := .T.

If (__ReadVar $ 'M->NVY_CTPDSP')

	NRH->(dbSetOrder(1)) //NRH_FILIAL+NRH_COD
	If !NRH->(dbSeek(xFilial("NRH")+ oModel:GetValue(cIdNVY,"NVY_CTPDSP")))
		JurMsgErro(STR0038)//"Código de despesa inválido"
		lRet := .F.
	Else
		If NRH->NRH_ATIVO != "1"
			JurMsgErro(STR0039)//"Código de despesa inativo"
			lRet := .F.
		EndIf
	EndIf
EndIF


If lRet .And. oModel:GetOperation() == MODEL_OPERATION_UPDATE
	For nX := 1 to Len(aFields)
		xOldValue := NVY->(&(aFields[nX][1]))
		xValue    := oModel:GetValue(cIdNVY,aFields[nX][1])
		If !(Alltrim(xOldValue) == Alltrim(xValue)) .And. !Empty(xValue)
			cMessage += aFields[nX][2] + STR0018 + Alltrim(xOldValue) + STR0019 + Alltrim(xValue) + CRLF
		Endif
	Next nX
	If !Empty(cMessage)
		cMessage := STR0020 + __cUserID + CRLF + cMessage
		cMessage := cMessage + NVY->NVY_OBS
		oModel:LoadValue(cIdNVY,"NVY_OBS",cMessage)
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA049Agr
Função Agrupar Despesas
@author Rodrigo Antonio Godinho da Silva
@since 28/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA049Agr()
Local cCodPai    := ""
Local nX         := 0
Local aArea 	 := getArea()
Local cMensagem	 := ""
Local nTotalDesp := 0
Local aRecnos	 := {}
Local lTemPF     := .T.
Local cCodPre    := NVY->NVY_CPREFT
Local nRegAtu  // By JPP - 16/01/2014 - 16:05
Local cCodCliDesp, cLojaCliDesp, cCasoDesp, cMoedaDesp, dDtDesp // By JPP - 16/01/2014 - 16:05
Local cTextoMsg  := "" // By JPP - 17/01/2014 - 09:37
Local nRegNVY, aOrd := SaveOrd({"NVY","NX0"}), cKeyNVY // By JPP - 20/01/2014 - 08:32
Local cPreFatPai, lCancelPreFat := .F.  // By JPP - 21/01/2014 - 10:54
Local aPreFatFilho := {}, aPrefatAlter := {}  // By JPP - 05/02/2014 -09:31
Local cPartLog 	:= JurUsuario(__CUSERID), cTextoAlt, cTextoExc, cSitPrefPai, cSitPrefFilho // By JPP - 05/02/2014 - 14:18
Local cDespOrigem, aDespSemPreFat := {}  // By JPP - 11/02/2014 - 16:01

	If NVY->NVY_DESDIV == "1" .And. !Empty(NVY->NVY_CODPAI)

		IF !Empty(cCodPre) .And. !Empty(NVY->NVY_CODPAI) //Correção ByWise - 25/07/14 - Negação da função Empty() pois estava invertida, só pode pegar cCodPre se não estiver vazio.

			// By JPP - 16/01/2014 - 16:07 - Correção na forma de obtenção do código da pré-fatura e leitura de dados utilizados nas validações do agrupamento.
			nRegAtu := NVY->(Recno())
			cKeyNVY := xFilial("NVY")+NVY->NVY_CODPAI
			NVY->(DbSetOrder(1))
			NVY->(DbSeek(cKeyNVY))
			cCodPre := NVY->NVY_CPREFT
			nRegNVY := NVY->(Recno())
			cPreFatPai := cCodPre // By JPP - 21/01/2014 - 10:54
			cCodCliDesp   := NVY->NVY_CCLIEN
			cLojaCliDesp  := NVY->NVY_CLOJA
			cCasoDesp     := NVY->NVY_CCASO
			cMoedaDesp    := NVY->NVY_CMOEDA
			dDtDesp       := NVY->NVY_DATA
			cDespOrigem   := NVY->NVY_COD
			RestOrd(aOrd)
			NVY->(DbGoTo(nRegAtu))
			// By JPP - 16/01/2014 - 16:07 - Fim da correção da obtenção do código da pré-fatura e leitura de dados utilizados nas validações do sistema.
		Else
		    // By JPP - 16/01/2014 - 16:07 - Obtenção do recno da despesa pai e dados utilizados nas validações dos agrupamentos.
			nRegAtu := NVY->(Recno())
			cKeyNVY := xFilial("NVY")+NVY->NVY_CODPAI
			NVY->(DbSetOrder(1))
			NVY->(DbSeek(cKeyNVY))
			nRegNVY := NVY->(Recno())
			cPreFatPai    := NVY->NVY_CPREFT // By JPP - 21/01/2014 - 10:54
			cCodCliDesp   := NVY->NVY_CCLIEN
			cLojaCliDesp  := NVY->NVY_CLOJA
			cCasoDesp     := NVY->NVY_CCASO
			cMoedaDesp    := NVY->NVY_CMOEDA
			dDtDesp       := NVY->NVY_DATA
			cDespOrigem   := NVY->NVY_COD
			RestOrd(aOrd)
			NVY->(DbGoTo(nRegAtu))
			// By JPP - 16/01/2014 - 16:07 - Fim da da obtenção do recno() da despesa pai.
		EndIf

		// By JPP - 05/02/2014 10:14 - INICIO
		NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC
		If NX0->(DbSeek(xFilial("NX0")+cPreFatPai))
		   cSitPrefPai := NX0->NX0_SITUAC
          If NX0->NX0_SITUAC <> "2" .And. NX0->NX0_SITUAC <> "3"
             JurErrLog(STR0081 + AllTrim(cPreFatPai)+; // "O agrupamento de despesas não poderá ser realizado. A pré-fatura '"
                       STR0082 + AllTrim(JurSitGet(NX0->NX0_SITUAC))+". " )// "' da despesa de origem está com a situação: "
             RestOrd(aOrd,.T.)
             Return
          EndIf
       EndIf
       If cPreFatPai <> cCodPre // Se sim, pega situação da pré-fatura cCodPre, pois a função JA049VERPRE altera a situação da pré-fatura.
          If NX0->(DbSeek(xFilial("NX0")+cCodPre))
		      cSitPrefFilho := NX0->NX0_SITUAC
          EndIf
       EndIf
       // By JPP - 05/02/2014 10:14 - FIM

		If !Empty(cCodPre)
			lTemPF := JA049VERPRE(cCodPre)  //Valida se a Despesa tem pré-fatura e valida
		EndIf

		If lTemPF // Não tem pre-fatura ou foi alterada
			If Empty(cMensagem)
				cCodPai := Alltrim(NVY->NVY_CODPAI)
				NVY->(DbSetOrder(1))
				If NVY->(DbSeek( xFilial("NVY") + cCodPai))
					nTotalDesp += NVY->NVY_VALOR
					aAdd(aRecnos,NVY->(Recno()))
				EndIf
				NVY->(DbSetOrder(3)) //NVY_FILIAL+NVY_CODPAI+NVY_COD
				NVY->(DbSeek( xFilial("NVY") + cCodPai))

				While (NVY->(!Eof() .And. NVY_CODPAI == cCodPai))

					If NVY->NVY_DESDIV != '1'
						cMensagem := STR0022 //"Todas as parcelas precisam ser parcelas dividas."
						Exit
					ElseIf NVY->NVY_SITUAC != '1'
						cMensagem := STR0023 //"Não é possivel agrupar as despesas pois existem despesas já concluídas."
						Exit
					Endif

					If cCodCliDesp  <> NVY->NVY_CCLIEN .Or. cLojaCliDesp <> NVY->NVY_CLOJA .Or. cCasoDesp <> NVY->NVY_CCASO // By JPP - 16/01/2014 - 16:05
					   cMensagem := STR0076 // "Não é possivel agrupar as despesas de clientes, lojas e casos diferentes."
					   Exit
					EndIf

					If cMoedaDesp <> NVY->NVY_CMOEDA  // By JPP - 16/01/2014 - 16:05
					   cMensagem := STR0077 // "Não é possivel agrupar as despesas de moedas diferentes."
					   Exit
					EndIf

					nTotalDesp += NVY->NVY_VALOR
					aAdd(aRecnos,NVY->(Recno()))

					NVY->(DbSkip())
				End
			Endif

			If Empty(cMensagem)
				If !Empty(aRecnos)
					If MsgYesNo(STR0024)  // "Deseja realmente agrupar as despesas?"

						BEGIN Transaction
							// NVY->(DbGoto(aRecnos[1])) // By JPP - 20/01/2014 - 09:58 - Correção na forma de posicionamento da despesa pai.
							NVY->(DbGoto(nRegNVY)) // By JPP - 20/01/2014 - 09:58 - Correção na forma de posicionamento da despesa pai.
							RecLock("NVY",.F.)
							NVY->NVY_VALOR  := nTotalDesp
							NVY->NVY_CODPAI := ""
							NVY->NVY_DESDIV := "2"
							MsUnlock()

							//Grava na fila de sincronização a alteração

							If lJ170GRAVA
								J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
							EndIf

						  If Posicione("NVY",1,xFilial("NVY")+cCodPai,"NVY_SITUAC") == "1" // "Pai Pendente"
								For nX := 2 To Len(aRecnos)
									NVY->(DbGoto(aRecnos[nX]))
									// By JPP - 05/02/2014 10:14 - INICIO
									If NVY->NVY_CPREFT <> cPreFatPai
									   If !Empty(NVY->NVY_CPREFT)
									      Aadd(aPreFatFilho, {NVY->NVY_CPREFT, NVY->NVY_COD, NVY->NVY_CCASO})
									   Else
									      Aadd(aDespSemPreFat , {"", NVY->NVY_COD, NVY->NVY_CCASO})
									   EndIf
									EndIf

									// By JPP - 05/02/2014 10:14 - FIM
				 					RecLock("NVY",.F.)
									DbDelete()
									MsUnlock()

									//Grava na fila de sincronização a alteração
									If lJ170GRAVA
										J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "5")
									EndIf
								Next nX

								lCancelPreFat := .F. // By JPP - 21/01/2014 - 16:30

								cTextoExc := ""
								cPrefatCancel := {}
								For nX := 1 To Len(aPreFatFilho) // By JPP - 05/02/2014 10:14
								    If JA144Quant( aPreFatFilho[nX,1] ) < 1
								       nRegAtu := NX0->(Recno())
								       NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC
								       NX0->(dbSeek(xFilial('NX0') + aPreFatFilho[nX,1]))
								       cTextoExc += STR0079 + aPreFatFilho[nX,2] + CRLF +;  // "- Despesa Agrupada: "
								                    STR0085 + Alltrim(aPreFatFilho[nX,1])+; // " O caso está vinculado a pré-fatura "
								                    STR0086 + AllTrim(JurSitGet(NX0->NX0_SITUAC))+". "+; // " com situação "
								                    STR0087 + AllTrim(JurSitGet("8"))+"." + CRLF+; // " A pré-fatura terá a situação atualizada para " ### Alterada
								                    Replicate("-",80) + CRLF
								       NX0->(DbGoto(nRegAtu))

                                   JA202CANPF( aPreFatFilho[nX,1] )  // By JPP - 21/01/2014 - 16:30 - Após excluir as despesas, se não existir lançamentos na pré-fatura, esta deve ser cancelada.
                                   lCancelPreFat := .T.
                                Else // By JPP - 05/02/2014 10:14
                                   Aadd(aPrefatAlter ,{aPreFatFilho[nX,1], aPreFatFilho[nX,2], aPreFatFilho[nX,3]}) // Pré-faturas que foram alteradas
                                EndIf
								Next

								// By JPP - 11/02/2014 - 16:01 - Atualizar pré-fatura da despesas Pai e monta a mensagem
								cTextoMsg := ""
								nRegAtu := NX0->(Recno())
								NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC
								If NX0->(dbSeek(xFilial('NX0') + cPreFatPai)) //ByWise - 25/07/14 - Validação do dbseek com IF para o caso de não existir pre-fatura pai
									cTextoMsg := STR0078 + cDespOrigem + CRLF +;  // "- Despesa de Origem: "
									             STR0085 + Alltrim(cPreFatPai)+; // " O caso está vinculado a pré-fatura "
									             STR0086 + AllTrim(JurSitGet(cSitPrefPai))+". "+; // " com situação "
									             STR0087 + AllTrim(JurSitGet("3"))+"." + CRLF +;// " A pré-fatura terá a situação atualizada para ### "Alterada
									             Replicate("-",80) + CRLF
									cTextoMsg += " " + CRLF
					              	RecLock("NX0",.F.)
					              	NX0->NX0_SITUAC := '3' // Situação "Alterada".
					              	NX0->NX0_USRALT := cPartLog
					              	NX0->NX0_DTALT  := date()
					              	NX0->(MsUnlock())
					             EndIf
				              NX0->(DbGoto(nRegAtu))

				              // By JPP - 11/02/2014 - 16:01 - Monta mensagem com as despesas que não estão vinculadas a nenhuma pré-fatura.
				              For nX := 1 To Len(aDespSemPreFat)
				                  cTextoMsg += STR0079 + aDespSemPreFat[nX,2] + CRLF +; // "- Despesa Agrupada: "
				                               STR0083 + CRLF+; // "Esta despesa não está vinculada a nenhuma pré-fatura."
				                               Replicate("-",80) + CRLF
				              Next
				              cTextoMsg += " " + CRLF

								// By JPP - 05/02/2014 10:14  - Posicionar nas pré-faturas das despesas filhas, alterar e montar mensagem.
								cTextoAlt := ""
								nRegAtu := NX0->(Recno())
								NX0->(DbSetOrder(1)) // NX0_FILIAL+NX0_COD+NX0_SITUAC
								For nX := 1 To Len(aPrefatAlter)
								    NX0->(dbSeek(xFilial('NX0') + aPrefatAlter[nX,1]))
								    If cCodPre == aPrefatAlter[nX,1]
		                            cTextoAlt += STR0079 + aPrefatAlter[nX,2] + CRLF +; // "- Despesa Agrupada: "
		                                         STR0085 + Alltrim(aPrefatAlter[nX,1])+; // " O caso está vinculado a pré-fatura "
								                    STR0086 + AllTrim(JurSitGet(cSitPrefFilho))+". "+; // " com situação "
								                    STR0087 + AllTrim(JurSitGet("3"))+"." + CRLF+; // " A pré-fatura terá a situação atualizada para " ### Alterada
								                    Replicate("-",80) + CRLF
		                         Else
    								    cTextoAlt += STR0079 + aPrefatAlter[nX,2] + CRLF +; // "- Despesa Agrupada: "
    								                 STR0085 + Alltrim(aPrefatAlter[nX,1])+; // " O caso está vinculado a pré-fatura "
								                     STR0086 + AllTrim(JurSitGet(NX0->NX0_SITUAC))+". "+; // " com situação "
								                     STR0087 + AllTrim(JurSitGet("3"))+"." + CRLF +; // " A pré-fatura terá a situação atualizada para " ### Alterada
								                     Replicate("-",80) + CRLF
								    EndIf
				                  RecLock("NX0",.F.)
				                  NX0->NX0_SITUAC := '3' // Situação "Alterada".
				                  NX0->NX0_USRALT := cPartLog
				                  NX0->NX0_DTALT  := date()
				                  NX0->(MsUnlock())
								Next
								NX0->(DbGoto(nRegAtu))

								If ! Empty(cTextoAlt)
								   cTextoMsg += cTextoAlt + CRLF
								EndIf

								If ! Empty(cTextoExc)
								   cTextoMsg += cTextoExc + CRLF
								EndIf

								JurErrLog(STR0026 + CRLF +" "+ CRLF+ cTextoMsg, STR0084) // "Agrupamento de Despesas"

							Else
								MsgAlert(STR0025)  // "Não é possível executar esta ação, pois a despesa pai já foi faturada."
								DisarmTransaction() // By JPP - 16/01/2014 - 15h30 - Nesta linha já foi realizado uma gravação. Esta gravação precisa ser desfeita devido a condição.
							Endif

						END TRANSACTION

					Endif
				Endif
			Else
				MsgStop(cMensagem)
			Endif
		Else
			JurMsgErro(STR0064) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"
		EndIf

	Else
		MsgStop(STR0021) // "Opção permitida apenas para Despesas divididas e que sejam filhas."
	Endif

	RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA049Nco
Muda todas as despesas do browse filtrado, para Nao cobraveis(todas que estejam pendentes)

@author Rodrigo Antonio Godinho da Silva
@since 29/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA049Nco()

ChangeCobra("2")

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA049Cob
Muda todas as despesas do browse filtrado, para cobraveis(todas que estejam pendentes)

@author Rodrigo Antonio Godinho da Silva
@since 29/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA049Cob()

ChangeCobra("1")

Return

//---------------------------------------------------------------------------------
//Funcao que efetua a troca dos registro filtrados para cobravel ou nao cobravel
//---------------------------------------------------------------------------------
Static Function ChangeCobra(cType)
Local lRet      := .T.
Local nCountNVY := 0
Local aArea     :=  GetArea()
Local aAreaNVY  :=  NVY->( GetArea() )
Local cFiltro   := ''
Local cMsg		  := ''
Local cObs      := ''
Local cObsCob   := ''

cFiltro   := oBrowse:OFWFILTER:GetExprADVPL()
if !Empty(cFiltro)
	cAux := &( '{|| ' + cFiltro + ' }')
	NVY->( dbSetFilter( cAux, cFiltro ) )

	cObs    := STR0020 + __cUserID + STR0041 + iif(cType=="1",STR0042,STR0043) + CRLF
	If cType == '2'
		cObsCob := JASelOpcao('NVY_OBSCOB')

		if Empty(cObsCob)
			JurMsgErro( STR0067 )		 //Operacao foi abortada, despesa nao alterada
			RestArea( aAreaNVY )
			RestArea( aArea )
			Return lRet
		endif

	EndIf

	NVY->( dbgotop() )
	While !(NVY->( EOF() ))
		If cType <> NVY->NVY_COBRAR
			RecLock( 'NVY', .F. )

	    	If NVY_SITUAC <> '2'

			NVY->NVY_COBRAR	:= cType
			If cType == '1'
				NVY->NVY_USRNCB := Space(TamSx3('NVY_USRNCB')[1])
				NVY->NVY_OBSCOB := Space(TamSx3('NVY_OBSCOB')[1])
			Else
				NVY->NVY_USRNCB := __cUserID
				NVY->NVY_OBSCOB := cObsCob
			EndIf
			NVY->NVY_OBS := cObs + NVY->NVY_OBS
			NVY->(MsUnlock())

			//Grava na fila de sincronização a alteração
			If lJ170GRAVA
				J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
			EndIf
			ncountNVY++
		EndIf
		Endif
		NVY->( dbSkip() )
	EndDo

	NVY->( dbClearFilter() )
	cMsg := str(ncountNVY) + STR0031 //" Despesas alteradas."
Else
	cMsg := STR0032 //"É necessário fazer um filtro para alterar os lançamentos"
EndIf

if !Empty(cMsg)
	JurMsgErro( cMsg )
EndIf

RestArea( aAreaNVY )
RestArea( aArea )

Return lRet


//---------------------------------------------------------------------------------
//Funcao que efetiva a troca
//---------------------------------------------------------------------------------
Static Function ExecChgCobra(nType)
Local aArea := GetArea()

Begin Transaction
NVY->(DbGotop())
While (NVY->(!Eof()))
	If NVY->NVY_SITUAC == '1'	//Faz somente as pendentes
		RecLock("NVY",.F.)
		NVY->NVY_COBRAR  := Alltrim(Str(nType))
		NVY->(MsUnlock())

		//Grava na fila de sincronização a alteração
		If lJ170GRAVA
			J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
		EndIf
	Endif
	NVY->(DbSkip())
End
END TRANSACTION
RestArea(aArea)
Return
//-------------------------------------------------------------------
/*/{Protheus.doc} JA49FilDes
Gatilho para preencher a descricao da despesa baseada no idioma do caso.
Campo que dispara esse gatilho:NVY_CTPDSP

@author Rodrigo Antonio Godinho da Silva
@since 30/12/09
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA49FilDes(lInicPadrao)
Local oModel  := Nil
local cIdNVY  := ""
Local cClient := ""
Local cLoja   := ""
Local cCaso   := ""
Local cIdio   := ""
Local cRet    := ""
Local cCodDsp := ""

Default lInicPadrao := .F.

If lInicPadrao
	cClient   := NVY->NVY_CCLIEN
	cLoja     := NVY->NVY_CLOJA
	cCaso     := NVY->NVY_CCASO
	cCodDsp   := NVY->NVY_CTPDSP
Else
	oModel   := FWModelActive()
	cIdNVY  := IIf( IsInCallStack( 'JURA202' ), "NVYDETAIL", "NVYMASTER" )
	cClient   := oModel:GetValue(cIdNVY,"NVY_CCLIEN")
	cLoja     := oModel:GetValue(cIdNVY,"NVY_CLOJA")
	cCaso     := oModel:GetValue(cIdNVY,"NVY_CCASO")
	cCodDsp   := oModel:GetValue(cIdNVY,"NVY_CTPDSP")
Endif

If cIdNVY == "NVYDETAIL"
	cIdio     := oModel:GetValue('NX1DETAIL','NX1_CIDIO')
Else
	cIdio := POSICIONE('NVE',1,xFilial('NVE')+ cClient + cLoja + cCaso,'NVE_CIDIO')
EndIf

If !Empty(cIdio)
	cRet  := POSICIONE('NR4',3,xFilial("NR4") + cCodDsp + cIdio,'NR4_DESC')
EndIf

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} JA49VLGRP
Gatilho para validar se o grupo tem relacionamento com o cliente
(caso esteja preenchido)
Campo que dispara esse gatilho:NVY_CGRUPO

@author Edvin Markstein Zimmermann
@since 24/02/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA49VLGRP()

Local lRet := .t.

if !empty(M->NVY_CCLIEN)
	lRet := SA1->A1_GRPVEN == M->NVY_CGRUPO
endIf

return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA49WCLI()
Função para validar o When do campo NVY_CCASO

@author Luciano Pereira dos Santos
@since 29/10/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA49VLCLI()
Local lRet 			:= .F.
Local oModel    := FWModelActive()
Local cIdNVY  := Iif(oModel:GetId() == "JURA202", "NVYDETAIL", "NVYMASTER")
Local cClien  := oModel:GetValue(cIdNVY, "NVY_CCLIEN")
Local cLoja   := oModel:GetValue(cIdNVY, "NVY_CLOJA")
Local cJcaso    := GETMV("MV_JCASO1",,'1')  //1 – Por Cliente; 2 – Independente de cliente

If cJcaso == "1"
  If !Empty(cClien) .and. !Empty(cLoja)
  	lRet := .T.
  EndIf
ElseIf cJcaso == "2"
  lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA49VLSA1
Gatilho para Preencher o campo NVY_DCLIEN
Campo que dispara esse gatilho: NVY_CCLIEN, NVY_CLOJA, NVY_CGRUPO

Função Reescrita de J070ValCpo
@author Luciano Pereira dos Santos
@since 15/09/11
@version 1.1

/*/
//-------------------------------------------------------------------
Function JA49VLSA1( cField )
Local cRet := ""
Local aArea   := GetArea()
Local oModel  := FwModelActive()
Local cGrupo  := oModel:GetValue("NVYMASTER", "NVY_CGRUPO")
Local cClien  := oModel:GetValue("NVYMASTER", "NVY_CCLIEN")
Local cLoja   := oModel:GetValue("NVYMASTER", "NVY_CLOJA")

// Para o código do grupo do cliente
If cField  $ "NVY_CGRUPO"
	// Se o cliente anteriormente selecionado não fizer parte do grupo, limpa ele
	If Empty( cGrupo ) .Or. !ExistCpo( "ACY", cGrupo, 1 ) .Or. (!Empty(cClien) .And. !Empty(cLoja) .And. Posicione("SA1",1,xFilial("SA1")+cClien+cLoja,"A1_GRPVEN") <> cGrupo)
		if !Empty(oModel:GetValue("NVYMASTER", "NVY_CCASO"))
			oModel:ClearField( "NVYMASTER", "NVY_CCASO" )
		EndIf
		oModel:ClearField( "NVYMASTER", "NVY_CCLIEN" )
		oModel:ClearField( "NVYMASTER", "NVY_CLOJA" )
		oModel:ClearField( "NVYMASTER", "NVY_DCLIEN" )
		If Empty( cGrupo )
			oModel:ClearField( "NVYMASTER", "NVY_CGRUPO")
		Else
			cRet := Posicione("ACY", 1, xFilial("ACY") + cGrupo, "ACY_DESCRI" )
			oModel:LoadValue( "NVYMASTER", "NVY_DGRUPO", cRet )
		EndIf
	Else
		cRet := Posicione("ACY", 1, xFilial("ACY") + cGrupo, "ACY_DESCRI" )
		oModel:LoadValue( "NVYMASTER", "NVY_DGRUPO", cRet )
	EndIf
EndIf

// Para o código do cliente
If cField  $ "NVY_CCLIEN|NVY_CLOJA"
	If cField $ "NVY_CCLIEN" .And. !Empty(cLoja)
		if !Empty(oModel:GetValue("NVYMASTER", "NVY_CCASO"))
			oModel:ClearField( "NVYMASTER", "NVY_CCASO" )
		EndIf
		oModel:ClearField( "NVYMASTER", "NVY_CLOJA" )
		cLoja := ""
	EndIf

	If Empty(cClien)
		if !Empty(oModel:GetValue("NVYMASTER", "NVY_CCASO"))
			oModel:ClearField( "NVYMASTER", "NVY_CCASO" )
		EndIf
		oModel:ClearField( "NVYMASTER", "NVY_CLOJA" )
		oModel:ClearField( "NVYMASTER", "NVY_DCLIEN" )
	Else
		// Se a loja estiver preenchida, considera ela na procura, se não, por enquanto só avalia o cliente
		If !Empty(cLoja)
			// Repreenche o código do grupo (Independentemente de já estar certo ou não)
			If ExistCpo( "SA1", cClien + cLoja, 1 )
				oModel:LoadValue( "NVYMASTER", "NVY_CGRUPO", Posicione("SA1",1,xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" ) )
				cGrupo := Posicione( "SA1", 1, xFilial("SA1") + cClien + cLoja, "A1_GRPVEN" )
				oModel:LoadValue( "NVYMASTER", "NVY_DGRUPO", Posicione("ACY",1,xFilial("ACY") + cGrupo,"ACY_DESCRI" ) )
				cRet := Posicione("SA1",1,xFilial("SA1") + cClien + cLoja, "SA1->A1_NOME" )
				oModel:LoadValue( "NVYMASTER", "NVY_DCLIEN", cRet )
			Else
				if !Empty(oModel:GetValue("NVYMASTER", "NVY_CCASO"))
					oModel:ClearField( "NVYMASTER", "NVY_CCASO" )
				EndIf
				oModel:ClearField( "NVYMASTER", "NVY_CLOJA" )
				cRet := ""
			EndIf
		Else
			if !Empty(oModel:GetValue("NVYMASTER", "NVY_CCASO"))
				oModel:ClearField( "NVYMASTER", "NVY_CCASO" )
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)


return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA49VLNVE
Gatilho preencher o campo NVY_DCASO
Campo que dispara esse gatilho: NVY_CCASO

@author Luciano Pereira dos Santos
@since 15/09/11
@version 1.1
/*/
//-------------------------------------------------------------------
Function JA49VLNVE( cField )

Local cRet    := ""
Local oModel  := FWModelActive()
Local aArea   := GetArea()
Local cCaso   := oModel:GetValue("NVYMASTER", "NVY_CCASO")
Local cClien  := oModel:GetValue("NVYMASTER", "NVY_CCLIEN")
Local cLoja   := oModel:GetValue("NVYMASTER", "NVY_CLOJA")

If !Empty(cClien) .and. !Empty(cLoja) .and. !Empty(cCaso)
	dbSelectArea("NVE")
	NVE->(dbSetOrder(1))
	NVE->(dbGoTop())
	If NVE->(dbSeek(xFilial("NVE") + cClien + cLoja + cCaso))
		cRet := NVE->NVE_TITULO
	EndIf
EndIf

RestArea(aArea)
return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA49CASO()
Função para limpar campo caso (NVY_CCASO) através de gatilho
@author Edvin Markstein Zimmermann
@since 03/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
function JA49CASO()

Local cRet := .f.

if EMPTY(M->NVY_CCLIEN)
	cRet := ""
else
	cRet := M->NVY_CCASO
endIf

return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA49CPART()
Função para validar se o participante existe e se está ativo
@author Edvin Markstein Zimmermann
@since 05/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA49CPART()
Local oModel     := FWModelActive()
Local oModelGrid := Nil
Local lRet       := .T.
Local cPart      := ''
Local cRet       := ''

dbSelectArea("RD0")

If oModel:GetId() == 'JURA202'
  oModelGrid := oModel:GetModel("NVYDETAIL")
  cPart      := oModelGrid:GetValue("NVY_CPART")
Else
  cPart      := oModel:GetValue("NVYMASTER","NVY_CPART")
End

If empty(cPart)
	Return ""
EndIf

RD0->(dbSetOrder(1))
If !RD0->(dbSeek(xFilial("RD0")+ cPart))
	MsgAlert(STR0036)//"Código de participante inválido"
	lRet := .f.
Else
	If RD0->RD0_MSBLQL != "2"
		MsgAlert(STR0037)//"Código de participante inativo"
		lRet := .f.
	EndIf
	EndIf

If lRet
  cRet := RD0->RD0_NOME
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA49CTPDSP()
Função para validar se o participante existe e se está ativo
@author Edvin Markstein Zimmermann
@since 05/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA49CTPDSP()
Local cRet := JA49FilDes(.F.)

Return cRet



Function JA049F3NRH()
local cIdNRH := IIf( IsInCallStack( 'JURA202' ), "NVYDETAIL", "NVYMASTER" )

If  !IsInCallStack( 'JA143DLG' )
	lRet := JURF3NRH(cIdNRH,"NVY_CCLIEN","NVY_CLOJA","NVY_CCASO",.F.)
Else
    lRet := JURF3NRH(Nil,cCliOr,cLojaOr,cCasoOr,.T.)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3NRH
Monta a consulta padrão tipo despesa
Uso Geral.
@param 	cMaster 	Nome da estrutura do modelo de dados
		cCpClien 	Nome do campo de cliente do cadastro utilizado
		cCpLoja 	Nome do campo de loja
		cCpCaso 	Nome do campo de caso
		lLote		Verifica se a consulta foi chamada da tela de lote de despesas (JURA143)

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica NRH2

@author Edvin Markstein Zimmermannn
@since 10/03/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURF3NRH(cMaster, cCpClien, cCpLoja, cCpCaso,lLote)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := ""
Local oModel   := Nil
Local cClien   := ""
Local cLoja    := ""
Local cCaso    := ""

If lLote
	cClien   := cCpClien
	cLoja    := cCpLoja
	cCaso    := cCpCaso
Else
	oModel 	 := FWModelActive()
	cClien   := oModel:GetValue(cMaster, cCpClien)
	cLoja    := oModel:GetValue(cMaster, cCpLoja)
	cCaso    := oModel:GetValue(cMaster, cCpCaso)
EndIf

	cQuery := JQRYNVENRH(cClien, cLoja, cCaso, "1")
	cQuery := ChangeQuery(cQuery, .F.)

	uRetorno := ''

	RestArea( aArea )

	If JurF3Qry( cQuery, 'JURNRC', 'NRHRECNO', @uRetorno,, {"NRH_COD", "NR4_DESC"} )
		NRH->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet


Function JQRYNVENRH(cClien, cLoja, cCaso,cAtiv, cCod)

	Local cQuery   := ""
	Local cIdioma  := Posicione('NVE',1,xFilial('NVE')+cClien+cLoja+cCaso,'NVE_CIDIO')
	Default cCod := ""

	cQuery := "	SELECT " + CRLF
	cQuery += "		NRH.NRH_COD, NR4.NR4_DESC, NR4.NR4_CIDIOM, NRH.R_E_C_N_O_ NRHRECNO" + CRLF
	cQuery += "	FROM " + CRLF
	cQuery += "		" + RetSqlName("NRH") + " NRH, " + CRLF			//--TIPO DE DESPESA
	cQuery += "		" + RetSqlName("NR4") + " NR4 " + CRLF			//--DESC TP DESP POR IDIOMA
	cQuery += " WHERE " + CRLF
	cQuery += " 	NRH.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "		AND NRH.NRH_FILIAL = '" + xFilial( "NRH" ) + "'" + CRLF
	cQuery += " 	AND NR4.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "		AND NR4.NR4_FILIAL = '" + xFilial( "NR4" ) + "'" + CRLF
	cQuery += "		AND NRH.NRH_ATIVO = '" + cAtiv + "' " + CRLF
	cQuery += "		AND NR4.NR4_CTDESP = NRH.NRH_COD " + CRLF
	cQuery += "		AND NR4.NR4_CIDIOM = '" + cIdioma + "' "+ CRLF
	if cCod != ""
		cQuery += "		AND NRH.NRH_COD = '" + cCod + "' "+ CRLF
	endIf
	cQuery += "		AND NR4.NR4_CIDIOM IN ( " + CRLF
	cQuery += "			SELECT  " + CRLF
	cQuery += "				NVE.NVE_CIDIO " + CRLF
	cQuery += "			FROM " + CRLF
	cQuery += "				" + RetSqlName("NVE") + " NVE " + CRLF	// --CASO
	cQuery += "			WHERE " + CRLF
	cQuery += " 			NVE.D_E_L_E_T_ = ' ' " + CRLF
	cQuery += "				AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "'" + CRLF
	cQuery += "				AND NVE.NVE_CCLIEN = '" + cClien + "' " + CRLF 		//--CLIENTE
	cQuery += "				AND NVE.NVE_NUMCAS = '" + cCaso  + "' " + CRLF  	//--GRUPO
	cQuery += "				AND NVE.NVE_LCLIEN = '" + cLoja  + "' " + CRLF		//--LOJA
	cQuery += "		) " + CRLF

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049NVE
Rotina para consulta padrão de caso , considerando o parâmetro dias de encerramento do caso e as permissões do participante logado.
Uso Geral.

@param 	cMaster  	Nome do master
@param  cGrupo		Nome do campo de cliente
@param  cCliente	Nome do campo de cliente
@param  cLoja	    Nome do campo de loja
@param  cLan	    Filtro para tipos de lançamentos

@Return cRet	 		Comando para filtro

@sample
@#JA144NVE('NUEMASTER','NUE_CGRPCL','NUE_CCLIEN','NUE_CLOJA') //Não pode ter espaços

@author Edvin Markstein Zimmermann
@since 012/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049NVE(cMaster, cGrupo, cCliente, cLoja, cLan)
	Local cRet      := "@#@#"

	cRet := JANVELANC(cMaster, cGrupo, cCliente, cLoja, cLan)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA049TLt
Muda todas as despesas de um determinado cliente num intervalo de datas,
de cobrável para não cobrável ou vice-versa

@author Edvin Markstein Zimmermann
@since 16/03/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JURA049TLt()

Local aParamBox := {}
Local aRet := {}
Local nI := 0
Local lOk

aAdd(aParamBox, {9, STR0047, 50,,.T. })
//Tipo 9 -> MsGet Say
//          [2]-String Contendo o Texto a ser apresentado
//          [3]-Tamanho da String
//          [4]-ltura da String
//          [5]-Negrito (logico)
aAdd(aParamBox,{1,STR0048, CTOD('  /  /  '),"","",,"",0,.T.})
/* Tipo 1 - Get
		[2] : Descricao
		[3] : String contendo o inicializador do campo
		[4] : String contendo a Picture do campo
		[5] : String contendo a validacao
		[6] : Consulta F3
		[7] : String contendo a validacao When
		[8] : Tamanho do MsGet
		[9] : Flag .T./.F. Parametro Obrigatorio ?
*/
aAdd(aParamBox,{1,STR0049, CTOD('  /  /  '),"","",,"",0,.T.})
aAdd(aParamBox,{1,STR0052, Space(Len(NVY->NVY_CTPDSP)),"","","NRH","",CalcFieldSize("C",Len(NVY->NVY_CTPDSP),,"","") + 15,.F.}) //"Cód. Despesa"
//aAdd(aParamBox,{1,"Descrição", Space(TamSx3("NVY_DTPDSP")[1]),"","",,"",0,.F.})

aAdd(aParamBox, {9, STR0050, 50,,.T. })
aAdd(aParamBox,{1,STR0014,Space(Len(SA1->A1_COD)),"","","SA1","",CalcFieldSize("C",Len(SA1->A1_COD),,"","") + 15,.T.})
aAdd(aParamBox,{1,STR0015,Space(Len(SA1->A1_LOJA)),"","JA049VLCPO('1', '1', Alltrim(mv_par06), Alltrim(mv_par07), Alltrim(mv_par08))","","",0,.T.})
aAdd(aParamBox,{1,STR0016,Space(Len(NVY->NVY_CCASO)),"","JA049VLCPO('2', '1', Alltrim(mv_par06), Alltrim(mv_par07), Alltrim(mv_par08))","NVEPAR","",CalcFieldSize("C",Len(NVY->NVY_CCASO),,"","") + 15,.T.})

aAdd(aParamBox, {9, STR0051, 50,,.T. })
aAdd(aParamBox,{1,STR0014,Space(Len(SA1->A1_COD)),"","","SA1","",CalcFieldSize("C",Len(SA1->A1_COD),,"","") + 15,.T.})
aAdd(aParamBox,{1,STR0015,Space(Len(SA1->A1_LOJA)),"","JA049VLCPO('1', '2', Alltrim(mv_par10), Alltrim(mv_par11), Alltrim(mv_par12))","","",0,.T.})
aAdd(aParamBox,{1,STR0016,Space(Len(NVY->NVY_CCASO)),"","JA049VLCPO('2', '2', Alltrim(mv_par10), Alltrim(mv_par11), Alltrim(mv_par12))","NVEPAR","",CalcFieldSize("C",Len(NVY->NVY_CCASO),,"","") + 15,.T.})

If ParamBox(aParamBox,STR0046,@aRet,,,.T.,50,10) .And.;
	MsgYesNo(STR0055) //"Confirma transferência conforme parâmetros anteriores?"
	CursorWait()
	MsgRun( STR0053,, { || lOk := JA49PrcTrf(mv_par02, mv_par03, Alltrim(mv_par04), Alltrim(mv_par06), Alltrim(mv_par07), Alltrim(mv_par08), Alltrim(mv_par10), Alltrim(mv_par11), Alltrim(mv_par12)) } ) //"Aguarde! Processando as transferências..."
	CursorArrow()
	If lOk
		Aviso("JURA049",STR0054,{"Ok"}) //"Transferências realizadas"
	Else
		Aviso("JURA049",STR0056,{"Ok"}) //"Não foi possível efetuar uma ou mais transferências"
	Endif
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049NVE
Rotina para consulta padrão de caso nos parametros de transf. por lote, considerando o parâmetro dias de encerramento do caso e as permissões do participante logado.
Uso nos parametros da transf. por lote.

@param  cCliente	Codigo do cliente
@param  cLoja	   Codigo da loja
@param  cLan	   Nome do campo do caso que permite / bloqueia o lançamento
									NVE_LANTS / NVE_LANDSP / NVE_LANTAB

@Return cRet	 	Comando para filtro

@sample
@#JA049NVEPAR("NVE_LANDSP") //Não pode ter espaços

@author Claudio Donizete de Souza
@since 25/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049NVEPAR(cLan)
	Local cRet      := "@#@#"

   If Upper(Alltrim(ReadVar())) == "MV_PAR08"
		cRet := JANVEPAR(Alltrim(MV_PAR06), Alltrim(MV_PAR07), cLan)
	Else
		cRet := JANVEPAR(Alltrim(MV_PAR10), Alltrim(MV_PAR11), cLan)
	Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JANVELANC
Rotina para consulta padrão de caso nos parametros da transf. por lote, considerando o parâmetro dias de
encerramento do caso e as permissões do participante logado.
Uso Parametros de transf. por lote

@param  cCliente	Codigo do cliente
@param  cLoja	   Codigo da loja
@param  cCpoLanc	Nome do campo do caso que permite / bloqueia o lançamento
									NVE_LANTS / NVE_LANDSP / NVE_LANTAB

@Return cRet	 	Comando para filtro

@sample
@#JANVEPAR("000001","01","NVE_LANTS") //Não pode ter espaços

@author Claudio Donizete de Souza
@since 25/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JANVEPAR(cCliente, cLoja, cCpoLanc)
	Local cRet      := "@#@#"
	Local cCasoEnc  := Posicione("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_CASOEN")
	Local aArea     := GetArea()
	Local cData			:= DtoC(Date())

	Default cCasoEnc := "2"

	//Filtra casos que permitem lançamento
	cRet   := "@#NVE->"+cCpoLanc+" == '1'"   //NVE_LANTS / NVE_LANDSP / NVE_LANTAB

	//Filtra se o cliente estiver preenchido
	If !(Empty(cCliente))
		cRet   += " .AND. NVE->NVE_CCLIEN == '" + cCliente + "'"
	EndIf
	//Filtra se a loja estiver preenchida
	If !(Empty(cLoja))
		cRet   += " .AND. NVE->NVE_LCLIEN == '" + cLoja + "'"
	EndIf
	//Filtra a situação do caso for em andamento ou estiver na permissão

	cRet   += " .AND. ( NVE->NVE_SITUAC == '1'"
	If !(Empty(cCasoEnc) )
		cRet   += " .OR. NVE->NVE_DTENCE >= '"+cData+"'"
	EndIf
	cRet   += ")@#"

	RestArea( aArea )

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049GrvObs
Grava observacao na transferencia por lote

@author Claudio Donizete de Souza
@since 25/03/10
@version 1.0

/*/
//-------------------------------------------------------------------
Static Function JA049GrvObs(cCliDes, cLojaDes,cCasoDes, oModel)
Local bTitulo := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo)), X3Titulo() }
Local aFields 	:= {{'NVY_CCLIEN',cCliDes},{'NVY_CLOJA',cLojaDes},{'NVY_CCASO',cCasoDes}}
Local cMessage	:= ""
Local nX
Local xValue
Local xOldValue
Local aErro
Local lRet := .T.

For nX := 1 to Len(aFields)
	xOldValue 	:= NVY->(&(aFields[nX,1]))
	xValue		:= aFields[nX,2]
	If !(Alltrim(xOldValue) == Alltrim(xValue)) .And. !Empty(xValue)
		cMessage += Eval(bTitulo, aFields[nX,1]) + STR0018 + Alltrim(xOldValue) + STR0019 + Alltrim(xValue) + CRLF
	Endif
Next nX
If !Empty(cMessage)
	cMessage := STR0020 + __cUserID + CRLF + cMessage
	cMessage := cMessage + NVY->NVY_OBS
	oModel:Activate()
	If oModel:SetValue("NVYMASTER","NVY_CCLIEN", cCliDes ) .And.;
		oModel:SetValue("NVYMASTER","NVY_CLOJA", cLojaDes ) .And.;
		oModel:SetValue("NVYMASTER","NVY_CCASO", cCasoDes ) .And.;
		oModel:SetValue("NVYMASTER","NVY_OBS", cMessage ) .And.;
		oModel:VldData()
		oModel:CommitData()
	Else
		aErro := oModel:GetErrorMessage()
		Alert( STR0057+CRLF + CRLF+; //"Não foi possível efetuar a transferência da despesa abaixo:"
				 Eval(bTitulo, "NUE_COD") + ": " + NUE->NUE_COD + CRLF+ CRLF+;
				 STR0058 + CRLF +; //"Dados do erro:"
				 aErro[MODEL_MSGERR_IDFORM]+CRLF+;
        		 aErro[MODEL_MSGERR_IDFIELD]+CRLF+;
        	 	 aErro[MODEL_MSGERR_IDFORMERR]+CRLF+;
        		 aErro[MODEL_MSGERR_IDFIELDERR]+CRLF+;
     	  		 aErro[MODEL_MSGERR_ID] + CRLF+CRLF+;
     			 STR0059 + CRLF + ; //"Mensagem de erro: "
     			 aErro[MODEL_MSGERR_MESSAGE]+;
     			 If(!Empty(aErro[MODEL_MSGERR_SOLUCTION]), CRLF + STR0060 + CRLF + aErro[MODEL_MSGERR_SOLUCTION],"")) //"Solução: "
		lRet := .F.
	Endif
	oModel:DeActivate()
Endif
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA49PrcTrf
Processa as transferencias da opcao transferencia por lote

@param  dDtIni		Data inicial do periodo
@param  dDtFin		Data final do periodo
@param  cCodDesp	Codigo da despesa
@param  cCliOri	Cliente origem
@param  cLojaOri	Loja origem
@param  cCasoOri	Caso origem
@param  cCliDes 	Cliente destino
@param  cLojaDes 	Loja destino
@param  cCasoDes	Caso destino

@Return Nil

@author Claudio Donizete de Souza
@since 26/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA49PrcTrf(dDtIni, dDtFin, cCodDesp, cCliOri, cLojaOri, cCasoOri, cCliDes, cLojaDes, cCasoDes)
Local cAliasTrb := GetNextAlias()
Local cWhere := If(!Empty(cCodDesp), "%NVY_CTPDSP = '" + cCodDesp + "' AND NVY_CCASO = '" + cCasoOri + "'%","%NVY_CCASO = '" + cCasoOri + "'%")
Local oModel  := FWLoadModel( "JURA049" )
Local aAreaNUE := NVY->(GetArea())
Local lRet := .T.

	BeginSql Alias cAliasTrb
		SELECT R_E_C_N_O_ RECNONVY
		  FROM %table:NVY%
	    WHERE NVY_FILIAL = %xFilial:NVY%
	    		 AND NVY_DATA >= %exp:DTOS(dDtIni)%
	    		 AND NVY_DATA <= %exp:DTOS(dDtFin)%
	    		 AND NVY_CCLIEN = %exp:cCliOri%
	    		 AND NVY_CLOJA = %exp:cLojaOri%
	    		 AND NVY_SITUAC = '1'
	    		 AND %exp:cWhere%
	    		 AND %notDel%
	EndSql
	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	Begin Transaction
		While (cAliasTrb)->(!Eof())
			NVY->(MsGoto((cAliasTrb)->RECNONVY))
			lRet := JA049GrvObs(cCliDes, cLojaDes,cCasoDes, oModel)
			(cAliasTrb)->(DbSkip())
		End
	End Transaction
	(cAliasTrb)->(DbCloseArea())
	NVY->(RestArea(aAreaNUE))

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA049AM
Função que alterar o campo de ano-mês

@Return cRet	 		Ano-Mês

@sample

@author Fabio Crespo Arruda
@since 11/05/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049AM()
	Local oModel := FWModelActive()
	Local cModel := IIf( IsJura202(), "NVYDETAIL",  "NVYMASTER" )
	Local dData  := oModel:GetValue(cModel,'NVY_DATA')
	Local cAM    := ' '

  cAM := AnoMes(dData)

Return cAM

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA049VLCPO()
Rotina de validação e preenchimento dos campos Grupo,Cliente,Loja e Caso na tela de transferência

@Param    cTipo     Tipo da Ação: 1 = Cliente/Loja / 2 = Caso
@Param    cOriDes   Tipo da Ação: 1 = Origem / 2 = Destino

@author Jacques Alves Xavier
@since 12/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049VLCPO(cTipo, cOriDes, cGetClie, cGetLoja, cGetCaso)
Local lRet  := .T.
Local cCaso := GETMV('MV_JCASO1')

  If cTipo == '1' .And. !Empty(cGetClie) .And. !Empty(cGetLoja)
	lRet := ExistCPO('SA1', cGetClie + cGetLoja) .Or. (Empty(cGetClie) .And. Empty(cGetLoja))
  EndIf

  If cTipo == '2' .And. !Empty(cGetCaso)
    If cCaso == '1' .And. !Empty(cGetClie) .And. !Empty(cGetLoja)
      lRet := ExistCPO('NVE', cGetClie + cGetLoja + cGetCaso)
    ElseIf cCaso == '2'
      lRet := ExistCPO('NVE', cGetCaso + "1",3)
      If lRet
        If cOriDes = '1'
          mv_par06 := Posicione('NVE',3,xFilial('NVE')+cGetCaso+"1",'NVE_CCLIEN')
      	  mv_par07 := Posicione('NVE',3,xFilial('NVE')+cGetCaso+"1",'NVE_LCLIEN')
      	Else
          mv_par10 := Posicione('NVE',3,xFilial('NVE')+cGetCaso+"1",'NVE_CCLIEN')
      	  mv_par11 := Posicione('NVE',3,xFilial('NVE')+cGetCaso+"1",'NVE_LCLIEN')
      	EndIf
      EndIf
    Else
      lRet := .F.
      If cOriDes = '1'
        mv_par08 := Criavar('NX2_CCASO')
      Else
        mv_par12 := Criavar('NX2_CCASO')
      EndIf
      JurMsgErro(STR0061) // "Preencher corretamente as informações"
    EndIf
  EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA049VLD()
Rotina de validação de Caso

@Param    cCampo

@author Jacques Alves Xavier
@since 14/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049VLD(cCampo)
Local lRet      := .T.
Local oModel    := FWModelActive()
Local cIdNVY    := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL",  "NVYMASTER" )
Local oModelNVY := oModel:GetModel(cIdNVY)
Local cJCASO1   := GETMV("MV_JCASO1")
Local cCliente  := oModelNVY:GetValue("NVY_CCLIEN")
Local cLoja     := oModelNVY:GetValue("NVY_CLOJA")
Local cCaso     := oModelNVY:GetValue("NVY_CCASO")
Local cGrup 			:= ''

lRet := JAEXECPLAN("NVYMASTER", "NVY_CGRUPO", "NVY_CCLIEN", "NVY_CLOJA", "NVY_CCASO", cCampo)

If lRet .And. cCampo == 'NVY_CLOJA'
	If !Empty(cCliente) .And. !Empty(cLoja)
		lRet := ExistCpo('SA1', cCliente+cLoja) .And. Posicione('NUH',1,xFilial('NUH')+cCliente+cLoja,'NUH_PERFIL') == '1'
	EndIf
EndIf

If lRet .And. cCampo == 'NVY_CCASO'

	If !Empty(oModelNVY:GetValue(cCampo))

		If cJCASO1 == "1"
			If !(Empty(cCliente) .Or. Empty(cLoja))
				lRet := ExistCPO('NVE', cCliente + cLoja + cCaso)
			EndIf
		Else
			If lRet
        cCliente  := oModelNVY:GetValue("NVY_CCLIEN")
        cLoja     := oModelNVY:GetValue("NVY_CLOJA")
				oModelNVY:LoadValue("NVY_DCLIEN",Posicione('SA1',1,xFilial('NVY')+cCliente + cLoja,"A1_NOME"))

				cGrup 		:= Posicione('SA1',1,xFilial('SA1')+cCliente + cLoja,"A1_GRPVEN")

				oModelNVY:LoadValue("NVY_CGRUPO", cGrup)
				oModelNVY:LoadValue("NVY_DGRUPO", Posicione('ACY',1,xFilial('ACY')+cGrup,"ACY_DESCRI"))
			EndIf
		EndIf

	EndIf

EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA049DESC
Função que exibe as descrições no Browse
Melhoria de performance na tela de abertura da pré-fatura

@Param  cCampo    Campo a ser tratado

@Return cRet	 		Descrição

@sample

@author Luciano Pereira dos Santos
@since 27/01/2017
@version 2.0
/*/
//-------------------------------------------------------------------
Function JA049DESC(cCampo)
Local cRet   := ""
Local oModel    := Nil
Local oModelNX1 := Nil
Local oModelNX0 := Nil

Do Case
  Case cCampo == "NVY_DGRUPO"
	If !Empty(NVY->NVY_CGRUPO)
		cRet := POSICIONE('ACY', 1,XFILIAL('ACY')+NVY->NVY_CGRUPO,'ACY_DESCRI')
	EndIf

  Case cCampo == "NVY_DCLIEN"
	oModel    := FWModelActive()
	If oModel != Nil .And. oModel:GetId() == "JURA202"
		oModelNX1 := oModel:GetModel('NX1DETAIL')
		cRet      := oModelNX1:GetValue('NX1_DCLIEN')
	Else
		cRet := POSICIONE('SA1',1,xFilial('SA1')+NVY->NVY_CCLIEN+NVY->NVY_CLOJA, 'A1_NOME' )
	EndIf

  Case cCampo == "NVY_DCASO"
	oModel    := FWModelActive()
	If oModel != Nil .And. oModel:GetId() == "JURA202"
		oModelNX1 := oModel:GetModel('NX1DETAIL')
		cRet      := oModelNX1:GetValue('NX1_DCASO')
	Else
		cRet := POSICIONE('NVE',1,xFilial('NVE')+NVY->NVY_CCLIEN+NVY->NVY_CLOJA+NVY->NVY_CCASO,'NVE_TITULO')
	EndIf

End Case

Return cRet



//-------------------------------------------------------------------
/*/ { Protheus.doc } JA049VERPRE
Rotina para validar se exite pré-fatura para a Despesa

@author Jacques Alves Xavier
@since 03/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA049VERPRE(cCodPre, oModel)
Local lRet     := .T.
Local cPartLog := JurUsuario(__CUSERID)
Local cStruct  := ""
Local lCobra   := .T.
Local lPrefPai := .F.
Local lCanc    := .F.

Default cCodPre := NVY->NVY_CPREFT

If oModel == Nil
	lCobra	:= NVY->NVY_COBRAR == "1"
Else
	If oModel:GetId() == 'JURA202'
		cStruct := 'NVYDETAIL'
	Else
		cStruct := 'NVYMASTER'
	EndIF
	lCobra	:= oModel:GetValue(cStruct, 'NVY_COBRAR') == "1"
EndIF

If Empty(cCodPre) .And. !Empty(NVY->NVY_CODPAI)
	cCodPre := JurGetDados("NVY",1,xFilial("NVY")+NVY->NVY_CODPAI, "NVY_CPREFT")
	lPrefPai := .T.
EndIf

If !Empty(cPartLog)

	If !Empty(cCodPre)
		If (JurGetDados("NUR",1,xFilial("NUR")+cPartLog,"NUR_LCPRE") == "1")
			If NX0->(dbSeek(xFilial('NX0') + cCodPre))
				If NX0->NX0_SITUAC $ '2|3|D|E'
					If !lPrefPai .and. !lCobra
						If oModel == Nil
							RecLock("NVY",.F.)
							NVY->NVY_CPREFT := ''
							NVY->(MsUnlock())

							//Grava na fila de sincronização a alteração
							If lJ170GRAVA
								J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
							EndIf
							lRet := .T.
						Else
							lRet := oModel:LoadValue(cStruct, 'NVY_CPREFT', '')
						EndIf

						If lRet
							JACanVinc('DP', cCodPre, NVY->NVY_COD, .T.)

							//Grava na fila de sincronização
							If lJ170GRAVA
								J170GRAVA("NVY", xFilial("NVY") + NVY->NVY_COD, "4")
							EndIf

							If JA144Quant( cCodPre ) <= 1  // Verifica se era o último lançamento da pré para cancelar
								If JA202CANPF( cCodPre )
									J202HIST('5', cCodPre, JurUsuario(__CUSERID))	//Insere o Histórico na pré-fatura
									If oModel:GetId() != 'JURA202' .and. !IsInCallStack("JURA143")
										ApMsgInfo(I18N(STR0088, {cCodPre})) //# "A pré-fatura #1 foi cancelada por não conter mais lançamentos."
									Else
										AutoGrLog(I18N(STR0088+CRLF, {cCodPre}))  //# "A pré-fatura #1 foi cancelada por não conter mais lançamentos."
									EndIf
									lCanc := .T.
								EndIf
							EndIf
						EndIf
					EndIf

					If lRet .And. !lCanc
						RecLock("NX0",.F.)
						NX0->NX0_SITUAC := '3'
						NX0->NX0_USRALT := cPartLog
						NX0->NX0_DTALT  := date()
						NX0->(MsUnlock())
					EndIf


				ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
					lRet := .F.
					JurMsgErro(STR0073) // "Não foi possível realizar as alterações, o lançamento possui Minuta!"

				ElseIf NX0->NX0_SITUAC == '4' //Definifivo
					lRet := .F.
					JurMsgErro(STR0064) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"

				ElseIf NX0->NX0_SITUAC $ 'C|F' // Em Revisão | Aguardando Sincronização
					lRet := .F.
					JurMsgErro(STR0091) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
				EndIf

			EndIf
		Else
			lRet := .F.
			JurMsgErro(STR0065) // "O participante não tem permissão para alterar despesas com Pré-faturas."
		EndIF
	Else
		If !lCobra
			JACanVinc('DP', cCodPre, NVY->NVY_COD, .T.)
		EndIf
	EndIf
Else
	JurMsgErro(STR0066) //"O usuário logado não esta relacionado a nenhum participante! Verifique."
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA49Cobrar
Rotina para validar a cobranca da  despesa.verificando todos os casos vinculados aos contratos
utilizada no gatilho do campo NVY_CTPDSP
@author Paulo Borges
@since 10-12-10
@version 1.0
/*/

Function JA49Cobrar(lPadrao)
Local oModel	:= FWModelActive()
Local cIdNVY    := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL",  "NVYMASTER" )
Local cClient   := NVY->NVY_CCLIEN
Local cLoja     := NVY->NVY_CLOJA
Local cCaso     := NVY->NVY_CCASO
Local cCtpDsp   := NVY->NVY_CTPDSP
Local cContrato := ''
Local xValue	    := '2'
Local aArea 	    := GetArea()
Local aAreaNRH	:= NRH->(GetArea())
Local aAreaNTK	:= NTK->(GetArea())
Local aNUT      := {}
Local nNUT      := 0

If !lPadrao
	cClient := oModel:GetValue(cIdNVY,"NVY_CCLIEN")
	cLoja 	:= oModel:GetValue(cIdNVY,"NVY_CLOJA")
	cCaso 	:= oModel:GetValue(cIdNVY,"NVY_CCASO")
	cCtpDsp	:= oModel:GetValue(cIdNVY,"NVY_CTPDSP")
EndIf

NRH->(DbSetOrder(1))
If NRH->(DbSeek(xFilial("NRH") + cCtpDsp))
	xValue := NRH->NRH_COBRAR
EndIf

If xValue <> '2'

	//Verifica todos os contratos amarrados ao caso
	NUT->(DbSetOrder(2))   //NUT_FILIAL+NUT_CCLIEN+NUT_CLOJA+NUT_CCASO
	NUT->(DbSeek(xFilial("NUT") + cClient + cLoja + cCaso))

	While NUT->(  NUT_CCLIEN+NUT_CLOJA+NUT_CCASO ) ==   cClient + cLoja + cCaso   .and. ! NUT->(eof() )
		aadd(aNUT,NUT->NUT_CCONTR)
		NUT->(dbskip())
	Enddo

	If !Empty(aNUT)
		For nNUT := 1 to len(aNUT)
			cContrato := aNUT[nNUT]
			//Varre todos os contrato vinculados ao caso e verifica se cobra a despesa
			NT0->(DbSetOrder(1))   //CONTRATO
			NT0->(DbSeek(xFilial("NT0")+ cContrato ))

			If NT0->NT0_DESPES == '1'   //COBRAR DESPESA
				NTK->(DbSetOrder(1)) // NTK_FILIAL+NTK_CCONTR+NTK_CTPDSP
				If NTK->(DbSeek(xFilial("NTK")+ cContrato + cCtpDsp))
					xValue   := "2" // Nao Cobravel
				Endif
				Exit
			Endif
		Next
	EndIf
EndIf

RestArea(aAreaNTK)
RestArea(aAreaNRH)
RestArea(aArea)

Return xValue


//-------------------------------------------------------------------
/*/{Protheus.doc} JA049VLCLI
função para validar os referências dos campos de cliente / loja / caso

@param 	cCampo  	Nome do campo que será validado
@Return cRet	 		Indica se a validação foi bem sucedida ou não( .T. / .F. )

@sample

@author Tiago Martins
@since 27/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA049VLCLI(cCampo)
Local lRet    := .T.
Local oModel  := FWModelActive()
Local cIdNVY  := IIf( oModel:GetId() == 'JURA202', "NVYDETAIL", "NVYMASTER" )
Local cClient := oModel:GetValue(cIdNVY,"NVY_CCLIEN")
Local cLoja   := oModel:GetValue(cIdNVY,"NVY_CLOJA")
Local cCaso   := oModel:GetValue(cIdNVY,"NVY_CCASO")

If !Empty(cClient) .and. !Empty(cLoja) .and. !Empty(cCaso)
	lRet := JAVLDCPLAN(cIdNVY, "NVY_CCLIEN", "NVY_CLOJA", "NVY_CCASO", cCampo,"NVE_LANDSP")
EndIf

If !lRet
	JurMsgErro(STR0068 + Chr(13) + Chr(10) + STR0069 + Chr(13) + Chr(10) + STR0070)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA049CM
Executa rotina ao comitar as alterações no Model

@author David G. Fernandes
@since 13/02/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA049CM(oModel)
Local lRet    := .T.
Local aCampos := {}

	If oModel:GetOperation() != MODEL_OPERATION_DELETE
		//Verifica se houve alteração no caso para ajustar / excluir a pré
		If	!Empty(FWFldGet('NVY_CPREFT')) .AND. ;
			(FWFldGet('NVY_CCLIEN')+FWFldGet('NVY_CLOJA')+FWFldGet('NVY_CCASO') <> NVY->NVY_CCLIEN + NVY->NVY_CLOJA + NVY->NVY_CCASO)

			JAALTCASO(FWFldGet('NVY_CPREFT'), "NVYMASTER" ,"NVY", FWFldGet('NVY_COD'), FWFldGet('NVY_CCLIEN'), FWFldGet('NVY_CLOJA'), FWFldGet('NVY_CCASO') )
		EndIf
	EndIf

	aAdd(aCampos,{NVY->NVY_CCLIEN, FWFldGet('NVY_CCLIEN')})
	aAdd(aCampos,{NVY->NVY_CLOJA, FWFldGet('NVY_CLOJA')})
	aAdd(aCampos,{NVY->NVY_CCASO, FWFldGet('NVY_CCASO')})
	aAdd(aCampos,{NVY->NVY_DATA, FWFldGet('NVY_DATA')})
	aAdd(aCampos,{NVY->NVY_CPREFT, FWFldGet('NVY_CPREFT')})

	JurShowPf('NVY', 'DP', oModel:GetOperation(), aCampos, FwFldGet('NVY_CTPDSP')) //Informa se o DP esta sendo tirada/colocada em um caso que possui pré-fatura

	lRet := FWFormCommit(oModel)

	//Fila de sincronização
	If lRet .And. lJ170GRAVA
		J170GRAVA(oModel,xFilial('NVY') + FWFldGet('NVY_COD'))
	Endif

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}  J049VlDDP()
Função para o Validar a Data da Despesa na pré-fatura.

@author Jacques Alves Xavier
@since 18/12/12
@version 1.0
*/
//-------------------------------------------------------------------
Function J049VlDDP()
Local lRet		  := .T.
Local oModel	  := FWModelActive()
Local cIdNVY    := IIf( IsJura202(), "NVYDETAIL",  "NVYMASTER" )
Local cAnoMes   := " "
Local dDataDP	  := CToD( '  /  /  ' )
Local dDtIniDP  := CToD( '  /  /  ' )
Local dDtFimDP	:= CToD( '  /  /  ' )
Local aArea			:= GetArea()
Local aAreaNX0	:= NX0->(GetArea())

dDataDP	 := oModel:GetValue(cIdNVY, "NVY_DATA")
cAnoMes  := JSToFormat(DToS(dDataDP), 'YYYYMM')

If IsJura202()
	dDtIniDP := oModel:GetValue("NX0MASTER", "NX0_DINIDP")
	dDtFimDP := oModel:GetValue("NX0MASTER", "NX0_DFIMDP")

	If (dDataDP < dDtIniDP) .or. (dDataDP > dDtFimDP)
		lRet := .F.
		JurMsgErro(STR0071+CRLF+STR0072) //## "A data esta fora do período de emissão da Pré-Fatura!" ### "Retire a Despesa da pré-fatura e altere sua data na tela de Despesas."
	EndIf
EndIf

RestArea(aAreaNX0)
RestArea(aArea)
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}  JCall143()
Função chamar a rotina JURA143 sem carregar as configurações de botão do XNU.

@author Jacques Alves Xavier
@since 21/02/2013
@version 1.0
*/
//-------------------------------------------------------------------
Function JCall143()
Local cAceAnt  := AcBrowse
Local cFunName := FunName()

	// JAX/Ernani: A linha abaixo serve liberar o acesso aos botões da Browse, para não manter a regra da tela JURA049 inserida no XNU.
	AcBrowse := Replicate("x",10)
	SetFunName( 'JURA143' ) // Isto serve para o filtro de tela ter sua própia configuração na JURA143

	JURA143()

	SetFunName( cFunName )
	AcBrowse := cAceAnt

Return

//-------------------------------------------------------------------
/*{Protheus.doc} JA49CasNam
Gatilho preencher o campo Nome cliente

@author Rafael Rezende Costqa
@since 13/06/13
@version 1.1
/*/
//-------------------------------------------------------------------
Function JA49CasNam()
Local cRet    	  := ""
Local oModel  	  := FWModelActive()
Local aArea      := GetArea()
Local cClien      := oModel:GetValue("NVYMASTER", "NVY_CCLIEN")
Local cLoja       := oModel:GetValue("NVYMASTER", "NVY_CLOJA")


If !Empty(cClien) .and. !Empty(cLoja)
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	SA1->(dbGoTop())

	If ( ("SA1")->(dbSeek(xFilial("SA1") + cClien + cLoja )) )
		cRet := SA1->A1_NOME
	EndIf

EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} JA49CasGrp
Gatilho preencher o campo Descrição de Grupo

@author Rafael Rezende Costqa
@since 13/06/13
@version 1.1
/*/
//-------------------------------------------------------------------
Function JA49CasGrp()
Local cRet    	  := ""
Local oModel  	  := FWModelActive()
Local aArea      := GetArea()
Local cClien     := oModel:GetValue("NVYMASTER", "NVY_CCLIEN")
Local cLoja      := oModel:GetValue("NVYMASTER", "NVY_CLOJA")


If !Empty(cClien) .and. !Empty(cLoja)

	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	SA1->(dbGoTop())

	If ( ("SA1")->(dbSeek(xFilial("SA1") + cClien + cLoja )) )
		cRet := SA1->A1_GRPVEN
	EndIf

	If !Empty(Alltrim(cRet))
		dbSelectArea("ACY")
		ACY->(dbSetOrder(1))		// ACY_FILIAL+ACY_GRPVEN
		ACY->(dbGoTop())

		If ( ("ACY")->(dbSeek(xFilial("ACY") + cRet )) )
			cRet := ACY->ACY_GRPVEN
		Else
			cRet := ''
		EndIf

	EndIF

EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J049LastUP()
Rotina verificar a atualização de dicionario

@author Luciano Pereira dos Santos
@since 05/02/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J049LastUp()
Local bCampo  := { |cCampo| SX3->(DbSetOrder(2)), SX3->(DbSeek(cCampo))}
Local lRet    := Eval(bCampo, 'NX1_CIDIO')
Local cProg   := "JURA049"
Local cNumUpd := "97"

If !lRet
	ApMsgStop(I18N(STR0095, {cProg, cNumUpd})) //"Para utilizar a versão mais recente do programa #1 execute a atualização de dicionário #2."
EndIf

Return lRet

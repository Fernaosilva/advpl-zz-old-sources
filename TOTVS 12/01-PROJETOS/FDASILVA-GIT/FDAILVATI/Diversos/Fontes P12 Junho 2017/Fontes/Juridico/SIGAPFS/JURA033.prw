#Include "JURA033.Ch"
#Include "Protheus.Ch"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA033
Cadastro de Faturas Adicionais

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA033()

Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('NVV')
oBrowse:SetDescription(STR0001) //'Fatura Adicional'
oBrowse:DisableDetails()
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'PesqBrw'         OPERATION 1 ACCESS 0 //'Pesquisar'
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.JURA033' OPERATION 2 ACCESS 0 //'Visualizar'
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.JURA033' OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.JURA033' OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.JURA033' OPERATION 5 ACCESS 0 //'Excluir'
ADD OPTION aRotina TITLE STR0007 ACTION 'VIEWDEF.JURA033' OPERATION 8 ACCESS 0 //'Imprimir'

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definicao do Modelo de Dados

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local bAvaNVVCab := {|xAux| !AllTrim(xAux) $ 'NVV_SALDOD\NVV_SALDOH\NVV_SALDOT'}
Local bAvaNVVRod := {|xAux|  AllTrim(xAux) $ 'NVV_SALDOD\NVV_SALDOH\NVV_SALDOT'}

Local oStrNVVCab := FWFormStruct(1, 'NVV', bAvaNVVCab)
Local oStrNVVRod := FWFormStruct(1, 'NVV', bAvaNVVRod)
Local oStrNVWDet := FWFormStruct(1, 'NVW')
Local oStrNWDFat := FWFormStruct(1, 'NWD')
Local oStrNXGDiv := FWFormStruct(1, 'NXG')
Local oStrNVNEnc := FWFormStruct(1, 'NVN')
Local oModel

oStrNVVCab:RemoveField("NVV_TKRET")
oStrNVWDet:RemoveField("NVW_CODFAD")
oStrNVWDet:RemoveField("NVW_DTAEMI")
oStrNWDFat:RemoveField("NWD_CFTADC")
oStrNXGDiv:RemoveField("NXG_CFATAD")
oStrNVNEnc:RemoveField("NVN_CFATAD")
oStrNVNEnc:RemoveField("NVN_CCONTR")
oStrNVNEnc:RemoveField("NVN_CCONTR")
oStrNVNEnc:RemoveField("NVN_CLIPG")
oStrNVNEnc:RemoveField("NVN_LOJPG")


oModel := MPFormModel():New('JURA033', /*Prevalidacao*/, {|oAux| J033PosVal(oAux)}, /*bCommit*/, /*bCancel*/)

oModel:AddFields('NVVMASTERCAB', /*cOwner*/, oStrNVVCab)
oModel:AddGrid('NVWDETAIL', 'NVVMASTERCAB', oStrNVWDet, {|oGrid,nLine, cAction | J033Atual(oGrid, nLine, cAction )} /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid('NWDDETAIL', 'NVVMASTERCAB', oStrNWDFat, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddFields('NVVMASTERROD', 'NVVMASTERCAB', oStrNVVRod)
oModel:AddGrid('NXGDETAIL', 'NVVMASTERCAB', oStrNXGDiv, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid('NVNDETAIL', 'NXGDETAIL', oStrNVNEnc, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:SetRelation('NVVMASTERROD', {{'NVV_FILIAL', 'xFilial("NVV")'}, {'NVV_COD'   , 'NVV_COD'} }, NVV->(IndexKey(1)))
oModel:SetRelation('NVWDETAIL'   , {{'NVW_FILIAL', 'xFilial("NVW")'}, {'NVW_CODFAD', 'NVV_COD'} }, NVW->(Indexkey(1)))
oModel:SetRelation('NWDDETAIL'   , {{'NWD_FILIAL', 'xFilial("NWD")'}, {'NWD_CFTADC', 'NVV_COD'} }, 'R_E_C_N_O_' )

oModel:SetRelation('NXGDETAIL'   , {{'NXG_FILIAL', 'xFilial("NXG")'}, {'NXG_CFATAD', 'NVV_COD'} }, NXG->(Indexkey(4)))
oModel:SetRelation('NVNDETAIL'   , {{'NVN_FILIAL', 'xFilial("NXG")'}, {'NVN_CFATAD', 'NVV_COD'}, {"NVN_CLIPG", 'NXG_CLIPG'}, {"NVN_LOJPG", 'NXG_LOJAPG'} }, NVN->(Indexkey(6)))

oModel:GetModel('NVWDETAIL'):SetUniqueLine( { "NVW_CCLIEN", "NVW_CLOJA", "NVW_CCASO" } )
oModel:GetModel('NVNDETAIL'):SetUniqueLine( { "NVN_CCONT" } )

oModel:SetDescription(STR0001)	 // 'Fatura Adicional'

oModel:GetModel('NVVMASTERCAB'):SetDescription(STR0009) //'Dados de Fatura Adicional (Cab)'
oModel:GetModel('NVVMASTERROD'):SetDescription(STR0010) //'Dados de Fatura Adicional (Rod)'
oModel:GetModel('NVWDETAIL'):SetDescription(STR0011) //'Casos x Fatura Adicional'
oModel:GetModel('NVWDETAIL'):SetDescription(STR0048) //'Encaminhamento de Faturas'

oModel:SetOnlyQuery('NVVMASTERROD', .T. )
oModel:GetModel('NWDDETAIL'):SetOnlyView ( .T. )

oStrNWDFat:SetProperty( '*', MODEL_FIELD_NOUPD, .T. ) 

oModel:SetOptional( "NWDDETAIL" , .T. )
oModel:SetOptional( "NVNDETAIL" , .T. )
oModel:SetOptional( "NVWDETAIL", .T. )
oModel:SetOptional( "NXGDETAIL", .T. )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definicao da Visualizacao de Dados (Formulario)

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local bAvaNVVCab := {|xAux| ! AllTrim(xAux) $ 'NVV_SALDOD\NVV_SALDOH\NVV_SALDOT'}
Local bAvaNVVRod := {|xAux| AllTrim(xAux) $ 'NVV_SALDOD\NVV_SALDOH\NVV_SALDOT'}

Local oStrNVVCab := FWFormStruct(2, 'NVV', bAvaNVVCab)
Local oStrNVVRod := FWFormStruct(2, 'NVV', bAvaNVVRod)
Local oStrNVWDet := FWFormStruct(2, 'NVW')
Local oStrNWDFat := FWFormStruct(2, 'NWD')
Local oStrNXGDiv := FWFormStruct(2, 'NXG')
Local oStrNVNEnc := FWFormStruct(2, 'NVN')

Local oModel  := FWLoadModel('JURA033')
Local oView

oStrNVVCab:RemoveField("NVV_TKRET")
oStrNVVCab:RemoveField("NVV_CPART1")
oStrNVWDet:RemoveField('NVW_CODFAD')
oStrNVWDet:RemoveField("NVW_DTAEMI")
oStrNWDFat:RemoveField("NWD_CFTADC")
oStrNXGDiv:RemoveField("NXG_COD")
oStrNXGDiv:RemoveField("NXG_CFATAD")
oStrNXGDiv:RemoveField("NXG_FILA")
oStrNXGDiv:RemoveField("NXG_CPREFT")
oStrNXGDiv:RemoveField("NXG_CCONTR")
oStrNXGDiv:RemoveField("NXG_CFIXO")
oStrNVNEnc:RemoveField("NVN_CFATAD")
oStrNVNEnc:RemoveField("NVN_CCONTR")
oStrNVNEnc:RemoveField("NVN_CJCONT")
oStrNVNEnc:RemoveField("NVN_CLIPG")
oStrNVNEnc:RemoveField("NVN_LOJPG")
oStrNVNEnc:RemoveField("NVN_CPREFT")

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('VIEW_NVV_CAB', oStrNVVCab, 'NVVMASTERCAB')
oView:AddField('VIEW_NVV_ROD', oStrNVVRod, 'NVVMASTERROD')
oView:AddGrid('VIEW_NVW_DET', oStrNVWDet, 'NVWDETAIL')
oView:AddGrid('VIEW_NWD_DET', oStrNWDFat, 'NWDDETAIL')
oView:AddGrid('VIEW_NXG_DET', oStrNXGDiv, 'NXGDETAIL')
oView:AddGrid('VIEW_NVN_DET', oStrNVNEnc, 'NVNDETAIL')

oView:CreateFolder('FOLDER_01')
oView:AddSheet('FOLDER_01', 'ABA_01', "Fatura Adicional" ) //"Fatura Adicional"
oView:AddSheet('FOLDER_01', 'ABA_02', "Pagadores" ) //"Pagadores"


oView:CreateHorizontalBox('B1_SUPERIOR',  48,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('B1_MEIO',     42,,, 'FOLDER_01', 'ABA_01')
oView:CreateHorizontalBox('B1_INFERIOR', 10,,, 'FOLDER_01', 'ABA_01')

oView:CreateHorizontalBox('B1_PAGADORES',  50,,, 'FOLDER_01', 'ABA_02')
oView:CreateHorizontalBox('B1_ENCAMINHA',  50,,, 'FOLDER_01', 'ABA_02')
//oView:CreateHorizontalBox('SUPERIOR', 48)
//oView:CreateHorizontalBox('MEIO', 42)
//oView:CreateHorizontalBox('INFERIOR', 10)

oView:CreateFolder('FOLDER_02','B1_MEIO')
oView:AddSheet('FOLDER_02','ABA_NVW', STR0035) // Casos vinculados
oView:AddSheet('FOLDER_02','ABA_NWD', STR0036) // Faturamento da parcela

oView:CreateHorizontalBox("FORMFOLDER_NVW",100,,,'FOLDER_02','ABA_NVW')
oView:CreateHorizontalBox("FORMFOLDER_NWD",100,,,'FOLDER_02','ABA_NWD')

oView:CreateFolder('FOLDER_03','B1_ENCAMINHA')
oView:AddSheet('FOLDER_03','ABA_NVN', STR0048) // "Encaminhamento de faturas"

oView:CreateHorizontalBox("FORMFOLDER_NVN",100,,,'FOLDER_03','ABA_NVN')

oView:SetOwnerView('VIEW_NVV_CAB', 'B1_SUPERIOR')
oView:SetOwnerView('VIEW_NVW_DET', 'FORMFOLDER_NVW')
oView:SetOwnerView('VIEW_NWD_DET', 'FORMFOLDER_NWD')
oView:SetOwnerView('VIEW_NVV_ROD', 'B1_INFERIOR')
oView:SetOwnerView('VIEW_NXG_DET', 'B1_PAGADORES')
oView:SetOwnerView('VIEW_NVN_DET', 'FORMFOLDER_NVN')

oView:AddUserButton(STR0025, 'RECALC', {|oAux| J033RatNVW(oAux)})  // Rateio
oView:AddUserButton(STR0034, 'SDUAPPEND', {|oAux| J033CASOS(oAux)}) // Casos        

oView:AddIncrementField( 'NVNDETAIL', 'NVN_COD' )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} J033PrxPar
Calcula o proximo numero de parcela

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033PrxPar(cCodCli, cLojCli)
Local cCodPar := ""
Local aArea   := GetArea()
Local aAreSav := NVV->(GetArea())
Local oModel  := FwModelActive()
Local cFatAdi := ""

If !Empty(cCodCli) .and. !Empty(cLojCli)
	
	If oModel:GetID() == 'JURA033' // Se o cliente foi igual retorna o numero da parcela
		cFatAdi := oModel:GetValue("NVVMASTERCAB","NVV_COD")
		NVV->(dbSetOrder(1)) //NVV_FILIAL+NVV_COD+NVV_PARC
		If NVV->(dbSeek(xFilial('NVV') + cFatAdi))
			If NVV->(NVV_FILIAL + NVV_CCLIEN + NVV_CLOJA) == xFilial('NVV') + cCodCli + cLojCli
				cCodPar := NVV->NVV_PARC
			EndIf
		EndIf
	EndIf
	
	If Empty(cCodPar)
		cCodPar := StrZero(1, TamSX3('NVV_PARC')[1])
		NVV->(dbSetOrder(2)) //NVV_FILIAL+NVV_CCLIEN+NVV_CLOJA+NVV_PARC
		If NVV->(dbSeek(xFilial('NVV') + cCodCli + cLojCli))

			While ! NVV->(Eof()) .And. NVV->(NVV_FILIAL + NVV_CCLIEN + NVV_CLOJA) == xFilial('NVV') + cCodCli + cLojCli
							
				cCodPar := Soma1(NVV->NVV_PARC)
			
				NVV->(dbSkip())
			EndDo
		EndIf
		
	EndIf
EndIf


RestArea(aAreSav)
RestArea(aArea)

Return cCodPar

//-------------------------------------------------------------------
/*/{Protheus.doc} J033RecGrd
Recalcula Grid

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033RecGrd(oModel, cAction, nLine)
Local lRet			:= .T.
Local oModNVVCab := oModel:GetModel('NVVMASTERCAB')
Local oModNVWDet := oModel:GetModel('NVWDETAIL')

Local nRefDes := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORD'), IIf(oModNVVCab:GetValue('NVV_VALORD') > 0, 100, 0))
Local nRefHon := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORH'), IIf(oModNVVCab:GetValue('NVV_VALORH') > 0, 100, 0))
Local nRefTab := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORT'), IIf(oModNVVCab:GetValue('NVV_VALORT') > 0, 100, 0))

Local nConLin := 0
Local nVlrDes := 0
Local nVlrHon := 0
Local nVlrTab := 0

Local nLinAnt := oModNVWDet:GetLine()

Default cAction := ''
Default nLine   := 0

For nConLin := 1 To oModNVWDet:GetQtdLine()
	If !oModNVWDet:IsDeleted(nConLin) .And. !Empty(oModNVWDet:GetValue('NVW_CCASO',nConLin)) .And.;
		!(cAction == 'DELETE' .And. nConLin == nLine .And. !oModNVWDet:IsDeleted(nConLin))
		nVlrDes += oModNVWDet:GetValue('NVW_VALORD',nConLin)
		nVlrHon += oModNVWDet:GetValue('NVW_VALORH',nConLin)
		nVlrTab += oModNVWDet:GetValue('NVW_VALORT',nConLin)
	EndIf
Next nConLin  

If oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4
	IIF(lRet, lRet := oModel:SetValue('NVVMASTERROD','NVV_SALDOD', Round(nRefDes - nVlrDes, TamSX3('NVV_SALDOD')[2] )), )
	IIF(lRet, lRet := oModel:SetValue('NVVMASTERROD','NVV_SALDOH', Round(nRefHon - nVlrHon, TamSX3('NVV_SALDOH')[2] )), )
	IIF(lRet, lRet := oModel:SetValue('NVVMASTERROD','NVV_SALDOT', Round(nRefTab - nVlrTab, TamSX3('NVV_SALDOT')[2] )), )
EndIf

oModNVWDet:GoLine(nLinAnt)
       //1        2        3        4        5                  6                 7        8        9                  10
Return {nVlrDes, nVlrHon, nRefDes, nRefHon, nRefDes - nVlrDes, nRefHon - nVlrHon, nVlrTab, nRefTab, nRefTab - nVlrTab, lRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} J033RatNVW
Carrega Campos

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J033RatNVW(oView)

Local aArea   := GetArea()
Local aAreNUE := NUE->(GetArea())
Local aAreNVE := NVE->(GetArea())

Local oModNVVCab := oView:GetModel():GetModel('NVVMASTERCAB')
Local oModNVWDet := oView:GetModel():GetModel('NVWDETAIL')

Local nVlrDes := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORD'), IIf(oModNVVCab:GetValue('NVV_VALORD') > 0, 100, 0))
Local nVlrHon := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORH'), IIf(oModNVVCab:GetValue('NVV_VALORH') > 0, 100, 0))
Local nVlrTab := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORT'), IIf(oModNVVCab:GetValue('NVV_VALORT') > 0, 100, 0))

Local cTpDtTab := SuperGetMv('MV_JCONVLT',,'3')  //Indica o Tipo de Conversao de Lanc. Tabelados (1 - Data de Emissao / 2 - Data de Inclusao / 3 - Data de Conclusao)

Local nConLin := 0
Local nTotLin := 0
Local nLinAnt := oModNVWDet:GetLine()

Local nPos    := 0
Local nRatDes := 0
Local nRatHon := 0
Local nRatTab := 0
Local nTotDes := 0
Local nTotHon := 0
Local nTotTab := 0
Local nSomaTS    := 0
Local nSomaTB    := 0
Local nSomaDS    := 0
Local aParBox := {}
Local aRetPar := {}
Local nTipRat := 1
Local nForRat    := 1
Local nValTSCaso := 0
Local nValDsCaso := 0
Local nValTbCaso := 0
Local nTSFatAd   := 0
Local nDsFatAd   := 0
Local nTbFatAd   := 0
Local nRatTSCaso := 0
Local nRatDsCaso := 0
Local nRatTbCaso := 0
Local nTotRatTS  := 0
Local nTotRatDs  := 0
Local nTotRatTb  := 0
Local nMaxTS     := 0
Local nPosMaxTS  := 0
Local nMaxDs     := 0
Local nPosMaxDs  := 0
Local nMaxTb     := 0
Local nPosMaxTb  := 0
Local nUltCaso   := 0
Local aVlTSCaso  := {}
Local aVlDspCaso := {}
Local aVlTbCaso  := {}
Local lRet       := .T.
Local dLancTab

aAdd(aParBox,{3, STR0012, nTipRat, {STR0015,STR0014,STR0013,STR0051}, 50, "", .F.}) //"Tipo Rateio"###"Todos"(1)###"Time Sheet"(2)###"Despesa"(3)###"Tabelado"(4)###
aAdd(aParBox,{3, STR0052, nForRat, {STR0053,STR0054}, 100, "", .F.}) //"Forma de Rateio"###"Valor"(1)###"Quantidade"(2)

If ! ParamBox(aParBox, STR0016, @aRetPar,,,,,,,, .F., .F.) //"Pesquisa Direta"
	Return
EndIf

nTipRat := aRetPar[1]
nForRat := aRetPar[2]

If nForRat == 2 //Rateio pela quantidade de casos
	
	//Levantamento dos valores
	If ( (nTipRat == 1 .Or. nTipRat == 2) .And. (oModNVVCab:GetValue('NVV_VALORH') > 0) ) .Or.;
			( (nTipRat == 1 .Or. nTipRat == 3) .And. (oModNVVCab:GetValue('NVV_VALORD') > 0) )    .Or.;
			( (nTipRat == 1 .Or. nTipRat == 4) .And. (oModNVVCab:GetValue('NVV_VALORT') > 0) )
		For nConLin := 1 To oModNVWDet:GetQtdLine()
			oModNVWDet:GoLine(nConLin)
			If !oModNVWDet:IsDeleted() .And. !Empty(oModNVWDet:GetValue('NVW_CCASO'))
				nTotLin ++
			EndIf
		Next
		
		If nTotLin == 0
			JurMsgErro(STR0056) //"Não há casos para rateio na aba Casos Vinculados."
			lRet := .F.
		EndIf
		
		If lRet
			nRatDes := Round(IIf(nVlrDes == 0, 0, nVlrDes / nTotLin), 2)
			nRatHon := Round(IIf(nVlrHon == 0, 0, nVlrHon / nTotLin), 2)
			nRatTab := Round(IIf(nVlrTab == 0, 0, nVlrTab / nTotLin), 2)
			
			For nConLin := 1 To oModNVWDet:GetQtdLine()
				oModNVWDet:GoLine(nConLin)
				
				If Empty(oModNVWDet:GetValue('NVW_CCASO')) .Or. oModNVWDet:IsDeleted()
					Loop
				EndIf
				
				If nTipRat == 1 .Or. nTipRat == 2
					oModNVWDet:LoadValue('NVW_VALORH', nRatHon)
				EndIf
				
				If nTipRat == 1 .Or. nTipRat == 3
					oModNVWDet:LoadValue('NVW_VALORD', nRatDes)
				EndIf
				
				If nTipRat == 1 .Or. nTipRat == 4
					oModNVWDet:LoadValue('NVW_VALORT', nRatTab)
				EndIf
				
				nTotDes += oModNVWDet:GetValue('NVW_VALORD')
				nTotHon += oModNVWDet:GetValue('NVW_VALORH')
				nTotTab += oModNVWDet:GetValue('NVW_VALORT')
				
			Next
			
			For nConLin := 1 To oModNVWDet:GetQtdLine()
				oModNVWDet:GoLine(nConLin)
				If ( !Empty(oModNVWDet:GetValue('NVW_CCASO') ) .And. !(oModNVWDet:IsDeleted()) ) .And. ( nConLin > nUltCaso)
					nUltCaso := nConLin
				EndIf
			Next
			
			oModNVWDet:GoLine(nUltCaso)
			
			If (nVlrHon - nTotHon) <> 0 .and. (nTipRat == 1 .Or. nTipRat == 2)
				oModNVWDet:LoadValue('NVW_VALORH', nRatHon+(nVlrHon - nTotHon))
			Endif
			
			If (nVlrDes - nTotDes) <> 0 .and. (nTipRat == 1 .Or. nTipRat == 3)
				oModNVWDet:LoadValue('NVW_VALORD', nRatDes+(nVlrDes - nTotDes))
			Endif
			
			If (nVlrTab - nTotTab) <> 0 .and. (nTipRat == 1 .Or. nTipRat == 4)
				oModNVWDet:LoadValue('NVW_VALORT', nRatTab+(nVlrTab - nTotTab))
			Endif
			
		EndIf
	Else
		JurMsgErro(STR0055) //"Não há valores a serem rateados."
		lRet := .F.
	EndIf
	
Else //Rateio pelo valor pendente de cada caso
	
	//Levantamento dos valores
	If ( (nTipRat == 1 .Or. nTipRat == 2) .And. (oModNVVCab:GetValue('NVV_VALORH') > 0) ) .Or.;
			( (nTipRat == 1 .Or. nTipRat == 3) .And. (oModNVVCab:GetValue('NVV_VALORD') > 0) )    .Or.;
			( (nTipRat == 1 .Or. nTipRat == 4) .And. (oModNVVCab:GetValue('NVV_VALORT') > 0) )
		
		For nConLin := 1 To oModNVWDet:GetQtdLine()
			oModNVWDet:GoLine(nConLin)
			If !oModNVWDet:IsDeleted() .And. !Empty(oModNVWDet:GetValue('NVW_CCASO'))
				nTotLin ++
			EndIf
		Next
		
		If nTotLin == 0
			JurMsgErro(STR0056) //"Não há casos para rateio na aba Casos Vinculados."
			lRet := .F.
		EndIf
		
		If lRet
			For nConLin := 1 To oModNVWDet:GetQtdLine()
				oModNVWDet:GoLine(nConLin)
				
				If !oModNVWDet:IsDeleted() .And. !Empty(oModNVWDet:GetValue('NVW_CCASO'))
					
					NVE->(dbSetOrder(1)) //NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS+NVE_SITUAC
					NVE->(dbSeek(xFilial("NVE") + oModNVWDet:GetValue('NVW_CCLIEN') + oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')))
					
					While ! NVE->(Eof()) .And. NVE->(NVE_FILIAL+NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS) == xFilial("NVE") + oModNVWDet:GetValue('NVW_CCLIEN');
							+ oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')
						
						If NVE->NVE_COBRAV == "1" .And. NVE->NVE_ENCHON == "2"
							
							//Levanta os valores de TSs
							If ( (nTipRat == 1 .Or. nTipRat == 2) .And. (oModNVVCab:GetValue('NVV_VALORH') > 0) )
								
								NUE->(dbSetOrder(2)) //NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO+NUE_CPREFT
								NUE->(dbSeek(xFilial("NUE") + oModNVWDet:GetValue('NVW_CCLIEN') + oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')))
								
								nValTSCaso := 0
								While ! NUE->(Eof()) .And. NUE->(NUE_FILIAL+NUE_CCLIEN+NUE_CLOJA+NUE_CCASO) == xFilial("NUE") + oModNVWDet:GetValue('NVW_CCLIEN');
										+ oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')
									
									If NUE->NUE_SITUAC == '1' .And. (NUE->NUE_DATATS >= oModNVVCab:GetValue('NVV_DTINIH')) .And. (NUE->NUE_DATATS <= oModNVVCab:GetValue('NVV_DTFIMH'))
										
										lTSCob := JurTSCob(NUE->NUE_COD,NUE->NUE_CCLIEN,NUE->NUE_CLOJA,NUE->NUE_CCASO,NUE->NUE_CATIVI) //Indica se o TS é cobrável ou não
										
										If lTSCob
											If NUE->NUE_CMOEDA == oModNVVCab:GetValue('NVV_CMOE1')
												nValTSCaso += NUE->NUE_VALOR
											Else
												nValTSCaso += JA201FConv(oModNVVCab:GetValue('NVV_CMOE1'),NUE->NUE_CMOEDA,NUE->NUE_VALOR,"1",Date())[1]
											EndIf
										EndIf
									EndIf
									NUE->(dbSkip())
								EndDo
								Aadd(aVlTSCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, nValTSCaso})
								nTSFatAd += nValTSCaso
							EndIf
						Else
							Aadd(aVlTSCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, 0})
						EndIf
						
						If NVE->NVE_COBRAV == "1" .And. NVE->NVE_ENCDES == "2"
							
							//Levanta os valores de Despesa
							If ( (nTipRat == 1 .Or. nTipRat == 3) .And. (oModNVVCab:GetValue('NVV_VALORD') > 0) )
								
								NVY->(dbSetOrder(2)) //NVY_FILIAL+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO+NVY_CPREFT
								NVY->(dbSeek(xFilial("NVY") + oModNVWDet:GetValue('NVW_CCLIEN') + oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')))
								
								nValDsCaso := 0
								While ! NVY->(Eof()) .And. NVY->(NVY_FILIAL+NVY_CCLIEN+NVY_CLOJA+NVY_CCASO) == xFilial("NVY") + oModNVWDet:GetValue('NVW_CCLIEN');
										+ oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')
									
									If NVY->NVY_SITUAC == '1' .And. NVY->NVY_COBRAR == '1' .And. (NVY->NVY_DATA >= oModNVVCab:GetValue('NVV_DTINID')) .And. (NVY->NVY_DATA <= oModNVVCab:GetValue('NVV_DTFIMD'))
			              
			             			 	lDSCob := JurDSCob(NVY->NVY_COD,NVY->NVY_CCLIEN,NVY->NVY_CLOJA,NVY->NVY_CCASO,NVY->NVY_CTPDSP) //Indica se o tipo de despesa é cobrável ou não
			              
			              			If lDSCob		              
										If NVY->NVY_CMOEDA == oModNVVCab:GetValue('NVV_CMOE2')
											nValDsCaso += NVY->NVY_VALOR
										Else
											nValDsCaso += JA201FConv(oModNVVCab:GetValue('NVV_CMOE2'),NVY->NVY_CMOEDA,NVY->NVY_VALOR,"1",Date())[1]
										EndIf
									EndIf
									EndIf
									NVY->(dbSkip())
								EndDo
								Aadd(aVlDspCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, nValDsCaso})
								nDsFatAd += nValDsCaso
							EndIf
						Else
							Aadd(aVlDspCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, 0})
						EndIf
						
						If NVE->NVE_COBRAV == "1" .And. NVE->NVE_ENCTAB == "2"
							
							//Levanta os valores de Tabelado
							If ( (nTipRat == 1 .Or. nTipRat == 4) .And. (oModNVVCab:GetValue('NVV_VALORT') > 0) )
								
								NV4->(dbSetOrder(2)) //NV4_FILIAL+NV4_CCLIEN+NV4_CLOJA+NV4_CCASO+NV4_CPREFT
								NV4->(dbSeek(xFilial("NV4") + oModNVWDet:GetValue('NVW_CCLIEN') + oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')))
								
								nValTbCaso := 0
								While ! NV4->(Eof()) .And. NV4->(NV4_FILIAL+NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) == xFilial("NV4") + oModNVWDet:GetValue('NVW_CCLIEN');
										+ oModNVWDet:GetValue('NVW_CLOJA') + oModNVWDet:GetValue('NVW_CCASO')
									
									If cTpDtTab == "1"     //Data de Emissao
										dLancTab := NV4->NV4_DTLANC
									ElseIf cTpDtTab == "2" //Data de Inclusao
										dLancTab := NV4->NV4_DTINC
									Else                  //Data de Conclusão
										dLancTab := NV4->NV4_DTCONC
									EndIf
									
									If NV4->NV4_SITUAC == '1' .And. NV4->NV4_COBRAR == '1' .And. NV4->NV4_CONC == '1' .And. (NV4->NV4_DTCONC >= oModNVVCab:GetValue('NVV_DTINIT')) .And. ;
											(NV4->NV4_DTCONC <= oModNVVCab:GetValue('NVV_DTFIMT'))
										If NV4->NV4_CMOEH == oModNVVCab:GetValue('NVV_CMOE4')
											nValTbCaso += NV4->NV4_VLHFAT
										Else
											nValTbCaso += JA201FConv(oModNVVCab:GetValue('NVV_CMOE4'),NV4->NV4_CMOEH,NV4->NV4_VLHFAT,"1",dLancTab)[1]
										EndIf
									EndIf
									NV4->(dbSkip())
								EndDo
								Aadd(aVlTbCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, nValTbCaso})
								nTbFatAd += nValTbCaso
							EndIf
						Else
							Aadd(aVlTbCaso, {NVE->NVE_CCLIEN, NVE->NVE_LCLIEN, NVE->NVE_NUMCAS, 0})
						EndIf
						
						NVE->(dbSkip())
					EndDo
					
				EndIf
			Next
		EndIf
	Else
		JurMsgErro(STR0055) //"Não há valores a serem rateados."
		lRet := .F.
	EndIf
	
	//Carrega os valores dos casos respeitando o "Rateio em:" - Valor (1) ou Percentual (2)
	If lRet
		For nConLin := 1 To oModNVWDet:GetQtdLine()
			oModNVWDet:GoLine(nConLin)
			
			If Empty(oModNVWDet:GetValue('NVW_CCASO')) .Or. oModNVWDet:IsDeleted()
				Loop
			EndIf
			
			If ( nTipRat == 1 .Or. nTipRat == 2 )
				If (oModNVVCab:GetValue('NVV_VALORH') > 0)
					nPos := aScan(aVlTSCaso, {|x| x[1] == (oModNVWDet:GetValue('NVW_CCLIEN')) .And. x[2] == (oModNVWDet:GetValue('NVW_CLOJA')) ;
						.And. x[3] == (oModNVWDet:GetValue('NVW_CCASO')) } )
					
					If oModNVVCab:GetValue('NVV_TPRAT') == "1"
						nRatTSCaso := (oModNVVCab:GetValue('NVV_VALORH') * (aVlTSCaso[nPos][4] / nTSFatAd * 100 / 100 ) )
					Else
						nRatTSCaso := (aVlTSCaso[nPos][4] / nTSFatAd * 100)
					EndIf
					oModNVWDet:LoadValue('NVW_VALORH', Round(nRatTSCaso, 2) )
					nTotRatTS := nTotRatTS + Round(nRatTSCaso, 2)
				Else
					oModNVWDet:LoadValue('NVW_VALORH', 0)
				EndIf
			EndIf
			
			If ( nTipRat == 1 .Or. nTipRat == 3 )
				If (oModNVVCab:GetValue('NVV_VALORD') > 0)
					nPos := aScan(aVlDspCaso, {|x| x[1] == (oModNVWDet:GetValue('NVW_CCLIEN')) .And. x[2] == (oModNVWDet:GetValue('NVW_CLOJA')) ;
						.And. x[3] == (oModNVWDet:GetValue('NVW_CCASO')) } )
					
					If oModNVVCab:GetValue('NVV_TPRAT') == "1"
						nRatDsCaso := (oModNVVCab:GetValue('NVV_VALORD') * (aVlDspCaso[nPos][4] / nDsFatAd * 100 / 100 ) )
					Else
						nRatDsCaso := (aVlDspCaso[nPos][4] / nDsFatAd * 100)
					EndIf
					oModNVWDet:LoadValue('NVW_VALORD', Round(nRatDsCaso, 2))
					nTotRatDs := nTotRatDs + Round(nRatDsCaso, 2)
				Else
					oModNVWDet:LoadValue('NVW_VALORD', 0)
				EndIf
			EndIf
			
			If ( nTipRat == 1 .Or. nTipRat == 4 )
				If (oModNVVCab:GetValue('NVV_VALORT') > 0)
					nPos := aScan(aVlTbCaso, {|x| x[1] == (oModNVWDet:GetValue('NVW_CCLIEN')) .And. x[2] == (oModNVWDet:GetValue('NVW_CLOJA')) ;
						.And. x[3] == (oModNVWDet:GetValue('NVW_CCASO')) } )
					
					If oModNVVCab:GetValue('NVV_TPRAT') == "1"
						nRatTbCaso := (oModNVVCab:GetValue('NVV_VALORT') * (aVlTbCaso[nPos][4] / nTbFatAd * 100 / 100 ) )
					Else
						nRatTbCaso := (aVlTbCaso[nPos][4] / nTbFatAd * 100)
					EndIf
					oModNVWDet:LoadValue('NVW_VALORT', Round(nRatTbCaso,2))
					nTotRatTb := nTotRatTb + Round(nRatTbCaso, 2)
				Else
					oModNVWDet:LoadValue('NVW_VALORT', 0)
				EndIf
			EndIf
			
		Next
		
		//Ajusta a diferença do arredondamento
		
		If oModNVVCab:GetValue('NVV_TPRAT') == "1"
			If ( nTipRat == 1 .Or. nTipRat == 2 )
				If (oModNVVCab:GetValue('NVV_VALORH')) <> nTotRatTS
					
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORH') > 0 ) .And. ( oModNVWDet:GetValue('NVW_VALORH') > nMaxTS ) .And. !oModNVWDet:IsDeleted()
							nMaxTS    := oModNVWDet:GetValue('NVW_VALORH')
							nPosMaxTS := nConLin
						EndIf
					Next
					
					If nPosMaxTS > 0
						oModNVWDet:GoLine(nPosMaxTS)
						oModNVWDet:LoadValue('NVW_VALORH', Round(oModNVWDet:GetValue('NVW_VALORH')+((oModNVVCab:GetValue('NVV_VALORH')) - nTotRatTS),2))
					EndIf
					
				EndIf
			EndIf
			
			If ( nTipRat == 1 .Or. nTipRat == 3 )
				If (oModNVVCab:GetValue('NVV_VALORD')) <> nTotRatDs
					
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORD') > 0 ) .And. ( oModNVWDet:GetValue('NVW_VALORD') > nMaxDs ) .And. !oModNVWDet:IsDeleted()
							nMaxDs    := oModNVWDet:GetValue('NVW_VALORD')
							nPosMaxDs := nConLin
						EndIf
					Next
					
					If nPosMaxDs > 0
						oModNVWDet:GoLine(nPosMaxDs)
						oModNVWDet:LoadValue('NVW_VALORD', Round(oModNVWDet:GetValue('NVW_VALORD')+((oModNVVCab:GetValue('NVV_VALORD')) - nTotRatDs),2))
					EndIf
				EndIf
				
			EndIf
			
			If ( nTipRat == 1 .Or. nTipRat == 4 )
				If (oModNVVCab:GetValue('NVV_VALORT')) <> nTotRatTb
					
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORT') > 0 ) .And. ( oModNVWDet:GetValue('NVW_VALORT') > nMaxTb ) .And. !oModNVWDet:IsDeleted()
							nMaxTb    := oModNVWDet:GetValue('NVW_VALORT')
							nPosMaxTb := nConLin
						EndIf
					Next
					
					If nPosMaxTb > 0
						oModNVWDet:GoLine(nPosMaxTb)
						oModNVWDet:LoadValue('NVW_VALORT', Round(oModNVWDet:GetValue('NVW_VALORT')+((oModNVVCab:GetValue('NVV_VALORT')) - nTotRatTb),2))
					EndIf
				EndIf
				
			EndIf
		Else  //Quando for Percentual
			If ( nTipRat == 1 .Or. nTipRat == 2 )
				If (oModNVVCab:GetValue('NVV_VALORH')) <> 0
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORH') > 0 ) .And. !oModNVWDet:IsDeleted()
							nSomaTS += oModNVWDet:GetValue('NVW_VALORH')
							If (oModNVWDet:GetValue('NVW_VALORH')) > nMaxTS
								nMaxTS  := oModNVWDet:GetValue('NVW_VALORH')
								nPosMaxTS := nConLin
							EndIf
						EndIf
					Next
					
					If nSomaTS <> 100 .And. nPosMaxTS <> 0
						oModNVWDet:GoLine(nPosMaxTS)
						oModNVWDet:LoadValue('NVW_VALORH', Round(oModNVWDet:GetValue('NVW_VALORH')+(100-nSomaTS),2))
					EndIf
				EndIf
			EndIf
			If ( nTipRat == 1 .Or. nTipRat == 3 )
				If (oModNVVCab:GetValue('NVV_VALORD')) <> 0
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORD') > 0 ) .And. !oModNVWDet:IsDeleted()
							nSomaDS += oModNVWDet:GetValue('NVW_VALORD')
							If (oModNVWDet:GetValue('NVW_VALORD')) > nMaxDS
								nMaxDS  := oModNVWDet:GetValue('NVW_VALORD')
								nPosMaxDS := nConLin
							EndIf
						EndIf
					Next
					
					If nSomaDS <> 100 .And. nPosMaxDS <> 0
						oModNVWDet:GoLine(nPosMaxDS)
						oModNVWDet:LoadValue('NVW_VALORD', Round(oModNVWDet:GetValue('NVW_VALORD')+(100-nSomaDS),2))
					EndIf
				EndIf
			EndIf
			If ( nTipRat == 1 .Or. nTipRat == 4 )
				If (oModNVVCab:GetValue('NVV_VALORT')) <> 0
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If ( oModNVWDet:GetValue('NVW_VALORT') > 0 ) .And. !oModNVWDet:IsDeleted()
							nSomaTB += oModNVWDet:GetValue('NVW_VALORT')
							If (oModNVWDet:GetValue('NVW_VALORT')) > nMaxTB
								nMaxTB  := oModNVWDet:GetValue('NVW_VALORT')
								nPosMaxTB := nConLin
							EndIf
						EndIf
					Next
					
					If nSomaTB <> 100 .And. nPosMaxTB <> 0
						oModNVWDet:GoLine(nPosMaxTB)
						oModNVWDet:LoadValue('NVW_VALORT', Round(oModNVWDet:GetValue('NVW_VALORT')+(100-nSomaTB),2))
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

oModNVWDet:GoLine(nLinAnt)
J033RecGrd(oView:GetModel())

RestArea( aAreNVE)
RestArea( aAreNUE)
RestArea( aArea )

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} J033PosVal
Pos Validacao

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J033PosVal(oModel)

Local oModNVVCab := oModel:GetModel('NVVMASTERCAB')
Local oGridNVW 	:= oModel:GetModel('NVWDETAIL')
Local oGridNXG  := oModel:GetModel('NXGDETAIL')
Local nOperation := oModel:GetOperation()

Local aCpoHon 		:= {'NVV_DTINIH', 'NVV_DTFIMH', 'NVV_CMOE1', 'NVV_VALORH'}
Local aCpoDes 		:= {'NVV_DTINID', 'NVV_DTFIMD', 'NVV_CMOE2', 'NVV_VALORD'}
Local aCpoTab 		:= {'NVV_DTINIT', 'NVV_DTFIMT', 'NVV_CMOE4', 'NVV_VALORT'}
Local aVlrGrd 		:= {}

Local nVlrOk  := 0
Local nVlrNo  := 0
Local nLinha  := 0
Local nLinAnt := oGridNVW:GetLine()

Local lRetFun := .T.

Local cBanco   := ""
Local cAgencia := ""
Local cConta   := ""
Local nValDiv	:= 0

Local cSituac  := oModNVVCab:GetValue("NVV_SITUAC")

If nOperation == 4 .And. cSituac == '2'
	JurMsgErro(STR0037)  //"Não é permitido alterar uma fatura adicional que já foi faturada, operação cancelada!"
	lRetFun := .F.
Endif

If nOperation == 5
	lRetFun := JA033VE(oModel)
	If !lRetFun
		JurMsgErro(STR0026) // "A fatura adicional não pode ser excluída, pois existe faturamento/wo relacionados"
	Else
		lRetFun := .T.
	EndIf
EndIf

IF 	oModNVVCab:GetValue("NVV_VALORD") 	== 0 .And. ;
	oModNVVCab:GetValue("NVV_VALORH") 	== 0 .And. ;
	oModNVVCab:GetValue("NVV_VALORT") 	== 0 .And. ;
	oModNVVCab:GetValue("NVV_TRATS") 	== "2" .And. ;
	oModNVVCab:GetValue("NVV_TRADSP") 	== "2" .And. ;
	oModNVVCab:GetValue("NVV_TRALT") 	== "2"
	lRetFun := .F.
	JurMsgErro(STR0049) //### "É necessário informar um valor ou transferir os lançamentos do caso!"
EndIf

//Verifico os campos de Honorarios, ou tudo ou nada preenchido
If lRetFun
	nVlrOk  := 0
	nVlrNo  := 0

	aEval(aCpoHon, {|xAux| IIf(Empty(oModNVVCab:GetValue(xAux)), nVlrNo ++, nVlrOk ++)})

	If nVlrNo <> 0 .And. nVlrOk <> 0
		JurMsgErro(STR0017) //'Todos os campos relacionados a Honorarios devem ser preenchidos'
		lRetFun := .F.
	EndIf

EndIf

If oModNVVCab:GetValue("NVV_DSPCAS") == "2" //Se não cobrar as desp do caso

	//Verifico os campos de Despesas, ou tudo ou nada preenchido
	If lRetFun
		nVlrOk  := 0
		nVlrNo  := 0

		aEval(aCpoDes, {|xAux| IIf(Empty(oModNVVCab:GetValue(xAux)), nVlrNo ++, nVlrOk ++)})

		If nVlrNo <> 0 .And. nVlrOk <> 0
			JurMsgErro(STR0018) //'Todos os campos relacionados a Despesa devem ser preenchidos'
			lRetFun := .F.
		EndIf

	EndIf
EndIf
//Valida se transfere ou cobra as despesas do caso
If 	lRetFun .AND. ;
	(oModel:GetValue("NVVMASTERCAB","NVV_DSPCAS") == "1" .OR. oModel:GetValue("NVVMASTERCAB","NVV_TRADSP") == "1" .OR.  oModel:GetValue("NVVMASTERCAB","NVV_VALORD")>0 ) .AND.;
	(Empty(oModel:GetValue("NVVMASTERCAB","NVV_DTINID")) .OR. Empty(oModel:GetValue("NVVMASTERCAB","NVV_DTFIMD")) )
	JurMsgErro(STR0042) //"É preciso preencher a data de referência de despesas para trasferir as despesas ou cobrar as despesas do caso."
	lRetFun := .F.
EndIf

//Verifico os campos de Tabelados, ou tudo ou nada preenchido
If lRetFun
	nVlrOk  := 0
	nVlrNo  := 0

	aEval(aCpoTab, {|xAux| IIf(Empty(oModNVVCab:GetValue(xAux)), nVlrNo ++, nVlrOk ++)})

	If nVlrNo <> 0 .And. nVlrOk <> 0
		JurMsgErro(STR0050) //'Todos os campos relacionados a Tabelados devem ser preenchidos'
		lRetFun := .F.
	EndIf

EndIf



//Somatoria do Grid x Valores digitados
If lRetFun
	aVlrGrd := J033RecGrd(oModel)
	//   [1]     [2]       [3]     [4]      [5]                [6]                [7]      [8]      [9]
	// {nVlrDes, nVlrHon, nRefDes, nRefHon, nRefDes - nVlrDes, nRefHon - nVlrHon, nVlrTab, nRefTab, nRefTab - nVlrTab }
	If (oModNVVCab:GetValue('NVV_DSPCAS') == '2' .And. ;
		aVlrGrd[1] <> aVlrGrd[3]) .Or. ;
		aVlrGrd[2] <> aVlrGrd[4]  .Or. ;
		aVlrGrd[7] <> aVlrGrd[8]

		lRetFun := .F.
	EndIf

	If ! lRetFun
		If oModNVVCab:GetValue('NVV_TPRAT') == '1'
			JurMsgErro(STR0019) //'Soma de Despesa/Honorarios deve ser igual ao Valor de Referencia'
		Else
			JurMsgErro(STR0020) //'Soma de Despesa/Honorarios deve ser igual 100%'
		EndIf
	EndIf
EndIf

If lRetFun .And. !Empty(oModNVVCab:GetValue('NVV_CCONTR')) .And. !Empty(oModNVVCab:GetValue('NVV_CGRUPO')) .And. !Empty(oModNVVCab:GetValue('NVV_CCLIEN'))
	lRetFun := JU033VG('NVVMASTERCAB','NVV_CCONTR')
	If !lRetFun
		JurMsgErro(STR0022) // Não é possível vincular este contrato para o Grupo ou Cliente/Loja preenchido. Verifique!
	EndIf
EndIf

If lRetFun .And. (oModel:GetOperation() == 4 .Or. oModel:GetOperation() == 5) // Alteração ou Exclusão
	If !Empty(FWFldGet('NVV_CPREFT'))
		lRetFun := JA033VERPRE(FWFldGet('NVV_CPREFT'))  //Valida se a fatura adicional possui pré-fatura e valida
	EndIf
EndIf


If lRetFun
	For nLinha := 1 To oGridNVW:GetQtdLine()
		oGridNVW:goline(nLinha)
		If !oGridNVW:IsDeleted() .And. !Empty(oModel:GetValue('NVWDETAIL','NVW_CCASO'))
			lRetFun := JU033VCS('NVWDETAIL','NVW_CCASO')
			Exit
			//If !lRetFun
			//	JurMsgErro(STR0024) // "Caso não confere com o cliente digitado. Verifique!"
			//EndIf
		EndIf
	Next
EndIf

oGridNVW:goline(nLinAnt)

If lRetFun
	For nLinha := 1 To oGridNXG:GetQtdLine()
		oGridNXG:GoLine( nLinha )
		If !oGridNXG:IsDeleted( nLinha )
			nValDiv := nValDiv + oGridNXG:GetValue("NXG_PERCEN")

			If (nOperation == 3 .Or. nOperation == 4) .And. ;
				!Empty(oGridNXG:GetValue("NXG_CBANCO")) .And. !Empty(oGridNXG:GetValue("NXG_CAGENC")) .And. !Empty(oGridNXG:GetValue("NXG_CCONTA"))
				lRetFun := JURGETDADOS("SA6",1,XFILIAL("SA6")+oGridNXG:GetValue("NXG_CBANCO")+oGridNXG:GetValue("NXG_CAGENC")+oGridNXG:GetValue("NXG_CCONTA"),"A6_BLOCKED") == "2"
				If !lRetFun
					JurMsgErro(STR0043 + CRLF + STR0044 + oGridNXG:GetValue("NXG_CBANCO") + CRLF + STR0045 + oGridNXG:GetValue("NXG_CAGENC") + CRLF + STR0046 + oGridNXG:GetValue("NXG_CCONTA")) // "A conta corrente está Inativa e não pode ser usada para Faturamento!"
					Exit
				EndIf
			EndIf

			If oModel:IsFieldUpdated('NXGDETAIL','NXG_CLIPG') .or. oModel:IsFieldUpdated('NXGDETAIL','NXG_LOJAPG') 
				If !(lRetFun := J096VldCon(oModel))
					Exit
				EndIf
			EndIf

		EndIf
	Next

	If nValDiv <> 100.00
		lRetFun := .F.
		JurMsgErro(STR0047 + AllTrim(Str(nValDiv))) // "A soma dos pagadores deve ser igual a 100%. " +CRLF+ "Valor atual: "
	EndIf
EndIf

If lRetFun .And. nOperation != 5
	If Empty(oModel:GetValue("NVVMASTERCAB","NVV_CPART1"))
		JurMsgErro(STR0062) //"O revisor não foi preenchido. Verifique!" 
		lRetFun := .F.
	EndIf
EndIf

Return lRetFun

//-------------------------------------------------------------------
/*/{Protheus.doc} J033ValCpo
Valida Campos

@author Luciano Pereira dos Santos
@since 12/11/13
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033ValCpo()
Local oModel  := FwModelActive()
Local lRetFun := .T.
Local aArea   := GetArea()
Local aAreNUH := NUH->(GetArea())
Local aAreNT0 := NT0->(GetArea())


//NVV
If __ReadVar == 'M->NVV_CLOJA'
	If !Empty(oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN')) .And. !Empty(oModel:GetValue('NVVMASTERCAB','NVV_CLOJA'))
		If NUH->(DbSeek(xFilial("NUH") + oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN')+oModel:GetValue('NVVMASTERCAB', 'NVV_CLOJA') ))
			If NUH->NUH_PERFIL != '1'
				lRetFun := .F.
				JurMsgErro(STR0058) //"O código do cliente é somente pagador!"
			Else
				//Necessário para atualizar o grupo
				lRetFun := JAEXECPLAN("NVVMASTERCAB", "NVV_CGRUPO", "NVV_CCLIEN", "NVV_CLOJA", "", "NVV_CLOJA")
				
				If lRetFun
					lRetFun := oModel:LoadValue('NVVMASTERCAB','NVV_DGRUPO', JurGetDados("ACY",1,xFilial("ACY")+oModel:GetValue('NVVMASTERCAB','NVV_CGRUPO'), 'ACY_DESCRI'))
				EndIf
			EndIf
		Else
			lRetFun := .F.
			JurMsgErro(STR0057) //"Cliente e Loja inválidos!"
		EndIf
	EndIf
EndIF


If __ReadVar == 'M->NVV_CCONTR'
	NT0->(DbSetOrder(1))
	If NT0->(DbSeek(xFilial("NT0") + oModel:GetValue('NVVMASTERCAB','NVV_CCONTR')) )
		If !Empty(oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN')) .And. !Empty(oModel:GetValue('NVVMASTERCAB', 'NVV_CLOJA'))
			If NT0->(NT0_CCLIEN+NT0_CLOJA) != oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN')+oModel:GetValue('NVVMASTERCAB','NVV_CLOJA')
				lRetFun := .F.
				JurMsgErro(STR0038) //"O contrato informado possui cliente e loja diferente do informado na fatura adicional!"
			EndIf
		EndIf
	EndIf
EndIf

If __ReadVar == 'M->NVV_CPART1'
	lRetFun := J33RgBloq('NVV_CPART1',1) // Valida se o registro esta bloqueado atraves de ???_MSBLQL
EndIf

If __ReadVar == 'M->NVV_SIGLA1'
	lRetFun := J33RgBloq('NVV_SIGLA1',9) // Valida se o registro esta bloqueado atraves de ???_MSBLQL
EndIf

If __ReadVar == 'M->NVV_TPRAT'
	lRetFun := J033RecGrd(oModel)[10]
EndIf

If __ReadVar == 'M->NVV_DSPCAS'
	If oModel:GetValue('NVVMASTERCAB', 'NVV_DSPCAS') == '1'
		lRetFun := oModel:LoadValue('NVVMASTERCAB','NVV_TRADSP','1')
	EndIf
EndIf

//NVW
If __ReadVar == 'M->NVW_CCLIEN'
	lRetFun :=  ExistCpo('SA1', oModel:GetValue('NVWDETAIL', 'NVW_CCLIEN'),1)
EndIf

If __ReadVar == 'M->NVW_CLOJA'
	If !Empty(oModel:GetValue('NVWDETAIL', 'NVW_CCLIEN')) .And. !Empty(oModel:GetValue('NVWDETAIL','NVW_CLOJA'))
		
		If NUH->(DbSeek(xFilial("NUH") + oModel:GetValue('NVWDETAIL','NVW_CCLIEN')+oModel:GetValue('NVWDETAIL', 'NVW_CLOJA') ))
			If NUH->NUH_PERFIL != '1'
				lRetFun := .F.
				JurMsgErro(STR0058) //"O código do cliente é somente pagador!"
			Else
				
				lRetFun := JAEXECPLAN("NVWDETAIL", "", "NVW_CCLIEN", "NVW_CLOJA", "NVW_CCASO", "NVW_CLOJA")
				
			EndIf
		Else
			lRetFun := .F.
			JurMsgErro(STR0057) //"Cliente e Loja inválidos!"
		EndIf
		
	EndIf
EndIf


If __ReadVar == 'M->NVW_CCASO'
	
	lRetFun := JAEXECPLAN("NVWDETAIL", "", "NVW_CCLIEN", "NVW_CLOJA", "NVW_CCASO", "NVW_CCASO")
	
	If lRetFun .And. ! ExistCpo('NVE', oModel:GetValue('NVWDETAIL', 'NVW_CCLIEN') + oModel:GetValue('NVWDETAIL', 'NVW_CLOJA') + oModel:GetValue('NVWDETAIL', 'NVW_CCASO'), 1)
		lRetFun := .F.
	EndIf
	
	If lRetFun
		lRetFun := JU033VCS('NVWDETAIL','NVW_CCASO')
	EndIf
EndIf

If __ReadVar $ 'M->NVV_VALORD|M->NVV_VALORH|M->NVV_VALORT'
	lRetFun := J033RecGrd(oModel)[10]
EndIf

If __ReadVar $ 'M->NVW_VALORD|M->NVW_VALORH|M->NVW_VALORT'
	lRetFun := J033RecGrd(oModel)[10]
Endif

RestArea( aAreNT0)
RestArea( aAreNUH)
RestArea( aArea )

Return lRetFun
//-------------------------------------------------------------------
/*/{Protheus.doc} J033IniCpo
Inicializacao dos Campos

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033IniCpo(cCpoRef)
Local oModel   := FWModelActive()
Local cModelID := oModel:GetID()
Local xVlrCpo  := ''

Default cCpoRef := ''

If cModelID ==  'JURA033' //Só validar na rotina de Fat. Adicional
	//NVW
	If cCpoRef == 'NVW_DCASO'
		xVlrCpo := JurGetDados('NVE',1,xFilial('NVE')+NVW->(NVW_CCLIEN+NVW_CLOJA+NVW_CCASO), 'NVE_TITULO')
	EndIf
EndIf

Return xVlrCpo

//-------------------------------------------------------------------
/*/{Protheus.doc} J033FCliV
Filtro Cliente NVV

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033FCliV()
Local cRet := "@#@#"

If !Empty(FWfldGet("NVV_CGRUPO"))
	cRet := "@#SA1->A1_GRPVEN == '"+FWfldGet("NVV_CGRUPO")+"'@#"
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J033FCliW
Filtro Cliente NVW

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033FCliW()
Local cRet := "@#@#"
Local oModel

oModel := FWModelActive()

If ! Empty(oModel:GetValue('NVVMASTERCAB','NVV_CGRUPO'))
	cRet := "@#SA1->A1_GRPVEN == '"+oModel:GetValue('NVVMASTERCAB','NVV_CGRUPO')+"'@#"
Else
	cRet := "@#SA1->A1_COD == '"+oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN') +"' .AND. SA1->A1_LOJA == '" + oModel:GetValue('NVVMASTERCAB','NVV_CLOJA')+"'@#"
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J033FCasW
Filtro Caso NVW

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033FCasW()
Local cRet := "@#@#"

If GetMV('MV_JCASO1') == '1' .And. Empty(FwFldGet('NVV_CCLIEN'))
	cRet := "@#'1'=='2'@#"
Else

	If !Empty(FwFldGet('NVW_CCLIEN')) .And. !Empty(FwFldGet('NVW_CLOJA'))
		cRet := "@#NVE->NVE_CCLIEN == '" + FwFldGet('NVW_CCLIEN') + "' .AND. NVE->NVE_LCLIEN == '" + FwFldGet('NVW_CLOJA')+ "'@#"
	ElseIf !Empty(FwFldGet('NVV_CGRUPO'))
		cRet := "@#NVE->NVE_CGRPCL == '"+FwFldGet('NVV_CGRUPO')+"'@#"
	ElseIf !Empty(FwFldGet('NVV_CCLIEN')) .And. !Empty(FwFldGet('NVV_CLOJA'))
		cRet := "@#NVE->NVE_CCLIEN == '" + FwFldGet('NVV_CCLIEN') + "' .AND. NVE->NVE_LCLIEN == '" + FwFldGet('NVV_CLOJA')+ "'@#"
	Else
		cRet := "@#@#"
	EndIf
EndIf

Return cRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA033QRY
Monta a query de Contratos que podem ser exibidos pela consulta padrão ou
podem ser permitidos na digitação na Junção de Contratos

@Param cAliasF3   Tabela de pesquisa

@Return cQuery	 	Query montada

@author Jacques Alves Xavier
@since 22/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA033QRY(cAliasF3)
Local cQuery := ''
Local oModel := Nil

oModel := FWModelActive()

if cAliasF3 == 'NT0'
	cQuery := "SELECT NT0.NT0_COD, NT0.NT0_NOME, NT0.NT0_CGRPCL, NT0.NT0_CCLIEN, NT0.NT0_CLOJA, NT0.R_E_C_N_O_  NT0RECNO "
	cQuery +=       " FROM "+RetSqlName("NT0")+" NT0 "
	cQuery +=       " WHERE NT0.D_E_L_E_T_ = ' ' "
	cQuery +=         " AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) + "' "
	If !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CGRUPO"))
		cQuery +=     " AND NT0.NT0_CGRPCL = '"  + M->NVV_CGRUPO + "' "
	ElseIf !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CCLIEN"))
		cQuery +=     " AND NT0.NT0_CCLIEN = '"  + M->NVV_CCLIEN + "' "
		cQuery +=     " AND NT0.NT0_CLOJA = '"  + M->NVV_CLOJA + "' "
	EndIf
EndIf

If cAliasF3 == 'SA1'
	cQuery := "SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_GRPVEN, SA1.R_E_C_N_O_  SA1RECNO "
	cQuery +=       " FROM "+RetSqlName("SA1")+" SA1 "
	cQuery +=       " WHERE SA1.D_E_L_E_T_ = ' ' "
	cQuery +=         " AND SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' "
	If !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CGRUPO"))
		cQuery +=     " AND SA1.A1_GRPVEN = '"  + M->NVV_CGRUPO + "' "
	Else
		cQuery +=     " AND SA1.A1_COD = '"  + M->NVV_CCLIEN + "' "
	EndIf
EndIf

If cAliasF3 == 'NVE'
	cQuery := " SELECT NVE_CCLIEN, NVE_CCLIEN, NVE_NUMCAS, NVE.R_E_C_N_O_  NVERECNO "
	cQuery +=       " FROM "+RetSqlName("NVE")+" NVE "
	cQuery +=       " WHERE NVE.D_E_L_E_T_ = ' ' "
	cQuery +=         " AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "' "
	cQuery +=         " AND NVE.NVE_CCLIEN = '"  + FwFldGet('NVW_CCLIEN') + "' "
	cQuery +=         " AND NVE.NVE_LCLIEN = '"  + FwFldGet('NVW_CLOJA') + "' "
EndIf

If 'NUT' $ cAliasF3
	If cAliasF3 == 'NUT1'
		cQuery := "SELECT COUNT(*) QTDE "
	Else
		cQuery := "SELECT NUT_CCONTR, NUT_CCLIEN, NUT_CLOJA, NUT_CCASO "
	EndIf
	cQuery +=       " FROM "+RetSqlName("NUT")+" NUT "
	cQuery +=       " WHERE NUT.D_E_L_E_T_ = ' ' "
	cQuery +=         " AND NUT.NUT_FILIAL = '" + xFilial( "NUT" ) + "' "
	cQuery +=         " AND NUT.NUT_CCONTR = '" + FwFldGet('NVV_CCONTR') + "' "
EndIf

Return cQuery


//-------------------------------------------------------------------
/*/{Protheus.doc} JA033F3NT0
Monta a consulta padrão de Contratos com base no grupo de cliente ou cliente/loja
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample
Consulta padrão específica RD0ATV

@author Jacques Alves Xavier
@since 19/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA033F3NT0()
Local cRet     := "@#@#"
Local aArea    := GetArea()
Local aAreaNT0 := NT0->( GetArea() )
Local oModel   := FWModelActive()

If !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CGRUPO"))
	cRet := "@#NT0->NT0_CGRPCL == '"+M->NVV_CGRUPO+"'@#"
ElseIf !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CCLIEN"))
	cRet := "@#NT0->NT0_CCLIEN == '" + M->NVV_CCLIEN + "' .AND. NT0->NT0_CLOJA == '" + M->NVV_CLOJA+ "'@#"
EndIf

RestArea(aAreaNT0)
RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU033VG
Verifica se o valor do campo de contrato é válido quando o mesmo o digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de contrato a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
ExistChav("NVV",M->NVV_CCONTR,2).AND.ExistCpo('NT0',M->NVV_CCONTR,1).AND.JU033VG('NVVMASTERCAB','NVV_CCONTR')

@author Jacques Alves Xavier
@since 22/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU033VG(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JA033QRY('NT0')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NT0_COD == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
EndDo

If !lRet .And. !Empty(oModel:GetValue('NVVMASTERCAB','NVV_CGRUPO')) .And. !Empty(oModel:GetValue('NVVMASTERCAB','NVV_CCLIEN'))
	JurMsgErro(STR0022) // Não é possível vincular este contrato para o Grupo ou Cliente/Loja preenchido. Verifique!
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU033VC
Verifica se o valor do campo de cliente é válido quando o mesmo o digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Cliente a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
ExistChav("NVW",M->NVW_CCLIEN,2).AND.ExistCpo('SA1',M->NVW_CCLIEN,1).AND.JU033VC('NVWDETAIL','NVW_CCLIEN')

@author Jacques Alves Xavier
@since 22/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU033VC(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JA033QRY('SA1')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->A1_COD == IIf(cTipo == '1', cCampo, oModel:GetValue(cMaster,cCampo))
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
EndDo

If !lRet
	JurMsgErro(STR0023) // Grupo ou Cliente/Loja não confere com o digitado no cabeçalho. Verifique!
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JU033VCS
Verifica se o valor do campo de caso é válido quando o mesmo o digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	  Campo de contrato a ser verificado
@Return lRet	 	  .T./.F. As informações são válidas ou não

@sample
(Vazio().Or.J033ValCpo()).And.ExistChav('NVW',M->NVV_COD+JurMVal({'NVW_CCLIEN','NVW_CLOJA','NVW_CCASO'})).AND.JU033VCS('NVWDETAIL','NVW_CCASO')

@author Jacques Alves Xavier
@since 22/01/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JU033VCS(cMaster, cCampo, cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JA033QRY('NVE')
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NVE_NUMCAS == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
EndDo

If !lRet
	JurMsgErro(STR0024) // "Caso não confere com o cliente digitado. Verifique!"
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA033OK
Tudo OK do Model

@author Fabio Crespo Arruda
@since 29/05/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA033VE(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNWD := NWD->( GetArea() )

If oModel:GetOperation() == MODEL_OPERATION_DELETE

	NWD->( dbSetOrder(1) )
	NWD->( dbSeek(xFilial("NVW")+NVV->NVV_COD) )

	While !NWD->( EOF() ) .And. xFilial("NVW")+NWD->NWD_CFTADC == xFilial("NVV")+NVV->NVV_COD

		If NWD->NWD_SITUAC == "2" .Or. NWD->NWD_SITUAC == "3"
			lRet := .F.
			//				JurMsgErro(STR0026) // "A fatura adicional não pode ser excluída, pois existe faturamento/wo relacionados."
			Exit
		EndIF

		NWD->( dbSkip() )

	EndDo

EndIF

RestArea(aAreaNWD)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } JA033VERPRE
Rotina para validar se exite pré-fatura para a fatura adicional

@author Fabio Crespo Arruda
@since 07/06/10

@version 1.0
/*/
//-------------------------------------------------------------------
Function JA033VERPRE(cPreFat)
Local	lRet   := .T.
Local cLCPRE := Posicione ("NUR",1,xFilial("NUR")+JurUsuario(__CUSERID),"NUR_LCPRE")
Local aArea  := GetArea()

If cLCPRE == '1'
	NX0->(dbSeek(xFilial('NX0') + cPreFat))
	If NX0->NX0_SITUAC $ '2|3|D|E'
		RecLock("NX0",.F.)
		NX0->NX0_SITUAC := '3'
		NX0->NX0_USRALT := JurUsuario(__CUSERID)
		NX0->NX0_DTALT	:= date()
		NX0->(MsUnlock())

	ElseIf NX0->NX0_SITUAC $ '5|6|7|9|A|B' //Emitir Minuta | Minuta Emitida | Minuta Cancelada | Minuta Sócio | Minuta Sócio Emitida | Minuta Sócio Cancelada
		lRet := .F.
		JurMsgErro(STR0064) // "Não foi possível realizar as alterações, o lançamento possui minuta!"

	ElseIf NX0->NX0_SITUAC == '4' //'Definitivo'
		lRet := .F.
		JurMsgErro(STR0065) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em Definifivo!"

	ElseIf NX0->NX0_SITUAC $ 'C|F' // Em Revisão | Aguardando Sincronização
		lRet := .F.
		JurMsgErro(STR0063) // "Não foi possível realizar as alterações, o lançamento possui pré-fatura em processo de Revisão!"
	EndIf
Else
	lRet := .F.
	If !lRet
		JurMsgErro(STR0027) // Não foi possível realizar as alterações, o lançamento possui pré-fatura!
	EndIf
EndIf
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J033VLDCP
Rotina para validar se a conta corrente está ativa

@author David Fernandes
@since 29/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033VLDCP(cCampo)
Local lRet   := .T.

If cCampo == 'NVV_CCONTA'
	if !Empty(FwFldGet("NVV_CBANCO")) .AND. !Empty(FwFldGet("NVV_CAGENC")) .AND. !Empty(FwFldGet("NVV_CCONTA"))
		lRet := Posicione("SA6",1,XFILIAL("SA6")+FwFldGet("NVV_CBANCO")+FwFldGet("NVV_CAGENC")+FwFldGet("NVV_CCONTA"),"A6_BLOCKED") == "2"
		IF !lRet
			JurMsgErro(STR0028) // "Esta conta esta bloqueada!"
		EndIF
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/ { Protheus.doc } J033CASOS
Rotina para sugerir os casos do contrato

@author Jacques Alves Xavier
@since 14/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J033CASOS(oView)
Local aArea      := GetArea()
Local cMsg       := ""
Local nConLin    := 0
Local oModel     := oView:GetModel()
Local oModNVWDet := oModel:GetModel('NVWDETAIL')
Local nLinAnt    := oModNVWDet:GetLine()
Local cQuery     := ""
Local cQryRes    := GetNextAlias()
Local lRet       := .T.
Local lInclui    := .T.

If !Empty(FwFldGet("NVV_CCONTR"))
	
	If FwFldGet("NVV_SITUAC") == '1'
		
		cQuery := JA033QRY('NUT1')
		
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)
		
		(cQryRes)->( dbSelectArea( cQryRes ) )
		(cQryRes)->( dbGoTop() )
		
		If !(cQryRes)->QTDE > 0
			ApMsgInfo(STR0032 + FwFldGet("NVV_CCONTR")) //  "Não existem casos vinculados ao contrato: "
			lRet := .F.
		EndIf
		
		(cQryRes)->( dbcloseArea() )
		
		If lRet
			
			If ApMsgYesNo(I18N(STR0029, {FwFldGet("NVV_CCONTR")})) //"Deseja vincular os casos do contrato #1 na parcela de fatura adicional?"
				
				If !oModNVWDet:IsEmpty() .And. ApMsgYesNo(STR0030) //"Deseja apagar os caso(s) atualmente vinculado(s)?"
					For nConLin := 1 To oModNVWDet:GetQtdLine()
						oModNVWDet:GoLine(nConLin)
						If !oModNVWDet:IsDeleted()
							oModNVWDet:DeleteLine()
						EndIf
					Next
					oModNVWDet:GoLine(nLinAnt)
				EndIf
				
				oModNVWDet := oModel:GetModel('NVWDETAIL')
				
				cQuery := JA033QRY('NUT2')
				
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)
				
				(cQryRes)->( dbSelectArea( cQryRes ) )
				(cQryRes)->( dbGoTop() )
				
				While !(cQryRes)->( EOF() )
					
					If !oModNVWDet:IsEmpty()
						For nConLin := 1 to oModNVWDet:GetQtdLine()
							If !oModNVWDet:IsDeleted(nConLin) .And. ;
									oModNVWDet:GetValue("NVW_CCLIEN",nConLin)  == (cQryRes)->NUT_CCLIEN .And.;
									oModNVWDet:GetValue("NVW_CLOJA" ,nConLin)  == (cQryRes)->NUT_CLOJA .And.;
									oModNVWDet:GetValue("NVW_CCASO" ,nConLin)  == (cQryRes)->NUT_CCASO
								lInclui := .F.
								Exit
							EndIf
						Next
					Else
						lInclui := .T.
					EndIf
					
					If lInclui
						If !oModNVWDet:IsEmpty()
							oModNVWDet:AddLine()
						EndIf
						
						oModel:LoadValue("NVWDETAIL", "NVW_CCLIEN", (cQryRes)->NUT_CCLIEN)
						oModel:LoadValue("NVWDETAIL", "NVW_CLOJA",  (cQryRes)->NUT_CLOJA)
						oModel:LoadValue("NVWDETAIL", "NVW_DCLIEN", Posicione('SA1', 1, xFilial('SA1') + (cQryRes)->NUT_CCLIEN + (cQryRes)->NUT_CLOJA, 'A1_NOME'))
						oModel:LoadValue("NVWDETAIL", "NVW_CCASO",  (cQryRes)->NUT_CCASO)
						oModel:LoadValue("NVWDETAIL", "NVW_DCASO",  Posicione('NVE', 1, xFilial('NVE') + (cQryRes)->NUT_CCLIEN + (cQryRes)->NUT_CLOJA + (cQryRes)->NUT_CCASO, 'NVE_TITULO'))
					EndIf
					
					lInclui := .T.
					(cQryRes)->( dbSkip() )
				EndDo
				
				oModNVWDet:GoLine(nLinAnt)
				(cQryRes)->( dbcloseArea() )
			EndIf
		EndIf
	Else
		ApMsgInfo(STR0033) // "Não é possível alterar parcela de fatura adicional faturada!"
	EndIf
Else
	ApMsgInfo(STR0031) // "Favor especificar um contrato para referência!"
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA33Sald
Preenche os saldos na inicialização padrão dos campos

@Return cCampo	  Campo de saldo
@Return nValor	  Valor do saldo

@author Juliana Iwayama Velho
@since 08/12/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA33Sald(cCampo)
Local oModel
Local oModNVVCab
Local oModNVWDet

Local nRefDes
Local nRefHon
Local nRefTab

Local nConLin := 0
Local nVlrDes := 0
Local nVlrHon := 0
Local nVlrTab := 0
Local nValor  := 0

Local nLinAnt

If IsInCallStack( 'JURA033' )

	oModel     := FwModelActive()
	oModNVVCab := oModel:GetModel('NVVMASTERCAB')
	oModNVWDet := oModel:GetModel('NVWDETAIL')

	nRefDes := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORD'), IIf(oModNVVCab:GetValue('NVV_VALORD') > 0, 100, 0))
	nRefHon := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORH'), IIf(oModNVVCab:GetValue('NVV_VALORH') > 0, 100, 0))
	nRefTab := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORT'), IIf(oModNVVCab:GetValue('NVV_VALORT') > 0, 100, 0))

	nLinAnt := oModNVWDet:GetLine()

	For nConLin := 1 To oModNVWDet:GetQtdLine()
		If !oModNVWDet:IsDeleted(nConLin) .And. !Empty(oModNVWDet:GetValue('NVW_CCASO',nConLin))
			nVlrDes += oModNVWDet:GetValue('NVW_VALORD',nConLin)
			nVlrHon += oModNVWDet:GetValue('NVW_VALORH',nConLin)
			nVlrTab += oModNVWDet:GetValue('NVW_VALORT',nConLin)
		EndIf

	Next

	If oModel:GetOperation() == 4
		If cCampo = 'NVV_SALDOD'
			nValor :=  Round(IIf(nRefDes - nVlrDes < 0, 0, nRefDes - nVlrDes), JURX3INFO("NVV_SALDOD","X3_DECIMAL")) 
		ElseIf cCampo = 'NVV_SALDOH'
			nValor :=  Round(IIf(nRefHon - nVlrHon < 0, 0, nRefHon - nVlrHon), JURX3INFO("NVV_SALDOH","X3_DECIMAL"))
		ElseIf cCampo = 'NVV_SALDOT'
			nValor :=  Round(IIf(nRefTab - nVlrTab < 0, 0, nRefTab - nVlrTab), JURX3INFO("NVV_SALDOT","X3_DECIMAL"))
		EndIf
	EndIf

	oModNVWDet:GoLine(nLinAnt)

EndIf

Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc} J033QRY
Cadastro de Faturas Adicionais

@author TOTVS
@since --/--/--
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033QRY(cAliasF3)
Local cQuery := ''
Local oModel := Nil

oModel := FWModelActive()

if cAliasF3 == 'NT0'
	cQuery := "SELECT NT0.NT0_COD, NT0.NT0_NOME, NT0.NT0_CGRPCL, NT0.NT0_CCLIEN, NT0.NT0_CLOJA, NT0.R_E_C_N_O_  NT0RECNO "
	cQuery +=        " FROM "+RetSqlName("NT0")+" NT0 "
	cQuery +=        " WHERE NT0.D_E_L_E_T_ = ' ' "
	cQuery +=          " AND NT0.NT0_FILIAL = '" + xFilial( "NT0" ) + "' "
	If !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CGRUPO"))
		cQuery +=      " AND NT0.NT0_CGRPCL = '"  + M->NVV_CGRUPO + "' "
	ElseIf !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CCLIEN"))
		cQuery +=      " AND NT0.NT0_CCLIEN = '"  + M->NVV_CCLIENT + "' "
		cQuery +=      " AND NT0.NT0_CLOJA = '"  + M->NVV_CLOJA + "' "
	EndIf
EndIf

If cAliasF3 == 'SA1'
	cQuery := "SELECT SA1.A1_COD, SA1.A1_LOJA, SA1.A1_NOME, SA1.A1_GRPVEN, SA1.R_E_C_N_O_  SA1RECNO "
	cQuery +=        " FROM "+RetSqlName("SA1")+" SA1 "
	cQuery +=        " WHERE SA1.D_E_L_E_T_ = ' ' "
	cQuery +=          " AND SA1.A1_FILIAL = '" + xFilial( "SA1" ) + "' "
	If !Empty(oModel:GetValue("NVVMASTERCAB","NVV_CGRUPO"))
		cQuery +=      " AND SA1.A1_GRPVEN = '"  + M->NVV_CGRUPO + "' "
	Else
		cQuery +=      " AND SA1.A1_COD = '"  + M->NVV_CCLIEN + "' "
	EndIf
EndIf

If cAliasF3 == 'NVE'
	cQuery := "SELECT NVE_CCLIEN, NVE_CCLIEN, NVE_NUMCAS, NVE.R_E_C_N_O_  NVERECNO "
	cQuery +=        " FROM "+RetSqlName("NVE")+" NVE "
	cQuery +=        " WHERE NVE.D_E_L_E_T_ = ' ' "
	cQuery +=          " AND NVE.NVE_FILIAL = '" + xFilial( "NVE" ) + "' "
	cQuery +=          " AND NVE.NVE_CCLIEN = '"  + FwFldGet('NVW_CCLIEN') + "' "
	cQuery +=          " AND NVE.NVE_LCLIEN = '"  + FwFldGet('NVW_CLOJA') + "' "
EndIf

If 'NUT' $ cAliasF3
	If cAliasF3 == 'NUT1'
		cQuery := "SELECT COUNT(*) QTDE "
	Else
		cQuery := "SELECT NUT_CCONTR, NUT_CCLIEN, NUT_CLOJA, NUT_CCASO "
	EndIf
	cQuery +=        " FROM "+RetSqlName("NUT")+" NUT "
	cQuery +=        " WHERE NUT.D_E_L_E_T_ = ' ' "
	cQuery +=          " AND NUT.NUT_FILIAL = '" + xFilial( "NUT" ) + "' "
	cQuery +=          " AND NUT.NUT_CCONTR = '" + FwFldGet('NVV_CCONTR') + "' "
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} J033When
Regra de Preenchimento de Campos.

@author Clóvis Eduardo Teixeira
@since 02/06/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033When()
Local lRet   := .T.
Local oModel := FwModelActive()

	If lRet .And. (oModel:GetOperation() == 3 .OR. oModel:GetOperation() == 4)
		 If Empty(oModel:GetValue("NVVMASTERCAB","NVV_CCLIEN")) .Or. Empty(oModel:GetValue("NVVMASTERCAB","NVV_CLOJA"))
			lRet := .F.
		EndIf
	Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J33CliFil()
Valida se os campos de Cliente ou Loja estão em brancos

@author Rafael Rezende Costa
@since 14/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J33CliFil()
Local lRet   := .T.
Local oModel := FwModelActive()

	If (oModel:cID == 'JURA033')
		If Empty(oModel:GetValue("NVVMASTERCAB","NVV_CCLIEN")) .Or. Empty(oModel:GetValue("NVVMASTERCAB","NVV_CLOJA"))
				lRet := .F.
		EndIf
	EndIF
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J33RgBloq()
Função para verificar se o registro esta bloqueado ou não atraves
do "???_MSBLQL"

Sample: RegistroOk(cAlias,lMostraHelp, nPblql, nPblqd)
nPblql Posicao do campo  ???_MSBLQL caso não seja o padrão
nPblqd Posicao do campo ???_MSBLQD caso não seja o padrão 

@author Rafael Rezende Costa
@since 11/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J33RgBloq(cCampo,nOrdem)
Local lRet   := .T.
Local aArea  := GetArea()

DEFAULT cCampo := ''
DEFAULT nOrdem := 1
	
	If cCampo <> ''
		RD0->( DBSetOrder(nOrdem) )
		IF RD0->( dbSeek( xFilial( 'RD0' ) + FwFldGet(cCampo) ) )
			If !(RegistroOk('RD0',.F.))
				lRet   := .F.
				JurMsgErro(I18N(STR0059, {RetTitle(cCampo)}), RetTitle(cCampo))//"O participante informado no campo '#1' esta inativo!" 
			EndIF
		Else
			lRet   := .F.
			JurMsgErro(STR0060, RetTitle(cCampo)) //"Não existe registro relacionado a este código!" 
		EndIF
	EndIF

RestArea(aArea)
	
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J033VldPar()
Função para verificar se o paricipante do contrato esta bloqueado no 
gatilho do contrato "NVV_CCONTR"

@author Luciano Pereira dos Santos
@since 26/12/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033VldPar()
Local lRet   := .T.
Local aArea  := GetArea()
Local cPart  := JurGetDados("NT0",1,xFilial("NT0")+M->NVV_CCONTR,"NT0_CPART1") 

If !Empty(cPart)	
	RD0->(DbSetOrder(1) )
	If RD0->(DbSeek( xFilial( 'RD0' ) + cPart ))
		lRet := RegistroOk('RD0',.F.)
	Else
		lRet := .F.
	EndIF
	
	If !lRet
		ApMsgAlert(STR0061, RetTitle("NVV_SIGLA1")) //"O participante do contrato informado é inválido ou esta inativo!"
	EndIf
EndIf
 
RestArea(aArea)
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} J033Atual()
Rotina para atualizar o saldo a partir da pré-validação da linha.

@author Luciano Pereira dos Santos
@since 28/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J033Atual(oModelGrid,nLine, cAction)
Local lRet       := .T.
Local oModel     := FWmodelActivate()
Local oModNVVCab := oModel:GetModel('NVVMASTERCAB')
Local oModNVWDet := oModelGrid //oModel:GetModel('NVWDETAIL')

Local nRefDes := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORD'), IIf(oModNVVCab:GetValue('NVV_VALORD') > 0, 100, 0))
Local nRefHon := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORH'), IIf(oModNVVCab:GetValue('NVV_VALORH') > 0, 100, 0))
Local nRefTab := IIf(oModNVVCab:GetValue('NVV_TPRAT') == '1', oModNVVCab:GetValue('NVV_VALORT'), IIf(oModNVVCab:GetValue('NVV_VALORT') > 0, 100, 0))

Local nConLin := 0
Local nVlrDes := 0
Local nVlrHon := 0
Local nVlrTab := 0

Local nLinAnt := oModNVWDet:GetLine()

Default cAction := ''
Default nLine   := 0

For nConLin := 1 To oModNVWDet:GetQtdLine()
	If !Empty(oModNVWDet:GetValue('NVW_CCASO',nConLin)) .And.;
		(!(cAction == 'DELETE' .And. nConLin == nLine .And. !oModNVWDet:IsDeleted(nConLin)) .And.;
		!(nConLin != nLine .And. oModNVWDet:IsDeleted(nConLin))) .Or. (cAction == 'SETVALUE' .And. !oModNVWDet:IsDeleted(nConLin))
		
		nVlrDes += oModNVWDet:GetValue('NVW_VALORD',nConLin)
		nVlrHon += oModNVWDet:GetValue('NVW_VALORH',nConLin)
		nVlrTab += oModNVWDet:GetValue('NVW_VALORT',nConLin)
	EndIf
Next nConLin

If oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4
	IIF(lRet, lRet := oModel:LoadValue('NVVMASTERROD','NVV_SALDOD', Round(nRefDes - nVlrDes, TamSX3('NVV_SALDOD')[2] )), )
	IIF(lRet, lRet := oModel:LoadValue('NVVMASTERROD','NVV_SALDOH', Round(nRefHon - nVlrHon, TamSX3('NVV_SALDOH')[2] )), )
	IIF(lRet, lRet := oModel:LoadValue('NVVMASTERROD','NVV_SALDOT', Round(nRefTab - nVlrTab, TamSX3('NVV_SALDOT')[2] )), )
EndIf

oModNVWDet:GoLine(nLinAnt)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDSCob
Função para verificar se a despesa é cobrável ou não, considerando o tipo de 
despesa, o contrato e o cliente relacionados a ele. 

@Param    cCod       Código da despesa a ser verificado se é cobrável ou não
@Param    cCliente   Cliente
@Param    cLoja      Loja do cliente
@Param    cCaso      Caso
@Param    cTpDesp    Código do Tipo de Despesa

@author Cristina Cintra
@since 14/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurDSCob(cCod, cCliente, cLoja, cCaso, cTpDesp)
Local lCob	     := .T.
Local aArea	   := GetArea()
Local cAtNCCli := ""
Local cCobra   := ""

cCobra   := JurGetDados("NRH", 1, xFilial("NRH") + cTpDesp, "NRH_COBRAR") //Verifica se o tipo de despesa é cobrável
cAtNCCli := JurTpDspNC(cCliente, cLoja, cCaso, cTpDesp)                  //Verifica se o tipo de despesa está como não cobrável no contrato

If cCobra == "2" .Or. cAtNCCli == "2"
	lCob := .F.						
EndIf
					
RestArea( aArea )
Return lCob 

//-------------------------------------------------------------------
/*/{Protheus.doc}  JurTpDspNC()
Função para retornar se o tipo de despesa é cobrável ou não no contrato
vinculado ao caso.

@author Cristina Cintra
@since 14/10/14
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTpDspNC(cCliente, cLoja, cCaso, cTpDesp)
Local cSQL      := ""
Local aTpAtv    := {}
Local cTpDspNC  := ""

		cSQl := " SELECT NTK.NTK_CTPDSP  NTK_CTPDSP" + CRLF
	  cSQL += "   FROM " + RetSqlName("NUT") +" NUT, " + CRLF
	  cSQL += "        " + RetSqlName("NT0") +" NT0, " + CRLF
	  cSQL += "        " + RetSqlName("NTK") +" NTK " + CRLF
	  cSQL += "  WHERE NUT.NUT_FILIAL = '"+xFilial("NUT")+"'" + CRLF
	  cSQL += "    AND NT0.NT0_FILIAL = '"+xFilial("NT0")+"'" + CRLF
	  cSQL += "    AND NTK.NTK_FILIAL = '"+xFilial("NTK")+"'" + CRLF
	  cSQL += "    AND NUT.NUT_CCONTR = NT0.NT0_COD " + CRLF
	  cSQL += "    AND NUT.NUT_CCONTR = NTK.NTK_CCONTR " + CRLF
	  cSQL += "    AND NUT.NUT_CCLIEN = '" + cCliente +"' " + CRLF
	  cSQL += "    AND NUT.NUT_CLOJA  = '" + cLoja +"' " + CRLF
	  cSQL += "    AND NUT.NUT_CCASO  = '" + cCaso +"' " + CRLF
	  cSQL += "    AND NT0.NT0_DESPES = '1' " + CRLF
	  cSQL += "    AND NTK.NTK_CTPDSP = '" + cTpDesp +"' " + CRLF
	  cSQL += "    AND NUT.D_E_L_E_T_ = ' ' " + CRLF
	  cSQL += "    AND NT0.D_E_L_E_T_ = ' ' " + CRLF
	  cSQL += "    AND NTK.D_E_L_E_T_ = ' ' "

	  aTpAtv := JurSQL(cSQL, {"NTK_CTPDSP"})

	  If Empty(aTpAtv)
	    cTpDspNC := "1"
	  Else
	    cTpDspNC := "2"
	  EndIf

Return cTpDspNC

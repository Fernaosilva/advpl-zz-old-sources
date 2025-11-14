#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "WMSA101.CH"

#DEFINE WMSA10101 "WMSA10101"
#DEFINE WMSA10102 "WMSA10102"
#DEFINE WMSA10103 "WMSA10103"
#DEFINE WMSA10104 "WMSA10104"
#DEFINE WMSA10105 "WMSA10105"
#DEFINE WMSA10106 "WMSA10106"
#DEFINE WMSA10107 "WMSA10107"

Static lMarkAll := .T. //Indicador de marca/desmarca todos
Static nContTMP := 0   //Contador de Registros Marcados (ProcRegua)

//----------------------------------------------------------------------------------------------------------------------//
//-------------------------Rotina que efetua o reabastecimento nos enderecos de picking fixo----------------------------//
//-------------------------------e/ou enderecos de picking parcialmente preenchidos-------------------------------------//
//----------------------------------------------------------------------------------------------------------------------//
Function WMSA101()
Local aColsBrw := {}
Local aColsSX3 := {}
Local aSeeks   := {}
Local aRegra   := StrTokArr(Posicione('SX3',2,'DCF_REGRA','X3CBox()'),';')
Local nPos     := 0
Local bRegra   := Nil

Private oBrowse    := Nil
Private cAliasBrw  := GetNextAlias()
Private cMarca     := "X"	
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WMSA100()
	EndIf
	
	If !Pergunte("WMSA100",.T.) // Rever pergunte com o novo nome
		Return
	EndIf

	For nPos := 1 To Len(aRegra)
		aRegra[nPos] := StrTokArr(aRegra[nPos],'=')
	Next
	bRegra := {|| nPos := AScan(aRegra,{|x| x[1] == (cAliasBrw)->TP_REGRA}), Iif(nPos > 0, aRegra[nPos,2], '')}

	If !BrwQuery()
		Return
	EndIf
	AAdd(aColsBrw,{buscarSX3('BE_LOCAL'  ,,aColsSX3), "TP_LOCAL"  ,'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Armazem
	AAdd(aColsBrw,{buscarSX3('BE_LOCALIZ',,aColsSX3), "TP_LOCALIZ",'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Endereço
	AAdd(aColsBrw,{buscarSX3('BE_ESTFIS' ,,aColsSX3), "TP_ESTFIS" ,'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Prod./Fixo/Endereço
	AAdd(aColsBrw,{buscarSX3('BE_CODZON' ,,aColsSX3), "TP_CODZON" ,'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Zona Armaz.
	AAdd(aColsBrw,{buscarSX3('D14_PRODUT',,aColsSX3), "TP_PRODUTO",'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.T.,,,,,,,,1}) // Produto
	buscarSX3('D14_QTDEST',,aColsSX3)                                                                                           
	AAdd(aColsBrw,{/*Mesmo BF_QUANT*/        STR0007, "TP_NORMA"  ,'N',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Norma
	AAdd(aColsBrw,{/*Mesmo BF_QUANT*/        STR0008, "TP_QTDSALD",'N',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Qtd Saldo
	AAdd(aColsBrw,{/*Mesmo BF_QUANT*/        STR0009, "TP_QTDPREV",'N',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Qtd Prevista
	AAdd(aColsBrw,{/*Mesmo BF_QUANT*/        STR0010, "TP_QTDREAB",'N',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.F.,,,,,,,,1}) // Qtd Reabastecer
	AAdd(aColsBrw,{buscarSX3('DCF_REGRA' ,,aColsSX3), /*"TP_REGRA"*/bRegra  ,'C',aColsSX3[3],aColsSX3[4],Nil,1,,.T.,,,,,,,,1}) // Regra WMS
	AAdd(aColsBrw,{buscarSX3('D14_PRDORI',,aColsSX3), "TP_PRDORI" ,'C',aColsSX3[3],aColsSX3[4],aColsSX3[2],1,,.T.,,,,,,,,1}) // Produto Origem

	AAdd(aSeeks, {; // Armazém + Endereço + Produto
		AllTrim(aColsBrw[1][1])+' + '+AllTrim(aColsBrw[2][1])+' + '+AllTrim(aColsBrw[5][1]),;
		{;
			{'NNR',aColsBrw[1][3],aColsBrw[1][4],aColsBrw[1][5],aColsBrw[1][1],Nil},;
			{'SBE',aColsBrw[2][3],aColsBrw[2][4],aColsBrw[2][5],aColsBrw[2][1],Nil},;
			{'SB1',aColsBrw[5][3],aColsBrw[5][4],aColsBrw[5][5],aColsBrw[5][1],Nil} ;
		}})

	AAdd(aSeeks, {; // Produto
		AllTrim(aColsBrw[5][1]),;
		{;
			{'SB1',aColsBrw[5][3],aColsBrw[5][4],aColsBrw[5][5],aColsBrw[5][1],Nil} ;
		}})

	oBrowse:= FWMarkBrowse():New()
	oBrowse:SetDescription(STR0001)
	oBrowse:SetMenuDef("WMSA101")
	oBrowse:SetFields(aColsBrw)
	oBrowse:SetSeek(.T.,aSeeks)
	oBrowse:SetTemporary(.T.)
	oBrowse:SetAlias(cAliasBrw)
	oBrowse:SetFieldMark("TP_MARK")
	oBrowse:SetMark(cMarca,cAliasBrw,"TP_MARK")
	oBrowse:SetValid({||!Empty((cAliasBrw)->TP_PRODUTO)})
	oBrowse:SetAllMark({||BrwAllMark()})
	oBrowse:SetAfterMark({||Iif(oBrowse:IsMark(),nContTMP++,nContTMP--)})
	oBrowse:SetWalkThru(.F.)
	oBrowse:SetAmbiente(.F.)
	oBrowse:SetUseFilter(.T.)
	oBrowse:SetParam({|| RecarSel()})
	oBrowse:Activate()

	delTabTmp(cAliasBrw)
Return

//-------------------------------------------------------------------//
//-------------------------Função MenuDef----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
Local aRotina := {}

	ADD OPTION aRotina TITLE STR0025 ACTION 'AxPesqui'                     OPERATION 1 ACCESS 0 // Pesquisar
	ADD OPTION aRotina TITLE STR0002 ACTION 'StaticCall(WMSA101,ProcReab)' OPERATION 4 ACCESS 0 // Processar
	ADD OPTION aRotina TITLE STR0003 ACTION 'StaticCall(WMSA101,RecarSel)' OPERATION 3 ACCESS 0 // Selecionar
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.WMSA101'              OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.WMSA101'              OPERATION 4 ACCESS 0 // Alterar
Return aRotina

//--------------------------------------------------------------------//
//-------------------------Função ModelDef----------------------------//
//--------------------------------------------------------------------//
Static Function ModelDef()
Local aColsSX3 := {}
Local oStruct  := FWFormModelStruct():New()
Local oModel   := MPFormModel():New('WMSA101',,{|oModel| ValidModel(oModel)},{|| GravaDados()})
Local aRegra   := StrTokArr(Posicione('SX3',2,'DCF_REGRA','X3CBox()'),';')

   AAdd(aRegra," ")
	// Monta Struct da TEMP
	oStruct:AddTable(cAliasBrw, {'TP_LOCAL','TP_LOCALIZ','TP_PRODUTO'},STR0006)
	oStruct:AddIndex(1,'1','TP_LOCAL+TP_LOCALIZ+TP_PRODUTO',buscarSX3('BE_LOCAL',,aColsSX3) + '|' + buscarSX3('BE_LOCALIZ',,aColsSX3),'','',.T.)
	oStruct:AddIndex(2,'2','TP_PRODUTO'                    ,buscarSX3('BF_PRODUTO'                                        ,,aColsSX3),'','',.T.)

	oStruct:AddField(buscarSX3('BE_LOCAL'  ,,aColsSX3),aColsSX3[1],'TP_LOCAL'  ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStruct:AddField(buscarSX3('BE_LOCALIZ',,aColsSX3),aColsSX3[1],'TP_LOCALIZ','C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStruct:AddField(buscarSX3('BE_ESTFIS' ,,aColsSX3),aColsSX3[1],'TP_ESTFIS' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStruct:AddField(buscarSX3('BE_CODZON' ,,aColsSX3),aColsSX3[1],'TP_CODZON' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStruct:AddField(buscarSX3('D14_PRODUT',,aColsSX3),aColsSX3[1],'TP_PRODUTO','C',aColsSX3[3],aColsSX3[4],FwBuildFeature(STRUCT_FEATURE_VALID,"StaticCall(WMSA101,ValidField)"),{||WhenField('TP_PRODUTO')},Nil,.F.,,.F.,.F.,.T.)
	oStruct:AddField(buscarSX3('D14_PRDORI',,aColsSX3),aColsSX3[1],'TP_PRDORI' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	buscarSX3('D14_QUANT',,aColsSX3)
	oStruct:AddField(/*Mesmo BF_QUANT*/        STR0007,STR0007    ,'TP_NORMA'  ,'N',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.) // Norma
	oStruct:AddField(/*Mesmo BF_QUANT*/        STR0008,STR0008    ,'TP_QTDSALD','N',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.) // Qtd Saldo
	oStruct:AddField(/*Mesmo BF_QUANT*/        STR0009,STR0009    ,'TP_QTDPREV','N',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.) // Qtd Prev
	oStruct:AddField(/*Mesmo BF_QUANT*/        STR0010,STR0010    ,'TP_QTDREAB','N',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.) // Qtd Reab
	oStruct:AddField(buscarSX3('DCF_REGRA' ,,aColsSX3),aColsSX3[1],'TP_REGRA'  ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},aRegra,.F.,,.F.,.F.,.T.)

	oModel:AddFields('PKGMASTER', /*cOwner*/, oStruct)
	oModel:SetPrimaryKey({'TP_LOCAL','TP_LOCALIZ','TP_PRODUTO'})
	oModel:SetDescription(STR0001)
Return oModel

//-------------------------------------------------------------------//
//-------------------------Função ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()
Local aColsSX3 := {}
Local oModel   := FWLoadModel('WMSA101')
Local oView    := FWFormView():New()
Local oStruct  := FWFormViewStruct():New()
Local aRegra   := StrTokArr(Posicione('SX3',2,'DCF_REGRA','X3CBox()'),';')

	AAdd(aRegra," ")
	// Monta Struct da TEMP
	oStruct:AddField('TP_LOCAL'  ,'01',buscarSX3('BE_LOCAL'  ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,'NNR',.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStruct:AddField('TP_LOCALIZ','02',buscarSX3('BE_LOCALIZ',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,'SBE',.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStruct:AddField('TP_ESTFIS' ,'03',buscarSX3('BE_ESTFIS' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStruct:AddField('TP_CODZON' ,'04',buscarSX3('BE_CODZON' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStruct:AddField('TP_PRODUTO','05',buscarSX3('D14_PRODUT',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,'SB1',.T.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStruct:AddField('TP_PRDORI' ,'06',buscarSX3('D14_PRDORI',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	buscarSX3('D14_QTDEST',,aColsSX3)
	oStruct:AddField('TP_NORMA'  ,'07',/*Mesmo BF_QUANT*/        STR0007,STR0007    ,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.) // Norma
	oStruct:AddField('TP_QTDSALD','08',/*Mesmo BF_QUANT*/        STR0008,STR0008    ,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.) // Qtd Saldo
	oStruct:AddField('TP_QTDPREV','09',/*Mesmo BF_QUANT*/        STR0009,STR0009    ,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.) // Qtd Prev
	oStruct:AddField('TP_QTDREAB','10',/*Mesmo BF_QUANT*/        STR0010,STR0010    ,Nil,'GET',aColsSX3[2],Nil,Nil  ,.F.,Nil,Nil,Nil,Nil,Nil,.T.) // Qtd Reab
	oStruct:AddField('TP_REGRA'  ,'11',buscarSX3('DCF_REGRA' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil  ,.T.,Nil,Nil,aRegra,10,Nil,.T.)

	oView:SetModel(oModel)
	oView:AddField("VIEW_PKG",oStruct,"PKGMASTER")
	oView:CreateHorizontalBox("TELA",100)
	oView:SetOwnerView("VIEW_PKG","TELA")
	oView:SetDescription(STR0001)
	oView:SetAfterOkButton({|oModel| AfterOKView(oModel)})
	oView:SetCloseOnOk({||.T.})
Return oView

//-------------------------------------------------------------------------------//
//-------------------------Realiza validação do Model----------------------------//
//-------------------------------------------------------------------------------//
Static Function ValidModel(oModel)
Return .T.

Static Function GravaDados()
Local cPrdOri := Nil
	// Se o produto é filho
	DbSelectArea("D11")
	D11->(DbSetOrder(2))
	If D11->(dbSeek(xFilial("D11")+FwFldGet("TP_PRODUTO")))
		cPrdOri := D11->D11_PRDORI
	EndIf
	If !Empty(cPrdOri)
		If WmsMessage(STR0019,WMSA10107,4,,{STR0020,STR0021}) == 1 // Considerar saldo como produto ou componente do [VAR01]? // Produto // Componete
			cPrdOri := Nil
		EndIf
	EndIf
Return GravaTemp(,,,,FwFldGet("TP_PRODUTO"),FwFldGet("TP_QTDSALD"),FwFldGet("TP_NORMA"),FwFldGet("TP_QTDPREV"),FwFldGet("TP_QTDREAB"),2,cPrdOri)

//-------------------------------------------------------------------------------------------------------------//
//-------------------------Desmarca os registros onde não se tem informação de produto-------------------------//
//------------------------------e marca os registros onde essa informação existe-------------------------------//
//-------------------------------------------------------------------------------------------------------------//
Static Function AfterOKView(oModel)
Local cProduto := oModel:GetValue('PKGMASTER','TP_PRODUTO')
	If Empty(cProduto)
		If oBrowse:IsMark()
			oBrowse:SetValid({||.T.}) // Retira o evento de validação
			oBrowse:MarkRec() // Desmarca o registro
			oBrowse:SetValid({||!Empty((cAliasBrw)->TP_PRODUTO)}) // Recoloca o evento de validação
		EndIf
	Else
		If !oBrowse:IsMark()
			oBrowse:MarkRec() // Marca o registro
		EndIf
	EndIf
Return .T.
//---------------------------------------------------------------------------------------------------------//
//-------------------------Realiza busca dos dados que serão exibidos no Browse----------------------------//
//---------------------------------------------------------------------------------------------------------//
Static Function BrwAllMark()
Local aAreaAnt  := GetArea()
	lMarkAll := !lMarkAll
	nContTMP := 0
	(cAliasBrw)->(DbGoTop())
	While (cAliasBrw)->(!Eof())
		If !Empty((cAliasBrw)->TP_PRODUTO)
			RecLock(cAliasBrw,.F.)
			(cAliasBrw)->TP_MARK := Iif(lMarkAll,cMarca," ")
			MsUnlock()
			If !Empty((cAliasBrw)->TP_MARK)
				nContTMP++
			EndIf
		EndIf
		(cAliasBrw)->(DbSkip())
	EndDo
	(cAliasBrw)->(DbGoTop())
RestArea(aAreaAnt)
oBrowse:Refresh()
Return Nil
//---------------------------------------------------------------------------------------------------------//
//-------------------------Realiza busca dos dados que serão exibidos no Browse----------------------------//
//---------------------------------------------------------------------------------------------------------//
Static Function BrwQuery(lCriaTemp)
Local cQuery    := ""
Local cAliasQry := ""
Local cProduto  := ""
Local cPrdOri   := ""
Local nQtdSaldo := 0
Local nQtdPrev  := 0
Local nQtdNorma := 0
Local nQtdReab  := 0
Local lGeraReab := .T.
Local cLocAnt   := ""
Local cEndAnt   := ""

Default lCriaTemp := .T.
	If lCriaTemp
		If !CriaTemp()
			Return .F.
		EndIf
	EndIf
	nContTMP = 0
	cQuery := "SELECT SBE.BE_LOCAL,"
	cQuery +=       " SBE.BE_LOCALIZ,"
	cQuery +=       " SBE.BE_ESTFIS,"
	cQuery +=       " SBE.BE_CODZON,"
	cQuery +=       " SBE.BE_CODPRO,"
	cQuery +=       " D14.D14_PRODUT,"
	cQuery +=       " D14.D14_PRDORI,"
	cQuery +=       " D14.D14_QTDEST,"
	cQuery +=       " D14.D14_QTDEPR"
	cQuery +=  " FROM "+RetSqlName("SBE")+" SBE"
	cQuery += " INNER JOIN (SELECT D14_LOCAL," 
	cQuery +=                    " D14_ENDER,"
	cQuery +=                    " D14_PRODUT,"
	cQuery +=                    " D14_PRDORI,"
	cQuery +=                    " SUM(D14_QTDEPR) D14_QTDEPR,"
	cQuery +=                    " SUM(D14_QTDEST) D14_QTDEST"
	cQuery +=               " FROM "+RetSqlName("D14")+" D14"
	cQuery +=              " WHERE D14.D14_FILIAL = '"+xFilial("D14")+"'"
	cQuery +=                " AND (D14.D14_QTDEST + D14.D14_QTDEPR) > 0"
	cQuery +=                " AND D14.D_E_L_E_T_ = ' '"
	cQuery +=              " GROUP BY D14_LOCAL,"
	cQuery +=                       " D14_ENDER,"
	cQuery +=                       " D14_PRDORI,"
	cQuery +=                       " D14_PRODUT) D14"
	cQuery +=    " ON D14.D14_LOCAL = SBE.BE_LOCAL"
	cQuery +=   " AND D14.D14_ENDER = SBE.BE_LOCALIZ"
	cQuery += " INNER JOIN "+RetSqlName("DC8")+" DC8"
	cQuery +=    " ON DC8.DC8_FILIAL = '"+xFilial("DC8")+"'"
	cQuery +=   " AND DC8.DC8_CODEST = SBE.BE_ESTFIS"
	cQuery +=   " AND DC8.DC8_TPESTR = '2'"
	cQuery +=   " AND DC8.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SBE.BE_FILIAL = '"+xFilial("SBE")+"'"
	cQuery +=   " AND SBE.BE_LOCAL BETWEEN '"+ mv_par01 +"' AND '"+ mv_par02 +"'"   // Filtro de Armazem de/até
	cQuery +=   " AND SBE.BE_CODZON BETWEEN '"+ mv_par03 +"' AND '"+ mv_par04 +"'"  // Filtro de Zona de/até
	cQuery +=   " AND SBE.BE_LOCALIZ BETWEEN '"+ mv_par05 +"' AND '"+ mv_par06 +"'" // Filtro de Endereço de/até
	cQuery +=   " AND SBE.BE_CODPRO BETWEEN '"+ mv_par07 +"' AND '"+ mv_par08 +"'"  // Filtro de Produto de/até
	// Somente picking fixo
	If mv_par09 == 1 
	   cQuery += " AND SBE.BE_CODPRO <> ' '"
	EndIf
	cQuery +=   " AND SBE.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY SBE.BE_LOCAL,"
	cQuery +=          " SBE.BE_LOCALIZ,"
	cQuery +=          " SBE.BE_CODPRO,"
	cQuery +=          " D14.D14_PRDORI,"
	cQuery +=          " D14.D14_PRODUT"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	(cAliasQry)->(DbGoTop())
	While !(cAliasQry)->(Eof())
		lGeraReab := .T.
		cProduto := Iif(Empty((cAliasQry)->D14_PRODUT),(cAliasQry)->BE_CODPRO,(cAliasQry)->D14_PRODUT)
		cPrdOri  := Iif(Empty((cAliasQry)->D14_PRDORI),(cAliasQry)->BE_CODPRO,(cAliasQry)->D14_PRDORI)
		// Se o endereço possui saldo ou é especifico de um determinado produto
		If !Empty(cProduto)
			nQtdSaldo := (cAliasQry)->D14_QTDEST
			nQtdPrev := (cAliasQry)->D14_QTDEPR
			nQtdNorma := DLQtdNorma(cProduto, (cAliasQry)->BE_LOCAL, (cAliasQry)->BE_ESTFIS, /*cDesUni*/, /*lNUnit*/, (cAliasQry)->BE_LOCALIZ)
			// Deve verificar se o endereço já possui previsão de reabastecimento
			nQtdReab  := nQtdNorma - (nQtdSaldo + nQtdPrev)
			GravaTemp((cAliasQry)->BE_LOCAL,(cAliasQry)->BE_LOCALIZ,(cAliasQry)->BE_ESTFIS,(cAliasQry)->BE_CODZON,cProduto,nQtdSaldo,nQtdNorma,nQtdPrev,nQtdReab,,cPrdOri)
		Else
			// Grava apenas o endereço em branco para geração de reabastecimento
			GravaTemp((cAliasQry)->BE_LOCAL,(cAliasQry)->BE_LOCALIZ,(cAliasQry)->BE_ESTFIS,(cAliasQry)->BE_CODZON,Nil,0,0,0,0)
		EndIf
		// Se o endereço não é especifico para um produto, deve verificar se o mesmo é compartilhado
		If Empty((cAliasQry)->BE_CODPRO) .And. !Empty(cLocAnt+cEndAnt) .And.;
		   (cLocAnt+cEndAnt) != ((cAliasQry)->BE_LOCAL+(cAliasQry)->BE_LOCALIZ)
		   ChkEndDCP(cLocAnt,cEndAnt)
		EndIf 
	   cLocAnt := (cAliasQry)->BE_LOCAL
	   cEndAnt := (cAliasQry)->BE_LOCALIZ
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
	(cAliasBrw)->(DbGoTop())
	// Verifica se o ultimo endereço é compartilhado
	If !Empty(cLocAnt+cEndAnt)
	   ChkEndDCP(cLocAnt,cEndAnt)
	EndIf
	// Exclui os endereços que não precisam ser reabastecidos
	(cAliasBrw)->(DbGoTop())
	While !(cAliasBrw)->(Eof())
	   If !Empty((cAliasBrw)->TP_PRODUTO)
	      // Se não deve reabastecer nada para o endereço dele o mesmo
	      If (QtdComp((cAliasBrw)->TP_QTDREAB) <= QtdComp(0)) .Or.;
	         (QtdComp((cAliasBrw)->TP_QTDREAB) < QtdComp((cAliasBrw)->TP_NORMA * (mv_par10/100)))
	         RecLock(cAliasBrw,.F.)
	         (cAliasBrw)->(DbDelete())
	         MsUnlock(cAliasBrw)
	      EndIf
	   EndIf
	   (cAliasBrw)->(DbSkip())
	EndDo
	(cAliasBrw)->(__DBPack())
Return .T.

//--------------------------------------------------------------------------------//
//-------Verifica se o endereço é compartilhado via percentual de ocupação--------//
//--------------------------------------------------------------------------------//
Static Function ChkEndDCP(cLocal,cEndereco)
Local nQtdNorma := 0
   DCP->(DbSetOrder(1))
   If DCP->(DbSeek(cSeekDCP := xFilial('DCP')+cLocal+cEndereco,.F.))
      While DCP->(!Eof() .And. cSeekDCP==(xFilial('DCP')+DCP_LOCAL+DCP_ENDERE))
         // Se não foi informado o produto, não considera
         If Empty(DCP->DCP_CODPRO)
            DCP->(DbSkip())
            Loop
         EndIf 
         // Se ainda não existir na TEMP
         If (cAliasBrw)->(!MsSeek(DCP->(DCP_LOCAL+DCP_ENDERE+DCP_CODPRO),.F.))
            nQtdNorma := DLQtdNorma(DCP->DCP_CODPRO,DCP->DCP_LOCAL,DCP->DCP_ESTFIS, /*cDesUni*/, /*lNUnit*/,DCP->DCP_ENDERE)
            GravaTemp(DCP->DCP_LOCAL,DCP->DCP_ENDERE,DCP->DCP_ESTFIS,Posicione('SBE',1,xFilial('SBE')+DCP->DCP_LOCAL+DCP->DCP_ENDERE,'BE_CODZON'),DCP->DCP_CODPRO,0,nQtdNorma,0,nQtdNorma)
         EndIf 
         DCP->(DbSkip())
      EndDo
   EndIf
Return 

//----------------------------------------------------------------------------------------//
//-------------------------Grava os dados na tabela temporária----------------------------//
//----------------------------------------------------------------------------------------//
Static Function GravaTemp(cLocal,cEndereco,cEstFis,cCodZona,cProduto,nQtdSaldo,nQtdNorma,nQtdPrev,nQtdReab,nAcao,cPrdOri)
Default nAcao = 1
Default cPrdOri := cProduto
	If nAcao == 1
		RecLock(cAliasBrw,.T.)
		(cAliasBrw)->TP_MARK    := Iif(!Empty(cProduto),cMarca," ")
		(cAliasBrw)->TP_LOCAL   := cLocal
		(cAliasBrw)->TP_LOCALIZ := cEndereco
		(cAliasBrw)->TP_ESTFIS  := cEstFis
		(cAliasBrw)->TP_CODZON  := cCodZona
		(cAliasBrw)->TP_PRODUTO := cProduto
		(cAliasBrw)->TP_PRDORI  := cPrdOri
		(cAliasBrw)->TP_NORMA   := nQtdNorma
		(cAliasBrw)->TP_QTDSALD := nQtdSaldo
		(cAliasBrw)->TP_QTDPREV := nQtdPrev
		(cAliasBrw)->TP_QTDREAB := nQtdReab
		(cAliasBrw)->TP_REGRA   := ''
		(cAliasBrw)->TP_ALTPRD  := Iif(!Empty(cProduto),"N","S")
		MsUnlock(cAliasBrw)
		If !Empty((cAliasBrw)->TP_MARK)
			nContTMP++
		EndIf
	ElseIf nAcao == 2
	   RecLock(cAliasBrw,.F.)
		(cAliasBrw)->TP_PRODUTO := cProduto
		(cAliasBrw)->TP_NORMA   := nQtdNorma
		(cAliasBrw)->TP_QTDSALD := nQtdSaldo
		(cAliasBrw)->TP_QTDPREV := nQtdPrev
		(cAliasBrw)->TP_QTDREAB := nQtdReab
		(cAliasBrw)->TP_REGRA   := FwFldGet("TP_REGRA")
		(cAliasBrw)->TP_PRDORI  := cPrdOri
		(cAliasBrw)->(MsUnlock())
	EndIf

Return .T.

//-----------------------------------------------------------------------------//
//-------------------------Cria a tabela temporária----------------------------//
//-----------------------------------------------------------------------------//
Static Function CriaTemp()
Local aColsSX3 := {}
Local aColsBrw  := {}

	/*Coluna de marcação*/             AAdd(aColsBrw,{"TP_MARK"   ,"C",          1,          0})
	buscarSX3("BE_LOCAL"  ,,aColsSX3); AAdd(aColsBrw,{"TP_LOCAL"  ,"C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("BE_LOCALIZ",,aColsSX3); AAdd(aColsBrw,{"TP_LOCALIZ","C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("BE_ESTFIS" ,,aColsSX3); AAdd(aColsBrw,{"TP_ESTFIS" ,"C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("BE_CODZON" ,,aColsSX3); AAdd(aColsBrw,{"TP_CODZON" ,"C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("D14_PRODUT",,aColsSX3); AAdd(aColsBrw,{"TP_PRODUTO","C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("D14_PRODUT",,aColsSX3); AAdd(aColsBrw,{"TP_PRDORI" ,"C",aColsSX3[3],aColsSX3[4]})
	buscarSX3("D14_QTDEST",,aColsSX3); AAdd(aColsBrw,{"TP_NORMA"  ,"N",aColsSX3[3],aColsSX3[4]})
  /*As mesmas informações do saldo*/  AAdd(aColsBrw,{"TP_QTDSALD","N",aColsSX3[3],aColsSX3[4]})
  /*As mesmas informações do saldo*/  AAdd(aColsBrw,{"TP_QTDPREV","N",aColsSX3[3],aColsSX3[4]})
  /*As mesmas informações do saldo*/  AAdd(aColsBrw,{"TP_QTDREAB","N",aColsSX3[3],aColsSX3[4]})
	buscarSX3("DCF_REGRA" ,,aColsSX3); AAdd(aColsBrw,{"TP_REGRA"  ,"C",aColsSX3[3],aColsSX3[4]})
	/*Coluna oculta auxiliar*/         AAdd(aColsBrw,{"TP_ALTPRD" ,"C",          1,          0})

	// Cria tabelas temporárias
	criaTabTmp(aColsBrw,{'TP_LOCAL+TP_LOCALIZ+TP_PRODUTO','TP_PRODUTO'},cAliasBrw)
Return .T.
//-----------------------------------------------------------------------------------------------------------//
//-------------------------Validação que seta se é possível alteração do registro----------------------------//
//-----------------------------------------------------------------------------------------------------------//
Static Function WhenField(cField)
	Do Case
	Case cField == "TP_PRODUTO"
		Return Iif((cAliasBrw)->TP_ALTPRD=="N",.F.,.T.)
	EndCase
Return .T.
//---------------------------------------------------------------------------------//
//-------------------------Realiza validação do Produto----------------------------//
//---------------------------------------------------------------------------------//
Static Function ValidField()
Local lRet      := .T.
Local cField    := SubStr(ReadVar(),4)
Local cProduto  := ""
Local cCodZona  := ""
Local nQtdNorma := 0
Local nQtdReab  := 0
Local nQtdMax   := 0
	Do Case
	Case cField == "TP_PRODUTO"
		cProduto := FwFldGet("TP_PRODUTO")
		If Empty(cProduto)
			FWFldPut('TP_NORMA',0)
			FWFldPut('TP_QTDREAB',0)
			Return .T.
		EndIf
		// Valida se o produto existe
		If !ExistCpo('SB1',cProduto)
			Return .F.
		EndIf
		// Valida se o produto é pai
		DbSelectArea('D11')
		D11->(DbSetOrder(3))
		If D11->(MsSeek(xFilial("D11")+cProduto,.F.))
			WmsMessage(WmsFmtMsg(STR0011,{{"[VAR01]",cProduto}}),WMSA10101,5 /*MSG_HELP*/) // Produto [VAR01] possui controle de componente no WMS (D11).
			lRet := .F.
		EndIf
		// Valida se o complemento do produto existe
		DbSelectArea('SB5')
		SB5->(DbSetOrder(1))
		If (SB5->(!MsSeek(xFilial('SB5')+cProduto,.F.)))
			WmsMessage(WmsFmtMsg(STR0012,{{"[VAR01]",cProduto}}),WMSA10102,5/*MSG_HELP*/) // Produto [VAR01] não cadastrado nos dados adicionais do produto (SB5).
			lRet := .F.
		Else
			cCodZona := SB5->B5_CODZON
		EndIf
		SB5->(DbCloseArea())
		If lRet .And. Empty(cCodZona)
			WmsMessage(WmsFmtMsg(STR0013,{{"[VAR01]",cProduto}}),WMSA10103,5/*MSG_HELP*/) // Produto [VAR01] não possui zona de armazenagem informada (SB5).
			lRet := .F.
		EndIf
		If lRet .And. cCodZona != M->TP_CODZON
			// Deve validar se existe uma zona alternativa
			DbSelectArea('DCH')
			DCH->(DbSetOrder(1)) // DCH_FILIAL+DCH_CODPRO+DCH_CODZON
			If DCH->(!MsSeek(xFilial('DCH')+cProduto+M->TP_CODZON,.F.))
				WmsMessage(WmsFmtMsg(STR0014,{{"[VAR01]",cProduto},{"[VAR02]",M->TP_CODZON}}),WMSA10104,5/*MSG_HELP*/) // Produto [VAR01] não pode ser armazenado na zona de armazenagem [VAR02].
				lRet := .F.
			EndIf
			DCH->(DbCloseArea())
		EndIf
		// Se o produto foi validado deve buscar as informações do mesmo
		If lRet
			nQtdNorma := DLQtdNorma(cProduto, M->TP_LOCAL, M->TP_ESTFIS, /*cDesUni*/, /*lNUnit*/, M->TP_LOCALIZ)
			FWFldPut('TP_NORMA',nQtdNorma)
			FWFldPut('TP_QTDREAB',nQtdNorma)
		EndIf
   	Case cField == "TP_QTDREAB"
   	   nQtdReab := FwFldGet("TP_QTDREAB")
   	   // Na inclusão de um produto em um endereço vazio, deve validar a quantidade informada contra a norma
   	   If (cAliasBrw)->TP_ALTPRD == 'S' 
   	      nQtdNorma := DLQtdNorma(M->TP_PRODUTO, M->TP_LOCAL, M->TP_ESTFIS, /*cDesUni*/, /*lNUnit*/, M->TP_LOCALIZ)
   	      If nQtdNorma < nQtdReab
   	      		 WmsMessage(WmsFmtMsg(STR0015,{{"[VAR01]",Str(nQtdNorma)}}),WMSA10105,5/*MSG_HELP*/) // Valor inválido! A quantidade para reabastecimento deste endereço não pode ser superior a [VAR01].
               lRet := .F.
            EndIf   
         // Senão, deve validar a quantidade informada contra o que foi calculado automaticamente pelo sistema 
      	Else
      	   nQtdMax := (cAliasBrw)->TP_NORMA - (cAliasBrw)->TP_QTDSALD - (cAliasBrw)->TP_QTDPREV
      	   If QtdComp(nQtdMax) < QtdComp(nQtdReab)
      	   		 WmsMessage(WmsFmtMsg(STR0015,{{"[VAR01]",Str(nQtdMax)}}),WMSA10106,5/*MSG_HELP*/) //"Valor inválido! A quantidade para reabastecimento deste endereço não pode ser superior a [VAR01]."
               lRet := .F.
            EndIf   	  
         EndIf
	EndCase
Return lRet
//--------------------------------------------------------------------------------------------------//
//-------------------------Chama a função que processa o reabastecimento----------------------------//
//--------------------------------------------------------------------------------------------------//
Static Function ProcReab()
	If nContTMP <= 0
		WmsMessage(STR0018,,1) // Selecione ao menos um item	 para processar o reabastecimento.
	Else
		// Chamada da função é feita desta forma para que apareça na tela a régua de progressão
		Processa({|| ProcReab01()},STR0001,OemToAnsi(STR0016),.T.) // Reabastecimento // Processando Reabastecimento...
	EndIf
Return
//-------------------------------------------------------------------------------//
//-------------------------Processa o Reabastecimento----------------------------//
//-------------------------------------------------------------------------------//
Static Function ProcReab01()
Local aAreaAnt   := GetArea()	
Local lRet       := .T.
Local cServReab  := ""
Local aMsgLog    := {}
Local nCntMsg    := 0
Local nCont      := 0
Local oRegraConv := WMSBCCRegraConvocacao():New()
Local oOrdServ   := WMSDTCOrdemServicoExecute():New()
Local oAbastece  := WMSBCCAbastecimento():New()
Local cMensagem  := ""
	// Atribui servico
	cServReab := oAbastece:oOrdServ:oServico:FindReabas()
	If Empty(cServReab)
		WmsMessage(STR0017,,2)// Não existe um serviço de reabastecimento cadastrado.
		RestArea(aAreaAnt)
		lRet := .F.
	EndIf	
	If lRet
		oOrdServ:oServico:SetServico( cServReab )
		oOrdServ:SetArrLib(oRegraConv:GetArrLib())
		// Valor máximo que terá a régua de progressão
		ProcRegua(nContTMP)		
		(cAliasBrw)->(DbGoTop())
		While (cAliasBrw)->(!Eof())
			oOrdServ:SetDocto( GetSX8Num('DCF', 'DCF_DOCTO') )
			oOrdServ:SetIdDCF("")		
			If !Empty((cAliasBrw)->TP_MARK)
				IncProc((cAliasBrw)->(TP_LOCAL+"/"+AllTrim(TP_LOCALIZ)+"/"+TP_PRODUTO))				
				// Carrega dados da ordem de serviço que será criada
				oOrdServ:oOrdEndDes:SetArmazem( (cAliasBrw)->TP_LOCAL )
				oOrdServ:oOrdEndDes:SetEnder( (cAliasBrw)->TP_LOCALIZ )
				// Produto
				oOrdServ:oProdLote:SetArmazem( (cAliasBrw)->TP_LOCAL )
				oOrdServ:oProdLote:SetProduto( (cAliasBrw)->TP_PRODUTO )
				oOrdServ:oProdLote:SetPrdOri((cAliasBrw)->TP_PRDORI )
				oOrdServ:oProdLote:LoadData()
				// Endereço Origem
				oOrdServ:oOrdEndOri:SetArmazem( (cAliasBrw)->TP_LOCAL )
				// Dados gerais
				oOrdServ:SetQuant( (cAliasBrw)->TP_QTDREAB )
				oOrdServ:SetRegra( VAL((cAliasBrw)->TP_REGRA) )
				oOrdServ:SetOrigem("DCF")								

				If !oOrdServ:ExecutePrd()
					cMensagem := oOrdServ:GetErro()
				Else
	   				If QtdComp(oOrdServ:GetQuant()) >= QtdComp((cAliasBrw)->TP_QTDREAB)
	   					cMensagem := STR0022 // Reabastecimento gerado com sucesso.
	   				Else 
	   					If QtdComp(oOrdServ:GetQuant()) > 0
	   						cMensagem := WmsFmtMsg(STR0023,{{"[VAR01]",(cAliasBrw)->TP_LOCALIZ},{"[VAR02]",(cAliasBrw)->TP_PRODUTO}}) // Não foi possível reabastecer toda a quantidade para o endereço [VAR01] para o produto [VAR02].
	   					Else
	   						cMensagem := WmsFmtMsg(STR0024,{{"[VAR01]",(cAliasBrw)->TP_LOCALIZ},{"[VAR02]",(cAliasBrw)->TP_PRODUTO}}) // Não foi possível reabastecer nenhuma quantidade para o endereço [VAR01] para o produto [VAR02].
	   					EndIf
	   				EndIf
	   			EndIf
	   			
	   			// Carrega os movimentos criados
				For nCont := 1 To Len(oOrdServ:aRecD12)
					AAdd(oOrdServ:aLibD12,oOrdServ:aRecD12[ncont])
				Next
				oOrdServ:aRecD12:= {}
				
				AAdd(aMsgLog,Array(09))
				nCntMsg := Len(aMsgLog)
				aMsgLog[nCntMsg][01] := oOrdServ:oOrdEndDes:GetArmazem() // Armazém Destino
				aMsgLog[nCntMsg][02] := oOrdServ:oOrdEndDes:GetEstFis()  // Estutura Destino
				aMsgLog[nCntMsg][03] := oOrdServ:oOrdEndDes:GetEnder()   // Endereço Destino
				aMsgLog[nCntMsg][04] := oOrdServ:oProdLote:GetProduto()  // Produto Reabastecimento
				aMsgLog[nCntMsg][05] := oOrdServ:oProdLote:GetDesc()     // Descrição do Produto Reabastecimento
				aMsgLog[nCntMsg][06] := oOrdServ:oOrdEndOri:GetArmazem() // Armazém Origem Reabastecimento
				aMsgLog[nCntMsg][07] := (cAliasBrw)->TP_QTDREAB          // Quantidade solicitada reabastecer
				aMsgLog[nCntMsg][08] := oOrdServ:GetQuant()              // Quantidade reabastecida
				aMsgLog[nCntMsg][09] := cMensagem                        // Mensagem
			EndIf
			(cAliasBrw)->(DbSkip())
		EndDo

		If !Empty(oRegraConv:GetArrLib())
			oRegraConv:LawExecute()
		EndIf
		// Aviso
		oOrdServ:ShowWarnig()
		
		If ( __lSX8 )
			ConfirmSX8()
		EndIf

		(cAliasBrw)->(DbGoTop())
		RestArea(aAreaAnt)
		WMSR100(aMsgLog)
		RecarSel(.F.)
	EndIf
Return lRet
//----------------------------------------------------------------------------------------------------//
//------------------------------Permite selecionar novamente o intervalo------------------------------//
//----------------------------------e recarregar os dados no Browse-----------------------------------//
//----------------------------------------------------------------------------------------------------//
Static Function RecarSel(lPergunte)
Default lPergunte := .T. // Variável = .F. para quando se usa a função apenas para recarregar os dados
	If lPergunte
		If !Pergunte("WMSA100",.T.)
			Return
		EndIf
	EndIf
	
	DbSelectArea(cAliasBrw)
	ZAP // Apaga os dados da tabela temporária cAliasBrw
	
	BrwQuery(.F.)
	oBrowse:Refresh()
Return
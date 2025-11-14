#INCLUDE "DLGA321.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"

//Esta função é só para o TDS reconhecer o fonte e poder gerar patch
Function WMSA321DUMMY()
Return Nil

//----------------------------------------------------------
// ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel     := Nil
Local oStructDCW := FWFormStruct(1,'DCW')
Local oStructDCX := FWFormStruct(1,'DCX')

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New('WMSA321', /*bPre*/, /*bPost*/, {|oModel| GravaDados(oModel)}, /*bCancel*/)
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields('WMSA321DCW', Nil, oStructDCW,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetDescription(STR0003 ) //Embarque

	oModel:AddGrid( 'WMSA321DCX', 'WMSA321DCW'   , oStructDCX, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'WMSA321DCX', {{'DCX_FILIAL',"xFilial('DCX')"},{'DCX_EMBARQ','DCW_EMBARQ'}} , DCX->( IndexKey(1) ) )
	oModel:GetModel( 'WMSA321DCX' ):SetOptional( .T. )
	oModel:GetModel( 'WMSA321DCX' ):SetDescription(Trim(RetTitle('D1_DOC'))) //Documento

	oModel:SetPrimaryKey({'DCW_FILIAL', 'DCW_EMBARQ'})
	oModel:SetActivate({|oModel| ActiveModel(oModel)})
Return oModel

//----------------------------------------------------------
// ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel('WMSA321')
Local oStructDCW := FWFormStruct(2,'DCW',,.F.)
Local oView      := FWFormView():New()
Local oBrwSD1    := Nil

	//Elimina Struct DCW
	oStructDCW:RemoveField('DCW_FILIAL')
	oStructDCW:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)

	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.

	oView:CreateHorizontalBox( 'MASTER' , 10,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddField('WMSA321DCW' , oStructDCW)

	oView:CreateHorizontalBox( 'DETAIL' , 90,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:AddOtherObject('320ASD1', {|oPnlSD1| MontaSD1(oPnlSD1,@oBrwSD1)})

	 // Bottoes
	oView:AddUserButton(STR0002, 'WMSA321', {|| SetFiltrar(), oBrwSD1:Refresh(.T.)}) //Filtrar

	// Associa um View a um box
	oView:SetOwnerView('WMSA321DCW', 'MASTER')
	oView:SetOwnerView('320ASD1', 'DETAIL')
	oView:SetUseCursor(.F.)
Return oView

//-----------------------------------------------------------------------------//
//-------------------------Cria a tabela temporária----------------------------//
//-----------------------------------------------------------------------------//
Static Function CriaTemp()
Local aColsSX3 := {}
Local aColsBrw  := {}

	/*Coluna de marcação*/             AAdd(aColsBrw,{'DO_MARK'   ,'C',2,0})
	BuscarSX3('F1_DOC',,aColsSX3);     AAdd(aColsBrw,{'DO_DOC'    ,'C',aColsSX3[3],aColsSX3[4]})
	BuscarSX3('F1_SERIE',,aColsSX3);   AAdd(aColsBrw,{'DO_SERIE'  ,'C',aColsSX3[3],aColsSX3[4]})
	BuscarSX3('F1_FORNECE',,aColsSX3); AAdd(aColsBrw,{'DO_FORNECE','C',aColsSX3[3],aColsSX3[4]})
	BuscarSX3('F1_LOJA',,aColsSX3);    AAdd(aColsBrw,{'DO_LOJA'   ,'C',aColsSX3[3],aColsSX3[4]})
	BuscarSX3('F1_EMISSAO',,aColsSX3); AAdd(aColsBrw,{'DO_EMISSAO','D',aColsSX3[3],aColsSX3[4]})

	CriaTabTmp(aColsBrw,{'DO_DOC','DO_SERIE','DO_FORNECE','DO_LOJA'},'DLGSF1')
Return .T.

//----------------------------------------------------------
// Filtro documentos
/*/{Protheus.doc}
Filtro documentos

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12

/*/
//----------------------------------------------------------
Static Function SetFiltrar()
	//Seleção de documentos
	If Pergunte('DLGA321',.T.)
		SelDocto()
	EndIf
Return

//----------------------------------------------------------
// Seleção documentos disponiveis
/*/{Protheus.doc}
Seleção documentos disponiveis

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12

/*/
//----------------------------------------------------------
Static Function SelDocto()
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

	cQuery := "SELECT F1_DOC, F1_SERIE, F1_FORNECE, F1_LOJA, F1_EMISSAO"
	cQuery +=  " FROM "+RetSqlName("SF1")
	cQuery += " WHERE F1_FILIAL   = '"+xFilial("SF1")+"'"
	cQuery +=   " AND F1_DOC     >= '"+ MV_PAR01 +"' AND F1_DOC     <= '" + MV_PAR02 +"'"
	cQuery +=   " AND F1_FORNECE >= '"+ MV_PAR03 +"' AND F1_FORNECE <= '" + MV_PAR04 +"'"
	cQuery +=   " AND F1_LOJA    >= '"+ MV_PAR05 +"' AND F1_LOJA    <= '" + MV_PAR06 +"'"
	cQuery +=   " AND F1_EMISSAO >= '"+ DTOS(MV_PAR07)+"' AND F1_EMISSAO <= '" +DTOS(MV_PAR08)+"'"
	cQuery +=   " AND F1_TIPO IN ('N','D','B')"
	cQuery +=   " AND F1_STATUS <> 'B' AND F1_STATUS <> 'C'"
	cQuery +=   " AND F1_STATCON = ' '"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If !SuperGetMV("MV_WMSNEW",.F.,.F.)
		cQuery +=   " AND NOT EXISTS (SELECT 1 FROM "+RetSqlName("SDB")
		cQuery +=                    " WHERE DB_FILIAL  = '"+xFilial("SDB")+"'"
		cQuery +=                      " AND DB_DOC     = F1_DOC"
		cQuery +=                      " AND DB_SERIE   = F1_SERIE"
		cQuery +=                      " AND DB_CLIFOR  = F1_FORNECE"
		cQuery +=                      " AND DB_LOJA    = F1_LOJA"
		cQuery +=                      " AND DB_ATUEST  = 'N'"
		cQuery +=                      " AND DB_ESTORNO = ' '"
		cQuery +=                      " AND DB_ORIGEM  = 'SD1'"
		cQuery +=                      " AND D_E_L_E_T_ = ' ')"
	Else
		cQuery +=   " AND NOT EXISTS (SELECT 1 FROM "+RetSqlName("D12")
		cQuery +=                    " WHERE D12_FILIAL  = '"+xFilial("D12")+"'"
		cQuery +=                      " AND D12_DOC     = F1_DOC"
		cQuery +=                      " AND D12_SERIE   = F1_SERIE"
		cQuery +=                      " AND D12_CLIFOR  = F1_FORNECE"
		cQuery +=                      " AND D12_LOJA    = F1_LOJA"
		cQuery +=                      " AND D12_ORIGEM  = 'SD1'"
		cQuery +=                      " AND D_E_L_E_T_  = ' ')"
		cQuery += " ORDER BY F1_DOC, F1_SERIE"
	EndIf
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TcSetField( cAliasQry,'F1_EMISSAO','D')

	DLGSF1->( DbSetOrder(1) )
	While !(cAliasQry)->( Eof() )
		If DLGSF1->(!MsSeek((cAliasQry)->F1_DOC+(cAliasQry)->F1_SERIE+(cAliasQry)->F1_FORNECE+(cAliasQry)->F1_LOJA))
			RecLock("DLGSF1",.T.)
			DLGSF1->DO_MARK    = '  '
			DLGSF1->DO_DOC     = (cAliasQry)->F1_DOC
			DLGSF1->DO_SERIE   = (cAliasQry)->F1_SERIE
			DLGSF1->DO_FORNECE = (cAliasQry)->F1_FORNECE
			DLGSF1->DO_LOJA    = (cAliasQry)->F1_LOJA
			DLGSF1->DO_EMISSAO = (cAliasQry)->F1_EMISSAO
			DLGSF1->(MsUnlock())
		EndIf
		(cAliasQry)->( DbSkip() )
	EndDo
	(cAliasQry)->( DbCloseArea() )

Return .T.

//----------------------------------------------------------
// Seleção documentos disponiveis
/*/{Protheus.doc}
Carrega documentos disponíveis para montagem

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12

/*/
//----------------------------------------------------------
Static Function ActiveModel(oModel)

	If Select('DLGSF1') == 0
		CriaTemp()
	EndIf
	SelDocto()
	If oModel:GetOperation() == 3
		oModel:SetValue('WMSA321DCW' , 'DCW_DATGER', Date())
		oModel:SetValue('WMSA321DCW' , 'DCW_HORGER', SubStr(Time(), 1, 5))
		oModel:SetValue('WMSA321DCW' , 'DCW_SITEMB', '1')
	EndIf
	If oModel:GetOperation() == 4
		// Atribui o mesmo valor da situação somente para permitir a confirmação - senão da mensagem que não há alteração
		oModel:LoadValue('WMSA321DCW', 'DCW_SITEMB', oModel:GetValue('WMSA321DCW', 'DCW_SITEMB')) //Para forçar a simulação de alteração
	EndIf
Return .T.


//----------------------------------------------------------
// Geracao embarque conferencia
/*/{Protheus.doc}
Geracao embarque conferencia
@param    oModel   Objeto oModel

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/08/12

/*/
//----------------------------------------------------------
Static Function GravaDados(oModel)
Local oModelDCW := oModel:GetModel('WMSA321DCW')
Local oModelDCX := oModel:GetModel('WMSA321DCX')
Local nOp       := (oModel:getOperation())
Local lAddDoc   := .F.
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := ""

	SF1->(DbSetOrder(1))
	DLGSF1->( DbSetOrder(1) )
	DLGSF1->( DbGoTop() )
	While lRet .And. !DLGSF1->(Eof())
		If !Empty(DLGSF1->DO_MARK)
			DCX->(DbSetOrder(2)) //DCX_FILIAL+DCX_DOC+DCX_SERIE+DCX_FORNEC+DCX_LOJA
			//Valida para verificar se o documento já não se encontra em um processo de conferência
			If !DCX->(DbSeek(xFilial('DCX')+DLGSF1->DO_DOC+DLGSF1->DO_SERIE+DLGSF1->DO_FORNECE+DLGSF1->DO_LOJA))
				//Valida novamente para verificar se neste meio tempo não foi executado alguma atividade deste documento
				If !SuperGetMV("MV_WMSNEW",.F.,.F.)
					cQuery := "SELECT DB_FILIAL FROM "+RetSqlName("SDB")
					cQuery += " WHERE DB_FILIAL  = '"+xFilial("SDB")+"'"
					cQuery +=   " AND DB_DOC     = '"+DLGSF1->DO_DOC+"'"
					cQuery +=   " AND DB_SERIE   = '"+DLGSF1->DO_SERIE+"'"
					cQuery +=   " AND DB_CLIFOR  = '"+DLGSF1->DO_FORNECE+"'"
					cQuery +=   " AND DB_LOJA    = '"+DLGSF1->DO_LOJA+"'"
					cQuery +=   " AND DB_ATUEST  = 'N'"
					cQuery +=   " AND DB_ESTORNO = ' '"
					cQuery +=   " AND DB_ORIGEM  = 'SD1'"
					cQuery +=   " AND D_E_L_E_T_ = ' '"
				Else
					cQuery := "SELECT D12_FILIAL FROM "+RetSqlName("D12")
					cQuery += " WHERE D12_FILIAL  = '"+xFilial("D12")+"'"
					cQuery +=   " AND D12_DOC     = '"+DLGSF1->DO_DOC+"'"
					cQuery +=   " AND D12_SERIE   = '"+DLGSF1->DO_SERIE+"'"
					cQuery +=   " AND D12_CLIFOR  = '"+DLGSF1->DO_FORNECE+"'"
					cQuery +=   " AND D12_LOJA    = '"+DLGSF1->DO_LOJA+"'"
					cQuery +=   " AND D12_ORIGEM  = 'SD1'"
					cQuery +=   " AND D_E_L_E_T_  = ' '"
				EndIf
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				If (cAliasQry)->( Eof() )
					If !oModelDCX:IsEmpty()
						oModelDCX:addLine()
					EndIf
					oModelDCX:SetValue('DCX_FILIAL' , xFilial('DCX'))
					oModelDCX:SetValue('DCX_EMBARQ' , oModelDCW:GetValue('DCW_EMBARQ'))
					oModelDCX:SetValue('DCX_DOC'    , DLGSF1->DO_DOC )
					oModelDCX:SetValue('DCX_SERIE'  , DLGSF1->DO_SERIE)
					oModelDCX:SetValue('DCX_FORNEC' , DLGSF1->DO_FORNECE)
					oModelDCX:SetValue('DCX_LOJA'   , DLGSF1->DO_LOJA)
					lAddDoc := .T.
				EndIf
				(cAliasQry)->( DbCloseArea() )
			EndIf
		EndIf
		DLGSF1->( dbSkip() )
	EndDo

	If lAddDoc
		//Deve chamar a função de gravação adicional no bloco de código para garantir a integridade da transação
		lRet := FwFormCommit(oModel, , {|oModel,cID,cAlias| PosAtuMVC(oModel,cID,cAlias)})
	Else
		If nOp == 3
			RollBackSXE()
		EndIf
	EndIf

Return lRet

//-------------------------------------------------------------------
//Função para atualização das informações complemtares com base no
//documento que está sendo inserido no processo de conferência
//-------------------------------------------------------------------
Static Function PosAtuMVC(oModel,cID,cAlias)
Local cEmbarque := ""
Local cDocto    := ""
Local cSerie    := ""
Local cFornec   := ""
Local cLoja     := ""
Local lRet      := .T.

	If cID == 'WMSA321DCX' //Se está gravando os documentos

		cEmbarque := oModel:GetValue("DCX_EMBARQ")
		cDocto    := oModel:GetValue("DCX_DOC")
		cSerie    := oModel:GetValue("DCX_SERIE")
		cFornec   := oModel:GetValue("DCX_FORNEC")
		cLoja     := oModel:GetValue("DCX_LOJA")
		//Atualizando a situação da nota fiscal para Em Processo Conferencia
		If (lRet := SF1->(DbSeek(xFilial("SF1")+cDocto+cSerie+cFornec+cLoja)))
			If (lRet := RecLock("SF1",.F.))
				SF1->F1_STATCON := "3"
				SF1->(MsUnlock())
			EndIf
		EndIf
		//Atualizando as ordens de serviço do WMS para bloquear o processo
		If lRet .And. !DocBlqDCF(cDocto,cSerie,cFornec,cLoja)
			lRet := .F.
		EndIf
		//Atualizando os itens para serem conferidos
		If lRet .And. !DocAtuDCY(cEmbarque,cDocto,cSerie,cFornec,cLoja)
			lRet := .F.
		EndIf

	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Monta Pedidos
Monta pedidos

@author Alexsander Burigo Corrêa
@since 04/12/12
/*/
//-------------------------------------------------------------------
Static Function MontaSD1(oPnlSD1, oBrwSD1)
Local aColsSD1    := {}
Local aColsSX3    := {}
Local lMarcar     := .F.


	// Campos adicionais
	aColsSD1:= {;
		{ BuscarSX3('D1_DOC',,aColsSX3)     ,{|| DLGSF1->DO_DOC}    ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ BuscarSX3('D1_SERIE',,aColsSX3)   ,{|| DLGSF1->DO_SERIE}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ BuscarSX3('D1_FORNECE',,aColsSX3) ,{|| DLGSF1->DO_FORNECE},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ BuscarSX3('D1_LOJA',,aColsSX3)    ,{|| DLGSF1->DO_LOJA}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ BuscarSX3('D1_EMISSAO',,aColsSX3) ,{|| DLGSF1->DO_EMISSAO},'D',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1};
		}

	oBrwSD1 := FWMarkBrowse():New()
	oBrwSD1:SetAlias('DLGSF1')
	oBrwSD1:SetOwner(oPnlSD1)
	oBrwSD1:SetFields(aColsSD1)
	oBrwSD1:SetFieldMark( 'DO_MARK' )
	oBrwSD1:bAllMark := { || SetMarkAll(oBrwSD1:Mark(),lMarcar := !lMarcar ), oBrwSD1:Refresh(.T.)  }
	oBrwSD1:SetMenuDef('')
	oBrwSD1:oBrowse:SetFixedBrowse(.T.)
	oBrwSD1:SetDescription(BuscarSX3('D1_DOC',,aColsSX3)) // Pedidos
	oBrwSD1:Activate()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} SetMarkAll
Marca Todos

@author Alexsander Burigo Corrêa
@since 04/12/12
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetMarkAll(cMarca,lMarcar )
Local cAliasSD1 := 'DLGSF1'
Local aAreaSD1  := (cAliasSD1)->( GetArea() )


	dbSelectArea(cAliasSD1)
	(cAliasSD1)->( dbGoTop() )
	While !(cAliasSD1)->( Eof() )
		RecLock( (cAliasSD1), .F. )
		(cAliasSD1)->DO_MARK := IIf( lMarcar, cMarca, '  ' )
		MsUnlock()
		(cAliasSD1)->( dbSkip() )
	EndDo

RestArea( aAreaSD1 )
Return .T.

//-------------------------------------------------------------------
//Atualiza a tabela de itens da conferência de acordo com o
//documento que está sendo inserido no processo de conferência
//-------------------------------------------------------------------
Static Function DocAtuDCY(cEmbarque,cDocto,cSerie,cFornec,cLoja)
Local aAreaAnt  := GetArea()
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local cLocExc   := SuperGetMV('MV_WMSLCEX',.F.,'') //Local de excesso
Local aTamSx3   := TamSx3('D1_QUANT')
Local cCtrl     := '0'

	cQuery := "SELECT D1_COD, D1_LOTECTL, D1_NUMLOTE, SUM(D1_QUANT) D1_QUANT"
	cQuery +=  " FROM "+RetSqlName('SD1')
	cQuery += " WHERE D1_FILIAL  = '"+xFilial('SD1')+"'"
	cQuery +=   " AND D1_DOC     = '"+cDocto+"'"
	cQuery +=   " AND D1_SERIE   = '"+cSerie+"'"
	cQuery +=   " AND D1_FORNECE = '"+cFornec+"'"
	cQuery +=   " AND D1_LOJA    = '"+cLoja+"'"
	If !Empty(cLocExc)
		cQuery += " AND D1_LOCAL  <> '"+cLocExc+"'" //Não pode ser do local de excesso
	EndIf
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery += " GROUP BY D1_COD, D1_LOTECTL, D1_NUMLOTE"
	cQuery += " ORDER BY D1_COD, D1_LOTECTL, D1_NUMLOTE"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	TCSetField(cAliasQry,'D1_QUANT','N',aTamSx3[1],aTamSx3[2])

	DCY->(DbSetOrder(1))
	While (cAliasQry)->(!Eof())
		If DCY->(DbSeek(xFilial('DCY')+cEmbarque+(cAliasQry)->D1_COD))
			While DCY->(!Eof()) .AND. DCY->DCY_FILIAL+DCY->DCY_EMBARQ+DCY->DCY_PRDORI == xFilial('DCY')+DCW->DCW_EMBARQ+(cAliasQry)->D1_COD
				If DCY->DCY_PROD+DCY->DCY_LOTE+DCY->DCY_SUBLOT == (cAliasQry)->D1_COD+(cAliasQry)->D1_LOTECTL+(cAliasQry)->D1_NUMLOTE
					If (lRet := RecLock("DCY",.F.))
						 DCY->DCY_QTORIG += (cAliasQry)->D1_QUANT
						 DCY->(MsUnlock())
					EndIf
				ElseIf DCY->DCY_LOTE+DCY->DCY_SUBLOT == (cAliasQry)->D1_LOTECTL+(cAliasQry)->D1_NUMLOTE
					nQtMult := Posicione('D11',3,xFilial('D11')+DCY->DCY_PRDORI+DCY->DCY_PROD,'D11->D11_QTMULT')
					If (lRet := RecLock("DCY",.F.))
						 DCY->DCY_QTORIG += (cAliasQry)->D1_QUANT
						 DCY->(MsUnlock())
					EndIf
				EndIf
				DCY->(DbSkip())
			EndDo
		Else
			cCtrl := '0'
			RecLock('DCY',.T.)
			DCY->DCY_FILIAL := xFilial('DCY')
			DCY->DCY_EMBARQ := cEmbarque
			DCY->DCY_PROD   := (cAliasQry)->D1_COD
			DCY->DCY_LOTE   := (cAliasQry)->D1_LOTECTL
			DCY->DCY_SUBLOT := (cAliasQry)->D1_NUMLOTE
			DCY->DCY_QTORIG := (cAliasQry)->D1_QUANT
			DCY->DCY_QTCONF := 0
			DCY->DCY_PRDORI := (cAliasQry)->D1_COD
			DCY->(MsUnlock())

			If SuperGetMV("MV_WMSNEW",.F.,.F.)
				D11->(DbSetOrder(3))
				D11->(DbSeek(xFilial("D11")+(cAliasQry)->D1_COD))
				While D11->(!Eof()) .AND. D11->D11_FILIAL+D11->D11_PRODUT == xFilial("D11")+(cAliasQry)->D1_COD
					RecLock('DCY',.T.)
					DCY->DCY_FILIAL := xFilial('DCY')
					DCY->DCY_EMBARQ := cEmbarque
					DCY->DCY_PROD   := D11->D11_PRDCMP
					DCY->DCY_LOTE   := (cAliasQry)->D1_LOTECTL
					DCY->DCY_SUBLOT := (cAliasQry)->D1_NUMLOTE
					DCY->DCY_QTORIG := (cAliasQry)->D1_QUANT * D11->D11_QTMULT
					DCY->DCY_QTCONF := 0
					DCY->DCY_PRDORI := (cAliasQry)->D1_COD
					DCY->(MsUnlock())
					D11->(DbSkip())
				EndDo
			EndIf
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())

RestArea(aAreaAnt)
Return .T.

//-------------------------------------------------------------------
//Bloqueia a tabela de ordem de serviço do WMS de acordo com o
//documento que está sendo inserido no processo de conferência
//-------------------------------------------------------------------
Static Function DocBlqDCF(cDocto,cSerie,cFornec,cLoja)
Local cQuery := ""
Local lRet   := .T.

	cQuery := "UPDATE " + RetSqlName('DCF')
	cQuery +=   " SET DCF_STSERV = '4'"
	cQuery += " WHERE DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=   " AND DCF_DOCTO  = '"+cDocto+"'"
	cQuery +=   " AND DCF_SERIE  = '"+cSerie+"'"
	cQuery +=   " AND DCF_CLIFOR = '"+cFornec+"'"
	cQuery +=   " AND DCF_LOJA   = '"+cLoja+"'"
	cQuery +=   " AND DCF_STSERV IN ('1','2')" //Somente ordens de serviço não executadas
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	If (TcSQLExec(cQuery) < 0)
		WmsMessage(TcSQLError(),"DocBlqDCF",1)
		lRet := .F.
	EndIf

Return lRet


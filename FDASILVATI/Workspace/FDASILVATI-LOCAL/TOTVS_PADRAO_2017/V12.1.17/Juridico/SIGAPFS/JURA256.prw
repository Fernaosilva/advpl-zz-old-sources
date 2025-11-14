#INCLUDE "JURA256.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA256
Rastreamento de Fatura

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA256()
Local oBrw256 := Nil

oBrw256 := FWMBrowse():New()
oBrw256:SetDescription( STR0004 ) //"Rastreamento de recebimentos por casos da fatura"
oBrw256:SetAlias( 'NXA' )
oBrw256:SetMenuDef('JURA256')
oBrw256:SetFilterDefault("NXA_TIPO == 'FT'")
JurSetLeg( oBrw256, 'NXA' )
JurSetBSize( oBrw256 )
oBrw256:Activate()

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

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, 'PesqBrw'         , 0, 1, 0, .T. } ) //"Pesquisar"
aAdd( aRotina, { STR0002, 'VIEWDEF.JURA256' , 0, 2, 0, NIL } ) //"Visualizar"
aAdd( aRotina, { STR0003, 'VIEWDEF.JURA256' , 0, 8, 0, NIL } ) //"Imprimir"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Rastreamento de Fatura

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNXA := FWFormStruct( 1, "NXA",{|cCampo| J256NXACpo(cCampo)})
Local oStructOHI := FWFormStruct( 1, "OHI" )
Local oEvent     := JA256Event():New()

oStructNXA := J256whenF(oStructNXA)

oModel:= MPFormModel():New( "JURA256", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)

oModel:AddFields( "NXAMASTER", NIL/*cOwner*/, oStructNXA, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:AddGrid(  "OHIDETAIL", "NXAMASTER" /*cOwner*/, oStructOHI, /*Pre-Validacao*/, /*Pos-Validacao*/, /*bPre*/, /*bPost*/ )

oModel:GetModel( "NXAMASTER" ):SetDescription( STR0005 ) // "Fatura"
oModel:GetModel( "OHIDETAIL" ):SetDescription( STR0006 ) // "Recebimentos por casos"

oModel:SetRelation("OHIDETAIL", {{"OHI_FILIAL", "xFilial('NXA')" }, {"OHI_CESCR", "NXA_CESCR"},{ "OHI_CFATUR", "NXA_COD" }}, OHI->(IndexKey(2)))

oModel:SetOptional( "OHIDETAIL", .T. )
oModel:GetModel("OHIDETAIL"):SetNoInsertLine(.T.)
oModel:GetModel("OHIDETAIL"):SetNoUpdateLine(.T.)
oModel:GetModel("OHIDETAIL"):SetNoDeleteLine(.T.)

oModel:InstallEvent("JA256Event", /*cOwner*/, oEvent)

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Itens de desdobramento

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView      := Nil
Local oModel     := FWLoadModel( "JURA256" )
Local oStructNXA := FWFormStruct( 2, "NXA", {|cCampo| J256NXACpo(cCampo)})
Local oStructOHI := FWFormStruct( 2, "OHI")
Local cLojaAuto  := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,) // Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)

oStructOHI:RemoveField("OHI_FILIAL")
oStructOHI:RemoveField("OHI_CESCR")
oStructOHI:RemoveField("OHI_CFATUR")
If (cLojaAuto == "1") // Loja Automática
	oStructOHI:RemoveField("OHI_CLOJA")
EndIf

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("JURA256_NXA", oStructNXA, "NXAMASTER")
oView:AddGrid("JURA256_OHI" , oStructOHI, "OHIDETAIL")

oView:CreateHorizontalBox("FORMFIELD", 30)
oView:CreateHorizontalBox("FORMGRID",  70)

oView:SetOwnerView("JURA256_NXA", "FORMFIELD")
oView:SetOwnerView("JURA256_OHI", "FORMGRID")

oView:AddIncrementField("JURA256_OHI","OHI_ITEM")

oView:EnableTitleView("JURA256_OHI")

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} J256whenF(oStruct)
Rotina para desabilitar os campos das estrutura

@Param oStruct    Estrutura da tabela

@Return oStruct   Estrutura da tabela alterada

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J256whenF(oStruct)
Local aStruct := oStruct:GetFields()
Local nI      := 1

For nI := 1 to Len(aStruct)
	oStruct:SetProperty(aStruct[nI][MODEL_FIELD_IDFIELD], MODEL_FIELD_WHEN, {||.F.})
Next nI

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} J256NXACpo(cCampo)
Função para selecionar os campos do Model da tabela NXA

@param cCampo campo da estrutura.

@Return .T. para campos que pode ser carregado no modelo

@author Luciano Pereira dos Santos
@since 03/10/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J256NXACpo(cCampo)
Local cCampos  := 'NXA_FILIAL|NXA_CESCR|NXA_COD|NXA_DTEMI|NXA_STUAC|NXA_CMOEDA|NXA_DMOEDA|NXA_VLFATH|NXA_VLFATD|NXA_VALLIQ'
Local lRet     := .F.
Local cNomeCpo := AllTrim(cCampo)

If cNomeCpo $ cCampos
	lRet := .T.
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA256Event
Classe interna implementando o FWModelEvent, para execução de funções
nos eventos do modelo.

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Class JA256Event FROM FWModelEvent
	Method New()
	Method ModelPosVld()

End Class

//-------------------------------------------------------------------
/*/{Protheus.doc} New()
Metodo de inicialização da Classe FWModelEvent.

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method New() Class JA256Event
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Model.

@author Luciano Pereira dos Santos
@since 07/02/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA256Event
Local lRet       := .T.
Local nOperation := oModel:GetOperation()

If nOperation != MODEL_OPERATION_VIEW
	JurMsgErro(STR0007,, STR0008) //#"Operação não permitida."  ##"Essa rotina só permite a operação de visualização."
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JGrvRast
Grava o rastreamento da baixa por casos da fatura.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  nSE5Recno, numerico, Recno do registro SE5
@return lRast    , logico  , Sucesso ou falha na gravação do rastreamento

@author  Jonatas Martins
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Function J256GrvRas( nSE1Recno , nSE5Recno )
	Local aAreas    := { SE1->(GetArea()) , SE5->(GetArea()) , OHI->(GetArea()) , GetArea() }
	Local aDados    := {}
	Local cSincOper := ""
	Local lContinue := .T.
	Local lRast     := .T.

	Default nSE1Recno := 0
	Default nSE5Recno := 0
	//--------------------------------------------
	// Proteção devido ao congelamento do release
	//--------------------------------------------
	If AliasIndic("OHI")
		SE1->( DbGoTo( nSE1Recno ) )

		If SE1->( ! Eof() ) .And. ! Empty( SE1->E1_JURFAT )
			SE5->( DbGoTo( nSE5Recno ) )

			If SE5->( ! Eof() ) .And. SE5->E5_TIPO <> PadR( "RA" , TamSX3("E5_TIPO")[1] ) ;  //Ignora baixas de Adiantamento
				.And. ! ( AllTrim(SE5->E5_MOTBX) $ "CNF|LIQ") //Ignora baixas de cancelamento de fatura e liquidação
				
				//Se o registro do movimento posiscionando for de desconto / juros / multas, então localiza o movimento da baixa
				If AllTrim(SE5->E5_TIPODOC) $ "DC|JR|MT"
					SE5->( DbSetOrder(21) )
					lContinue := SE5->( DbSeek( SE5->E5_FILIAL + SE5->E5_IDORIG + PadR("BA" , TamSX3("E5_TIPODOC")[1]) ) )
				EndIf
				
				//---------------------------
				// Busca casos da fatura
				//---------------------------
				If lContinue
				aDados := LoadData()
				//---------------------------
				// Gravação dos dados na OHI
				//---------------------------
				If Len( aDados ) > 0
					cSincOper := GetSincOper( aDados[1][1] , aDados[1][2] , .T. )
					lRast := GrvRastOHI( aDados )
					//---------------------------------
					// Atualiza fila de sincronização
					//---------------------------------
					lRast := lRast .And. J170GRAVA( "JURA256" , xFilial("NXA") +  aDados[1][1] + aDados[1][2] , cSincOper )
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	Aeval( aAreas , {|aArea| RestArea( aArea ) } )
Return ( lRast )

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadData
Busca casos da fatura vínculado ao título.

@return aDadosQry  , array  , Dados dos casos da fatura

@author  Jonatas Martins
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function LoadData()
	Local nTamFil   := TamSX3("NXA_FILIAL")[1]
	Local nTamEsc   := TamSX3("NXA_CESCR")[1]
	Local nTamFat   := TamSX3("NXA_COD")[1]
	Local cJurFat   := Strtran(SE1->E1_JURFAT,"-","")
	Local cFilFat   := Substr(cJurFat, 1, nTamFil)
	Local cEscrit   := Substr(cJurFat, nTamFil+1, nTamEsc)
	Local cFatura   := Substr(cJurFat, nTamFil+nTamEsc+1, nTamFat)
	Local cQryNXC   := ""
	Local aDadosQry := {}

	cQryNXC := "SELECT NXC_CESCR, NXC_CFATUR, NXC_CCLIEN, NXC_CLOJA, NXC_CCONTR " + CRLF
	cQryNXC += ", NXC_CCASO, NXC_VLHFAT, NXC_VLDFAT, 0 VALDESCH, 0 VALACRESH, 0 VALDESCD, 0 VALACRESD  " + CRLF
	cQryNXC += "FROM " + RetSqlName("NXC") + " " + CRLF
	cQryNXC += "WHERE NXC_FILIAL = '" + cFilFat + "' " + CRLF
	cQryNXC +=   "AND NXC_CESCR = '" + cEscrit + "' " + CRLF
	cQryNXC +=   "AND NXC_CFATUR = '" + cFatura + "' " + CRLF
	cQryNXC +=   "AND D_E_L_E_T_ = ' ' "

	aDadosQry := JurSQL(cQryNXC, {"NXC_CESCR", "NXC_CFATUR", "NXC_CCLIEN","NXC_CLOJA",;
										"NXC_CCONTR", "NXC_CCASO","NXC_VLHFAT","NXC_VLDFAT",;
										"VALDESCH", "VALACRESH", "VALDESCD", "VALACRESD" })
Return ( aDadosQry )

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvRastOHI
Grava o rastreamento da baixa por casos da fatura.

@param  aDados  , array   , Dados dos casos da fatura
@return lInsertOHI , logico  , Sucesso ou falha na inclusão do rastreamento

@author  Jonatas Martins
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GrvRastOHI( aDados )
	Local aDadosCas := {}
	Local nVal      := 0
	Local cItem     := ""
	Local cChvTit   := ""
	Local nVlDesc   := SE5->E5_VLDESCO //-Descontos //-Decrescimo
	Local nVlAcres  := SE5->E5_VLJUROS + SE5->E5_VLMULTA //+Acressimo //+ Tx. Permanencia //+ Multa
	Local nValCRec  := SE5->E5_VALOR - nVlAcres + nVlDesc //Recomposição do valor da baixa sem os valores adicionais
	Local cEscrit   := aDados[1][1]
	Local cFatura   := aDados[1][2]
	Local lInsertOHI := .T.

	cItem   := GetItem( cEscrit , cFatura )
	cChvTit := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO

	//-----------------------------
	// Calcula valores por casos
	//-----------------------------
	aDadosCas := CalRatCas( aDados , cEscrit , cFatura , nValCRec , nVlDesc , nVlAcres )

	BEGIN TRANSACTION
		For nVal := 1 To Len( aDadosCas )
			If RecLock("OHI", .T.)
				cItem := Soma1( cItem )
				OHI->OHI_FILIAL := xFilial("OHI")
				OHI->OHI_ITEM   := cItem
				OHI->OHI_CESCR  := aDadosCas[nVal][1] //Escritório
				OHI->OHI_CFATUR := aDadosCas[nVal][2] //Fatura
				OHI->OHI_CCLIEN := aDadosCas[nVal][3] //Cliente
				OHI->OHI_CLOJA  := aDadosCas[nVal][4] //Loja
				OHI->OHI_CCONTR := aDadosCas[nVal][5] //Contrato
				OHI->OHI_CCASO  := aDadosCas[nVal][6] //Caso
				OHI->OHI_VLHCAS := aDadosCas[nVal][7] //Valor Honorários do Caso
				OHI->OHI_VLDCAS := aDadosCas[nVal][8] //Valor Despesas do Caso
				OHI->OHI_VLDESH := aDadosCas[nVal][9] //Valor de desconto no honorário do caso
				OHI->OHI_VLACRH := aDadosCas[nVal][10] //Valor de acréscimo no honorário do caso
				OHI->OHI_VLDESD := aDadosCas[nVal][11] //Valor de desconto na despesa do caso
				OHI->OHI_VLACRD := aDadosCas[nVal][12] //Valor de acréscimo na despesa do caso
				OHI->OHI_DTAREC := SE5->E5_DATA
				OHI->OHI_VLCREC := SE5->E5_VALOR
				OHI->OHI_CHVTIT := cChvTit
				OHI->OHI_SE5SEQ := SE5->E5_SEQ
				OHI->OHI_IDORIG := SE5->E5_IDORIG
				OHI->( MsUnLock() )
			Else
				lInsertOHI := .F.
				DisarmTransaction()
				Exit
			EndIf
		Next nVal
	END TRANSACTION

Return ( lInsertOHI )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetItem
Rotina de cálculo de rateio do valor da baixa entre os casos da fatura

@param  cEscrit, caracter, Código do Escritório da Fatura
@param  cFatura, caracter, Código da Fatura
@return cItem  , caracter, Último item da tabela de rastreamento por fatura

@author  Luciano Santos
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GetItem( cEscrit , cFatura )
	Local cQryRes  := ""
	Local cQryItem := ""
	Local cItem    := ""

	cQryItem := "SELECT MAX(OHI_ITEM) OHI_ITEM "+ CRLF
	cQryItem += "FROM " + RetSqlName("OHI") + " " + CRLF
	cQryItem += "WHERE OHI_FILIAL = '" + xFilial("OHI") + "' " + CRLF
	cQryItem +=   "AND OHI_CESCR = '" + cEscrit + "' " + CRLF
	cQryItem +=   "AND OHI_CFATUR = '" + cFatura + "' " + CRLF
	cQryItem +=   "AND D_E_L_E_T_ = ' ' "

	cQryRes := GetNextAlias()
	cQryItem  := ChangeQuery( cQryItem )

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryItem),cQryRes,.T.,.T.)

	If (cQryRes)->( ! Eof() ) .And. ! Empty( (cQryRes)->OHI_ITEM )
		cItem := (cQryRes)->OHI_ITEM
	Else
		cItem := StrZero( 0 , TamSX3("OHI_ITEM")[1] )
	EndIf

	(cQryRes)->( DbCloseArea() )

Return ( cItem )

//-------------------------------------------------------------------
/*/{Protheus.doc} CalRatCas
Rotina de cálculo de rateio do valor da baixa entre os casos da fatura

@param  aDados    , array   , Dados dos casos da fatura
@param  cChvTit   , caracter, Chave para localizar os recebimentos por casos
@param  nValCRec   , numerico, Valor do recebimento
@param  nDescRec  , numerico, Valor do descontos
@param  nAcreRec , numerico, Valor do acrescimo

@return aDados  , array   , Dados rateado dos casos da fatura

@author  Thiago Malaquias
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function CalRatCas( aDados, cEscrit, cFatura, nValCRec, nDescRec, nAcreRec)
	Local nTotHon    := 0 // Valor total de horarios na fatura
	Local nTotDesp   := 0 // Valor total de despesas na fatura
	Local nTotFat    := 0 // Valor total da fatura
	Local nTotCaso   := 0 // Valor total do caso
	Local nCasos     := 0 // Posição da linha do caso da fatura no array aDados
	Local nPDespCas  := 0 // Percentual de desp do caso pelo total da fatura
	Local nPHTotCas  := 0 // Percentual hon por total do caso
	Local nPDTotCas  := 0 // Percentual desp por total do caso
	Local nPCasTotFt := 0 // Percentual do total do caso pelo total da fatura
	Local cTpPriori  := SuperGetMv('MV_JTPRIO',,'1') //1-Prioriza despesas 2-Proporcional
	Local nTamVlh    := TamSX3("OHI_VLHCAS")[2]
	Local nTamVld    := TamSX3("OHI_VLDCAS")[2]
	Local nDecVlacrH := TamSX3("OHI_VLACRH")[2]
	Local nDecVlacrD := TamSX3("OHI_VLACRD")[2]
	Local nDecVldesH := TamSX3("OHI_VLDESH")[2]
	Local nDecVldesD := TamSX3("OHI_VLDESD")[2]
	Local nValorH    := 0 // Valor de recebimento rateado pelo valor de honorarios do caso
	Local nValorD    := 0 // Valor de recebimento rateado pelo valor de despess do caso

	aEval(aDados, {|x| nTotHon += x[7] })
	aEval(aDados, {|x| nTotDesp += x[8] })
	nTotFat := nTotHon + nTotDesp

	aDados := RatVlAcess('1', aDados, nAcreRec, 10, 12, nDecVlacrH, nDecVlacrD) //Faz o rateio de Acréscimo primeiro priorizando os honorários

	For nCasos := 1 To Len(aDados)

		//Rateio de Honorarios e Despesas
		If cTpPriori == '1' // 1-Prioriza despesas
			If nCasos == 1
				aDados   := PrioriDesp(aDados, cEscrit, cFatura, nValCRec, nDecVldesD) //Faz o rateio na despesa primeiro para calcular o rateio no honorário
				nTotDesp := 0
				aEval(aDados, {|x| nTotDesp += x[8] }) // Soma o novo valor do total de despesas rateado (Verifica se tem excedente para o honorário)
			EndIf

			nValorH := RatPontoFl(aDados[nCasos][7], nTotHon, (nValCRec - nTotDesp), nTamVlh)
			aDados[nCasos][7] := nValorH

		Else // 2-Proporcional
			nTotCaso   := aDados[nCasos][7] + aDados[nCasos][8] // Total por caso
			nPHTotCas  := aDados[nCasos][7] / (nTotCaso)
			nPDTotCas  := aDados[nCasos][8] / (nTotCaso)
			nPCasTotFt := (aDados[nCasos][7] + aDados[nCasos][8]) / nTotFat

			nValorH := Round(nValCRec * nPCasTotFt * nPHTotCas, nTamVlh)
			aDados[nCasos][7] := nValorH

			nValorD := Round(nValCRec * nPCasTotFt * nPDTotCas, nTamVld)
			aDados[nCasos][8] := nValorD
		EndIf

	Next nCasos

	aDados := RatVlAcess('2', aDados, nDescRec, 9, 11, nDecVldesH, nDecVldesD) //Faz o rateio de Desconto depois para aplicar o maximo de valor possivel nos honorários

	aDados := AjustSaldo(aDados, nValCRec,  7,  8 ) //Ajusta saldo do arredondamento do rateio para honorarios e despeas
	aDados := AjustSaldo(aDados, nDescRec,  9, 11 ) //Ajusta saldo do arredondamento do rateio para descontos
	aDados := AjustSaldo(aDados, nAcreRec, 10, 12 ) //Ajusta saldo do arredondamento do rateio para acréscimos

Return ( aDados )

//-------------------------------------------------------------------
/*/{Protheus.doc} RatVlAcess(cTipo, aDados, nValAcess, nPosH, nPosD, nDecVlH, nDecVlD)
Rotina de cálculo de rateio do valores acessórios (descontos / acrescimos) entre os casos da fatura

@param  cTipo    ,  caracter  ,  Indica se o valor acessorio é '1' - acréscimo ou '2' -desconto
@param  aDados   ,  array     ,  Dados da fatura/caso
@param  nValAcess,  numerico ,  Valor Acessório do movimento (acréscimo ou desconto)
@param  nPosH     ,  numerico ,  Posição no array referente aos valores acessórios de Honorários
@param  nPosD     ,  numerico ,  Posição no array referente aos valores acessórios de Despesas
@param  nDecVlH  ,  numerico ,   Número de casas decimanis referente valores acessórios de Honorários
@param  nDecVlD  ,  numerico ,   Número de casas decimanis referente aos valores acessórios de Despesas

@Obs Necessario ratear a despesa antes para calcular o rateio de honorários
@author  Luciano Pereira dos Santos
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function RatVlAcess(cTipo, aDados, nValAcess, nPosH, nPosD, nDecVlH, nDecVlD)
	Local nCasos     := 0 // Posição da linha do caso da fatura no array aDados
	Local nTotAcesH  := 0 // Total de valor acessorio nos honorários na fatura
	Local nTotDesp   := 0 // Total de despesas na fatura
	Local nVlAcesDes := 0 // Valor acessório rateado pelo valor de despesa no caso

	aEval(aDados, {|x| nTotDesp += x[8] })

	For nCasos := 1 to Len(aDados)

		If nCasos == 1
			aDados := GetVlAcesH(aDados, nValAcess, nPosH, nDecVlH, cTipo) //Prioriza o rateio de desconto/acrescimo primeiro no honorário para calcular o rateio de desconto/acrescimo na despesa
			aEval(aDados, {|x| nTotAcesH += x[nPosH] }) // Soma o valor do total de acrescimo dos honorários na fatura
		EndIf

		nVlAcesDes := RatPontoFl(aDados[nCasos][8], nTotDesp, (nValAcess - nTotAcesH), nDecVlD)
		aDados[nCasos][nPosD] := nVlAcesDes

	Next nCasos

Return ( aDados )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetVlAcesH(aDados, nValAcess, nPosH, nDecVlH, cTipo)
Rotina de cálculo de rateio descontos / acrescimo no valor honorarios do casos da fatura

@param  cTipo    ,  caracter ,  Indica se o valor acessorio é '1' - acréscimo ou '2' -desconto
@param  aDados   ,  array    ,  Dados da fatura/caso
@param  nValAcess,  numerico,  Valor Acessório do movimento (acréscimo ou desconto)
@param  nPosH     ,  numerico,  Posição no array referente aos valores acessórios de Honorários
@param  nDecVlH   ,  numerico,   Número de casas decimanis referente valores acessórios de Honorários

@return aDados , array   , array aDados com os valores de descontos / acrescimo rateados para honorario.

@Obs Necessario ratear descontos / acrescimo nos honoararios antes para calcular o residual para as despesas
@author  Luciano Pereira dos Santos
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GetVlAcesH(aDados, nValAcess, nPosH, nDecVlH, cTipo)
	Local nTotHon    := 0 // Valor total de honorários na fatura
	Local nValMax    := 0 // Verifica se o valor recebido excede o total de honorários
	Local nCasos     := 0 // Posição da linha do caso da fatura no array aDados
	Local nVlAcesHon := 0 // Valor acessório rateado pelo valor de honorários do caso

	aEval(aDados, {|x| nTotHon += x[7] })

	If cTipo == '1' //Se for acréscimo, basta existir valor de honorários para aplicar todo o acréscimo
		nValMax := nValAcess
	Else
		nValMax := Iif((nTotHon > nValAcess), nValAcess, nTotHon) //Se for descconto, aplica o maximo valor possivel nos honorários
	EndIf

	For nCasos := 1 to Len(aDados)

		nVlAcesHon := RatPontoFl(aDados[nCasos][7], nTotHon, nValMax, nDecVlH)
		aDados[nCasos][nPosH] := nVlAcesHon

	Next nCasos

	If cTipo == '1' .And. nTotHon > 0 //Se for acréscimo de uma fatura com honorários, o saldo de acréscismo também tem que ficar nos honorários
		aDados := AjustSaldo(aDados, nValAcess, 10, 12) //Ajusta saldo do arredondamento do rateio para acréscimos
	EndIf

Return ( aDados )


//-------------------------------------------------------------------
/*/{Protheus.doc} RatPontoFl(nValUnt, nValtot, nValRat, nDecRet)
Rotina de cálculo de rateio do valor proporcional do lançamento (honorario/despesas) entre os casos da fatura


@param  nValUnt , numerico, Valor unitário do lançamento (honorarios/Despesa) por caso
@param  nValtot , numerico, Valor total do lançamento na fatura
@param  nValRat , numerico, Valor a ser rateado ente os casos
@param  nDecRet , numerico, Precisão decimal do valor calculado

@return nRet    , numerico, Valor ratedo do lançamento

@Obs: Necessário ratear por ponto flutuante para minimizar distorções no rateio de valor com grandes diferenças
de dimensão entre honorários e despesas.

@author  Luciano Pereira dos Santos
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function RatPontoFl(nValUnt, nValtot, nValRat, nDecRet)
Local nRet       := 0
Local nDec       := 20 // Numero e casas decimais para cálculo de ponto flutuante
Local fPerLanCas := DEC_CREATE("0",32,nDec) // Percentual do valor do lançamento (honorarios/Despesa) no caso pelo total da fatura
Local nValLanRat := 0 // Valor do lançamento rateado

	fPerLanCas := DEC_DIV(DEC_CREATE(cValToChar(nValUnt), 32, nDec), DEC_CREATE(cValToChar(nValtot), 32, nDec))
	nValLanRat := Val(cValToChar(DEC_RESCALE(DEC_MUL(DEC_CREATE(nValRat,32,nDec), fPerLanCas),8,0)))
	nRet       := Round(nValLanRat, nDecRet)

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PrioriDesp( aDados , cEscrit , cFatura , nValCRec )
Rotina de cálculo de rateio do valor de despesas da baixa entre os casos da fatura
conforme o parametro MV_JTPRIO

@param  cEscrit,  caracter, Código do Escritório da Fatura
@param  cFatura,  caracter, Código da Fatura
@param  aDados ,  array   ,  Dados da fatura/caso
@param  nValCRec, numerico, Valor recebido
@param  nDecVlDp, numerico, Número de casas decimanis referente aos valores de Despesas

@return aDados , array   , array aDados com os valores de despesa rateados.

@Obs Necessario ratear a despesa antes para calcular o rateio de honorários
@author  Luciano Pereira dos Santos
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function PrioriDesp( aDados , cEscrit , cFatura , nValCRec, nDecVlDp)
	Local nDespUtil := GetTotDesp(cEscrit, cFatura) //Total de despesas utilizadas no caso.
	Local nTotDesp  := 0 // Valor total de despesas da fatura
	Local nMaxDesp  := 0 // Verifica se o valor recebido excede o total de despesas
	Local nPDespCas := 0 // Percentual de desp do caso pelo total da fatura
	Local nCasos    := 0
	Local nValorD   := 0 // Valor de recebimento rateado pelo valor de despess do caso

	aEval(aDados, {|x| nTotDesp += x[8] })

	nMaxDesp := Iif(nTotDesp - nDespUtil > nValCRec, nValCRec, nTotDesp - nDespUtil)

	For nCasos := 1 to Len(aDados)

		nValorD := RatPontoFl(aDados[nCasos][8], nTotDesp, nMaxDesp, nDecVlDp)
		aDados[nCasos][8] := nValorD

	Next nCasos

Return ( aDados )


//-------------------------------------------------------------------
/*/{Protheus.doc} GetTotDesp(cEscrit, cFatura)
Rotina de cálculo de rateio do valor da baixa entre os casos da fatura

@param  cEscrit, caracter, Código do Escritório da Fatura
@param  cFatura, caracter, Código da Fatura
@return nDesp  , numerico, Valor total da despesa

@author  Thiago Malaquias
@since   08/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GetTotDesp(cEscrit, cFatura)
	Local nDesp   := 0
	Local cQuery  := ""
	Local cQryRes := ""

	cQuery := "SELECT SUM(OHI_VLDCAS) OHI_VLDCAS "+ CRLF
	cQuery += "FROM " + RetSqlName("OHI") + " " + CRLF
	cQuery += "WHERE OHI_FILIAL = '" + xFilial("OHI") + "' " + CRLF
	cQuery +=   "AND OHI_CESCR = '" + cEscrit + "' " + CRLF
	cQuery +=   "AND OHI_CFATUR = '" + cFatura + "' " + CRLF
	cQuery +=   "AND D_E_L_E_T_ = ' ' "

	cQryRes := GetNextAlias()
	cQuery  := ChangeQuery( cQuery )

	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cQryRes,.T.,.T.)

	If (cQryRes)->( ! Eof() ) .And. ! Empty( (cQryRes)->OHI_VLDCAS )
		nDesp := (cQryRes)->OHI_VLDCAS
	EndIf

	(cQryRes)->( DbCloseArea() )

Return ( nDesp )


//-------------------------------------------------------------------
/*/{Protheus.doc} AjustSaldo(aDados, nValor, nVldPosH, nVldPosD)
Rotina de ajuste de saldo do arredondamento do rateio com o valor total

@param  aDados ,   array   ,   Dados da fatura/caso
@param  nValConf,  numerico,  Valor Total para verificar o ajuste de saldo do rateio
@param  nVldPosH,  numerico,  Posição no array referente aos valores de despesa
@param  nVldPosD,  numerico,  Posição no array referente aos valores de despesa

@return aDados , array   , array aDados com o ajuste de saldo realizado.

@author  Luciano Pereira dos Santos
@since   12/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function AjustSaldo(aDados, nValConf, nVldPosH, nVldPosD)
	Local nPosD    := 0
	Local nMaiorD  := 0
	Local nTotDesp := 0
	Local nPosH    := 0
	Local nMaiorH  := 0
	Local nTotHon  := 0
	Local nValDiff := 0
	Local nI       := 0

	Default aDados    := {}
	Default nValConf  := 0
	Default nVldPosD  := 0
	Default nVldPosH  := 0

	For nI:= 1 To Len(aDados)
		If nMaiorH <= aDados[nI][nVldPosH]
			nMaiorH := aDados[nI][nVldPosH]
			nPosH := nI
		EndIf
		nTotHon += aDados[nI][nVldPosH]

		If nMaiorD <= aDados[nI][nVldPosD]
			nMaiorD := aDados[nI][nVldPosD]
			nPosD := nI
		EndIf
		nTotDesp += aDados[nI][nVldPosD]

	Next nI

	nValDiff := nValConf - (nTotHon + nTotDesp)

	If nValDiff != 0
		If (nPosH > 0) .And. (nMaiorH > 0)
			aDados[nPosH][nVldPosH] += nValDiff
		Elseif (nPosD > 0)
			aDados[nPosD][nVldPosD] += nValDiff
		EndIf
	EndIf

Return ( aDados )


//-------------------------------------------------------------------
/*/{Protheus.doc} J256DelRas
Remove rastreamento dos casos da fatura no cancelamento da baixa
a receber.

@param  nSE1Recno, numerico, Recno do registro SE1
@param  nSE5Recno, numerico, Recno do registro SE5
@return lCancBx  , logico  , Sucesso ou falha na gravação do rastreamento

@author  Jonatas Martins
@since   09/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Function J256DelRas( nSE1Recno , nSE5Recno )
	Local aAreas    := aAreas := { SE1->(GetArea()) , SE5->(GetArea()) , OHI->(GetArea()) , GetArea() }
	Local cTmpOHI   := ""
	Local cEscrit   := ""
	Local cFatura   := ""
	Local lCancBx   := .T.

	Default nSE1Recno := 0
	Default nSE5Recno := 0
	//--------------------------------------------
	// Proteção devido ao congelamento do release
	//---------------------------------------------
	If AliasIndic("OHI")
		SE1->( DbGoTo( nSE1Recno ) )

		If SE1->( ! Eof() ) .And. ! Empty( SE1->E1_JURFAT )
			SE5->( DbGoTo( nSE5Recno ) )

			If SE5->( ! Eof() ) .And. SE5->E5_TIPO <> PadR( "RA" , TamSX3("E5_TIPO")[1] )
				cTmpOHI := GetDataCan()

				If (cTmpOHI)->( ! Eof() )
					lCancBx := DeleteOHI( cTmpOHI )
					//---------------------------------
					// Atualiza fila de sincronização
					//---------------------------------
					cEscrit   := OHI->OHI_CESCR
					cFatura   := OHI->OHI_CFATUR
					lCancBx   := lCancBx .And. J170GRAVA( "JURA256" , xFilial("NXA") +  cEscrit + cFatura , GetSincOper( cEscrit , cFatura ) )
				EndIf
				(cTmpOHI)->( DbCloseArea() )
			EndIf
		EndIf
	EndIf

	Aeval( aAreas , {|aArea| RestArea( aArea ) } )
Return ( lCancBx )


//-------------------------------------------------------------------
/*/{Protheus.doc} GetDataCan
Busca registros do rastreamento vinculados a baixa cancelada

@return cTmpOHI, caracter, Alias temporário

@author  Jonatas Martins
@since   09/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GetDataCan()
	Local cChvTit := SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO
	Local cSE5Seq := SE5->E5_SEQ
	Local cTmpOHI := GetNextAlias()

	BeginSql Alias cTmpOHI
		SELECT R_E_C_N_O_ nRecno
		FROM %Table:OHI%
		WHERE OHI_FILIAL = %xFilial:OHI%
			AND OHI_CHVTIT = %Exp:cChvTit%
			AND OHI_SE5SEQ = %Exp:cSE5Seq%
			AND %NotDel%
	EndSql

Return ( cTmpOHI )


//-------------------------------------------------------------------
/*/{Protheus.doc} DeleteOHI
Deleta resgistro vinculados a baixa cancelada na tabela de rastreamento

@param  cTmpOHI    , caracter, Alias temporário
@return lDelOHI    , logico  , Sucesso ou falha na exclusão do registro

@author  Jonatas Martins
@since   09/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function DeleteOHI( cTmpOHI )
	Local lDelOHI := .T.

	BEGIN TRANSACTION
		While (cTmpOHI)->( ! Eof() )
			OHI->( DbGoTo( (cTmpOHI)->nRecno ) )

			If OHI->( ! Eof() ) .And. RecLock("OHI", .F.)
				OHI->( DbDelete() )
				OHI->( MsUnLock() )
			Else
				lDelOHI := .F.
				DisarmTransaction()
				Exit
			EndIf

			(cTmpOHI)->( DbSkip() )
		EndDo
	END TRANSACTION

Return ( lDelOHI )


//-------------------------------------------------------------------
/*/{Protheus.doc} GetSincOper
Verifica se existe registro de rastreamento e retorna a operação para
fila de sincronização

@param  cEscrit   , caracter  , Código do escritório
@param  cFatura   , caracter  , Código da fatura
@param  lInclui   , logico    , Se verdadeiro operação de inclusão
@return cSincOper , caraceter , Tipo da operação: 4=Alteração; 5=Exclusão

@author  Jonatas Martins
@since   09/02/2018
@version 12.1.20
/*/
//-------------------------------------------------------------------
Static Function GetSincOper( cEscrit , cFatura , lInclui )
	Local cSincOper  := 0

	Default cEscrit := ""
	Default cFatura := ""
	Default lInclui := .F.

	OHI->( DbSetOrder(1) ) //OHI_FILIAL, OHI_CESCR, OHI_CFATUR, OHI_CCONTR, OHI_ITEM
	If OHI->( DbSeek( xFilial("OHI") + cEscrit  + cFatura ) )
		cSincOper := "4"
	Else
		cSincOper := IIF( lInclui , "3", "5" )
	EndIf

Return ( cSincOper )


//-------------------------------------------------------------------
/*/{Protheus.doc} J256FCarga
Função de filtro para carga inicial

@param   cKey   , caracter  , Chave do registro
@return  lFilter, logico    , Verdadeiro/Falso

@author  Jonatas Martins
@since   09/02/2018
@version 12.1.20
@obs     Função chamada no fonte JURA170
/*/
//-------------------------------------------------------------------
Function J256FCarga( cKey )
	Local aAreas  := {OHI->(GetArea()), GetArea()}
	Local lFilter := .T.

	Default cKey   := ""

	OHI->( DbSetOrder(1) )
	lFilter := OHI->( DbSeek( cKey ) )

	Aeval( aAreas , {|cArea| RestArea(cArea)} )

Return ( lFilter )


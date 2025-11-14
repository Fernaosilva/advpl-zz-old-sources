#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWCALENDARWIDGET.CH"
#INCLUDE "OGC010.CH"

/*{Protheus.doc} OGC010
(Rotina para Consulta da Necessidade de Reserva)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
*/
Function OGC010()
	Local bKeyF12		:= SetKey( VK_F12, { || OGC010INI() } )
	Private _oMBrowse 	:= Nil
	Private _cPergunte 	:= "OGC0100001"
	Private _aLegenda 	:= {}
	Private _oExtGet	:= NIL
	Private _oInttGet	:= NIL
	Private _lFirst		:= .F.
	Private _oDlg		:= NIL
	Private _oCalend 	:= Nil
	Private _oPnCalend	:= Nil
	Private _oPnCampsE	:= Nil
	Private _oPnCampsI	:= Nil
	Private _dDataAgd	:= STOD("")
	Private _dData		:= STOD("")
	Private _cHora		:= Space(5)
	Private _cClassExt	:= If( ColumnPos( 'DXP_CLAEXT' ) > 0 , Space(TamSx3("DXP_CLAEXT")[1])	, "")
	Private _cClassInt	:= If( ColumnPos( 'DXP_CLAINT' ) > 0 , Space(TamSx3("DXP_CLAINT")[1])	, "")
	Private _cNomExt	:= If( ColumnPos( 'NNA_NOME' ) > 0	 , Space(TamSx3("NNA_NOME")[1])		, "")
	Private _cNomInt	:= If( ColumnPos( 'NNA_NOME' ) > 0   , Space(TamSx3("NNA_NOME")[1])		, "")
	Private _aFieldsTm	:= {} // Array com os campos que serao utilizados pelo Filtro - FwFilter
	Private _cResInc	:= ""
	Private _lOgc010Ag 	:= .T.
	Private _lOgc010Re 	:= .T.

	//-- Proteção de Código - Se parametro não existe realiza a validação.
	If !(SuperGetMv('MV_AGRA001', , .F.))
		Help(" ",1,"OGC010AGRA001") //O parâmetro MV_AGRA001(Novo Conceito UBA) está desativado.
		Return(.F.)
	Endif

	_oMBrowse := FWMBrowse():New()
	OGC010NNY() // Função responsável por montar o browse
	_oMBrowse:Activate()

Return

/*{Protheus.doc} MenuDef
(Menu da Rotina: Necessidade de Reserva)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
@return ${aRotina}, ${Array com menus}
*/
Static Function MenuDef()

	Local aRotina 	:= {}

	aAdd( aRotina, { STR0047, "OGC10RES"  , 0, 4, 0, NIL } ) // #Reservar
	aAdd( aRotina, { STR0020, "OGC010EXV" , 0, 4, 0, NIL } ) // #Agendar Take-up
    aAdd( aRotina, { STR0067, "OGC010LOG" , 0, 4, 0, Nil } )  //#Historico

Return aRotina

/*{Protheus.doc} OGC010NNY
(Função que inicializa e monta o Browse de consulta)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
*/
Static Function OGC010NNY()

	Local aColumns	:= {}
	Local nX			:= 0
	Local aCposBrowse	:= {}
	Local nAuxTam		:= 0
	Local aCposQry	:= {}
	Local cQuery		:= OGC010QRY(.F.) // Monta a Query para o Browse

	nAuxTam := 0.40   // Indica que irei utilizar 40 % to tamanho definido no x3_tamanho para as colunas n. ficarem muito grandes

	//Define as colunas do Browse de Acordo com SX3 Para Buscar Tamanho,decimais Etc;
	aCposBrowse := {"NNY_CODCTR", "NNY_ITEM", "DXP_CODIGO", "DXP_DESRES", "NNY_DATINI", "NNY_DATFIM", "NNY_DTLTKP", "NJ0_NOME", "NNY_QTDINT", "DXQ_PSLIQU", "NNY_TKPQTD", "NJR_TIPALG", "DXQ_BLOCO", "DXP_DATTKP"}
	aCposQry    := {"NNY_CODCTR", "NNY_ITEM", "DXP_CODIGO", "DXP_DESRES", "NNY_DATINI", "NNY_DATFIM", "NNY_DTLTKP", "NJ0_NOME", "NNY_QTDINT", "DXQ_PSLIQU", "NNY_TKPQTD", "NJR_TIPALG", "DXQ_BLOCO", "DXP_DATTKP"}

	//Definindo as colunas do Browse
	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))

	// Monta as colunas com as suas respectivas caracteriscas

	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('LEGENDA')}")) // Dado que ira popular o campo
	aColumns[Len(aColumns)]:SetTitle(STR0057) // ST
	aColumns[Len(aColumns)]:SetSize(1) // Tamanho
	aColumns[Len(aColumns)]:SetDecimal(0) // Decimal
	aColumns[Len(aColumns)]:SetType('BT')
	aColumns[Len(aColumns)]:SetPicture('@BMP') // Picture
	aColumns[Len(aColumns)]:SetImage(.T.) // Apresenta a imagem conforme o conteudo do campo
	aColumns[Len(aColumns)]:SetAlign( 0 )//Define alinhamento
	aColumns[Len(aColumns)]:SetDoubleClick({|| BrwLegenda(STR0014, "Legenda", _aLegenda)}) // #Prioridade de Reservas

	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('DIAS')}")) // Dado que ira popular o campo
	aColumns[Len(aColumns)]:SetTitle(STR0001) // Título da coluna#Dias Limite
	aColumns[Len(aColumns)]:SetSize(6) // Tamanho
	aColumns[Len(aColumns)]:SetDecimal(0) // Decimal
	aColumns[Len(aColumns)]:SetType('N')
	aColumns[Len(aColumns)]:SetPicture('@E 999999') // Picture
	aColumns[Len(aColumns)]:SetAlign( 1 )//Define alinhamento

	// Adição de campos para o filtro
	aAdd(_aFieldsTm, {"OGC010CLS('DIAS')", STR0001, 'N', 6, 0, '@E 999999'})

	nX := 1
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}")) // Dado que ira popular o campo
	aColumns[Len(aColumns)]:SetTitle(AllTrim(SX3->X3_TITULO)) // Título da coluna#Contrato
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam) // Tamanho
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL) // Decimal
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE) // Picture
	aColumns[Len(aColumns)]:SetAlign( 1 )//Define alinhamento

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], AllTrim(SX3->X3_TITULO), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 2
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0002) // #Cadência
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[ Len(aColumns) ]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0002, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 3
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0046) // #Reserva
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[ Len(aColumns) ]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0046, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 4
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0083) // #Descrição da Reserva
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[ Len(aColumns) ]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0083, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 5
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('DATA', 'NNYTMP->NNY_DATINI')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0003) // #Entrega De
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetType(SX3->X3_TIPO) // Tipo de dado
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {'STOD(NNYTMP->NNY_DATINI)', STR0003, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 6
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('DATA', 'NNYTMP->NNY_DATFIM')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0004)// #Entrega Até
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetType(SX3->X3_TIPO)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"STOD(NNYTMP->NNY_DATFIM)", STR0004, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('TFISICO')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0005)// #Take-Up Físico
	aColumns[Len(aColumns)]:SetSize(3)
	aColumns[Len(aColumns)]:SetDecimal(0)
	aColumns[Len(aColumns)]:SetPicture("@!")
	aColumns[Len(aColumns)]:SetAlign( 0 )

	aAdd(_aFieldsTm, {"OGC010CLS('TFISICO')", STR0005, 'C', 3, 0, '@!'})

	nX := 7
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('DATA', 'NNYTMP->NNY_DTLTKP')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0052) // #Data Limin Take-Up
	aColumns[Len(aColumns)]:SetType(SX3->X3_TIPO)
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"STOD(NNYTMP->NNY_DTLTKP)", STR0052, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 8
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('CLIENTE')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0006) // #Cliente
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"OGC010CLS('CLIENTE')", STR0006, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 9
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0007)// #Qtd a Entregar
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0007, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 11
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0056) //"Qtd Take-Up Efetuado"
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0056, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 11
	SX3->(dbSeek( aCposBrowse[nX] )) //usa a formatação do campo da quantidade inicial
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('STAKEUP')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0008) // #"Saldo Take-UP"
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"OGC010CLS('STAKEUP')", STR0008, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 10
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0054)// #Qtd. Reservada
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0054, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 10
	SX3->(dbSeek( aCposBrowse[nX] )) //usa a formatação do campo da quantidade inicial
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('SLDRESERVA')}"))
	aColumns[Len(aColumns)]:SetTitle(STR0055)// #"Saldo à Reservar"
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"OGC010CLS('SLDRESERVA')", STR0055, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 12
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0053) // #Tipo Algodão
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0053, SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	nX := 13
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||"+aCposQry[ nX ]+"}"))
	aColumns[Len(aColumns)]:SetTitle(STR0009)// #Blocos Vinculados
	aColumns[Len(aColumns)]:SetSize(6)
	aColumns[Len(aColumns)]:SetDecimal(0)
	aColumns[Len(aColumns)]:SetPicture("@E 999999")
	aColumns[Len(aColumns)]:SetAlign( 2 )

	aAdd(_aFieldsTm, {"NNYTMP->" + aCposQry[ nX ], STR0009, 'N', 6, 0, "@E 999999"})

	nX := 14
	SX3->(dbSeek( aCposBrowse[nX] ))
	AAdd(aColumns,FWBrwColumn():New())
	aColumns[Len(aColumns)]:SetData( &("{||OGC010CLS('DATA', 'NNYTMP->DXP_DATTKP')}"))
	aColumns[Len(aColumns)]:SetTitle(AllTrim(SX3->X3_TITULO) ) // #Data Take-Up
	aColumns[Len(aColumns)]:SetSize(SX3->X3_TAMANHO  * nAuxTam)
	aColumns[Len(aColumns)]:SetDecimal(SX3->X3_DECIMAL)
	aColumns[Len(aColumns)]:SetPicture(SX3->X3_PICTURE)
	aColumns[Len(aColumns)]:SetAlign( 1 )

	aAdd(_aFieldsTm, {"STOD(NNYTMP->DXP_DATTKP)", AllTrim(SX3->X3_TITULO), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL, SX3->X3_PICTURE})

	_oMBrowse:SetDataQuery(.T.) // Seta o Browser como tipo de dado proveniente de uma query
	_oMBrowse:SetAlias('NNYTMP') // Alias definido pela query
	_oMBrowse:SetMenuDef("OGC010") // Menu utilizado pelo browser
	_oMBrowse:SetDescription(STR0021)	//Necessidades de Reserva
	_oMBrowse:SetColumns( aColumns ) // Colunas utilizadas pelo browser
	_oMBrowse:SetQuery(cQuery) // Query que o browser ira utilizar
	_oMBrowse:SetOnlyFields({'*'}) // Remove todos os campos extras exceto os definidos pelo aColumns
	_oMBrowse:SetQueryIndex({"NNY_FILIAL+NNY_CODCTR"})
	_oMBrowse:DisableDetails() // Desabilita os detalhes do browser
	_oMBrowse:bOnStartFilter	:= { |oFilter,cAliastmp| OGC010FLT(oFilter, cAliastmp) } // Bloco de código invocado ao clicar no botão do filtro, sendo responsavel por montar o filtro

Return

/*{Protheus.doc} OGC010CLS
(Função que popula o Browser com os dados da query)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
@param cCampo, character, (Campo idendificador da coluna)
@param cCampData, character, (Data em string para conversão)
@return ${return}, ${Valor a ser populado no campo da coluna}
*/
Function OGC010CLS(cCampo, cCampData)

	Local xValor 		:= Nil
	Local aLegends	:= Iif(!Empty(MV_PAR06), Separa(MV_PAR06, ';'), {}) // Array de dias para legenda
	Local nFaixa		:= 0
	Local nIt			:= 0
	Local nX			:= 0
	Local lItBreak	:= .F.

	For nX := 1 To Len(aLegends) // Loop para remover itens vazios do array  aLegends
		If lItBreak
			Exit
		EndIf
		For nIt := 1 To Len(aLegends)
			If Empty(aLegends[nIt])
				aDel(aLegends, nIt)
				aSize(aLegends, Len(aLegends) - 1)
				Exit
			EndIf
			If nIt == Len(aLegends)
				lItBreak := .T.
			EndIf
		Next nIt
	Next nX

	If cCampo == 'CLIENTE' // Se for o campo cliente, popula com a entidade
		xValor := Posicione("NJ0", 1, xFilial("NJ0") + NNYTMP->NJR_CODENT + NNYTMP->NJR_LOJENT, "NJ0_NOME")
	ElseIf cCampo == 'LEGENDA' .AND. Len(aLegends) > 0 // Popula as legendas conforme o periodo em dias
		nFaixa := (sTod(NNYTMP->NNY_DTLTKP) - DDATABASE)
		If Len(aLegends) >= 1 .AND. nFaixa >= 0 .AND. nFaixa <= Val(aLegends[1])
			xValor := "BR_LARANJA"
		ElseIf Len(aLegends) >= 2 .AND. nFaixa > Val(aLegends[1]) .AND. nFaixa <= Val(aLegends[2])
			xValor := "BR_AMARELO"
		ElseIf Len(aLegends) >= 3 .AND. nFaixa > Val(aLegends[2]) .AND. nFaixa <= Val(aLegends[3])
			xValor := "BR_VERDE"
		ElseIf	Len(aLegends) >= 4 .AND. nFaixa > Val(aLegends[3]) .AND. nFaixa <= Val(aLegends[4])
			xValor := "BR_AZUL"
		ElseIf Len(aLegends) >= 5 .AND. nFaixa > Val(aLegends[4]) .AND. nFaixa <= Val(aLegends[5])
			xValor := "BR_BRANCO"
		ElseIf nFaixa < 0
			xValor := "BR_VERMELHO"
		Else
			xValor := "BR_CINZA"
		EndIf
	ElseIf cCampo == 'LEGENDA' .AND. Len(aLegends) = 0
		nFaixa := (sTod(NNYTMP->NNY_DTLTKP) - DDATABASE)
		If nFaixa < 0
			xValor := "BR_VERMELHO"
		Else
			xValor := "BR_AZUL_CLARO"
		EndIf
	ElseIf cCampo == 'DIAS'
		If Empty(NNYTMP->NNY_DTLTKP)
			xValor := 0
		Else
			xValor := (sTod(NNYTMP->NNY_DTLTKP) - DDATABASE)
		EndIf
	ElseIf cCampo == 'DATA' // Converte a data obtida do banco em tipo data
		xValor := sToD(&(cCampData))
	ElseIf cCampo == 'TFISICO' // Popula dependendo do tipo físico
		If NNYTMP->NJR_TKPFIS = '1'
			xValor := "SIM"
		Else
			xValor := "NÃO"
		EndIf
	ElseIf cCampo == 'STAKEUP' // Popula o browser com o direncial de take-up de cada cadência
		xValor := NNYTMP->NNY_QTDINT - NNYTMP->NNY_TKPQTD
	ElseIf cCampo == 'SLDRESERVA' // Popula o browser com o direncial de Saldo Takeup e Reserva
		xValor := (NNYTMP->NNY_QTDINT - NNYTMP->NNY_TKPQTD) - NNYTMP->DXQ_PSLIQU
		if xValor < 0 //ajuste para não apresentar saldo negativo.
			xValor := 0
		endif
	EndIf

Return xValor

/*{Protheus.doc} OGC010INI
(Função acionada pela tecla F12 - para Consulta)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
*/
Static Function OGC010INI()

	Local cQuery := ""

	cQuery := OGC010QRY(.T.) // Monta a query quando chamada via F12

	If !Empty(cQuery)
		_oMBrowse:CleanFilter(.T.) // Limpa o Filtro
		_oMBrowse:SetQuery(cQuery) // Seta um nova query
		_oMBrowse:UpdateBrowse() // Atualiza os itens do browser
		_oMBrowse:Refresh() // Aplica o Refresh no browser
	EndIf

Return

/*{Protheus.doc} OGC010QRY
(Função que monta a query para utilização da população de dados do Browse)
@type function
@author roney.maia
@since 20/03/2017
@version 1.0
@param lPergunte, ${lPergunte}, (.F. = Pergunte iniciado ao abrir a rotina, .T. = Pergunte iniciado pela tecla F12)
@return ${return}, ${Retorna a query montada a partir do pergunte}
*/
Static Function OGC010QRY(lPergunte)

	Local nVarPerc	:= SuperGetMv("MV_AGRO001", , 0) // Parametro de percentual de variação do produto
	Local aLegends	:= {}
	Local nIt			:= 0
	Local nIt2			:= 0
	Local nX			:= 0
	Local lItBreak	:= .F.
	Local cQuery		:= ""
	Local cQueryCmp 	:= "NNY_FILIAL, NNY_CODCTR, NNY_ITEM, NNY_DATINI, NNY_DATFIM, NNY_DTLTKP, NNY_QTDINT, NNY_TKPQTD, "
	Local cQueryGrp 	:= "NNY_FILIAL, NNY_CODCTR, NNY_ITEM, NNY_DATINI, NNY_DATFIM, NNY_DTLTKP, NNY_QTDINT, NNY_TKPQTD, "
	cQueryCmp 			+= "NJR_CODENT, NJR_LOJENT, NJR_TKPFIS, NJR_TIPALG, ISNULL(DXP_CODIGO, '') AS DXP_CODIGO, ISNULL(DXP_DESRES, '') AS DXP_DESRES, ISNULL(DXP_DATTKP, '') AS DXP_DATTKP, COUNT(DXQ_BLOCO) AS DXQ_BLOCO, ISNULL(SUM(DXQ_PSLIQU),0) AS DXQ_PSLIQU "
	cQueryGrp			+= "NJR_CODENT, NJR_LOJENT, NJR_TKPFIS, NJR_TIPALG, DXP_CODIGO, DXP_DESRES, DXP_DATTKP"

	If lPergunte // Pergunte acionado pela tecla F12
		If ! Pergunte(_cPergunte, .T.)
			Return cQuery
		EndIf
	Else // Se .T. foi chamado pelo pergunte ao abrir a rotina pela primeira vez
		If ! Pergunte(_cPergunte, .T.)
			cQuery := "SELECT "+ cQueryCmp +" FROM "+ RetSqlName('NNY') + " NNYTMP"
			cQuery += ", " + RetSqlName('NJR')
			cQuery += ", " + RetSqlName('DXP')
			cQuery += ", " + RetSqlName('SB5')
			cQuery += ", " + RetSqlName('DXQ')
			cQuery += " WHERE NNYTMP.NNY_CODCTR = ''"
			cQuery += " GROUP BY " + cQueryGrp
			Return cQuery
		EndIf
	EndIf

	_aLegenda := {} // Reseta o Array de Legendas devido a novos parametros

	aLegends := Iif(!Empty(MV_PAR06), Separa(MV_PAR06, ';'), {})

	For nX := 1 To Len(aLegends)
		If lItBreak
			Exit
		EndIf
		For nIt := 1 To Len(aLegends)
			If Empty(aLegends[nIt])
				aDel(aLegends, nIt)
				aSize(aLegends, Len(aLegends) - 1)
				Exit
			EndIf
			If nIt == Len(aLegends)
				lItBreak := .T.
			EndIf
		Next nIt
	Next nX

	If Len(aLegends) > 0 // Monta a legenda que sera apresentada no clique duplo nos itens da coluna da legenda
		aAdd(_aLegenda, { "BR_VERMELHO"   , STR0010}) // #Data limite de take-up expirado
		For nIt2 := 1 To Len(aLegends)
			If nIt2 == 1
				aAdd(_aLegenda, { "BR_LARANJA"  , cValToChar(aLegends[1]) + " - " + STR0011}) // #Dias
			ElseIf nIt2 == 2
				aAdd(_aLegenda, { "BR_AMARELO"    , cValToChar(aLegends[2]) + " - " + STR0011}) // #Dias
			ElseIf nIt2 == 3
				aAdd(_aLegenda, { "BR_VERDE"   , cValToChar(aLegends[3]) + " - " + STR0011}) // #Dias
			ElseIf nIt2 == 4
				aAdd(_aLegenda, { "BR_AZUL" , cValToChar(aLegends[4]) + " - " + STR0011}) // #Dias
			ElseIf nIt2 == 5
				aAdd(_aLegenda, { "BR_BRANCO", AllTrim(cValToChar(aLegends[5])) + " - " + STR0011}) // #Dias
			EndIf
		Next nIt2
		aAdd(_aLegenda, { "BR_CINZA"   , STR0012 + " " + AllTrim(cValToChar(aLegends[Len(aLegends)])) + " " + STR0011}) // #Data limite de Take-up maior que#Dias
	Else
		aAdd(_aLegenda, { "BR_VERMELHO"   , STR0010 }) // #Data limite de take-up expirado
		aAdd(_aLegenda, { "BR_AZUL_CLARO"   ,  STR0013}) // #Prioridades do limite de Takeup
	EndIf

	cQuery := "SELECT "+ cQueryCmp +" FROM "+ RetSqlName('NNY') + " NNYTMP"

	cQuery += " INNER JOIN " + RetSqlName('NJR') + " NJRTMP ON"
	cQuery += " NJRTMP.D_E_L_E_T_ <> '*'"
	cQuery += " AND NJRTMP.NJR_FILIAL = '" + xFilial('NJR') + "'"
	cQuery += " AND NJRTMP.NJR_CODCTR = NNYTMP.NNY_CODCTR"
	cQuery += " AND (NJRTMP.NJR_STATUS = 'A' OR NJRTMP.NJR_STATUS = 'I')"

	cQuery += " LEFT OUTER JOIN " + RetSqlName('DXP') + " DXPTMP ON"
	cQuery += " DXPTMP.D_E_L_E_T_ <> '*'"
	cQuery += " AND DXPTMP.DXP_FILIAL = '" + xFilial('DXP') + "'"
	cQuery += " AND DXPTMP.DXP_CODCTP = NJRTMP.NJR_CODCTR"
	cQuery += " AND DXPTMP.DXP_ITECAD = NNYTMP.NNY_ITEM"
	cQuery += " AND DXPTMP.DXP_STATUS <> '2'"

	cQuery += " INNER JOIN " + RetSqlName('SB5') + " SB5TMP ON"
	cQuery += " SB5TMP.D_E_L_E_T_ <> '*'"
	cQuery += " AND SB5TMP.B5_FILIAL = '" + xFilial('SB5') + "'"
	cQuery += " AND SB5TMP.B5_COD = NJRTMP.NJR_CODPRO"
	cQuery += " AND SB5TMP.B5_TPCOMMO = '2'"

	cQuery += " LEFT OUTER JOIN " + RetSqlName('DXQ') + " DXQTMP ON"
	cQuery += " DXQTMP.D_E_L_E_T_ <> '*'"
	cQuery += " AND DXQTMP.DXQ_FILIAL = '" + xFilial('DXQ') + "'"
	cQuery += " AND DXQTMP.DXQ_CODRES = DXPTMP.DXP_CODIGO"

	cQuery += " WHERE NNYTMP.D_E_L_E_T_ <> '*'"
	cQuery += " AND NNYTMP.NNY_FILIAL = '" + xFilial('NNY') + "'"

	If (!Empty(MV_PAR01)) .AND. (!Empty(MV_PAR02))  // Entrega De ? Entrega Até ?
		cQuery += " AND (((NNY_DATINI BETWEEN '" + dToS(MV_PAR01) + "' AND '"  + dToS(MV_PAR02) + "') OR "
		cQuery += "      (NNY_DATFIM BETWEEN '" + dToS(MV_PAR01) + "' AND '"  + dToS(MV_PAR02) + "')) "
		cQuery += "   OR (('"+dToS(MV_PAR01)+ "' BETWEEN NNY_DATINI AND NNY_DATFIM ) OR "
		cQuery += "       ('"+dToS(MV_PAR02)+ "' BETWEEN NNY_DATINI AND NNY_DATFIM ))) "
	EndIf

	If (!Empty(MV_PAR01)) .AND. (Empty(MV_PAR02))  // Entrega De ? Entrega Até ?
		cQuery += " AND (NNY_DATINI >= '" + dToS(MV_PAR01) + "')"
	EndIf

	If (Empty(MV_PAR01)) .AND. (!Empty(MV_PAR02))  // Entrega De ? Entrega Até ?
		cQuery += " AND (NNY_DATFIM <= '" + dToS(MV_PAR02) + "')"
	EndIf

	If !Empty(MV_PAR03) // T.Físico
		If MV_PAR03 != 3
			cQuery += " AND NJR_TKPFIS = " + cValToChar(MV_PAR03)
		EndIf
	EndIf

	If !Empty(MV_PAR04)
		cQuery += " AND NNY_DTLTKP <= '" + dToS(MV_PAR04) + "'"
	EndIf

	If !Empty(MV_PAR05)
		cQuery += " AND NJR_TIPO = '" + cValToChar(MV_PAR05) + "'"
	EndIf

	cQuery += " AND (NNY_QTDINT - (NNY_QTDINT * NJR_TOLENT / 100 )) > NNY_TKPQTD"	 // Take up igual ou maior que o percentual minimo não é listado
	cQuery += " GROUP BY " + cQueryGrp
	cQuery += " ORDER BY NNY_DTLTKP "

Return cQuery

/*{Protheus.doc} OGC010LVL
(Função de validação do campo Prioridade de Remessa na Pergunta - SX1)
@type function
@author roney.maia
@since 23/03/2017
@version 1.0
@param cValor, character, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
*/
Function OGC010LVL(cValor)

	Local lRet 		:= .T.
	Local aLegends 	:= Iif(!Empty(cValor), Separa(MV_PAR06, ';'), {})
	Local nTamLeg		:= 0
	Local nIt 			:= 0
	Local nIt2 		:= 0
	Local nIt3			:= 0
	Local nX			:= 0
	Local lItBreak	:= .F.

	For nX := 1 To Len(aLegends) // Redimensiona o tamanho do array se caso posições em branco
		If lItBreak
			Exit
		EndIf
		For nIt3 := 1 To Len(aLegends)
			If Empty(aLegends[nIt3])
				aDel(aLegends, nIt3)
				aSize(aLegends, Len(aLegends) - 1)
				Exit
			EndIf
			If nIt3 == Len(aLegends)
				lItBreak := .T.
			EndIf
		Next nIt3
	Next nX

	nTamLeg := Len(aLegends)

	If nTamLeg > 0
		If nTamLeg >= 1
			If nTamLeg > 5
				Help('', 1, "OGC0100001") // #Máximo de dias informados não podem ser maior que 5.
				Return .F.
			EndIf
			For nIt := 1 To nTamLeg
				For nIt2 := 1 To Len(aLegends[nIt])
					If SubStr(aLegends[nIt], nIt2, 1) == '-'
						Help('', 1, "OGC0100002") // #Favor informar valores positivos
						Return .F.
					EndIf
				Next nIt2
			Next nIt
			For nIt := 1 To nTamLeg - 1
				If Val(aLegends[nIt]) > Val(aLegends[nIt + 1])
					Help('', 1, "OGC0100003") // #Os dias devem ser informados em valores crescentes
					Return .F.
				EndIf
				If Val(aLegends[nIt]) = Val(aLegends[nIt + 1])
					Help('', 1, "OGC0100004") // #Os dias informados não podem ser iguais
					Return .F.
				EndIf
			Next nIt
		EndIf
	EndIf

Return lRet

/*{Protheus.doc} OGC010FLT
(Função responsável por construir o filtro para utilização com
o Browse utilizando o SetQuery)
@type function
@author roney.maia
@since 30/03/2017
@version 1.0
*/
Static Function OGC010FLT(oFilter, cAliastmp)

	Local oFilterBrw	:= _oMBrowse:FWFilter() // Obtem o filtro instanciado pelo browse na ativação

	oFilterBrw:SetAlias("NNYTMP") // Seta um alias para o filtro
	oFilterBrw:SetField(_aFieldsTm) // Seta os campos disponiveis para o filtro

Return

/*{Protheus.doc} OGC10RES
Função que realiza a reserva atraves da rotina AGRA720.

@author 	ana.olegini
@since 		29/03/2017
@version 	1.0
@return 	lContinua, logico, para verdadeiro .t. para falso .f.
/*/
Function OGC10RES()
	Local lContinua := .T.
	Local nRetorno	:= 0
	Local cPrograma := STR0050		//Agra720 - Reservas
	Local cTitulo	:= ''
	Local cReserva	:= NNYTMP->DXP_CODIGO

	Local aItens	:= {}
	Local aItensBkp := {}
	Local nOper     := Nil

	//*Envia para rotina AGRA720
	Private _cSafraCad 	:= Alltrim(Posicione("NJR",1,xFilial("NJR")+NNYTMP->NNY_CODCTR, "NJR_CODSAF"))
	Private _cCodOgCli	:= Posicione("NJ0", 1, xFilial("NJ0") + NNYTMP->NJR_CODENT + NNYTMP->NJR_LOJENT, "NJ0_CODCLI")
	Private _cCodOgLoj	:= Posicione("NJ0", 1, xFilial("NJ0") + NNYTMP->NJR_CODENT + NNYTMP->NJR_LOJENT, "NJ0_LOJCLI")
	Private _cCntrCade 	:= NNYTMP->NNY_CODCTR
	Private _cItemCade 	:= NNYTMP->NNY_ITEM
	Private _cCodClass 	:= Posicione("NJR",1,xFilial("NJR")+NNYTMP->NNY_CODCTR, "NJR_TIPALG")

	if !empty(_cCntrCade)
		dbSelectArea("DXP")
		dbSetOrder(1)
		If dbSeek(xFilial("DXP")+cReserva)
			//*Para alteração
			cTitulo  := STR0048
			nOper    := MODEL_OPERATION_UPDATE
			aItensBkp := OGX014QRY(Nil, cReserva ) // Executa a query para buscar as reservas com agendamentos
			nRetorno := FWExecView (cTitulo, cPrograma, MODEL_OPERATION_UPDATE,/*oDlg*/ , {||.T.},/*bOk*/ ,12/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )
			aItens	  := OGX014QRY(Nil, cReserva ) // Executa a query para buscar as reservas com agendamentos
	    Else
	    	//*Para inclusão
	    	cTitulo  := STR0049
	    	nOper    := MODEL_OPERATION_INSERT
	 		nRetorno := FWExecView (cTitulo, cPrograma, MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ ,12/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ )
	    Endif

		If nRetorno == 0
			lContinua := .T.
		ElseIf nRetorno == 1
			lContinua := .F.
		EndIf
		_oMBrowse:UpdateBrowse() // Atualiza o browser
	endif

Return(lContinua)

/*{Protheus.doc} OGC010EXV
(Função que realizará a chamada a Rotina de Agendamento do Take-Up (OGX014))
@type function
@author roney.maia
@since 26/05/2017
@version 1.0
*/
Function OGC010EXV()
	Local nRet				:= 1
	Local lRet				:= .T.
	Local aButtons 		:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0058},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} // # Fechar
	PRIVATE _lAgdAtrs  	:= .F.
	Private _oCalend 		:= Nil // Objeto referente ao calendario
	Private _aItens		:= {} // Array de itens agendados que serão apresentados na widget de calendário
	Private _aItensBkp  	:= {}
	Private _cCodRes		:= "" // Código da reserva que será atribuida para o caso de ouver desposicionamento do browse
	Private _lIns			:= .F. // Varável de controle para indicar se é modo de inserção
	Private _nOperation	:= MODEL_OPERATION_VIEW
	Private _aPoolDt		:= {} // Array de botões de dias da agenda

	_lOgc010Ag  	:= .T. // .F. quando existe agendamento na  e .T. Quando não existe agendamento na reserva.
	_lOgc010Re  	:= .T. // .F. quando existe agendamento na  e .T. Quando não existe agendamento na reserva.
	_lAgdAtrs		:= .F. // Quanto .T. deverá abrir a tela para motivo de agendamento atrasado no AGRA720

	If (sTod(NNYTMP->NNY_DTLTKP) - DDATABASE) < 0 // Se a data limite do take-up for menor que a data atual
	   //Chama a tela de Justificativa para informar o motivo do atraso no agendamento
		dBSelectArea("DXP") // Seleciona a tabela da DXP
		DXP->(dbSetOrder(1)) // Seta o indice utilizado
		DXP->(dbSeek(xFilial("DXP") + NNYTMP->DXP_CODIGO)) // procura e posiciona no registro que será atualizado

	   If .NOT. Empty(NNYTMP->DXP_CODIGO) .AND. Empty(DXP->DXP_DATAGD) // se o codigo da reserva da cadencia não existe e está atrasado, então Deve informar o motivo do TU atrasado
   	        If 0 == AGRGRAVAHIS(STR0068, "DXP",FwxFilial('DXP')+NNYTMP->DXP_CODIGO,"O" )  //#Motivo Inclusão Take-up atrasado
   	           Return
   	        EndIf
   	   ElseIF Empty(DXP->DXP_DATAGD)
   	   		_lAgdAtrs	:= .T.
   	   EndIf
   	EndIf

	If Empty(NNYTMP->DXP_CODIGO) // se o codigo da reserva da cadencia não existe, então sera realizado uma nova reserva
		_cCodRes := NNYTMP->DXP_CODIGO
		nRet := FWExecView(STR0025, 'OGX014', MODEL_OPERATION_INSERT, , {|| .T.}, , 5 / 100, aButtons) // # "Agendamento de Take-Up
		_lOgc010Re := .F.
	Else
		dBSelectArea("DXP") // Seleciona a tabela da DXP
		DXP->(dbSetOrder(1)) // Seta o indice utilizado
		DXP->(dbSeek(xFilial("DXP") + NNYTMP->DXP_CODIGO)) // procura e posiciona no registro que será atualizado

		If !Empty(DXP->DXP_DATAGD) .AND. !Empty(DXP->DXP_HORAGD) // Verifica se a reserva ja possui um agendamento
	 		MsgInfo( STR0031 + " " + Day2Str(DXP->DXP_DATAGD) + ;  // # "A Reserva já possui agendamento para a data"
	 				"/" + Month2Str(DXP->DXP_DATAGD) + "/" + Year2Str(DXP->DXP_DATAGD) + " " + STR0032 + " " + AllTrim(DXP->DXP_HORAGD) + " " + STR0033) // #às#horas.
	 		_lOgc010Ag := .F.  //seta valor verdadeiro identificar que ja existe agenda. Usado no registro de histórico do agra720
		EndIf

		_cCodRes := NNYTMP->DXP_CODIGO
		nRet := FWExecView(STR0025, 'OGX014', MODEL_OPERATION_UPDATE, , {|| .T.}, , 5 / 100, aButtons) // # "Agendamento de Take-Up

		dBCloseArea("DXP")
	EndIf

	If nRet == 0
		lRet := .T.
	ElseIf nRet == 1
		lRet := .F.
	EndIf

	_oMBrowse:UpdateBrowse() // Atualiza os registros do browse

Return lRet

/*{Protheus.doc} OGC010LOG
   c
(Função executa AGRHISTTAB para exibir o log de motivos ou de alteração
@type function
@author Marcelo Ferrari
@since 14/06/2017
@version 1.0
@param cTipo, character
@return ${Nil}, ${return_description}
*/
Function OGC010LOG() //cTabela,cChave,nSubStr)

	Local cChave := FwxFilial('DXP') + NNYTMP->DXP_CODIGO
    AGRHISTTABE("DXP",cChave,NIL)
    _oMBrowse:UpdateBrowse() // Atualiza os registros do browse
Return
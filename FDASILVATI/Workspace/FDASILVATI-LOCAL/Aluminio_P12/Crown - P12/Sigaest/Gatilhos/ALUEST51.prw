#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE 'TOPCONN.CH'

//CONSTANTES
#DEFINE STR_PULA Chr(13)+Chr(10)
#DEFINE MAXPASSO 4

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST51
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Gatilho que preenche as informacoes        | 358797
//          |                   | adicionais na tabela ZA5.                  |
//          |                   | Ultima nota utilizada, Peso Unitario,      |
//          |                   | , Peso Total, Preco unitario e preco notal |
// ---------+-------------------+--------------------------------------------+---------------
// 30/05/17 | Andre (MRC)       | Ajsutado condição query                    | 364671
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST51( _nOpc )
	LOCAL _cArqQry
	LOCAL _nPesLiq	:=	0
	LOCAL _nPesBru	:=	0
	LOCAL _nPrcUni	:=	0
	LOCAL _cCli		:=	SPACE( 06 )
	LOCAL _cLoja	:=	SPACE( 02 )
	LOCAL _cCod		:=	FWFldGet("ZA5_CODPRO")
	LOCAL _cDoc		:=	""
	LOCAL _dDataDe	:=	CTOD("  /  /  ")
	LOCAL _dDataAte	:=	CTOD("  /  /  ")
	LOCAL _cTipo	:=	"N"
	LOCAL _xRet
	LOCAL cQuery	:= ""

	If ALTERA
		_cCli		:= ZA4->ZA4_CODCLI
		_cLoja		:= ZA4->ZA4_LOJCLI
		_dDataDe	:= ZA4->ZA4_APUDE
		_dDataAte	:= ZA4->ZA4_APUATE
	ElseIf INCLUI
		_cCli		:= M->ZA4_CODCLI
		_cLoja		:= M->ZA4_LOJCLI
		_dDataDe	:= M->ZA4_APUDE
		_dDataAte	:= M->ZA4_APUATE
	Endif

	PUBLIC _cCodPro	:= _cCod

	If SELECT("TRBQuery") > 0
		dbSelectArea("TRBQuery")
		dbCloseArea()
	Endif

	cQuery  := " SELECT "
	cQuery	+= "     SD2.D2_DOC, SD2.D2_PRUNIT, SD2.D2_SERIE, SD2.D2_COD, SB1.B1_PESO AS PESOLIQ, SB1.B1_PESOBR "
	cQuery	+= " FROM " + RetSQLName("SB1") + " SB1, " + RetSQLName("SD2") + " SD2 "
	cQuery	+= " WHERE "
	cQuery	+= "     SD2.D2_DOC = ( SELECT "
	cQuery	+= "                       MAX( SD2.D2_DOC ) "
	cQuery	+= "                    FROM " + RetSQLName("SD2") + " SD2 "
	cQuery	+= "                    WHERE "
	cQuery	+= "                        SD2.D2_FILIAL   = '" + xFilial("SD2") + "'"
	cQuery	+= "                    AND SD2.D2_EMISSAO >= '" + DTOS( _dDataDe ) + "'"
	cQuery	+= "                    AND SD2.D2_EMISSAO <= '" + DTOS( _dDataAte ) + "'"
	cQuery	+= "                    AND SD2.D2_CLIENTE  = '" + _cCli + "'"
	cQuery	+= "                    AND SD2.D2_LOJA     = '" + _cLoja + "'"
	cQuery	+= "                    AND SD2.D2_COD      = '" + _cCod + "'"

	//Chamado : 364671
	//Ajustado condição query
	cQuery	+= "                    AND SD2.D2_TIPO     = '" + _cTipo + "'"
	cQuery	+= "                    AND SD2.D_E_L_E_T_  = ' ' "

	cQuery	+= "                  ) "
	cQuery	+= " AND SD2.D2_FILIAL  = '" + xFilial("SD2") + "'"
	cQuery	+= " AND SB1.B1_FILIAL  = SD2.D2_FILIAL "
	cQuery	+= " AND SB1.B1_COD     = SD2.D2_COD "
	cQuery	+= " AND SD2.D2_CLIENTE = '" + _cCli + "'"
	cQuery	+= " AND SD2.D2_LOJA    = '" + _cLoja + "'"
	cQuery	+= " AND SD2.D2_COD     = '" + _cCod + "'"
	cQuery	+= " AND SD2.D2_TIPO    = '" + _cTipo + "'"
	cQuery	+= " AND SD2.D_E_L_E_T_ = ' '"
	cQuery	+= " AND SB1.D_E_L_E_T_ = ' '"
	cQuery	:= ChangeQuery( cQuery )

	MemoWrite("ALUEST51.SQL", cQuery )
	dbUseArea(.T., "TopConn", TCGenQry(, , cQuery), "TRBQuery", .F., .F. )
	dbSelectArea("TRBQuery")

	If !EOF()
		_nPrcUni	:= TRBQuery->D2_PRUNIT
		_nPesLiq	:= TRBQuery->PESOLIQ
		_nPesBru	:= TRBQuery->B1_PESOBR
		_cDoc		:= TRBQuery->D2_DOC

		If _nOpc==1
			_xRet	:=	_nPrcUni

		Elseif _nOpc==2
			_xRet	:=	_nPesLiq

		Elseif _nOpc==3
			_xRet	:=	FWFldGet("ZA5_QUANT")*_nPesLiq

		Elseif _nOpc==4
			_xRet	:=	FWFldGet("ZA5_QUANT")*_nPrcUni

		Elseif _nOpc==5
			_xRet	:=	_cDoc

		Endif
	Else
		MsgInfo("Não encontrado Faturamento para o Cliente nesse período escolhido", "Aviso - ALUEST51")
	Endif

Return( _xRet )
#INCLUDE "Protheus.ch"
#INCLUDE "Topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN52 ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 04/05/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio de Pagamentos Dia Fechado					  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIN - PROJETO A021/14 - FINNET - CHAMADO 346263 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data     ³Chamado³ Motivo da Alteracao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Andre (MRC)   ³ 13/10/16 ³ 346263³ Adicionado campo data para controle³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Andre (MRC)   ³ 29/11/16 ³ 357583³ Ajustado query de retorno          ³±±
±±³               ³          ³       ³ dos titulos com dt. de pagamento   ³±±
±±³               ³          ³       ³ e resumido por natureza financeira ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN52()

//Variaveis Locais
Local _cDesc1  := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2  := "de acordo com os parametros informados pelo usuario."
Local _cDesc3  := "Relatório de Pagamentos Dia Fechado "
Local _cPict   := ""
Local _cTitulo := "Relatório de Pagamentos Dia Fechado "
Local _cCabec1 := ""
Local _cCabec2 := ""
Local _cPerg   := "Z_ALUFIN52"
Local _nLin    := 80
Local _nQtdBan := 0
Local _aOrd := {}

//Variaveis Privadas
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private _cCbTxt    := ""
Private _climite   := 132
Private _cTamanho  := "P"
Private _cNomeprog := "ALUFIN52" // Coloque aqui o nome do programa para impressao no cabecalho
Private _nTipo     := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private m_pag      := 01
Private _wnrel     := "ALUFIN52" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _cString   := "SEA"
Private _aPos      := {}
Private _aDados    := {}

//Perguntas
ValidPerg(_cPerg)
Pergunte(_cPerg, .F.)

//Monta a interface padrao com o usuario...
_wnrel := SetPrint(_cString, _cNomeprog, _cPerg, @_cTitulo, _cDesc1, _cDesc2, _cDesc3, .F., _aOrd, .T., _cTamanho, , .T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
	Return
Endif

_nTipo := If( aReturn[4] == 1, 15, 18 )

//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_cCabec1  :="NATUREZA                                  VALOR(R$)            DATA "
//           XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  999,999,999,999.99
_aPos    := {00,                                       42,                  63}

//Monta Query com os dados que terao movimentacao na data informada
_nQtdBan := FIN52QRY()
If _nQtdBan > 0
	RptStatus({|| FUN52RUN(_cCabec1, _cCabec2, _ctitulo, _nLin, _nQtdBan) }, _ctitulo) 	//Processamento. RPTSTATUS monta janela com a regua de processamento
EndIf

//Valida se o alias esta em uso
If Select("TRBBAN") > 0
	TRBBAN->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ FUN52RUN º Autor ³ AP6 IDE            º Data ³  04/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FUN52RUN(_cCabec1,_cCabec2,_ctitulo,_nLin,_nQtdBan)

//Variaveis Locais
Local _aCabec   := {"Cod. Natureza", "Descr. Natureza", "Valor", "Data"} //Cabec do Excel
Local _cQuery   := ""
Local _nTotBan  := 0
Local _cEol     := CHR(13) + CHR(10)
Local _lAbreExc := IIf(MV_PAR04 = 1, .T., .F.)

SetRegua( _nQtdBan )			//Tamanho da regua de processamento
dbSelectArea("TRBBAN")		//Abre o alias
TRBBAN->( dbGoTop() )			//Reposiciona no inicio
While TRBBAN->( !EOF( ) )	//Percorre todos os registros

	//Andre (MRC) 29/11/16
	//	Chamado: 357583
	//	Descric: Ajustado logica while para satisfazer nova sistematica da query

	cBanco	:= TRBBAN->BANCO
	IncRegua()
	_nTotBan := 0

	If lAbortPrint
		@_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif

	//Impressao do cabecalho do relatorio. . .
	If _nLin > 70 // Salto de Página. Neste caso o formulario tem 70 linhas...
		Cabec(_ctitulo, _cCabec1, _cCabec2, _cNomeProg, _cTamanho, _nTipo)
		_nLin := 08
	Endif

	dbSelectArea("SA6")
	dbSetOrder(1)
	dbSeek( xFilial("SA6") + TRBBAN->BANCO + TRBBAN->AGENCIA + TRBBAN->NRO_CONTA )

	//Impressao dos dados do banco
	@_nLin,_apos[1] PSAY "BANCO: " + Alltrim(TRBBAN->BANCO) + " - " + Alltrim(SA6->A6_NOME) + " AGENCIA: " + Alltrim(TRBBAN->AGENCIA) + " CONTA: " + Alltrim(TRBBAN->NRO_CONTA)
	_nLin := _nLin + 1 // Avanca a linha de impressao
	@_nLin,_apos[1] PSAY Replicate("-",80)
	_nLin := _nLin + 1 // Avanca a linha de impressao

	//Array de dados para o excel
	aadd(_aDados,{"","",""})
	aadd(_aDados,{"BANCO: " + Alltrim(TRBBAN->BANCO) + " - " + Alltrim(SA6->A6_NOME) + " AGENCIA: " + Alltrim(TRBBAN->AGENCIA) + " CONTA: " + Alltrim(TRBBAN->NRO_CONTA),"","" })
	aadd(_aDados,{"","",""})

	While TRBBAN->( !EOF() ) .AND. TRBBAN->BANCO == cBanco

		//Impressao do cabecalho do relatorio. . .
		If _nLin > 70 // Salto de Página. Neste caso o formulario tem 70 linhas...
			Cabec(_ctitulo, _cCabec1, _cCabec2, _cNomeProg, _cTamanho, _nTipo)
			_nLin := 08
		Endif

		//Impressao
		@_nLin,_apos[1] PSAY Alltrim( TRBBAN->ED_CODIGO ) + " - " + Alltrim( TRBBAN->ED_DESCRIC )
		@_nLin,_apos[2] PSAY Alltrim( Transform( TRBBAN->E2_SALDO, PESQPICT( "SE2", "E2_VALOR" ) ) )
		@_nLin,_apos[3] PSAY MV_PAR01
		_nLin		:= _nLin + 1 // Avanca a linha de impressao
		_nTotBan	:= _nTotBan + TRBBAN->E2_SALDO

		//Array de dados para o excel
		AAdd(_aDados, { Alltrim( TRBBAN->ED_CODIGO ), Alltrim( TRBBAN->ED_DESCRIC ), Alltrim( Transform( TRBBAN->E2_SALDO, PESQPICT( "SE2", "E2_VALOR" ) ) ), DTOC( MV_PAR01 ) } )

		//Proxima Linha
		dbSelectArea("TRBBAN")
		dbSkip()

	Enddo

	//Imprime o total do banco
	If _nTotBan > 0
		@_nLin,_apos[1] PSAY "TOTAL DO BANCO"
		@_nLin,_apos[2] PSAY Alltrim( Transform( _nTotBan, PESQPICT( "SE2", "E2_VALOR" ) ) )
		_nLin := _nLin + 2 // Avanca a linha de impressao

		//Array de dados para o excel
		AAdd(_aDados, {"", "TOTAL DO BANCO", Alltrim( Transform( _nTotBan, PESQPICT( "SE2", "E2_VALOR" ) ) ) } )

	EndIf

EndDo

//Abre Excel
If _lAbreExc .AND. Len(_aDados) > 0
	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
		MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf

	//Abre MSExcel com os dados
	MsAguarde({|| DlgToExcel( { { "ARRAY", , _aCabec, _aDados } } ) }, "Aguarde","Exportando em Excel...")
Endif

SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(_wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ FIN52QRY º Autor ³ AP6 IDE            º Data ³  04/05/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function FIN52QRY()

Local _cQuery   := ""
Local _cEol     := CHR(13)+CHR(10)
Local _nQtdReg  := 0

//Valida se o alias esta em uso
If Select("TRBBAN") > 0
	TRBBAN->(dbCloseArea())
EndIf


//Andre (MRC) 29/11/16
//	Chamado: 357583
//	Descric: Ajustando query para correto retorno dos dados

//Filtra os dados
_cQuery	:= ""
_cQuery += "SELECT "
_cQuery += "	SED.ED_CODIGO, SED.ED_DESCRIC, "
_cQuery += "	SEA.EA_PORTADO AS BANCO, SEA.EA_AGEDEP AS AGENCIA, SEA.EA_NUMCON AS NRO_CONTA, "
_cQuery += "	SUM( SE2.E2_SALDO ) AS E2_SALDO "
_cQuery += "FROM " + RetSQLName("SE2") + " SE2, " + RetSQLName("SEA") + " SEA, " + RetSQLName("SED") + " SED "
_cQuery += "WHERE "
_cQuery += "	SE2.E2_FILIAL  >= '" + MV_PAR02 + "' "
_cQuery += "AND	SE2.E2_FILIAL  <= '" + MV_PAR03 + "' "
_cQuery += "AND SE2.E2_VENCREA  = '" + DTOS( MV_PAR01 ) + "' "
_cQuery += "AND SE2.E2_NUMBOR  != '      ' "
_cQuery += "AND SE2.E2_SALDO    > 0 "

_cQuery += "AND SEA.EA_FILIAL   = SE2.E2_FILIAL "
_cQuery += "AND SEA.EA_NUMBOR   = SE2.E2_NUMBOR "
_cQuery += "AND SEA.EA_PREFIXO  = SE2.E2_PREFIXO "
_cQuery += "AND SEA.EA_NUM      = SE2.E2_NUM "
_cQuery += "AND SEA.EA_PARCELA  = SE2.E2_PARCELA "
_cQuery += "AND SEA.EA_FORNECE  = SE2.E2_FORNECE "
_cQuery	+= "AND SEA.EA_LOJA     = SE2.E2_LOJA "

_cQuery += "AND SED.ED_FILIAL   = SE2.E2_FILIAL "
_cQuery += "AND SED.ED_CODIGO   = SE2.E2_NATUREZ "

_cQuery += "AND SE2.D_E_L_E_T_  = ' ' "
_cQuery += "AND SEA.D_E_L_E_T_  = ' ' "
_cQuery += "AND SED.D_E_L_E_T_  = ' ' "

_cQuery += "GROUP BY "
_cQuery += "	SED.ED_CODIGO, SED.ED_DESCRIC, "
_cQuery += "	SEA.EA_PORTADO, SEA.EA_AGEDEP, SEA.EA_NUMCON "

_cQuery += "ORDER BY "
_cQuery += "	SEA.EA_PORTADO, SED.ED_CODIGO, SED.ED_DESCRIC "

_cQuery := ChangeQuery( _cQuery )

MemoWrite("\SYSTEM\QUERY\ALUFIN52_A.SQL", _cQuery )
dbUseArea(.T., "TOPCONN", TcGenQry( , , _cQuery ), "TRBBAN", .T., .T. )

dbSelectArea("TRBBAN")		//Abre o alias

TRBBAN->( dbGoTop() )		//Posiciona no inicio
dbEval( { || _nQtdReg++ } )	//Conta quantidade de registros
TRBBAN->( dbGoTop() )		//Posiciona no inicio

Return( _nQtdReg )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

//Perguntas
aAdd(_aRegs,{_cPerg,"01","Data de Pagto?","","","MV_CH1","D",8,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Da Filial?    ","","","MV_CH2","C",2,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Ate a Filial? ","","","MV_CH3","C",2,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Abre Excel?   ","","","MV_CH4","N",1,0,0,"C","","MV_PAR04","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aArea)

Return()
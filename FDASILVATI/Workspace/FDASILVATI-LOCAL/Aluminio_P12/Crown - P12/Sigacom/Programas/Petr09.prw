#include "rwmake.ch"
#include "protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR09   ³ Autor ³ Nilza                 ³ Data ³ 25.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta browse inicial para solucao de divergencias.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom - Plastico                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Serafini      ³30/07/99³ Na CRW ja tinha o arquivo SZ1, mudei para SZD³±±
±±³               ³        ³                                              ³±±
±±³Marcos Cesar   ³16/07/08³Compatibilizacao Plastico/Aluminio.           ³±±
±±³Alberto        ³23/11/09³Projeto integracao EIC X FIN X CONT           ³±±
±±³               ³        ³Chamado 180104. Mostrar titulos gerados pelo  ³±±
±±³               ³        ³EIC                                           ³±±
±±³Jose Francisco ³04/05/10³Alterado para contemplar titulos com ZD_TIPO  ³±±
±±³               ³        ³= NCC para ser aprovados                      ³±±
±±³               ³        ³Tambem foi efetuado a padronizacao do fonte   ³±±
±±³Alex Borges    ³30/04/14³Chamado 296131. Projeto A026/13. Otimização do³±±
±±³               ³        ³fluxo de divergencias. Com a criação do campo ³±±
±±³               ³        ³as posições dos campos na função Tela_PCNF    ³±±
±±³               ³        ³foram ajustadas.                              ³±±
±±³Alex Borges    ³05/06/14³Chamado 296131. Projeto A026/13. Otimização do³±±
±±³               ³        ³fluxo de divergencias. Ajuste para apresentar ³±±
±±³               ³        ³o valor da NDF a ser gerada.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³24/06/14³Pedidos com Condicao de Pagamento diferente   ³±±
±±³               ³        ³Chamado: 299432                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³18/07/14³ALTERA A DESCRICAO DA DO PRODUTO DA TELA DE   ³±±
±±³               ³        ³B1_DESCR PARA ZD_DESCRI Chamado: 300082       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³20/08/14³ INCLUIDO DESCRICAO DA CONDICAO DE PAGAMENTO  ³±±
±±³               ³        ³ Chamado: 303292                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³11/02/15³Chamado 315112. Validar a quantidade de       ³±±
±±³               ³        ³caracter na observacao da solucao.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³08/05/15³Chamado 321475. Alteracao da mensagem de num. ³±±
±±³               ³        ³de caracteres para tornar generico.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÁÄÄÄÄÄÂÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³20/07/15³326129³PROJETO A002/15 RECUSA SOLUCAO DIVERGENCIA³±±
±±³            ³		³      ³Abre solucao quando tiver sido recusada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³01/10/15³329077³ Cadastrada legenda para divergencia A -  ³±±
±±³            ³		³      ³Emissao PC posterior a emissao da NF	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³09/10/15³332475³ Alterada a Descricao da divergencia A -  ³±±
±±³            ³		³      ³ para PC EMITIDO APOS EMISSAO DA NF       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Bruno Silva ³12/07/16³350756³ Alteração do nome dos campos de vencto.   ±±
±±³            ³		³      ³  Inclusao do total ja entregue do pedido ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Bruno Silva ³03/08/16³351663³ Alterado o descritivo para tipo de div. 9 ±±
±±³            ³		³      ³ Quando era div 9 aparecia 10 para o user  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³11/04/17³362640³Alteracao da data de emissao para data    ³±±
±±³            ³        ³      ³de aprovacao de pedido em nivel 2         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³20/07/17³364041 ³Adicionado condição PR para contemplar³±±
±±³			      ³        ³       ³divergencia por Devolucao de Cliente  ³±±
±±³			      ³        ³       ³ARMC e ajuste de layout               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Petr09()

SetPrvt("cCADASTRO,aROTINA,")

dbSelectArea("SZD")
dbSetOrder(1)

_cAlias    := "SZD"
_cIndex	  := CriaTrab(nil, .F.)
_cChave	  := IndexKey()

//Incluido por Alberto - 23/11/2009 -Chamado 180104(Integracao EIC X FINAN.X CONT. / Mostrar titulos gerados pelo EIC                           *
_cFiltro := 'ZD_LIBERA # "S" .and. ZD_CRWCONF # "S" .AND. (!EMPTY(ZD_PRODUTO) .OR.EMPTY(ZD_SOLUCAO))' // .OR. (ZD_LIBERA # "S" .and. ZD_CRWCONF # "S" .AND.ZD_ORIGEM="SIGAEIC")'
IndRegua("SZD",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
_nIndex    := RetIndex("SZD")
cCadastro := ""

DbSelectArea(_cAlias)
#IFNDEF TOP
  dbSetIndex(_cIndex+OrdBagExt())
#ENDIF
DbSetOrder(_nIndex+1)
dbGoTop()

aRotina   := {	{"Pesquisa"	,	"AxPesqui"				,0,	1 },;
              	{"Visualiza",  	"AxVisual"				,0, 2 },;
              	{"Soluciona",  	'ExecBlock("Petr09a")'	,0, 4 }}

mBrowse(8,03,16,75,"SZD")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Tela_TM  ³ Autor ³ Katia Bugov (JMJ)     ³ Data ³    03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela para a baixa de divergencia tit manual                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC)    ³20/07/17³364041 ³Adicionado condição PR para contemplar³±±
±±³			      ³        ³       ³divergencia por Devolucao de Cliente  ³±±
±±³			      ³        ³       ³ARMC e ajuste de layout               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Tela_TM()

Local _lWhen		:= .F.

//Andre (MRC) - Chamado : 364041 - Data : 20/07/17
//Descric : Criando variavel
Local nQtdDevolucao	:= 0
Local cCodProc		:= ""

//Incluido por Alberto - 23/11/2009 -Chamado 180104(Integracao EIC X FINAN.X CONT. Mostrar titulos gerados pelo EIC
_cSoluc1 := Subst(SZD->ZD_SOLUCAO,1,65)
_cSoluc2 := Subst(SZD->ZD_SOLUCAO,66,65)
_cSoluc3 := Subst(SZD->ZD_SOLUCAO,132,65)


//Alterado por Jose Francisco  - 04/05/2010
//Andre (MRC) - Chamado : 364041 - Data : 20/07/17
//Descric : Adicionado TIPO PR
IF AllTrim( SZD->ZD_TIPO ) $ "NCC|PR|"

	If AllTrim( SZD->ZD_TIPO ) = "PR"
		//Posicionando na tabela de devolução para retornar dados
		dbSelectArea("ZA4")
		dbSetOrder( 6 )
		If dbSeek( xFilial("ZA4") + SZD->ZD_NUM + SZD->ZD_SERIE + SZD->ZD_PARCELA )
			cCodProc := ZA4->ZA4_CODIGO

			//RETORNANDO A QUANTIDADE A SER DEVOLVIDA
			dbSelectArea("ZA5")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZA5") + ZA4->ZA4_CODIGO )
				While !EOF() .AND. ZA5->ZA5_FILIAL = xFilial("ZA5") .AND. ZA5->ZA5_CODIGO = ZA4->ZA4_CODIGO
					nQtdDevolucao	:= nQtdDevolucao + ZA5->ZA5_QUANT

					dbSelectArea("ZA5")
					dbSkip()
				Enddo
			Endif
		Endif

		//posicionando novamente na tabela ativa
		dbSelectArea("SZD")

	Endif

	DEFINE MSDIALOG _oDlg1 Title " DIVERGENCIA - NOTA DE CREDITO (NCC/PR)" from 00,00 TO 500,500 pixel
	@ 042,010 Say "NUMERO/PREFIXO   "												Size 50,07 Of _oDlg1 Pixel
	@ 042,070 Msget Alltrim(SE1->E1_NUM)											Size 30,07 of _oDlg1 Pixel when .f.
    @ 042,110 Msget Alltrim(SE1->E1_PREFIXO)										Size 20,07 of _oDlg1 Pixel when .f.

	//Andre (MRC) - Chamado : 364041 - Data : 20/07/17
	//Descric : Adicionando campo ARMC
	If AllTrim( SZD->ZD_TIPO ) = "PR"
	    @ 042,140 Say "ARMC   "														Size 50,07 OF _oDlg1 Pixel
	    @ 042,190 MSGet cCodProc													Size 30,07 of _oDlg1 Pixel when .f.
    Endif

	@ 062,010 Say "EMISSAO          "												Size 50,07 Of _oDlg1 pixel
	@ 062,070 Msget DtoC(SE1->E1_EMISSAO)											Size 50,07 Of _oDlg1 pixel when .f.

	@ 082,010 Say "DATA DA BAIXA    "												Size 50,07 Of _oDlg1 pixel
	@ 082,070 Msget DtoC(SE1->E1_BAIXA)												Size 50,07 Of _oDlg1 pixel when .f.

	@ 102,010 Say "VENCIMENTO       "												Size 50,07 Of _oDlg1 pixel
	@ 102,070 Msget DtoC(SE1->E1_VENCTO)											Size 50,07 Of _oDlg1 Pixel when .f.

	@ 122,010 Say "VALOR            "												Size 50,07 Of _oDlg1 Pixel
	@ 122,070 Msget Transform(SE1->E1_VALOR, "@E 9,999,999.99999")					Size 50,07 of _oDlg1 pixel when .f.

	//Andre (MRC) - Chamado : 364041 - Data : 20/07/17
	//Descric : Adicionando campo QTD LATA
	If AllTrim( SZD->ZD_TIPO ) = "PR"
		@ 122,140 Say "QTD LATA (MIL)"													Size 50,07 Of _oDlg1 Pixel
		@ 122,190 Msget AllTrim( Transform( nQtdDevolucao, X3Picture("ZA5_QUANT") ) )	Size 50,07 of _oDlg1 pixel when .f.
	Endif

	@ 142,010 Say "CLIENTE          "												Size 50,07 Of _oDlg1 	Pixel
	@ 142,070 Msget  SE1->E1_NOMCLI													Size 150,07 Of _oDlg1	Pixel when .f.

	@ 162,010 Say "SOLUCAO DA DIVERGENCIA" Size 100,07 Of _oDlg1 pixel
Else

	DEFINE MSDIALOG _oDlg1 Title " DIVERGENCIA - TITULO MANUAL " from 00,00 TO 500,500 pixel
	@ 042,010 Say "NUMERO/PREFIXO   " Size 50,07 Of _oDlg1 Pixel
	@ 042,070 Msget Alltrim(SE2->E2_NUM) Size 30,07 of _oDlg1 Pixel when .f.
    @ 042,110 Msget Alltrim(SE2->E2_PREFIXO) Size 20,07 of _oDlg1 Pixel when .f.
	@ 062,010 Say "EMISSAO          " Size 50,07 Of _oDlg1 pixel
	@ 062,070 Msget DtoC(SE2->E2_EMISSAO) Size 50,07 Of _oDlg1 pixel when .f.
	@ 082,010 Say "RECEBIMENTO      " Size 50,07 Of _oDlg1 pixel
	@ 082,070 Msget DtoC(SE2->E2_BAIXA) Size 50,07 Of _oDlg1 pixel when .f.
	@ 102,010 Say "VENCIMENTO       " Size 50,07 Of _oDlg1 pixel
	@ 102,070 Msget DtoC(SE2->E2_VENCTO) Size 50,07 Of _oDlg1 Pixel when .f.
	@ 122,010 Say "VL.UNITARIO      " Size 50,07 Of _oDlg1 Pixel
	@ 122,070 Msget Transform(SE2->E2_VALOR, "@E 9,999,999.99999") size 50,07 of _oDlg1 pixel when .f.
	@ 142,010 Say "FORNECEDOR       " Size 50,07 Of _oDlg1 Pixel
	@ 142,070 Msget  SE2->E2_NOMFOR Size 50,07 Of _oDlg1 Pixel when .f.
	@ 162,010 Say "SOLUCAO DA DIVERGENCIA" Size 100,07 Of _oDlg1 pixel
Endif

//Andre (MRC) - Chamado : 364041 - Data : 20/07/17
//Descric : Adicionado TIPO PR
IF AllTrim( SZD->ZD_TIPO ) $ "NCC|PR|"

	@ 172,010 Msget _cSoluc1 Size 200,07 Of _oDlg1 pixel when .T. valid U_VldSoluc( Alltrim( _cSoluc1 ) + Alltrim( _cSoluc2 ) + Alltrim( _cSoluc3 ) )
	@ 182,010 Msget _cSoluc2 Size 200,07 Of _oDlg1 pixel when .T. valid U_VldSoluc( Alltrim( _cSoluc1 ) + Alltrim( _cSoluc2 ) + Alltrim( _cSoluc3 ) )
	@ 192,010 Msget _cSoluc3 Size 200,07 Of _oDlg1 pixel when .T. valid U_VldSoluc( Alltrim( _cSoluc1 ) + Alltrim( _cSoluc2 ) + Alltrim( _cSoluc3 ) )

Else

	//Felipe - 20/07/15 - Abre solucao quando tiver sido recusada
	If Alltrim(SE2->E2_ORIGEM) == "SIGAEIC"
		_lWhen := .T.
	ElseIf  !Empty(SZD->ZD_A_RECSO)
		_lWhen := .T.
	Else
		_lWhen := .F.
	EndIf

	@ 172,010 Msget _cSoluc1 Size 200,07 Of _oDlg1 pixel when _lWhen valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
	@ 182,010 Msget _cSoluc2 Size 200,07 Of _oDlg1 pixel when _lWhen valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
	@ 192,010 Msget _cSoluc3 Size 200,07 Of _oDlg1 pixel when _lWhen valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
Endif

If _lBn2
	@ 205,010 Say "LIBERACAO NIVEL 1 " Size 60,07 Of _oDlg1 pixel
    @ 205,070 MsGet SZD->ZD_USULIB Size 50,07 Of _oDlg1 pixel when .f.
Endif

_bOk     := {|| _nOpc:=1,_oDlg1:End() }
_bCancel := {|| _nOpc:=0,_oDlg1:End() }

ACTIVATE MSDIALOG _oDlg1 CENTERED ON INIT EnchoiceBar(_oDlg1,_bOK,_bCancel)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Tela_PCNF³ Autor ³ Katia Bugov (JMJ)     ³ Data ³    03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ - Tela para a baixa de divergencia nota fiscal             ³±±
±±³          ³ - Funcao p/ a chamada da Tela de consulta/baixa divergencia³±±
±±³          ³ - Criando padrao para nao repetir a mesma tela em diversos ³±±
±±³          ³   programas												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³22/11/12³258041 ³PROJETO A017/12 - DIVERG. COND. PAG TP. 3³±±
±±³            ³        ³       ³Inclusao das colunas vencimento original ³±±
±±³            ³        ³       ³e vencimento informado pelo usuario qdo  ³±±
±±³            ³        ³       ³for divergencia tipo 8    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC) ³20/07/17³364041 ³Ajuste de layout                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Tela_PCNF()

Private _oDlg1

_cSoluc1   := Subst(SZD->ZD_SOLUCAO,1,65)
_cSoluc2   := Subst(SZD->ZD_SOLUCAO,66,65)
_cSoluc3   := Subst(SZD->ZD_SOLUCAO,132,65)
dNewVencto := IIF(!Empty(SZD->ZD_DTVENC1),SZD->ZD_DTVENC1,SE2->E2_VENCTO) //Alex Borges 30/04/2014 - Chamado 296131
cObsFinanc := SE2->E2_HIST //Alex Borges 08/05/2014 - Chamado 296131
lTelaSoluciona := IIF(ALLTRIM(funname()) = 'PETR09',.T.,.F.)

//Katia (JMJ) - Refeita a tela de consulta / baixa de divergencia - titulo manual
Define MsDialog _oDlg1 Title " DIVERGENCIA - PEDIDO DE COMPRA / NOTA FISCAL " From 00,00 To 640,800 Pixel
@ 045,010 Say "NUM/ITEM PED. "  Size 50,07 Of _oDlg1 pixel
@ 045,070 MsGet SC7->C7_NUM Size 30,07 Of _oDlg1 pixel when .f.
@ 045,110 MsGet SC7->C7_ITEM Size 20,07 Of _oDlg1 pixel when .f.
@ 065,010 Say "EMISSAO PED.   " Size 50,07 Of _oDlg1 pixel
@ 065,070 MsGet DtoC(SC7->C7_EMISSAO) Size 50,07 Of _oDlg1 pixel when .f.
@ 085,010 Say "SOLIC. COMPRA  " Size 50,07 Of _oDlg1 pixel
@ 085,070 MsGet SC7->C7_NUMSC Size 50,07 Of _oDlg1 pixel when .f.
@ 105,010 Say "UM             " Size 50,07 Of _oDlg1 pixel
@ 105,070 MsGet SC7->C7_UM Size 50,07 Of _oDlg1 pixel when .f.
@ 125,010 Say "COND PGTO PED. " Size 50,07 Of _oDlg1 pixel
@ 125,070 MsGet (SC7->C7_COND + " - " + ALLTRIM(Posicione("SE4",1,xFilial("SE4") + SC7->C7_COND ,"E4_DESCRI")) ) Size 100,07 Of _oDlg1 pixel when .f. // RICARDO LIMA - 20/08/14, INCLUIDO DESCRICAO DA CONDICAO DE PAGAMENTO
@ 145,010 Say "VL.UNITARIO PED" Size 50,07 Of _oDlg1 pixel
@ 145,070 MsGet Transform(SC7->C7_PRECO, "@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.
@ 165,010 Say "QUANTIDADE PED." Size 50,07 Of _oDlg1 pixel
@ 165,070 MsGet Transform(SC7->C7_QUANT, "@E 9,999,999.9999") Size 50,07 Of _oDlg1 pixel when .f.
// Bruno Silva - 12/07/2016 - Chamado 350756. -Inicio
@ 185,010 Say "QNT  ENTREGUE." Size 50,07 Of _oDlg1 pixel
@ 185,070 MsGet Transform(u_fQntEntr(SC7->C7_NUM,SC7->C7_FILIAL), "@E 9,999,999.9999") Size 50,07 Of _oDlg1 pixel when .f.
// Bruno Silva - 12/07/2016 - Chamado 350756. Fim
@ 205,010 Say "VL.TOTAL PED.  " Size 50,07 Of _oDlg1 pixel             //alterado
@ 205,070 MsGet Transform(SC7->C7_TOTAL,"@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.
@ 225,010 Say "DIVERGENCIA    " Size 50,07 Of _oDlg1 pixel//alterado
@ 225,070 MsGet Transform(SZD->ZD_VALOR, "@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.
// Alex Borges - 05/06/2014 - Chamado 296131.
@ 245,010 Say "VALOR DA NDF" Size 50,07 Of _oDlg1 pixel
@ 245,070 MsGet Transform(SZD->ZD_VLRNDF, "@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.
@ 265,010 Say "FORNECEDOR     " Size 50,07 Of _oDlg1 pixel
@ 265,070 MsGet Substr(SA2->A2_NOME,1,50) Size 100,07 Of _oDlg1 pixel when .f.
@ 280,010 Say "PRODUTO        " Size 50,07 Of _oDlg1 pixel
@ 280,070 MsGet SC7->C7_PRODUTO Size 50,07 Of _oDlg1 pixel when .f.
@ 280,130 MsGet SZD->ZD_DESCRI  Size 200,07 Of _oDlg1 pixel when .f.  // RICARDO LIMA - 18/07/14 - ALTERADO PARA PEGAR A DESCRICAO DA TABELA SZD, CHAMADO: 300082

@ 045,180 Say "NUM/SERIE NF   " Size 50,07 Of _oDlg1 pixel
@ 045,240 MsGet SD1->D1_DOC   Size 30,07 Of _oDlg1 pixel when .f.
@ 045,280 MsGet SD1->D1_SERIE Size 20,07 Of _oDlg1 pixel when .f.
@ 065,180 Say "EMISSÃO / DIGIT. NF" Size 50,07 Of _oDlg1 pixel
@ 065,240 MsGet DtoC(SD1->D1_EMISSAO) Size 50,07 Of _oDlg1 pixel when .f.
@ 065,300 Say "/" Size 50,07 Of _oDlg1 pixel
@ 065,310 MsGet DtoC(SD1->D1_DTDIGIT) Size 50,07 Of _oDlg1 pixel when .f.
@ 085,180 Say "TES NF         " Size 50,07 Of _oDlg1 pixel
@ 085,240 MsGet SD1->D1_TES Size 50,07 Of _oDlg1 pixel when .f.
@ 105,180 Say "COND PGTO NF   " Size 50,07 Of _oDlg1 pixel
@ 105,240 MsGet (SF1->F1_COND + " - " + ALLTRIM(Posicione("SE4",1,xFilial("SE4") + SF1->F1_COND ,"E4_DESCRI"))) Size 100,07 Of _oDlg1 pixel when .f. // RICARDO LIMA - 20/08/14, INCLUIDO DESCRICAO DA CONDICAO DE PAGAMENTO
@ 125,180 Say "VL.UNITARIO NF " Size 50,07 Of _oDlg1 pixel
@ 125,240 MsGet Transform(SD1->D1_VUNIT, "@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.
@ 145,180 Say "QUANTIDADE NF  " Size 50,07 Of _oDlg1 pixel
@ 145,240 MsGet Transform(SD1->D1_QUANT, "@E 9,999,999.9999") Size 50,07 Of _oDlg1 pixel when .f.
@ 165,180 Say "VL.TOTAL NF    " Size 50,07 Of _oDlg1 pixel
@ 165,240 MsGet Transform(SD1->D1_TOTAL + SD1->D1_VALIPI, "@E 9,999,999.99999") Size 50,07 Of _oDlg1 pixel when .f.

If SZD->ZD_DIVERG = '1'
	@ 185,180 Say '1-QUANTIDADE  PC DIFERE NF' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '2'
	@ 185,180 Say '2-PRECO UNIT. PC DIFERE NF' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '3'
	@ 185,180 Say 'TOTAL DA DUPLICATA      ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '4'
	@ 185,180 Say '4-VENCIMENTO DIFERE ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '5'
	@ 185,180 Say '5-ITEM SEM PC       ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '6'
	@ 185,180 Say '6-DUPLICATA MANUAL  ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '7'
	@ 185,180 Say '7-DATA DO CONTRATO  ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '8'
	@ 185,180 Say '8-CONDICAO DE PAGAMENTO ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = '9' // ricardo lima - 24/06/14
	@ 202,180 Say '9-MAIS DE 1 COND DE PAGAMENTO ' Size 100,07 Of _oDlg1 pixel
ElseIf 	SZD->ZD_DIVERG = 'A' // //Felipe - 01/10/15 - Chamado 329077 - Divergencia onde emissao da NF eh anterior a emissao do PC/AE
	@ 202,180 Say 'A-PC LIBERADO N02 APÓS EMISSÃO DA NF ' Size 100,07 Of _oDlg1 pixel	// Ricardo Lima - 11/04/17
Endif

//Felipe (MRC) - 22/11/12 - Inclusao das colunas vencimento original e vencimento informado pelo usuario
//Bruno Silva  -Chamado 350756 - 12/07/16 - Alterado descricoes dos vencimentos
@ 185,270 Say " / VENC PC:" Size 50,07 Of _oDlg1 pixel
@ 185,310 MsGet SE2->E2_VENCORI Size 50,07 Of _oDlg1 pixel when .f.
@ 195,270 Say " / VENC NF:" Size 50,07 Of _oDlg1 pixel
@ 195,310 MsGet SE2->E2_VENCTO Size 50,07 Of _oDlg1 pixel when .f.
// Alex Borges - 30/04/2014 - Chamado 296131.
@ 205,270 Say " / NOVO VENC:" Size 50,07 Of _oDlg1 pixel
@ 205,310 MsGet dNewVencto Size 50,07 Of _oDlg1 pixel VALID ValidaVencto() when (SZD->ZD_DIVERG = '8') .AND. lTelaSoluciona

@ 215,180 Say "SOLUCAO DA DIVERGENCIA" Size 100,07 Of _oDlg1 pixel
@ 225,180 MsGet _cSoluc1 Size 200,07 Of _oDlg1 pixel When lTelaSoluciona valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
@ 235,180 MsGet _cSoluc2 Size 200,07 Of _oDlg1 pixel When lTelaSoluciona valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
@ 245,180 MsGet _cSoluc3 Size 200,07 Of _oDlg1 pixel When lTelaSoluciona valid U_VldSoluc(Alltrim(_cSoluc1)+Alltrim(_cSoluc2)+Alltrim(_cSoluc3))
// Alex Borges - 08/05/2014 - Chamado 296131.
@ 258,180 Say "OBSERVACAO PARA O FINANCEIRO" Size 100,07 Of _oDlg1 pixel
@ 265,180 MsGet cObsFinanc Size 200,07 Of _oDlg1 pixel When !Empty(SZD->ZD_ITEMNF) .AND. lTelaSoluciona

If _lBn2
	@ 265,010 Say "LIBERACAO NIVEL I " Size 55,07 Of _oDlg1 pixel
	@ 265,070 MsGet SZD->ZD_USULIB Size 50,07 Of _oDlg1 pixel when .f.
Endif

_bOk     := {|| _nOpc:=1,_oDlg1:End() }
_bCancel := {|| _nOpc:=0, _oDlg1:End() }

ACTIVATE MSDIALOG _oDlg1 CENTERED ON INIT EnchoiceBar(_oDlg1,_bOk,_bCancel)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A060Legenda  ³ Autor ³ Felipe            ³ Data ³ 16/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda referente ao status                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Legen_CQ()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Legen_DIVCQ()

BrwLegenda( "Legenda","Status",{{"BR_VERDE","Div. Titulo Manual" },{"BR_AMARELO","Div. Nota de Credito NCC/PR" },{ "BR_AZUL","Div. Entrada de NF" }})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ValidaVencto  ³ Autor ³ Alex Borges      ³ Data ³ 30/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validação do campo Novo vencimento                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidaVencto()

lRet    := .T.
nQtdDia := GETMV("CE_QTDVENC")
dData   := date()+nQtdDia

If dNewVencto < dData
	Alert("A nova Data de Vencimento deverá ser maior ou igual a "+Dtoc(dData)+".")
	lRet := .F.
EndIf


Return lRet


User Function VldSoluc(cTxt)
//Alex Borges - 11/02/15 - Chamado 315112

lRet    := .T.
nQtdMin := GETMV("CE_SOLUMIN") //Quantidade minima de caracteres

If Len(Alltrim(cTxt)) < nQtdMin
	//Alert("A descrição da solução deverá conter no minimo "+Alltrim(Str(nQtdMin))+" caracteres.")
	Alert("A descrição deverá conter no minimo "+Alltrim(Str(nQtdMin))+" caracteres.") //Alex Borges - 08/05/15 - Chamado 321475
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ fQntEntr  ³ Autor ³ Bruno Silva          ³ Data ³ 12/07/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Busca a quantidade já entregue do pedido em divergencia    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function fQntEntr(_cNum,_cFilial)

Local _cQuery:=""

	If (Select("GetQntEntregue") <> 0 )
   		dbSelectArea ("GetQntEntregue")
   		GetQntEntregue->(dbCloseArea ())
  	Endif


	_cQuery := " SELECT  SUM(D1_QUANT) QENTREG "
	_cQuery += "  FROM " + RetSqlName("SD1")
    _cQuery += " WHERE D1_FILIAL  = '"+_cFilial+"'
 	_cQuery += "   AND D1_PEDIDO = '"+_cNum+"'
    _cQuery += "   AND D_E_L_E_T_ <> '*' "
    _cQuery  := ChangeQuery(_cQuery)

	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "GetQntEntregue", .F., .F. )

	dbSelectArea ("GetQntEntregue")
	nQtdEntreg := GetQntEntregue->QENTREG

Return nQtdEntreg

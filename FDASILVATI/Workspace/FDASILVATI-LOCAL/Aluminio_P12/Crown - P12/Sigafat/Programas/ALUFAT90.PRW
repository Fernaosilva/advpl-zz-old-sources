#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"
#include "RWMAKE.CH"
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณALUFAT90  ณ Autor ณ Luis Alberto          ณ Data ณ 21/10/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Programa de Geracao de Notas Fiscais referentes a operacao ณฑฑ
ฑฑณ          ณ triangula de tampas nas plantas de lata.                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ALUFAT90()                                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Crown                                                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlterado Por ณ Data     ณCHAMADO ณ Manutencao Efetuada                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlberto      ณ13/11/13  ณIncluido comando MsRUnLock()na tabela SX6     ณฑฑ
ฑฑณ             ณ          ณpara liberar o parametro MV_NUMITEM que       ณฑฑ
ฑฑณ             ณ          ณestava ficando bloqueado apos a geracao da    ณฑฑ
ฑฑณ             ณ          ณnota.                                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ14/13/14  ณChamado 291853. Corre็ใo para verificar a     ณฑฑ
ฑฑณ             ณ          ณTES do pedido de venda se gera duplicata.     ณฑฑ
ฑฑณ             ณ          ณPedidos de remessa esta caindo para aprova็ใo ณฑฑ
ฑฑณ             ณ          ณde cr้dito.                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe       ณ 01/10/14 ณ 306119 ณ Projeto A010/14 - Calcula o preco emณฑฑ
ฑฑณGeraldo      ณ          ณ        ณ reais utilizando a valor da PTAX D-1ณฑฑ
ฑฑณ             ณ          ณ        ณ conforme o cliente				  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuis Alberto ณ14/10/14  ณ279402  | Projeto A007/13          		      ณฑฑ
ฑฑณ             ณ          ณ        |Alteracao do nome do campo NOT p/NOTAณฑฑ
ฑฑณ             ณ          ณ        |evitar conflito de criacao de indice ณฑฑ
ฑฑณ             ณ          ณ        |no ctree                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ02/04/15  ณ319001  |Corre็ใo do ErrorLog ao gerar a 1ช NFณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ29/09/15  ณ331284  |Mostrar ao usuแrio mensagem que o    ณฑฑ
ฑฑณ             ณ          ณ        |cadastro do cliente nao existe.      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณFelipe       ณ04/11/15  ณ 303631 | PROJETO A002/14 - COMPART. CADASTRO ณฑฑ
ฑฑณGeraldo      ณ          ณ        | Busca dados no ZZG e nao mais no SA1ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ12/11/15  ณ334673  |Corre็ใo do volume, peso Liq, peso   ณฑฑ
ฑฑณ             ณ          ณ        |bruto na segunda NF.                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ01/08/16  ณ350242  |Proj A025/15 Nova opera็ใo triangularณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRicardo Lima ณ21/03/17  ณ362908  |Retira Validacao do campo ZZG_A_TES5 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlex Borges  ณ17/01/18  ณ362811  |Projeto Protheus 12. Ajuste de Layoutณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณWilliam Rodr ณ23/03/18  ณ#372936 | Desconsiderar PTAX quando for opera ณฑฑ
ฑฑณ             ณ          ณ        | cao triangular                      ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALUFAT90()

	Private _nOpca1	:= 0
	Private _aOldArea :=GetArea()
	Private _nUsado	:= 0
	Private aHeader	:= {}
	Private aCols   := {}
	Private _nItens:=0
	Private _lInverte	:= .F.
	Private _cMarca    := Getmark()
	Private aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
	Private aSize  	:= MsAdvSize(,.F.,400)
	Private aObjects:= { { 20, 25, .T., .F. } , { 250, 900, .T., .T. }}
	Private aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
	Private aPosObj := MsObjSize( aInfo, aObjects, .T. )
	Private _aButton := {}
	Private _aCores := {{'C6_OK = "  "', 'BR_AMARELO' }}
	Private _nMarcadas := 0
	Private _cCodArm := space(8)
	Private _cCliente := CriaVar("A1_COD",.F.)
	Private _aEmbPro  := {}
	Private _cPedidoE  := CriaVar("C5_NUM",.F.)
	Private _cLoja    := CriaVar("A1_LOJA",.F.)
	Private _cPedido  := CriaVar("C5_NUM",.F.)
	Private _cTransp  := CriaVar("A4_COD",.F.)
	Private _cPlaca   := CriaVar("F2_A_PLACA",.F.)
	Private _cUf      := CriaVar("F2_A_UFP",.F.)
	//Private _cCliTri   := " "  // Cliente operacao triangular   // Alex Borges - 01/08/2016 - Chamado 350242
	//Private _cLjTri    := " "  // Loja operacao triangular // Alex Borges - 01/08/2016 - Chamado 350242
	Private _cCliTri   := CriaVar("A1_COD",.F.)
	Private _cLjTri    := CriaVar("A1_LOJA",.F.)
	Private _cCpTri    := " "  // Condicao pagamento operacao triangular
	Private _cFreteTri := " "  //Tipo frete operacao triangular
	Private _cTesAlTri := " "  //Tes Aliquota operacao triangular
	Private _cTesPaTri := " "  //Tes Pauta operacao triangular
	Private _cTesIsTri := " "  //Tes Pis Cofins isento operacao triangular
	Private _cTesTri   := " "  //Tes operacao triangular
	Private _cPauta    := " "
	Private _cCodTabTri:= " "  //Codigo tabela cliente operacao triangular
	Private _cNota     := " "
	Private _cSerie    := " "
	Private _cNotaTri  := " "  //Nota  operacao triangular
	Private _cSerieTri := " "
	Private _cNomeTri  := " "
	Private _cEndTri   := " "
	Private _cCNPJTri  := " "
	Private _cIETri    := " "
	Private _cNomeCli  := " "
	Private _cEndCli   := " "
	Private _cCNPJCli  := " "
	Private _cIECli    := " "
	private _cPedTri:= Space(6) //Pedido operacao tringular
	private _lNota := .T.
	private _cPtaxD1 := ""
	private n //Alex Borges - 02/04/15 - Chamado 319001

	// Cria Arquivo de Trabalho
	_cxCodArm := " "

	define msDialog _oDlg title 'Faturamento Operacao Triangular Tampas' from 00,00 to 480,980 pixel

	// Criacao da tabela de Trabalho para mostrar os processos gerados
	lQuery := .T.
	_aCampos2 := {}
	_cQuery := " SELECT DISTINCT C6_OK,C6_NUM,C6_CLI,C6_LOJA,C6_PRODUTO,C6_DESCRI,C6_QTDVEN,C6_LOCAL,C6_TES,C6_CF    "
	_cQuery += "  FROM "+RETSQLNAME('SC6') +" SC6,"+RETSQLNAME('SF4') +" SF4, "+RETSQLNAME('SB1') +" SB1, "+RETSQLNAME('SBM') +" SBM "
	_cQuery += "  WHERE C6_FILIAL='"+xFilial("SC6")+"' "
	_cQuery += "   AND C6_QTDVEN > C6_QTDENT "
	_cQuery += "   AND SC6.D_E_L_E_T_<>'*' "
	_cQuery += "   AND SF4.D_E_L_E_T_<>'*' "
	_cQuery += "   AND SB1.D_E_L_E_T_<>'*' "
	_cQuery += "   AND SBM.D_E_L_E_T_<>'*' "
	_cQuery += "   AND C6_FILIAL = F4_FILIAL "
	_cQuery += "   AND C6_TES    = F4_CODIGO "
	_cQuery += "   AND F4_A_OPTRI  <> ' ' "
	_cQuery += "   AND C6_NOTA  = ' ' "
	_cQuery += "   AND C6_FILIAL = B1_FILIAL "
	_cQuery += "   AND C6_PRODUTO = B1_COD "
	_cQuery += "   AND C6_FILIAL = BM_FILIAL "
	_cQuery += "   AND B1_GRUPO  = BM_GRUPO "
	_cQuery += "   AND BM_A_TIPO = 'T' "
	_cQuery += "  ORDER BY C6_OK,C6_NUM "
	memowrite("TABTRI.SQL",_cQuery)

	If ( Select ( "TRBTRI" ) <> 0 )
		dbSelectArea ("TRBTRI")
		dbCloseArea()
	Endif

	_aStru := SC6->(dbstruct())
	_cArqTrab := Criatrab(_aStru,.T.)
	dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBTRI",.T.,.F.)
	Processa({||SqlToTrb(_cQuery, _aStru, "TRBTRI")}) // Cria arquivo temporario

	TRBTRI->(dbgotop())
	_aCpo := {"C6_OK","C6_NUM","C6_CLI","C6_PRODUTO","C6_DESCRI","C6_QTDVEN","C6_LOCAL","C6_TES","C6_CF"}

	For _ni:=1 to Len(_aCpo)
		SX3->(dbsetorder(2))
		IF SX3->(dbseek(_aCpo[_ni]))
			aadd(_aCampos2,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE,""}) // Formatacao Browse
		endif
	next

	TRBTRI->(DbGotop())
	_oMark:=MsSelect():New("TRBTRI","C6_OK","",_aCampos2,_lInverte,@_cMarca,{030, 005, 240, 490},,,,,_aCores)
	_oMark:bMark:= {|| FECHMark(_cMarca)}
	_oMark:oBrowse:bAllMark := {||RdMarkAll("TRBTRI", _oMark, _cMarca,"C6_OK")}
	_oMark:oBrowse:lhasMark = .T.
	_oMark:oBrowse:lCanAllmark := .F.
	_nOpca1    := 0

	ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca1:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca1:=2, _oDlg:End())},,_aButton)

	If _nOpca1 == 1 // Se confirmado o processamento

		While .t.

			//Alex Borges - 01/08/2016 - Chamado 350242
			if !DigCliente()
				Return
			Else
				If MsgYesNo("Confirma Dados para Faturamento?","AVISO")
					Processa({|| ProcTRI()},"Aguarde, Gerando dados!.")
					Return
				endif
			endif

		end

		//Processa({|| ProcTRI()},"Aguarde, Gerando dados!.") //Alex Borges - 01/08/2016 - Chamado 350242

	Endif

	If SELECT("TRBTRI")<>0
		TRBTRI->(dbclosearea())
	EndIf

	RestArea(_aOldArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPROCTRI   บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta arquivo de trabalho e efetua faturamento             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ProcTRI()

	// Parametro que permite ou nao faturamento com data retroativa
	Local _cCRWDFAT := GetMV("MV_CRWDFAT")
	Private _cCRWTIPO := CriaVar("C5_CRWTIPO",.F.)		// #372936.n - William Rodrigues

	_nVol := 0
	_nVolNFE := 0

	If _cCRWDFAT == "N"
		DDATABASE := Date()
	Endif

	SA1->(dbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+_cCliente+_cLoja))

	_cTabPRE := ""

	TRBTRI->(dbgotop())

	_lNota := .T.
	_aFatu := {'',''}
	Begin transaction
		While !TRBTRI->(eof())

			_cxProd   := TRBTRI->C6_PRODUTO
			_cNum     := TRBTRI->C6_NUM
			_nxQtd    := TRBTRI->C6_QTDVEN
			_cALMOX   := '01'
			_cLOCALIZ := Space(15)

			dbselectArea("TRBTRI")
			While  !TRBTRI->(eof()) .and. TRBTRI->C6_NUM=_cNum

				if _nxQtd>0 .and. TRBTRI->C6_OK <> '  '

					SB1->(DbSetOrder(1))
					SB1->(dbSeek(xFilial("SB1") + TRBTRI->C6_PRODUTO) )

					SA1->(dbSetOrder(1))
					SA1->(DbSeek(xFilial("SA1")+TRBTRI->C6_CLI+TRBTRI->C6_LOJA))

					_cNomeCli:= ALLTRIM(SA1->A1_NOME)
					_cEndCli := ALLTRIM(SA1->A1_END)+"-"+ALLTRIM(SA1->A1_BAIRRO)+"-"+ALLTRIM(SA1->A1_MUN)+"-"+ALLTRIM(SA1->A1_EST)
					_cCNPJCli:= SA1->A1_CGC
					_cIECli  := ALLTRIM(SA1->A1_INSCR)
					_cPtaxD1 := SA1->A1_A_PTXD1

					//Felipe - 04/11/15 - Chamado 303631 - Posiciona e busca informacoes no cadastro auxiliar do cliente
					dbSelectArea("ZZG")
					dbSetOrder(1)
					If dbSeek(xFilial("ZZG") + SA1->A1_COD + SA1->A1_LOJA )
						If ZZG->ZZG_A_TRIA = 'S'
							If Empty(ZZG->ZZG_A_TES4) .OR. Empty(ZZG->ZZG_A_TES6) //Ricardo Lima - 21/03/17
								MsgInfo("Os campos do cliente para operacao triangular nao estao preenchidos no cadastro auxiliar de clientes. Entrar em contato com depto comercial.","Aviso",.t.,3000)
								DisarmTransaction()
								Return .F.
							Else
								_cTesAlTri := ZZG->ZZG_A_TES4  //Tes Aliquota operacao triangular
								_cTesPaTri := ZZG->ZZG_A_TES4  //Tes Pauta operacao triangular  //Ricardo Lima - 21/03/17
								_cTesIsTri := ZZG->ZZG_A_TES6  //Tes Pis Cofins isento operacao triangular
							Endif
						Else
							MsgInfo("No cadastro 'Clientes Adicionais' o cliente "+SA1->A1_COD+" nao esta parametrizado para operacao triangular, Entrar em contato com o depto comercial")
							DisarmTransaction()
							Return
						EndIf
						/*If Empty(ZZG->ZZG_A_CTRI) .OR. Empty(ZZG->ZZG_A_LJTR) .OR. Empty(ZZG->ZZG_A_TES4) .OR. Empty(ZZG->ZZG_A_TES5) .OR. Empty(ZZG->ZZG_A_TES6)
						MsgInfo("Os campos do cliente para operacao triangular nao estao preenchidos no cadastro auxiliar de clientes. Entrar em contato com depto comercial.","Aviso")
						DisarmTransaction()
						Return
						Else
						//Felipe - 18/09/2014 - Variaveis sao atualizadas pela tabela ZZG
						_cCliTri   := ZZG->ZZG_A_CTRI  //Cliente operacao triangular
						_cLjTri    := ZZG->ZZG_A_LJTR  //Loja operacao triangular
						_cTesAlTri := ZZG->ZZG_A_TES4  //Tes Aliquota operacao triangular
						_cTesPaTri := ZZG->ZZG_A_TES5  //Tes Pauta operacao triangular
						_cTesIsTri := ZZG->ZZG_A_TES6  //Tes Pis Cofins isento operacao triangular
						EndIf */  //Alex Borges - 01/08/2016 - Chamado 350242
					Else
						MsgInfo("Nใo foi localizado o cadastro auxiliar do cliente para operacao triangular. Entrar em contato com depto comercial.","Aviso")
						DisarmTransaction()
						Return
					EndIf

					// GERA PEDIDO
					if _nvol=0

						if !ValidaTabela()
							alert("Tabela de preco invalida !!")
							DisarmTransaction()
							Return
						endif

						dbselectArea("TRBTRI")
						_cPedido := TRBTRI->C6_NUM
						SC5->(dbsetorder(1))
						SC5->(dbseek(xfilial("SC5")+_cPedido))

						_cCRWTIPO := SC5->C5_CRWTIPO			// #372936.n - William Rodrigues

						//Atualiza dados da transportadora caso nao tenha sido preenchido
						if SC5->(Reclock("SC5",.F.))
							SC5->C5_A_PLACA  := _cPlaca
							SC5->C5_TRANSP   := _cTransp
							SC5->C5_A_UFP    := _cUf
							SC5->(MsUnlock())
						Endif

						CRIANOT() // CRIA TABELA PARA OS PEDIDOS
					endif

					// Carrega tabela de preco por produto
					_lPrc:=AtuPrc(TRBTRI->C6_PRODUTO)
					If !_lPrc[1]
						Return
					Endif

					AtuCab(Space(2),TRBTRI->C6_PRODUTO,_cPedido,TRBTRI->C6_QTDVEN*_lPrc[2],TRBTRI->C6_QTDVEN)
					AtuItem(_cPedido,Space(6),Space(20),TRBTRI->C6_PRODUTO,TRBTRI->C6_QTDVEN,_cLOCALIZ,_cALMOX,_cPLACA,_lPrc[2])

					_nxQtd := _nxQtd - 1
					_nVol := _nVol + 1
					_lNota := .T.
					cCliente:= SA1->A1_COD
					_cPedido:=SC5->C5_NUM
					_aFatu:=GerFat(_cPedido,_cPedidoE)
					_cNota  := _aFatu[1]
					_cSerie := _aFatu[2]

					dbSelectArea("SF2") // Alex Borges - 01/08/2016 - Chamado 350242
					dbSetOrder(1)
					If !dbSeek(xFilial("SF2")+_cNota+_cSerie)
						alert("Houve um problema na gera็ใo da primeira nota fiscal!!")
						DisarmTransaction()
						Return
					EndIf

					dbSelectArea("SD2") // Alex Borges - 01/08/2016 - Chamado 350242
					dbSetOrder(3)
					If !dbSeek(xFilial("SD2")+_cNota+_cSerie)
						alert("Houve um problema na gera็ใo dos itens da nota fiscal da primeira nota!!")
						DisarmTransaction()
						Return
					EndIf

					//Gera segunda nota
					SA1->(dbSetOrder(1))
					//SA1->(DbSeek(xFilial("SA1")+_cCliTri+_cLjTri)) // Alex Borges - 29/09/15  - Chamado 331284
					If !SA1->(DbSeek(xFilial("SA1")+_cCliTri+_cLjTri))
						alert("Nใo existe o c๓d. cliente '"+_cCliTri+"' loja '"+_cLjTri+"' cadastrado na aba 'Operacao Triangular' no cadastro do cliente '"+cCliente+"'-"+_cNomeCli+" !!")
						DisarmTransaction()
						Return
					EndIf
					_cNomeTri:= ALLTRIM(SA1->A1_NOME)
					_cEndTri := ALLTRIM(SA1->A1_END)+"-"+ALLTRIM(SA1->A1_BAIRRO)+"-"+ALLTRIM(SA1->A1_MUN)+"-"+ALLTRIM(SA1->A1_EST)
					_cCNPJTri:= SA1->A1_CGC
					_cIETri := ALLTRIM(SA1->A1_INSCR)

					//VALIDA TABELA
					/*if !ValidaTabela()
					alert("Tabela de preco invalida !!")
					DisarmTransaction()
					Return
					endif

					//VALIDA PTAX D-1 DOS CLIENTES DA OPERACAO
					If SA1->A1_A_PTXD1 <> _cPtaxD1
					alert("Campo PTax D-1 divergente entre os clientes da op. triangular!")
					DisarmTransaction()
					Return
					EndIf*/ //Alex Borges - 01/08/2016 - Chamado 350242

					//GERA PEDIDO
					dbselectArea("TRBTRI")
					if !GerPed(SA1->A1_COD,SA1->A1_LOJA,_cTabPre)
						alert("Nao foi gerado pedido automatico !!")
						DisarmTransaction()
						return
					endif

					SC5->(dbsetorder(1))
					SC5->(dbseek(xfilial("SC5")+_cPedTri))

					_cCRWTIPO := SC5->C5_CRWTIPO			// #372936.n - William Rodrigues

					CRIANOT() // CRIA TABELA PARA OS PEDIDOS

					// Carrega tabela de preco por produto
					_lPrc:=AtuPrc(TRBTRI->C6_PRODUTO)
					_cALMOX   := '01'
					If !_lPrc[1]
						Return
					Endif

					AtuCab(Space(2),TRBTRI->C6_PRODUTO,_cPedTri,TRBTRI->C6_QTDVEN*_lPrc[2],TRBTRI->C6_QTDVEN)
					AtuItem(_cPedido,Space(6),Space(20),TRBTRI->C6_PRODUTO,TRBTRI->C6_QTDVEN,_cLOCALIZ,_cALMOX,_cPLACA,_lPrc[2])

					_nxQtd := _nxQtd - 1
					_nVol := _nVol + 1
					_lNota := .T.
					cCliente:= SA1->A1_COD
					_cPedTri:=SC5->C5_NUM
					_aFatu:=GerFat(_cPedTri,_cPedidoE)
					_cNotaTri  := _aFatu[1]
					_cSerieTri := _aFatu[2]

					dbSelectArea("SF2") // Alex Borges - 02/08/2016 - Chamado 350242
					dbSetOrder(1)
					If !dbSeek(xFilial("SF2")+_cNotaTri+_cSerieTri)
						alert("Houve um problema na gera็ใo da segunda nota fiscal!!")
						DisarmTransaction()
						Return
					EndIf

					dbSelectArea("SD2") // Alex Borges - 02/08/2016 - Chamado 350242
					dbSetOrder(3)
					If !dbSeek(xFilial("SD2")+_cNotaTri+_cSerieTri)
						alert("Houve um problema na gera็ใo dos itens da nota fiscal da segunda nota!!")
						DisarmTransaction()
						Return
					EndIf

					Dbselectarea("SF2")
					Dbsetorder(1)
					RecLock('SF2',.f.)
					SF2->F2_A_DOCTRI := _cNota
					SF2->F2_A_SERTRI := _cSerie
					SF2->F2_MENNOTA  := "Mercadoria que segue para fins de indust. impostos jแ recolhido atraves da NF "+_cNota+", empresa "+_cNomeCli+"-"+_cEndCli+"-CNPJ "+_cCNPJCli+"-I.E."+_cIECli+"."
					SF2->(MSUNLOCK())

					If Dbseek(xfilial("SF2")+_cnota+_cSerie)
						RecLock('SF2',.f.)
						SF2->F2_A_DOCTRI := _cNotaTri
						SF2->F2_A_SERTRI := _cSerieTri
						SF2->F2_MENNOTA  := " Mercadoria enviada para fins de industrializa็ใo a "+_cNomeTri+"-"+_cEndTri+"-CNPJ "+_cCNPJTri+"-I.E."+_cIETri+"-"+" CONF. NF. "+_cNotaTri
						SF2->(MSUNLOCK())
					Endif

					//Atualiza mensagem no pedido remessa
					Dbselectarea("SC5")
					SC5->(dbsetOrder(1))
					If SC5->(DbSeek(xFilial("SC5")+_cPedido))
						RecLock('SC5',.f.)
						//Alex Borges - 26/09/16 - Chamado - 350242
						//SC5->C5_MENNOTA := " MERCADORIA ENVIADA POR CONTA E ORDEM DE "+_cNomeTri+"-"+_cEndTri+"-CNPJ "+_cCNPJTri+"-I.E."+_cIETri+"-"+" CONF. NF. "+_cNotaTri
						SC5->C5_MENNOTA := " Mercadoria enviada para fins de industrializa็ใo a "+_cNomeTri+"-"+_cEndTri+"-CNPJ "+_cCNPJTri+"-I.E."+_cIETri+"-"+" CONF. NF. "+_cNotaTri
						SC5->(MSUNLOCK())
					EndIf

					//Atualiza mensagem no pedido venda
					Dbselectarea("SC5")
					SC5->(dbsetOrder(1))
					If SC5->(DbSeek(xFilial("SC5")+_cPedTri))
						RecLock('SC5',.f.)
						//Alex Borges - 26/09/16 - Chamado - 350242
						//SC5->C5_MENNOTA := "A NF SEGUIU P/ "+_cNomeCli+"-"+_cEndCli+"-CNPJ "+_cCNPJCli+"-I.E."+_cIECli+"-"+" CONF. NF. "+_cNota
						SC5->C5_MENNOTA := "Mercadoria que segue para fins de indust. impostos jแ recolhido atraves da NF "+_cNota+", empresa "+_cNomeCli+"-"+_cEndCli+"-CNPJ "+_cCNPJCli+"-I.E."+_cIECli+"."
						SC5->(MSUNLOCK())
					EndIf

				endif

				TRBTRI->(dbskip())
			End
		end

	End transaction

	//Alberto - 13/11/13-Incluido para liberar o parametro MV_NUMITEN que estava ficando bloqueado
	SX6->(MsRUnLock())

	if _lNota .and. !empty(alltrim(_aFATU[1]))
		//alert("Foram geradas as notas: " + _cNota + " "+_cNotaTri+" Serie - " + _cSerie ) //Alex Borges - 01/08/2016 - Chamado 350242
		MsgInfo("Foram geradas as notas: "+CHR(13)+CHR(10) +_cNota + " e a "+_cNotaTri+" Serie - " + _cSerie )
	else
		alert("Processo de geracao de nota fiscal nao executado corretamente, favor verificar !!!")
	endif

	U_fAltdBase(.f.)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTela   บAutor  ณLuiz Cesar          บ Data ณ  29/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a tela toda na Transferencia de FECHueta            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function VldTela()

	local _lRet := .T.

	If  _nItens<=0
		MsgStop("Nใo hแ itens marcados!!","ATENวรO!!!")
		_lRet:=.f.
	elseif _nItens>1
		MsgStop("Deverแ ser marcado apenas um item!! Favor Corrigir!!!","ATENวรO!!!")
		_lRet:=.f.
	EndIf

	If _lRet
		If !MsgYesNo("CONFIRMA ?","AVISO")
			_lRet:=.F.
		ENDIF

	Endif

return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFECHMark  บAutor  ณLuiz Cesar          บ Data ณ  29/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca ou desmarca as FECHuetas de selecao                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FECHMark(_cMarca)

	// Desmarca o registro ja marcado
	If !Empty(TRBTRI->C6_OK)
		_lMarcart:=.f.
		_nItens++
		IsMark("C6_OK",_cMarca,_lInverte)

	Else
		_lMarcart:=.t.
		_nItens--
	Endif

Return( .F. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDigClienteบAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Digitacao do cliente                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DigCliente()

	Local _oDLGArm
	Local _oArm
	Local _oBotaoOK
	Local _oBotaoSair
	Local _lok := .f.
	Local _bOK := {|| _lok:= .t. , Close(_oDLGARM) ,.t.}
	Local _bNOK := {|| _lok:= .f.,Alert("Preencher Dados") , .f.}
	//Local _bValid := {|| if (VldCli(_cCliente,_cLoja) .and. VldTransp(_cTransp) .And. VldPla(_cPlaca) .and. !Empty(_cPlaca),Eval(_bOk),Eval(_bNOk)) } // Alex Borges - 01/08/2016 - Chamado 350242
	Local _bValid := {|| if (VldCli(_cCliente,_cLoja) .and. VldCli(_cCliTri,_cLjTri).and. VldTransp(_cTransp) .And. VldPla(_cPlaca) .and. !Empty(_cPlaca),Eval(_bOk),Eval(_bNOk)) }

	DEFINE MSDIALOG _oDLGARM FROM 50, 10 TO 68, 57 TITLE OemToAnsi("INFORME DADOS DO CLIENTE P/OPERACAO TRIANGULAR ")
	@ 022,010 SAY    'CLIENTE/LOJA TRIANGULAR'     OF _oDlgARM PIXEL SIZE 120 ,9
	@ 042,010 SAY    'TRANSPORTADORA  ' OF _oDlgARM PIXEL SIZE 120 ,9
	@ 057,010 SAY    'PLACA'            OF _oDlgARM PIXEL SIZE 120 ,9
	@ 072,010 SAY    'ESTADO'           OF _oDlgARM PIXEL SIZE 120 ,9
	@ 022,110 MSGET _cCliTri  Valid VldCli(_cCliTri,_cLjTri,1) Picture '@!' F3 "SA1" SIZE 040,09 PIXEL OF _oDlgARM
	@ 022,150 MSGET _cLjTri   Valid VldCli(_cCliTri,_cLjTri,2) Picture '@!'          SIZE 020,09 PIXEL OF _oDlgARM
	@ 042,130 MSGET _cTransp  Valid VldTransp(_cTransp)         Picture '@!' F3 "SA4" SIZE 040,09 PIXEL OF _oDlgARM
	@ 057,130 MSGET _cPlaca   Valid Eval({|| _cPlaca:=upper(_cPlaca),VldPla(_cPlaca)}) Picture "@! AAA9999" SIZE 040,09 PIXEL OF _oDlgARM
	@ 072,130 MSGET _cUF      Valid ExistCpo("SX5","12"+_cUF) Picture "@!" F3 "12" SIZE 040,09 PIXEL OF _oDlgARM  //Alberto - 05/03/11 - Inclusao validacao do estado
	@ 092,080 BUTTON _oBotaoOk   prompt "Ok"      size 40,11 font _oDlgARM:oFont ACTION Eval(_bValid)   of _oDlgARM PIXEL
	@ 092,128 BUTTON _oBotaoSair prompt "Cancela" size 40,11 font _oDlgARM:oFont ACTION Close(_oDlgARM) of _oDlgARM PIXEL
	ACTIVATE MSDIALOG _oDLGARM Centered ON INIT {||_oDLGARM:End()}

return (_lOk)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldCli    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao de Cliente                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldCli(_cCli,_cLoj,_nOpc)

	If _nOpc =1
		If Empty(_cCli)
			Alert("Informar Cliente ")
			return .f.
		EndIf
		SA1->(dbSetOrder(1))
		If ! SA1->(DbSeek(xFilial("SA1")+_cCli))
			Alert("Cliente nao existe.")
			Return .F.
		Else // Alex Borges - 01/08/2016 - Chamado 350242
			If SA1->A1_MSBLQL = "1"
				Alert("Cliente Bloqueado!")
				Return .F.
			EndIf
		EndIf
	Elseif _nOpc=2
		If Empty(_cCli) .or. Empty(_cLoj)
			Alert("Informar Cliente e Loja")
			return .f.
		EndIf
		SA1->(dbSetOrder(1))
		If ! SA1->(DbSeek(xFilial("SA1")+_cCli+_cLoj))
			Alert("Cliente nao existe.")
			Return .F.
		Else // Alex Borges - 01/08/2016 - Chamado 350242
			If SA1->A1_MSBLQL = "1"
				Alert("Cliente Bloqueado!")
				Return .F.
			EndIf
		EndIf
	Endif

	If !Empty(_cCliTri) .AND. !Empty(_cLjTri)
		IF TRBTRI->C6_CLI+TRBTRI->C6_LOJA = _cCliTri+_cLjTri
			Alert("O cliente triangular nใo pode ser igual ao cliente do pedido de venda!")
			Return .F.
		EndIf
	EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldPla    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldPla(_cPla)

	If Empty(_cPla)
		Alert("Informar Placa")
		return .f.
	EndIf
	if SUBSTR(_cPla,1,1) < 'A' .OR. SUBSTR(_cPla,1,1) > 'Z'
		Alert("Placa Invalida")
		Return .F.
	Endif
	if SUBSTR(_cPla,2,1) < 'A' .OR. SUBSTR(_cPla,2,1) > 'Z'
		Alert("Placa Invalida")
		Return .F.
	Endif
	if SUBSTR(_cPla,3,1) < 'A' .OR. SUBSTR(_cPla,3,1) > 'Z'
		Alert("Placa Invalida")
		Return .F.
	Endif

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldTransp บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao de Transportador                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VldTransp(_cTrp)

	If Empty(_cTrp)
		Alert("Informar Transportadora")
		Return .F.
	EndIf
	SA4->(dbsetOrder(1))
	If !SA4->(DbSeek(xFilial()+_cTrp))
		Alert("Transportadora nao cadastrada")
		Return .F.
	Else // Alex Borges - 01/08/2016 - Chamado 350242
		If SA4->A4_MSBLQL = "1"
			Alert("Transportadora Bloqueado!")
			Return .F.
		EndIf
	EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValidaTabelaบAutor  ณLuis Alberto      บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida Tabela                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidaTabela()

	Local _cret := .T.

	If SELECT( "TRBNUM")<>0
		TRBNUM->(DbCloseArea())
	EndIf

	_cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB FROM " + RetSqlName("SZR") + " ZR, " + RetSqlName("SZS") + " ZS"
	_cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
	_cQueryN  += " AND   ZR.D_E_L_E_T_ = ' '"

	//Esse campo identifica se o cliente ้ um deposito on site
	//Nesse caso deve ser utilizada a tabela de preco do cliente identificado nesse campo
	If empty(SA1->A1_A_FATUR)
		_cQueryN  += " AND   ZR_CLIENTE = '" + SA1->A1_COD + "'"
		_cQueryN  += " AND   ZR_LOJACLI = '" + SA1->A1_LOJA + "'"
	Else
		_cCliDF  := substr(SA1->A1_A_FATUR,1,6)
		_cLojaDF := substr(SA1->A1_A_FATUR,7,2)
		_cQueryN += " AND   ZR_CLIENTE = '"+_cCliDF+"'"
		_cQueryN += " AND   ZR_LOJACLI = '"+_cLojaDF +"'"
	Endif
	_cQueryN  += " AND    SubStr(ZR_DATADE,1,6) <= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"
	_cQueryN  += " AND    SubStr(ZR_DATAATE,1,6) >= '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'"
	_cQueryN  += " AND   ZR_CODTAB = ZS_CODTAB "
	_cQueryN  += " AND   ZS_CODPRO = '" + TRBTRI->C6_PRODUTO + "'"
	_cQueryN  += " AND   ZS.D_E_L_E_T_ <> '*' "
	_cQueryN  += " AND   ZR_STATUS = 'A' "
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
	//memowrite("TABZRPIA.SQL",_cQueryN) //Alex Borges - 01/08/2016 - Chamado 350242
	memowrite("ALUFAT90.SQL",_cQueryN)
	_cTabPre  := TRBNUM->ZR_CODTAB

	If Empty(_cTabPre)
		Alert("Tabela de preco nao encontrada!!!")
		U_fAltdBase(.f.)
		_cRet := .F.
	Endif

	If !TabPrc(_cTabPre)
		_cRet := .F.
	Endif

	//Alberto - 21/10/13 - Atualizar o codigo da tabela de preco no cadastro de clientes, senao o sistema nao inclui o pedido de venda(mensagem tabela preco invalida)
	IF ALLTRIM(SA1->A1_TABELA) <> ALLTRIM(_cTabPre)
		Dbselectarea("SA1")
		Reclock("SA1",.F.)
		SA1->A1_TABELA := _cTabPre
		MsUnlock()
	ENDIF

Return (_cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCriaNOT   บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Criacao de tabela auxiliar                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CRIANOT()

	Local _cChave4
	Local _cChave3
	Local _aStru
	Local _cArqM := CriaTrab(NIL,.F.)
	Local _cArq  := CriaTrab(NIL,.F.)

	_aStru :={{"NOTA"   ,"C",02,00},;//Alberto -14/10/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre
	{"PEDIDO"  ,"C",06,00},;
	{"PRODUTO" ,"C",15,00},;
	{"VALOR"   ,"N",15,05},;
	{"QTDE"    ,"N",15,03}}

	If SELECT("CABNOT")<>0
		CABNOT->(DbCloseArea())
	EndIf
	DbCreate( _cArqm, _aStru)
	dbUseArea(.T.,,_cArqM,'CABNOT',.t.,.F.) // COMPARTILHADO
	_cChave4 := 'NOTA+PEDIDO+PRODUTO' //Alberto -14/10/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre
	IndRegua("CABNOT",CriaTrab(NIL,.F.),_cChave4,,,"Indexando Cabecalho de itens")
	_aStru :={{"PEDIDO"  ,"C",06,00},;
	{"TRANSP"  ,"C",06,00},;
	{"IDETIQ"  ,"C",20,00},;
	{"PRODUTO" ,"C",15,00},;
	{"QTDE"    ,"N",15,03},;
	{"LOCALIZ" ,"C",15,00},;
	{"ALMOX"   ,"C",02,00},;
	{"ALMO2"   ,"C",02,00},;
	{"PLACA"   ,"C",08,00},;
	{"PRECO"   ,"N",14,05}}
	If SELECT("NOT")<>0
		NOT->(DbCloseArea())
	EndIf
	DBCreate( _cArq, _aStru)
	dbUseArea(.T.,,_cArq,'NOT',.t.,.F.)
	_cChave3:= 'IDETIQ+PRODUTO+PEDIDO+LOCALIZ+ALMOX'
	IndRegua("NOT",CriaTrab(NIL,.F.),_cChave3,,,"Indexando Itens")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณATUPRC    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida Tabela de Preco                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuPrc(_cCodPro)

	Local _aAliasAnt := GetArea()
	Local _cPrecVen := 0

	//Felipe - 01/10/14 - Variaveis para PTAX D-1 e PTAX Medio
	Local _cTes     := ""
	Local _cTesPauta:= ""
	Local _cTesAliq := ""
	lOCAL _cPauta   := ""
	Local _cPtaxD1  := ""
	Local _nPerPtx  := 0
	Local _nPtxTab  := 0
	Local _nPrcUGrp := 0 //Preco em dolar sem impostos
	Local _nPrcRGrp := 0 //Preco em reais sem impostos
	Local _cFlagPC  := GetMv("CE_FLAGPC")

	//Felipe - 01/10/14 - Posiciona na tabela para buscar as tes
	dbSelectArea("SZR")
	dbSetOrder(1)
	dbSeek(xFilial("SZR")+_cTabPre)
	If _cFlagPC =="S"
		_cTesPauta := SZR->ZR_A_TES1
	Else
		_cTesPauta := SZR->ZR_A_TES
	Endif
	_cTesAliq := SZR->ZR_A_TES
	_nPtxTab  := SZR->ZR_PTAX

	dbSelectArea("DA0")
	dbSetOrder(1)
	dbSeek(xFilial("DA0")+_cTabPre)

	//Felipe - 01/10/14 - Busca a PTAX da data e valida se nao eh 0
	// If SA1->A1_A_PTXD1 == "S" .OR. SA1->A1_A_PTXD1 == "M" // #372936.o - William Rodrigues
	If  !_cCRWTIPO == 'T' .AND. (SA1->A1_A_PTXD1 == "S" .OR. SA1->A1_A_PTXD1 == "M")  // #372936.n - William Rodrigues
		_nUltPtx := U_GETPTAX2(Date())
		If _nUltPtx <= 0
			Aviso("Nใo concluํdo","Taxa do d๓lar nใo cadastrado para a data. Entrar em contato com depto financeiro.",{"Ok"})
			Return {.f.,0}
		EndIf

		//Felipe - 01/10/14 - Posiciona PBS para buscar o preco em dolar
		dbSelectArea("PBS")
		dbSetOrder(1)
		dbseek( xFilial("PBS") + _cTabPre + SB1->B1_GRUPO )
		_nPrcUGrp := PBS->PBS_A_PVUS //Preco em dolar sem impostos
		_nPrcRGrp := PBS->PBS_A_PVRL //Preco em reais sem impostos
		_cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")
		If _cPauta == 'S'
			If Empty(_cTesPaTri)
				Alert("Campo TES Pauta nao esta preenchido.Nao podera ser embarcado.Verificar tabela de preco com depto comercial.")
				Return {.f.,0}
			Else
				_cTES := _cTesPaTri
			Endif
		Else
			If Empty(_cTesAlTri)
				Alert("Campo TES Aliquota nao esta preenchido.Nao podera ser embarcado.Verificar tabela de preco com depto comercial.")
				Return {.f.,0}
			Else
				_cTES := _cTesAlTri
			Endif
		Endif
		_cPrecVen := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) //Calcula o preco em reais com base na PTAX do dia
	Else
		dbSelectArea("DA1")
		dbSetorder(1)
		If dbSeek(xFilial("DA1")+DA0->DA0_CODTAB+_cCodPro)
			_cPrecVen := DA1->DA1_PRCVEN
		Else
			Alert("Tabela de precos nao localizada.Do Produto:"+_cTabpre+_cCodPro)
			Return {.f.,0}
		Endif
	EndIf

	RestArea(_aAliasAnt)

Return {.t.,_cPrecVen}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTABPRC    บAutor  ณLuiz Cesar          บ Data ณ  22/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida e busca dados da tabela de preco                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿                          W
*/
Static Function TabPrc(_cTabPre)

	Local _aAliasAnt := GetArea()
	Local _lReturn:= .f.
	cDatHoje:=dDataBase
	DbSelectArea("DA0")
	DbSetOrder(1)
	IF DbSeek(xFilial()+_cTabPre)
		If DA0_DATATE >= cDatHoje
			_cCondPg := DA0_CONDPG
			_lReturn:= .T.
		ELSE
			IF cDatHoje - DA0_DATATE = 1 .AND. _nHrTabPrc < 6
				_cCondPg := DA0_CONDPG
				_lReturn:= .T.
			ELSE
				_cTabCliVen := SA1->A1_TABELA
				_dDtVenCli  := DA0->DA0_DATATE

				If SA1->A1_TABELA <> _cTabCliVen
					DbSelectArea("DA0")
					DbSetOrder(1)
					If DbSeek(xFilial("DA0")+SA1->A1_TABELA)
						If DA0->DA0_DATATE > _dDtVenCli .AND. DA0->DA0_DATATE >= cDatHoje
							_cTabPre := SA1->A1_TABELA
							_cCondPg := DA0->DA0_CONDPG
							_lReturn:= .T.
						Else
							Alert("Tabela de Preco cadastrada no cliente esta vencida")
							RestArea (_aAliasAnt)
							Return
						EndIf
					EndIf
				Else
					Alert("Tabela de Preco cadastrada no cliente esta vencida")
					RestArea (_aAliasAnt)
					Return
				EndIf
				RestArea (_aAliasAnt)
			ENDIF
		ENDIF
	Else
		Alert("Tabela de pre็o nใo cadastrada!")
	Endif

	RestArea (_aAliasAnt)

Return(_lReturn)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGERFAT    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Nota Fiscal                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GerFat(_cPedido,_cPedidoE)

	// VARIAVEIS SAO DEFINIDAS COMO PRIVATE, POIS SAO UTILIZADAS INTERNAMENTE NA FUNCAO MaPvlNfs
	Private nValor   := 0
	Private nQtde    := 0  //quantidade atual
	Private aPvlNfs:={}
	Private _cNota
	Private lMSErroAuto := .F.
	Private _cSerie:=GetMv("CE_SERNFS") // SERIE ESPECIFICA PARA VENDA EM RESENDE
	Padr(_cSerie,3)
	Private lCredOK := .f.

	//If GetMV("MV_CRWCRED") # "S" .OR. SF4->F4_DUPLIC # "S"   Alex Borges - Chamado 291853
	If GetMV("MV_CRWCRED") # "S"
		lCredOK:= .t.
	Endif

	If ! lCredOK
		If VerTesDupl(_cPedido) // Alex Borges - Chamado 291853
			If ! Credito(_cPedido)
				MostraErro()
				DisarmTransaction()
				Break
				Return .F.
			Endif
		EndIf
	Endif

	SERIE := GetMv("CE_SERNFS")
	_CSERIE := GetMv("CE_SERNFS")
	Libera(_cpedido,_cPedidoE) // liberando pedido e empenhando
	_cNota := MaPvlNfs(aPvlNfs,SERIE, .F., .F., .F., .T., .F., 0, 0, .T., .F.)

	// LUIZ CESAR - Correcao Retorno da funcao - 13/05/2009
RETURN({_cNota,_cSERIE})

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCredito   บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Avalia Credito                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Credito(_cPedido)

	Local cBlqCred:= " "
	Local lCredito:= .f.

	nValor:= ValorNOT(_cPedido)

	SC5->(dbSetOrder(1))
	If SC5->(DbSeek(xFilial("SC5")+_cPedido))
		lCredito := MaAvalCred(SC5->C5_CLIENTE,SC5->C5_LOJACLI,nValor,SC5->C5_MOEDA,.T.,@cBlqCred)
	EndIf

	If ! lCredito
		If cBlqCred == "04"
			Alert("Cliente com limite de credito vencido.")
		Else
			Alert("Excedeu o limite de credito do cliente.")
		Endif
		Return .f.
	Endif

Return(lCredito)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLibera    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Liberacao                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Libera(_cNumped,_cPedidoE)

	Local _aProduto:={}
	Local _aEmp:={}
	Local _nX
	Local _cAlmox

	NOT->(DbGotop())
	_cAlmox  := NOT->ALMOX

	aPvlNfs  :={}
	aPvlNfsR :={}

	SC5->(dbSetOrder(1))
	SC5->(DbSeek(xFilial("SC5")+_cNumPed))
	_aProduto := aClone(ProdNOT())

	For _nX:=1 to Len(_aProduto)
		_aEmp     := aClone(CarregaEmpenho(_aProduto[_nx,1]))
		LibPed(_cNumPed,_aProduto[_nx,1],_aEmp[1],_aEmp[2])
		aadd(aPvlNfs , Prepara(_cNumped,_aProduto[_nx,1],_cAlmox) )
	Next

	//Libera pedido de embalagens e remessa quando for o caso
	SC5->(dbSetOrder(1))
	SC5->(DbSeek(xFilial("SC5")+_cPedidoE))

	For nX := 1 To Len(_aEmbPro)
		//	LibPed(_cPedidoE,_aEmbPro[nx,1],_aEmbPro[nx,2],{}) //Alberto - 05/05/11- Inibido pois estava liberando duas vezes o material de embalagem
		aadd(aPvlNfs,Prepara(_cPedidoE,_aEmbPro[nx,1],"01"))
	Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLibPed    บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Libera Pedido no SC6                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function LibPed(_cNumPed,_cProd,_nQtde,_aEmp)

	SC6->(DBSetOrder(2))
	SC6->(DbSeek(xFilial("SC6")+_cProd+_cNumPed))
	SC6->(DBSetOrder(1))
	MaLibDoFat(SC6->(Recno()),;
	_nQTDE,;
	.T.,;
	.T.,;
	.F.,;
	.F.,;
	.F.,;
	.F.,;
	NIL,;
	NIL,;
	_aEmp)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCarregaEmpenho บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Carrega Empenho                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CarregaEmpenho(cProduto)

	Local aEmp:={}
	Local nPos:= 0
	Local nTQtde:=0
	NOT->(dbGotop())
	While ! NOT->(Eof())
		If NOT->Produto == cProduto
			nPos :=ascan(aEmp,{|x| x[3] == NOT->LOCALIZ})
			If  nPos ==0
				aadd(aEmp,{"","",NOT->LOCALIZ,"",NOT->QTDE,0,ctod(""),"","","",NOT->ALMOX,CRIAVAR("C9_POTENCI")})
			Else
				aEmp[nPos,5] +=NOT->QTDE
			EndIF
			nTQtde +=NOT->QTDE
		Endif
		NOT->(DbSkip())
	End

Return {nTQtde,aEmp}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Prepara       บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Prepara                                                         บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Prepara(cNumped,cProd,cLocal)

	//posiciona cabecalho
	SC5->(DbSetOrder(1))
	SC5->(DbSeek(xFilial("SC5")+cNumPed) )                         //FILIAL+NUMERO
	//posiciona item
	SC6->(DBSetOrder(2))
	SC6->(DbSeek(xFilial()+cProd+cNumPed))
	SC6->(DBSetOrder(1))
	//posiciona itens liberados
	SC9->(DbSetOrder(1))
	SC9->(DbSeek(xFilial("SC9")+cNumPed+SC6->C6_ITEM) )                    //FILIAL+NUMERO+ITEM
	While ! SC9->(Eof()) .and.  SC9->C9_FILIAL==xFilial("SC9") .and.;
	SC9->C9_PEDIDO==cNumPed .and. SC9->C9_ITEM == SC6->C6_ITEM
		If Empty(SC9->C9_NFISCAL)
			EXIT
		EndIf
		SC9->(DbSkip())
	EndDo
	SE4->(DbSetOrder(1))
	SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
	SB1->(DbSetOrder(1))
	SB1->(DbSeek(xFilial("SB1")+cProd ))           //FILIAL+PRODUTO
	SB2->(DbSetOrder(1))
	SB2->(DbSeek(xFilial("SB2")+cProd+cLocal) )    //FILIAL+PRODUTO+LOCAL
	SF4->(DbSetOrder(1))
	SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )     //FILIAL+CODIGO
	Return { SC9->C9_PEDIDO,;
	SC9->C9_ITEM,;
	SC9->C9_SEQUEN,;
	SC9->C9_QTDLIB,;
	SC9->C9_PRCVEN,;
	SC9->C9_PRODUTO,;
	(SF4->F4_ISS=="S"),;
	SC9->(RecNo()),;
	SC5->(RecNo()),;
	SC6->(RecNo()),;
	SE4->(RecNo()),;
	SB1->(RecNo()),;
	SB2->(RecNo()),;
	SF4->(RecNo())}

return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ProdNOT       บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static function ProdNOT()

	Local aProduto:={}
	Local aQtd:={}
	Local nPos:=0
	NOT->(DBGoTop())
	While ! NOT->(Eof())
		nPos:= ascan(aProduto,{|x| x[1]==NOT->PRODUTO})
		If  nPos==0
			AADD(aProduto,{NOT->PRODUTO,NOT->QTDE})
		Else
			aProduto[nPos,2]+=NOT->QTDE
		EndIf
		NOT->(DbSkip())
	End

Return aProduto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValorNOT      บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValorNOT(_cPedido)

	Local nValor:= 0
	DbSelectArea("NOT")
	NOT->(DBGOTOP())
	While ! NOT->(Eof())
		If  NOT->PEDIDO==_cPedido
			SC6->(dbSetOrder(2))
			If SC6->(DbSeek(xFilial("SC6")+NOT->PRODUTO+NOT->PEDIDO))
				nValor:= nValor+(NOT->QTDE*SC6->C6_PRCVEN)
			Endif
		Endif
		NOT->(DbSkip())
	Enddo

Return(nValor)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ATUCAB        บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuCab(cNot,cProduto,_cPedido,nValor,nQTD)

	DbSelectArea("CABNOT")
	If RecLock("CABNOT",!DbSeek(cNOT+_cPEDIDO))
		CABNOT->NOTA    := cNot//Alberto -14/10/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre
		CABNOT->PEDIDO := _cPedido
		CABNOT->PRODUTO:= cProduto
		CABNOT->VALOR  := CABNOT->VALOR+nValor
		CABNOT->QTDE   := CABNOT->QTDE+nQTD
		MsUnlock()
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AtuITEM       บAutor  ณLuis Alberto        บ Data ณ  21/10/13   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuItem(_cPEDIDO,_cTransp,cIDETIQ,cPRODUTO,nQTDE,cLOCALIZ,cALMOX,cPLACA,nPRECO)

	DbSelectArea("NOT")
	If RecLock("NOT",!DbSeek(cIDETIQ+cPRODUTO+_cPEDIDO+cLOCALIZ+cALMOX ))
		NOT->PEDIDO  := _cPEDIDO
		NOT->TRANSP  := _cTransp
		NOT->IDETIQ  := cIDETIQ
		NOT->PRODUTO := cPRODUTO
		NOT->QTDE    := NOT->QTDE+nQTDE
		NOT->LOCALIZ := cLOCALIZ
		NOT->ALMOX   := cALMOX
		NOT->PLACA   := cPLACA
		NOT->PRECO   := nPRECO
		MsUnlock()
	Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPROGRAMA: ณ GerPed   ณ Autor ณ Luis Alberto          ณ Data ณ 21/10/13 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDESCRI€O:ณ Gera pedido de venda automatico                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSINTAXE:  ณ Chamada padro para programas em RDMake. 		          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUSADO EM: ณ ACD / Crown CBV                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ				  ณ		   ณ                                              ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GerPed(_cCliente,_cLoja,_cTabPre)

	Local _aCab     := {}
	Local _aItens   := {}
	Local _nItem    := 0
	Local _lGerouPV := .F.
	Local _anArea := GetArea()

	//Felipe - 01/10/14 - Variaveis para PTAX D-1 e PTAX Medio
	Local _cPtaxD1 := "" //Flag se usa PTAX D-1 Sim, Nao ou Medio
	Local _nPtxTab := 0  //PTAX da tabela de precos utilizada
	Local _nPerPtx := 0  //Percentual da PTAX da tabela de preco que PTAX D-1 eh Medio
	Local _nUltPtx := 0  //PTAX a ser utilizado
	Local _nNewPrc := 0  //Novo Preco em reais
	Local _nPrcUGrp := 0 //Preco em dolar sem impostos
	Local _nPrcRGrp := 0 //Preco em reais sem impostos

	//_cPedido := RetNumPVE()
	_cPedTri := GETSX8NUM("SC5","C5_NUM")
	ConfirmSx8()

	PBS->(DbSetOrder(1))
	PBS->(dbseek(xFilial("PBS")+_cTabPre+SB1->B1_GRUPO))

	SZR->(DbSetOrder(1))
	SZR->(dbseek(xfilial("SZR")+_cTabPre))

	_cTpFre   := PBS->PBS_A_TPFR
	_nPrcUGrp := PBS->PBS_A_PVUS //Preco em dolar sem impostos
	_nPrcRGrp := PBS->PBS_A_PVRL //Preco em reais sem impostos
	_cCondPG  := SZR->ZR_CONDPAG
	_cMenNF   := SZR->ZR_A_MENNF
	_cCodTab  := SZR->ZR_CODTAB
	_cFlagPC  := GetMv("CE_FLAGPC")
	If _cFlagPC =="S"
		_cTESPauta:= SZR->ZR_A_TES1
	Else
		_cTESPauta:= SZR->ZR_A_TES
	Endif
	_cTESAliq := SZR->ZR_A_TES
	_nPtxTab  := SZR->ZR_PTAX //Felipe Geraldo - 01/10/14 - PTax da tabela de precos utilizada

	SA1->(DbSetOrder(1))
	SA1->(DbSeek( xFilial("SA1")+_cCliente+_cLoja ))

	If ALLTRIM(SA1->A1_TABELA) <> ALLTRIM(_cCodTab)  //Alex Borges - 21/09/2016 - Chamado 350242
		Reclock("SA1",.F.)
		SA1->A1_TABELA := _cCodTab
		MsUnlock()
	EndIf

	//Felipe - 01/10/14 - Variaveis para PTAX D-1 e PTAX Medio
	_cPTaxD1 := SA1->A1_A_PTXD1
	_nPerPtx := SA1->A1_A_PEPTX

	aadd(_aCab,{"C5_NUM"       ,_cPedTri          ,nil})
	aadd(_aCab,{"C5_TIPO"      ,'N'               ,nil})
	aadd(_aCab,{"C5_CLIENTE"   ,_cCliente          ,nil})
	aadd(_aCab,{"C5_LOJACLI"   ,_cLoja            ,nil})
	If !EMPTY(SA1->A1_DEPFECH)
		aadd(_aCab,{"C5_DEPOSITO"   ,SA1->A1_DEPFECH         ,nil})
		aadd(_aCab,{"C5_CRWTIPO"   ,"R"           ,nil})
	Else
		aadd(_aCab,{"C5_CRWTIPO"   ,"V"           ,nil})
	Endif
	aadd(_aCab,{"C5_PEDCLIE"   ,"0"               ,nil})
	aadd(_aCab,{"C5_TIPOCLI"   ,"R"               ,nil})
	aadd(_aCab,{"C5_CONDPAG"   ,_cCondPg          ,nil})
	aadd(_aCab,{"C5_TABELA"    ,_cCodTab    ,nil})
	aadd(_aCab,{"C5_TPFRETE"   ,_cTpfre           ,nil})
	aadd(_aCab,{"C5_MENNOTA"   ,_cMenNF           ,nil})
	aadd(_aCab,{"C5_TRANSP"    ,_cTransp          ,nil})
	aadd(_aCab,{"C5_A_PLACA"   ,_cPlaca           ,nil})
	aadd(_aCab,{"C5_A_UFP"     ,_cUf              ,nil})
	aadd(_aCab,{"C5_VOLUME1"   ,SC5->C5_VOLUME1   ,nil}) //Alex Borges - 12/11/15 - Chamado 334673 - Busca do primeiro pedido de venda
	aadd(_aCab,{"C5_PESOL"     ,SC5->C5_PESOL     ,nil}) //Alex Borges - 12/11/15 - Chamado 334673 - Busca do primeiro pedido de venda
	aadd(_aCab,{"C5_PBRUTO"    ,SC5->C5_PBRUTO    ,nil}) //Alex Borges - 12/11/15 - Chamado 334673 - Busca do primeiro pedido de venda

	_nitem := 0
	_nrec := TRBTRI->(Recno())

	//Felipe - 01/10/14 - Busca a PTAX da data e valida se nao eh 0
	_nUltPtx := U_GETPTAX2(Date())
	If _nUltPtx <= 0 .AND. ( _cPTaxD1 == "S" .OR. _cPTaxD1 == "M" )
		Aviso("Nใo concluํdo","Taxa do d๓lar nใo cadastrado para a data. Entrar em contato com depto financeiro.",{"Ok"})
		Return .F.
	EndIf

	dbSelectArea("TRBTRI")
	While !TRBTRI->(eof())

		if !EMPTY( ALLTRIM(TRBTRI->C6_OK) )
			SB1->(dbSeek(xFilial("SB1")+TRBTRI->C6_PRODUTO) )
			DA1->(dbSeek(xFilial("DA1")+_cCodTab+TRBTRI->C6_PRODUTO) )
			_cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")

			If _cPauta == 'S'
				If _cTesPaTri = ' '
					Alert("Campo TES Pauta nao esta preenchido.Nao podera ser embarcado.Verificar tabela de preco com depto comercial.")
					Return .F.
				Else
					_cTES := _cTesPaTri
				Endif
			Else
				If _cTesAlTri = ' '
					Alert("Campo TES Aliquota nao esta preenchido.Nao podera ser embarcado.Verificar tabela de preco com depto comercial.")
					Return .F.
				Else
					_cTES := _cTesAlTri
				Endif
			Endif

			SF4->(dbsetorder(1))
			//SF4->(dbseek(xfilial("SF4")+_cTES)) //Alex Borges - 01/08/2016 -  Chamado 350242
			If SF4->(dbSeek(xFilial("SF4")+_cTes))
				If SF4->F4_A_OPTRI <> 'S'
					Alert("No cadastro da TES " + _cTes + " o campo 'OP. Triangular' nao esta parametrizado para opera็ใo triangular.")
					Return .F.
				Else
					If Empty(SF4->F4_A_TESRE)
						Alert("No cadastro da TES " + _cTes + " o campo 'TES Rem. Tri' nao esta cadastrado a TES de remessa.","Aviso")
						Return .F.
					Else
						_cTES := SF4->F4_A_TESRE
					EndIf
				EndIf
			EndIf

			// Felipe - 01/10/14 - Calculos para clientes que utilizam PTAX D-1
			// If _cPTaxD1 == "S" .OR. _cPTaxD1 == "M" //Usa PTAX D-1 ou D-1 Medio	// #372936.o - William Rodrigues
			If !_cCRWTIPO == 'T'  .AND. (_cPTaxD1 == "S" .OR. _cPTaxD1 == "M")		// #372936.n - William Rodrigues
				_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTes,_nPtxTab) //Calcula o preco em reais com base na PTAX do dia
				aadd(_aItens,{{"C6_ITEM"   ,strzero(++_nItem,2)       ,NIL},;
				{"C6_PRODUTO",SB1->B1_COD                  ,NIL},;
				{"C6_UM"     ,SB1->B1_UM                   ,NIL},;
				{"C6_QTDVEN" ,TRBTRI->C6_QTDVEN            ,NIL},;
				{"C6_QTDLIB" ,0                            ,NIL},;
				{"C6_PRCVEN" ,_nNewPrc		               ,NIL},;
				{"C6_VALOR"  ,ROUND(TRBTRI->C6_QTDVEN*_nNewPrc,2),NIL},;
				{"C6_PRUNIT" ,_nNewPrc			           ,NIL},;
				{"C6_TES"    ,_cTes                        ,NIL},;
				{"C6_LOCAL"  ,"01"                         ,NIL},;
				{"C6_DESCRI" ,SB1->B1_DESC  			   ,NIL}})
			Else //"N" ou Vazio
				aadd(_aItens,{{"C6_ITEM"   ,strzero(++_nItem,2)      ,NIL},;
				{"C6_PRODUTO",SB1->B1_COD                  ,NIL},;
				{"C6_UM"     ,SB1->B1_UM                   ,NIL},;
				{"C6_QTDVEN" ,TRBTRI->C6_QTDVEN            ,NIL},;
				{"C6_QTDLIB" ,0                            ,NIL},;
				{"C6_PRCVEN" ,DA1->DA1_PRCVEN              ,NIL},;
				{"C6_VALOR"  ,ROUND(TRBTRI->C6_QTDVEN*DA1->DA1_PRCVEN,2),NIL},;
				{"C6_PRUNIT" ,DA1->DA1_PRCVEN              ,NIL},;
				{"C6_TES"    ,_cTes                        ,NIL},;
				{"C6_LOCAL"  ,"01"                         ,NIL},;
				{"C6_DESCRI" ,SB1->B1_DESC  ,NIL}})
			EndIf
		endif
		//	{"C6_LOCALIZ","0008"                       ,NIL},;
		TRBTRI->(dbskip())
	end

	dbSelectArea("TRBTRI")
	go _nRec

	If len(_aItens) > 0
		lMSHelpAuto := .T.
		lMSErroAuto := .F.
		Mata410(_aCab,_aItens,3)
		lMSHelpAuto := .F.
		If lMSErroAuto
			_lGerouPV :=.f.
			_lNota :=.F.
			MostraErro()
			DisarmTransaction()
			BREAK
		Else
			_lGerouPV :=.t.
		EndIf
	Endif

	RestArea(_anArea)

Return(_lGerouPV)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerTesDupl      บAutor  ณAlex Borges       บ Data ณ  14/03/14   บฑฑ
ฑฑฬออออออออออุอออออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica TES do pedido se gera duplicata ou nใo                 บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico Crown                                                บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerTesDupl(_cPedido)

	lRet := .F.
	DbSelectArea("NOT")
	NOT->(DBGOTOP())
	While ! NOT->(Eof())
		If  NOT->PEDIDO==_cPedido
			SC6->(dbSetOrder(2))
			If SC6->(DbSeek(xFilial("SC6")+NOT->PRODUTO+NOT->PEDIDO))
				SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) )     //FILIAL+CODIGO
				If SF4->F4_DUPLIC = 'S'
					lRet := .T.
					Return lRet
				EndIf
			Endif
		Endif
		NOT->(DbSkip())
	Enddo

Return lRet

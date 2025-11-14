#include "Protheus.ch"
#include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFIN50 ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.04.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aprovacao N1 e N2 dos borderos			  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PROJETO A021/14 - INTEGRACAO FINNET - Chamado: 346263      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PROGRAMADOR   ³  DATA  ³CHAMADO³ ALTERACAO OCORRIDA 	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Vieira ³20/05/16³346263 ³PROJETO A021/14 - INTEGRACAO FINNET    ³±±
±±³              ³        ³       ³Tipo de Pagto 20 submeter a aprovacao. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC      ³21/07/16³346263 ³ Ajustado janela para apresentar mais ³±±
±±³               ³        ³       ³ dados facilitando a visualizacao     ³±±
±±³               ³        ³       ³ pelo aprovador. Liberado tambem para ³±±
±±³               ³        ³       ³ retornar todas as filias             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre MRC      ³20/10/16³356002 ³ Adicionado condição E2_SALDO >0      ³±±
±±³               ³        ³       ³ para nao retornar titulos que ja     ³±±
±±³               ³        ³       ³ foram baixados                       ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN50()

Local _aCampos		:= {}
Local _cArqInd		:= ""
Local _cArqDBF		:= CriaTrab(Nil,.f.)

Private _lAproN1	:= .F.
Private _lAproN2	:= .F.
Private _aAprovsN1	:= {}
Private aRotina		:= {}
Private cCadastro	:= "Aprovação de Pagamentos"
Private _cMarca		:= GetMark()

dbSelectArea("PCK")
dbSetOrder(1)
If dbSeek( xFilial("PCK") + __cUserId )
	_lAproN1 := .T.
EndIf

dbSelectArea("PCK")
dbSetOrder(3)
If dbSeek( xFilial("PCK") + __cUserId )
	_lAproN2 := .T.
	While PCK->(!Eof()) .AND. xFilial("PCK") == PCK->PCK_FILIAL .AND. __cUserId == PCK->PCK_CODAN2
		Aadd( _aAprovsN1 , { PCK->PCK_CODAN1 , PCK->PCK_NOMAN1 } )
		PCK->(dbSkip())
	End
EndIf


Aadd( aRotina , { "Marca/Desmarca"	, 'U_FIN50MRK()'	, 0, 4 } )
Aadd( aRotina , { "Ver Bordero"		, 'U_FIN50VER()'	, 0, 4 } )
If _lAproN1 .OR. _lAproN2
	Aadd( aRotina , { "Libera Bordero" , 'U_FIN50LIB()' , 0 , 4 } )
EndIf

If Select("SEATMP") > 0
	SEATMP->(dbCloseArea())
EndIf
_cQuery := " SELECT '  ' AS TROK , E2_NUMBOR NUMBOR, EA_A_APRN1 AS APROV_N1, SUM(E2_SALDO) TOTALBOR, Count(*) AS QTD_TIT, '                         ' AS NOMAPRN1, "
_cQuery	+= " SEA.EA_FILIAL AS FILIAL, SEA.EA_PORTADO AS PORTADO, '                             ' AS NPORTADO, SEA.EA_AGEDEP AS AGEDEP,"										//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
_cQuery	+= " SEA.EA_NUMCON AS NUMCON, SEA.EA_MODELO AS MODELO, '    ' AS NMODELO, SEA.EA_TIPOPAG AS TIPOPAG, '                                           ' AS NTIPOPAG,"	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
_cQuery	+= " SUBSTR( SEA.EA_DATABOR, 7, 2) || '/'|| SUBSTR( SEA.EA_DATABOR, 5, 2) || '/' || SUBSTR( SEA.EA_DATABOR, 1, 4) AS DATABOR"
_cQuery += " FROM " + RetSqlName("SE2") + " SE2 "
_cQuery += " INNER JOIN " + RetSqlName("SEA") + " SEA "
_cQuery += " ON  EA_FILIAL  = E2_FILIAL "
_cQuery += " AND EA_PREFIXO = E2_PREFIXO "
_cQuery += " AND EA_NUM     = E2_NUM "
_cQuery += " AND EA_PARCELA = E2_PARCELA "
_cQuery += " AND EA_FORNECE = E2_FORNECE "
_cQuery += " AND EA_LOJA    = E2_LOJA "
_cQuery += " AND EA_NUMBOR  = E2_NUMBOR "
_cQuery += " AND SEA.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE E2_FILIAL IN " + Formatin( GetMV("CE_FILBRW"), "," )		// André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado parametro para retornar quais filiais deseja no filtro
_cQuery += " AND SE2.D_E_L_E_T_ = ' ' AND "
_cQuery += " E2_NUMBOR <> ' ' AND "
_cQuery	+= " E2_SALDO > 0 AND "												// André (MRC) - 20/10/2016 - Chamado: 356002 - Adicionado clausula SALDO para não trazer títulos já baixado. Foi necessário adicionar devido a incorporação. Antes não estava apresentado divergência
_cQuery += " E2_NUMBOR IN ( "
_cQuery += " SELECT EA_NUMBOR FROM " + RetSqlName("SEA") + " SEA "
_cQuery += " WHERE EA_FILIAL IN " + Formatin( GetMV("CE_FILBRW"), "," )
_cQuery += " AND (EA_TIPOPAG = '21' OR EA_TIPOPAG = '20') AND "				// Marcos Vieira (MRC) - 23/05/2016 - Chamado: 346263 - Adicionar Tipo Pgto 20 e submeter a aprovacao
_cQuery += " EA_A_APROV = 'N' AND "
If _lAproN1 .AND. _lAproN2
	_cQuery += " ( EA_A_APRN1 = ' ' OR EA_A_APRN2 = ' ' ) AND "
ElseIf _lAproN1
	_cQuery += " EA_A_APRN1 = ' ' AND "
ElseIf _lAproN2
	_cQuery += " EA_A_APRN1 <> ' ' AND EA_A_APRN2 = ' ' AND "
EndIf
_cQuery += " SEA.D_E_L_E_T_ = ' ' "
_cQuery += " GROUP BY EA_NUMBOR )"
_cQuery += " GROUP BY E2_NUMBOR, EA_A_APRN1, SEA.EA_FILIAL, SEA.EA_PORTADO, SEA.EA_AGEDEP, SEA.EA_NUMCON, SEA.EA_MODELO, SEA.EA_TIPOPAG, SEA.EA_DATABOR "	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
_cQuery += " ORDER BY E2_NUMBOR, EA_A_APRN1 "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN50_1.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEATMP",.T.,.T.)

dbSelectArea("SEATMP")
SEATMP->(dbGoTop())
Copy To &_cArqDBF

AAdd(_aCampos,{ "TROK"		, " ", "  "					, "" } )
AAdd(_aCampos,{ "FILIAL"	, " ", "Filial"				, X3Picture("EA_FILIAL") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "NUMBOR"	, " ", "Nro Bordero"		, X3Picture("EA_NUMBOR") } )
AAdd(_aCampos,{ "DATABOR"	, " ", "Dt. Bordero"		, "" } )							//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "PORTADO"	, " ", "Portador"			, X3Picture("A6_COD") } )			//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "NPORTADO"	, " ", "Descrição"			, X3Picture("A6_NREDUZ") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdD(_aCampos,{ "AGEDEP"	, " ", "Agencia"			, X3Picture("A6_AGENCIA") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdD(_aCampos,{ "NUMCON"	, " ", "Conta"				, X3Picture("A6_NUMCON") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "MODELO"	, " ", "Modelo"				, X3Picture("X5_TABELA") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "NMODELO"	, " ", "Descrição"			, X3Picture("X5_DESCRI") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "TIPOPAG"	, " ", "Tipo"				, X3Picture("X5_TABELA") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "NTIPOPAG"	, " ", "Descrição"			, X3Picture("X5_DESCRI") } )		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado novos campos conforme homologação em 13/07/2016
AAdd(_aCampos,{ "TOTALBOR"	, " ", "Vlr Total Bordero"	, "@E 999999,999,999.99"} )
AAdd(_aCampos,{ "APROV_N1"	, " ", "Aprovador N1"		, X3Picture("EA_A_APRN1") } )
AAdd(_aCampos,{ "NOMAPRN1"	, " ", "Nome Aprov N1"		, ""})

U_UsarDbf( _cArqDBF + GetDbExtension(), "SEATMP" ) // Funcao esta no fonte Rcomw02
_cArqInd := Left(_cArqDBF, 7) + 'A'
IndRegua("SEATMP", _cArqInd, "NUMBOR", , , "Indexando...")

Processa({||FIN50MNT()}, "Aguarde, Localizando registros..." )

MarkBrow("SEATMP", "TROK", , _aCampos, .F., _cMarca)

If Select("SEATMP") > 0
	SEATMP->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50MNT ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza arquivo para exibicao na markbrowse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN50MNT()

Local _nQtdRegua := 0

dbSelectArea("SEATMP")
SEATMP->(dbGoTop())
dbEval( {|| _nQtdRegua++ })
SEATMP->(dbGoTop())
ProcRegua(_nQtdRegua)
While SEATMP->(!Eof())

	//Regua Processamento
	IncProc( "Atualizando bordero: " + SEATMP->NUMBOR )

    //Grava o nome do aprovador N1
    Reclock("SEATMP", .F.)
	SEATMP->NOMAPRN1	:= Alltrim( UsrRetName( SEATMP->APROV_N1 ) )
	SEATMP->NPORTADO	:= Alltrim( Posicione("SA6", 1, xFilial("SA6") + SEATMP->PORTADO, "A6_NREDUZ") )
	SEATMP->NMODELO		:= Alltrim( Posicione("SX5", 1, xFilial("SX5") + "58" + SEATMP->MODELO, "X5_DESCRI") )
	SEATMP->NTIPOPAG	:= Alltrim( Posicione("SX5", 1, xFilial("SX5") + "59" + SEATMP->TIPOPAG, "X5_DESCRI") )

    SEATMP->(MsUnlock())

	//Proximo Registro
	SEATMP->(dbSkip())

EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50MRK ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca ou Desmarca os registros                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FIN50MRK()

_aOp  := {"Todos", "Atual", "Cancelar"}
_cTit := "Marcacao x Remarcacao"
_cMsg := "Escolha uma das Opcoes abaixo:"
_nOp  := Aviso(_cTit, _cMsg, _aOp)

dbSelectArea('SEATMP')
Procregua(1)
IncProc('Efetuando Seleção...')
If _nOp == 1      // Marcar/Desmarcar todos
	dbGoTop()
	While !Eof()
		RecLock('SEATMP',.f.)
		If !Empty(SEATMP->TROK)  // Esta Marcado. Desmarcar.
			SEATMP->TROK := '  '
		Else                  // Nao esta Marcado. Marcar.
			SEATMP->TROK := _cMarca
		EndIf
		MsUnLock()
		dbSkip()
	EndDo
ElseIf _nOp == 2  // Marcar/Desmarcar somente o Atual
	RecLock('SEATMP',.f.)
	If !Empty(SEATMP->TROK)  // Esta Marcado. Desmarcar.
		SEATMP->TROK := '  '
	Else                  // Nao esta Marcado. Marcar.
		SEATMP->TROK := _cMarca
	EndIf
	MsUnLock()
Else             // Cancelar
	Return
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50VER ³ Autor ³ Felipe Geraldo        ³ Data ³ 07/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza informcacoes do Bordero                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FIN50VER()

Local _aAreaAtu := GetArea()

Private _oDlg    := Nil
Private _cTitulo := "Aprovação de Pagamento - Visualiza Bordero"
Private _cLine   := ""
Private _aVetor  := {}
Private oLbx     := Nil
Private oTimer   := Nil
Private cNumBor  := SEATMP->NUMBOR
Private cPortado := ""
Private cModBor  := ""
Private cTipoBor := ""
Private cEmisBor := ""
Private cUsuSol  := ""
Private cUsuLN1  := "Sem diverg."
Private cUsuLN2  := "Sem diverg."
Private cTipoSEA := ""
Private nVlrBor  := SEATMP->TOTALBOR
Private nVlrTit  := 0
Private nOpc     := 0

//Guarda dados do bordero
dbSelectArea("SEA")
dbSetOrder(1)
If dbSeek( SEATMP->FILIAL + cNumBor )		// André (MRC) - 13/07/2016 - Chamado: 346263 - Substituido comando xFilial("SEA") por SEATMP->FILIAL
	cEmisBor := DtoC(SEA->EA_DATABOR)
	cPortado := SEA->EA_PORTADO + " - " + Alltrim( Posicione("SA6",1,xFilial("SA6") + SEA->EA_PORTADO , "A6_NOME") )
	cModBor  := SEA->EA_MODELO  + " - " + Alltrim( Posicione("SX5",1,xFilial("SX5") + "58" + SEA->EA_MODELO  , "X5_DESCRI") )
	cTipoBor := SEA->EA_TIPOPAG + " - " + Alltrim( Posicione("SX5",1,xFilial("SX5") + "59" + SEA->EA_TIPOPAG , "X5_DESCRI") )
	cTipoSEA := Iif(Alltrim(SEA->EA_TIPO)=="NF",Space(TamSX3("ZD_TIPO")[1]),SEA->EA_TIPO)
EndIf

//Percorre todos os titulos do bordero
dbSelectArea("SE2")
dbSetOrder(15)
dbSeek( SEATMP->FILIAL + cNumBor )		// André (MRC) - 13/07/2016 - Chamado: 346263 - Substituido comando xFilial("SE2") por SEATMP->FILIAL
While SE2->(!Eof()) .AND. SEATMP->FILIAL == SE2->E2_FILIAL .AND. cNumBor == SE2->E2_NUMBOR	// André (MRC) - 13/07/2016 - Chamado: 346263 - Substituido comando xFilial("SE2") por SEATMP->FILIAL

	//Posiciona no Fornecedor do titulo
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek (xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA)

	//Posiciona na divergencia, se houver
	dbSelectArea("SZD")
	dbSetOrder(3)
	If dbSeek( xFilial("SZD") + SE2->E2_NUM + SE2->E2_PREFIXO + SE2->E2_PARCELA + cTipoSEA + SE2->E2_FORNECE + SE2->E2_LOJA )
		cUsuSol := If(Empty(SZD->ZD_SOLICIT) , " " , Alltrim(SZD->ZD_SOLICIT))
		cUsuLN1 := If(Empty(SZD->ZD_USULIB)  , " " , Alltrim(SZD->ZD_USULIB))
		cUsuLN2 := If(Empty(SZD->ZD_USULIBF) , " " , Alltrim(SZD->ZD_USULIBF))
	Else
		cUsuSol := ""
		cUsuLN1 := "Sem diverg."
		cUsuLN2 := "Sem diverg."
	Endif

	If SE2->E2_MOEDA=1
		nVlrTit := SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE
	Else
		nVlrTit := (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA
	EndIf

	aAdd(_aVetor,{SE2->E2_PREFIXO ,;
	  		SE2->E2_NUM ,;
			SE2->E2_PARCELA ,;
			SE2->E2_TIPO ,;
			Alltrim(SA2->A2_BANCO) ,;
			Alltrim(SA2->A2_AGENCIA) ,;
			Alltrim(SA2->A2_NUMCON) ,;
			Alltrim(SA2->A2_CGC) ,;
			Alltrim(SA2->A2_COD) + "/" + Alltrim(SA2->A2_LOJA) + "-" + Alltrim(SA2->A2_NOME) ,;
			dToC(SE2->E2_VENCORI) ,;
  			dToC(SE2->E2_VENCREA) ,;
  			Alltrim(Transform( nVlrTit , X3Picture("E2_SALDO"))) ,;
  			cUsuSol ,;
   			cUsuLN1 ,;
   			cUsuLN2 ,;
   			Alltrim(SE2->E2_HIST) ,;
   			SE2->(Recno()) })

	dbSelectArea("SE2")
	SE2->(dbSkip())

End

For _ni:=1 To 16
	If _ni = 1
		_cLine += "{_aVetor[oLbx:nAt]["+AllTrim(Str(_ni))+"]"
	Else
		_cLine += ",_aVetor[oLbx:nAt]["+AllTrim(Str(_ni))+"]"
	EndIf
Next
_cLine += "}"
_bLine := &("{|| "+_cLine+"}")

If Len(_aVetor) =0

	aAdd(_aVetor,{Space(TamSX3("EA_PREFIXO")[1]) ,;
	              Space(TamSX3("EA_NUM")[1]) ,;
				  Space(TamSX3("EA_PARCELA")[1]) ,;
				  Space(TamSX3("EA_TIPO")[1]) ,;
				  Space(TamSX3("A2_BANCO")[1]) ,;
				  Space(TamSX3("A2_AGENCIA")[1]) ,;
				  Space(TamSX3("A2_NUMCON")[1]) ,;
				  Space(TamSX3("A2_CGC")[1]) ,;
				  Space(TamSX3("A2_COD")[1]) + Space(TamSX3("A2_LOJA")[1]) + Space(TamSX3("A2_NOME")[1]) ,;
				  Space(8) ,;
  				  Space(8) ,;
  				  Transform(0, X3Picture("E2_SALDO")) ,;
  				  Space(TamSX3("ZD_SOLICIT")[1]) ,;
   				  Space(TamSX3("ZD_USULIB")[1]) ,;
   				  Space(TamSX3("ZD_USULIBF")[1]),;
   				  Space(TamSX3("E2_HIST")[1]) ,;
   				  0 })

EndIf

DEFINE MSDIALOG _oDlg TITLE _cTitulo FROM 0,0 TO 500,900 PIXEL
@ 010,030 SAY "Bordero"	    SIZE 50,009 OF _oDlg PIXEL
@ 010,060 MSGET cNumBor     Size 50,009 OF _oDlg PIXEL When .F.
@ 010,120 SAY "Dt.Bordero"	SIZE 50,009 OF _oDlg PIXEL
@ 010,150 MSGET cEmisBor    Size 50,009 OF _oDlg PIXEL When .F.
@ 010,220 SAY "Portador"	SIZE 50,009 OF _oDlg PIXEL
@ 010,250 MSGET cPortado    Size 150,009 OF _oDlg PIXEL When .F.
@ 025,030 SAY "Modelo"	    SIZE 50,009 OF _oDlg PIXEL
@ 025,060 MSGET cModBor     Size 150,009 OF _oDlg PIXEL When .F.
@ 025,220 SAY "Tipo"    	SIZE 50,009 OF _oDlg PIXEL
@ 025,250 MSGET cTipoBor    Size 150,009 OF _oDlg PIXEL When .F.
@ 040,010 LISTBOX oLbx FIELDS HEADER "Prefixo","Numero","Parcela","Tipo","Banco","Agencia","Num.CC","Cnpj","Beneficiario","Venc.Orig.","Venc.Real","Vlr.Pagar","Usu.Soluc.","Usu.Lib.N1","Usu.Lib.N2","Historico" SIZE 430,180 OF _oDlg PIXEL ON DBLCLICK( FIN50SE2(_aVetor[oLbx:nAt,17]) )

If Len(_aVetor) = 0
	aAdd(_aVetor,{"","","","","","","","","","","","","","","","",0})
EndIf
oLbx:SetArray(_aVetor)
oLbx:bLine := _bLine
oLbx:Refresh()

@ 230,010 SAY "TOTAL DO BORDERO: " + Alltrim(Transform(nVlrBor, "@E 99999,999,999.99")) SIZE 150,009 OF _oDlg PIXEL
@ 230,350 BUTTON "&"+"Imprimir" SIZE 44, 11 ACTION U_ALUFIN20() Of _oDlg PIXEL
@ 230,395 BUTTON "&"+"Fechar"   SIZE 44, 11 ACTION _oDlg:End()  Of _oDlg PIXEL

ACTIVATE MSDIALOG _oDlg CENTER

RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50SE2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza titulo no SE2			                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN50SE2(_nRecSE2)

Local _aAreaAnt := GetArea()

dbSelectArea("SE2")
SE2->(dbGoTo(_nRecSE2))

AxVisual("SE2",_nRecSE2,2)

RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50LIB ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Confirmacao antes da liberacao dos borderos		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function FIN50LIB()

Local _aAreaAnt := GetArea()
Local _nTotLib  := 0
Local _lAprovOk := .F.

dbSelectArea("SEATMP")
SEATMP->(dbGoTop())
While SEATMP->(!Eof())
	If !Empty(SEATMP->TROK)
		_nTotLib := _nTotLib + SEATMP->TOTALBOR
	EndIf
	SEATMP->(dbSkip())
End

If _nTotLib > 0
	If MsgYesNo( "Confirma a aprovação dos borderos selecionados? Total dos borderos a serem aprovados: R$ " + Alltrim(Transform(_nTotLib,"@E 99999,999,999.99")) )
		_lAprovOk := FIN50VAL()
		If _lAprovOk
			FIN50GRV()
		EndIf
	EndIf
Else
	MsgStop("Favor marcar um ou mais registros para aprovação!")
EndIf

RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50VAL ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacoes antes da liberacao dos borderos		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN50VAL()

Local _lRet := .T.
Local _aAreaAnt := GetArea()

dbSelectArea("SEATMP")
SEATMP->(dbGoTop())
While SEATMP->(!Eof())
	If !Empty(SEATMP->TROK) //Se registro esta marcado
		If Empty(SEATMP->APROV_N1) //Aprovacao N1
			If !_lAproN1 //Se eh aprovador N1
				_lRet := .F.
				MsgStop("Inconsistência no bordero " + SEATMP->NUMBOR + ". Usuário não cadastrado como aprovador de borderos em N1!!!")
				Exit
			EndIf
		Else //Aprovacao N2
			If !_lAproN2 //Se eh aprovador N2
				_lRet := .F.
				MsgStop("Inconsistência no bordero " + SEATMP->NUMBOR + ". Usuário não cadastrado como aprovador de borderos em N2!!!")
				Exit
			Else
				If __cUserId == SEATMP->APROV_N1
					_lRet := .F.
					MsgStop("Inconsistência no bordero " + SEATMP->NUMBOR + ". Usuário não pode aprovar os dois níveis!!!")
					Exit
				ElseIf Ascan( _aAprovsN1 , { |x| Alltrim(x[1]) == Alltrim(SEATMP->APROV_N1) }) <= 0
					_lRet := .F.
					MsgStop("Inconsistência no bordero " + SEATMP->NUMBOR + ". Usuário não cadastrado como aprovador N2 de borderos aprovados em N1 por: " + Alltrim(SEATMP->NOMAPRN1) )
					Exit
				EndIf
			EndIf
		EndIf
	EndIf
	SEATMP->(dbSkip())
End

RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FIN50GRV ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/04/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa a liberacao dos borderos		  		  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ALUFIN50                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FIN50GRV()

Local _aAreaAnt := GetArea()
Local _cNivAprv := ""

dbSelectArea("SEATMP")
SEATMP->(dbGoTop())
While SEATMP->(!Eof())

	If !Empty(SEATMP->TROK) //Se registro esta marcado

		If Empty(SEATMP->APROV_N1)
			_cNivAprv := "1"
		Else
			_cNivAprv := "2"
		EndIf

		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek( SEATMP->FILIAL + SEATMP->NUMBOR )																//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado Filial devido ao browser retornar todas filiais
		While SEA->(!Eof()) .AND. SEA->EA_FILIAL == SEATMP->FILIAL .AND. SEA->EA_NUMBOR == SEATMP->NUMBOR		//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado Filial devido ao browser retornar todas filiais
		    RecLock("SEA", .F.)
			If _cNivAprv == "1"
				SEA->EA_A_APRN1 := __cUserId
			Else
				SEA->EA_A_APROV := "S"
				SEA->EA_A_APRN2 := __cUserId
			EndIf
			SEA->(MsUnlock())

			dbSelectArea("SE2")
			dbSetOrder(1)
			If dbSeek( SEATMP->FILIAL + SEA->EA_PREFIXO + SEA->EA_NUM + SEA->EA_PARCELA + SEA->EA_TIPO + SEA->EA_FORNECE + SEA->EA_LOJA )	//André (MRC) - 13/07/2016 - Chamado: 346263 - Adicionado Filial devido ao browser retornar todas filiais
				RecLock("SE2",.F.)
				If _cNivAprv == "1"
					SE2->E2_A_APRN1 := Alltrim(UsrRetName( __cUserId ) )
					SE2->E2_A_DTAN1 := dDataBase
				Else
					SE2->E2_A_APRN2 := Alltrim(UsrRetName( __cUserId ) )
					SE2->E2_A_DTAN2 := dDataBase
				EndIf
				SE2->(MsUnlock())
			EndIf
			dbSelectArea("SEA")
			SEA->(dbSkip())
		EndDo

		dbSelectArea("SEATMP")
		RecLock("SEATMP",.F.)
		SEATMP->TROK := '  '
		If Empty(SEATMP->APROV_N1)
			SEATMP->APROV_N1 := __cUserId
			SEATMP->NOMAPRN1 := Alltrim( UsrRetName( __cUserId ) )
		Else
			SEATMP->(dbDelete())
		EndIf
		SEATMP->(MsUnlock())

	EndIf

	//---Processo para notificar que bordero foi liberado total e est apto a gerar arquivo remessa
	//André (MRC) - 13/07/2016 - Chamado: 346263 - Alterando campo para informar que Bordero esta apto a gerar remessa após a segunda liberação
	//                                             Gravar Campo para identificar que esta apto a gerar Remessa
	If _cNivAprv == "2"
		dbSelectArea("SEA")
		dbSetOrder( 1 )
		If dbSeek( SEATMP->FILIAL + SEATMP->NUMBOR )
			While !EOF() .AND. SEA->EA_FILIAL = SEATMP->FILIAL .AND. SEA->EA_NUMBOR = SEATMP->NUMBOR
				RecLock("SEA", .F. )
				SEA->EA_A_APTRE := "S"
				MsUnLock()

				dbSkip()
			Enddo
		Endif
	Endif

	dbSelectArea("SEATMP")
	SEATMP->(dbSkip())

EndDo

RestArea(_aAreaAnt)

Return
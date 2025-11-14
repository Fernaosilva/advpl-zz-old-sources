#include "rwmake.ch"
#include "Topconn.ch"
#include "fivewin.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR10   ³ Autor ³ Nilza                 ³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta browse inicial para Liberacao de divergencias Niv 1  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³18112005³      ³Melhorias Solicitadas no projeto tit man. ³±±
±±³Katia Bugov ³08052006³      ³Ajustes tela de filtro.                   ³±±
±±³            ³        ³      ³                                          ³±±
±±³Marcos Cesar³16/07/08³      ³Compatibilizacao Plastico/Aluminio.       ³±±
±±³Katia Bugov ³22/04/09³      ³Retirado o Filtro Titulos/NF.             ³±±
±±³Katia Bugov ³27/04/09³      ³Alterado o titulo de Libera p/ baixa      ³±±
±±³J.Francisco ³04/05/10³      ³ Alteracao para tratar nota de credito NCC³±±
±±³            ³        ³      ³Tambem foi efetuado padronizacao do fonte ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³24/07/13³275364³ PROJETO A009/13 SEA - Filtra as divergen-³±±
±±³            ³		³      ³ cias pelos grupos do aprovador 		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³08/07/15³326129³PROJETO A002/15 RECUSA SOLUCAO DIVERGENCIA³±±
±±³            ³		³      ³ Adiciona botao para recusar solucao      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³10/05/17³364041 ³Ajustado legenda para contemplar      ³±±
±±³			      ³        ³       ³divergencia por Devolucao de Cliente  ³±±
±±³			      ³        ³       ³ARMC            					  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Petr10()

Local _lContAlc := GetNewPar("CE_CONTALC", .T.)

SetPrvt("cCADASTRO, aROTINA, _cAprov")
_cAprov := '"'

DbSelectArea("SZD")
DbGotop()

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= IndexKey()
_cGrupos := Iif(_lContAlc,U_RetGrupo(__cUserId),"")
_cFiltro := ''
//Felipe - 24/07/13 - Filtra as divergencias pelos grupos do aprovador
If Empty(_cGrupos)
	_cFiltro := ' !Empty(ZD_SOLUCAO)  .and.  ZD_LIBERA <> "S" .and. ZD_CRWCONF <> "S" .and. ZD_FILIAL = "'+XFILIAL("SZD")+'"'
Else
	_cFiltro := " !Empty(ZD_SOLUCAO) .and. ZD_LIBERA <> 'S' .and. ZD_CRWCONF <> 'S' .and. ZD_FILIAL = '" + xFilial("SZD") + "' .AND. ( Empty(ZD_A_GAPR) .OR. ZD_A_GAPR $ '" +  _cGrupos + "') "
EndIf
IndRegua("SZD",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")

DbGoTop()
cCadastro := ""

aRotina := { {"Pesquisa"	  ,"AxPesqui"        ,0, 1 } ,;
             {"Visualiza"	  ,"AxVisual"        ,0, 2 } ,;
             {"Baixa Nivel 1" ,"U_Petr10aa()"    ,0, 4 } ,;
             {"Recusa Solucao","U_ALUCOM63()"    ,0, 4 } ,; //Felipe - 08/07/15 - Adiciona botao para recusar solucao
             {"Legenda"   	  ,"U_Legen_DIVCQ()" ,0, 5 }}

//Andre (MCR) - Chamado: 364041 - Data : 10/05/17
//Ajustado legenda de cores
_aCores := { {" SZD->ZD_DIVERG = '6' .and. SZD->ZD_TIPO <> 'NCC' ", "BR_VERDE"},;
             {" ( SZD->ZD_DIVERG $ '6|B|' ) .and. ( SZD->ZD_TIPO $ 'NCC|PR |') ", "BR_AMARELO"},;
		  	 {" SZD->ZD_DIVERG <> '6' ", "BR_AZUL"}}

mBrowse(6,1,22,75,"SZD",,,,,,_aCores)

DbSelectArea("SZD")
SZD->(DbGotop())

RetIndex("SZD")
FErase(_cIndex+OrdBagExt())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ RetGrupo ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/07/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornaos grupos de aprovacoes que o usuario pertence	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function RetGrupo(_cUsrId)

Local _cRet := ""
Local _aAntArea := GetArea()

//Valida se ja existe o alias
If Select("TMPSAL") > 0
	TMPSAL->(dbCloseArea())
EndIf

//Executa a seleção dos registros
_cQuery	:= " SELECT AL_COD "
_cQuery	+= " FROM " + RetSqlName("SAL") + " SAL "
_cQuery	+= " WHERE SAL.D_E_L_E_T_ = ' ' "
_cQuery	+= " AND AL_FILIAL = '" + xFilial("SAL") + "' "
_cQuery	+= " AND AL_USER = '" + _cUsrId + "' "
_cQuery	+= " GROUP BY AL_COD "
_cQuery	+= " ORDER BY AL_COD "
_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQuery),"TMPSAL",.T.,.T.)

dbSelectArea("TMPSAL")
TMPSAL->(dbGoTop())
While TMPSAL->(!Eof())
	If Empty(_cRet)
		_cRet := TMPSAL->AL_COD
	Else
		_cRet := _cRet + "/" + TMPSAL->AL_COD
	EndIf
	TMPSAL->(dbSkip())
End

//Fecha o Alias
TMPSAL->(dbCloseArea())

RestArea(_aAntArea)

Return _cRet
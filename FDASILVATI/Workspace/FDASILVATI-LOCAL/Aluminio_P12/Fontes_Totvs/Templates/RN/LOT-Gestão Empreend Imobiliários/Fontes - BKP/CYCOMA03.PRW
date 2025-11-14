#INCLUDE "RWMAKE.CH"
#INCLUDE "COLORS.CH"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥ CYCOMA03 ∫ Autor ≥ Ricardo Beraldo    ∫ Data ≥  17/11/03   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Descricao ≥ Rotina de movimentacao dos custos manualmente.             ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ Especifico Cia City de Desenvolvimento                     ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/

Template Function CYCOMA03

ChkTemplate("LOT")

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Declaracao de Variaveis                                             ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

Private aCores := {	{ 'Alltrim(LFB_TPLANC)="M"','ENABLE' },;	  // Inclusao Manual
					{ 'Alltrim(LFB_TPLANC)="A"','DISABLE'}} 	  // Inclusao Automatico

Private cCadastro 	:= "MovimentaÁ„o de Custos"
Private cPadrao		:= 	"001"
Private cLote		:= 	"1010"
Private nTotal		:= 	0
Private nHdlPrv 	:= 	0
Private cArquivo	:= 	""
Private lHead 		:= 	.F.
Private	_cEmpreend	:= space(2)
Private	_cEtapa		:= space(3)
Private Inclui 		:= .T.
Private _nErro		:= 0

//⁄ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒø
//≥ Monta um aRotina proprio                                            ≥
//¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ

Private aRotina := { 	{"Pesquisar","AxPesqui",0,1} ,;
						{"Visualizar","T_VisualZB",0,2} ,;
						{"Incluir","T_IncluiZB",0,3} ,;
						{"Legenda","T_LegendaZB",0,6}}

//Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate

/*
dbSelectArea("LFB")
dbSetOrder(3)
mBrowse(06,01,22,75,"LFB",,,,,,aCores)

*/

T_IncluiZB()

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
LEGENDA DAS MOVIMENTACOES DOS CUSTOS                              
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function LegendaZB()

BrwLegenda(cCadastro,"Legenda",{	{"ENABLE","Inclus„o Manual"},;         // Inclusao Manual
									{"DISABLE","Inclus„o Autom·tica"}})	// Inclusao Automatico

Return(.T.)

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ROTINA DE VISUALIZACAO.                                          
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function VisualZB

Private _dData		:=  dDataBase
Private _cTpCusto	:= 	LFB->LFB_TPCUST
Private _cProjeto 	:= 	LFB->LFB_PROJET
Private	_cDescPrj	:=	LFB->LFB_DESCRI
Private _nCustoZB 	:= 	LFB->LFB_CUSTO
Private _cHistorico	:=	LFB->LFB_HISTOR
Private _cOperacao	:=	LFB->LFB_OPERAC
Private _cFornece	:=	LFB->LFB_FORNEC
Private _cLoja		:=	LFB->LFB_LOJA
Private _cDoc    	:=	LFB->LFB_DOC
Private _cSerie 	:=	LFB->LFB_SERIE
Private nRadTipo 	:= Iif(LFB->LFB_OPERAC="D",1,2)
Private oRadTipo, aRadTipo := {"DÈbito  ","CrÈdito  "}

DEFINE MSDIALOG oDlg TITLE "MovimentaÁ„o de Custos" From 9,10 To 35,85 OF oMainWnd

@ 020 , 010 SAY "Data"
@ 020 , 045	GET _dData SIZE 40,10 When .F.
@ 020 , 140 SAY "Tipo Custo"
@ 020 , 175 GET _cTpCusto SIZE 40,10 F3 "ZT1" Valid ExistCpo("L31") When .F.
@ 035 , 010	SAY "Projeto"
@ 035 , 045 GET _cProjeto SIZE 80,10 F3 "L32" VALID ExistCpo("LE8") When .F.
@ 035 , 140	SAY "Desc.Proj"
@ 035 , 175 GET _cDescPrj SIZE 80,10 When .F.
@ 050 , 010 SAY "Documento"
@ 050 , 045	GET _cDoc SIZE 50,10 When .F.
@ 050 , 140 SAY "Serie"
@ 050 , 175	GET _cSerie SIZE 20,10 When .F.
@ 065 , 010 SAY "Fornecedor"
@ 065 , 045	GET _cFornece SIZE 50,10 F3 "SA2" VALID ExistCpo("SA2") .Or. Vazio() When .F.
@ 065 , 140 SAY "Loja"
@ 065 , 175	GET _cLoja SIZE 20,10 When .F.
@ 080 , 010 SAY "Custo"
@ 080 , 045 GET _nCustoZB SIZE 50,10 Picture "@E 999,999,999.99" Valid Positivo() .And. naovazio() When .F.
@ 080 , 175 To 110,230 Title "OperaÁ„o"
@ 087 , 185 Radio aRadTipo Var nRadTipo Object oRadTipo
@ 095 , 010 SAY "HistÛrico"
@ 095 , 045 GET _cHistorico SIZE 100,10 When .F.
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTERED

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
INCLUSAO DE MOVIMENTACAO DE CUSTOS                             
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */
Template Function IncluiZB(cAlias,nReg,nOpcx)

Local nOpca			:=	0
Private _dData		:= dDataBase
Private _cTpCusto	:=	Space(20)
Private _cProjeto 	:=	Space(12)
Private _cLote 		:=	Space(11)
Private _nCustoZB 	:=	0
Private _cHistorico	:=	Space(65)
Private _cDescPrj	:=	Space(30)
Private _cDescLote	:=	Space(30)
Private _cOperacao	:=	Space(10)
Private _cFornece	:=	Space(06)
Private _cLoja		:=	"01"
Private _cDoc    	:=	Space(06)
Private _cSerie 	:=	Space(03)
Private _cNumero	:=	Space(06)
Private nRadTipo    := 2, oRadTipo, aRadTipo := {"DÈbito  ","CrÈdito  "}
Private	_nPjBruta	:=	0
Private	_nPjVenda	:=	0
Private _lUnidade	:=	.F.
Private _lVendida	:=	.F.

DEFINE MSDIALOG oDlg TITLE "MovimentaÁ„o de Custos" From 9,10 To 35,85 OF oMainWnd

@ 020 , 010 SAY "Data"
@ 020 , 045	GET _dData SIZE 40,10
@ 020 , 140 SAY "Tipo Custo"
@ 020 , 175 GET _cTpCusto SIZE 60,10 F3 "L31" Valid ExistCpo("CT1") .And. NaoVazio()  //Consulta no CT1, apenas contas analiticas
@ 035 , 010	SAY "Projeto"
@ 035 , 045 GET _cProjeto SIZE 80,10 F3 "L32" VALID ExistCpo("LE8") .And. NaoVazio()
@ 035 , 140	SAY "Desc.Proj"
@ 035 , 175 GET _cDescPrj SIZE 80,10  When .F.
@ 050 , 010 SAY "Documento"
@ 050 , 045	GET _cDoc SIZE 50,10
@ 050 , 140 SAY "Serie"
@ 050 , 175	GET _cSerie SIZE 20,10
@ 065 , 010 SAY "Fornecedor"
@ 065 , 045	GET _cFornece SIZE 50,10 F3 "SA2"
@ 065 , 140 SAY "Loja"
@ 065 , 175	GET _cLoja SIZE 20,10
@ 080 , 010 SAY "Custo"
@ 080 , 045 GET _nCustoZB SIZE 50,10 Picture "@E 999,999,999.99" Valid Positivo() .And. naovazio()
@ 080 , 175 To 110,230 Title "OperaÁ„o"
@ 087 , 185 Radio aRadTipo Var nRadTipo Object oRadTipo
@ 095 , 010 SAY "HistÛrico"
@ 095 , 045 GET _cHistorico SIZE 100,10

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpca:=1,If(.T.,oDlg:End(),nOpca :=0)},{||oDlg:End()}) CENTERED

If nOpca = 1  // se Inclusao
	if len(alltrim(_cProjeto)) > 0
		Processa( {|| AtuArq() } )
	else
		Alert("Escolha um Empreendimento, Etapa ou Lote para atualizar o custo!")
	EndIf

EndIf

Return Nil
          
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
ATUALIZA CUSTOS                                                
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ */
Static Function AtuArq          

	ProcRegua(8)

	_nErro		:= 0

	_nAreaTotal := 0
	_nAreaEtapa := 0		
	_nAreaLote  := 0

	_lVendidos := MsgYesNo("Os custos ser„o distribuÌdos para as unidades vendidas ?")
		
	If len(alltrim(_cProjeto)) = 1		// Projeto
		_cEmpreend 	:= substr(alltrim(_cProjeto),1,1) + "%"
		_cEtapa	 	:= substr(alltrim(_cProjeto),1,1) + "%"
		_cLote		:= substr(alltrim(_cProjeto),1,2) + "%"
		
		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cEmpreend + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf

		_cQry := ChangeQuery(_cQry)
 		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nAreaTotal := TRB2->AREA
	    _nAreaEtapa := TRB2->AREA
	    _nAreaLote  := TRB2->AREA	    
		TRB2->(DbCloseArea())

	ElseIf len(alltrim(_cProjeto)) = 2		// Projeto
		_cEmpreend 	:= substr(alltrim(_cProjeto),1,1) + "%"
		_cEtapa	 	:= substr(alltrim(_cProjeto),1,2) + "%"
		_cLote		:= substr(alltrim(_cProjeto),1,2) + "%"

		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cEmpreend + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf

		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nAreaTotal := TRB2->AREA
		TRB2->(DbCloseArea())
		
		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cEtapa + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf

		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
	    _nAreaEtapa := TRB2->AREA
	    _nAreaLote  := TRB2->AREA
		TRB2->(DbCloseArea())
				
	ElseIf len(alltrim(_cProjeto)) > 2		// Projeto
		_cEmpreend 	:= substr(alltrim(_cProjeto),1,1) + "%"
		_cEtapa	 	:= substr(alltrim(_cProjeto),1,2) + "%"
		_cLote		:= alltrim(_cProjeto)

		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cEmpreend + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		
		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nAreaTotal := TRB2->AREA
		TRB2->(DbCloseArea())

		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cEtapa + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf

		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
	    _nAreaEtapa := TRB2->AREA
		TRB2->(DbCloseArea())

		_cQry := "SELECT SUM(LE8_AREA) AREA"
		_cQry += " FROM "+RetSqlName("LE8")+" Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND LE8_COD LIKE '" + _cLote + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		
		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
	    _nAreaLote  := TRB2->AREA
		TRB2->(DbCloseArea())	
	EndIf

	_cNumLFB	:=	GetSxeNum("LFB","LFB_NUMERO")
	ConfirmSx8()
	_cCodigo 	:= ""
	_cDescri 	:= ""
	_cTes 		:= ""
	_dDtDigit 	:= _dData
	_nVlTotal	:= _nCustoZB
	IIf(nRadTipo==1,Inclui := .F.,Inclui := .T.)        
        
	IncProc("Atualizando LOTES...")

	_nUltRec := 0	
	_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
	_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//	_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"

	_cQry := ChangeQuery(_cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
	TRB2->(DbGoTop())
	_nUltRec := TRB2->ULTREC
	TRB2->(DbCloseArea())
	
	if _nUltRec = 0
		_nUltRec := 1
	endif

	// ATUALIZA LOTE
	if _nErro = 0
		_cComando := "INSERT INTO " + RetSQLName("LFB")
		_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,LFB_HISTOR,R_E_C_N_O_)"		
		_cComando += "  SELECT LE8_FILIAL,LE8_COD,"
		If Inclui
			_cComando += "((LE8_AREA / " + ALLTRIM(STR(_nAreaLote)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")," 
		Else
			_cComando += "((LE8_AREA / " + ALLTRIM(STR(_nAreaLote)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)," 
		EndIf
		_cComando += "'" + _cCodigo + "',"
		_cComando += "'" + _cDescri + "',"
		_cComando += "'" + _cTes + "',"
		_cComando += "'" + _cDoc + "',"
		_cComando += "'" + 	_cSerie + "',"
		_cComando += "'" + _cFornece + "',"
		_cComando += "'" + _cLoja + "',"
		_cComando += "'" + DTOS(_dData) + "',"
		_cComando += "'" + DTOS(_dDtDigit) + "',"
		_cComando += "'" + _cTpCusto + "',"
		_cComando += "'" + Iif(Inclui,"C","D") + "',"
		_cComando += "'" + _cNumLFB + "',"
		_cComando += "'A'," 
		_cComando += "'" + _cHistorico + "'," 
		_cComando += "(ROWNUM + " + ALLTRIM(STR(_nUltRec))+")" 
		_cComando += " FROM " + RetSQLName("LE8") 
		_cComando += " WHERE D_E_L_E_T_ <> '*' "
		_cComando += " AND LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cComando += " AND LENGTH(TRIM(LE8_COD)) > 2"
		_cComando += " AND LE8_COD LIKE '" + _cLote + "'"
		if !_lVendidos
			_cComando += " AND LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_nErro	:= TCSQLEXEC(_cComando)
    EndIf

	IncProc("Atualizando SALDO DE CUSTO do LOTE...")
	
	// ATUALIZA CUSTO DO Z2 DO LOTE
	if _nErro = 0
		_cComando := "UPDATE " + RetSQLName("LE8")
		if Inclui	
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaLote)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaLote)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "      
		_cComando += " AND LENGTH(TRIM(LE8_COD)) > 2"		
		_cComando += " AND LE8_COD LIKE '" + _cLote + "'"
		if !_lVendidos
			_cComando += " AND LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_nErro	:= TCSQLEXEC(_cComando)			
    EndIf





	IncProc("Atualizando ETAPAS...")

	// ATUALIZA ETAPA
	if _nErro = 0
		_cQry := "  SELECT Z2.LE8_FILIAL,SUBSTRING(TRIM(Z2.LE8_COD),1,2) COD,"
		if Inclui	
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaEtapa)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ") CUSTO" 
		Else	   
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaEtapa)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1) CUSTO" 
		EndIf
		_cQry += " FROM " + RetSQLName("LE8") + " Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LEN(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND Z2.LE8_COD LIKE '" + _cEtapa + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_cQry += " GROUP BY Z2.LE8_FILIAL, SUBSTRING(TRIM(Z2.LE8_COD),1,2)"

		_cQry := ChangeQuery(_cQry)
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)
		TRB1->(DbGoTop())

   		_nUltRec := 0		
		_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
		_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//		_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nUltRec := TRB2->ULTREC
		TRB2->(DbCloseArea())
		if _nUltRec = 0
			_nUltRec := 1
		endif
		Do While !TRB1->(Eof())
			_nUltRec += 1
	
			_cComando := "INSERT INTO " + RetSQLName("LFB")
			_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,LFB_HISTOR,R_E_C_N_O_)"
			_cComando += " VALUES ('" + TRB1->LE8_FILIAL + "',"
			_cComando += "'" + TRB1->COD + "',"		
			_cComando += ALLTRIM(STR(TRB1->CUSTO)) + ","		
			_cComando += "'" + _cCodigo + "',"
			_cComando += "'" + _cDescri + "',"
			_cComando += "'" + _cTes + "',"
			_cComando += "'" + _cDoc + "',"
			_cComando += "'" + 	_cSerie + "',"
			_cComando += "'" + _cFornece + "',"
			_cComando += "'" + _cLoja + "',"
			_cComando += "'" + DTOS(_dData) + "',"
			_cComando += "'" + DTOS(_dDtDigit) + "',"
			_cComando += "'" + _cTpCusto + "',"
			_cComando += "'" + Iif(Inclui,"C","D") + "',"
			_cComando += "'" + _cNumLFB + "',"
			_cComando += "'A'," 
			_cComando += "'" + _cHistorico + "'," 
			_cComando += ALLTRIM(STR(_nUltRec)) + ")"
			_nErro	:= TCSQLEXEC(_cComando)
		
			TRB1->(DbSkip())
		
		EndDo	
		TRB1->(DbCloseArea())	
    EndIf                                        

	IncProc("Atualizando SALDO DE CUSTO da ETAPA...")
	
	// ATUALIZA CUSTO DO Z2 DA ETAPA
	if _nErro = 0
		_cComando := "UPDATE " + RetSQLName("LE8")
		if Inclui	
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaEtapa)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaEtapa)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "      
		_cComando += " AND LENGTH(TRIM(LE8_COD)) = 2"
		_cComando += " AND LE8_COD LIKE '" + _cEtapa + "'"
		if !_lVendidos
			_cComando += " AND LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_nErro	:= TCSQLEXEC(_cComando)			
    EndIf
    
    

    
	IncProc("Atualizando EMPREENDIMENTO...")

	// ATUALIZA EMPREENDIMENTO
	if _nErro = 0
		_cQry := "  SELECT Z2.LE8_FILIAL,SUBSTR(TRIM(Z2.LE8_COD),1,1) COD,"
		if Inclui	
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ") CUSTO" 
		Else	   
			_cQry += "((SUM(Z2.LE8_AREA) / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1) CUSTO" 
		EndIf
		_cQry += " FROM " + RetSQLName("LE8") + " Z2"
		_cQry += " WHERE Z2.D_E_L_E_T_ <> '*' "
		_cQry += " AND Z2.LE8_FILIAL  = '" + xFilial("LE8") + "'"
		_cQry += " AND LENGTH(TRIM(Z2.LE8_COD)) > 2"
		_cQry += " AND Z2.LE8_COD LIKE '" + _cEmpreend + "'"
		if !_lVendidos
			_cQry += " AND Z2.LE8_STATUS NOT IN ('CA','ES')"
		EndIf	
		_cQry += " GROUP BY Z2.LE8_FILIAL, SUBSTR(TRIM(Z2.LE8_COD),1,1)"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB1", .F., .T.)
		TRB1->(DbGoTop())
   	
		_nUltRec := 0	
		_cQry := "SELECT MAX(R_E_C_N_O_) ULTREC"
		_cQry += " FROM "+RetSqlName("LFB")+" ZB"
//		_cQry += " WHERE ZB.D_E_L_E_T_ <> '*' AND ZB.LFB_FILIAL = '"+xFilial("LE8")+"'"
		dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
		TRB2->(DbGoTop())
		_nUltRec := TRB2->ULTREC
		TRB2->(DbCloseArea())
		if _nUltRec = 0
			_nUltRec := 1
		endif
		Do While !TRB1->(Eof())
			_nUltRec += 1
	
			_cComando := "INSERT INTO " + RetSQLName("LFB")
			_cComando += " (LFB_FILIAL,LFB_PROJET,LFB_CUSTO,LFB_PRODUT,LFB_DESCRI,LFB_TES,LFB_DOC,LFB_SERIE,LFB_FORNEC,LFB_LOJA,LFB_EMISSA,LFB_DIGITA,LFB_TPCUST,LFB_OPERAC,LFB_NUMERO,LFB_TPLANC,LFB_HISTOR,R_E_C_N_O_)"
			_cComando += " VALUES ('" + TRB1->LE8_FILIAL + "',"
			_cComando += "'" + TRB1->COD + "',"		
			_cComando += ALLTRIM(STR(TRB1->CUSTO)) + ","		
			_cComando += "'" + _cCodigo + "',"
			_cComando += "'" + _cDescri + "',"
			_cComando += "'" + _cTes + "',"
			_cComando += "'" + _cDoc + "',"
			_cComando += "'" + 	_cSerie + "',"
			_cComando += "'" + _cFornece + "',"
			_cComando += "'" + _cLoja + "',"
			_cComando += "'" + DTOS(_dData) + "',"
			_cComando += "'" + DTOS(_dDtDigit) + "',"
			_cComando += "'" + _cTpCusto + "',"
			_cComando += "'" + Iif(Inclui,"C","D") + "',"
			_cComando += "'" + _cNumLFB + "',"
			_cComando += "'A'," 
			_cComando += "'" + _cHistorico + "'," 
			_cComando += ALLTRIM(STR(_nUltRec)) + ")"
			_nErro	:= TCSQLEXEC(_cComando)
			TRB1->(DbSkip())
		EndDo	
		TRB1->(DbCloseArea())	
    EndIf

	IncProc("Atualizando SALDO DE CUSTO DO EMPREENDIMENTO...")

	// ATUALIZA CUSTO DO Z2 DA EMPREENDIMENTO
	if _nErro = 0
		_cComando := "UPDATE " + RetSQLName("LE8")
		if Inclui	
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + ")" 
		Else
			_cComando += " SET LE8_CUSTO = LE8_CUSTO + " + "((LE8_AREA / " + ALLTRIM(STR(_nAreaTotal)) + ") * " + ALLTRIM(STR(_nVlTotal)) + " * -1)" 
		EndIf
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "      
		_cComando += " AND LENGTH(TRIM(LE8_COD)) = 1"
		_cComando += " AND LE8_COD LIKE '" + _cEmpreend + "'"
		if !_lVendidos
			_cComando += " AND LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_nErro	:= TCSQLEXEC(_cComando)			
    EndIf
    
         
	IncProc("Atualizando SALDO DE CUSTO...")
	
	// ATUALIZA CUSTO DO Z2
   
	if _nErro = 0
		_cComando := "UPDATE " + RetSQLName("LE8")
		_cComando += " SET LE8_CUSINI = LE8_CUSTO"
		_cComando += " WHERE LE8_FILIAL = '" + xFilial("LE8") + "'"
		_cComando += " AND D_E_L_E_T_ <> '*' "
		_cComando += " AND LE8_CUSINI = 0"
		_cComando += " AND LE8_COD LIKE '" + _cLote + "'"
		if !_lVendidos
			_cComando += " AND LE8_STATUS NOT IN ('CA','ES')"
		EndIf
		_nErro	:= TCSQLEXEC(_cComando)
	EndIf
		
	IncProc("Fim de Processamento...")

	If _nErro = 0  
		TCSQLEXEC("commit")	
	Else
		TCSQLEXEC("rollback")	
		Alert("ATEN«√O: ERRO - Custo N√O atualizado!")
	EndIf
	LE8->(MsunLock())
	LFB->(MsunLock())

Return

         
/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
CONTABILIZACAO DOS VALORES APONTADOS                      
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Template Function CTB_001

IF !lHead
	nHdlPrv := HeadProva( cLote , "CYCOMA03", Subs( cUsuario, 7,5 ), @cArquivo )
	lHead := .T.
EndIf
nTotal  += DetProva( nHdlPrv , cPadrao , "CYCOMA03", cLote )

Return

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
MOSTRA OS LANCAMENTOS CONTABEIS                                  
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
/*Static Function LctoCtb

If nTotal > 0
	RodaProva( nHdlPrv , nTotal )
	ca100Incl( cArquivo, nHdlPrv , 3, cLote, .T., .F. )
//															 |		|-> Aglutina Lancamento
//	                                           |------> Mostra Lancamento

EndIf*/

Return


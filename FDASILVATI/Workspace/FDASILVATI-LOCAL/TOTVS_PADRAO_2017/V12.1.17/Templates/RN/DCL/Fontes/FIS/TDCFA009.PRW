#INCLUDE "PROTHEUS.CH"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TDCFA009 ³ Por: Irina Sanches Pires      ³ Data ³ 18/08/033³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastramento da tabela de Preco Base por UF Dest + Produto³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Template Combustivel / Fiscal                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Template Function TDCFA009()

Private cCadastro := "Tabela de Preco Base por UF de Destino / Produto  "
Private aRotina
Private aCor := {	{"LLA->LLA_DATADE > dDataBase .Or. LLA->LLA_DATAAT < dDataBase","BR_VERMELHO"},;
					{"LLA->LLA_DATADE <= dDataBase .And. LLA->LLA_DATAAT >= dDataBase","BR_VERDE"}}
Private _cFiltro :=  "LLA->LLA_DATADE <= dDataBase .And. LLA->LLA_DATAAT >= dDataBase"
Private _bFiltraBrw
Private _aIndex := {}
Private _lFiltrado := .F.
Private cNAlias := "LLA"

CHKTEMPLATE("DCLFIS")

SX3->(dbSetOrder(2))
If !SX3->(dbSeek("LLA_PROD"))
	If (GetVersao(.F.)=="11" .Or. GetRpoRelease()<"12.1.016")
		cNAlias := "LEY"
		aCor := {	{"LEY->LEY_DATADE > dDataBase .Or. LEY->LEY_DATAAT < dDataBase","BR_VERMELHO"},;
					{"LEY->LEY_DATADE <= dDataBase .And. LEY->LEY_DATAAT >= dDataBase","BR_VERDE"}}
		_cFiltro :=  "LEY->LEY_DATADE <= dDataBase .And. LEY->LEY_DATAAT >= dDataBase"
	Else
		Final("Ambiente desatualizado. Entre em contato com o suporte.")
	Endif
Endif

aRotina := MenuDef()

dbselectarea(cNAlias)
mBrowse(,,,,cNAlias,,,,,,aCor,,,,,.f.)

Return()

Static Function MenuDef()
Private aRotina := {	{ "Pesquisar" ,"AxPesqui",0,1},;
						{ "Visualizar","AxVisual",0,2},;
						{ "Incluir"   ,"AxInclui",0,3},;
						{ "Alterar"   ,"AxAltera",0,4},;
						{ "Excluir"   ,"AxDeleta",0,5},;
						{ "Filtrar"   ,"T_C_Filtr9",0,6},;
						{ "Legenda"   ,"T_C_Legend9",0,7}}

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³CFA002_Legenda³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function C_Legend9()
Local _aLegenda := {}
aAdd(_aLegenda,{ 'BR_VERDE'   ,"Registros Ativos" })
aAdd(_aLegenda,{ 'BR_VERMELHO',"Registros Inativos" })
BrwLegenda(cCadastro,'Legenda',_aLegenda)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³ CFA002_Filtra³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function C_Filtr9()

Default cNAlias := "LLA"

IF _lFiltrado
	// SE FILTRADO FINALIZA FILTRO
	_lFiltrado := .F.
    _lFiltrado := .F.
    EndFilBrw(cNAlias,_aIndex)
else
	// SE NAO FILTRADO INICIALIZA FILTRO
	_lFiltrado := .T.
    _bFiltraBrw := {|| FilBrowse(cNAlias,@_aIndex,@_cFiltro) }
    Eval(_bFiltraBrw)
endIf
//_oObj := GetObjBrow()
//_oObj:Default()
//_oObj:Refresh()

Return

Template Function cFA009PBASE(cFil,cUf,cGrupo,cCod,dData,cAlias)

Local nPrBase:=0
Local cAliasCor := GetNextAlias()

Default cAlias := "LLA"

cSql003:= " SELECT "+cAlias+"_PRBASE PRCBASE"
cSql003+= " FROM "+ RetSqlName(cAlias) + " "+cAlias+" "
cSql003+= " WHERE "+cAlias+"."+cAlias+"_FILIAL = '"+cFil+"' "
cSql003+= "   AND "+cAlias+"."+cAlias+"_PROD   = '   '  "
cSql003+= "   AND "+cAlias+"."+cAlias+"_COD    = '"+cCod+"' "
cSql003+= "   AND "+cAlias+"."+cAlias+"_UF     = '"+cUf+"' "
cSql003+= "   AND '"+DTOS(dData)+"'  BETWEEN "+cAlias+"."+cAlias+"_DATADE AND "+cAlias+"."+cAlias+"_DATAAT "
cSql003+= "   AND "+cAlias+".D_E_L_E_T_ = ' ' "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
IF !(cAliasCor)->(EOF()) .AND. (cAliasCor)->PRCBASE > 0
	nPrBase:=(cAliasCor)->PRCBASE
   (cAliasCor)->(DbCloseArea())
ELSE
   (cAliasCor)->(DbCLoseArea())
   cSql003:= " SELECT "+cAlias+"_PRBASE PRCBASE"
   cSql003+= " FROM "+ RetSqlName("LLA") + " LLA "
   cSql003+= " WHERE "+cAlias+"."+cAlias+"_FILIAL = '"+cFil+"' "
   cSql003+= "  AND "+cAlias+"."+cAlias+"_PROD   = '"+cGrupo+"' "
   cSql003+= "  AND "+cAlias+"."+cAlias+"_COD    = '         ' "
   cSql003+= "  AND "+cAlias+"."+cAlias+"_UF     = '"+cUf+"' "
   cSql003+= "  AND '"+DTOS(dData)+"' BETWEEN "+cAlias+"."+cAlias+"_DATADE AND "+cAlias+"."+cAlias+"_DATAAT "
   cSql003+= "  AND "+cAlias+".D_E_L_E_T_ = ' ' "
   dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
   IF !(cAliasCor)->(EOF()) .AND. (cAliasCor)->PRCBASE > 0
      nPrBase:=(cAliasCor)->PRCBASE
   ENDIF
   (cAliasCor)->(DbCloseArea())
ENDIF

Return(nPrBase)

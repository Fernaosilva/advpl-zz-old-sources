#INCLUDE "PROTHEUS.CH"
#include "rwmake.ch"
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
Private aRotina   := {	{ "Pesquisar"   ,"AxPesqui",0,1},;
{ "Visualizar"  ,"AxVisual",0,2},;
{ "Incluir"     ,"AxInclui",0,3},;
{ "Alterar"     ,"AxAltera",0,4},;
{ "Excluir"     ,"AxDeleta",0,5},;
{ "Filtr/Desfiltr" ,"T_C_Filtr9()" 	,0,6},;
{ "Legenda"     ,"T_C_Legend9()" 	,0,7} }

Private aCor:= {{"LEY->LEY_DATADE > dDataBase .or. LEY->LEY_DATAAT < dDataBase","BR_VERMELHO"},;
{"LEY->LEY_DATADE <= dDataBase .and. LEY->LEY_DATAAT >= dDataBase","BR_VERDE"}}

Private _cFiltro := 'LEY->LEY_DATADE <= dDataBase .and. LEY->LEY_DATAAT >= dDataBase'
Private _bFiltraBrw
Private _aIndex := {}
Private _lFiltrado := .F.
CHKTEMPLATE("DCLFIS")

dbselectarea("LEY")
mBrowse(,,,,"LEY",,,,,,aCor,,,,,.f.)

Return()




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

IF _lFiltrado
	// SE FILTRADO FINALIZA FILTRO
	_lFiltrado := .F.
    _cFiltro := 'LEY->LEY_DATADE <= dDataBase .and. LEY->LEY_DATAAT >= dDataBase'
    _lFiltrado := .F.
    EndFilBrw("LEY",_aIndex)
else
	// SE NAO FILTRADO INICIALIZA FILTRO
	_lFiltrado := .T.
    _bFiltraBrw := {|| FilBrowse("LEY",@_aIndex,@_cFiltro) }
    Eval(_bFiltraBrw)
endIf
//_oObj := GetObjBrow()
//_oObj:Default()
//_oObj:Refresh()



Return

                                                        
Template Function cFA009PBASE(cFil,cUf,cGrupo,cCod,dData)

Local nPrBase:=0
Local cAliasCor := GetNextAlias()

cSql003:= " SELECT LEY_PRBASE "
cSql003+= " FROM "+ RetSqlName("LEY") + " LEY "
cSql003+= " WHERE LEY.LEY_FILIAL = '"+cFil+"' "
cSql003+= "   AND LEY.LEY_PROD   = '   '  "
cSql003+= "   AND LEY.LEY_COD    = '"+cCod+"' "
cSql003+= "   AND LEY.LEY_UF     = '"+cUf+"' "
cSql003+= "   AND '"+DTOS(dData)+"'  BETWEEN  LEY.LEY_DATADE  AND   LEY.LEY_DATAAT  "
cSql003+= "   AND LEY.D_E_L_E_T_ = ' ' "
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
(cAliasCor)->(dBGotop())
IF !(cAliasCor)->(EOF()) .AND. (cAliasCor)->LEY_PRBASE > 0
	nPrBase:=(cAliasCor)->LEY_PRBASE
   (cAliasCor)->(DbCLoseArea())
ELSE
   (cAliasCor)->(DbCLoseArea())
   cSql003:= " SELECT LEY_PRBASE "
   cSql003+= " FROM "+ RetSqlName("LEY") + " LEY "
   cSql003+= " WHERE LEY.LEY_FILIAL = '"+cFil+"' "
   cSql003+= "  AND LEY.LEY_PROD   = '"+cGrupo+"' "
   cSql003+= "  AND LEY.LEY_COD    = '         ' "
   cSql003+= "  AND LEY.LEY_UF     = '"+cUf+"' "
   cSql003+= "  AND '"+DTOS(dData)+"'  BETWEEN  LEY.LEY_DATADE  AND   LEY.LEY_DATAAT  "
   cSql003+= "  AND LEY.D_E_L_E_T_ = ' ' "
   dbUseArea( .T., "TOPCONN", TcGenQry( ,, cSql003 ), cAliasCor,.T.,.T.)
   (cAliasCor)->(dBGotop())
   IF !(cAliasCor)->(EOF()) .AND. (cAliasCor)->LEY_PRBASE > 0
      nPrBase:=(cAliasCor)->LEY_PRBASE
   ENDIF
   (cAliasCor)->(DbCLoseArea())
ENDIF   

Return(nPrBase)






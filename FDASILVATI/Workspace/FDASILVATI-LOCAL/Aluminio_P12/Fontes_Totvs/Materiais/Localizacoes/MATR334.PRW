#Include "Protheus.ch"
#Include "MATR334.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MATR334  บ Autor ณ Marco A. Gonzalez  บFecha ณ   06/05/16  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Listado de Facturas de Compra NF/NDP/NCP + Impuesto (COL)  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATR334                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ PROGRAMADORณ DATA   ณ BOPS ณ  MOTIVO DA ALTERACAO                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณJonathan Glzณ02/08/16ณTVSZWIณSe realiza ajuste funcion MATR334SX1 para ณฑฑ
ฑฑณ            ณ        ณ      ณque cree 6 preguntas en total.            ณฑฑ
ฑฑณ            ณ        ณ      ณCuando se selecciona una moneda diferente ณฑฑ
ฑฑณ            ณ        ณ      ณa la local se realiza la conversion de losณฑฑ
ฑฑณ            ณ        ณ      ณdocuemntos de acuerdo la tasa de cambio.  ณฑฑ
ฑฑณJonathan Glzณ24/08/16ณTVSZWIณSe agrega un autosize a las columnas, y seณฑฑ
ฑฑณ            ณ        ณ      ณsoluciona problema con los totales que se ณฑฑ
ฑฑณ            ณ        ณ      ณrepetian al final.                        ณฑฑ
ฑฑศออออออออออออฯออออออออฯออออออฯออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function MATR334()

	Local oReport
	Private cPerg := "MATR334"

	If TRepInUse()

		MATR334SX1(cPerg)
		Pergunte(cPerg,.F.)

		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บ Autor ณ Marco A. Gonzalez  บFecha ณ  06/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Definicion del Informe (COL)                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATR334                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function ReportDef()

	Local oReport
	Local oSection1
	Local oSection2
	local cPicture := "999,999,999,999,999,999.99"

	oReport := TReport():New("LISFATCOM",STR0002,cPerg,{|oReport| MATR334Rep(oReport)},STR0003) //"LISTADO FACTURA COMPRAS" - "Informe de Facturas de Venta"
		oReport:nFontBody := 5
		oReport:SetLandscape(.T.)

	// Secao 1
	oSection1 := TRSection():New(oReport,STR0004,,,,,,,,,,,,,,,,,,,) //"Listado de Facturas NF-NDP-NCP"
		oSection1:SetTotalInLine(.T.)
		oSection1:lHeaderVisible := .F.
		oSection1:SetHeaderPage(.F.)
		oSection1:SetHeaderBreak(.F.)

		TRCell():New(oSection1, "FILIAL"	, "", ALLTRIM(STR0005) , 			, 10                       , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Sucursal"
		TRCell():New(oSection1, "EMISSAO"	, "", ALLTRIM(STR0006) , 			, 8                        , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Emisi๓n"
		TRCell():New(oSection1, "PROVEEDOR" , "", ALLTRIM(STR0007) , 			, 12                       , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Proveedor "
		TRCell():New(oSection1, "LOJA"		, "", ALLTRIM(STR0008) , 			, 6                        , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Tienda"
		TRCell():New(oSection1, "NOME"		, "", ALLTRIM(STR0009) , 			, 20                       , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Nombre "
		TRCell():New(oSection1, "ESPECIE"	, "", ALLTRIM(STR0010) , 			, 7                        , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Especie "
		TRCell():New(oSection1, "SERIE"		, "", ALLTRIM(STR0011) , 			, 5                        , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Serie "
		TRCell():New(oSection1, "DOC"		, "", ALLTRIM(STR0012) , 			, TamSx3("F1_DOC")[1]      , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Doc "
		TRCell():New(oSection1, "TXMOEDA"   , "", ALLTRIM(STR0025) , cPicture , TamSx3("F1_TXMOEDA")[1]    , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Tasa "
		TRCell():New(oSection1, "VALBRUT"	, "", ALLTRIM(STR0013) , cPicture , TamSx3("F1_VALBRUT")[1]+10 , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Val. Brut"
		TRCell():New(oSection1, "VALMERC"	, "", ALLTRIM(STR0014) , cPicture , TamSx3("F1_VALMERC")[1]+10 , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Val. Merc"
		TRCell():New(oSection1, "DESCONT"	, "", ALLTRIM(STR0015) , cPicture , TamSx3("F1_DESCONT")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"Descuento "
		TRCell():New(oSection1, "VALIMP1"	, "", ALLTRIM(STR0016) , cPicture , TamSx3("F1_VALIMP1")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"IVA "
		TRCell():New(oSection1, "VALIMP2"	, "", ALLTRIM(STR0017) , cPicture , TamSx3("F1_VALIMP2")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"RV0 "
		TRCell():New(oSection1, "VALIMP3"	, "", ALLTRIM(STR0018) , cPicture , TamSx3("F1_VALIMP3")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"ICA "
		TRCell():New(oSection1, "VALIMP4"	, "", ALLTRIM(STR0019) , cPicture , TamSx3("F1_VALIMP4")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"RF0
		TRCell():New(oSection1, "VALIMP6"	, "", ALLTRIM(STR0020) , cPicture , TamSx3("F1_VALIMP6")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"IP8 "
		TRCell():New(oSection1, "VALIMP9"	, "", ALLTRIM(STR0021) , cPicture , TamSx3("F1_VALIMP9")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.)	//"CREE "

		oSection2 := TRSection():New(oReport,STR0022,,,,,,,,,,,,,,,,,,,) //"Total"
			oSection2:SetTotalInLine(.T.)
			oSection2:lHeaderVisible := .F.
			oSection2:SetHeaderPage(.F.)
			oSection2:SetHeaderBreak(.F.)

			TRCell():New( oSection2 ,"FILIAL"  , "" , "" ,          , 16                         , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Sucursal "
			TRCell():New( oSection2 ,"EMISSAO" , "" , "" ,          , 2                          , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Emision "
			TRCell():New( oSection2 ,"CLIENTE" , "" , "" ,          , 12                         , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Cliente "
			TRCell():New( oSection2 ,"LOJA"    , "" , "" ,          , 6                          , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Tienda "
			TRCell():New( oSection2 ,"NOME"    , "" , "" ,          , 20                         , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Nombre "
			TRCell():New( oSection2 ,"ESPECIE" , "" , "" ,          , 7                          , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Especie "
			TRCell():New( oSection2 ,"SERIE"   , "" , "" ,          , 5                          , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Serie "
			TRCell():New( oSection2 ,"DOC"     , "" , "" ,          , TamSx3("F2_DOC")[1]        , .F. , /*bBlock*/ ,"LEFT"  ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.F. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Doc "
			TRCell():New( oSection2 ,"TXMOEDA" , "" , "" , cPicture , TamSx3("F2_TXMOEDA")[1]    , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Tasa "
			TRCell():New( oSection2 ,"VALBRUT" , "" , "" , cPicture , TamSx3("F2_VALBRUT")[1]+10 , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Val. Brut"
			TRCell():New( oSection2 ,"VALMERC" , "" , "" , cPicture , TamSx3("F2_VALMERC")[1]+10 , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Val. Merc"
			TRCell():New( oSection2 ,"DESCONT" , "" , "" , cPicture , TamSx3("F2_DESCONT")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"Descuento"
			TRCell():New( oSection2 ,"VALIMP1" , "" , "" , cPicture , TamSx3("F2_VALIMP1")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"IVA "
			TRCell():New( oSection2 ,"VALIMP2" , "" , "" , cPicture , TamSx3("F2_VALIMP2")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"RV0 "
			TRCell():New( oSection2 ,"VALIMP3" , "" , "" , cPicture , TamSx3("F2_VALIMP3")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"ICA "
			TRCell():New( oSection2 ,"VALIMP4" , "" , "" , cPicture , TamSx3("F2_VALIMP4")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"RF0 "
			TRCell():New( oSection2 ,"VALIMP6" , "" , "" , cPicture , TamSx3("F2_VALIMP6")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"IP8 "
			TRCell():New( oSection2 ,"VALIMP9" , "" , "" , cPicture , TamSx3("F2_VALIMP9")[1]+5  , .T. , /*bBlock*/ ,"RIGHT" ,.F. ,"LEFT" ,/*lCellBreak*/, 0 ,.T. ,/*nClrBack*/ ,/*nClrFore*/,.F.) //"CREE "

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR334Repบ Autor ณ Marco A. Gonzalez  บFecha ณ  06/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescri…o ณImprime el informe definido por el usuario de acuerdo con   บฑฑ
ฑฑณ          ณlas secciones/celdas creadas en la funcion ReportDef() (COL)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATR334                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MATR334Rep(oReport)
	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local QRYSA3    := GetNextAlias()
	Local lRet      := .F.
	Local nTXMOEDA  := 0
	Local cFil      := ""
	Local cEspecie  := ""
	Local aTotEsp   := {0,0,0,0,0,0,0,0,0}
	Local aTotFil   := {0,0,0,0,0,0,0,0,0}
	Local aTotGrl   := {0,0,0,0,0,0,0,0,0}
	Local lConvert
	Local aAreaSM2
	Local cFchIni
	Local cFchFin
	Local cFilIni
	Local cFilFin
	Local nMoneda
	Local nOtraMo

	Pergunte(cPerg,.F.)
		cFchIni := Dtos(mv_par01)
		cFchFin := Dtos(mv_par02)
		cFilIni := mv_par03
		cFilFin := mv_par04
		nMoneda := mv_par05
		nOtraMo := mv_par06

	#IFDEF TOP
		oSection1:BeginQuery()
			BeginSql alias QRYSA3
				SELECT F1_FILIAL FILIAL, F1_EMISSAO EMISSAO,F1_MOEDA MOEDA,F1_TXMOEDA TXMOEDA,F1_FORNECE PROVEEDOR,F1_LOJA LOJA,A2_NOME NOME,F1_ESPECIE ESPECIE,F1_SERIE SERIE,F1_DOC DOC,F1_VALBRUT VALBRUT,F1_VALMERC VALMERC,F1_DESCONT DESCONT,F1_VALIMP1 VALIMP1,F1_VALIMP2 VALIMP2,F1_VALIMP3 VALIMP3,F1_VALIMP4 VALIMP4,F1_VALIMP6 VALIMP6,F1_VALIMP9 VALIMP9
				FROM (
				SELECT F1_FILIAL, F1_EMISSAO,F1_MOEDA,F1_TXMOEDA,F1_FORNECE,F1_LOJA,A2_NOME,F1_ESPECIE,F1_SERIE,F1_DOC,F1_VALBRUT,F1_VALMERC,F1_DESCONT,F1_VALIMP1,F1_VALIMP2,F1_VALIMP3,F1_VALIMP4,F1_VALIMP6,F1_VALIMP9
				FROM %table:SF1% SF1
				LEFT OUTER JOIN %table:SA2% SA2
				ON  SA2.A2_COD = F1_FORNECE AND SA2.A2_LOJA = F1_LOJA AND SA2.%notDel%
				WHERE F1_TIPODOC = '10'
				AND F1_EMISSAO BETWEEN %exp:cFchIni% AND %exp:cFchFin%
				AND F1_FILIAL BETWEEN %exp:cFilIni% AND %exp:cFilFin%
				AND SF1.%notDel%
				) TAB
				UNION

				SELECT F1_FILIAL FILIAL, F1_EMISSAO EMISSAO,F1_MOEDA MOEDA,F1_TXMOEDA TXMOEDA,F1_FORNECE PROVEEDOR,F1_LOJA LOJA,A2_NOME NOME,F1_ESPECIE ESPECIE,F1_SERIE SERIE,F1_DOC DOC,F1_VALBRUT VALBRUT,F1_VALMERC VALMERC,F1_DESCONT DESCONT,F1_VALIMP1 VALIMP1,F1_VALIMP2 VALIMP2,F1_VALIMP3 VALIMP3,F1_VALIMP4 VALIMP4,F1_VALIMP6 VALIMP6,F1_VALIMP9 VALIMP9
				FROM (
				SELECT F1_FILIAL, F1_EMISSAO,F1_MOEDA,F1_TXMOEDA,F1_FORNECE,F1_LOJA,A2_NOME,F1_ESPECIE,F1_SERIE,F1_DOC,F1_VALBRUT,F1_VALMERC,F1_DESCONT,F1_VALIMP1,F1_VALIMP2,F1_VALIMP3,F1_VALIMP4,F1_VALIMP6,F1_VALIMP9
				FROM %table:SF1% SF1
				LEFT OUTER JOIN %table:SA2% SA2
				ON  SA2.A2_COD = F1_FORNECE AND SA2.A2_LOJA = F1_LOJA AND SA2.%notDel%
				WHERE F1_ESPECIE = 'NDP'
				AND F1_EMISSAO BETWEEN %exp:cFchIni% AND %exp:cFchFin%
				AND F1_FILIAL BETWEEN %exp:cFilIni% AND %exp:cFilFin%
				AND SF1.%notDel%
				) TAB
				UNION

				SELECT F2_FILIAL FILIAL, F2_EMISSAO EMISSAO,F2_MOEDA MOEDA,F2_TXMOEDA TXMOEDA,F2_CLIENTE PROVEEDOR,F2_LOJA LOJA,A2_NOME NOME,F2_ESPECIE ESPECIE,F2_SERIE SERIE,F2_DOC DOC,F2_VALBRUT VALBRUT,F2_VALMERC VALMERC,F2_DESCONT DESCONT,F2_VALIMP1 VALIMP1,F2_VALIMP2 VALIMP2,F2_VALIMP3 VALIMP3,F2_VALIMP4 VALIMP4,F2_VALIMP6 VALIMP6,F2_VALIMP9 VALIMP9
				FROM (
				SELECT F2_FILIAL, F2_EMISSAO,F2_MOEDA,F2_TXMOEDA,F2_CLIENTE,F2_LOJA,A2_NOME,F2_ESPECIE,F2_SERIE,F2_DOC,F2_VALBRUT,F2_VALMERC,F2_DESCONT,F2_VALIMP1,F2_VALIMP2,F2_VALIMP3,F2_VALIMP4,F2_VALIMP6,F2_VALIMP9
				FROM %table:SF2% SF2
				LEFT OUTER JOIN %table:SA2% SA2
				ON  SA2.A2_COD = F2_CLIENTE AND SA2.A2_LOJA = F2_LOJA AND SA2.%notDel%
				WHERE F2_ESPECIE = 'NCP'
				AND F2_EMISSAO BETWEEN %exp:cFchIni% AND %exp:cFchFin%
				AND F2_FILIAL BETWEEN %exp:cFilIni% AND %exp:cFilFin%
				AND SF2.%notDel%
				) TAB
				ORDER BY FILIAL, ESPECIE,EMISSAO,SERIE,DOC
			EndSql
		oSection1:EndQuery()

		//Inicio da impressao do fluxo do relatorio
		DbSelectArea(QRYSA3)
		(QRYSA3)->(dbGoTop())
		While !oReport:Cancel() .And. !(QRYSA3)->(Eof())

			cfil := (QRYSA3)->FILIAL
			While !oReport:Cancel() .And. !(QRYSA3)->(Eof()) .And. cfil == (QRYSA3)->FILIAL

				cEspecie := (QRYSA3)->ESPECIE
				While !oReport:Cancel() .And. !(QRYSA3)->(Eof()) .And. cfil == (QRYSA3)->FILIAL .And. cEspecie == (QRYSA3)->ESPECIE
					//solo imprime documentos en la moneda seleccionada
					if nOtraMo == 2 .AND. (QRYSA3)->MOEDA <> nMoneda
						(QRYSA3)->(dbSkip())
						lRet := .T.
						lConvert := .F.
					elseif nOtraMo == 2 .AND. (QRYSA3)->MOEDA == nMoneda
						lRet := .F.
						lConvert := .F.
					//Cuando cuando el documento es igual a la moneda seleccionada no se realiza conversion.
					elseif nOtraMo == 1  .AND.  (QRYSA3)->MOEDA == nMoneda
						lRet := .F.
						lConvert := .F.
					elseif nOtraMo == 1  .AND. (ALLTRIM(STR((QRYSA3)->MOEDA)) $ '|1|2|3|4|5|' .AND. (QRYSA3)->MOEDA <> nMoneda)
						if nMoneda == 1
							if !EMPTY((QRYSA3)->TXMOEDA)
								nTXMOEDA := (QRYSA3)->TXMOEDA
							else
								aAreaSM2= GetArea()
									DbSelectArea("SM2")
									SM2->(DbSetOrder(1))
									If SM2->(DbSeek((QRYSA3)->EMISSAO))
										nTXMOEDA := &("M2_MOEDA" + ALLTRIM( STR( (QRYSA3)->MOEDA ) ) )
									EndIf
								RestArea(aAreaSM2)
							endif
						else
							aAreaSM2= GetArea()
								DbSelectArea("SM2")
								SM2->(DbSetOrder(1))
								If SM2->(DbSeek((QRYSA3)->EMISSAO))
									nTXMOEDA := &("M2_MOEDA" + ALLTRIM( STR( nMoneda ) ) )
								EndIf
							RestArea(aAreaSM2)
						endif
						lConvert := .T.
					endif

					if lConvert
						oSection1:Init()
							oSection1:Cell("TXMOEDA"):SetValue( nTXMOEDA )
							oSection1:Cell("VALBRUT"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALBRUT / nTXMOEDA , (QRYSA3)->VALBRUT * nTXMOEDA ) )
							oSection1:Cell("VALMERC"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALMERC / nTXMOEDA , (QRYSA3)->VALMERC * nTXMOEDA ) )
							oSection1:Cell("DESCONT"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->DESCONT / nTXMOEDA , (QRYSA3)->DESCONT * nTXMOEDA ) )
							oSection1:Cell("VALIMP1"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP1 / nTXMOEDA , (QRYSA3)->VALIMP1 * nTXMOEDA ) )
							oSection1:Cell("VALIMP2"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP2 / nTXMOEDA , (QRYSA3)->VALIMP2 * nTXMOEDA ) )
							oSection1:Cell("VALIMP3"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP3 / nTXMOEDA , (QRYSA3)->VALIMP3 * nTXMOEDA ) )
							oSection1:Cell("VALIMP4"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP4 / nTXMOEDA , (QRYSA3)->VALIMP4 * nTXMOEDA ) )
							oSection1:Cell("VALIMP6"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP6 / nTXMOEDA , (QRYSA3)->VALIMP6 * nTXMOEDA ) )
							oSection1:Cell("VALIMP9"):SetValue( IIF( nMoneda <> 1 , (QRYSA3)->VALIMP9 / nTXMOEDA , (QRYSA3)->VALIMP9 * nTXMOEDA ) )
						oSection1:PrintLine()
						(QRYSA3)->(dbSkip())
					else
						if !lRet
							oSection1:Init()
								oSection1:Cell("TXMOEDA"):SetValue( (QRYSA3)->TXMOEDA )
								oSection1:Cell("VALBRUT"):SetValue( (QRYSA3)->VALBRUT )
								oSection1:Cell("VALMERC"):SetValue( (QRYSA3)->VALMERC )
								oSection1:Cell("DESCONT"):SetValue( (QRYSA3)->DESCONT )
								oSection1:Cell("VALIMP1"):SetValue( (QRYSA3)->VALIMP1 )
								oSection1:Cell("VALIMP2"):SetValue( (QRYSA3)->VALIMP2 )
								oSection1:Cell("VALIMP3"):SetValue( (QRYSA3)->VALIMP3 )
								oSection1:Cell("VALIMP4"):SetValue( (QRYSA3)->VALIMP4 )
								oSection1:Cell("VALIMP6"):SetValue( (QRYSA3)->VALIMP6 )
								oSection1:Cell("VALIMP9"):SetValue( (QRYSA3)->VALIMP9 )
							oSection1:PrintLine()
							(QRYSA3)->(dbSkip())
						endif
					endif

					if !lRet .OR. lConvert
						aTotEsp[1] += oSection1:Cell("VALBRUT"):GetValue()
						aTotEsp[2] += oSection1:Cell("VALMERC"):GetValue()
						aTotEsp[3] += oSection1:Cell("DESCONT"):GetValue()
						aTotEsp[4] += oSection1:Cell("VALIMP1"):GetValue()
						aTotEsp[5] += oSection1:Cell("VALIMP2"):GetValue()
						aTotEsp[6] += oSection1:Cell("VALIMP3"):GetValue()
						aTotEsp[7] += oSection1:Cell("VALIMP4"):GetValue()
						aTotEsp[8] += oSection1:Cell("VALIMP6"):GetValue()
						aTotEsp[9] += oSection1:Cell("VALIMP9"):GetValue()
					endif

				EndDo

				aTotFil[1] += aTotEsp[1]
				aTotFil[2] += aTotEsp[2]
				aTotFil[3] += aTotEsp[3]
				aTotFil[4] += aTotEsp[4]
				aTotFil[5] += aTotEsp[5]
				aTotFil[6] += aTotEsp[6]
				aTotFil[7] += aTotEsp[7]
				aTotFil[8] += aTotEsp[8]
				aTotFil[9] += aTotEsp[9]

				oSection2:Init()
					oSection2:Cell("FILIAL" ):SetValue( UPPER(STR0023) )
					oSection2:Cell("VALBRUT"):SetValue( aTotEsp[1] )
					oSection2:Cell("VALMERC"):SetValue( aTotEsp[2] )
					oSection2:Cell("DESCONT"):SetValue( aTotEsp[3] )
					oSection2:Cell("VALIMP1"):SetValue( aTotEsp[4] )
					oSection2:Cell("VALIMP2"):SetValue( aTotEsp[5] )
					oSection2:Cell("VALIMP3"):SetValue( aTotEsp[6] )
					oSection2:Cell("VALIMP4"):SetValue( aTotEsp[7] )
					oSection2:Cell("VALIMP6"):SetValue( aTotEsp[8] )
					oSection2:Cell("VALIMP9"):SetValue( aTotEsp[9] )
				oSection2:PrintLine()
				oSection2:Finish()
				oReport:SkipLine(1)

				aTotEsp   := {0,0,0,0,0,0,0,0,0}

			EndDo

			aTotGrl[1] += aTotFil[1]
			aTotGrl[2] += aTotFil[2]
			aTotGrl[3] += aTotFil[3]
			aTotGrl[4] += aTotFil[4]
			aTotGrl[5] += aTotFil[5]
			aTotGrl[6] += aTotFil[6]
			aTotGrl[7] += aTotFil[7]
			aTotGrl[8] += aTotFil[8]
			aTotGrl[9] += aTotFil[9]

			oSection2:Init()
				oSection2:Cell("FILIAL" ):SetValue( UPPER(STR0024) )
				oSection2:Cell("VALBRUT"):SetValue( aTotFil[1] )
				oSection2:Cell("VALMERC"):SetValue( aTotFil[2] )
				oSection2:Cell("DESCONT"):SetValue( aTotFil[3] )
				oSection2:Cell("VALIMP1"):SetValue( aTotFil[4] )
				oSection2:Cell("VALIMP2"):SetValue( aTotFil[5] )
				oSection2:Cell("VALIMP3"):SetValue( aTotFil[6] )
				oSection2:Cell("VALIMP4"):SetValue( aTotFil[7] )
				oSection2:Cell("VALIMP6"):SetValue( aTotFil[8] )
				oSection2:Cell("VALIMP9"):SetValue( aTotFil[9] )
			oSection2:PrintLine()
			oSection2:Finish()
			oReport:SkipLine(1)

			aTotFil   := {0,0,0,0,0,0,0,0,0}

		EndDo

		oSection2:Init()
			oSection2:Cell("FILIAL" ):SetValue( UPPER( STR0022 + " " + STR0026 ) )
			oSection2:Cell("VALBRUT"):SetValue( aTotGrl[1] )
			oSection2:Cell("VALMERC"):SetValue( aTotGrl[2] )
			oSection2:Cell("DESCONT"):SetValue( aTotGrl[3] )
			oSection2:Cell("VALIMP1"):SetValue( aTotGrl[4] )
			oSection2:Cell("VALIMP2"):SetValue( aTotGrl[5] )
			oSection2:Cell("VALIMP3"):SetValue( aTotGrl[6] )
			oSection2:Cell("VALIMP4"):SetValue( aTotGrl[7] )
			oSection2:Cell("VALIMP6"):SetValue( aTotGrl[8] )
			oSection2:Cell("VALIMP9"):SetValue( aTotGrl[9] )
		oSection2:PrintLine()
		oSection2:Finish()

		aTotGrl   := {0,0,0,0,0,0,0,0,0}

		oSection1:Finish()
		(QRYSA3)->(dbCloseArea())
	#ENDIF
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATR334SX1บ Autor ณ Marco A. Gonzalez  บFecha ณ  06/05/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica si existe el grupo de preguntas utilizadas. (COL) บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MATR334                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function MATR334SX1(cPerg)
	Local aArea   := GetArea()
	Local aRegs   := {}
	Local aHlpSpa := {}
	Local aHlpEng := {}
	Local aHlpPor := {}

	//Agrega HELP
		aHlpSpa := {"Informe la Fecha Inicial a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
		aHlpEng := {"Informe la Fecha Inicial a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
		aHlpPor := {"Informe la Fecha Inicial a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
	PutHelp("P.MATR33401.",aHlpPor,aHlpEng,aHlpSpa,.T.)
		aHlpSpa := {"Informe la Fecha Final a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
		aHlpEng := {"Informe la Fecha Final a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
		aHlpPor := {"Informe la Fecha Final a ser tomada ", " para filtrar los documentos que desea", " Imprimir."}
	PutHelp("P.MATR33402.",aHlpPor,aHlpEng,aHlpSpa,.T.)
		aHlpSpa := {"Selecciona la moneda de los documentos"," que desea imprimir"}
		aHlpEng := {"Selecciona la moneda de los documentos"," que desea imprimir"}
		aHlpPor := {"Selecciona la moneda de los documentos"," que desea imprimir"}
	PutHelp("P.MATR33405.",aHlpPor,aHlpEng,aHlpSpa,.T.)
		aHlpSpa := {"Elija la opcion deseada, esta pregunta", " solo se tomara en cuenta cuando se ", "selecciona una moneda diferenta a la", " moneda local(Moneda <> 1)."}
		aHlpEng := {"Elija la opcion deseada, esta pregunta", " solo se tomara en cuenta cuando se ", "selecciona una moneda diferenta a la", " moneda local(Moneda <> 1)."}
		aHlpPor := {"Elija la opcion deseada, esta pregunta", " solo se tomara en cuenta cuando se ", "selecciona una moneda diferenta a la", " moneda local(Moneda <> 1)."}
	PutHelp("P.MATR33406.",aHlpPor,aHlpEng,aHlpSpa,.T.)

	//Ajusta preguntas.
		Aadd( aRegs,{ PADR(cPerg,10) , "01" , "Data De?"       , "ฟDe Fecha?"      , "From Date?"        , "MV_CH1" , "D" , 8  , 0 , 0 , "G" , "" , "MV_PAR01" , ""          , ""          , ""           , "" , "" , ""             , ""            , ""             , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , ""    , "" , "S" , {} , {} , {} , ".MATR33401." } )
		Aadd( aRegs,{ PADR(cPerg,10) , "02" , "Data Ate?"      , "ฟA Fecha?"       , "To Date?"          , "MV_CH2" , "D" , 8  , 0 , 0 , "G" , "" , "MV_PAR02" , ""          , ""          , ""           , "" , "" , ""             , ""            , ""             , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , ""    , "" , "S" , {} , {} , {} , ".MATR33402." } )
		Aadd( aRegs,{ PADR(cPerg,10) , "03" , "Filial De?"     , "ฟDe Sucursal?"   , "From Branch?"      , "MV_CH3" , "C" , 8  , 0 , 0 , "G" , "" , "MV_PAR03" , ""          , ""          , ""           , "" , "" , ""             , ""            , ""             , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "SM0" , "" , "S" , {} , {} , {} , ".RHFILDE."   } )
		Aadd( aRegs,{ PADR(cPerg,10) , "04" , "Filial Ate?"    , "ฟA Sucursal?"    , "To Branch?"        , "MV_CH4" , "C" , 8  , 0 , 0 , "G" , "" , "MV_PAR04" , ""          , ""          , ""           , "" , "" , ""             , ""            , ""             , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "SM0" , "" , "S" , {} , {} , {} , ".RHFILAT."   } )
		Aadd( aRegs,{ PADR(cPerg,10) , "05" , "Qual a Moeda?"  , "ฟQue Moneda?"    , "Which Currency?"   , "MV_CH5" , "N" , 1  , 0 , 1 , "C" , "" , "MV_PAR05" , "1a Moeda"  , "1ช Moneda" , "Currency 1" , "" , "" , "2a Moeda"     , "2ช Moneda"   , "Currency 2"   , "" , "" , "3a Moeda" , "3ช Moneda" , "Currency 3" , "" , "" , "4a Moeda" , "4ช Moneda" , "Currency 4" , "" , "" , "5a Moeda" , "5ช Moneda" , "Currency 5" , "" , ""    , "" , "S" , {} , {} , {} , ".MATR33405." } )
		Aadd( aRegs,{ PADR(cPerg,10) , "06" , "Outras Moedas?" , "ฟOtras Monedas?" , "Other Currencies?" , "MV_CH6" , "N" , 1  , 0 , 1 , "C" , "" , "MV_PAR06" , "Converter" , "Convertir" , "Convert"    , "" , "" , "Nao Imprimir" , "No Imprimir" , "Do Not Print" , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , "" , ""         , ""          , ""           , "" , ""    , "" , "S" , {} , {} , {} , ".MATR33406." } )
		ValidPerg( aRegs , cPerg , .T. )

 	RestArea(aArea)
Return

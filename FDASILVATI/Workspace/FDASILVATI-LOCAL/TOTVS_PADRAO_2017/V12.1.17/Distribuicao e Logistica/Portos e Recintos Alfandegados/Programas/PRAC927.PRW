#INCLUDE "TOTVS.CH"
#INCLUDE "PRCONST.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "PRAC927.CH"

#define INFO_ZOOM_OBJETO 2

/*/{Protheus.doc} PRAC927
@author   Aline Briesemeister Xavier
@version  P12
@since    23/07/2012
@obs      2.2.14 - Consulta por Sequencial
/*/
Function PRAC927()
	Local cValorPadrao :=''
	Local aCoors       := FWGetDialogSize(oMainWnd)
	Local oBrowse      := nil
	Local aFilParser   := {}
	Local oLayer       := nil
	Local oDlg         := nil
	Local oPanel       := nil
	Public aFields      := {}
	Public cAliasTb     := SGetNAlias()
	Private nColSize    := 0
	Private aStructDesc := nil
	Private aStruct	    := nil
	Private cChave     :=' '
	Private cIndice    :=' '
	Private cDe        :=' '
	Private cAte       :=' '
	Private cConsultaEsp  := C927PARAM('CONSULTA_RF_ESPECIFICO')
	Private CtipPesquisa := Strim(SGetParam('PADRAO_PESQUISA_2_14'))

	DEFINE MSDIALOG oDlg PIXEL FROM aCoors[1], aCoors[2] TO aCoors[3], aCoors[4]

	oLayer := FWLayer():new()
	oLayer:init(oDlg,.T.)
	oLayer:addColumn('Col01',100,.F.)
	oLayer:addWindow('Col01','C1_Win01',STR0001,100,.T.,.F.,,,)

	oPanel  := oLayer:getWinPanel('Col01','C1_Win01')
		
	cValorPadrao:=Str(YEAR(DATE()))
	if (CtipPesquisa == '0' )
		Aadd(aFields, {"P1"  , STR0002 , "C" , 30    , nil  , nil, nil, "C927ZOOM_1(o)"   , {|xConteud, o| C927VALIDA(xConteud, o) } ,"tab_acesso"})
		Aadd(aFields, {"P2" , STR0006 , "C" , 50    , nil  ,"@E 9999999999", nil, nil   , nil       , "1         "})
		Aadd(aFields, {"P3"  , STR0004 , "C" , 50    , nil  ,"@E 9999999999", nil, nil   , nil       , "9999999999"})
	else
		         //Campo, Descricao, Tipo, Tamanho  , Alias, Mascara  , Nil, Zoom            , Validacao , ValorPadrao 					  
		Aadd(aFields, {"P1"  , 'Chave de', "C" , 30   , nil  , "@E 999999999999999.99" , nil, nil, nil ,Alltrim(cValorPadrao+"00000000000.00")})
		Aadd(aFields, {"P2"  , 'até'     , "C" , 30   , nil  , "@E 999999999999999.99" , nil, nil, nil ,Alltrim(cValorPadrao+"99999999999.99")})
		Aadd(aFields, {"P3"  , 'Chave de', "C" , 30   , nil  , "@E 999999999999.99"    , nil, nil, nil ,Alltrim(cValorPadrao+"00000000.00")})
		Aadd(aFields, {"P4"  , 'até'     , "C" , 30   , nil  , "@E 999999999999.99"    , nil, nil, nil ,Alltrim(cValorPadrao+"99999999.99")})
		Aadd(aFields, {"P5"  , 'Chave de', "C" , 30   , nil  , "@E 999999999999.99"    , nil, nil, nil ,Alltrim(cValorPadrao+"00000000.00")})
		Aadd(aFields, {"P6"  , 'até'     , "C" , 30   , nil  , "@E 999999999999.99"    , nil, nil, nil ,Alltrim(cValorPadrao+"99999999.99")})
		Aadd(aFields, {"P7"  , 'Chave de', "C" , 30   , nil  , "@E 9999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"000000000.00")})
		Aadd(aFields, {"P8"  , 'até'     , "C" , 30   , nil  , "@E 9999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"999999999.99")})
		if (cConsultaEsp <> '1') // Padrão
		   Aadd(aFields, {"P9"  , 'Chave de', "C" , 30   , nil  , "@E 999999999999999999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"00000000000000000000000.00")})
		   Aadd(aFields, {"P10" , 'até'     , "C" , 30   , nil  , "@E 999999999999999999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"99999999999999999999999.99")})
		else // específico Rocha
		   Aadd(aFields, {"P9"  , 'Chave de', "C" , 30   , nil  , "@E 99999999999999999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"00000000000000000000000.00")})
		   Aadd(aFields, {"P10" , 'até'     , "C" , 30   , nil  , "@E 99999999999999999999999999.99"   , nil, nil, nil ,Alltrim(cValorPadrao+"99999999999999999999999.99")})		
		endif
		Aadd(aFields, {"P11" , 'Chave de', "C" , 30   , nil  , "@E 9999999999999-9"   , nil, nil, nil ,Alltrim(cValorPadrao+"000000000-0")})
		Aadd(aFields, {"P12" , 'até'     , "C" , 30   , nil  , "@E 9999999999999-9"   , nil, nil, nil ,Alltrim(cValorPadrao+"999999999-9")})
		Aadd(aFields, {"P13" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P14" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		
		Aadd(aFields, {"P15" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P16" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P17" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P18" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P19" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P20" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P21" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P22" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P23" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P24" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P25" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P26" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P27" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P28" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P29" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P30" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
		Aadd(aFields, {"P31" , STR0007   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'000000.00')})
		Aadd(aFields, {"P32" , STR0004   , "C" , 50   , nil  ,"@E 9999999999.99", nil, nil   , nil       , alltrim(cValorPadrao+'999999.99')})
	endif

	aStructDesc := C927CTMP(@aStruct)
		
	oBrowse := SCBROWSE(oPanel, cAliasTb, aFields)
	if (CtipPesquisa == '0' )
		aFilParser := {}
		SAddFilPar("P1","==","%P1%",@aFilParser)
		SAddFilPar("P2","==","%P2%",@aFilParser)
		SAddFilPar("P3","==","%P3%",@aFilParser)
		oBrowse:AddFilter(STR0002, "P1=='%P1%'.AND. P2=='%P2%' .AND. P3=='%P3%'", .T., .T.,nil,.T., aFilParser)
	else
		aFilParser := {}
		SAddFilPar("P1","==","%P1%",@aFilParser)
		SAddFilPar("P2","==","%P2%",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)				
		
		oBrowse:AddFilter('tab_usuarios', "P1=='%P1%'.AND. P2=='%P2%' .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'0')
        		
		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","%P3%",@aFilParser)
		SAddFilPar("P4","==","%P4%",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_lote', "P1==NULL .AND. P2==NULL  .AND. P3=='%P3%' .AND. P4=='%P4%'.AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'1')
		
		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","%P5%",@aFilParser)
		SAddFilPar("P6","==","%P6%",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		
		oBrowse:AddFilter('rel_lote', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5=='%P5%' .AND. P6=='%P6%' .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'2')
        
		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","%P7%",@aFilParser)
		SAddFilPar("P8","==","%P8%",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_cesv', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7=='%P7%' .AND. P8=='%P8%' .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'3')
		
		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","%P9%",@aFilParser)
		SAddFilPar("P10","==","%P10%",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_doc_entrada', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9=='%P9%' .AND. P10=='%P10%' .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'4')
		
		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","%P11%",@aFilParser)
		SAddFilPar("P12","==","%P12%",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_doc_saida', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11=='%P11%' .AND. P12=='%P12%' .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'5')

		aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","%P13%",@aFilParser)
		SAddFilPar("P14","==","%P14%",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_acesso', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13=='%P13%' .AND. P14=='%P14%' .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'6')
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","%P15%",@aFilParser)
		SAddFilPar("P16","==","%P16%",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_os', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15=='%P15%' .AND. P16=='%P16%' .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'7')		
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","%P17%",@aFilParser)
		SAddFilPar("P18","==","%P18%",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_registro_manifesto', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17=='%P17%' .AND. P18=='%P18%' .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'8')				
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","%P19%",@aFilParser)
		SAddFilPar("P20","==","%P20%",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_hist_benef_lote', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19=='%P19%' .AND. P20=='%P20%' .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'9')						
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","%P21%",@aFilParser)
		SAddFilPar("P22","==","%P22%",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_apreensao', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21=='%P21%' .AND. P22=='%P22%' .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'10')								
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","%P23%",@aFilParser)
		SAddFilPar("P24","==","%P24%",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_lacres', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23=='%P23%' .AND. P24=='%P24%' .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'11')										
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","%P25%",@aFilParser)
		SAddFilPar("P26","==","%P26%",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_os_item', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25=='%P25%' .AND. P26=='%P26%' .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'12')												
		
       aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","%P27%",@aFilParser)
		SAddFilPar("P28","==","%P28%",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_lote_ova_cnt', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27=='%P27%' .AND. P28=='%P28%' .AND. P29==NULL .AND. P30==NULL .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'13')														
		
                aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","%P29%",@aFilParser)
		SAddFilPar("P30","==","%P30%",@aFilParser)				
		SAddFilPar("P31","==","NULL",@aFilParser)
		SAddFilPar("P32","==","NULL",@aFilParser)		
		
		oBrowse:AddFilter('tab_consolidacao', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29=='%P29%' .AND. P30=='%P30%' .AND. P31==NULL .AND. P32==NULL", .F., .F.,nil,.T., aFilParser,'14')																
		
                aFilParser := {}
		SAddFilPar("P1","==","NULL",@aFilParser)
		SAddFilPar("P2","==","NULL",@aFilParser)
		SAddFilPar("P3","==","NULL",@aFilParser)
		SAddFilPar("P4","==","NULL",@aFilParser)
		SAddFilPar("P5","==","NULL",@aFilParser)
		SAddFilPar("P6","==","NULL",@aFilParser)
		SAddFilPar("P7","==","NULL",@aFilParser)
		SAddFilPar("P8","==","NULL",@aFilParser)
		SAddFilPar("P9","==","NULL",@aFilParser)
		SAddFilPar("P10","==","NULL",@aFilParser)
		SAddFilPar("P11","==","NULL",@aFilParser)
		SAddFilPar("P12","==","NULL",@aFilParser)
		SAddFilPar("P13","==","NULL",@aFilParser)
		SAddFilPar("P14","==","NULL",@aFilParser)
		SAddFilPar("P15","==","NULL",@aFilParser)
		SAddFilPar("P16","==","NULL",@aFilParser)
		SAddFilPar("P17","==","NULL",@aFilParser)
		SAddFilPar("P18","==","NULL",@aFilParser)
		SAddFilPar("P19","==","NULL",@aFilParser)
		SAddFilPar("P20","==","NULL",@aFilParser)
		SAddFilPar("P21","==","NULL",@aFilParser)
		SAddFilPar("P22","==","NULL",@aFilParser)
		SAddFilPar("P23","==","NULL",@aFilParser)
		SAddFilPar("P24","==","NULL",@aFilParser)
		SAddFilPar("P25","==","NULL",@aFilParser)
		SAddFilPar("P26","==","NULL",@aFilParser)
		SAddFilPar("P27","==","NULL",@aFilParser)
		SAddFilPar("P28","==","NULL",@aFilParser)		
		SAddFilPar("P29","==","NULL",@aFilParser)
		SAddFilPar("P30","==","NULL",@aFilParser)				
		SAddFilPar("P31","==","%P31%",@aFilParser)
		SAddFilPar("P32","==","%P32%",@aFilParser)		
		
		oBrowse:AddFilter('rel_lote_consolidacao', "P1==NULL .AND. P2==NULL .AND. P3==NULL .AND. P4==NULL .AND. P5==NULL .AND. P6==NULL .AND. P7==NULL .AND. P8==NULL .AND. P9==NULL .AND. P10==NULL .AND. P11==NULL .AND. P12==NULL .AND. P13==NULL .AND. P14==NULL .AND. P15==NULL .AND. P16==NULL .AND. P17==NULL .AND. P18==NULL .AND. P19==NULL .AND. P20==NULL .AND. P21==NULL .AND. P22==NULL .AND. P23==NULL .AND. P24==NULL .AND. P25==NULL .AND. P26==NULL .AND. P27==NULL .AND. P28==NULL .AND. P29==NULL .AND. P30==NULL .AND. P31=='%P31%' .AND. P32=='%P32%'", .F., .F.,nil,.T., aFilParser,'15')																		
		
		
	endif
						
	oBrowse:Activate()
	DES_FIL_BW(oBrowse)//Desabilita edicao filtros
        
	oBrowse:oFWFilter:SetOnStart({||C927ONSTART(oBrowse)})
        
	oBrowse:oFWFilter:SetExecute({||C927FILTER(oBrowse)})

	oBrowse:oFWFilter:FilterBar(nil,.F.,.F.)

	ACTIVATE MSDIALOG oDlg CENTERED

	SDelTb(cAliasTb)
Return

Static Function C927ONSTART(oBrowse)
	local aAreaAnt  := getarea()
	local sMemoProf := ""
	local cUserName := ""
	local nTamanho  := 0
	local nFindProf := 0
	local cFindProf := ""
	local nLinha    := 0
	local aLinhas   := {}
	local lContinua := .T.
	local cValorPadrao:=""
    
	PswOrder(1)
	If PswSeek(RetCodUsr())
		cUserName := PswRet(1)[1][1]
		For nFindProf := 1 To 16
			cFindProf := Alltrim(Str(nFindProf))
			If FindProfDef(cUserName, "PRAC927", "FILTER", cFindProf )
     		   // Carrega memo com o profile do usuario
				sMemoProf := RetProfDef (cUserName, "PRAC927", "FILTER", cFindProf )
     		
     		   // Monta array com as linhas do memo (tem uma pergunta por linha)
				aLinhas = {}
				If MLCount (sMemoProf) > 0
					for nLinha = 1 to 3//MLCount (sMemoProf)
						aadd (aLinhas, alltrim (MemoLine (sMemoProf,, nLinha)) )
					next
                  //A patir deste ponto o array pode ser manipulado para ser alterado o valor
                  //antes de ser incluido os valors novamente no memo.
					if (CtipPesquisa == "0" )
						aLinhas[2]:="D#G#"+"0"+CRLF
						aLinhas[3]:="D#G#"+"9999999999"+CRLF
					else
						aLinhas[2]:="D#G#"+" "+CRLF
						aLinhas[3]:="D#G#"+" "+CRLF
					endif
                         
                  // Remonta memo para gravar no profile - GFEA050B
					sMemoProf = ""
            
					for nLinha = 1 to len (aLinhas)
						sMemoProf += aLinhas [nLinha]
					next

                  // Grava o memo no profile
					WriteProfDef(cUserName, "PRAC927", "FILTER", cFindProf, ; // Chave antiga
					cUserName, "PRAC927", "FILTER", cFindProf, ; // Chave nova
					sMemoProf) // Novo conteudo do memo.
				Endif
			EndIf
		Next
	EndIf
	restarea (aAreaAnt)
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} C927FILTER
Funcao que sera executada no momento em que o filtro for acionado, para tratar as informações

@param oBrowse Variavel que contem a GRID do programa

@author  Aline Briesemeister Xavier	
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
Static Function C927FILTER(oBrowse)

	Local cQuery       := "exec proc_s_campos_tab_log_w"
	Local cParams      := ""
	Local oColumn
	Local nI           := 0
	Local oFilter      := oBrowse:FWFilter()
	Local aFilter      := nil
	Local cMsg         := ""
	Local cCampo       := ''
	local cAlias       := ''
	local cListaCampos := ''
	local aStructSelect
	local i            :=0
	local cExpress     :=' '

	if !SVALFILTRO(oFilter)
		Alert(STR0005)
		return
	endif

	aFilter := oFilter:GetFilter(.T.)

	if (!C927GF(aFilter, @cParams, @cMsg))
		if (!SEmpty(cMsg))
			alert(cMsg)
		endif
		return
	endif
	
	cAlias := SGetNAlias()
	
	cQuery += " " + cParams
	
	dbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery),cAlias, .F., .T.)
   
	aStructDesc := {}
	aStruct := {}
   
	Aadd(aStructDesc, {cChave, 30})
	Aadd(aStruct,     {'CP1', 'C', 100, 0})
	Aadd(aStructDesc, {'Chave', 30})
	Aadd(aStruct,     {'CP2', 'C', 100, 0})

	i := 3
	While (cAlias)->(!Eof())
		cCampo := STrim((cAlias)->(FieldGet(1)))
		if ((cCampo != cChave).and.(SubStr(cCampo,1,4) != 'log_').and.(cCampo != StrTran(cChave, 'sequencial', 'id')).and.(cCampo != 'lote_filho'))
			if ('CHAR' $ Upper(STrim((cAlias)->(FieldGet(2)))))
				cListaCampos := cListaCampos + "IsNull("+cCampo+", ' '),"
			elseif ('DATETIME' $ Upper(STrim((cAlias)->(FieldGet(2)))))
				cListaCampos := cListaCampos + "isnull(convert(varchar(10),"+cCampo+",103)++' '++convert(varchar(08),"+cCampo+",108),' '),"
			elseif ('TEXT' $ Upper(STrim((cAlias)->(FieldGet(2)))))
				cListaCampos := cListaCampos + "IsNull("+cCampo+", ' '),"
			else
				cListaCampos := cListaCampos + "IsNull("+cCampo+", 0),"
			endif
			Aadd(aStructDesc, {cCampo, 30})
			Aadd(aStruct,     {'CP'+STransType(i), 'C', 300, 0})
			i++
		endif
		(cAlias)->(dbSkip())
	EndDo
	(cAlias)->( dbCloseArea ())
	(cAliasTb)->( dbCloseArea ())
	SDelTb(cAliasTb)
	SCriaTb(cAliasTb, aStruct)
	(cAliasTb)->(dbCloseArea())

	//cAliasTb := SGetNAlias()
	
	TcSqlExec('delete from '+cAliasTb)
	
	cQuery  = "insert into " + cAliasTb + " "
	cQuery += " select "
	cQuery += "isNull("+cChave+", '0'), "
		
	do case
		//case cParams == 'tab_acesso'    
	case cIndice == '1'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))"
		cExpress +=  " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
 
	case cIndice == '2'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))"
		cExpress +=  " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
       
	case cIndice == '3'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress +=  "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",2,11)) ++ '.' ++ "
     		
	case cIndice == '4'
		cExpress += "convert(varchar," + StrTran(cChave, 'sequencial', 'filho') + ") ++ '.' ++ "
     
	case cIndice == '5'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress+= "isnull(replicate('0', 6 - len(convert(varchar,apr_sequencial))) + convert(varchar,apr_sequencial),'') ++ '.' ++ "
     
	case cIndice == '8'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar," + cChave+")))"
		cExpress += " + convert(varchar,"+StrTran(cChave, 'sequencial', 'id')+"),'') ++ '.' ++ "
     	
	case cIndice == '10'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar,rgmf_id)))+ convert(varchar,rgmf_id),'') ++ '.' ++ "
     	
	case cIndice == '11'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar,hist_id)))+ convert(varchar,hist_id),'') ++ '.' ++ "
     
	case cIndice == '12'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar,isnull(oitem_sequencial,0))))+ convert(varchar,isnull(oitem_sequencial,0)),'') ++ '.' ++ "
		
	case cIndice == '14'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress +=  "isnull(replicate('0', 6 - len(convert(varchar,tloc_id))) + convert(varchar,tloc_id),'') ++ '.' ++ "
     
	case cIndice == '15'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar,tc_id))) + convert(varchar,tc_id),'') ++ '.' ++ "
     
	case cIndice == '16'
		cExpress += "convert(char(4),datepart(year,log_datahora)) + "
		cExpress += "isnull(replicate('0', 6 - len(convert(varchar,rel_lote_sequencial)))+ convert(varchar,rel_lote_sequencial),'') ++ '.' ++ "

	otherwise //TAB_CESV, TAB_LOTE, TAB_DOC_ENTRADA, TAB_DOC_SAIDA
		if cConsultaEsp <> '1'
	            //cExpress += "convert(varchar, RTRIM(convert(varchar," + StrTran(cChave, 'sequencial', 'id') + "))) ++ '.' ++ "
			if cIndice  = '6'  //TAB_CESV
				cExpress += "convert(varchar, substring(cesv_id, 1, 4) + substring(cesv_id, 6, 7)) ++ '.' ++ "
			endif
				
			if cIndice  = '7'  //TAB_LOTE
				cExpress += "convert(varchar, RTRIM(convert(varchar," + StrTran(cChave, 'sequencial', 'id') + "))) ++ '.' ++ "
			endif
				
			if cIndice  = '9'  //TAB_DOC_ENTRADA
				cExpress += "convert(varchar, substring(dent_id, 1, 21) + substring(dent_id, 25, len(dent_id) - 24)) ++ '.' ++ "
			endif
				
			if cIndice  = '13'  //TAB_DOC_SAIDA
				cExpress += "convert(varchar, substring(dsai_id, 1, 4) + rtrim(substring(dsai_id, 6, len(dsai_id) - 4))) ++ '.' ++ "
			endif
		else // 1 = Específico RochaTop

			if cIndice  = '6'  //TAB_CESV
				cExpress += "convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",1,4)) + "+;
					"convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,7)) ++ '.' ++ "
			endif
				
			if cIndice  = '7'  //TAB_LOTE
				cExpress += "convert(varchar," + StrTran(cChave, 'sequencial', 'id') + ") ++ '.' ++ "
			endif
				
			if cIndice  = '9'  //TAB_DOC_ENTRADA
				cExpress += 'convert(varchar,substring(' + StrTran(cChave, 'sequencial', 'id') + ",1,4)) + "+;
					"convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,16)) + "+;
					"convert(varchar,substring(" + StrTran(cChave, 'sequencial', 'id') + ",25,6)) ++ '.' ++ "
			endif
				
			if cIndice  = '13'  //TAB_DOC_SAIDA
				cExpress += "convert(varchar,rtrim(substring(" + StrTran(cChave, 'sequencial', 'id') + ",1,4))) + "+;
					"convert(varchar,rtrim(substring(" + StrTran(cChave, 'sequencial', 'id') + ",6,25))) ++ '.' ++ "
			endif
	       	           
		endif
	end
  
	cExpress += "isnull(replicate('0', 2 - len(convert(varchar, log_registro))) + convert(varchar, log_registro),'') "
	cQuery += cExpress + " as Chave, "
	cQuery += cListaCampos
	cQuery += "' ' as D_E_L_E_T, "
	cQuery += "ROW_NUMBER() OVER(ORDER BY "+cChave+", "+cExpress+" ASC) AS R_E_C_N_O_ "
	cQuery += " from "
	cQuery += "   sara_log.." +StrTran(cParams,"'")
	cQuery += " where "
	  
	if CtipPesquisa == '0'
		cQuery += cChave + " between " + cDe +" and " + cAte
	else
		cQuery += cExpress+" between " + "'"+cDe+"' and '"+cAte+"'"
	endif
	cQuery += " order by "
	cQuery += cChave + ", "
	cQuery += ' log_registro'
	
 	TcSqlExec(cQuery)
 	TcRefresh(cAliasTb) 
	DbUseArea(.T.,'TOPCONN',cAliasTb,cAliasTb,.T.,.F.)

	nColSize := Len(oBrowse:aColumns)
	for nI := 1 to nColSize
		oBrowse:DelColumn(nI)
	next
	nColSize := Len(aStruct)

	for nI := 1 to nColSize
		oColumn := nil
		
		cCampo := STransType(aStruct[nI][1])
		cCampo := "{|| "+cCampo+"}"

		oColumn := FWBrwColumn():New()
		oColumn:SetData(&(cCampo))
		oColumn:SetTitle(aStructDesc[nI][1])
		oColumn:SetSize(aStructDesc[nI][2])

		oBrowse:SetColumns({oColumn})
	next

	oBrowse:UpdateBrowse()
    cParams:=''
    cChave:=''
    cIndice:=''
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} C927GF
Processa os filtros para recuperar os parametros para as procedures

@param aFilter Informacoes selecionadas pelo usuario
@param cParams Variavel que retornara os parametros da procedure
@param cMsg Variavel que retorna mensagem de erro caso houver

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
static function C927GF(aFilter, cParams, cMsg)
	Local aZoom := {}
	Local i := 0
	Local bTabelaIndividual:=.T.
	aZoom := SZoomTb()

	if (aFilter == nil .OR. empty(aFilter))
		cMsg := ""
		return .F.
	endif
	
	if CtipPesquisa == "1"	    
		if (aFilter[1][4][1][1]="P1") .And. (!Empty(aFilter[1][4][3][1]) .And. (aFilter[1][4][3][1] <> "NULL") )
			cParams:='tab_usuarios'
			cDe  := Alltrim(aFilter[1][4][3][1])
			cAte := Alltrim(aFilter[1][4][6][1])
		endif
		if (aFilter[1][4][7][1]="P3") .And. (!Empty(aFilter[1][4][9][1]) .And. (aFilter[1][4][9][1] <> "NULL") )
			cParams:='tab_lote'
			cDe  := Alltrim(aFilter[1][4][9][1])
			cAte := Alltrim(aFilter[1][4][12][1])
		endif
		if (aFilter[1][4][13][1]="P5") .And. (!Empty(aFilter[1][4][15][1]) .And. (aFilter[1][4][15][1] <> "NULL") )
			cParams:='rel_lote'
			cDe  := Alltrim(aFilter[1][4][15][1])
			cAte := Alltrim(aFilter[1][4][18][1])
		endif
		if (aFilter[1][4][19][1]="P7") .And. (!Empty(aFilter[1][4][21][1]) .And. (aFilter[1][4][21][1] <> "NULL") )
			cParams:='tab_cesv'
			cDe  := Alltrim(aFilter[1][4][21][1])
			cAte := Alltrim(aFilter[1][4][24][1])
		endif
		if (aFilter[1][4][25][1]="P9") .And. (!Empty(aFilter[1][4][27][1]) .And. (aFilter[1][4][27][1] <> "NULL") )
			cParams:='tab_doc_entrada'
			cDe  := Alltrim(aFilter[1][4][27][1])
			cAte := Alltrim(aFilter[1][4][30][1])
		endif
		if (aFilter[1][4][31][1]="P11") .And. (!Empty(aFilter[1][4][33][1]) .And. (aFilter[1][4][33][1] <> "NULL") )
			cParams:='tab_doc_saida'
			cDe  := Alltrim(aFilter[1][4][33][1])
			cAte := Alltrim(aFilter[1][4][36][1])
		endif
		if (aFilter[1][4][37][1]="P13") .And. (!Empty(aFilter[1][4][39][1]) .And. (aFilter[1][4][39][1] <> "NULL") )
			cParams:= 'tab_acesso'
			cDe    := Alltrim(aFilter[1][4][39][1])
			cAte   := Alltrim(aFilter[1][4][42][1])
			--bTabelaIndividual:=.F.			
		endif
		if (aFilter[1][4][43][1]="P15") .And. (!Empty(aFilter[1][4][45][1]) .And. (aFilter[1][4][45][1] <> "NULL") )
			cParams:= 'tab_os'
			cDe    := Alltrim(aFilter[1][4][45][1])
			cAte   := Alltrim(aFilter[1][4][48][1])
		
		endif
		if (aFilter[1][4][49][1]="P17") .And. (!Empty(aFilter[1][4][51][1]) .And. (aFilter[1][4][51][1] <> "NULL") )
			cParams:= 'tab_registro_manifesto'
			cDe    := Alltrim(aFilter[1][4][51][1])
			cAte   := Alltrim(aFilter[1][4][54][1])
		endif				
		if (aFilter[1][4][55][1]="P19") .And. (!Empty(aFilter[1][4][57][1]) .And. (aFilter[1][4][57][1] <> "NULL") )
			cParams:= 'tab_hist_benef_lote'
			cDe    := Alltrim(aFilter[1][4][57][1])
			cAte   := Alltrim(aFilter[1][4][60][1])	
		endif
		if (aFilter[1][4][61][1]="P21") .And. (!Empty(aFilter[1][4][63][1]) .And. (aFilter[1][4][63][1] <> "NULL") )
			cParams:= 'tab_apreensao'
			cDe    := Alltrim(aFilter[1][4][63][1])
			cAte   := Alltrim(aFilter[1][4][66][1])
		endif
		if (aFilter[1][4][67][1]="P23") .And. (!Empty(aFilter[1][4][69][1]) .And. (aFilter[1][4][69][1] <> "NULL") )
			cParams:= 'tab_lacres'
			cDe    := Alltrim(aFilter[1][4][69][1])
			cAte   := Alltrim(aFilter[1][4][72][1])	
		endif
		if (aFilter[1][4][73][1]="P25") .And. (!Empty(aFilter[1][4][75][1]) .And. (aFilter[1][4][75][1] <> "NULL") )
			cParams:= 'tab_os_item'
			cDe    := Alltrim(aFilter[1][4][75][1])
			cAte   := Alltrim(aFilter[1][4][78][1])		
		endif								
		if (aFilter[1][4][79][1]="P27") .And. (!Empty(aFilter[1][4][81][1]) .And. (aFilter[1][4][81][1] <> "NULL") )
			cParams:= 'tab_lote_ova_cnt'
			cDe    := Alltrim(aFilter[1][4][81][1])
			cAte   := Alltrim(aFilter[1][4][84][1])	
		endif
		if (aFilter[1][4][85][1]="P29") .And. (!Empty(aFilter[1][4][87][1]) .And. (aFilter[1][4][87][1] <> "NULL") )
			cParams:= 'tab_consolidacao'
			cDe    := Alltrim(aFilter[1][4][87][1])
			cAte   := Alltrim(aFilter[1][4][90][1])		
		endif
		if (aFilter[1][4][91][1]="P31") .And. (!Empty(aFilter[1][4][93][1]) .And. (aFilter[1][4][93][1] <> "NULL") )
			cParams:= 'rel_lote_consolidacao'
			cDe    := Alltrim(aFilter[1][4][93][1])
			cAte   := Alltrim(aFilter[1][4][96][1])		
		endif
															
  	    if bTabelaIndividual
		   for i:=1 to len(aZoom[2])
			   if aZoom[2][i][2]==cParams
				  cChave := Alltrim(aZoom[2][i][1])
				  cIndice:= Alltrim(aZoom[2][i][4])
			   endif
		   next
	    endif   	    			
	else
		cParams += STransType(aFilter[1][4][3][1])
	    cDe  = STrim(STransType(aFilter[1][4][6][1]))
	    cAte =	STrim(STransType(aFilter[1][4][9][1]))
	endif	
	if !Empty(cParams) .AND. (Empty(cChave) .AND. Empty(cIndice))
		cParams := lower(cParams)
		C927VALIDA(cParams, nil)
        
		if (Empty(cChave) .AND. Empty(cIndice))
		   Alert("Tabela não encontrada.")
		endif
	endif
	if !Empty(cParams)		
	   cParams:="'"+cParams+"'"
	endif 
return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} C927ZOOM
Funcao que seleciona o ZOOM para a tabela

@param oObj Objeto que o resultado do zoom ira retornar
@param nTipoZoom Variavel que distingue o tipo de zoom uilizado

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
Function C927ZOOM_1(oObj)
	Local aZoom := {}
	Local aRetZoom := {}
	Local I:=0
	aZoom := SZoomTb()
	
	If (CtipPesquisa == '1' )
		For i:=16 to 1 step -1
			If aZoom[2][i][2]=='tab_usuarios' .or.;
					aZoom[2][i][2]=='tab_lote' .or. ;
					aZoom[2][i][2]=='rel_lote' .or.;
					aZoom[2][i][2]=='tab_cesv' .or.;
					aZoom[2][i][2]=='tab_doc_entrada' .or.;
					aZoom[2][i][2]=='tab_doc_saida'  .or.;
					aZoom[2][i][2]=='tab_acesso'  .or.;
					aZoom[2][i][2]=='tab_os' .or.;
					aZoom[2][i][2]=='tab_registro_manifesto' .or.;
					aZoom[2][i][2]=='tab_hist_benef_lote' .or.;
					aZoom[2][i][2]=='tab_apreensao' .or.;
					aZoom[2][i][2]=='tab_lacres' .or.;
					aZoom[2][i][2]=='tab_os_item' .or.;
					aZoom[2][i][2]=='tab_lote_ova_cnt' .or.;
					aZoom[2][i][2]=='tab_consolidacao' .or.;
					aZoom[2][i][2]=='rel_lote_consolidacao'
				aDel(aZoom[2],i)
			EndIf
		Next i
		aSize(aZoom[2],10)
	EndIf
	
	aRetZoom := PRAC938(aZoom)
	
	//lugar para inserir validacao da tabela aRetZoom[2]="tab_acesso"
	if !SEmpty(aRetZoom)
		oObj:cText := aRetZoom[2]
		cChave:=aRetZoom[1]
		cIndice:=aRetZoom[3]
	else
		oObj:cText := nil
	endif

return
//-------------------------------------------------------------------
/*/{Protheus.doc} C927CTB
Funcao que cria a estrutura da tabela

@param aStruct Variave que retornara a estrutura dos campos da tabela
@return aStructDesc Variavel que retornara a descricao dos campos da tabela

@author  Aline Briesemeister Xavier
@since   24/07/2012
@version P12
@protected
/*/
//-------------------------------------------------------------------
static function C927CTMP()
                      
	aStructDesc := {    ;
		{STR0002 , 10}, ;
		{STR0002 , 10}, ;
		{STR0002 , 10} 	;
		}

	aStruct := {    ;
		{'CP1' ,'C',100 ,0}, ;
		{'CP2' ,'C',100 ,0}, ;
		{'CP3' ,'C',100 ,0}  ;
		}
         
	SDelTb(cAliasTb)
	SCriaTb(cAliasTb, aStruct)
return aStructDesc
//-------------------------------------------------------------------
function C927VALIDA(xConteud, o)
	Local aZooom := SZoomTb()
	Local aPos := 1

	if !Empty(xConteud)
		aPos := Ascan(aZooom[INFO_ZOOM_OBJETO], {|x,y| (x[2] == AllTrim(xConteud)) })
		if aPos > 0
			cChave := aZooom[INFO_ZOOM_OBJETO][aPos][1]
			cIndice := aZooom[INFO_ZOOM_OBJETO][aPos][4]
		endif
	endif
return (aPos > 0)

//-----------------------------------
/*{Protheus.doc}
Retorna parametro SARA

@author Marcelo Nunes
@version P12
@Since	12/04/13
@obs Esta funcao retorna o valor configurado no parametro no sistema SARA
*/
//-----------------------------------

static Function C927PARAM(cParam)
	Local tTabParam := GetNextAlias()
   //Local cParam := ""
	cQuery :=     " SELECT  "
	cQuery +=            " PARAM_VALOR AS PARAMETRO"
	cQuery +=       " FROM TAB_PARAMETRO"
	cQuery +=      " WHERE PARAM_DESC = '"+cParam+"'"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),tTabParam,.F.,.T.)

	DbSelectArea(tTabParam)
	cParam := AllTrim((tTabParam)->PARAMETRO)
	(tTabParam)->(DbCloseArea())
Return cParam


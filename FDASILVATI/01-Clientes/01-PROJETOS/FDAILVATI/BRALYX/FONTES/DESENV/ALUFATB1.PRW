#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
#Include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUFATB1 ³ Autor ³ Ricardo Lima          ³ Data ³ 03/05/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para Atualizar tabela de preço e condicao de pagamento³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Pedido de Vendas Manual - Chamado 346375                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFATB1(cCliente,_cLoja,_nOpc)

Local _cTBprc := ""
Local _cQuery  := ""
Local _c2Query := ""

	If (Select("TSZR") <> 0 )
    	dbSelectArea ("TSZR")
        TSZR->(dbCloseArea())
 	Endif
 	IF EMPTY(_cLoja)
 	  _cLoja := "01"
 	ENDIF
	
	_cQuery  := "SELECT ZR_CODTAB,ZR_DATADE,ZR_DATAATE,ZR_CONDPAG,ZR_CLIENTE,ZR_LOJACLI,ZR_STATUS,ZR_A_TPFRE,ZR_A_TES,ZR_A_TES1,ZR_A_MENNF,ZR_A_FRETE,ZR_PTAX,ZR_A_TES2 FROM " + RetSqlName("SZR") +" SZR, "+RetSqlName("DA0")+" DA0, "+ RetSqlName("SZS") +" SZS "
	_cQuery  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'" 
    _cQuery  += " AND   ZR_FILIAL = DA0_FILIAL" 
	_cQuery  += " AND   ZR_CODTAB = DA0_CODTAB" 
	_cQuery  += " AND   ZR_CODTAB = ZS_CODTAB"
	_cQuery  += " AND ZR_FILIAL = ZS_FILIAL "  
	_cQuery  += " AND   ZR_DATADE <= '"   + DToS( dDatabase )+ "' "
	_cQuery  += " AND   ZR_DATAATE >= '"  + DToS( dDatabase )+ "' "
    _cQuery  += " AND   ZR_CLIENTE = '"+cCliente+"'" 
	_cQuery  += " AND   ZR_LOJACLI = '"+_cLoja +"'"
	_cQuery  += " AND   ZR_STATUS = 'A'" 
	_cQuery  += " AND   SZR.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   SZS.D_E_L_E_T_ = ' '"
	_cQuery  += " AND   DA0.D_E_L_E_T_ = ' '"       
	
	_cQuery  := ChangeQuery(_cQuery)
	
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TSZR", .F., .F. )
	TcSetField("TSZR","ZR_DATADE"   ,"D",08,0)
	TcSetField("TSZR","ZR_DATAATE"  ,"D",08,0)
	
	DbSelectArea("TSZR")
	
	IF _nOpc = 1
	_cTBprc := TSZR->ZR_CODTAB
	ELSEIF _nOpc = 2
	_cTBprc := TSZR->ZR_CONDPAG
	ENDIF
	
 IF EMPTY(TSZR->ZR_CODTAB)
 
 	If (Select("TZZG") <> 0 )
    	dbSelectArea ("TZZG")
        TZZG->(dbCloseArea())
 	Endif
 
   _c2Query := " SELECT ZZG_FILIAL, ZZG_A_CL, ZZG_A_LJ, ZZG_A_COND, A1_TABELA "
   _c2Query += " FROM " + RetSqlName("ZZG") + " ZZG "
   _c2Query += " INNER JOIN " + RetSqlName("SA1") + " A1 ON A1_COD=ZZG_A_CL AND A1_LOJA=ZZG_A_LJ "
   _c2Query += " WHERE ZZG_A_CL = '" + cCliente + "' AND ZZG_A_LJ = '" + _cLoja + "' AND ZZG_FILIAL = '" + xFilial("ZZG") + "' "
   _c2Query += " AND ZZG.D_E_L_E_T_ = ' ' AND A1.D_E_L_E_T_ = ' ' "
   
   _c2Query  := ChangeQuery(_c2Query)
   DbUseArea( .T., "TopConn", TCGenQry(,,_c2Query), "TZZG", .F., .F. )
   
   IF _nOpc = 1
	_cTBprc := TZZG->A1_TABELA
	ELSEIF _nOpc = 2
	_cTBprc := TZZG->ZZG_A_COND
	ENDIF
 
 ENDIF
	
RETURN(_cTBprc)
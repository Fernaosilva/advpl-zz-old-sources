#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUGFE06 ³AUTOR: ³ Ricardo Lima          ³DATA: ³ 12/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio GFE        								 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAGFE                              					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Sidnei Lima ³ 16/03/18³CH:373551 Alterações referentes à duplicidades  ³±±
±±³            ³         ³de registros, valor de Frete, valor de Pedágio, ³±±
±±³            ³         ³e campos apresentados na Planilha.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Sidnei Lima ³ 12/04/18³CH:373551 Alterações referentes à duplicidades  ³±±
±±³            ³         ³de registros, Tipo de Veiculos, e registros     ³±±
±±³            ³         ³referentes em Ponta Grossa.                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALUGFE06()

//Variaveis Locais
Local _cPerg := "Z_ALUGFE06"

//Variaveis Privadas
Private _aItens := {}

//Perguntas
ValidPerg(_cPerg)
If Pergunte(_cPerg,.T.)

	//Executa a rotina que gera a planilha
	Processa({||GFE03DAD()}, "Aguarde, Filtrando os dados..." )

	//Executa a rotina que gera a planilha
	Processa({||GFE03EXC()}, "Aguarde, Gerando planilha..." )

Endif

//Valida se o alias esta em uso
If Select("TRBGFE3") > 0
	TRBGFE3->(dbCloseArea())
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ GFE03DAD ³ Autor ³ Ricardo Lima          ³ Data ³ 12/09/16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os dados conforme os parametros					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GFE03DAD()

//Variaveis Locais 
Local _cQuery  := ""
Local _cPlcCav := ""
Local _cEol    := CHR(13)+CHR(10)
Local _nQtdReg := 0
Local _lCliExc := .T.
Local _lTraExc := .T.
Local _VlrRet := {}

//Se o cadastro de clientes eh compartilhado ou exclusivo
dbSelectArea("SX2")
dbSetOrder(1)
SX2->(dbSeek("SA1"))
If SX2->X2_MODO == "C"
	_lCliExc := .F.
EndIf

//Se o cadastro de transportadoras eh compartilhado ou exclusivo
SX2->(dbSeek("SA4"))
If SX2->X2_MODO == "C"
	_lTraExc := .F.
EndIf

//Valida se o alias esta em uso
If Select("TRBGFE3") > 0
	TRBGFE3->(dbCloseArea())
EndIf

//Query original, substituida abaixo em 16/03/2018 - Sidnei Lima - Chamado 373551 
/*
_cQuery := " SELECT DISTINCT GW1.GW1_FILIAL,GW1.GW1_DTEMIS,F2_A_PLACA PLACA_BAU,F2_A_OE ORDEM_EMBARQUE,GU3.GU3_NMEMIT,GW1_NRDC,GW8_QTDE,GW1.GW1_CDDEST,GU3D.GU3_NMEMIT NOMECLIENTE,GW8.GW8_DSITEM" + _cEol
_cQuery += "  ,CASE WHEN GW1.GW1_TPFRET ='1' THEN ' CIF' ELSE 'FOB' END TIPO_FRETE" + _cEol
_cQuery += "  ,GW1.GW1_QTVOL    ,GWN_NRROM, GWN_CDTPOP, GWN_CDCLFR  ,GU7O.GU7_NMCID CIDADE_ORIGEM, GU7O.GU7_NRCID GU7GU7_NRCID  ,GU7D.GU7_NMCID CIDADE_DESTINO, GU7D.GU7_NRCID GU7DGU7_NRCID  ,GWF.GWF_BASICM - GWF.GWF_ICMRET  VAL_ROM  ,GV3.GV3_DSTPVC" + _cEol
_cQuery += "  ,GW3.GW3_NRDF  ,GW3.GW3_DTEMIS  ,GW3.GW3_DTENT  ,GW3.GW3_VLDF, SF2.F2_EST, SF2.F2_CLIENTE, SF2.F2_VALBRUT" + _cEol
_cQuery += "  ,CASE WHEN GW3.GW3_SIT ='1' THEN 'Recebido' WHEN GW3.GW3_SIT ='2' THEN 'Bloqueado' WHEN GW3.GW3_SIT ='3' THEN 'Aprov.Sistema' WHEN GW3.GW3_SIT ='4' THEN 'Aprov.Usuario' ELSE  '  ' END SITUACAO" + _cEol                                                     
_cQuery += "  ,E2_VENCREA, " + _cEol
_cQuery += "  FROM " + RetSqlName("GW1") +" GW1 " + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GU3") +" GU3D ON GU3D.GU3_CDEMIT = GW1.GW1_CDDEST AND GU3D.D_E_L_E_T_=' ' " + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GU7") +" GU7D ON GU7D.D_E_L_E_T_=' ' AND GU7D.GU7_NRCID = GU3D.GU3_NRCID" + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GW8") +" GW8  ON GW8.D_E_L_E_T_=' ' AND GW1_FILIAL=GW8_FILIAL AND GW8.GW8_NRDC=GW1_NRDC" + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("GWN") +" GWN  ON GWN.D_E_L_E_T_=' ' AND GW1_FILIAL=GWN_FILIAL AND GWN.GWN_NRROM = GW1.GW1_NRROM " + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GU3") +" GU3  ON GU3.D_E_L_E_T_=' ' AND GU3.GU3_FILIAL = GWN.GWN_FILIAL AND GU3.GU3_CDEMIT = GWN.GWN_CDTRP  " + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GU7") +" GU7  ON GU7.D_E_L_E_T_=' ' AND GU7.GU7_NRCID = GU3.GU3_NRCID" + _cEol
_cQuery += "  INNER JOIN " + RetSqlName("GU3") +" GU3O ON GU3O.D_E_L_E_T_=' ' AND GU3O.GU3_FILIAL = GWN.GWN_FILIAL AND GU3O.GU3_CDEMIT = GW1.GW1_CDREM " 
_cQuery += "  INNER JOIN " + RetSqlName("GU7") +" GU7O ON GU7O.D_E_L_E_T_=' ' AND GU7O.GU7_NRCID = GU3O.GU3_NRCID "
_cQuery += "  LEFT  JOIN " + RetSqlName("GV3") +" GV3  ON GV3.D_E_L_E_T_=' ' AND GV3.GV3_CDTPVC = GWN.GWN_CDTPVC " + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("GW4") +" GW4  ON GW4.D_E_L_E_T_=' ' AND GW4_FILIAL = GW1_FILIAL AND GW4.GW4_NRDC= GW1.GW1_NRDC " + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("GW3") +" GW3  ON GW3.D_E_L_E_T_=' ' AND GW4_FILIAL = GW3_FILIAL AND GW3.GW3_NRDF = GW4.GW4_NRDF " + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("SE2") +" SE2  ON SE2.D_E_L_E_T_=' ' AND E2_FILIAL = GW3_FILIAL AND SE2.E2_NUM = GW3.GW3_NRDF AND E2_FORNECE=GU3.GU3_CDERP " + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("GWF") +" GWF  ON GWF.D_E_L_E_T_=' ' AND GWN.GWN_FILIAL = GWF_FILIAL AND GWF.GWF_NRROM = GWN.GWN_NRROM " + _cEol
_cQuery += "  LEFT  JOIN " + RetSqlName("SF2") +" SF2  ON SF2.D_E_L_E_T_=' ' AND F2_FILIAL = GW1_FILIAL AND SF2.F2_DOC = GW1.GW1_NRDC " + _cEol
_cQuery += " WHERE GW1.D_E_L_E_T_=' '" + _cEol
_cQuery += "   AND GW1_FILIAL >= '" + MV_PAR03+ "'" + _cEol
_cQuery += "   AND GW1_FILIAL <= '" + MV_PAR04+ "'" + _cEol
_cQuery += "   AND GW1_DTEMIS >= '" + DtoS(MV_PAR01) + "'" + _cEol
_cQuery += "   AND GW1_DTEMIS <= '" + DtoS(MV_PAR02) + "'"                                       
_cQuery += "   AND ( GW8.GW8_DSITEM LIKE '%LATA%' OR GW8.GW8_DSITEM LIKE '%PRATA%') "
_cQuery += " ORDER BY GW1.GW1_FILIAL, GW1.GW1_DTEMIS "        
*/
//Query anterior, substituida abaixo em 12/04/2018 - Sidnei Lima - Chamado 373551 
/*
_cQuery := " SELECT DISTINCT GW1_NRDC,GW1.GW1_CDDEST,GW8.GW8_DSITEM,GW8_QTDE, F2_A_PLACA PLACA_BAU,F2_A_OE ORDEM_EMBARQUE " + _cEol
_cQuery += " ,GW1.GW1_FILIAL,GW1.GW1_DTEMIS  " + _cEol
_cQuery += " ,GU3.GU3_NMEMIT,GU3D.GU3_NMEMIT NOMECLIENTE " + _cEol
_cQuery += " ,CASE WHEN GW1.GW1_TPFRET ='1' THEN ' CIF' ELSE 'FOB' END TIPO_FRETE,GW1.GW1_QTVOL     " + _cEol
_cQuery += " ,GW1_NRROM " + _cEol
_cQuery += " ,GW3.GW3_NRDF  ,GW3.GW3_DTEMIS  ,GW3.GW3_DTENT , SF2.F2_EST, SF2.F2_CLIENTE, SF2.F2_VALBRUT " + _cEol
_cQuery += " ,GW1.GW1_ROMTV " + _cEol
_cQuery += " ,GW3.GW3_VLDF " + _cEol
_cQuery += " ,GWF.GWF_BASICM - GWF.GWF_ICMRET  VAL_ROM " + _cEol 
_cQuery += " ,GU7O.GU7_NMCID CIDADE_ORIGEM, GU7O.GU7_NRCID GU7GU7_NRCID " + _cEol
_cQuery += " ,GU7D.GU7_NMCID CIDADE_DESTINO, GU7D.GU7_NRCID GU7DGU7_NRCID " + _cEol
_cQuery += " ,CASE WHEN GW3.GW3_SIT ='1' THEN 'Recebido' WHEN GW3.GW3_SIT ='2' THEN 'Bloqueado' WHEN GW3.GW3_SIT ='3' THEN 'Aprov.Sistema' WHEN GW3.GW3_SIT ='4' THEN 'Aprov.Usuario' ELSE  '  ' END SITUACAO " + _cEol
_cQuery += " ,E2_VENCREA " + _cEol
_cQuery += " FROM "+RetSqlName("GW1") +"  GW1  " + _cEol
_cQuery += " INNER JOIN "+ RetSqlName("GW8") +"  GW8  ON GW8.D_E_L_E_T_=' ' AND GW1_FILIAL=GW8_FILIAL AND GW8.GW8_NRDC=GW1_NRDC AND GW8.GW8_SERDC=GW1.GW1_SERDC  " + _cEol
_cQuery += " LEFT  JOIN "+ RetSqlName("GWN") +"  GWN  ON GWN.D_E_L_E_T_=' ' AND GW1_FILIAL=GWN_FILIAL AND GWN.GWN_NRROM = GW1.GW1_NRROM  " + _cEol 
_cQuery += " LEFT  JOIN "+ RetSqlName("GWF") +"  GWF  ON GWF.D_E_L_E_T_=' ' AND GW1.GW1_FILIAL = GWF_FILIAL AND GWF.GWF_NRROM = GW1.GW1_NRROM " + _cEol
_cQuery += " LEFT  JOIN "+ RetSqlName("GU3") +"  GU3  ON GU3.D_E_L_E_T_=' ' AND GU3.GU3_FILIAL = GWN.GWN_FILIAL AND GU3.GU3_CDEMIT = GWN.GWN_CDTRP  " + _cEol                   
_cQuery += " LEFT JOIN "+ RetSqlName("SF2") +"  SF2  ON SF2.D_E_L_E_T_=' ' AND F2_FILIAL = GW1_FILIAL AND SF2.F2_DOC = GW1.GW1_NRDC AND SF2.F2_SERIE=GW1.GW1_SERDC " + _cEol
_cQuery += " LEFT JOIN "+ RetSqlName("GW4") +"  GW4  ON GW4.D_E_L_E_T_=' ' AND GW4_FILIAL = GW1_FILIAL AND GW4.GW4_NRDC= GW1.GW1_NRDC AND GW4.GW4_SERDC=GW1.GW1_SERDC " + _cEol
_cQuery += " LEFT JOIN "+ RetSqlName("GW3") +"  GW3  ON GW3.D_E_L_E_T_=' ' AND GW4_FILIAL = GW3_FILIAL AND GW3.GW3_NRDF = GW4.GW4_NRDF AND GW3_SERDF=GW4.GW4_SERDF " + _cEol
_cQuery += " LEFT JOIN "+ RetSqlName("GU3") +"  GU3D ON GU3D.D_E_L_E_T_=' ' AND GU3D.GU3_CDEMIT = GW1.GW1_CDDEST " + _cEol
_cQuery += " LEFT  JOIN "+ RetSqlName("SE2") +"  SE2  ON SE2.D_E_L_E_T_=' ' AND E2_FILIAL = GW3_FILIAL AND SE2.E2_NUM = GW3.GW3_NRDF AND E2_FORNECE=GU3.GU3_CDERP AND GW3_SERDF=E2_PREFIXO " + _cEol 
_cQuery += " LEFT  JOIN "+ RetSqlName("GU7") +"  GU7D ON GU7D.D_E_L_E_T_=' ' AND GU7D.GU7_NRCID = GU3D.GU3_NRCID " + _cEol
_cQuery += " LEFT JOIN "+ RetSqlName("GU3") +"  GU3O ON GU3O.D_E_L_E_T_=' ' AND GU3O.GU3_FILIAL = GWN.GWN_FILIAL AND GU3O.GU3_CDEMIT = GW1.GW1_CDREM  " + _cEol
_cQuery += " LEFT JOIN "+ RetSqlName("GU7") +"  GU7O ON GU7O.D_E_L_E_T_=' ' AND GU7O.GU7_NRCID = GU3O.GU3_NRCID  " + _cEol
_cQuery += " WHERE GW1.D_E_L_E_T_=' ' " + _cEol
_cQuery += "   AND GW1_FILIAL >= '" + MV_PAR03+ "'" + _cEol
_cQuery += "   AND GW1_FILIAL <= '" + MV_PAR04+ "'" + _cEol
_cQuery += "   AND GW1_DTEMIS >= '" + DtoS(MV_PAR01) + "'" + _cEol
_cQuery += "   AND GW1_DTEMIS <= '" + DtoS(MV_PAR02) + "'"                                       
_cQuery += " AND ( GW8.GW8_DSITEM LIKE '%LATA%' OR GW8.GW8_DSITEM LIKE '%PRATA%') " + _cEol
_cQuery += " ORDER BY GW1.GW1_FILIAL, GW1.GW1_DTEMIS  " + _cEol
*/
_cQuery := " SELECT DISTINCT " + _cEol
_cQuery += " GW1_NRDC,GW1.GW1_CDDEST" + _cEol
_cQuery += " ,GW1.GW1_FILIAL" + _cEol
_cQuery += " ,GW1.GW1_DTEMIS" + _cEol
_cQuery += " ,GW1.GW1_QTVOL,GW1_NRROM " + _cEol
_cQuery += " ,CASE WHEN GW1.GW1_TPFRET ='1' THEN ' CIF' ELSE 'FOB' END TIPO_FRETE " + _cEol
_cQuery += " ,GW8.GW8_DSITEM,GW8_QTDE " + _cEol
_cQuery += " ,GU3.GU3_NMEMIT,GU3D.GU3_NMEMIT NOMECLIENTE " + _cEol
_cQuery += " ,GW3.GW3_NRDF,GW3.GW3_DTEMIS,GW3.GW3_DTENT " + _cEol
_cQuery += " ,CASE WHEN GW3.GW3_SIT ='1' THEN 'Recebido' WHEN GW3.GW3_SIT ='2' THEN 'Bloqueado' WHEN GW3.GW3_SIT ='3' THEN 'Aprov.Sistema' WHEN GW3.GW3_SIT ='4' THEN 'Aprov.Usuario' ELSE '  ' END SITUACAO " + _cEol
_cQuery += " ,GUB.GUB_DSCLFR " + _cEol
_cQuery += " ,GW3.GW3_VLDF " + _cEol
_cQuery += " ,GWF.GWF_BASICM - GWF.GWF_ICMRET VAL_ROM " + _cEol
_cQuery += " ,GU7O.GU7_NMCID CIDADE_ORIGEM " + _cEol
_cQuery += " ,GU7O.GU7_NRCID GU7GU7_NRCID " + _cEol
_cQuery += " ,GU7D.GU7_NMCID CIDADE_DESTINO " + _cEol
_cQuery += " ,GU7D.GU7_NRCID GU7DGU7_NRCID " + _cEol
_cQuery += " ,SE2.E2_VENCREA  " + _cEol
_cQuery += " ,F2_A_PLACA PLACA_BAU,F2_A_OE ORDEM_EMBARQUE " + _cEol
_cQuery += " ,SF2.F2_EST,SF2.F2_CLIENTE,SF2.F2_VALBRUT " + _cEol
_cQuery += " ,SE2.E2_VALOR,GW3.GW3_VLDF " + _cEol
_cQuery += " FROM "+ RetSqlName("GW1") +"  GW1  " + _cEol
_cQuery += " INNER JOIN "+ RetSqlName("GW8") +" GW8 ON GW8.D_E_L_E_T_=' '   AND GW1_FILIAL=GW8_FILIAL AND GW8.GW8_NRDC=GW1_NRDC AND GW8.GW8_SERDC=GW1.GW1_SERDC AND GW8.GW8_EMISDC=GW1.GW1_EMISDC  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GWN") +" GWN ON GWN.D_E_L_E_T_=' '    AND GW1_FILIAL=GWN_FILIAL AND GWN.GWN_NRROM = GW1.GW1_NRROM  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GUB") +" GUB ON GUB.D_E_L_E_T_=' '    AND GUB.GUB_CDCLFR = GWN.GWN_CDCLFR  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GW4") +" GW4 ON GW4.D_E_L_E_T_=' '    AND GW4_FILIAL = GW1_FILIAL AND GW4.GW4_NRDC= GW1.GW1_NRDC AND GW4.GW4_SERDC=GW1.GW1_SERDC AND GW4.GW4_EMISDC=GW1.GW1_EMISDC " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GW3") +" GW3 ON GW3.D_E_L_E_T_=' '    AND GW4_FILIAL = GW3_FILIAL AND GW3.GW3_EMISDF=GW4.GW4_EMISDF AND GW3.GW3_SERDF=GW4.GW4_SERDF AND GW3.GW3_NRDF = GW4.GW4_NRDF AND GW3.GW3_DTEMIS = GW4.GW4_DTEMIS AND GW3.GW3_CDESP=GW4.GW4_CDESP " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GWF") +" GWF ON GWF.D_E_L_E_T_=' '    AND GW1.GW1_FILIAL = GWF_FILIAL AND GWF.GWF_NRROM = GW1.GW1_NRROM " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GWU") +" GWU ON GWU.D_E_L_E_T_=' '    AND GWU.GWU_FILIAL=GW1.GW1_FILIAL AND GWU.GWU_NRDC=GW1.GW1_NRDC AND GWU.GWU_SERDC=GW1.GW1_SERDC AND GWU.GWU_EMISDC=GW1.GW1_EMISDC  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GU3") +" GU3 ON GU3.D_E_L_E_T_=' '   AND GU3.GU3_FILIAL = GWU.GWU_FILIAL AND GU3.GU3_CDEMIT = GWU.GWU_CDTRP " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GU3") +" GU3O ON GU3O.D_E_L_E_T_=' '  AND GU3O.GU3_FILIAL = GWN.GWN_FILIAL AND GU3O.GU3_CDEMIT = GW1.GW1_CDREM " + _cEol
_cQuery += " INNER JOIN "+ RetSqlName("GU3") +" GU3D ON GU3D.D_E_L_E_T_=' ' AND GU3D.GU3_FILIAL= GW1.GW1_FILIAL AND GU3D.GU3_CDEMIT = GW1.GW1_CDDEST  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GU7") +" GU7O ON GU7O.D_E_L_E_T_=' '  AND GU7O.GU7_NRCID = GU3O.GU3_NRCID " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GU7") +" GU7D ON GU7D.D_E_L_E_T_=' '  AND GU7D.GU7_NRCID = GU3D.GU3_NRCID  " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("GUB") +" GUB ON GUB.D_E_L_E_T_=' '    AND GUB.GUB_CDCLFR = GWN.GWN_CDCLFR " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("SE2") +" SE2 ON SE2.D_E_L_E_T_=' '    AND SE2.E2_FILIAL = GW3.GW3_FILIAL AND SE2.E2_NUM = GW3.GW3_NRDF AND SE2.E2_PREFIXO=GW3.GW3_SERDF AND SE2.E2_FORNECE=GU3.GU3_CDERP " + _cEol
_cQuery += " LEFT JOIN  "+ RetSqlName("SF2") +" SF2 ON SF2.D_E_L_E_T_=' '    AND F2_FILIAL = GW1_FILIAL AND SF2.F2_DOC = GW1.GW1_NRDC AND SF2.F2_SERIE=GW1.GW1_SERDC  " + _cEol
_cQuery += " WHERE  GW1.D_E_L_E_T_=' '  " + _cEol
_cQuery += "   AND GW1_FILIAL >= '" + MV_PAR03+ "'" + _cEol
_cQuery += "   AND GW1_FILIAL <= '" + MV_PAR04+ "'" + _cEol
_cQuery += "   AND GW1_DTEMIS >= '" + DtoS(MV_PAR01) + "'" + _cEol
_cQuery += "   AND GW1_DTEMIS <= '" + DtoS(MV_PAR02) + "'"                                       
_cQuery += " AND ( GW8.GW8_DSITEM LIKE '%LATA%' OR GW8.GW8_DSITEM LIKE '%PRATA%') " + _cEol
_cQuery += " ORDER BY GW1.GW1_FILIAL, GW1.GW1_DTEMIS  " + _cEol


_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUGFE06.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBGFE3",.T.,.T.)

//Abre o alias
dbSelectArea("TRBGFE3")

//Posiciona no inicio
TRBGFE3->(dbGoTop())

//Conta quantidade de registros
dbEval( {|| _nQtdReg++ }) 

//Tamanho da regua
ProcRegua(_nQtdReg)

//Posiciona no inicio
TRBGFE3->(dbGoTop())

//Le cada linha
While TRBGFE3->(!Eof())
	
	//Incrementa a regua
	IncProc("Aguarde a Geração da Planilha...")
	
	//Felipe - 10/04/14 - Busca placa do cavalo na Ordem de Embarque	
	_cPlcCav := ""
	If !Empty(TRBGFE3->ORDEM_EMBARQUE)
		
		dbSelectArea("ZZC")
		dbSetOrder(1)
		If dbSeek( xFilial("ZZC") + TRBGFE3->ORDEM_EMBARQUE )
			_cPlcCav := Alltrim(ZZC->ZZC_A_PLCV)
		EndIf
		
	EndIf 
	
	// valores comparativo - GM Costa
	_VlrRet := U_GFE03GMC( TRBGFE3->GW1_FILIAL , TRBGFE3->GU7GU7_NRCID , TRBGFE3->GU7DGU7_NRCID )
                                    
     
    // Trecho original, substituida abaixo em 16/03/2018 - Sidnei Lima - Chamado 373551 
    //Adiciona no array 
    /*
	Aadd(_aItens,{TRBGFE3->GW1_FILIAL , StoD(TRBGFE3->GW1_DTEMIS) , TRBGFE3->PLACA_BAU , _cPlcCav , TRBGFE3->GU3_NMEMIT , TRBGFE3->GW1_NRDC ,;
                  TRBGFE3->F2_VALBRUT , TRBGFE3->GW8_QTDE , TRBGFE3->F2_CLIENTE , TRBGFE3->NOMECLIENTE , TRBGFE3->GW8_DSITEM , TRBGFE3->TIPO_FRETE , TRBGFE3->GW1_QTVOL,;
                  TRBGFE3->GWN_NRROM , TRBGFE3->GV3_DSTPVC , TRBGFE3->CIDADE_ORIGEM , TRBGFE3->CIDADE_DESTINO, TRBGFE3->F2_EST , TRBGFE3->VAL_ROM , TRBGFE3->GW3_NRDF ,;
                  StoD(TRBGFE3->GW3_DTEMIS) , StoD(TRBGFE3->GW3_DTENT) , TRBGFE3->GW3_VLDF , TRBGFE3->SITUACAO , StoD(TRBGFE3->E2_VENCREA) , _VlrRet[1] , _VlrRet[2] })
    */                                                                    
    
    //Array anterior, substituida abaixo em 12/04/18 - Sidnei Lima - Chamado 373551 
    /*
	Aadd(_aItens,{TRBGFE3->GW1_FILIAL ,;
	              StoD(TRBGFE3->GW1_DTEMIS) ,;
	              TRBGFE3->PLACA_BAU ,;
	              _cPlcCav ,;
	              TRBGFE3->GU3_NMEMIT ,;
	              TRBGFE3->GW1_NRDC ,;
                  TRBGFE3->F2_VALBRUT ,;
                  TRBGFE3->GW8_QTDE ,;
                  TRBGFE3->F2_CLIENTE ,;
                  TRBGFE3->NOMECLIENTE ,;
                  TRBGFE3->GW8_DSITEM ,;
                  TRBGFE3->TIPO_FRETE ,;
                  TRBGFE3->GW1_QTVOL,;
                  TRBGFE3->GW1_NRROM ,;
                  TRBGFE3->GW1_ROMTV ,;
                  TRBGFE3->CIDADE_ORIGEM , TRBGFE3->CIDADE_DESTINO, TRBGFE3->F2_EST , TRBGFE3->VAL_ROM , TRBGFE3->GW3_NRDF ,;
                  StoD(TRBGFE3->GW3_DTEMIS) , StoD(TRBGFE3->GW3_DTENT) , TRBGFE3->GW3_VLDF , TRBGFE3->SITUACAO , StoD(TRBGFE3->E2_VENCREA) , _VlrRet[1] , _VlrRet[2]})
    */ //Fim    

	//Adiciona no array TRBGFE3->GV3_DSTPVC /TRBGFE3->GW1_ROMTV/ GUB_DSCLFR	
	Aadd(_aItens,{TRBGFE3->GW1_FILIAL ,;
	              StoD(TRBGFE3->GW1_DTEMIS) ,;
	              TRBGFE3->PLACA_BAU ,;
	              _cPlcCav ,;
	              TRBGFE3->GU3_NMEMIT ,;
	              TRBGFE3->GW1_NRDC ,;
                  TRBGFE3->F2_VALBRUT ,;
                  TRBGFE3->GW8_QTDE ,;
                  TRBGFE3->F2_CLIENTE ,;
                  TRBGFE3->NOMECLIENTE ,;
                  TRBGFE3->GW8_DSITEM ,;
                  TRBGFE3->TIPO_FRETE ,;
                  TRBGFE3->GW1_QTVOL,;
                  TRBGFE3->GW1_NRROM ,;
                  TRBGFE3->GUB_DSCLFR ,;
                  TRBGFE3->CIDADE_ORIGEM , TRBGFE3->CIDADE_DESTINO, TRBGFE3->F2_EST , TRBGFE3->VAL_ROM , TRBGFE3->GW3_NRDF ,;
                  StoD(TRBGFE3->GW3_DTEMIS) , StoD(TRBGFE3->GW3_DTENT) , TRBGFE3->GW3_VLDF , TRBGFE3->SITUACAO , StoD(TRBGFE3->E2_VENCREA) , _VlrRet[1] , _VlrRet[2]})
     //Fim - Sidnei              

	//Proximo Registro
	TRBGFE3->(dbSkip())
	
End

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GFE03GMC ³ Autor ³ Ricardo Lima          ³ Data ³ 12.09.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valores comparativo - GM Costa   						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User function GFE03GMC( GW1FILIAL , GU7GU7NRCID , GU7DGU7NRCID )

Local VlrPdFrt := {}

If Select("TRBGU3") > 0
	TRBGU3->(dbCloseArea())
EndIf

_cQuery := " SELECT GU3_CDEMIT "
_cQuery += " FROM " + RetSqlName("GU3") + " " 
_cQuery += " WHERE GU3_IDFED = '23654551000174' AND GU3_FORN = '1' " 
_cQuery += " AND GU3_FILIAL = '" + GW1FILIAL + "' AND D_E_L_E_T_ = ' ' "

_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBGU3",.T.,.T.)
 
If Select("TRBFRT") > 0
	TRBFRT->(dbCloseArea())
EndIf

_cQuery := " SELECT GV9_FILIAL, GV9_CDEMIT, GV9_NRTAB, GV8_NRNEG, GV1_CDFXTV, GV8_NRROTA, GV8_NRCIOR, GV8_NRCIDS, GV1_CDCOMP, GV1_VLUNIN, GV9_CDCLFR, GV9_CDTPOP "
_cQuery += "  FROM ALUMINIO.GV8010 GV8 "
_cQuery += "  INNER JOIN ALUMINIO.GV1010 GV1 ON GV1_FILIAL=GV8_FILIAL AND GV1_CDEMIT=GV8_CDEMIT AND GV1_NRTAB=GV8_NRTAB AND GV1_NRNEG=GV8_NRNEG AND GV1_NRROTA=GV8_NRROTA AND GV1.D_E_L_E_T_ = ' ' "
_cQuery += "  INNER JOIN ALUMINIO.GV9010 GV9 ON GV9_FILIAL=GV1_FILIAL AND GV9_CDEMIT=GV1_CDEMIT AND GV9_NRTAB=GV1_NRTAB AND GV9_NRNEG=GV1_NRNEG AND GV9.D_E_L_E_T_ = ' ' "
_cQuery += "  WHERE GV8_CDEMIT = '" + TRBGU3->GU3_CDEMIT + "' AND GV8_NRCIOR = '" + GU7GU7NRCID + "' AND GV8_NRCIDS = '" + GU7DGU7NRCID + "' "
_cQuery += "  AND GV9_DTVALI <= '" + DTOS( Date() ) + "' AND GV9_DTVALF >= '" + DTOS( Date() ) + "' "
_cQuery += "  AND GV1_CDFXTV = '0001' "
_cQuery += "  AND GV8_NRNEG IN (SELECT max(GV8_NRNEG) "
_cQuery += "  FROM ALUMINIO.GV8010 GV8 " 
_cQuery += "  INNER JOIN ALUMINIO.GV1010 GV1 ON GV1_FILIAL=GV8_FILIAL AND GV1_CDEMIT=GV8_CDEMIT AND GV1_NRTAB=GV8_NRTAB AND GV1_NRNEG=GV8_NRNEG AND GV1_NRROTA=GV8_NRROTA AND GV1.D_E_L_E_T_ = ' ' "
_cQuery += "  INNER JOIN ALUMINIO.GV9010 GV9 ON GV9_FILIAL=GV1_FILIAL AND GV9_CDEMIT=GV1_CDEMIT AND GV9_NRTAB=GV1_NRTAB AND GV9_NRNEG=GV1_NRNEG AND GV9.D_E_L_E_T_ = ' ' "
_cQuery += "  WHERE GV8_CDEMIT = '" + TRBGU3->GU3_CDEMIT + "' AND GV8_NRCIOR = '" + GU7GU7NRCID + "' AND GV8_NRCIDS = '" + GU7DGU7NRCID + "' "
_cQuery += "  AND GV9_DTVALI <= '" + DTOS( Date() ) + "' AND GV9_DTVALF >= '" + DTOS( Date() ) + "' "
_cQuery += "  AND GV8.D_E_L_E_T_ = ' ' ) "
_cQuery += "  AND GV8_FILIAL = '" + GW1FILIAL + "' "
_cQuery += "  AND GV8.D_E_L_E_T_ = ' '  "
_cQuery += " ORDER BY GV9_FILIAL, GV9_CDEMIT, GV9_NRTAB, GV8_NRNEG DESC, GV1_CDFXTV "

_cQuery := ChangeQuery(_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBFRT",.T.,.T.)

while TRBFRT->( !Eof() )     
    
	aadd( VlrPdFrt , TRBFRT->GV1_VLUNIN )

 Dbskip()
end

if len(VlrPdFrt) = 0
	VlrPdFrt := {0,0}
endif

Return(VlrPdFrt)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GFE03EXC ³ Autor ³ Ricardo Lima          ³ Data ³ 12.09.16 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exporta dados para MSExcel								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GFE03EXC()

//Variaveis locais
Local _aCabec := {}

//Valida se MSExcel esta instalado
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Monta o cabecalho
_aCabec := { "Filial","Data Saída","Placa Baú","Placa Cavalo","Transportadora","Nota Fiscal","Valor NF","Quantidade","Cod Cliente","Nome Cliente","Descrição","Tipo Frete","Qtd Pallets","Romaneio",;
             "Tipo Veiculo","Cidade Origem","Cidade Destino","UF","Valor Romaneio","CTE","Data Emissão","Data Entrada","Valor Final CTE","Status","Vencimento","Frete Orçado","Pedagio Orçado"}

//Abre MSExcel com os dados
DlgToExcel({ { "ARRAY" , , _aCabec , _aItens } }) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³ Ricardo Lima          ³ Data ³12/09/16  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

//Perguntas
aAdd(_aRegs,{_cPerg,"01","Da Data    ?","","","MV_CH1","D",8,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"02","Ate Data   ?","","","MV_CH2","D",8,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{_cPerg,"03","Da Filial  ?","","","MV_CH3","C",2,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","","",""})
aAdd(_aRegs,{_cPerg,"04","Ate Filial ?","","","MV_CH4","C",2,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","","",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aArea)

Return()
#include "rwmake.ch"
/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ WRFAT03  บAutor  ณ  Eduardo Arcieri   บ Data ณ 27/03/2003  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Posicao de Vendas                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Armando-02/12/2003-Migracao de versao 508 p/ 609.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ

000001468
24/02/2011
000001960

*/
User Function WRfat03()



/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ WRFAT03  บAutor  ณ  Eduardo Arcieri   บ Data ณ 27/03/2003  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relatorio de Posicao de Vendas                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบAlteracao ณ Armando-02/12/2003-Migracao de versao 508 p/ 609.          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ

000001468
24/02/2011
000001960

*/

SetPrvt("CDESC1,CDESC2,CDESC3,CSTRING,IMPRIME,CFILTRO")
SetPrvt("TAMANHO,LIMITE,TITULO,NOMEPROG,NTIPO,ARETURN")
SetPrvt("CPERG,NLASTKEY,LI,M_PAG,WNREL,CABEC1,CABEC2,")
SetPrvt("CCOND,CKEY,TITULO1")
SetPrvt("CBCONT,CBTXT,")
SetPrvt("_nftQUANT,_nftPCOTOTAL,_nftVALIPI,_nftVALICMS,_nftVALCOFIS,_nftVALLIQ,_nftCUSTOTAL")
SetPrvt("_ndvQUANT,_ndvPCOTOTAL,_ndvVALIPI,_ndvVALICMS,_ndvVALCOFIS,_ndvVALLIQ,_ndvCUSTOTAL,_ndv1VALSTICMS,_nftVALST_ICMS,_ndvVALST_ICMS,_nVALST_ICMS")


///MsgBox("PRIMA VERSรO DE VALIDAวรO.............  As seguintes modifica็๕es foram implementadas: 1-Nas saํdas o Campo  VAL.LIQ. vai representar:  (PCO.TOTAL – IPI – ICMS- PIS/COF – ICMS ST) = VAL.LIQ       2. Nas entradas de Devolu็ใo todos os impostos vใo fazer parte do valor PCO.TOTAL, ou seja hoje o relat๓rio nใo estแ trazendo o valor do ICMS ST no PCO.TOTAL.")

// Define Variaveis
imprime   := .F.
cbcont    := 0
cbtxt     := 0
cDesc1    := "Posicao de vendas"
cDesc2    := ""
cDesc3    := ""
cString   := "SD2"
cFiltro   := ""
tamanho   := "G"
titulo    := "Posicao de vendas"
nomeprog  := "WRFAT03"
aReturn   := {"Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
cPerg     := "FATC03"
wnrel     := "WRFAT03"
limite    := 231
nTipo     := 0
nLastKey  := 0
li        := 80
m_pag     := 1

// Parametros do relatorio
// mv_par01:    [De data                ]
// mv_par02:    [Ate data               ]
// mv_par03:    [Produto                ]
// mv_par04:    [Ate Produto            ]
// mv_par05:    [Cliente                ]
// mv_par06:    [Loja                   ]
// mv_par07:    [Ordem do relatorio     ] ---->>> [1 - Produto] [2 - Cliente ] [3 - NF]
// mv_par08:    [Inclui devolucao       ] ---->>> [1 - Vendas ] [2 - Compras] [3 - Ambas] [4 - Sem Devolucao]
// mv_par09:    [Filial                 ]
// mv_par10:    [Real ou Dolar          ]
// mv_par11:    [TES Financeiro ou Ambas]
// mv_par12:    [TES Venda ou Ambas     ]
// mv_par13:    [Base ou Calculo        ]
// mv_par14:    [Produto ForeCast       ] ---->>> [1 - Sim ] [2 - Nao]

AjustaSX1()

pergunte(cPerg,.T.)

wnrel := setprint(cString, wnrel,cPerg, @Titulo, cDesc1, cDesc2, cDesc3, .F.,, .T., Tamanho)

if nLastkey == 27
	return
endif

setdefault(aReturn, cString)

if nLastkey == 27
	return
endif

rptstatus({|lEnd| rptdetail(@lEnd, wnRel, cString)}, Titulo)

set device to screen

if aReturn[5] == 1
	set printer to
	dbcommitall()
	ourspool(wnrel)
endif

ms_flush()

return

/*
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณ RPTDETAIL บAutor  ณ  Eduardo Arcieri   บ Data ณ 27/03/2003  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                             บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
*/
Static Function rptdetail(lEnd, wnRel, cString)

Local _cTipo := ""

setprvt("_NQUANT,_NPCOVENDA,_NPCOTOTAL")
setprvt("_NVALIPI,_NVALICMS,_NVALCOFIS,_NVALLIQ,_NCUSTOTAL,")
setprvt("_NTOTVALLIQ,_NVALCOFINS,TITULO1")

cabec1     := "VALORES EM " + iif(mv_par10==2, "DOLARES", "REAIS")
//cabec2     := "PRODUTO          DESCRICAO                     CLIENTE RAZAO/NOME               TES CFO  N.F.   DATA           QUANT.  PCO.UNIT.     PCO.TOTAL          IPI         ICMS     PIS/COF.      VAL.LIQ.     CUS.TOTAL  NF.ORI"
//  cabec2     := "PRODUTO          DESCRICAO                     CLIENTE RAZAO/NOME            TES CFO     N.F.   DATA           QUANT.  PCO.UNIT.     PCO.TOTAL          IPI         ICMS     PIS/COF.      VAL.LIQ.     CUS.TOTAL  NF.ORI"
//  cabec2     := "PRODUTO          DESCRICAO             CLIENTE RAZAO/NOME            TES CFO       N.F.     DATA       QUANT.       PCO.UNIT.     PCO.TOTAL       IPI       ICMS   PIS/COF.   ICM ST       VAL.LIQ.     CUS.TOTAL  NF.ORI"
  cabec2     := "PRODUTO          DESCRICAO             CLIENTE RAZAO/NOME            TES CFO       N.F.     DATA       QUANT.    PCO.UNIT.    PCO.TOTAL         IPI        ICMS     PIS/COF.    ICM ST      VAL.LIQ.    CUS.TOTAL  NF.ORI"

//             01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//             0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//             XXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXX XXXXXXXXXXXXXXXXXXXXXXX  XXX XXXX XXXXXX  99/99/9999 999,999.99  999,999.99 99,999,999.99 999,999.99 999,999.99 999,999.99 99,999,999.99 99,999,999.99  123456

titulo1 := "Posicao de vendas"
titulo1 += " - Periodo de " + dtoc(mv_par01) + " ate " + dtoc(mv_par02)
titulo1 += iif(mv_par07 == 1, " - Ordem Produto", iif(mv_par07 == 2, " - Ordem Cliente", " - Nota Fiscal"))
titulo1 += iif(mv_par08 == 1, " - Com Devolucao de Vendas", iif(mv_par08 == 2, " - Com Devolucao de Compras", ;
			  iif(mv_par08 == 3, " - Com Devolucao de Compras e Vendas"," - Sem Devolucao teste")))

// Estrutura da area temporaria
_aStru := {}
aadd(_aStru, {"TIPOREG", "C", 20                     , 0})
aadd(_aStru, {"COD"    , "C", tamsx3("D2_COD")[1]    , tamsx3("D2_COD")[2]})
aadd(_aStru, {"DESCR"  , "C", tamsx3("B1_DESC")[1]   , tamsx3("B1_DESC")[2]})
aadd(_aStru, {"CLIENTE", "C", tamsx3("D2_CLIENTE")[1], tamsx3("D2_CLIENTE")[2]})
aadd(_aStru, {"LOJA"   , "C", tamsx3("D2_LOJA")[1]   , tamsx3("D2_LOJA")[2]})
aadd(_aStru, {"NOME"   , "C", tamsx3("A1_NREDUZ")[1] , tamsx3("A1_NREDUZ")[2]})
aadd(_aStru, {"TES"    , "C", tamsx3("D2_TES")[1]    , tamsx3("D2_TES")[2]})
aadd(_aStru, {"CF"     , "C", tamsx3("D2_CF")[1]     , tamsx3("D2_CF")[2]})
aadd(_aStru, {"DOC"    , "C", tamsx3("D2_DOC")[1]    , tamsx3("D2_DOC")[2]})
aadd(_aStru, {"EMISSAO", "D", tamsx3("D2_EMISSAO")[1], tamsx3("D2_EMISSAO")[2]})
aadd(_aStru, {"QUANT"  , "N", tamsx3("D2_QUANT")[1]  , tamsx3("D2_QUANT")[2]})
aadd(_aStru, {"PRECO"  , "N", tamsx3("D2_PRCVEN")[1] , tamsx3("D2_PRCVEN")[2]})
aadd(_aStru, {"TOTAL"  , "N", tamsx3("D2_TOTAL")[1]  , tamsx3("D2_TOTAL")[2]})
aadd(_aStru, {"VALIPI" , "N", tamsx3("D2_VALIPI")[1] , tamsx3("D2_VALIPI")[2]})
aadd(_aStru, {"VALICM" , "N", tamsx3("D2_VALICM")[1] , tamsx3("D2_VALICM")[2]})
aadd(_aStru, {"PISCOF" , "N", tamsx3("D2_VALICM")[1] , tamsx3("D2_VALICM")[2]})
aadd(_aStru, {"LIQUIDO", "N", tamsx3("D2_TOTAL")[1]  , tamsx3("D2_TOTAL")[2]})
aadd(_aStru, {"CUSTO"  , "N", tamsx3("D2_CUSTO1")[1] , tamsx3("D2_CUSTO1")[2]})
aadd(_aStru, {"NFORI"  , "C", tamsx3("D2_NFORI")[1]  , tamsx3("D2_NFORI")[2]})
aadd(_aStru, {"FRETE"  , "N", tamsx3("D2_VALFRE")[1] , tamsx3("D2_VALFRE")[2]})

// Seleciona as notas fiscais de saida
_cQuery := "SELECT '00-FATURAMENTO' AS TIPOREG, SD2.D2_COD AS COD, SB1.B1_DESC AS DESCR, SD2.D2_CLIENTE AS CLIENTE, "
_cQuery +=        "SD2.D2_LOJA AS LOJA, SA1.A1_NREDUZ AS NOME, SD2.D2_TES AS TES, SD2.D2_CF AS CF, "
_cQuery +=        "SD2.D2_DOC AS DOC, SD2.D2_EMISSAO AS EMISSAO, SD2.D2_QUANT AS QUANT, SD2.D2_PRCVEN AS PRECO,  "
_cQuery +=        "(SD2.D2_TOTAL + SD2.D2_VALIPI + SD2.D2_VALFRE + SD2.D2_ICMSRET) AS TOTAL, SD2.D2_VALIPI AS VALIPI, SD2.D2_VALICM AS VALICM, SD2.D2_ICMSRET AS VALICMSRET, SD2.D2_VALFRE AS VALFRE "
_cQuery +=        "CASE " 
_cQuery +=           "WHEN SD2.D2_EMISSAO < '20010131' THEN ((SD2.D2_TOTAL * 2.65) /100) "
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20010201' AND SD2.D2_EMISSAO <= '20040131' THEN ((SD2.D2_TOTAL * 3.65) /100) "
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20040131' AND SD2.D2_EMISSAO <= '20101231' THEN ((SD2.D2_TOTAL * 9.25) /100) "
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20110101'  THEN ((SD2.D2_TOTAL * 3.65) /100) "
_cQuery +=        "END AS PISCOF, " 

_cQuery +=        "CASE "


_cQuery +=           "WHEN SD2.D2_EMISSAO <  '20010131'                                  THEN (SD2.D2_TOTAL - (SD2.D2_VALICM + ((SD2.D2_TOTAL * 2.65) / 100))) "
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20010201' AND SD2.D2_EMISSAO <= '20040131' THEN (SD2.D2_TOTAL - (SD2.D2_VALICM + ((SD2.D2_TOTAL * 3.65) / 100))) "
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20040131' AND SD2.D2_EMISSAO <= '20101231' THEN (SD2.D2_TOTAL - (SD2.D2_VALICM + ((SD2.D2_TOTAL * 9.25) / 100))) "


// Prima 20120831 	Original INICIO
// _cQuery +=        "WHEN SD2.D2_EMISSAO >= '20110101'  THEN (SD2.D2_TOTAL + SD2.D2_VALIPI +  SD2.D2_ICMSRET) - (SD2.D2_VALICM + SD2.D2_ICMSRET)  "
// Prima 20120831 	Original FIM
_cQuery +=           "WHEN SD2.D2_EMISSAO >= '20110101'  THEN (SD2.D2_TOTAL + SD2.D2_VALIPI +  SD2.D2_ICMSRET + SD2.D2_VALFRE - (SD2.D2_VALIPI + SD2.D2_VALICM +  SD2.D2_ICMSRET + SD2.D2_VALFRE + ((SD2.D2_TOTAL * 3.65) /100)))  "
_cQuery +=        "END AS LIQUIDO, "

_cQuery +=        "SD2.D2_CUSTO1 AS CUSTO, SD2.D2_NFORI AS NFORI, SD2.R_E_C_N_O_ AS REC "
_cQuery += "FROM " + retsqlname("SD2") + " SD2, " + retsqlname("SA1") + " SA1, "
_cQuery +=           retsqlname("SB1") + " SB1, " + retsqlname("SF4") + " SF4 "
_cQuery += "WHERE SD2.D_E_L_E_T_ <> '*' "
_cQuery +=   "AND SD2.D2_FILIAL = '" + xfilial("SD2") + "' "
_cQuery +=   "AND SD2.D2_EMISSAO BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' "
_cQuery +=   "AND SD2.D2_COD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
//_cQuery +=   "AND SD2.D2_COD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
_cQuery +=   Iif(MV_par14==1,"AND (SB1.B1_PRODPPR <> '') AND SB1.B1_TIPO = 'PA' ", "")


if ! empty(mv_par05 + mv_par06)
	_cQuery += "AND SD2.D2_CLIENTE = '" + mv_par05 + "' "
	_cQuery += "AND SD2.D2_LOJA = '" + mv_par06 + "' "
endif

if mv_par08 == 2 .or. mv_par08 == 3
	_cTipo += "'D', "
endif

if mv_par08 == 1 .or. mv_par08 == 3 .or. mv_par08 == 4
	_cTipo += "'N', 'C', 'I', 'P', 'B'"
endif

_cQuery +=   "AND SD2.D2_TIPO IN (" + _cTipo + ") "
_cQuery +=   "AND SB1.D_E_L_E_T_ <> '*' "
_cQuery +=   "AND SB1.B1_FILIAL = '" + xfilial("SB1") + "' "
_cQuery +=   "AND SB1.B1_COD = SD2.D2_COD "
_cQuery +=   "AND SA1.D_E_L_E_T_ <> '*' "
_cQuery +=   "AND SA1.A1_FILIAL = '" + xfilial("SA1") + "' "
_cQuery +=   "AND SA1.A1_COD  = SD2.D2_CLIENTE "
_cQuery +=   "AND SA1.A1_LOJA = SD2.D2_LOJA "
_cQuery +=   "AND SF4.D_E_L_E_T_ <> '*' "
_cQuery +=   "AND SF4.F4_FILIAL = '" + xfilial("SF4") + "' "
_cQuery +=   "AND SF4.F4_CODIGO = SD2.D2_TES "


if mv_par11 == 1
	_cQuery += "AND SF4.F4_DUPLIC = 'S' "
endif

if mv_par12 == 1
	_cQuery += "AND SF4.F4_TESVEN = 'S' "
endif




// Tratando devolucao de Vendas
if mv_par08 == 1 .or. mv_par08 == 3
	// Seleciona as notas fiscais de saida
	_cQuery += " UNION "
	_cQuery += " SELECT '99-DEVOLUCAO' AS TIPOREG, " 
	_cQuery += "       SD1.D1_COD AS COD, "
	_cQuery += "   	   SB1.B1_DESC AS DESCR, "
	_cQuery += "       SD1.D1_FORNECE AS CLIENTE, "
	_cQuery += "       SD1.D1_LOJA AS LOJA, "
	_cQuery += "       SA1.A1_NREDUZ AS NOME, "
	_cQuery += "       SD1.D1_TES AS TES, " 
	_cQuery += "       SD1.D1_CF AS CF, "
	_cQuery += "       SD1.D1_DOC AS DOC, "
	_cQuery += "       SD1.D1_DTDIGIT AS EMISSAO, "
	_cQuery += "       -SD1.D1_QUANT AS QUANT, "
	_cQuery += "       -SD1.D1_VUNIT AS PRECO, "

// Prima 20120831 	Original INICIO
//	_cQuery += "       -(SD1.D1_TOTAL+SD1.D1_VALIPI) AS TOTAL, "
// Prima 20120831 	Original FIM
	_cQuery += "       -(SD1.D1_TOTAL + SD1.D1_VALIPI + SD1.D1_ICMSRET) AS TOTAL, "

	_cQuery += "       -(SD1.D1_VALIPI) AS VALIPI, "
	_cQuery += "       -(SD1.D1_VALICM) AS VALICM, "
	_cQuery += "       -(SD1.D1_ICMSRET) AS VALICMSRET, "

	_cQuery += "       CASE " 
	_cQuery += "          WHEN SD1.D1_DTDIGIT < '20010131' THEN -((SD1.D1_TOTAL * 2.65) /100) "
	_cQuery += "          WHEN SD1.D1_DTDIGIT >= '20010201'AND SD1.D1_DTDIGIT <= '20040131' THEN -((SD1.D1_TOTAL * 3.65) /100) "
	_cQuery += "          WHEN SD1.D1_DTDIGIT >= '20040131' AND SD1.D1_EMISSAO <= '20101231'THEN -((SD1.D1_TOTAL * 9.25) /100) "
    // Linha nova Prima incluiu
    _cQuery +=           "WHEN SD1.D1_DTDIGIT >= '20110101'  THEN ((SD1.D1_TOTAL * 3.65) /100) "
    // Linha nova Prima incluiu
	_cQuery += "       END AS PISCOF, "




	_cQuery += "       CASE "
	_cQuery += "          WHEN SD1.D1_DTDIGIT < '20010131' THEN -(SD1.D1_TOTAL - (SD1.D1_VALICM + ((SD1.D1_TOTAL * 2.65) / 100))) "
	_cQuery += "          WHEN SD1.D1_DTDIGIT >= '20010201' AND SD1.D1_DTDIGIT <= '20040131' THEN -(SD1.D1_TOTAL - (SD1.D1_VALICM + ((SD1.D1_TOTAL * 3.65) / 100))) "
	_cQuery += "          WHEN SD1.D1_DTDIGIT >= '20040131' AND SD1.D1_EMISSAO <= '20101231'  THEN -(SD1.D1_TOTAL - (SD1.D1_VALICM + ((SD1.D1_TOTAL * 9.25) / 100))) "
    // Linha nova Prima incluiu	
//  _cQuery +=           "WHEN SD1.D1_DTDIGIT >= '20110101'  THEN -(SD1.D1_TOTAL + SD1.D1_VALIPI + SD1.D1_VALICM + SD1.D1_ICMSRET - (SD1.D1_VALIPI + SD1.D1_VALICM+  SD1.D1_ICMSRET + ((SD1.D1_TOTAL * 3.65) / 100))) "
    _cQuery +=           "WHEN SD1.D1_DTDIGIT >= '20110101'  THEN -(SD1.D1_TOTAL + SD1.D1_VALIPI +                 SD1.D1_ICMSRET - (SD1.D1_VALIPI + SD1.D1_VALICM+  SD1.D1_ICMSRET + ((SD1.D1_TOTAL * 3.65) / 100))) "
    // Linha nova Prima incluiu	
	_cQuery += "       END AS LIQUIDO, "



	_cQuery += "       -(SD1.D1_CUSTO) AS CUSTO,  "
	_cQuery += "       SD1.D1_NFORI AS NFORI, SD1.R_E_C_N_O_ AS REC "
	_cQuery += " FROM " + retsqlname("SD1") + " SD1, " + retsqlname("SA1") + " SA1, "
	_cQuery +=           retsqlname("SB1") + " SB1, " + retsqlname("SF4") + " SF4 "
	_cQuery += " WHERE SD1.D_E_L_E_T_ <> '*' "
	_cQuery += " AND SD1.D1_FILIAL = '" + xfilial("SD1") + "' "
	_cQuery += " AND SD1.D1_TIPO = 'D' "
	_cQuery += " AND SD1.D1_DTDIGIT BETWEEN '" + dtos(mv_par01) + "' AND '" + dtos(mv_par02) + "' "
	_cQuery += " AND SD1.D1_COD BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
	_cQuery +=   Iif(MV_par14=1,"AND (SB1.B1_PRODPPR <> '') AND SB1.B1_TIPO = 'PA' ", "")

	if ! empty(mv_par05 + mv_par06)
		_cQuery += " AND SD1.D1_FORNECE = '" + mv_par05 + "' "
		_cQuery += " AND SD1.D1_LOJA = '" + mv_par06 + "' "
	endif

	_cQuery +=   " AND SB1.D_E_L_E_T_ <> '*' "
	_cQuery +=   " AND SB1.B1_FILIAL = '" + xfilial("SB1") + "' "
	_cQuery +=   " AND SB1.B1_COD = SD1.D1_COD "
	_cQuery +=   " AND SA1.D_E_L_E_T_ <> '*' "
	_cQuery +=   " AND SA1.A1_FILIAL = '" + xfilial("SA1") + "' "
	_cQuery +=   " AND SA1.A1_COD  = SD1.D1_FORNECE "
	_cQuery +=   " AND SA1.A1_LOJA = SD1.D1_LOJA "
	_cQuery +=   " AND SF4.D_E_L_E_T_ <> '*' "
	_cQuery +=   " AND SF4.F4_FILIAL = '" + xfilial("SF4") + "' "
	_cQuery +=   " AND SF4.F4_CODIGO = SD1.D1_TES "


// Bloco Abaixo foi canceladopela Prima 13/09/2012
//	if mv_par11 == 1
//		_cQuery +=   " AND SF4.F4_DUPLIC = 'S' "
//	endif
//
//	if mv_par12 == 1
//		_cQuery +=   " AND SF4.F4_TESVEN = 'S' "
//	endif

endif

// mv_par07:    [Ordem do relatorio     ] ---->>> [1 - Produto] [2 - Cliente ] [3 - NF]
If mv_par07 == 1
  _cQuery += " ORDER BY TIPOREG, COD, CLIENTE, DOC "
ElseIf mv_par07 == 2
  _cQuery += " ORDER BY TIPOREG, CLIENTE, COD, DOC "
ElseIf mv_par07 == 3
  _cQuery += " ORDER BY TIPOREG, DOC, CLIENTE, COD "
Endif

// Abre arquivo temporaio
dbusearea(.T., "TOPCONN", tcgenqry(,, _cQuery), "TRB", .T., .T.)

// Define o nome e formato do campo
for _nSeq := 1 to len(_aStru)
  	if _aStru[_nSeq][2] != "C"
     	tcsetfield("TRB", _aStru[_nSeq][1], _aStru[_nSeq][2], _aStru[_nSeq][3], _aStru[_nSeq][4])
   endif
next _nSeq

// Impressao
dbselectarea("TRB")
dbgotop()
setregua(lastrec())

//Faturamento
_nftQUANT    := 0
_nftPCOTOTAL := 0
_nftVALIPI   := 0
_nftVALICMS  := 0
_nftVALCOFIS := 0
_nftVALLIQ   := 0
_nftCUSTOTAL := 0

//Devolucao
_ndvQUANT    := 0
_ndvPCOTOTAL := 0
_ndvVALIPI   := 0
_ndvVALICMS  := 0
_ndvVALCOFIS := 0
_ndv1VALSTICMS	:= 0
_ndvVALLIQ   := 0
_ndvCUSTOTAL := 0

_nftVALST_ICMS := 0
_ndvVALST_ICMS := 0
_nVALST_ICMS	:= 0




//Saldo
_nQUANT    := 0
_nPCOTOTAL := 0
_nVALIPI   := 0
_nVALICMS  := 0
_nVALCOFIS := 0
_nVALLIQ   := 0
_nCUSTOTAL := 0

while ! eof()
	incregua()

	li++
	if li > 56
		Cabec(titulo1, cabec1, cabec2, nomeprog, tamanho)
	endif

///*
//	@ li, 00 psay TRB->COD                                   // Produto
//	@ li, 17 psay substr(TRB->DESCR, 1, 28)                  // Descricao do produto
//	@ li, 47 psay TRB->CLIENTE                               // Cliente
//	@ li, 55 psay substr(TRB->NOME, 1, 20)                   // Razao cliente
//	@ li, 77 psay TRB->TES                                   // TES		//	@ li, 80 psay TRB->TES                                   // TES
//	@ li, 81 psay TRB->CF                                    // CFO		//	@ li, 84 psay TRB->CF                                    // CFO
//	@ li, 86 psay TRB->DOC                                   // NF		//	@ li, 89 psay TRB->DOC                                   // NF
//	@ li, 96 psay TRB->EMISSAO                               // Emissao
//	@ li,107 psay TRB->QUANT   picture "@E 999,999.99"       // Quantidade
//	@ li,118 psay TRB->PRECO   picture "@E 999,999.99"       // Preco Unitario
//	@ li,129 psay TRB->TOTAL   picture "@E 99,999,999.99"    // Total
//	@ li,143 psay TRB->VALIPI  picture "@E 9,999,999.99"       // IPI
//	@ li,156 psay TRB->VALICM  picture "@E 9,999,999.99"       // ICMS
//	@ li,169 psay TRB->PISCOF  picture "@E 9,999,999.99"       // PIS/COFINS

//	@ li,182 psay TRB->LIQUIDO picture "@E 99,999,999.99"    // Valor Liquido
//	@ li,196 psay TRB->CUSTO   picture "@E 99,999,999.99"    // Custo Total
//	@ li,211 psay TRB->NFORI                                 // NF Origem
//*/
	
	@ li, 00 psay TRB->COD                                   // Produto
	@ li, 17 psay substr(TRB->DESCR, 1, 20)                  // Descricao do produto
	@ li, 39 psay TRB->CLIENTE                               // Cliente
	@ li, 47 psay substr(TRB->NOME, 1, 20)                   // Razao cliente
	@ li, 69 psay TRB->TES                                   // TES		//	@ li, 80 psay TRB->TES                                   // TES
	@ li, 73 psay TRB->CF                                    // CFO		//	@ li, 84 psay TRB->CF                                    // CFO
	@ li, 78 psay TRB->DOC                                   // NF		//	@ li, 89 psay TRB->DOC                                   // NF
	@ li, 89 psay TRB->EMISSAO                               // Emissao
	@ li,099 psay TRB->QUANT   picture "@E 999,999.99"       // Quantidade
	@ li,111 psay TRB->PRECO   picture "@E 999,999.99"       // Preco Unitario
	@ li,122 psay TRB->TOTAL   picture "@E 99,999,999.99"    // Total
	@ li,136 psay TRB->VALIPI  picture "@E 9999,999.99"       // IPI
	@ li,148 psay TRB->VALICM  picture "@E 9999,999.99"       // ICMS
	@ li,160 psay TRB->PISCOF  picture "@E 9999,999.99"       // PIS/COFINS
	@ li,172 psay TRB->VALICMSRET  picture "@E 999,999.99"       // icms st
    @ li,183 psay TRB->LIQUIDO picture "@E 99,999,999.99"    // Valor Liquido
	@ li,196 psay TRB->CUSTO   picture "@E 99,999,999.99"    // Custo Total
	@ li,211 psay TRB->NFORI                                 // NF Origem
	
	// Totalizadores
    If SUBSTR(TIPOREG,1,2) = '00'     //Faturamento
	   _nftQUANT    += TRB->QUANT
	   _nftPCOTOTAL += TRB->TOTAL
	   _nftVALIPI   += TRB->VALIPI
	   _nftVALICMS  += TRB->VALICM
	   _nftVALCOFIS += TRB->PISCOF
  	   _nftVALLIQ   += TRB->LIQUIDO
	   _nftCUSTOTAL += TRB->CUSTO 
       _nftVALST_ICMS += TRB->VALICMSRET	   
    ElseIF SUBSTR(TIPOREG,1,2) = '99' //Devolucao
	   _ndvQUANT    += TRB->QUANT
	   _ndvPCOTOTAL += TRB->TOTAL
	   _ndvVALIPI   += TRB->VALIPI
	   _ndvVALICMS  += TRB->VALICM
	   _ndvVALCOFIS += TRB->PISCOF
       _ndvVALLIQ   += TRB->LIQUIDO
	   _ndvCUSTOTAL += TRB->CUSTO
       _ndvVALST_ICMS += TRB->VALICMSRET
    Endif   
	//Saldo
	_nQUANT    += TRB->QUANT
	_nPCOTOTAL += TRB->TOTAL
	_nVALIPI   += TRB->VALIPI
	_nVALICMS  += TRB->VALICM
	_nVALCOFIS += TRB->PISCOF
    _nVALLIQ   += TRB->LIQUIDO
	_nCUSTOTAL += TRB->CUSTO
	_nVALST_ICMS += TRB->VALICMSRET
	dbskip()	
enddo

li += 2
if li > 56
	Cabec(titulo1, cabec1, cabec2, nomeprog, tamanho)
endif

/*//Faturamento
//             12345678901234567890123456789 
@ li,001 psay "Faturamento Total do Periodo:"
@ li,107 psay _nftQUANT    picture "@E 999,999.99"      // Quantidade
@ li,129 psay _nftPCOTOTAL picture "@E 99,999,999.99"   // Total
@ li,143 psay _nftVALIPI   picture "@E 9,999,999.99"      // IPI
@ li,156 psay _nftVALICMS  picture "@E 9,999,999.99"      // ICMS
@ li,169 psay _nftVALCOFIS picture "@E 9,999,999.99"      // PIS/COFINS
@ li,182 psay _nftVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _nftCUSTOTAL picture "@E 99,999,999.99"   // Custo Total
li++

//devolu็ใo
//             12345678901234567890123456789 
@ li,001 psay "Devolucao Total do Periodo..:"
@ li,107 psay _ndvQUANT    picture "@E 999,999.99"      // Quantidade
@ li,129 psay _ndvPCOTOTAL picture "@E 99,999,999.99"   // Total
@ li,143 psay _ndvVALIPI   picture "@E 9,999,999.99"      // IPI
@ li,156 psay _ndvVALICMS  picture "@E 9,999,999.99"      // ICMS
@ li,169 psay _ndvVALCOFIS picture "@E 9,999,999.99"      // PIS/COFINS
@ li,182 psay _ndvVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _ndvCUSTOTAL picture "@E 99,999,999.99"   // Custo Total
li++
li++

//Saldo
//             12345678901234567890123456789 
@ li,001 psay "Saldo Total do Periodo......:"
@ li,107 psay _nQUANT    picture "@E 999,999.99"      // Quantidade
@ li,129 psay _nPCOTOTAL picture "@E 99,999,999.99"   // Total
@ li,143 psay _nVALIPI   picture "@E 9,999,999.99"      // IPI
@ li,156 psay _nVALICMS  picture "@E 9,999,999.99"      // ICMS
@ li,169 psay _nVALCOFIS picture "@E 9,999,999.99"      // PIS/COFINS
@ li,182 psay _nVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _nCUSTOTAL picture "@E 99,999,999.99"   // Custo Total
*/

//Faturamento
//             12345678901234567890123456789 
@ li,001 psay "Faturamento Total do Periodo:"
@ li,099 psay _nftQUANT      picture "@E 999,999.99"      // Quantidade
@ li,122 psay _nftPCOTOTAL   picture "@E 99,999,999.99"   // Total
@ li,136 psay _nftVALIPI     picture "@E 9999,999.99"      // IPI
@ li,148 psay _nftVALICMS    picture "@E 9999,999.99"      // ICMS
@ li,160 psay _nftVALCOFIS   picture "@E 9999,999.99"      // PIS/COFINS
@ li,172 psay _nftVALST_ICMS picture "@E 999,999.99"      // ICMS ST
@ li,183 psay _nftVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _nftCUSTOTAL   picture "@E 99,999,999.99"   // Custo Total
li++

//devolu็ใo
//             12345678901234567890123456789 
@ li,001 psay "Devolucao Total do Periodo..:"
@ li,099 psay _ndvQUANT      picture "@E 999,999.99"      // Quantidade
@ li,122 psay _ndvPCOTOTAL   picture "@E 99,999,999.99"   // Total
@ li,136 psay _ndvVALIPI     picture "@E 9999,999.99"      // IPI
@ li,148 psay _ndvVALICMS    picture "@E 9999,999.99"      // ICMS
@ li,160 psay _ndvVALCOFIS   picture "@E 9999,999.99"      // PIS/COFINS
@ li,172 psay _ndvVALST_ICMS picture "@E 999,999.99"      // ICMS ST
@ li,183 psay _ndvVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _ndvCUSTOTAL   picture "@E 99,999,999.99"   // Custo Total
li++
li++

//Saldo
//             12345678901234567890123456789 
@ li,001 psay "Saldo Total do Periodo......:"
@ li,099 psay _nQUANT    picture "@E 999,999.99"      // Quantidade
@ li,122 psay _nPCOTOTAL picture "@E 99,999,999.99"   // Total
@ li,136 psay _nVALIPI   picture "@E 9999,999.99"      // IPI
@ li,148 psay _nVALICMS  picture "@E 9999,999.99"      // ICMS
@ li,160 psay _nVALCOFIS picture "@E 9999,999.99"      // PIS/COFINS
@ li,172 psay _nVALST_ICMS picture "@E 999,999.99"      // ICMS ST
@ li,183 psay _nVALLIQ 	 picture "@E 99,999,999.99"   // Valor Liquido
@ li,196 psay _nCUSTOTAL picture "@E 99,999,999.99"   // Custo Total

roda(cbcont, cbtxt)

// Fecha area de trabalho temporaria
dbselectarea("TRB")
dbclosearea()

return




////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
Static Function AjustaSX1()

Local cAlias := alias()
Local aPerg  := {}
Local nI
Local nPerg

// Parametros do relatorio
// mv_par01:    [De data                ]
// mv_par02:    [Ate data               ]
// mv_par03:    [Produto                ]
// mv_par04:    [Ate Produto            ]
// mv_par05:    [Cliente                ]
// mv_par06:    [Loja                   ]
// mv_par07:    [Ordem do relatorio     ] ---->>> [1 - Produto] [2 - Cliente ] [3 - NF]
// mv_par08:    [Inclui devolucao       ] ---->>> [1 - Vendas ] [2 - Compras] [3 - Ambas] [4 - Sem Devolucao]
// mv_par09:    [Filial                 ]
// mv_par10:    [Real ou Dolar          ]
// mv_par11:    [TES Financeiro ou Ambas]
// mv_par12:    [TES Venda ou Ambas     ]
// mv_par13:    [Base ou Calculo        ]
// mv_par14:    [Produto ForeCast       ] ---->>> [1 - Sim ] [2 - Nao]

//           1     2                       3                       4                       5         6    7   8  9  10   11  12          13            14  15  16  17  18                19  20  21  22  23        24  25  26  27  28            29  30  31  32  33  34  35  36  37  38
aadd(aPerg, {"01", "De  data           ?", "De  data          ? ", "De  data          ? ", "mv_pa1", "D", 08, 0, 0, "G", "", "mv_par01", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"02", "Ate data           ?", "Ate Data          ? ", "Ate Data          ? ", "mv_pa2", "D", 08, 0, 0, "G", "", "mv_par02", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"03", "De  produto        ?", "De  produto       ? ", "De  produto       ? ", "mv_pa3", "C", 15, 0, 0, "G", "", "mv_par03", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"04", "Ate produto        ?", "Ate produto       ? ", "Ate produto       ? ", "mv_pa4", "C", 15, 0, 0, "G", "", "mv_par04", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"05", "Cliente            ?", "Cliente           ? ", "Cliente           ? ", "mv_pa5", "C", 06, 0, 0, "G", "", "mv_par05", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"06", "Loja               ?", "Loja              ? ", "Loja              ? ", "mv_pa6", "C", 02, 0, 0, "G", "", "mv_par06", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"07", "Ordem do Relatorio ?", "Ordem do Relatorio? ", "Ordem do Relatorio? ", "mv_pa7", "N", 01, 0, 0, "C", "", "mv_par07", "Produto   ", "", "", "", "", "Cliente       ", "", "", "", "", "NF    ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"08", "Inclui Devolucao   ?", "Inclui Devolucao  ? ", "Inclui Devolucao  ? ", "mv_pa8", "N", 01, 0, 0, "C", "", "mv_par08", "Vendas    ", "", "", "", "", "Compras       ", "", "", "", "", "Ambas ", "", "", "", "", "Sem Devolucao", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"09", "Filial             ?", "Filial            ? ", "Filial            ? ", "mv_pa9", "C", 02, 0, 0, "G", "", "mv_par09", "          ", "", "", "", "", "              ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"10", "Moeda              ?", "Moeda             ? ", "Moeda             ? ", "mv_paa", "N", 01, 0, 0, "C", "", "mv_par10", "Real      ", "", "", "", "", "Dolar         ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"11", "TES Financeiro     ?", "TES Financeiro    ? ", "TES Financiero    ? ", "mv_pab", "N", 01, 0, 0, "C", "", "mv_par11", "Financeiro", "", "", "", "", "Ambos         ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"12", "TES Venda          ?", "TES Venda         ? ", "TES Venda         ? ", "mv_pac", "N", 01, 0, 0, "C", "", "mv_par12", "Venda     ", "", "", "", "", "Ambos         ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"13", "Calculo do Imposto ?", "Calculo do Imposto? ", "Calculo do Imposto? ", "mv_pad", "N", 01, 0, 0, "C", "", "mv_par13", "Base      ", "", "", "", "", "Calculo Fiscal", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})
aadd(aPerg, {"14", "Apenas Forecast    ?", "Apenas Forecast   ? ", "Apenas Forecast   ? ", "mv_pae", "N", 01, 0, 0, "C", "", "mv_par14", "Sim       ", "", "", "", "", "Nao           ", "", "", "", "", "      ", "", "", "", "", "             ", "", "", "", "", "", "", "", "", "   ", ""})

nPerg := len(aPerg)

dbSelectArea("SX1")
dbSetOrder(1)
If dbseek("FATC03    ")
   dbSelectArea(cAlias)
   Return()
Endif   



for nI := 1 to nPerg
	if ! dbseek(cPerg + aPerg[nI][1])
		reclock("SX1", .T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := aPerg[nI][1]
		SX1->X1_PERGUNT := aPerg[nI][2]
		SX1->X1_PERSPA  := aPerg[nI][3]
		SX1->X1_PERENG  := aPerg[nI][4]
		SX1->X1_VARIAVL := aPerg[nI][5]
		SX1->X1_TIPO    := aPerg[nI][6]
		SX1->X1_TAMANHO := aPerg[nI][7]
		SX1->X1_DECIMAL := aPerg[nI][8]
		SX1->X1_PRESEL  := aPerg[nI][9]
		SX1->X1_GSC     := aPerg[nI][10]
		SX1->X1_VALID   := aPerg[nI][11]
		SX1->X1_VAR01   := aPerg[nI][12]
		SX1->X1_DEF01   := aPerg[nI][13]
		SX1->X1_DEFSPA1 := aPerg[nI][14]
		SX1->X1_DEFENG1 := aPerg[nI][15]
		SX1->X1_CNT01   := aPerg[nI][16]
		SX1->X1_VAR02   := aPerg[nI][17]
		SX1->X1_DEF02   := aPerg[nI][18]
		SX1->X1_DEFSPA2 := aPerg[nI][19]
		SX1->X1_DEFENG2 := aPerg[nI][20]
		SX1->X1_CNT02   := aPerg[nI][21]
		SX1->X1_VAR03   := aPerg[nI][22]
		SX1->X1_DEF03   := aPerg[nI][23]
		SX1->X1_DEFSPA3 := aPerg[nI][24]
		SX1->X1_DEFENG3 := aPerg[nI][25]
		SX1->X1_CNT03   := aPerg[nI][26]
		SX1->X1_VAR04   := aPerg[nI][27]
		SX1->X1_DEF04   := aPerg[nI][28]
		SX1->X1_DEFSPA4 := aPerg[nI][29]
		SX1->X1_DEFENG4 := aPerg[nI][30]
		SX1->X1_CNT04   := aPerg[nI][31]
		SX1->X1_VAR05   := aPerg[nI][32]
		SX1->X1_DEF05   := aPerg[nI][33]
		SX1->X1_DEFSPA5 := aPerg[nI][34]
		SX1->X1_DEFENG5 := aPerg[nI][35]
		SX1->X1_CNT05   := aPerg[nI][36]
		SX1->X1_F3      := aPerg[nI][37]
		SX1->X1_GRPSXG  := aPerg[nI][38]
		msunlock()
	endif
next nI

dbSelectArea(cAlias)

return



 

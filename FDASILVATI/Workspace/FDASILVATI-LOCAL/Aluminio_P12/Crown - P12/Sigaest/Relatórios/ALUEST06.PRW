#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUEST06  º Autor ³ Luiz Cesar Silva   º Data ³  28/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio Analise Movimentos de Estoque                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³ ALUEST06                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Estoque/custos                                             º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador    ³ Data   ³CHAMADO³ Motivo da Alteracao                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar³12/06/13³272300 ³Inclusao de colunas no relatorio      ³±±
±±³Fernando Avelar³01/07/13³272300 ³Inclusao da coluna almoxarifado       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEST06

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cDesc1         := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2         := "de acordo com os parametros informados pelo usuario."
Local _cDesc3         := "Analise de Movimentos de Estoque"
Local _cPict          := ""
Local _titulo       := "Analise de Movimentos de Estoque"
Local _nLin         := 80
Local _Cabec1       := "" 
Local _Cabec2       := ""     
Local _imprime      := .T.
Local _aOrd := {}
Local _cQuery
Local _aStru        := {}

Private _cdatai
Private _cdataf
Private _apos        := {}
Private _cCabec      := ""
Private _aDados      := {}
Private _cAlmox := "01"
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private CbTxt        := ""
Private limite           := 80
Private tamanho          := "G"
Private nomeprog         := "ALUEST06" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cPerg       := "ESTX06    "
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUEST06" // Coloque aqui o nome do arquivo usado para impressao em disco            
Private cString := "SB1"                                                                             

VldPerg()

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@_titulo,_cDesc1,_cDesc2,_cDesc3,.T.,_aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

_cQuery := ""
_cEol := CHR(13)+CHR(10)

_dDatai := FirstDay(MV_PAR01)
_cdatai := dtos(_dDatai)
_cdataf := dtos(MV_PAR01)
_cprodi := MV_PAR02
_cprodf := MV_PAR03

_cMeses := {"Janeiro","Fevereiro","Marco","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}

_cUltFech := dtos(_ddatai-1)
_I := val(substr(_cUltFech,5,2))
_F := val(substr(dtos(_ddatai),5,2))

//Fernando Avelar - 12/06/2013 - Chamado 272300
//Fernando Avelar - 01/07/2013 - Chamado 272300
_cCabec := "Codigo;Descricao;Planta;Prod_Imp;Cod_Fornecedor;Nome;Almox;Minimo;Maximo;Qtde_"+Alltrim(_cMeses[_I])+";Qtde_"+Alltrim(_cMeses[_F])+";Qtde_Total_Requisitada;Qtde_Total_Compras;Custo_Medio_Hist;Valor_req_Unitario;Valor_Total_Requisitado;Preco_Unit_Compras;Valor_Total_Compras;"
  //          1       2        3       4      5              6                                7                       8               9             10               11                 12            13                 14
_cCabec += "Variacao_Vlr_inicial_@_Vlr_final;Moeda_Compra;Implante;Grupo_de_Produto;Movimentou_Estoque;Origem_Movimento;Valor_"+Alltrim(_cMeses[_I])+";Qtde_Devolucoes;Vlr_Devolucoes;Qtde_Movimentos_Valorizados;Vlr_Movimentos_Valorizados;Cod_Fornecedor;Nome;Valor_"+Alltrim(_cMeses[_F])+";Saldo_no_Lim_Max;Variacao_Qtde_Inicial_@_Qtde_Final" 
  //                       15                   16           17         18                19                 20                21                             22              23                    24                        25                     26       27                   28                   29                     30

		//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_Cabec1:="Codigo          Descricao                                                                  Qtd Inicial    Vlr Inicial  Qtd Internos   Vlr Internos    Qtd Compras    Vlr Compras       Qtd Saldo      Vlr Saldo"                                          
//        999999999999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99.999.999,999 999.999.999,99 99.999.999,999 999.999.999,99 99.999.999,999 999.999.999,99  99.999.999,999 999.999.999,99 
_apos :={ 00,            16,                                                                    87,           102,           117,            132,           147,           162,          178,            193}
//        1               2                                                                      3              4              5              6              7              8              9              10

If ( Select ( "TRBD3" ) <> 0 )
	dbSelectArea ("TRBD3")
	dbCloseArea ()
Endif                       

// QUERY MOVIMENTOS INTERNOS REQUISICOES
_cQuery := "SELECT D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6) ANO_MES, Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_QUANT  WHEN D3B.D3_TM<='500' THEN D3B.D3_QUANT*(-1) END) AS QUANT," + _cEol
_cQuery += "                                                      Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_CUSTO1 WHEN D3B.D3_TM<='500' THEN D3B.D3_CUSTO1*(-1) END) AS VLR" + _cEol
_cquery += "FROM " +Retsqlname("SD3")+" D3B" + _cEol
_cQuery += " WHERE D3B.D3_FILIAL='"+xFilial("SD3")+"'" + _cEol
_cQuery +="    AND substr(D3B.D3_EMISSAO,1,6) = '"+substr(_cdatai,1,6)+"'" + _cEol
_cQuery += "   AND D3B.D3_COD BETWEEN'"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "   AND D3B.D3_CF NOT IN('DE8','RE8')" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,2,1)='E'" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,3,1) NOT IN('3478')" + _cEol
_cQuery += "   AND D3B.D3_TM IN('501','999')" + _cEol
_cQuery += "   AND D3B.D_E_L_E_T_<>'*'" + _cEol
_cQuery += " GROUP BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol
_cQuery += " ORDER BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol

memoWrite("qrysd3.sql", _cQuery)

_aStru := {}

aadd(_aStru,{"D3_COD" ,"C",15,0})
aadd(_aStru,{"ANO_MES","C", 6,0})
aadd(_aStru,{"QUANT"  ,"N",15,3})
aadd(_aStru,{"VLR"    ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBD3",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBD3")}) // Cria arquivo temporario

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "D3_COD+ANO_MES"
IndRegua("TRBD3",_cIndex,_cChave,,,"Selecionando Registros...") 

TRBD3->(dbgotop())

If ( Select ( "TRBD3A" ) <> 0 )
	dbSelectArea ("TRBD3A")
	dbCloseArea ()
Endif                       

// QUERY MOVIMENTOS INTERNOS DEVOLUCOES
_cQuery := "SELECT D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6) ANO_MES, Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_QUANT  WHEN D3B.D3_TM<='500' THEN D3B.D3_QUANT*(-1) END) AS QUANT," + _cEol
_cQuery += "                                                      Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_CUSTO1 WHEN D3B.D3_TM<='500' THEN D3B.D3_CUSTO1*(-1) END) AS VLR" + _cEol
_cquery += "FROM " +Retsqlname("SD3")+" D3B" + _cEol
_cQuery += " WHERE D3B.D3_FILIAL='"+xFilial("SD3")+"'" + _cEol
_cQuery +="    AND substr(D3B.D3_EMISSAO,1,6) = '"+substr(_cdatai,1,6)+"'" + _cEol
_cQuery += "   AND D3B.D3_COD BETWEEN'"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "   AND D3B.D3_CF NOT IN('DE8','RE8')" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,2,1)='E'" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,3,1) NOT IN('3478')" + _cEol
_cQuery += "   AND D3B.D3_TM IN('002','499')" + _cEol
_cQuery += "   AND D3B.D_E_L_E_T_<>'*'" + _cEol
_cQuery += " GROUP BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol
_cQuery += " ORDER BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol

memoWrite("qrysd3A.sql", _cQuery)

_aStru := {}

aadd(_aStru,{"D3_COD" ,"C",15,0})
aadd(_aStru,{"ANO_MES","C", 6,0})
aadd(_aStru,{"QUANT"  ,"N",15,3})
aadd(_aStru,{"VLR"    ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBD3A",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBD3A")}) // Cria arquivo temporario

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "D3_COD+ANO_MES"
IndRegua("TRBD3A",_cIndex,_cChave,,,"Selecionando Registros...") 

TRBD3A->(dbgotop())

// QUERY MOVIMENTOS INTERNOS OUTROS 
_cQuery := "SELECT D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6) ANO_MES, Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_QUANT  WHEN D3B.D3_TM<='500' THEN D3B.D3_QUANT*(-1) END) AS QUANT," + _cEol
_cQuery += "                                                      Sum(CASE WHEN D3B.D3_TM>'500' THEN D3B.D3_CUSTO1 WHEN D3B.D3_TM<='500' THEN D3B.D3_CUSTO1*(-1) END) AS VLR" + _cEol
_cquery += "FROM " +Retsqlname("SD3")+" D3B" + _cEol
_cQuery += " WHERE D3B.D3_FILIAL='"+xFilial("SD3")+"'" + _cEol
_cQuery +="    AND substr(D3B.D3_EMISSAO,1,6) = '"+substr(_cdatai,1,6)+"'" + _cEol
_cQuery += "   AND D3B.D3_COD BETWEEN'"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "   AND D3B.D3_CF NOT IN('DE8','RE8')" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,2,1)='E'" + _cEol
_cQuery += "   AND SubStr(D3B.D3_CF,3,1) NOT IN('3478')" + _cEol
_cQuery += "   AND D3B.D3_TM NOT IN('501','999','002','499')" + _cEol
_cQuery += "   AND D3B.D_E_L_E_T_<>'*'" + _cEol
_cQuery += " GROUP BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol
_cQuery += " ORDER BY D3B.D3_COD,SubStr(D3B.D3_EMISSAO,1,6)" + _cEol

memoWrite("qrysd3B.sql", _cQuery)

_aStru := {}

aadd(_aStru,{"D3_COD" ,"C",15,0})
aadd(_aStru,{"ANO_MES","C", 6,0})
aadd(_aStru,{"QUANT"  ,"N",15,3})
aadd(_aStru,{"VLR"    ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBD3B",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBD3B")}) // Cria arquivo temporario

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "D3_COD+ANO_MES"
IndRegua("TRBD3B",_cIndex,_cChave,,,"Selecionando Registros...") 

TRBD3B->(dbgotop())

If ( Select ( "TRBD2" ) <> 0 )
	dbSelectArea ("TRBD2")
	dbCloseArea ()
Endif                       

// QUERY DEVOLUCOES
_cQuery := "SELECT D21.D2_COD,SubStr(D21.D2_EMISSAO,1,6) ANO_MES,Sum(D21.D2_QUANT) QTD,Sum(D21.D2_CUSTO1) VLR" + _cEol
_cquery +="   FROM " +Retsqlname("SD2")+" D21,"+Retsqlname("SF4")+" F41" + _cEol
_cQuery +="  WHERE D21.D2_FILIAL='"+xFilial("SD2")+"'"+ _cEol
_cQuery +="    AND substr(D21.D2_EMISSAO,1,6) = '"+substr(_cdatai,1,6)+"'" + _cEol
_cQuery += "   AND D21.D2_COD BETWEEN'"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "   AND D21.D2_TIPO <>'DB'" + _cEol
_cQuery += "   AND D21.D2_TES>'500'" + _cEol
_cQuery += "   AND D21.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "         AND F41.F4_FILIAL=D21.D2_FILIAL" + _cEol
_cQuery += "         AND F41.F4_CODIGO=D21.D2_TES" + _cEol
_cQuery += "         AND F41.F4_ESTOQUE='S'" + _cEol
_cQuery += "         AND F41.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "    GROUP BY D21.D2_COD,SubStr(D21.D2_EMISSAO,1,6)" + _cEol
_cQuery += "    ORDER BY D21.D2_COD,SubStr(D21.D2_EMISSAO,1,6)" + _cEol 

memoWrite("qrysd2.sql", _cQuery)

_aStru := {}

aadd(_aStru,{"D2_COD" ,"C",15,0})
aadd(_aStru,{"ANO_MES","C", 6,0})
aadd(_aStru,{"QTD"    ,"N",15,3})
aadd(_aStru,{"VLR"    ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBD2",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBD2")}) // Cria arquivo temporario

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "D2_COD+ANO_MES"
IndRegua("TRBD2",_cIndex,_cChave,,,"Selecionando Registros...") 

TRBD2->(dbgotop())

If ( Select ( "TRBD1" ) <> 0 )
	dbSelectArea ("TRBD1")
	dbCloseArea ()
Endif                       

// QUERY ENTRADAS
_cQuery := "SELECT D11.D1_COD,SubStr(D11.D1_DTDIGIT,1,6) ANO_MES,Sum(D11.D1_QUANT) QTD,Sum(D11.D1_CUSTO) VALOR" + _cEol
_cquery +="   FROM " +Retsqlname("SD1")+" D11,"+Retsqlname("SF4")+" F4" + _cEol
_cQuery +="  WHERE D11.D1_FILIAL='"+xFilial("SD1")+"'"+ _cEol
_cQuery +="    AND substr(D11.D1_DTDIGIT,1,6) = '"+substr(_cdatai,1,6)+"'" + _cEol
_cQuery +="    AND D11.D1_COD BETWEEN '"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "          AND D11.D1_TIPO <>'DB'" + _cEol
_cQuery += "          AND D11.D1_TES<='500'" + _cEol
_cQuery += "          AND D11.D_E_L_E_T_<>'*'" + _cEol
_cQuery += "          AND F4.F4_FILIAL=D11.D1_FILIAL" + _cEol
_cQuery += "          AND F4.F4_CODIGO=D11.D1_TES" + _cEol
_cQuery += "          AND F4.F4_ESTOQUE='S'" + _cEol
_cQuery += "     GROUP BY D11.D1_COD,SubStr(D11.D1_DTDIGIT,1,6)" + _cEol
_cQuery += "     ORDER BY D11.D1_COD,SubStr(D11.D1_DTDIGIT,1,6)" + _cEol

memoWrite("qrysd1.sql", _cQuery)

_aStru := {}

aadd(_aStru,{"D1_COD" ,"C",15,0})
aadd(_aStru,{"ANO_MES","C", 6,0})
aadd(_aStru,{"QTD"    ,"N",15,3})
aadd(_aStru,{"VALOR"    ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBD1",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBD1")}) // Cria arquivo temporario

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "D1_COD+ANO_MES"
IndRegua("TRBD1",_cIndex,_cChave,,,"Selecionando Registros...") 

TRBD1->(dbgotop())

If ( Select ( "TRBB1" ) <> 0 )
	dbSelectArea ("TRBB1")
	dbCloseArea ()
Endif                       

// QUERY DOS PRODUTOS PARA IMPRESSAO
_cQuery := "SELECT B1_COD,B1_DESC,B1_EMIN,B1_LE,B1_CRWEMAX,B1_VLREFUS,B1_ORIGEM,B1_GRUPO, B1_IMPORT, B1_LOCPAD" + _cEol  //Fernando Avelar - 01/07/2013 - Chamado 272300 
_cquery += "  FROM " +Retsqlname("SB1") + _cEol
_cQuery += " WHERE B1_FILIAL='"+xFilial("SB1")+"'"+ _cEol
_cQuery +="    AND B1_COD BETWEEN '"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery +="    AND D_E_L_E_T_<>'*'" + _cEol
_cQuery +="  ORDER BY B1_COD" + _cEol

memoWrite("qrysb1.sql", _cQuery)
_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBB1", .F.)                  

TRBB1->(dbgotop())

_cdtini   := "19800101"
_cUltFech := dtos(_ddatai-1)
 
// QUERY DO CALCULO DE HISTORICO DO CUSTO MEDIO
_cQuery := "SELECT B9_COD,B9_LOCAL,B9_DATA,B9_QINI,B9_VINI1" + _cEol
_cquery += "  FROM " +Retsqlname("SB9") + _cEol
_cQuery += " WHERE B9_FILIAL='"+xFilial("SB9")+"'"+ _cEol
_cQuery += "   AND B9_COD BETWEEN '"+_cprodi+"' AND '"+_cprodf+"'" + _cEol
_cQuery += "   AND B9_DATA BETWEEN '"+_cdtini+"' AND '"+_cUltFech+"'" + _cEol
_cQuery += "   AND B9_LOCAL = '"+_cAlmox+"'" + _cEol
_cQuery += "   AND B9_VINI1<>0" + _cEol
_cQuery += "   AND D_E_L_E_T_<>'*'" + _cEol
_cQuery += " ORDER BY B9_COD,B9_LOCAL,B9_DATA DESC" + _cEol

memoWrite("qrysb9.sql", _cQuery)
_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRBB9", .F.)                  

_aStru := {}

aadd(_aStru,{"B9_COD" ,"C",15,0})
aadd(_aStru,{"CM"     ,"N",18,2})

_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBCM",.T.,.F.)

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= "B9_COD"
IndRegua("TRBCM",_cIndex,_cChave,,,"Selecionando Registros...") 

DbSelectArea("TRBB9")
dbgotop()
_cProd := ""
While !eof()
   if _cProd<>TRBB9->B9_COD   
      if TRBCM->(RecLock("TRBCM",.T.))
         TRBCM->B9_COD := TRBB9->B9_COD
         TRBCM->CM     := NoRound(TRBB9->B9_VINI1/TRBB9->B9_QINI,2)
         Msunlock()
         _cProd := TRBB9->B9_COD
      endif         
   endif

   TRBB9->(dbskip())
End   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_Cabec1,_Cabec2,_titulo,_nLin) },_titulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  22/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_Cabec1,_Cabec2,_titulo,_nLin)

Local nOrdem
Local _cImplante:=""
Local _cMovEstq :=""
Local _aAreaSD1 :={} //Fernando Avelar - 12/06/2013 - Chamado 272300

dbSelectArea("TRBB1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())
dbGoTop()             

_nqtot    := 0
_nvtot    := 0
_ntqini   := 0
_ntvini1  := 0
_ntQd3    := 0
_ntVd3    := 0
_ntQtdEnt := 0
_ntVlrEnt := 0
_cForUlt  := " " //Fernando Avelar - 12/06/2013 - Chamado 272300
_cNomUlt  := " " //Fernando Avelar - 12/06/2013 - Chamado 272300

While !TRBB1->(EOF())

//Fernando Avelar - 12/06/2013 - Chamado 272300 -----------------------------------

_aAreaSD1 := SD1->(GetArea())

//QUERY ULTIMA COMPRA POR PRODUTO
_cQuery := " SELECT MAX(R_E_C_N_O_) NROREC FROM " + RetSqlName("SD1") + _cEol
_cQuery += " WHERE D_E_L_E_T_ = ' ' " + _cEol
IF cEmpAnt == '03'
_cQuery += "  AND D1_COD    = '" + TRBB1->B1_COD  + "'" + _cEol
Else
_cQuery += "  AND D1_FILIAL = '" + xFilial("SD1") + "'" + _cEol
_cQuery += "  AND D1_COD    = '" + TRBB1->B1_COD  + "'" + _cEol
EndIF

_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\TRBSD1X.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"TRBSD1X",.T.,.T.)

dbSelectArea("TRBSD1X")
dbGoTop()
If TRBSD1X->(!Eof()) .AND. TRBSD1X->NROREC <> 0 
	dbSelectArea("SD1")
	dbGoTo(TRBSD1X->NROREC)
	_cForUlt := SD1->D1_FORNECE
    _cNomUlt := Posicione("SA2",1,xFilial("SA2")+D1_FORNECE+D1_LOJA,"A2_NREDUZ")
EndIf	

TRBSD1X->(dbCloseArea())
RestArea(_aAreaSD1)
//---------------------------------------------------------------------------------

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(_titulo,_Cabec1,_Cabec2,NomeProg,Tamanho,nTipo)
      _nLin := 8
   Endif
   // Verifica fechamento Anterior
   _cUltFech := dtos(_ddatai-1)
   _nQini  := 0
   _nVini1 := 0
   
   SB9->(dbsetorder(1))
   if SB9->(dbseek(xfilial("SB9")+TRBB1->B1_COD+_cAlmox+_cUltFech)) 
      _nQini   := SB9->B9_QINI
      _nVini1  := SB9->B9_VINI1
      _ntQini  += SB9->B9_QINI
      _ntVini1 += SB9->B9_VINI1
   endif   

   // Verifica Requisicoes
   TRBD3->(dbseek(TRBB1->B1_COD+substr(_cDatai,1,6)))
   TRBD3A->(dbseek(TRBB1->B1_COD+substr(_cDatai,1,6)))
   TRBD3B->(dbseek(TRBB1->B1_COD+substr(_cDatai,1,6)))

   // Verifica Devolucoes
   TRBD2->(dbseek(TRBB1->B1_COD+substr(_cDatai,1,6)))

   // Verifica Entradas
   TRBD1->(dbseek(TRBB1->B1_COD+substr(_cDatai,1,6)))

   // Busca Preco
   _nVunit  := 0
   _cCodfor := ""
   _cNome   := ""
   SD1->(dbordernickname("D1COD"))
   if SD1->(dbseek( xfilial("SD1")+TRBB1->B1_COD+substr(_cDatai,1,6) ))
   
       While !SD1->(eof()) .and. SD1->D1_COD=TRBB1->B1_COD .and. substr(_cDatai,1,6)=substr(dtos(SD1->D1_DTDIGIT),1,6)
          if SD1->D1_TIPO="N"
             _nVunit  := SD1->D1_VUNIT
             _cCodfor := SD1->D1_FORNECE
             SA2->(dbsetorder(1))
             SA2->(dbseek(xFilial("SA2")+SD1->D1_FORNECE+SD1->D1_LOJA))
             _cNome   := SA2->A2_NOME
             exit
          endif   
          SD1->(dbskip())
       end   
   endif   
   
   // Busca Custo Medio
   TRBCM->(dbseek(TRBB1->B1_COD))

   // Calcula Saldos
   _nQtdEnt :=(TRBD1->QTD - TRBD2->QTD)
   _nVlrEnt :=(TRBD1->VALOR - TRBD2->VLR)
   _nSldQtd := _nQINI  - (TRBD3->QUANT+TRBD3A->QUANT+TRBD3B->QUANT) + _nQtdEnt
   _nSldVlr := _nVINI1 -  (TRBD3->VLR+TRBD3A->VLR+TRBD3B->VLR) + _nVlrEnt

   // Calcula Variacao
   _nVarQtd := _nQINI  - _nSldQtd
   _nVarVlr := _nVINI1 - _nSldVlr

   // Calcula Totais
   _ntqd3 += TRBD3->QUANT+TRBD3A->QUANT+TRBD3B->QUANT
   _ntvd3 += TRBD3->VLR+TRBD3A->VLR+TRBD3B->VLR
   _ntQtdEnt += _nQtdEnt
   _ntVlrEnt += _nVlrEnt
   _nQtot += _nSldQtd
   _nVtot += _nSldVlr
   
   // Busca Moeda
   _cMoeda := ""
   SX5->(dbsetorder(1))
   SX5->(dbseek(xfilial("SX5")+"S0"+TRBB1->B1_ORIGEM))
   _cMoeda := SX5->X5_DESCRI
   // Verifica Limite Min Max

   if _nSldQtd >= TRBB1->B1_EMIN .AND. _nSldQtd <= TRBB1->B1_LE
      _cLimMax := "S"
   else
      _cLimMax := "N"   
   endif

   // VERIFICA SE MOVIMENTOU ESTOQUE
   if   !TRBD3->(Eof()) .or. TRBD3->QUANT>0 .OR. TRBD3->QUANT<0  ;
   .or. !TRBD3A->(Eof()) .or. TRBD3A->VLR>0 .OR. TRBD3A->VLR<0  ;
   .or. !TRBD3B->(Eof()) .or. TRBD3B->VLR>0 .OR. TRBD3B->VLR<0  ;
   .or. !TRBD2->(Eof()) .or. TRBD2->QTD>0 .OR. TRBD2->QTD<0  ;
   .or. !TRBD1->(Eof()) .or. TRBD1->QTD>0 .OR. TRBD1->QTD<0 
      _cMovEstq := "S" 
   else
      _cMovEstq := "N"   
   endif   

   _cTipoMov := ""
   _cReq     := ""
   _cCompras := "" 
   // VERIFICA ORIGEM DE MOVIMENTOS
   if TRBD3->QUANT>0 .OR. TRBD3->QUANT<0 ;
      .or. !TRBD3A->(Eof()) .or. TRBD3A->VLR>0 .OR. TRBD3A->VLR<0  ;
      .or. !TRBD3B->(Eof()) .or. TRBD3B->VLR>0 .OR. TRBD3B->VLR<0 
      _cReq := "REQUISICOES"
      _cTipoMov := _cReq
   endif   
   if TRBD2->QTD>0 .OR. TRBD2->QTD<0 .or. TRBD1->QTD>0 .OR. TRBD1->QTD<0 
      _cCompras := "COMPRAS"
      _cTipoMov := _cCompras
   endif   
  
   if _cReq <> "" .and. _cCompras <> ""
      _cTipoMov := "AMBOS"  
   endif   

   // VERIFICA SE E IMPLANTE DE MOVIMENTO
   if _cMovEstq="S"
      SB9->(dbsetorder(1))
      if      SB9->(dbseek(xfilial("SB9")+TRBB1->B1_COD+_cAlmox)) .AND. dtos(SB9->B9_DATA) >= _cDatai    
              _cImplante := "S"                                                                         
      elseif  SB9->(dbseek(xfilial("SB9")+TRBB1->B1_COD+_cAlmox)) .AND. dtos(SB9->B9_DATA) < _cDatai      
              _cImplante := "N"
      else
              _cImplante := "N"        
      endif                                   
   endif      
                           
   @_nLin, _apos[1]  PSAY TRBB1->B1_COD
   @_nLin, _apos[2]  PSAY substr(TRBB1->B1_DESC,1,70)
   @_nLin, _apos[3]  PSAY _nQINI         Picture "@E 99,999,999.999"
   @_nLin, _apos[4]  PSAY _nVINI1        Picture "@E 999,999,999.99"
   @_nLin, _apos[5]  PSAY (TRBD3->QUANT+TRBD3A->QUANT+TRBD3B->QUANT)   Picture "@E 99,999,999.999" 
   @_nLin, _apos[6]  PSAY (TRBD3->VLR+TRBD3A->VLR+TRBD3B->VLR)         Picture "@E 999,999,999.99" 
   @_nLin, _apos[7]  PSAY _nQtdEnt       Picture "@E 99,999,999.999"  
   @_nLin, _apos[8]  PSAY _nVlrEnt       Picture "@E 999,999,999.99" 
   @_nLin, _apos[9]  PSAY _nSldQtd       Picture "@E 99,999,999.999"  
   @_nLin, _apos[10] PSAY _nSldVlr       Picture "@E 999,999,999.99" 

   _nLin := _nLin + 1 // Avanca a linha de impressao

  // 1 Codigo
  // 2 Descricao
  // 3 Planta
  //   Produto importado
  //   Cod Fornecedor ult compra
  //   Nome Fornecedor ult compra
  // 4 Minimo
  // 5 Maximo
  //10 Qtde Ult. Fechto
 // 26 Saldo Final Periodo
 // 14 Qtde Requisitada
 // 21 Qtde Compras
 // 12 Custo Medio
 // 16 Vlr Unit. Requisicoes
 // 15 Vlr Requisitado
 // 23 Vlr Unit Compras
 // 22 Vlr Total Compras
 // 30 Variacao Valor Inicial - Qtde Final
 // 13 Moeda Compra
  // 6 Implante
  // 7 Grupo de Produto
  // 8 Movimentou Estoque
  // 9 TIPOS DE MOVIMENTOS
 // 11 Valor Ult. Fechto
 // 17 Qtde DEVOLUCOES
 // 18 Vlr DEVOLUCOES
 // 19 Qtde MOVIMENTOS VALORIZADOS
 // 20 Vlr MOVIMENTOS VALORIZADOS
 // 24 CODIGO FORNECEDOR
 // 25 RAZAO
 // 27 Saldo Qtd  Periodo
 // 28 Saldo No lim Min Max
 // 29 Variacao Qtde Inicial - Qtde Final

    aadd(_aDados,{TRBB1->B1_COD,;   
                    ALLTRIM(TRBB1->B1_DESC),;
                    SM0->M0_FILIAL,;
                    TRBB1->B1_IMPORT,;		//Fernando Avelar - 12/06/2013 - Chamado 272300
                    _cForUlt,;				//Fernando Avelar - 12/06/2013 - Chamado 272300
                    ALLTRIM(_cNomUlt),;		//Fernando Avelar - 12/06/2013 - Chamado 272300
                    TRBB1->B1_LOCPAD,;		//Fernando Avelar - 01/07/2013 - Chamado 272300
                    TRBB1->B1_EMIN,;
                    TRBB1->B1_LE,;  
                    _nQINI,;        
                    _nSldQtd,;      
                    TRBD3->QUANT,;  
                    _nQtdEnt,;      
                    TRBCM->CM,;     
                    NOROUND(TRBD3->VLR/TRBD3->QUANT,2),;
                    TRBD3->VLR,;    
                    _nVunit,;       
                    _nVlrEnt,;      
                    _nVarVlr,;      
                    _cMoeda,;       
                    _cImplante,;     
                    TRBB1->B1_GRUPO,;
                    _cMovEstq,;    
                    _cTipoMov,;    
                    _nVINI1,;      
                    TRBD3A->QUANT,;
                    TRBD3A->VLR,;  
                    TRBD3B->QUANT,;
                    TRBD3B->VLR,;
                    _cCodFor,;
                    _cNome,;  
                    _nSldVlr,;
                    _cLimMax,;
                    _nVarQtd})

   TRBB1->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo                                    

_nLin++

@_nLin, _apos[1]  PSAY "TOTAIS "
@_nLin, _apos[4]  PSAY _nTVINI1       Picture "@E 999,999,999.99"
@_nLin, _apos[6]  PSAY _nTVD3         Picture "@E 999,999,999.99" 
@_nLin, _apos[8]  PSAY _nTVlrEnt      Picture "@E 999,999,999.99" 
@_nLin, _apos[10] PSAY _nVTOT         Picture "@E 999,999,999.99" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || U_ProcEx4(_aDados,_ccabec,1) } )
Endif

return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³     ProcEx³ Autor ³ Luiz Cesar           ³ Data ³ 06-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ProcEx4(_aCont,_cCabec,_nOpcao)
LOCAL cDirDocs   := MsDocPath()
Local cArquivo := CriaTrab(,.F.)
Local cPath		:= AllTrim(GetTempPath())
Local oExcelApp
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

nHandle := MsfCreate(cDirDocs+"\"+cArquivo+".CSV",0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //

    fWrite(nHandle,_cCabec)
	fWrite(nHandle, cCrLf ) // Pula linha
	
	For nX := 1 to Len(_aCont)
		IncProc("Aguarde! Gerando arquivo de integração com Excel...") 

			fWrite(nHandle, Transform(_aCont[nX,1],"@!") + ";" )                           // Codigo
			fWrite(nHandle, Transform(_aCont[nX,2],"@!") + ";" )                           // Descricao
			fWrite(nHandle, Transform(_aCont[nX,3],"@!") + ";" )                           // Planta			
			fWrite(nHandle, Transform(_aCont[nx,4],"@!") + ";" )							// Grupo de Produto	Fernando Avelar - 12/06/2013 - Chamado 272300
			fWrite(nHandle, Transform(_aCont[nx,5],"@!") + ";" )							// Cod Fornecedor 	Fernando Avelar - 12/06/2013 - Chamado 272300
			fWrite(nHandle, Transform(_aCont[nx,6],"@!") + ";" )							// Nome Fornecedor 	Fernando Avelar - 12/06/2013 - Chamado 272300
			fWrite(nHandle, Transform(_aCont[nx,7],"@!") + ";" )							// Almoxari. padrao Fernando Avelar - 01/07/2013 - Chamado 272300
			fWrite(nHandle, Transform(_aCont[nx,8],"@!") + ";" )                           // Minimo
			fWrite(nHandle, Transform(_aCont[nx,9],"@!") + ";" )                           // Maximo
			fWrite(nHandle, Transform(_aCont[nX,10],"@E 999,999,999,999.999") + ";" )       // Qtde Ult. Fechto
			fWrite(nHandle, Transform(_aCont[nX,11],"@E 999,999,999,999.999") + ";" )      // Saldo Final Periodo Qtd
			fWrite(nHandle, Transform(_aCont[nX,12],"@E 999,999,999,999.999") + ";" )      // Qtde Requisitada
			fWrite(nHandle, Transform(_aCont[nx,13],"@E 999,999,999,999.999") + ";" )      // Qtde Compras
			fWrite(nHandle, Transform(_aCont[nx,14],"@E 9999,999,999,999,999.99") + ";" )  // Custo Medio
			fWrite(nHandle, Transform(_aCont[nx,15],"@E 9999,999,999,999,999.99") + ";" )  // Vlr 	Unit. Requisicao
			fWrite(nHandle, Transform(_aCont[nx,16],"@E 9999,999,999,999,999.99") + ";" )  // Vlr 	Requisitado
			fWrite(nHandle, Transform(_aCont[nx,17],"@E 9999,999,999,999,999.99") + ";" )  // Vlr Unit Compras
			fWrite(nHandle, Transform(_aCont[nX,18],"@E 9999,999,999,999,999.99") + ";" )  // Vlr Total Compras
			fWrite(nHandle, Transform(_aCont[nx,19],"@E 999,999,999,999.999") + ";" )      // Variacao Qtde Inicial - Qtde Final
			fWrite(nHandle, Transform(_aCont[nX,20],"@!") + ";" )                          // Moeda Compra
			fWrite(nHandle, Transform(_aCont[nx,21],"@!") + ";" )                           // Implante
			fWrite(nHandle, Transform(_aCont[nx,22],"@!") + ";" )                           // Grupo de Produto
			fWrite(nHandle, Transform(_aCont[nx,23],"@!") + ";" )                           // Movimentou Estoque
			fWrite(nHandle, Transform(_aCont[nx,24],"@!") + ";" )                           // TIPOS DE MOVIMENTOS
			fWrite(nHandle, Transform(_aCont[nx,25],"@E 9999,999,999,999,999.99") + ";" )  // Valor Ult. Fechto
			fWrite(nHandle, Transform(_aCont[nX,26],"@E 999,999,999,999.999") + ";" )      // Qtde Devolucoes
			fWrite(nHandle, Transform(_aCont[nx,27],"@E 9999,999,999,999,999.99") + ";" )  // Vlr Devolucoes
			fWrite(nHandle, Transform(_aCont[nX,28],"@E 999,999,999,999.999") + ";" )      // Qtde Movimentos Valorizados
			fWrite(nHandle, Transform(_aCont[nx,29],"@E 9999,999,999,999,999.99") + ";" )  // Vlr Movimentos Valorizados
			fWrite(nHandle, Transform(_aCont[nx,30],"@!") + ";" )                          // COD FORNECEDOR
			fWrite(nHandle, Transform(_aCont[nx,31],"@!") + ";" )                          // NOME FORNECEDOR
			fWrite(nHandle, Transform(_aCont[nX,32],"@E 999,999,999,999.999") + ";" )      // Saldo Final Periodo Valor
			fWrite(nHandle, Transform(_aCont[nx,33],"@!") + ";" )                          // Saldo No lim Min Max
			fWrite(nHandle, Transform(_aCont[nx,34],"@E 999,999,999,999.999") + ";" )      // Variacao Qtde Inicial - Qtde Final
			fWrite(nHandle, cCrLf ) // Pula linha
	Next
	
	IncProc("Aguarde! Abrindo o arquivo...") //
	
	fClose(nHandle)
	CpyS2T( cDirDocs+"\"+cArquivo+".CSV" , cPath, .T. )
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('MsExcel nao instalado') //
		Return
	EndIf
	
	oExcelApp := MsExcel():New()
	oExcelApp:WorkBooks:Open( cPath+cArquivo+".CSV" ) // Abre uma planilha
	oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Luiz Cesar             ³ Data ³ 12/01/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := cPerg
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data Ref"  ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Produto de"  ,"","","mv_ch2","C",09,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03","Produto ate" ,"","","mv_ch3","C",09,0,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(aRegs[i])
				FieldPut(j,aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
dbSelectArea(_sAlias)

Return 
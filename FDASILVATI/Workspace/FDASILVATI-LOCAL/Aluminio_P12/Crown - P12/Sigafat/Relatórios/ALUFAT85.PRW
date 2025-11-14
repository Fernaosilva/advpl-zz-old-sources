#Include "Rwmake.ch"  
#Include "Protheus.ch"  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFAT85 ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 22/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio de Faturamento por Grupo de Produtos x Clientes  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Estrutura do ³  POSICAO  TIPO  DESCRICAO								  ³±±
±±³array _aDados³    01      C    1(SAIDA) OU 2(ENTRADA)     		      ³±±
±±³             ³    02      C    NUMERO DA NF			     		      ³±±
±±³             ³    03      C    SERIE DA NF                  		      ³±±
±±³             ³    04      C    CODIGO DO PRODUTO          		      ³±±
±±³             ³    05      C    DESCRICAO DO PRODUTO       		      ³±±
±±³             ³    06      C    GRUPO DO PRODUTO           		      ³±±
±±³             ³    07      C    DESCRICAO DO GRUPO DO PRODUTO		      ³±±
±±³             ³    08      N    QUANTIDADE DA NF           		      ³±±
±±³             ³    09      N    VALOR UNITARIO DO ITEM DA NF		      ³±±
±±³             ³    10      N    VALOR TOTAL DO ITEM NA NF  		      ³±±
±±³             ³    11      C    CODIGO DO CLIENTE          		      ³±±
±±³             ³    12      C    LOJA DO CLIENTE            		      ³±±
±±³             ³    13      D    DATA DE EMISSAO OU ENTRADA DA NF		  ³±±
±±³             ³    14      C    UNIDADE DE MEDIDA DA NF                 ³±±
±±³             ³    15      C    NUMERO DA NF ORIGINAL (APENAS DEVOLUCAO)³±±
±±³             ³    16      C    SERIE DA NF ORIGINAL (APENAS DEVOLUCAO) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ FAT->Relatorio->Especif - Projeto A019/12 - Chamado: 261892³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Adriano Guedes ³11/02/14³Incluir parametro para Movimenta Estoque      ³±±
±±³               ³        ³ Trata Op. Triangular : chamado 288961        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³01/08/14³ CHAMADO 302150: Retirada da condicao 		  ³±±
±±³               ³        ³ F4_A_TESCT = '029'        					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                     
User Function ALUFAT85()

//Variaveis Locais
Local _cDesc  := "Relatório de Faturamento Grupo de Produtos x Clientes"

//Variaveis Privadas Padroes SetPrint
Private cString  := ""
Private Tamanho  := "G" //"P"
Private aOrd     := {}
Private aReturn  := { "Zebrado",1,"Administracao",2,2,1,"",1 }
Private wnrel    := "ALUFAT85"
Private NomeProg := "ALUFAT85"
Private Titulo   := "Faturamento Grupo PA x Clientes"
Private cPerg    := "Z_ALUFAT85"
Private nTipo    := 0
Private cbCont   := 0
Private nLastKey := 0
Private Limite   := 80
Private Li       := 80
Private m_pag    := 1
Private cbTxt    := "registro(s) lido(s)"
Private Cabec1   := ""
Private Cabec2   := "" 
Private lEnd     := .F.

//Variaveis Privadas Especificas
Private _aDados    := {}
Private _aItensExc := {}

//Verifica as perguntas
ValidPerg(cPerg)
Pergunte(cPerg,.F.)

//Envia controle para a funcao SETPRINT
wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,_cDesc,"","",.F.,aOrd,.F.,Tamanho,.F.,.F.)

//Se teclar ESC, sair
If nLastKey == 27
   dbClearFilter()
   Return
Endif

//Estabelece os padroes para impressao, conforme escolha do usuario
SetDefault(aReturn,cString)

//Verificar se sera reduzido ou normal
nTipo := IIF(aReturn[4]==1,15,18)

//Se teclar ESC, sair
If nLastKey == 27
   dbClearFilter()
   Return
Endif

//Chamada da funcao que processa os dados de venda
Processa({||FAT85VEN()}, "Aguarde, verificando vendas..." )

//Se considera as devolucoes
If MV_PAR07 = 1
	
	//Chamada da funcao que processa os dados de devolucao
	Processa({||FAT85DEV()}, "Aguarde, verificando devolucoes..." )
	
	//Ordena o array _aDados
	aSort(_aDados,,,{|x,y| x[11] + x[6] + x[1] + x[4] + x[13] + x[2] < y[11] + y[6] + y[1] + y[4] + y[13] + y[2] })

EndIf

//Chamada da funcao que imprime os registros
If Len(_aDados) > 0

	If MV_PAR08 = 1 //Analitico
		RptStatus({|lEnd| FAT85IMP(@lEnd) }, "Aguarde...", "Imprimindo registros...", .T. )
	Else  //Sintetico
		RptStatus({|lEnd| FAT85SIN(@lEnd) }, "Aguarde...", "Imprimindo registros...", .T. )
	EndIf

	//Exporta para Excel
	If MV_PAR09 = 1
		FAT85EXC()
	EndIf

EndIf	

//Spool de Impressao
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   ourspool(wnrel)
Endif

MS_FLUSH()

//Fecha arquivo de trabalho
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

Return() 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT85VEN ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra os registros de venda								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT85VEN()

//Variaveis Locais
Local _cQuery    := ""
Local _nQtdRegua := 0

//Verifica se o alias ja nao esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT SD2.D2_DOC,SD2.D2_SERIE,SD2.D2_COD,SB1.B1_DESC,SB1.B1_GRUPO,SBM.BM_DESC,SD2.D2_QUANT,SD2.D2_PRCVEN,SD2.D2_TOTAL,SD2.D2_CLIENTE,SD2.D2_LOJA,SD2.D2_EMISSAO,SD2.D2_UM "
_cQuery += " FROM " + RetSqlName("SD2") + " SD2 "
_cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 "
_cQuery += " ON  SF4.F4_FILIAL = SD2.D2_FILIAL "
_cQuery += " AND SF4.F4_CODIGO = SD2.D2_TES "
_cQuery += " AND SF4.F4_DUPLIC = 'S' "
// Adriano Guedes em 11/02/14  chamado 288961 / parametro para trazer faturamento que nao movimenta estoque
If MV_PAR10 = 1
_cQuery += " AND SF4.F4_ESTOQUE = 'S' " 
Endif
_cQuery += " AND SF4.D_E_L_E_T_ = ' ' "
_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
_cQuery += " ON  SB1.B1_FILIAL = SD2.D2_FILIAL "
_cQuery += " AND SB1.B1_COD = SD2.D2_COD "
_cQuery += " AND SB1.B1_GRUPO >= '" + MV_PAR05 + "' "
_cQuery += " AND SB1.B1_GRUPO <= '" + MV_PAR06 + "' "
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM "
_cQuery += " ON  SBM.BM_FILIAL = SD2.D2_FILIAL "
_cQuery += " AND SBM.BM_GRUPO = SD2.D2_GRUPO "
_cQuery += " AND SBM.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE D2_FILIAL = '" + xFilial("SD2") + "' "
_cQuery += " AND D2_TIPO <> 'B' "
_cQuery += " AND D2_TIPO <> 'D' "
_cQuery += " AND D2_CLIENTE >= '" + MV_PAR01 + "' "
_cQuery += " AND D2_CLIENTE <= '" + MV_PAR02 + "' "
_cQuery += " AND D2_EMISSAO >= '" + DtoS(MV_PAR03) + "' "
_cQuery += " AND D2_EMISSAO <= '" + DtoS(MV_PAR04) + "' "
_cQuery += " AND SD2.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY SD2.D2_CLIENTE,SB1.B1_GRUPO,SB1.B1_COD,SD2.D2_EMISSAO,SD2.D2_DOC "
MemoWrite("\SYSTEM\QUERY\ALUFAT85_VEN.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

dbSelectArea("DADOS")
DADOS->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
DADOS->(dbGoTop())
ProcRegua(_nQtdRegua)
While DADOS->(!Eof())

	//Regua Processamento
	IncProc( "Verificando Faturamento Cliente: " + DADOS->D2_CLIENTE )
	
	//Grava os dados no array
	aAdd(_aDados,{"1",DADOS->D2_DOC,DADOS->D2_SERIE,DADOS->D2_COD,DADOS->B1_DESC,DADOS->B1_GRUPO,DADOS->BM_DESC,DADOS->D2_QUANT,DADOS->D2_PRCVEN,;
		DADOS->D2_TOTAL,DADOS->D2_CLIENTE,DADOS->D2_LOJA,DADOS->D2_EMISSAO,DADOS->D2_UM,"","" })

	//Proximo Registro
	DADOS->(dbSkip())

End

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT85DEV ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra os registros de devolucao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT85DEV()

//Variaveis Locais
Local _cQuery    := ""
Local _nQtdRegua := 0

//Verifica se o alias ja nao esta em uso
If Select("DADOS") > 0
	DADOS->(dbCloseArea())
EndIf

//Query para buscar os dados
_cQuery := " SELECT SD1.D1_DOC,SD1.D1_SERIE,SD1.D1_COD,SB1.B1_DESC,SB1.B1_GRUPO,SBM.BM_DESC,SD1.D1_QUANT,SD1.D1_VUNIT,SD1.D1_TOTAL,SD1.D1_FORNECE,SD1.D1_LOJA,SD1.D1_DTDIGIT,SD1.D1_NFORI,SD1.D1_SERIORI,SD1.D1_UM "
_cQuery += " FROM " + RetSqlName("SD1") + " SD1 "
_cQuery += " INNER JOIN " + RetSqlName("SF4") + " SF4 " 
_cQuery += " ON  SF4.F4_FILIAL = SD1.D1_FILIAL "
_cQuery += " AND SF4.F4_CODIGO = SD1.D1_TES "
_cQuery += " AND SF4.F4_DUPLIC = 'S' "
// Adriano Guedes em 11/02/14  chamado 288961 / parametro para trazer faturamento que nao movimenta estoque
If MV_PAR10 = 1  // Somente Itens que movimentam estoque ?
_cQuery += " AND SF4.F4_ESTOQUE = 'S' " 
Endif
_cQuery += " AND SF4.D_E_L_E_T_ = ' ' "
_cQuery += " INNER JOIN " + RetSqlName("SB1") + " SB1 " 
_cQuery += " ON  SB1.B1_FILIAL = SD1.D1_FILIAL "
_cQuery += " AND SB1.B1_COD = SD1.D1_COD "
_cQuery += " AND SB1.B1_GRUPO >= '" + MV_PAR05 + "' "
_cQuery += " AND SB1.B1_GRUPO <= '" + MV_PAR06 + "' "
_cQuery += " AND SB1.D_E_L_E_T_ = ' ' "
_cQuery += " INNER JOIN " + RetSqlName("SBM") + " SBM "
_cQuery += " ON  SBM.BM_FILIAL = SD1.D1_FILIAL "
_cQuery += " AND SBM.BM_GRUPO = SD1.D1_GRUPO "
_cQuery += " AND SBM.D_E_L_E_T_ = ' ' "
_cQuery += " WHERE D1_FILIAL = '" + xFilial("SD2") + "' "
_cQuery += " AND D1_TIPO = 'D' "
_cQuery += " AND D1_FORNECE >= '" + MV_PAR01 + "' "
_cQuery += " AND D1_FORNECE <= '" + MV_PAR02 + "' "
_cQuery += " AND D1_DTDIGIT >= '" + DtoS(MV_PAR03) + "' "
_cQuery += " AND D1_DTDIGIT <= '" + DtoS(MV_PAR04) + "' "
_cQuery += " AND SD1.D_E_L_E_T_ = ' ' "
_cQuery += " ORDER BY SD1.D1_FORNECE,SB1.B1_GRUPO,SB1.B1_COD,SD1.D1_DTDIGIT,SD1.D1_DOC "
MemoWrite("\SYSTEM\QUERY\ALUFAT85_DEV.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"DADOS",.T.,.T.)

dbSelectArea("DADOS")
DADOS->(dbGoTop())
dbEval( {|| _nQtdRegua++ }) 
DADOS->(dbGoTop())
ProcRegua(_nQtdRegua)
While DADOS->(!Eof())

	//Regua Processamento
	IncProc( "Verificando Faturamento Cliente: " + DADOS->D1_FORNECE )
	
	//Grava os dados no array
	aAdd(_aDados,{"2",DADOS->D1_DOC,DADOS->D1_SERIE,DADOS->D1_COD,DADOS->B1_DESC,DADOS->B1_GRUPO,DADOS->BM_DESC,DADOS->D1_QUANT*-1,DADOS->D1_VUNIT*-1,;
		DADOS->D1_TOTAL*-1,DADOS->D1_FORNECE,DADOS->D1_LOJA,DADOS->D1_DTDIGIT,DADOS->D1_UM,DADOS->D1_NFORI,DADOS->D1_SERIORI })

	//Proximo Registro
	DADOS->(dbSkip())

End

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT85IMP ³ Autor ³ Felipe Geraldo        ³ Data ³ 23/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao dos registros do relatorio analitico			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT85IMP()

//Variaveis Locais
Local _nQtdRegua := Len(_aDados)
Local _cCliAtu   := ""
Local _cGrpAtu   := ""
Local _lNewCli   := .F.
Local _lNewGrp   := .F.
Local _lNewPag   := .F.
Local _lFirst    := .T.
Local _nQtdTot   := 0
Local _nVlrTot   := 0
Local _nQtdGrpTot:= 0
Local _nVlrGrpTot:= 0

//Cria a regua com o tamanho correto
ProcRegua(_nQtdRegua)

//Cabecalho para impressao analitica
Cabec1 := "CLIENTE        RAZAO SOCIAL"
Cabec2 := "GRUPO/PRODUTO       DESCRICAO                                                                                              NOTA FISCAL  EMISSAO   UM  QUANTIDADE           PRECO UNITARIO            TOTAL"

For _ni:=1 To _nQtdRegua

	//Regua Processamento
	IncProc( "Imprimindo NF: " + _aDados[_ni,2] + "do Cliente: " + _aDados[_ni,11] )
    
	//Indicador de nova pagina
	_lNewPag := .F.
	
	//Imprime cabecalho
	If Li > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		_lNewPag := .T.
	Endif
	
	//Se usuario cancelar
	If lEnd
		MsgInfo(cCancel,Titulo)
		Exit
	Endif
    
    //Se mudou o cliente, consequentemente muda o grupo
	If _cCliAtu <> _aDados[_ni,11]
		_cCliAtu := _aDados[_ni,11]
		_cGrpAtu := _aDados[_ni,6]
		_lNewCli := .T.
		_lNewGrp := .T.
	Else
		_lNewCli := .F.
	    //Se mudou o grupo
		If _cGrpAtu <> _aDados[_ni,6]
			_cGrpAtu := _aDados[_ni,6]
			_lNewGrp := .T.
		Else
			_lNewGrp := .F.
		EndIf		
	EndIf
	
	//Se mudou o cliente
	If _lNewCli
		
		//Impressao dos totais
		If !_lFirst

			//Imprime totais do ultimo grupo do cliente anterior
			@ Li,000 PSay "* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6])
			@ Li,150 PSay Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))
			@ Li,197 PSay Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999"))
			Li := Li + 2
					
			//Imprime totais do cliente
			@ Li,000 PSay "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11])
			@ Li,150 PSay Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))
			@ Li,197 PSay Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999"))
			Li := 80

			//Adiciona no array do Excel
			aAdd(_aItensExc,{"* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6]) ,;
			                  "","","","MI" ,;
			                Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999")) ,;
			                  "" ,;
			                Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999")) })

			aAdd(_aItensExc,{"** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11]) ,;
			                  "","","","MI" ,;
			                Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999")) ,;
			                  "",;
			                Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999")) })
			
			//Zera os totais de grupo e de cliente
			_nQtdTot    := 0
			_nVlrTot    := 0
			_nQtdGrpTot := 0
			_nVlrGrpTot := 0

		EndIf
		
		//Imprime cabecalho
		If Li > 55
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			_lNewPag := .T.
		Endif
		
		//Posiciona SA1 no novo cliente
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek( xFilial("SA1") + _aDados[_ni,11] + _aDados[_ni,12] )

		//Imprime os Dados do Cliente
		@ Li,000 PSay "-> " + SA1->A1_COD + "/" +SA1->A1_LOJA + " - " + Alltrim(SA1->A1_NREDUZ)
		Li := Li + 2
		
		//Adiciona no array do Excel
		aAdd(_aItensExc,{"-> " + SA1->A1_COD + "/" +SA1->A1_LOJA + " - " + Alltrim(SA1->A1_NREDUZ) })
	
	EndIf

	//Se mudou o grupo de produto
	If _lNewGrp

		//Se mudou apenas o grupo
		If !_lFirst .AND. !_lNewCli
		
			//Imprime totais do grupo
			@ Li,000 PSay "* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6])
			@ Li,150 PSay Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))
			@ Li,197 PSay Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999"))
			Li++

			//Adiciona no array do Excel
			aAdd(_aItensExc,{"* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6]) ,;
			                  "","","","MI" ,;
			                Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999")) ,;
			                  "" ,;
			                Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999")) })
			
			//Zera os totais de grupo
			_nQtdGrpTot := 0
			_nVlrGrpTot := 0

		EndIf
		
		//Se mesma pagina e nao mudou o cliente, pula mais uma linha
		If !_lNewPag .AND. !_lNewCli
			Li++
		EndIf
		
		//Imprime Dados do Grupo
		@ Li,000 PSay Alltrim(_aDados[_ni,6]) + " - " + Alltrim(_aDados[_ni,7])
		Li++
		
		//Adiciona no array do Excel
		aAdd(_aItensExc,{Alltrim(_aDados[_ni,6]) + " - " + Alltrim(_aDados[_ni,7]) })
	
	EndIf	

	//Imprime cabecalho
	If Li > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif

	//Impressao
	@ Li,000 PSay Alltrim(_aDados[_ni,4])                                       //COD PRODUTO
	If _aDados[_ni,1] == "1"
		@ Li,020 PSay Alltrim(Substr(_aDados[_ni,5],1,100))                    //DESCRICAO PRODUTO
	Else
		@ Li,020 PSay Alltrim(Substr(_aDados[_ni,5],1,70))                                //DESCRICAO PRODUTO
		@ Li,100 PSay "DEV: " + Alltrim(_aDados[_ni,15]) + "/" + Alltrim(_aDados[_ni,16]) //NF DEVOLVIDA                    
	EndIf
	@ Li,123 PSay Alltrim(_aDados[_ni,2]) + "/" + Alltrim(_aDados[_ni,3])      //NUMERO E SERIE DA NF
	@ Li,136 PSay STOD(_aDados[_ni,13])                                         //DATA DE EMISSAO OU DIGITACAO DA NF
	@ Li,146 PSay _aDados[_ni,14]                                               //UNIDADE DE MEDIDA
	@ Li,150 PSay Alltrim(TRANSFORM(_aDados[_ni,8] , "@E 9,999,999,999.9999"))  //QUANTIDADE
	@ Li,171 PSay Alltrim(TRANSFORM(_aDados[_ni,9] , "@E 9,999,999.99999999"))  //VALOR UNITARIO
	@ Li,197 PSay Alltrim(TRANSFORM(_aDados[_ni,10]	, "@E 999,999,999.99999"))   //VALOR TOTAL
	Li++
	
	//Incrementa os totais do grupo de produto
	_nQtdGrpTot := _nQtdGrpTot + _aDados[_ni,8]
	_nVlrGrpTot := _nVlrGrpTot + _aDados[_ni,10]

	//Incrementa os totais do cliente
	_nQtdTot := _nQtdTot + _aDados[_ni,8]
	_nVlrTot := _nVlrTot + _aDados[_ni,10]
	_lFirst  := .F.
	
	//Adiciona no array do Excel
	If _aDados[_ni,1] == "1"
		aAdd(_aItensExc,{ Alltrim(_aDados[_ni,4]) ,;
    				    Alltrim(Substr(_aDados[_ni,5],1,100)) ,;
    				    Alltrim(_aDados[_ni,2]) + "/" + Alltrim(_aDados[_ni,3]) ,;
    				    STOD(_aDados[_ni,13]) ,;
    				    _aDados[_ni,14] ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,8] , "@E 9,999,999,999.9999")) ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,9] , "@E 9,999,999.99999999")) ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,10]	, "@E 999,999,999.99999")) })	
	Else
		aAdd(_aItensExc,{ Alltrim(_aDados[_ni,4]) ,;
						Alltrim(Substr(_aDados[_ni,5],1,70)) + "  -  DEV: " + Alltrim(_aDados[_ni,15]) + "/" + Alltrim(_aDados[_ni,16]) ,;
    				    Alltrim(_aDados[_ni,2]) + "/" + Alltrim(_aDados[_ni,3]) ,;
    				    STOD(_aDados[_ni,13]) ,;
    				    _aDados[_ni,14] ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,8] , "@E 9,999,999,999.9999")) ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,9] , "@E 9,999,999.99999999")) ,;
    				    Alltrim(TRANSFORM(_aDados[_ni,10]	, "@E 999,999,999.99999")) })	
	EndIf

Next

//Imprime totais do ultimo grupo do ultimo cliente
@ Li,000 PSay "* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6])
@ Li,150 PSay Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))
@ Li,197 PSay Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999"))
Li := Li + 2

//Imprime totais do ultimo cliente
@ Li,000 PSay "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11])
@ Li,150 PSay Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))
@ Li,197 PSay Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999"))

//Adiciona no array do Excel
aAdd(_aItensExc,{"* TOTAL DO GRUPO: " + Alltrim(_aDados[_ni-1,6]) ,;
                  "","","","MI" ,;
                Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999")) ,;
                  "" ,;
                Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999")) })

aAdd(_aItensExc,{"** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11]) ,;
                  "","","","MI" ,;
                Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999")) ,;
                  "",;
                Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999")) })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FAT85SIN ³ Autor ³ Felipe Geraldo        ³ Data ³ 24/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Impressao dos registros do relatorio sintetico			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT85SIN()

//Variaveis Locais
Local _nQtdRegua := Len(_aDados)
Local _cCliAtu   := ""
Local _cGrpAtu   := ""
Local _cGrpAnt   := ""
Local _lNewCli   := .F.
Local _lNewGrp   := .F.
Local _lFirst    := .T.
Local _nQtdTot   := 0
Local _nVlrTot   := 0
Local _nQtdGrpTot:= 0
Local _nVlrGrpTot:= 0

//Cria a regua com o tamanho correto
ProcRegua(_nQtdRegua)

//Cabecalho para impressao sintetica
Cabec1 := "CLIENTE        RAZAO SOCIAL"
Cabec2 := "GRUPO  DESCRICAO                                                      UM  QUANTIDADE TOTAL                    PRECO TOTAL"

For _ni:=1 To _nQtdRegua

	//Regua Processamento
	IncProc( "Imprimindo NF: " + _aDados[_ni,2] + "do Cliente: " + _aDados[_ni,11] )
    
	//Imprime cabecalho
	If Li > 55
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	Endif
	
	//Se usuario cancelar
	If lEnd
		MsgInfo(cCancel,Titulo)
		Exit
	Endif

    //Se mudou o cliente, consequentemente muda o grupo
	If _cCliAtu <> _aDados[_ni,11]
		If _ni > 1
			_lNewCli := .T.
			_lNewGrp := .T.
			_cGrpAnt := _aDados[_ni-1,6] + " - " + Alltrim(_aDados[_ni-1,7])
		EndIf
		_cCliAtu := _aDados[_ni,11]
		_cGrpAtu := _aDados[_ni,6]
	Else
		_lNewCli := .F.
	    //Se mudou o grupo
		If _cGrpAtu <> _aDados[_ni,6]
			If _ni > 1
				_cGrpAnt := _aDados[_ni-1,6] + " - " + Alltrim(_aDados[_ni-1,7])
				_lNewGrp := .T.
			EndIf
			_cGrpAtu := _aDados[_ni,6]
		Else
			_lNewGrp := .F.
		EndIf		
	EndIf
	
	//Se mudou o grupo de produto
	If _lNewGrp

		//Imprime totais do grupo
		@ Li,000 PSay _cGrpAnt
		@ Li,070 PSay "MI"
		@ Li,074 PSay Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))
		@ Li,110 PSay Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999"))
		Li++
		
		//Adiciona no array do Excel
		aAdd(_aItensExc,{ _cGrpAnt,;
		                  "MI" ,;
		                  Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))  ,;
		                  Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999")) })

		//Zera os totais de grupo
		_nQtdGrpTot := 0
		_nVlrGrpTot := 0
		
		//Imprime totais do cliente anterior
		If _lNewCli
			Li++
			@ Li,000 PSay "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11])
			@ Li,070 PSay "MI"			
			@ Li,074 PSay Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))
			@ Li,110 PSay Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999"))
			Li := Li + 2
			
			//Adiciona no array do Excel
			aAdd(_aItensExc,{ "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11]) ,;
		    	              "MI" ,;
		        	          Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))  ,;
		            	      Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999")) })

		EndIf

	EndIf	
	
	//Se mudou o cliente ou primeiro registro
	If _lNewCli .OR. _lFirst
	
		//Imprime cabecalho
		If Li > 55
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		Endif
		
		//Posiciona SA1 no novo cliente
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek( xFilial("SA1") + _aDados[_ni,11] + _aDados[_ni,12] )

		//Imprime os Dados do Cliente
		@ Li,000 PSay "-> " + SA1->A1_COD + "/" +SA1->A1_LOJA + " - " + Alltrim(SA1->A1_NREDUZ)
		Li := Li + 2
		
		//Adiciona no array do Excel
		aAdd(_aItensExc,{ "-> " + SA1->A1_COD + "/" +SA1->A1_LOJA + " - " + Alltrim(SA1->A1_NREDUZ) , "" , "" , "" })

		//Zera os totais de grupo e de cliente
		_nQtdTot    := 0
		_nVlrTot    := 0
		_nQtdGrpTot := 0
		_nVlrGrpTot := 0

	EndIf

	//Incrementa os totais do grupo de produto
	_nQtdGrpTot := _nQtdGrpTot + _aDados[_ni,8]
	_nVlrGrpTot := _nVlrGrpTot + _aDados[_ni,10]

	//Incrementa os totais do cliente
	_nQtdTot := _nQtdTot + _aDados[_ni,8]
	_nVlrTot := _nVlrTot + _aDados[_ni,10]
	_lFirst  := .F.
	
Next

//Imprime totais do ultimo grupo do ultimo cliente
@ Li,000 PSay Alltrim(_aDados[_ni-1,6]) + " - " + Alltrim(_aDados[_ni-1,7])
@ Li,070 PSay "MI"
@ Li,074 PSay Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))
@ Li,110 PSay Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999"))

//Adiciona no array do Excel
aAdd(_aItensExc,{ Alltrim(_aDados[_ni-1,6]) + " - " + Alltrim(_aDados[_ni-1,7]) ,;
				"MI" ,;
				Alltrim(TRANSFORM(_nQtdGrpTot , "@E 9,999,999,999.9999"))  ,;
				Alltrim(TRANSFORM(_nVlrGrpTot , "@E 9,999,999,999.99999")) })

//Incrementa contador de linha
Li := Li + 2

//Imprime totais do ultimo cliente
@ Li,000 PSay "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11])
@ Li,070 PSay "MI"
@ Li,074 PSay Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))
@ Li,110 PSay Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999"))

//Adiciona no array do Excel
aAdd(_aItensExc,{ "** TOTAL DO CLIENTE: " + Alltrim(_aDados[_ni-1,11]) ,;
				"MI" ,;
				Alltrim(TRANSFORM(_nQtdTot , "@E 9,999,999,999.9999"))  ,;
				Alltrim(TRANSFORM(_nVlrTot , "@E 9,999,999,999.99999")) })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FAT85EXC ³ Autor ³ Felipe Geraldo (MRC)  ³ Data ³ 25/01/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exporta dados para o MSExcel									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³  Data  ³Motivo da Alteracao			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FAT85EXC()

//Variaveis Locais
Local _aCabec := {}

//Validacao da instalacao do Excel
If !ApOleClient("MSExcel")
   	MsgAlert("Microsoft Excel não instalado!")
	Return Nil
EndIf
	
//Cabecalho
If MV_PAR08 = 1 //Analitico
	_aCabec := { "GRUPO/PRODUTO","DESCRICAO","NOTA FISCAL","EMISSAO","UM","QUANTIDADE","PRECO UNITARIO","TOTAL" }
Else //Sintetico
	_aCabec := { "GRUPO/DESCRICAO","UM","QUANTIDADE TOTAL","PRECO TOTAL" }
EndIf

//Abre o Excel
DlgToExcel({ { "ARRAY" , , _aCabec , _aItensExc } }) 

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValidPerg ³ Autor ³ Felipe Geraldo        ³ Data ³ 22/01/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra os registros atraves de queries					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg()

//Variaveis Locais
Local _aAreaAnt := GetArea()
Local _aRegs    := {}

aAdd(_aRegs,{cPerg,"01","Do Cliente"       ,"","","MV_CH1","C",6,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","","",""})
aAdd(_aRegs,{cPerg,"02","Ate Cliente"      ,"","","MV_CH2","C",6,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SA1","","","","",""})
aAdd(_aRegs,{cPerg,"03","Da Dt Emissao"    ,"","","MV_CH3","D",8,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"04","Ate Dt Emissao"   ,"","","MV_CH4","D",8,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"05","Do Grupo"         ,"","","MV_CH5","C",4,0,0,"G","","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","","SBM","","","","",""})
aAdd(_aRegs,{cPerg,"06","Ate Grupo"        ,"","","MV_CH6","C",4,0,0,"G","","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","","SBM","","","","",""})
aAdd(_aRegs,{cPerg,"07","Inclui Devolucao?","","","MV_CH7","N",1,0,0,"C","","MV_PAR07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"08","Tipo Relatorio"   ,"","","MV_CH8","N",1,0,0,"C","","MV_PAR08","Analitico","","","","","Sintetico","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(_aRegs,{cPerg,"09","Exporta Excel?"   ,"","","MV_CH9","N",1,0,0,"C","","MV_PAR09","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})
// Adriano Guedes em 11/02/2014  pergunta de se inclui faturamento que nao Movimenta estoque
// Chamado 288961
aAdd(_aRegs,{cPerg,"10","Só Movim. Estoque?","","","MV_CHA","N",1,0,0,"C","","MV_PAR10","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})
//-------------------------------------------------------------------------------------------
//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !DbSeek(cPerg + _aRegs[_i,2] )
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
RestArea(_aAreaAnt)

Return
#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXR480.CH"

/*
+----------+----------+----------------------------+--------------------+
|Programa  | KEXR480  |Autor  TI1469 - Paulo Felix | Data   24/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Historico de Vendas Ultimos 12 meses                       |
+----------+------------------------------------------------------------|
|Funcao    | Emitir um relatorio contendo o historico de vendas dos     |
|          | ultimos 12 meses.                                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
|Atualizacoes/Revisoes deste programa                                   |
|                                                                       |
|Autor       : Kelly Christine Lopes          Data Solicit: 11/12/00    |
|Solicitante : Anderson Gusmon                                          |
|Alteracoes  : Alterado Filtro e Impressao por Grupo de Produtos.       |
|                                                                       |
|Autor       : Marcos Farineli                Data Solicit: 18/01/01    |
|Solicitante : Leandro De Gaspari                                       |
|Alteracoes  : Modificada coleta de dados do SL3 para o SD2, em funcao  |
|              da inclusao de movimentacoes internas (SD3) na composicao|
|              do SL3.                                                  |
|                                                                       |
|Autor       : Fabio Fongaro                  Data Solicit: 13/07/02    |
|Solicitante : Leandro De Gaspari                                       |
|Alteracoes  : Atender a solicitacao do Mexico de informar ou B2_CM1    |
|              (custo medio) ou B1_UPRC (ultimo preco de compra)        |
|                                                                       |
+-----------------------------------------------------------------------+
*/
FUNCTION KEXR480()
//+--------------------------------------------------------------+
//| Parametros do programa                                       |
//| "Da Filial          ?"			"MV_PAR01"                      |
//| "Ate a Filial       ?"			"MV_PAR02"                      |
//| "Do Grupo           ?"			"MV_PAR03"                      |
//| "Ate o Grupo        ?"			"MV_PAR04"                      |
//| "Do Produto         ?"			"MV_PAR05"                      |
//| "Ate o Produto      ?"			"MV_PAR06"                      |
//| "Quant. / Valor     ?"       "MV_PAR07"                      |
//| "Tipo de Impressao   "			"MV_PAR08"                      |
//| "Custo              ?"			"MV_PAR09"                      |
//+--------------------------------------------------------------+
PRIVATE ctitulo  := STR001
PRIVATE cDesc1   := STR002
PRIVATE cDesc2   := STR003
PRIVATE cDesc3   := " "
PRIVATE cabec1   := " "
PRIVATE cabec2   := STR005
PRIVATE tamanho  := "G"
PRIVATE nomeprog := "KEXR480"
PRIVATE cPerg    := "KEXR09"
PRIVATE cwnrel   := "KEXR480"
PRIVATE lContinua:= .T.
PRIVATE lEnd     := .F.
PRIVATE nLastKey := 0
PRIVATE m_pag    := 1
PRIVATE li       := 70
PRIVATE limite   := 220
PRIVATE nTipo    := 15
PRIVATE aReturn  := {STR004, 1,STR005, 2, 2, 1, "", 1}
PRIVATE aOrdem   := {STR024, STR025, STR026, STR027}
PRIVATE cPict    := "@E 9999,999.99"  // Picture que sera usada nas colunas dos meses
PRIVATE cString  := "SD2"

PRIVATE _cFilialAnt,cProdAnt,cGrupAnt,cDescAnt,nQtdAnt,nCMAnt,nLMAnt,nLEAnt,dUCAnt,dDataAnt,aAno

//+------------------------------------------+
//| Verifica as perguntas selecionadas       |
//+------------------------------------------+
KAjustaSX1()
Pergunte(cPerg,.F.)               // Pergunta no SX1

//+--------------------------------------------------------------+
//| Envia controle para a funcao SETPRINT                        |
//+--------------------------------------------------------------+
cWnrel := SetPrint(cString,nomeprog,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,.T.,tamanho,,)

If nLastKey == 27
	Return
Endif

//+--------------------------------------------------------------+
//| Verifica Posicao do Formulario na Impressora                 |
//+--------------------------------------------------------------+
SetDefault(aReturn,cString)

If nLastKey == 27
	Return(Nil)
Endif

RptStatus({|| Kx480Exec()})

Return(Nil)
/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx480Exec |Autor  TI1469 - Paulo Felix | Data   16/10/2000  |
+----------+----------+----------------------------+--------------------|
|Funcao    | Imprimir os detalhes do relatorio                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx480Exec()
LOCAL aTrabStru, aTam, aValTrab, aDadosTrab
LOCAL cIndTrab, cIndD2
LOCAL dD2Data,dDataIni,dDataTemp
LOCAL cFilB2,cFilD2,cIndSD2,cChavSD2,cQuery,cFilSD2
LOCAL nMesTrab := 1
LOCAL nI,nCont:=0

If cPaisLoc <> "BRA" .and. MV_PAR07 <> 1    // Picture para valor
	cPict := "@e 99999999.99"
Endif

// Determinando a data inicial de processamento
//
aAno     := {0,0,0,0,0,0,0,0,0,0,0,0}
aValTrab := {0,0,0,0,0,0,0,0,0,0,0,0}
dDataTemp := (dDataBase - 365)
dDataIni := CTOD("01/"+IIF(MONTH(dDataTemp)==12,"01",STR(MONTH(dDataTemp)+1,2))+"/"+IIF(MONTH(dDataTemp)==12,STR(YEAR(dDataTemp)+1,4),STR(YEAR(dDataTemp),4)))  // Primeiro dia de 12 meses atras



//Monta o array do ano para indexar corretamente a gravacao dos valores
//
For nI:=1 to Len(aAno)
	aAno[nI] := IIF((Month(dDataIni)+nCont)>12,(Month(dDataIni)+nCont)-12,(Month(dDataIni)+nCont))
	nCont++
Next nI

aTrabStru := { }
AADD(aTrabStru,{"FILIAL" ,"C", 02, 0})
AADD(aTrabStru,{"PRODUTO","C", 15, 0})
AADD(aTrabStru,{"DESCPRO","C", 30, 0})
AADD(aTrabStru,{"CM"     ,"N", 10, 2})
AADD(aTrabStru,{"GRUPO"  ,"C", 04, 0})
AADD(aTrabStru,{"DESCGRU","C", 30, 0})
AADD(aTrabStru,{"ATUAL"  ,"N", 14, 2})
AADD(aTrabStru,{"QUANT1" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT2" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT3" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT4" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT5" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT6" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT7" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT8" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT9" ,"N", 10, 2})
AADD(aTrabStru,{"QUANT10","N", 10, 2})
AADD(aTrabStru,{"QUANT11","N", 10, 2})
AADD(aTrabStru,{"QUANT12","N", 10, 2})
AADD(aTrabStru,{"ESTSEG" ,"N", 10, 2})
AADD(aTrabStru,{"ULTCOM" ,"D", 08, 0})
AADD(aTrabStru,{"LE"     ,"N", 10, 2})
AADD(aTrabStru,{"PORPED" ,"N", 10, 2})
AADD(aTrabStru,{"ULTVEN" ,"D", 08, 0})

cNomeArq := CriaTrab(aTrabStru)
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. )


//Monta filtro do SD2
cIndSD2 := CriaTrab(NIL,.f.)
DbSelectArea("SD2")
DbSetorder(1)
cChavSD2:= 'D2_FILIAL+D2_COD+DTOS(D2_EMISSAO)'                  //IndexKey()
cQuery := 			  'D2_FILIAL  >="' + mv_par01 + '".And.'
cQuery := cQuery + 'D2_FILIAL  <="' + mv_par02 + '".And.'
cQuery := cQuery + 'D2_COD >="' + mv_par05 + '".And.'
cQuery := cQuery + 'D2_COD <="' + mv_par06 + '".And.'
cQuery := cQuery + 'DTOS(D2_EMISSAO) >="'+DTOS(dDataIni)+'" .And.'
cQuery := cQuery + 'DTOS(D2_EMISSAO) <="'+DTOS(dDataBase)+'"'

IndRegua("SD2",cIndSD2,cChavSD2,,cQuery, STR037) 	//"Criando Indice Temporario....."
dbSelectArea("SD2")

cFilSD2 := SD2->D2_FILIAL

SetRegua(LastRec())

// Inicia preenchimento do arquivo de trabalho
//

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek( cFilSD2 + SD2->D2_COD)

dbSelectArea("SB2")
dbSetOrder(1)
DbSeek(cFilSD2 + SB1->B1_COD + SB1->B1_LOCPAD)

_cFilialAnt  := SD2->D2_FILIAL
cProdAnt := SD2->D2_COD
cGrupAnt := SB1->B1_GRUPO
cDescAnt := SB1->B1_DESC
nQtdAnt  := SB2->B2_QATU
nCMAnt   := IIF(mv_par09==1,SB2->B2_CM1,KUltPrc(1)) //SB2->B2_CM1
nLMAnt   := SB1->B1_LM
nLEAnt   := SB1->B1_LE
dUCAnt   := SB1->B1_UCOM
dDataAnt := SD2->D2_EMISSAO

nMesTrab := Kx480CalcM(aAno)

DbSelectArea("SD2")

//
// Atencao : Este Loop Enorme abaixo e apenas para somar a matriz aValTrab apenas quantos
//           D2 atendendem ao filtro neste momento nao estou gravando o arquivo temporario
//           o mesmo sera gravado atraves desta matriz. Logo esta sendo utilizado um temporario
//           e uma matriz para executar esta operacao.. Estou apenas documentado esta operacao
//           no futuro esta logica deveria ser revista. Almeida.
//           06/07/01 - Acertei o ponteiro do sb2 nao estava vendo o saldo do primeiro item.
//
While !Eof() .And. 	SD2->D2_FILIAL  >= MV_PAR01 .And. SD2->D2_FILIAL  <= MV_PAR02 .And.;
	SD2->D2_COD     >= MV_PAR05 .And. SD2->D2_COD     <= MV_PAR06
	IncRegua()
	//
	// Busca dados do produto
	//
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(&(KxRetFil("SB1","SD2->D2_FILIAL")) + SD2->D2_COD)
	
	//
	// Busca Saldos do Produto
	//
	dbSelectArea("SB2")
	dbSetOrder(1)
	DbSeek(&(KxRetFil("SB2","SD2->D2_FILIAL")) + SD2->D2_COD + SD2->D2_LOCAL)
	
	
	// Caso nao pertenca ao grupo selecionado, pula para o proximo produto
	//
	IF SB1->B1_GRUPO < MV_PAR03 .OR. SB1->B1_GRUPO > MV_PAR04
		dbSelectArea("SD2")
		dbSkip()
		LOOP
	ENDIF
	
	//Posiciona o SF4 para checagem de geracao de financeiro
	//
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeek(&(KxRetFil("SF4","SD2->D2_FILIAL"))+SD2->D2_TES)
	
	If cProdAnt # SD2->D2_COD
		
		
		Kx480Grava(aValTrab,aDadosTrab)
		
		nMesTrab := Kx480CalcM(aAno)
		aValTrab := {0,0,0,0,0,0,0,0,0,0,0,0}
		
		//
		//Apenas se gerou financeiro e nao eh nota de devolucao
		//
		If SF4->F4_DUPLIC == "S" .and. SD2->D2_TIPO # "D"
			aValTrab[nMesTrab] := aValTrab[nMesTrab] + (IIF(mv_par07 == 1,SD2->D2_QUANT,SD2->D2_TOTAL))
		EndIf
		
	Else
		//
		//Totaliza os meses
		//
		If Month(SD2->D2_EMISSAO) # Month(dDataAnt)
			nMesTrab := Kx480CalcM(aAno)
			If SF4->F4_DUPLIC == "S" .and. SD2->D2_TIPO # "D"
				aValTrab[nMesTrab] := aValTrab[nMesTrab] + (IIF(mv_par07 == 1,SD2->D2_QUANT,SD2->D2_TOTAL))
			EndIf
		Else
			If SF4->F4_DUPLIC == "S" .and. SD2->D2_TIPO # "D"
				aValTrab[nMesTrab] := aValTrab[nMesTrab] + (IIF(mv_par07 == 1,SD2->D2_QUANT,SD2->D2_TOTAL))
			EndIf
		EndIf
	EndIf
	
	
	_cFilialAnt  := SD2->D2_FILIAL
	cProdAnt := SD2->D2_COD
	cGrupAnt := SB1->B1_GRUPO
	cDescAnt := SB1->B1_DESC
	nQtdAnt  := SB2->B2_QATU
	nCMAnt   := IIF(mv_par09 ==1,SB2->B2_CM1,KUltPrc(1)) // SB2->B2_CM1
	nLMAnt   := SB1->B1_LM
	nLEAnt   := SB1->B1_LE
	dUCAnt   := SB1->B1_UCOM
	dDataAnt := SD2->D2_EMISSAO
	
	dbSelectArea("SD2")
	dbSkip()
End


//
// Atencao : Neste momento e gravado o Trb com as informacoes da matriz aValTrab
//           Almeida.
//
Kx480Grava(aValTrab)

//
//Apaga indice temporario do SL3
//
Ferase(cIndSD2+OrdBagExt())

//
//Monta indice do arquivo de Trabalho
//
cIndTrab	:= CriaTrab(NIL,.F.)
IF aReturn[8]=1
	cIndD2  := "FILIAL+PRODUTO"
ELSEIF aReturn[8]=2
	cIndD2   := "PRODUTO+FILIAL"
ELSEIF aReturn[8]=3
	cIndD2   := "FILIAL+GRUPO+PRODUTO"
ELSEIF aReturn[8]=4
	cIndD2   := "GRUPO+PRODUTO+FILIAL"
ENDIF
IndRegua("TRB",cIndTrab,cIndD2,,,)
dbClearIndex()
dbSetIndex(cIndTrab + OrdBagExt())
dbSetOrder(1)
dbGoTop()

//
// Direciona a impressao para o grupo correto
//
dbSelectArea("TRB")

IF TRB->(LastRec()) <> 0
	// Envia o arquivo temporario para a impressao
	Kx480Det()
ENDIF

dbSelectArea("TRB")
dbCloseArea()
FErase(cNomeArq+".DBF")
RetIndex("SD2")

Return(Nil)

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx340Det |Autor  TI1469 - Paulo Felix | Data    03/ago/00  |
+----------+----------+----------------------------+--------------------|
|Descricao | Impressao dos detalhes do relatorio                        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC FUNCTION Kx480Det()
LOCAL aMeses, aMes
LOCAL cNomInd, cIndChave, cMesAtu, cDescPro, cDescGru
LOCAL nMesAtu
LOCAL nUlRec
LOCAL nRef01, nRef02, nRef03, nRef04, nRef05, nRef06          // Referencia na matriz
LOCAL nRef07, nRef08, nRef09, nRef10, nRef11, nRef12
LOCAL nFMes01, nFMes02, nFMes03, nFMes04, nFMes05, nFMes06    // Totais por filial
LOCAL nFMes07, nFMes08, nFMes09, nFMes10, nFMes11, nFMes12
LOCAL nGMes01, nGMes02, nGMes03, nGMes04, nGMes05, nGMes06    // Totais por grupo
LOCAL nGMes07, nGMes08, nGMes09, nGMes10, nGMes11, nGMes12
LOCAL nPMes01, nPMes02, nPMes03, nPMes04, nPMes05, nPMes06    // Totais por produto
LOCAL nPMes07, nPMes08, nPMes09, nPMes10, nPMes11, nPMes12
LOCAL nTMes01, nTMes02, nTMes03, nTMes04, nTMes05, nTMes06    // Totais gerais
LOCAL nTMes07, nTMes08, nTMes09, nTMes10, nTMes11, nTMes12
LOCAL nI    
Local nFor

// Inicializacao das variaveis
//
nRef01  := nRef02  := nRef03  := nRef04  := nRef05  := nRef06  := 0
nRef07  := nRef08  := nRef09  := nRef10  := nRef11  := nRef12  := 0
nFMes01 := nFMes02 := nFMes03 := nFMes04 := nFMes05 := nFMes06 := 0
nFMes07 := nFMes08 := nFMes09 := nFMes10 := nFMes11 := nFMes12 := 0
nGMes01 := nGMes02 := nGMes03 := nGMes04 := nGMes05 := nGMes06 := 0
nGMes07 := nGMes08 := nGMes09 := nGMes10 := nGMes11 := nGMes12 := 0
nPMes01 := nPMes02 := nPMes03 := nPMes04 := nPMes05 := nPMes06 := 0
nPMes07 := nPMes08 := nPMes09 := nPMes10 := nPMes11 := nPMes12 := 0
nTMes01 := nTMes02 := nTMes03 := nTMes04 := nTMes05 := nTMes06 := 0
nTMes07 := nTMes08 := nTMes09 := nTMes10 := nTMes11 := nTMes12 := 0

// Matriz com o relacionamento de campos entre meses
//
aMes   :=  { }
aMeses :=  {{"01","QUANT1",STR009,YEAR(dDataBase)} ,{"02","QUANT2",STR010,YEAR(dDataBase)} ,;
{"03","QUANT3",STR011,YEAR(dDataBase)} ,{"04","QUANT4",STR012,YEAR(dDataBase)} ,;
{"05","QUANT5",STR013,YEAR(dDataBase)} ,{"06","QUANT6",STR014,YEAR(dDataBase)} ,;
{"07","QUANT7",STR015,YEAR(dDataBase)} ,{"08","QUANT8",STR016,YEAR(dDataBase)} ,;
{"09","QUANT9",STR017,YEAR(dDataBase)} ,{"10","QUANT10",STR018,YEAR(dDataBase)},;
{"11","QUANT11",STR019,YEAR(dDataBase)},{"12","QUANT12",STR020,YEAR(dDataBase)}}

// Define a ordem de apresentacao dos campos
//
cMesAtu := SUBSTR(DTOS(dDataBase),5,2)
nMesAtu := VAL(cMesAtu)
nMesRest:= 12 - VAL(cMesAtu)

WHILE nMesAtu <> 0
	AADD(aMes, nMesAtu)
	nMesAtu := nMesAtu - 1
END

IF nMesRest > 0
	nMesAtu := 12
	FOR nFor := 1 TO nMesRest
		AADD(aMes, nMesAtu)
		aMeses[nMesAtu][4] := YEAR(dDataBase) - 1
		nMesAtu--
	NEXT
ENDIF

//Referencia os campos com o arquivo de trabalho - Farineli
//
For nI := 1 to Len(aMeses)
	aMeses[nI,2] := ALLTRIM(Substr(aMeses[nI,2],1,5))+ALLTRIM(Str(13-aMes[nI]))
Next nI

// Inicializa referencia de variaveis a matriz
//
nRef01 := aMes[12]
nRef02 := aMes[11]
nRef03 := aMes[10]
nRef04 := aMes[09]
nRef05 := aMes[08]
nRef06 := aMes[07]
nRef07 := aMes[06]
nRef08 := aMes[05]
nRef09 := aMes[04]
nRef10 := aMes[03]
nRef11 := aMes[02]
nRef12 := aMes[01]



IF mv_par08 == 1
	cabec1 := STR004
	IF aReturn[8] == 1
		cabec2 := IIF(mv_par09 == 1 , STR005 , STR038) // STR005
		cTitulo := cTitulo + " - " + STR024 + " - " + STR035
	ELSEIF aReturn[8] == 2
		cabec2 := IIF(mv_par09 == 1 , STR006 , STR039) // STR006
		cTitulo := cTitulo + " - " + STR025 + " - " + STR035
	ELSEIF aReturn[8] == 3
		cabec2 := IIF(mv_par09 == 1 , STR007 , STR040) // STR007
		cTitulo := cTitulo + " - " + STR026 + " - " + STR035
	ELSEIF aReturn[8] == 4
		cabec2 := IIF(mv_par09 == 1 , STR008 , STR041) // STR008
		cTitulo := cTitulo + " - " + STR027 + " - " + STR035
	ENDIF
ELSE
	cabec1 := STR034
	cabec2 := STR033
ENDIF

cabec2 += (aMeses[nRef01][3] + STR(aMeses[nRef01][4],4) + " ")
cabec2 += (aMeses[nRef02][3] + STR(aMeses[nRef02][4],4) + " ")
cabec2 += (aMeses[nRef03][3] + STR(aMeses[nRef03][4],4) + " ")
cabec2 += (aMeses[nRef04][3] + STR(aMeses[nRef04][4],4) + " ")
cabec2 += (aMeses[nRef05][3] + STR(aMeses[nRef05][4],4) + " ")
cabec2 += (aMeses[nRef06][3] + STR(aMeses[nRef06][4],4) + " ")
cabec2 += (aMeses[nRef07][3] + STR(aMeses[nRef07][4],4) + " ")
cabec2 += (aMeses[nRef08][3] + STR(aMeses[nRef08][4],4) + " ")
cabec2 += (aMeses[nRef09][3] + STR(aMeses[nRef09][4],4) + " ")
cabec2 += (aMeses[nRef10][3] + STR(aMeses[nRef10][4],4) + " ")
cabec2 += (aMeses[nRef11][3] + STR(aMeses[nRef11][4],4) + " ")
cabec2 += (aMeses[nRef12][3] + STR(aMeses[nRef12][4],4) + IIF(mv_par08 == 1,"  "+STR029," "))

// Inicializa variáveis de controle de grupo
//
_cFilialAtu  := ""
cGrupoAtu:= ""
cProdAtu := ""

dbSelectArea("TRB")
dbGoTop()
SetRegua(LastRec())

_cFilialAtu  := TRB->FILIAL
cGrupoAtu:= TRB->GRUPO
cProdAtu := TRB->PRODUTO

WHILE !EOF()
	IncRegua()
	
	IF li > 55
		li:= cabec(ctitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
		li++
	ENDIF
	
	// Se o relatorio for analitico, imprime todos os dados.
	IF mv_par08 == 1
		IF aReturn[8] == 1
			//Ordem: FILIAL/PRODUTO
			//Fl Produto         Grupo   Saldo  Dt UC Dt UV Custo Medio   OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00   Minimo  Econ.
			//01 123456789012345 0000  00000,00 00/00 00/00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000000.00*
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//          1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			@ li,000 PSAY TRB->FILIAL
			@ li,003 PSAY TRB->PRODUTO
			@ li,019 PSAY TRB->GRUPO
		ELSEIF aReturn[8] == 2
			//Ordem: PRODUTO/FILIAL
			//Produto         Fl Grupo   Saldo   Data UC Data UV Custo Medio   OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00   Minimo  Econ.
			//123456789012345 01 0000  00000,00 00/0000 00/0000 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000000.00*
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//          1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			@ li,000 PSAY TRB->PRODUTO
			@ li,016 PSAY TRB->FILIAL
			@ li,019 PSAY TRB->GRUPO
		ELSEIF aReturn[8] == 3
			//Ordem: FILIAL/GRUPO/PRODUTO
			//Fl Grupo Produto          Saldo   Data UC Data UV Custo Medio   OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00   Minimo  Econ.
			//01 0000  123456789012345 00000,00 00/0000 00/0000 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000000.00*
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//          1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			@ li,000 PSAY TRB->FILIAL
			@ li,003 PSAY TRB->GRUPO
			@ li,009 PSAY TRB->PRODUTO
		ELSEIF aReturn[8] == 4
			//Ordem: GRUPO/PRODUTO/FILIAL
			//Grupo Produto         Fl  Saldo   Dt UC DT UV Custo Medio   OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00      OUT/00   Minimo  Econ.
			//0000  123456789012345 01 00000,00 00/00 00/00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.000.00 0000.00 0000.00*
			//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//          1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
			@ li,000 PSAY TRB->GRUPO
			@ li,006 PSAY TRB->PRODUTO
			@ li,022 PSAY TRB->FILIAL
		ENDIF
		
		@ li,024 PSAY TRB->ATUAL						PICTURE "@E 999999999.99"
		@ li,035 PSAY (TRANSFORM(MONTH(TRB->ULTCOM),"99")+"/"+SUBSTR(STR(YEAR(TRB->ULTCOM),4),3,2))
		@ li,041 PSAY (TRANSFORM(MONTH(TRB->ULTVEN),"99")+"/"+SUBSTR(STR(YEAR(TRB->ULTVEN),4),3,2))
		@ li,045 PSAY TRB->CM    					PICTURE "@E 9999,999.99"
		@ li,056 PSAY TRB->&(aMeses[nRef01][2])	PICTURE cPict
		@ li,068 PSAY TRB->&(aMeses[nRef02][2])	PICTURE cPict
		@ li,080 PSAY TRB->&(aMeses[nRef03][2])	PICTURE cPict
		@ li,092 PSAY TRB->&(aMeses[nRef04][2])	PICTURE cPict
		@ li,104 PSAY TRB->&(aMeses[nRef05][2])	PICTURE cPict
		@ li,116 PSAY TRB->&(aMeses[nRef06][2])	PICTURE cPict
		@ li,128 PSAY TRB->&(aMeses[nRef07][2])	PICTURE cPict
		@ li,140 PSAY TRB->&(aMeses[nRef08][2])	PICTURE cPict
		@ li,152 PSAY TRB->&(aMeses[nRef09][2])	PICTURE cPict
		@ li,164 PSAY TRB->&(aMeses[nRef10][2])	PICTURE cPict
		@ li,176 PSAY TRB->&(aMeses[nRef11][2])	PICTURE cPict
		@ li,188 PSAY TRB->&(aMeses[nRef12][2])	PICTURE cPict
		@ li,200 PSAY TRB->ESTSEG						PICTURE "@E 9999.99"
		@ li,208 PSAY TRB->LE							PICTURE "@E 9999.99"
		IF TRB->QUANT1 < TRB->ESTSEG .OR. TRB->QUANT2 < TRB->ESTSEG .OR. TRB->QUANT3 < TRB->ESTSEG .OR.;
			TRB->QUANT4 < TRB->ESTSEG .OR. TRB->QUANT5 < TRB->ESTSEG .OR. TRB->QUANT6 < TRB->ESTSEG .OR.;
			TRB->QUANT7 < TRB->ESTSEG .OR. TRB->QUANT8 < TRB->ESTSEG .OR. TRB->QUANT9 < TRB->ESTSEG .OR.;
			TRB->QUANT10< TRB->ESTSEG .OR. TRB->QUANT11< TRB->ESTSEG .OR. TRB->QUANT12< TRB->ESTSEG
			@ li , 219 PSAY "*"
		ENDIF
		li++
	ENDIF
	
	// Incrementa acumuladores
	
	// Totais por filial
	//
	nFMes01 += TRB->&(aMeses[nRef01][2])
	nFMes02 += TRB->&(aMeses[nRef02][2])
	nFMes03 += TRB->&(aMeses[nRef03][2])
	nFMes04 += TRB->&(aMeses[nRef04][2])
	nFMes05 += TRB->&(aMeses[nRef05][2])
	nFMes06 += TRB->&(aMeses[nRef06][2])
	nFMes07 += TRB->&(aMeses[nRef07][2])
	nFMes08 += TRB->&(aMeses[nRef08][2])
	nFMes09 += TRB->&(aMeses[nRef09][2])
	nFMes10 += TRB->&(aMeses[nRef10][2])
	nFMes11 += TRB->&(aMeses[nRef11][2])
	nFMes12 += TRB->&(aMeses[nRef12][2])
	
	// Totais por grupo de produtos
	//
	nGMes01 += TRB->&(aMeses[nRef01][2])
	nGMes02 += TRB->&(aMeses[nRef02][2])
	nGMes03 += TRB->&(aMeses[nRef03][2])
	nGMes04 += TRB->&(aMeses[nRef04][2])
	nGMes05 += TRB->&(aMeses[nRef05][2])
	nGMes06 += TRB->&(aMeses[nRef06][2])
	nGMes07 += TRB->&(aMeses[nRef07][2])
	nGMes08 += TRB->&(aMeses[nRef08][2])
	nGMes09 += TRB->&(aMeses[nRef09][2])
	nGMes10 += TRB->&(aMeses[nRef10][2])
	nGMes11 += TRB->&(aMeses[nRef11][2])
	nGMes12 += TRB->&(aMeses[nRef12][2])
	
	// Totais por produto
	//
	nPMes01 += TRB->&(aMeses[nRef01][2])
	nPMes02 += TRB->&(aMeses[nRef02][2])
	nPMes03 += TRB->&(aMeses[nRef03][2])
	nPMes04 += TRB->&(aMeses[nRef04][2])
	nPMes05 += TRB->&(aMeses[nRef05][2])
	nPMes06 += TRB->&(aMeses[nRef06][2])
	nPMes07 += TRB->&(aMeses[nRef07][2])
	nPMes08 += TRB->&(aMeses[nRef08][2])
	nPMes09 += TRB->&(aMeses[nRef09][2])
	nPMes10 += TRB->&(aMeses[nRef10][2])
	nPMes11 += TRB->&(aMeses[nRef11][2])
	nPMes12 += TRB->&(aMeses[nRef12][2])
	
	// Totais gerais
	//
	nTMes01 += TRB->&(aMeses[nRef01][2])
	nTMes02 += TRB->&(aMeses[nRef02][2])
	nTMes03 += TRB->&(aMeses[nRef03][2])
	nTMes04 += TRB->&(aMeses[nRef04][2])
	nTMes05 += TRB->&(aMeses[nRef05][2])
	nTMes06 += TRB->&(aMeses[nRef06][2])
	nTMes07 += TRB->&(aMeses[nRef07][2])
	nTMes08 += TRB->&(aMeses[nRef08][2])
	nTMes09 += TRB->&(aMeses[nRef09][2])
	nTMes10 += TRB->&(aMeses[nRef10][2])
	nTMes11 += TRB->&(aMeses[nRef11][2])
	nTMes12 += TRB->&(aMeses[nRef12][2])
	
	cDescPro	:= TRB->DESCPRO
	cDescGru := TRB->DESCGRU
	
	// Verifica quebra de grupos
	//
	IF nUlRec == RECNO()
		IF aReturn[8] == 1
			Kx480Sub("F",_cFilialAtu,nFMes01,nFMes02,nFMes03,nFMes04,nFMes05,nFMes06,;
			nFMes07,nFMes08,nFMes09,nFMes10,nFMes11,nFMes12,cDescPro,cDescGru)
			nFMes01 := nFMes02 := nFMes03 := nFMes04 := nFMes05 := nFMes06 := 0
			nFMes07 := nFMes08 := nFMes09 := nFMes10 := nFMes11 := nFMes12 := 0
		ELSEIF aReturn[8] == 2
			Kx480Sub("P",cProdAtu,nPMes01,nPMes02,nPMes03,nPMes04,nPMes05,nPMes06,;
			nPMes07,nPMes08,nPMes09,nPMes10,nPMes11,nPMes12)
			nPMes01 := nPMes02 := nPMes03 := nPMes04 := nPMes05 := nPMes06 := 0
			nPMes07 := nPMes08 := nPMes09 := nPMes10 := nPMes11 := nPMes12 := 0
		ELSEIF aReturn[8] == 3
			Kx480Sub("G",cGrupoAtu,nGMes01,nGMes02,nGMes03,nGMes04,nGMes05,nGMes06,;
			nGMes07,nGMes08,nGMes09,nGMes10,nGMes11,nGMes12)
			Kx480Sub("F",_cFilialAtu,nFMes01,nFMes02,nFMes03,nFMes04,nFMes05,nFMes06,;
			nFMes07,nFMes08,nFMes09,nFMes10,nFMes11,nFMes12)
			nGMes01 := nGMes02 := nGMes03 := nGMes04 := nGMes05 := nGMes06 := 0
			nGMes07 := nGMes08 := nGMes09 := nGMes10 := nGMes11 := nGMes12 := 0
			nFMes01 := nFMes02 := nFMes03 := nFMes04 := nFMes05 := nFMes06 := 0
			nFMes07 := nFMes08 := nFMes09 := nFMes10 := nFMes11 := nFMes12 := 0
		ELSEIF aReturn[8] == 4
			Kx480Sub("P",cProdAtu,nPMes01,nPMes02,nPMes03,nPMes04,nPMes05,nPMes06,;
			nPMes07,nPMes08,nPMes09,nPMes10,nPMes11,nPMes12)
			Kx480Sub("G",cGrupoAtu,nGMes01,nGMes02,nGMes03,nGMes04,nGMes05,nGMes06,;
			nGMes07,nGMes08,nGMes09,nGMes10,nGMes11,nGMes12)
			nPMes01 := nPMes02 := nPMes03 := nPMes04 := nPMes05 := nPMes06 := 0
			nPMes07 := nPMes08 := nPMes09 := nPMes10 := nPMes11 := nPMes12 := 0
			nGMes01 := nGMes02 := nGMes03 := nGMes04 := nGMes05 := nGMes06 := 0
			nGMes07 := nGMes08 := nGMes09 := nGMes10 := nGMes11 := nGMes12 := 0
		ENDIF
		EXIT
	ENDIF
	
	dbSkip()
	
	IF aReturn[8] == 1
		IF TRB->FILIAL  <> _cFilialAtu
			Kx480Sub("F",_cFilialAtu,nFMes01,nFMes02,nFMes03,nFMes04,nFMes05,nFMes06,;
			nFMes07,nFMes08,nFMes09,nFMes10,nFMes11,nFMes12,cDescPro,cDescGru)
			nFMes01 := nFMes02 := nFMes03 := nFMes04 := nFMes05 := nFMes06 := 0
			nFMes07 := nFMes08 := nFMes09 := nFMes10 := nFMes11 := nFMes12 := 0
		ENDIF
	ELSEIF aReturn[8] == 2
		IF TRB->PRODUTO <> cProdAtu
			Kx480Sub("P",cProdAtu,nPMes01,nPMes02,nPMes03,nPMes04,nPMes05,nPMes06,;
			nPMes07,nPMes08,nPMes09,nPMes10,nPMes11,nPMes12,cDescPro,cDescGru)
			nPMes01 := nPMes02 := nPMes03 := nPMes04 := nPMes05 := nPMes06 := 0
			nPMes07 := nPMes08 := nPMes09 := nPMes10 := nPMes11 := nPMes12 := 0
		ENDIF
	ELSEIF aReturn[8] == 3
		IF TRB->FILIAL <> _cFilialAtu .OR. TRB->GRUPO <> cGrupoAtu
			Kx480Sub("G",cGrupoAtu,nGMes01,nGMes02,nGMes03,nGMes04,nGMes05,nGMes06,;
			nGMes07,nGMes08,nGMes09,nGMes10,nGMes11,nGMes12,cDescPro,cDescGru)
			nGMes01 := nGMes02 := nGMes03 := nGMes04 := nGMes05 := nGMes06 := 0
			nGMes07 := nGMes08 := nGMes09 := nGMes10 := nGMes11 := nGMes12 := 0
		ENDIF
		IF TRB->FILIAL <> _cFilialAtu
			Kx480Sub("F",_cFilialAtu,nFMes01,nFMes02,nFMes03,nFMes04,nFMes05,nFMes06,;
			nFMes07,nFMes08,nFMes09,nFMes10,nFMes11,nFMes12,cDescPro,cDescGru)
			nFMes01 := nFMes02 := nFMes03 := nFMes04 := nFMes05 := nFMes06 := 0
			nFMes07 := nFMes08 := nFMes09 := nFMes10 := nFMes11 := nFMes12 := 0
		ENDIF
	ELSEIF aReturn[8] == 4
		IF TRB->GRUPO <> cGrupoAtu .OR. TRB->PRODUTO <> cGrupoAtu
			Kx480Sub("P",cProdAtu,nPMes01,nPMes02,nPMes03,nPMes04,nPMes05,nPMes06,;
			nPMes07,nPMes08,nPMes09,nPMes10,nPMes11,nPMes12,cDescPro,cDescGru)
			nPMes01 := nPMes02 := nPMes03 := nPMes04 := nPMes05 := nPMes06 := 0
			nPMes07 := nPMes08 := nPMes09 := nPMes10 := nPMes11 := nPMes12 := 0
		ENDIF
		IF TRB->GRUPO <> cGrupoAtu
			Kx480Sub("G",cGrupoAtu,nGMes01,nGMes02,nGMes03,nGMes04,nGMes05,nGMes06,;
			nGMes07,nGMes08,nGMes09,nGMes10,nGMes11,nGMes12,cDescPro,cDescGru)
			nGMes01 := nGMes02 := nGMes03 := nGMes04 := nGMes05 := nGMes06 := 0
			nGMes07 := nGMes08 := nGMes09 := nGMes10 := nGMes11 := nGMes12 := 0
		ENDIF
	ENDIF
	
	_cFilialAtu  := TRB->FILIAL
	cGrupoAtu:= TRB->GRUPO
	cProdAtu := TRB->PRODUTO
END

@ li,000 PSAY STR028
@ li,058 PSAY nTMes01 PICTURE cPict
@ li,070 PSAY nTMes02 PICTURE cPict
@ li,082 PSAY nTMes03 PICTURE cPict
@ li,094 PSAY nTMes04 PICTURE cPict
@ li,106 PSAY nTMes05 PICTURE cPict
@ li,118 PSAY nTMes06 PICTURE cPict
@ li,130 PSAY nTMes07 PICTURE cPict
@ li,142 PSAY nTMes08 PICTURE cPict
@ li,154 PSAY nTMes09 PICTURE cPict
@ li,166 PSAY nTMes10 PICTURE cPict
@ li,178 PSAY nTMes11 PICTURE cPict
@ li,190 PSAY nTMes12 PICTURE cPict

Roda(0,"",tamanho)

IF !EMPTY(cNomInd)
	FErase(cNomInd+OrdBagExt())
ENDIF

Set Filter To

If aReturn[5] == 1
	Set Printer To
	Commit
	ourspool(cWnrel) //Chamada do Spool de Impressao
Endif

MS_FLUSH() //Libera fila de relatorios em spool

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  | Kx480Sub |Autor  TI1469 - Paulo Felix | Data   17/10/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Executa os subtotais do relatorio                          |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx480Sub(cOper,cPar,nVal01,nVal02,nVal03,nVal04,nVal05,nVal06,;
nVal07,nVal08,nVal09,nVal10,nVal11,nVal12,cProduto,cGrupo)
IF cOper == "P"  // Imprime subtotais por grupo de transação
	IF mv_par08 == 1
		@ li,000 PSAY STR022 + cPar
		@ li,028 PSAY cProduto
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ELSE
		@ li,000 PSAY STR031 + cPar
		@ li,028 PSAY cProduto
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ENDIF
ENDIF

IF cOper == "F"  // Imprime subtotais por grupo de transação
	IF mv_par08 == 1
		@ li,000 PSAY STR023 + cPar
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ELSE
		@ li,000 PSAY STR032 + cPar
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ENDIF
ENDIF

IF cOper == "G"  // Imprime subtotais por grupo de transação
	IF mv_par08 == 1
		@ li,000 PSAY STR021 + cPar
		@ li,028 PSAY cGrupo
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ELSE
		@ li,000 PSAY STR030 + cPar
		@ li,028 PSAY cGrupo
		@ li,058 PSAY nVal01 PICTURE cPict
		@ li,070 PSAY nVal02 PICTURE cPict
		@ li,082 PSAY nVal03 PICTURE cPict
		@ li,094 PSAY nVal04 PICTURE cPict
		@ li,106 PSAY nVal05 PICTURE cPict
		@ li,118 PSAY nVal06 PICTURE cPict
		@ li,130 PSAY nVal07 PICTURE cPict
		@ li,142 PSAY nVal08 PICTURE cPict
		@ li,154 PSAY nVal09 PICTURE cPict
		@ li,166 PSAY nVal10 PICTURE cPict
		@ li,178 PSAY nVal11 PICTURE cPict
		@ li,190 PSAY nVal12 PICTURE cPict
	ENDIF
ENDIF

li++
li++

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx340Grava|Autor  TI1469 - Paulo Felix | Data   25/08/2000  |
+----------+----------+----------------------------+--------------------|
|Descricao | Grava dados do arquivo temporario de transacao do relatorio|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
STATIC Function Kx340Grava(aGravaDados)
LOCAL nFor

//
// Seleciona a área de trabalho e grava os dados informador via parametro
//
dbSelectArea("TRB")
RecLock("TRB",.T.)

FOR nFor := 1 TO FCOUNT()
	FIELDPUT(nFor, aGravaDados[nFor])
NEXT

MsUnlock()

RETURN

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx480Grava|Autor TI1122-Marcos Farineli| Data   19/01/2001  |
+----------+----------+----------------------------+--------------------|
|Descricao | Grava dados do arquivo temporario de transacao do relatorio|
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx480Grava(aValTrab,aDadosTrab)

Local aAreaGrv := GetArea()

Reclock("TRB",.T.)
TRB->FILIAL  := _cFilialAnt
TRB->PRODUTO := cProdAnt
TRB->GRUPO   := cGrupAnt
TRB->DESCPRO := cDescAnt
TRB->ATUAL   := nQtdAnt
TRB->CM      := nCMAnt

dbSelectArea("SBM")
dbSetOrder(1)
dbSeek(xFilial("SBM") + cGrupAnt)
If Found()
	TRB->DESCGRU := SBM->BM_DESC
Endif

TRB->QUANT1 := aValTrab[1]
TRB->QUANT2 := aValTrab[2]
TRB->QUANT3 := aValTrab[3]
TRB->QUANT4 := aValTrab[4]
TRB->QUANT5 := aValTrab[5]
TRB->QUANT6 := aValTrab[6]
TRB->QUANT7 := aValTrab[7]
TRB->QUANT8 := aValTrab[8]
TRB->QUANT9 := aValTrab[9]
TRB->QUANT10:= aValTrab[10]
TRB->QUANT11:= aValTrab[11]
TRB->QUANT12:= aValTrab[12]
TRB->ESTSEG := nLMAnt
TRB->LE     := nLEAnt
TRB->ULTCOM := dUCAnt
TRB->ULTVEN := dDataAnt
MSUnlock()

RestArea(aAreaGrv)

Return

/*
+----------+----------+----------------------------+--------------------+
|Programa  |Kx480CalcM|Autor TI1122-Marcos Farineli| Data   19/01/2001  |
+----------+----------+----------------------------+--------------------|
|Descricao | Direciona o array para o mes correto na totalizacao        |
+----------+------------------------------------------------------------|
|Uso       | Especifico projeto Kodak                                   |
+-----------------------------------------------------------------------+
*/
Static Function Kx480CalcM(aAno)

Local nI,nRet

nMesAtu := Month(SD2->D2_EMISSAO)

For nI:=1 to Len(aAno)
	If nMesAtu == aAno[nI]
		nRet := nI
	EndIf
Next nI

Return(nRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KAjustaSX1   ³Autor ³ Fabio Fongaro        ³Data³ 13/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta perguntas do SX1                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION KAjustaSX1()
LOCAL aArea := GetArea()
LOCAL aRegistros := {}
LOCAL nAx := 0
LOCAL nAy := 0

AADD(aRegistros,{"KEXR09","09","Custo              ?","¨Costo             ?","Cost               ?","mv_ch9","N",1,0,1,"C","","mv_par09","Medio       ","Promedio ","Average ","","","Ultimo Pr. Comp","Ultimo Pr. Comp","Last Purch. Pr.","","","","","","","","","","","","","","","","","","",""})
FOR nAx := 1 TO LEN(aRegistros)
	IF !SX1->(DBSEEK(aRegistros[nAx,1]+aRegistros[nAx,2]))
		RECLOCK("SX1",.T.)
		FOR nAy := 1 TO SX1->(FCOUNT())
			If nAy <= Len(aRegistros[nAx])
				SX1->(FIELDPUT(nAy,aRegistros[nAx,nAy]))
			EndIf
		NEXT nAy
		SX1->(MSUNLOCK())
	ENDIF
NEXT nAx

RestArea(aArea)
RETURN NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ KULTPRC      ³Autor ³ Fabio Fongaro        ³Data³ 13/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve o ultimo preco do produto posicionado              ³±±
±±³          ³ convertido para a moeda selecionada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION KULTPRC(_nMoeda)
LOCAL _nValor := xMoeda(SB1->B1_UPRC,1,_nMoeda,dDatabase)
RETURN _nValor

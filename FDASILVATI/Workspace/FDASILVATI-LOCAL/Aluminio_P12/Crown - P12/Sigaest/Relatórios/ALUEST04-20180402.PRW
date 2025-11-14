#Include "Protheus.ch"
#include "TbiConn.ch"
#include "TbiCode.ch"
#Include "TopConn.ch"

//Constantes
#Define STR_PULA Chr(13)+Chr(10)
#DEFINE MAXPASSO 4

User Function ALUEST04()

	SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG,_aArray,_nI")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC2,cArquivo,cProd,Ddata")
SetPrvt("CABEC1,TITULO,_cCRWOrdem,aLISTA,_nQtdRegua,nTot,oFWMsExcel,oExcel,dDataXLS")
SetPrvt("_nAa,_nAb,_nAc,_nAd,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk,_nAl,_nAm,nAn")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUEST04 ³ Autor ³ Adriano Marion        ³ Data ³ 28/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Producao - Nova Versao - Novos Totalizadores  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion         ³22/10/07³Adicionado filtro de turno                    ³±±
±±³Luiz Cesar     ³25/01/08³Corrigida Montagem de variavel mes anterior   ³±±
±±³Luiz Cesar     ³29/01/08³Corricao do Nome do Programa na impressao     ³±±
±±³Marion         ³13/02/09³Ajuste tamanho campo d3_doc                   ³±±
±±³Cristiane      ³17/08/09³Tratar o ultimo registro da tabela PA2-Mov Eti³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³10/11/11³ Chamado 214637 - Tratar impressao por dia    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe (MRC)  ³11/11/11³ Melhoria S/N - Inclusao Regua Processamento  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Bruno (MRC)   ³351544  ³ Colocado totalizador por linha de producao   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Fabio (MRC)   ³336594  ³ Adicionada função para exportação Excel      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Luiz Cesar mrc³ 16/01/2017 ³ 357378 Correcao totalizador final        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cString  := "SD3"
wnrel    := "ALUEST04"
cDesc    := "Este programa ira imprimir o Relatorio de Producao."
tamanho  := "M"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    :="CRWPRO"
nLastKey := 0
/*
Luiz Cesar - 29/01/2008 correcao do nome
*/
//nomeprog := "CRWPROD"
nomeprog := "ALUEST04"
m_pag    := 1
nTipo    := 0
Li       := 61
cabec2   := "TM T L  Data      Hora   Seq.   Etiq.      OBS"
aLISTA:={}
_aArray	:=	{}
_nI		:=	0
pergunte("CRWPRO",.F.)

titulo := "Relatorio de Producao"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","", .F. ,{},.T.,tamanho,,.F.)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

nTipo  := Iif(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1

//Felipe - 11/11/11 - Inclusao Regua Processamento
//GeraTrab()  //Gera arquivo de trabalho - base para o relatorio
Processa({||GeraTrab()}, "Aguarde... Verificando Arquivo de Produção..." )//Gera arquivo de trabalho - base para o relatorio

//Felipe - 11/11/11 - Inclusao Regua Processamento
//Relatorio() //Processamento do relatorio
Processa({||Relatorio()}, "Aguarde... Verificando Arquivo de Produção..." )//Processamento do relatorio

If mv_par13 == 2
	Etiqndis()  //Etiquetas nao distribuidas
Endif

roda(0,Space(10),"M")
set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

DbSelectArea("TRB")
DbCloseArea()
DbSelectArea("CB0TRB")
DbCloseArea()
DbSelectArea("PA2TRB")
DbCloseArea()

Return


*----------------------*
Static Function GeraTrab()
*----------------------*

_cQuery := "SELECT * FROM " +RetSqlName('SD3')					+ STR_PULA
_cQuery += " WHERE D3_FILIAL = '" + xFilial('SD3') + "'"		+ STR_PULA
_cQuery += " AND   D_E_L_E_T_ = ' '"							+ STR_PULA
_cQuery += " AND   D3_EMISSAO >= '" + Dtos(MV_PAR01) + "'"		+ STR_PULA
_cQuery += " AND   D3_EMISSAO <= '" + Dtos(MV_PAR02) + "'"		+ STR_PULA
_cQuery += " AND   D3_ESTORNO <> 'S'"							+ STR_PULA
_cQuery += " AND   D3_CLINHA >= '" + MV_PAR05 + "'"				+ STR_PULA
_cQuery += " AND   D3_CLINHA <= '" + MV_PAR06 + "'"				+ STR_PULA
*------------------------------*
* Alterado por Marion em 22/10/07 *
*------------------------------*
_cQuery += " AND   D3_CTURNO >= '" + MV_PAR03 + "'"
_cQuery += " AND   D3_CTURNO <= '" + MV_PAR04 + "'"
*------------------------------*
_cQuery += " AND   D3_ETIQ >= '" + MV_PAR09 + "'"
_cQuery += " AND   D3_ETIQ <= '" + MV_PAR10 + "'"
_cQuery += " AND   D3_COD >= '" + MV_PAR11 + "'"
_cQuery += " AND   D3_COD <= '" + MV_PAR12 + "'"
If MV_PAR13 == 1
	_cQuery += " AND D3_TM IN('012')"
ElseIf MV_PAR13 == 2
	_cQuery += " AND D3_TM IN('001','004','014','015')"
Endif
If mv_par07 == 1
	_cQuery += " ORDER BY D3_COD,D3_ETIQ"
	_cCRWOrdem := "Produto"
ElseIf mv_par07 == 2
	_cQuery += " ORDER BY D3_OP,D3_ETIQ"
	_cCRWOrdem := "OP"
	// Felipe - 10/11/11 - Tratar impressao por dia (ordena por emissao)
ElseIf mv_par07 == 3
	_cQuery += " ORDER BY D3_EMISSAO,D3_COD,D3_ETIQ"
	_cCRWOrdem := "DATA"
Endif
MemoWrit("ALUEST04_SD3",_cQuery)
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRB", .F., .F. )

//Gera arq. trabalaho para etiquetas nao distribuidas
_cQuery := "SELECT * FROM " +RetSqlName('CB0')				+ STR_PULA
_cQuery += " WHERE CB0_FILIAL = '" + xFilial('CB0') + "'"	+ STR_PULA
_cQuery += " AND   D_E_L_E_T_ = ' '"						+ STR_PULA
_cQuery += " AND   CB0_DTNASC >= '" + Dtos(MV_PAR01) + "'"	+ STR_PULA
_cQuery += " AND   CB0_DTNASC <= '" + Dtos(MV_PAR02) + "'"	+ STR_PULA
_cQuery += " AND   CB0_LOCALI = ' '"						+ STR_PULA
_cQuery += " AND   CB0_LOCAL <> '25'"						+ STR_PULA
_cQuery += " AND   CB0_CTURNO >= '" + MV_PAR03 + "'"		+ STR_PULA
_cQuery += " AND   CB0_CTURNO <= '" + MV_PAR04 + "'"		+ STR_PULA
_cQuery += " AND   CB0_CODPRO >= '" + MV_PAR11 + "'"		+ STR_PULA
_cQuery += " AND   CB0_CODPRO <= '" + MV_PAR12 + "'"		+ STR_PULA
MemoWrit("ALUEST04_CB0",_cQuery)
_cQuery := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "CB0TRB", .F., .F. )

//Gera arq. trabalaho para etiquetas de meses anteriores colocadas em HFI
_cQuery := "SELECT * FROM " +RetSqlName('PA2')				+ STR_PULA
_cQuery += " WHERE PA2_FILIAL = '" + xFilial('PA2') + "'"	+ STR_PULA
_cQuery += " AND   D_E_L_E_T_ = ' '"						+ STR_PULA
_cQuery += " AND   PA2_DTENT >= '" + Dtos(MV_PAR01) + "'"	+ STR_PULA
_cQuery += " AND   PA2_DTENT <= '" + Dtos(MV_PAR02) + "'"	+ STR_PULA
MemoWrit("ALUEST04_PA2",_cQuery)
_cQuery := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "PA2TRB", .F., .F. )
Return


*-----------------------*
Static Function Relatorio()
*-----------------------*
_cOBS := ""
_nVez := 1
_nQtdLtA := 0
_nQtdPlA := 0
_nQtdLtB := 0
_nQtdPlB := 0
_nQtdLtD := 0
_nQtdPlD := 0
_nQtdLtE := 0
_nQtdPlE := 0
_nQtdLtF := 0
_nQtdPlF := 0
_nQtdLtG := 0
_nQtdPlG := 0
_nQtdLtH := 0
_nQtdPlH := 0
_nQtdLtI := 0
_nQtdPlI := 0
_nQtdLtJ := 0
_nQtdPlJ := 0
_nQtdLtK := 0
_nQtdPlK := 0
_nTotLtA := 0
_nTotLtA := 0
_nTotPlA := 0
_nTotLtB := 0
_nTotPlB := 0
_nTotLtC := 0
_nTotPlC := 0
_nTotLtD := 0
_nTotPlD := 0
_nTotLtE := 0
_nTotPlE := 0
_nTotLtF := 0
_nTotPlF := 0
_nTotLtG := 0
_nTotPlG := 0
_nTotLtH := 0
_nTotPlH := 0
_nTotLtI := 0
_nTotPlI := 0
_nTotLtJ := 0
_nTotPlJ := 0
_nTotLtK := 0
_nTotPlK := 0
_nQtdRegua := 0
_nQtdProd  := 0
_cProdAnt  := ""
_cDescrAnt := ""
nTot		:=	0
_nAa	:=	0
_nAb	:=	0
_nAc	:=	0
_nAd	:=	0
_nAe	:=	0
_nAf	:=	0
_nAg	:=	0
_nAh	:=	0
_nAi	:=	0
_nAj	:=	0
_nAk	:=	0
_nAl	:=	0
_nAm	:=	0
_nAn	:=  0 

//bruno
_nQtdLtLn1 :=0
_nQtdPlLn1 :=0
_nQtdLtLn2 :=0
_nQtdPlLn2 :=0
_nQtdLtLn3 :=0
_nQtdPlLn3 :=0
_nQtdLtLn4 :=0
_nQtdPlLn4 :=0
_nQtdLtLn5 :=0
_nQtdPlLn5 :=0
_nQtdLtLn6 :=0
_nQtdPlLn6 :=0
_nQtdLtLn7 :=0
_nQtdPlLn7 :=0
_nQtdLtLn8 :=0
_nQtdPlLn8 :=0
_nTotLtLn1 := 0
_nTotPlLn1 := 0
_nTotLtLn2 := 0
_nTotPlLn2 := 0
_nTotLtLn3 := 0
_nTotPlLn3 := 0
_nTotLtLn4 := 0
_nTotPlLn4 := 0
_nTotLtLn5 := 0
_nTotPlLn5 := 0
_nTotLtLn6 := 0
_nTotPlLn6 := 0
_nTotLtLn7 := 0
_nTotPlLn7 := 0

//bruno

//Felipe - 11/11/11 - Inclusao Regua Processamento (Monta a regua)
DbSelectArea("TRB")
TRB->(dbGoTop())
dbEval( {|| _nQtdRegua++ })
TRB->(dbGoTop())
ProcRegua(_nQtdRegua)
_cProdAnt := TRB->D3_COD

While !Eof()
	
	//Felipe - 11/11/11 - Inclusao Regua Processamento (Incrementa a regua)
	IncProc( "Aguarde, Verificando Produção... Etiqueta: " + TRB->D3_ETIQ )
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + TRB->D3_COD)
	
	If Li > 58
		titulo := "Relatorio de Producao - Ordem " + _cCRWOrdem
		cabec2   := "TM T L  Data      Hora   Seq.   Etiq.  Documento          OBS"
		cabec1   := "Periodo.: " + DTOC(mv_par01) + " a " + DTOC(mv_par02)
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	If _nVez == 1
		Li := Li + 2
		If mv_par07 == 1
			cAnt := TRB->D3_COD
		ElseIf mv_par07 == 2
			cAnt := TRB->D3_OP
			// Felipe - 10/11/11 - Tratar impressao por dia
		ElseIf mv_par07 == 3
			cAnt := TRB->D3_EMISSAO
		EndIf
		_nVez := 2
		@Li,001 PSAY _cCRWOrdem + ".: "
		// Felipe - 10/11/11 - Tratar impressao por dia
		If mv_par07 == 3
			@Li,012 PSAY STOD(cAnt)
		Else
			@Li,012 PSAY cAnt
			@Li,028 PSAY SUBSTR(SB1->B1_DESC,1,40)
		EndIf
		Li := Li + 2
	Endif
	
	If mv_par07 == 1
		cAtu := TRB->D3_COD
	ElseIf mv_par07 == 2
		cAtu := TRB->D3_OP
		// Felipe - 10/11/11 - Tratar impressao por dia
	ElseIf mv_par07 == 3
		cAtu := TRB->D3_EMISSAO
	EndIf
	
	If cAnt == cAtu
		
		// Felipe - 10/11/11 - Tratar impressao por dia
		If mv_par07 == 3 .AND. mv_par08 == 2
			If _cProdAnt <> TRB->D3_COD
				_aAreaSB1 := SB1->(GetArea())
				_cDescrAnt := Posicione("SB1",1,xFilial("SB1") + _cProdAnt , "B1_DESC")
				SB1->(RestArea(_aAreaSB1))
				//1
				@ Li,001 PSAY "--> TOTAL DO PRODUTO " + Alltrim(_cProdAnt) + " - " + Alltrim(Substr(_cDescrAnt,1,40)) + ": " + Alltrim(Transform(_nQtdProd,"@E 999,999,999.999"))
				Li := Li + 2
				_nQtdProd 	:=	TRB->D3_QUANT
				_cProdAnt	:=	TRB->D3_COD
			Else
				_nQtdProd := _nQtdProd + TRB->D3_QUANT
			EndIf
		EndIf
		
		If TRB->D3_TM == "001" //Producao Normal
			
			_cOBS := ""
			_nQtdLtA += TRB->D3_QUANT //Total de Latas Produzidas
			_nAa	+=	TRB->D3_QUANT
			_nQtdPlA += 1             //Total de Paletes Produzidas
			_nAn	+= 1
			////------Bruno
			If TRB->D3_CLINHA ='1'
				_nQtdLtLn1 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn1 += 1
				
			ElseIf TRB->D3_CLINHA ='2'
				_nQtdLtLn2 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn2 += 1
				
			ElseIf TRB->D3_CLINHA ='3'
				_nQtdLtLn3 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn3 += 1
				
			ElseIf TRB->D3_CLINHA ='4'
				_nQtdLtLn4 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn4 += 1
				
			ElseIf TRB->D3_CLINHA ='5'
				_nQtdLtLn5 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn5 += 1
				
			ElseIf TRB->D3_CLINHA ='6'
				_nQtdLtLn6 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn6 += 1
				
			Else
				_nQtdLtLn7 += TRB->D3_QUANT //Total de Latas Produzidas
				_nQtdPlLn7 += 1
				
			EndIf
			////------Fim bruno
			
			
			//Trata HFI
			DbSelectArea("PA2")
			dbOrderNickName("PA2CODETI")
			If DbSeek(xFilial("PA2") + TRB->D3_ETIQ)
				_cOBS := "HFI"
				_nQtdLtB += TRB->D3_QUANT //Total de Latas em HFI
				_nAb	 += TRB->D3_QUANT //Total de Latas em HFI
				_nQtdPlB += 1			   //Total de Paletes em HFI
				
				DbSelectArea("CB0")
				DbSetOrder(1)
				If DbSeek(xFilial("CB0") + TRB->D3_ETIQ)
					If CB0->CB0_CCAREA == " "
						_cOBS += " / Devolvida Estoque"
						_nQtdLtK += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_nAk	 += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_nQtdPlK += 1             //Total de Paletes Devolvidas para Estoque
					ElseIf CB0->CB0_CCAREA == "S"
						_cOBS += " / Sucata"
					ElseIf CB0->CB0_CCAREA == "R"
						_cOBS += " / Retrabalho"
					EndIf
				Endif
			Endif
			
			ImpDet()
			
		ElseIf TRB->D3_TM == "004" //Retrabalho Normal
			
			_cOBS := ""
			
			/* Luiz Cesar - 25/01/2008 - Corrigida Montagem da variavel referente ao mes anterior
			*/// cMesAnoS := Substr(TRB->D3_EMISSAO,1,4) + Alltrim(Str(Val(Substr(TRB->D3_EMISSAO,5,2))))
			
			_cMesAnoS := Substr(TRB->D3_EMISSAO,1,6)
			//Trata Retrabalho
			DbSelectArea("PA1")
			DbOrderNickName("PA1CODETI")
			DbGoTop()
			If DbSeek(xFilial("PA1") + ALLTRIM(TRB->D3_ETIQ) + "    S")
				cCRWOp := PA1->PA1_OP
				DbSelectArea("PA1")
				DbOrderNickName("PA1OP")
				DbGoTop()
				DbSeek(xFilial("PA1") + cCRWOp)
				Do While PA1->PA1_OP == cCRWOp .and. PA1->PA1_TIPO == "E" .and. !eof()
					DbSelectArea("SD3")
					DbOrderNickName("D3ETIQ")
					DbSeek(xFilial("SD3") + Alltrim(PA1->PA1_CODETI))
					_cMesAnoE := Alltrim(Str(Year(SD3->D3_EMISSAO))) + Alltrim(StrZero(Month(SD3->D3_EMISSAO),2))
					
					If _cMesAnoS == _cMesAnoE
						_cOBS += "Retrabalho do Mes Etiq.Entrada " + Alltrim(PA1->PA1_CODETI)
						_nQtdLtF += TRB->D3_QUANT //Total de Latas Retrabalhadas no mes
						_nAf	 += TRB->D3_QUANT //Total de Latas Retrabalhadas no mes
						_nQtdPlF += 1             //Total de Paletes Retrabalhados no mes
						Exit
						//Trata Retrabalho Mes Anterior
					ElseIf _cMesAnoS > _cMesAnoE
						DbSelectArea("PA2")
						dbOrderNickName("PA2CODETI")
						*-----------------------------------*
						* Alterado por Cristiane em 17/08/09*
						*-----------------------------------*
						_cMesHFI:= ' '
						If DbSeek(xFilial("PA2") + Alltrim(PA1->PA1_CODETI))
							Do While xFilial("PA2")=xFilial("PA1") .AND. Alltrim(PA2->PA2_CODETI) == Alltrim(PA1->PA1_CODETI) .and. !eof()
								_cMesHFI := Alltrim(Str(Year(PA2->PA2_DTENT))) + Alltrim(StrZero(Month(PA2->PA2_DTENT),2))
								DbSkip()
							Enddo
						Endif
						*-----------------------------------*
						//Trata Retrabalho HFI Anteiores
						If _cMesAnoS > _cMesHFI
							_cOBS += "Retrabalho HFI Anteriores Etiq.Entrada " + Alltrim(PA1->PA1_CODETI)
							_nQtdLtG += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
							_nAg	 += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
							_nQtdPlG += 1             //Total de Paletes Devolvidas para Estoque
							//Trata Retrabalho HFI Estoque
						ElseIf _cMesAnoS == _cMesHFI
							_cOBS += "Retrabalho HFI Estoque Etiq.Entrada " + Alltrim(PA1->PA1_CODETI)
							_nQtdLtH += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
							_nAh += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
							_nQtdPlH += 1             //Total de Paletes Devolvidas para Estoque
						Endif
						Exit
					Endif
					DbSelectArea("PA1")
					DbSkip()
				Enddo
			Endif
			
			//Trata HFI Retrabalho
			DbSelectArea("PA2")
			dbOrderNickName("PA2CODETI")
			If DbSeek(xFilial("PA2") + TRB->D3_ETIQ)
				_cOBS += " / HFI"
				_nQtdLtB += TRB->D3_QUANT //Total de Latas em HFI
				_nAb	 += TRB->D3_QUANT //Total de Latas em HFI
				_nQtdPlB += 1			   //Total de Paletes em HFI
				DbSelectArea("CB0")
				DbSetOrder(1)
				If DbSeek(xFilial("CB0") + TRB->D3_ETIQ)
					If CB0->CB0_CCAREA == " "
						_cOBS += " / Devolvida Estoque"
						_nQtdLtK += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_nAk	 += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_nQtdPlK += 1             //Total de Paletes Devolvidas para Estoque
					ElseIf CB0->CB0_CCAREA == "S"
						_cOBS += " / Sucata"
					ElseIf CB0->CB0_CCAREA == "R"
						_cOBS += " / Retrabalho"
					Endif
				Endif
			Endif
			
			ImpDet()
			
		ElseIf TRB->D3_TM == "015" //Devolucao de Cliente
			
			_cOBS := "Operacao 015"
			_nQtdLtD += TRB->D3_QUANT //Total de Latas Produzidas
			_nAd	 += TRB->D3_QUANT //Total de Latas Produzidas
			_nQtdPlD += 1             //Total de Paletes Produzidas
			
			//Trata HFI
			DbSelectArea("PA2")
			dbOrderNickName("PA2CODETI")
			If DbSeek(xFilial("PA2") + TRB->D3_ETIQ)
				_cOBS += " / HFI"
				_nQtdLtE += TRB->D3_QUANT //Total de Latas em HFI
				_nAe	 += TRB->D3_QUANT //Total de Latas em HFI
				_nQtdPlE += 1			   //Total de Paletes em HFI
				
				DbSelectArea("CB0")
				DbSetOrder(1)
				If DbSeek(xFilial("CB0") + TRB->D3_ETIQ)
					If CB0->CB0_CCAREA == " "
						_cOBS += " / Devolvida Estoque"
						_nQtdLtJ += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_naJ	 += TRB->D3_QUANT //Total de Latas Devolvidas para Estoque
						_nQtdPlJ += 1             //Total de Paletes Devolvidas para Estoque
					ElseIf CB0->CB0_CCAREA == "S"
						_cOBS += " / Sucata"
					ElseIf CB0->CB0_CCAREA == "R"
						_cOBS += " / Retrabalho"
					EndIf
				Endif
			Endif
			
			ImpDet()
			
		ElseIf TRB->D3_TM == "014" //Retrabalho Devolucao Cliente
			
			_cOBS := "Retrabalho Dev Cliente"
			_nQtdLtI += TRB->D3_QUANT //Total de Latas em HFI
			_nAi	 += TRB->D3_QUANT //Total de Latas em HFI
			_nQtdPlI += 1			   //Total de Paletes em HFI
			
			//Trata Retrabalho
			DbSelectArea("PA1")
			DbOrderNickName("PA1CODETI")
			DbGoTop()
			If DbSeek(xFilial("PA1") + ALLTRIM(TRB->D3_ETIQ) + "    S")
				cCRWOp := PA1->PA1_OP
				DbSelectArea("PA1")
				DbOrderNickName("PA1OP")
				DbGoTop()
				DbSeek(xFilial("PA1") + cCRWOp)
				Do While PA1->PA1_OP == cCRWOp .and. PA1->PA1_TIPO == "E" .and. !eof()
					DbSelectArea("SD3")
					DbOrderNickName("D3ETIQ")
					DbSeek(xFilial("SD3") + Alltrim(PA1->PA1_CODETI))
					_cOBS += " Etiq.Entrada " + Alltrim(PA1->PA1_CODETI)
					DbSelectArea("PA1")
					DbSkip()
				Enddo
			Endif
			
			ImpDet()
			
		ElseIf TRB->D3_TM == "012"  //Sucata
			
			If mv_par08 == 2
				@Li,001 PSAY TRB->D3_TM
				@Li,005 PSAY TRB->D3_CTURNO
				@Li,007 PSAY TRB->D3_CLINHA
				@Li,009 PSAY Substr(TRB->D3_EMISSAO,7,2) + "/" + Substr(TRB->D3_EMISSAO,5,2) + "/" + Substr(TRB->D3_EMISSAO,3,2)
				@Li,018 PSAY TRB->D3_HORA
				@Li,027 PSAY TRB->D3_CRWSEQ
				@Li,033 PSAY TRB->D3_ETIQ
				@Li,040 PSAY TRB->D3_DOC
				@Li,050 PSAY "PESO:"
				@Li,056 PSAY TRB->D3_QUANT
				Li := Li + 1
			Endif
			
			_nQtdLtA += TRB->D3_QUANT //Total de Sucatas Produzidas
			_nAa	 += TRB->D3_QUANT //Total de Sucatas Produzidas
			_nQtdPlA += 1             //Total de Paletes Produzidas
			
		Endif
		
		If MV_PAR07==3 .AND. MV_PAR14==1
			dDataXLS	:=	StoD(TRB->D3_EMISSAO)
			dDataXLS	:=	DtoC(dDataXLS)
			aAdd(_aArray,	{dDataXLS,Alltrim(TRB->D3_COD),_nAa	,_nAb,_nAc,_nAd	,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk	,(_nAa-_nAb+_nAf+_nAg+_nAk)	,((_nAa-_nAb+_nAf+_nAg+_nAk)+_nAh+_nAi+_nAj),_nAn})
			_nAa	:=	0
			_nAb	:=	0
			_nAc	:=	0
			_nAd	:=	0
			_nAe	:=	0
			_nAf	:=	0
			_nAg	:=	0
			_nAh	:=	0
			_nAi	:=	0
			_nAj	:=	0
			_nAk	:=	0
		Endif
		DbSelectArea("TRB")
		DbSkip()
		
		
	Else
		
		// Felipe - 10/11/11 - Tratar impressao por dia
		If mv_par07 == 3 .AND. mv_par08 == 2
			_aAreaSB1  := SB1->(GetArea())
			_cDescrAnt := Posicione("SB1",1,xFilial("SB1") + _cProdAnt , "B1_DESC")
			SB1->(RestArea(_aAreaSB1))
			//2
			@ Li,001 PSAY "--> TOTAL DO PRODUTO " + Alltrim(_cProdAnt) + " - " + Alltrim(Substr(_cDescrAnt,1,40)) + ": " + Alltrim(Transform(_nQtdProd,"@E 999,999,999.999"))
			Li := Li + 2
			_nQtdProd := 0
			_cProdAnt := TRB->D3_COD
		EndIf
		
		TotProd()
		_nVez := 1
		Loop
		
	Endif
	
Enddo

// Felipe - 10/11/11 - Tratar impressao por dia
If mv_par07 == 3 .AND. mv_par08 == 2 .AND. _nQtdProd > 0
	//3
	@ Li,001 PSAY "--> TOTAL DO PRODUTO " + Alltrim(_cProdAnt) + " - " + Alltrim(SUBSTR(SB1->B1_DESC,1,40)) + ": " + Alltrim(Transform(_nQtdProd,"@E 999,999,999.999"))
	Li := Li + 2
EndIf
TotProd()
HFIAnterior()

If Li > 58
	titulo := "Relatorio de Producao - Ordem " + _cCRWOrdem
	cabec2   := "TM T L  Data      Hora   Seq.   Etiq.  Documento          OBS"
	cabec1   := "Periodo.: " + DTOC(mv_par01) + " a " + DTOC(mv_par02)
	cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
Endif

If mv_par13 == 2
	Li := Li + 2

	//bruno
	
	if MV_PAR06 >= "1" // 357378 - Luiz Cesar - Correção totais
 	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 01 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn1 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn1 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn1
	ENDIF   
	if MV_PAR06 >= "2" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 02 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn2 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn2 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn2
	endif        
	if MV_PAR06 >= "3" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 03 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn3 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn3 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   nTot	:= nTot+_nTotLtLn3
	   Li := Li + 1
	endif	   
	if MV_PAR06 >= "4" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 04 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn4 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn4 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn4
	endif	   
	if MV_PAR06 >= "5" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 05 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn5 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn5 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn5
	endif   
	if MV_PAR06 >= "6" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 06 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn6 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn6 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn6
	endif   
	if MV_PAR06 >= "7" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 07 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn7 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn7 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn7
	endif   
	
	//bruno
	cCRWStr := "(B)Total Geral enviado HFI mes atual (001/004)       ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtB  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlB Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(C)Total Geral enviado HFI mes anterior              ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtC  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlC Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(D)Total Geral recebido Devolucao Cliente (015)      ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtD  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlD Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(E)Total Geral enviado HFI Devolucao Cliente         ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtE  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlE Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(F)Total Geral Retrabalho HFI Mes Atual (001/004)    ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtF  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlF Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(G)Total Geral Retrabalho HFI Mes Anterior (001/004) ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtG  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlG Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(H)Total Geral Retrabalho HFI Estoque (001/004)      ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtH  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlH Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(I)Total Geral Retrabalho Devolucao Cliente (014)    ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtI  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlI Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(J)Total Geral Retorno Estoque HFI Devolucao Cliente ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtJ  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlJ Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(K)Total Geral Retorno Estoque HFI                   ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nTOTLtK  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nTOTPlK Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(T1)=A-B+F+G+K TOTAL GERAL PRODUCAO BOAS             ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY (_nTOTLtA-_nTOTLtB+_nTOTLtF+_nTOTLtG+_nTOTLtK)  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY (_nTOTPlA-_nTOTPlB+_nTOTPlF+_nTOTPlG+_nTOTPlK) Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(T2)=T1+H+I+J TOTAL GERAL BOAS ENVIADAS PARA ESTOQUE ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY ((_nTOTLtA-_nTOTLtB+_nTOTLtF+_nTOTLtG+_nTOTLtK)+_nTOTLtH+_nTOTLtI+_nTOTLtJ)  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY ((_nTOTPlA-_nTOTPlB+_nTOTPlF+_nTOTPlG+_nTOTPlK)+_nTOTPlH+_nTOTPlI+_nTOTPlJ) Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
Else
	Li := Li + 2
	@Li,001 PSAY Replicate("-",80)
	Li := Li + 1
	cCRWStr := "(A)Total Geral Produzido no periodo                 ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtA Picture "@e 999,999,999.999"
	@Li,072 PSAY "KG"
	Li := Li + 1
	@Li,001 PSAY Replicate("-",80)
EndIf
If MV_PAR07==3 .AND. MV_PAR13==2 .AND. MV_PAR14==1
	Geraplan()
Endif

Return



*---------------------*
Static Function TotProd()
*---------------------*

If mv_par13 == 2
	
	//Bruno
	_nTotLtLn1 += _nQtdLtLn1
	_nTotPlLn1 += _nQtdPlLn1
	_nTotLtLn2 += _nQtdLtLn2
	_nTotPlLn2 += _nQtdPlLn2
	_nTotLtLn3 += _nQtdLtLn3
	_nTotPlLn3 += _nQtdPlLn3
	_nTotLtLn4 += _nQtdLtLn4
	_nTotPlLn4 += _nQtdPlLn4
	_nTotLtLn5 += _nQtdLtLn5
	_nTotPlLn5 += _nQtdPlLn5
	_nTotLtLn6 += _nQtdLtLn6
	_nTotPlLn6 += _nQtdPlLn6
	_nTotLtLn7 += _nQtdLtLn7
	_nTotPlLn7 += _nQtdPlLn7
	
	//Bruno
	
	Li := Li + 2

	if MV_PAR06 >= "1"  // 357378 - Luiz Cesar - Correção totais
 	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 01 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn1 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn1 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn1
	ENDIF   
	if MV_PAR06 >= "2" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 02 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn2 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn2 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn2
	endif        
	if MV_PAR06 >= "3" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 03 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn3 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn3 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   nTot	:= nTot+_nTotLtLn3
	   Li := Li + 1
	endif	   
	if MV_PAR06 >= "4" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 04 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn4 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn4 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn4
	endif	   
	if MV_PAR06 >= "5" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 05 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn5 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn5 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn5
	endif   
	if MV_PAR06 >= "6" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 06 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn6 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn6 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn6
	endif   
	if MV_PAR06 >= "7" // 357378 - Luiz Cesar - Correção totais
	   cCRWStr := "(A)Total Geral Produzido no periodo Linha 07 (001)   ->"
	   @Li,001 PSAY cCRWStr
	   @Li,056 PSAY _nTotLtLn7 Picture "@e 999,999,999.999"
	   @Li,072 PSAY "Mi Latas / "
	   @Li,084 PSAY _nTOTPlLn7 Picture "@e 999,999,999.999"
	   @Li,100 PSAY "Pallet"
	   Li := Li + 1
	   nTot	:= nTot+_nTotLtLn7
	endif   
	//Bruno
	Li := Li + 1
	cCRWStr := "(B)Total enviado HFI mes atual (001/004)       ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtB  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlB Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(D)Total recebido Devolucao Cliente (015)      ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtD  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlD Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(E)Total enviado HFI Devolucao Cliente         ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtE  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlE Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(F)Total Retrabalho HFI Mes Atual (001/004)    ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtF  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlF Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(G)Total Retrabalho HFI Mes Anterior (001/004) ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtG  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlG Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(H)Total Retrabalho HFI Estoque (001/004)      ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtH  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlH Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(I)Total Retrabalho Devolucao Cliente (014)    ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtI  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlI Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(J)Total Retorno Estoque HFI Devolucao Cliente ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtJ  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlJ Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(K)Total Retorno Estoque HFI                   ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY _nQtdLtK  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY _nQtdPlK Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(T1)=A-B+F+G+K TOTAL PRODUCAO BOAS             ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY (_nQtdLtA-_nQtdLtB+_nQtdLtF+_nQtdLtG+_nQtdLtK)  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY (_nQtdPlA-_nQtdPlB+_nQtdPlF+_nQtdPlG+_nQtdPlK) Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	cCRWStr := "(T2)=T1+H+I+J TOTAL BOAS ENVIADAS PARA ESTOQUE ->"
	@Li,001 PSAY cCRWStr
	@Li,056 PSAY ((_nQtdLtA-_nQtdLtB+_nQtdLtF+_nQtdLtG+_nQtdLtK)+_nQtdLtH+_nQtdLtI+_nQtdLtJ)  Picture "@e 999,999,999.999"
	@Li,072 PSAY "Mi Latas / "
	@Li,084 PSAY ((_nQtdPlA-_nQtdPlB+_nQtdPlF+_nQtdPlG+_nQtdPlK)+_nQtdPlH+_nQtdPlI+_nQtdPlJ) Picture "@e 999,999,999.999"
	@Li,100 PSAY "Pallet"
	Li := Li + 1
	@Li,001 PSAY Replicate("-",80)
	_nTotLtA += _nQtdLtA
	_nTotPlA += _nQtdPlA
	_nTotLtB += _nQtdLtB
	_nTotPlB += _nQtdPlB
	_nTotLtD += _nQtdLtD
	_nTotPlD += _nQtdPlD
	_nTotLtE += _nQtdLtE
	_nTotPlE += _nQtdPlE
	_nTotLtF += _nQtdLtF
	_nTotPlF += _nQtdPlF
	_nTotLtG += _nQtdLtG
	_nTotPlG += _nQtdPlG
	_nTotLtH += _nQtdLtH
	_nTotPlH += _nQtdPlH
	_nTotLtI += _nQtdLtI
	_nTotPlI += _nQtdPlI
	_nTotLtJ += _nQtdLtJ
	_nTotPlJ += _nQtdPlJ
	_nTotLtK += _nQtdLtK
	_nTotPlK += _nQtdPlK
	
	
	_nQtdLtA := 0
	_nAa	:= 0
	_nQtdPlA := 0
	_nQtdLtB := 0
	_nAb	:=	0
	_nQtdPlB := 0
	_nQtdLtD := 0
	_nAd	:= 0
	_nQtdPlD := 0
	_nQtdLtE := 0
	_nAe	:= 0
	_nQtdPlE := 0
	_nQtdLtF := 0
	_nAf	:= 0
	_nQtdPlF := 0
	_nQtdLtG := 0
	_nAg	:= 0
	_nQtdPlG := 0
	_nQtdLtH := 0
	_nAh	:= 0
	_nQtdPlH := 0
	_nQtdLtI := 0
	_nAi	:= 0
	_nQtdPlI := 0
	_nQtdLtJ := 0
	_nAj	:= 0
	_nQtdPlJ := 0
	_nQtdLtK := 0
	_nAk	:= 0
	_nQtdPlK := 0
	//Bruno
	_nQtdLtLn1 := 0
	_nQtdPlLn1 := 0
	_nQtdLtLn2 := 0
	_nQtdPlLn2 := 0
	_nQtdLtLn3 := 0
	_nQtdPlLn3 := 0
	_nQtdLtLn4 := 0
	_nQtdPlLn4 := 0
	_nQtdLtLn5 := 0
	_nQtdPlLn5 := 0
	_nQtdLtLn6 := 0
	_nQtdPlLn6 := 0
	_nQtdLtLn7 := 0
	_nQtdPlLn7 := 0
	
	//bruno
EndIf
Return

*----------------------*
Static Function Etiqndis()
*----------------------*
DbSelectArea("CB0TRB")
Do While !Eof()
	DbSelectArea("SD3")
	DbOrderNickName("D3ETIQ")
	If DbSeek(xFilial("SD3") + ALLTRIM(CB0TRB->CB0_CODETI))
		CountDel	:=0
		Count	:=0
		If D3_CF!="PR0"
			dbSelectArea("CB0TRB")
			DbSkip()
			Loop
		Endif
		dbSelectArea("SD3")
		Do While !EOF() .and. D3_ETIQ == alltrim(CB0TRB->CB0_CODETI)
			If D3_TM $ '001/004/015/014' .AND.  !EMPTY(CB0TRB->CB0_LOCALI)
				Count++
			Endif
			If D3_TM == '999'
				CountDel++
			Endif
			dbSelectArea("SD3")
			DbSkip()
		Enddo
		If Count > CountDel
			dbSelectArea("CB0TRB")
			DbSkip()
			Loop
		Endif
	Endif
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + CB0TRB->CB0_CODPRO)
	cCRWTurno := CB0TRB->CB0_CTURNO
	AADD(aLISTA,{CB0TRB->CB0_CODPRO,SB1->B1_DESC,CB0TRB->CB0_NUMSEQ,CB0TRB->CB0_LOCAL,CB0TRB->CB0_DTNASC,CB0TRB->CB0_CRWHora,CB0TRB->CB0_CODETI,CB0TRB->CB0_OP,CB0TRB->CB0_CTURNO,CB0TRB->CB0_CLINHA,CB0TRB->CB0_CRWSEQ})
	cCRWHora  := ""
	cCRWEtiq  := ""
	cCRWSeq   := ""
	cCRWTurno := ""
	dbSelectArea("CB0TRB")
	DbSkip()
Enddo
aLISTA := ASORT( aLISTA,,, { |x,y| x[11] < y[11] } )
Li := 61
For I := 1 to Len(aLISTA)
	If Li > 58
		titulo := "Relatorio de Etiquetas Impressas X Producao"
		cabec1   := "   Produto                   Descricao               Num.Seq  AL   Data   Hora  Etiqueta  Ordem Producao Turno Linha Sequencial"
		cabec2   := ""
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	@Li,001 PSAY SUBSTR(aLISTA[I,1],1,9)
	@Li,012 PSAY SUBSTR(aLISTA[I,2],1,40)
	@Li,055 PSAY SUBSTR(aLISTA[I,3],1,6)
	@Li,062 PSAY aLISTA[I,4]
	@Li,065 PSAY Substr(aLISTA[I,5],7,2) + "/" + Substr(aLISTA[I,5],5,2) + "/" + Substr(aLISTA[I,5],3,2)
	@Li,074 PSAY aLISTA[I,6]
	@Li,081 PSAY SUBSTR(aLISTA[I,7],1,6)
	@Li,090 PSAY aLISTA[I,8]
	@Li,107 PSAY aLISTA[I,9]
	@Li,113 PSAY aLISTA[I,10]
	@Li,117 PSAY aLISTA[I,11]
	Li := Li + 1
Next
Return()


*--------------------*
Static Function ImpDet()
*--------------------*
If mv_par08 == 2
	@Li,001 PSAY TRB->D3_TM
	@Li,005 PSAY TRB->D3_CTURNO
	@Li,007 PSAY TRB->D3_CLINHA
	@Li,009 PSAY Substr(TRB->D3_EMISSAO,7,2) + "/" + Substr(TRB->D3_EMISSAO,5,2) + "/" + Substr(TRB->D3_EMISSAO,3,2)
	@Li,018 PSAY TRB->D3_HORA
	@Li,027 PSAY TRB->D3_CRWSEQ
	@Li,033 PSAY TRB->D3_ETIQ
	@Li,040 PSAY TRB->D3_DOC
	//--------------------------------
	// ALterado por Marion em 13/02/09
	//--------------------------------
	@Li,051 PSAY Iif(!Empty(_cOBS),_cOBS," ")
	//-------------------------------
	Li := Li + 1
Endif

Return()


*-------------------------*
Static Function HFIAnterior()
*-------------------------*
_cMAPA2 := ""
_cMACB0 := ""
_nTotLtC := 0
_nAc := 0
_nTotPlC := 0
DbSelectArea("PA2TRB")
Do While !Eof()
	_cMAPA2 := Substr(PA2TRB->PA2_DTENT,1,6)
	DbSelectArea("CB0")
	DbSetOrder(1)
	DbSeek(xFilial("CB0") + PA2TRB->PA2_CODETI)
	If CB0->CB0_CODPRO >= MV_PAR11 .and. CB0->CB0_CODPRO <= MV_PAR12
		_cMACB0 := Alltrim(Str(Year(CB0->CB0_DTNASC))) + Alltrim(StrZero(Month(CB0->CB0_DTNASC),2))
		If _cMAPA2 > _cMACB0
			_nTotLtC += CB0->CB0_QTDE
			_nAc	 += CB0->CB0_QTDE
			_nTotPlC += 1
		Endif
	Endif
	DbSelectArea("PA2TRB")
	DbSkip()
Enddo
Return()


Static Function GeraPlan
Local cProd		:=	""
Local dData		:=	""
Local cArquivo	:=	GetTempPath()+DtoS(Date())+' - '+'Produtividade.xml'

//GERA PLANILHA EXCEL CHAMADO 336594
If MV_PAR07==3 .AND. MV_PAR13==2 .AND. MV_PAR14==1
	//Criando o objeto que irá gerar o conteúdo do Excel
	oFWMsExcel := FWMSExcel():New()
	//Alterando atributos
	oFWMsExcel:SetFontSize(11)                 //Tamanho Geral da Fonte
	oFWMsExcel:SetFont("Calibri")                //Fonte utilizada
	//foFWMsExcel:SetBgGeneralColor("#FFFFFF")    //Cor de Fundo Geral - Branco
	oFWMsExcel:SetTitleBold(.T.)               //Título Negrito
	//oFWMsExcel:SetTitleFrColor("#94eaff")      //Cor da Fonte do titulo - Azul Claro
	//oFWMsExcel:SetLineFrColor("#d4d4d4")       //Cor da Fonte da primeira linha - Cinza Claro
	//oFWMsExcel:Set2LineFrColor("#000000")      //Cor da Fonte da segunda linha - Preto
	//Aba 01 - Teste
	oFWMsExcel:AddworkSheet("Relatório de Produção Otimizado") //Não utilizar número junto com sinal de menos. Ex.: 1-
	//Criando a Tabela
	oFWMsExcel:AddTable("Relatório de Produção Otimizado","Relatório de Produção Otimizado")
	//INICIALMENTE SOMENTE QUANDO FOR ORDEM DATA E SUCATA = NAO
	If MV_PAR08==2
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","Data",1,4)//Data //1 = Modo Texto - 2 = Valor sem R$ - 3 = Valor com R$ - 4 = Formato Data
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","Produto",1,1)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(A)Total Geral Produzido no periodo Linha 01 (001)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(A)Total Geral Produzido no periodo POR PALLET",1,2)	   
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(B)Total Geral enviado HFI mês atual (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(C)Total Geral enviado HFI mês anterior ",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(D)Total Geral recebido Devolucao Cliente (015)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(E)Total Geral enviado HFI Devolucao Cliente ",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(F)Total Geral Retrabalho HFI mês Atual (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(G)Total Geral Retrabalho HFI mês Anterior (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(H)Total Geral Retrabalho HFI Estoque (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(I)Total Geral Retrabalho Devolucao Cliente (014)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(J)Total Geral Retorno Estoque HFI Devolucao Cliente",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(K)Total Geral Retorno Estoque HFI",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(T1)=A-B+F+G+K TOTAL GERAL DE PRODUçãO DE LATAS BOAS",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(T2)=T1+H+I+J TOTAL GERAL BOAS ENVIADAS PARA ESTOQUE",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","TOTAL GERAL BOAS ENVIADAS POR PALLET",1,3)
	Else
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","Data",1,4)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(A)Total Geral Produzido no periodo Linha 01 (001)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(B)Total Geral enviado HFI mês atual (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(C)Total Geral enviado HFI mês anterior ",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(D)Total Geral recebido Devolucao Cliente (015)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(E)Total Geral enviado HFI Devolucao Cliente ",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(F)Total Geral Retrabalho HFI mês Atual (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(G)Total Geral Retrabalho HFI mês Anterior (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(H)Total Geral Retrabalho HFI Estoque (001/004)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(I)Total Geral Retrabalho Devolucao Cliente (014)",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(J)Total Geral Retorno Estoque HFI Devolucao Cliente",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(K)Total Geral Retorno Estoque HFI",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(T1)=A-B+F+G+K TOTAL GERAL DE PRODUçãO DE LATAS BOAS",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","(T2)=T1+H+I+J TOTAL GERAL BOAS ENVIADAS PARA ESTOQUE",1,3)
		oFWMsExcel:AddColumn("Relatório de Produção Otimizado","Relatório de Produção Otimizado","TOTAL GERAL BOAS ENVIADAS POR PALLET",1,3)
	Endif
	
	If MV_PAR07==3 .AND. MV_PAR14==1
		If MV_PAR08==2
			cProd		:= 	_aArray[1,2]
			dData	 	:=	_aArray[1,1]
			For _nI:=1 to Len(_aArray)
				
				If dData == _aArray[_nI][1] .And. cProd == _aArray[_nI][2]
					
					_nAa	+=	_aArray[_nI][3]
					_nAb	+=	_aArray[_nI][4]
					_nAc	+=	_aArray[_nI][5]
					_nAd	+=	_aArray[_nI][6]
					_nAe	+=	_aArray[_nI][7]
					_nAf	+=	_aArray[_nI][8]
					_nAg	+=	_aArray[_nI][9]
					_nAh	+=	_aArray[_nI][10]
					_nAi	+=	_aArray[_nI][11]
					_nAj	+=	_aArray[_nI][12]
					_nAk	+=	_aArray[_nI][13]
					_nAl	+=	_aArray[_nI][14]
					_nAm	+=	_aArray[_nI][15]
					_nAn	+=  _aArray[_nI][16]  //Fernando-02/04
					
				Else
					
					//aSort(_aArray,,, { |x, y| x[1]+x[2] < y[1]+y[2] })
					oFWMsExcel:AddRow("Relatório de Produção Otimizado","Relatório de Produção Otimizado",	{dData,cProd,_nAa,_nAb,_nAc,_nAd,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk,_nAl,_nAm,_nAn})
					
					cProd	 :=	_aArray[_nI,2]
					dData	 :=	_aArray[_nI,1]
					ZeraVar()
					
					_nAa	+=	_aArray[_nI][3]
					_nAb	+=	_aArray[_nI][4]
					_nAc	+=	_aArray[_nI][5]
					_nAd	+=	_aArray[_nI][6]
					_nAe	+=	_aArray[_nI][7]
					_nAf	+=	_aArray[_nI][8]
					_nAg	+=	_aArray[_nI][9]
					_nAh	+=	_aArray[_nI][10]
					_nAi	+=	_aArray[_nI][11]
					_nAj	+=	_aArray[_nI][12]
					_nAk	+=	_aArray[_nI][13]
					_nAl	+=	_aArray[_nI][14]
					_nAm	+=	_aArray[_nI][15]
					_nAn	+=  _aArray[_nI][16]
					
				EndIf
			Next
			oFWMsExcel:AddRow("Relatório de Produção Otimizado","Relatório de Produção Otimizado",	{dData,cProd,_nAa,_nAb,_nAc,_nAd,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk,_nAl,_nAm,_nAn})
		Else
			dData	 	:=	_aArray[1,1]
			
			For _nI:=1 to Len(_aArray)
				
				If dData == _aArray[_nI][1]
					_nAa	+=	_aArray[_nI][3]
					_nAb	+=	_aArray[_nI][4]
					_nAc	+=	_aArray[_nI][5]
					_nAd	+=	_aArray[_nI][6]
					_nAe	+=	_aArray[_nI][7]
					_nAf	+=	_aArray[_nI][8]
					_nAg	+=	_aArray[_nI][9]
					_nAh	+=	_aArray[_nI][10]
					_nAi	+=	_aArray[_nI][11]
					_nAj	+=	_aArray[_nI][12]
					_nAk	+=	_aArray[_nI][13]
					_nAl	+=	_aArray[_nI][14]
					_nAm	+=	_aArray[_nI][15]
				    _nAn	+=  _aArray[_nI][16]
				Else
					//aSort(_aArray,,, { |x, y| x[1] < y[1] })
					oFWMsExcel:AddRow("Relatório de Produção Otimizado","Relatório de Produção Otimizado",	{dData,_nAa,_nAb,_nAc,_nAd,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk,_nAl,_nAm,_nAn})
					dData	 :=	_aArray[_nI,1]
					ZeraVar()
					
					_nAa	+=	_aArray[_nI][3]
					_nAb	+=	_aArray[_nI][4]
					_nAc	+=	_aArray[_nI][5]
					_nAd	+=	_aArray[_nI][6]
					_nAe	+=	_aArray[_nI][7]
					_nAf	+=	_aArray[_nI][8]
					_nAg	+=	_aArray[_nI][9]
					_nAh	+=	_aArray[_nI][10]
					_nAi	+=	_aArray[_nI][11]
					_nAj	+=	_aArray[_nI][12]
					_nAk	+=	_aArray[_nI][13]
					_nAl	+=	_aArray[_nI][14]
					_nAm	+=	_aArray[_nI][15]
					_nAn	+=	_aArray[_nI][16]
				Endif
			Next
			oFWMsExcel:AddRow("Relatório de Produção Otimizado","Relatório de Produção Otimizado",	{dData,_nAa,_nAb,_nAc,_nAd,_nAe,_nAf,_nAg,_nAh,_nAi,_nAj,_nAk,_nAl,_nAm,_nAn})
		Endif
	Endif
	/*
	//EXCEL SINTETICO
	If MV_PAR07==3 .AND. MV_PAR08==1 .AND. MV_PAR14==1
	dDataXLS	:=	StoD(cAnt)
	dDataXLS	:=	DtoC(dDataXLS)
	oFWMsExcel:AddRow("Relatório de Produção Otimizado","Relatório de Produção Otimizado",{dDataXLS,_nQtdLtA,_nQtdLtB	,_nTOTLtC,_nQtdLtD,_nQtdLtE,_nQtdLtF,_nQtdLtG,_nQtdLtH,_nQtdLtI,_nQtdLtJ,_nQtdLtK,(_nQtdLtA-_nQtdLtB+_nQtdLtF+_nQtdLtG+_nQtdLtK),((_nQtdLtA-_nQtdLtB+_nQtdLtF+_nQtdLtG+_nQtdLtK)+_nQtdLtH+_nQtdLtI+_nQtdLtJ)})
	Endif
	*/
	//Gerando o aquivo e abrindo no Excel
	oFWMsExcel:Activate()
	oFWMsExcel:GetXMLFile(cArquivo)
	oExcel := MsExcel():New()           //Abre uma nova conexão com Excel
	oExcel:WorkBooks:Open(cArquivo)     //Abre uma planilha
	oExcel:SetVisible(.T.)              //Visualiza a planilha
	oExcel:Destroy()                    //Encerra o processo do gerenciador de tarefas
	
Endif


Static Function ZeraVar()

_nAa	:=	0
_nAb	:=	0
_nAc	:=	0
_nAd	:=	0
_nAe	:=	0
_nAf	:=	0
_nAg	:=	0
_nAh	:=	0
_nAi	:=	0
_nAj	:=	0
_nAk	:=	0
_nAl	:=	0
_nAm	:=	0
_nAn	:=  0
Return

#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT39    º Autor ³ ANTONIO          º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ RELATORIO DE PERDAS NA OPERACAO        			          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT39


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "RELATORIO DE PERDAS NA OPERACAO "
Local cPict        := ""
Local titulo       := "RELATORIO DE PERDAS NA OPERACAO"
Local nLin         := 80
Local Cabec1       := "                                                                                                                                                         |-----PERDAS GERAIS-----|--PERDAS DO PROCESSO---|"
Local Cabec2       := "DATA    |PROD      |CAB            |ROTULO               |  FALTANTES|  AMASSADAS|        QRM|  MOV.ESTOQ|     DESPAL|  PONTE VAC|  TRANS AER|  DF.CONTAD| QUANTIDADE|     %     | QUANTIDADE|     %     |"
Local imprime      := .T.
Local aOrd         := {}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 220
Private tamanho    := "G"
Private nomeprog   := "ALUFAT39" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST84"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT39" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "PB6"
Private _aUniPer   := {0,0,0,0,0,0,0,0}
Private _aTotPer   := {0,0,0,0,0,0,0,0}
Private _cTotDet,_cDetalhe

dbSelectArea("PB6")
dbSetOrder(1)

VerPerg()
pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_fMQUERYPB6()

SetRegua(RPB6->(RecCount()))

_nTotQtdOri := _nTotSaldo := 0
	_aUniPGr := {0,0}
	_aTotPGr := {0,0}
	_aUniPPr := {0,0}
	_aTotPPr := {0,0}
	_aTotPer := {0,0,0,0,0,0,0,0}
RPB6->(dbGoTop())
While !RPB6->(EOF())
    
    _cFilial := RPB6->PB6_FILIAL
    _cCodons := RPB6->PB6_CODONS
	_cCodPro := RPB6->PB6_CODPRO
	_cDesc   := SubStr(RPB6->B1_DESC,1,20)
	_dDATA   := RPB6->PB6_DATA
	_cNUMPRC := RPB6->PB6_NUMPRC
	_cCODLIN := RPB6->PB6_CODLIN
	_cNUMREQ := RPB6->PB6_NUMREQ
	_nQtdProd:= RPB6->PB8_QTDCON*1000
	_aUniPer := {0,0,0,0,0,0,0,0}
	_aUniPGr := {0,0}
	_aUniPPr := {0,0}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao analitica do relatorio. . .                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
 //PB6.PB6_FILIAL,PB6.PB6_CODONS,PB6.PB6_DATA,PB6.PB6_CODPRO
 
	While !RPB6->(EOF()) .AND. RPB6->PB6_FILIAL+RPB6->PB6_CODONS+DTOS(RPB6->PB6_DATA)+RPB6->PB6_CODPRO == _cFilial+_cCodons+DTOS(_dData)+_cCodPro
	   
	   
	   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o cancelamento pelo usuario...                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		If "SUC.APURACAO01"  $ RPB6->PB6_HISTOR .or.  "FALTANTES"  $ RPB6->PB6_HISTOR // FALTANTES 01
			_aUniPer[1]+=RPB6->PB6_QUANT*1000
			_aTotPer[1]+=RPB6->PB6_QUANT*1000
		    _aUniPGr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPGr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO02" $ RPB6->PB6_HISTOR .or.  "AMASSADAS"  $ RPB6->PB6_HISTOR  // AMASSADAS 02
			_aUniPer[2]+=RPB6->PB6_QUANT*1000
			_aTotPer[2]+=RPB6->PB6_QUANT*1000
		    _aUniPGr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPGr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO03" $ RPB6->PB6_HISTOR .or.  "QRM"  $ RPB6->PB6_HISTOR // QRM - ANALISE     03
			_aUniPer[3]+=RPB6->PB6_QUANT*1000
			_aTotPer[3]+=RPB6->PB6_QUANT*1000
		    _aUniPGr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPGr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO04" $ RPB6->PB6_HISTOR .or.  "MOVIMENTACAO"  $ RPB6->PB6_HISTOR // MOVIMENTACAO 04
			_aUniPer[4]+=RPB6->PB6_QUANT*1000
			_aTotPer[4]+=RPB6->PB6_QUANT*1000
		    _aUniPGr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPGr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO05" $ RPB6->PB6_HISTOR .or.  "DESPALETIZADORA"  $ RPB6->PB6_HISTOR // DESPALETIZADORA 05
			_aUniPer[5]+=RPB6->PB6_QUANT*1000
			_aTotPer[5]+=RPB6->PB6_QUANT*1000
		    _aUniPPr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPPr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO06" $ RPB6->PB6_HISTOR .or.  "PONTO"  $ RPB6->PB6_HISTOR // PONTO DE VACUO     06
			_aUniPer[6]+=RPB6->PB6_QUANT*1000
			_aTotPer[6]+=RPB6->PB6_QUANT*1000
		    _aUniPPr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPPr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO07" $ RPB6->PB6_HISTOR .or.  "TRANSPORTE"  $ RPB6->PB6_HISTOR // TRANSPORTE 07
			_aUniPer[7]+=RPB6->PB6_QUANT*1000
			_aTotPer[7]+=RPB6->PB6_QUANT*1000
		    _aUniPPr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPPr[1]+=RPB6->PB6_QUANT*1000
		ElseIf "SUC.APURACAO08" $ RPB6->PB6_HISTOR .or.  "ENCHEDORA"  $ RPB6->PB6_HISTOR // ENCHEDORA     08
			_aUniPer[8]+=RPB6->PB6_QUANT*1000
			_aTotPer[8]+=RPB6->PB6_QUANT*1000
		    _aUniPPr[1]+=RPB6->PB6_QUANT*1000
		    _aTotPPr[1]+=RPB6->PB6_QUANT*1000
		EndIf
		
		RPB6->(dbSkip()) // Avanca o ponteiro do registro no arquivo
		
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao analitica do relatorio. . .                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	

	If _nQtdProd <> 0
		_aUniPGr[2] := ((_aUniPGr[1]/_nQtdProd)*100)
		_aUniPPr[2] := ((_aUniPPr[1]/_nQtdProd)*100)
	Else
		_aUniPGr[2] := 0
		_aUniPPr[2] := 0

	EndIf

	_nTotQtdOri += _nQtdProd
	_nTotSaldo  += _nQtdProd
	
	_cDetalhe := " | "+Transform(_aUniPer[1],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[2],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[3],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[4],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[5],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[6],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[7],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPer[8],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPGr[1],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPGr[2],"@E 999,999.99")		
	_cDetalhe +=  "| "+Transform(_aUniPPr[1],"@E 99,999,999")
	_cDetalhe +=  "| "+Transform(_aUniPPr[2],"@E 999,999.99")+"|"		

	//XX/XX/XX XXXXXXXX XXXXXX XXXXXX 9,999.999 9,999.999 9,999.999 9,999.999 9,999.999 9,999.999 9,999.999 9,999.999

	@nLin,000 PSAY DTOC(_dDATA)+"|"+Transform(_nQtdProd,"@E 99,999,999")+"|"+_cCodPro+"|"+_cDesc+_cDetalhe
	nLin++  // Avanca a linha de impressao
//	@nLin,000 PSAY Replicate("-",limite)
//	nLin++  // Avanca a linha de impressao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao analitica do relatorio. . .                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY Replicate("-",limite)
	nLin++  // Avanca a linha de impressao
    _cProduc:=""
	
EndDo

If !Empty(_aTotPer[1]) .or. !Empty(_aTotPer[2]) .or. !Empty(_aTotPer[3]) .or. !Empty(_aTotPer[4]) .or. !Empty(_aTotPer[5]) .or. !Empty(_aTotPer[6]) .or. !Empty(_aTotPer[7]) .or. !Empty(_aTotPer[8])

	_aTotPPr[2] := ((_aTotPPr[1]/_nTotQtdOri)*100)
	If _nTotSaldo <> 0
		_aTotPGr[2] := ((_aTotPGr[1]/_nTotSaldo)*100)
	EndIf

	_cTodDet := "  "+Transform(_aTotPer[1],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[2],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[3],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[4],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[5],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[6],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[7],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPer[8],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPGr[1],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPGr[2],"@E 999,999.99")
	_cTodDet += "  "+Transform(_aTotPPr[1],"@E 99,999,999")
	_cTodDet += "  "+Transform(_aTotPPr[2],"@E 999,999.99")+" "
	
	_cLinVaz:=""
	For _n:=1 to 13
		_cLinVaz += "| "+Space(10)
	Next
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
//	@nLin,039 PSAY _cLinVaz
//	nLin++

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao analitica do relatorio. . .                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	@nLin,000 PSAY Replicate("_",limite)
	nLin++  // Avanca a linha de impressao
	nLin++
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY "TOTAL GERAL"
	@nLin,039+18 PSAY _cTodDet
    nLin++

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao analitica do relatorio. . .                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY Replicate("_",limite)
EndIf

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

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±ÍÍ±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_fMQueryPB6 ºAutor  ³Antonio             º Data ³  07/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do Arquivo PB6 Etiquetas On Site.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function _fMQueryPB6()

Local cQuery := " "

If SELECT("RPB6") <> 0
	RPB6->(dbCloseArea())
EndIf

CQUERY := " SELECT PB6.*,B1_DESC,PB8.* FROM "+RETSQLNAME('SB1')+" SB1, "+RETSQLNAME('PB6')+" PB6, "+RETSQLNAME('PB8')+" PB8 "
CQUERY += " WHERE PB6.PB6_FILIAL =  '"+xFilial('PB6')+"' "
CQUERY += " AND PB6.PB6_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB6.PB6_CODPRO   >= '"+mv_par02+"' "
CQUERY += " AND PB6.PB6_CODPRO   <= '"+mv_par03+"' "
CQUERY += " AND PB6.PB6_CODETI   >= '"+mv_par04+"' "
CQUERY += " AND PB6.PB6_CODETI   <= '"+mv_par05+"' "
CQUERY += " AND PB6.PB6_CODLIN   >= '"+mv_par06+"' "
CQUERY += " AND PB6.PB6_CODLIN   <= '"+mv_par07+"' "
CQUERY += " AND PB6.PB6_DESTIN   = 'S' "
CQUERY += " AND PB6.PB6_DATA   >= '"+DTOS(mv_par08)+"' "
CQUERY += " AND PB6.PB6_DATA   <= '"+DTOS(mv_par09)+"' "

CQUERY += " AND PB6.PB6_CODPRO   =  SB1.B1_COD     "
CQUERY += " AND PB6.PB6_FILIAL   =  PB8.PB8_FILIAL "
CQUERY += " AND PB6.PB6_CODONS   =  PB8.PB8_CODONS "
CQUERY += " AND PB6.PB6_CODPRO   =  PB8.PB8_CODPRO "
CQUERY += " AND PB8.PB8_CODLIN   = PB6.PB6_CODLIN "
CQUERY += " AND PB8.PB8_DTFECH   >= '"+DTOS(mv_par08)+"' "
CQUERY += " AND PB8.PB8_DTFECH   <= '"+DTOS(mv_par09)+"' "
CQUERY += " AND PB6.D_E_L_E_T_   <> '*' "
CQUERY += " AND PB8.D_E_L_E_T_   <> '*' "
CQUERY += " AND SB1.D_E_L_E_T_   <> '*' "
CQUERY += " ORDER BY PB6.PB6_FILIAL,PB6.PB6_CODONS,PB6.PB6_DATA,PB6.PB6_CODPRO,PB6.PB6_CODETI "

cQuery := CHANGEQUERY(cQuery)
memowrite("ALUFAT39.SQL",cQuery)
TcQuery cQuery ALIAS RPB6 NEW

TcSetField("RPB6", "PB6_DATA", "D", 8, 0)

Return

Static Function VerPerg()

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
PutSX1(cperg,"02","Produto  de       ?","","","mv_ch2","C",15,0,0,"G","","SB1","",,"mv_par02","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"03","Produto  ate      ?","","","mv_ch3","C",15,0,0,"G","","SB1","",,"mv_par03","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"04","Etiqueta de       ?","","","mv_ch4","C",10,0,0,"G","","","",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"05","Etiqueta ate      ?","","","mv_ch5","C",10,0,0,"G","","","",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"06","Da Linha  Producao?","","","mv_ch6","C",6,0,0,"G","","","",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"07","Ate Linha Producao?","","","mv_ch7","C",6,0,0,"G","","","",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"08","Data de           ?","","","mv_ch8","D",08,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"09","Data ate          ?","","","mv_ch9","D",08,0,0,"G","",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})

Return

//"DATA    |PRODUCAO|CAB|ROTULO|  FALTANTES|  AMASSADAS|        QRM|MOV.ESTQOUE|     DESPAL|  PONTE VAC|TRANS AEREO|DF.CONTADOR"

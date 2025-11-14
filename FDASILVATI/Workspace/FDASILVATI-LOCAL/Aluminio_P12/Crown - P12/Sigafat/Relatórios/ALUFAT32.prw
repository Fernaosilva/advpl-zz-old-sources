#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT32    บ Autor ณ ANTONIO          บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ RELATORIO DETALHADO CONFERENCIA DE MOVIMENTACOES           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA 				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณLuis Alberto   ณ11/11/09ณCorrecao do tamanho dos parametros            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUFAT32


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "RELATORIO DETALHADO CONFERENCIA DE MOVIMENTACOES"
Local cPict        := ""
Local titulo       := "RELATORIO DETALHADO CONFERENCIA DE MOVIMENTACOES"
Local nLin         := 80
Local Cabec1       := "                                            Periodo de: "+MV_PAR08+"  เ  " +MV_PAR09
                      
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd         := {}
Local _nContador   := 0
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "M"
Private nomeprog   := "ALUFAT32" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST91"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT32" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "PB6"
        
dbSelectArea("PB6")
dbSetOrder(1)

VerPerg()
pergunte(cPerg,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta a interface padrao com o usuario...                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ AP6 IDE            บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa principal                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

_fMQryNFR()
_cOnsProd:= ""
SetRegua(RTRB->(RecCount()))

RTRB->(dbGoTop())
While !RTRB->(EOF())
	
	_cCodOns  := RTRB->PB9_CODONS
	SA1->(DbSeek(xFilial("SA1")+RTRB->PB9_CODONS))
	_cNomeCli := RTRIM(SA1->A1_NOME)+"-"+SA1->A1_MUN
	_cOrigem  := RTRIM(RTRB->PB9_ORIGEM)
	_cDestino := RTRIM(RTRB->PB9_DESTIN)
	_cTroca   :=""
	_cCodPro := RTRB->PB9_CODPRO
	_nSaldoI := RTRB->PB9_QTDORI
	SB1->(DbSeek(xFilial("SB1")+RTRB->PB9_CODPRO))
	_cDesc   := SB1->B1_DESC
	_nQUANT  := _nPRCVEN := _nTOTAL := _nVALICM := _nVALIPI := 0

	_cChave := _cCodOns+_cCodPro+_cOrigem+_cDestino
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	If _cOnsProd<>RTRB->PB9_CODONS+RTRB->PB9_CODPRO
	   //CODIGO          PRODUTO
	   //123456789012345 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
	   @nLin,000 PSAY "Deposito.....: "+_cCodOns+" - "+_cNomeCli
	   nLin++
	   @nLin,000 PSAY "R๓tulo.......: "+RTRIM(_cCodPro)+" - "+_cDESC
	   nLin++
	   @nLin,000 PSAY "Saldo Inicial: "+ALLTRIM(Transform(RTRB->PB9_QTDORI,"@E 9999,999,999"))
	   nLin++

	   nLin++
	  _cOnsProd:=RTRB->PB9_CODONS+RTRB->PB9_CODPRO
    Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
    IF RTRB->PB9_ORIGEM+ RTRB->PB9_DESTIN="TE"
          @nLin,000 PSAY "ENTRADAS"
	      nLin++
          @nLin,000 PSAY "N.FISCAL EMISSAO  DATA    CHEGADA     QTDE TOTAL                  VALOR UNIT  VALOR MERCADO          ICMS           IPI    VALOR TOTAL"
          _cTroca:="TE"
    Endif         
	IF RTRB->PB9_ORIGEM+ RTRB->PB9_DESTIN="EW" .OR. RTRB->PB9_ORIGEM+ RTRB->PB9_DESTIN="WE"
          @nLin,000 PSAY IF(RTRB->PB9_ORIGEM+ RTRB->PB9_DESTIN="EW","CONSUMO","DEVOLUวรO")
	      nLin++
          @nLin,000 PSAY "N.FISCAL     EMISSAO  MOVIMENTO                     QTD TOTAL     VALOR UNIT  VALOR MERCADO          ICMS           IPI    VALOR TOTAL"
          _cTroca:="EW"          
    Endif         


//    @nLin,000 PSAY _fNomeQbra(_cOrigem,_cDestino)
	nLin++
	
	_nContador:=0
                                      
	While !RTRB->(EOF()) .AND. RTRB->(PB9_CODONS+PB9_CODPRO+RTRIM(PB9_ORIGEM)+RTRIM(PB9_DESTIN)) = _cChave

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Impressao analitica do relatorio. . .                               ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		Endif
		
		_nValBrut := RTRB->(D2_PRCVEN*PB9_QTDCON+D2_VALIPI) 
		

		//NOTA F EMISSAO  DATA   CHEGADA   QTDE TOTAL  QTD TRANSITO    VALOR UNIT.  VALOR MERCADO           ICMS            IPI    VALOR TOTAL
		//999999 DD/MM/AA DD/MM/AA 10:00:00 9999,999,999 9999,999,999 999,999,999.99 999,999,999.99 999,999,999.99 999,999,999.99 999,999,999.99
        //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
        //          1         2         3         4         5         6         7         8         9         0         11        12        13
		@nlin,000 PSAY RTRB->D2_DOC
		@nlin,011 PSAY RTRB->D2_EMISSAO
		@nLin,020 PSAY RTRB->PB9_DATA
		@nLin,029 PSAY RTRB->PB9_HORA  
		IF _cTroca="TE"		
		   @nLin,036 PSAY RTRB->PB9_QTDORI*1000 PICTURE "@E 9999,999,999"
		Endif
	    IF _cTroca="EW"		
 		   @nLin,049 PSAY RTRB->PB9_QTDCON*1000 PICTURE "@E 9999,999,999"
		Endif

		@nLin,062 PSAY RTRB->D2_PRCVEN PICTURE PESQPICT("SD2","D2_TOTAL",14)
		@nLin,077 PSAY (D2_PRCVEN*PB9_QTDCON)*1000  PICTURE PESQPICT("SD2","D2_TOTAL ",14)  
		@nLin,091 PSAY RTRB->D2_VALICM*1000 PICTURE PESQPICT("SD2","D2_VALICM",13) 
		@nLin,105 PSAY RTRB->D2_VALIPI*1000 PICTURE PESQPICT("SD2","D2_VALIPI",13)
		@nLin,120 PSAY _nValBrut*1000       PICTURE PESQPICT("SD2","D2_TOTAL",14) 
//		@nLin,138 PSAY RTRB->PB9_ORIGEM
//		@nLin,140 PSAY RTRB->PB9_DESTIN
						
		nLin++  // Avanca a linha de impressao
		
		_nQUANT  += RTRB->PB9_QTDCON
		_nPRCVEN += RTRB->D2_PRCVEN
		_nTOTAL  += (D2_PRCVEN*PB9_QTDCON)
		_nVALICM += RTRB->D2_VALICM
		_nVALIPI += RTRB->D2_VALIPI
		_nContador++
		
		RTRB->(dbSkip()) // Avanca o ponteiro do registro no arquivo
		
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao analitica do relatorio. . .                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	@nLin,000 PSAY Replicate("-",136)
	nLin++	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao analitica do relatorio. . .                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 9
	Endif
	
	//_nEspaco  := Len(RTRB->D2_DOC+DTOC(RTRB->D2_EMISSAO)+DTOC(RTRB->PB9_DATA)+RTRB->PB9_HORA)
	_nTotBrut := _nTotal + _nVALIPI

	@nLin,000 PSAY "Total de "+Transform(_nContador,"@E 9999")+" ite"+IF(_nContador>1,"ns","m")+"."

	IF _cTroca="TE"		
	   @nLin,036 PSAY _nQUANT*1000   PICTURE "@E 9999,999,999"
	Else
	   @nLin,049 PSAY _nQUANT*1000   PICTURE "@E 9999,999,999"
	Endif
//	@nLin,062 PSAY _nPRCVEN*1000  PICTURE PESQPICT("SD2","D2_TOTAL",14)
	@nLin,077 PSAY _nTOTAL*1000   PICTURE PESQPICT("SD2","D2_TOTAL",14)
	@nLin,091 PSAY _nVALICM*1000  PICTURE PESQPICT("SD2","D2_VALICM",13)
	@nLin,105 PSAY _nVALIPI*1000  PICTURE PESQPICT("SD2","D2_VALIPI",13)
	@nLin,120 PSAY _nTotBrut*1000 PICTURE PESQPICT("SD2","D2_TOTAL",14)
	nLin++	
	nLin++	
EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Finaliza a execucao do relatorio...                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

SET DEVICE TO SCREEN

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑออฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออออปฑฑ
ฑฑบPrograma  ณ_fMQryNFR   บAutor  ณAntonio             บ Data ณ  07/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta query do Notas de Remessa.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fMQryNFR()

Local cQuery := " "

If SELECT("RTRB") <> 0
	RTRB->(dbCloseArea())
EndIf

CQUERY := "SELECT  PB5.PB5_CODONS AS PB9_CODONS,PB5.PB5_CODETI AS PB9_CODETI, "
CQUERY += " SD2.D2_DOC,SD2.D2_PRCVEN, SD2.D2_VALICM, SD2.D2_VALIPI, SD2.D2_EMISSAO, "
CQUERY += " PB6_ORIGEM AS PB9_ORIGEM,PB6_DESTIN AS PB9_DESTIN,PB5.PB5_CODPRO AS PB9_CODPRO,PB5.PB5_IDENTB AS PB9_IDENTB, PB5.PB5_QTDORI AS PB9_QTDORI, " 
CQUERY += " PB5.PB5_NFORI  AS PB9_NFORI, PB5.PB5_SERORI AS PB9_SERORI, "
CQUERY += " PB5.PB5_DTORI  AS PB9_DTORI, PB8.PB8_NFFAT  AS PB9_NFFAT,  "
CQUERY += " PB8.PB8_SERFAT AS PB9_SERFAT,PB8.PB8_DTFATU  AS PB9_DTFATU,  "
CQUERY += " PB8.PB8_NFRET  AS PB9_NFRET, PB8.PB8_SERRET AS PB9_SERRET, "
CQUERY += " PB6.PB6_NUMREQ AS PB9_NUMREQ, "
CQUERY += " PB6.PB6_DATA AS PB9_DATA, PB6.PB6_HORA AS PB9_HORA, "
CQUERY += " PB8.PB8_NUMPRE AS PB9_NUMPRE,PB5.PB5_SALDO AS PB9_SALDO,  "
CQUERY += "  (PB6_QUANT -PB5_QTDREQ-PB5_SALDO)  AS PB9_QTDCON, PB5.PB5_QTDREQ AS PB9_QTDDEV  "
CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5 INNER JOIN "+RETSQLNAME('PB8')+" PB8 ON  "
CQUERY += " PB5.PB5_FILIAL  =  PB8.PB8_FILIAL AND "
CQUERY += " PB5.PB5_CODONS  =  PB8.PB8_CODONS AND "
CQUERY += " PB5.PB5_CODPRO  =  PB8.PB8_CODPRO AND "
CQUERY += " PB8.D_E_L_E_T_   <> '*' "
CQUERY += " INNER JOIN "+RETSQLNAME('PB6')+" PB6 ON "
CQUERY += " PB5.PB5_FILIAL  =  PB6.PB6_FILIAL AND "
CQUERY += " PB6.PB6_CODONS  =  PB5.PB5_CODONS AND "
//CQUERY += " PB6.PB6_NUMREQ  =  PB5.PB5_NUMREQ AND "
CQUERY += " PB6.PB6_CODPRO  =  PB5.PB5_CODPRO AND "
CQUERY += " PB6.PB6_DOC     =  PB5.PB5_NFORI  AND "
CQUERY += " PB6.PB6_CODETI  =  PB5.PB5_CODETI  "
CQUERY += " INNER JOIN "+RETSQLNAME('SD2')+" SD2 "
CQUERY += " ON  SD2.D2_FILIAL   = '"+xFilial("SD2")+"' "
CQUERY += " AND SD2.D2_CLIENTE  = SUBSTR(PB6.PB6_CODONS,1,6) "
CQUERY += " AND SD2.D2_LOJA  = SUBSTR(PB6.PB6_CODONS,7,2) "
CQUERY += " AND SD2.D2_DOC = PB6.PB6_DOC "
CQUERY += " AND SD2.D2_COD = PB6.PB6_CODPRO "
CQUERY += " AND SD2.D2_IDENTB6 = PB5.PB5_IDENTB "
CQUERY += " AND SD2.D_E_L_E_T_   <> '*' "
CQUERY += " WHERE  PB6.D_E_L_E_T_   <> '*' AND "
CQUERY += " PB6.PB6_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB6.PB6_DOC      >= '"+mv_par02+"' 		 AND PB6.PB6_DOC      <= '"+mv_par03+"' "
CQUERY += " AND PB6.PB6_CODPRO   >= '"+mv_par04+"' 		 AND PB6.PB6_CODPRO   <= '"+mv_par05+"' "
CQUERY += " AND PB6.PB6_CODETI   >= '"+mv_par06+"' 		 AND PB6.PB6_CODETI   <= '"+mv_par07+"' "
CQUERY += " AND PB6.PB6_DATA     >= '"+DTOS(mv_par08)+"' AND PB6.PB6_DATA     <= '"+DTOS(mv_par09)+"' "
CQUERY += " AND PB6.PB6_NUMPRC = PB8.PB8_NUMPRC "
CQUERY += " AND ((PB6.PB6_TIPOMV = 'REQ' AND  SUBSTR(PB6.PB6_DESTIN,1,1) = 'W') OR (PB6.PB6_TIPOMV = 'DEV' AND  SUBSTR(PB6.PB6_DESTIN,1,1) = 'E'))  AND "
CQUERY += " PB5.D_E_L_E_T_  <> '*'  AND  "
CQUERY += " PB5.PB5_FILIAL  =  '"+xFilial("PB5")+"' " 
CQUERY += " UNION "
CQUERY += " SELECT  PB5.PB5_CODONS AS PB9_CODONS,PB5.PB5_CODETI AS PB9_CODETI, "
CQUERY += " SD2.D2_DOC,SD2.D2_PRCVEN, SD2.D2_VALICM, SD2.D2_VALIPI, SD2.D2_EMISSAO, "
CQUERY += " PB6_ORIGEM AS PB9_ORIGEM,PB6_DESTIN AS PB9_DESTIN,PB5.PB5_CODPRO AS PB9_CODPRO,PB5.PB5_IDENTB AS PB9_IDENTB, PB5.PB5_QTDORI AS PB9_QTDORI, " 
CQUERY += " PB5.PB5_NFORI  AS PB9_NFORI, PB5.PB5_SERORI AS PB9_SERORI, "
CQUERY += " PB5.PB5_DTORI  AS PB9_DTORI, '      '  AS PB9_NFFAT,  "
CQUERY += " '   ' AS PB9_SERFAT,'          '  AS PB9_DTFATU,  "
CQUERY += " '      '  AS PB9_NFRET, '   ' AS PB9_SERRET, "
CQUERY += " PB6.PB6_NUMREQ AS PB9_NUMREQ, "
CQUERY += " PB6.PB6_DATA AS PB9_DATA, PB6.PB6_HORA AS PB9_HORA, "
CQUERY += " '      ' AS PB9_NUMPRE,PB5.PB5_SALDO AS PB9_SALDO,  "
CQUERY += "  (PB6_QUANT -PB5_QTDREQ-PB5_SALDO)  AS PB9_QTDCON, PB5.PB5_QTDREQ AS PB9_QTDDEV  "
CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5 INNER JOIN "+RETSQLNAME('PB6')+" PB6 ON "
CQUERY += " PB5.PB5_FILIAL  =  PB6.PB6_FILIAL AND "
CQUERY += " PB6.PB6_CODONS  =  PB5.PB5_CODONS AND "

CQUERY += " PB6.PB6_CODPRO  =  PB5.PB5_CODPRO AND "
CQUERY += " PB6.PB6_DOC     =  PB5.PB5_NFORI  AND "
CQUERY += " PB6.PB6_CODETI  =  PB5.PB5_CODETI  "
CQUERY += " INNER JOIN "+RETSQLNAME('SD2')+" SD2 "
CQUERY += " ON  SD2.D2_FILIAL   = '"+xFilial("SD2")+"' "
CQUERY += " AND SD2.D2_CLIENTE  = SUBSTR(PB6.PB6_CODONS,1,6) "
CQUERY += " AND SD2.D2_LOJA  = SUBSTR(PB6.PB6_CODONS,7,2) "
CQUERY += " AND SD2.D2_DOC = PB6.PB6_DOC "
CQUERY += " AND SD2.D2_COD = PB6.PB6_CODPRO "
CQUERY += " AND SD2.D2_IDENTB6 = PB5.PB5_IDENTB "
CQUERY += " AND SD2.D_E_L_E_T_   <> '*' "
CQUERY += " WHERE  PB6.D_E_L_E_T_   <> '*' AND "
CQUERY += " PB6.PB6_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB6.PB6_DOC      >= '"+mv_par02+"' 		 AND PB6.PB6_DOC      <= '"+mv_par03+"' "
CQUERY += " AND PB6.PB6_CODPRO   >= '"+mv_par04+"' 		 AND PB6.PB6_CODPRO   <= '"+mv_par05+"' "
CQUERY += " AND PB6.PB6_CODETI   >= '"+mv_par06+"' 		 AND PB6.PB6_CODETI   <= '"+mv_par07+"' "
CQUERY += " AND PB6.PB6_DATA     >= '"+DTOS(mv_par08)+"' AND PB6.PB6_DATA     <= '"+DTOS(mv_par09)+"' "
CQUERY += " AND PB6.PB6_TIPOMV = 'NOT' AND  SUBSTR(PB6.PB6_DESTIN,1,1)='E'  AND "
CQUERY += " PB5.D_E_L_E_T_  <> '*'  AND  "
CQUERY += " PB5.PB5_FILIAL  =  '"+xFilial("PB5")+"' " 

CQUERY += " ORDER BY PB9_CODONS,PB9_CODPRO,PB9_ORIGEM,PB9_DESTIN,PB9_CODETI "
/*
CQUERY += " SELECT  PB5.PB5_CODONS AS PB9_CODONS,PB5.PB5_CODETI AS PB9_CODETI, "
CQUERY += " SD2.D2_DOC,SD2.D2_PRCVEN, SD2.D2_VALICM, SD2.D2_VALIPI, SD2.D2_EMISSAO, "
CQUERY += " 'T' AS PB9_ORIGEM, 'E' AS PB9_DESTIN,PB5.PB5_CODPRO AS PB9_CODPRO,PB5.PB5_IDENTB AS PB9_IDENTB, PB5.PB5_QTDORI AS PB9_QTDORI, " 
CQUERY += " PB5.PB5_NFORI  AS PB9_NFORI, PB5.PB5_SERORI AS PB9_SERORI, "
CQUERY += " PB5.PB5_DTORI  AS PB9_DTORI, '      '  AS PB9_NFFAT, "
CQUERY += " '   ' AS PB9_SERFAT,'        '  AS PB9_DTFATU,  "
CQUERY += " '   '  AS PB9_NFRET, '   ' AS PB9_SERRET, "
CQUERY += " ' ' AS PB9_NUMREQ, "
CQUERY += " ' ' AS PB9_DATA, ' ' AS PB9_HORA, '      ' AS PB9_NUMPRE,"
CQUERY += " PB5.PB5_SALDO AS PB9_SALDO, 0 AS PB9_QTDCON, PB5.PB5_QTDREQ AS PB9_QTDDEV  "
CQUERY += " FROM "+RETSQLNAME('PB5')+" PB5  INNER JOIN "+RETSQLNAME('SD2')+" SD2 "
CQUERY += " ON  SD2.D2_FILIAL   = '"+xFilial("SD2")+"' "
CQUERY += " AND SD2.D2_CLIENTE  = LEFT(PB5.PB5_CODONS,6) "
CQUERY += " AND SD2.D2_LOJA  = RIGHT(PB5.PB5_CODONS,2) "
CQUERY += " AND SD2.D2_DOC = PB5.PB5_NFORI "
CQUERY += " AND SD2.D2_COD = PB5.PB5_CODPRO "
CQUERY += " AND SD2.D2_IDENTB6 = PB5.PB5_IDENTB "
CQUERY += " WHERE  "
CQUERY += " PB5.PB5_DTORI   >= '"+DTOS(mv_par08)+"' AND PB5.PB5_DTORI     <= '"+DTOS(mv_par09)+"' "
CQUERY += " AND PB5.PB5_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB5.PB5_CODPRO   >= '"+mv_par04+"' 		 AND PB5.PB5_CODPRO   <= '"+mv_par05+"' "
CQUERY += " AND PB5.PB5_CODETI   >= '"+mv_par06+"' 		 AND PB5.PB5_CODETI   <= '"+mv_par07+"' "
CQUERY += " AND PB5.D_E_L_E_T_  <> '*'  "
CQUERY += " AND PB5.PB5_NFORI   >= '"+mv_par02+"' 		 AND PB5.PB5_NFORI      <= '"+mv_par03+"' "
CQUERY += " AND PB5.PB5_FILIAL  =  '"+xFilial("PB5")+"' "

*/
memowrite("ALUFAT32.SQL",cQuery)

cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS RTRB NEW

TcSetField("RTRB", "PB9_DATA", "D", 8, 0)
TcSetField("RTRB", "D2_EMISSAO", "D", 8, 0)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVERPERG   บAutor  ณMicrosiga           บ Data ณ  11/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VerPerg()

/*SX1->(dbSetOrder(1))
If SX1->(dbSeek(cPerg,.T.))
   While !SX1->(Eof()) .And. SX1->X1_GRUPO==cPerg
      SX1->(RECLOCK("SX1",.F.))
      SX1->(dbDelete())
      SX1->(MsUnLock())
      SX1->(dbSkip())
   EndDo
EndIf   
SX1->(dbGotop())*/

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
//Alberto - 11/11/09 -Alteracao nf origem para caracter de 9
PutSX1(cperg,"02","Nf Origem de      ?","","","mv_ch2","C",09,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Inicial","enviadas para armazenagem"})
PutSX1(cperg,"03","Nf Origem ate     ?","","","mv_ch3","C",09,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Final","enviadas para armazenagem"})
PutSX1(cperg,"04","Produto  de       ?","","","mv_ch4","C",15,0,0,"G","","SB1"	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"05","Produto  ate      ?","","","mv_ch5","C",15,0,0,"G","","SB1"	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"06","Etiqueta de       ?","","","mv_ch6","C",10,0,0,"G","",""	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"07","Etiqueta ate      ?","","","mv_ch7","C",10,0,0,"G","",""	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"08","Data de           ?","","","mv_ch8","D",08,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"09","Data ate          ?","","","mv_ch9","D",08,0,0,"G","",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})

Return


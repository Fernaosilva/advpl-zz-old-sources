#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT33    บ Autor ณ ANTONIO          บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FECHAMENTO DE PERIODOS                                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUFAT33


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relat๓rio de apura็ใo de fechamento de linha"
Local cPict        := ""
Local nLin         := 80
Local imprime      := .T.
Local aOrd         := {}
Local _nContador   := 0
Private Cabec2       := ""
					 //123456789012345 123456789012345678901234567890 DD/MM/AA 99:99:99   9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 _cObs
Private Cabec1       := "PRODUTO    DESCRICAO                          DATA FECHAMENTO    SALDO ANTERIOR     ENTRADAS      CONSUMO    DEVOLUCAO  SALDO FINAL        PERDA     FATURADO      OBSERVAวรO"

Private Titulo       := "FECHAMENTO DE PERIODOS"
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "G"
Private nomeprog   := "ALUFAT33" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST90"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT33" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "PB8"

dbSelectArea("PB8")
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

RptStatus({|| RunReport(nLin) },Titulo)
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

Static Function RunReport(nLin)

Local nOrdem
Titulo       := "FECHAMENTO DE PERIODOS"
SetPrvt("_cCodOns,_cCodPro,_cSatus,_cDesc,_dData,_cHora")
Private _nQtdOri := _nQtdEnv := _nQtdCon := _nQtdDev := _nQtdSal := _nQtdPer := _nQtdFat := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ SETREGUA -> Indica quantos registros serao processados para a regua ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

_fMQryFPER()

SetRegua(RTRB->(RecCount()))

RTRB->(dbGoTop())
While !RTRB->(EOF())
   DbSelectArea("SA1")	
   DbsetOrder(1)
   Dbseek(xFilial("SA1")+RTRB->PB8_CODONS)
   //Cabec1:=SA1->A1_NREDUZ
	
	_cCodPro := RTRB->PB8_CODPRO
	_cDesc   := RTRB->B1_DESC
	_dData   := DtoC(RTRB->PB8_DTFECH)
	_cHora   := RTRB->PB8_HRFECH
	_cChave  := RTRB->(PB8_CODONS+PB8_CODPRO)
	_nQtdOri := _nQtdEnv := _nQtdCon := _nQtdDev := _nQtdSal := _nQtdPer := _nQtdFat := 0
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao do cabecalho do relatorio. . .                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55 
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 10
	Endif
	
	While !RTRB->(EOF()) .AND. RTRB->(PB8_CODONS+PB8_CODPRO) == _cChave
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica o cancelamento pelo usuario...                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		If MV_PAR06<>2
	        _nQtdPer2 := RTRB->PB8_QTDENV - RTRB->PB8_QTDCON - RTRB->PB8_QTDDEV
	        _nQtdSal2 := RTRB->PB8_QTDENV - RTRB->PB8_QTDCON - RTRB->PB8_QTDDEV - _nQtdPer2
        	_cDet2 := "   "+Transform(RTRB->PB8_QTDORI*1000,"@E 9999,999,999")
        	_cDet2 += " "+Transform(RTRB->PB8_QTDENV*1000,"@E 9999,999,999")
        	_cDet2 += " "+Transform(RTRB->PB8_QTDCON*1000,"@E 9999,999,999")	
        	_cDet2 += " "+Transform(RTRB->PB8_QTDDEV*1000,"@E 9999,999,999")
        	_cDet2 += " "+Transform(_nQtdSal2*1000,"@E 9999,999,999")
        	_cDet2 += " "+Transform(_nQtdPer2*1000,"@E 9999,999,999")
//        	_cDet2 += " "+Transform(RTRB->PB8_QTDFAT*1000,"@E 9999,999,999")

        	@nLin,000 PSAY SubsTr(_cCodPro,1,10)+" "+Substr(_cDesc,1,32)+" "+_dData+" "+Substr(_cHora,1,10)+" "+_cDet2
        	nLin++
        	_cDet2:=""		
		Endif
		_nQtdEnv += RTRB->PB8_QTDENV
		_nQtdCon += RTRB->PB8_QTDCON
		_nQtdDev += RTRB->PB8_QTDDEV
		_nQtdOri += RTRB->PB8_QTDORI
//		_nQtdFat += RTRB->PB8_QTDFAT
		
		RTRB->(dbSkip()) // Avanca o ponteiro do registro no arquivo
		
	EndDo
	
	_nQtdPer := _nQtdEnv - _nQtdCon - _nQtdDev
	_nQtdSal := _nQtdEnv - _nQtdCon - _nQtdDev - _nQtdPer

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Impressao analitica do relatorio. . .                               ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 10
	Endif
	
	_cDet1 := "   "+Transform(_nQtdOri*1000,"@E 9999,999,999")
	_cDet1 += " "+Transform(_nQtdEnv*1000,"@E 9999,999,999")
	_cDet1 += " "+Transform(_nQtdCon*1000,"@E 9999,999,999")	
	_cDet1 += " "+Transform(_nQtdDev*1000,"@E 9999,999,999")
	_cDet1 += " "+Transform(_nQtdSal*1000,"@E 9999,999,999")
	_cDet1 += " "+Transform(_nQtdPer*1000,"@E 9999,999,999")
//	_cDet1 += " "+Transform(_nQtdFat,"@E 9999,999,999")
//	_cDet1 += " "+_cObs
    If MV_PAR06<>2
  	   nLin++
    Endif
    If MV_PAR06<>2
	   @nLin,000 PSAY SubsTr("Totais ==> ",1,10)+" "+Substr(_cDesc,1,32)+" "+_dData+" "+Substr(_cHora,1,10)+" "+_cDet1
    Else
	   @nLin,000 PSAY SubsTr(_cCodPro,1,10)+" "+Substr(_cDesc,1,32)+" "+_dData+" "+Substr(_cHora,1,10)+" "+_cDet1
    Endif 
	nLin++
    If MV_PAR06<>2
  	   nLin++
    Endif

	_cDet1:=""
//"PRODUTO         DESCRICAO                      DATA FECHAMENTO   SALDO ANTERIOR     ENTRADAS      CONSUMO    DEVOLUCAO  SALDO FINAL        PERDA     FATURADO OBS"
//123456789012345 123456789012345678901234567890 DD/MM/AA 99:99:99   9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 9999,999,999 _cObs
	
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
ฑฑบPrograma  ณ_fMQryFPER  บAutor  ณAntonio             บ Data ณ  07/10/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta query do Notas de Remessa.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function _fMQryFPER()

Local cQuery := " "

If SELECT("RTRB") <> 0
	RTRB->(dbCloseArea())
EndIf

CQUERY := " SELECT (SELECT SUM(PB5.PB5_QTDORI) FROM "+RETSQLNAME('PB5')
CQUERY += " PB5 WHERE PB5.PB5_FILIAL=PB8.PB8_FILIAL AND PB5.D_E_L_E_T_<>'*' "
CQUERY += " AND PB8.PB8_NUMPRC = PB5.PB5_NUMPRC "
CQUERY += " AND PB8.PB8_CODONS   = PB5.PB5_CODONS "
CQUERY += " AND PB8.PB8_CODPRO   = PB5.PB5_CODPRO ) AS PB8_QTDORI "
CQUERY += ",PB8.*,B1_DESC "
CQUERY += " FROM "+RETSQLNAME('PB8')+" PB8 "
CQUERY += " INNER JOIN "+RetSqlName('SB1')+"  SB1 "
CQUERY += " ON  SB1.B1_COD = PB8.PB8_CODPRO "
CQUERY += " AND SB1.D_E_L_E_T_   <> '*' "
CQUERY += " WHERE PB8.PB8_FILIAL =  '"+xFilial('PB8')+"' AND PB8.PB8_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB8.PB8_CODPRO   >= '"+mv_par02+"' 		 AND PB8.PB8_CODPRO   <= '"+mv_par03+"' "
CQUERY += " AND PB8.PB8_DTFECH   >= '"+DTOS(mv_par04)+"' 		 AND PB8.PB8_DTFECH   <= '"+DTOS(mv_par05)+"' "
CQUERY += " AND PB8.D_E_L_E_T_   <> '*' "
CQUERY += " ORDER BY PB8.PB8_FILIAL,PB8.PB8_CODONS,PB8.PB8_CODPRO"

memowrite("ALUFAT33.SQL",cQuery)

cQuery := CHANGEQUERY(cQuery)

TcQuery cQuery ALIAS RTRB NEW

TcSetField("RTRB", "PB8_DTFECH", "D", 8, 0)

Return

Static Function VerPerg()

/*
se precisar apagar o SX1 para recriar
SX1->(dbSetOrder(1))
If SX1->(dbSeek(cPerg,.T.))
While !SX1->(Eof()) .And. SX1->X1_GRUPO==cPerg
SX1->(RECLOCK("SX1",.F.))
SX1->(dbDelete())
SX1->(MsUnLock())
SX1->(dbSkip())
EndDo
EndIf
SX1->(dbGotop())
*/

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
PutSX1(cperg,"02","Produto  de       ?","","","mv_ch2","C",15,0,0,"G","","SB1"	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"03","Produto  ate      ?","","","mv_ch3","C",15,0,0,"G","","SB1"	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"04","Data de           ?","","","mv_ch4","D",08,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"05","Data ate          ?","","","mv_ch5","D",08,0,0,"G","",""	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"06","Tipo              ?","","","mv_ch6","N",01,0,0,"C","",""	,"",,"mv_par06","Analitico","","","","Sintetico      ","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})

Return

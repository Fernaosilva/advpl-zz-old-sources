#include "SIGAWIN.CH"        
#include "RWMAKE.CH"        
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT40    บ Autor ณ ANTONIO          บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ RELATORIO DETALHADO CONFERENCIA DE MOVIMENTACOES           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUFAT40(_aVem1)

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relat๓rio de apura็ใo de fechamento de linha"
Local cPict        := ""
Local titulo       := "FECHAMENTO DE LINHA DE PRODUCAO"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd         := {}
Local _nContador   := 0
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "P"
Private nomeprog   := "ALUFAT40" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST83"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT40" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "PB7"

dbSelectArea("PB7")
dbSetOrder(1)

VerPerg()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif
If _aVem1<> nil
	MV_PAR01:=_aVem1[1]
	MV_PAR02:=_aVem1[2]
	MV_PAR03:=_aVem1[3]
	MV_PAR04:=_aVem1[4]
	MV_PAR05:=_aVem1[5]
	MV_PAR06:=_aVem1[6]
	MV_PAR07:=_aVem1[7]
	MV_PAR08:=_aVem1[8]
	MV_PAR09:=_aVem1[9]
Endif
nTipo := If(aReturn[4]==1,15,18)
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return




//**************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//**************************************************
Local nOrdem
SetPrvt("_cCodOns,_cCodPro,_cCodLin,_dDtIni,_cHoraIni,_dDtFin,_cHoraFim,_cStatus,_cCodPro,_cDesc,_cNumprc,_cFicha")
Private _nQtdEnv := _nQtdCon := _nQtdSuc := _nQtdSob := _nQtdSal := 0
Private _nQtdEnc := _nQtdRfr := _nQtdPer := _nQtdRSu := _nQtdPRe := 0
_fMQryNFR()
SetRegua(RTRB->(RecCount()))
RTRB->(dbGoTop())
While !RTRB->(EOF())
	_cCodOns := RTRB->PB7_CODONS
	_cCodPro := RTRB->PB7_CODPRO
	_cCodLin := RTRB->PB7_CODLIN
	_cDesc   := RTRB->B1_DESC  
    _cNumprc := RTRB->PB7_NUMPRC  	
    _cFicha  := RTRB->PB8_FICHA
	_cChave  := RTRB->(PB7_CODONS+PB7_CODLIN+PB7_CODPRO+PB7_NUMPRC)
	_dDataIn := RTRB->PB7_DATAIN
	_dDataFi := RTRB->PB7_DATAFI
	_cStatus := RTRB->PB7_STATUS
    _cHoraIn := RTRB->PB7_HORAIN
	_cHoraFi := RTRB->PB7_HORAFI
	_nQtdEnv := _nQtdCon := _nQtdSuc := _nQtdSob := _nQtdSal := 0
	_nQtdEnc := _nQtdRfr := _nQtdPer := _nQtdRSu := _nQtdPRe := 0
	If nLin > 50 
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	While !RTRB->(EOF()) .AND. RTRB->(PB7_CODONS+PB7_CODLIN+PB7_CODPRO+PB7_NUMPRC) == _cChave
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		_nQtdEnv += RTRB->PB8_QTDENV
		_nQtdCon += RTRB->PB8_QTDCON
		_nQtdSuc += RTRB->PB8_QTDSUC
		RTRB->(dbSkip()) 
	EndDo
	_nQtdSob := _nQtdEnv - _nQtdCon - _nQtdSuc
	_nQtdSal := _nQtdEnv - _nQtdCon - _nQtdSuc - _nQtdSob
	_nQtdEnc := _nQtdCon
	_nQtdRfr := _nQtdCon - _nQtdSuc
	_nQtdPer := _nQtdEnc - _nQtdRfr
	_nQtdRSu := _nQtdSuc 
	_nQtdPRe := _nQtdSuc - _nQtdPer

	@nLin,000 PSAY "DADOS DA LINHA"
	nLin++                         
    @nLin,000 PSAY "--------------"	
	nLin++                         
  	@nLin,005 PSAY "Cod.OnSite..........: " + _cCodOns
	@nLin,pcol()+1 PSAY "     Num.Processo.: " + _cNumprc
	nLin++                         
	@nLin,005 PSAY "Linha...............: " + _cCodLin
	@nLin,pcol()+1 PSAY "     Status.: " + _cStatus
	nLin++
	@nLin,005 PSAY "Inicio..............: " + DTOC(_dDataIn) + " - " + _cHoraIn
	@nLin,pcol()+1 PSAY "Fechado.: " + DTOC(_dDataFi) + " - " + _cHoraFi
	nLin++
	@nLin,005 PSAY "Rotulo..............: " + Alltrim(_cCodPro) + " - " + _cDesc
	nLin++
	nLin++
	nLin++
	@nLin,000 PSAY "QUANTIDADADES WIP"
	nLin++
	@nLin,000 PSAY "-----------------"
    nLin++	
    @nLin,005 PSAY "Numero Ficha........: " + _cFicha
	nLin++	
	@nLin,005 PSAY "Enviadas............: "
	@nLin,030 PSAY TRANSFORM(_nQtdEnv, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Consumidas..........: "
	@nLin,030 PSAY TRANSFORM(_nQtdCon, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Sucata..............: "
	@nLin,030 PSAY TRANSFORM(_nQtdSuc, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Sobra...............: "
	@nLin,030 PSAY TRANSFORM(_nQtdSob, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Saldo...............: "
	@nLin,030 PSAY TRANSFORM(_nQtdSal, "@E 9999,999.999")

    /*
	nLin++
	nLin++
	nLin++
	@nLin,000 PSAY "DADOS DA PRODUCAO"
	nLin++
	@nLin,000 PSAY "-----------------"
	nLin++
	@nLin,005 PSAY "Contador Enchedora..: "
	@nLin,030 PSAY TRANSFORM(_nQtdEnc, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Retorno Fracionado..: "
	@nLin,030 PSAY TRANSFORM(_nQtdRfr, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Perda...............: "
	@nLin,030 PSAY TRANSFORM(_nQtdPer, "@E 9999,999.999")
	nLin++
	nLin++
	nLin++
	@nLin,000 PSAY "DADOS DA SUCATA"
	nLin++
	@nLin,000 PSAY "---------------"
	nLin++
	@nLin,005 PSAY "Qtde Real da Sucata.: "
	@nLin,030 PSAY TRANSFORM(_nQtdRSu, "@E 9999,999.999")
	nLin++
	@nLin,005 PSAY "Perda Real..........: "
	@nLin,030 PSAY TRANSFORM(_nQtdPRe, "@E 9999,999.999")
	nLin++
	nLin++
	nLin++
	*/
	nLin := 51
EndDo
SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return
//**************************************************
                                                    




//*************************
Static Function _fMQryNFR()
//*************************
Local cQuery := " "
If SELECT("RTRB") <> 0
	RTRB->(dbCloseArea())
EndIf
CQUERY := " SELECT PB7.*, PB8.*, SB1.B1_DESC "
CQUERY += " FROM "+RETSQLNAME('PB7')+" PB7, " + RetSqlName('SB1') + " SB1, " + RETSQLNAME('PB8')+" PB8 "
CQUERY += " WHERE PB7.PB7_FILIAL =  '" + xFilial('PB7') + "'"
CQUERY += " AND PB7.PB7_CODONS  =  '" + mv_par01 + "'"
CQUERY += " AND PB7.PB7_CODLIN  >= '" + mv_par02 + "'"
CQUERY += " AND PB7.PB7_CODLIN  <= '" + mv_par03 + "'"
CQUERY += " AND PB7.PB7_CODPRO  >= '" + mv_par04 + "'"
CQUERY += " AND PB7.PB7_CODPRO  <= '" + mv_par05 + "'"
CQUERY += " AND PB7.PB7_DATAIN  >= '" + Dtos(mv_par06) + "'"
CQUERY += " AND PB7.PB7_DATAIN  <= '" + dtos(mv_par07) + "'"
CQUERY += " AND PB7.PB7_NUMPRC  >= '" + mv_par08 + "'"
CQUERY += " AND PB7.PB7_NUMPRC  <= '" + mv_par09 + "'"
CQUERY += " AND PB7.PB7_STATUS   =  'F'"
CQUERY += " AND PB7.PB7_FILIAL = PB8.PB8_FILIAL"
CQUERY += " AND PB7.PB7_NUMPRC = PB8.PB8_NUMPRC"
CQUERY += " AND PB7.PB7_CODONS = PB8.PB8_CODONS"
CQUERY += " AND PB7.PB7_FILIAL = SB1.B1_FILIAL"
CQUERY += " AND PB7.PB7_CODPRO = SB1.B1_COD"
CQUERY += " AND PB7.D_E_L_E_T_  <> '*'"                                         
CQUERY += " AND PB8.D_E_L_E_T_  <> '*'"                                         
CQUERY += " AND SB1.D_E_L_E_T_  <> '*'"                                         
CQUERY += " ORDER BY PB7.PB7_FILIAL,PB7.PB7_CODONS,PB7.PB7_CODLIN,PB7.PB7_CODPRO,PB7.PB7_NUMPRC"

MEMOWRITE("ALUFAT40.SQL",CQUERY)

cQuery := CHANGEQUERY(cQuery)
TcQuery cQuery ALIAS RTRB NEW
TcSetField("RTRB", "PB7_DATAIN", "D", 8, 0)
TcSetField("RTRB", "PB7_DATAFI", "D", 8, 0)
Return
//*************************




//***********************
Static Function VerPerg()
//***********************
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
PutSX1(cperg,"02","Linha de          ?","","","mv_ch2","C",06,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Inicial","enviadas para armazenagem"})
PutSX1(cperg,"03","Linha ate         ?","","","mv_ch3","C",06,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Final","enviadas para armazenagem"})
PutSX1(cperg,"04","Produto  de       ?","","","mv_ch4","C",15,0,0,"G","","SB1"	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"05","Produto  ate      ?","","","mv_ch5","C",15,0,0,"G","","SB1"	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"06","Data de           ?","","","mv_ch6","D",08,0,0,"G","",""	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"07","Data ate          ?","","","mv_ch7","D",08,0,0,"G","",""	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"08","Proc. de          ?","","","mv_ch8","C",06,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",)
PutSX1(cperg,"09","Proc. ate         ?","","","mv_ch9","C",06,0,0,"G","",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",)
Return
//***********************
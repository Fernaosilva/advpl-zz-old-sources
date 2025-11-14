#include "SIGAWIN.CH"  
#include "RWMAKE.CH"   
#include "protheus.ch"
#include "topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT41    บ Autor ณ Valdir Faria     บ Data ณ  11/03/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de requisi็ใo de consumo                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ  PROGRAMADOR  ณ  DATA  ณ ALTERACAO OCORRIDA                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Cristiane     ณ07/10/11ณChamado 218717 - Tratar filial no relacionamenณฑฑ
ฑฑณ               ณ        ณto da etiqueta X produto                      ณฑฑ
ฑฑศอออออออออออออออฯออออออออฯออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUFAT41(_cVem1,_cVem2,_cVem3,_cVem4,_cVem5,_cVem6,_cVem7,_cVem8,_cVem9)

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relat๓rio de requisicao de consumo"
Local cPict        := ""
Local titulo       := "REQUISICAO DE CONSUMO"
Local nLin         := 80
Local Cabec1       := "  REQ    PRC   LINHA  ETIQ.  QTD.ENTREGUE       PRODUTO/DESCRICAO"
Local Cabec2       := ""
Local aOrd         := {}
Local _nContador   := 0
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "P"
Private nomeprog   := "ALUFAT41" 
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST94"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT41" 
Private cString    := "PB6"

dbSelectArea("PB6")
dbSetOrder(1)

VerPerg()
pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

If _cVem1<> nil
	MV_PAR01:=_cVem1
	MV_PAR02:=_cVem2
	MV_PAR03:=_cVem3
	MV_PAR04:=_cVem4
	MV_PAR05:=_cVem5
	MV_PAR06:=_cVem6
	MV_PAR07:=_cVem7
	MV_PAR08:=_cVem8
	MV_PAR09:=_cVem9
Endif

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

//**************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//**************************************************
Local _nTot := 0
_fMQryFPER()
SetRegua(RTRB->(RecCount()))
RTRB->(dbGoTop())
While !RTRB->(EOF())
	If nLin > 50 
        fRodape(nLin,_ntot)
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
    @nLin,000 PSAY RTRB->PB6_NUMREQ
    @nLin,008 PSAY RTRB->PB6_NUMPRC    
    @nLin,015 PSAY RTRB->PB6_CODLIN    
    @nLin,022 PSAY RTRB->PB6_CODETI
	@nLin,030 PSAY RTRB->PB6_QUANT PICTURE "@E 99,999.999"
    @nLin,044 PSAY Alltrim(RTRB->PB6_CODPRO)
    @nLin,054 PSAY RTRB->B1_DESC
    _nTot += RTRB->PB6_QUANT
    nLin++
    IncRegua()
    DbSkip()
End
if nLin <50
   @nLin,015 PSAY "TOTAL ->"
   @nLin,029 PSAY _nTot PICTURE "@E 99,999.999"
   nLin := 51
   fRodape(nLin,_ntot)
else
   @nLin,015 PSAY "TOTAL ->"
   @nLin,029 PSAY _nTot PICTURE "@E 99,999.999"
   fRodape(nLin,_ntot)
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8
Endif

SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return
//**************************************************



Static FuncTion fRodape(nLin,_ntot)

nLin++
@nLin,000 PSAY "NOME DO REQUISITANTE...: _____________________"
nLin++
nLin++
@nLin,000 PSAY "ASSINATURA SUPERVISOR..: _____________________"
nLin++
nLin++
@nLin,000 PSAY "ALMOXARIFADO...........: _____________________"
nLin++
nLin++
@nLin,000 PSAY '"PROCEDIMENTO AUTORIZADO POR REGIME ESPECIAL PROCESSO UA 33988-126121/04"'

Return() 


//*************************
Static Function _fMQryFPER()
//*************************
/*-------------------------------------------------------------------------*
 * Alterado por Cristiane - Inclui filial no cadastro do produto  *
*-------------------------------------------------------------------------*/
Local cQuery := " "
If SELECT("RTRB") <> 0
	RTRB->(dbCloseArea())
EndIf
CQUERY := " SELECT PB6.*,SB1.B1_DESC"
CQUERY += " FROM "+RETSQLNAME('PB6')+" PB6, " + RetSqlName('SB1') + "  SB1 "
CQUERY += " WHERE PB6.PB6_FILIAL =  '" + xFilial('PB6') + "' "
CQUERY += " AND   PB6.PB6_CODONS =  '" + mv_par01 + "' "
CQUERY += " AND   PB6.PB6_CODPRO >= '" + mv_par02 + "' "
CQUERY += " AND   PB6.PB6_CODPRO <= '" + mv_par03 + "' "  
CQUERY += " AND   PB6.PB6_DATA   >= '" + DtoS(mv_par04) + "' "
CQUERY += " AND   PB6.PB6_DATA   <= '" + DtoS(mv_par05) + "' "
CQUERY += " AND   PB6.PB6_NUMREQ >= '" + mv_par06 + "' "
CQUERY += " AND   PB6.PB6_NUMREQ <= '" + mv_par07 + "' "  
CQUERY += " AND   PB6.PB6_NUMPRC >= '" + mv_par08 + "' "
CQUERY += " AND   PB6.PB6_NUMPRC <= '" + mv_par09 + "' "  
CQUERY += " AND   Substr(PB6.PB6_TIPOMV,1,3) = 'REQ' "
CQUERY += " AND   PB6.PB6_FLAGRE <> 'S' "      
CQUERY += " AND   PB6.PB6_FILIAL = SB1.B1_FILIAL "
CQUERY += " AND   PB6.PB6_CODPRO = SB1.B1_COD "
CQUERY += " ORDER BY PB6.PB6_FILIAL,PB6.PB6_CODONS,PB6.PB6_NUMREQ  "
cQuery := CHANGEQUERY(cQuery)
TcQuery cQuery ALIAS RTRB NEW
TcSetField("RTRB", "PB6_DATA", "D", 8, 0)
Return
//*************************                    

//***********************
Static Function VerPerg()
//***********************
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
PutSX1(cperg,"02","Produto  de       ?","","","mv_ch2","C",15,0,0,"G","","SB1"	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"03","Produto  ate      ?","","","mv_ch3","C",15,0,0,"G","","SB1"	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"04","Requisicao em     ?","","","mv_ch4","D",08,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"05","Requisicao ate    ?","","","mv_ch5","D",08,0,0,"G","",""	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"06","Num. Req. de      ?","","","mv_ch6","C",06,0,0,"G","",""	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"07","Num. Req. ate     ?","","","mv_ch7","C",06,0,0,"G","",""	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"08","Num. Proc. de     ?","","","mv_ch8","C",06,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"09","Num. Proc. ate    ?","","","mv_ch9","C",06,0,0,"G","",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
Return
//***********************
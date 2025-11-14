#include "SIGAWIN.CH"    
#include "RWMAKE.CH"     
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFAT36    บ Autor ณ ANTONIO          บ Data ณ  30/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Relat๓rio de faturamento no perํodo - EDI                  บฑฑ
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

User Function ALUFAT36

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relat๓rio de faturamento no perํodo - EDI"
Local cPict        := ""
Local titulo       := "RELATORIO DE FATURAMENTO NO PERIODO"
Local nLin         := 80
Local Cabec1       := "PRODUTO             DESCRICAO"
Local Cabec2       := "                    N.FISCAL/SERIE      QTDE.FATURAMENTO        REQUISIวรO"
Local imprime      := .T.
Local aOrd         := {}
Local _nContador   := 0
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 80
Private tamanho    := "P"
Private nomeprog   := "ALUFAT36" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private cPerg      := "REST87"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT36" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "PB8"

dbSelectArea("PB8")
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

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRUNREPORT บAutor  ณMicrosiga           บ Data ณ  11/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//**************************************************
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
//**************************************************
Local nOrdem
SetPrvt("_cCodOns,_cCodPro,_cDesc,_cNFFAT")
Private	_nQtdFat := _nTotFat := 0
_fMQryFPER()
SetRegua(RTRB->(RecCount()))
RTRB->(dbGoTop())
_nQtdFat := 0
_nVez := 1
lPrimeiro:=.t.
While !RTRB->(EOF())
	If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
    
	If _nVez = 1
	   _cCodProd := RTRB->PB8_CODPRO
   	   nLin++	     
       nLin++	    
   	   @nLin,000 PSAY RTRB->PB8_CODPRO + " - " + RTRB->B1_DESC
	   nLin++
      _nVez := 2
	Endif
	     
	If _cCodProd <> RTRB->PB8_CODPRO
	   nLin++	
       @nLin,020 PSAY "SUB TOTAL"
       @nLin,044 PSAY _nQtdFat PICTURE "@E 9999,999.999"
       _nQtdFat := 0
   	   nLin++	     
       nLin++	    
   	   @nLin,000 PSAY RTRB->PB8_CODPRO + " - " + RTRB->B1_DESC
	   nLin++
	   _cCodProd := RTRB->PB8_CODPRO    
    Endif

    //Busca Requisicoes
    _nVez2 := 1            
    _cFatIni := ""
    _cFatFim := ""
    DbSelectArea("PB8")
    DbSetOrder(1)   
    DbOrderNickname("PB8NFFAT")
    DbSeek(xFilial("PB8") + RTRB->PB8_CODONS + RTRB->PB8_NFFAT + RTRB->PB8_SERFAT)
    Do While !Eof() .and. PB8->PB8_CODONS == RTRB->PB8_CODONS .and. PB8->PB8_NFFAT == RTRB->PB8_NFFAT .and. PB8->PB8_SERFAT == RTRB->PB8_SERFAT
       DbSelectArea("PB6")
       DbSetOrder(7)   
       DbSeek(xFilial("PB6") + RTRB->PB8_CODONS + PB8->PB8_NUMPRC)
       Do While !Eof() .and. PB6->PB6_CODONS == RTRB->PB8_CODONS .and. PB6->PB6_NUMPRC == PB8->PB8_NUMPRC
          If PB6->PB6_TIPOMV $ "REQ/DEV"
             If _nVez2 = 1  
                _cFatIni := PB6->PB6_NUMREQ
                _nVez2 := 2  
             Endif   
             _cFatFim := PB6->PB6_NUMREQ
          Endif
          PB6->(DbSkip())
       Enddo   
       PB8->(DbSkip())   
    Enddo         

	@nLin,024 PSAY RTRB->PB8_NFFAT + "/" + RTRB->PB8_SERFAT
	@nLin,044 PSAY RTRB->QTDCON PICTURE "@E 9999,999.999"
	@nLin,062 PSAY _cFatIni+" A "+_cFatFim
    nLin++	
    _nQtdFat += RTRB->QTDCON
    _nTotFat += RTRB->QTDCON
    
    DbSelectArea("RTRB")
    DbSkip()

EndDo

nLin++
@nLin,020 PSAY "SUB TOTAL"
@nLin,044 PSAY _nQtdFat PICTURE "@E 9999,999.999"
nLin++
nLin++
@nLin,020 PSAY "TOTAL GERAL"
@nLin,044 PSAY _nTotFat PICTURE "@E 9999,999.999"


SET DEVICE TO SCREEN
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return
//**************************************************



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFMQRYFPER บAutor  ณMicrosiga           บ Data ณ  11/11/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

//**************************
Static Function _fMQryFPER()
//**********t****************
Local cQuery := " "
If SELECT("RTRB") <> 0
	RTRB->(dbCloseArea())
EndIf
/*
CQUERY := " SELECT PB8.*,B1_DESC,PB6.*"
CQUERY += " FROM "+RETSQLNAME('PB8')+" PB8 "
CQUERY += " INNER JOIN "+RetSqlName('SB1')+"  SB1 "
CQUERY += " ON  SB1.B1_COD = PB8.PB8_CODPRO "
CQUERY += " AND SB1.D_E_L_E_T_   <> '*' "
CQUERY += " INNER JOIN "+RETSQLNAME('PB6')+" PB6 "
CQUERY += " ON  PB8.PB8_FILIAL   = PB6.PB6_FILIAL "
CQUERY += " AND PB8.PB8_CODONS   = PB6.PB6_CODONS "
CQUERY += " AND PB8.PB8_CODPRO   = PB6.PB6_CODPRO "
CQUERY += " AND PB6.D_E_L_E_T_   <> '*' "
CQUERY += " AND PB6.PB6_TIPOMV   IN('REQ','DEV') "
CQUERY += " WHERE PB8.PB8_FILIAL =  '"+xFilial('PB8')+"' AND PB8.PB8_CODONS   =  '"+mv_par01+"' "
CQUERY += " AND PB8.PB8_CODPRO   >= '"+mv_par02+"' 		 AND PB8.PB8_CODPRO   <= '"+mv_par03+"' "  
CQUERY += " AND PB8.PB8_NUMPRC   = PB6.PB6_NUMPRC AND PB8.PB8_NUMPRC<> '      ' "
CQUERY += " AND PB8.PB8_NFFAT    >= '"+mv_par06+"' 		 AND PB8.PB8_NFFAT    <= '"+mv_par08+"' "
CQUERY += " AND PB8.PB8_SERFAT   >= '"+mv_par07+"' 		 AND PB8.PB8_SERFAT   <= '"+mv_par09+"' "
CQUERY += " AND PB8.PB8_DTFATU   >= '"+DTOS(mv_par04)+"' AND PB8.PB8_DTFATU   <= '"+DTOS(mv_par05)+"' " 
CQUERY += " AND PB8.PB8_NFFAT    <> ' ' " 
CQUERY += " AND PB8.D_E_L_E_T_   <> '*' "
CQUERY += " ORDER BY PB8.PB8_FILIAL,PB8.PB8_CODONS,PB8.PB8_CODPRO,PB8_NFFAT,PB6.PB6_NUMREQ"
*/
CQUERY := " SELECT PB8.PB8_FILIAL, PB8.PB8_CODONS, PB8.PB8_CODPRO, PB8.PB8_NFFAT, PB8.PB8_SERFAT, SB1.B1_DESC, Sum(PB8.PB8_QTDCON) QTDCON"
CQUERY += " FROM PB8010 PB8, SB1010 SB1"
CQUERY += " WHERE PB8.PB8_FILIAL =  '" + xFilial('PB8') + "'"
CQUERY += " AND   PB8.PB8_CODONS =  '" + mv_par01 + "'"
CQUERY += " AND   PB8.PB8_CODPRO >= '" + mv_par02 + "'"
CQUERY += " AND   PB8.PB8_CODPRO <= '" + mv_par03 + "'"
CQUERY += " AND   PB8.PB8_NUMPRC <> '      '"  
CQUERY += " AND   PB8.PB8_NFFAT  >= '" + mv_par06 + "'"
CQUERY += " AND   PB8.PB8_NFFAT  <= '" + mv_par08 + "'"
CQUERY += " AND   PB8.PB8_SERFAT >= '" + mv_par07 + "'"
CQUERY += " AND   PB8.PB8_SERFAT <= '" + mv_par09 + "'"
CQUERY += " AND   PB8.PB8_DTFATU >= '" + DTOS(mv_par04) + "'"
CQUERY += " AND   PB8.PB8_DTFATU <= '" + DTOS(mv_par05) + "'"
CQUERY += " AND   PB8.PB8_NFFAT  <> ' '  
CQUERY += " AND   PB8.D_E_L_E_T_ <> '*'  
CQUERY += " AND   SB1.B1_COD = PB8.PB8_CODPRO 
CQUERY += " GROUP BY PB8.PB8_FILIAL,PB8.PB8_CODONS,PB8.PB8_CODPRO,PB8_NFFAT,PB8.PB8_SERFAT, SB1.B1_DESC
CQUERY += " ORDER BY PB8.PB8_FILIAL,PB8.PB8_CODONS,PB8.PB8_CODPRO,PB8_NFFAT,PB8.PB8_SERFAT, SB1.B1_DESC
cQuery := CHANGEQUERY(cQuery)
TcQuery cQuery ALIAS RTRB NEW
TcSetField("RTRB", "PB8_DTFECH", "D", 8, 0)
Return
//***************************************

                         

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

//***********************
Static Function VerPerg()
//***********************
PutSX1(cperg,"01","Codigo On Site    ?","","","mv_ch1","C",08,0,0,"G","","PBA","",,"mv_par01","","","","","","","","","","","","","","","","",{"Codigo do cliente no Deposito On Site"})
PutSX1(cperg,"02","Produto  de       ?","","","mv_ch2","C",15,0,0,"G","","SB1"	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Codigo do Produto Inicial","enviados para armazenagem"})
PutSX1(cperg,"03","Produto  ate      ?","","","mv_ch3","C",15,0,0,"G","","SB1"	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Codigo do Produto Final","enviados para armazenagem"})
PutSX1(cperg,"04","Data de           ?","","","mv_ch4","D",08,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"05","Data ate          ?","","","mv_ch5","D",08,0,0,"G","",""	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
//Alberto - 11/11/09 -Alteracao nf para caracter de 9
PutSX1(cperg,"06","Nf de             ?","","","mv_ch6","C",09,0,0,"G","",""	,"",,"mv_par06","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"07","Serie de          ?","","","mv_ch7","C",03,0,0,"G","",""	,"",,"mv_par07","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
//Alberto - 11/11/09 -Alteracao nf para caracter de 9
PutSX1(cperg,"08","Nf ate            ?","","","mv_ch8","C",09,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
PutSX1(cperg,"09","Serie ate         ?","","","mv_ch9","C",03,0,0,"G","",""	,"",,"mv_par09","","","","","","","","","","","","","","","","",{"Codigo da Etiqueta Final","enviadas para armazenagem"})
Return
//***********************
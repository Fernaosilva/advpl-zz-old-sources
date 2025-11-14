#include "OFIIR040.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFIIR040 บ Autor ณ Rogerio Vaz Melonioบ Data ณ  22/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Emissao de Relatorio EDI - Movimentacao de Contas a Pagar  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo de Oficina                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function OFIIR040()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cInd
Local cDesc1       := STR0001		//"Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := STR0002	  //	"de acordo com os parametros informados pelo usuario."
Local cDesc3       := STR0003		//"Movimentacao de Contas a Pagar"
Local cPict        := ""
Local titulo       := STR0004		//"Movimentacao de Contas a Pagar"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "OFIIR040" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1}  //Zebrado # Administracao
Private nLastKey     := 0
Private cPerg       := "FIR040"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIIR040" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VH6"
Private _cData

//ValidPerg()
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

_aStruc1 := {}
Aadd(_aStruc1,{"NRONOTA","C",06,00})
Aadd(_aStruc1,{"PARCELA","C",02,00})
Aadd(_aStruc1,{"TIPO","C",01,00})
Aadd(_aStruc1,{"EMISSAO","D",08,00})
Aadd(_aStruc1,{"VENCIMENTO","D",08,00})
Aadd(_aStruc1,{"VALORORIG","N",17,02})
Aadd(_aStruc1,{"SALDO","N",17,02})
Aadd(_aStruc1,{"VALORPAGO","N",17,02})
Aadd(_aStruc1,{"JUROS","N",17,02})
Aadd(_aStruc1,{"MULTA","N",17,02})
Aadd(_aStruc1,{"CORRECAO","N",17,02})

_cArqTRB1 := CriaTrab(_aStruc1,.T.)
dbUseArea(.T.,,_cArqTRB1,"TRB1",.F.,.F.)

_cIndTRB1 := CriaTrab(NIL,.F.)
_cChave1  := "TIPO+NRONOTA+PARCELA"
IndRegua("TRB1",_cIndTRB1,_cChave1,,,STR0007)    //"Selecionando Registros..."
dbSetIndex(_cIndTRB1+OrdBagExt())

_aStruc2 := {}
Aadd(_aStruc2,{"NRONOTA","C",06,00})
Aadd(_aStruc2,{"PARCELA","C",02,00})
Aadd(_aStruc2,{"TIPO","C",01,00})
Aadd(_aStruc2,{"EMISSAO","D",08,00})
Aadd(_aStruc2,{"VENCIMENTO","D",08,00})
Aadd(_aStruc2,{"VALORORIG","N",17,02})
Aadd(_aStruc2,{"SALDO","N",17,02})
_cArqTRB2 := CriaTrab(_aStruc2,.T.)
dbUseArea(.T.,,_cArqTRB2,"TRB2",.F.,.F.)

_cIndTRB2 := CriaTrab(NIL,.F.)
_cChave2  := "TIPO+NRONOTA+PARCELA"
IndRegua("TRB2",_cIndTRB2,_cChave2,,,STR0007)       //"Selecionando Registros..."
dbSetIndex(_cIndTRB2+OrdBagExt())

Processa( {|| OFIIR0401() } )

SetDefault(aReturn,cString)

If nLastKey == 27
   dbSelectArea("TRB1")
   dbCloseArea()
   Ferase(_cArqTRB1+".DBF")
   Ferase(_cIndTRB1+OrdBagExt())
   dbSelectArea("TRB2")
   dbCloseArea()
   Ferase(_cArqTRB2+".DBF")
   Ferase(_cIndTRB2+OrdBagExt())
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

If mv_par01 == 2
   RptStatus({|| OFIIR0403(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Else
   RptStatus({|| OFIIR0402(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Endif

dbSelectArea("TRB1")
dbCloseArea()
Ferase(_cArqTRB1+".DBF")
Ferase(_cIndTRB1+OrdBagExt())
dbSelectArea("TRB2")
dbCloseArea()
Ferase(_cArqTRB2+".DBF")
Ferase(_cIndTRB2+OrdBagExt())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OFIIR0401บ Autor ณ AP6 IDE            บ Data ณ  22/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina para gravar registros lidos do arquivo de EDI.      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIIR0401()
Local _nOcorrencia,_nLinha := 0
ProcRegua(Len(aConteudo))
dbSelectArea("TRB1")
For _nLinha := 1 To Len(aConteudo)
    IncProc( STR0014+" "+aConteudo[_nLinha,1]+StrZero(_nLinha,6)+"/"+StrZero(Len(aConteudo),6))  //segmento
    If aConteudo[_nLinha,1] == "FA201"
       _cData   := Transform(Substr(aConteudo[_nLinha,2],06,08),"@R 99/99/9999")
    ElseIf aConteudo[_nLinha,1] == "FA202"
       _cNOTA    := Substr(aConteudo[_nLinha,2],006,006)
       _cPARCELA := Substr(aConteudo[_nLinha,2],012,002)
       _cTIPO    := Substr(aConteudo[_nLinha,2],014,001)
       _dEMISSAO := Ctod(Transform(Substr(aConteudo[_nLinha,2],015,008),"@R 99/99/9999"))
       _dVENCIM  := Ctod(Transform(Substr(aConteudo[_nLinha,2],023,008),"@R 99/99/9999"))
       _nVALOR   := Val(Substr(aConteudo[_nLinha,2],031,017))/100
       _nSALDO   := Val(Substr(aConteudo[_nLinha,2],048,017))/100
       _nVALORPG := Val(Substr(aConteudo[_nLinha,2],065,017))/100
       _nJUROS   := Val(Substr(aConteudo[_nLinha,2],082,017))/100
       _nMULTA   := Val(Substr(aConteudo[_nLinha,2],099,017))/100
       _nCORREC  := Val(Substr(aConteudo[_nLinha,2],116,017))/100

       dbSelectArea("TRB1")
       RecLock("TRB1",.T.)
       TRB1->NRONOTA    := _cNOTA
       TRB1->PARCELA    := _cPARCELA
       TRB1->TIPO       := _cTIPO
       TRB1->EMISSAO    := _dEMISSAO
       TRB1->VENCIMENTO := _dVENCIM
       TRB1->VALORORIG  := _nVALOR
       TRB1->SALDO      := _nSALDO
       TRB1->VALORPAGO  := _nVALORPG
       TRB1->JUROS      := _nJUROS
       TRB1->MULTA      := _nMULTA
       TRB1->CORRECAO   := _nCORREC
       MsUnlock()

    ElseIf aConteudo[_nLinha,1] == "FA203"
       _nPosCpo := 6
       For _nOcorrencia := 1 To 3
           _cNOTA    := Substr(aConteudo[_nLinha,2],_nPosCpo,006)
           _nPosCpo += 6
           _cPARCELA := Substr(aConteudo[_nLinha,2],_nPosCpo,002)
           _nPosCpo += 2
           _cTIPO    := Substr(aConteudo[_nLinha,2],_nPosCpo,001)
           _nPosCpo += 1
           _dEMISSAO := Ctod(Transform(Substr(aConteudo[_nLinha,2],_nPosCpo,008),"@R 99/99/9999"))
           _nPosCpo += 8
           _dVENCIM  := Ctod(Transform(Substr(aConteudo[_nLinha,2],_nPosCpo,008),"@R 99/99/9999"))
           _nPosCpo += 8
           _nVALOR   := Val(Substr(aConteudo[_nLinha,2],_nPosCpo,017))/100
           _nPosCpo += 17
           _nSALDO   := Val(Substr(aConteudo[_nLinha,2],_nPosCpo,017))/100
           _nPosCpo += 17

           dbSelectArea("TRB2")
           RecLock("TRB2",.T.)
           TRB2->NRONOTA    := _cNOTA
           TRB2->PARCELA    := _cPARCELA
           TRB2->TIPO       := _cTIPO
           TRB2->EMISSAO    := _dEMISSAO
           TRB2->VENCIMENTO := _dVENCIM
           TRB2->VALORORIG  := _nVALOR
           TRB2->SALDO      := _nSALDO
           MsUnlock()
           
        Next
    Endif
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OFIIR0402บ Autor ณ AP6 IDE            บ Data ณ  22/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Impressao EDI Contas a Pagar quitadas.                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIIR0402(Cabec1,Cabec2,Titulo,nLin)
dbSelectArea("TRB1")
dbGoTop()
If ! (Bof() .Or. Eof())
   titulo       := STR0008+" "+_cData  //"Quitacoes de Contas a Pagar em
   Cabec1 := STR0009  //"Nr. NF   Parcela   Tipo   Emissao      Vencimento       Valor Original        Saldo Devedor           Valor Pago            Juros                Multa             Correcao"
/*/
Nr. NF   Parcela   Tipo   Emissao      Vencimento       Valor Original        Saldo Devedor           Valor Pago            Juros                Multa             Correcao
999999     99        X    99/99/9999   99/99/9999   999,999,999,999.99   999,999,999,999.99   999,999,999,999.99   999,999,999.99   999,999,999,999.99   999,999,999,999.99
0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
/*/
   _nVALOR   := 0.00
   _nSALDO   := 0.00
   _nVALORPG := 0.00
   _nJUROS   := 0.00
   _nMULTA   := 0.00
   _nCORREC  := 0.00

   SetRegua(RecCount())
   While ! Eof()

      If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
         nLin++
      Endif
  
      If lAbortPrint
         @nLin,00 PSAY STR0010  //"*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
   
      @ nLin,000 PSAY TRB1->NRONOTA
      @ nLin,011 PSAY TRB1->PARCELA
      @ nLin,020 PSAY TRB1->TIPO
      @ nLin,026 PSAY TRB1->EMISSAO 
      @ nLin,039 PSAY TRB1->VENCIMENTO  Picture "@E 999,999,999,999.99
      @ nLin,052 PSAY TRB1->VALORORIG   Picture "@E 999,999,999,999.99
      @ nLin,073 PSAY TRB1->SALDO       Picture "@E 999,999,999,999.99
      @ nLin,094 PSAY TRB1->VALORPAGO   Picture "@E 999,999,999,999.99
      @ nLin,115 PSAY TRB1->JUROS       Picture "@E 999,999,999,999.99
      @ nLin,132 PSAY TRB1->MULTA       Picture "@E 999,999,999,999.99
      @ nLin,153 PSAY TRB1->CORRECAO    Picture "@E 999,999,999,999.99
 
      _nVALOR   += TRB1->VALORORIG
      _nSALDO   += TRB1->SALDO
      _nVALORPG += TRB1->VALORPAGO
      _nJUROS   += TRB1->JUROS
      _nMULTA   += TRB1->MULTA
      _nCORREC  += TRB1->CORRECAO
    
      IncRegua()
      dbSkip()
      nLin++
   
   Enddo

   @ nLin,000 PSAY Repl("-",limite)
   nLin++
   @ nLin,039 PSAY STR0011 //"Totais"
   @ nLin,052 PSAY _nVALOR     Picture "@E 999,999,999,999.99
   @ nLin,073 PSAY _nSALDO     Picture "@E 999,999,999,999.99
   @ nLin,094 PSAY _nVALORPG   Picture "@E 999,999,999,999.99
   @ nLin,115 PSAY _nJUROS     Picture "@E 999,999,999,999.99
   @ nLin,132 PSAY _nMULTA     Picture "@E 999,999,999,999.99
   @ nLin,153 PSAY _nCORREC    Picture "@E 999,999,999,999.99
   nLin++
   @ nLin,000 PSAY Repl("-",limite)

   If mv_par01 == 1
      SET DEVICE TO SCREEN
      If aReturn[5]==1
         dbCommitAll()
         SET PRINTER TO
         OurSpool(wnrel)
      Endif
      MS_FLUSH()
      Return
   Endif
Endif

If mv_par01 = 3
   nLin := 80
   RptStatus({|| OFIIR0403(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณ OFIIR0403บ Autor ณ AP6 IDE            บ Data ณ  22/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Impressao EDI Contas a Pagar nao quitadas, vencidas e a    บฑฑ
ฑฑบ          ณ vencer.                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIIR0403(Cabec1,Cabec2,Titulo,nLin)
dbSelectArea("TRB2")
dbGoTop()
If ! (Bof() .Or. Eof())
   titulo  := STR0012  //"Titulos a Pagar nao quitados, vencidos e a vencer"
   cabec1  := STR0013  //"Nr. NF   Parcela   Tipo   Emissao      Vencimento       Valor Original        Saldo Devedor"
/*
Nr. NF   Parcela   Tipo   Emissao      Vencimento       Valor Original        Saldo Devedor 
999999     99        X    99/99/9999   99/99/9999   999,999,999,999.99   999,999,999,999.99   
0         1         2         3         4         5         6         7         8         9   
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123
*/
   Tamanho := "M"
   Limite  := 132
   _nVALOR := 0.00
   _nSALDO := 0.00
   SetRegua(RecCount())
   While ! Eof()
      If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
         nLin++
      Endif
      If lAbortPrint
         @nLin,00 PSAY STR0010 //"*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif
      @ nLin,000 PSAY TRB2->NRONOTA
      @ nLin,011 PSAY TRB2->PARCELA
      @ nLin,020 PSAY TRB2->TIPO
      @ nLin,026 PSAY TRB2->EMISSAO 
      @ nLin,039 PSAY TRB2->VENCIMENTO  Picture "@E 999,999,999,999.99
      @ nLin,052 PSAY TRB2->VALORORIG   Picture "@E 999,999,999,999.99
      @ nLin,073 PSAY TRB2->SALDO       Picture "@E 999,999,999,999.99
      _nVALOR   += TRB2->VALORORIG
      _nSALDO   += TRB2->SALDO
      IncRegua()
      dbSkip()
      nLin++
   Enddo
   @ nLin,000 PSAY Repl("-",limite)
   nLin++
   @ nLin,039 PSAY STR0011 //"Totais"
   @ nLin,052 PSAY _nVALOR     Picture "@E 999,999,999,999.99
   @ nLin,073 PSAY _nSALDO     Picture "@E 999,999,999,999.99
   nLin++
   @ nLin,000 PSAY Repl("-",limite)
Endif
   
SET DEVICE TO SCREEN
If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif
MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidPergบ Autor ณ Rogerio Vaz Melonioบ Data ณ  18/03/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescricao ณ Acompanhamento de Vendas por Recepcioniosta                ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*
Static Function ValidPerg()

Local _sAlias := Alias()
Local aRegs := {}
Local i,j
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)

// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/GRPSX6
aAdd(aRegs,{cPerg,"01","Quais titulos      ?","","","mv_ch1","N",01,0,0,"C","","mv_par01","Quitados","","","","","Nao quitados/vencidos","","","","","Ambos","","","","","","","","","","","","","","","",""})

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

*/

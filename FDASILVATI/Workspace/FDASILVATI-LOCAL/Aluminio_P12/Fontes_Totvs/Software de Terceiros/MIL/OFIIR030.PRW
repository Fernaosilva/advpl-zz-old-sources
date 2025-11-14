#include "ofiir030.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ OFIIR030 บ Autor ณ Rogerio Vaz Melonioบ Data ณ  15/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Emissao de Relatorio EDI - Lancamentos em Conta Corrente   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Modulo de Oficina                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function OFIIR030()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local cInd
Local cDesc1       := STR0001 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := STR0002 //"de acordo com os parametros informados pelo usuario."
Local cDesc3       := STR0003 //"/Lancamentos em Conta Corrente"
Local cPict        := ""
Local titulo       := STR0004 //"Extrato Diario de Conta Corrente"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "OFIIR030" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //Zebrado # Administracao
Private nLastKey     := 0
Private cPerg       := nil
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIIR030" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VH6"

Private _cData
Private _nSldIni
Private _nSldFim
Private _cDBIni

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

_aStruc1 := {}
Aadd(_aStruc1,{"CODCONTAB","C",04,00})
Aadd(_aStruc1,{"DESCRICAO","C",30,00})
Aadd(_aStruc1,{"NROLANCTO","C",10,00})
Aadd(_aStruc1,{"VALORLANC","N",17,02})
Aadd(_aStruc1,{"DEBOUCRED","C",01,00})

_cArqTRB1 := CriaTrab(_aStruc1,.T.)
dbUseArea(.T.,,_cArqTRB1,"TRB1",.F.,.F.)

_cIndTRB1 := CriaTrab(NIL,.F.)
_cChave1  := "CODCONTAB+NROLANCTO"
IndRegua("TRB1",_cIndTRB1,_cChave1,,,STR0007)        //"Selecionando Registros..."
dbSetIndex(_cIndTRB1+OrdBagExt())

_aStruc2 := {}
Aadd(_aStruc2,{"CODCONTAB","C",04,00})
Aadd(_aStruc2,{"DESCRICAO","C",30,00})
_cArqTRB2 := CriaTrab(_aStruc2,.T.)
dbUseArea(.T.,,_cArqTRB2,"TRB2",.F.,.F.)

_cIndTRB2 := CriaTrab(NIL,.F.)
_cChave2  := "CODCONTAB"
IndRegua("TRB2",_cIndTRB2,_cChave2,,,STR0007)        //Selecionando Registros...
dbSetIndex(_cIndTRB2+OrdBagExt())

Processa( {|| OFIIR0302() } )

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

RptStatus({|| OFIIR0301(Cabec1,Cabec2,Titulo,nLin) },Titulo)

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
ฑฑบFuno    ณ OFIIR0301บ Autor ณ AP6 IDE            บ Data ณ  15/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina de impressao do Relatorio de EDI.                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIIR0301(Cabec1,Cabec2,Titulo,nLin)

Cabec1 := STR0013 //"Codigo   Descricao                        Documento                   Valor"
/*/
Codigo   Descricao                        Documento                   Valor
9999     XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXX   999,999,999,999,999.99 X
                                       Saldo Inicial
                                       Saldo Final
0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
/*/

dbSelectArea("TRB1")
dbGoTop()
SetRegua(RecCount())

Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
nLin := 9
@ nLin,000 PSAY STR0008 + _cData      //"Lancamentos da data "
@ nLin,039 PSAY STR0009               //"Saldo Inicial"
@ nLin,055 PSAY _nSldIni Picture "@E 999,999,999,999,999.99
@ nLin,078 PSAY _cDBIni
nLin++

While ! Eof()

   If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
      @ nLin,000 PSAY STR0008 + _cData //Lancamentos da data
      nLin++
   Endif

   If lAbortPrint
      @nLin,00 PSAY STR0010    //"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   
   @ nLin,000 PSAY TRB1->CODCONTAB
   @ nLin,009 PSAY TRB1->DESCRICAO
   @ nLin,042 PSAY TRB1->NROLANCTO
   @ nLin,055 PSAY TRB1->VALORLANC Picture "@E 999,999,999,999,999.99
   @ nLin,078 PSAY TRB1->DEBOUCRED

   IncRegua()
   dbSkip()
   nLin++
   
Enddo

@ nLin,039 PSAY STR0011   //	"Saldo Final"
@ nLin,055 PSAY _nSldFim Picture "@E 999,999,999,999,999.99
@ nLin,078 PSAY _cDBIni
nLin++
@ nLin,000 PSAY Repl("-",limite)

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
ฑฑบFuno    ณ OFIIR0302บ Autor ณ AP6 IDE            บ Data ณ  12/04/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Rotina para gravar registros lidos  do arquivo de EDI.     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function OFIIR0302()
Local _nOcorrencia := 0
Local _nLinha	   := 0
ProcRegua(Len(aConteudo))
dbSelectArea("TRB1")
For _nLinha := 1 To Len(aConteudo)
    IncProc(STR0014+" "+aConteudo[_nLinha,1]+StrZero(_nLinha,6)+"/"+StrZero(Len(aConteudo),6))    //segmento
    If aConteudo[_nLinha,1] == "FA101"
       _cData   := Transform(Substr(aConteudo[_nLinha,2],06,08),"@R 99/99/9999")
       _nSldIni := Val(Substr(aConteudo[_nLinha,2],14,17))/100
       _cDBIni  := Substr(aConteudo[_nLinha,2],31,1)
       _nSldFim := Val(Substr(aConteudo[_nLinha,2],32,17))/100
       _cDBIni  := Substr(aConteudo[_nLinha,2],49,1)
    ElseIf aConteudo[_nLinha,1] == "FA102"
       _nPosCpo := 6
       For _nOcorrencia := 1 To 5
           _cCod := Substr(aConteudo[_nLinha,2],_nPosCpo,4)
           _nPosCpo+=4
           _cNro := Substr(aConteudo[_nLinha,2],_nPosCpo,10)
           _nPosCpo+=10
           _nVlr := Val(Substr(aConteudo[_nLinha,2],_nPosCpo,17))/100
           _nPosCpo+=17
           _cDC  := Substr(aConteudo[_nLinha,2],_nPosCpo,1)
           _nPosCpo+=1
           If Val(_cCod) <> 0
              dbSelectArea("TRB1")
              RecLock("TRB1",.T.)
              TRB1->CODCONTAB := _cCod
              TRB1->NROLANCTO := _cNro
              TRB1->VALORLANC := _nVlr
              TRB1->DEBOUCRED := _cDC 
              MsUnlock()
           Endif
       Next
    ElseIf aConteudo[_nLinha,1] == "FA301"
       _nPosCpo := 6
       For _nOcorrencia := 1 To 5
           _cCod  := Substr(aConteudo[_nLinha,2],_nPosCpo,4)
           _nPosCpo+=4
           _cDesc := Substr(aConteudo[_nLinha,2],_nPosCpo,30)
           _nPosCpo+=30
           If Val(_cCod) <> 0
              dbSelectArea("TRB2")
              RecLock("TRB2",.T.)
              TRB2->CODCONTAB := _cCod
              TRB2->DESCRICAO := _cDesc
              MsUnlock()
           Endif
       Next    
    Endif
Next

dbSelectArea("TRB1")
dbGoTop()
ProcRegua(RecCount())
While ! Eof()
   IncProc(STR0012+" "+TRB1->CODCONTAB)   //"Gravando descricao do Movimento contabil "
   _cCod := TRB1->CODCONTAB
   dbSelectArea("TRB2")
   If dbSeek(_cCod)
      RecLock("TRB1",.F.)
      TRB1->DESCRICAO := TRB2->DESCRICAO
      MsUnlock()
   Endif
   dbSelectArea("TRB1")
   dbSkip()
Enddo

Return
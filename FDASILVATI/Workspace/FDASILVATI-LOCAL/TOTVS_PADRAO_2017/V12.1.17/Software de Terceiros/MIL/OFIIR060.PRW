#INCLUDE "ofiir060.ch"      		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OFIIR060 º Autor ³ Rogerio Vaz Melonioº Data ³  25/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emissao de Relatorio EDI - Lancamentos em Conta Corrente   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo de Oficina                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OFIIR060()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cInd
Local cDesc1       := STR0001 //Este programa tem como objetivo imprimir relatorio 
Local cDesc2       := STR0002 //de acordo com os parametros informados pelo usuario.
Local cDesc3       := STR0003 //Relatorio de SG's Erradas
Local cPict        := ""
Local titulo       := STR0004 //Relatorio de SG's Erradas
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "OFIIR060" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { STR0005, 1, STR0006, 1, 2, 1, "", 1} //Zebrado # Administracao
Private nLastKey     := 0
Private cPerg       := nil
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIIR060" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VH6"

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

_aStruc1 := {}
Aadd(_aStruc1,{"OS"      ,"C",05,00})
Aadd(_aStruc1,{"CODERRO" ,"C",03,00})
Aadd(_aStruc1,{"MENSAGEM","C",50,00})
Aadd(_aStruc1,{"REGISTRO","C",01,00})
Aadd(_aStruc1,{"LINHA"   ,"C",02,00})

_cArqTRB1 := CriaTrab(_aStruc1,.T.)
dbUseArea(.T.,,_cArqTRB1,"TRB1",.F.,.F.)

_cIndTRB1 := CriaTrab(NIL,.F.)
_cChave1  := "OS+CODERRO"
IndRegua("TRB1",_cIndTRB1,_cChave1,,,STR0007)  //Selecionando Registros...
dbSetIndex(_cIndTRB1+OrdBagExt())

_aStruc2 := {}
Aadd(_aStruc2,{"CODERRO" ,"C",03,00})
Aadd(_aStruc2,{"MENSAGEM","C",50,00})
_cArqTRB2 := CriaTrab(_aStruc2,.T.)
dbUseArea(.T.,,_cArqTRB2,"TRB2",.F.,.F.)

_cIndTRB2 := CriaTrab(NIL,.F.)
_cChave2  := "CODERRO"
IndRegua("TRB2",_cIndTRB2,_cChave2,,,STR0007)   //Selecionando Registros...
dbSetIndex(_cIndTRB2+OrdBagExt())

Processa( {|| OFIIR0602() } )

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

RptStatus({|| OFIIR0601(Cabec1,Cabec2,Titulo,nLin) },Titulo)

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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OFIIR0601º Autor ³ AP6 IDE            º Data ³  25/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina de impressao do Relatorio de EDI.                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIIR0601(Cabec1,Cabec2,Titulo,nLin)

Cabec1 := STR0011 //Nr. O.S.   Cd. Reg.   Erro   Descricao
/*/
Nr. O.S.   Cd. Reg.   Erro   Descricao                        
99999         X       999    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
/*/

dbSelectArea("TRB1")
dbGoTop()
SetRegua(RecCount())

While ! Eof()

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9
   Endif

   If lAbortPrint
      @nLin,00 PSAY STR0008   //*** CANCELADO PELO OPERADOR ***
      Exit
   Endif
   
   _cOS := TRB1->OS
   @ nLin,000 PSAY TRB1->OS

   While ! Eof() .And. TRB1->OS == _cOS
      @ nLin,014 PSAY TRB1->REGISTRO
      @ nLin,022 PSAY TRB1->CODERRO
      @ nLin,029 PSAY TRB1->MENSAGEM
      nLin++
      IncRegua()
      dbSkip()
   Enddo   

   @ nLin,000 PSAY Repl("-",limite)

   IncRegua()
   nLin++
   
Enddo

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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OFIIR0602º Autor ³ AP6 IDE            º Data ³  25/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina para gravar registros lidos  do arquivo de EDI.     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIIR0602()
Local _nOcorrencia := 0
Local _nLinha	   := 0

ProcRegua(Len(aConteudo))
dbSelectArea("TRB1")

For _nLinha := 1 To Len(aConteudo)
    IncProc(STR0009+" "+aConteudo[_nLinha,1]+StrZero(_nLinha,6)+"/"+StrZero(Len(aConteudo),6)) //Segmento
    If alltrim(aConteudo[_nLinha,1]) == "FG1"
       _cOS     := Substr(aConteudo[_nLinha,2],016,005)
       _nPosCpo := 21
       For _nOcorrencia := 1 To 20
           _cCod := Substr(aConteudo[_nLinha,2],_nPosCpo,3)
           _nPosCpo+=3
           _cReg := Substr(aConteudo[_nLinha,2],_nPosCpo,1)
           _nPosCpo++
           _cLin := Substr(aConteudo[_nLinha,2],_nPosCpo,2)
           _nPosCpo+=2
           If !Empty(_cCod)
              dbSelectArea("TRB1")
              RecLock("TRB1",.T.)
              TRB1->OS       := _cOS
              TRB1->CODERRO  := _cCod
              TRB1->REGISTRO := _cReg
              TRB1->LINHA    := _cLin
              MsUnlock()
           Endif
       Next
    ElseIf alltrim(aConteudo[_nLinha,1]) == "FG8"
       _nPosCpo := 16
       For _nOcorrencia := 1 To 3
           _cCod  := Substr(aConteudo[_nLinha,2],_nPosCpo,3)
           _nPosCpo+=3
           _cDesc := Substr(aConteudo[_nLinha,2],_nPosCpo,50)
           _nPosCpo+=50
           _nPosCpo++  //  ESTOU IGNORANDO A SITUACAO DO REGISTRO
           If !Empty(_cCod)
              dbSelectArea("TRB2")
              RecLock("TRB2",.T.)
              TRB2->CODERRO  := _cCod
              TRB2->MENSAGEM := _cDesc
              MsUnlock()
           Endif
       Next    
    Endif
Next

dbSelectArea("TRB1")
dbGoTop()
ProcRegua(RecCount())
While ! Eof()
   IncProc(STR0010 +" "+TRB1->CODERRO)  //Gravando descricao da Mensagem
   _cCod := TRB1->CODERRO
   dbSelectArea("TRB2")
   If dbSeek(_cCod)
      RecLock("TRB1",.F.)
      TRB1->MENSAGEM := TRB2->MENSAGEM
      MsUnlock()
   Endif
   dbSelectArea("TRB1")
   dbSkip()
Enddo

Return
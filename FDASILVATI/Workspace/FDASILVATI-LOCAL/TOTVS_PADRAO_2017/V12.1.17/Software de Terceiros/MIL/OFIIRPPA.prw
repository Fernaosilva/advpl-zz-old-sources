/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OFIIR060 º Autor ³ CLAUDIA CABRALº Data ³  12/11/2003   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emissao de Relatorio EDI - RETORNO DO PPA   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo de Oficina                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function OFIIRPPA()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cInd
Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relatorio de Retorno de PPA"
Local cPict        := ""
Local titulo       := "Relatorio de Retorno do PPA"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 80
Private tamanho      := "P"
Private nomeprog     := "OFIIRPPA" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo        := 15
Private aReturn      := { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg       := nil
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIIRPPA" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VH6"

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

_aStruc1 := {}
Aadd(_aStruc1,{"MES"      ,"C",02,00})
Aadd(_aStruc1,{"ANO"      ,"C",02,00})
Aadd(_aStruc1,{"ERRO"    ,"C",02,00})
Aadd(_aStruc1,{"MENSAGEM"    ,"C",70,00})

_cArqTRB1 := CriaTrab(_aStruc1,.T.)
dbUseArea(.T.,,_cArqTRB1,"TRB1",.F.,.F.)

_cIndTRB1 := CriaTrab(NIL,.F.)
_cChave1  := "MES+ANO"
IndRegua("TRB1",_cIndTRB1,_cChave1,,,"Selecionando Registros...")
dbSetIndex(_cIndTRB1+OrdBagExt())

_aStruc2 := {}
Aadd(_aStruc2,{"CODERRO" ,"C",03,00})
Aadd(_aStruc2,{"MENSAGEM","C",50,00})

Processa( {|| OFIIRPPA2() } )

SetDefault(aReturn,cString)

If nLastKey == 27
   dbSelectArea("TRB1")
   dbCloseArea()
   Ferase(_cArqTRB1+".DBF")
   Ferase(_cIndTRB1+OrdBagExt())
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| OFIIRPPA1(Cabec1,Cabec2,Titulo,nLin) },Titulo)

dbSelectArea("TRB1")
dbCloseArea()
Ferase(_cArqTRB1+".DBF")
Ferase(_cIndTRB1+OrdBagExt())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ OFIIRPPA1º Autor ³ AP6 IDE            º Data ³  25/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina de impressao do Relatorio de EDI.                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIIRPPA1(Cabec1,Cabec2,Titulo,nLin)

Cabec1 := "Mes Ano Erro Descricao"
/*/
Mes Ano Erro Descricao                        
99      99    99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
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
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif
   _cOS := TRB1->(Mes + Ano)
   @ nLin,000 PSAY TRB1->Mes
  	@ nLin,005 PSAY TRB1->Ano
   While ! Eof() .And. TRB1->(Mes+ANO) == _cOS
      @ nLin,010 PSAY TRB1->ERRO
      @ nLin,013 PSAY TRB1->MENSAGEM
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
±±ºFun‡„o    ³ OFIIRPPA2º Autor ³ AP6 IDE            º Data ³  25/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina para gravar registros lidos  do arquivo de EDI.     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIIRPPA2()

Local _nOcorrencia := 0, _nLinha := 0

ProcRegua(Len(aConteudo))
dbSelectArea("TRB1")
For _nLinha := 1 To Len(aConteudo)
    IncProc("Segmento "+aConteudo[_nLinha,1])
    If alltrim(aConteudo[_nLinha,1]) == "F22"
       _cMEs     := Substr(aConteudo[_nLinha,2],008,002)
       _cAno      := Substr(aConteudo[_nLinha,2],010,002)
       _nPosCpo := 12
       For _nOcorrencia := 1 To 10
	         _cCod := Substr(aConteudo[_nLinha,2],_nPosCpo,2)
           _nPosCpo+=2
           If !Empty(_cCod)
	           dbSelectArea("TRB1")
   	        RecLock("TRB1",.T.)
	           TRB1->mes      := _cMes
	           TRB1->Ano      := _cAno
	           TRB1->Erro      := _cCod  
	           MsUnlock()
           Endif
       Next
    Endif
Next

dbSelectArea("TRB1")  
aErros :={}
Aadd(aErros,{"01","PPA PROCESSADO CORRETAMENTE!"})
Aadd(aErros,{"02","PPA SERA PROCESSADO NO PROXIMO MES ( RECEBIDO APOS O DIA 24)"})
Aadd(aErros,{"03","PPA JA EXISTENTE - FOI ENVIADO ANTERIORMENTE"})
Aadd(aErros,{"04","PPA PROCESSADO CORRETAMENTE!"})
Aadd(aErros,{"05","VALOR LIQUIDO DE TOTAL DE PECAS/ACESSORIOS INVALIDO"})
Aadd(aErros,{"06","VALOR CUSTO DE  TOTAL DE PECAS/ACESSORIOS INVALIDO"})
Aadd(aErros,{"07","TOTAL REDE E TERCEIROS INVALIDO"})
Aadd(aErros,{"08","TOTAL GERAL INVALIDO"})
Aadd(aErros,{"09","ARQUIVO INVALIDO - NAO CONSISTIDO"})
dbGoTop()
ProcRegua(RecCount())
While ! Eof()
   IncProc("Gravando descricao da Mensagem  "+TRB1->ERRO)
   _cCod := TRB1->erro
   nErro := ascan(aErros, {|x| x[1] == _cCod})
   If nErro  > 0
      RecLock("TRB1",.F.)
      TRB1->MENSAGEM := aErros[nErro,2]
      MsUnlock()
   Endif
   dbSelectArea("TRB1")
   dbSkip()
Enddo

Return
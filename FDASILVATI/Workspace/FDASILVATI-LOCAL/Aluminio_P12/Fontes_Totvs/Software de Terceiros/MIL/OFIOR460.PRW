#INCLUDE "rwmake.ch"
#INCLUDE "OFIOR460.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OFIOR460 º Autor ³ Rogerio Vaz Melonioº Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Acompanhamento de Vendas por Recepcionista    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Modulo de Oficina                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOR460()
Local cInd
Local cDesc1       := STR0001 //Este programa tem como objetivo imprimir relatorio
Local cDesc2       := STR0002 //de acordo com os parametros informados pelo usuario.
Local cDesc3       := STR0003 //Acompanhamento das Vendas por Recepcionista
Local cPict        := ""
Local titulo       := STR0003 //Acompanhamento das Vendas por Recepcionista"
Local nLin         := 80
Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite           := 132
Private tamanho          := "M"
Private nomeprog         := "OFIOR460" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 15
Private aReturn          := { STR0004, 1, STR0005, 1, 2, 1, "", 1}//Zebrado # Administracao
Private nLastKey        := 0
Private cPerg       := "OFR460"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "OFIOR460" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString    := "VO1"

//ValidPerg(cPerg)
pergunte(cPerg,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Parametros usados na rotina                   ³
//³ mv_par01         Da Dat                       ³
//³ mv_par02         Ate a Data                   ³
//³ mv_par03         Resumo por Recepcionista/O.S.³
//³ mv_par04         Do Recepcionista             ³
//³ mv_par05         Ate o Recepcionista          ³
//³ mv_par06         Do tipo de OS                ³
//³ mv_par07         Ate o tipo de OS             ³
//³ mv_par08         Da Filial                    ³
//³ mv_par09         Ate a Filial                 ³
//³ mv_par10         Tipos de Tempo               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

dbSelectArea("VO2")
dbSetOrder(1)      // ORDEM POR VO2_FILIAL+VO2_NUMOSV
dbSelectArea("VO3")
dbSetOrder(1)      // ORDEM POR VO3_FILIAL+VO3_NOSNUM
dbSelectArea("VO4")
dbSetOrder(8)      // ORDEM POR VO4_FILIAL+VO4_NOSNUM+VO4_SEQUEN
dbSelectArea("SD2")
dbSetOrder(3)      // ORDEM POR D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM

cIndVO1 := CriaTrab(NIL,.F.)
cFilVO1 := "Dtos(VO1->VO1_DATABE) >= Dtos(mv_par01) .And. Dtos(VO1->VO1_DATABE) <= Dtos(mv_par02)"
cFilVO1 += ".And. VO1->VO1_FUNABE >= mv_par04 .And. VO1->VO1_FUNABE <= mv_par05"
cFilVO1 += ".And. VO1->VO1_FILIAL >= mv_par08 .And. VO1->VO1_FILIAL <= mv_par09"
cFilVO1 += ".And. VO1->VO1_STATUS $ 'A/D/F'"
cKeyVO1 := "VO1_FILIAL+VO1_FUNABE"

dbSelectArea("VO1")
IndRegua(cString,cIndVO1,cKeyVO1,,cFilVO1,STR0006) //Selecionando Registros...
nIndVO1 := RetIndex("VO1")
#IFNDEF TOP
   DbSetIndex(cIndVO1+OrdBagExt())
#ENDIF
DbSetOrder(nIndVO1+1)

If mv_par03 == 1                    
   titulo := STR0007 +" "+ DTOC(mv_par01)+" "+ STR0008 +" "+DTOC(mv_par02) //Acompanhamento de Vendas - Resumo p/ Recepcionista, periodo de
   Cabec1 :=  Space(26)       +        STR0009 //------------- T o t a l  d o  D i a ---------------  ----------- T o t a l  A c u m u l a d o ----------  
   Cabec2 := STR0010 //RECEPCIONISTA    ABE/FEC  VALOR MAO DE OBRA   VALOR DE PECAS  TOTAL DE VENDAS  VALOR MAO DE OBRA   VALOR DE PECAS  TOTAL DE VENDAS
   RptStatus({|| OFIOR46001(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Else
   titulo := STR0011 +" "+ DTOC(mv_par01) +" "+ STR0008 +" "+ DTOC(mv_par02) //Acompanhamento de Vendas - Resumo p/ tipo de O.S., periodo de 
   Cabec1 :=  Space(32)         +            STR0012 //"--------------- T o t a l  d o  D i a -----------  ---------- T o t a l  A c u m u l a d o ---------"  
   Cabec2 := STR0013 //"O.S.                   ABE/FEC  VALOR MAO DE OBRA  VALOR DE PECAS TOTAL DE VENDAS  VALOR MAO DE OBRA  VALOR DE PECAS TOTAL DE VENDAS"
   Processa( {|| OFIOR46002(Cabec1,Cabec2,Titulo,nLin) } )
Endif
DbSelectArea("VO1")
RetIndex("VO1")
FErase(cIndVO1+OrdBagExt())
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³OFIOR46001º Autor ³ AP6 IDE            º Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina de impressao do Relatorio de acompanhamento das     º±±
±±º          ³ Vendas por recepcionista, resumo por recepcionista.        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIOR46001(Cabec1,Cabec2,Titulo,nLin)
dbSelectArea("VO1")
dbGoTop()
If Bof() .Or. Eof()
	Aviso(STR0031,STR0032,{STR0033}) //'ARQUIVO VAZIO # Nao ha registros no Arquivo de Ordens de Servico a processar # Ok
  Return
Endif
SetRegua(RecCount())
Private cPicVO3Tot    := PesqPict('VO3', 'VO3_VALPEC', 12)
Private cPicVO4Tot    := PesqPict('VO4', 'VO4_VALVEN', 12)
Private _nAbeSDia  := 0					  // vendas abertas de Servicos pelo Recepcionista no dia
Private _nAbePDia  := 0					  // vendas abertas de Pecas    pelo Recepcionista no dia
Private _nAbeSAcu  := 0					  // vendas abertas de Servicos pelo Recepcionista acumulado
Private _nAbePAcu  := 0					  // vendas abertas de Pecas    pelo Recepcionista acumulado
Private _nFecSDia  := 0					  // vendas fechadas de Servicos pelo Recepcionista no dia
Private _nFecPDia  := 0					  // vendas fechadas de Pecas    pelo Recepcionista no dia
Private _nFecSAcu  := 0					  // vendas fechadas de Servicos pelo Recepcionista acumulado
Private _nFecPAcu  := 0					  // vendas fechadas de Pecas    pelo Recepcionista acumulado
Private _nAbeFSDia := 0						// vendas abertas de Servicos pela Filial no dia
Private _nAbeFPDia := 0						// vendas abertas de Pecas    pela Filial no dia
Private _nAbeFSAcu := 0						// vendas abertas de Servicos pela Filial acumulado
Private _nAbeFPAcu := 0						// vendas abertas de Pecas    pela Filial acumulado
Private _nFecFSDia := 0						// vendas fechadas de Servicos pela Filial no dia
Private _nFecFPDia := 0						// vendas fechadas de Pecas    pela Filial no dia
Private _nFecFSAcu := 0						// vendas fechadas de Servicos pela Filial acumulado
Private _nFecFPAcu := 0						// vendas fechadas de Pecas    pela Filial acumulado
Private _nAbeTSDia := 0	  				// vendas abertas de Servicos Total no dia
Private _nAbeTPDia := 0						// vendas abertas de Pecas    Total no dia
Private _nAbeTSAcu := 0						// vendas abertas de Servicos Total acumulado
Private _nAbeTPAcu := 0						// vendas abertas de Pecas    Total acumulado
Private _nFecTSDia := 0						// vendas fechadas de Servicos Total no dia
Private _nFecTPDia := 0						// vendas fechadas de Pecas    Total no dia
Private _nFecTSAcu := 0						// vendas fechadas de Servicos Total acumulado
Private _nFecTPAcu := 0						// vendas fechadas de Pecas    Total acumulado
/*/
          1         2         3         4         5         6         7         8         9        10        11        12        13
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                          ------------ T o t a l  d o  D i a -------------  ---------- T o t a l  A c u m u l a d o ---------
RECEPCIONISTA    ABE/FEC  VALOR MAO DE OBRA   VALOR DE PECAS  TOTAL DE VENDAS  VALOR MAO DE OBRA   VALOR DE PECAS  TOTAL DE VENDAS
XXXXXXXXXXXXXXX    XXX       999,999,999.99  999,999,999.99   999,999,999.99     999,999,999.99  999,999,999.99   999,999,999.99
0                  19        29              45                63                 82               99               116
/*/

While !Eof()
   _cFilial    := VO1->VO1_FILIAL
   _nAbeFSDia  := 0
   _nAbeFPDia  := 0
   _nAbeFSAcu  := 0
   _nAbeFPAcu  := 0
   _nFecFSDia  := 0
   _nFecFPDia  := 0
   _nFecFSAcu  := 0
   _nFecFPAcu  := 0

   While !Eof() .And. VO1->VO1_FILIAL == _cFilial
      _cFunAbe   := VO1->VO1_FUNABE
      _nAbeSDia  := 0
      _nAbePDia  := 0
      _nAbeSAcu  := 0
      _nAbePAcu  := 0
      _nFecSDia  := 0
      _nFecPDia  := 0
      _nFecSAcu  := 0
      _nFecPAcu  := 0

      While !Eof() .And. VO1->VO1_FILIAL == _cFilial .And. VO1->VO1_FUNABE == _cFunAbe
         IncRegua()
         OFIR460CAL()
         dbSkip()
      Enddo

      If lAbortPrint
         @nLin,00 PSAY STR0014 //"*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif

      If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
   
      // Imprime o totais do Recepcionista
      @ nLin,000 PSAY Posicione("VAI",1,xFilial("VAI")+_cFunAbe,"Left(VAI->VAI_NOMTEC,15)")
      @ nLin,019 PSAY "ABE"
      @ nLin,029 PSAY _nAbeSDia  Picture cPicVO4Tot
      @ nLin,045 PSAY _nAbePDia  Picture cPicVO3Tot 
      @ nLin,063 PSAY _nAbeSDia+_nAbePDia Picture cPicVO3Tot
      @ nLin,082 PSAY _nAbeSAcu  Picture cPicVO4Tot
      @ nLin,099 PSAY _nAbePAcu  Picture cPicVO3Tot
      @ nLin,116 PSAY _nAbeSAcu+_nAbePAcu Picture cPicVO3Tot
      nLin++
      @ nLin,019 PSAY STR0015 //"FEC"
      @ nLin,029 PSAY _nFecSDia  Picture cPicVO4Tot
      @ nLin,045 PSAY _nFecPDia  Picture cPicVO3Tot
      @ nLin,063 PSAY _nFecSDia+_nFecPDia Picture cPicVO3Tot
      @ nLin,082 PSAY _nFecSAcu  Picture cPicVO4Tot
      @ nLin,099 PSAY _nFecPAcu  Picture cPicVO3Tot
      @ nLin,116 PSAY _nFecSAcu+_nFecPAcu Picture cPicVO3Tot
      nLin++;nLin++

   Enddo   
   // Imprime o total da Filial
   @ nLin,000 PSAY Repl("-",limite)
   nLin++
   @ nLin,000 PSAY STR0016+" "+ _cFilial  // "Total Filial: 
   @ nLin,019 PSAY "ABE"
   @ nLin,029 PSAY _nAbeFSDia  Picture cPicVO4Tot
   @ nLin,045 PSAY _nAbeFPDia  Picture cPicVO3Tot 
   @ nLin,063 PSAY _nAbeFSDia+_nAbeFPDia Picture cPicVO3Tot
   @ nLin,082 PSAY _nAbeFSAcu  Picture cPicVO4Tot
   @ nLin,099 PSAY _nAbeFPAcu  Picture cPicVO3Tot
   @ nLin,116 PSAY _nAbeFSAcu+_nAbeFPAcu Picture cPicVO3Tot
   nLin++
   @ nLin,019 PSAY STR0015 //"FEC"
   @ nLin,029 PSAY _nFecFSDia Picture cPicVO4Tot
   @ nLin,045 PSAY _nFecFPDia  Picture cPicVO3Tot 
   @ nLin,063 PSAY _nFecFSDia+_nFecFPDia Picture cPicVO3Tot
   @ nLin,082 PSAY _nFecFSAcu  Picture cPicVO4Tot
   @ nLin,099 PSAY _nFecFPAcu  Picture cPicVO3Tot
   @ nLin,116 PSAY _nFecFSAcu+_nFecFPAcu Picture cPicVO3Tot
   nLin++
   @ nLin,000 PSAY Repl("-",limite)
   nLin++;nLin++
   
Enddo
// Imprime o total Geral
@ nLin,000 PSAY Repl("-",limite)
nLin++
@ nLin,000 PSAY STR0017 //"Total Geral: "
@ nLin,019 PSAY "ABE"
@ nLin,029 PSAY _nAbeTSDia  Picture cPicVO4Tot
@ nLin,045 PSAY _nAbeTPDia  Picture cPicVO3Tot 
@ nLin,063 PSAY _nAbeTSDia+_nAbeTPDia Picture cPicVO3Tot
@ nLin,082 PSAY _nAbeTSAcu  Picture cPicVO4Tot
@ nLin,099 PSAY _nAbeTPAcu  Picture cPicVO3Tot
@ nLin,116 PSAY _nAbeTSAcu+_nAbeTPAcu Picture cPicVO3Tot
nLin++
@ nLin,019 PSAY STR0015 //"FEC"
@ nLin,029 PSAY _nFecTSDia  Picture cPicVO4Tot
@ nLin,045 PSAY _nFecTPDia  Picture cPicVO3Tot 
@ nLin,063 PSAY _nFecTSDia+_nFecTPDia Picture cPicVO3Tot
@ nLin,082 PSAY _nFecTSAcu  Picture cPicVO4Tot
@ nLin,099 PSAY _nFecTPAcu  Picture cPicVO3Tot
@ nLin,116 PSAY _nFecTSAcu+_nFecTPAcu Picture cPicVO3Tot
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³OFIOR46002º Autor ³ AP6 IDE            º Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina de totalizacao das vendas, gerando registros com    º±±
±±º          ³ o resumo por tipo de O.S. em arquivo de trabalho           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIOR46002(Cabec1,Cabec2,Titulo,nLin)
dbSelectArea("VO1")
dbGoTop()
If Bof() .Or. Eof()
	Aviso(STR0031,STR0032,{STR0033}) //'ARQUIVO VAZIO','Nao ha registros no Arquivo de Ordens de Servico a processar',{'Ok'
  Return()
Endif
ProcRegua(RecCount())

_aStruc := {}
Aadd(_aStruc,{"FILIAL"  ,"C",02,00})
Aadd(_aStruc,{"TIPO"    ,"C",01,00})
Aadd(_aStruc,{"DESCTIPO","C",20,00})
Aadd(_aStruc,{"ABEPDIA" ,"N",12,02})
Aadd(_aStruc,{"ABEPACU" ,"N",12,02})
Aadd(_aStruc,{"FECPDIA" ,"N",12,02})
Aadd(_aStruc,{"FECPACU" ,"N",12,02})
Aadd(_aStruc,{"ABESDIA" ,"N",12,02})
Aadd(_aStruc,{"ABESACU" ,"N",12,02})
Aadd(_aStruc,{"FECSDIA" ,"N",12,02})
Aadd(_aStruc,{"FECSACU" ,"N",12,02})
_cArqTRB := CriaTrab(_aStruc,.T.)
dbUseArea(.T.,,_cArqTRB,"TRB",.F.,.F.)
_cIndTRB := CriaTrab(NIL,.F.)
_cChave  := "FILIAL+TIPO"
IndRegua("TRB",_cIndTRB,_cChave,,,STR0006) //Selecionando Registros...
dbSetIndex(_cIndTRB+OrdBagExt())

dbSelectArea("VO1")
While !Eof()
   _cNumOS     := VO1->VO1_FILIAL+VO1->VO1_NUMOSV
   IncProc(STR0018+" "+VO1->VO1_NUMOSV) //"Processando O.S. "
   dbSelectArea("VO2")
   dbSeek(_cNumOS)
   While !Eof() .And. VO2->VO2_FILIAL+VO2->VO2_NUMOSV == _cNumOS
      If VO2->VO2_DEVOLU <> "0"
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Se nao houve devolucao, processa requisicao.      ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         _cNosNum := VO2->VO2_FILIAL+VO2->VO2_NOSNUM
         If VO2->VO2_TIPREQ == "P"
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Totaliza valores de pecas utilizadas na OS.       ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("VO3")
            dbSeek(_cNosNum)
            While !Eof() .And. VO3->VO3_FILIAL+VO3->VO3_NOSNUM == _cNosNum
               If !(VO3->VO3_TIPTEM $ mv_par10) .Or. VO3->VO3_TIPTEM < mv_par06 .Or.;
                  VO3->VO3_TIPTEM > mv_par07
                  dbSkip()
                  Loop
               Endif
               _nAbePDia := 0
               _nAbePAcu := 0 
               _nFecPDia := 0
               _nFecPAcu := 0
               If Empty(VO3->VO3_NUMNFI)
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Totaliza valores de pecas em aberto. ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  If VO1->VO1_DATABE == mv_par02
                     _nAbePDia  := Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
                  Endif
                     _nAbePAcu  := Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
               Else
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Totaliza valores de pecas fechado.   ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  _cChaveSD2 := Trim(VO3->VO3_FILIAL+VO3->VO3_NUMNFI+VO3->VO3_SERNFI+VO3->VO3_FATPAR+VO3->VO3_LOJA+VO3->VO3_CODITE)
                  dbSelectArea("SD2")
                  If dbSeek(_cChaveSD2)
                     If VO1->VO1_DATABE == mv_par02
                        _nFecPDia  := SD2->D2_TOTAL
                     Endif
                     _nFecPAcu  := SD2->D2_TOTAL
                  Endif
               Endif   
               dbSelectArea("TRB")
               If dbSeek(VO3->VO3_FILIAL+VO3->VO3_TIPTEM)
                  RecLock("TRB",.F.)
               Else
                  RecLock("TRB",.T.)
                  TRB->FILIAL   := VO3->VO3_FILIAL
                  TRB->TIPO     := VO3->VO3_TIPTEM
                  TRB->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+VO3->VO3_TIPTEM,"VOI->VOI_DESTTE")
               Endif
               TRB->ABEPDIA += _nAbePDia
               TRB->ABEPACU += _nAbePAcu
               TRB->FECPDIA += _nFecPDia
               TRB->FECPACU += _nFecPAcu
               MsUnlock()
               dbSelectArea("VO3")
               dbSkip()
            Enddo
         ElseIf VO2->VO2_TIPREQ == "S"
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Totaliza valores de mao de obra utilizada na OS.  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            dbSelectArea("VO4")      
            dbSeek(_cNosNum)
            While !Eof() .And. VO4->VO4_FILIAL+VO4->VO4_NOSNUM == _cNosNum
               If !(VO4->VO4_TIPTEM $ mv_par10) .Or. VO4->VO4_TIPTEM < mv_par06 .Or.;
                  VO4->VO4_TIPTEM > mv_par07
                  dbSkip()
                  Loop
               Endif
               _nAbeSDia := 0
               _nAbeSAcu := 0 
               _nFecSDia := 0
               _nFecSAcu := 0
               If Empty(VO4->VO4_NUMNFI)
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Totaliza valores de mao de obra em aberto.        ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  _cTemCob := Str(VO4->VO4_TEMCOB,5,0)
                  _nHorCob := Val(Left(_cTemCob,3))
                  _nMinCob := Round(Val(Right(_cTemCob,2))/60,2)
                  _nTemCob := _nHorCob + _nMinCob
                  If VO1->VO1_DATABE == mv_par02
                     _nAbeSDia  := Round(_nTemCob * VO4->VO4_VALHOR,2)
                  Endif
                  _nAbeSAcu     := Round(_nTemCob * VO4->VO4_VALHOR,2)
               Else
                  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
                  //³ Totaliza valores de mao de obra fechadas.         ³
                  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
                  _cCodIte := Posicione("VOK",1,xFilial("VOK")+VO4->VO4_CODSER,"VOK->VOK_CODITE")
                  _cChaveSD2 := Trim(VO4->VO4_FILIAL+VO4->VO4_NUMNFI+VO4->VO4_SERNFI+VO4->VO4_FATPAR+VO4->VO4_LOJA+_cCodIte)
                  dbSelectArea("SD2")
                  If dbSeek(_cChaveSD2)
                     If VO1->VO1_DATABE == mv_par02
                        _nFecSDia  := SD2->D2_TOTAL
                     Endif
                     _nFecSAcu  := SD2->D2_TOTAL
                  Endif
               Endif
               dbSelectArea("TRB")
               If dbSeek(VO4->VO4_FILIAL+VO4->VO4_TIPTEM)
                  RecLock("TRB",.F.)
               Else
                  RecLock("TRB",.T.)
                  TRB->FILIAL   := VO4->VO4_FILIAL
                  TRB->TIPO     := VO4->VO4_TIPTEM
                  TRB->DESCTIPO := Posicione("VOI",1,xFilial("VOI")+VO4->VO4_TIPTEM,"VOI->VOI_DESTTE")
               Endif
               TRB->ABESDIA += _nAbeSDia
               TRB->ABESACU += _nAbeSAcu
               TRB->FECSDIA += _nFecSDia
               TRB->FECSACU += _nFecSAcu
               MsUnlock()
               dbSelectArea("VO4")
               dbSkip()
            Enddo
         Endif
      Endif
      dbSelectArea("VO2")
      dbSkip()
   Enddo
   dbSelectArea("VO1")
   dbSkip()
Enddo
dbSelectArea("TRB")
dbGoTop()
If Bof() .Or. Eof()
   Aviso(STR0031,STR0034,{STR0033})  //'ARQUIVO VAZIO','Nao foram totalizados registros por tipo de OS',{'Ok'
   dbCloseArea()
   Ferase(_cArqTRB+".DBF")
   Ferase(_cIndTRB+OrdBagExt())
   Return
Endif
RptStatus({|| OFIOR46003(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³OFIOR46003º Autor ³ AP6 IDE            º Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Rotina de impressao do Relatorio de acompanhamento das     º±±
±±º          ³ Vendas por recepcionista, resumo por tipo de O.S.          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIOR46003(Cabec1,Cabec2,Titulo,nLin)
Private cPicVO3Tot    := PesqPict('VO3', 'VO3_VALPEC', 12)
Private cPicVO4Tot    := PesqPict('VO4', 'VO4_VALVEN', 12)
_nAbeTSDia  := 0
_nAbeTPDia  := 0
_nAbeTSAcu  := 0
_nAbeTPAcu  := 0
_nFecTSDia  := 0
_nFecTPDia  := 0
_nFecTSAcu  := 0
_nFecTPAcu  := 0
/*/
          1         2         3         4         5         6         7         8         9        10        11        12        13
012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
                       ----------------- T o t a l  d o  D i a ------------------  ---------- T o t a l  A c u m u l a d o ---------
O.S.                   ABE/FEC  VALOR MAO DE OBRA  VALOR DE PECAS TOTAL DE VENDAS  VALOR MAO DE OBRA  VALOR DE PECAS TOTAL DE VENDAS
X-XXXXXXXXXXXXXXXXXXXX   XXX       999,999,999.99  999,999,999.99  999,999,999.99     999,999,999.99  999,999,999.99  999,999,999.99
0                        25        35              51               68                 87              103              120
/*/

dbSelectArea("TRB")
SetRegua(RecCount())

While !Eof() 
   _cFilial    := TRB->FILIAL
   _nAbeFSDia  := 0
   _nAbeFPDia  := 0
   _nAbeFSAcu  := 0
   _nAbeFPAcu  := 0
   _nFecFSDia  := 0
   _nFecFPDia  := 0
   _nFecFSAcu  := 0
   _nFecFPAcu  := 0
   While !Eof() .And. TRB->FILIAL == _cFilial
      IncRegua()

      If lAbortPrint
         @nLin,00 PSAY STR0014 //"*** CANCELADO PELO OPERADOR ***"
         Exit
      Endif

      If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
         Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
         nLin := 9
      Endif
   
      @ nLin,000 PSAY TRB->TIPO+"-"
      @ nLin,002 PSAY TRB->DESCTIPO
      @ nLin,025 PSAY "ABE"
      @ nLin,035 PSAY TRB->ABESDIA  Picture cPicVO4Tot
      @ nLin,051 PSAY TRB->ABEPDIA  Picture cPicVO3Tot 
      @ nLin,068 PSAY TRB->ABESDia+TRB->ABEPDIA Picture cPicVO3Tot
      @ nLin,087 PSAY TRB->ABESACU  Picture cPicVO4Tot
      @ nLin,103 PSAY TRB->ABEPACU  Picture cPicVO3Tot
      @ nLin,120 PSAY TRB->ABESACU+TRB->ABEPACU Picture cPicVO3Tot                              
      nLin++
      @ nLin,025 PSAY STR0015 //"FEC"
      @ nLin,035 PSAY FECSDIA  Picture cPicVO4Tot
      @ nLin,051 PSAY FECPDIA  Picture cPicVO3Tot
      @ nLin,068 PSAY FECSDIA+FECPDIA Picture cPicVO3Tot
      @ nLin,087 PSAY FECSACU  Picture cPicVO4Tot
      @ nLin,103 PSAY FECPACU  Picture cPicVO3Tot
      @ nLin,120 PSAY FECSACU+FECPACU Picture cPicVO3Tot
      nLin++;nLin++

      _nAbeFSDia  += TRB->ABESDIA
      _nAbeFPDia  += TRB->ABEPDIA
      _nAbeFSAcu  += TRB->ABESACU
      _nAbeFPAcu  += TRB->ABEPACU
      _nFecFSDia  += TRB->FECSDIA
      _nFecFPDia  += TRB->FECPDIA
      _nFecFSAcu  += TRB->FECSACU
      _nFecFPAcu  += TRB->FECPACU

      _nAbeTSDia  += TRB->ABESDIA
      _nAbeTPDia  += TRB->ABEPDIA
      _nAbeTSAcu  += TRB->ABESACU
      _nAbeTPAcu  += TRB->ABEPACU
      _nFecTSDia  += TRB->FECSDIA
      _nFecTPDia  += TRB->FECPDIA
      _nFecTSAcu  += TRB->FECSACU
      _nFecTPAcu  += TRB->FECPACU
      dbSkip()
   Enddo   
   // Imprime o total da Filial
   @ nLin,000 PSAY Repl("-",limite)
   nLin++
   @ nLin,000 PSAY STR0016+" "+ _cFilial  //"Total Filial: "
   @ nLin,025 PSAY "ABE"
   @ nLin,035 PSAY _nAbeFSDia  Picture cPicVO4Tot
   @ nLin,051 PSAY _nAbeFPDia  Picture cPicVO3Tot 
   @ nLin,068 PSAY _nAbeFSDia+_nAbeFPDia Picture cPicVO3Tot
   @ nLin,087 PSAY _nAbeFSAcu  Picture cPicVO4Tot
   @ nLin,103 PSAY _nAbeFPAcu  Picture cPicVO3Tot
   @ nLin,120 PSAY _nAbeFSAcu+_nAbeFPAcu Picture cPicVO3Tot
   nLin++
   @ nLin,025 PSAY STR0015 //"FEC"
   @ nLin,035 PSAY _nFecFSDia  Picture cPicVO4Tot
   @ nLin,051 PSAY _nFecFPDia  Picture cPicVO3Tot
   @ nLin,068 PSAY _nFecFSDia+_nFecFPDia Picture cPicVO3Tot
   @ nLin,087 PSAY _nFecFSAcu  Picture cPicVO4Tot
   @ nLin,103 PSAY _nFecFPAcu  Picture cPicVO3Tot
   @ nLin,120 PSAY _nFecFSAcu+_nFecFPAcu Picture cPicVO3Tot
   nLin++
   @ nLin,000 PSAY Repl("-",limite)
   nLin++;nLin++
Enddo
// Imprime o total Geral
@ nLin,000 PSAY Repl("-",limite)
nLin++
@ nLin,000 PSAY STR0017 //"Total Geral: "
@ nLin,025 PSAY "ABE"
@ nLin,035 PSAY _nAbeTSDia  Picture cPicVO4Tot
@ nLin,051 PSAY _nAbeTPDia  Picture cPicVO3Tot 
@ nLin,068 PSAY _nAbeTSDia+_nAbeTPDia Picture cPicVO3Tot
@ nLin,087 PSAY _nAbeTSAcu  Picture cPicVO4Tot
@ nLin,103 PSAY _nAbeTPAcu  Picture cPicVO3Tot
@ nLin,120 PSAY _nAbeTSAcu+_nAbeTPAcu Picture cPicVO3Tot
nLin++
@ nLin,025 PSAY STR0015 //"FEC"
@ nLin,035 PSAY _nFecTSDia  Picture cPicVO4Tot
@ nLin,051 PSAY _nFecTPDia  Picture cPicVO3Tot
@ nLin,068 PSAY _nFecTSDia+_nFecTPDia Picture cPicVO3Tot
@ nLin,087 PSAY _nFecTSAcu  Picture cPicVO4Tot
@ nLin,103 PSAY _nFecTPAcu  Picture cPicVO3Tot
@ nLin,120 PSAY _nFecTSAcu+_nFecTPAcu Picture cPicVO3Tot
nLin++
@ nLin,000 PSAY Repl("-",limite)

dbSelectArea("TRB")
dbCloseArea()
Ferase(_cArqTRB+".DBF")
Ferase(_cIndTRB+OrdBagExt())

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
±±ºFun‡„o    ³OFIR460CALº Autor ³ Rogerio Vaz Melonioº Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS.                    º±±
±±º          ³ Calcula os valores de venda das ordens de servico          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIR460CAL
_cNumOS := VO1->VO1_FILIAL+VO1->VO1_NUMOSV
dbSelectArea("VO2")
dbSeek(_cNumOS)
While !Eof() .And. VO2->VO2_FILIAL+VO2->VO2_NUMOSV == _cNumOS
   _cNosNum := Trim(VO2->VO2_FILIAL+VO2->VO2_NOSNUM)
   If VO2->VO2_DEVOLU <> "0"
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Se nao houve devolucao, processa requisicao.      ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      If VO2->VO2_TIPREQ == "P"
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Totaliza valores de pecas utilizadas na OS.       ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         dbSelectArea("VO3")
         dbSeek(_cNosNum)
         While !Eof() .And. VO3->VO3_FILIAL+VO3->VO3_NOSNUM == _cNosNum
            If !(VO3->VO3_TIPTEM $ mv_par10) .Or. VO3->VO3_TIPTEM < mv_par06 .Or.;
               VO3->VO3_TIPTEM > mv_par07
               dbSkip()
               Loop
            Endif
            If Empty(VO3->VO3_NUMNFI)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Totaliza valores de pecas em aberto. ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               If VO1->VO1_DATABE == mv_par02
                  _nAbePDia  += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
                  _nAbeFPDia += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
                  _nAbeTPDia += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
               Endif
               _nAbePAcu  += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
               _nAbeFPAcu += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
               _nAbeTPAcu += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
            Else
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Totaliza valores de pecas fechado.   ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               _cChaveSD2 := Trim(VO3->VO3_FILIAL+VO3->VO3_NUMNFI+VO3->VO3_SERNFI+VO3->VO3_FATPAR+VO3->VO3_LOJA+VO3->VO3_CODITE)
               dbSelectArea("SD2")
               If dbSeek(_cChaveSD2)
                  If VO1->VO1_DATABE == mv_par02
//                   _nFecPDia  += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
//                   _nFecFPDia += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
//                   _nFecTPDia += Round(VO3->VO3_VALPEC*VO3->VO3_QTDREQ,2)
                     _nFecPDia  += SD2->D2_TOTAL
                     _nFecFPDia += SD2->D2_TOTAL
                     _nFecTPDia += SD2->D2_TOTAL
                  Endif
                  _nFecPAcu  += SD2->D2_TOTAL
                  _nFecTPAcu += SD2->D2_TOTAL
                  _nFecFPAcu += SD2->D2_TOTAL
               Endif
               dbSelectArea("VO3")
            Endif
            dbSkip()
         Enddo
      ElseIf VO2->VO2_TIPREQ == "S"
         //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
         //³ Totaliza valores de mao de obra utilizada na OS.  ³
         //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
         dbSelectArea("VO4")      
         dbSeek(_cNosNum)
         While !Eof() .And. VO4->VO4_FILIAL+VO4->VO4_NOSNUM == _cNosNum
            If !(VO4->VO4_TIPTEM $ mv_par10) .Or. VO4->VO4_TIPTEM < mv_par06 .Or.;
               VO4->VO4_TIPTEM > mv_par07
               dbSkip()
               Loop
            Endif
            If Empty(VO4->VO4_NUMNFI)
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Totaliza valores de mao de obra em aberto.        ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               _cTemCob := Str(VO4->VO4_TEMCOB,5,0)
               _nHorCob := Val(Left(_cTemCob,3))
               _nMinCob := Round(Val(Right(_cTemCob,2))/60,2)
               _nTemCob := _nHorCob + _nMinCob
               If VO1->VO1_DATABE == mv_par02
//                  _nAbeSDia  += VO4->VO4_VALVEN
//                  _nAbeFSDia += VO4->VO4_VALVEN
//                  _nAbeTSDia += VO4->VO4_VALVEN
                  _nAbeSDia  += Round(_nTemCob * VO4->VO4_VALHOR,2)
                  _nAbeFSDia += Round(_nTemCob * VO4->VO4_VALHOR,2)
                  _nAbeTSDia += Round(_nTemCob * VO4->VO4_VALHOR,2)
               Endif
               _nAbeSAcu  += Round(_nTemCob * VO4->VO4_VALHOR,2)
               _nAbeFSAcu += Round(_nTemCob * VO4->VO4_VALHOR,2)
               _nAbeTSAcu += Round(_nTemCob * VO4->VO4_VALHOR,2)
            Else
               //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
               //³ Totaliza valores de mao de obra fechadas.         ³
               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
               _cCodIte := Posicione("VOK",1,xFilial("VOK")+VO4->VO4_CODSER,"VOK->VOK_CODITE")
               _cChaveSD2 := Trim(VO4->VO4_FILIAL+VO4->VO4_NUMNFI+VO4->VO4_SERNFI+VO4->VO4_FATPAR+VO4->VO4_LOJA+_cCodIte)
               dbSelectArea("SD2")
               If dbSeek(_cChaveSD2)
                  If VO1->VO1_DATABE == mv_par02
//                   _nFecSDia  += VO4->VO4_VALVEN
//                   _nFecFSDia += VO4->VO4_VALVEN
//                   _nFecTSDia += VO4->VO4_VALVEN
                     _nFecSDia  += SD2->D2_TOTAL
                     _nFecFSDia += SD2->D2_TOTAL
                     _nFecTSDia += SD2->D2_TOTAL
                  Endif
                  _nFecSAcu  += SD2->D2_TOTAL
                  _nFecFSAcu += SD2->D2_TOTAL
                  _nFecTSAcu += SD2->D2_TOTAL
               Endif
               dbSelectArea("VO4")
            Endif
            dbSkip()
         Enddo
      Endif
   Endif
   dbSelectArea("VO2")
   dbSkip()
Enddo

dbSelectArea("VO1")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ValidPergº Autor ³ Rogerio Vaz Melonioº Data ³  11/03/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descricao ³ Acompanhamento de Vendas por Recepcioniosta                ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Static Function ValidPerg()

Local _sAlias := Alias()
Local aRegs := {}
Local i,j    
cPerg := PADR(cPerg,10)

dbSelectArea("SX1")
dbSetOrder(1)
// Grupo/Ordem/Pergunta/Pergunta Espanhol/Pergunta Ingles/Variavel/Tipo/Tamanho/Decimal/Presel/GSC/Valid/Var01/Def01/DefSpa1/DefEng1/Cnt01/Var02/Def02/DefSpa2/DefEng2/Cnt02/Var03/Def03/DefSpa3/DefEng3/Cnt03/Var04/Def04/DefSpa4/DefEng4/Cnt04/Var05/Def05/DefSpa5/DefEng5/Cnt05/F3/GRPSX6
aAdd(aRegs,{cPerg,"01","Da Data            ?","","","mv_ch1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"02","Ate a Data         ?","","","mv_ch2","D",08,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","",""}) 
aAdd(aRegs,{cPerg,"03","Resumo por         ?","","","mv_ch3","N",01,0,0,"C","","mv_par03","Recepcionista","","","","","Tipo de OS","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"04","Do Recepcionista   ?","","","mv_ch4","C",06,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","VAI",""})
aAdd(aRegs,{cPerg,"05","Ate o Recepcionista?","","","mv_ch5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","VAI",""})
aAdd(aRegs,{cPerg,"06","Do Tipo de Tempo   ?","","","mv_ch6","C",01,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","VOI",""})
aAdd(aRegs,{cPerg,"07","Ate o Tipo de Tempo?","","","mv_ch7","C",01,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","VOI",""})
aAdd(aRegs,{cPerg,"08","Da Filial          ?","","","mv_ch8","C",02,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"09","Ate a Filial       ?","","","mv_ch9","C",02,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aRegs,{cPerg,"10","Tipos de Tempo     ?","","","mv_chA","C",15,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","",""})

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

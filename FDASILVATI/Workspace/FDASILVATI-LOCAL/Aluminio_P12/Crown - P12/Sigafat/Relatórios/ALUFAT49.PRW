#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT49  º Autor ³ Luiz Cesar         º Data ³  22/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de Etiquetas Por Nota Fiscal                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar³24092008³Acrescimo de informacoes Data Nasc e arquivo EDI   ³±±
±±³Luiz Cesar³05112008³Diferenciar layout para Resende                    ³±±
±±³Luiz Cesar³17042009³Ajuste de Pergunta prevendo nove digitos           ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFAT49(_cPar1,_cPar2,_cPar3,_cPar4)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1       := "Este programa tem como objetivo imprimir relatorio "
Local cDesc2       := "de acordo com os parametros informados pelo usuario."
Local cDesc3       := "Relatório de Etiquetas por Nota Fiscal "
Local cPict        := ""
Local titulo       := "Relatório de Etiquetas por Nota Fiscal "
Local nLin         := 80
Local Cabec1       := "SERIE NOTA   PRODUTO         DESCRICAO                       ETIQUETA         QUANTIDADE"
Local Cabec2       := ""                   
Local imprime      := .T.
Local aOrd := {}
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private CbTxt      := ""
Private limite     := 132
Private tamanho    := "G"
Private nomeprog   := "ALUFAT49" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0

// Luiz Cesar - 17/04/2009 - Mudado o nome da pergunta para a criação do campo de nota com 9 digitos
Private cPerg      := "ALUFAT49PG"
Private cbtxt      := Space(10)
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ALUFAT49" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "CB0"

   // Luiz Cesar - 05/11/2008 - Diferenciacao de lay-out entre PAB e CB0
Private _lResende := .F.

dbSelectArea("CB0")
dbSetOrder(1)

VerPerg()
pergunte(cPerg,.F.)

Private _apos        := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)
      
if _cPar1<>nil
	MV_PAR01:=_cPar1
	MV_PAR02:=_cPar2
	MV_PAR03:=_cPar3
	MV_PAR04:=_cPar4
Endif

_CSERIE := GetMv("CE_SERVARM") // SERIE RESENDE

// Luiz Cesar - Flag Resende - 05/11/2008
if MV_PAR03=_cSERIE .AND. MV_PAR04=_cSERIE
   _lResende := .T.
endif
		   //0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
           //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

if _lResende
   Cabec1 :="Serie Nota      Produto         Descricao                                         Etiqueta    Quantidade     DT Nasc  EDI Venda" 
   //        1     999999999 999999999999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXX 9,999,999.9999 99/99/99 XXXXXXXXXXXX 
   _apos  :={00, 06,        16,            32,                                               82,         94,           109,      118}
   //        1    2          3              4                                                 5           6               7         8
else

		   //0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
           //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
   Cabec1 :="Serie Nota      Produto         Descricao                                          Etiqueta    Quantidade     DT Nasc  OP          Turno TM  Hora  Linha Endereco" 
   //        1     999999999 999999999999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXX 9,999,999.9999 99/99/99 XXXXXXXXXXX XX    XXX XXXXX X     XXXX
   _apos  :={00, 06,        16,            32,                                               82,         94,           109,      118,       130,  136, 140,  146,  152  }
   //        1    2          3              4                                                 5           6               7        8           9     10   11   12    13
endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MONTA ARQUIVO DE TRABALHO ATRAVES DE QUERY                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MQUERYCB0()

dbSelectArea("RCB0")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RCB0->(dbGoTop())

While !RCB0->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif

   // Luiz Cesar - 05/11/2008 - Diferenciacao de lay-out entre PAB e CB0
   IF _lResende
      @nLin,_apos[1]  PSAY RCB0->PAB_A_SERF
      @nLin,_apos[2]  PSAY RCB0->PAB_A_NFFT
      @nLin,_apos[3]  PSAY RCB0->PAB_A_PROD
      @nLin,_apos[4]  PSAY RCB0->B1_DESC
      @nLin,_apos[5]  PSAY RCB0->PAB_A_ETIQ
      @nLin,_apos[6]  PSAY RCB0->PAB_A_QTD  PICTURE "@E 999,999.9999"
// Luiz Cesar - 24/09/2008 - Acrescimo de informacoes do CB0 
      @nLin,_apos[7]  PSAY RCB0->CB0_DTNASC
      @nLin,_apos[8]  PSAY RCB0->PAB_A_EDIV
   Else
      @nLin,_apos[1]   PSAY RCB0->CB0_SERIES
      @nLin,_apos[2]   PSAY RCB0->CB0_NFSAI
      @nLin,_apos[3]   PSAY RCB0->CB0_CODPRO
      @nLin,_apos[4]   PSAY SUBSTR(RCB0->B1_DESC,1,49)
      @nLin,_apos[5]   PSAY RCB0->CB0_CODETI
      @nLin,_apos[6]   PSAY RCB0->CB0_QTDE PICTURE "@E 999,999.9999"
      @nLin,_apos[7]   PSAY RCB0->CB0_DTNASC
      @nLin,_apos[8]   PSAY RCB0->CB0_OP
      @nLin,_apos[9]   PSAY RCB0->CB0_CTURNO
      @nLin,_apos[10]  PSAY RCB0->CB0_TM
      @nLin,_apos[11]  PSAY RCB0->CB0_CRWHOR
      @nLin,_apos[12]  PSAY RCB0->CB0_CLINHA
      @nLin,_apos[13]  PSAY RCB0->CB0_LOCALI
   Endif   

   nLin := nLin + 1 // Avanca a linha de impressao

   RCB0->(dbSkip()) // Avanca o ponteiro do registro no arquivo

EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RCB0->(DBCLOSEAREA())

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±ÍÍ±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MQueryCBO ºAutor  ³Luiz Cesar          º Data ³  22/08/08     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do Arquivo CB0 Etiquetas On Site.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MQueryCB0()

Local _cQuery := " "

If SELECT("RCB0") <> 0
	RCB0->(dbCloseArea())
EndIf

// Luiz Cesar - 24/09/2008 - Acrescimo de informacoes do CB0 na query 
// Luiz Cesar - 05/11/2008 - Acrescimo de informacoes do CB0 na query 

if _lResende
   _cQuery := " SELECT PAB_A_SERF,PAB_A_NFFT,PAB_A_PROD,B1_DESC,PAB_A_ETIQ,PAB_A_QTD,CB0_DTNASC,PAB_A_EDIV"
   _cQuery += "   FROM "   +RETSQLNAME('PAB')+" PAB, "+RETSQLNAME('SB1')+" SB1, "+RETSQLNAME('CB0')+" CB0 " 
   _cQuery += " WHERE PAB_FILIAL='"+xFilial("PAB")+"'"
   _cQuery += "   AND PAB_A_NFFT BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'" 
   _cQuery += "   AND PAB_A_SERF BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'" 
   _cQuery += "   AND PAB.D_E_L_E_T_<>'*' "
   _cQuery += "   AND PAB_FILIAL=B1_FILIAL "
   _cQuery += "   AND PAB_A_PROD=B1_COD "
   _cQuery += "   AND SB1.D_E_L_E_T_<>'*' "                                                    
   _cQuery += "   AND CB0_FILIAL=PAB_FILIAL "   
   _cQuery += "   AND CB0_CODETI=PAB_A_ETIQ "
   _cQuery += " ORDER BY PAB_FILIAL,PAB_A_SERF,PAB_A_NFFT,PAB_A_PROD "
else   
   _cQuery := " SELECT CB0_SERIES,CB0_NFSAI,CB0_CODPRO,B1_DESC,CB0_CODETI,CB0_QTDE,CB0_DTNASC,"
   _cQuery += "        CB0_LOCALI,CB0_OP,CB0_CLINHA,CB0_CTURNO,CB0_TM,CB0_CRWHOR"
   _cQuery += "   FROM "   +RETSQLNAME('CB0')+" CB0, "+RETSQLNAME('SB1')+" SB1 "
   _cQuery += " WHERE CB0_FILIAL='"+xFilial("CB0")+"'"
   _cQuery += "   AND CB0_NFSAI BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'" 
   _cQuery += "   AND CB0_SERIES BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'" 
   _cQuery += "   AND CB0.D_E_L_E_T_<>'*' "
   _cQuery += "   AND CB0_FILIAL=B1_FILIAL "
   _cQuery += "   AND CB0_CODPRO=B1_COD "
   _cQuery += "   AND SB1.D_E_L_E_T_<>'*' "                                                    
   _cQuery += " ORDER BY CB0_FILIAL,CB0_SERIES,CB0_NFSAI,CB0_CODPRO "
endif   

memowrite("ALUFAT49.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "RCB0", .F.)                  

if _lResende
   TcSetField("RCB0", "PAB_A_QTD", "N", 12, 4)
else   
   TcSetField("RCB0", "CB0_QTDE" , "N", 12, 4)
endif   
TcSetField("RCB0", "CB0_DTNASC", "D", 8, 0)

Return

Static Function VerPerg()

// Luiz Cesar - 17/04/2009 - Mudado o nome da pergunta para a criação do campo de nota com 9 digitos

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSX1(cperg,"01","Nf Venda de       ?","","","mv_ch1","C",09,0,0,"G","",""	,"",,"mv_par01","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Inicial","enviadas para armazenagem"})
PutSX1(cperg,"02","Nf Venda ate      ?","","","mv_ch2","C",09,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{"Nota Fiscal de Origem Final","enviadas para armazenagem"})
PutSX1(cperg,"03","Serie Venda de    ?","","","mv_ch3","C",03,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"Serie da Nota Fiscal de Origem Inicial","enviadas para armazenagem"})
PutSX1(cperg,"04","Serie Venda ate   ?","","","mv_ch4","C",03,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"Serie da Nota Fiscal de Origem Final","enviadas para armazenagem"})

Return
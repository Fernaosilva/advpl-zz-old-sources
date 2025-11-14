#INCLUDE "MNTP010.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNTP010   ³ Autor ³ Elisangela Costa      ³ Data ³ 02/03/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 1: Tempo Medio entre   ³±±
±±³          ³Falhas(MTBF) e Tempo Medio para Reparo (MTTR/TMPR)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MNTP010()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array = {{cText1,cValor,nColorValor,bClick},...}              ³±±
±±³          ³cTexto1     = Texto da Coluna                       		    ³±±
±±³          ³cValor      = Valor a ser exibido (string)          		    ³±±
±±³          ³nColorValor = Cor do valor no formato RGB (opcional)          ³±±
±±³          ³bClick      = Funcao executada no click do valor (opcional)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTP010() 

Local vVETP010IND := {}
Local aArea       := GetArea()
Local aAreaSTJ    := STJ->(GetArea())
Local aAreaSTS    := STS->(GetArea())
Local aAreaST9    := ST9->(GetArea())
Local cMensagem1  := " ", cMensagem2 := " "
Local aRetPanel   := {} 
Private aVETINR   := {}

dbSelectArea("SX1")
dbSetOrder(01)
If !dbSeek("MNTP010   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "De Familia de Bem  ?"       
   SX1->X1_PERSPA  := "¿De Familia de Bien?"  
   SX1->X1_PERENG  := "From Asset Family  ?"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(Empty(mv_par01),.t.,ExistCpo('ST6',mv_par01))"
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_F3      := "ST6" 
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Ate Familia de Bem ?"  
   SX1->X1_PERSPA  := "¿A Familia de Bien ?"  
   SX1->X1_PERENG  := "To Asset Family ?"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('ST6',mv_par01,mv_par02,6),.t.,.f.)"
   SX1->X1_VAR01   := "mv_par02"
   SX1->X1_CNT01   := "ZZZZZZ"
   SX1->X1_F3      := "ST6"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"03")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "03"
   SX1->X1_PERGUNT := "De Bem ?"
   SX1->X1_PERSPA  := "¿De Bien ?"
   SX1->X1_PERENG  := "From Asset?"
   SX1->X1_VARIAVL := "mv_ch3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 16
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(Empty(mv_par03),.t.,ExistCpo('ST9',mv_par03))"
   SX1->X1_VAR01   := "mv_par03"
   SX1->X1_F3      := "ST9"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"04")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "04"
   SX1->X1_PERGUNT :=  "Ate Bem ?"
   SX1->X1_PERSPA  := "¿A Bien ?"
   SX1->X1_PERENG  := "To Asset?"
   SX1->X1_VARIAVL := "mv_ch4"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 16
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('ST9',mv_par03,mv_par04,16),.t.,.f.)"
   SX1->X1_VAR01   := "mv_par04"
   SX1->X1_CNT01   := "ZZZZZZZZZZZZZZZZ"
   SX1->X1_F3      := "ST9"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf      
If !dbSeek("MNTP010   "+"05")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "05"
   SX1->X1_PERGUNT := "De Centro de Custo ?"
   SX1->X1_PERSPA  := "¿De Centro de Costo ?"
   SX1->X1_PERENG  := "From Cost Center ?"
   SX1->X1_VARIAVL := "mv_ch5"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := Len(STJ->TJ_CCUSTO)
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(Empty(mv_par05),.t.,ExistCpo('SI3',mv_par05))"
   SX1->X1_VAR01   := "mv_par05"
   SX1->X1_F3      := "CTT"
   SX1->X1_GRPSXG  := "004"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"06")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "06"
   SX1->X1_PERGUNT := "Ate Centro de Custo ?"
   SX1->X1_PERSPA  := "¿A Centro de Costo ?"
   SX1->X1_PERENG  := "To Cost Center ?"
   SX1->X1_VARIAVL := "mv_ch6"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := Len(STJ->TJ_CCUSTO)
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('SI3',mv_par05,mv_par06,9),.t.,.f.)"
   SX1->X1_VAR01   := "mv_par06"
   SX1->X1_CNT01   := Replicate("Z",Len(STJ->TJ_CCUSTO))
   SX1->X1_F3      := "CTT"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"07")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "07"
   SX1->X1_PERGUNT := "De Centro de Trabalho ?"
   SX1->X1_PERSPA  := "¿De Centro de Trabajo ?"
   SX1->X1_PERENG  := "From Work Center ?"
   SX1->X1_VARIAVL := "mv_ch7"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(Empty(mv_par07),.t.,ExistCpo('SHB',mv_par07))"
   SX1->X1_VAR01   := "mv_par07"
   SX1->X1_F3      := "SHB"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"08")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "08"
   SX1->X1_PERGUNT := "Ate Centro de Trabalho ?"
   SX1->X1_PERSPA  := "¿A Centro de Trabajo ?"
   SX1->X1_PERENG  := "To Work Center ?"
   SX1->X1_VARIAVL := "mv_ch8"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 6
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "If(atecodigo('SHB',mv_par07,mv_par08,6),.t.,.f.)"
   SX1->X1_VAR01   := "mv_par08"
   SX1->X1_CNT01   := "ZZZZZZ"
   SX1->X1_F3      := "SHB"
   SX1->X1_PYME    := "N"
   SX1->(MsUnLock())
EndIf
If !dbSeek("MNTP010   "+"09")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "09"
   SX1->X1_PERGUNT := "De Data ?"
   SX1->X1_PERSPA  := "¿De Fecha ?"
   SX1->X1_PERENG  := "¿A Fecha ?"
   SX1->X1_VARIAVL := "mv_ch9"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "naovazio()"
   SX1->X1_VAR01   := "mv_par09"
   SX1->X1_PYME    := "N"
   MsUnLock("SX1")
EndIf
If !DbSeek("MNTP010   "+"10")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MNTP010"
   SX1->X1_ORDEM   := "10"
   SX1->X1_PERGUNT := "Ate Data ?" 
   SX1->X1_PERSPA  := "From Date?"
   SX1->X1_PERENG  := "To Date?"
   SX1->X1_VARIAVL := "mv_cha"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "(mv_par10 >= mv_par09)"
   SX1->X1_VAR01   := "mv_par10"
   SX1->X1_PYME    := "N"
   MsUnLock("SX1")
EndIf   
Pergunte("MNTP010",.F.)

aDBFP010 := {{"CUSTO"   ,"C",20,0},;
             {"CENTRAB" ,"C",06,0},;
             {"FAMILIA" ,"C",06,0},;
             {"CODBEM"  ,"C",16,0},;
             {"DATAINI" ,"D",08,0},;
             {"HORAINI" ,"C",08,0},;
             {"DATAFIM" ,"D",08,0},;
             {"HORAFIM" ,"C",08,0}}

vINDP010  := {"CODBEM+DTOS(DATAINI)"}
cARQTP010 := NGCRIATRB(aDBFP010,vINDP010,"TRB") 

Processa({|lEND| MNTP10STJ()},STR0011) //"Processando Arquivo...Normal"
Processa({|lEND| MNTP10STS()},STR0012) //"Processando Arquivo...Histórico"

vVETP010IND := MNTP10IND() //Retorna o calculo do indicador MTBF e MTTR/TMPR

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta mensagens apresentadas ao clicar nas medias                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMensagem1 := STR0013 + chr(13)+chr(10) //"Calculo (MTBF-Tempo Médio entre Falhas)"
cMensagem1 += chr(13) + chr(10)
cMensagem1 += STR0014+Alltrim(Str(vVETP010IND[3]))+ chr(13)+chr(10) //"Total em dias entre falhas: "
cMensagem1 += STR0015+Alltrim(Str(vVETP010IND[4]))+ chr(13)+chr(10) //"Total de reformas: "
cMensagem1 += STR0016+ Alltrim(Transform(vVETP010IND[1],"@E 99999.99")) + chr(13)+chr(10) //"MTBF: "
cMensagem1 += STR0017 //"Formula: Total em dias entre falhas / Total de reformas      

cMensagem2 := STR0019 + chr(13)+chr(10) //"Calculo (MTTR/TMPR-Tempo Médio para Reparo)" 
cMensagem2 += chr(13) + chr(10)
cMensagem2 += STR0020 + NTOH(vVETP010IND[5])+ chr(13)+chr(10) //"Total de horas p/ reparo: "
cMensagem2 += STR0015 + Alltrim(Str(vVETP010IND[4]))+ chr(13)+chr(10) //"Total de reformas: "
cMensagem2 += STR0023 + vVETP010IND[2]+ chr(13)+chr(10) //"MTTR/TMPR: "
cMensagem2 += STR0021 //"Formula: Total de horas p/ reparo / Total de reformas    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Aadd(aRetPanel,{STR0022, Transform(vVETP010IND[1],"@E 99999.99"),CLR_BLUE,{ || MsgInfo(cMensagem1)}} ) //"MTBF"
Aadd(aRetPanel,{STR0018, vVETP010IND[2],CLR_BLUE,{ || MsgInfo(cMensagem2)}}) //"MTTR/TMPR"

//Deleta o arquivo temporario fisicamente 
NGDELETRB("TRB",cARQTP010)        

RestArea(aAreaSTJ)
RestArea(aAreaSTS)
RestArea(aAreaST9)
RestArea(aArea) 

Return aRetPanel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTP10STJ ³ Autor ³ Elisangela Costa      ³ Data ³02/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa as o.s. normais                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTP010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTP10STJ()

cCONDSTJ := 'stj->tj_situaca = "L" .And. stj->tj_termino = "S" .And. '
cCONDSTJ := cCONDSTJ + '(stj->tj_codbem >= MV_PAR03 .And. stj->tj_codbem <= MV_PAR04)'
cCONDSTJ := cCONDSTJ + ' .And. (stj->tj_centrab >= MV_PAR07 .And. stj->tj_centrab <= MV_PAR08)'
cCONDSTJ := cCONDSTJ + ' .And. (stj->tj_dtorigi >= MV_PAR09 .And. stj->tj_dtorigi <= MV_PAR10)'
cCONDSTJ := cCONDSTJ + ' .And. stj->tj_tipoos = "B"'

cCONDST9 := 'st9->t9_codfami >= MV_PAR01 .And. st9->t9_codfami <= MV_PAR02'

dbSelectArea("STJ")
dbSetOrder(05)
dbSeek(xFILIAL("STJ")+"000000"+MV_PAR05,.T.)
ProcRegua(LastRec())
While !Eof() .And. STJ->TJ_FILIAL == xFILIAL("STJ") .And.;
   Val(STJ->TJ_PLANO) = 0 .And. STJ->TJ_CCUSTO <= MV_PAR06
   
   Incproc()
   If &(cCONDSTJ)
      dbSelectArea("ST9")
      dbSetOrder(01)
      If dbSeek(xFILIAL("ST9")+STJ->TJ_CODBEM)
         If &(cCONDST9)
            MNTP010TRB(STJ->TJ_CCUSTO,STJ->TJ_CENTRAB,STJ->TJ_CODBEM,;
                       STJ->TJ_DTMRINI,STJ->TJ_HOMRINI,STJ->TJ_DTMRFIM,;
                       STJ->TJ_HOMRFIM)
         EndIf
      EndIf
   EndIf
   dbSelectArea("STJ")
   dbSkip()
End
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTP10STS³ Autor  ³ Elisangela Costa      ³ Data ³02/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Processa as o.s. historico                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTP010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTP10STS()

cCONDSTS := 'sts->ts_situaca = "L" .And. sts->ts_termino = "S" .And. '
cCONDSTS := cCONDSTS + '(sts->ts_codbem >= MV_PAR03 .And. sts->ts_codbem <= MV_PAR04)'
cCONDSTS := cCONDSTS + ' .And. (sts->ts_centrab >= MV_PAR07 .And. sts->ts_centrab <= MV_PAR08)'
cCONDSTS := cCONDSTS + ' .And. (sts->ts_dtorigi >= MV_PAR09 .And. sts->ts_dtorigi <= MV_PAR10)'
cCONDSTS := cCONDSTS + ' .And. sts->ts_tipoos = "B"'     

cCONDST9 := 'st9->t9_codfami >= MV_PAR01 .And. st9->t9_codfami <= MV_PAR02'

dbSelectArea("STS")
dbSetOrder(10)
dbSeek(xFILIAL("STS")+"000000"+MV_PAR05,.T.)
ProcRegua(LastRec())
While !Eof() .And. STS->TS_FILIAL == xFILIAL("STS") .And.;
   Val(STS->TS_PLANO) = 0 .And. STS->TS_CCUSTO <= MV_PAR06
   
   Incproc()
   If &(cCONDSTS)
      dbSelectArea("ST9")
      dbSetOrder(1)
      If dbseek(xFILIAL("ST9")+STS->TS_CODBEM)
         If &(cCONDST9)
            MNTP010TRB(STS->TS_CCUSTO,STS->TS_CENTRAB,STS->TS_CODBEM,;
                       STS->TS_DTMRINI,STS->TS_HOMRINI,STS->TS_DTMRFIM,;
                       STS->TS_HOMRFIM)
         EndIf
      EndIf
   EndIf
   dbSelectArea("STS")
   dbSkip()
End
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTP010TRB³ Autor ³ Elisangela Costa      ³ Data ³02/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava o arquivo temporario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTP010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTP010TRB(cCCUSTO,cCENTRAB,cCODBEM,dDTMRINI,cHOMRINI,;
                           dDTMRFIM,cHOMRFIM)
dbSelectArea("TRB")
TRB->(DbAppend())
TRB->CUSTO   := cCCUSTO
TRB->CENTRAB := cCENTRAB
TRB->FAMILIA := ST9->T9_CODFAMI
TRB->CODBEM  := cCODBEM
TRB->DATAINI := dDTMRINI
TRB->HORAINI := cHOMRINI
TRB->DATAFIM := dDTMRFIM
TRB->HORAFIM := cHOMRFIM
Return .T.  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MNTP10IND ³ Autor ³ Elisangela Costa      ³ Data ³02/03/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula os indicadores de MTBF e MTTR                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Retorno   ³aRRAY -[1] - Indicador MTBF                                 ³±± 
±±³          ³       [2] - Indicador MTTR                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTP010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/          
Function MNTP10IND()

Local lPRIMEIRO := .T.
Local nNUMDIAS,nREFORMA,nHORAS,dDIAS,nMTBF,nMTTR
Store 0 To nNUMDIAS,nREFORMA,nHORAS

dbselectarea("TRB")
dbGotop()
While !Eof()
   
   cCODBEM   := TRB->CODBEM
   lPRIMEIRO := .T.
   While !Eof() .And. TRB->CODBEM = cCODBEM 
      If lPRIMEIRO
         dDIAS := TRB->DATAINI
	     lPRIMEIRO := .F.
      EndIf
      nNUMDIAS := nNUMDIAS+(TRB->DATAINI-dDIAS)
      nREFORMA := nREFORMA+1
      nHORAS   := nHORAS+CALCHORA()
      dDIAS    := TRB->DATAFIM
      dbSelectArea("TRB")
      dbSkip()
   End    
   
End

nMTBF := nNUMDIAS/nREFORMA 
nMTTR := NTOH(nHORAS/nREFORMA)      

Return {nMTBF,nMTTR,nNUMDIAS,nREFORMA,nHORAS}    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ CALCHORA ³ Autor ³ Elisangela Costa      ³ Data ³ 02/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Calcula a quantidade de horas da manutencao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTP10IND                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CALCHORA()

Local nHORAS := 0
If (TRB->DATAFIM - TRB->DATAINI) > 0
   nHORAS := (TRB->DATAFIM - TRB->DATAINI) * 1440
EndIf
nHORAS := nHORAS+(HTOM(TRB->HORAFIM) - HTOM(TRB->HORAINI))
nHORAS := nHORAS/60  

Return nHORAS  
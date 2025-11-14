#INCLUDE "MDTP040.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTP040   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/03/4007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 3:                     ³±±
±±³          ³Indice de Anormalidade no Resultado dos Exames                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTP040()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTP040() 
Local aRetPanel  := {} 
Private cAliasQry  := ""

dbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek("MDTP040   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP040"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := STR0001 //"De Data ?"
   SX1->X1_PERSPA  := STR0001 //"De Data ?"
   SX1->X1_PERENG  := STR0001 //"De Data ?"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "naovazio()"
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := "01/01/"+Alltrim(Str(Year(dDataBase)))
   MsUnLock("SX1")
EndIf

If !dbSeek("MDTP040   "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP040"
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := STR0002 //"Ate Data ?"
   SX1->X1_PERSPA  := STR0002 //"Ate Data ?"
   SX1->X1_PERENG  := STR0002 //"Ate Data ?"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "D"
   SX1->X1_TAMANHO := 08
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "(mv_par04 >= mv_par03)"
   SX1->X1_VAR01   := "mv_par04"
   SX1->X1_PYME    := "N"
   SX1->X1_CNT01   := Substr(DTOC(dDataBase), 1, 8)
   MsUnLock("SX1")
Else
   RecLock("SX1",.F.)
   SX1->X1_CNT01   := Substr(DTOC(dDataBase), 1, 8)
   MsUnLock("SX1")
EndIf 

Pergunte("MDTP040",.F.)  

//BUSCA TOTAIS
cAliasQry  := GetNextAlias()
cQuery := " SELECT TM5.TM5_FILIAL, TM5.TM5_INDRES, COUNT(*) AS QTDE "
cQuery += " FROM "+RetSqlName("TM5")+" TM5 "
cQuery += "   WHERE TM5.TM5_FILIAL = '"+xFilial("TM5")+"' "
cQuery += "   AND  (TM5.TM5_DTRESU  >= '"+AllTrim(DTOS(MV_PAR01))+"'"
cQuery += "   AND   TM5.TM5_DTRESU  <= '"+AllTrim(DTOS(MV_PAR02))+"')"
cQuery += "   AND   TM5.TM5_INDRES  <> ''"
cQuery += "   AND TM5.D_E_L_E_T_ <> '*' "
cQuery += "   GROUP BY TM5.TM5_FILIAL, TM5.TM5_INDRES"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

nQTDETOT := 0
nQTDEANO := 0
While !Eof() 
   
   If TM5_INDRES = "1" .Or. TM5_INDRES = "2"
      nQTDETOT += QTDE
   EndIf
   
   If TM5_INDRES = "2"
      nQTDEANO := QTDE
   EndIf
   
   dbSelectArea(cAliasQry) 
   dbSkip()
End  

dbSelectArea(cAliasQry)
dbCloseArea()

If nQTDEANO <> 0 .Or. nQTDETOT <> 0
   nPERCEN := Round(((nQTDEANO /nQTDETOT) *100),0)
Else
   nPERCEN := 0
EndIf

aRetPanel := {STR0003,Alltrim(Str(nPERCEN)),"%",CLR_BLUE,Nil,0,100,nPERCEN}  //"Anormalidade"

Return aRetPanel 
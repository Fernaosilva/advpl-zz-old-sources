#INCLUDE "MDTP060.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTP060   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/03/6007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 1:                     ³±±
±±³          ³ASOS Emitidos (Aptos e Inaptos)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTP060()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTP060() 
Local aRetPanel  := {} 
Private aValores := {}
Private cAliasQry  := ""

dbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek("MDTP060   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP060"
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
If !dbSeek("MDTP060   "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP060"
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

Pergunte("MDTP060",.F.)  

//APTOS
cAliasQry  := GetNextAlias()
cQuery := " SELECT COUNT(*) AS QTDE"
cQuery += " FROM "+RetSqlName("TMY")+" TMY "
cQuery += "   WHERE TMY.TMY_FILIAL = '"+xFilial("TMY")+"' "
cQuery += "   AND  (TMY.TMY_DTEMIS  >= '"+AllTrim(DTOS(MV_PAR01))+"'"
cQuery += "   AND   TMY.TMY_DTEMIS  <= '"+AllTrim(DTOS(MV_PAR02))+"')"
cQuery += "   AND   TMY.TMY_INDPAR  = '1' OR TMY.TMY_INDPAR  = '3'"
cQuery += "   AND TMY.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

nAPTOS:=0
If !Eof() 
   nAPTOS := QTDE
EndIf  
Aadd(aRetPanel,{STR0003, Transform(nAPTOS,"@E 999,999"),CLR_RED,{}} ) //"Aptos"

dbSelectArea(cAliasQry)
dbCloseArea()

//INAPTOS
cAliasQry  := GetNextAlias()
cQuery := " SELECT COUNT(*) AS QTDE"
cQuery += " FROM "+RetSqlName("TMY")+" TMY "
cQuery += "   WHERE TMY.TMY_FILIAL = '"+xFilial("TMY")+"' "
cQuery += "   AND  (TMY.TMY_DTEMIS  >= '"+AllTrim(DTOS(MV_PAR01))+"'"
cQuery += "   AND   TMY.TMY_DTEMIS  <= '"+AllTrim(DTOS(MV_PAR02))+"')"
cQuery += "   AND   TMY.TMY_INDPAR  = '2'"
cQuery += "   AND TMY.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

nINAPTOS:=0
If !Eof() 
   nINAPTOS := QTDE
EndIf  
Aadd(aRetPanel,{STR0004, Transform(nINAPTOS,"@E 999,999"),CLR_RED,{}} ) //"Inaptos"

dbSelectArea(cAliasQry)
dbCloseArea()

Return aRetPanel 
#INCLUDE "MDTP050.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTP050   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/03/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 5:                     ³±±
±±³          ³Ocorrencias de Doencas Ocupacionais                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTP050()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTP050() 
Local aRetPanel  := {} 
Local aCabec     := {STR0001,STR0002,STR0003} //"CID"###"Descrição da Doença"###"Qtde. Ocorrências"
Local aAlign     := {"LEFT","LEFT","RIGHT"}
Private aValores := {}
Private cAliasQry  := ""

dbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek("MDTP050   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP050"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := STR0004 //"De Data ?"
   SX1->X1_PERSPA  := STR0004 //"De Data ?"
   SX1->X1_PERENG  := STR0004 //"De Data ?"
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
If !dbSeek("MDTP050   "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP050"
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := STR0005 //"Ate Data ?"
   SX1->X1_PERSPA  := STR0005 //"Ate Data ?"
   SX1->X1_PERENG  := STR0005 //"Ate Data ?"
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

Pergunte("MDTP050",.F.)  

cAliasQry  := GetNextAlias()
cQuery := " SELECT TNA.TNA_FILIAL, TNA.TNA_CID, TMR.TMR_DOENCA, COUNT(*) AS QTDE "
cQuery += " FROM "+RetSqlName("TNA")+" TNA "
cQuery += "   LEFT JOIN "+RetSqlName("TMR")+" TMR ON TMR.TMR_FILIAL = '"+xFilial("TMR")+"' "
cQuery += "   AND TMR.TMR_CID = TNA.TNA_CID "
cQuery += "   AND TMR.D_E_L_E_T_ <> '*' "
cQuery += "   WHERE TNA.TNA_FILIAL   = '"+xFilial("TNA")+"' "
cQuery += "   AND  (TNA.TNA_DTINIC  >= '"+AllTrim(DTOS(MV_PAR01))+"'"
cQuery += "   AND   TNA.TNA_DTFIM   <= '"+AllTrim(DTOS(MV_PAR02))+"')"
cQuery += "   AND TNA.D_E_L_E_T_ <> '*' "
cQuery += "   GROUP BY TNA.TNA_FILIAL, TNA.TNA_CID, TMR.TMR_DOENCA"
cQuery += "   ORDER BY QTDE DESC, TMR.TMR_DOENCA"

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

While !Eof() 
   Aadd(aValores,{TNA_CID,TMR_DOENCA,QTDE})
   
   dbSelectArea(cAliasQry) 
   dbSkip()
End  

dbSelectArea(cAliasQry)
dbCloseArea()

If Len(aValores) = 0                     
   Aadd(aValores,{"","",0})
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRetPanel := {/*cClick*/, aCabec, aValores, aAlign} 

Return aRetPanel 
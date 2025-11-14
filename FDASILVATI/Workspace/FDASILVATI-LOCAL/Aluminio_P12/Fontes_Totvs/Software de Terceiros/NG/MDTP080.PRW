#INCLUDE "MDTP080.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTP080   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 02/04/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 1:                     ³±±
±±³          ³Dias Perdidos em Acidentes de Trabalho                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTP080()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTP080() 
Local aRetPanel  := {} 
Private aValores := {}
Private cAliasQry  := ""

dbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek("MDTP080   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP080"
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

If !dbSeek("MDTP080   "+"02")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP080"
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

Pergunte("MDTP080",.F.)  

cAliasQry  := GetNextAlias()
cQuery := " SELECT TNC.TNC_QTAFAS, TNC.TNC_HRTRAB "
cQuery += " FROM "+RetSqlName("TNC")+" TNC "
cQuery += "   WHERE TNC.TNC_FILIAL = '"+xFilial("TNC")+"' "
cQuery += "   AND  (TNC.TNC_DTACID  >= '"+AllTrim(DTOS(MV_PAR01))+"'"
cQuery += "   AND   TNC.TNC_DTACID  <= '"+AllTrim(DTOS(MV_PAR02))+"')"
cQuery += "   AND TNC.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

nTTDIAS  := 0
nTTHORAS := 0

While !Eof() 
   nTTDIAS  += TNC_QTAFAS
   nTTHORAS += P080CONV(TNC_HRTRAB)
   
   dbSelectArea(cAliasQry)
   dbSkip()
End  

nTTDIAS  += Round(nTTHORAS/8,1)

dbSelectArea(cAliasQry)
dbCloseArea()

Aadd(aRetPanel,{STR0003, Transform(nTTDIAS,"@E 999,999.9"),,{}} ) //"Dias Perdidos"
Return aRetPanel 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³P080CONV  | Autor ³Ricardo Dal Ponte      ³ Data ³ 02/04/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Converte de horas para decimal(para utilizar em calculos)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTP080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function P080CONV(cHora)// 
	Local nHora, nMin, nPonto
	If (nPonto := AT(":",cHora)) > 0
		nHora := val(substr(cHora,1,nPonto-1))
		nMin  := val(substr(cHora,nPonto+1))
		Return nHora + ((nMin * (10/6))/100)
	Endif
Return 0

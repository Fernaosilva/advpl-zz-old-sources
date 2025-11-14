#INCLUDE "MDTP070.ch"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTP070   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/03/7007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta array para Painel de Gestao Tipo 1:                     ³±±
±±³          ³Planos de Acoes da CIPA (Abertas/Fechadas)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTP070()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SIGAMDI                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTP070() 
Local aRetPanel  := {} 
Local lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )
Private aValores := {}
Private cAliasQry  := ""

//Obriga a rodar upadate para unificação do plano de ação
//passando a utilizar a tabela TAA ao invés da TNI.
If !NGCADICBASE("TAA_UNIMED","A","TAA",.F.)
	If lSigaMdtPS
		If !NGINCOMPDIC("UPDMDTPS","XXXX",.F.)
			Return .F.
		EndIf
	Else
		If !NGINCOMPDIC("UPDMDT90","TIHZW3",.F.)
			Return .F.
		EndIf
	EndIf
EndIf

SG90PLACAO()//Adequação do Plano de Ação

dbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek("MDTP070   "+"01")
   RecLock("SX1",.T.)
   SX1->X1_GRUPO   := "MDTP070"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := STR0001 //"Mandato CIPA ?"
   SX1->X1_PERSPA  := STR0001 //"Mandato CIPA ?"
   SX1->X1_PERENG  := STR0001 //"Mandato CIPA ?"
   SX1->X1_VARIAVL := "mv_ch1"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 06
   SX1->X1_GSC     := "G"
   SX1->X1_VALID   := "naovazio() .And. ExistCpo('TNN',mv_par01)"
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_F3      := "TNN"
   SX1->X1_PYME    := "N"
   
   dbSelectArea("TNN")
   dbSetOrder(1)
   dbGoBottom()
   
   SX1->X1_CNT01   := TNN->TNN_MANDAT

   MsUnLock("SX1")
EndIf

Pergunte("MDTP070",.F.)  

//APTOS
cAliasQry  := GetNextAlias()
cQuery := " SELECT " + cAliasPA + "." + aFieldPA[20]
cQuery += " FROM "+RetSqlName("TNN")+" TNN "
cQuery += "   JOIN "+RetSqlName("TNV")+" TNV ON TNV.TNV_FILIAL = '"+xFilial("TNV")+"' "
cQuery += "   AND TNV.TNV_MANDAT = TNN.TNN_MANDAT "
cQuery += "   AND TNV.D_E_L_E_T_ <> '*' "
cQuery += "   JOIN "+RetSqlName( cAliasPA )+ " " + cAliasPA + " ON " + cAliasPA + "." + aFieldPA[1] + " = " + xFilial( cAliasPA )
cQuery += "   AND " + cAliasPA + "." + aFieldPA[2] + " = TNV.TNV_CODPLA "
cQuery += "   AND " + cAliasPA + ".D_E_L_E_T_ <> '*' "
cQuery += "   WHERE TNN.TNN_FILIAL = '"+xFilial("TNN")+"' "
cQuery += "   AND  TNN.TNN_MANDAT  = '"+AllTrim(MV_PAR01)+"'"
cQuery += "   AND TNN.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)  

dbSelectArea(cAliasQry)
dbGoTop()

nTTABER := 0
nTTFECH := 0

While !Eof() 
   If aFieldPA[20] < 100
      nTTABER += 1
   Else
      nTTFECH += 1
   Endif
   
   dbSelectArea(cAliasQry)
   dbSkip()
End  

dbSelectArea(cAliasQry)
dbCloseArea()

Aadd(aRetPanel,{STR0002, Transform(nTTABER,"@E 999,999"),,{}} ) //"Aberto(s)"
Aadd(aRetPanel,{STR0003, Transform(nTTFECH,"@E 999,999"),,{}} ) //"Fechado(s)"
Return aRetPanel 
#INCLUDE "mdtr900.ch"
#Include "Protheus.ch"
/* /
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR900    ³ Autor ³ Andre E. Perez Alvarez  ³ Data ³21/11/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Vacinacao por Periodo                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTR900()                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAMDT - Medicina e Seguranca do Trabalho                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/ */ 
Function MDTR900()

Local oReport
Local aArea := GetArea()
Private nSizeSI3 := If((TAMSX3("I3_CUSTO")[1]) < 1,9,(TAMSX3("I3_CUSTO")[1]))
Private cAlias   := "SI3"   
Private cDescr   := "SI3->I3_DESC" 
Private cCodCTT  := "I3_CUSTO"
Private aPerg := {}      

SETKEY(VK_F9, {|| NGVersao("MDTR900", 7 )})
lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )

Private cPerg := "MDTR900   "

If Alltrim(GETMV("MV_MCONTAB")) == "CTB"
	cAlias   := "CTT"
	cDescr   := "CTT->CTT_DESC01"
	nSizeSI3 := If((TAMSX3("CTT_CUSTO")[1]) < 1,9,(TAMSX3("CTT_CUSTO")[1]))		
	cF3CC := "CTT001"  //CTT apenas do cliente	
	cCodCTT := "CTT_CUSTO"
Endif

If FindFunction("MDTRESTRI") .AND. !MDTRESTRI("MDTR900")
	Return .F.
Endif

/* Perguntas
+----------------------------+
| 01  De Vacina ?            |
| 02  Até Vacina ?           |
| 03  De Ficha Médica ?      |
| 04  Até Ficha Médica ?     |
| 05  De Centro de Custo ?   |
| 06  Até Centro de Custo ?  |
| 07  De Data Vacina ?       |
| 08  Até Data Vacina ?      |
| 09  Listar Vacinas ?       |
|       1-Aplicadas          |
|       2-Pendentes          |
|       3-Todas              |
+----------------------------+
*/
lIndVac := TL9->(FieldPos("TL9_INDVAC")) > 0

If lSigaMdtps

	cPerg    :=  "MDTR900PS "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDTR900","MDTR900PS")
	Endif

	dbSelectArea("SX1")
	dbSetOrder(01)     	
	dbSeek("MDT900")
	While !Eof() .AND. AllTrim(SX1->X1_GRUPO) == "MDT900"
		Reclock('SX1',.F.)
		DbDelete()
		SX1->(MsUnLock())
		dbSkip()
	End	
	
	If Dbseek(cPerg+"09") .AND. (AllTrim(SX1->X1_PERGUNT) == STR0048 .OR. AllTrim(SX1->X1_PERGUNT) == STR0009) //"Listar Vacinas: ?"###"Listar Vacinas ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "13"
		SX1->X1_VARIAVL := "mv_chd"
		SX1->X1_VAR01   := "mv_par13"
		MsUnLock("SX1")
    Endif

	If Dbseek(cPerg+"08") .AND. AllTrim(SX1->X1_PERGUNT) == STR0008 //"Até Data Vacina ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "12"
		SX1->X1_VARIAVL := "mv_chc"
		SX1->X1_VAR01   := "mv_par12"
		SX1->X1_VALID   := "NaoVazio() .AND. mv_par12 >= mv_par11"
		MsUnLock("SX1")
    Endif
	
	If Dbseek(cPerg+"07") .AND. AllTrim(SX1->X1_PERGUNT) == STR0007 //"De Data Vacina ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "11"
		SX1->X1_VARIAVL := "mv_chb"
		SX1->X1_VAR01   := "mv_par11"
		MsUnLock("SX1")
	Endif
	
	If Dbseek(cPerg+"06") .AND. AllTrim(SX1->X1_PERGUNT) == STR0006 //"Até Centro de Custo ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "10"
		SX1->X1_VARIAVL := "mv_cha"
		SX1->X1_VAR01   := "mv_par10"  
		SX1->X1_VALID   := "ValAte2(mv_par09,mv_par10,cAlias,cCodCTT,1)"
		SX1->X1_F3	    := cF3CC
		SX1->X1_TAMANHO := nSizeSI3
		MsUnLock("SX1")
	Endif
	
	If Dbseek(cPerg+"05") .AND. AllTrim(SX1->X1_PERGUNT) == STR0005 //"De Centro de Custo ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "09"
		SX1->X1_VARIAVL := "mv_ch9"
		SX1->X1_VAR01   := "mv_par09"
		SX1->X1_VALID   := 'If(empty(mv_par09),.t.,ExistCpo(cAlias,mv_par09))'		
		SX1->X1_F3	    := cF3CC
		SX1->X1_TAMANHO := nSizeSI3		
		MsUnLock("SX1")
    Endif
	
	If Dbseek(cPerg+"04") .AND. AllTrim(SX1->X1_PERGUNT) == STR0004 //"Até Ficha Médica ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "08"
		SX1->X1_VARIAVL := "mv_ch8"
		SX1->X1_VAR01   := "mv_par08"		
		SX1->X1_VALID   := "NaoVazio() .AND. MDT900Fic()"
		SX1->X1_F3      := "TM0001"
		MsUnLock("SX1")
	Endif

	If Dbseek(cPerg+"03") .AND. AllTrim(SX1->X1_PERGUNT) == STR0003 //"De Ficha Médica ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "07"
		SX1->X1_VARIAVL := "mv_ch7"
		SX1->X1_VAR01   := "mv_par07"
		SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TM0',mv_par07))"
		SX1->X1_F3      := "TM0001"		
		MsUnLock("SX1")
	Endif

	If Dbseek(cPerg+"02") .AND. AllTrim(SX1->X1_PERGUNT) == STR0002 //"Até Vacina ?"
		RecLock("SX1",.F.)	
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_VAR01   := "mv_par06"				
		SX1->X1_VALID   := 'NaoVazio() .AND. MDT900Vac()'
		MsUnLock("SX1")
	Endif			
	
	If Dbseek(cPerg+"01") .AND. AllTrim(SX1->X1_PERGUNT) == STR0001 //"De Vacina ?"
		RecLock("SX1",.F.)
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_VAR01   := "mv_par05"
		SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TL6',mv_par05))"
		MsUnLock("SX1")
	Endif             
	
	If dbSeek(cPerg+"09") .AND. AllTrim(SX1->X1_VALID) != "If(Empty(Mv_par05),.t.,Existcpo(cAlias,Mv_par05))"
		RecLock("SX1",.F.)
		SX1->X1_VALID := "If(Empty(Mv_par05),.t.,Existcpo(cAlias,Mv_par05))"
		SX1->(MsUnLock())
	Endif
	
	If dbSeek(cPerg+"13") .AND. AllTrim(SX1->X1_PERGUNT) != STR0009
		RecLock("SX1",.F.)
		SX1->X1_PERGUNT := STR0009
		SX1->(MsUnLock())
	Endif	
	nTa1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
	nTa1L := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
	nSizeTD := nTa1+nTa1L
			
	If !Dbseek(cPerg+"01")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "01"
	   SX1->X1_PERGUNT := STR0036  //"De Cliente ?"
	   SX1->X1_PERSPA  := STR0036
	   SX1->X1_PERENG  := STR0036
	   SX1->X1_VARIAVL := "mv_ch1"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := nTa1
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "ValCli(1,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
	   SX1->X1_VAR01   := "mv_par01"
	   SX1->X1_F3      := "SA1"
	   SX1->X1_HELP    := "MDTR900PS_01"
	   MsUnLock("SX1")
   	   NgHelp("MDTR900PS_01",STR0037)  //"Código do cliente. O campo pode permanecer vazio para considerar desde o primeiro código."	   
	Endif
	If !Dbseek(cPerg+"02")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "02"
	   SX1->X1_PERGUNT := STR0038  //"Loja"
   	   SX1->X1_PERSPA  := STR0038
	   SX1->X1_PERENG  := STR0038
	   SX1->X1_VARIAVL := "mv_ch2"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := nTa1L
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "ValCli(3,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
	   SX1->X1_VAR01   := "mv_par02"
	   SX1->X1_HELP    := "MDTR900PS_02"
	   MsUnLock("SX1")
	   NgHelp("MDTR900PS_02",STR0039)  //"Código da loja do cliente. O campo pode permanecer vazio para considerar desde o primeiro código."	   
	Endif
	If !Dbseek(cPerg+"03")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "03"
	   SX1->X1_PERGUNT := STR0040  //"Até Cliente ?"
	   SX1->X1_PERSPA  := STR0040
	   SX1->X1_PERENG  := STR0040 	   
	   SX1->X1_VARIAVL := "mv_ch3"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := nTa1
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "ValCli(2,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
	   SX1->X1_VAR01   := "mv_par03"
	   SX1->X1_CNT01   := Replicate("Z",nTa1)
	   SX1->X1_F3      := "SA1"
	   SX1->X1_HELP    := "MDTR900PS_03"
	   MsUnLock("SX1")
	   NgHelp("MDTR900PS_03",STR0041)  	//"Código do cliente. O campo pode ser preenchido com a letra Z até o final para considerar o último código."	   
	Endif
	If !Dbseek(cPerg+"04")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "04"
	   SX1->X1_PERGUNT := STR0038  //"Loja"
	   SX1->X1_PERSPA  := STR0038
	   SX1->X1_PERENG  := STR0038
	   SX1->X1_VARIAVL := "mv_ch4"
	   SX1->X1_TIPO    := "C"
	   SX1->X1_TAMANHO := nTa1L
	   SX1->X1_GSC     := "G"
	   SX1->X1_VALID   := "ValCli(4,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
	   SX1->X1_VAR01   := "mv_par04"
	   SX1->X1_CNT01   := Replicate("Z",nTa1L)
	   SX1->X1_HELP    := "MDTR900PS_04"	   
	   MsUnLock("SX1")
	   NgHelp("MDTR900PS_04",STR0042)  //"Código da loja do cliente. O campo pode ser preenchido com a letra Z até o final para considerar o último código."
	Endif			
	
	//---------------- Deleta o grupo duplicado
	//----------------
	
	dbSeek("MDT900")
	While !Eof() .AND. AllTrim(SX1->X1_GRUPO) == "MDT900"
		Reclock('SX1',.F.)
		DbDelete()
		SX1->(MsUnLock())
		dbSkip()
	End		
	
	If !dbSeek(cPerg+"05")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "05"
		SX1->X1_VARIAVL := "mv_ch5"
		SX1->X1_PERGUNT := STR0001  //"De Vacina ?"
		SX1->X1_PERSPA  := STR0001
		SX1->X1_PERENG  := STR0001	
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_F3      := "TL6"
		SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TL6',mv_par05))"
		SX1->X1_VAR01   := "mv_par05"
		SX1->(MsUnLock())
	EndIf    
	If !dbSeek(cPerg+"06")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "06"
		SX1->X1_VARIAVL := "mv_ch6"
		SX1->X1_PERGUNT := STR0002  //"Até Vacina ?"
		SX1->X1_PERSPA  := STR0002
		SX1->X1_PERENG  := STR0002	
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"  
		SX1->X1_F3      := "TL6"	
		SX1->X1_VALID   := "NaoVazio() .AND. MDT900Vac()"
		SX1->X1_VAR01   := "mv_par06"
		SX1->X1_CNT01   := Replicate("Z",10)
		SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",10)
		SX1->(MsUnLock())
	EndIf
	IF !DBSEEK(cPerg+"07")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "07"
	   	SX1->X1_PERGUNT := STR0003  //"De Ficha Médica ?"
	   	SX1->X1_PERSPA  := STR0003	
	   	SX1->X1_PERENG  := STR0003	
	   	SX1->X1_VARIAVL := "mv_ch7"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 09
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TM0',mv_par07))"
	   	SX1->X1_VAR01   := "mv_par07"
	   	SX1->X1_F3      := "TM0001" 
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"08")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "08"
	   	SX1->X1_PERGUNT := STR0004  //"Até Ficha Médica ?"
	   	SX1->X1_PERSPA  := STR0004	
	   	SX1->X1_PERENG  := STR0004	
	   	SX1->X1_VARIAVL := "mv_ch8"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 09
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. MDT900Fic()"
	   	SX1->X1_VAR01   := "mv_par08"
	   	SX1->X1_F3      := "TM0001"
		SX1->X1_CNT01   := Replicate("Z",09)
	   	SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",09)
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"09")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "09"
	   	SX1->X1_PERGUNT := STR0005  //"De Centro de Custo ?"
	   	SX1->X1_PERSPA  := STR0005	
	   	SX1->X1_PERENG  := STR0005	
	   	SX1->X1_VARIAVL := "mv_ch9"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := nSizeSI3
	   	SX1->X1_GSC     := "G"
		SX1->X1_VALID   := 'If(empty(mv_par09),.t.,ExistCpo(cAlias,mv_par09))'		
		SX1->X1_F3	    := cF3CC
	   	SX1->X1_VAR01   := "mv_par09"  
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"10")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "10"
	   	SX1->X1_PERGUNT := STR0006  //"Até Centro de Custo ?"
	   	SX1->X1_PERSPA  := STR0006	
	   	SX1->X1_PERENG  := STR0006	
	   	SX1->X1_VARIAVL := "mv_cha"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := nSizeSI3
	   	SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "ValAte2(mv_par09,mv_par10,cAlias,cCodCTT,1)"
	   	SX1->X1_VAR01   := "mv_par10"  
	   	SX1->X1_F3      := cF3CC
		SX1->X1_CNT01   := Replicate("Z",nSizeSI3)				
		SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",nSizeSI3)
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"11")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "11"
	   	SX1->X1_PERGUNT := STR0007  //"De Data Vacina ?"
	   	SX1->X1_PERSPA  := STR0007	
	   	SX1->X1_PERENG  := STR0007	
	   	SX1->X1_VARIAVL := "mv_chb"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio()"
	   	SX1->X1_VAR01   := "mv_par11"  
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"12")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "12"
	   	SX1->X1_PERGUNT := STR0008  //"Até Data Vacina ?"
	   	SX1->X1_PERSPA  := STR0008	
	   	SX1->X1_PERENG  := STR0008	
	   	SX1->X1_VARIAVL := "mv_chc"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. mv_par12 >= mv_par11"
	   	SX1->X1_VAR01   := "mv_par12"
		SX1->X1_CNT01   := Replicate("Z",08)   	
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"13")
		RecLock("SX1",.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "13"
		SX1->X1_PERGUNT := STR0009  //"Listar Vacinas ?"
		SX1->X1_PERSPA  := STR0009	
		SX1->X1_PERENG  := STR0009	
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par13"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0010 //"1-Aplicadas"
		SX1->X1_DEF02   := STR0011 //"2-Pendentes"		
		If lIndVac
			SX1->X1_DEF03   := STR0045 //"3-Rejeitada"
			SX1->X1_DEF04   := STR0046 //"4-Todas"
		Else
			SX1->X1_DEF03   := STR0012 //"3-Todas"
		EndIf
		SX1->(MsUnLock())
		NgHelp("MDTR900   13",STR0047,.T.) //"Define se serão listadas as vacinações aplicadas, as pendentes, Rejeitadas (Que não quiseram ser vacinados)  ou todas."
	ElseIf lIndVac .And. Empty(SX1->X1_DEF04)
		RecLock("SX1",.F.)	
		SX1->X1_DEF03   := STR0045 //"3-Rejeitada"
		SX1->X1_DEF04   := STR0046 //"4-Todas"    	
		SX1->(MsUnLock())		
		NgHelp("MDTR900   13",STR0047,.T.) //"Define se serão listadas as vacinações aplicadas, as pendentes, Rejeitadas (Que não quiseram ser vacinados)  ou todas."
	ENDIF	
	If dbSeek(cPerg+"09") .AND. SX1->X1_VALID != "ValidCC(mv_par01,mv_par03,mv_par02,mv_par04,mv_par09,.T.)"
		RecLock("SX1",.f.)
		SX1->X1_VALID := "ValidCC(mv_par01,mv_par03,mv_par02,mv_par04,mv_par09,.T.)"
		SX1->(MsUnLock())	
	Endif
	If dbSeek(cPerg+"10") .AND. SX1->X1_VALID != "ValidCC(mv_par01,mv_par03,mv_par02,mv_par04,mv_par10,.F.)"
		RecLock("SX1",.f.)
		SX1->X1_VALID := "ValidCC(mv_par01,mv_par03,mv_par02,mv_par04,mv_par10,.F.)"
		SX1->(MsUnLock())	
	Endif
	If dbSeek(cPerg+"07") .AND. SX1->X1_VALID != "ValidFM(mv_par01,mv_par03,mv_par02,mv_par04,mv_par07,.T.)"
		RecLock("SX1",.f.)
		SX1->X1_VALID := "ValidFM(mv_par01,mv_par03,mv_par02,mv_par04,mv_par07,.T.)"
		SX1->(MsUnLock())	
	Endif
	If dbSeek(cPerg+"08") .AND. SX1->X1_VALID != "ValidFM(mv_par01,mv_par03,mv_par02,mv_par04,mv_par08,.F.)"
		RecLock("SX1",.F.)
		SX1->X1_VALID := "ValidFM(mv_par01,mv_par03,mv_par02,mv_par04,mv_par08,.F.)"
		SX1->(MsUnLock())	
	Endif
	
	//--------------------------------------------------------------
	// Criação de nova pergunta na última posição: "Situacao Func. ?" 
	//-----------------------------------------------------------------
	If !Dbseek( cPerg+"14" )
		aAdd(aPerg, {STR0052,"C",6,0,"If( mv_par14 == 'ZZZZZZ',.T.,ExistCpo('SX5','31'+mv_par14) )","31","G",,,,,,,STR0052,STR0052})//"Situacao Func. ?"
		NgChkSx1( cPerg,aPerg,.T. )	
		NgHelp("."+AllTrim( cPerg )+Space( Len( SX1->X1_GRUPO ) - Len( AllTrim( cPerg ) ) )+"14"+".",STR0053,.T.,Nil,Nil) //"Informe este parâmetro para filtrar a situação do Funcionário ou informe ZZZZZZ para que o relatório imprima todas as Situações."
	EndIf
	
Else

	DbSelectArea("SX1")
	DbSetOrder(01)
	dbSeek("MDT900")
	While !Eof() .AND. AllTrim(SX1->X1_GRUPO) == "MDT900"
		Reclock('SX1',.F.)
		DbDelete()
		SX1->(MsUnLock())
		dbSkip()
	End
	
	If !dbSeek(cPerg+"01")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_PERGUNT := STR0001  //"De Vacina ?"
		SX1->X1_PERSPA  := STR0001
		SX1->X1_PERENG  := STR0001	
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_F3      := "TL6"
		SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TL6',mv_par01))"
		SX1->X1_VAR01   := "mv_par01"
		SX1->(MsUnLock())
	EndIf    
	If !dbSeek(cPerg+"02")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_PERGUNT := STR0002  //"Até Vacina ?"
		SX1->X1_PERSPA  := STR0002
		SX1->X1_PERENG  := STR0002	
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 10
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"  
		SX1->X1_F3      := "TL6"	
		SX1->X1_VALID   := "NaoVazio() .AND. MDT900Vac()"
		SX1->X1_VAR01   := "mv_par02"
		SX1->X1_CNT01   := Replicate("Z",10)
		SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",10)
		SX1->(MsUnLock())
	EndIf
	IF !DBSEEK(cPerg+"03")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "03"
	   	SX1->X1_PERGUNT := STR0003  //"De Ficha Médica ?"
	   	SX1->X1_PERSPA  := STR0003	
	   	SX1->X1_PERENG  := STR0003	
	   	SX1->X1_VARIAVL := "mv_ch3"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 09
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "If(Vazio(),.T.,ExistCPO('TM0',mv_par03))"
	   	SX1->X1_VAR01   := "mv_par03"
	   	SX1->X1_F3      := "TM0" 
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"04")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "04"
	   	SX1->X1_PERGUNT := STR0004  //"Até Ficha Médica ?"
	   	SX1->X1_PERSPA  := STR0004	
	   	SX1->X1_PERENG  := STR0004	
	   	SX1->X1_VARIAVL := "mv_ch4"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 09
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. MDT900Fic()"
	   	SX1->X1_VAR01   := "mv_par04"
	   	SX1->X1_F3      := "TM0"
		SX1->X1_CNT01   := Replicate("Z",09)
	   	SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",09)
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"05")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "05"
	   	SX1->X1_PERGUNT := STR0005  //"De Centro de Custo ?"
	   	SX1->X1_PERSPA  := STR0005	
	   	SX1->X1_PERENG  := STR0005	
	   	SX1->X1_VARIAVL := "mv_ch5"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := nSizeSI3
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "If(Empty(Mv_par05),.t.,Existcpo(cAlias,Mv_par05))"
	   	SX1->X1_VAR01   := "mv_par05"  
	   	SX1->X1_F3      := cAlias
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"06")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "06"
	   	SX1->X1_PERGUNT := STR0006  //"Até Centro de Custo ?"
	   	SX1->X1_PERSPA  := STR0006	
	   	SX1->X1_PERENG  := STR0006	
	   	SX1->X1_VARIAVL := "mv_ch6"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := nSizeSI3
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. MDT900CC()"
	   	SX1->X1_VAR01   := "mv_par06"  
	   	SX1->X1_F3      := cAlias         
		SX1->X1_CNT01   := Replicate("Z",nSizeSI3)
		SX1->(MsUnLock())
	ElseIf "REPLICATE" $ Upper(SX1->X1_CNT01)
		Reclock('SX1',.F.)
		SX1->X1_CNT01   := Replicate("Z",nSizeSI3)
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"07")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "07"
	   	SX1->X1_PERGUNT := STR0007  //"De Data Vacina ?"
	   	SX1->X1_PERSPA  := STR0007	
	   	SX1->X1_PERENG  := STR0007	
	   	SX1->X1_VARIAVL := "mv_ch7"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio()"
	   	SX1->X1_VAR01   := "mv_par07"  
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"08")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "08"
	   	SX1->X1_PERGUNT := STR0008  //"Até Data Vacina ?"
	   	SX1->X1_PERSPA  := STR0008	
	   	SX1->X1_PERENG  := STR0008	
	   	SX1->X1_VARIAVL := "mv_ch8"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. mv_par08 >= mv_par07"
	   	SX1->X1_VAR01   := "mv_par08"           
		SX1->X1_CNT01   := Replicate("Z",08)   	
		SX1->(MsUnLock())
	ENDIF
	IF !DBSEEK(cPerg+"09")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "09"
	   	SX1->X1_PERGUNT := STR0009  //"Listar Vacinas ?"
	   	SX1->X1_PERSPA  := STR0009	
	   	SX1->X1_PERENG  := STR0009	
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par09"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0010 //"1-Aplicadas"
		SX1->X1_DEF02   := STR0011 //"2-Pendentes"
		If lIndVac
			SX1->X1_DEF03   := STR0045 //"3-Rejeitada"
			SX1->X1_DEF04   := STR0046 //"4-Todas"
		Else
			SX1->X1_DEF03   := STR0012 //"3-Todas"
		EndIf
		SX1->(MsUnLock())
		NgHelp("MDTR900   09",STR0047,.T.) //"Define se serão listadas as vacinações aplicadas, as pendentes, Rejeitadas (Que não quiseram ser vacinados)  ou todas."
	ElseIf lIndVac .And. Empty(SX1->X1_DEF04)
		RecLock("SX1",.F.)	
		SX1->X1_DEF03   := STR0045 //"3-Rejeitada"
		SX1->X1_DEF04   := STR0046 //"4-Todas"    	
		SX1->(MsUnLock())		
		NgHelp("MDTR900   09",STR0047,.T.) //"Define se serão listadas as vacinações aplicadas, as pendentes, Rejeitadas (Que não quiseram ser vacinados)  ou todas."
	ENDIF	
   
	If dbSeek(cPerg+"05") .AND. AllTrim(SX1->X1_VALID) != "If(Empty(Mv_par05),.t.,Existcpo(cAlias,Mv_par05))"
		RecLock("SX1",.F.)
		SX1->X1_VALID := "If(Empty(Mv_par05),.t.,Existcpo(cAlias,Mv_par05))"
		SX1->(MsUnLock())
	Endif
	
	If dbSeek(cPerg+"09") .AND. AllTrim(SX1->X1_PERGUNT) != STR0009
		RecLock("SX1",.F.)
		SX1->X1_PERGUNT := STR0009
		SX1->(MsUnLock())
	Endif
	
	//--------------------------------------------------------------
	// Criação de nova pergunta na última posição: "Situacao Func. ?" 
	//--------------------------------------------------------------
	If !Dbseek( cPerg+"10" )
		aAdd(aPerg, {STR0052,"C",6,0,"If( mv_par10 == 'ZZZZZZ',.T.,ExistCpo('SX5','31'+mv_par10) )","31","G",,,,,,,STR0052,STR0052})//"Situacao Func. ?"
		NgChkSx1( cPerg,aPerg,.T. )
		NgHelp("."+AllTrim( cPerg )+Space( Len( SX1->X1_GRUPO ) - Len( AllTrim( cPerg ) ) )+"10"+".",STR0053,.T.,Nil,Nil) //"Informe este parâmetro para filtrar a situação do Funcionário ou informe ZZZZZZ para que o relatório imprima todas as Situações."
	EndIf
	
Endif

If FindFunction("TRepInUse") .And. TRepInUse()
   //-- Interface de impressao
   oReport := ReportDef()
   oReport:SetPortrait()
   oReport:PrintDialog()
Else
   MDTR900R3()
EndIf

RestArea(aArea)  

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidCC    ³ Autor ³ Rafael Reinert          ³ Data ³01/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o centro de custo                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidCC()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/    
Function ValidCC(deCli, ateCli, deLoja, ateLoja, cCTT, lCTT)

Local lRet    := .F.
Local cRep    := Replicate("Z",nSizeSI3)
Local nTamCli := TAMSX3("A1_COD")[1]
Local nTamLoj := TAMSX3("A1_LOJA")[1]

If (Empty(cCTT) .AND. lCTT) .or. (cRep $ cCTT .AND. !lCTT)
	Return .T.
Endif
If !lCTT
	If cCTT < MV_PAR09
  		ShowHelpDlg("ATENÇÃO",{"Opção inválida."},2,{"Informe no Até Centro de Custo um valor maior que o De Centro de Custo."},2)
  		Return .F.
 	Elseif Empty(cCTT)
 		ShowHelpDlg("ATENÇÃO",{"Opção inválida."},2,{"Informe um Centro de Custo válido."},2)
 		Return .F.
	Endif
Endif
If Empty(deCli+deLoja) .AND. ateCli+ateLoja == Replicate("Z",nTamCli+nTamLoj)
	lRet := .T.
Else
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+deCli+deLoja)
	
	While !EOF() .And. SA1->A1_COD+SA1->A1_LOJA >= deCli+deLoja .And. SA1->A1_COD+SA1->A1_LOJA <= ateCli+ateLoja  
		If SA1->A1_COD+SA1->A1_LOJA == SUBSTR(cCTT,1,nTamCli+nTamLoj)
			lRet := .T.
			Exit
		Endif
		dbSelectArea("SA1")
		dbSkip()
		Loop
	End
EndIf

If !lRet
	ShowHelpDlg("ATENÇÃO",{"Cliente(s) e Centro de Custo incondizentes."},2,{"Informe um Centro de Custo válido."},2)
Endif
Return lRet
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ValidFM    ³ Autor ³ Rafael Reinert          ³ Data ³01/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Ficha Médica                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidFM()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/ */
    
Function ValidFM(deCli, ateCli, deLoja, ateLoja, cTM0, lTM0)

Local lRet := .F.
Local cRep := Replicate("Z",9)
Local nOrder := NGRETORDEM("TM0","TM0_FILIAL+TM0_CLIENT+TM0_LOJA+TM0_NUMFIC",.F.)
If (Empty(cTM0) .AND. lTM0) .or. (cRep $ cTM0 .AND. !lTM0)
	Return .T.
Endif
If !lTM0
	If cTM0 < MV_PAR07
  		ShowHelpDlg("ATENÇÃO",{"Opção inválida."},2,{"Informe no Até Ficha Médica um valor maior que o De Ficha Médica."},2)
  		Return .F.
 	Elseif Empty(cTM0)
 		ShowHelpDlg("ATENÇÃO",{"Opção inválida."},2,{"Informe uma Ficha Médica válida."},2)
 		Return .F.	
	Endif
Endif
dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+deCli+deLoja)

While !EOF() .And. SA1->A1_COD >= deCli .And. SA1->A1_LOJA >= deLoja .And. SA1->A1_COD <= ateCli .And. SA1->A1_LOJA <= ateLoja 
	dbSelectArea("TM0")
	dbSetOrder(nOrder)
	If dbSeek(xFilial("TM0")+SA1->A1_COD+SA1->A1_LOJA+cTM0)
		lRet := .T.
		Exit
	Endif
	dbSelectArea("SA1")
	dbSkip()
	Loop
End
If !lRet
	ShowHelpDlg("ATENÇÃO",{"Cliente(s) e Ficha Médica incondizentes."},2,{"Informe uma Ficha Médica válida."},2)
Endif
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef  ³ Autor ³ Andre E. Perez Alvarez  ³ Data ³21/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Define as secoes impressas no relatorio                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oReport                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/    
Static Function ReportDef() 

Static oReport
Static oSection0
Static oSection1
Static oSection2
Static oBreak1
Static oCell
Static oCel2


/*        1         2         3         4         5         6         7         8         9       100       110       120       130       140
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
_______________________________________________________________________________________________________________________________________________
                                                       
                                                       Vacinacao por Periodo                
_______________________________________________________________________________________________________________________________________________


Vacina                           Prog. de Vacina
---------------------------------------
xxxxxxxxxxxxxxx                  xxxxxxxxxx

Ficha Médica  Nome                 Centro de Custo        Funcao       Dose      Data Vacina     Foi Aplicada?
------------------------------------------------------------------------------------------------------------------------------------------------
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   SIM
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO

Total: 4

Vacina                           Prog. de Vacina
---------------------------------------
xxxxxxxxxxxxxxx                  xxxxxxxxxx

Ficha Médica  Nome                 Centro de Custo        Funcao       Dose      Data Vacina     Foi Aplicada?
------------------------------------------------------------------------------------------------------------------------------------------------
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   SIM
xxxxxxxxxxxx  xxxxxxxxxxxxxxxxxxx  xxxxxxxxxxxxxxxxx      xxxxxxxxxx   xxxxxxxx  xxxxxxxxxxxxx   NAO
         		
Total: 4

*/ 
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := TReport():New("MDTR900",OemToAnsi(STR0013),AllTrim(cPerg),{|oReport| ReportPrint()},;  //"Vacinação por Período"
           STR0014)  //"Relatório que lista os funcionários que deverão ser vacinados no período informado."
           					 
Pergunte(oReport:uParam,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da secao utilizada pelo relatorio                               ³
//³                                                                        ³
//³TRSection():New                                                         ³
//³ExpO1 : Objeto TReport que a secao pertence                             ³
//³ExpC2 : Descricao da seçao                                              ³
//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
//³        sera considerada como principal para a seção.                   ³
//³ExpA4 : Array com as Ordens do relatório                                ³
//³ExpL5 : Carrega campos do SX3 como celulas                              ³
//³        Default : False                                                 ³
//³ExpL6 : Carrega ordens do Sindex                                        ³
//³        Default : False                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao da celulas da secao do relatorio                                ³
//³                                                                        ³
//³TRCell():New                                                            ³
//³ExpO1 : Objeto TSection que a secao pertence                            ³
//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
//³ExpC3 : Nome da tabela de referencia da celula                          ³
//³ExpC4 : Titulo da celula                                                ³
//³        Default : X3Titulo()                                            ³
//³ExpC5 : Picture                                                         ³
//³        Default : X3_PICTURE                                            ³
//³ExpC6 : Tamanho                                                         ³
//³        Default : X3_TAMANHO                                            ³
//³ExpL7 : Informe se o tamanho esta em pixel                              ³
//³        Default : False                                                 ³
//³ExpB8 : Bloco de código para impressao.                                 ³
//³        Default : ExpC2                                                 ³
//³                                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oReport:SetTotalInLine(.F.)

If lSigaMdtps
	//********************* Secao 0 - Cliente
	oSection0 := TRSection():New (oReport, STR0035, {"TRB","SA1"} ) //"Cliente"
	oCell := TRCell():New(oSection0, "TRB->CLIENT", "TRB" , STR0035, "@!", nTa1 )  //"Cliente"
	oCell := TRCell():New(oSection0, "TRB->LOJA"   , "TRB" , STR0038, "@!", nTa1L  )  //"Loja"	
	oCell := TRCell():New(oSection0, "SA1->A1_NOME", "SA1" , STR0043, "@!", 40  )  //"Nome"
	TRPosition():New (oSection0, "SA1", 1, {|| xFilial("SA1") + TRB->CLIENT+TRB->LOJA } )
Endif

//********************* Secao 1 - Vacina
oSection1 := TRSection():New (oReport, STR0017, {"TRB","TL6","TL9"} ) //"Vacina"
oCell := TRCell():New(oSection1, "TRB->VACINA", "TRB" , STR0016, "@!", 10  )  //"Código Vacina"     
oCell := TRCell():New(oSection1, "TL6_NOMVAC" , "TL6" , STR0017, "@!", 30  )  //"Vacina"
oCell := TRCell():New(oSection1, "TL9_NUMCON" , "TL9" , STR0054, "@!", 10  )  //"Prog. de Vacina"
TRPosition():New (oSection1, "TL6", 1, {|| xFilial("TL6") + TRB->VACINA } )

//********************* Secao 2 - Funcionarios
oSection2 := TRSection():New (oReport,STR0018, {"TRB","TL9","TM0",cAlias,"SRJ"} ) //"Funcionários"
oCel2 := TRCell():New (oSection2, "TRB->NUMFIC", "TRB", STR0019, "@!", 09, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Ficha Médica"
oCel2 := TRCell():New (oSection2, "TM0_NOMFIC" , "TM0", STR0020, "@!", 25, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Nome"
oCel2 := TRCell():New (oSection2, cDescr       ,cAlias, STR0021, "@!", nSizeSI3, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Centro de Custo"
oCel2 := TRCell():New (oSection2, "RJ_DESC"    , "SRJ", STR0022, "@!", 20, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Função"
oCel2 := TRCell():New (oSection2, "TL9_DOSE"   , "TL9", STR0023, "@E 99", 02, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Dose"
oSection2:Cell("TL9_DOSE"):SetHeaderAlign("RIGHT")
oCel2 := TRCell():New (oSection2, "dData"      ,      , STR0024, "99/99/9999", 08, /*lPixel*/, {|| If( Empty(TL9->TL9_DTREAL), TL9->TL9_DTPREV, TL9->TL9_DTREAL ) } ) //"Data Vacina"
oCel2 := TRCell():New (oSection2, "TRB->APLICA", "TRB", STR0025, "@!", 35, /*lPixel*/, /*{|| code-block de impressao }*/ ) //"Foi Aplicada?"	

TRPosition():New (oSection2, "TL9" , 1, {|| xFilial("TL9")  + TRB->NUMFIC + DTOS(TRB->DTPREV) + TRB->VACINA } )
TRPosition():New (oSection2, "TM0" , 1, {|| xFilial("TM0")  + TRB->NUMFIC } )
TRPosition():New (oSection2, cAlias, 1, {|| xFilial(cAlias) + TRB->CC } )	
TRPosition():New (oSection2, "SRJ" , 1, {|| xFilial("SRJ")  + TRB->FUNCAO } )           	

oBreak1 := TRBreak():New(oSection1,oSection1:Cell("TRB->VACINA"),STR0026,.F.)  //"Total:"
TRFunction():New(oSection2:Cell("TRB->NUMFIC"),/*cId*/,"COUNT",oBreak1,/*cTitle*/,"999999",/*uFormula*/,.F./*lEndSection*/,.F./*lEndReport*/,.F./*lEndPage*/,/*oSection1*/)

Return oReport
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportPrint³ Autor ³Andre E. Perez Alvarez   ³ Data ³ 22/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o relatorio.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportPrint()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ReportDef                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Static Function ReportPrint()
	
Private cArqTrab
Private aVETINR := {} //Usado pela funcao que cria arq. temporario 

Processa( {|lEND| TRBgrava()}, STR0027, STR0028 ) //"Aguarde" ## "Processando os atendimentos..."

If lSigaMdtps

	dbSelectArea( "TRB" )
	dbSetOrder( 1 )
	dbGoTop()
	
	oReport:SetMeter( RecCount() ) 
		
	oSection1:Cell("TRB->VACINA"):Disable()
	
	While !oReport:Cancel() .AND.;
		  !Eof()                     		   
	    
		cCliente := TRB->CLIENT+TRB->LOJA
	    oSection0:Init() //-- Clientes
	    oSection0:PrintLine()		
		
		While !oReport:Cancel() .AND. !Eof() .AND. cCliente == TRB->CLIENT+TRB->LOJA
		    
		    cVacina := TRB->VACINA
		    
		    oSection1:Init() //-- Vacina
		    oSection1:PrintLine()
		    oSection2:Init() //-- Funcionarios
		
		    While !oReport:Cancel() .AND. !Eof() .AND. TRB->VACINA == cVacina .AND. cCliente == TRB->CLIENT+TRB->LOJA
		        
				oReport:IncMeter()  
				oSection2:PrintLine()
		    	
		    	dbSkip()
		    End
		    
		    oSection2:Finish()
		    oSection1:Finish()		
		End	    
		
		oSection0:Finish()				
	    
	End

Else

	dbSelectArea( "TRB" )
	dbSetOrder( 1 )
	dbGoTop()
	
	oReport:SetMeter( RecCount() ) 
	
	oSection1:Cell("TRB->VACINA"):Disable()
	
	While !oReport:Cancel() .AND.;
		  !Eof()                     		   
	    
	    cVacina := TRB->VACINA
	    
	    oSection1:Init() //-- Vacina
	    oSection1:PrintLine()
	    oSection2:Init() //-- Funcionarios
	
	    While !oReport:Cancel() 		  .AND.; 
	    	  !Eof()					  .AND.; 
	    	  TRB->VACINA == cVacina
	        
			oReport:IncMeter()  
			oSection2:PrintLine()
	    	
	    	dbSkip()
	    End
	    
	    oSection2:Finish()
	    oSection1:Finish()
	    
	End

Endif

dbSelectArea("TRB")
dbGotop()
If RecCount()==0
	MsgInfo(STR0034)  //"Não há nada para imprimir no relatório."
	NGDELETRB( "TRB", cArqTrab )  //Deleta o arquivo temporario fisicamente
	Return .F.
Endif
    
NGDELETRB( "TRB", cArqTrab )  //Deleta o arquivo temporario fisicamente

Return .T.        
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT900Vac  ³ Autor ³ Andre E. Perez Alvarez  ³ Data ³22/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a pergunta Ate Vacina.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT722Mot()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT900Vac()

If lSigaMdtps
	Return If( mv_par06==Replicate("Z",10), .T., ExistCPO('TL6',mv_par06) .AND. AteCodigo('TL6',mv_par05,mv_par06,10) )  
Else
	Return If( mv_par02==Replicate("Z",10), .T., ExistCPO('TL6',mv_par02) .AND. AteCodigo('TL6',mv_par01,mv_par02,10) )  
Endif
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT900Fic  ³ Autor ³ Andre E. Perez Alvarez  ³ Data ³22/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a pergunta Ate Ficha Medica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT900Fic()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT900Fic()

If lSigaMdtps
	Return If( mv_par08==Replicate("Z",09), .T., ExistCPO('TM0',mv_par08) .AND. AteCodigo('TM0',mv_par07,mv_par08,09) )  
Else
	Return If( mv_par04==Replicate("Z",09), .T., ExistCPO('TM0',mv_par04) .AND. AteCodigo('TM0',mv_par03,mv_par04,09) )  
Endif

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT900CC   ³ Autor ³ Andre E. Perez Alvarez  ³ Data ³22/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a pergunta Ate Centro de Custo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MDT900CC()                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Boolean                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MDTR900                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDT900CC()

Return If( mv_par06==Replicate("Z",nSizeSI3), .T., ExistCPO(cAlias,mv_par06) .AND. AteCodigo(cAlias,mv_par05,mv_par06,nSizeSI3) )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TRBgrava   ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 31/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa os registros de acordo com os parametros e grava   ³±±
±±³          ³ no arquivo temporario.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ReportPrint                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function TRBgrava()

Local cIndex := ""
Local cChave := ""
Local cFiltro
Local lCC
Local cSituac := ""

Local aDBF := {}
Local vIND := {}  

If lSigaMdtps
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra os registros da tabela TL9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	********************************
	dbSelectArea( "TL9" )
	dbSetOrder( 1 )
	
	cIndex := CriaTrab("TL9",.F.)
	cChave := IndexKey()	//"TL9_FILIAL + TL9_NUMFIC + DTOS(TL9_DTPREV) + TL9_VACINA"
	cFiltro := 'TL9->TL9_FILIAL =="' + xFilial("TL9")  + '".And.'
	cFiltro += 'TL9->TL9_VACINA >="' + MV_PAR05 + '".And.'
	cFiltro += 'TL9->TL9_VACINA <="' + MV_PAR06 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC >="' + MV_PAR07 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC <="' + MV_PAR08 + '".And.'
	If mv_par13 == 1  //Aplicadas
		cFiltro += 'TL9->TL9_INDVAC == "1" .And.'
	ElseIf mv_par13 == 2  //Pendentes
		cFiltro += '(TL9->TL9_INDVAC == "2" .Or. Empty(TL9->TL9_INDVAC)) .and. '
	ElseIf mv_par13 == 3  //Nao quer ser vacinado
		cFiltro += 'TL9->TL9_INDVAC == "3" .And.'
	Endif
	cFiltro += 'DtoS(TL9->TL9_DTPREV) >="' + DtoS(MV_PAR11) + '".And.'
	cFiltro += 'DtoS(TL9->TL9_DTPREV) <="' + DtoS(MV_PAR12) +  '"'
	
	INDREGUA("TL9", cIndex, cChave, , cFiltro, STR0029, .T.)  //"Filtrando os registros, aguarde..."
	nIndex := RetIndex("TL9")
	
	cExtIndex := OrdBagExt()
	
	dbSelectArea( "TL9" )
	#IFNDEF TOP
		dbSetIndex( cIndex + cExtIndex )
	#ENDIF
	
	********************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDBF :=	{ 	{ "CLIENT" , "C", nTa1 , 0 },;
	{ "LOJA"   , "C", nTa1L, 0 },;
	{ "VACINA" , "C", 10, 0 },;
	{ "NUMFIC" , "C", 09, 0 },;
	{ "CC"     , "C", nSizeSI3, 0 },;
	{ "FUNCAO" , "C", 05, 0 },;
	{ "DTPREV" , "D", 08, 0 },;
	{ "APLICA" , "C", 35, 0 } }
	
	Aadd( vIND, "CLIENT + LOJA + VACINA + NUMFIC + DtoS(DTPREV)" )  //Indices
	
	cArqTrab := NGCRIATRB( aDBF, vIND, "TRB" )  //Cria arquivo temporario
	
	********************************
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados no arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea( "TL9" )
	dbSetOrder( nIndex + 1 )
	dbGoTop()
	
	ProcRegua( 10 )
	
	While !oReport:Cancel() .And. !Eof()
		
		IncProc()
		
		dbSelectArea( "TM0" )
		dbSetOrder( 1 )
		dbSeek( xFilial("TM0") + TL9->TL9_NUMFIC )
		
		If TM0->(TM0_CLIENT+TM0_LOJA) < mv_par01+mv_par02 .or. TM0->(TM0_CLIENT+TM0_LOJA) > mv_par03+mv_par04
			dbSelectArea( "TL9" )
			dbSkip()
			Loop
		Endif
		
		lCC := .T.
		If !Empty(TM0->TM0_CC) .And. Empty(TM0->TM0_MAT)
			If (TM0->TM0_CC < mv_par09) .OR. (TM0->TM0_CC > mv_par10)
				dbSelectArea( "TL9" )
				dbSkip()
				Loop
			Endif
			lCC := .F.
		Endif
		
		DbSelectArea( "SRA" )
		DbSetOrder( 1 )
		DbSeek( xFilial("SRA") + TM0->TM0_MAT )
		
		If lCC .And. ( (SRA->RA_CC < mv_par09) .OR. (SRA->RA_CC > mv_par10) )
			dbSelectArea( "TL9" )
			dbSkip()
			Loop
		Endif
		
		//-------------------------------------------------------------
		// Filtro pela situação do funcionário.
		//-------------------------------------------------------------
		cSituac := If( Empty( MV_PAR14 ),Space(1),AllTrim( MV_PAR14 ) )
		If cSituac != "ZZZZZZ" .And. SRA->RA_SITFOLH != cSituac
			DbSelectArea("TL9")
			DbSkip()
			Loop									
		EndIf
		
		TRB->(dbAppend())
		TRB->CLIENT := TM0->TM0_CLIENT
		TRB->LOJA   := TM0->TM0_LOJA
		TRB->VACINA := TL9->TL9_VACINA
		TRB->NUMFIC := TL9->TL9_NUMFIC
		If !lCC
			TRB->CC := TM0->TM0_CC
		Else
			TRB->CC := SRA->RA_CC
		Endif
		TRB->FUNCAO := SRA->RA_CODFUNC
		TRB->DTPREV := TL9->TL9_DTPREV
		If lIndVac
			If TL9->TL9_INDVAC == "1"
				TRB->APLICA := STR0049 //"SIM"
			ElseiF TL9->TL9_INDVAC == "2" .or. Empty(TL9->TL9_INDVAC)
				TRB->APLICA := STR0050 //"NÃO"
			ElseIf TL9->TL9_INDVAC == "3"
				TRB->APLICA := STR0051 //"FUNCIONÁRIO NÃO QUER SER VACINADO"
			Else
				TRB->APLICA := ""
			Endif
		Else
			TRB->APLICA := If( Empty(TL9->TL9_DTREAL), STR0050, STR0049 ) //"NÃO"###"SIM"
		Endif
		
		dbSelectArea( "TL9" )
		dbSkip()
	End
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra os registros da tabela TL9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	********************************
	dbSelectArea( "TL9" )
	dbSetOrder( 1 )
	
	cIndex := CriaTrab("TL9",.F.)
	cChave := IndexKey()	//"TL9_FILIAL + TL9_NUMFIC + DTOS(TL9_DTPREV) + TL9_VACINA"
	cFiltro := 'TL9->TL9_FILIAL =="' + xFilial("TL9")  + '".And.'
	cFiltro += 'TL9->TL9_VACINA >="' + MV_PAR01 + '".And.'
	cFiltro += 'TL9->TL9_VACINA <="' + MV_PAR02 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC >="' + MV_PAR03 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC <="' + MV_PAR04 + '".And.'
	If mv_par09 == 1  //Aplicadas
		cFiltro += 'TL9->TL9_INDVAC == "1" .And. '
	ElseIf mv_par09 == 2  //Pendentes
		cFiltro += '(TL9->TL9_INDVAC == "2" .Or. Empty(TL9->TL9_INDVAC)) .and. '
	ElseIf mv_par09 == 3  //Nao quer ser vacinado
		cFiltro += 'TL9->TL9_INDVAC == "3" .And. '
	Endif
	cFiltro += 'DtoS(TL9->TL9_DTPREV) >="' + DtoS(MV_PAR07) + '".And.'
	cFiltro += 'DtoS(TL9->TL9_DTPREV) <="' + DtoS(MV_PAR08) +  '"'
	
	INDREGUA("TL9", cIndex, cChave, , cFiltro, STR0029, .T.)  //"Filtrando os registros, aguarde..."
	nIndex := RetIndex("TL9")
	
	cExtIndex := OrdBagExt()
	
	dbSelectArea( "TL9" )
	#IFNDEF TOP
		dbSetIndex( cIndex + cExtIndex )
	#ENDIF
	
	********************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDBF :=	{ 	{ "VACINA" , "C", 10, 0 },;
	{ "NUMFIC" , "C", 09, 0 },;
	{ "CC"     , "C", nSizeSI3, 0 },;
	{ "FUNCAO" , "C", 05, 0 },;
	{ "DTPREV" , "D", 08, 0 },;
	{ "APLICA" , "C", 35, 0 } }
	
	Aadd( vIND, "VACINA + NUMFIC + DtoS(DTPREV)" )  //Indices
	
	cArqTrab := NGCRIATRB( aDBF, vIND, "TRB" )  //Cria arquivo temporario
	
	********************************
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados no arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea( "TL9" )
	dbSetOrder( nIndex + 1 )
	dbGoTop()
	
	ProcRegua( 10 )
	
	While !oReport:Cancel() .AND.;
		!Eof()
		
		IncProc()
		
		dbSelectArea( "TM0" )
		dbSetOrder( 1 )
		dbSeek( xFilial("TM0") + TL9->TL9_NUMFIC )
		
		lCC := .T.
		If !Empty(TM0->TM0_CC) .And. Empty(TM0->TM0_MAT)
			If (TM0->TM0_CC < mv_par05) .OR. (TM0->TM0_CC > mv_par06)
				dbSelectArea( "TL9" )
				dbSkip()
				Loop
			Endif
			lCC := .F.
		Endif
		
		DbSelectArea( "SRA" )
		DbSetOrder( 1 )
		DbSeek( xFilial("SRA") + TM0->TM0_MAT )
		
		If lCC .And. ( (SRA->RA_CC < mv_par05) .OR. (SRA->RA_CC > mv_par06) )
			DbSelectArea( "TL9" )
			DbSkip()
			Loop
		Endif
		
		//-------------------------------------------------------------
		// Filtro pela situação do funcionário.
		//-------------------------------------------------------------
		cSituac := If( Empty( MV_PAR10 ),Space(1),AllTrim( MV_PAR10 ) )
		If cSituac != "ZZZZZZ" .And. SRA->RA_SITFOLH != cSituac
			DbSelectArea("TL9")
			DbSkip()
			Loop									
		EndIf		
		
		TRB->(dbAppend())
		TRB->VACINA := TL9->TL9_VACINA
		TRB->NUMFIC := TL9->TL9_NUMFIC
		If !lCC
			TRB->CC := TM0->TM0_CC
		Else
			TRB->CC := SRA->RA_CC
		Endif
		TRB->FUNCAO := SRA->RA_CODFUNC
		TRB->DTPREV := TL9->TL9_DTPREV
		If lIndVac
			If TL9->TL9_INDVAC == "1"
				TRB->APLICA := STR0049 //"SIM"
			ElseiF TL9->TL9_INDVAC == "2" .OR. EMPTY(TL9->TL9_INDVAC)
				TRB->APLICA := STR0050 //"NÃO"
			ElseIf TL9->TL9_INDVAC == "3"
				TRB->APLICA := STR0051 //"FUNCIONÁRIO NÃO QUER SER VACINADO"
			Else
				TRB->APLICA := ""
			Endif
		Else
			TRB->APLICA := If( Empty(TL9->TL9_DTREAL), STR0050, STR0049 ) //"NÃO"###"SIM"
		Endif
		
		dbSelectArea( "TL9" )
		dbSkip()
	End
	
Endif

dbCloseArea()
Ferase( cIndex + cExtIndex ) // Deleta indice

Return .T.     
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR900R3³ Autor ³ Marcio Costa          ³ Data ³ 12.01.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio demonstrativo dos custos dos exames por fornecedor³±±
±±³          ³Sera considerado para o relatorio todos os exames do tipo   ³±± 
±±³          ³ocupacional realizados no periodo solicitado. O Programa    ³±± 
±±³          ³le a tabela de Exames do Funcionario (TM5), e para cada exa-³±± 
±±³          ³realizado, o programa busca o valor na tabela precos (TMD), ³±±
±±³          ³com base no fornecedor e na data de realizacao do exame.    ³±±
±±³          ³O relatorio saira classificado por fornecedor  e por        ³±± 
±±³          ³exame, acumulando os valores por exame.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MDTR900R3(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function MDTR900R3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL wnrel   := "MDTR900"
LOCAL cDesc1  := STR0013  //"Vacinação por Período."
LOCAL cDesc2  := STR0014  //"Relatório que lista os funcionários que deverão ser vacinados no período informado."
LOCAL cDesc3  := ""
LOCAL cString := "TL9"

PRIVATE nomeprog := "MDTR900"
PRIVATE tamanho  := "G"
PRIVATE aReturn  := { STR0030, 1,STR0031, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
PRIVATE titulo   := STR0013   //"Vacinação por Período."
PRIVATE ntipo    := 0
PRIVATE nLastKey := 0
PRIVATE cabec1, cabec2
PRIVATE nValforn := 0.00
PRIVATE lContinua := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(AllTrim(cPerg),.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01             // De  Fornecedor                       ³
//³ mv_par02             // Ate Fornecedor                       ³
//³ mv_par03             // De Exame                             ³
//³ mv_par04             // Ate Exame                            ³
//³ mv_par05             // De Dt. Realizacao                    ³
//³ mv_par06             // Ate Dt. Realizacao                   ³
//³ mv_par07             // De C.C                               ³
//³ mv_par08             // Ate C.C                              ³
//³ mv_par09             // Imprimir relatorio:                  ³
//³                           Sintetico                          ³
//³                           Analitico                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="MDTR900"
wnrel:=SetPrint(cString,wnrel,AllTrim(cPerg),titulo,cDesc1,cDesc2,cDesc3,.F.,"")

If nLastKey = 27
   Set Filter To
   Return
Endif

SetDefault(aReturn,cString)
RptStatus({|lEnd| R900Imp(@lEnd,wnRel,titulo,tamanho)},titulo)

Return NIL                 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R900Imp  ³ Autor ³                       ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada do Relat¢rio                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR900                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function R900Imp(lEnd,wnRel,titulo,tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cRodaTxt := ""
LOCAL nCntImpr := 0
Local cArqTrab

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para controle do cursor de progressao do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nTotRegs := 0 ,nMult := 1 ,nPosAnt := 4 ,nPosAtu := 4 ,nPosCnt := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE li := 80 ,m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


cabec1 := STR0032  //"Vacina                           Prog. de Vacina"
cabec2 := STR0033  //"   Ficha Médica  Nome                                      Centro de Custo                           Função                                    Dose   Data Vacina   Foi Aplicada?"

/*
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        160       170       180
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Vacina                           Prog. de Vacina
   Ficha Médica  Nome                                      Centro de Custo                           Função                                    Dose   Data Vacina   Foi Aplicada? 
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

xxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   
   123456789  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  1234567890123456789012345678901234567890  xx     xx/xx/xxxx   SIM               

Total:       xxxx
*/

Private aVETINR := {} //Usado pela funcao que cria arq. temporario 

Processa({|lEND| TRB2grava(@lEnd)},STR0027, STR0028)  //"Aguarde" ## "Processando os atendimentos..."

If lSigaMdtps

	dbSelectArea("TRB")
	dbGotop()
	ProcRegua(LastRec())
	While !Eof()
	
		cCliente := TRB->CLIENT+TRB->LOJA
		SomaLinha()	
		@ Li,000 Psay STR0044 + Alltrim(TRB->CLIENT) + " - " + TRB->LOJA + " - " + NGSEEK("SA1",TRB->CLIENT+TRB->LOJA,1,"SA1->A1_NOME")  //"Cliente/Loja: "
		SomaLinha()
		
		While !eof() .and. cCliente = TRB->CLIENT+TRB->LOJA
		
			cVacina := TRB->VACINA
			nTotal := 0	
			SomaLinha()	
			@ Li,000 PSay TRB->NOMVAC
			SomaLinha()
			SomaLinha()	
			While !Eof() .AND. TRB->VACINA == cVacina .and. cCliente = TRB->CLIENT+TRB->LOJA
		
				IncProc()
				@ Li,003 PSay TRB->NUMFIC
				@ Li,017 PSay TRB->NOMFIC   
				@ Li,059 PSay TRB->NOMECC
				@ Li,101 PSay TRB->NOFUNC
				@ Li,143 PSay TRB->DOSE
				@ Li,150 PSay TRB->DTPREV  Picture "99/99/99"
				@ Li,164 PSay TRB->APLICA
		
				SomaLinha()
		
				nTotal ++
				dbSelectArea("TRB")
				dbSkip()
		
			EndDo 
			SomaLinha()	
			@ Li,000 PSay STR0026 //"Total:"
			@ Li,008 PSay nTotal Picture "@E 9,999,999"
			SomaLinha()
		
		End
		SomaLinha()
		@ Li,000 PSAY __PrtThinLine()
			
	EndDo

Else

	dbSelectArea("TRB")
	dbGotop()
	ProcRegua(LastRec())
	While !Eof()
	
		cVacina := TRB->VACINA
		nTotal := 0	
		SomaLinha()	
		@ Li,000 PSay TRB->NOMVAC
		@ Li,034 PSay TRB->NUMCON
		SomaLinha()
		SomaLinha()	
		While !Eof() .AND. TRB->VACINA == cVacina
	
			IncProc()
			@ Li,003 PSay TRB->NUMFIC
			@ Li,017 PSay TRB->NOMFIC   
			@ Li,059 PSay TRB->NOMECC
			@ Li,101 PSay TRB->NOFUNC
			@ Li,143 PSay TRB->DOSE
			@ Li,150 PSay TRB->DTPREV  Picture "99/99/99"
			@ Li,164 PSay TRB->APLICA
	
			SomaLinha()
	
			nTotal ++
			dbSelectArea("TRB")
			dbSkip()
	
		EndDo 
		SomaLinha()	
		@ Li,000 PSay STR0026 //"Total:"
		@ Li,008 PSay nTotal Picture "@E 9,999,999"
		SomaLinha()	
	
	EndDo
	
Endif

dbSelectArea("TRB")
dbGotop()
If RecCount()==0
	MsgInfo(STR0034)  //"Não há nada para imprimir no relatório."
	Use        
	RetIndex("TL9")	
	Set Filter To
	Return .F.
Endif

Roda(nCntImpr,cRodaTxt,Tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve a condicao original do arquivo principal             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("TL9")
Set Filter To
Set device to Screen
If aReturn[5] = 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
Endif
MS_FLUSH()

dbSelectArea("TRB")
USE

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TRB2grava  ³ Autor ³ Andre E. Perez Alvarez³ Data ³ 31/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa os registros de acordo com os parametros e grava   ³±±
±±³          ³ no arquivo temporario.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ReportPrint                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function TRB2grava()

Local cIndex := ""
Local cChave := ""
Local cFiltro
Local lCC
Local cSituac := ""

Local aDBF := {}
Local vIND := {}

If lSigaMdtps
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra os registros da tabela TL9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	********************************
	dbSelectArea( "TL9" )
	dbSetOrder( 1 )
	
	cIndex := CriaTrab("TL9",.F.)
	cChave := IndexKey()	//"TL9_FILIAL + TL9_NUMFIC + DTOS(TL9_DTPREV) + TL9_VACINA"
	cFiltro := 'TL9->TL9_FILIAL =="' + xFilial("TL9")  + '".And.'
	cFiltro += 'TL9->TL9_VACINA >="' + MV_PAR05 + '".And.'
	cFiltro += 'TL9->TL9_VACINA <="' + MV_PAR06 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC >="' + MV_PAR07 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC <="' + MV_PAR08 + '".And.'
	If mv_par13 == 1  //Aplicadas
		cFiltro += 'TL9->TL9_INDVAC == "1" .And.'
	ElseIf mv_par13 == 2  //Pendentes
		cFiltro += '(TL9->TL9_INDVAC == "2" .Or. Empty(TL9->TL9_INDVAC)) .and. '
	ElseIf mv_par13 == 3  //Nao quer ser vacinado
		cFiltro += 'TL9->TL9_INDVAC == "3" .And.'
	Endif
	cFiltro += 'DtoS(TL9->TL9_DTPREV) >="' + DtoS(MV_PAR11) + '".And.'
	cFiltro += 'DtoS(TL9->TL9_DTPREV) <="' + DtoS(MV_PAR12) +  '"'
	
	
	INDREGUA("TL9", cIndex, cChave, , cFiltro, STR0029, .T.)  //"Filtrando os registros, aguarde..."
	nIndex := RetIndex("TL9")
	
	cExtIndex := OrdBagExt()
	
	dbSelectArea( "TL9" )
	#IFNDEF TOP
		dbSetIndex( cIndex + cExtIndex )
	#ENDIF
	
	********************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDBF :=	{ 	{ "CLIENT" , "C", nTa1, 0 },;
	{ "LOJA"   , "C", nTa1L, 0 },;
	{ "VACINA" , "C", 10, 0 },;
	{ "NOMVAC" , "C", 40, 0 },;
	{ "NUMFIC" , "C", 09, 0 },;
	{ "NOMFIC" , "C", 40, 0 },;
	{ "CC"     , "C", nSizeSI3, 0 },;
	{ "NOMECC" , "C", 40, 0 },;
	{ "FUNCAO" , "C", 05, 0 },;
	{ "NOFUNC" , "C", 40, 0 },;
	{ "DOSE"   , "C", 02, 0 },;
	{ "DTPREV" , "D", 08, 0 },;
	{ "APLICA" , "C", 35, 0 } }
	
	Aadd( vIND, "CLIENT + LOJA + VACINA + NUMFIC + DtoS(DTPREV)" )  //Indices
	
	cArqTrab := NGCRIATRB( aDBF, vIND, "TRB" )  //Cria arquivo temporario
	
	********************************
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados no arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea( "TL9" )
	dbSetOrder( nIndex + 1 )
	dbGoTop()
	
	ProcRegua( 10 )
	
	While !Eof()
		
		IncProc()
		
		dbSelectArea( "TM0" )
		dbSetOrder( 1 )
		dbSeek( xFilial("TM0") + TL9->TL9_NUMFIC )
		
		If TM0->(TM0_CLIENT+TM0_LOJA) < mv_par01+mv_par02 .or. TM0->(TM0_CLIENT+TM0_LOJA) > mv_par03+mv_par04
			dbSelectArea( "TL9" )
			dbSkip()
			Loop
		Endif
		
		lCC := .T.
		If !Empty(TM0->TM0_CC) .And. Empty(TM0->TM0_MAT)
			If (TM0->TM0_CC < mv_par09) .OR. (TM0->TM0_CC > mv_par10)
				dbSelectArea( "TL9" )
				dbSkip()
				Loop
			Endif
			lCC := .F.
		Endif
		
		DbSelectArea( "SRA" )
		DbSetOrder( 1 )
		DbSeek( xFilial("SRA") + TM0->TM0_MAT )
		
		If lCC .And. ( (SRA->RA_CC < mv_par09) .OR. (SRA->RA_CC > mv_par10) )
			dbSelectArea( "TL9" )
			dbSkip()
			Loop
		Endif
		
		//-------------------------------------------------------------
		// Filtro pela situação do funcionário.
		//-------------------------------------------------------------
		cSituac := If( Empty( MV_PAR14 ),Space(1),AllTrim( MV_PAR14 ) )
		If cSituac != "ZZZZZZ" .And. SRA->RA_SITFOLH != cSituac
			DbSelectArea("TL9")
			DbSkip()
			Loop									
		EndIf
		
		TRB->(dbAppend())
		TRB->CLIENT := TM0->TM0_CLIENT
		TRB->LOJA   := TM0->TM0_LOJA
		TRB->VACINA := TL9->TL9_VACINA
		TRB->NOMVAC := NGSEEK("TL6",TL9->TL9_VACINA,1,"TL6->TL6_NOMVAC")
		TRB->NUMFIC := TL9->TL9_NUMFIC
		TRB->NOMFIC := NGSEEK("TM0",TL9->TL9_NUMFIC,1,"TM0->TM0_NOMFIC")
		If !lCC
			TRB->CC := TM0->TM0_CC
		Else
			TRB->CC := SRA->RA_CC
		Endif
		TRB->NOMECC := NGSEEK(cAlias,TRB->CC,1,cDescr)
		TRB->FUNCAO := SRA->RA_CODFUNC
		TRB->NOFUNC := NGSEEK("SRJ",SRA->RA_CODFUNC,1,"SRJ->RJ_DESC")
		TRB->DOSE   := TL9->TL9_DOSE
		TRB->DTPREV := TL9->TL9_DTPREV
		If lIndVac
			If TL9->TL9_INDVAC == "1"
				TRB->APLICA := STR0049 //"SIM"
			ElseiF TL9->TL9_INDVAC == "2" .OR. EMPTY(TL9->TL9_INDVAC)
				TRB->APLICA := STR0050 //"NÃO"
			ElseIf TL9->TL9_INDVAC == "3"
				TRB->APLICA := STR0051 //"FUNCIONÁRIO NÃO QUER SER VACINADO"
			Else
				TRB->APLICA := ""
			Endif
		Else
			TRB->APLICA := If( Empty(TL9->TL9_DTREAL), STR0050, STR0049 ) //"NÃO"###"SIM"
		Endif
		
		dbSelectArea( "TL9" )
		dbSkip()
	End
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra os registros da tabela TL9³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	********************************
	dbSelectArea( "TL9" )
	dbSetOrder( 1 )
	
	cIndex := CriaTrab("TL9",.F.)
	cChave := IndexKey()	//"TL9_FILIAL + TL9_NUMFIC + DTOS(TL9_DTPREV) + TL9_VACINA"
	cFiltro := 'TL9->TL9_FILIAL =="' + xFilial("TL9")  + '".And.'
	cFiltro += 'TL9->TL9_VACINA >="' + MV_PAR01 + '".And.'
	cFiltro += 'TL9->TL9_VACINA <="' + MV_PAR02 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC >="' + MV_PAR03 + '".And.'
	cFiltro += 'TL9->TL9_NUMFIC <="' + MV_PAR04 + '".And.'
	If mv_par09 == 1  //Aplicadas
		cFiltro += 'TL9->TL9_INDVAC == "1" .And.'
	ElseIf mv_par09 == 2  //Pendentes
		cFiltro += '(TL9->TL9_INDVAC == "2" .Or. Empty(TL9->TL9_INDVAC)) .and. '
	ElseIf mv_par09 == 3  //Nao quer ser vacinado
		cFiltro += 'TL9->TL9_INDVAC == "3" .And.'
	Endif
	cFiltro += 'DtoS(TL9->TL9_DTPREV) >="' + DtoS(MV_PAR07) + '".And.'
	cFiltro += 'DtoS(TL9->TL9_DTPREV) <="' + DtoS(MV_PAR08) +  '"'
	
	
	INDREGUA("TL9", cIndex, cChave, , cFiltro, STR0029, .T.)  //"Filtrando os registros, aguarde..."
	nIndex := RetIndex("TL9")
	
	cExtIndex := OrdBagExt()
	
	dbSelectArea( "TL9" )
	#IFNDEF TOP
		dbSetIndex( cIndex + cExtIndex )
	#ENDIF
	
	********************************
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDBF :=	{ 	{ "VACINA" , "C", 10, 0 },;
	{ "NOMVAC" , "C", 40, 0 },;
	{ "NUMFIC" , "C", 09, 0 },;
	{ "NOMFIC" , "C", 40, 0 },;
	{ "CC"     , "C", nSizeSI3, 0 },;
	{ "NOMECC" , "C", 40, 0 },;
	{ "FUNCAO" , "C", 05, 0 },;
	{ "NOFUNC" , "C", 40, 0 },;
	{ "DOSE"   , "C", 02, 0 },;
	{ "DTPREV" , "D", 08, 0 },;
	{ "APLICA" , "C", 35, 0 },;
	{ "NUMCON" , "C", 10, 0 } }
	
	Aadd( vIND, "VACINA + NUMFIC + DtoS(DTPREV)" )  //Indices
	
	cArqTrab := NGCRIATRB( aDBF, vIND, "TRB" )  //Cria arquivo temporario
	
	********************************
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava os dados no arquivo temporario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea( "TL9" )
	dbSetOrder( nIndex + 1 )
	dbGoTop()
	
	ProcRegua( 10 )
	
	While !Eof()
		
		IncProc()
		
		dbSelectArea( "TM0" )
		dbSetOrder( 1 )
		dbSeek( xFilial("TM0") + TL9->TL9_NUMFIC )
		
		lCC := .T.
		If !Empty(TM0->TM0_CC) .And. Empty(TM0->TM0_MAT)
			If (TM0->TM0_CC < mv_par05) .OR. (TM0->TM0_CC > mv_par06)
				dbSelectArea( "TL9" )
				dbSkip()
				Loop
			Endif
			lCC := .F.
		Endif
				
		DbSelectArea( "SRA" )
		DbSetOrder( 1 )
		DbSeek( xFilial("SRA") + TM0->TM0_MAT )
		
		If lCC .And. ( (SRA->RA_CC < mv_par05) .OR. (SRA->RA_CC > mv_par06) )
			DbSelectArea( "TL9" )
			DbSkip()
			Loop
		Endif
		
		//-------------------------------------------------------------
		// Filtro pela situação do funcionário.
		//-------------------------------------------------------------
		cSituac := If( Empty( mv_par10 ),Space(1),AllTrim( MV_PAR10 ) )
		If cSituac != "ZZZZZZ" .And. SRA->RA_SITFOLH != cSituac
			DbSelectArea("TL9")
			DbSkip()
			Loop									
		EndIf
		
		TRB->(dbAppend())
		TRB->VACINA := TL9->TL9_VACINA
		TRB->NOMVAC := NGSEEK("TL6",TL9->TL9_VACINA,1,"TL6->TL6_NOMVAC")
		TRB->NUMFIC := TL9->TL9_NUMFIC
		TRB->NOMFIC := NGSEEK("TM0",TL9->TL9_NUMFIC,1,"TM0->TM0_NOMFIC")
		If !lCC
			TRB->CC := TM0->TM0_CC
		Else
			TRB->CC := SRA->RA_CC
		Endif
		TRB->NOMECC := NGSEEK(cAlias,TRB->CC,1,cDescr)
		TRB->FUNCAO := SRA->RA_CODFUNC
		TRB->NOFUNC := NGSEEK("SRJ",SRA->RA_CODFUNC,1,"SRJ->RJ_DESC")
		TRB->DOSE   := TL9->TL9_DOSE
		TRB->DTPREV := TL9->TL9_DTPREV

		TRB->NUMCON := NGSEEK("TLE",TL9->TL9_NUMCON,1,"TLE->TLE_NUMCON")
		
		If lIndVac
			If TL9->TL9_INDVAC == "1"
				TRB->APLICA := STR0049 //"SIM"
			ElseiF TL9->TL9_INDVAC == "2" .OR. EMPTY(TL9->TL9_INDVAC)
				TRB->APLICA := STR0050 //"NÃO"
			ElseIf TL9->TL9_INDVAC == "3"
				TRB->APLICA := STR0051 //"FUNCIONÁRIO NÃO QUER SER VACINADO"
			Else
				TRB->APLICA := ""
			Endif
		Else
			TRB->APLICA := If( Empty(TL9->TL9_DTREAL), STR0050, STR0049 ) //"NÃO"###"SIM"
		Endif
		
		dbSelectArea( "TL9" )
		dbSkip()
	End
	
Endif

dbCloseArea()
Ferase( cIndex + cExtIndex ) // Deleta indice

Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ SomaLinha³ Autor ³ Inacio Luiz Kolling   ³ Data ³   /06/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Incrementa Linha e Controla Salto de Pagina                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ SomaLinha()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTR405                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function Somalinha()
    Li++
    If Li > 58
        Cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
    EndIf
Return

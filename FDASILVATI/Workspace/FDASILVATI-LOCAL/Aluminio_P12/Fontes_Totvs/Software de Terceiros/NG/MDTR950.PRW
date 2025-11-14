#INCLUDE "MDTR950.ch"
#Include "Protheus.ch"

#DEFINE _nVERSAO 5 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTR950    ³ Autor ³ Denis Hyroshi de Souza  ³ Data ³12/07/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Programacao de Eventos da SIPAT                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MDTR950()                                                       ³±±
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
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±³              ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 
Function MDTR950()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Private nomeprog := "MDTR950"
Private titulo   := STR0001 //"Relatório da Programação de Eventos da SIPAT"
Private cPerg    := "MDTR950   "

lSigaMdtPS := If( SuperGetMv("MV_MDTPS",.F.,"N") == "S", .t. , .f. )


/* Perguntas
MDTR950   ¦01      ¦De  SIPAT ?
MDTR950   ¦02      ¦Ate SIPAT ?
MDTR950   ¦03      ¦De  Mandato CIPA ?
MDTR950   ¦04      ¦Ate Mandato CIPA ?
MDTR950   ¦05      ¦De  Data Evento ?
MDTR950   ¦06      ¦Ate Data Evento ?
MDTR950   ¦07      ¦Exibir Detalhes do Evento ?
MDTR950   ¦08      ¦Tipo de ImpressÒo ?
*/

If lSigaMdtps
	/* Perguntas
	           01       De Cliente ?
	           02       Loja
               03       Até Cliente?
               04       Loja
	MDTR950   ¦05      ¦De  SIPAT ?
	MDTR950   ¦06      ¦Ate SIPAT ?
	MDTR950   ¦07      ¦De  Mandato CIPA ?
	MDTR950   ¦08      ¦Ate Mandato CIPA ?
	MDTR950   ¦09      ¦De  Data Evento ?
	MDTR950   ¦10      ¦Ate Data Evento ?
	MDTR950   ¦11      ¦Exibir Detalhes do Evento ?
	MDTR950   ¦12      ¦Tipo de Impressão ?
	*/

	cPerg    :=  "MDTR950PS "
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg)
		MdtCopyX1("MDTR950","MDTR950PS")
	Endif

	nTa1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
	nTa1L := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
	nSizeTD := nTa1+nTa1L
	
	dbSelectArea("SX1")
	dbSetOrder(01)

	If Dbseek(cPerg) 	//Se ja existir perguntas p/ esse programa

		Dbseek(cPerg+"08")
		If AllTrim(SX1->X1_PERGUNT)	== STR0018 //"Tipo de Impressão ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "12"
			SX1->X1_VARIAVL := "mv_chc"
			SX1->X1_VAR01   := "mv_par12"
			MsUnLock("SX1")
		Endif             
		
		Dbseek(cPerg+"07")
		If AllTrim(SX1->X1_PERGUNT)	== STR0019 //"Exibir Detalhes do Evento ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "11"
			SX1->X1_VARIAVL := "mv_chb"
			SX1->X1_VAR01   := "mv_par11"
			MsUnLock("SX1")
		Endif             
		
		Dbseek(cPerg+"06")
		If AllTrim(SX1->X1_PERGUNT)	== STR0020 //"Ate Data Evento ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "10"
			SX1->X1_VARIAVL := "mv_cha"
			SX1->X1_VAR01   := "mv_par10"
			SX1->X1_VALID   := 'Naovazio() .and. Mv_par10 >= Mv_par09'
			MsUnLock("SX1")
		Endif             
		
		Dbseek(cPerg+"05")
		If AllTrim(SX1->X1_PERGUNT)	== STR0021 //"De  Data Evento ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "09"
			SX1->X1_VARIAVL := "mv_ch9"
			SX1->X1_VAR01   := "mv_par09"
			MsUnLock("SX1")
		Endif             							
	
		Dbseek(cPerg+"04")
		If AllTrim(SX1->X1_PERGUNT)	== STR0022 //"Ate Mandato CIPA ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "08"
			SX1->X1_VARIAVL := "mv_ch8"
			SX1->X1_VAR01   := "mv_par08"
			SX1->X1_VALID   := "ValAte2(Mv_par07,Mv_par08,'TNN','TNN_MANDAT',1)" 
			SX1->X1_F3		:= "TNN845"
			SX1->X1_CNT01   := Replicate("Z",6)
			MsUnLock("SX1")
		Endif             	
	
		Dbseek(cPerg+"03")
		If AllTrim(SX1->X1_PERGUNT)	== STR0023 //"De  Mandato CIPA ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "07"
			SX1->X1_VARIAVL := "mv_ch7"
			SX1->X1_VAR01   := "mv_par07"
			SX1->X1_VALID   := "If(Empty(mv_par07),.T.,ExistCPO('TNN',mv_par07,1))"
			SX1->X1_F3		:= "TNN845"			
			MsUnLock("SX1")
		Endif             
	
		Dbseek(cPerg+"02")
		If AllTrim(SX1->X1_PERGUNT)	== STR0024 //"Ate SIPAT ?"
			RecLock("SX1",.F.)	
			SX1->X1_ORDEM   := "06"
			SX1->X1_VARIAVL := "mv_ch6"
			SX1->X1_VAR01   := "mv_par06"				
			SX1->X1_VALID   := "ValAte2(Mv_par05,Mv_par06,'TLH','TLH_SIPAT',1)"
			SX1->X1_F3      := "TLH001"
			SX1->X1_CNT01   := Replicate("Z",6)			
			MsUnLock("SX1")
		Endif			
		
		Dbseek(cPerg+"01")
		If AllTrim(SX1->X1_PERGUNT)	== STR0025 //"De  SIPAT ?"
			RecLock("SX1",.F.)
			SX1->X1_ORDEM   := "05"
			SX1->X1_VARIAVL := "mv_ch5"
			SX1->X1_VAR01   := "mv_par05"
			SX1->X1_VALID   := "If(Empty(mv_par05),.t.,ExistCpo('TLH',mv_par05))"
			SX1->X1_F3      := "TLH001"
			MsUnLock("SX1")
		Endif             
			
		nTa1 := If((TAMSX3("A1_COD")[1]) < 1,6,(TAMSX3("A1_COD")[1]))
		nTa1L := If((TAMSX3("A1_LOJA")[1]) < 1,2,(TAMSX3("A1_LOJA")[1]))
		nSizeTD := nTa1+nTa1L
	
		If !Dbseek(cPerg+"01")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "01"
		   SX1->X1_PERGUNT := STR0026 //"De Cliente ?"
		   SX1->X1_VARIAVL := "mv_ch1"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(1,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par01"
		   SX1->X1_F3      := "SA1"
		   MsUnLock("SX1")
		Endif
		If !Dbseek(cPerg+"02")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "02"
		   SX1->X1_PERGUNT := STR0027 //"Loja"
		   SX1->X1_VARIAVL := "mv_ch2"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1L
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(3,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par02"
		   MsUnLock("SX1")
		Endif
		If !Dbseek(cPerg+"03")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "03"
		   SX1->X1_PERGUNT := STR0028 //"Até Cliente ?"
		   SX1->X1_VARIAVL := "mv_ch3"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(2,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par03"
		   SX1->X1_CNT01   := Replicate("Z",nTa1)
		   SX1->X1_F3      := "SA1"
		   MsUnLock("SX1")
		Endif
		If !Dbseek(cPerg+"04")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "04"
		   SX1->X1_PERGUNT := STR0027 //"Loja"
		   SX1->X1_VARIAVL := "mv_ch4"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1L
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(4,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par04"
		   SX1->X1_CNT01   := Replicate("Z",nTa1L)
		   MsUnLock("SX1")
		Endif		

		If dbSeek(cPerg+"08") .and. AllTrim(SX1->X1_VALID) != "ValAte2(Mv_par07,Mv_par08,'TNN','TNN_MANDAT',1)" 
			RecLock("SX1",.F.)
			SX1->X1_VALID := "ValAte2(Mv_par07,Mv_par08,'TNN','TNN_MANDAT',1)"
			MsUnLock("SX1")
		Endif
		If dbSeek(cPerg+"07") .and. AllTrim(SX1->X1_VALID) != "If(Empty(mv_par07),.T.,ExistCPO('TNN',mv_par07,1))"
			RecLock("SX1",.F.)
			SX1->X1_VALID := "If(Empty(mv_par07),.T.,ExistCPO('TNN',mv_par07,1))"
			MsUnLock("SX1")
		Endif             
	
	Else  //Se nao existem perguntas para esse programa
	   
		If !Dbseek(cPerg+"01")		
			RecLock("SX1",.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "01"
			SX1->X1_PERGUNT := STR0026 //"De Cliente ?"
			SX1->X1_VARIAVL := "mv_ch1"
			SX1->X1_TIPO    := "C"
			SX1->X1_TAMANHO := nTa1
			SX1->X1_GSC     := "G"
			SX1->X1_VALID   := "ValCli(1,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
			SX1->X1_VAR01   := "mv_par01"
			SX1->X1_F3      := "SA1"
			MsUnLock("SX1")
		Endif
	   
		If !Dbseek(cPerg+"02")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "02"
		   SX1->X1_PERGUNT := STR0027 //"Loja"
		   SX1->X1_VARIAVL := "mv_ch2"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1L
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(3,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par02"
		   MsUnLock("SX1")
		Endif
		If !Dbseek(cPerg+"03")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "03"
		   SX1->X1_PERGUNT := STR0028 //"Até Cliente ?"
		   SX1->X1_VARIAVL := "mv_ch3"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(2,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par03"
		   SX1->X1_CNT01   := Replicate("Z",nTa1)
		   SX1->X1_F3      := "SA1"
		   MsUnLock("SX1")
		Endif
		If !Dbseek(cPerg+"04")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "04"
		   SX1->X1_PERGUNT := STR0027 //"Loja"
		   SX1->X1_VARIAVL := "mv_ch4"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := nTa1L
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "ValCli(4,mv_par01,'mv_par02',mv_par03,'mv_par04',nTa1,nTa1L)"
		   SX1->X1_VAR01   := "mv_par04"
		   SX1->X1_CNT01   := Replicate("Z",nTa1L)
		   MsUnLock("SX1")
		Endif			
		
		If !dbSeek(cPerg+"05")
			Reclock('SX1',.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "05"
			SX1->X1_VARIAVL := "mv_ch5"
			SX1->X1_PERGUNT := STR0025 //"De  SIPAT ?"
			SX1->X1_TIPO    := "C"
			SX1->X1_TAMANHO := 6
			SX1->X1_DECIMAL := 0
			SX1->X1_GSC     := "G"
			SX1->X1_VALID   := "If(Empty(mv_par05),.t.,ExistCpo('TLH',mv_par05))"
			SX1->X1_VAR01   := "mv_par05"
			SX1->X1_F3      := "TLH001"
			SX1->(MsUnLock())
		EndIf    
		If !dbSeek(cPerg+"06")
			Reclock('SX1',.T.)
			SX1->X1_GRUPO   := cPerg
			SX1->X1_ORDEM   := "06"
			SX1->X1_VARIAVL := "mv_ch6"
			SX1->X1_PERGUNT := "Ate SIPAT ?"
			SX1->X1_TIPO    := "C"
			SX1->X1_TAMANHO := 6
			SX1->X1_DECIMAL := 0
			SX1->X1_GSC     := "G"
			SX1->X1_VALID   := "ValAte2(Mv_par05,Mv_par06,'TLH','TLH_SIPAT',1)"
			SX1->X1_VAR01   := "mv_par06"
			SX1->X1_F3      := "TLH001"
			SX1->X1_CNT01   := Replicate("Z",6)			
			SX1->(MsUnLock())
		EndIf
		IF !dbSeek(cPerg+"07")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "07"
		   SX1->X1_PERGUNT := STR0023 //"De  Mandato CIPA ?"
		   SX1->X1_VARIAVL := "mv_ch7"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := 6
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "If(Empty(mv_par07),.T.,ExistCPO('TNN',mv_par07,2))"
		   SX1->X1_VAR01   := "mv_par07"
		   SX1->X1_F3      := "TNN845"
			SX1->(MsUnLock())
		ENDIF
		IF !dbSeek(cPerg+"08")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "08"
		   SX1->X1_PERGUNT := STR0022 //"Ate Mandato CIPA ?"
		   SX1->X1_VARIAVL := "mv_ch8"
		   SX1->X1_TIPO    := "C"
		   SX1->X1_TAMANHO := 6
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   :=  "ValAte2(Mv_par07,Mv_par08,'TNN','TNN_MANDAT',2)" 
		   SX1->X1_VAR01   := "mv_par08"
		   SX1->X1_F3      := "TNN845"        
			SX1->X1_CNT01   := Replicate("Z",6)		   	
		   SX1->(MsUnLock())
		ENDIF
		IF !dbSeek(cPerg+"09")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "09"
		   SX1->X1_PERGUNT := STR0021 //"De  Data Evento ?"
		   SX1->X1_VARIAVL := "mv_ch9"
		   SX1->X1_TIPO    := "D"
		   SX1->X1_TAMANHO := 8
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "NaoVazio()"
		   SX1->X1_VAR01   := "mv_par09"  
			SX1->(MsUnLock())
		ENDIF
		IF !dbSeek(cPerg+"10")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "10"
		   SX1->X1_PERGUNT := STR0020 //"Ate Data Evento ?"
		   SX1->X1_VARIAVL := "mv_cha"
		   SX1->X1_TIPO    := "D"
		   SX1->X1_TAMANHO := 8
		   SX1->X1_GSC     := "G"
		   SX1->X1_VALID   := "NaoVazio() .AND. mv_par10 >= mv_par09"
		   SX1->X1_VAR01   := "mv_par10"
			SX1->(MsUnLock())
		ENDIF
		IF !dbSeek(cPerg+"11")
		   RecLock("SX1",.T.)
		   SX1->X1_GRUPO   := cPerg
		   SX1->X1_ORDEM   := "11"
		   SX1->X1_PERGUNT := STR0019 //"Exibir Detalhes do Evento ?"
			SX1->X1_TAMANHO := 1
			SX1->X1_GSC     := "C"
			SX1->X1_VALID   := "NAOVAZIO()"
			SX1->X1_VAR01   := "mv_par11"
			SX1->X1_TIPO    := "N"
			SX1->X1_DEF01   := STR0029 //"Sim"
			SX1->X1_DEF02   := STR0030 //"Nao"
			SX1->X1_PRESEL  := 2
			SX1->(MsUnLock())
		ENDIF
		IF !dbSeek(cPerg+"12")
			RecLock("SX1",.T.)
		 	SX1->X1_GRUPO   := cPerg
		 	SX1->X1_ORDEM   := "12"
		 	SX1->X1_PERGUNT := STR0018 //"Tipo de Impressão ?"
			SX1->X1_TAMANHO := 1
			SX1->X1_GSC     := "C"
			SX1->X1_VALID   := "NAOVAZIO()"
			SX1->X1_VAR01   := "mv_par12"
			SX1->X1_TIPO    := "N"
			SX1->X1_DEF01   := STR0031 //"Tela"
			SX1->X1_DEF02   := STR0032 //"Impressora"
			SX1->X1_PRESEL  := 1
			SX1->(MsUnLock())
		ENDIF	
	   
	Endif

Else

	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPerg+"01")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "01"
		SX1->X1_VARIAVL := "mv_ch1"
		SX1->X1_PERGUNT := STR0025 //"De  SIPAT ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "If(Empty(mv_par01),.t.,ExistCpo('TLH',mv_par01))"
		SX1->X1_VAR01   := "mv_par01"
		SX1->X1_F3      := "TLH"
		SX1->(MsUnLock())
	EndIf    
	If !dbSeek(cPerg+"02")
		Reclock('SX1',.T.)
		SX1->X1_GRUPO   := cPerg
		SX1->X1_ORDEM   := "02"
		SX1->X1_VARIAVL := "mv_ch2"
		SX1->X1_PERGUNT := STR0024 //"Ate SIPAT ?"
		SX1->X1_TIPO    := "C"
		SX1->X1_TAMANHO := 6
		SX1->X1_DECIMAL := 0
		SX1->X1_GSC     := "G"
		SX1->X1_VALID   := "AteCodigo('TLH',mv_par01,mv_par02,6)"
		SX1->X1_VAR01   := "mv_par02"
		SX1->X1_F3      := "TLH"
		SX1->(MsUnLock())
	EndIf
	IF !dbSeek(cPerg+"03")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "03"
	   	SX1->X1_PERGUNT := STR0023 //"De  Mandato CIPA ?"
	   	SX1->X1_VARIAVL := "mv_ch3"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 6
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "If(Empty(mv_par03),.T.,ExistCPO('TNN',mv_par03))"
	   	SX1->X1_VAR01   := "mv_par03"
	   	SX1->X1_F3      := "TNN"
		SX1->(MsUnLock())
	ENDIF
	IF !dbSeek(cPerg+"04")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "04"
	   	SX1->X1_PERGUNT := STR0022 //"Ate Mandato CIPA ?"
	   	SX1->X1_VARIAVL := "mv_ch4"
	   	SX1->X1_TIPO    := "C"
	   	SX1->X1_TAMANHO := 6
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "AteCodigo('TNN',mv_par03,mv_par04,6)"
	   	SX1->X1_VAR01   := "mv_par04"
	   	SX1->X1_F3      := "TNN"
	   	SX1->(MsUnLock())
	ENDIF
	IF !dbSeek(cPerg+"05")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "05"
	   	SX1->X1_PERGUNT := STR0021 //"De  Data Evento ?"
	   	SX1->X1_VARIAVL := "mv_ch5"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio()"
	   	SX1->X1_VAR01   := "mv_par05"  
		SX1->(MsUnLock())
	ENDIF
	IF !dbSeek(cPerg+"06")
	   	RecLock("SX1",.T.)
	   	SX1->X1_GRUPO   := cPerg
	   	SX1->X1_ORDEM   := "06"
	   	SX1->X1_PERGUNT := STR0020 //"Ate Data Evento ?"
	   	SX1->X1_VARIAVL := "mv_ch6"
	   	SX1->X1_TIPO    := "D"
	   	SX1->X1_TAMANHO := 8
	   	SX1->X1_GSC     := "G"
	   	SX1->X1_VALID   := "NaoVazio() .AND. mv_par06 >= mv_par05"
	   	SX1->X1_VAR01   := "mv_par06"
		SX1->(MsUnLock())
	ENDIF
	IF !dbSeek(cPerg+"07")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "07"
	   SX1->X1_PERGUNT := STR0019 //"Exibir Detalhes do Evento ?"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par07"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0029 //"Sim"
		SX1->X1_DEF02   := STR0030 //"Nao"
		SX1->X1_PRESEL  := 2
		SX1->(MsUnLock())
	ENDIF
	IF !dbSeek(cPerg+"08")
	   RecLock("SX1",.T.)
	   SX1->X1_GRUPO   := cPerg
	   SX1->X1_ORDEM   := "08"
	   SX1->X1_PERGUNT := STR0018 //"Tipo de Impressão ?"
		SX1->X1_TAMANHO := 1
		SX1->X1_GSC     := "C"
		SX1->X1_VALID   := "NAOVAZIO()"
		SX1->X1_VAR01   := "mv_par08"
		SX1->X1_TIPO    := "N"
		SX1->X1_DEF01   := STR0031 //"Tela"
		SX1->X1_DEF02   := STR0032 //"Impressora"
		SX1->X1_PRESEL  := 1
		SX1->(MsUnLock())
	ENDIF

Endif

If Pergunte(cPerg,.t.,titulo)
	If lSigaMdtps
		Processa({|lEND| MDT950IMPS()},STR0002) //"Imprimindo..."
	Else
		Processa({|lEND| MDTA950IMP()},STR0002) //"Imprimindo..."	
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³MDTA950IMP³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDTA950IMP()

Local nFor,nInd,nI,LinhaCorrente,nY,nX
Local aTitles     := {STR0003,STR0004,STR0005,STR0006,STR0007,STR0008,STR0009} //"Domingo"###"Segunda-feira"###"Terça-feira"###"Quarta-feira"###"Quinta-feira"###"Sexta-feira"###"Sábado"
Local cSet := Set(_SET_DATEFORMAT)   
Local cSMCOD := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cSMFIL := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)

PRIVATE oPrint02  := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont09   := TFont():New("VERDANA",09,09,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFont11   := TFont():New("VERDANA",11,11,,.F.,,,,.F.,.F.)
PRIVATE oFont11n  := TFont():New("VERDANA",11,11,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao
PRIVATE aDados950 := {}

//Seta data para ano com 4 digitos
Set(_SET_DATEFORMAT,"dd/mm/yyyy")

Lin := 200
oPrint02:SetPortrait() //retrato
oPrint02:Setup()

nContFun := 0
nPagina_ := 0

dbSelectArea("TLH")
dbSetOrder(1)
dbSeek(xFilial("TLH")+mv_par01,.t.)
While !Eof() .and. xFilial("TLH") == TLH->TLH_FILIAL .and. TLH->TLH_SIPAT <= mv_par02

	dbSelectArea("TLH")
	If TLH->TLH_MANDAT < Mv_par03 .or. TLH->TLH_MANDAT > Mv_par04
		dbSkip()
		Loop
	Endif
	If TLH->TLH_DTINI > Mv_par06 .or. TLH->TLH_DTFIM < Mv_par05
		dbSkip()
		Loop
	Endif
	
	aEventos := {}
	
	dbSelectArea("TLI")
	dbSetOrder(1)
	dbSeek(xFilial("TLI")+TLH->TLH_SIPAT)
	While !Eof() .and. xFilial("TLI") + TLH->TLH_SIPAT == TLI->TLI_FILIAL + TLI->TLI_SIPAT
		If TLI->TLI_DTPROG > Mv_par06 .or. TLI->TLI_DTPROG < Mv_par05
			dbSelectArea("TLI")
			dbSkip()
			Loop
		Endif

		cNomeResp := " "
		If TLI->TLI_INDRES == "1"
			dbSelectArea("TMK")
			dbSetOrder(1)
			dbSeek(xFilial("TMK")+TLI->TLI_CODRES)
			cNomeResp := SubStr(TMK->TMK_NOMUSU,1,40)
		ElseIf TLI->TLI_INDRES == "2"
			dbSelectArea("SRA")
			dbSetOrder(1)
			dbSeek(xFilial("SRA")+TLI->TLI_CODRES)
			cNomeResp := SRA->RA_NOME
		ElseIf TLI->TLI_INDRES == "3"
			cNomeResp := TLI->TLI_NOMRES
		Endif
        
		aAdd( aEventos , {  TLI->TLI_DTPROG	,;
							TLI->TLI_HRPROG	,;
							TLI->TLI_HRFIM	,;
							TLI->TLI_LOCAL	,;
							TLI->TLI_DESCRI	,;
							cNomeResp		,;
							TLI->TLI_OBSERV	})

		dbSelectArea("TLI")
		dbSkip()
	End
	
	aSort( aEventos ,,, { |x,y| DtoS(x[1])+x[2] < DtoS(y[1])+y[2] } ) //Ordena pela data + hora

	aAdd(aDados950, { 	TLH->TLH_SIPAT	,;
						TLH->TLH_NOME	,;
						TLH->TLH_DTINI	,;
						TLH->TLH_DTFIM	,;
						TLH->TLH_DESCRI	,;
						aEventos		})

	dbSelectArea("TLH")
	dbSkip()
End

cStartPath := AllTrim(GetSrvProfString("Startpath",""))
If Substr(cStartPath,Len(cStartPath),1) <> "\"
	cStartPath := cStartPath+"\"
Endif

For nX := 1 to Len(aDados950)

	oPrint02:StartPage()
	lin := 300

	cLogo := cStartPath+"LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
	If File(cLogo)
		oPrint02:SayBitMap(150,200,cLogo,335,185)
	Else
		cLogo := cStartPath+"LGRL"+cSMCOD+".BMP" // Empresa
		If File(cLogo)
			oPrint02:SayBitMap(150,200,cLogo,335,185)
		Else
			cLogo := "LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
			If File(cLogo)
				oPrint02:SayBitMap(150,200,cLogo,335,185)
			Else
				cLogo := "LGRL"+cSMCOD+".BMP" // Empresa
				If File(cLogo)
					oPrint02:SayBitMap(150,200,cLogo,335,185)
				Endif
			Endif
		Endif
	Endif

	oPrint02:Say(lin-40,620,STR0010,oFont12n) //"SIPAT - Semana Interna de Prevenção de Acidentes do Trabalho"
	lin += 100 // 400
	oPrint02:Say(lin-40 ,950,STR0011 + DtoC(aDados950[nX,3]) + STR0012 + DtoC(aDados950[nX,4]) ,oFont12n) //"De  à  "
	lin += 200 // 600
	If !Empty(aDados950[nX,5])
		oPrint02:Say(lin,200,STR0013,oFont11n) //"Objetivo"
		Somalinha(100,nX)
		nLinhasMemo := MLCOUNT(aDados950[nX,5],100)
		For LinhaCorrente := 1 To nLinhasMemo
			oPrint02:Say(lin,200,MemoLine(aDados950[nX,5],100,LinhaCorrente),oFont11)
			Somalinha(50,nX)
		Next
		Somalinha(100,nX)
	Endif
	oPrint02:Say(lin,200,STR0014,oFont11n) //"Programação"
	Somalinha(50,nX)

	dDataAnt := CtoD("//")
	For nY := 1 to Len(aDados950[nX,6])
		If dDataAnt <> aDados950[nX,6,nY,1]
			Somalinha(50,nX)
			dDataAnt := aDados950[nX,6,nY,1]
			oPrint02:Say(lin,200, Transform(aDados950[nX,6,nY,1],"99/99/9999"),oFont11n)
			nDIA := DOW(aDados950[nX,6,nY,1])
			If nDIA > 0
				oPrint02:Say(lin,500, aTitles[nDIA] ,oFont11n)
			Endif
			Somalinha(60,nX)
		Endif
		oPrint02:Say(lin,200, aDados950[nX,6,nY,2] ,oFont11n)//horario inicio
		oPrint02:Say(lin,310, STR0033,oFont11n)   // as
		oPrint02:Say(lin,360, aDados950[nX,6,nY,3] ,oFont11n)// horario fim
	  	oPrint02:Say(lin,500, aDados950[nX,6,nY,5] ,oFont11)
		Somalinha(50,nX)
		If !Empty( aDados950[nX,6,nY,6] + aDados950[nX,6,nY,4] )
			cTextoLinha := ""
			If !Empty(aDados950[nX,6,nY,6])
				cTextoLinha += STR0016+Alltrim(aDados950[nX,6,nY,6])  //"Responsável: "
			Endif
			If !Empty(aDados950[nX,6,nY,4])
				If !Empty(cTextoLinha)
					cTextoLinha += "   /   "
				Endif
				cTextoLinha += STR0017+Alltrim(aDados950[nX,6,nY,4])  //"Local: "
			Endif
			oPrint02:Say(lin,500, cTextoLinha ,oFont11)
			Somalinha(50,nX)
			If Mv_par07 == 1
				nLinhasMemo := MLCOUNT(aDados950[nX,6,nY,7],100)
				For LinhaCorrente := 1 To nLinhasMemo
					oPrint02:Say(lin,410,MemoLine(aDados950[nX,6,nY,7],100,LinhaCorrente),oFont09)
					Somalinha(30,nX)
				Next LinhaCorrente
			Endif
		Endif
		Somalinha(10,nX)
	Next nY
	
	oPrint02:EndPage()
Next nX

If mv_par08 == 1
	oPrint02:Preview()
Else
	oPrint02:Print()
EndIf

//Seta o formato da data anterior
Set(_SET_DATEFORMAT,cSet)

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo   ³MDT950IMPS³  Autor ³ Andre Perez Alvarez    ³ Data ³18/02/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de impressao para prestadores                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDT950IMPS()

Local nFor,nInd,nI,LinhaCorrente,nY,nX
Local aTitles     := {STR0003,STR0004,STR0005,STR0006,STR0007,STR0008,STR0009} //"Domingo"###"Segunda-feira"###"Terça-feira"###"Quarta-feira"###"Quinta-feira"###"Sexta-feira"###"Sábado"
Local cSet := Set(_SET_DATEFORMAT)
Local cSMCOD := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cSMFIL := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)

PRIVATE oPrint02  := TMSPrinter():New( OemToAnsi(titulo))
PRIVATE oFont09   := TFont():New("VERDANA",09,09,,.F.,,,,.F.,.F.)
PRIVATE oFont10   := TFont():New("VERDANA",10,10,,.F.,,,,.F.,.F.)
PRIVATE oFont11   := TFont():New("VERDANA",11,11,,.F.,,,,.F.,.F.)
PRIVATE oFont11n  := TFont():New("VERDANA",11,11,,.T.,,,,.F.,.F.)
PRIVATE oFont12   := TFont():New("VERDANA",12,12,,.F.,,,,.F.,.F.)
PRIVATE oFont12n  := TFont():New("VERDANA",12,12,,.T.,,,,.F.,.F.)
PRIVATE l1st_page := .t. // Controla impressao da primeira pagina ou nao
PRIVATE aDados950 := {}

//Seta data para ano com 4 digitos
Set(_SET_DATEFORMAT,"dd/mm/yyyy")

Lin := 200
oPrint02:SetPortrait() //retrato
oPrint02:Setup()

nContFun := 0
nPagina_ := 0

dbSelectArea("TLH")
dbSetOrder(5)  //TLH_FILIAL+TLH_CLIENT+TLH_LOJA+TLH_SIPAT
dbSeek(xFilial("TLH")+mv_par01+mv_par02,.t.)
While !Eof() .and. xFilial("TLH") == TLH->TLH_FILIAL .and. TLH->(TLH_CLIENT+TLH_LOJA) <= mv_par03+mv_par04

	dbSelectArea("TLH")	
	If TLH->TLH_SIPAT < mv_par05 .or. TLH->TLH_SIPAT > mv_par06
		dbSkip()
		Loop	
	Endif	
	If TLH->TLH_MANDAT < Mv_par07 .or. TLH->TLH_MANDAT > Mv_par08
		dbSkip()
		Loop
	Endif
	If TLH->TLH_DTINI > Mv_par10 .or. TLH->TLH_DTFIM < Mv_par09
		dbSkip()
		Loop
	Endif
	
	aEventos := {}
	
	dbSelectArea("TLI")
	dbSetOrder(6)  //TLI_FILIAL+TLI_CLIENT+TLI_LOJA+TLI_SIPAT+DTOS(TLI_DTPROG)+TLI_HRPROG
	dbSeek(xFilial("TLI")+TLH->(TLH_CLIENT+TLH_LOJA)+TLH->TLH_SIPAT)
	While !Eof() .and. xFilial("TLI") + TLH->TLH_SIPAT == TLI->TLI_FILIAL + TLI->TLI_SIPAT .and. TLH->(TLH_CLIENT+TLH_LOJA) = TLI->(TLI_CLIENT+TLI_LOJA)
		
		If TLI->TLI_DTPROG > Mv_par10 .or. TLI->TLI_DTPROG < Mv_par09
			dbSelectArea("TLI")
			dbSkip()
			Loop
		Endif

		cNomeResp := " "
		If TLI->TLI_INDRES == "1"
			dbSelectArea("TMK")
			dbSetOrder(1)
			dbSeek(xFilial("TMK")+TLI->TLI_CODRES)
			cNomeResp := SubStr(TMK->TMK_NOMUSU,1,40)
		ElseIf TLI->TLI_INDRES == "2"
			dbSelectArea("SRA")
			dbSetOrder(1)
			dbSeek(xFilial("SRA")+TLI->TLI_CODRES)
			cNomeResp := SRA->RA_NOME
		ElseIf TLI->TLI_INDRES == "3"
			cNomeResp := TLI->TLI_NOMRES
		Endif
        
		aAdd( aEventos , {  TLI->TLI_DTPROG	,;
							TLI->TLI_HRPROG	,;
							TLI->TLI_HRFIM	,;
							TLI->TLI_LOCAL	,;
							TLI->TLI_DESCRI	,;
							cNomeResp		,;
							TLI->TLI_OBSERV	 } )

		dbSelectArea("TLI")
		dbSkip()
	End
	
	aSort( aEventos ,,, { |x,y| DtoS(x[1])+x[2] < DtoS(y[1])+y[2] } ) //Ordena pela data + hora

	aAdd(aDados950, { 	TLH->TLH_SIPAT	,;
						TLH->TLH_NOME	,;
						TLH->TLH_DTINI	,;
						TLH->TLH_DTFIM	,;
						TLH->TLH_DESCRI	,;
						aEventos		,; 
						TLH->TLH_CLIENT ,;
						TLH->TLH_LOJA   ,;
						SubStr(NGSEEK("SA1",TLH->TLH_CLIENT+TLH->TLH_LOJA,1,"SA1->A1_NOME"),1,40) } ) 

	dbSelectArea("TLH")
	dbSkip()
End

cStartPath := AllTrim(GetSrvProfString("Startpath",""))
If Substr(cStartPath,Len(cStartPath),1) <> "\"
	cStartPath := cStartPath+"\"
Endif

For nX := 1 to Len(aDados950)
	
	oPrint02:StartPage()
	lin := 300

	cLogo := cStartPath+"LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
	If File(cLogo)
		oPrint02:SayBitMap(150,200,cLogo,335,185)
	Else
		cLogo := cStartPath+"LGRL"+cSMCOD+".BMP" // Empresa
		If File(cLogo)
			oPrint02:SayBitMap(150,200,cLogo,335,185)
		Else
			cLogo := "LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
			If File(cLogo)
				oPrint02:SayBitMap(150,200,cLogo,335,185)
			Else
				cLogo := "LGRL"+cSMCOD+".BMP" // Empresa
				If File(cLogo)
					oPrint02:SayBitMap(150,200,cLogo,335,185)
				Endif
			Endif
		Endif
	Endif

	oPrint02:Say(lin-40,620,STR0010,oFont12n) //"SIPAT - Semana Interna de Prevenção de Acidentes do Trabalho"
	lin += 100 // 400
	oPrint02:Say(lin-40 ,620,STR0015 + aDados950[nX,7]+"-"+aDados950[nX,8]+" - "+aDados950[nX,9],oFont12n)  //"Cliente/Loja: "
	lin += 100 // 500
	oPrint02:Say(lin-40 ,950,STR0011 + DtoC(aDados950[nX,3]) + STR0012 + DtoC(aDados950[nX,4]) ,oFont12n) //"De  à  "
	lin += 200 // 700
	If !Empty(aDados950[nX,5])
		oPrint02:Say(lin,200,STR0013,oFont11n) //"Objetivo"
		Somalinha(100,nX)
		nLinhasMemo := MLCOUNT(aDados950[nX,5],100)
		For LinhaCorrente := 1 To nLinhasMemo
			oPrint02:Say(lin,200,MemoLine(aDados950[nX,5],100,LinhaCorrente),oFont11)
			Somalinha(50,nX)
		Next
		Somalinha(100,nX)
	Endif
	oPrint02:Say(lin,200,STR0014,oFont11n) //"Programação"
	Somalinha(50,nX)

	dDataAnt := CtoD("//")
	For nY := 1 to Len(aDados950[nX,6])
		If dDataAnt <> aDados950[nX,6,nY,1]
			Somalinha(50,nX)
			dDataAnt := aDados950[nX,6,nY,1]
			oPrint02:Say(lin,200, Transform(aDados950[nX,6,nY,1],"99/99/9999"),oFont11n)
			nDIA := DOW(aDados950[nX,6,nY,1])
			If nDIA > 0
				oPrint02:Say(lin,500, aTitles[nDIA] ,oFont11n)
			Endif
			Somalinha(60,nX)
		Endif
		oPrint02:Say(lin,200, aDados950[nX,6,nY,2] ,oFont11n)//horario inicio
		oPrint02:Say(lin,310, STR0033,oFont11n)   // as
		oPrint02:Say(lin,360, aDados950[nX,6,nY,3] ,oFont11n)// horario fim
	  	oPrint02:Say(lin,500, aDados950[nX,6,nY,5] ,oFont11)
		Somalinha(50,nX)
		If !Empty( aDados950[nX,6,nY,6] + aDados950[nX,6,nY,4] )
			cTextoLinha := ""
			If !Empty(aDados950[nX,6,nY,6])
				cTextoLinha += STR0016+Alltrim(aDados950[nX,6,nY,6])  //"Responsável: "
			Endif
			If !Empty(aDados950[nX,6,nY,4])
				If !Empty(cTextoLinha)
					cTextoLinha += "   /   "
				Endif
				cTextoLinha += STR0017+Alltrim(aDados950[nX,6,nY,4])  //"Local: "
			Endif
			oPrint02:Say(lin,500, cTextoLinha ,oFont11)
			Somalinha(50,nX)
			If Mv_par11 == 1
				nLinhasMemo := MLCOUNT(aDados950[nX,6,nY,7],100)
				For LinhaCorrente := 1 To nLinhasMemo
					oPrint02:Say(lin,410,MemoLine(aDados950[nX,6,nY,7],100,LinhaCorrente),oFont09)
					Somalinha(30,nX)
				Next LinhaCorrente
			Endif
		Endif
		Somalinha(10,nX)
	Next nY
	
	oPrint02:EndPage()
Next nX

If mv_par12 == 1
	oPrint02:Preview()
Else
	oPrint02:Print()
EndIf

//Seta o formato da data anterior
Set(_SET_DATEFORMAT,cSet)

Return NIL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³Somalinha ³ Autor ³ Denis Hyroshi de Souza ³ Data ³09/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Funcao de somar linha                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMDT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Somalinha(_li,nPos)                        

Local cSMCOD := If(FindFunction("FWGrpCompany"),FWGrpCompany(),SM0->M0_CODIGO)
Local cSMFIL := If(FindFunction("FWCodFil"),FWCodFil(),SM0->M0_CODFIL)

Default nPos := 1

If _li != nil
	lin += _li
Else         
	lin += 70
Endif

If lin > 3100
	oPrint02:EndPage()
	oPrint02:StartPage()

	lin := 300

	cLogo := cStartPath+"LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
	If File(cLogo)
		oPrint02:SayBitMap(150,200,cLogo,335,185)
	Else
		cLogo := cStartPath+"LGRL"+cSMCOD+".BMP" // Empresa
		If File(cLogo)
			oPrint02:SayBitMap(150,200,cLogo,335,185)
		Else
			cLogo := "LGRL"+cSMCOD+cSMFIL+".BMP" // Empresa+Filial
			If File(cLogo)
				oPrint02:SayBitMap(150,200,cLogo,335,185)
			Else
				cLogo := "LGRL"+cSMCOD+".BMP" // Empresa
				If File(cLogo)
					oPrint02:SayBitMap(150,200,cLogo,335,185)
				Endif
			Endif
		Endif
	Endif

	oPrint02:Say(lin-40,620,STR0010,oFont12n) //"SIPAT - Semana Interna de Prevenção de Acidentes do Trabalho"
	lin += 100 // 400
	If lSigaMdtps
		lin += 100 // 400
		oPrint02:Say(lin-40 ,620,STR0015 + aDados950[nPos,7]+"-"+aDados950[nPos,8]+" - "+aDados950[nPos,9],oFont12n)  //"Cliente/Loja: "
		lin += 100 // 400		
	Endif
	oPrint02:Say(lin-40 ,950,STR0011 + DtoC(aDados950[nPos,3]) + STR0012 + DtoC(aDados950[nPos,4]) ,oFont12n) //"De  à  "
	lin += 200 // 600	
Endif

Return
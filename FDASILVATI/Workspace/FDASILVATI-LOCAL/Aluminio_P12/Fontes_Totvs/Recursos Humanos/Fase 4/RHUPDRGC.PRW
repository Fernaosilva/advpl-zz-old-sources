#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RHUPDRGC.CH"

 /*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RHUPDRGC ³ Autor ³ Valdeci J. Lira       ³ Data ³ 07.01.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Conversao da tabela de Localidade de Pago - RCB/RCC-->RGC  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 					                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RHUPDRGC()
	If msgYesNo(OemToAnsi(STR0001))
		MsAguarde( { || ConvS015() }, OemToAnsi(STR0002))
		msgInfo(OemToAnsi(STR0003), OemToAnsi(STR0004))
	EndIf
Return (.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³S015PRGC  ºAutor  ³Valdeci Lira        º Data ³  20/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Converte a tabela S015 para a tabela RGC		              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                           	          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ConvS015()
	Local nI		:=	0	
	Local aArrayTam	:=	{}	   
	
	/* Cria as tabelas */	
	dbSelectArea("RCB")
	dbSelectArea("RCC")	
	dbSelectArea("RGC")

	/* Seleciona os dados para exportacao */	
    RCB->( dbSetOrder(1) )
    RCB->( dbSeek( xFilial("RCB") + "S015" ))  
  	RCC->( dbSetOrder(1) )
	RCC->( dbSeek( xFilial("RCC") + "S015" ))
		
	If !(RCB->(Eof())) .AND. !(RCC->(Eof()))	
        
        /* Armazena os tamanhos de campos na ordem especifica */
  		nAcum := 1
    	For nI:=1 To 12   
    		aAdd(aArrayTam, {nAcum , RCB->RCB_TAMAN} )
    		nAcum := nAcum + RCB->RCB_TAMAN
    		RCB->(dbSkip())    	
    	Next
    	
    	/* Inicia a conversao */
    	While !(RCC->(Eof()))
    		RGC->( RecLock("RGC",.T.) )
    			RGC->RGC_Filial := RCC->RCC_Filial
    			RGC->RGC_KeyLoc := SubStr(RCC->RCC_CONTEU	 , aArrayTam[1,1] ,aArrayTam[1,2] )
    			RGC->RGC_DesLoc := SubStr(RCC->RCC_CONTEU	 , aArrayTam[2,1] ,aArrayTam[2,2] )
    			RGC->RGC_Ender	:= SubStr(RCC->RCC_CONTEU	 , aArrayTam[3,1] ,aArrayTam[3,2] )
    			RGC->RGC_Bairro := SubStr(RCC->RCC_CONTEU	 , aArrayTam[4,1] ,aArrayTam[4,2] )
    			RGC->RGC_Cidade := SubStr(RCC->RCC_CONTEU	 , aArrayTam[5,1] ,aArrayTam[5,2] )
    			RGC->RGC_Estado := SubStr(RCC->RCC_CONTEU	 , aArrayTam[6,1] ,aArrayTam[6,2] )
    			RGC->RGC_Munic	:= SubStr(RCC->RCC_CONTEU	 , aArrayTam[7,1] ,aArrayTam[7,2] )
    			RGC->RGC_CodPos := SubStr(RCC->RCC_CONTEU	 , aArrayTam[8,1] ,aArrayTam[8,2] )
    			RGC->RGC_CdArea := SubStr(RCC->RCC_CONTEU	 , aArrayTam[9,1] ,aArrayTam[9,2] )
    			RGC->RGC_Fone	:= SubStr(RCC->RCC_CONTEU	 , aArrayTam[10,1],aArrayTam[10,2])
    			RGC->RGC_CvaZon := SubStr(RCC->RCC_CONTEU	 , aArrayTam[11,1],aArrayTam[11,2])
     			RGC->RGC_ImpSno := Val(SubStr(RCC->RCC_CONTEU, aArrayTam[12,1],aArrayTam[12,2]))    		
    		RGC->( MsUnlock() )
			RCC->(dbSkip())
    	EndDo
    Else
    	msgAlert(OemToAnsi(STR0005))
    EndIf
    
Return (.T.)

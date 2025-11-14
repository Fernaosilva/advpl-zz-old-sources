#include "KEXR080.ch"    
#include "rwmake.ch"    
/*                     
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ KEXR080	³ Autor ³ Humberto S. Favero    ³ Data ³ 31.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Impostos                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico Kodak 										              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Alteracao ³ KEXR080	³ Autor ³ Humberto S. Favero    ³ Data ³ 15.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracoes no Relatorio a pedido do Cliente, acordado com  ³±±
±±³          ³ o Coordenador do Projeto                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Alteracao ³ KEXR080	³ Autor ³ Ronaldo               ³ Data ³ 07.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Inclusao da coluna Valor Liquido da Venda						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Alteracao ³ KEXR080	³ Autor ³ Vanderlei             ³ Data ³ 22.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Alteracao para perguntar sobre PIS/COFINS apenas para BRA, ³±±
±±³          ³ e tambem nao imprimir fatura manual quando for Guatemala.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR080()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // "Este programa emitira o relatorio de Impostos"
Local cDesc2      := STR0002   // "conforme parametros do usuario"          
Local cDesc3      := "" 
Local cQuery      := "" 
Local aRegs       := {}  
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "SF2"
Private cTitulo   := STR0003  //   "Impostos Acumulados"
Private cPerg     := "KEXR08"
Private cWnrel    := "KEXR080"
Private nLastKey  := 0      
Private aOrdem    := {STR0025,STR0026,IIF(cPaisLoc=="SAL",STR0099,STR0027),STR0028}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","D",08,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","D",08,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"MV_CH5","C",TamSX3("F2_DOC")[1],0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SF2",""})
AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"MV_CH6","C",TamSX3("F2_DOC")[1],0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SF2",""})
If cPaisLoc == "BRA"
   AADD(aRegs,{cPerg,"07",STR0012,STR0012,STR0012,"MV_CH7","N",06,2,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Else
   AADD(aRegs,{cPerg,"07","Exclusivo Brasil","Exclusivo Brasil","Exclusivo Brasil","MV_CH7","N",06,2,0,"S","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","",""})   
Endif
AADD(aRegs,{cPerg,"08",STR0029,STR0029,STR0029,"MV_CH8","C",06,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"09",STR0030,STR0030,STR0030,"MV_CH9","C",06,0,0,"G","(mv_par09>=mv_par08)","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"10",STR0057,STR0057,STR0057,"MV_CHA","N",01,0,0,"C","","mv_par10",STR0060,STR0060,STR0060,"","",STR0061,STR0061,STR0061,"","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEXR08")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR08",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	Da Loja             ³
//³ mv_par02	  //	Ate a Loja          ³
//³ mv_par03	  //	Da Data             ³
//³ mv_par04	  //	Ate a Data          ³
//³ mv_par05	  //	Do Documento(NF)    ³
//³ mv_par06	  //	Ate o Documento(NF) ³
//³ mv_par07	  //	% PIS/COFINS        ³
//³ mv_par08	  //	Do Vendedor         ³
//³ mv_par09	  //	Ate o Vendedor      ³
//³ mv_par10	  //	Tipo do relatorio   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

nTipo := IF( aReturn[4]==1,15,18)

RptStatus({|lEnd| LJK070Imp(cTamanho)},cTitulo)
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Humberto              ³ Data ³ 31.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Impostos Acumulados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho) 

Local aImpostos := {}
Local cCampo
Local cCabec1      := "" 
Local cCabec2      := "" 
Local cnomeprog    := "KEXR080"   
Local aCampos      := {}
Local nRecF2       := 0
Local cNomeArq     := ""
Local cConF2       := ""
Local cIndex       := ""
Local cChavF2      := ""
Local nIndF2       := 0
Local cIndF2       := ""
Local nX

Private nTDtaBrut  := 0
Private nTDtaIcm   := 0
Private nTDtaIpi   := 0
Private nTDtaIss   := 0
Private nTDtaRet   := 0
Private nTDtaFat   := 0
Private nTDtaIVD   := 0
Private nTDtaIVI   := 0
Private nTLjaBrut  := 0
Private nTLjaIcm   := 0
Private nTLjaIpi   := 0
Private nTLjaIss   := 0
Private nTLjaRet   := 0
Private nTLjaFat   := 0
Private nTLjaIVD   := 0
Private nTLjaIVI   := 0
Private nTVenBrut  := 0
Private nTVenIcm   := 0
Private nTVenIpi   := 0
Private nTVenIss   := 0
Private nTVenRet   := 0
Private nTVenFat   := 0
Private nTVenIVD   := 0
Private nTVenIVI   := 0
Private nTNFBrut  := 0
Private nTNFIcm   := 0
Private nTNFIpi   := 0
Private nTNFIss   := 0
Private nTNFRet   := 0
Private nTNFFat   := 0
Private nTNFIVD   := 0
Private nTNFIVI   := 0
Private nTCliBrut  := 0
Private nTCliIcm   := 0
Private nTCliIpi   := 0
Private nTCliIss   := 0
Private nTCliRet   := 0
Private nTCliFat   := 0
Private nTCliIVD   := 0
Private nTCliIVI   := 0
Private nTGerlBrut := 0
Private nTGerlIcm  := 0
Private nTGerlIpi  := 0
Private nTGerlIss  := 0
Private nTGerlRet  := 0
Private nTGerlFat  := 0
Private nTGerIVD   := 0
Private nTGerIVI   := 0
Private nContReg   := 0 
Private dData      := Date()
Private cLoja      := ""
Private cVend      := ""
Private cNF        := ""
Private cCli       := ""
Private li         := 80
Private nOpc	    := 0
Private nTVenLiq   := 0
Private nTDtaLiq   := 0
Private nTLjaLiq   := 0
Private nTCliLiq   := 0
Private nTNFLiq    := 0
Private nTGerlLiq  := 0
Private nTVenPisC  := 0
Private nTDtaPisC  := 0
Private nTLjaPisC  := 0
Private nTCliPisC  := 0
Private nTNFPisC   := 0
Private nTGerlPisC := 0

IF MV_PAR10 == 1	
	Do Case
		Case aReturn[8] == 1 
			cCabec1      := Iif(cPaisLoc == "BRA",STR0014,STR0083)   
			cCabec2      := Iif(cPaisLoc == "BRA",STR0015,STR0084)   
			cTitulo            := cTitulo + " - " + STR0025 + " - " + STR0060
		Case aReturn[8] == 2 
			cCabec1      := Iif(cPaisLoc == "BRA",STR0033,STR0085)   
			 cCabec2      := IiF(cPaisLoc == "BRA",STR0034,STR0086)
			cTitulo            := cTitulo + " - " + STR0026 + " - " + STR0060
		Case aReturn[8] == 3 
			 cCabec1      := Iif(cPaisLoc == "BRA",STR0035,STR0087)   
			 cCabec2      := Iif(cPaisLoc == "BRA",STR0036,STR0088)   
			cTitulo            := cTitulo + " - " + IIF(cPaisLoc=="SAL",STR0099,STR0027) + " - " + STR0060
		Case aReturn[8] == 4 
			 cCabec1      := Iif(cPaisLoc == "BRA",STR0037,STR0089)   
			 cCabec2      := Iif(cPaisLoc == "BRA",STR0038,STR0090)   
			cTitulo            := cTitulo + " - " + STR0028	 + " - " + STR0060
		Otherwise 
		Return(.T.)
	Endcase
ELSE
	Do Case
		Case aReturn[8] == 1 
			 cCabec1      := Iif(cPaisLoc = "BRA",STR0066,STR0091)   
			 cCabec2      := Iif(cPaisLoc = "BRA",STR0067,STR0092)
			cTitulo            := cTitulo + " - " + STR0025 + " - " + STR0061
		Case aReturn[8] == 2 
			 cCabec1      := Iif(cPaisLoc = "BRA",STR0068,STR0093)   
			 cCabec2      := Iif(cPaisLoc = "BRA",STR0069,STR0094)      
			cTitulo            := cTitulo + " - " + STR0026 + " - " + STR0061
		Case aReturn[8] == 3 
			 cCabec1      := Iif(cPaisLoc = "BRA",STR0070,STR0095)   
			 cCabec2      := Iif(cPaisLoc = "BRA",STR0071,STR0096)
			cTitulo            := cTitulo + " - " + IIF(cPaisLoc=="SAL",STR0099,STR0027)	 + " - " + STR0061
		Case aReturn[8] == 4 
			 cCabec1      := Iif(cPaisLoc = "BRA",STR0072,STR0097)   
			 cCabec2      := Iif(cPaisLoc = "BRA",STR0073,STR0098)
			cTitulo            := cTitulo + " - " + STR0028	 + " - " + STR0061
		Otherwise 
		Return(.T.)
	Endcase
ENDIF



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para SF2 para criacao da Area TRB  ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndF2 := CriaTrab(NIL,.f.)
DbSelectArea("SF2")
DbSetorder(1)
cChavF2:= IndexKey()  
IndRegua("SF2",cIndF2,cChavF2,,lr070chec(), STR0016)
//nIndF2 := RetIndex("SF2")
dbSelectArea("SF2")
#IFNDEF TOP
	dbSetIndex(cIndF2+OrdBagExt())
#ENDIF
//dbSetOrder(nIndF2+1)
//dbGoTop()             
If Bof() .And. EOF()
   Set Device To Screen
   Help(" ",1,"RECNO")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura os indices                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RetIndex("SF2")
	Set Filter To
	dbGoTop()
	Ferase(cIndF2+OrdBagExt())
	Return
End
SetRegua(RecCount())

aTam:=TamSX3("F2_FILIAL")
AADD(aCampos,{"FILIAL" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_DOC")
AADD(aCampos,{"DOC" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_SERIE")
AADD(aCampos,{"SERIE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VEND1")
AADD(aCampos,{"VEND" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_EMISSAO")
AADD(aCampos,{"EMISSAO" ,"D",aTam[1],aTam[2]})
aTam:=TamSX3("F2_CLIENTE")
AADD(aCampos,{"CLIENTE" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALBRUT")
AADD(aCampos,{"VALBRUT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALICM")                    
AADD(aCampos,{"VALICM" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALIPI")
AADD(aCampos,{"VALIPI" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALISS")
AADD(aCampos,{"VALISS" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_ICMSRET")
AADD(aCampos,{"ICMSRET" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALFAT")
AADD(aCampos,{"VALFAT" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_TIPO")
AADD(aCampos,{"TIPO" ,"C",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALIMP1")
AADD(aCampos,{"VALIVD" ,"N",aTam[1],aTam[2]})
aTam:=TamSX3("F2_VALIMP1")
AADD(aCampos,{"VALIVI" ,"N",aTam[1],aTam[2]})

cNomeArq := CriaTrab(aCampos)           //CRIACAO DE AREA DE TRABALHO PARA TRATAMENTO DA QUEBRA POR VENDEDOR
dbUseArea( .T.,, cNomeArq, "TRB", , , .F. ) 
dbSelectArea("SF2")
dbGotop()

While !SF2->(EOF())  //TRANSFERE OS DADOS NECESSARIOS PARA A AREA DE TRABALHO
      IncRegua()
 
      // Nao imprime fatura manual quando for Guatemala
      If cPaisLoc == "GUA"
         If SF2->F2_MANUAL == "S"
            SF2->(dbSkip())
            Loop
         Endif         
      Endif

		Reclock("TRB",.T.)
		TRB->FILIAL := SF2->F2_FILIAL
    	TRB->DOC    := SF2->F2_DOC   
    	TRB->SERIE  := SF2->F2_SERIE   
    	TRB->EMISSAO:= SF2->F2_EMISSAO
    	TRB->VEND   := SF2->F2_VEND1
    	TRB->CLIENTE:= SF2->F2_CLIENTE
    	TRB->VALBRUT:= SF2->F2_VALBRUT
    	
    	If cPaisLoc <> "BRA"
    	   // Calcula os impostos Inclusos/Descriminados partindo do TES de  
    	   // cada item da nota                                                                    	 
         
           DbSelectArea("SD2")
           DbSetOrder(3)
           DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)                           
           
           While !SD2->(Eof()) .and. SD2->D2_FILIAL == xFilial("SD2") .and.;
                 SF2->F2_DOC = SD2->D2_DOC .and. SF2->F2_SERIE = SD2->D2_SERIE .and.;
                 SF2->F2_CLIENTE = SD2->D2_CLIENTE .and. SF2->F2_LOJA = SD2->D2_LOJA


               aImpostos := {}	       
                
               dbSelectArea("SF4")
     	       dbSetOrder(1)
    	       dbSeek(xFilial("SF4")+SD2->D2_TES)  //TES

        	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	           //³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
        	   //³ item 															   ³
	           //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	   
    	       aImpostos := TesImpInf(SD2->D2_TES)	   
	                                          
	           For nX := 1 to Len(aImpostos)
                   cCampo := aImpostos[nX][2]  //Nome do campo onde grava os impostos
    	           aTam:=TamSX3(cCampo)                        
    	           cCampo := "SD2->"+cCampo                       
	               If aImpostos[nX][3]=="1"  //Verifica se o imposto soma no total da fatura
	    	          TRB->VALIVD	+=	Round(&(cCampo),aTam[2])
		           Else
		              TRB->VALIVI	+=	Round(&(cCampo),aTam[2])
		           EndIf   	       
		       Next nX
	    
               SD2->(Dbskip())
           End     
           
           DbSelectArea("SF2")                                      
    	Else
        	TRB->VALICM := SF2->F2_VALICM
        	TRB->VALIPI := SF2->F2_VALIPI
        	TRB->VALISS := SF2->F2_VALISS
        	TRB->ICMSRET:= SF2->F2_ICMSRET
        Endif	
    	
    	TRB->VALFAT := SF2->F2_VALFAT
    	TRB->TIPO   := SF2->F2_TIPO 
    	MSUnlock()     
    	SF2->(dbskip())
End
cIndex	:= CriaTrab(NIL,.F.)
cConF2   := "FILIAL+DTOS(EMISSAO)+VEND+DOC"  //SELECIONA INDICE PARA A ORDEM SELECIONADA DEVIDO AS DIFERENTES QUEBRAS
IndRegua("TRB",cIndex,cConF2,,,STR0016)
dbClearIndex()
dbSetIndex(cIndex+OrdBagExt())
dbSetOrder(1)
dbGoTop()	  
 
cLoja  := TRB->FILIAL
dData  := TRB->EMISSAO 
cVend  := TRB->VEND 
cCli   := TRB->CLIENTE
cNF    := TRB->SERIE+"/"+TRB->DOC
nContreg:=0

While !TRB->(Eof())  //INICIO DO BLOCO DE IMPRESSAO DAS LINHAS COM CHAMADAS PARA AS FUNCOES DE SUBTOTAIS
     IncRegua()
     nLastKey := Inkey()
     IF lEnd
		 @PROW()+1,001 PSAY STR0017 // "Operacao Cancelada pelo Operador"
		 Exit
	  EndIf 
     IF li >= 50 
//      cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
        cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,15)
	     li := PROW() + 1		//7
	  End

Do Case  // Seleciona qual a quebra a ser feita

Case aReturn[8] == 1 
		  SubTotal1()
		  IF MV_PAR10 == 1	
		  	  li := li + 1                  
		     @ li , 000 PSAY DTOC(TRB->EMISSAO)
			  @ li , 011 PSAY TRB->FILIAL
			  @ li , 016 PSAY TRB->VEND
			  @ li , 024 PSAY TRB->SERIE+"/"+TRB->DOC
			  If cPaisLoc == "BRA"
			  			@ li, 037 PSAY TRB->CLIENTE 
			  			@ li, 048 PSAY TRB->TIPO
			  Else
			         @ li, 041 PSAY TRB->CLIENTE
			         @ li, 052 PSAY TRB->TIPO
			  Endif
		  ENDIF
		  IF TRB->TIPO == "D"
			  IF MV_PAR10 == 1	
			      If cPaisLoc == "BRA"
    				  @ li , 053 PSAY TRB->VALBRUT*(-1) Picture "999999,999,999.99"				  
    				  @ li , 075 PSAY TRB->VALICM*(-1) Picture "999999,999,999.99"
    				  @ li , 097 PSAY TRB->VALIPI*(-1) Picture "999999,999,999.99"
    				  @ li , 119 PSAY TRB->VALISS*(-1) Picture "999999,999,999.99"
    				  @ li , 141 PSAY TRB->ICMSRET*(-1) Picture "999999,999,999.99"
    				  @ li , 163 PSAY TRB->VALFAT*(-1) Picture "999999,999,999.99"
    			      @ li , 185 PSAY ((TRB->VALFAT*MV_PAR07)/100)*(-1) Picture "999999,999,999.99"
     				  @ li , 203 PSAY TRB->VALFAT*(-1)-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"
     			  Else 
    				  @ li , 057 PSAY TRB->VALBRUT*(-1) Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT*(-1) Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT*(-1)-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
     			  Endif
			  ENDIF
			  	  nTVenBrut:= nTVenBrut- TRB->VALBRUT     
				  nTVenFat := nTVenFat - TRB->VALFAT	  	  
				  
			  	  If cPaisLoc == "BRA"
   					  nTVenIcm := nTVenIcm - TRB->VALICM
					  nTVenIpi := nTVenIpi - TRB->VALIPI
					  nTVenIss := nTVenIss - TRB->VALISS
					  nTVenRet := nTVenRet - TRB->ICMSRET
		    		  nTVenLiq := nTVenLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
		    	  Else
		    	      nTVenIvi := nTVenIvi - TRB->VALIVI
   		    	      nTVenIvd := nTVenIvd - TRB->VALIVD
		    		  nTVenLiq := nTVenLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD
		    	  Endif
		    	  	  
				  nTDtaBrut:= nTDtaBrut- TRB->VALBRUT
				  nTDtaFat := nTDtaFat - TRB->VALFAT				  
				  
				  If cPaisLoc == "BRA"
					  nTDtaIcm := nTDtaIcm - TRB->VALICM  
				      nTDtaIpi := nTDtaIpi - TRB->VALIPI
			  	      nTDtaIss := nTDtaIss - TRB->VALISS
					  nTDtaRet := nTDtaRet - TRB->ICMSRET				  
					  nTDtaLiq := nTDtaLiq - TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTDtaIvi := nTDtaIvi - TRB->VALIVI
   		    	      nTDTaIvd := nTDtaIvd - TRB->VALIVD
		    		  nTDtaLiq := nTDtaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
				  	  
				  nTLjaBrut:= nTLjaBrut- TRB->VALBRUT
				  nTLjaFat := nTLjaFat - TRB->VALFAT
				  
				  If cPaisLoc == "BRA"
					  nTLjaIcm := nTLjaIcm - TRB->VALICM
					  nTLjaIpi := nTLjaIpi - TRB->VALIPI
					  nTLjaIss := nTLjaIss - TRB->VALISS
					  nTLjaRet := nTLjaRet - TRB->ICMSRET				  
	 				  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTLjaIvi := nTLjaIvi - TRB->VALIVI
   		    	      nTLjaIvd := nTLjaIvd - TRB->VALIVD
		    		  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
 	        			  
				  nTGerlBrut:= nTGerlBrut - TRB->VALBRUT
				  nTGerlFat := nTGerlFat - TRB->VALFAT
				  
				  If cPaisLoc == "BRA"				  
					  nTGerlIcm := nTGerlIcm - TRB->VALICM 
					  nTGerlIpi := nTGerlIpi - TRB->VALIPI
					  nTGerlIss := nTGerlIss - TRB->VALISS
					  nTGerlRet := nTGerlRet - TRB->ICMSRET
					  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTGerIvi := nTGerIvi - TRB->VALIVI
   		    	      nTGerIvd := nTGerIvd - TRB->VALIVD
		    		  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
					  
		  ELSE          
				  IF MV_PAR10 == 1	
				      If cPaisLoc = "BRA"
    					  @ li , 053 PSAY TRB->VALBRUT Picture "999999,999,999.99"
						  @ li , 075 PSAY TRB->VALICM Picture "999999,999,999.99"
						  @ li , 097 PSAY TRB->VALIPI Picture "999999,999,999.99"
						  @ li , 119 PSAY TRB->VALISS Picture "999999,999,999.99"
						  @ li , 141 PSAY TRB->ICMSRET Picture "999999,999,999.99"
						  @ li , 163 PSAY TRB->VALFAT Picture "999999,999,999.99"
					      @ li , 185 PSAY (TRB->VALFAT*MV_PAR07)/100 Picture "999999,999,999.99"
	  				      @ li , 203 PSAY TRB->VALFAT-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"				     
	  				  Else
	    				  @ li , 057 PSAY TRB->VALBRUT Picture PesqPict("SF2","F2_VALBRUT")
    					  @ li , 101 PSAY TRB->VALIVD  Picture PesqPict("SF2","F2_VALIMP1")
    					  @ li , 138 PSAY TRB->VALIVI  Picture PesqPict("SF2","F2_VALIMP1")
    					  @ li , 167 PSAY TRB->VALFAT  Picture PesqPict("SF2","F2_VALFAT")
                          @ li , 202 PSAY TRB->VALFAT-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
	  				  Endif     
			     ENDIF

			  	  nTVenBrut:= nTVenBrut+ TRB->VALBRUT     
				  nTVenFat := nTVenFat + TRB->VALFAT	  	  
				  
			  	  If cPaisLoc == "BRA"
   					  nTVenIcm := nTVenIcm + TRB->VALICM
					  nTVenIpi := nTVenIpi + TRB->VALIPI
					  nTVenIss := nTVenIss + TRB->VALISS
					  nTVenRet := nTVenRet + TRB->ICMSRET
		    		  nTVenLiq := nTVenLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
		    	  Else
		    	      nTVenIvi := nTVenIvi + TRB->VALIVI
   		    	      nTVenIvd := nTVenIvd + TRB->VALIVD
		    		  nTVenLiq := nTVenLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD
		    	  Endif
		    	  	  
				  nTDtaBrut:= nTDtaBrut+ TRB->VALBRUT
				  nTDtaFat := nTDtaFat + TRB->VALFAT				  
				  
				  If cPaisLoc == "BRA"
					  nTDtaIcm := nTDtaIcm + TRB->VALICM  
				      nTDtaIpi := nTDtaIpi + TRB->VALIPI
			  	      nTDtaIss := nTDtaIss + TRB->VALISS
					  nTDtaRet := nTDtaRet + TRB->ICMSRET				  
					  nTDtaLiq := nTDtaLiq + TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTDtaIvi := nTDtaIvi + TRB->VALIVI
   		    	      nTDTaIvd := nTDtaIvd + TRB->VALIVD
		    		  nTDtaLiq := nTDtaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
				  	  
				  nTLjaBrut:= nTLjaBrut+ TRB->VALBRUT
				  nTLjaFat := nTLjaFat + TRB->VALFAT
				  
				  If cPaisLoc == "BRA"
					  nTLjaIcm := nTLjaIcm + TRB->VALICM
					  nTLjaIpi := nTLjaIpi + TRB->VALIPI
					  nTLjaIss := nTLjaIss + TRB->VALISS
					  nTLjaRet := nTLjaRet + TRB->ICMSRET				  
	 				  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTLjaIvi := nTLjaIvi + TRB->VALIVI
   		    	      nTLjaIvd := nTLjaIvd + TRB->VALIVD
		    		  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
 	        			  
				  nTGerlBrut:= nTGerlBrut + TRB->VALBRUT
				  nTGerlFat := nTGerlFat + TRB->VALFAT
				  
				  If cPaisLoc == "BRA"				  
					  nTGerlIcm := nTGerlIcm + TRB->VALICM 
					  nTGerlIpi := nTGerlIpi + TRB->VALIPI
					  nTGerlIss := nTGerlIss + TRB->VALISS
					  nTGerlRet := nTGerlRet + TRB->ICMSRET
					  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTGerIvi := nTGerIvi + TRB->VALIVI
   		    	      nTGerIvd := nTGerIvd + TRB->VALIVD
		    		  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
  		End            
  		
  		nContReg := nContReg + 1
  		IF  nContReg == LastRec()
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
				ELSE
			      	@ li , 000 PSAY DTOC(dData)
				   	@ li , 011 PSAY cLoja
				   	@ li , 016 PSAY cVend
				ENDIF
				
				If cPaisLoc == "BRA"
  					@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
               @ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     				
	          Else
    			   @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
   				@ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					@ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				@ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
               @ li , 202 PSAY nTVenLiq  Picture PesqPict("SF2","F2_VALFAT")
	          Endif
	                
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTVenBrut := 0
				nTVenIcm := 0
				nTVenIpi := 0
				nTVenIss := 0
				nTVenRet := 0
				nTVenFat := 0 
				nTVenLiq := 0                
				nTVenIvd := 0
				nTVenIvi := 0
				cVend     := TRB->VEND
				li := li + 1
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
				ELSE
		      	@ li , 000 PSAY DTOC(dData)
			   	@ li , 011 PSAY cLoja
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
       	            @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     								
				Else
    				  @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
  					  @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					  @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
				Endif
				      
				li := li + 1
				nTLjaBrut := 0
				nTLjaIcm := 0
				nTLjaIpi := 0
				nTLjaIss := 0
				nTLjaRet := 0
				nTLjaFat := 0 
				nTLjaLiq := 0
				nTLjaIvd := 0
				nTLjaIvi := 0				
				
				cLoja     := TRB->FILIAL
				li := li + 1
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
				ELSE
		      		@ li , 000 PSAY DTOC(dData)
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			      @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     								
			    Else
    				  @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					  @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
			    Endif
			      
			   li := li + 1
				nTDtaBrut := 0
				nTDtaIcm := 0
				nTDtaIpi := 0	
				nTDtaIss := 0	
				nTDtaRet := 0
				nTDtaFat := 0 
				nTDtaLiq := 0
				nTDtaIvd := 0 
				nTDtaIvi := 0
				
				dData     := TRB->EMISSAO 
			EndIF
Case aReturn[8] == 2 
        SubTotal2()
		  IF MV_PAR10 == 1	
			  li := li + 1
			  @ li , 000 PSAY DTOC(TRB->EMISSAO)
			  @ li , 011 PSAY TRB->FILIAL
			  @ li , 016 PSAY TRB->CLIENTE 
			  @ li , 024 PSAY TRB->SERIE+"/"+TRB->DOC
           If cPaisLoc == "BRA"
     					@ li, 037 PSAY TRB->VEND
     					@ li, 048 PSAY TRB->TIPO
           Else
			  			@ li , 041 PSAY TRB->VEND
			  			@ li , 052 PSAY TRB->TIPO 
			  Endif
	     ENDIF
		  IF TRB->TIPO == "D"
			  IF MV_PAR10 == 1	
			     If cPaisLoc == "BRA"
					  @ li , 053 PSAY TRB->VALBRUT*(-1) Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM*(-1) Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI*(-1) Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS*(-1) Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET*(-1) Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT*(-1) Picture "999999,999,999.99"
				      @ li , 185 PSAY ((TRB->VALFAT*MV_PAR07)/100)*(-1) Picture "999999,999,999.99"
				      @ li , 203 PSAY TRB->VALFAT*(-1)-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"			     
				  Else    
    				  @ li , 057 PSAY TRB->VALBRUT*(-1) Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT*(-1) Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT*(-1)-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
				  Endif
		     ENDIF
		     
				  nTCliBrut:= nTCliBrut- TRB->VALBRUT
				  nTCliFat := nTCliFat - TRB->VALFAT

    	          If cPaisLoc == "BRA"			  			  
					  nTCliIcm := nTCliIcm - TRB->VALICM
					  nTCliIpi := nTCliIpi - TRB->VALIPI
					  nTCliIss := nTCliIss - TRB->VALISS
					  nTCliRet := nTCliRet - TRB->ICMSRET
					  nTCliLiq := nTCliLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)			  
                  Else
		    	      nTCliIvi := nTCliIvi - TRB->VALIVI
   		    	      nTCliIvd := nTCliIvd - TRB->VALIVD
		    		  nTCliLiq := nTCliLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				                    
                  Endif
                  
				  nTDtaBrut:= nTDtaBrut- TRB->VALBRUT
				  nTDtaFat := nTDtaFat - TRB->VALFAT				  
				  
				  If cPaisLoc == "BRA"
					  nTDtaIcm := nTDtaIcm - TRB->VALICM  
				      nTDtaIpi := nTDtaIpi - TRB->VALIPI
			  	      nTDtaIss := nTDtaIss - TRB->VALISS
					  nTDtaRet := nTDtaRet - TRB->ICMSRET				  
					  nTDtaLiq := nTDtaLiq - TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTDtaIvi := nTDtaIvi - TRB->VALIVI
   		    	      nTDTaIvd := nTDtaIvd - TRB->VALIVD
		    		  nTDtaLiq := nTDtaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
				  	  
				  nTLjaBrut:= nTLjaBrut- TRB->VALBRUT
				  nTLjaFat := nTLjaFat - TRB->VALFAT
				  
				  If cPaisLoc == "BRA"
					  nTLjaIcm := nTLjaIcm - TRB->VALICM
					  nTLjaIpi := nTLjaIpi - TRB->VALIPI
					  nTLjaIss := nTLjaIss - TRB->VALISS
					  nTLjaRet := nTLjaRet - TRB->ICMSRET				  
	 				  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTLjaIvi := nTLjaIvi - TRB->VALIVI
   		    	      nTLjaIvd := nTLjaIvd - TRB->VALIVD
		    		  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
 	        			  
				  nTGerlBrut:= nTGerlBrut - TRB->VALBRUT
				  nTGerlFat := nTGerlFat - TRB->VALFAT
				  
				  If cPaisLoc == "BRA"				  
					  nTGerlIcm := nTGerlIcm - TRB->VALICM 
					  nTGerlIpi := nTGerlIpi - TRB->VALIPI
					  nTGerlIss := nTGerlIss - TRB->VALISS
					  nTGerlRet := nTGerlRet - TRB->ICMSRET
					  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTGerIvi := nTGerIvi - TRB->VALIVI
   		    	      nTGerIvd := nTGerIvd - TRB->VALIVD
		    		  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif		  
			  
		  ELSE          
			  IF MV_PAR10 == 1	
			      If cPaisLoc == "BRA" 
					  @ li , 053 PSAY TRB->VALBRUT Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT Picture "999999,999,999.99"
				     @ li , 185 PSAY (TRB->VALFAT*MV_PAR07)/100 Picture "999999,999,999.99"
				     @ li , 203 PSAY TRB->VALFAT-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"				     			     
				  Else  
    				  @ li , 057 PSAY TRB->VALBRUT Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
				  Endif
		     ENDIF                               

				  nTCliBrut:= nTCliBrut+ TRB->VALBRUT
				  nTCliFat := nTCliFat + TRB->VALFAT

    	          If cPaisLoc == "BRA"			  			  
					  nTCliIcm := nTCliIcm + TRB->VALICM
					  nTCliIpi := nTCliIpi + TRB->VALIPI
					  nTCliIss := nTCliIss + TRB->VALISS
					  nTCliRet := nTCliRet + TRB->ICMSRET
					  nTCliLiq := nTCliLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)			  
                  Else
		    	      nTCliIvi := nTCliIvi + TRB->VALIVI
   		    	      nTCliIvd := nTCliIvd + TRB->VALIVD
		    		  nTCliLiq := nTCliLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				                    
                  Endif
                  
				  nTDtaBrut:= nTDtaBrut+ TRB->VALBRUT
				  nTDtaFat := nTDtaFat + TRB->VALFAT				  
				  
				  If cPaisLoc == "BRA"
					  nTDtaIcm := nTDtaIcm + TRB->VALICM  
				      nTDtaIpi := nTDtaIpi + TRB->VALIPI
			  	      nTDtaIss := nTDtaIss + TRB->VALISS
					  nTDtaRet := nTDtaRet + TRB->ICMSRET				  
					  nTDtaLiq := nTDtaLiq + TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTDtaIvi := nTDtaIvi + TRB->VALIVI
   		    	      nTDTaIvd := nTDtaIvd + TRB->VALIVD
		    		  nTDtaLiq := nTDtaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
				  	  
				  nTLjaBrut:= nTLjaBrut+ TRB->VALBRUT
				  nTLjaFat := nTLjaFat + TRB->VALFAT
				  
				  If cPaisLoc == "BRA"
					  nTLjaIcm := nTLjaIcm + TRB->VALICM
					  nTLjaIpi := nTLjaIpi + TRB->VALIPI
					  nTLjaIss := nTLjaIss + TRB->VALISS
					  nTLjaRet := nTLjaRet + TRB->ICMSRET				  
	 				  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTLjaIvi := nTLjaIvi + TRB->VALIVI
   		    	      nTLjaIvd := nTLjaIvd + TRB->VALIVD
		    		  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif
 	        			  
				  nTGerlBrut:= nTGerlBrut + TRB->VALBRUT
				  nTGerlFat := nTGerlFat + TRB->VALFAT
				  
				  If cPaisLoc == "BRA"				  
					  nTGerlIcm := nTGerlIcm + TRB->VALICM 
					  nTGerlIpi := nTGerlIpi + TRB->VALIPI
					  nTGerlIss := nTGerlIss + TRB->VALISS
					  nTGerlRet := nTGerlRet + TRB->ICMSRET
					  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
				  Else
		    	      nTGerIvi := nTGerIvi + TRB->VALIVI
   		    	      nTGerIvd := nTGerIvd + TRB->VALIVD
		    		  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
				  Endif		  
				  
  		End       
  		
    	nContReg := nContReg + 1
	  	IF  nContReg == LastRec()
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0031+cCli       //"Ttl.Cliente"
			   ELSE
				   @ li , 000 PSAY DTOC(dData)
				   @ li , 011 PSAY cLoja
				   @ li , 016 PSAY cCli 
				ENDIF  
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTCliBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTCliIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTCliIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTCliIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTCliRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTCliFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTCliFat*MV_PAR07)/100  Picture "999999,999,999.99"
			      @ li , 203 PSAY nTCliLiq  Picture "999999,999,999.99"				     												
		        Else
    				  @ li , 057 PSAY nTCliBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTCliIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					  @ li , 138 PSAY nTCliIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY nTCliFat  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY nTCliLiq  Picture PesqPict("SF2","F2_VALFAT")
		        Endif
		        
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTCliBrut := 0
				nTCliIcm := 0
				nTCliIpi := 0
				nTCliIss := 0
				nTCliRet := 0
				nTCliFat := 0 
				nTCliLiq := 0
				nTCliIvd := 0 
				nTCliIvi := 0
				
				cCli      := TRB->CLIENTE
				li := li + 1
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			   ELSE
				   @ li , 000 PSAY DTOC(dData)
				   @ li , 011 PSAY cLoja
				ENDIF
				
				If cPaisLoc == "BRA"
    				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"				
					@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			      @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     												
			    Else
    				  @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
   			     @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					  @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
			    Endif
			      
				li := li + 1 
				nTLjaBrut := 0
				nTLjaIcm := 0
				nTLjaIpi := 0
				nTLjaIss := 0
				nTLjaRet := 0
				nTLjaFat := 0 
				nTLjaLiq := 0
				nTLjaIvd := 0 
				nTLjaIvi := 0
				
				cLoja     := TRB->FILIAL
				li := li + 1
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
			   ELSE
				   @ li , 000 PSAY DTOC(dData)
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			      @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     												
                Else    
    				  @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
  					  @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
                Endif
                 			      
				nTDtaBrut := 0
				nTDtaIcm := 0
				nTDtaIpi := 0	
				nTDtaIss := 0	
				nTDtaRet := 0
				nTDtaFat := 0 
				nTDtaLiq := 0
				nTDtaIvd := 0 
				nTDtaIvi := 0				
			
				dData     := TRB->EMISSAO 
				li := li + 1          
		EndIF
Case aReturn[8] == 3 
        SubTotal3()
		  IF MV_PAR10 == 1	
			  li := li + 1
			  @ li , 000 PSAY DTOC(TRB->EMISSAO)
			  @ li , 011 PSAY TRB->FILIAL
			  @ li , 014 PSAY TRB->SERIE+"/"+TRB->DOC
           If cPaisLoc == "BRA"
			  		@ li , 027 PSAY TRB->VEND
			  		@ li , 037 PSAY TRB->CLIENTE 
			 		@ li , 048 PSAY TRB->TIPO 
			 Else
			      @ li, 031 PSAY TRB->VEND
			      @ li, 041 PSAY TRB->CLIENTE
			      @ li, 052 PSAY TRB->TIPO
			 Endif
		  ENDIF	
		  IF TRB->TIPO == "D"
			  IF MV_PAR10 == 1	
			  
			      If cPaisLoc == "BRA"
					  @ li , 053 PSAY TRB->VALBRUT*(-1) Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM*(-1) Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI*(-1) Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS*(-1) Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET*(-1) Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT*(-1) Picture "999999,999,999.99"
				      @ li , 185 PSAY ((TRB->VALFAT*MV_PAR07)/100)*(-1) Picture "999999,999,999.99"
		     		  @ li , 203 PSAY TRB->VALFAT*(-1)-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"			     
		     	  Else 
    				  @ li , 057 PSAY TRB->VALBRUT*(-1) Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT*(-1) Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT*(-1)-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
		     	  Endif	  
		     ENDIF              

       		  nTNFBrut:= nTNFBrut- TRB->VALBRUT
       		  nTNFFat := nTNFFat - TRB->VALFAT
       		                    		     
              If cPaisLoc == "BRA"
				  nTNFIcm := nTNFIcm - TRB->VALICM
				  nTNFIpi := nTNFIpi - TRB->VALIPI
				  nTNFIss := nTNFIss - TRB->VALISS
				  nTNFRet := nTNFRet - TRB->ICMSRET			  
				  nTNFLiq := nTNFLiq - TRB->VALFAT - TRB->VALICM - TRB->VALIPI - TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)		
              Else 
	    	      nTNFIvi := nTDtaIvi - TRB->VALIVI
	    	      nTNFIvd := nTDtaIvd - TRB->VALIVD
	    		  nTNFLiq := nTDtaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				                
              Endif				  

			  nTDtaBrut:= nTDtaBrut- TRB->VALBRUT
			  nTDtaFat := nTDtaFat - TRB->VALFAT				  
				  
			  If cPaisLoc == "BRA"
				  nTDtaIcm := nTDtaIcm - TRB->VALICM  
			      nTDtaIpi := nTDtaIpi - TRB->VALIPI
		  	      nTDtaIss := nTDtaIss - TRB->VALISS
				  nTDtaRet := nTDtaRet - TRB->ICMSRET				  
				  nTDtaLiq := nTDtaLiq - TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTDtaIvi := nTDtaIvi - TRB->VALIVI
	    	      nTDTaIvd := nTDtaIvd - TRB->VALIVD
	    		  nTDtaLiq := nTDtaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
				  	  
			  nTLjaBrut:= nTLjaBrut- TRB->VALBRUT
			  nTLjaFat := nTLjaFat - TRB->VALFAT
				  
			  If cPaisLoc == "BRA"
				  nTLjaIcm := nTLjaIcm - TRB->VALICM
				  nTLjaIpi := nTLjaIpi - TRB->VALIPI
				  nTLjaIss := nTLjaIss - TRB->VALISS
				  nTLjaRet := nTLjaRet - TRB->ICMSRET				  
 				  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTLjaIvi := nTLjaIvi - TRB->VALIVI
	    	      nTLjaIvd := nTLjaIvd - TRB->VALIVD
	    		  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
 	        			  
			  nTGerlBrut:= nTGerlBrut - TRB->VALBRUT
			  nTGerlFat := nTGerlFat - TRB->VALFAT
				  
			  If cPaisLoc == "BRA"				  
				  nTGerlIcm := nTGerlIcm - TRB->VALICM 
				  nTGerlIpi := nTGerlIpi - TRB->VALIPI
				  nTGerlIss := nTGerlIss - TRB->VALISS
				  nTGerlRet := nTGerlRet - TRB->ICMSRET
				  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTGerIvi := nTGerIvi - TRB->VALIVI
	    	      nTGerIvd := nTGerIvd - TRB->VALIVD
	    		  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif		  		  
			  
		  ELSE          
			  IF MV_PAR10 == 1	
			      If cPaisLoc == "BRA"
					  @ li , 053 PSAY TRB->VALBRUT Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT Picture "999999,999,999.99"
	 			      @ li , 185 PSAY (TRB->VALFAT*MV_PAR07)/100 Picture "999999,999,999.99"
					  @ li , 203 PSAY TRB->VALFAT-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"				     					  
                  Else 
    				  @ li , 057 PSAY TRB->VALBRUT Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
                  Endif					  
           ENDIF
 
        		  nTNFBrut:= nTNFBrut+ TRB->VALBRUT
       		  nTNFFat := nTNFFat + TRB->VALFAT
       		                    		     
              If cPaisLoc == "BRA"
				  nTNFIcm := nTNFIcm + TRB->VALICM
				  nTNFIpi := nTNFIpi + TRB->VALIPI
				  nTNFIss := nTNFIss + TRB->VALISS
				  nTNFRet := nTNFRet + TRB->ICMSRET			  
				  nTNFLiq := nTNFLiq + TRB->VALFAT - TRB->VALICM - TRB->VALIPI - TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)		
              Else 
	    	      nTNFIvi := nTDtaIvi + TRB->VALIVI
	    	      nTNFIvd := nTDtaIvd + TRB->VALIVD
	    		  nTNFLiq := nTDtaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				                
              Endif				  

			  nTDtaBrut:= nTDtaBrut+ TRB->VALBRUT
			  nTDtaFat := nTDtaFat + TRB->VALFAT				  
				  
			  If cPaisLoc == "BRA"
				  nTDtaIcm := nTDtaIcm + TRB->VALICM  
			      nTDtaIpi := nTDtaIpi + TRB->VALIPI
		  	      nTDtaIss := nTDtaIss + TRB->VALISS
				  nTDtaRet := nTDtaRet + TRB->ICMSRET				  
				  nTDtaLiq := nTDtaLiq + TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTDtaIvi := nTDtaIvi + TRB->VALIVI
	    	      nTDTaIvd := nTDtaIvd + TRB->VALIVD
	    		  nTDtaLiq := nTDtaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
				  	  
			  nTLjaBrut:= nTLjaBrut+ TRB->VALBRUT
			  nTLjaFat := nTLjaFat + TRB->VALFAT
				  
			  If cPaisLoc == "BRA"
				  nTLjaIcm := nTLjaIcm + TRB->VALICM
				  nTLjaIpi := nTLjaIpi + TRB->VALIPI
				  nTLjaIss := nTLjaIss + TRB->VALISS
				  nTLjaRet := nTLjaRet + TRB->ICMSRET				  
 				  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTLjaIvi := nTLjaIvi + TRB->VALIVI
	    	      nTLjaIvd := nTLjaIvd + TRB->VALIVD
	    		  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
 	        			  
			  nTGerlBrut:= nTGerlBrut + TRB->VALBRUT
			  nTGerlFat := nTGerlFat + TRB->VALFAT
				  
			  If cPaisLoc == "BRA"				  
				  nTGerlIcm := nTGerlIcm + TRB->VALICM 
				  nTGerlIpi := nTGerlIpi + TRB->VALIPI
				  nTGerlIss := nTGerlIss + TRB->VALISS
				  nTGerlRet := nTGerlRet + TRB->ICMSRET
				  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTGerIvi := nTGerIvi + TRB->VALIVI
	    	      nTGerIvd := nTGerIvd + TRB->VALIVD
	    		  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif		  		        

  		End
   	nContReg := nContReg + 1
  		IF  nContReg == LastRec()
			li := li + 1 
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0032+cNF       //"Ttl.Nota Fiscal
			ELSE
				@ li , 000 PSAY DTOC(dData)
				@ li , 011 PSAY cLoja
				@ li , 016 PSAY cNF
         ENDIF 
                                  
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTNFBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTNFIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTNFIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTNFIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTNFRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTNFFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTNFFat*MV_PAR07)/100  Picture "999999,999,999.99"  
			   @ li , 203 PSAY nTNFLiq  Picture "999999,999,999.99"				     												
	        Else   
   				  @ li , 057 PSAY nTNFBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTNFIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTNFIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTNFFat  Picture PesqPict("SF2","F2_VALFAT")
                  @ li , 202 PSAY nTNFLiq  Picture PesqPict("SF2","F2_VALFAT")
	        Endif
	         		   
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTNFBrut := 0
			nTNFIcm := 0
			nTNFIpi := 0
			nTNFIss := 0
			nTNFRet := 0
			nTNFFat := 0 
			nTNFLiq := 0
			nTNFIvd := 0 
			nTNFIvi := 0			
			
			cNF     := TRB->SERIE+"/"+TRB->DOC
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			ELSE
				@ li , 000 PSAY DTOC(dData)
				@ li , 011 PSAY cLoja
         ENDIF
         
            If cPaisLoc == "BRA" 
				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     															
			Else
  				  @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                  @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
			li := li + 1 
			nTLjaBrut := 0
			nTLjaIcm := 0
			nTLjaIpi := 0
			nTLjaIss := 0
			nTLjaRet := 0
			nTLjaFat := 0 
			nTLjaLiq := 0                 
			nTLjaIvd := 0 
			nTLjaIvi := 0                 		
			
			cLoja     := TRB->FILIAL
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
			ELSE
				@ li , 000 PSAY DTOC(dData)
         ENDIF            
         
            If cPaisLoc == "BRA"
  	 			@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
	  			@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																		
			Else    
  				  @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
                  @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
			nTDtaBrut := 0
			nTDtaIcm := 0
			nTDtaIpi := 0	
			nTDtaIss := 0	
			nTDtaRet := 0
			nTDtaFat := 0 
			nTDtaLiq := 0
			nTDtaIvd := 0 
			nTDtaIvi := 0	
						
			dData     := TRB->EMISSAO 
			li := li + 1          
		EndIF
Case aReturn[8] == 4 
        SubTotal4()
		  IF MV_PAR10 == 1	
			  li := li + 1
			  @ li , 000 PSAY TRB->VEND
			  @ li , 009 PSAY DTOC(TRB->EMISSAO)
			  @ li , 020 PSAY TRB->FILIAL
			  @ li , 024 PSAY TRB->SERIE+"/"+TRB->DOC
			  If cPaisLoc == "BRA"
			  		@ li , 037 PSAY TRB->CLIENTE 
			  		@ li , 048 PSAY TRB->TIPO 
			  Else
			  		@ li, 041 PSAY TRB->CLIENTE
			  		@ li, 052 PSAY TRB->TIPO
			  Endif
		  ENDIF
		  IF TRB->TIPO == "D"
			  IF MV_PAR10 == 1	      
			      If cPaisLoc == "BRA"
					  @ li , 053 PSAY TRB->VALBRUT*(-1) Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM*(-1) Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI*(-1) Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS*(-1) Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET*(-1) Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT*(-1) Picture "999999,999,999.99"
				     @ li , 185 PSAY ((TRB->VALFAT*MV_PAR07)/100)*(-1) Picture "999999,999,999.99"
				     @ li , 203 PSAY TRB->VALFAT*(-1)-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"
				  Else 
    				  @ li , 057 PSAY TRB->VALBRUT*(-1) Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI*(-1) Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT*(-1) Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT*(-1)-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
				  Endif   
           ENDIF                     
           
		  	  nTVenBrut:= nTVenBrut- TRB->VALBRUT     
			  nTVenFat := nTVenFat - TRB->VALFAT	  	  
				  
		  	  If cPaisLoc == "BRA"
   				  nTVenIcm := nTVenIcm - TRB->VALICM
				  nTVenIpi := nTVenIpi - TRB->VALIPI
				  nTVenIss := nTVenIss - TRB->VALISS
				  nTVenRet := nTVenRet - TRB->ICMSRET
	    		  nTVenLiq := nTVenLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
	    	  Else
	    	      nTVenIvi := nTVenIvi - TRB->VALIVI
   	    	      nTVenIvd := nTVenIvd - TRB->VALIVD
	    		  nTVenLiq := nTVenLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD
	    	  Endif
		    	  	  
			  nTDtaBrut:= nTDtaBrut- TRB->VALBRUT
			  nTDtaFat := nTDtaFat - TRB->VALFAT				  
				  
			  If cPaisLoc == "BRA"
				  nTDtaIcm := nTDtaIcm - TRB->VALICM  
			      nTDtaIpi := nTDtaIpi - TRB->VALIPI
		  	      nTDtaIss := nTDtaIss - TRB->VALISS
				  nTDtaRet := nTDtaRet - TRB->ICMSRET				  
				  nTDtaLiq := nTDtaLiq - TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTDtaIvi := nTDtaIvi - TRB->VALIVI
   	    	      nTDTaIvd := nTDtaIvd - TRB->VALIVD
		   		  nTDtaLiq := nTDtaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
				  	  
			  nTLjaBrut:= nTLjaBrut- TRB->VALBRUT
			  nTLjaFat := nTLjaFat - TRB->VALFAT
				  
			  If cPaisLoc == "BRA"
				  nTLjaIcm := nTLjaIcm - TRB->VALICM
				  nTLjaIpi := nTLjaIpi - TRB->VALIPI
				  nTLjaIss := nTLjaIss - TRB->VALISS
				  nTLjaRet := nTLjaRet - TRB->ICMSRET				  
	 			  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
		   	      nTLjaIvi := nTLjaIvi - TRB->VALIVI
   		   	      nTLjaIvd := nTLjaIvd - TRB->VALIVD
		   		  nTLjaLiq := nTLjaLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif                     
 	        			  
			  nTGerlBrut:= nTGerlBrut - TRB->VALBRUT
			  nTGerlFat := nTGerlFat - TRB->VALFAT
				  
			  If cPaisLoc == "BRA"				  
				  nTGerlIcm := nTGerlIcm - TRB->VALICM 
				  nTGerlIpi := nTGerlIpi - TRB->VALIPI
				  nTGerlIss := nTGerlIss - TRB->VALISS
				  nTGerlRet := nTGerlRet - TRB->ICMSRET
				  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
		   	      nTGerIvi := nTGerIvi - TRB->VALIVI
   		   	      nTGerIvd := nTGerIvd - TRB->VALIVD
		   		  nTGerlLiq := nTGerlLiq - TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif           
		  ELSE          
			  IF MV_PAR10 == 1	        
			  
			      If cPaisLoc == "BRA"
					  @ li , 053 PSAY TRB->VALBRUT Picture "999999,999,999.99"
					  @ li , 075 PSAY TRB->VALICM Picture "999999,999,999.99"
					  @ li , 097 PSAY TRB->VALIPI Picture "999999,999,999.99"
					  @ li , 119 PSAY TRB->VALISS Picture "999999,999,999.99"
					  @ li , 141 PSAY TRB->ICMSRET Picture "999999,999,999.99"
					  @ li , 163 PSAY TRB->VALFAT Picture "999999,999,999.99"
				      @ li , 185 PSAY (TRB->VALFAT*MV_PAR07)/100 Picture "999999,999,999.99"
				      @ li , 203 PSAY TRB->VALFAT-TRB->VALICM-TRB->VALIPI-TRB->VALISS-TRB->ICMSRET-((TRB->VALFAT*MV_PAR07)/100) Picture "999999,999,999.99"				     			     
				  Else 
    				  @ li , 057 PSAY TRB->VALBRUT Picture PesqPict("SF2","F2_VALBRUT")
    				  @ li , 101 PSAY TRB->VALIVD  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 138 PSAY TRB->VALIVI  Picture PesqPict("SF2","F2_VALIMP1")
    				  @ li , 167 PSAY TRB->VALFAT  Picture PesqPict("SF2","F2_VALFAT")
                      @ li , 202 PSAY TRB->VALFAT-TRB->VALIVD-TRB->VALIVI Picture PesqPict("SF2","F2_VALFAT")
				  Endif
				      
           ENDIF  
           
		  	  nTVenBrut:= nTVenBrut+ TRB->VALBRUT     
			  nTVenFat := nTVenFat + TRB->VALFAT	  	  
				  
		  	  If cPaisLoc == "BRA"
   				  nTVenIcm := nTVenIcm + TRB->VALICM
				  nTVenIpi := nTVenIpi + TRB->VALIPI
				  nTVenIss := nTVenIss + TRB->VALISS
				  nTVenRet := nTVenRet + TRB->ICMSRET
	    		  nTVenLiq := nTVenLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
	    	  Else
	    	      nTVenIvi := nTVenIvi + TRB->VALIVI
   	    	      nTVenIvd := nTVenIvd + TRB->VALIVD
	    		  nTVenLiq := nTVenLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD
	    	  Endif
		    	  	  
			  nTDtaBrut:= nTDtaBrut+ TRB->VALBRUT
			  nTDtaFat := nTDtaFat + TRB->VALFAT				  
				  
			  If cPaisLoc == "BRA"
				  nTDtaIcm := nTDtaIcm + TRB->VALICM  
			      nTDtaIpi := nTDtaIpi + TRB->VALIPI
		  	      nTDtaIss := nTDtaIss + TRB->VALISS
				  nTDtaRet := nTDtaRet + TRB->ICMSRET				  
				  nTDtaLiq := nTDtaLiq + TRB->VALFAT - TRB->VALICM - TRB->VALIPI-TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
	    	      nTDtaIvi := nTDtaIvi + TRB->VALIVI
   	    	      nTDTaIvd := nTDtaIvd + TRB->VALIVD
		   		  nTDtaLiq := nTDtaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif
				  	  
			  nTLjaBrut:= nTLjaBrut+ TRB->VALBRUT
			  nTLjaFat := nTLjaFat + TRB->VALFAT
				  
			  If cPaisLoc == "BRA"
				  nTLjaIcm := nTLjaIcm + TRB->VALICM
				  nTLjaIpi := nTLjaIpi + TRB->VALIPI
				  nTLjaIss := nTLjaIss + TRB->VALISS
				  nTLjaRet := nTLjaRet + TRB->ICMSRET				  
	 			  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
		   	      nTLjaIvi := nTLjaIvi + TRB->VALIVI
   		   	      nTLjaIvd := nTLjaIvd + TRB->VALIVD
		   		  nTLjaLiq := nTLjaLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif                     
 	        			  
			  nTGerlBrut:= nTGerlBrut + TRB->VALBRUT
			  nTGerlFat := nTGerlFat + TRB->VALFAT
				  
			  If cPaisLoc == "BRA"				  
				  nTGerlIcm := nTGerlIcm + TRB->VALICM 
				  nTGerlIpi := nTGerlIpi + TRB->VALIPI
				  nTGerlIss := nTGerlIss + TRB->VALISS
				  nTGerlRet := nTGerlRet + TRB->ICMSRET
				  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALICM - TRB->VALIPI -TRB->VALISS - TRB->ICMSRET - ((TRB->VALFAT*MV_PAR07)/100)
			  Else
		   	      nTGerIvi := nTGerIvi + TRB->VALIVI
   		   	      nTGerIvd := nTGerIvd + TRB->VALIVD
		   		  nTGerlLiq := nTGerlLiq + TRB->VALFAT  - TRB->VALIVI - TRB->VALIVD				  
			  Endif                     
          
  		End
   	nContReg := nContReg + 1
	IF  nContReg == LastRec()
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			ELSE
				@ li , 000 PSAY cVend
				@ li , 009 PSAY DTOC(dData)
				@ li , 020 PSAY cLoja
         ENDIF                                            
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																		
			Else
   				  @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                     @ li , 202 PSAY nTLjaLiq Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTLjaBrut := 0
			nTLjaIcm := 0
			nTLjaIpi := 0
			nTLjaIss := 0
			nTLjaRet := 0
			nTLjaFat := 0 
			nTLjaLiq := 0                 
			nTLjaIvd := 0 
			nTLjaIvi := 0                 
			
			cLoja     := TRB->FILIAL
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
			ELSE
				@ li , 000 PSAY cVend
				@ li , 009 PSAY DTOC(dData)
         ENDIF      
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																		
			Else
   				  @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
                     @ li , 202 PSAY nTDtaLiq Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
			nTDtaBrut := 0
			nTDtaIcm := 0
			nTDtaIpi := 0	
			nTDtaIss := 0	
			nTDtaRet := 0
			nTDtaFat := 0 
			nTDtaLiq := 0
			nTDtaIvd := 0 
			nTDtaIvi := 0
			
			dData     := TRB->EMISSAO 
			li := li + 1          
			li := li + 1 
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
			ELSE
				@ li , 000 PSAY cVend
         ENDIF                      
            If cPaisLoc == "BRA" 
				@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
	 			@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     																		
			Else
   				  @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
   				  @ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
   				  @ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
                     @ li , 202 PSAY nTVenLiq Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
			li := li + 1
			nTVenBrut := 0
			nTVenIcm := 0
			nTVenIpi := 0
			nTVenIss := 0
			nTVenRet := 0
			nTVenFat := 0 
			nTVenLiq := 0              
			nTVenIvd := 0 
			nTVenIvi := 0              		
			
			cVend     := TRB->VEND
		EndIF

		Otherwise 
		Return(.T.)
Endcase

   TRB->(DBSKIP())
EndDo

//TOTALIZADOR GERAL PARA AS ORDENS DE QUEBRA
li:=li+2
@ li , 000 PSAY STR0022     //"Total Geral "

If cPaisLoc == "BRA"
	@ li , 053 PSAY nTGerlBrut Picture "999999,999,999.99"
	@ li , 075 PSAY nTGerlIcm  Picture "999999,999,999.99"
	@ li , 097 PSAY nTGerlIpi  Picture "999999,999,999.99"
	@ li , 119 PSAY nTGerlIss  Picture "999999,999,999.99"
	@ li , 141 PSAY nTGerlRet  Picture "999999,999,999.99"
	@ li , 163 PSAY nTGerlFat  Picture "999999,999,999.99"
	@ li , 185 PSAY (nTGerlFat*MV_PAR07)/100 Picture "999999,999,999.99"
	@ li , 203 PSAY nTGerlLiq  Picture "999999,999,999.99"				     															
Else
    @ li , 057 PSAY nTGerlBrut Picture PesqPict("SF2","F2_VALBRUT")
    @ li , 101 PSAY nTGerIvd   Picture PesqPict("SF2","F2_VALIMP1")
    @ li , 138 PSAY nTGerIvi   Picture PesqPict("SF2","F2_VALIMP1")
    @ li , 167 PSAY nTGerlFat  Picture PesqPict("SF2","F2_VALFAT")
    @ li , 202 PSAY nTGerlLiq Picture PesqPict("SF2","F2_VALFAT")
Endif
	
Roda(0,"",cTamanho)
//dbSelectArea("SF2")
//dbClosearea()
dbSelectArea("TRB")
dbClosearea()

Ferase(cIndF2+OrdBagExt()) //Apaga indice SF2
Ferase(cIndex+OrdBagExt()) //Apaga indice 
Ferase(cNomeArq+".DBF")    // Apaga arquivo de Trabalho   

RetIndex("SF2")

Set Filter To
If aReturn[5] = 1
	Set Printer To
	dbCommitAll()
	ourspool(cWnrel)
Endif
MS_FLUSH()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal1³ Autor ³ Humberto da S. Favero ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal1() 												           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal1()
Do Case 
	Case dData  <> TRB->EMISSAO  
  		nOpc:=1
	Case cLoja  <> TRB->FILIAL 
  		nOpc:=2
	Case cVend <> TRB->VEND  
  		nOpc:=3
	Otherwise 
		Return(.T.)
Endcase
IF  nOpc = 3  // Quebra Por Vendedor
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
				ELSE
		      	@ li , 000 PSAY DTOC(dData)
			   	@ li , 011 PSAY cLoja
			   	@ li , 016 PSAY cVend
				ENDIF                   
				
				If cPaisLoc == "BRA" 
					@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
 					@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
				   	@ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     																			
				Else 
				    @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
				 	 @ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTVenLiq  Picture PesqPict("SF2","F2_VALFAT")
				Endif   	
				
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
		      
				nTVenBrut := 0
				nTVenIcm := 0
				nTVenIpi := 0
				nTVenIss := 0
				nTVenRet := 0
				nTVenFat := 0
				nTVenLiq := 0 
				nTVenIvd := 0
				nTVenIvi := 0 
				
				cVend     := TRB->VEND
ElseIF  nOpc = 2 // Quebra Por Filial
	IF nTVenBrut <> 0
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
				ELSE
		      	@ li , 000 PSAY DTOC(dData)
			   	@ li , 011 PSAY cLoja
			   	@ li , 016 PSAY cVend
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
	            @ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     																			
	            Else
				    @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
					@ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTVenLiq  Picture PesqPict("SF2","F2_VALFAT")
	            Endif
	                
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTVenBrut := 0
				nTVenIcm := 0
				nTVenIpi := 0
				nTVenIss := 0
				nTVenRet := 0
				nTVenFat := 0 
				nTVenLiq := 0
				nTVenIvd := 0 
				nTVenIvi := 0				
				
				cVend     := TRB->VEND
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
	ELSE
	  	@ li , 000 PSAY DTOC(dData)
	  	@ li , 011 PSAY cLoja
	ENDIF               
	
	if cPaisLoc == "BRA"
		@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		@ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																
	Else
	    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
		
	li := li + 1
	nTLjaBrut := 0
	nTLjaIcm := 0
	nTLjaIpi := 0
	nTLjaIss := 0
	nTLjaRet := 0
	nTLjaFat := 0 
	nTLjaLiq := 0
	nTLjaIvd := 0 
	nTLjaivi := 0
	
	cLoja     := TRB->FILIAL
ElseIF  nOpc = 1 // Quebra Por Data
	IF nTDtaBrut <> 0
		IF  nTVenBrut <> 0
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
				ELSE
			      	@ li , 000 PSAY DTOC(dData)
				   	@ li , 011 PSAY cLoja
				   	@ li , 016 PSAY cVend
				ENDIF
				
				if cPaisLoc == "BRA"
					@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
	     		   	@ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     																			
	     		 Else
				    @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
					@ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTVenLiq  Picture PesqPict("SF2","F2_VALFAT")
	     		 Endif
	     		   	
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTVenBrut := 0
				nTVenIcm := 0
				nTVenIpi := 0
				nTVenIss := 0
				nTVenRet := 0
				nTVenFat := 0 
				nTVenLiq := 0
				nTVenIvd := 0 
				nTVenIvi := 0				
				
				cVend     := TRB->VEND
  		EndIF
		li := li + 1
		IF MV_PAR10 == 1
			@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
		ELSE
	      	@ li , 000 PSAY DTOC(dData)
		   	@ li , 011 PSAY cLoja
		ENDIF
		
		If cPaisLoc == "BRA"
			@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
			@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
			@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
			@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
			@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
			@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
			@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
	        @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																	
        Else
		    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
		    @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
		    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
			@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
            @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
        Endif
        	        
		li := li + 1
		nTLjaBrut := 0
		nTLjaIcm := 0
		nTLjaIpi := 0
		nTLjaIss := 0
		nTLjaRet := 0
		nTLjaFat := 0 
		nTLjaLiq := 0          
		nTLjaIvd := 0 
		nTLjaIvi := 0          
		
		cLoja     := TRB->FILIAL
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
	ELSE
     	@ li , 000 PSAY DTOC(dData)
	ENDIF
	
	If cPaisLoc == "BRA"
		@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		@ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																
	Else
	    @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
		
    li := li + 1
	nTDtaBrut := 0
	nTDtaIcm := 0
	nTDtaIpi := 0	
	nTDtaIss := 0	
	nTDtaRet := 0
	nTDtaFat := 0 
	nTDtaLiq := 0
	nTDtaIvd := 0 
	nTDtaIvi := 0
	
	dData     := TRB->EMISSAO 
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal2³ Autor ³ Humberto da S. Favero ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal2()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal2()
Do Case 
	Case dData  <> TRB->EMISSAO  
  		nOpc:=1
	Case cLoja  <> TRB->FILIAL 
  		nOpc:=2
	Case cCli   <> TRB->CLIENTE
  		nOpc:=3
	Otherwise 
		Return(.T.)
Endcase
IF  nOpc = 3  // Quebra Por Cliente
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0031+cCli       //"Ttl.Cliente"
			   ELSE
				   @ li , 000 PSAY DTOC(dData)
				   @ li , 011 PSAY cLoja
				   @ li , 016 PSAY cCli 
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTCliBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTCliIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTCliIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTCliIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTCliRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTCliFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTCliFat*MV_PAR07)/100  Picture "999999,999,999.99"
			        @ li , 203 PSAY nTCliLiq  Picture "999999,999,999.99"				     																			
			    Else
				    @ li , 057 PSAY nTCliBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTCliIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTCliIvi  Picture PesqPict("SF2","F2_VALIMP1")
					@ li , 167 PSAY nTCliFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTCliLiq  Picture PesqPict("SF2","F2_VALFAT")
			    Endif		        
		      
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTCliBrut := 0
				nTCliIcm := 0
				nTCliIpi := 0
				nTCliIss := 0
				nTCliRet := 0
				nTCliFat := 0 
				nTCliLiq := 0
				nTCliIvd := 0 
				nTCliIvi := 0				
				
				cCli      := TRB->CLIENTE
ElseIF  nOpc = 2 // Quebra Por Filial
	IF nTCliBrut <> 0
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0031+cCli       //"Ttl.Cliente"
			   ELSE
				   @ li , 000 PSAY DTOC(dData)
				   @ li , 011 PSAY cLoja
				   @ li , 016 PSAY cCli 
				ENDIF   
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTCliBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTCliIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTCliIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTCliIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTCliRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTCliFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTCliFat*MV_PAR07)/100  Picture "999999,999,999.99"
	     		   	@ li , 203 PSAY nTCliLiq  Picture "999999,999,999.99"				     																			
                Else
				    @ li , 057 PSAY nTCliBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTCliIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTCliIvi  Picture PesqPict("SF2","F2_VALIMP1")
					@ li , 167 PSAY nTCliFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTCliLiq  Picture PesqPict("SF2","F2_VALFAT")
                Endif
                	     		   	
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTCliBrut := 0
				nTCliIcm := 0
				nTCliIpi := 0
				nTCliIss := 0
				nTCliRet := 0
				nTCliFat := 0 
				nTCliLiq := 0
				nTCliIvd := 0 
				nTCliIvi := 0				
				
				cCli      := TRB->CLIENTE
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
    ELSE
	   @ li , 000 PSAY DTOC(dData)
	   @ li , 011 PSAY cLoja
	ENDIF
	
	If cPaisLoc == "BRA"
		@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		@ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																
	Else
	    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
		
	li := li + 1 
	nTLjaBrut := 0
	nTLjaIcm := 0
	nTLjaIpi := 0
	nTLjaIss := 0
	nTLjaRet := 0
	nTLjaFat := 0 
	nTLjaLiq := 0            
	nTLjaIvd := 0 
	nTLjaIvi := 0            
	
	cLoja     := TRB->FILIAL
ElseIF  nOpc = 1 // Quebra Por Data
	IF nTDtaBrut <> 0
		IF  nTCliBrut <> 0
				li := li + 1 
				IF MV_PAR10 == 1
					@ li , 000 PSAY STR0031+cCli       //"Ttl.Cliente"
			    ELSE
				   @ li , 000 PSAY DTOC(dData)
				   @ li , 011 PSAY cLoja
				   @ li , 016 PSAY cCli 
				ENDIF
				
				If cPaisLoc == "BRA"
					@ li , 053 PSAY nTCliBrut Picture "999999,999,999.99"
					@ li , 075 PSAY nTCliIcm  Picture "999999,999,999.99"
					@ li , 097 PSAY nTCliIpi  Picture "999999,999,999.99"
					@ li , 119 PSAY nTCliIss  Picture "999999,999,999.99"
					@ li , 141 PSAY nTCliRet  Picture "999999,999,999.99"
					@ li , 163 PSAY nTCliFat  Picture "999999,999,999.99"
					@ li , 185 PSAY (nTCliFat*MV_PAR07)/100  Picture "999999,999,999.99"
	                @ li , 203 PSAY nTCliLiq  Picture "999999,999,999.99"				     																			
	            Else    
				    @ li , 057 PSAY nTCliBrut Picture PesqPict("SF2","F2_VALBRUT")
				    @ li , 101 PSAY nTCliIvd  Picture PesqPict("SF2","F2_VALIMP1")
				    @ li , 138 PSAY nTCliIvi  Picture PesqPict("SF2","F2_VALIMP1")
					@ li , 167 PSAY nTCliFat  Picture PesqPict("SF2","F2_VALFAT")
                    @ li , 202 PSAY nTCliLiq  Picture PesqPict("SF2","F2_VALFAT")
	            Endif
	                
		      IF MV_PAR10 == 1
					li := li + 1
		      ENDIF
				nTCliBrut := 0
				nTCliIcm := 0
				nTCliIpi := 0
				nTCliIss := 0
				nTCliRet := 0
				nTCliFat := 0 
				nTCliLiq := 0
				nTCliIvd := 0 
				nTCliIvi := 0
				
				cCli      := TRB->CLIENTE
 		EndIF
		li := li + 1
		IF MV_PAR10 == 1
			@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
	   ELSE
		   @ li , 000 PSAY DTOC(dData)
		   @ li , 011 PSAY cLoja
		ENDIF
		
		If cPaisLoc == "BRA"		
			@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
			@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
			@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
			@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
			@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
			@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
			@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		    @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																	
		Else
		    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
		    @ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
		    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
			@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
            @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
		Endif    
		
		li := li + 1 
		nTLjaBrut := 0
		nTLjaIcm := 0
		nTLjaIpi := 0
		nTLjaIss := 0
		nTLjaRet := 0
		nTLjaFat := 0 
		nTLjaLiq := 0
		nTLjaIvd := 0 
		nTLjaIvi := 0
		
		cLoja     := TRB->FILIAL
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
   ELSE
	   @ li , 000 PSAY DTOC(dData)
	ENDIF                        
	
	If cPaisLoc == "BRA"
		@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		@ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																
	Else
	    @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    @ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
		
	nTDtaBrut := 0
	nTDtaIcm := 0
	nTDtaIpi := 0	
	nTDtaIss := 0	
	nTDtaRet := 0
	nTDtaFat := 0 
	nTDtaLiq := 0
	dData     := TRB->EMISSAO 
	li := li + 1          
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal3³ Autor ³ Humberto da S. Favero ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal3()
Do Case 
	Case dData  <> TRB->EMISSAO  
  		nOpc:=1
	Case cLoja  <> TRB->FILIAL 
  		nOpc:=2
	Case cNF    <> TRB->SERIE+"/"+TRB->DOC
  		nOpc:=3
	Otherwise 
		Return(.T.)
Endcase
IF  nOpc = 3  // Quebra Por Nota Fiscal
			li := li + 1 
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0032+cNF       //"Ttl.Nota Fiscal
			ELSE
				@ li , 000 PSAY DTOC(dData)
				@ li , 011 PSAY cLoja
				@ li , 016 PSAY cNF
         ENDIF
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTNFBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTNFIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTNFIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTNFIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTNFRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTNFFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTNFFat*MV_PAR07)/100  Picture "999999,999,999.99"
	   	        @ li , 203 PSAY nTNFLiq  Picture "999999,999,999.99"				     																		
             Else
			    @ li , 057 PSAY nTNFBrut Picture PesqPict("SF2","F2_VALBRUT")
		    	@ li , 101 PSAY nTNFIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTNFIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTNFFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTNFLiq  Picture PesqPict("SF2","F2_VALFAT")
             Endif
             	   	        
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTNFBrut := 0
			nTNFIcm := 0
			nTNFIpi := 0
			nTNFIss := 0
			nTNFRet := 0
			nTNFFat := 0 
			nTNFLiq := 0
			nTNFIvd := 0 
			nTNFIvi := 0
			
			cNF     := TRB->SERIE+"/"+TRB->DOC
ElseIF  nOpc = 2 // Quebra Por Filial
	IF nTNFBrut <> 0
			li := li + 1 
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0032+cNF       //"Ttl.Nota Fiscal
			ELSE
				@ li , 000 PSAY DTOC(dData)
				@ li , 011 PSAY cLoja
				@ li , 016 PSAY cNF
         ENDIF                      
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTNFBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTNFIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTNFIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTNFIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTNFRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTNFFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTNFFat*MV_PAR07)/100  Picture "999999,999,999.99"
			   @ li , 203 PSAY nTNFLiq  Picture "999999,999,999.99"				     																		
			Else
			    @ li , 057 PSAY nTNFBrut Picture PesqPict("SF2","F2_VALBRUT")
		    	@ li , 101 PSAY nTNFIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTNFIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTNFFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTNFLiq  Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTNFBrut := 0
			nTNFIcm := 0
			nTNFIpi := 0
			nTNFIss := 0
			nTNFRet := 0
			nTNFFat := 0 
			nTNFLiq := 0    
			nTNFIvd := 0 
			nTNFIvi := 0    			
			
			cNF     := TRB->SERIE+"/"+TRB->DOC
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
	ELSE
		@ li , 000 PSAY DTOC(dData)
		@ li , 011 PSAY cLoja
   ENDIF            
   
    If cPaisLoc == "BRA"
		@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
        @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																
	Else    
	    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
    	@ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
	   
	li := li + 1 
	nTLjaBrut := 0
	nTLjaIcm := 0
	nTLjaIpi := 0
	nTLjaIss := 0
	nTLjaRet := 0
	nTLjaFat := 0 
	nTLjaLiq := 0
	nTLjaIvd := 0 
	nTLjaIvi := 0	
	
	cLoja     := TRB->FILIAL
ElseIF  nOpc = 1 // Quebra Por Data
	IF nTDtaBrut <> 0
		IF  nTNFBrut <> 0
			li := li + 1 
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0032+cNF       //"Ttl.Nota Fiscal
			ELSE
				@ li , 000 PSAY DTOC(dData)
				@ li , 011 PSAY cLoja
				@ li , 016 PSAY cNF
         ENDIF 
         
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTNFBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTNFIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTNFIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTNFIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTNFRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTNFFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTNFFat*MV_PAR07)/100  Picture "999999,999,999.99"
	            @ li , 203 PSAY nTNFLiq  Picture "999999,999,999.99"				     																		
	        Else
			    @ li , 057 PSAY nTNFBrut Picture PesqPict("SF2","F2_VALBRUT")
		    	@ li , 101 PSAY nTNFIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTNFIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTNFFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTNFLiq  Picture PesqPict("SF2","F2_VALFAT")
	        Endif
	            
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTNFBrut := 0
			nTNFIcm := 0
			nTNFIpi := 0
			nTNFIss := 0
			nTNFRet := 0
			nTNFFat := 0 
			nTNFLiq := 0     
			nTNFIvd := 0 
			nTNFIvi := 0     
			
			cNF     := TRB->SERIE+"/"+TRB->DOC
  		EndIF
		li := li + 1
		IF MV_PAR10 == 1
			@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
		ELSE
			@ li , 000 PSAY DTOC(dData)
			@ li , 011 PSAY cLoja
      ENDIF                              
      
        If cPaisLoc == "BRA"
			@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
			@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
			@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
			@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
			@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
			@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
			@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		    @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																	
		 Else
		    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
    		@ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
		    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
			@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
            @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
		 Endif
		   
		li := li + 1 
		nTLjaBrut := 0
		nTLjaIcm := 0
		nTLjaIpi := 0
		nTLjaIss := 0
		nTLjaRet := 0
		nTLjaFat := 0 
		nTLjaLiq := 0
		nTLjaIvd := 0 
		nTLjaIvi := 0
		
		cLoja     := TRB->FILIAL
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
	ELSE
		@ li , 000 PSAY DTOC(dData)
   ENDIF
   
    If cPaisLoc == "BRA"
		@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
	   @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																
	Else    
	    @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   		@ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	    @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
		@ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
	   
	nTDtaBrut := 0
	nTDtaIcm := 0
	nTDtaIpi := 0	
	nTDtaIss := 0	
	nTDtaRet := 0
	nTDtaFat := 0 
	nTDtaLiq := 0
	nTDtaIvd := 0 
	nTDtaIvi := 0
	
	dData     := TRB->EMISSAO 
	li := li + 1          
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal4³ Autor ³ Humberto da S. Favero ³ Data ³ 18/09/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de SubTotais                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal4()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function SubTotal4()
Do Case 
	Case cVend <> TRB->VEND  
  		nOpc:=1
	Case dData  <> TRB->EMISSAO  
  		nOpc:=2
	Case cLoja  <> TRB->FILIAL 
  		nOpc:=3
	Otherwise 
		Return(.T.)
Endcase
IF  nOpc = 3  // Quebra Por Filial  
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			ELSE
				@ li , 000 PSAY cVend
				@ li , 009 PSAY DTOC(dData)
				@ li , 020 PSAY cLoja
         ENDIF              
         
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			    @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																		
			Else
			    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
    			@ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
			Endif
			   
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
			nTLjaBrut := 0
			nTLjaIcm := 0
			nTLjaIpi := 0
			nTLjaIss := 0
			nTLjaRet := 0
			nTLjaFat := 0 
			nTLjaLiq := 0
			nTLjaIvd := 0 
			nTLjaIvi := 0
			
			cLoja     := TRB->FILIAL
ElseIF  nOpc = 2 // Quebra Por Data  
	IF nTLjaBrut <> 0
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			ELSE
				@ li , 000 PSAY cVend
				@ li , 009 PSAY DTOC(dData)
				@ li , 020 PSAY cLoja
         ENDIF      
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
			    @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																		
			Else
			    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    		@ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
			Endif    
   
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF     
	      
			nTLjaBrut := 0
			nTLjaIcm := 0
			nTLjaIpi := 0
			nTLjaIss := 0
			nTLjaRet := 0
			nTLjaFat := 0 
			nTLjaLiq := 0
			nTLjaIvd := 0 
			nTLjaIvi := 0
			
			cLoja     := TRB->FILIAL
	EndIF
	li := li + 1
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
	ELSE
		@ li , 000 PSAY cVend
		@ li , 009 PSAY DTOC(dData)
   ENDIF    
    If cPaisLoc == "BRA"
		@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
	    @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																
	Else    
	    @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
   		@ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
        @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
  		@ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
	    
	nTDtaBrut := 0
	nTDtaIcm := 0
	nTDtaIpi := 0	
	nTDtaIss := 0	
	nTDtaRet := 0
	nTDtaFat := 0 
	nTDtaLiq := 0
	nTDtaIvd := 0 
	nTDtaIvi := 0
	
	dData     := TRB->EMISSAO 
	li := li + 1          
ElseIF  nOpc = 1 // Quebra Por Vendedor
	IF nTDtaBrut <> 0
		IF  nTLjaBrut <> 0
			li := li + 1
			IF MV_PAR10 == 1
				@ li , 000 PSAY STR0020+cLoja    //"Ttl.Lja "
			ELSE
				@ li , 000 PSAY cVend
				@ li , 009 PSAY DTOC(dData)
				@ li , 020 PSAY cLoja
         ENDIF              
         
            If cPaisLoc == "BRA"
				@ li , 053 PSAY nTLjaBrut Picture "999999,999,999.99"
				@ li , 075 PSAY nTLjaIcm  Picture "999999,999,999.99"
				@ li , 097 PSAY nTLjaIpi  Picture "999999,999,999.99"
				@ li , 119 PSAY nTLjaIss  Picture "999999,999,999.99"
				@ li , 141 PSAY nTLjaRet  Picture "999999,999,999.99"
				@ li , 163 PSAY nTLjaFat  Picture "999999,999,999.99"
				@ li , 185 PSAY (nTLjaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		        @ li , 203 PSAY nTLjaLiq  Picture "999999,999,999.99"				     																		
		     Else
			    @ li , 057 PSAY nTLjaBrut Picture PesqPict("SF2","F2_VALBRUT")
	    		@ li , 101 PSAY nTLjaIvd  Picture PesqPict("SF2","F2_VALIMP1")
			    @ li , 138 PSAY nTLjaIvi  Picture PesqPict("SF2","F2_VALIMP1")
				@ li , 167 PSAY nTLjaFat  Picture PesqPict("SF2","F2_VALFAT")
                @ li , 202 PSAY nTLjaLiq  Picture PesqPict("SF2","F2_VALFAT")
		     Endif  
		      
	      IF MV_PAR10 == 1
				li := li + 1
	      ENDIF
	      
			nTLjaBrut := 0
			nTLjaIcm := 0
			nTLjaIpi := 0
			nTLjaIss := 0
			nTLjaRet := 0
			nTLjaFat := 0 
			nTLjaLiq := 0
			nTLjaIvd := 0 
			nTLjaIvi := 0
			
			cLoja     := TRB->FILIAL
  		EndIF
		li := li + 1
		IF MV_PAR10 == 1
			@ li , 000 PSAY STR0021+DTOC(dData)   //"Ttl.Dta "
		ELSE
			@ li , 000 PSAY cVend
			@ li , 009 PSAY DTOC(dData)
      ENDIF
      
        If cPaisLoc == "BRA"
			@ li , 053 PSAY nTDtaBrut Picture "999999,999,999.99"
			@ li , 075 PSAY nTDtaIcm  Picture "999999,999,999.99"
			@ li , 097 PSAY nTDtaIpi  Picture "999999,999,999.99"
			@ li , 119 PSAY nTDtaIss  Picture "999999,999,999.99"
			@ li , 141 PSAY nTDtaRet  Picture "999999,999,999.99"
			@ li , 163 PSAY nTDtaFat  Picture "999999,999,999.99"
			@ li , 185 PSAY (nTDtaFat*MV_PAR07)/100  Picture "999999,999,999.99"
		   @ li , 203 PSAY nTDtaLiq  Picture "999999,999,999.99"				     																	
		Else 
		    @ li , 057 PSAY nTDtaBrut Picture PesqPict("SF2","F2_VALBRUT")
	   		@ li , 101 PSAY nTDtaIvd  Picture PesqPict("SF2","F2_VALIMP1")
	        @ li , 138 PSAY nTDtaIvi  Picture PesqPict("SF2","F2_VALIMP1")
	  		@ li , 167 PSAY nTDtaFat  Picture PesqPict("SF2","F2_VALFAT")
            @ li , 202 PSAY nTDtaLiq  Picture PesqPict("SF2","F2_VALFAT")
		Endif		  
	   
		nTDtaBrut := 0
		nTDtaIcm := 0
		nTDtaIpi := 0	
		nTDtaIss := 0	
		nTDtaRet := 0
		nTDtaFat := 0 
		nTDtaLiq := 0
		nTDtaIvd := 0 
		nTDtaIvi := 0
		
		dData     := TRB->EMISSAO 
		li := li + 1          
	EndIF
	li := li + 1 
	IF MV_PAR10 == 1
		@ li , 000 PSAY STR0019+cVend       //"Ttl.Vendedor"
	ELSE
		@ li , 000 PSAY cVend
   ENDIF  
    
    If cPaisLoc == "BRA"
		@ li , 053 PSAY nTVenBrut Picture "999999,999,999.99"
		@ li , 075 PSAY nTVenIcm  Picture "999999,999,999.99"
		@ li , 097 PSAY nTVenIpi  Picture "999999,999,999.99"
		@ li , 119 PSAY nTVenIss  Picture "999999,999,999.99"
		@ li , 141 PSAY nTVenRet  Picture "999999,999,999.99"
		@ li , 163 PSAY nTVenFat  Picture "999999,999,999.99"
		@ li , 185 PSAY (nTVenFat*MV_PAR07)/100  Picture "999999,999,999.99"
	    @ li , 203 PSAY nTVenLiq  Picture "999999,999,999.99"				     																
	Else     
	    @ li , 057 PSAY nTVenBrut Picture PesqPict("SF2","F2_VALBRUT")
   		@ li , 101 PSAY nTVenIvd  Picture PesqPict("SF2","F2_VALIMP1")
        @ li , 138 PSAY nTVenIvi  Picture PesqPict("SF2","F2_VALIMP1")
  		@ li , 167 PSAY nTVenFat  Picture PesqPict("SF2","F2_VALFAT")
        @ li , 202 PSAY nTVenLiq  Picture PesqPict("SF2","F2_VALFAT")
	Endif
	    
	li := li + 1
	nTVenBrut := 0
	nTVenIcm := 0
	nTVenIpi := 0
	nTVenIss := 0
	nTVenRet := 0
	nTVenFat := 0 
	nTVenLiq := 0
	nTVenIvd := 0 
	nTVenIvi := 0
	
	cVend     := TRB->VEND
EndIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Lr070Chec³ Autor ³ Pilar S Alabaladejo   ³ Data ³ 19/11/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra os registros                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Lr070Chec()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function Lr070Chec()
cQuery :=          'F2_FILIAL >="' + MV_PAR01 + '".And.'
cQuery := cQuery + 'F2_FILIAL <="' + MV_PAR02 + '".And.'
cQuery := cQuery + 'DTOS(F2_EMISSAO) >="' + DTOS(MV_PAR03) + '".And.'
cQuery := cQuery + 'DTOS(F2_EMISSAO) <="' + DTOS(MV_PAR04) + '".And.'
cQuery := cQuery + 'F2_VEND1 >="' + MV_PAR08 + '".And.'
cQuery := cQuery + 'F2_VEND1 <="' + MV_PAR09 + '".And.'
cQuery := cQuery + 'F2_DOC   >="' + MV_PAR05 + '".And.'
cQuery := cQuery + 'F2_DOC   <="' + MV_PAR06 + '"'
Return (cQuery)                             

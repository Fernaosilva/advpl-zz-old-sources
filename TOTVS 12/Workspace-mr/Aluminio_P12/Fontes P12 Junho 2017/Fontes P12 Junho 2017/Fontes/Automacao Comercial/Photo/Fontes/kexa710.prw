#include "FIVEWIN.CH"
#Include "FONT.CH"
#Include "COLORS.CH"        
#Include "KEXA710.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³KEXA710     ³ Autor ³ Fernando M./Hermes G. ³ Data ³ 14/10/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Genera filas en SE5 en los casos en que hay vuelto(pagos en  ³ ±± 
±±³          ³ cheques)                                                     ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 											        ³ ±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Chamada  ³ Ponto de entrada(Loja010A)  							        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Alteracao³ - Marcelo Hruschka TI 1724  20/06/01                         ³ ±±
±±³          ³   Inclusao de centavos no calculo do troco para Mexico com   ³ ±±
±±³          ³   alteracao da mascara do campo                              ³ ±±
±±³          ³                                                              ³ ±±
±±³ Alteracao³ - Marcelo Hruschka TI 1724  02/08/01                         ³ ±±
±±³          ³   Verificacao da forma de pagamento. Anteriormente o rdmake  ³ ±±
±±³          ³   considerava somente "CHEQUES", agora; soma todos exceto as ³ ±±
±±³          ³   "NCC"                                                      ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

function KEXA710()
                
Local nValor   := 0
Local nTotAcum := 0
Local aMatriz  := {}
Local ny       := 0
Local nX       := 0
                     
DEFINE FONT oFnt  NAME "Arial" SIZE 12,12 
DEFINE FONT oFnt1 NAME "Arial" SIZE 12,12 ITALIC BOLD

Private nX
Private nOpca

Private nMoneda1:= 1
Private nMoneda2:= 2
Private nMoneda3:= 3
Private nMoneda4:= 4
Private nMoneda5:= 5
Private cMoeda1,cMoeda2,cMoeda3,cMoeda4,cMoeda5

Private oDlg
Private oCbx1,oCbx2,oCbx3,oCbx4,oCbx5
Private oVuelto1,oVuelto2,oVuelto3,oVuelto4,oVuelto5

Private nVueltoL1:=nVueltoL2:=nVueltoL3:=nVueltoL4:=nVueltoL5:=0
Private nDecs   :=0
Private nLin    :=0

Private cSerie     
Private aMoeda1    := {}
Private aMoeda2    := {}
Private aMoeda3    := {}
Private aMoeda4    := {}
Private aMoeda5    := {}
Private vVuelIni1:=vVuelIni2:=vVuelIni3:=vVuelIni4:=vVuelIni5:=0
Private vSldVuel1:=vSldVuel2:=vSldVuel3:=vSldVuel4:=vSldVuel5:= 0
Private nVuelto1:=nVuelto2:=nVuelto3:=nVuelto4:=nVuelto5:=0

Private nVALBRUT := 0
// Private nCHEQUES := 0     // Criado variavel _nOutros, que incluira todos tipos de pagamento
Private _nOutros := 0
Private nDINHEIR := 0
Private nY       := 0

Private cSERIE   := ""
Private cDOC     := ""
Private cCLIENTE := ""
Private cLOJA    := ""

Private lRetTela := .F.  //Bloquea <ESC> na tela
//Funcao chamada para que o arquivo SD2 seja atualizado
//GravaD2()

//Funcao chamada para que o arquivo SEF seja atualizado
//GravaEF()

//Funcao chamada para que o arquivo que os arquivos SE1,SE5,SEF
//tenha seu prefixo atualizado corretamente.
//GgravaFin()               
//IF SL1->L1_DINHEIR > SL1->L1_VALBRUT
Do case
	Case Alltrim(FunName()) $("KEXA170|KEXA010")

		aMatriz:=Aclone(aFormas)
		nVALBRUT := nSinal
		cSERIE   := cPrefEnv
		cDOC     := cNumOrca
		cCLIENTE := SA1->A1_COD
		cLOJA    := SA1->A1_LOJA

	Case Alltrim(FunName()) $("LOJA220|LOJA010")
		If Alltrim(FunName()) $("LOJA220")		//Venda Rapida
			aMatriz:=Aclone(aParcelas)
		Else                          // Venda Balcao
			aMatriz:=Aclone(aReceb)
		Endif
		nVALBRUT := SL1->L1_VALBRUT - nNCCusada		//Considera se houve utilizacao de NCC
		cSERIE   := SL1->L1_SERIE
		cDOC     := SL1->L1_DOC
		cCLIENTE := SL1->L1_CLIENTE
		cLOJA    := SL1->L1_LOJA
Endcase



For ny := 1 to len(aMatriz)     
    
    nDecs    := MsDecimais(aMatriz[ny][11])
    nValor   := xMoeda(aMatriz[ny][2],;   //  Valor
                       aMatriz[ny][11],;  //  Moeda  
                       1                 ,;  //  Moeda Padrao
                       dDataBase         ,;  //  Taxa definida na Entrada com base sm0
                       nDecs+1           ,;                
                       0         )

    nTotAcum := nTotAcum + nValor
   
	 If aMatriz[ny][3] = GetMV("MV_SIMB1")
		 nDINHEIR += nValor
	 Elseif aMatriz[ny][3] <> "CS"       // Soma qdo Tipo for diferente de NCC; antes era ( = "CH")
	     _nOutros += nValor    /// nCHEQUES += nValor	- Alterado para _nOutros, que tem o conte	udo pago por todas outras formas
    Endif

Next

nDecs     := MsDecimais(nMoedaCor)
nDINHEIR  := Round(nDINHEIR,nDecs)
_nOutros  := Round(_nOutros,nDecs)       // nCHEQUES  := Round(nCHEQUES,nDecs) - Retirado (_nOutros)
nTotAcum  := Round(nTotAcum,nDecs)
                                  
// Caso exista acrescimo financeiro na cond. de pagamento do sinal nao exibe a tela de troco                 
If cPaisLoc <> "BRA" .and. FunName() $ "KEXA010/KEXA170" .and. SE4->E4_ACRSFIN > 0
   If nTotAcum == (nVALBRUT * (1+(SE4->E4_ACRSFIN/100)))
      Return(.T.)
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se nao eh Baixa Conta Corrente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If FunName() <> "KEXA170"

	// O valor acumulado em Moeda Corrente deve ser maior que o valor a pagar em 
	// moeda corrente + Limite para Troco.
	
	IF nTotAcum  > (nVALBRUT + GETMV("MV_FAIXAJ"))
	
	   For nX := 1 To MoedFin()
			If(!(Empty(&("MV_MOEDA"+STR(nX,1)))))
				AAdd(&("aMoeda"+STR(nX,1)),&("MV_MOEDA"+STR(nX,1)))
			Else
				Exit
			Endif
	   Next nX
	   
	   //Por default, trae el vuelto en la moneda de la factura
	   //Alteracao Realizada por Julio em 21.03.2001                               
	   Do Case
	   	Case nMoedaCor == 1
	   		nMoneda1   := nMoedaCor
	   		cMoeda1	   := aMoeda1[1]   
	  	Case nMoedaCor == 2
	   		nMoneda2   := nMoedaCor
	   		cMoeda2	   := aMoeda2[1]   
	   	Case nMoedaCor == 3
	   		nMoneda3   := nMoedaCor
	   		cMoeda3    := aMoeda3[1]   
	   	Case nMoedaCor == 4
	   		nMoneda4   := nMoedaCor
	   		cMoeda4    := aMoeda4[1]   
	   	Case nMoedaCor == 5
	   		nMoneda5   := nMoedaCor
	   		cMoeda5	   := aMoeda5[1]   
	   EndCase  
	
	   //vVuelAux := Abs(SL1->L1_VALBRUT - (SL1->L1_CHEQUES+SL1->L1_DINHEIR))
	   vVuelAux :=  Abs(nVALBRUT - ( _nOutros + nDINHEIR ))
	   If vVuelAux == 0
	      Return(.T.)
	   EndIf   
	   If cPaisLoc == "CHI"		//Chile
	      vSldVuel1 := NoRound(xMoeda(vVuelAux,nMoedaCor,1,dDataBase,MsDecimais(1)+1)+0.005,0) 
	   Else // Mexico - Venezuela
	      vSldVuel1 := NoRound(xMoeda(vVuelAux,nMoedaCor,1,dDataBase,MsDecimais(1)))
	   Endif   
	   vSldVuel2 := NoRound(xMoeda(vVuelAux,nMoedaCor,2,dDataBase,MsDecimais(2)))
	   vSldVuel3 := NoRound(xMoeda(vVuelAux,nMoedaCor,3,dDataBase,MsDecimais(3))) 
	   vSldVuel4 := NoRound(xMoeda(vVuelAux,nMoedaCor,4,dDataBase,MsDecimais(4))) 
	   vSldVuel5 := NoRound(xMoeda(vVuelAux,nMoedaCor,5,dDataBase,MsDecimais(5))) 
	   
	   vVuelIni1 := vSldVuel1
	   vVuelIni2 := vSldVuel2
	   vVuelIni3 := vSldVuel3
	   vVuelIni4 := vSldVuel4
	   vVuelIni5 := vSldVuel5
	  
	
	
	   DEFINE MSDIALOG oDlg TITLE "Vuelto" From 	15,6 TO 420,470  OF GetWndDefault() Pixel
	   
	   @	0,  1 TO  85, 230 LABEL "" Pixel of oDlg 
	
	   @ 11, 5 SAY	"Moneda 1"	SIZE	30,  7	 Pixel OF oDlg   
	   @  9, 40 MSCOMBOBOX oCbx1 VAR cMoeda1 ITEMS aMoeda1 ON CHANGE (Convert(@nVuelto1,nMoneda1,cMoeda1),nMoneda1:=oCbx1:nAt) SIZE 50,50  PIXEL   
	                                    
	   @ 11, 110 SAY	"Vuelto 1"	SIZE	60,  7 OF oDlg PIXEL   
	   @  9, 140 MSGET oVuelto1  VAR nVuelto1;
	                           	Picture PesqPict("SL1","L1_VLRTOT");
	   						    		Valid CalcVuelto();
	    							      SIZE 65, 10	 OF oDlg PIXEL 
	
	   @ 25, 5 SAY	"Moneda 2"	SIZE 30, 7  Pixel OF oDlg  
	   @ 23, 40 MSCOMBOBOX oCbx2 VAR cMoeda2 ITEMS aMoeda2 ON CHANGE (Convert(@nVuelto2,nMoneda2,cMoeda2),nMoneda2:=oCbx2:nAt) SIZE 50,50  OF oDlg PIXEL   
	
	   @ 25, 110 SAY	 "Vuelto 2"	 SIZE 60, 7 Pixel OF oDlg   
	   @ 23, 140 MSGET oVuelto2   VAR nVuelto2;
	                               Picture PesqPict("SL1","L1_VLRTOT");
	   								    Valid CalcVuelto();
	    							       SIZE 65, 10	 OF oDlg PIXEL 
															
	   @ 40,5 SAY	 "Moneda 3"	SIZE 30, 7  Pixel OF oDlg  
	   @ 38, 40 MSCOMBOBOX oCbx3 VAR cMoeda3 ITEMS aMoeda3  ON CHANGE (Convert(@nVuelto3,nMoneda3,cMoeda3),nMoneda3:=oCbx3:nAt) SIZE 50,50  OF oDlg PIXEL   
	                             
	   @ 40, 110 SAY	"Vuelto 3"	SIZE 60, 7 Pixel OF oDlg  
	   @ 38, 140 MSGET oVuelto3   VAR nVuelto3;
	                               Picture PesqPict("SL1","L1_VLRTOT");
	   								    Valid CalcVuelto();
	    							       SIZE 65, 10	 OF oDlg PIXEL 
	
	   @ 55, 5 SAY	"Moneda 4"	SIZE	30,  7	Pixel OF oDlg  
	   @ 53, 40 MSCOMBOBOX oCbx4 VAR cMoeda4 ITEMS aMoeda4  ON CHANGE (Convert(@nVuelto4,nMoneda4,cMoeda4),nMoneda4:=oCbx4:nAt) SIZE 50,50  OF oDlg PIXEL   
	                                    
	   @ 55, 110 SAY	"Vuelto 4"	SIZE	60,  7  Pixel OF oDlg  
	   @ 53, 140 MSGET oVuelto4 	VAR nVuelto4;
	                              Picture PesqPict("SL1","L1_VLRTOT");
	   								   Valid CalcVuelto();
	    							      SIZE 65, 10	 Pixel OF oDlg 
	
	   @ 70, 5 SAY	"Moneda 5"	SIZE 30, 7  Pixel OF oDlg  
	   @ 68, 40 MSCOMBOBOX oCbx5  VAR cMoeda5 ITEMS aMoeda5  ON CHANGE (Convert(@nVuelto5,nMoneda5,cMoeda5),Moneda5:=oCbx5:nAt) SIZE 50,50  Pixel OF oDlg   
	
	   @ 70, 110 SAY	 "Vuelto 5"	 SIZE 60, 7 Pixel OF oDlg  
	   @ 68, 140 MSGET oVuelto5   VAR nVuelto5 Picture PesqPict("SL1","L1_VLRTOT");
	                                Valid CalcVuelto()  SIZE 65, 10	 Pixel OF oDlg 
	
	   @	95,  1 TO  180, 230  Pixel OF oDlg  
	
	   @ 100, 5  SAY "Saldo Vuelto 1:" SIZE 100, 15 FONT OFnt COLORS CLR_HBLUE Pixel OF oDlg  
	   If cPaisLoc == "CHI"		//Chile
	      @ 100, 130 SAY vSldVuel1 Picture "@E 999,999,999" SIZE 90, 10 FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg 
	   Else   // Mexico - Venezuela
	      @ 100, 110 SAY vSldVuel1 Picture PesqPict("SL1","L1_VLRTOT") SIZE 90, 10  FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg  
	   Endif          				           
	   	
	   @ 115, 5  SAY "Saldo Vuelto 2:" SIZE 100, 15 FONT OFnt COLORS CLR_HBLUE Pixel OF oDlg 
	   @ 115, 110 SAY vSldVuel2 Picture PesqPict("SL1","L1_VLRTOT") SIZE 90, 10 FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg  
	                                                                            
	   @ 130, 5  SAY "Saldo Vuelto 3:" SIZE 100, 15 FONT OFnt COLORS CLR_HBLUE Pixel OF oDlg  
	   @ 130, 110 SAY vSldVuel3 Picture PesqPict("SL1","L1_VLRTOT") SIZE 90, 10 FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg  
	                           
	
	   @ 145, 5  SAY "Saldo Vuelto 4:" SIZE 100, 15 OF oDlg FONT OFnt COLORS CLR_HBLUE PIXEL  
	   @ 145, 110 SAY vSldVuel4 Picture PesqPict("SL1","L1_VLRTOT") SIZE 90, 10 FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg  
	
	
	   @ 160, 5  SAY "Saldo Vuelto 5:" SIZE 100, 15 FONT OFnt COLORS CLR_HBLUE Pixel OF oDlg  
	   @ 160, 110 SAY vSldVuel5 Picture PesqPict("SL1","L1_VLRTOT") SIZE 90, 10 FONT OFnt1 COLORS CLR_HRED Pixel OF oDlg  
	
	   DEFINE SBUTTON FROM 190, 150  TYPE 1 ACTION (IF(Fechar(),(lRetTela := .T.,oDlg:End()),)) ENABLE OF oDlg
	   DEFINE SBUTTON FROM 190, 180  TYPE 2 ACTION (If(Sair(),(lRetTela :=.T.,oDlg:End()),)) ENABLE OF oDlg   
	   
	   ACTIVATE MSDIALOG oDlg CENTERED Valid lRetTela 
	EndIF
EndIf   
Return (.T.)

//
//
//
//


Static Function Sair
//		#define STR0001 "Venda ja foi Concluida..."
//		#define STR0002 "Nao sera efetuado Troco... Deseja Continuar ??"

If !MsgYesNo(STR0001+chr(13)+;
              STR0002)
   Return(.f.)
Endif
Return(.t.)   




Static Function Fechar    
Local lRet:=.t.

if LastkeY() = 27
   return()
Endif   

_cAlias := Alias()
_nOrd   := IndexOrd()
_nRec   := Recno()

IF vSldVuel1 == 0 .AND. vSldVuel2 == 0 .AND. vSldVuel3 == 0 .AND.;
   vSldVuel4 == 0 .AND. vSldVuel5 == 0
         
	If !Empty(nVuelto1) .And. nVuelto1 > 0
       	GeneraSE5(nVuelto1,nMoneda1)
    EndIf
    If !Empty(nVuelto2) .And. nVuelto2 > 0
       	GeneraSE5(nVuelto2,nMoneda2)
    EndIf      
    If !Empty(nVuelto3) .And. nVuelto3 > 0
      	GeneraSE5(nVuelto3,nMoneda3)
    EndIf
    If !Empty(nVuelto4) .And. nVuelto4 > 0
       	GeneraSE5(nVuelto4,nMoneda4)
    EndIf      
    If !Empty(nVuelto5) .And. nVuelto5 > 0
       	GeneraSE5(nVuelto5,nMoneda5)
    EndIf              
    
    nDecs := MsDecimais(nMoedaCor)
    nVueltoL11 := NoRound(xMoeda(nVuelto1,nMoneda1,nMoedaCor,dDatabase,nDecs+1)+0.005,MsDecimais(1))
    nVueltoL12 := xMoeda(nVuelto2,nMoneda2,nMoedaCor,dDatabase,MsDecimais(2))
    nVueltoL13 := xMoeda(nVuelto3,nMoneda3,nMoedaCor,dDatabase,MsDecimais(3))
    nVueltoL14 := xMoeda(nVuelto4,nMoneda4,nMoedaCor,dDatabase,MsDecimais(4))
    nVueltoL15 := xMoeda(nVuelto5,nMoneda5,nMoedaCor,dDatabase,MsDecimais(5))


//   If Alltrim(FunName()) $("LOJA220|LOJA010")
  	   dbSelectArea("SL1")
      RecLock("SL1",.F.)              
      Replace L1_TROCO1  With nVueltoL11
      Replace L1_TROCO2  With nVueltoL12
	  Replace L1_TROCO3  With nVueltoL13
      Replace L1_TROCO4  With nVueltoL14
      Replace L1_TROCO5  With nVueltoL15   
      dbCommit()
      MsUnlock() 
//	 ENdif
	 
 	 DbSelectArea(_cAlias)
	 DbSetOrder(_nOrd)
	 DbGoto(_nRec)
    lRet:=.t.
Else
    lRet:=.f.
EndIF

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Convert  ³ Autor ³ Fernando Machima      ³ Data ³ 03/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Convierte el vuelto para la moneda seleccionada            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := Convert(ExpN1,ExpN2,ExpC3)						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³			 ³ ExpN1 = Valor											  ³±±
±±³			 ³ ExpN2 = Moneda Origen    								  ³±±
±±³			 ³ ExpC3 = Nombre de la Moneda Destino    					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Convert(nValor,nOrigen,cDestino)

Local nDestino := 1
Local nDecs1 
Local nX       := 0

For nX	:=	1	To MoedFin()
   If(!(Empty(&("MV_MOEDA"+STR(nX,1)))))
      If &("MV_MOEDA"+STR(nX,1)) == cDestino
         nDestino := nX
         Exit
      Endif
   EndIf   
Next nX

nDecs1     := MsDecimais(nDestino) 
nValor     := Round(xMoeda(nValor,nOrigen,nDestino,dDatabase,nDecs1+1,If (nMoedaCor==nOrigen,nTaxa,0),If (nMoedaCor==nDestino,nTaxa,0)),nDecs1)

Return 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GeneraSE5 ³ Autor ³ Fernando Machima      ³ Data ³ 03/12/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Genera SE5 para el vuelto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ GeneraSE5(ExpN1,ExpN2)   						          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³			 ³ ExpN1 = Vuelto											  ³±±
±±³			 ³ ExpN2 = Moneda           								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
	/*/

Static Function GeneraSE5(nValor,nMoneda)

Local nRndMoed1
Local nRndMoedaC
Local nMoedaC  := 1
Local nDecs1   := MsDecimais(1)
Local aAreaIni := GetArea()
Local aAreaSA1 := SA1->(GetArea())
 
dbSelectArea("SE5")
Reclock("SE5" , .T. )
	Replace E5_FILIAL   With xFilial("SE5")
	Replace E5_VALOR	With nValor
	Replace E5_MOEDA	With "TC"
	Replace E5_NATUREZ	With &(GetMv("MV_NATTROC"))
	Replace E5_VLMOED2	With Round(xMoeda(E5_VALOR,nMoneda,1,dDataBase,nDecs1+1),nDecs1)
	Replace E5_BANCO	With xNumCaixa()
	
	IF nMoneda > 1
   		Replace E5_AGENCIA With GetMV("MV_SIMB"+AllTrim(Str(nMoneda)))
	Else
   		Replace E5_AGENCIA With "."
	EndIf   
	
	Replace E5_CONTA	With "."
	Replace E5_DATA	    With dDataBase
	Replace E5_DTDIGIT  With dDataBase
	Replace E5_DTDISPO  With dDataBase      
	Replace E5_PREFIXO  With cSERIE
	Replace E5_NUMERO   With cDOC
	Replace E5_TIPO	    With "$"
	Replace E5_CLIFOR   With cCLIENTE
	Replace E5_LOJA	    With cLOJA
	Replace E5_RECPAG   With "P"
	Replace E5_HISTOR   With "VUELTO"
	Replace E5_TIPODOC  With "VL"
	Replace E5_SEQ      With "01"
	Replace E5_MOTBX    With "NOR"
dbCommit()
MsUnlock()

RestArea(aAreaIni)

//Resta el vuelto del saldo de la caja en efectivo. 
AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,"-")				

//Resta el vuelto del saldo del cliente 
SA1->(DbSetOrder(1))
If SA1->(DbSeek(xFilial("SA1")+cCLIENTE+cLOJA))
   nMoedaC := Val(GetMv("MV_MCUSTO"))
   nRndMoed1  := MsDecimais(1)
   nRndMoedaC := MsDecimais(nMoedaC)
   RecLock("SA1",.F.)
   	SA1->A1_SALDUP  -= Round(xMoeda(SE5->E5_VALOR,Val(SE5->E5_MOEDA),1,SE5->E5_DATA,nRndMoed1+1,If(nMoedaCor == Val(SE5->E5_MOEDA),nTaxa,0)),nRndMoed1)
   	SA1->A1_SALDUPM -= Round(xMoeda(SE5->E5_VALOR,Val(SE5->E5_MOEDA),nMoedaC,SE5->E5_DATA,nRndMoedaC+1,If(nMoedaCor == Val(SE5->E5_MOEDA),nTaxa,0)),nRndMoedaC)			
   dbCommit()
   MsUnlock()
EndIf   

RestArea(aAreaSA1)

DbSelectArea(_cAlias)
DbSetOrder(_nOrd)
DbGoto(_nRec)             

Return 

//Obs: No grabo el E5_TIPODOC para que el sistema lo considere como una salida en el 
//Resumen de Caja(LOJC030)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GravaD2  ³ Autor ³ Julio Cesar           ³ Data ³ 20/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava o valor e o percentual de desconto do item no arquivo³±±
±±³          ³ SD2 e o desconto Financeiro no arquivo SF2.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Static Function GravaD2

Local cOrcam      := ParamIxb[1]
Local cFactura    := ParamIxb[2]
Local cSerie      := ParamIxb[3]
Local aAreaIni    := GetArea()
Local cPrefNumTit := Space(12)

dbSelectArea("SD2")
cIndD2 := IndexOrd()
cRegD2 := RecNo()

dbSelectArea("SL2")
dbSetOrder(1)                                           
cIndL2 := IndexOrd()
cRegL2 := RecNo()

dbSeek(xFilial("SL2")+cOrcam)
While !Eof() .AND. cFactura+cSerie == SL2->L2_DOC+SL2->L2_SERIE
	dbSelectArea("SD2")
	dbSetOrder(3)	
    IF dbSeek(xFilial("SD2")+SL2->L2_DOC+SL2->L2_SERIE+cCLIENTE+cLOJA+SL2->L2_PRODUTO+SL2->L2_ITEM)
    	RecLock("SD2",.F.)
    		//Replace D2_PERITEM With SL2->L2_DESC
    		//Replace D2_DESCPRO With SL2->L2_DESCPRO
    	dbCommit()
    	MsUnlock()
    EndIF
    dbSelectArea("SL2")
    dbSkip()
EndDo                                          

dbSelectArea("SL2")
dbSetOrder(cIndL2)
dbGoTo(cRegL2)

dbSelectArea("SD2")
dbSetOrder(cIndD2)
dbGoTo(cRegD2)

IF _vValDescFin > 0      //Verifica se a variavel publica _vValDescFin, declarada e 
                         //valorizada no rdmake Lj010New esta valendo mais que zero.              
	dbSelectArea("SE1")

	cIndE1 := IndexOrd()
	cRegE1 := RecNo()

	dbSetOrder(1)
	dbSeek(xFilial("SE1")+cSerie+cFactura)
	While !Eof() .AND. SE1->E1_PREFIXO+SE1->E1_NUM == cSerie+cFactura
		cPrefNumTit := SE1->E1_PREFIXO+SE1->E1_NUM
		dbSkip()
		IF SE1->E1_PREFIXO+SE1->E1_NUM != cPrefNumTit
			dbSkip(-1)
			RecLock("SE1",.F.)
				Replace E1_DESCONT With _vValDescFin
			dbCommit()
			MsUnlock()
			Exit
		EndIF
	EndDo
    
	dbSetOrder(cIndE1)
	dbGoTo(cRegE1)
	
	dbSelectArea("SF2")
	cIndF2 := IndexOrd()
	cRegF2 := RecNo()
	dbSetOrder(1)
	dbSeek(xFilial("SF2")+cSerie+cFactura)
	RecLock("SF2",.F.)
		Replace F2_DESCFIN With _vValDescFin
	dbCommit()
	MsUnLock()
	
	dbSetOrder(cIndF2)
	dbGoTo(cRegF2)
EndIF

RestArea(aAreaIni)

Return Nil
*/
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CalcVuelto³ Autor ³ Julio Cesar           ³ Data ³ 24/03/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Genera el vuelto em multiplas monedas.                      ±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function CalcVuelto
              
Local bOk        := .T.
Local vAuxVuelto := 0
Local nI         := 0

vSldVuel1:= vVuelIni1
vSldVuel2:= vVuelIni2
vSldVuel3:= vVuelIni3
vSldVuel4:= vVuelIni4
vSldVuel5:= vVuelIni5

IF nMoedaCor == 1
	For nI := 1 To 5 
		IF nI == 1
		vAuxVuelto += NoRound(xMoeda(&("nVuelto"+STR(nI,1)),nI,nMoedaCor,dDatabase,MsDecimais(1)+1)+0.005,MsDecimais(nI))
		Else
			vAuxVuelto += xMoeda(&("nVuelto"+STR(nI,1)),nI,nMoedaCor,dDatabase,MsDecimais(nI))
		EndIF	
	Next

	For nI := 1 To 5 
		IF nI == 1
			&("vSldVuel"+STR(nI,1)) -= NoRound(xMoeda(vAuxVuelto,nMoedaCor,nI,dDatabase,MsDecimais(1)+1)+0.005,MsDecimais(nI))
		Else
			&("vSldVuel"+STR(nI,1)) -= xMoeda(vAuxVuelto,nMoedaCor,nI,dDatabase,MsDecimais(nI))
		EndIF
	Next
Else 
	For nI := 1 To 5 
		vAuxVuelto += xMoeda(&("nVuelto"+STR(nI,1)),nI,nMoedaCor,dDatabase,MsDecimais(nMoedaCor))
	Next

	For nI := 1 To 5 
		&("vSldVuel"+STR(nI,1)) -= xMoeda(vAuxVuelto,nMoedaCor,nI,dDatabase,MsDecimais(nMoedaCor))
	Next
EndIF       

dlgRefresh(oDlg)     					 

IF vSldVuel1 < 0 .OR. vSldVuel2 < 0 .OR. vSldVuel3 < 0 .OR. vSldVuel4 < 0 .OR.;
   vSldVuel5 < 0
	//	#define STR0003 "Valor do Troco a devolver esta incorreto"
    MsgInfo(STR0003)
	bOk := .F.
EndIF

Return(bOk)

//
//
//
//

Static Function GravaFin()

Local aAreaIni := GetArea()
Local cSerie

If !Alltrim(FunName()) $("LOJA220|LOJA010")
   Return Nil
Endif

dbSelectArea("SX5")
cIndX5 := IndexOrd()
cRegX5 := RecNo()
dbSetOrder(1)
dbSeek(xFilial("SX5")+"Y8"+cSERIE)
cSerie := IIF(xFilial()=="01","CC"+AllTrim(X5_DESCRI),xFilial()+AllTrim(X5_DESCRI))
dbSetOrder(cIndX5)
dbGoTo(cRegX5)

dbSelectArea("SE1")
cIndE1 := IndexOrd()
cRegE1 := RecNo()
dbSetOrder(1)
IF dbSeek(xFilial("SE1")+cSERIE+cDOC)
	While !Eof() .AND. (cSERIE+cDOC == SE1->E1_PREFIXO+SE1->E1_NUM)
		RecLock("SE1",.F.)
			Replace E1_PREFIXO With cSerie
		dbCommit()
		MsUnlock()
		dbGoTop()
		dbSeek(xFilial("SE1")+cSERIE+cDOC)
	EndDo
EndIF
dbsetOrder(cIndE1)
dbGoTo(cRegE1)

dbSelectArea("SE5")
cIndE5 := IndexOrd()
cRegE5 := RecNo()
dbSetOrder(7)
IF dbSeek(xFilial("SE5")+cSERIE+cDOC)
	While !Eof() .AND. (cSERIE+cDOC == SE5->E5_PREFIXO+SE5->E5_NUMERO)
		RecLock("SE5",.F.)
			Replace E5_PREFIXO With cSerie
		dbCommit()
		MsUnlock()
		dbGoTop()
		dbSeek(xFilial("SE5")+cSERIE+cDOC)
	EndDo
EndIF
dbsetOrder(cIndE5)
dbGoTo(cRegE5)

dbSelectArea("SEF")
cIndEF := IndexOrd()
cRegEF := RecNo()
dbSetOrder(3)
IF dbSeek(xFilial("SEF")+cSERIE+cDOC)
	While !Eof() .AND. (cSERIE+cDOC == SEF->EF_PREFIXO+SEF->EF_TITULO)
		RecLock("SEF",.F.)
			Replace EF_PREFIXO With cSerie
		dbCommit()
		MsUnlock()
		dbGoTop()
		dbSeek(xFilial("SEF")+cSERIE+cDOC)
	EndDo
EndIF
dbsetOrder(cIndEF)
dbGoTo(cRegEF)

RestArea(aAreaIni)

Return Nil

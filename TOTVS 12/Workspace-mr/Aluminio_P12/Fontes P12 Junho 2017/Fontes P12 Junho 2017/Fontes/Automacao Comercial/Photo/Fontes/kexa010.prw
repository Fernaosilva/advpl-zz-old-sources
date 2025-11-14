#INCLUDE "PROTHEUS.ch"
#INCLUDE "siga.ch"
#INCLUDE "KEXA010.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA010   º Autor ³CLEBER DE L. SOUZA  º Data ³  19/07/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ TELA ADMINISTRACAO DE ENVELOPES                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KODAK                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXA010()         

Local aFixe

Public cReg := "R"
Public cCan := "C"
Public cArq := " "
Public cEnv := " "
Public cMod := " "

Private nPago       := 0 								// para guardar o valor total pago em $ do KEXF420
Private cCadastro   := STR0006
Private aRotina     := { { STR0007  ,"AxPesqui"  , 0 , 1},;	  
    		   	         { STR0008  ,"  KEXA020(cReg,cArq)" , 0 , 3},;	  
	 		   	         { STR0009  ,"  KEXA020(cCan,cArq)" , 0 , 4},;  
                         { STR0010  ,"  KEXR380(cEnv,cMod)" , 0 , 5} }  
 			   	       

If cPaisLoc != "BRA"
   Private cCalcImpV := "N"  				  			//Usado na funcao Lj220ImpLoc(LOJA220A)
   Private cSimbCheq    := AllTrim(MVCHEQUE)   		 	//Usado na funcao CalcCond(LOJA220B)
   Private dDataCN	    := dDataBase  					//Data utilizada como referencia durante utilizacao da Condicao Negociada
   Private aDadosJur    := {0,0,0,0,0,0,0,0,0}	   	
   Private nVlrFSD      := 0
EndIf

If Len(TamSX3("PA1_DESCRI")) # 0
	aFixe        := { 	 { STR0001,"PA1_ENVELO  " },;	  
						 { STR0014,"PA1_FLGSTA  " },;	  
						 { STR0015,"PA1_DESCRI  " },; 
						 { STR0002,"PA1_NOMCLI  " },;	  
                         { STR0003,"PA1_TELCLI  " },;	  
                         { STR0004,"PA1_DTAPRE  " },;     
                         { STR0005,"PA1_DTAINC  " } } 
Else
	aFixe        := {	 { STR0001,"PA1_ENVELO  " },;	  
						 { STR0014,"PA1_FLGSTA  " },;	  
						 { STR0002,"PA1_NOMCLI  " },;	  
                         { STR0003,"PA1_TELCLI  " },;	  
                         { STR0004,"PA1_DTAPRE  " },;     
                         { STR0005,"PA1_DTAINC  " } } 
EndIf

RetIndex("PA1")
dbSelectArea("PA1")

mBrowse( 6, 1,22,75,"PA1",aFixe,"PA1->PA1_FLGSTA == cCan")

Return(.T.)

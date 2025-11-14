#INCLUDE "Fivewin.ch"
#INCLUDE "siga.ch"
#INCLUDE "KEXA160.CH" 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA161   บ Autor ณRonaldo			     บ Data ณ  09/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ TELA ADMINISTRACAO DE PRECIFICACAO POR LOTE.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA161()         

Local cCondicao
Local cFilPA1       := ".T."
Local aIndPA1       := {}
Local aFixe         := { { STR0001,"PA1_ENVELO  " },;	  
					     { STR0012,"PA1_FLGSTA  " },;	  
                  	     { STR0002,"PA1_NOMCLI  " },;	  
                         { STR0003,"PA1_TELCLI  " },;	  
                         { STR0004,"PA1_DTAPRE  " },;     
                         { STR0005,"PA1_DTAINC  " } } 
Local lFilPA1       := GetMV("MV_FILPA1",,.T.)  // se filtra os envelopes no browse 			   	          
                          
Private cCadastro   := STR0006        //"AxPesqui"
Private aRotina     := { { STR0007  ,"AxPesqui"             , 0 , 1},;	   
     		   	         { STR0008  ,"KEXA020L(cPre,cArq)" , 0 , 3},;	  
 			   	         { STR0009  ,"KEXA020(cCan,cArq)" , 0 , 4},;
 			   	         { STR0013  ,"KEXA020L(cReu,cArq)" , 0 , 3},;		//"Re&utilizados"
 			   	         { STR0014  ,"KEXA020L(cRep,cArq)" , 0 , 3}}  		//"Repe&ticao"
 			   	         
Private nIndPA1 	     		   	          
Private bFiltraBrw := {|| Nil}

Public cCan         := "C" 			   	       
Public cPre         := "P"
Public cReg         := "R"
Public cArq         := " "
Public cReu         := "U"
Public cRep         := "T"


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Filtra os envelopes no browse se o MV_FILPA1 = .T.           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lFilPA1                          
	cCondicao := "PA1->PA1_FLGSTA == 'R' .OR. PA1->PA1_FLGSTA == 'P' .And. "

	cCondicao += cFilPA1
	bFiltraBrw := {|| FilBrowse("PA1",aIndPA1,@cCondicao) }
	Eval(bFiltraBrw)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("PA1")
mBrowse( 7, 4,20,74,"PA1",aFixe,"PA1->PA1_FLGSTA == cPre",,,,) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRestaura a integridade da rotina                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("PA1")
RetIndex("PA1")
If lFilPA1
	dbClearFilter()
	aEval(aIndPA1,{|x| Ferase(x[1]+OrdBagExt())})
EndIf

Return(.T.)      
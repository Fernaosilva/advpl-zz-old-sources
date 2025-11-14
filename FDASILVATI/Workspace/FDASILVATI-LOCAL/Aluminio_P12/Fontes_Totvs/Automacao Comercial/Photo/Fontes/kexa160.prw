#INCLUDE "Fivewin.ch"
#INCLUDE "siga.ch"
#INCLUDE "KEXA160.CH" 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA160   บ Autor ณCLEBER DE L. SOUZA  บ Data ณ  31/07/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ TELA ADMINISTRACAO DE PRECIFICACAO                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function KEXA160()         

Local cCondicao,cFilPA1 := ".T."
Local aFixe
Local __aIndPA1  := {} //Array para guardar a posicao do PA1 no filtro

Private lFilPA1     := GetNewpar("MV_FILPA1",.T.)
Private cCadastro   := STR0006        //"AxPesqui"
Private aRotina

If lFilPA1
	aRotina     := { { STR0007  ,"PesqBrw"             , 0 , 1},;	   
      	            { STR0008  ,"KEXA020(cPre,cArq)" , 0 , 3},;	  
 	   	            { STR0009  ,"KEXA020(cCan,cArq)" , 0 , 4} }  
Else
	aRotina     := { { STR0007  ,"AxPesqui"            , 0 , 1},;	   
		   	         { STR0008  ,"KEXA020(cPre,cArq)" , 0 , 3},;	  
	 			   	   { STR0009  ,"KEXA020(cCan,cArq)" , 0 , 4} }  
EndIf 			   	          

Private nIndPA1 	     		   	          
Private bFiltraBrw := {|| Nil}

Public cCan         := "C" 			   	       
Public cPre         := "P"
Public cReg         := "R"
Public cArq         := " "

If Len(TamSX3("PA1_DESCRI")) # 0
	aFixe         := { { STR0001,"PA1_ENVELO  " },;	  
							     { STR0012,"PA1_FLGSTA  " },;	  
							     { STR0015,"PA1_DESCRI  " },; 
						        { STR0002,"PA1_NOMCLI  " },;	  
                          { STR0003,"PA1_TELCLI  " },;	  
                          { STR0004,"PA1_DTAPRE  " },;     
                          { STR0005,"PA1_DTAINC  " } } 
Else
	aFixe         := { { STR0001,"PA1_ENVELO  " },;	  
							     { STR0012,"PA1_FLGSTA  " },;	  
						        { STR0002,"PA1_NOMCLI  " },;	  
                          { STR0003,"PA1_TELCLI  " },;	  
                          { STR0004,"PA1_DTAPRE  " },;     
                          { STR0005,"PA1_DTAINC  " } } 
EndIf

If lFilPA1                          
	cFiltro             := " "
	cTrabPA1            := " "
	cIndexPA1           := " "

	cCondicao := "PA1->PA1_FLGSTA == 'R' .OR. PA1->PA1_FLGSTA == 'P' .And. "

	cCondicao += cFilPA1
	bFiltraBrw := {|| FilBrowse("PA1",@__aIndPa1,@cCondicao) }
	Eval(bFiltraBrw)
EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Endereca a funcao de BROWSE                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("PA1")
//If ( Eof() )
//	HELP(" ",1,"RECNO")
//Else	
	mBrowse( 7, 4,20,74,"PA1",aFixe,"PA1->PA1_FLGSTA == cPre",,,,) 
//EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRestaura a integridade da rotina                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea("PA1")
RetIndex("PA1")
If lFilPA1
	dbClearFilter()
	aEval(__aIndPa1,{|x| Ferase(x[1]+OrdBagExt())})
EndIf

Return(.T.)      
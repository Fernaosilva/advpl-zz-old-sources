
#define MAX_DEPTH 24

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁPlIpCBHPMЁ Autor Ё DAHER                Ё Data Ё 21.03.2005 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё  Importa tabela CBHPM									  |╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ      
/*/    

FUNCTION PlIpCBHPM()
	Processa({|| impCBHPM() }, "Processando...", "", .T.) 
return 
                          
FUNCTION impCBHPM

LOCAL nRegTxt    := 1
LOCAL i		     := 1
LOCAL aCBHPM     := {}
LOCAL cOpe    	 := ""
LOCAL cTaAmb     := ""
LOCAL cTacbhp    := ""      
LOCAL cCampo     := ""
LOCAL cDado		 := ""
PRIVATE lAbortPrint := .F.
 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё parametros do usuario                                                    |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
SX1->(DbSetOrder(1))

If ! SX1->(DbSeek("PLCBHP01"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLCBHP"
   SX1->X1_ORDEM   := "01"
   SX1->X1_PERGUNT := "Operadora"
   SX1->X1_VARIAVL := "mv_chl"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 4
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par01"
   SX1->X1_F3      := "B89"
   SX1->(MsUnLock())  
Endif                     

If ! SX1->(DbSeek("PLCBHP02"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLCBHP"
   SX1->X1_ORDEM   := "02"
   SX1->X1_PERGUNT := "Cod Tab. Hon AMB/92"
   SX1->X1_VARIAVL := "mv_ch2"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 3
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par02"
   SX1->(MsUnLock())  
endif

If ! SX1->(DbSeek("PLCBHP03"))
   SX1->(RecLock("SX1",.T.))
   SX1->X1_GRUPO   := "PLCBHP"
   SX1->X1_ORDEM   := "03"
   SX1->X1_PERGUNT := "Cod Tab. Hon CBHPM"
   SX1->X1_VARIAVL := "mv_ch3"
   SX1->X1_TIPO    := "C"
   SX1->X1_TAMANHO := 3
   SX1->X1_GSC     := "G"
   SX1->X1_VAR01   := "mv_par03"
   SX1->(MsUnLock())  
endif


If ! Pergunte("PLCBHP",.T.)
   Return
Endif
   
cOpe    := mv_par01
cTaAmb  := mv_par02
cTacbhp := mv_par03      
cCodPad := "02"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё arquivo de para                                                          |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
USE DEPARA NEW EXCLUSIV ALIAS dp 
USE PARADE NEW EXCLUSIV ALIAS pd 

dp->(dbGoTop())
nRegTxt := dp->(RecCount())
ProcRegua(nRegTxt)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё inicia de fato                                                           |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                               
DbSelectArea("BA8")     
DbSelectArea("BR8")  
DbSelectArea("BR7")                                     
DbSelectArea("BW0")                                        
DbSelectArea("BD4")       
dp->(dbGoTop())

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё TABELA DEPARA                                                            |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                               

Begin Transaction 

while !dp->(EOF())           

	IncProc("Processando DEPARA.DBF " + alltrim(str(i))+"/"+alltrim(str(nRegTxt)))
	If Interrupcao(lAbortPrint)
	     msgstop("Processo Interrompido")
	     dp->(DbCloseArea())
	     return
	endif
	aCBHPM := aClone(montMat("dp"))
	 
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gravo primeiro na TDE													 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	BA8->(RecLock("BA8",.T.))
		BA8->BA8_CDPADP := cCodPad
		BA8->BA8_CODPRO := aCBHPM[2]
		BA8->BA8_DESCRI := UPPER(aCBHPM[3])
		BA8->BA8_NIVEL  := "3"
		BA8->BA8_UNIDAD := ""
		BA8->BA8_ANASIN := "1"
		BA8->BA8_CODPAD := cCodPad
		BA8->BA8_CODTAB := cOpe+cTacbhp    
	BA8->(MsUnLock())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Espelho na tabela padrЦo												 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	
		  //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	      //Ё Verifica se ja existe na Tabela Padrao                              Ё
	      //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	      BR8->(DBSetOrder(1))
	      If !BR8->(DBSeek(xFilial("BR8")+cCodPad+aCBHPM[2]))
	         BR8->(RecLock("BR8",.T.))
	         BR8->BR8_FILIAL := xFilial("BR8")
	         BR7->(DBGoTop())
	         While ! BR7->(Eof())
	               If BR7->BR7_PROCES == "3"
	                  cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                  cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                  &cCampo := cDado
	               Else
	                  If BR7->BR7_PROCES == "1"
	                     cDado  := &("BA8->"+AllTrim(BR7->BR7_FLDTDE))
	                     cCampo := "BR8->"+AllTrim(BR7->BR7_FLDPSA)
	                     &cCampo := cDado
	                  Endif
	               Endif
	         BR7->(DbSkip())
	         Enddo
	
	         BR8->BR8_BENUTL := "0"
	         BR8->(MsUnLock())
	      Endif
      
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Gravo na tabela De - Para 												 |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	
	
	BW0->(RecLock("BW0",.T.))
		BW0->BW0_CODPD1 := cCodPad
		BW0->BW0_CODPR1 := aCBHPM[2]
		BW0->BW0_CODPD2 := "01"
		BW0->BW0_CODPR2 := aCBHPM[14]
	BW0->(MsUnLock())
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё se tem porte	                                                         |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	if !empty(aCBHPM[4]) 
		BD4->(RecLock("BD4",.T.))
			BD4->BD4_CODPRO := aCBHPM[2]
			BD4->BD4_CODTAB := cOpe+cTacbhp 
			BD4->BD4_CDPADP := cCodPad
			BD4->BD4_CODIGO := "PPM"	 //CHUMBADO
			BD4->BD4_VALREF := iif(aCBHPM[4] $ "0.0000",1,val(aCBHPM[4]))
			BD4->BD4_PORMED := aCBHPM[5]
		BD4->(MsUnLock())
	endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё se tem CO		                                                         |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	if !empty(aCBHPM[8]) .AND. (aCBHPM[8] != "0.0000")
		BD4->(RecLock("BD4",.T.))
			BD4->BD4_CODPRO := aCBHPM[2]
			BD4->BD4_CODTAB := cOpe+cTacbhp
			BD4->BD4_CDPADP := cCodPad
			BD4->BD4_CODIGO := "UCO"	 //CHUMBADO
			BD4->BD4_VALREF := val(aCBHPM[8])
		BD4->(MsUnLock())
	endif
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё se tem FILME	                                                         |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	if !empty(aCBHPM[10]) .AND. (aCBHPM[10] != "0.0000")
		BD4->(RecLock("BD4",.T.))
			BD4->BD4_CODPRO := aCBHPM[2]
			BD4->BD4_CODTAB := cOpe+cTacbhp
			BD4->BD4_CDPADP := cCodPad
			BD4->BD4_CODIGO := "FIL"	 //CHUMBADO
			BD4->BD4_VALREF := val(aCBHPM[10])
		BD4->(MsUnLock())
	endif  
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё se tem PA		                                                         |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	if !empty(aCBHPM[12]) .and. aCBHPM[12] != "0"
		BD4->(RecLock("BD4",.T.))
			BD4->BD4_CODPRO := aCBHPM[2]
			BD4->BD4_CODTAB := cOpe+cTacbhp
			BD4->BD4_CDPADP := cCodPad
			BD4->BD4_CODIGO := "PAP"	 //CHUMBADO
			BD4->BD4_VALREF := val(aCBHPM[12])
		BD4->(MsUnLock())
	endif                          
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё se tem Auxiliar	                                                         |
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 	                            
	if !empty(aCBHPM[13]) .and. aCBHPM[13] != "0"
		BD4->(RecLock("BD4",.T.))
			BD4->BD4_CODPRO := aCBHPM[2]
			BD4->BD4_CODTAB := cOpe+cTacbhp
			BD4->BD4_CDPADP := cCodPad
			BD4->BD4_CODIGO := "AUX"	 //CHUMBADO
			BD4->BD4_VALREF := val(aCBHPM[13])
		BD4->(MsUnLock())
    endif
      	   
	i++	
	dp->(DbSkip())
enddo        
End Transaction                  
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё TABELA PARADE                                                            |
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                                                               

pd->(dbGoTop())
nRegTxt := pd->(RecCount())
ProcRegua(nRegTxt)
pd->(dbGoTop())
i:= 1

Begin Transaction 

while !pd->(EOF())           

	IncProc("Processando PARADE.DBF " + alltrim(str(i))+"/"+alltrim(str(nRegTxt)))
	If Interrupcao(lAbortPrint)
	     msgstop("Processo Interrompido")
	     pd->(DbCloseArea())
	     return
	endif
	aCBHPM := aClone(montMat("pd"))
	 	
	BW0->(RecLock("BW0",.T.))
		BW0->BW0_CODPD1 := "01"
		BW0->BW0_CODPR1 := aCBHPM[2]
		BW0->BW0_CODPD2 := cCodPad
		BW0->BW0_CODPR2 := aCBHPM[14]
	BW0->(MsUnLock())
      	   
	i++	
	pd->(DbSkip())
enddo        
End Transaction
                           
MsgInfo("Final da Transacao: Arquivos alterados (BA8,BR8,BW0,BD4)")
BA8->(DbCloseArea()) 
BR8->(DbCloseArea()) 
BR7->(DbCloseArea()) 
BW0->(DbCloseArea())  
BD4->(DbCloseArea()) 
dp->(DbCloseArea())      
return

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁPrograma  ЁmontMat  Ё Autor Ё DAHER                Ё Data Ё 21.03.2005 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤└o Ё  														  |╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ      
/*/    

FUNCTION montMat(cCom)            

LOCAL aRet   := {}     
LOCAL i 	 := 1         
LOCAL cChave := ""
LOCAL cMacro := ""  

	while i <= MAX_DEPTH+1
		cMacro := cCom+"->CP"+alltrim(str(i))
		cChave := alltrim(&(cMacro)) 
		if i >= 4 .and. i <= 11
		     if ',' $ cChave
		     	cChave := StrTran(cChave,",",".")
		     endif
		endif
		aadd(aRet,cChave)
		i++
	enddo

return  aRet               
                                          


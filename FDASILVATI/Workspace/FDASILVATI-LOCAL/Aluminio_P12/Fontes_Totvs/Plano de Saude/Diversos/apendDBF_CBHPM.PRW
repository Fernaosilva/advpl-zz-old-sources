#define MAX_DEPTH 24
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³apendDBF ³ Autor ³ DAHER                ³ Data ³ 21.03.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ FUNCAO AUXILIAR QUE LE O ARQUIVO TXT FORNECIDO E O TRANS   |±±
±±³			 | TRANSFORMA PARA DBF										  |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß      
/*/    
Function apendDBF

LOCAL cHelp      := ""
LOCAL aRegistros := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ abre o txt                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
FT_FUSE("parade.csv")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ seta regua                                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
FT_FGOTOP()     
while !FT_FEOF()
	cHelp  := alltrim( FT_FREADLN() )
	aadd(aRegistros,cHelp) 
    FT_FSKIP()      
enddo  
FT_FUSE()      
apenda(aRegistros)                        

return
                                                         
function apenda(aRegistros)                        

LOCAL cChave := ""
LOCAL aRet   := {}       
LOCAL i      := 1
LOCAL j      := 1  
LOCAL lEntrou:= .F.    
LOCAL nTot
LOCAL k      := 1         
LOCAL ncampo := 1
LOCAL cMacro := ""                   

USE PARADE NEW EXCLUSIV ALIAS dp 

nTot := len(aRegistros)

while k <= nTot           
cHelp  := aRegistros[k]
                             
	while j <= len(cHelp)    
	
		while (Subs(cHelp,i,1) != ";"  .AND. i <= len(cHelp))  
		    cChave += Subs(cHelp,i,1)
		  	i++              
		  	j++ 
		  	lEntrou := .T.
		enddo       
			
		if !lEntrou
		     j++
		endif
	
	    if len(aRet) < MAX_DEPTH 
	    	aadd(aRet,cChave)
			if nCampo == 1
				dp->(Reclock("dp",.T.))
					cMacro := "dp->CP"+alltrim(str(nCampo))
					&(cMacro) := cChave
				dp->(MsUnLock()) 
				nCampo++
			else
				dp->(Reclock("dp",.F.))
					cMacro := "dp->CP"+alltrim(str(nCampo))
					&(cMacro) := cChave
				dp->(MsUnLock()) 
				nCampo++
			endif
		endif                
	
		cChave := ""
		i++     
		lEntrou:= .F.	
	enddo                 
	k++     
	j      := 1  
	i      := 1
	nCampo := 1
	cChave := ""
	lEntrou:= .F.
	aRet   := {}
enddo	


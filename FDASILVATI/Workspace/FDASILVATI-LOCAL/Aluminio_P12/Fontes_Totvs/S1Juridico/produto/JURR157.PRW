#INCLUDE "JURR157.ch"
#include "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Jurr100  ³ Autor ³ Denis H. Santos  ³ Data ³11.07.2011	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do extrato da Honorários.                          	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                	
Function Jurr157()                                             

Local cTitulo  := STR0001 //"Extrato Honorários"
Local cNomeProg:= "JURR157"
Local cPerg    := "JUR157"
Local Tamanho  := "G"
Local nTamanho := 132
Local aPerg    := {}

Private cTabParam,lImprInd,lImprFld,lImprTab,wnRel

Aadd(aPerg,{cPerg,"01","Cliente De:" ,"","","mv_ch01","C",6,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{cPerg,"02","Loja De:","","","mv_ch02","C",2,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"03","Cliente Até:" ,"","","mv_ch03","C",6,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{cPerg,"04","Loja Até:","","","mv_ch04","C",2,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"05","Caso De:" ,"","","mv_ch05","C",6,0,0,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","NVE"})
Aadd(aPerg,{cPerg,"06","Caso Até:","","","mv_ch06","C",6,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","NVE"})                                      
Aadd(aPerg,{cPerg,"07","Participante De:","","","mv_ch07","C",6,0,0,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})                                      
Aadd(aPerg,{cPerg,"08","Participante Até:","","","mv_ch08","C",6,0,0,"G"," ","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})
Aadd(aPerg,{cPerg,"09","Data De:","","","mv_ch09","D",8,0,0,"G"," ","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","",""})                                      
Aadd(aPerg,{cPerg,"10","Data Até:","","","mv_ch10","D",8,0,0,"G"," ","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","",""})                                                                            
Aadd(aPerg,{cPerg,"11","Listar por:","","","mv_ch11","N",1,0,1,"C"," ","mv_par11","Cliente","","","","","Advogado","","","","","","","","","","","","","","","","","","",""})

DBSelectArea('SX1')
DBSetOrder(1)

IF !(DBSEEK(CPERG+'01'))
	CreateSX1(aPerg)
ENDIF

Pergunte(cPerg,.F.)

SetPrint("jurr157",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| ImprProc(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

DbCloseArea()

EndPrint()

Return


Static Function ImprProc(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho) 
LOCAL n:= 0
Private nLin  := 80
cQry:="SELECT DISTINCT NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, NUE_CPART1,NUE_DATATS, NUE_COD, NUE_UTL, NUE_HORAL, NUE_VALOR"
cQry+=" FROM "+RetSqlname('NUE')+" NUE"
cQry+= " WHERE NUE_FILIAL = '" +xFilial("NUE")+"' "
cQry+= " AND NUE.D_E_L_E_T_ = ' ' "
cQry+=" AND NUE_CCLIEN  >= '" + MV_PAR01 + "' "
cQry+=" AND NUE_CLOJA  >= '" + MV_PAR02 + "' "
cQry+=" AND NUE_CCLIEN  <= '" + MV_PAR03 + "' "
cQry+=" AND NUE_CLOJA  <= '" + MV_PAR04 + "' "
cQry+=" AND NUE_CCASO  >= '" + MV_PAR05 + "' "
cQry+=" AND NUE_CCASO  <= '" + MV_PAR06 + "' "
cQry+=" AND NUE_CPART1  >= '" + MV_PAR07 + "' "
cQry+=" AND NUE_CPART1  <= '" + MV_PAR08 + "' "
cQry+=" AND NUE_DATATS  >= '" + DTOS(MV_PAR09) + "' "
cQry+=" AND NUE_DATATS  <= '" + DTOS(MV_PAR10) + "' "      
cQry+=" AND NUE_COBRAR = '1'
if (mv_par11 == 1)
   cQry+=" ORDER BY NUE_CCLIEN, NUE_CPART1, NUE_CCASO, NUE_DATATS"
else 
      cQry+=" ORDER BY NUE_CPART1, NUE_CCLIEN,NUE_CCASO, NUE_DATATS"
endIf

cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"PRC",.T.,.F.)

dbSelectArea("PRC")  	   
DBGOTOP()  
cCod:=""
cCod1:=""
cDt:=""
cAdv:=""
cCli:=""
nTadv:=0
nTcli:=0  
nDt:=0
nVtotal:=0  

IF MV_PAR11 == 1
	WHILE PRC->(!EOF()) 
		nVtotal+= PRC->NUE_VALOR
		//---------Totais

		if (cDt <> NUE_DATATS .And. Len(cDt) > 1) .Or.  (cAdv <> PRC->NUE_CPART1 .And. Len(cAdv) > 1);
		 .Or. (cCli <> PRC->NUE_CCLIEN .And. Len(cCli) > 1)

				nLin++		       
    			@ nLin,100 PSay STR0013+ "R$"+alltrim(Transform( ( ndt), "@E 9,999,999,999,999.99" ))  //"Total do dia:"
	    	 	ndt :=0
	    Endif
			
		if (cAdv <> PRC->NUE_CPART1 .And. Len(cAdv) > 1) .Or. (cCli <> PRC->NUE_CCLIEN .And. Len(cCli) > 1)
    		nLin++ 
    		@ nLin,100 PSay STR0015+ "R$"+alltrim(Transform( ( nTadv), "@E 9,999,999,999,999.99" )) 
    		nTadv:=0 
    	endif
    	
    	if cCli <> PRC->NUE_CCLIEN .And. Len(cCli) > 1
		   nLin++
	       @ nLin,100 PSay STR0014+ "R$"+alltrim(Transform( ( nTcli), "@E 9,999,999,999,999.99" ))  
	       nTcli:=0
    	endif       
				  
		//-------
		If nLin > 60
			nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
		EndIf  
		If lEnd
			@PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
			Exit
		Endif
		nTcli+= PRC->NUE_VALOR
		If cCli <> PRC->NUE_CCLIEN 
			If PRC->(RECNO()) > 1
			nlin++
			nlin++
			Endif
			cCli := PRC->NUE_CCLIEN
			@ nLin,001 PSAY STR0003+ PRC->NUE_CCLIEN+"/"+PRC->NUE_CLOJA+" - "+ RTRIM(POSICIONE("SA1",1,xFILIAL("SA1")+PRC->NUE_CCLIEN+PRC->NUE_CLOJA,STR0004))   //"Cliente: "###"A1_NOME"
			@ nLin,001 PSAY "___________________________________________________________"
		Endif	
		
		nTAdv+=PRC->NUE_VALOR		        	
		If cAdv <> PRC->NUE_CPART1
			cAdv:= PRC->NUE_CPART1
			nlin++
			nlin++
			@ nLin,001 PSAY STR0005+ PRC->NUE_CPART1+" - "+ RTRIM(POSICIONE("RD0",1,xFILIAL("RD0")+PRC->NUE_CPART1,"RD0_NOME")) //"Advogado: "
			@ nLin,001 PSAY "___________________________________________________________"
		Endif	
		
		nDt+=PRC->NUE_VALOR
		If cDt <> PRC->NUE_DATATS		
			cDt := PRC->NUE_DATATS              
			nLin++
			nLin++
			@ nLin,001 PSAY STR0006+DTOC(STOD((PRC->NUE_DATATS))) //"Data: "             
			@ nLin,001 PSAY "___________________________________________________________"
		Endif				               
		nLin++      
		nLin++
		@ nLin,005 PSAY STR0007+RTRIM(PRC->NUE_COD)    //"Código: "
		@ nLin,038 PSAY "Processo: "+RTRIM(POSICIONE("NVE",4,XFILIAL("NVE")+PRC->NUE_CCASO,"NVE_NUMPRO")) 
		@ nLin,070 PSAY STR0009+alltrim(Transform( (PRC->NUE_UTL), "@E 999.99" )) //"UT: "
		@ nLin,082 PSAY STR0010+ alltrim(Transform( (PRC->NUE_HORAL), "99:99" ))  //"Hora: "
		@ nLin,094 PSAY "Valor: " + "R$"+alltrim(Transform( (PRC->NUE_VALOR), "@E 9,999,999,999,999.99" )) //"Valor: "
		nlin++ 

		cDetalh:=POSICIONE("NUE",1,XFILIAL("NUE")+PRC->NUE_COD,"NUE_DESC") //CAMPO MEMO
		nLines := MLCOUNT(cDetalh)
		FOR N:=1 TO NLINES
			If nLin > 60
    			nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1        
		    EndIf
    		if N == 1 
    			@ nLin,005 PSAY STR0012 //"Descrição: "
		        nLin++ 
    		endif   
	    	@ nLin,005 PSAY MemoLine(cDetalh,120, N ) 
	    	nLin++
	    NEXT N 
	    @ nLin,000 PSay __PrtThinLine()
		PRC->(dbSkip())
	EndDo 
//---------Totais
nLin++		       
@ nLin,100 PSay STR0013+ "R$"+alltrim(Transform( ( ndt), "@E 9,999,999,999,999.99" ))  //"Total do dia:"
ndt :=0

nLin++ 
@ nLin,100 PSay STR0015+ "R$"+alltrim(Transform( ( nTadv), "@E 9,999,999,999,999.99" ))  

nLin++
@ nLin,100 PSay STR0014+ "R$"+alltrim(Transform( ( nTcli), "@E 9,999,999,999,999.99" ))  
    
ELSE
	WHILE PRC->(!EOF()) 
		nVtotal+= PRC->NUE_VALOR
		//---------Totais

		if cDt <> PRC->NUE_DATATS .And. Len(cDt) > 1 .Or. (cCli <> PRC->NUE_CCLIEN .And. Len(cCli) > 1);
		 .Or. (cAdv <> PRC->NUE_CPART1 .And. Len(cAdv) > 1)

				nLin++		       
    			@ nLin,100 PSay STR0013+ "R$"+alltrim(Transform( ( ndt), "@E 9,999,999,999,999.99" ))  //"Total do dia:"
	    	 	ndt :=0
	    Endif
			
		if (cCli <> PRC->NUE_CCLIEN .And. Len(cCli) > 1) .Or. (cAdv <> PRC->NUE_CPART1 .And. Len(cAdv) > 1)
		   nLin++
	       @ nLin,100 PSay STR0014+ "R$"+alltrim(Transform( ( nTcli), "@E 9,999,999,999,999.99" ))  
	       nTCli:=0
    	endif       
    	
    	if cAdv <> PRC->NUE_CPART1 .And. Len(cAdv) > 1
    		nLin++ 
    		@ nLin,100 PSay STR0015+ "R$"+alltrim(Transform( ( nTadv), "@E 9,999,999,999,999.99" ))  
    		nTAdv:=0
    	endif
				  
		//-------
		If nLin > 60
			nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
		EndIf  
		If lEnd
			@PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
			Exit
		Endif
		nTAdv+=PRC->NUE_VALOR		        	
		If cAdv <> PRC->NUE_CPART1
			cAdv:= PRC->NUE_CPART1
			If PRC->(RECNO()) > 1
			nlin++
			nlin++
			Endif
			@ nLin,001 PSAY STR0005+ PRC->NUE_CPART1+" - "+ RTRIM(POSICIONE("RD0",1,xFILIAL("RD0")+PRC->NUE_CPART1,"RD0_NOME")) //"Advogado: "
		   nLin++
		   	@ nLin,001 PSAY "___________________________________________________________"
		Endif	
		
		nTcli+= PRC->NUE_VALOR
		If cCli <> PRC->NUE_CCLIEN 
			nlin++
			nlin++
			cCli := PRC->NUE_CCLIEN
			@ nLin,001 PSAY STR0003+ PRC->NUE_CCLIEN+"/"+PRC->NUE_CLOJA+" - "+ RTRIM(POSICIONE("SA1",1,xFILIAL("SA1")+PRC->NUE_CCLIEN+PRC->NUE_CLOJA,STR0004))   //"Cliente: "###"A1_NOME"
		   nLin++
		   	@ nLin,001 PSAY "___________________________________________________________"
		Endif	
		
		nDt+=PRC->NUE_VALOR
		If cDt <> PRC->NUE_DATATS		
			cDt := PRC->NUE_DATATS              
			nLin++
			nLin++
			@ nLin,001 PSAY STR0006+DTOC(STOD((PRC->NUE_DATATS))) //"Data: "             
		 nLin++
		 	@ nLin,001 PSAY "___________________________________________________________"
		Endif				               
		nLin++      
		nLin++
		@ nLin,005 PSAY STR0007+RTRIM(PRC->NUE_COD)    //"Código: "
		@ nLin,038 PSAY "Processo: "+RTRIM(POSICIONE("NVE",4,XFILIAL("NVE")+PRC->NUE_CCASO,"NVE_NUMPRO")) 
		@ nLin,070 PSAY STR0009+alltrim(Transform( (PRC->NUE_UTL), "@E 999.99" )) //"UT: "
		@ nLin,082 PSAY STR0010+ alltrim(Transform( (PRC->NUE_HORAL), "99:99" ))  //"Hora: "
		@ nLin,094 PSAY "Valor: " + "R$"+alltrim(Transform( (PRC->NUE_VALOR), "@E 9,999,999,999,999.99" )) //"Valor: "
		nlin++ 

		cDetalh:=POSICIONE("NUE",1,XFILIAL("NUE")+PRC->NUE_COD,"NUE_DESC") //CAMPO MEMO
		nLines := MLCOUNT(cDetalh)
		FOR N:=1 TO NLINES
			If nLin > 60
    			nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1        
		    EndIf
    		if N == 1 
    			@ nLin,005 PSAY STR0012 //"Descrição: "
		        nLin++ 
    		endif   
	    	@ nLin,005 PSAY MemoLine(cDetalh,120, N ) 
	    nLin++
	    NEXT N 
	    @ nLin,000 PSay __PrtThinLine()
		PRC->(dbSkip())
	EndDo 
//---------Totais
nLin++		       
@ nLin,100 PSay STR0013+ "R$"+alltrim(Transform( ( ndt), "@E 9,999,999,999,999.99" ))  //"Total do dia:"
ndt :=0

nLin++
@ nLin,100 PSay STR0014+ "R$"+alltrim(Transform( ( nTcli), "@E 9,999,999,999,999.99" ))  

nLin++ 
@ nLin,100 PSay STR0015+ "R$"+alltrim(Transform( ( nTadv), "@E 9,999,999,999,999.99" ))  
		
Endif

nLin++
nLin++
@ nLin,000 PSay __PrtThinLine()
nLin++
@ nLin,100 PSAY STR0011 + "R$"+alltrim(Transform( ( nVtotal), "@E 9,999,999,999,999.99" ))



Return
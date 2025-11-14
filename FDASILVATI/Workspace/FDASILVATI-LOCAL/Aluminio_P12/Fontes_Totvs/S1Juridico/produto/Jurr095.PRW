#INCLUDE "Jurr095.ch"

#include "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Jurr095  ³ Autor ³ Sandro C. Ferreira  ³ Data ³21.06.2011	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão da lista de Processos.                          	³±±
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
Function Jurr095(lTela)                                             

Local cTitulo  := STR0001  //"Lista Processos"
Local cNomeProg:= "JURR095"
Local cPerg    := "JUR095"
Local Tamanho  := "G"
Local nTamanho := 132
Local aPerg    := {}
Default lTela  := .F.

Private cTabParam,lImprInd,lImprFld,lImprTab,wnRel      

/*IF __cUserID <> "000000"
	Dbselectarea("NZY")
	DbSetOrder(2)
	If !DbSeek(xFilial("NZY")+__cUserID)
		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
		Return
	Endif	
Endif*/

If !lTela
	Aadd(aPerg,{cPerg,"01",STR0054,STR0054,STR0054,"mv_ch01","C",6,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
	Aadd(aPerg,{cPerg,"02",STR0055,STR0055,STR0055,"mv_ch02","C",2,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"03",STR0056,STR0056,STR0056,"mv_ch03","C",6,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
	Aadd(aPerg,{cPerg,"04",STR0057,STR0057,STR0057,"mv_ch04","C",2,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"05",STR0058,STR0058,STR0058,"mv_ch05","C",10,0,0,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})
	Aadd(aPerg,{cPerg,"06",STR0059,STR0059,STR0059,"mv_ch06","C",10,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})                   
	Aadd(aPerg,{cPerg,"07",STR0060,STR0060,STR0060,"mv_ch07","C",5,0,0,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","NRB"})
	Aadd(aPerg,{cPerg,"08",STR0061,STR0061,STR0061,"mv_ch08","C",5,0,0,"G"," ","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","NRB"})                   
	Aadd(aPerg,{cPerg,"09",STR0062,STR0062,STR0062,"mv_ch09","N",1,0,1,"C"," ","mv_par09","Em andamento","","","","","Encerrado","","","","","Todos","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"10",STR0063,STR0063,STR0063,"mv_ch10","N",1,0,1,"C"," ","mv_par10","Sim","","","","","Não","","","","","Apenas o último","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"11",STR0064,STR0064,STR0064,"mv_ch11","N",1,0,1,"C"," ","mv_par11","Sim","","","","","Não","","","","","","","","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"12",STR0065,STR0065,STR0065,"mv_ch12","N",1,0,1,"C"," ","mv_par12","Cod.Proc.","Cod.Proc.","Cod.Proc.","","","Cliente","Cliente","Cliente","","","Pasta","Pasta","Pasta","","","","","","","","","","","",""})
	Aadd(aPerg,{cPerg,"13",STR0066,STR0066,STR0066,"mv_ch13","C",4,0,0,"G"," ","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","NQ6"})
	Aadd(aPerg,{cPerg,"14",STR0070,STR0070,STR0070,"mv_ch14","C",5,0,0,"G"," ","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","QC1"})
	Aadd(aPerg,{cPerg,"15",STR0067,STR0067,STR0067,"mv_ch15","C",2,0,0,"G"," ","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","SA8"})
	Aadd(aPerg,{cPerg,"16",STR0068,STR0068,STR0068,"mv_ch16","C",3,0,0,"G"," ","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","NQU"})
	Aadd(aPerg,{cPerg,"17",STR0069,STR0069,STR0069,"mv_ch17","C",6,0,0,"G"," ","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","NST"})
	Aadd(aPerg,{cPerg,"18",STR0071,STR0071,STR0071,"mv_ch18","C",6,0,0,"G"," ","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})
	Aadd(aPerg,{cPerg,"19",STR0072,STR0072,STR0072,"mv_ch19","C",6,0,0,"G"," ","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})

	//Aadd(aPerg,{cPerg,"15","Grupo Empresa","Grupo Empresa","Grupo Empresa","mv_ch15","C",2,0,0,"G"," ","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","",""})
	
	//Aadd(aPerg,{cPerg,"04","Tab. Específica         ?","","","mv_ch04","C",3,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
	
	DBSelectArea('SX1')
	DBSetOrder(1)
	
	CreateSX1(aPerg)
	
	Pergunte(cPerg,.F.)
EndIf

SetPrint("jurr095",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| ImprProc(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

DbCloseArea()

EndPrint()

Return


Static Function ImprProc(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)
Local N:=0
Private nLin  := 80
cQryProc:= "SELECT NSZ_CCLIEN,NSZ_LCLIEN,NUQ_NUMPRO,NSZ_COD,NSZ_CAREAJ,NUQ_COD,NSZ_CESCRI,NSZ_CPART1,NSZ_CPART2,NSZ_CPART3,"
cQryProc+= " NSZ_SITUAC,NSZ_CPROGN,NSZ_VLCAUS,NSZ_VACAUS,NSZ_VLENVO,NSZ_VAENVO,NSZ_VLINES,NSZ_CRITO,NSZ_DTHIST,NSZ_VLHIST,NSZ_CPRHIS,NSZ_DTENTR,"
cQryProc+= " NSZ_TOMBO, NSZ_PASTA, NSZ_CPRORI,NUQ_INSTAN,NUQ_DTDIST, NUQ_CCOMAR, NUQ_CLOC2N, NQ6_DESC, NQC_CCOMAR, NQC_COD, NSZ_CPART2 "
cQryProc+= " FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NUQ')+" NUQ,"+RetSqlname('NQ6')+" NQ6,"+RetSqlname('SA1')+" SA1,"+RetSqlname('NQC')+" NQC"
cQryProc+= " WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' "
cQryProc+= " AND NUQ_FILIAL = '" +xFilial("NUQ")+"' "
cQryProc+= " AND NQ6_FILIAL = '" +xFilial("NQ6")+"' "
cQryProc+= " AND A1_FILIAL  = '" +xFilial("SA1")+"' "
cQryProc+= " AND NSZ.D_E_L_E_T_ = ' ' "
cQryProc+= " AND NUQ.D_E_L_E_T_ = ' ' "
cQryProc+= " AND NQ6.D_E_L_E_T_ = ' ' "
cQryProc+= " AND SA1.D_E_L_E_T_ = ' ' "
cQryProc+= " AND NSZ_COD      = NUQ_CAJURI"
cQryProc+= " AND NUQ_CCOMAR   = NQ6_COD"
cQryProc+= " AND NUQ_CLOC2N   = NQC_COD"
cQryProc+= " AND NQ6_COD      = NQC_CCOMAR"
cQryProc+= " AND NSZ_CCLIEN   = A1_COD"
cQryProc+= " AND NSZ_LCLIEN   = A1_LOJA"
cQryProc+= " AND NUQ_INSATU   = '1'" 
cQryProc+= " AND NUQ_CAJURI  >= '" + MV_PAR05 + "' "
cQryProc+= " AND NUQ_CAJURI  <= '" + MV_PAR06 + "' "
cQryProc+= " AND NSZ_CCLIEN  >= '" + MV_PAR01 + "' "
cQryProc+= " AND NSZ_CCLIEN  <= '" + MV_PAR03 + "' "
cQryProc+= " AND NSZ_LCLIEN  >= '" + MV_PAR02 + "' "
cQryProc+= " AND NSZ_LCLIEN  <= '" + MV_PAR04 + "' "
cQryProc+= " AND NSZ_CAREAJ  >= '" + MV_PAR07 + "' "
cQryProc+= " AND NSZ_CAREAJ  <= '" + MV_PAR08 + "' "
cQryProc+= " AND NSZ_CPART2  >= '" + MV_PAR18 + "' "
cQryProc+= " AND NSZ_CPART2  <= '" + MV_PAR19 + "' " 


IF MV_PAR09 <> 3 .And. FunName() == "JURR095"
	cQryProc+="AND NSZ_SITUAC = '"+CVALTOCHAR(MV_PAR09) + "' "
ENDIF	

If !Empty(MV_PAR13)
	cQryProc+=" AND NUQ_CCOMAR   = '" + MV_PAR13 + "' " 
EndIf    

If !Empty(MV_PAR14)
	cQryProc+=" AND NUQ_CLOC2N   = '" + MV_PAR14 + "' " 
EndIf     

If !Empty(MV_PAR15)
	cQryProc+=" AND NQ6_UF       = '" + MV_PAR15 + "' " 
EndIf       

If !Empty(MV_PAR16)
	cQryProc+=" AND NUQ_CTIPAC   = '" + MV_PAR16 + "' " 
EndIf       
       
If !Empty(MV_PAR17)
	cQryProc+="  AND EXISTS (SELECT NST_COD FROM " +RetSqlname('NST')+" NST " 
	cQryProc+="  WHERE NST_FILIAL = '" +xFilial("NST")+"' "
	cQryProc+="  AND NST_COD =  A1_CGRPEM "
	cQryProc+="  AND NST_COD =  '" + MV_PAR17 + "') " 
EndIf       

If mv_par12 == 1
	cqryProc+=" ORDER BY NSZ_COD"
ElseIf mv_par12 == 2
	cqryProc+=" ORDER BY NSZ_CCLIEN"
Else
	cqryProc+=" ORDER BY NSZ_PASTA"
EndIf

cQryProc := ChangeQuery(cQryProc)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryProc),"PRC",.T.,.F.)

dbSelectArea("PRC")  	   
DBGOTOP()

WHILE PRC->(!EOF())

	If nLin > 60
		nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
	EndIf     

	
	If lEnd
		@PROW()+1,001 PSAY STR0002  //"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	@ nLin,001 PSAY OemToAnsi(STR0003)    //"LOCALIZAÇÃO DO PROCESSO"
	nLin++                                 	
	nLin++ 
	@ nLin,001 PSAY STR0004+ PRC->NSZ_CCLIEN+"/"+PRC->NSZ_LCLIEN+" - "+ SUBSTR(POSICIONE("SA1",1,XFILIAL("SA1")+PRC->NSZ_CCLIEN+PRC->NSZ_LCLIEN,"A1_NOME"),1,35) //"Cliente: "
	@ nLin,061 PSAY STR0005+RTRIM(PRC->NUQ_NUMPRO) //"Número do Processo: "
	nLin++                                			
	@ nLin,001 PSAY STR0018+DTOC(STOD((PRC->NSZ_DTENTR))) //"Data de Entrada: "
	@ nLin,061 PSAY STR0019+DTOC(STOD((PRC->NUQ_DTDIST))) //"Data de Distribuição: "
	nLin++                                 
	@ nLin,001 PSAY STR0007+RTRIM(Posicione("NRB",1,xFilial("NRB")+PRC->NSZ_CAREAJ,"NRB_DESC")) //"Área: "
	//@ nLin,061 PSAY STR0008+RTRIM( Tabela( "JW", PRC->NSZ_TIPOAS)) //"Assunto: "
	nLin++
	@ nLin,001 PSAY STR0009+IF(PRC->NUQ_INSTAN = '1','1ª Instância',IF(PRC->NUQ_INSTAN = '2',"2ª Instância","Tribunal Superior")) //"Instância: "
	@ nLin,061 PSAY STR0010+SUBSTR(PRC->NQ6_DESC,1,40) //"Comarca: "
	nLin++ 
	@ nLin,001 PSAY STR0011+SUBSTR(JURA95CL2N(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC2N+NUQ_CCOMAR")),1,40) //"Foro/Tribunal: "
	@ nLin,061 PSAY STR0012+SUBSTR(JURA95CL3N(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC3N+NUQ_CLOC2N+NUQ_CCOMAR")),1,40) //"Vara/Câmara: "
	nLin++                                                
	@ nLin,001 PSAY STR0013+SUBSTR(Posicione("NS7",1,xFilial("NS7")+PRC->NSZ_CESCRI,"NS7_NOME"),1,40) //"Escritório: "
	@ nLin,061 PSAY STR0014+RTRIM(Posicione("RD0",1,xFilial("RD0")+PRC->NSZ_CPART1,"RD0_NOME")) //"Sócio: "
	nLin++  
	@ nLin,001 PSAY STR0015+RTRIM(Posicione("RD0",1,xFilial("RD0")+PRC->NSZ_CPART2,"RD0_NOME")) //"Advogado: "
	@ nLin,061 PSAY STR0016+RTRIM(Posicione("RD0",1,xFilial("RD0")+PRC->NSZ_CPART3,"RD0_NOME")) //"Estagiário: "
	nLin++ 
	@ nLin,001 PSAY "Polo Ativo: "+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"1"+"1","NT9_NOME"),1,40) //
	@ nLin,061 PSAY STR0017+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"2"+"1","NT9_NOME"),1,40) //"Polo Passivo: "
	nLin++                                                 
	@ nLin,001 PSAY STR0020+SUBSTR(PRC->NSZ_TOMBO,1,40) //"Tombo: "
	@ nLin,061 PSAY STR0021+SUBSTR(PRC->NSZ_PASTA,1,40) //"Pasta: "
	nLin++ 
	nLin++
	@ nLin,001 PSAY OemToAnsi(STR0022)   //"DETALHAMENTO DO PROCESSO"
	nLin++                                 	
	nLin++ 
	@ nLin,001 PSAY "Desdobramento: "+IIF(EMPTY(PRC->NSZ_CPRORI),"Não","Sim")
	@ nLin,061 PSAY STR0034+IIF(PRC->NSZ_VLINES='1',"Sim","Não") //"Inestimável: "
	nLin++
	@ nLin,001 PSAY STR0026+IIF(PRC->NSZ_SITUAC='1',STR0027,STR0028) //### //"Status: "###"Em andamento"###"Encerrado"
	@ nLin,061 PSAY STR0029+SUBSTR(Posicione("NQ7",1,xFilial("NQ7")+PRC->NSZ_CPROGN,"NQ7_DESC"),1,40) //"Prognóstico: "
	nLin++                                                 
	@ nLin,001 PSAY STR0030+alltrim(Transform( (PRC->NSZ_VLCAUS), "@E 999,999,999.99" )) //"Valor da Causa: R$"
	@ nLin,061 PSAY STR0031+alltrim(Transform( (PRC->NSZ_VACAUS), "@E 999,999,999.99" )) //"Vlr. da Causa Atualizado: R$"
	nLin++ 
	@ nLin,001 PSAY STR0032+alltrim(Transform( (PRC->NSZ_VLENVO), "@E 999,999,999.99" )) //"Valor Envolvido: R$"
	@ nLin,061 PSAY STR0033+alltrim(Transform( (PRC->NSZ_VAENVO), "@E 999,999,999.99" )) //"Vlr. Envolvido Atualizado: R$"
	nLin++ 
	@ nLin,001 PSAY STR0035 //"Detalhamento do Objeto:"
	nLin++ 
	cDetalh:=POSICIONE("NSZ",1,XFILIAL("NSZ")+PRC->NSZ_COD,"NSZ_DETALH")  //CAMPO MEMO
	nLines := MLCOUNT(cDetalh)
		FOR N:=1 TO NLINES
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
    	   	@ nLin,001 PSAY MemoLine(cDetalh,120, N )  
     	   	nLin++
        NEXT N   
     	nLin++ 
	If nLin > 60
		nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
	EndIf  
	@ nLin,001 PSAY OemToAnsi(STR0036)   //"DADOS COMPLEMENTARES"
	nLin++                                 	
	nLin++ 
	@ nLin,001 PSAY STR0037+SUBSTR(JURA95CNAT(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CNATUR")),1,40) //"Natureza: "
	@ nLin,061 PSAY STR0038+SUBSTR(JURA95CTPA(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CTIPAC")),1,40) //"Tipo de Ação: "
	nLin++
	@ nLin,001 PSAY STR0039+SUBSTR(Posicione("NQO",1,xFilial("NQO")+PRC->NSZ_CRITO,"NQO_DESC"),1,40) //"Rito: "
	@ nLin,061 PSAY STR0040+DTOC(STOD((PRC->NSZ_DTHIST))) //"Data Histórico: "
	nLin++  
	@ nLin,001 PSAY STR0041+alltrim(Transform( (PRC->NSZ_VLHIST), "@E 999,999,999.99" )) //"Valor Histórico: R$"
	@ nLin,061 PSAY STR0042+SUBSTR(Posicione("NQ7",1,xFilial("NQ7")+PRC->NSZ_CPRHIS,"NQ7_DESC"),1,40) //"Prognóstico Hist.: "
	nLin++  
	@ nLin,001 PSAY STR0043 //"Observação:"
	nLin++ 
	cObs:=POSICIONE("NSZ",1,XFILIAL("NSZ")+PRC->NSZ_COD,"NSZ_OBSERV") //CAMPO MEMO
	nLines := MLCOUNT(cObs)
		FOR N:=1 TO NLINES
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
             @ nLin,001 PSAY MemoLine(cObs,120, N )  
            nLin++
    	NEXT N   
     nLin++      
    @ nLin,000 PSay __PrtThinLine() 
	nLin++
	
	IF MV_PAR10 == 1 .Or. MV_PAR10 == 3
		aArea:=GetArea()
		cQryAnd:="SELECT " 
		If MV_PAR10 == 3
			cQryAnd+=" TOP 1 "
		EndIf
		cQryAnd+=" NT4_DTANDA, NT4_CATO, NT4_CFASE,NT4_COD, NT4_CAJURI"
		cQryAnd+=" FROM "+RetSqlname('NT4')+" NT4 "
		cQryAnd+=" WHERE NT4_FILIAL = '" +xFilial("NT4")+"' AND NT4.D_E_L_E_T_ = ' ' "
		cQryAnd+=" AND NT4_CAJURI = '"+NSZ_COD+"'"
		cQryAnd+=" ORDER BY NT4_DTANDA"
		If MV_PAR10 == 3
			cQryAnd+=" DESC "
		EndIf
		
		cQryAnd := ChangeQuery(cQryAnd)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryAnd),"_AND",.T.,.F.) 
		
		dbSelectArea("_AND")  	   
		DBGOTOP()
        nCount1:=0
		
		WHILE _AND->(!EOF())
		
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
		
		
	
			IF nCount1 = 0 
			@ nLin,001 PSAY OemToAnsi(STR0044)   //"ANDAMENTOS"
			nLin++      
			@ nLin,000 PSay __PrtThinLine() 
			ENDIF
			nCount1++
			nLin++ 
			@ nLin,001 PSAY STR0045+RTRIM(_AND->NT4_COD) //"Código: "
			@ NLin,061 PSAY STR0046+DTOC(STOD((_AND->NT4_DTANDA))) //"Data: "
			nLin++                                			
			@ nLin,001 PSAY STR0047+RTRIM(Posicione("NRO",1,xFilial("NRO")+_AND->NT4_CATO,"NRO_DESC")) //"Ato Processual: "
			@ nLin,061 PSAY STR0048+RTRIM( Posicione("NQG",1,xFilial("NQG")+_AND->NT4_CFASE,"NQG_DESC")) //"Fase Processual: "
			nLin++                                			
			@ nLin,001 PSAY STR0049 //"Descrição:"
			nLin++ 
			cDescAnd:=POSICIONE("NT4",1,XFILIAL("NT4")+_AND->NT4_COD,"NT4_DESC") //CAMPO MEMO
			nLines := MLCOUNT(cDescAnd)
			FOR N:=1 TO NLINES
				If nLin > 60
					nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
				EndIf     
             	@ nLin,001 PSAY MemoLine(cDescAnd,120, N )  
            	nLin++
    		NEXT N   
     		nLin++      
		    @ nLin,000 PSay __PrtThinLine() 
			_AND->(dbSkip())
		EndDo				
	    DBSelectArea("_AND")
	    DBCloseArea()
	    RestArea(aArea)
	    
	    
	ENDIF
	
	
	IF MV_PAR11 = 1	
		aArea:=GetArea()
		cQryFlw:="SELECT NTA_DTFLWP, NTA_HORA, NTE_CPART, NTA_CAJURI, NTA_COD, NQN_COD, NQN_TIPO, NTE_CFLWP, NTA_CTIPO"
		cQryFlw+=" FROM "+RetSqlname('NTA')+" NTA, "+RetSqlname('NTE')+" NTE, "+RetSqlname('NQN')+" NQN""
		cQryFlw+=" WHERE NTA_FILIAL = '" +xFilial("NTA")+"' AND NTA.D_E_L_E_T_ = ' ' "
		cQryFlw+=" AND NTE_FILIAL = '" +xFilial("NTE")+"' AND NTE.D_E_L_E_T_ = ' ' "
		cQryFlw+=" AND NQN_FILIAL = '" +xFilial("NQN")+"' AND NQN.D_E_L_E_T_ = ' ' "
		cQryFlw+=" AND NTA_CAJURI = '"+NSZ_COD+"'"
		cQryFlw+=" AND NTA_COD = NTE_CFLWP"
		cQryFlw+=" AND NTA_CRESUL = NQN_COD"
		cQryFlw+=" AND NQN_TIPO = '1'"
		cQryFlw+=" ORDER BY NTA_COD"

		cQryFlw := ChangeQuery(cQryFlw)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryFlw),"FLW",.T.,.T.)
				
		dbSelectArea("FLW")  	   
		DBGOTOP()
        nCount2:=0
		
		WHILE FLW->(!EOF())
		
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
		
	
	
			IF nCount2 = 0   
			nLin++ 
			 @ nLin,001 PSAY OemToAnsi(STR0050)   //"FOLLOW-UPS PENDENTES"
			 nLin++      
			 @ nLin,000 PSay __PrtThinLine() 
			ENDIF
			nCount2++
			nLin++ 
			@ nLin,001 PSAY STR0045+RTRIM(FLW->NTA_COD) //"Código: "
			@ NLin,061 PSAY STR0046+DTOC(STOD((FLW->NTA_DTFLWP))) //"Data: "
			@ NLin,080 PSAY STR0051+FLW->NTA_HORA //"Hora: "
			nLin++                                			
			@ nLin,001 PSAY STR0052+RTRIM(Posicione("NQS",1,xFilial("NQS")+FLW->NTA_CTIPO,"NQS_DESC")) //"Tipo: "
			@ nLin,061 PSAY STR0053+RTRIM(Posicione("RD0",1,xFilial("RD0")+FLW->NTE_CPART,"RD0_NOME")) //"Responsável: "
			nLin++                                			
			@ nLin,001 PSAY STR0049 //"Descrição:"
			nLin++ 
			cDescAnd:=POSICIONE("NTA",1,XFILIAL("NTA")+FLW->NTA_COD,"NTA_DESC") //CAMPO MEMO
			nLines := MLCOUNT(cDescAnd)
			FOR N:=1 TO NLINES
				If nLin > 60
					nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
				EndIf     
             	@ nLin,001 PSAY MemoLine(cDescAnd,120, N )  
            	nLin++
    		NEXT N   
     		nLin++      
		    @ nLin,000 PSay __PrtThinLine() 
			
			FLW->(dbSkip())
		EndDo				
	    DBSelectArea("FLW")
	    DBCloseArea()
	    RestArea(aArea)
	    
	ENDIF
	nLin:=80
	
	PRC->(dbSkip())
EndDo	

DBSelectArea("PRC")
DBCloseArea()

Return




#INCLUDE "Jurr099.ch"

#include "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Jurr099  ³ Autor ³ Sandro C. Ferreira  ³ Data ³28.06.2011	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão do extrato da Garantia.                          	³±±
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
Function Jurr099()                                             

Local cTitulo  := STR0001 //"Extrato Despesas"
Local cNomeProg:= "JURR099"
Local cPerg    := "JUR099"
Local Tamanho  := "G"
Local nTamanho := 132
Local aPerg    := {}

Private cTabParam,lImprInd,lImprFld,lImprTab,wnRel 

/*IF __cUserID <> "000000"
	Dbselectarea("NZY")
	DbSetOrder(2)
	If !DbSeek(xFilial("NZY")+__cUserID)
		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
		Return
	Endif	
Endif*/


Aadd(aPerg,{cPerg,"01",STR0017 ,STR0017,STR0017,"mv_ch01","C",6,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{cPerg,"02",STR0018 ,STR0018,STR0018,"mv_ch02","C",2,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"03",STR0019 ,STR0019,STR0019,"mv_ch03","C",6,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
Aadd(aPerg,{cPerg,"04",STR0020 ,STR0020,STR0020,"mv_ch04","C",2,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"05",STR0021 ,STR0021,STR0021,"mv_ch05","C",10,0,0,"G"," ","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})
Aadd(aPerg,{cPerg,"06",STR0022 ,STR0022,STR0022,"mv_ch06","C",10,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})                   
Aadd(aPerg,{cPerg,"07",STR0023 ,STR0023,STR0023,"mv_ch07","C",3,0,0,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","NSR"})
Aadd(aPerg,{cPerg,"08",STR0024 ,STR0024,STR0024,"mv_ch08","C",3,0,0,"G"," ","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","NSR"})
Aadd(aPerg,{cPerg,"09",STR0025, STR0025,STR0025,"mv_ch09","D",8,0,0,"G"," ","mv_par09","","","","01/01/10","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPerg,{cPerg,"10",STR0026, STR0026,STR0026,"mv_ch10","D",8,0,0,"G"," ","mv_par10","","","","01/01/20","","","","","","","","","","","","","","","","","","","","",""})                    

DBSelectArea('SX1')
DBSetOrder(1)

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

SetPrint("jurr099",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| ImprProc(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

DbCloseArea()

EndPrint()

Return


Static Function ImprProc(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)
Local   cSld  := 0
Private nLin  := 80
cQry:="SELECT DISTINCT NSZ_COD, NSZ_CCLIEN, NSZ_LCLIEN, NSZ_NUMCAS, NSZ_PASTA,NT3_CAJURI, NT3_NUMPRO"
cQry+=" FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NT3')+" NT3"
cQry+= " WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' "
cQry+= " AND NT3_FILIAL = '" +xFilial("NT3")+"' "
cQry+= " AND NSZ.D_E_L_E_T_ = ' ' "
cQry+= " AND NT3.D_E_L_E_T_ = ' ' "
cQry+=" AND NSZ_COD = NT3_CAJURI"
cQry+=" AND NSZ_CCLIEN  >= '" + MV_PAR01 + "' "
cQry+=" AND NSZ_LCLIEN  >= '" + MV_PAR02 + "' "
cQry+=" AND NSZ_CCLIEN  <= '" + MV_PAR03 + "' "
cQry+=" AND NSZ_LCLIEN  <= '" + MV_PAR04 + "' "
cQry+=" AND NT3_CAJURI  >= '" + MV_PAR05 + "' "
cQry+=" AND NT3_CAJURI  <= '" + MV_PAR06 + "' "
cQry+=" AND NT3_DATA    >= '" + DTOS(MV_PAR09) + "' "
cQry+=" AND NT3_DATA    <= '" + DTOS(MV_PAR10) + "' " 
//If __CUSERID <> "000000"
  //	cQry+=" AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID) + ") "				
//Endif
cQry+=" ORDER BY NSZ_CCLIEN, NSZ_LCLIEN, NSZ_COD"

cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"PRC",.T.,.F.)

dbSelectArea("PRC")  	   
DBGOTOP()
WHILE PRC->(!EOF())
	If nLin > 60
		nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
	EndIf  
	If lEnd
		@PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
		Exit
	Endif

	@ nLin,001 PSAY STR0003+RTRIM(PRC->NT3_NUMPRO) //"Número do Processo: "
	@ nLin,061 PSAY STR0011+RTRIM(PRC->NSZ_PASTA) //"Pasta: "
	nLin++                                			
	@ nLin,001 PSAY STR0005+ PRC->NSZ_CCLIEN+"/"+PRC->NSZ_LCLIEN+" - "+SUBSTR(Posicione("SA1",1,xFilial("SA1")+PRC->NSZ_CCLIEN+PRC->NSZ_LCLIEN,"A1_NOME"),1,35)                               //"Cliente: " //"Cliente: "
	@ nLin,061 PSAY STR0006+RTRIM(PRC->NSZ_NUMCAS) //"Caso: "
	nLin++                                			
	@ nLin,001 PSAY STR0007+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"1"+"1","NT9_NOME"),1,40) //"Polo Ativo: "
	@ nLin,061 PSAY STR0008+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+PRC->NSZ_COD+"2"+"1","NT9_NOME"),1,40) //"Polo Passivo: "
	nLin++                                                 
	@ nLin,001 PSAY STR0009+SUBSTR(JURA95CL2N(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC2N+NUQ_CCOMAR")),1,40) //"Foro/Tribunal: "
	@ nLin,061 PSAY STR0010+SUBSTR(JURA95CL3N(POSICIONE("NUQ",2,XFILIAL("NUQ")+PRC->NSZ_COD+"1","NUQ_CLOC3N+NUQ_CLOC2N+NUQ_CCOMAR")),1,40) //"Vara/Câmara: "
	nLin++                                                
	nLin++ 
	@ nLin,000 PSay __PrtThinLine() 
	nLin++ 
	@ nLin,001 PSAY STR0012 //"Data"
	@ nLin,014 PSAY STR0013 //"Cód. Garantia"
	@ nLin,033 PSAY STR0014 //"Tp. Garantia "
	@ nLin,089 PSAY STR0015 //"Valor"
	nLin++ 
	@ nLin,000 PSay __PrtThinLine() 

	
	cQry1:="SELECT NT3_CAJURI, NT3_COD, NT3_CTPDES, NT3_DATA, NT3_VALOR"
	cQry1+=" FROM "+RetSqlname('NT3')+" NT3"
	cQry1+= " WHERE NT3_FILIAL = '" +xFilial("NT3")+"' "
	cQry1+= " AND NT3.D_E_L_E_T_ = ' ' "
	cQry1+=" AND NT3_CAJURI =  '" + NSZ_COD + "' "
	cQry1+=" AND NT3_CTPDES  >= '" + MV_PAR07 + "' "
	cQry1+=" AND NT3_CTPDES  <= '" + MV_PAR08 + "' "
	cQry1+=" AND NT3_DATA    >= '" + DTOS(MV_PAR09) + "' "
	cQry1+=" AND NT3_DATA    <= '" + DTOS(MV_PAR10) + "' " 
	cQry1+=" ORDER BY NT3_DATA, NT3_COD"

	cQry1 := ChangeQuery(cQry1)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry1),"DSP",.T.,.F.)
    
    cDt:=""	
	dbSelectArea("DSP")  	   
	DBGOTOP()
	WHILE DSP->(!EOF())
		nLin++ 
		@ nLin,001 PSAY DTOC(STOD(DSP->NT3_DATA))
		@ nLin,014 PSAY RTRIM(DSP->NT3_COD)
		@ nLin,033 PSAY SUBSTR(Posicione("NSR",1,xFilial("NSR")+DSP->NT3_CTPDES,"NSR_DESC"),1,50)
		@ nLin,089 PSAY "R$ "+alltrim(Transform( (DSP->NT3_VALOR), "@E 99,999,999,999,999.99" ))
		nLin++                                			
		@ nLin,000 PSay __PrtThinLine() 
	
		cDt:=DSP->NT3_DATA
		cSld += DSP->NT3_VALOR
		DSP->(dbSkip())
	EndDo	
	IF !Empty(cDt) .And. cDt <> DSP->NT3_DATA
		nLin++ 
		@ nLin,089 PSAY STR0016 //"TOTAL"
		@ nLin,095 PSAY "R$ "+alltrim(Transform( (cSld), "@E 99,999,999,999,999.99" ))
		nLin++                                			
		@ nLin,000 PSay __PrtThinLine() 
	ENDIF 
	cSld := 0
	DBCLOSEAREA("DSP")
	nLin:=80
	PRC->(dbSkip())
EndDo

Return

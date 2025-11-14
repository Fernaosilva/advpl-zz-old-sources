#INCLUDE "Jurr098.ch"
#include "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Jurr098  ³ Autor ³ Sandro C. Ferreira  ³ Data ³27.06.2011	³±±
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
Function Jurr098()                                             

Local cTitulo  := STR0001 //"Extrato Garantia"
Local cNomeProg:= "JURR098"
Local cPerg    := "JUR098"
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

Aadd(aPerg,{cPerg,"01","Processo De:" ,"","","mv_ch01","C",10,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})
Aadd(aPerg,{cPerg,"02","Processo Até:" ,"","","mv_ch02","C",10,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SZ2"})
Aadd(aPerg,{cPerg,"03","Tp. Garantia De:" ,"","","mv_ch03","C",3,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","NQW"})
Aadd(aPerg,{cPerg,"04","Tp. Garantia Até:","","","mv_ch04","C",3,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","NQW"})                   
Aadd(aPerg,{cPerg,"05","Imprimir:","","","mv_ch05","N",1,0,1,"C"," ","mv_par05","Garantias","","","","","Alvarás","","","","","Ambos","","","","","","","","","","","","","",""})

DBSelectArea('SX1')
DBSetOrder(1)

CreateSX1(aPerg)	
Pergunte(cPerg,.F.)

SetPrint("jurr098",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

rptStatus({|lEnd| ImprProc(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

DbCloseArea()

EndPrint()

Return


Static Function ImprProc(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)
//Local N:=0
Local nVlr    := 0
Local cNProc  :=""
Private nLin  := 80
cQry:="SELECT NSZ_PASTA,NT2_DATA, NT2_COD, NT2_MOVFIN, NT2_NUMPRO,"
cQry+=" NT2_VALOR, NT2_VLRATU,NT2_CAJURI, NSZ_CCLIEN, NSZ_LCLIEN"
cQry+=" FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NT2')+" NT2"
cQry+= " WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' "
cQry+= " AND NT2_FILIAL = '" +xFilial("NT2")+"' "
cQry+= " AND NSZ.D_E_L_E_T_ = ' ' "
cQry+= " AND NT2.D_E_L_E_T_ = ' ' "
cQry+=" AND NSZ_COD = NT2_CAJURI"
cQry+=" AND NT2_CAJURI  >= '" + MV_PAR01 + "' "
cQry+=" AND NT2_CAJURI  <= '" + MV_PAR02 + "' "
cQry+=" AND NT2_CTPGAR  >= '" + MV_PAR03 + "' "
cQry+=" AND NT2_CTPGAR  <= '" + MV_PAR04 + "' "
IF MV_PAR05 <> 3
	cQry+="AND NT2_MOVFIN = '" + CValToChar(MV_PAR05)+"'"
ENDIF  
//If __CUSERID <> "000000"
//cQry+=" AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID)+")"
//Endif
cQry+=" ORDER BY NT2_DATA"


cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"GAR",.T.,.F.)

	dbSelectArea("GAR")  	   
	DBGOTOP()
	cNProc:=""
	cDt:=""
	WHILE !EOF()

		If lEnd
			@PROW()+1,001 PSAY STR0002 //"CANCELADO PELO OPERADOR"
			Exit
		Endif
    
    	IF cNProc <> NT2_CAJURI
    	    If Len(cNProc) > 0
 	    	    @nLin,083 PSAY "SALDO: R$ "+alltrim(Transform( ( nVlr), "@E 999,999,999.99" ))
 	    	    nLin++     
 	    	    @ nLin,000 PSay __PrtThinLine() 
				nLin++
    	    Endif
    	    
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf  
			nVlr:=0   
			@ nLin,001 PSAY STR0003+SUBSTR(GAR->NT2_NUMPRO,1,30) 			                                        //"Número do Processo: "
			@ nLin,061 PSAY STR0011+SUBSTR(GAR->NSZ_PASTA,1,40) //"Pasta: " 
			nLin++                                			
		  	@ nLin,001 PSAY STR0005+ GAR->NSZ_CCLIEN+"/"+GAR->NSZ_LCLIEN+" - "+SUBSTR(Posicione("SA1",1,xFilial("SA1")+GAR->NSZ_CCLIEN+GAR->NSZ_LCLIEN,"A1_NOME"),1,35)                               //"Cliente: "
			@ nLin,061 PSAY STR0006+POSICIONE("NSZ",1,XFILIAL("NSZ")+GAR->NT2_CAJURI,"NSZ_NUMCAS") //"Caso: "
			nLin++                                			
			@ nLin,001 PSAY STR0007+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+GAR->NT2_CAJURI+"1"+"1","NT9_NOME"),1,40) //"Polo Ativo: "
			@ nLin,061 PSAY STR0008+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+GAR->NT2_CAJURI+"2"+"1","NT9_NOME"),1,40) //"Polo Passivo: "
			nLin++                                                 
			@ nLin,001 PSAY STR0009+SUBSTR(POSICIONE("NUQ",2,XFILIAL("NUQ")+GAR->NT2_CAJURI+"1","NUQ_CLOC2N"),1,40) //"Foro/Tribunal: "
			@ nLin,061 PSAY STR0010+SUBSTR(JURA95CL3N(POSICIONE("NUQ",2,XFILIAL("NUQ")+GAR->NT2_CAJURI+"1","NUQ_CLOC3N+NUQ_CLOC2N+NUQ_CCOMAR")),1,40) //"Vara/Câmara: "
			nLin++ 
			nLin++ 
			
			@ nLin,000 PSay __PrtThinLine() 
			nLin++
			@ nLin,001 PSAY STR0012  //"Código"
			@ nLin,018 PSAY STR0013  //"Data Inicial"
			@ nLin,038 PSAY "Data Final" //"Data Final	"
			@ nLin,056 PSAY "Tipo de Movimento"
			@ nLin,080 PSAY STR0016 //"Valor"
			@ nLin,101 PSAY STR0017 //"Valor Atualizado"
			nLin++  			
			@ nLin,000 PSay __PrtThinLine()  
			nLin++
		ENDIF
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
			@ nLin,001 PSAY RTRIM(GAR->NT2_COD)
   			@ nLin,018 PSAY DTOC(STOD((GAR->NT2_DATA)))
   			@ nLin,038 PSAY (DDATABASE())
   			@ nLin,065 PSAY IF(GAR->NT2_MOVFIN = '1','Garantia','Alvará') 
   			@ nLin,088 PSAY "R$"+alltrim(Transform( (GAR->NT2_VALOR), "@E 999,999,999.99" ))
  			@ nLin,110 PSAY "R$"+alltrim(Transform( (GAR->NT2_VLRATU), "@E 999,999,999.99" ))
  			nLin++  
   			@ nLin,000 PSay __PrtThinLine()
			If GAR->NT2_MOVFIN == '1'
				nVlr:=nVlr+GAR->NT2_VALOR
			Else 
				nVlr:=nVlr-GAR->NT2_VALOR
			Endif	
	nLin++                       
	cNProc:=GAR->NT2_CAJURI
		
	dbSkip()
	EndDo	
If Len(cNProc) > 0
	@nLin,083 PSAY "SALDO: R$ "+alltrim(Transform( ( nVlr), "@E 999,999,999.99" ))
 	nLin++     
 	@ nLin,000 PSay __PrtThinLine() 
	nLin++
Endif

Return




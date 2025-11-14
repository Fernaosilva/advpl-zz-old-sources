#INCLUDE "JURR106.ch"

#include "protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ Jurr106  ³ Autor ³ Sandro C. Ferreira  ³ Data ³21.06.2011	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressão da Pauta de Compromissos.                          	³±±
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
Function Jurr106()                                             

Local cTitulo  := STR0001 //"Pauta de Compromissos"
Local cNomeProg:= "JURR106"
Local cPerg    := "JUR106"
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


Aadd(aPerg,{cPerg,"01",STR0022 ,STR0022,STR0022,"mv_ch01","C",5,0,0,"G"," ","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","NS7"})
Aadd(aPerg,{cPerg,"02",STR0023 ,STR0023,STR0023,"mv_ch02","C",5,0,0,"G"," ","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","NS7"})
Aadd(aPerg,{cPerg,"03",STR0024 ,STR0024,STR0024,"mv_ch03","C",6,0,0,"G"," ","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})
Aadd(aPerg,{cPerg,"04",STR0025 ,STR0025,STR0025,"mv_ch04","C",6,0,0,"G"," ","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","RD0"})
Aadd(aPerg,{cPerg,"05",STR0026 ,STR0026,STR0026,"mv_ch05","N",1,0,1,"C"," ","mv_par05","Pendente","","","","","Concluido","","","","","Cancelado","","","","","Todos","","","","","","","","",""})
Aadd(aPerg,{cPerg,"06",STR0027 ,STR0027,STR0027,"mv_ch06","D",8,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","",""})                                      
Aadd(aPerg,{cPerg,"07",STR0028 ,STR0028,STR0028,"mv_ch07","D",8,0,0,"G"," ","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","",""})                                                                            
Aadd(aPerg,{cPerg,"08",STR0029 ,STR0029,STR0029,"mv_ch08","C",5,0,0,"G"," ","mv_par08","","","     ","","","","","","","","","","","","","","","","","","","","","","NQS"})

DBSelectArea('SX1')
DBSetOrder(1)

CreateSX1(aPerg)

Pergunte(cPerg,.F.)

SetPrint("Jurr106",cTitulo,cPerg,nTamanho,.F.,.T.)

SetDefault()

RptStatus({|lEnd| ImprProc(@lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)},cTitulo)

DbCloseArea()

EndPrint()

Return


Static Function ImprProc(lEnd,cTitulo,wnRel,Tamanho,cNomeProg,nTamanho)
Local N:=0
Local cData
Private nLin  := 80

cQry:="SELECT NTA_DTFLWP,NTA_HORA,NTA_CTIPO,NTA_CPREPO,NTA_CAJURI,NTA_CADVCR,NUQ_NUMPRO,NUQ_INSTAN,NSZ_NUMCAS,NSZ_COD,NSZ_PASTA,NSZ_CESCRI,"
cQry+="NTE_CPART,NQN_TIPO,NTA_COD"
cQry+=" FROM "+RetSqlname('NSZ')+" NSZ, "+RetSqlname('NUQ')+" NUQ, "+RetSqlname('NTA')+" NTA, "+RetSqlname('NQN')+" NQN, "+RetSqlname('NTE')+" NTE"
cQry+= " WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' "
cQry+= " AND NUQ_FILIAL = '" +xFilial("NUQ")+"' "
cQry+= " AND NTA_FILIAL = '" +xFilial("NTA")+"' "
cQry+= " AND NQN_FILIAL = '" +xFilial("NQN")+"' "
cQry+= " AND NTE_FILIAL = '" +xFilial("NTE")+"' "
cQry+= " AND NSZ.D_E_L_E_T_ = ' ' "
cQry+= " AND NUQ.D_E_L_E_T_ = ' ' "
cQry+= " AND NTA.D_E_L_E_T_ = ' ' "
cQry+= " AND NTE.D_E_L_E_T_ = ' ' "
cQry+= " AND NQN.D_E_L_E_T_ = ' ' "
cQry+=" AND NTA_COD = NTE_CFLWP"
cQry+=" AND NTA_CRESUL = NQN_COD"
cQry+=" AND NTA_CAJURI = NSZ_COD"
cQry+=" AND NSZ_COD = NUQ_CAJURI"
cQry+=" AND NUQ_INSATU = '1'" 
cQry+=" AND NSZ_CESCRI  >= '" + MV_PAR01 + "' "
cQry+=" AND NSZ_CESCRI  <= '" + MV_PAR02 + "' "
cQry+=" AND NTE_CPART  >= '" + MV_PAR03 + "' "
cQry+=" AND NTE_CPART  <= '" + MV_PAR04 + "' "  
cQry+=" AND NTA_DTFLWP  >= '" + DTOS(MV_PAR06) + "' "
cQry+=" AND NTA_DTFLWP  <= '" + DTOS(MV_PAR07) + "' "
If !Empty(MV_PAR08)
	cQry+=" AND NTA_CTIPO   = '" +  MV_PAR08 + "' "
EndIf  

//If __CUSERID <> "000000"
//	cQry+=" AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID) + ") "				
//Endif

IF MV_PAR05 <> 4
	cQry+="AND NQN_TIPO = '"+CVALTOCHAR(MV_PAR05) + "' "
ENDIF	
cQry+=" ORDER BY NTA_DTFLWP, NTA_HORA, NTE_CPART"

cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"QRY",.T.,.F.)

dbSelectArea("QRY")  	   
DBGOTOP()

WHILE !EOF()

	If nLin > 60
		nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
	EndIf     
	
	If lEnd
		@PROW()+1,001 PSAY STR0002 // //"CANCELADO PELO OPERADOR"
		Exit
	Endif
	
	IF cData <> DTOC(STOD(( QRY->NTA_DTFLWP)))
		cData:=DTOC(STOD(( QRY->NTA_DTFLWP)))                         	
		@ nLin,001 PSAY STR0003+cData // //"Data: "
		nLin++ 
		@ nLin,000 PSay __PrtThinLine() 
		nLin++
	ENDIF
	@ nLin,001 PSAY STR0004+QRY->NTA_HORA // //"Hora: "
	nLin++ 
	@ nLin,001 PSAY STR0005+RTRIM(Posicione("RD0",1,xFilial("RD0")+QRY->NTE_CPART,"RD0_NOME")) // //"Responsável: "
	@ nLin,061 PSAY STR0006+RTRIM(QRY->NUQ_NUMPRO) // //"Num. Processo: "
	nLin++ 
	@ nLin,001 PSAY STR0007+RTRIM(Posicione("NQS",1,xFilial("NQS")+QRY->NTA_CTIPO,"NQS_DESC")) // //"Tipo: "
	@ nLin,061 PSAY STR0008+SUBSTR(QRY->NSZ_PASTA,1,50) // //"Pasta: "
	nLin++ 
	IF NQN_TIPO = "1"
		cStatus:=STR0010 //"Pendente"
	ELSEIF NQN_TIPO = "2"
		cStatus:=STR0011 //"Concluído"
	ELSE
		cStatus:=STR0012		 //"Cancelado"
	ENDIF	
	@ nLin,001 PSAY STR0013+cStatus //"Status: "
	@ nLin,061 PSAY STR0014+IIF(QRY->NUQ_INSTAN = '1','1ª Instância',IF(QRY->NUQ_INSTAN = '2','2ª Instância','Tribunal Superior')) //"Instância: "
	nLin++ 
	@ nLin,001 PSAY STR0015+RTRIM(JURA95CL2N(POSICIONE("NUQ",2,XFILIAL("NUQ")+QRY->NSZ_COD+"1","NUQ_CLOC2N"))) //"Foro: "
	@ nLin,061 PSAY STR0016+SUBSTR(Posicione("NS7",1,xFilial("NS7")+QRY->NSZ_CESCRI,"NS7_NOME"),1,40) //"Escritório: "
   	nLin++ 
    @ nLin,001 PSAY STR0017+SUBSTR(Posicione("NQM",1,xFilial("NQM")+QRY->NTA_CPREPO,"NQM_DESC"),1,40) //"Preposto: "
	@ nLin,061 PSAY STR0018+RTRIM(POSICIONE("SU5",1,XFILIAL("SU5")+QRY->NTA_CADVCR,"U5_CONTAT")) //"Adv. Credenciado: "
	nLin++ 
	@ nLin,001 PSAY STR0019+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+QRY->NTA_CAJURI+"1"+"1","NT9_NOME"),1,40) //"Polo Ativo: "
	@ nLin,061 PSAY STR0020+SUBSTR(POSICIONE("NT9",3,XFILIAL("NT9")+QRY->NTA_CAJURI+"2"+"1","NT9_NOME"),1,40) //"Polo Passivo: "
		nLin++ 
	@ nLin,001 PSAY STR0021//"Descrição:"
	nLin++
	cDetalh:=POSICIONE("NTA",2,XFILIAL("NTA")+QRY->NUQ_NUMPRO+QRY->NTA_COD,"NTA_DESC")//CAMPO MEMO
	nLines := MLCOUNT(cDetalh)
		FOR N:=1 TO NLINES
			If nLin > 60
				nLin := Cabec(cTitulo,"","",cNomeProg,nTamanho)+1
			EndIf     
    	   	@ nLin,001 PSAY MemoLine(cDetalh,120, N )  
     	   	nLin++
        NEXT N   
    nLin++ 
	@ nLin,000 PSay __PrtThinLine() 
	nLin++
	
	QRY->(dbSkip())
EndDo	

Return




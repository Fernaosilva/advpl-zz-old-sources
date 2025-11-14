#include "protheus.ch"

USER FUNCTION PE01NFESEFAZ()

Local aProd   := PARAMIXB[1]
Local cMensCli:= PARAMIXB[2]
Local cMensFis:= PARAMIXB[3]
Local aDest   := PARAMIXB[4]
Local aNota   := PARAMIXB[5]
Local aInfoItem:=PARAMIXB[6]
Local aRetorno:= {}
Local aPedCli	:= {}
Local cPedCli	:= ""

//PONTO DE ENTRADA PARA TRATAR A DESCRICAO ESPECIFICA DO PRODUTO NA IMPRESSAO DA DANFE

if aNota[4] == '1'
	for i:=1 to len(aProd)
		DBSELECTAREA("SB1")
		DBSETORDER(1)
 		IF DBSEEK(XFILIAL("SB1")+aProd[i][2])
  		aProd[x][4] :=  alltrim(SB1->B1_ESPECIF)
 		endif	
	next    
ELSE
	for i:=1 to len(aProd)
		DBSELECTAREA("SB1")
		DBSETORDER(1)
 		IF DBSEEK(XFILIAL("SB1")+aProd[i][2])
  		aProd[x][4] :=  alltrim(SB1->B1_ESPECIF)
 		endif	
	next    
endif

aadd(aRetorno,aProd)
aadd(aRetorno,cMensCli)
aadd(aRetorno,cMensFis)
aadd(aRetorno,aDest)
aadd(aRetorno,aNota)
aadd(aRetorno,aInfoItem)
Return aRetorno

#Include "Protheus.ch"
#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTD9
Altera campo da TBP.	 

@author Guilherme Freudenburg
@since 22/01/2014
@return .T.
/*/
//---------------------------------------------------------------------
User Function UPDMDTD9()
 
	Local cModulo := "MDT"
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDTD9FIM() }

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish)

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni
Funcao que carrega variaveis para alteracao do dicionario.

@author Guilherme Freudenburg
@since 22/01/2014
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fUpdIni()

Local nTamTbp:=15

	aSX2 := {}
	aSX3 := {}
	aSx3Alter := {}

	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX2 º
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼	
	aAdd(aSX2,{"TBP"})
					
	//ÉÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»
	//ºPREPARANDO SX3 º 
	//ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼
	
aAdd(aSx3Alter,{"TBP","TBP_CODFUN","X3_TAMANHO" ,nTamTbp})				
    
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTD9FIM
Função executada após utilização do dicionario.		 

@author Guilherme Freudenburg
@since 22/01/2014
@return .T.
/*/
//---------------------------------------------------------------------
Static Function fMDTD9FIM()
	
DbselectArea("TBP")
dbGoTop()

While !Eof()
	If TBP->TBP_TIPPAR == "1"

		DbselectArea("QAA")
		DbsetOrder(1)
		Dbseek(xFilial("QAA")+TBP->TBP_CODPAR)
		RecLock("TBP",.F.)
		TBP->TBP_CODFUN:=QAA->QAA_CODFUN
		TPB->(MsUnLock())
	Endif
	DbselectArea("TBP")
	dbSkip()  
End 

Return










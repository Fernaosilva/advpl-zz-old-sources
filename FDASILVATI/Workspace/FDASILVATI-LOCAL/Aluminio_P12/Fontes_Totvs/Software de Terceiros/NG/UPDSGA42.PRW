#INCLUDE "Protheus.ch"

#DEFINE _nVERSAO 1 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA42
Update tem a finalidade de corrigir os relacionam entos(SX9) errôneos do UPDSGA31.  

@author  Gabriel Augusto Werlich
@since   06/05/2014
@version P11
@return  
/*/
//---------------------------------------------------------------------
User Function UPDSGA42()

	Local cModulo := "SGA"
	Local bPrepar := {|| UPDSGA42INI() }
	Local nVersao := _nVERSAO
	Local bFinish := {|| UPDSGA42FIM() }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA42INI
Função que carrega variaveis para inclusão de dados no dicionario. 

@author  Gabriel Augusto Werlich
@since   06/05/2014
@version P11
@return  
/*/
//---------------------------------------------------------------------
Static Function UPDSGA42INI()

aSX9 := {}
	
aADD(aSX9, {"TF0" ,"  " ,"TB7" , "TF0_TIPO+TF0_CODTIP"	,"TB7_TIPO+TB7_CODTIP"	 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"QAA" ,"  " ,"TFB" , "QAA_MAT" 				,"TFB_MAT" 				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"QAA" ,"  " ,"TF6" , "QAA_MAT"				,"TF6_MAT"				 	 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SB1" ,"  " ,"TF5" , "B1_COD"					,"TF5_CODRES"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SC2" ,"  " ,"TF5" , "C2_NUM"					,"TF5_ORDPRO"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TF9" ,"  " ,"TF5" , "TF9_CODPNT"				,"TF5_CODPNT"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TF5" ,"  " ,"TF5" , "TF5_CODPNT"				,"TF7_CODIGO"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SC2" ,"  " ,"TF9" , "C2_NUM"					,"TF9_ORDPRO"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"QAA" ,"  " ,"TF0" , "QAA_MAT"				,"TF0_RESPEX"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SA2" ,"  " ,"TF0" , "A2_COD"					,"TF0_FORREC"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SM4" ,"  " ,"TF0" , "M4_CODIGO"				,"TF0_MENPAD"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SF4" ,"  " ,"TF0" , "F4_CODIGO"				,"TF0_TES"					 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SE4" ,"  " ,"TF0" , "E4_CODIGO"				,"TF0_CONPAG"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"SA4" ,"  " ,"TF0" , "A4_COD"					,"TF0_CDTRAN"				 ,"S","1","N"," ","S","S"})
aADD(aSX9, {"TA0" ,"  " ,"TF0" , "TA0_CODLEG"				,"TF0_LICGER"				 ,"S","1","N"," ","S","S"})

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA42FIM
Define as mudancas a serem realizadas após o termino das atualizações
de dicionario.
A função irá deletar os relacionamentos que estiverem com o campo X9_EXPDOM vazio. 

@author  Gabriel Augusto Werlich
@since   06/05/2014
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function UPDSGA42FIM()
	
	//Relacionamentos errados no X9_EXPDOM criados pelo UPDSGA31 
	Local aParam := {"SGA", "SA2", "TEL", "TB6", "TF8", "TFD", "TFE", "TA0", "TB7", "SA4", "SB1", "SC2", "SE4", "SF4", "SM4", "TF7", "QAA" }	
	Local n
	
	dbSelectArea("SX9")
	dbSetOrder(1)
	For n := 1 To Len( aParam )
		If dbSeek(aParam[n])
			While !Eof() .And. SX9->X9_DOM == aParam[n]
				If Empty( StrTran(AllTrim(SX9->X9_EXPDOM), CHR(9), Space(1)))
			   		RecLock("SX9",.F.)
					dbDelete()
					SX9->(MsUnLock())
				EndIf
				dbSkip()
			End
		EndIf
	Next n

Return .T.
#INCLUDE "Protheus.ch"

#DEFINE _nVERSAO 1 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA50
Update tem a finalidade de corrigir os relacionam entos(SX9) errôneos do UPDSGA31.  

@author  Jackson Machado
@since   07/07/2016
@version P11
@return  
/*/
//---------------------------------------------------------------------
User Function UPDSGA50()

	Local cModulo := "SGA"
	Local bPrepar := { | | fInicio() }
	Local nVersao := _nVERSAO
	Local bFinish := { | | fFinal() }
	
	NGCriaUpd( cModulo, bPrepar, nVersao, bFinish )

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Função que carrega variaveis para inclusão de dados no dicionario. 

@author  Jackson Machado
@since   07/07/2016
@version P11
@return  
/*/
//---------------------------------------------------------------------
Static Function fInicio()

	aSX9 := {}
	
	If AliasInDic( "TF0" )
		aADD( aSX9 , { "DA4" , "  " , "TF0" , "DA4_COD" ,"TF0_CODMOT" , "S" , "1" , "N" , " " , "S" , "S" } )
	EndIf

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fFinal
Define as mudancas a serem realizadas após o termino das atualizações
de dicionario.
A função irá deletar os relacionamentos que estiverem com o campo X9_EXPDOM vazio. 

@author  Jackson Machado
@since   07/07/2016
@version P11
@return  .T.
/*/
//---------------------------------------------------------------------
Static Function fFinal()
	
	//Relacionamentos errados no X9_EXPDOM criados pelo UPDSGA31 
	Local aParam := { "DA4" }	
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
#INCLUDE "Protheus.ch"
#INCLUDE "UPDMDTCH.ch"

#DEFINE _nVERSAO 3 //Versao do fonte
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDTB2
Realiza a alteração do segundo índice da tabela TL0 e a exclusão do terceiro
tabela de relação de EPI's filhos x EPI genérico (TL0).

@return Nil

@sample U_UPDMDTB2()

@author Jackson Machado
@since 14/01/2015
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDTB2()

	Local cModulo := "MDT"
	Local bPrepar := { | | fInicio() }
	Local nVersao := _nVERSAO
	Local bVerEmp := { | | fVerEmp() }
	
	NGCRIAUPD( cModulo , bPrepar , nVersao , , bVerEmp )

Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Altera segundo índice da tabela TL0 e exclui o terceiro

@return Nil

@sample fInicio()

@author Jackson Machado
@since 14/01/2015
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	Local aArea := GetArea()
	
	aSIX := {}
	aSX2 := {}
	
	//---------------------
	// PREPARANDO SX2
	//---------------------
	aAdd( aSX2 , { "TL0" } )

	//---------------------
	// PREPARANDO SIX
	//---------------------
	aAdd( aSIX , { "TL0" , "1" , "TL0_FILIAL+TL0_EPIGEN+TL0_FORNEC+TL0_LOJA+TL0_EPIFIL+TL0_NUMCAP+TL0_DTINIC+TL0_DTFIM" , ;
					STR1264 , ;
					STR1264 , ;
					STR1264 , "S" , "   " , " " } )//"Fil+EPI Pai+Fornec.+Loja+EPI Filho+Num C.A+Dt. Ini+Dt. Fim"

	aAdd( aSIX, { "TL0" , "2" , "TL0_FILIAL+TL0_EPIFIL" , ;
					STR1265 , ;
					STR1265 , ;
					STR1265 , "S" , "   " , " " } )//"Fil+EPI Filho"

	aAdd( aSIX, { "TL0" , "3" , "TL0_FILIAL+TL0_FORNEC+TL0_LOJA+TL0_EPIFIL" , ;
					STR0243 + " + " + STR0411 + " + " + STR1252 , ;
					STR0243 + " + " + STR0411 + " + " + STR1252 , ;
					STR0243 + " + " + STR0411 + " + " + STR1252 , "S" , "   " , " " } )//"Fil+Fornec+Loja+EPI Filho"
	
	RestArea( aArea )
Return .T.
//---------------------------------------------------------------------
/*/{Protheus.doc} fVerEmp
Verifica se UPDATE de criação da TL0 foi executado

@return lRet Logico Indica que o UPDATE já foi executado

@sample fVerEmp()

@author Jackson Machado
@since 04/03/2015
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()

Local lRet := .T.

If !AliasInDic( "TL0" )
	NGUpdObserv( 	STR0664 + " UPDMDT69" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
					STR0665 + " THUHBV." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
	lRet := .F.
EndIf
		
Return lRet
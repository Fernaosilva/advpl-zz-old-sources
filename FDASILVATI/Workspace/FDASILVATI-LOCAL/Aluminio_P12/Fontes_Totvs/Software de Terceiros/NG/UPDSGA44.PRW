#Include "Protheus.ch"
#INCLUDE "UPDSGACH1.CH"
 
#define UPDVERSAO 2   
  
//---------------------------------------------------------------------
/*/{Protheus.doc} UPDSGA44	
Foi criado campos numericos com tamanho 19 no UPDSGA24, porém está 
ocorrendo um problema de estouro de campo.
O UPDSGA44 altera o campo TED_QTCONS para o tamanho 16 corrigindo o erro.

@author Gabriel Augusto Werlich
@since 30/09/2014
@version 1.0
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDSGA44()
	Local cModulo := "SGA"   
	Local bPrepar := {|| fUpdIni() } 
	Local nVersao := UPDVERSAO
	Local bVerEmp	 := {|| fMDTVER44() }  
	
	NGCriaUpd(cModulo,bPrepar,nVersao,,bVerEmp)
Return
    
//---------------------------------------------------------------------
/*/{Protheus.doc} fUpdIni  
Altera o tamanho do campo da tabela TED. 

@author Gabriel Augusto Werlich
@since 30/09/2014  
@version 1.0
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fUpdIni()

	aSX2		:= {}
	aSX3Alter	:= {}   

	aAdd( aSX2, {"TED"} )

	aAdd( aSx3Alter, { "TED" ,"TED_QTCONS" , "X3_TAMANHO" , 16 } )
	aAdd( aSx3Alter, { "TED" ,"TED_QTCONS" , "X3_PICTURE" , "@E 9,999,999,999,999.99" } )

	aAdd( aSx3Alter, { "TED" ,"TED_AUTGER" , "X3_TAMANHO" , 16 } )
	aAdd( aSx3Alter, { "TED" ,"TED_AUTGER" , "X3_PICTURE" , "@E 9,999,999,999,999.99" } )

	aAdd( aSx3Alter, { "TED" ,"TED_REDPUB" , "X3_TAMANHO" , 16 } )
	aAdd( aSx3Alter, { "TED" ,"TED_REDPUB" , "X3_PICTURE" , "@E 9,999,999,999,999.99" } )
	
Return  

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTVER44
Função para impedir que o UpDate seja aplicado. 

@author Guilherme Freudenburg
@since 26/03/2015
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fMDTVER44()

NGUpdObserv(STR0329 ,.F.)//"Não é mais possivel aplicar o UPDSGA44, favor aplicar o UPDSGA45."
	
Return .F.
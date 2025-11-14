#Include "UPDMDTCH1.ch"
#Include "Protheus.ch" 

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT98
Corrige o tamanho do campo de código do usuário conforme tamanho da tabela QAA (UPDMDTD8 - VER10)

@return

@sample U_UPDMDT98()

@author Jackson Machado
@since 21/01/2013
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT98()
	
	Local cModulo := "MDT" 
	Local bPrepar := { | | fInicio() }
	Local nVersao := UPDVERSAO
	Local bVerEmp := { | | fVerEmp() }
	
	NGCriaUpd( cModulo , bPrepar , nVersao , , bVerEmp )
	
Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT98

@return

@sample fInicio()

@author Jackson Machado
@since 21/01/2013
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	Local aTamQAA := TAMSX3( "QAA_MAT" )
	Local aTamTO0 := TAMSX3( "TO0_CODUSU" )
	
	aSX2      		:= {}
	aSX3      		:= {}
	aSX3Alter		:= {}
	aSX6      		:= {}
	aSX7      		:= {}
	aSX7Alter 		:= {}
	aSIX      		:= {}
	aHelp     		:= {}     
    
	aAdd( aSX2 , { "TO0" } )
	
	//Altera o tamanho caso QAA for maior
	If aTamTO0[ 1 ] < aTamQAA[ 1 ]
		aAdd( aSX3Alter , { "TO0" , "TO0_CODUSU" , "X3_TAMANHO" , aTamQAA[ 1 ] } )//Corrige o tamanho
	EndIf
	
	aAdd( aSx3Alter , { "TO0" , "TO0_CODUSU" , "X3_VALID"   , "If(Empty(M->TO0_CODUSU),.T.,SGAVALQAASRA(M->TO0_CODUSU,'TO0_TIPELA','TMK'))" } )//Corrige validacao
	aAdd( aSX3Alter , { "TO0" , "TO0_NOMUSU" , "X3_RELACAO" , "IF(!INCLUI,SGARETQAASRA(TO0->TO0_CODUSU,TO0->TO0_TIPELA,'TMK','TMK->TMK_NOMUSU'),'')" } )//Corrige o inicializador padrão
	
Return
//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT98

@return

@sample fInicio()

@author Jackson Machado
@since 21/01/2013
/*/
//---------------------------------------------------------------------
Static Function fVerEmp()
	
	Local lRet := .T.
		
	If !NGCADICBASE( "TO0_TIPELA" , "A" , "TO0" , .F. )
		NGUpdObserv( STR0300 + " UPDSGA19" + CRLF + ; // "Para utilizar este processo é necessário executar a função "
							STR0301 + " TI5665." , .F. )// "Para maiores informações consulte o Boletim Técnico de número: "###"NÃO CONFORMIDADE"
		lRet := .F.
	EndIf
	
Return lRet
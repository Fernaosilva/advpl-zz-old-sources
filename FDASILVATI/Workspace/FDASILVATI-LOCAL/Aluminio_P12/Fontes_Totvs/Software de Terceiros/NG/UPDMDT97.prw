#INCLUDE "Protheus.CH"
#INCLUDE "UPDMDTCH.CH"

#DEFINE UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT97
Cria็ใo do campo de usuแrio de alteracao no ASO

@return Nil

@sample
U_UPDMDT97()

@author Jackson Machado
@since 21/08/2012
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT97()

	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT97

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 21/08/2012
/*/
//---------------------------------------------------------------------
Static Function fInicio()
	
	Local nX
	Local nTamFil	:= If(FindFunction("FwSizeFilial"),FwSizeFilial(),2)
		
	aSX2      := {}
	aSX3      := {}
	aSX3Alter := {}
	aSX6      := {}
	aSX7      := {}
	aSIX      := {}
	aHelp     := {}
	
	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ
	//Alteracao
	aAdd(aSX2,{"TMY"})

	//ษอออออออออออออออป
	//บPREPARANDO SX2 บ
	//ศอออออออออออออออผ
	//Criacao
	aAdd(aSX3,{"TMY",Nil,"TMY_USERGA","C",17,;	//Arquivo//Ordem//Campo//Tipo//Tamanho
					0,STR0729,STR0729,STR0729,;  		//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclu"
					STR0730,STR0730,STR0730,;//Decimal//Titulo//Titulo SPA//Titulo *****  //"Log de Inclusao"
					"  "," ",X3_NAOUSADO_USADO," ",;  	//Picture//VALID//USADO//RELACAO
					" ",1,X3_NAOUSADO_RESERV,"","","L",;  //F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
					"N","V","R","","",;	                //BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
					" "," "," ",;                   	//CBOX//CBOX SPA//CBOX ENG
					"",""," ","","","S"," ",; 			//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
					"","","",""}) 						//ChkSQL,IdxSrv,Idx,Ortogra
	
	aAdd( aSX3Alter , { "TMK" , "TMK_USUARI" , "X3_NIVEL" , 1 } )
	aAdd( aSX3Alter , { "TNP" , "TNP_USUARI" , "X3_NIVEL" , 1 } )
	
	aAdd( aHelp , { "TMY_USERGA" , STR0731 } )//"Indica c๓digo criptografado do usuแrio de altera็ใo do registro."
		
Return
#INCLUDE "UPDMDTCH.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT49
Campo de Nova Fun็ใo no ASO

@return Nil

@sample
U_UPDMDT49()

@author Jackson Machado
@since 02/07/2012
@version 1.0
/*/
//---------------------------------------------------------------------
User Function UPDMDT49()
	Local cModulo := "MDT" 
	Local bPrepar := {|| fInicio() }
	Local nVersao := UPDVERSAO
	
	NGCriaUpd(cModulo,bPrepar,nVersao)
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fInicio
Funcao que carrega variaveis para alteracao do dicionario.
Uso UPDMDT49

@return Nil

@sample
fInicio()

@author Jackson Machado
@since 02/07/2012
@version 1.0
/*/
//---------------------------------------------------------------------
Static Function fInicio()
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
	aAdd(aSX2, {"TMY"})
							
	//ษอออออออออออออออป
	//บPREPARANDO SX3 บ
	//ศอออออออออออออออผ 
	Aadd(aSX3,{"TMY",Nil,"TMY_NOVFUN","C",TAMSX3("RJ_FUNCAO")[1],;	//Arquivo//Ordem//Campo//Tipo//Tamanho
		0,STR0701,STR0701,STR0701,;  								//Decimal//Titulo//Titulo SPA//Titulo//"Nova Fun็ใo"
		STR0702,STR0702,STR0702,;									//DESC//DESC//DESC//"Nova Fun็ใo do Func."
		"@!","MDT200NVF(1)",X3_EMUSO_USADO,"",;  					//Picture//VALID//USADO//RELACAO
		"SRJ",1,X3_USADO_RESERV,"","S","S",;  						//F3//NIVEL//RESERV//CHECK//TRIGGER//PROPRI
		"N","A","R","","",;	                						//BROWSE//VISUAL//CONTEXT//OBRIGAT//VLDUSER
		""," "," ",;                   								//CBOX//CBOX SPA//CBOX ENG
		"","MDT200NVF(2)"," "," "," ","N"," ",; 					//PICTVAR//WHEN//INIBRW//SXG//FOLDER//PYME//CONDSQL
		"","","",""}) 												//ChkSQL,IdxSrv,Idx,Ortogra
		

	aAdd(aHelp,{"TMY_NOVFUN",STR0703})//"Indique a nova fun็ใo em que o funcionแrio serแ alocado ap๓s o ASO."

Return
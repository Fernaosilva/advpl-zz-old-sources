#INCLUDE "PROTHEUS.CH"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MATA963   ³ Autor ³ Microsiga - Fiscal    ³ Data ³04/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao cadastral da tabela CDN - Relacionamento códigos de  ³±±
±±³          ³ serviço                                                    ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function MATA963

A963Help()

aXCadastro("CDN","Relacionamento códigos de serviço",,"A963TudoOk()")

Return .T. 


//-------------------------------------------------------------------
/*/{Protheus.doc} A963TudoOk
Funcao utilizada na validacao do registro

@return lRet	->	Permite alteracao do registro
/*/
//-------------------------------------------------------------------
Function A963TudoOk()
Local	lRet	:=	.T.

If INCLUI
	DbSetOrder(1)
	If CDN->( dbSeek( xFilial( "CDN" ) + M->CDN_CODISS + M->CDN_PROD ) )
		Help( " " , 1 , "963DUPL" )
		lRet := .F.
	EndIf
	
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A963Help
Cria help da rotina

/*/
//-------------------------------------------------------------------
Static Function A963Help()
Local	aHelpPor	:=	{}
Local	aHelpSpa	:=	{}
Local	aHelpEng	:=	{}

//Validacao de chave duplicada
// P - Problema
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd(aHelpPor,"Registro já gravado" )
aHelpSpa:= aHelpEng:= aHelpPor                                                                                                              
PutHelp("P963DUPL",aHelpPor,aHelpEng,aHelpSpa,.T.)
// S - Solucao
aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}
Aadd(aHelpPor,"Já existe um registro para este" ) 
Aadd(aHelpPor,"tipo e código de processo." )  
aHelpSpa:= aHelpEng:= aHelpPor 
PutHelp("S963DUPL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Return()


#INCLUDE "TOTVS.CH"
#INCLUDE "LJVALIDSX6.CH"

/*/
{Protheus.doc} LJVALIDSX6
Função macro responsavel por chamar a funcao especifica da validacao do Parâmetro
@type		function
@return		lRet - indica se o conteúdo é válido
@author  	michael.gabriel
@version 	P11.80
@since   	21/07/2017
/*/
Function  LJVALIDSX6()

Local lRet		:= .T.
Local cFuncao	:= "" 			//nome da funcao que executa a validacao
Local cX6Var	:= ""			//nome do parâmetro
Local xValor	:= Nil			//conteudo do parametro que sera validado

//nome do parâmetro
cX6Var := AllTrim(M->X6_VAR)

//obtem o valor do Conteúdo indepentemente do idioma
xValor := xConteudo()

//retira o prefixo "MV_" e adiciona o "VLD" 
cFuncao := "VLD" + SubStr(cX6Var,4)

//macro-executa a funcao
If ExistFunc(cFuncao)
	//usamos o segundo parametro para a macro-execucao nao pensar que cFuncao é uma variavel
	lRet := &cFuncao.(xValor, Nil)
EndIf

Return lRet

/*/
{Protheus.doc} xConteudo
Retorna o Conteúdo de acordo com o Idioma Corrente
@type		function
@return		xRet - contéudo do parâmetro
@author  	michael.gabriel
@version 	P11.80
@since   	21/07/2017
/*/
Static Function xConteudo()

Local xRet := Nil

#ifdef SPANISH
	xRet := M->X6_CONTSPA
#else
	#ifdef ENGLISH
		xRet := M->X6_CONTENG
   #else
		xRet := M->X6_CONTEUD
   #endif
#endif

xRet := AllTrim(xRet) 

Return xRet

/*/
{Protheus.doc} LjHelpSX6
Se o conteudo do parametro for invalido,
essa funcao exibe uma mensagem com o PROBLEMA, SOLUCAO e EXEMPLO
@type		function
@param		cMsgProb - mensagem com o problema
@param		cMsgSol - mensagem com a solução
@param		cExemplo - exemplo de preenchimento
@author  	michael.gabriel
@version 	P11.80
@since   	24/07/2017
/*/
Static Function LjHelpSX6(cMsgProb, cMsgSol, cExemplo)

Default cMsgProb 	:= ""
Default cMsgSol 	:= ""
Default cExemplo	:= ""

Aviso(	/*1*/ STR0001						,;	//"CONTEUDO INVALIDO"
		/*2*/ "["+STR0002+"]" + CRLF 		+;	//"PROBLEMA"
		/*2*/ cMsgProb + CRLF 				+;		
		/*2*/ "["+STR0003+"]" + CRLF		+;	//"SOLUCAO"
		/*2*/ cMsgSol + CRLF 				+;		
		/*2*/ "["+STR0004+"]" + CRLF		+;	//"EXEMPLO"
		/*2*/ cExemplo						,;
		/*3*/ {STR0005}						,;	//"Ok,Entendi"
		/*4*/ 2								)	

Return Nil

/*
	FUNCOES ESPECIFICAS DE VALIDACAO
*/

/*/
{Protheus.doc} VLDLJOBINF
Valida o conteúdo do parâmetro MV_LJOBINF
@type		function
@return		lRet - indica se o conteúdo é válido
@author  	michael.gabriel
@version 	P11.80
@since   	21/07/2017
/*/
Static Function VLDLJOBINF(xValor)

Local nI	:= 0
Local lRet	:= .T.

Default xValor	:= NIL

If Empty(xValor)
	lRet := .F.
Else
	For nI := 1 to Len(xValor)
		lRet := SubStr(xValor, nI, 1) $ "1|2"
		If !lRet			
			Exit
		EndIf
	Next
EndIf

If !lRet
	cMsgProb 	:= STR0006										//"O conteúdo do parâmetro contém caracteres inválidos."
	cMsgSol		:= STR0007 + " 1 " + STR0008 + " 2"				//#"Somente utilize os valores " #"ou"
	cExemplo 	:= "1 " + STR0008 +  " 21 " + STR0008 + " 121"	//"ou"

	LjHelpSX6(cMsgProb, cMsgSol, cExemplo)
EndIf

Return lRet

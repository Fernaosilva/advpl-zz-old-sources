#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWFIN03  ³AUTOR: ³Marcos Cesar           ³DATA: ³ 27/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Execblock disparado pelo gatilho E2_CRWBARR SEQ.003.       ³±±
±±³          ³ Transformar o codigo de barras digitado para o lido.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - CNAB a pagar - CROWN Embalagens               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³20/11/07³Validacao de valores para boletos registrados ³±±
±±³Luiz Cesar     ³17/12/07³Correcao da variavel valor                    ³±±                    
±±³Esequias       ³27/10/10³Adequacao campo codigo de barras - projeto DDA³±±    
±±³               ³        ³chamado 204354                                ³±±
±±³Michele        ³17/06/11³Melhoria realizada atraves do chamado 207650  ³±±    
±±³Michele        ³20/07/11³Melhoria realizada atraves do chamado 221807  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³27/09/11³ Diminui o valor decrescimo e soma valor do   ³±±
±±³               ³        ³ acrescimo                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³09/12/11³ Chamado 233477 - Tratativa para utilizar o   ³±±
±±³               ³        ³ saldo e nao o valor do titulo na soma do     ³±±
±±³               ³        ³ acrescimo/decrescimo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex B.(MRC)   ³21/01/14³ Chamado 286189 - Projeto Cnab Impostos.      ³±±
±±³               ³        ³ Tratamento para validar os digitos do cod    ³±±
±±³               ³        ³ barra do titulo                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION CRWFIN03()                 
local _nvalor := 0
//Declaracao da variaveis utilizadas no programa
SetPrvt("_cAlias,_nOrder,_nRecno,_cFatVen,_cCodBar")

//Armazena configuracao atual
_cAlias := Alias()
_nOrder := IndexOrd()
_nRecno := Recno()

If (Len(ALLTRIM(M->E2_CODBAR)) <> 48) // Alex Borges 21/01/13 - Chamado 286189
	If Len(ALLTRIM(M->E2_CODBAR)) = 44 
		_nvalor := VAL(SUBSTR(M->E2_CODBAR,10,10))*0.01                     
	ElseIf LEN(ALLTRIM(M->E2_CODBAR)) = 47 
		_nvalor := VAL(SUBSTR(M->E2_CODBAR,38,10))*0.01
	EndIf
	
	// VALIDACAO DO CODIGO de BARRAS
	If Len(ALLTRIM(M->E2_CODBAR)) < 44
	  MSGSTOP("CODIGO DE BARRAS INCORRETO, ESTÁ COM MENOS DE 44 DIGITOS, VERIFIQUE A LEITURA","INFORMAÇÃO")
	  RETURN (SPACE(47))
	
	//Felipe - 27/09/11 - Diminui o valor decrescimo e soma valor do acrescimo
	ElseIf LEN(ALLTRIM(M->E2_CODBAR)) = 44 .AND. (round(_nvalor,0)=0 .or. SE2->E2_SALDO + SE2->E2_ACRESC - SE2->E2_DECRESC = _nvalor)
	  RETURN (M->E2_CODBAR)  
	
	//Inclusão de tratativa para acrescimo e decrescimo, a partir do saldo e não a partir do valor principal (titulos parcialmente baixados).
	ElseIf LEN(ALLTRIM(M->E2_CODBAR)) = 44 .AND. SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor   //Chamados 207650 e  221807  
	  MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
	  RETURN (SPACE(47))
	
	ElseIf LEN(ALLTRIM(M->E2_CODBAR)) > 44 .AND. LEN(ALLTRIM(M->E2_CODBAR)) < 47
	  MSGSTOP("CODIGO DE BARRAS INCORRETO, NÃO FORAM DIGITADOS OS 47 DIGITOS NECESSÁRIOS, DIGITE CORRETAMENTE","INFORMAÇÃO")
	  RETURN (SPACE(47))
	
	ElseIf _nvalor>0 .and. SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor           //Chamados 207650 e  221807  
	  MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
	  RETURN (SPACE(47))
	
	EndIf
	
	_cFatVen := SUBSTR(M->E2_CODBAR,34,14)  //Campo referente ao fator de vencimento e valor.  
	_cFatVen := IIF(LEN(ALLTRIM(_cFatVen))< 14,Replicate("0",14),_cFatVen)
	_cCodBar := SUBSTR(M->E2_CODBAR,01,03)  //Codigo do banco destino.
	_cCodBar += SUBSTR(M->E2_CODBAR,04,01)  //Digito verificador do codigo de barras.  
	_cCodBar += SUBSTR(M->E2_CODBAR,33,01)  //Digito verificador do codigo de barras.  
	_cCodBar += _cFatVen                      //Campo referente ao fator de vencimento e valor.  
	_cCodBar += SUBSTR(M->E2_CODBAR,05,05)  //Campo livre.   
	_cCodBar += SUBSTR(M->E2_CODBAR,11,10)  //Campo livre.  
	_cCodBar += SUBSTR(M->E2_CODBAR,22,10)  //Campo livre.  

Else
	// Alex Borges 21/01/13 - Chamado 286189 -- Valida o código de barra de imposto e Conta de consumo
	_nvalor := VAL(SUBSTR(M->E2_CODBAR,5,7)+SUBSTR(M->E2_CODBAR,13,4))*0.01  
	If SE2->(E2_SALDO+E2_ACRESC-E2_DECRESC)<>_nvalor   
		MSGSTOP("VALOR DO CODIGO DE BARRAS DIVERGE DO VALOR DO TITULO","INFORMAÇÃO") 
		RETURN (SPACE(47))
	Else
		_cCodBar := M->E2_CODBAR
	EndIf
EndIf

//Retorna configuracao anterior
DbSelectArea(_cAlias)
DbSetOrder(_nOrder)
DbGoTo(_nRecno)

Return(_cCodBar)
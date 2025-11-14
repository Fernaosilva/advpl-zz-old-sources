#INCLUDE "Protheus.ch"
#INCLUDE "RWMAKE.ch"
#INCLUDE "TopConn.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA020TOK ³ Autor ³ Allan Bonfim          ³ Data ³ 24/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada utilizado para validar campos no cadastro ³±±     
±±º          ³ de fornecedores		  									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM - COMPRAS	                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ³		³  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function MA020TOK()     

Local _lRet		:= .T.
Local _lValFor 	:= SuperGetMV("CE_VALIFOR",,.T.)   
Local _aArea	:= GetArea()
Local _cMens	:= ""   
Private _EOL	:= chr(13)+chr(10) 

//ATIVAR/DESATIVAR VALIDAÇÕES
If _lValFor        

//VALIDAÇÕES FORNECEDORES ESTRANGEIROS
	If (M->A2_TIPO == 'X' .AND. M->A2_EST == 'EX') 
		If !EMPTY(M->A2_CGC)
			//MsgBox(OemToAnsi("Não preencher o CGC/CPF para Fornecedores Estrangeiros."), "Cadastro Fornecedores", "STOP")
			_cMens	:= "Não preencher o CGC/CPF para Fornecedores Estrangeiros." +_EOL
			_lRet := .F.
		EndIf
	EndIf

//VALIDAÇÕES FORNECEDORES NACIONAIS
	If (M->A2_TIPO <> 'X' .AND. M->A2_EST <> 'EX') 
		If EMPTY(M->A2_CGC)
			//MsgBox(OemToAnsi("É obrigatório o preenchimento do campo CGC/CPF."), "Cadastro Fornecedores", "STOP")      
			_cMens	+= "É obrigatório o preenchimento do campo CGC/CPF." +_EOL 
			_lRet := .F.
		EndIf  
		If EMPTY(M->A2_COD_MUN)
			//MsgBox(OemToAnsi("É obrigatório o preenchimento do campo COD. MUNICIP."), "Cadastro Fornecedores", "STOP")      
			_cMens	+= "É obrigatório o preenchimento do campo COD. MUNICIP." +_EOL 
			_lRet := .F.
		EndIf	   
	EndIf               
 
//VALIDAÇÕES GERAIS
	If (M->A2_TIPO == 'X' .AND. M->A2_EST <> 'EX') .OR. (M->A2_TIPO <> 'X' .AND. M->A2_EST == 'EX')
		//MsgBox(OemToAnsi("Favor confirmar o preenchimento dos campos TIPO e ESTADO."), "Cadastro Fornecedores", "STOP")      
		_cMens	+= "Campos TIPO ou ESTADO preenchidos incorretamente." +_EOL
		_lRet := .F.
	EndIf  		
	If Len(StrTran(M->A2_TEL," ","")) > 10	
		//MsgBox(OemToAnsi("Campo TELEFONE preenchido incorretamente." +CHR(13)+CHR(10)+ "Preencher o DDD e DDI nos respectivos campos."), "Cadastro Fornecedores", "STOP")      
		_cMens	+= "Campo TELEFONE preenchido incorretamente." +_EOL 
		_lRet := .F.
	EndIf	            
	If !EMPTY(M->A2_CEP) .AND. Len(ALLTRIM(M->A2_CEP))<>8
		//MsgBox(OemToAnsi("Campo CEP preenchido incorretamente."), "Cadastro Fornecedores", "STOP")      
		_cMens	+= "Campo CEP preenchido incorretamente." +_EOL 
		_lRet := .F.
	EndIf

EndIf       

If !Empty(_cMens)
	MsgBox(OemToAnsi(_cMens), "Cadastro de Fornecedores", "STOP")
EndIf      

RestArea (_aArea)

Return(_lRet)
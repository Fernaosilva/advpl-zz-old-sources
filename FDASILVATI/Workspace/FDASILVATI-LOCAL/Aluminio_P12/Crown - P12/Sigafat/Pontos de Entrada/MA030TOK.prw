#INCLUDE "Protheus.ch"
#INCLUDE "RWMAKE.ch"
#INCLUDE "TopConn.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MA030TOK ³ Autor ³ Allan Bonfim          ³ Data ³ 24/06/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada utilizado para validar campos no cadastro ³±±     
±±º          ³ de clientes			  									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFAT - FATURAMENTO                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³02/10/14|Chamado 279402- Projeto GFE- Validacao para      ³±±
±±³            ³        |preenchimento do municipio qdo o endereco de     ³±±
±±³            ³        |entrega estiver preenchido.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function MA030TOK()    

Local _lRet		:= .T.
Local _lValCli	:= SuperGetMV("CE_VALICLI",,.T.)
Local _aArea	:= GetArea()  
Local _cMens	:= ""   
Private _EOL	:= chr(13)+chr(10)  
//Controle de integracao com o GFE
Private _lIntGFE := GetMv("MV_INTGFE")

//ATIVAR/DESATIVAR VALIDAÇÕES
If _lValCli       

//VALIDAÇÕES FORNECEDORES ESTRANGEIROS
	If (M->A1_TIPO == 'X' .AND. M->A1_EST == 'EX') 
		If !EMPTY(M->A1_CGC)
			//MsgBox(OemToAnsi("Não preencher o CGC/CPF para Fornecedores Estrangeiros."), "Cadastro Fornecedores", "STOP")
			_cMens	:= "Não preencher o CGC/CPF para Fornecedores Estrangeiros." + _EOL
			_lRet := .F.
		EndIf
	EndIf

//VALIDAÇÕES FORNECEDORES NACIONAIS
	If (M->A1_TIPO <> 'X' .AND. M->A1_EST <> 'EX') 
		If EMPTY(M->A1_CGC)
			//MsgBox(OemToAnsi("É obrigatório o preenchimento do campo CGC/CPF."), "Cadastro Fornecedores", "STOP")      
			_cMens	+= "É obrigatório o preenchimento do campo CGC/CPF." + _EOL
			_lRet := .F.
		EndIf  
		If EMPTY(M->A1_COD_MUN)
			//MsgBox(OemToAnsi("É obrigatório o preenchimento do campo CD. MUNICIPIO."), "Cadastro Fornecedores", "STOP")      
			_cMens	+= "É obrigatório o preenchimento do campo CD. MUNICIPIO." + _EOL
			_lRet := .F.
		EndIf	   
        //Alberto - 02/10/14- Campo codigo do municipio entrega obrigatorio qdo endereco de entrega estiver preenchido
		If !EMPTY(M->A1_ENDENT) .AND. _lIntGFE
			If EMPTY(M->A1_ESTE) .OR. EMPTY(M->A1_CODMUNE)
				_cMens	+= "É obrigatório o preenchimento do campo Uf.Entr(Estado Entrega) e o campo Cd Mun Entre(Codigo municipio entrega) qdo o campo Endereco de entrega estiver preenchido. Esses campos são utilizados na integração com o módulo de Gestão de Fretes-GFE." + _EOL
		    	_lRet := .F.
            Endif
		EndIf	   
	EndIf               
 
//VALIDAÇÕES GERAIS
	If (M->A1_TIPO == 'X' .AND. M->A1_EST <> 'EX') .OR. (M->A1_TIPO <> 'X' .AND. M->A1_EST == 'EX')
		//MsgBox(OemToAnsi("Favor confirmar o preenchimento dos campos TIPO e ESTADO."), "Cadastro Fornecedores", "STOP")
		_cMens	+= "Campos TIPO ou ESTADO preenchidos incorretamente." + _EOL      
		_lRet := .F.
	EndIf  		
	If Len(StrTran(M->A1_TEL," ","")) > 10	
		//MsgBox(OemToAnsi("Campo TELEFONE preenchido incorretamente." +CHR(13)+CHR(10)+ "Preencher o DDD e DDI nos respectivos campos."), "Cadastro Fornecedores", "STOP")      
		_cMens	+= "Campo TELEFONE preenchido incorretamente." + _EOL 
		_lRet := .F.
	EndIf	            
	If Len(ALLTRIM(M->A1_CEP))<>8
		//MsgBox(OemToAnsi("Campo CEP preenchido incorretamente."), "Cadastro Fornecedores", "STOP")      
		_cMens	+= "Campo CEP preenchido incorretamente." + _EOL 
		_lRet := .F.
	EndIf
	
EndIf            
         
If !Empty(_cMens)
	MsgBox(OemToAnsi(_cMens), "Cadastro de Clientes", "STOP")
EndIf 
	
RestArea (_aArea)

Return(_lRet)
#INCLUDE "ACAA605.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA605  ³ Autor ³ Regiane Rocha Barreira³ Data ³ 12/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento dos Professores		 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional			                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA605()

AxCadastro("JH3",STR0001,,"AC605TOK()")	//"Cadastro de Professores"

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC605When ³ Autor ³Regiane Rocha Barreira ³ Data ³ 15/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When dos campos JH3 - Professores.		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA605                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC605When()

Local lRet := .T.	// Conteudo de retorno

If Inclui
	If ReadVar() == "M->JH3_MATFUN"
		lRet := (Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CODFOR"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_MATALU"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CURRIC"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU))
	ElseIf ReadVar() == "M->JH3_NOME"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CPF"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_RG"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_SEXO"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_ESTCIV"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_DTNASC"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_ENDERE"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_COMPLE"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_BAIRRO"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_MUNICI"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_ESTADO"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CEP"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_TELEFO"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_FAX"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_EMAIL"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_BCDEPS"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CTDEPS"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CODFUN"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	ElseIf ReadVar() == "M->JH3_CATFUN"
		lRet := (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))
	EndIf
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC605TOK ³ Autor ³Regiane Rocha Barreira ³ Data ³ 15/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida na confirmacao da tela, os campos obrigatorios. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA605                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC605TOK()

Local lRet := .T.	// Conteudo de retorno

If (Empty(M->JH3_MATFUN) .AND. Empty(M->JH3_CODFOR) .AND. Empty(M->JH3_MATALU) .AND. Empty(M->JH3_CURRIC))

	If Empty(M->JH3_CPF)
	   	Help( " ", 1, "ACAA605",, RetTitle( "JH3_CPF" ), 4, 1 )	//O campo CPF deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_RG)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_RG" ), 4, 1 )	//O campo RG deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_SEXO)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_SEXO" ), 4, 1 )	//O campo sexo deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_ESTCIV)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_ESTCIV" ), 4, 1 )	//O campo estado civil deve ser preenchido
		lRet := .F.	
	ElseIf Empty(M->JH3_DTNASC)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_DTNASC" ), 4, 1 )	//O campo data de nascimento deve ser preenchido
		lRet := .F.	
	ElseIf Empty(M->JH3_ENDERE)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_ENDERE" ), 4, 1 )	//O campo endereco deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_BAIRRO)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_BAIRRO" ), 4, 1 )	//O campo bairro deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_MUNICI)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_MUNICI" ), 4, 1 )	//O campo municipio deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_ESTADO)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_ESTADO" ), 4, 1 )	//O campo estado deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_CEP)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_CEP" ), 4, 1 )	//O campo CEP deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_TELEFO)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_TELEFO" ), 4, 1 )	//O campo telefone deve ser preenchido
		lRet := .F.
	ElseIf Empty(M->JH3_CODFUN)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_CODFUN" ), 4, 1 )	//O campo codigo da funcao deve ser preenchido
		lRet := .F.	
	ElseIf Empty(M->JH3_CATFUN)
		Help( " ", 1, "ACAA605",, RetTitle( "JH3_CATFUN" ), 4, 1 )	//O campo codigo da categoria deve ser preenchido
		lRet := .F.	
	EndIf

EndIf

Return(lRet)
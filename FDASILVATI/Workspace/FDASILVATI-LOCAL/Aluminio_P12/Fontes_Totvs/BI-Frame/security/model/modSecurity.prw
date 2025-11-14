// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : modSecurity - Modelo Login
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsec.ch"

// ======================================================================================
// Definicao do model SECURTY - Segurança
// ======================================================================================

register model SECURITY
	with dao SECURITY
	singleton

	add field AUTHENTIC label ""
	
	add field LOGIN label STR0002		//###"Usuário"
		required
			abort validation
			custom message STR0003		//###"Usuário ou senha inválido."

		exists in SECUSER(login) as usr
			abort validation
			custom message STR0003		//###"Usuário ou senha inválido."

	add field PASSWORD label STR0004		//###"Senha"
		required
			abort validation
			custom message STR0003		//###"Usuário ou senha inválido."

		custom validator {|o| usr->getValue("PASSWORD") == md5(trim(o:getValue())) }
			abort validation
			custom message STR0003		//###"Usuário ou senha inválido."

	custom rule {|o| o:execCommand( "validLogin" ) }

	command validLogin()
		::setValue("AUTHENTIC",.T.)
	end command return (.T.)

end model
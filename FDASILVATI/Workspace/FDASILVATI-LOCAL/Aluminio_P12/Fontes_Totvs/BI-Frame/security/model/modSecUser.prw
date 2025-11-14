// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecUser
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsecuser.ch"

// ======================================================================================
// model SECUSER
// ======================================================================================

register model SECUSER 
  with dao SECUSER

  add field ID label STR0002	  		//###"Código"
    autoinc

  add field NAME label STR0003		//###"Nome"
    required

//   add field ID_PROFILE label "Perfil" default "0000000001"
//      required
//      exists in SECPROFILE(ID) as profile
//         custom message "*Perfil inválido."

  add field EMAIL label STR0004	 		//###"E-Mail"
    required

  add field LOGIN label STR0005	  		//###"Login"
    required
    len min 6

  add field PASSWORD label STR0006		//###"Senha"
    required
    to dao { |f| iif( f:isChanged(),  md5( Alltrim( f:getValue() ) ), f:getValue() ) }
//      from dao { |v, f| msgInfo( "FROM DAO" ), msgInfo( v ), msgInfo( f:getName() ), v }
//      calc expression { |f, m| msgInfo("CALC"), msgInfo(m:getName()), msgInfo(f:fValue), f:fValue }

  add field ACTIVE label STR0007	  		//###"Ativo" 
    default value .T.

//   collection SECUSRGRP(ID_USR) as usrGrp
   
end model
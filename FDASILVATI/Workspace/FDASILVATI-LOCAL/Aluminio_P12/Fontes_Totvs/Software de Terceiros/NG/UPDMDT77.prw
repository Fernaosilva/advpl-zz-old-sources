#Include "Protheus.ch"    
#Include "UPDMDTCH.CH"

#define UPDVERSAO 1

//---------------------------------------------------------------------
/*/{Protheus.doc} UPDMDT77
Update para SS 018114 - Item 1.2-J - Controle de Acesso

@author Alessandro Smaha
@since 11/04/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
User Function UPDMDT77()

	Local cModulo := "MDT"
	Local bPrepar := {|| fMDTInicio() }
	Local nVersao := UPDVERSAO
	Local bFinish := {|| fMDTFinal() }
	Local bVerEmp := {|| fMDTPre()}  

	NGCriaUpd(cModulo,bPrepar,nVersao,bFinish,bVerEmp)  

Return 

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTInicio
Funcao que carrega variaveis para alteracao do dicionario.

@author Alessandro Smaha
@since 11/04/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fMDTInicio()                    
	
	aSx3Alter := {}
	aSX6 := {} 
	
	//PREPARANDO SX2 
	
	//Utilizacao
	aAdd(aSX2, {"TMK"})
	aAdd(aSX2, {"TNP"})
	
	//Alteracao
	aAdd(aSx3Alter,{"TMK","TMK_USUARI","X3_WHEN","MDT70WHEN('TMK_USUARI')"})
	aAdd(aSx3Alter,{"TNP","TNP_USUARI","X3_WHEN","MDT680WHEN('TNP_USUARI')"})

	aAdd(aSX6, {"MV_NG2USR","C",	STR1175,;	// ###"Usuários que terao acesso a rotina Sesmt, para"
						 			STR1175,;	// ###"Usuários que terao acesso a rotina Sesmt, para"
									STR1175,;	// ###"Usuários que terao acesso a rotina Sesmt, para"
						 			STR1176,;	// ###"vincular usuário com login e a rotina de emitentes"
						 			STR1176,;	// ###"vincular usuário com login e a rotina de emitentes"
								 	STR1176,;	// ###"vincular usuário com login e a rotina de emitentes"
								 	STR1177,;	// ###"de atestado."
								 	STR1177,;	// ###"de atestado."
								 	STR1177,;	// ###"de atestado."
								 	"","","","S"}) 	 
	
Return

//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTFinal
Define as mudancas a serem apos o termino do update.

@author Alessandro Smaha
@since 11/04/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fMDTFinal()           

Return .T.                           



//---------------------------------------------------------------------
/*/{Protheus.doc} fMDTPre
Verifica se update do mdt foi executado

@author Alessandro Smaha
@since 11/04/2013
@version P11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function fMDTPre() 

Local lRet := .T.

lRet := NGCADICBASE('TKP_ROTINA','A','TKP',.F.)
If IsInCallStack("NGCRIAUPD")
	If !lRet
		NGUpdObserv(STR1105+" UPDMDT50",.F.)  // ###"É necessário executar primeiramente o update"
	EndIf
EndIf   

Return lRet
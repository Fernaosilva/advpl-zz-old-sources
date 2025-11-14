#INCLUDE 'PROTHEUS.CH'

Function GFEFilialPermissaoUsuario()
Return Nil
//---------------------------------------------------------------------------------------------------
/*/{Protheus.doc}GFEFilialPermissaoUsuario()

@author Andre Wisnheski
@since 4/5/2018
@version 1.0
/*/
//---------------------------------------------------------------------------------------------------

CLASS GFEFilialPermissaoUsuario FROM LongClassName 

   DATA aFilUser
   DATA cFilSQLIn
   DATA aFilRet
   DATA aFilUsrEmp
   DATA lAllEmp

   METHOD New() CONSTRUCTOR
   METHOD ClearData()
   METHOD Destroy()
   METHOD MontaFilUsr()

   METHOD setAddFilUser(cFilUser)
   METHOD setFilSQLIn(cFilSQLIn)
   METHOD setFilRet(aFilRet)
   METHOD setFilUsrEmp()
   METHOD setAllEmp(lAllEmp)

   METHOD getFilSQLIn()
   METHOD getFilRet()
   METHOD getAllEmp()

ENDCLASS

METHOD New() Class GFEFilialPermissaoUsuario
   Self:ClearData()
Return

METHOD Destroy() CLASS GFEFilialPermissaoUsuario
   FreeObj(Self)
Return

METHOD ClearData() Class GFEFilialPermissaoUsuario
	Self:aFilUser	:= {}
	Self:cFilSQLIn	:= ""
	Self:aFilRet	:= {}
	Self:aFilUsrEmp	:= {}
	Self:lAllEmp	:= .F.
Return

METHOD MontaFilUsr() CLASS GFEFilialPermissaoUsuario
	Local aRetFil
	Local nCont	:= 0
	
	Self:setFilUsrEmp()
	Self:setAllEmp(AScan(Self:aFilUsrEmp,"@@") > 0)
	
	//Se nao foi escolhida nenhuma filial pelo usuário e tem permissão para toda as filiais
	if Len(Self:aFilUser) == 0 .AND. Self:getAllEmp() 
		aRetFil := FWLoadSM0()
		For nCont:= 1 to Len(aRetFil)
			if FWGrpCompany() == aRetFil[nCont][1]
				Self:setFilRet(aRetFil[nCont][2])
				Self:setFilSQLIn(aRetFil[nCont][2])
			EndIf
		Next
	Else
		if Len(Self:aFilUser) == 0
			For nCont:= 1 to Len(Self:aFilUsrEmp)
				Self:setFilRet(Self:aFilUsrEmp[nCont])
				Self:setFilSQLIn(Self:aFilUsrEmp[nCont])
			Next
		Else
			For nCont:= 1 to Len(Self:aFilUser)
				If Self:getAllEmp() .OR. (ASCAN(Self:aFilUsrEmp,{|X| Alltrim(X) == Alltrim(Self:aFilUser[nCont])}) > 0)
					Self:setFilRet(Self:aFilUser[nCont])
					Self:setFilSQLIn(Self:aFilUser[nCont])
				EndIf
			Next
		EndIf
	EndIf
Return

//-----------------------------------
//Setters
//-----------------------------------
// Todas as filiais escolhidas pelo usuário deve ser passado como parametro
METHOD setAddFilUser(cFilUser) CLASS GFEFilialPermissaoUsuario
   Aadd(Self:aFilUser,cFilUser)
Return

METHOD setFilSQLIn(cFilSQLIn) CLASS GFEFilialPermissaoUsuario
	if Len(AllTrim(Self:cFilSQLIn)) == 0
		Self:cFilSQLIn := "'" + cFilSQLIn + "'"
	Else
		Self:cFilSQLIn += ",'" +  cFilSQLIn +"'"
	EndIf
Return

METHOD setFilRet(cFilUser) CLASS GFEFilialPermissaoUsuario
	Aadd(Self:aFilRet,cFilUser)
Return

METHOD setFilUsrEmp() CLASS GFEFilialPermissaoUsuario
	Local nCont := 0
	Local nTamEmp := Len(cEmpAnt) + 1

	Self:aFilUsrEmp := FWUsrEmp(__cUserID)

	for nCont:= 1 to Len(Self:aFilUsrEmp)
		Self:aFilUsrEmp[nCont] := SubStr(Self:aFilUsrEmp[nCont],nTamEmp) 
	next
Return

METHOD setAllEmp(lAllEmp) CLASS GFEFilialPermissaoUsuario
   Self:lAllEmp := lAllEmp
Return

//-----------------------------------
//Getters
//-----------------------------------
METHOD getFilSQLIn() CLASS GFEFilialPermissaoUsuario
Return Self:cFilSQLIn

METHOD getFilRet() CLASS GFEFilialPermissaoUsuario
Return Self:aFilRet

METHOD getAllEmp() CLASS GFEFilialPermissaoUsuario
Return Self:lAllEmp
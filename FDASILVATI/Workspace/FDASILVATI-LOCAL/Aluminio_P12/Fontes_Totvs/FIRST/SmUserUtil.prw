#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#include "SmUserUtil.CH"

/*/{Protheus.doc} SmUserUtil
	Retorna uma instância de userUtil. Essa função usa buffer para otimização
@author thiago.santos
@since 27/06/2017
@version 1.0
/*/
Function SmUserUtil(lLoadMenu)
Local oUser
Default lLoadMenu := .F.

If lLoadMenu	
	oUser := SmRestBuff("USERUTILMENU")
Else
	oUser := SmRestBuff("USERUTIL")
EndIf

If oUser == nil
	oUser := SmUserUtil():New(lLoadMenu)
	SmRestBuff(IIF(lLoadMenu, "USERUTILMENU", "USERUTIL"), oUser)
EndIf

Return oUser

/*/{Protheus.doc} SmUserUtil
	Classe utilizada para usuarios do sistema
@author bruno akyo kubagawa
@since 07/01/2013
@version 1.0
/*/
CLASS SmUserUtil

Data cUser 
Data aUsers
Data nUsers
Data lAdmin
Data aMenu
Data cAccess
Data cMenuAccess
Data cGrupos
Data aGetMenuUser
Data cName
DATA aRules

METHOD New() CONSTRUCTOR
METHOD FindUser(xUser) 
METHOD ChooseUser(cPessoa,cNome)
Method ChooseVen()
Method BuscaVen()
METHOD IsSellerUsr()
METHOD GetUser(cVendedor)
METHOD GetVend(cUser,cTipo)
METHOD SaveUser(nRec,lPerg)
Method GetUserVen()
Method LoadMenu()
Method GetAccess()
Method GetGrupos()
Method GetMenuUse()
Method GetIdRotina()
Method IsPermiss(cId)
Method IsAccess()
Method VldVinc(cCodUser)

ENDCLASS

/*/{Protheus.doc} New
	Construtor
	
@param lLoadMenu, boolean, Opção para carregar o menu ao estanciar o objeto 

@author bruno akyo kubagawa
@since 07/01/2013
@version 1.0
/*/
METHOD New(lLoadMenu) CLASS SmUserUtil
Default lLoadMenu  := .F.
If !FindFunction("FWPoliceLoad")
	Self:aUsers := PswUsers()
	Self:nUsers := aScan(Self:aUsers,{ |x| UPPER(AllTrim(x[2]))==UPPER(AllTrim(cUsuario()))})
	Self:lAdmin := IsAdmin(cUsuario())
	Self:cGrupos := RETPROFDEF(cUsuario(),"GRUPOS","ACCESS",cUsuario())
	Self:cMenuAccess := RETPROFDEF(cUsuario(),"MENU","ACCESS",cUsuario())
	Self:GetMenuUse()
	Self:cUser := Self:aGetMenuUser[1] 
	Self:cName := cUsuario()
	If lLoadMenu
		Self:LoadMenu()
	EndIf
Else
	//-----
	Self:aRules := GetMainApp()
	If ValType(self:aRules) == "U"
		Self:cUser := "000000"
		Self:cAccess := ""
		Self:aRules := {}
	Else
		Self:cUser := Self:aRules:cUserId
		Self:cAccess := Self:aRules:cAccess
		Self:aRules := Self:aRules:aRules
	EndIf
	//-----
	Self:aUsers := FWSFAllUsers({})
	Self:nUsers := aScan(Self:aUsers,{ |x| UPPER(AllTrim(x[2]))==UPPER(AllTrim(cUsuario()))})
	Self:lAdmin := IsAdmin(cUsuario())
	
	
	Self:GetMenuUse()
	Self:cName := cUsuario()
	Self:LoadMenu(lLoadMenu)
EndIf

Return self

/*/{Protheus.doc} FindUser
	Verifica se o usuario ainda esta cadastrado no sistema
	
@param xUser, undefined, Vetor/Codigo do usuario

@author bruno akyo kubagawa
@since 07/01/2013
@version 1.0
/*/
METHOD FindUser(xUser) CLASS SmUserUtil
Local i          := 0
Local nPos       := 0
Local aRet       := {}
 
If !(ValType(xUser) == "A")
	xUser := {xUser}
EndIf

For i := 1 To Len(xUser)
	If (nPos := Ascan(Self:aUsers,{ |x| UPPER(AllTrim(xUser[i])) $ UPPER(AllTrim(x[2]))})) > 0
		aAdd(aRet,{xUser[i],nPos})
	EndIf
Next

Return aRet 

Static lIsSellerUsr
/*/{Protheus.doc} IsSellerUsr
	Verificação se o usuario está associado a um vendendor. 
	Cada usuário so poderá ter um vendedor associado.

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
METHOD IsSellerUsr() CLASS SmUserUtil
Local lRet := lIsSellerUsr

If ValType(lIsSellerUsr) == "U"
	lRet := !Empty(Self:GetVend()) 
	
	// Sempre terá permissão para usuario administrador ou usuario sem vinculo com vendedor
	If lRet .And. Self:lAdmin
		lRet := .F.
	EndIf
	lIsSellerUsr := lRet
EndIf

Return lRet

/*/{Protheus.doc} GetVend
	Posiciona no vendedor associado ao usuario

@param cUser, character, Codigo do Usuario
@param cTipo, character, Tipo da Pessoa
@return .t. se possui associação

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
METHOD GetVend(cUser,cTipo) CLASS SmUserUtil
Local aAreas     := GetAreas({"SA1"})
Local nOrder     := 0
Local nRec       := 0
Local cRet       := ""
Local cFilter    := ""
 
Default cUser      := Upper(Self:cUser)

If Valtype(cTipo) == "U"
	cTipo      := "A1_VEND == 'S'"
ElseIf Valtype(cTipo) <> "C"
	cTipo      := ".T."
EndIf 

DbSelectArea("SA1")
nOrder := SA1->(IndexOrd())
nRec   := SA1->(Recno())

cFilter := SA1->(DbFilter())
If !Empty(cFilter)
	SA1->(DbClearFilter())
EndIf
SA1->(DbSetOrder(11)) //A1_FILIAL+A1_CODUSER 
If SA1->(SMSeek(xFilial("SA1")+cUser)) 
	Do While SA1->(!Eof()) .And. SA1->(A1_FILIAL+A1_CODUSER)  == xFilial("SA1")+cUser
		If &cTipo
			cRet := SA1->A1_PESSOA
			Exit		
		EndIf
		SA1->(DbSkip())
	EndDo 
EndIf

If !Empty(cFilter)
	SA1->(dbSetFilter({|| &cFilter },cFilter))
EndIf
SA1->(DbSetOrder(nOrder))
SA1->(DbGoTo(nRec))

RestAreas(aAreas)
Return cRet

/*/{Protheus.doc} GetUser
	Posiciona no usuario associado ao vendedor
@param cVendedor, character, Codigo do vendedor

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
METHOD GetUser(cVendedor) CLASS SmUserUtil
Return POSICIONE("SA1",1,cVendedor,"A1_CODUSER")

/*/{Protheus.doc} SaveUser
	Salva a vinculação do usuario com o cadastro do vendedor
@param nRec, numeric, Recno SA1
@param lPerg, logic, apresentação do pergunte
@param lEscolhe, logic, seleciona ou nao o usuario

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
METHOD SaveUser(nRec,lPerg,lEscolhe) CLASS SmUserUtil
Local lGrava     := .F.
Local cUser      := ""
Local lOk        := .F.

Default lPerg      := .T.
Default lEscolhe   := .F.

DbSelectArea("SA1")
If !SA1->(Eof()) .And. nRec <> 0
	SA1->(DbGoTo(nRec))

	// So administrador ou usuario sem vinculo com vendedor podera incluir ou alterar e o campo vazio  
	// se o usuario vinculado ao vendedor não consta mais no sistema
	lUserVin := !Self:IsSellerUsr(Self:cUser)
	If  Self:lAdmin .Or. lUserVin .Or. (!Empty(SA1->A1_CODUSER) .And. (Empty(Self:FindUser(SA1->A1_CODUSER))))
		lGrava := .T.
	EndIf

	// Retorna o usuario escolhido pelo administrador ou usuario sem vinculo com vendedor
	// Caso todos os usuarios ja estejam vinculado com um vendedor e o usuario logado não esta vinculado, será retornado ele mesmo.
	If lGrava .And. (lEscolhe .Or. !Empty(cUser := Self:ChooseUser(SA1->A1_PESSOA,SA1->A1_NOME)))
		If lEscolhe
			cUser := Self:cUser
		EndIf
		// Caso o vendedor não esteja vinculado com nenhum usuario ou se o usuario vinculado esteja em branco
		If lPerg .And. lGrava 
			If Empty(SA1->A1_CODUSER) 
				lOk := MsgYesno(STR0001 + AllTrim(cUser) + STR0002 + AllTrim(SA1->A1_NOME) + "'?") // "Deseja vincular o usuario '"  "' ao vendedor '"
			ElseIf !(AllTrim(SA1->A1_CODUSER) == AllTrim(cUser))
				lOk := MsgYesno(STR0003 + AllTrim(SA1->A1_NOME) + STR0004 + AllTrim(SA1->A1_CODUSER) + "'" + CRLF +; // "O Vendedor '" "' está associado ao usuario '"
								STR0001 + AllTrim(cUser) + "'?") //"Deseja vincular o usuario '"
			EndIf
		EndIf
		
		If lOk .And. !(SA1->A1_CODUSER == cUser) .And. (lPerg .And. (lOk := MsgYesno(STR0005))) // "Confirmar a operação?"
			If RecLock("SA1",.F.)
				SA1->A1_CODUSER := Upper(cUser)
				SA1->(MsUnLock())
			EndIf
		EndIf
	ElseIf !lUserVin .And. !(SA1->A1_CODUSER == Self:cUser)
		Help(2,"",STR0006 + CRLF + AllTrim(Posicione("SA1",11,Self:cUser,"A1_NOME")),"") // "Voce está vinculado com vendedor: "
	EndIf
		
EndIf
lRet := lOk
Return lRet 

/*/{Protheus.doc} ChooseUser
	Tela para selecionar qual usuario pertence ao vendedor.
	Somente o usuario administrador e o usuario que nao tem vinculo com vendedor terão essa opção

@param cPessoa, character, codigo da pessoa
@param cNome, character, nome da pessoa

@author bruno akyo kubagawa
@since 07/01/2013
@version 1.0

/*/
METHOD ChooseUser(cPessoa,cNome) CLASS SmUserUtil
Local cRet       := "" 
Local oDlg
Local oBold
Local oFont
Local oListBox
Local aUsers     := {}
Local aUsuario   := {}
Local i
Local nAt        := 0

Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")

// Retira do vetor o usuario administrador e os usuarios ja vinculados com um vendedor
aUsers := Self:GetUserVen()

// Caso o usuario tenha permissão de escolher o usuario para o vendedor e o tenha um usuario sem vinculo
If !Self:IsSellerUsr(Self:cUser) .And. !Empty(aUsers) 	

	//Tela Principal
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	DEFINE FONT oFont NAME "Arial" SIZE 0, -12
	DEFINE MSDIALOG oDlg FROM 0,0 TO 450,355 PIXEL TITLE STR0007 // "Vendedor x Usuario" 
	
	@ 01,005 TO 18,176 LABEL '' OF oDlg PIXEL //Borda
	@ 05,010 SAY STR0008 /*"Vendedor"*/ OF oDlg SIZE 150,30 PIXEL FONT oBold 
	@ 05,050 SAY cPessoa+" - "+cNome OF oDlg SIZE 300,30 PIXEL FONT oFont
	@ 20,005 TO 200,176 LABEL STR0009 /*"Selecione o usuario que será vinculado com o vendedor"*/ OF oDlg PIXEL 
	
	oListBox := TWBrowse():New(030,010,160,165,,{"",STR0010 /*"Usuario"*/},{5,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

	For i := 1 To Len(aUsers)
		aAdd(aUsuario,{.F.,aUsers[i][2]})
	Next
	
	If Len(aUsuario) > 0
		oListBox:SetArray(aUsuario)
		oListBox:bLDblClick := { || {DblClick(aUsuario,oListBox:nAt),oListBox:Refresh()}}
		oListBox:bLine := { || {If(aUsuario[oListBox:nAt,1],oOk,oNo),aUsuario[oListBox:nAT][2]}}
		oListBox:Refresh()
	EndIf
	
	DEFINE SBUTTON FROM 205,115 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 205,145 TYPE 1 ACTION (nAt := oListBox:nAT,oDlg:End()) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER
	
	If nAt > 0
		If aUsuario[nAt][1]
			cRet := aUsuario[nAt][2]
		Else
			For i := 1 To Len(aUsuario)
				If aUsuario[i][1]
					cRet := aUsuario[i][2]
					Exit
				EndIf		
			Next	
		EndIf
		If !Empty(cRet)
			PswOrder(2)
			PswSeek(cRet)
			cRet := PswRet()[1]
		EndIf
	EndIf
Else
	cRet := Self:cUser
EndIf

Return cRet

/*/{Protheus.doc} GetUserVen
	Retira todos os usuarios já vinculados com o vendedor 

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method GetUserVen() CLASS SmUserUtil
Local nCount     := 0
Local nPos       := 0
Local cWhere     := "A1_FILIAL == ?xFilial('SA1')?"
Local aRet
Local i
Local aUser      := aClone(Self:aUsers)

// Busca todos os usuarios vinculados com o vendedor
cWhere += " .And. A1_VEND == 'S'"
cWhere += " .And. !Empty(A1_CODUSER)"
aRet := XSELECT #(A1_CODUSER) ;
			FROM (TAB SA1 WHERE &cWhere) ;
			COUNT TO nCount
If nCount == 0
	aRet := {}
EndIf

// Retira todos os usuarios ja vinculados
For i := 1 To Len(aRet)
	If (nPos := aScan(aUser,{ |x| UPPER(AllTrim(x[2]))==UPPER(AllTrim(aRet[i]))}) ) > 0
		aDel(aUser,nPos)
		aSize(aUser,Len(aUser)-1)	
	EndIf
Next

aRet := aUser

Return aRet

/*/{Protheus.doc} ChooseVen
	Tela para selecionar qual usuario pertence ao vendedor.
	Somente o usuario administrador e o usuario que nao tem vinculo com vendedor terão essa opção
@author bruno akyo kubagawa
@since 07/01/2013
@version 1.0

/*/
METHOD ChooseVen() CLASS SmUserUtil
Local lRet       := .F. 
Local cVendedor  := ""
Local oDlg
Local oBold
Local oFont
Local oListBox
Local aVendedores:= {}
Local aUsuario   := {}
Local i
Local nAt        := 0
Local lOk        := .F.

Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")

aVendedores := Self:BuscaVen()

// Caso o usuario tenha permissão de escolher o usuario para o vendedor e o tenha um usuario sem vinculo
If !Self:IsSellerUsr(Self:cUser) .And. !Empty(aVendedores) 	

	//Tela Principal
	DEFINE MSDIALOG oDlg FROM 0,0 TO 394,655 PIXEL TITLE STR0008 // "Vendedor" 

	@ 00,005 TO 195,325 LABEL STR0011 /*"Selecione o vendedor"*/ OF oDlg PIXEL 
	
	oListBox := TWBrowse():New(010,010,310,165,,{"",STR0008 /*"Vendedor"*/,STR0012 /*"Nome"*/, STR0013 /*"CPF/CNPJ"*/,STR0010/*"Usuario"*/},{5,30,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

	For i := 1 To Len(aVendedores)
		aAdd(aUsuario,{.F.,aVendedores[i][1],aVendedores[i][2],aVendedores[i][3],aVendedores[i][4]})
	Next
	
	If Len(aUsuario) > 0
		oListBox:SetArray(aUsuario)
		oListBox:bLDblClick := { || {DblClick(aUsuario,oListBox:nAt),oListBox:Refresh()}}
		oListBox:bLine := { || {If(aUsuario[oListBox:nAt,1],oOk,oNo),aUsuario[oListBox:nAT][2],aUsuario[oListBox:nAT][3],aUsuario[oListBox:nAT][4]}}
		oListBox:Refresh()
	EndIf

	DEFINE SBUTTON FROM 180,250 TYPE 2 ACTION (lOk := .F.,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 180,280 TYPE 1 ACTION (lOk := .T.,nAt := oListBox:nAT,oDlg:End()) ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTER

	If lOk
		If aUsuario[nAt][1]
			cVendedor := aUsuario[nAt][2]
		Else
			For i := 1 To Len(aUsuario)
				If aUsuario[i][1]
					cVendedor := aUsuario[i][2]
					Exit
				EndIf		
			Next	
		EndIf
		
	EndIf

EndIf

Return cVendedor

/*/{Protheus.doc} BuscaVen
	Busca todos os Vendedores sem vinculo com usuario

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method BuscaVen() CLASS SmUserUtil
Local nCount     := 0
Local nPos       := 0
Local cWhere     := "A1_FILIAL == ?xFilial('SA1')?"
Local aRet
Local i

cWhere += " .And. A1_VEND == 'S'"
If !Self:lAdmin
	cWhere += " .And. Empty(A1_CODUSER)"
EndIf
aRet := XSELECT #(A1_PESSOA), #(A1_NOME), #(A1_CGC), #(A1_CODUSER);
			FROM (TAB SA1 WHERE &cWhere) ;
			COUNT TO nCount
If nCount == 0
	aRet := {}
EndIf

Return aRet

/*/{Protheus.doc} LoadMenu
	Carrega o menu do sistema

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method LoadMenu(lLoad) CLASS SmUserUtil
Default lLoad := .T.
Return (Self:aMenu := LoadMenu(lLoad))

/*/{Protheus.doc} GetAccess
	Verifica se possui acesso aos modulos do First

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method GetAccess() CLASS SmUserUtil
Local aRet       := {}
Local aInfMNu    := {}
Local aInfoGrp   := Self:GetGrupos()
Local lUsaCom    := .F.
Local lUsaEst    := .F.
Local lUsaFat    := .F.
Local lUsaFin    := .F.
Local lUsaTools  := .F.
Local nX

aInfMNu := aInfoGrp
aAdd(aInfMNu,Self:aGetMenuUser)
For nX := 1 To Len(aInfMnu)
	If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "FIN" ) ) .Or. aInfMnu[nX,1] == "000000" )  
		lUsaFin	:=	.T.
	Endif
	If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "COM" ) ) .Or. aInfMnu[nX,1] == "000000" )  
		lUsaCom	:=	.T.
	Endif
	If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "FAT" ) ) .Or. aInfMnu[nX,1] == "000000" )  
		lUsaFat	:=	.T.
	Endif
	If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "EST" ) ) .Or. aInfMnu[nX,1] == "000000" )  
		lUsaEst:=	.T.
	Endif
	If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "TOOLS" ) ) .Or. aInfMnu[nX,1] == "000000" )  
		lUsaTools:=	.T.
	Endif
Next	

aRet := {{"COMPRAS",lUsaCom},;
		 {"ESTOQUE",lUsaEst},;
		 {"FATURAMENTO",lUsaFat},;
		 {"FINANCEIRO",lUsaFin},;
		 {"FERRAMENTAS",lUsaTools}}

Return aRet

/*/{Protheus.doc} GetGrupos
	Armazena os acessos dos grupos

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method GetGrupos() CLASS SmUserUtil
Local aRet       := {}
Local cGrupos    := Self:cGrupos 
Local cTmp       := ""
Local aInfo      := {}

While !Empty(cGrupos)
	cTmp	:=	Substr(cGrupos,1,6)
	cGrupos	:=	Substr(cGrupos,8)     
	PswOrder(1)     
	If PswSeek(cTmp)
		aInfo := PswRet()
		Self:cMenuAccess	+=	RETPROFDEF(Substr(aInfo[2],4),"MENU","ACCESS",Substr(aInfo[2],4))
		AADD(aRet,aInfo)	
	Endif
Enddo

Return aRet

/*/{Protheus.doc} GetMenuUse
	Acesso a configuração do menu para o usuario

@param cUser, character, Descricao do usuario

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method GetMenuUse(cUser) CLASS SmUserUtil
Default cUser := cUsuario()
PswOrder(2)
PswSeek(cUser)
Self:aGetMenuUser := PswRet()
If FindFunction("FWPoliceLoad")
	Self:aGetMenuUser := Self:aGetMenuUser[2]
EndIf

PswOrder(1)
Return

/*/{Protheus.doc} GetIdRotina
	Retornar o Id da rotina
@param cMod, character, codigo do modulo
@param aCaminho, array, Vetor com o caminho até a rotina

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method GetIdRotina(cMod,aCaminho) CLASS SmUserUtil
Local lRet       := .F.
Local cModulo    := ""
Local cTmp       := ""
Local cCaminho   := ""
Local cId        := ""
Local nPosModulo := 0
Local nPosRotina := 0
Local nPos       := 0
Local i
Local aMenu      := {}
Local aModulo    := {}
Default cMod       := ""
Default aCaminho   := {}

Self:LoadMenu()

cModulo := AllTrim(Upper(cMod))

nPosModulo := aScan(Self:aMenu, { |X| AllTrim(Upper(X[1])) == cModulo } )
If nPosModulo > 0
	aModulo := Self:aMenu[nPosModulo]
	aMenu := aModulo[2]
	i := 0
	While !Empty(aCaminho)
		i++
		cCaminho := AllTrim(Upper(aCaminho[1]))
		nPosRotina := aScan(aMenu,{|X| ValType(X[1]) == "C" .And. AllTrim(Upper(X[1])) == cCaminho})
		If nPosRotina > 0
			If ValType(aMenu[nPosRotina][2]) == "C"
				cId := aMenu[nPosRotina][7]
				Exit
			Else
				aDel(aCaminho,i)
				aSize(aCaminho,Len(aCaminho) - 1)
				aMenu := aMenu[nPosRotina][2]
			EndIf
		Else
			Help(2,"",STR0014 + cCaminho + "'","") // "Rotina não encontrada: '"
			lRet := .F.
			Exit
		EndIf
	EndDo
EndIf

cRet := cId

Return cRet

/*/{Protheus.doc} IsPermiss
	Verifica se possui permissao a rotina
@param cId, character, Id da Rotina

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method IsPermiss(cId) CLASS SmUserUtil
Local aMenuInfo
Local lRet := self:lAdmin
Local cRotina
Local nPos

If FindFunction("FWPoliceLoad")
	If !lRet
		aMenuInfo := FWSmMnuInf({|aMItem| aMItem[7] == cId}, self:aMenu)
		If !Empty(aMenuInfo)
			cRotina := Upper(Left(Alltrim(aMenuInfo), 10))
			nPos := aScan(self:aRules, {|aRule| aRule[2] == cRotina})
			lRet := (nPos > 0 .And. self:aRules[nPos, 4] == "1")
		EndIf
	EndIf
Else
	Self:GetGrupos()
	lRet := Self:lAdmin .Or. (!Empty(Self:cMenuAccess) .And. cId $ Self:cMenuAccess)
EndIf

Return lRet

/*/{Protheus.doc} VldVinc
	Verifica se o codigo do usuario esta vinculado com vendedor
	
@param cCodUser, character, Codigo do Usuario

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method VldVinc(cCodUser)  CLASS SmUserUtil
Local nCount     := 0
Local nPos       := 0
Local cWhere     := "A1_FILIAL == ?xFilial('SA1')?"
Local lRet       := .T.
Local aRet

cWhere += " .And. A1_VEND == 'S'"
cWhere += " .And. !Empty(A1_CODUSER)"
aRet := XSELECT #(A1_CODUSER), #(A1_PESSOA) ;
			FROM (TAB SA1 WHERE &cWhere) ;
				COUNT TO nCount
If nCount == 0
	aRet := {}
EndIf
		
If !Empty(aRet) .And. (nPos := aScan(aRet,{ |X| X[1] == M->A1_CODUSER})) > 0
	If INCLUI .Or. !aRet[nPos][2] == M->A1_PESSOA 
		HELP(2,"",STR0015 +AllTrim(M->A1_CODUSER)+STR0016+AllTrim(aRet[nPos][2])+"'","") // "O usuario '" ### "' possui vinculo com o vendedor: '"		
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} IsAccess
	Verifica se possui permissao ao acesso, como por exemplo, Faturar Pedido de Venda
@param nPosAccess, numeric, posição do acesso

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Method IsAccess(nPosAccess) CLASS SmUserUtil
Local lRet
If FindFunction("FWPoliceLoad")
	lRet := Substr(self:cAccess, nPosAccess,1) <> "N"
Else
	lRet := IsAccess(self, nPosAccess)
EndIf

Return lRet

Static Function IsAccess(self, nPosAccess)
Local aAccessGrp := Self:GetGrupos()
Local lRet       := .F.

If !Empty(aAccessGrp)
	lRet := Substr(aAccessGrp[1][5],nPosAccess,1) <> "N"
EndIf
PswOrder(2)
PswSeek(Self:cName)
lRet := lRet .Or. Substr(PswRet()[5],nPosAccess,1) <> "N"
PswOrder(1)
Return lRet

/*/{Protheus.doc} VldUserVinc
	Valida vinculação do usuario com vendedor
@param cCodUser, character, Código do usuario

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Function VldUserVinc(cCodUser)
Local oUser      := SmUserUtil():New()
Local lRet       := .T.
If IsInCallStack("SM2A250")
	lRet := Empty(cCodUser) .Or. oUser:VldVinc(cCodUser)
EndIf
Return lRet

/*/{Protheus.doc} DblClick
	Seleciona um usuario
@param aUsuario, array, Todos os usuarios
@param nAt, numeric, Usuario posicionado

@author bruno akyo kubagawa
@since 06/01/2014
@version 1.0
/*/
Static Function DblClick(aUsuario, nAt)
Local i

aUsuario[nAt,1] := !aUsuario[nAt,1]
For i := 1 To Len(aUsuario)
	If nAt == i 
		Loop
	EndIf
	If aUsuario[i,1]
		aUsuario[i,1] := !aUsuario[nAt,1]
	EndIf
Next

Return

/*/{Protheus.doc} UserID
	Retorna o código do usuário
	
@param cUser, Caracter, descrição do usuário retornado pela função cUsuario()

@author Guilherme Spadaccia
@since 17/02/2014
@version 1.0
/*/
Function UserID(cUser)
Local aUser      := {}

Default cUser := cUsuario()

PswOrder(2)
PswSeek(cUser)
aUser := PswRet()
If FindFunction("FWPoliceLoad")
	aUser := aUser[1]
EndIf
PswOrder(1)

Return aUser[1]
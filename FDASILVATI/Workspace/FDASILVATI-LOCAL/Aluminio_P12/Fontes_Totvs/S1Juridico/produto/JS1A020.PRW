#INCLUDE "JS1A020.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'   
#include "rwmake.ch"

Function JS1A020()
Private oBrowse
Private aWiz1 := {}

If !VerSenha(2)
   	Help(2,STR0001,STR0002,STR0003) //"SEMPERM"###"Usuario sem acesso a rotina"###"Entre em contato com o administrador do sistema"
	Return
Endif            

cQry:="SELECT * FROM NZZ WHERE D_E_L_E_T_ =''"
cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RET",.T.,.F.)

aWiz1:={}
cQryPF:="SELECT NZZ_COD, NZZ_DESC FROM "+RetSqlname('NZZ')+" NZZ WHERE NZZ_FILIAL = '" +xFilial("NZZ")+"' AND NZZ.D_E_L_E_T_ = ' '"
cQryPF+=" ORDER BY NZZ_COD"
	
cQryPF := ChangeQuery(cQryPF)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPF),"_PF",.T.,.F.)

dbSelectArea("_PF")  	   
DBGOTOP()

WHILE !EOF()
	AADD(aWiz1,{.F., _PF->NZZ_COD, RTRIM(_PF->NZZ_DESC)})
	dbSkip()
EndDo	
DbCloseArea("_PF") 
If Len(aWiz1) = 0
   	Help(2,"JS1A020","Sem restrições de acessos configuradas.","Favor criar as restrições de acessos, para posteriormente efetuar a amarração.")
	Return        
Endif	           


oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'NZY' )
oBrowse:SetDescription( 'Perfil de Acesso' )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Pesquisar'  Action 'PesqBrw'         OPERATION 1 ACCESS 0
ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.JS1A020' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir'    Action 'VIEWDEF.JS1A020' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar'    Action 'VIEWDEF.JS1A020' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir'    Action 'VIEWDEF.JS1A020' OPERATION 5 ACCESS 0

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruNZY := FWFormStruct( 1, 'NZY', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel

oModel := MPFormModel():New( 'JS1A020M', /*bPreValidacao*/,{|oX|JS1020TOK(oX)} /*bPosValidacao*/,{|oX|JS1020COM(oX)}/*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'NZYMASTER', /*cOwner*/, oStruNZY )
oModel:SetDescription( 'Perfil de Usuário' ) //'Cadastro de Restrições'
//oModel:GetModel( 'NZYMASTER' ):SetDescription( STR0005 ) //'Dados da restrição'

Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()

Local oStruNZY := FWFormStruct( 2, 'NZY' )
Local oModel   := FWLoadModel( 'JS1A020' )
Local oView   
Local oPanel1

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_NZY', oStruNZY, 'NZYMASTER' )
oView:CreateHorizontalBox( 'EMCIMA' , 17 )
oView:CreateHorizontalBox( 'EMBAIXO', 83 )
oView:SetOwnerView( 'VIEW_NZY', 'EMCIMA'   )
oView:EnableTitleView( 'VIEW_NZY' )


// Acrescenta um objeto externo ao View do MVC
// AddOtherObject(cFormModelID,bBloco)
// cIDObject - Id
// bBloco    - Bloco chamado evera ser usado para se criaros objetos de tela externos ao MVC.

oView:AddOtherObject("OTHER_PANEL", {|oPanel1| JS1A020_PF(oPanel1,oModel)})//adiciona um objeto na view. no exemplo botão
oView:SetOwnerView("OTHER_PANEL",'EMBAIXO')
oView:SetCloseOnOk({|| .T.})
Return oView

Function JS1A020_PF(oPanel1,oModel)  
Local oNo1 		:= LoadBitmap( GetResources(), "LBNO" )
Local oOk1 		:= LoadBitmap( GetResources(), "LBTIK" )
Local oLbxWiz1
Local oChkTWiz1
Local oChkIWiz1 
Local lChkTWiz1 := .F. 
Local lChkIWiz1 := .F. 
Local oView
Local nX :=0  

IF ALTERA
	oModel:GetModel( 'NZYMASTER' ):DiffuseVoid()
ENDIF	
oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

aWiz1:={}
cQryPF:="SELECT NZZ_COD, NZZ_DESC FROM "+RetSqlname('NZZ')+" NZZ WHERE NZZ_FILIAL = '" +xFilial("NZZ")+"' AND NZZ.D_E_L_E_T_ = ' '"
cQryPF+=" ORDER BY NZZ_COD"
	
cQryPF := ChangeQuery(cQryPF)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryPF),"_PF",.T.,.F.)

dbSelectArea("_PF")  	   
DBGOTOP()

WHILE !EOF()
	AADD(aWiz1,{.F., _PF->NZZ_COD, RTRIM(_PF->NZZ_DESC)})
	dbSkip()
EndDo	
If !INCLUI
	For nX:=1 to Len(aWiz1)
		If (aWiz1[nX][2]) $ NZY->NZY_RESTPF
			aWiz1[nX][1]:=.T.
		Endif
	Next
Endif

DbCloseArea("_PF")

oFont := TFont():New('Arial',,16,.T.,.T.)
oSay:= TSay():New(01,01,{||'Selecione os Perfis que o usuário terá acesso.'},oPanel1,,oFont)

@ 025,40 LISTBOX oLbxWiz1 FIELDS HEADER "",STR0007,STR0008  SIZE 300, 300 ON DBLCLICK (aWiz1[oLbxWiz1:nAt,1] := !aWiz1[oLbxWiz1:nAt,1],If(!aWiz1[oLbxWiz1:nAt,1],lChkTWiz1 := .F., ),oLbxWiz1:Refresh(.f.),ApSxVerChk(@lChkTWiz1,@aWiz1,@oLbxWiz1,@oChkTWiz1)) OF oPanel1 PIXEL  //"Código"###"Descrição"
oLbxWiz1:SetArray(aWiz1)
oLbxWiz1:bLine := {|| {If(aWiz1[oLbxWiz1:nAt,1],oOK1,oNO1),aWiz1[oLbxWiz1:nAt,2],aWiz1[oLbxWiz1:nAt,3]}}
oLbxWiz1:bRClicked := { || AEVAL(aWiz1,{|x|x[1]:=!x[1]}),oLbxWiz1:Refresh(.F.) }
@ 325, 50 CHECKBOX oChkTWiz1 VAR lChkTWiz1 PROMPT STR0009 SIZE 62, 10 OF oPanel1 PIXEL
oChkTWiz1:blClicked := {|| AEval( aWiz1,{|x,y| x[1] := lChkTWiz1 , If(lChkTWiz1, (lChkIWiz1 := .F.,oChkIWiz1:Refresh()), )})}    
@ 325, 200 CHECKBOX oChkIWiz1 VAR lChkIWiz1 PROMPT STR0010 SIZE 62, 10 OF oPanel1 PIXEL //"Inverter Marca"
oChkIWiz1:blClicked := {|| AEval( aWiz1,{|x,y| x[1] := !x[1]}), lChkTWiz1 := (Ascan(aWiz1,{|x|!x[1]}) == 0), oChkTWiz1:Refresh()}   

Return

Function JS1020TOK(oModel)
Local lRet:=.T.

If Ascan(aWiz1,{|x| x[1] == .T.}) == 0
	MsgStop(STR0011 )
	lRet:=.F.
Endif

If lRet
	ConfirmSxe()
Else
	RollBackSE()
Endif		
Return lRet
//-----------------------------------------
Function JS1020COM(oModel)
Local nCli:=0
Local nPF:=0

If oModel:GetOperation() == 3
	RecLock("NZY", .T. )  
	NZY->NZY_FILIAL  :=xFilial("NZY") 
	NZY->NZY_COD    := M->NZY_COD
	NZY->NZY_DESC   := M->NZY_DESC
	NZY->NZY_CODUSR := M->NZY_CODUSR
	NZY_USRNAM      := M->NZY_USRNAM
	
	cPF:=""
	For nPF:=1 To Len(aWiz1)
		If aWiz1[nPF][1]
			If Len(cPF) > 1
				cPF+=","
			Endif	
		cPF+="'"+aWiz1[nPF][2]+"'"
		Endif	
	Next
	NZY->NZY_RESTPF:=cPF
	MSUNLOCK()
	
ElseIf oModel:GetOperation() == 4
	RecLock("NZY", .F. )                                   
	NZY->NZY_DESC := IIF(EMPTY(M->NZY_DESC),NZY->NZY_DESC,M->NZY_DESC)
	cPF:=""
	For nPF:=1 To Len(aWiz1)
		If aWiz1[nPF][1]
			If nPF > 1
				cPF+=","
			Endif	
		cPF+="'"+aWiz1[nPF][2]+"'"
		Endif	
	Next
	NZY->NZY_RESTPF:=cPF
	MSUNLOCK()
	
ElseIf oModel:GetOperation() == 5
	RECLOCK("NZY", .F. )
	NZY->(DBDELETE())
	MSUNLOCK()
Endif
Return .T.

Static Function ApSxVerChk(lChkTudo,aAlias,oLbx,oChk)
Local nI               
Local nCount := 0   
Local nSize

nSize := len(aAlias)

For nI := 1 to nSize
	If !aAlias[nI,1] 
		nCount++
	EndIf
Next                                             

If nCount > 0
	lChkTudo := .F.
Else
	lChkTudo := .T.
EndIf
oLbx:Refresh()
oChk:Refresh()                                      
Return lChkTudo


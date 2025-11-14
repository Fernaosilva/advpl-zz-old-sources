#INCLUDE "JS1A010.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'   
#include "rwmake.ch"

Function JS1A010()
Private oBrowse
Private aWiz1 := {}

If !VerSenha(2)
   	Help(2,STR0001,STR0002,STR0003) //"SEMPERM"###"Usuario sem acesso a rotina"###"Entre em contato com o administrador do sistema"
	Return
Endif            

/*DbSelectArea("SA1") 
nCount := SA1->(RecCount())
IF nCount < 1
	Help(2,'','Não há Clientes cadastrados no sistema.','Efetue o cadastro do Cliente.')
	Return 
	SA1->(DbCloseArea())
Endif	*/

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'NZZ' )
oBrowse:SetDescription( 'Restrições' )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title 'Pesquisar'  Action 'PesqBrw'         OPERATION 1 ACCESS 0
ADD OPTION aRotina Title 'Visualizar' Action 'VIEWDEF.JS1A010' OPERATION 2 ACCESS 0
ADD OPTION aRotina Title 'Incluir'    Action 'VIEWDEF.JS1A010' OPERATION 3 ACCESS 0
ADD OPTION aRotina Title 'Alterar'    Action 'VIEWDEF.JS1A010' OPERATION 4 ACCESS 0
ADD OPTION aRotina Title 'Excluir'    Action 'VIEWDEF.JS1A010' OPERATION 5 ACCESS 0

Return aRotina


//-------------------------------------------------------------------
Static Function ModelDef()

Local oStruNZZ := FWFormStruct( 1, 'NZZ', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel

oModel := MPFormModel():New( 'JS1A010M', /*bPreValidacao*/,{|oX|JS1010TOK(oX)} /*bPosValidacao*/,{|oX|JS1010COM(oX)}/*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'NZZMASTER', /*cOwner*/, oStruNZZ )
oModel:SetDescription( STR0004 ) //'Cadastro de Restrições'
//oModel:GetModel( 'NZZMASTER' ):SetDescription( STR0005 ) //'Dados da restrição'     

Return oModel


//-------------------------------------------------------------------
Static Function ViewDef()

Local oStruNZZ := FWFormStruct( 2, 'NZZ' )
Local oModel   := FWLoadModel( 'JS1A010' )
Local oView   
Local oPanel1

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'VIEW_NZZ', oStruNZZ, 'NZZMASTER' )
oView:CreateHorizontalBox( 'EMCIMA' , 10 )
oView:CreateHorizontalBox( 'EMBAIXO', 90 )
oView:SetOwnerView( 'VIEW_NZZ', 'EMCIMA'   )
oView:EnableTitleView( 'VIEW_NZZ' )


// Acrescenta um objeto externo ao View do MVC
// AddOtherObject(cFormModelID,bBloco)
// cIDObject - Id
// bBloco    - Bloco chamado evera ser usado para se criaros objetos de tela externos ao MVC.

oView:AddOtherObject("OTHER_PANEL", {|oPanel1| JS1A010_JW(oPanel1,oModel)})//adiciona um objeto na view. no exemplo botão
oView:SetOwnerView("OTHER_PANEL",'EMBAIXO')
oView:SetCloseOnOk({|| .T.})
Return oView

Function JS1A010_JW(oPanel1,oModel)  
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
	oModel:GetModel( 'NZZMASTER' ):DiffuseVoid()
ENDIF	
oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

aWiz1:={}
cQryJW:="SELECT X5_CHAVE, X5_DESCRI FROM "+RetSqlname('SX5')+" SX5 WHERE X5_FILIAL = '" +xFilial("SX5")+"' AND SX5.D_E_L_E_T_ = ' '"
		cQryJW+=" AND X5_TABELA = 'JW' ORDER BY X5_CHAVE"
	
cQryJW := ChangeQuery(cQryJW)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryJW),"_JW",.T.,.F.)

dbSelectArea("_JW")  	   
DBGOTOP()

WHILE !EOF()
	AADD(aWiz1,{.F., _JW->X5_CHAVE, RTRIM(_JW->X5_DESCRI)})
	dbSkip()
EndDo	

If !INCLUI
	For nX:=1 to Len(aWiz1)
		If (aWiz1[nX][2]) $ NZZ->NZZ_RESTJW
			aWiz1[nX][1]:=.T.
		Endif
	Next
Endif

DbCloseArea("_JW")

oFont := TFont():New('Arial',,16,.T.,.T.)
oSay:= TSay():New(01,01,{||'Selecione os Assuntos Jurídicos que o perfil terá acesso.'},oPanel1,,oFont)
	
@ 025,40 LISTBOX oLbxWiz1 FIELDS HEADER "",STR0006,STR0011  SIZE 300, 320 ON DBLCLICK (aWiz1[oLbxWiz1:nAt,1] := !aWiz1[oLbxWiz1:nAt,1],If(!aWiz1[oLbxWiz1:nAt,1],lChkTWiz1 := .F., ),oLbxWiz1:Refresh(.f.),ApSxVerChk(@lChkTWiz1,@aWiz1,@oLbxWiz1,@oChkTWiz1)) OF oPanel1 PIXEL  //"Código"###"Descrição"
oLbxWiz1:SetArray(aWiz1)
oLbxWiz1:bLine := {|| {If(aWiz1[oLbxWiz1:nAt,1],oOK1,oNO1),aWiz1[oLbxWiz1:nAt,2],aWiz1[oLbxWiz1:nAt,3]}}
oLbxWiz1:bRClicked := { || AEVAL(aWiz1,{|x|x[1]:=!x[1]}),oLbxWiz1:Refresh(.F.) }
@ 351, 50 CHECKBOX oChkTWiz1 VAR lChkTWiz1 PROMPT STR0012 SIZE 62, 10 OF oPanel1 PIXEL //"Marcar Todos"
oChkTWiz1:blClicked := {|| AEval( aWiz1,{|x,y| x[1] := lChkTWiz1 , If(lChkTWiz1, (lChkIWiz1 := .F.,oChkIWiz1:Refresh()), )})}    
@ 351, 200 CHECKBOX oChkIWiz1 VAR lChkIWiz1 PROMPT STR0010 SIZE 62, 10 OF oPanel1 PIXEL //"Inverter Marca"
oChkIWiz1:blClicked := {|| AEval( aWiz1,{|x,y| x[1] := !x[1]}), lChkTWiz1 := (Ascan(aWiz1,{|x|!x[1]}) == 0), oChkTWiz1:Refresh()}   

Return

Function JS1010TOK(oModel)
Local lRet:=.T.


If Ascan(aWiz1,{|x| x[1] == .T.}) == 0
	MsgStop(STR0014) //'Por favor selecione pelo menos um Assunto juridico para criação da Restrição.'
	lRet:=.F.
Endif

If lRet
	ConfirmSxe()
Else
	RollBackSE()
Endif		
Return lRet
//-----------------------------------------
Function JS1010COM(oModel)
Local nCli:=0
Local nJw:=0

If oModel:GetOperation() == 3
	RecLock("NZZ", .T. )  
	NZZ->NZZ_FILIAL  :=xFilial("NZZ") 
	NZZ->NZZ_COD  := M->NZZ_COD
	NZZ->NZZ_DESC := M->NZZ_DESC
	
	cJW:=""
	For nJW:=1 To Len(aWiz1)
		If aWiz1[nJW][1]
			If Len(cJW) > 1
				cJW+=","
			Endif	
		cJW+="'"+aWiz1[nJW][2]+"'"
		Endif	
	Next
	NZZ->NZZ_RESTJW:=cJW
	MSUNLOCK()
	
ElseIf oModel:GetOperation() == 4
	RecLock("NZZ", .F. )                                   
	cDesc:=M->NZZ_DESC
	NZZ->NZZ_DESC := IIF(EMPTY(cDesc),NZZ->NZZ_DESC,cDesc)
	cJW:=""
	For nJW:=1 To Len(aWiz1)
		If aWiz1[nJW][1]
			If nJW > 1
				cJW+=","
			Endif	
		cJW+="'"+aWiz1[nJW][2]+"'"
		Endif	
	Next
	NZZ->NZZ_RESTJW:=cJW
	MSUNLOCK()
	
ElseIf oModel:GetOperation() == 5
	RECLOCK("NZZ", .F. )
	NZZ->(DBDELETE())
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

//-----------------------------------
Function JS1Refresh(oLbxWiz1)
oLbxWiz1:SetArray(aWiz1)
oLbxWiz1:Refresh()
Return
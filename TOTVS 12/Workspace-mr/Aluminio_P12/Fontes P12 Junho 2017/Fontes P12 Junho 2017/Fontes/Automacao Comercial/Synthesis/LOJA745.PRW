#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH" 
#INCLUDE "LOJA745.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA745
Rotina para tratamentos ao cadastrar o usuario - Vendedor e Perfil
    
@author Leandro.Moura
@since 28/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LOJA745(cUser, cCaixa)

Local aArea	   		:= GetArea()		// Armazena ultima area utilizada
Local cWSName		:= "WSBRIDGE"
Local cOrdem		:= "14"	
Local cMetodo		:= "EXECUTE"
Local cMsgProc		:= ""  
Local cTienda		:= ""
Local nX			:= 0
Local nEmpProc		:= 0
Local aEmps         := {}
Local aCfgIni       := {}

Private cCadastro	:= OemtoAnsi(STR0001) //"Atualiza‡„o de Vendedores"
Private xAuto		:= Nil
Private cCodUsr		:= ""		//Cod. do usuario
Private cCodCx      := ""

cCodUsr := cUser              
cCodCx  := cCaixa
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao da tabela intermediaria MF3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJ742Emps("LOJA745",cEmpAnt,cFilAnt,@nEmpProc,@aEmps,"A",@aCfgIni)

For nX := 1 to Len(aCfgIni)
	
	If Empty(aCfgIni[nX])
		Loop
	EndIf
	
	cTienda := SubStr(aCfgIni[nX],13,2) 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grava tabela intermediaria MF3 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Lj742GMF3(cWSName,cOrdem,cMetodo,"","",cCodUsr,@cMsgProc,"A",dDataBase,cTienda)         
		Aviso(STR0002 , cMsgProc ,{"OK"}) //"Atenção!"   
		Loop
	EndIf                                     

Next nX

FWExecView (STR0003, "LOJA758A", MODEL_OPERATION_INSERT,/*oDlg*/ , {||.T.},/*bOk*/ , 50 /*nPercReducao*/ ,/*aEnableButtons*/ , {||.T.}/*bCancel*/ ) //'Perfil'

MsgAlert(STR0004) //"Para a integracao Synthesis eh necessario que seja cadastrado um vendedor para este usuario."
//Chama funcao para inclusao de vendedor
A040Inclui("SA3",1,3)


RestArea(aArea)

Return  

//-------------------------------------------------------------------
/*{Protheus.doc} LJ745Prf
Rotina para tratamentos no model para inclusao do perfil

@param	oModel	Model MVC
    
@author Leandro.Moura
@since 28/05/2014
@version P11.80
*/
//-------------------------------------------------------------------
Function LJ745Prf(oModel)

Local aArea		:= GetArea()						// Armazena ultima area utilizada
Local cTpDePr	:= "PERFIL"							// Informa o tipo do De-Para
Local lLOJA745	:= IsInCallStack("LOJA745")			// Informa se foi chamado pela rotina LOJA745
Local oViewAtu	:= FWViewActive()					// Obtem a view ativa
Local lPerfil	:= .F.								// Informa se eh de para de perfil de usuario

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se a opcao selecionada eh de perfil³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lPerfil := oViewAtu:nBrowseOpc == 5

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa os campos do model³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLOJA745
	oModel:LoadValue("MGAMASTER","MGA_TIPO",cTpDePr)
	oModel:LoadValue("MGAMASTER","MGA_PROTHE",AllTrim(cCodUsr))
ElseIf lPerfil
	oModel:LoadValue("MGAMASTER","MGA_TIPO",cTpDePr)
EndIf

RestArea(aArea)

Return
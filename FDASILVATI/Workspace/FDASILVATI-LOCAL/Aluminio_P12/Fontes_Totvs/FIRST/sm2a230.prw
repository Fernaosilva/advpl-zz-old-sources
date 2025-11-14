#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "sm2a230.ch" 
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A230()
Programa de manutecao de Cadastro de Clientes.
@author Rafael Machado
@since 12/12/2013
/*/
//-------------------------------------------------------------------

Function SM2A230()
Local oBrowse := FWMBrowse():New() 

//Abre o Video de Treinamento da rotina
M2A230Video(.F.)

oBrowse:SetAlias('SA1') 
oBrowse:SetDescription(STR0006)
oBrowse:SetFilterDefault("A1_CLIENTE == 'S'")
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
MenuDef
@author Rafael Machado
@since 12/12/2013
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local lAllMenu := FWIsAllMenu()
Local aRotina :={}  

If !lAllMenu
	oLicense := SmGetLicense()
EndIf

aAdd( aRotina, { STR0001   , "AxPesqui",  0, 1, 0, NIL } ) 
aAdd( aRotina, { STR0002   , "M1A010AxP", 0, 2, 0, NIL } ) 
aAdd( aRotina, { STR0003   , "M1A010AxP", 0, 3, 0, NIL } ) 
aAdd( aRotina, { STR0004   , "M1A010AxP", 0, 4, 0, NIL } )
aAdd( aRotina, { STR0009   , "M2A230Video(.T.)", 0, 4, 0, NIL})
aAdd( aRotina, { STR0010   , "M2A230UMOV()", 0, 4, 0, NIL } )

If lAllMenu .Or. IsInCallStack("SM4M400")
	aAdd( aRotina, { STR0007   , "M4M400PVen", 0, 6, 0, NIL } )
	aAdd( aRotina, { STR0008   , "M4M010Inc", 0, 3, 0, NIL } )
EndIf

If lAllMenu .Or. !IsInCallStack("SM4M400")
	aAdd( aRotina, { STR0005   , "M1A010Exc", 0, 5, 0, NIL } ) 
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A230Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A230Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0006, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/YF6C_bZaB3A"},;
			{"SHARE","http://www.youtube.com/watch?v=YF6C_bZaB3A"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A230UMOV()
Atualiza campo flag da Mobilidade e PDV

@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A230UMOV(cMob, nTipo)
Local oLicense   := SmGetLicense()
Local lHasMobi   := oLicense:GetMaxMobi() > 0
Local lHasPDV    := SmPDV()
Local nI         := 0
Local nRecno     := 0
Local aArea      := GetArea()
Local oTH        := TableHash():New("SA1")
Local aRecno     := {}
Local aPergs     := {}
Local aClientes  := {}
Local bCond
Local bGrv
Local cModulo
Local cMensagem
Local lCall

Default cMob       := ""
Default nTipo      := 1

If !lHasPDV .And. !lHasMobi
	MsgInfo("Este ambiente não possui nenhuma integração.")
Else
	aPergs     := {;
						"PESSOA" ;
					,	"A1_EST" ;
					,	"A1_MUN" ;
						}
						
	aClientes  := oTH:DoFilter(aPergs, GetCols(), "CLIENTE == 'S' .And. VEND != 'S'", 1 ;
						, cFilAnt+FunName()+"Clientes" ;
						, "Selecione os Clientes")
	lCall := .F.					
	If lHasMobi .Or. nTipo == 1
		
		nTipo := 1
		cModulo := "Mobilidade"
		cMensagem := ", fazendo-os ficar disponíveis para lançamento de orçamentos no celular"
		bCond := {|| SA1->A1_UMOVME == "1"}
		bGrv := {|cMob| IIf(cMob != "2", SA1->A1_UMOVME  := "1", ), SA1->A1_UMOVATV := cMob }
		Processa( {|| lCall := fProcCli(aClientes, cMob, cModulo, cMensagem, bCond, bGrv, @aRecno)}, "Processando...", "Aguarde...")

	EndIf
	
	If lHasPDV .Or. nTipo == 3
		
		nTipo := 1
		cModulo:= "PDV"
		cMensagem := ""
		bCond := {|| SA1->A1_IPDV == "1"}
		bGrv := {|cMob| IIf(cMob != "2", SA1->A1_IPDV  := "1", ), SA1->A1_IPDVATV := cMob }
		Processa( {|| lCall := fProcCli(aClientes, cMob, cModulo, cMensagem, bCond, bGrv, @aRecno)}, "Processando...", "Aguarde...")

	EndIf

	If lCall
		Sm010Integra("SA1", aRecno, GetMV("MV_UMOVMAN"), .T., .T.)
	EndIf
EndIf

RestArea( aArea )

Return

/*/{Protheus.doc} fProcCli
Efetua a gravação dos registros para serem integrados.

@author Janaina de Jesus
@since 22/10/2015
@version 1.0

@param aProdutos, array, contem os produtos selecionados para integração.
@param cMob, caracter, indica 1 para ativo e 2 para inativar produto na integração
@param cMobilidade, caracter, informa o modulo que está integrando.
@param cMensagem, caracter, mensagem para ser apresentada na itnegração.
@param bCond, bloco de codigo, bloco que valida a integração.
@param bGrv, bloco de codigo, bloco que contem a validação para inativar ou inativar o produto.  
@param aRecno, array, contém os registros alterados para integração

@return boolean, Verdadeiro ou Falso.
/*/
Function fProcCli(aClientes, cMob, cModulo, cMensagem, bCond, bGrv, aRecno)
Local oActions
Local nI
Local nX
Local nRecno     := 0
//Local aArea      := GetArea() Não pegar/restaurar area, pois precisamos do registro posicionado após execusação dessa função
Local lEncontrou := .F.

If Len(aClientes) > 0
	If Empty(cMob)
		oActions   := SmActions():New(cModulo)
		oActions:AddAction("Ativar para uso no(a) " + cModulo, {|| cMob := "1" })
		oActions:AddAction("Inativar o uso no(a) " + cModulo, {|| cMob := "2"})
		oActions:Execute("Agora escolha a ação que será tomada nos registros selecionados. Você pode ativar eles no(a)" + cModulo + cMensagem)
	EndIf
	If !Empty(cMob)
		For nI := 1 to Len(aClientes)
			nRecno := aTail(aClientes[nI])	
			If Empty(aRecno)
				aAdd(aRecno, nRecno)
			Else
				For nX:= 1 To Len(aRecno)
					lEncontrou:= 	aRecno[nX]	== nRecno	
					If lEncontrou
						Exit
					EndIf
				Next nX
				If !lEncontrou
					aAdd(aRecno, nRecno)
				EndIf
			EndIf
			SA1->(DbGoto(nRecno))			
			//Se ambos forem iguais a um ou ambos diferentes de um, é necessário alterar o registros
			If cMob != "2" .Or. Eval(bCond)
				RecLock("SA1")
				Eval(bGrv, cMob)
				SA1->(MsUnLock())	 
			EndIf
		Next nI
	EndIf	
EndIf

//RestArea( aArea ) Não pegar/restaurar area, pois precisamos do registro posicionado após execusação dessa função

Return (Len(aRecno) > 0)

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber deste prw
	
@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols()

Return 	{;
				"PESSOA"		;
				,"NOME"	;
				,{"Registro", "Recno()", "", {0,0}} ; //cField, cValue, cTitle, cPicture, aTamanho
			}

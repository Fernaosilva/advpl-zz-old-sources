#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "plsa955.ch"
#include "PLSMGER.CH"
#include "COLORS.CH"
#include "TCBROWSE.CH"
#include "JPEG.CH"
#Include 'FWMVCDEF.CH'

//Define
#define TOT_DENTES 70
#define TOT_DENTDE 70 - 38
#define TOT_FACES 5

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³plsa955 ³ Autor ³  Anderson Tomé        ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Vidas                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

function plsa955()
Local oBrowse

// Instanciamento da Classe de Browse
oBrowse := FWMBrowse():New()

// Definição da tabela do Browse
oBrowse:SetAlias('BTS')

// Ajusta Sx3
AjustaSX3()




// Titulo da Browse
oBrowse:SetDescription('Vidas')




// Ativação da Classe
oBrowse:Activate()
Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef ³ Autor ³  Anderson Tomé        ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Vidas                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()
Local 	aSubMenu	:= {}
Private aRotina 	:= {}	

//Menu da rotina 
ADD OPTION aRotina TITLE 'Visualizar' 	ACTION 'VIEWDEF.PLSA955' OPERATION 2 ACCESS 0
ADD OPTION aRotina TITLE 'Incluir' 		ACTION 'VIEWDEF.PLSA955' OPERATION 3 ACCESS 0
ADD OPTION aRotina TITLE 'Alterar' 		ACTION 'VIEWDEF.PLSA955' OPERATION 4 ACCESS 0
ADD OPTION aRotina TITLE 'Excluir' 		ACTION 'VIEWDEF.PLSA955' OPERATION 5 ACCESS 0
ADD OPTION aRotina TITLE 'Imprimir' 	ACTION 'VIEWDEF.PLSA955' OPERATION 8 ACCESS 0
ADD OPTION aRotina TITLE 'Copiar' 		ACTION 'VIEWDEF.PLSA955' OPERATION 9 ACCESS 0

If ExistBlock("PL955INC")
   aSubMenu := ExecBlock("PL955INC",.F.,.F.)
   aadd(aRotina,{ aSubMenu[1]	, aSubMenu[2] , 0 , 2 , 0, Nil,Nil,Nil})
Endif

If SuperGetMv("MV_BIOCONF",,.T.) 
	AaDd (ARotina, { STR0024 , 'PLSA955BIO' , 0 , 4 , 0, Nil,Nil,Nil})
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ModelDef ³ Autor ³  Anderson Tomé        ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Vidas                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oModel // Modelo de dados que será construído
Local oStruBTSA := FWFormStruct( 1, 'BTS'/*, { |cCampo| PLSBTSCPA(cCampo) }*/ )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('PLSA955', /*bPreValidacao*/, { || PLSA955POS( oModel ) } ,/*bCommit*/ , /*bCancel*/ )

// Adiciona ao modelo um componente de formulário
oModel:AddFields( 'BTSMASTER' ,             /*cOwner*/, oStruBTSA ) 

// Adiciona a descrição do Modelo de Dados
oModel:SetDescription( 'Cadastro de Vidas' )

// Adiciona a descrição do Componente do Modelo de Dados
oModel:GetModel( 'BTSMASTER' ):SetDescription( 'Cadastro de Vidas' )

// Retorna o Modelo de dados
Return oModel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ViewDef ³ Autor ³  Anderson Tomé        ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Vidas                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ViewDef()
Local oView
Local oModel 	:= FWLoadModel( 'PLSA955' )
Local oStruBTS	:= FWFormStruct( 2, 'BTS', )



// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado na View
oView:SetModel( oModel )

// Adiciona no nosso View um controle do tipo formulário
oView:AddField( 'VIEW_BTS', oStruBTS, 'BTSMASTER' )



// Criar "box" Principal para receber algum elemento da view
oView:CreateHorizontalBox( 'TELA'  , 100 )

// Cria Folder na view
oView:CreateFolder( 'PASTAS', 'TELA' )

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'GERAL'  , 100,,, 'PASTAS' )


//Cria botão
oView:AddUserButton('Foto' , "", {|| PLSA955FOTO(oModel)  } )

// Retorna o objeto de View criado
Return oView

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955POS ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valid Bloco Pós do Cadastro de Vidas                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSA955POS(oModel)

Local oModelBTSA := oModel:GetModel( 'BTSMASTER' )
Local lRet 		:= .T.
Local nOperation:= oModel:GetOperation()
Local cNome  	:= oModelBTSA:GetValue('BTS_NOMUSR')
Local cNasc  	:= oModelBTSA:GetValue('BTS_DATNAS')
Local cEsCiv 	:= oModelBTSA:GetValue('BTS_ESTCIV')
Local lEstCiv	:= !(EmpTy(GetSx3Cache('BTS_ESTCIV', 'X3_OBRIGAT'))) //Caso o estado civil não seja obrigatório, não obrigo a preencher

//verifico pois podem estar vindo da inclusão de fotos e commit não valida campos obrigatorios 
If empty(cNome) .Or. empty(cNasc) .Or. (empty(cEsCiv) .AND. lEstCiv)
	Return .F.
Endif

Do case

	// Inclusão
  	Case nOperation == MODEL_OPERATION_INSERT
  		lRet := PLSA955IN() .and. PLS955Obg('I')
  		
  	// Exclusão
	case nOperation == MODEL_OPERATION_DELETE 
		lRet := PLSA955EXC()
	
	//Alteração
	Case nOperation == MODEL_OPERATION_UPDATE 
	   lRet := PLS955Obg('A') .and. PLSA955ALT() 
	   
	OtherWise
		lRet := .T.
EndCase
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955FOTO ³ Autor ³  Anderson Tomé    ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusão de Foto na Vida                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSA955FOTO(oModel)
Local lRet 			:= .T.
Local nOperation 		:= oModel:GetOperation()
Local oView 			:= FWViewActive()
Local lFoto			:= .F.	

// Verifico se e inclusão ou alteração para não permitir a tentativa de inclusaõ de fotos
If nOperation == 3 .Or. nOperation == 4 
	
	//Caso se cancelada a inclusão volta falso 
	 lFoto:= HS_CapFoto(M->BTS_MATVID, oView, "M->BTS_BITMAP",nil)
	 lRet := lFoto
	 
Else
	// Caso seja só vizualização ou exclusão
	Return lRet 
	
Endif

//Verifico se não foi cancelada ou erro 
If lFoto 

	//Colocando o valor da foto vindo do HSP
	oModel:SetValue( "BTSDetail1", "BTS_BITMAP", Alltrim(M->BTS_BITMAP) ) 
	
	//Refresh do Oview para mostrar a foto
	oView:Refresh() 
	
	If  nOperation <> 3  .and. (lRet := PLSA955POS(oModel))
	
		 //Realiza o Commit para a Gravação do model
		lRet := FwFormCommit(oModel) 
	
	Endif
	
	// Caso o passe pela validação do PLSA955POS e o commit seja correto
	If lRet
	
		//Apresenta Mensagem caso tenha ocorrido certo o Commit
		ApMsgInfo( 'Imagem Cadastrada no Beneficiario com sucesso.' ) 
	
	Endif
	
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Plsa955Pic ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Plsa955Pic()
Local cPict

	If !Empty(M->BTS_TIPPES)
 		cPict := PicPes(M->BTS_TIPPES)
 	Else
 		cPict := PicPes("F")
 	EndiF

Return cPict

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955EXC ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Exclusão e integração GH                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA955EXC()
Local lEspelhar:=GetNewPar("MV_INTBTGB",.F.)
Local lRet :=.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de Exclusão dos dados nas Tabelas de Gestão Hospitalar            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BA1->(DbSetorder(7))
If !BA1->(MsSeek(xFilial("BA1")+BTS->BTS_MATVID))
	If lEspelhar
		DbSelectarea ("GBH")
		GBH->(DbSetOrder(8))
		If GBH->(MsSeek(xFilial("GBH")+BTS->BTS_MATVID))
			iF FS_VldExc(GBH->GBH_CODPAC)//Chama a Validação do HSP verificando se Registro pode ser Sincronizado
				DbSelectarea ("BBL")
				BBL->(DbSetOrder(2))
				If BBL->(MsSeek(xFilial("BBL")+"PLSA955   "+"BTS"+"GBH"))
					RecLock("GBH", .F.)
					DbDelete()
					MsUnlock()
				Else
					If GetNewPar("MV_PLSMSGS","1") == "1"
						MsgAlert(OemtoAnsi(STR0029)) //"Arquivo de sincronismo entre BTS x GBH nao esta integro. Verifique!"
					Endif
				Endif
			eLSE
				lRet := .F.
			Endif
		Endif
	Endif
Else
	Help( ,, 'HELP',, STR0033, 1, 0)
	lRet := .F.
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955IN ³ Autor ³  Anderson Tomé      ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida Inclusão e integração GH                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSA955IN()
Local lEspelhar:=GetNewPar("MV_INTBTGB",.F.)
local lNovGBH:=.F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Antes de Espelhar vou verificar Função  padrão de Validação  do Cadast. paciente		          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lEspelhar
		If  ! Empty(BTS->BTS_MATVID)
			DbSelectarea ("GBH")
			GBH->(DbSetOrder(8))
			lNovGBH := (GBH->(MsSeek(xFilial("GBH")+BTS->BTS_MATVID)))
		Else
			lNovGBH := .T.
		Endif

		If  ! lNovGBH
			DbSelectarea ("BBL")
			BBL->(DbSetOrder(2))
			If 	BBL->(MsSeek(xFilial("BBL")+"PLSA955   "+"BTS"+"GBH"))
				RecLock("GBH", .T.)
				GBH->GBH_FILIAL := xFilial("GBH")
				GBH->GBH_CODPAC := GETSX8NUM("GBH","GBH_CODPAC")
				GBH->GBH_MATVID	:=BTS->BTS_MATVID

				Do Case
					Case BTS->BTS_SEXO  == "1"
						GBH->GBH_SEXO:="0"
					Case BTS->BTS_SEXO == "2"
						GBH->GBH_SEXO:= "1"
				EndCase

				Do Case
					Case BTS->BTS_ESTCIV  == "C"
						GBH->GBH_ESTCIV :="0"
					Case BTS->BTS_ESTCIV == "S"
						GBH->GBH_ESTCIV:= "1"
					Case  BTS->BTS_ESTCIV== "D"
						GBH->GBH_ESTCIV:= "2"
					Case  BTS->BTS_ESTCIV== "M"
						GBH->GBH_ESTCIV:= "3"
					Case  BTS->BTS_ESTCIV== "V"
						GBH->GBH_ESTCIV:= "4"

				EndCase

				Replace GBH->GBH_USRCAD	With cUserName
				Replace GBH->GBH_LOGARQ	With HS_LOGARQ()
				PlsSinc("PLSA955   ","BTS","GBH",.T.)
				MsUnlock()

			Else
				If GetNewPar("MV_PLSMSGS","1") == "1"
					MsgAlert(OemtoAnsi(STR0029)) //"Arquivo de sincronismo entre BTS x GBH nao esta integro. Verifique!"
				Endif
			Endif

		Endif

	Endif

RETURN(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955Bio ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Biometria                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA955Bio()

	PLSBIOMET("BTS",BTS->BTS_MATVID)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLS955Obg ³ Autor ³  Anderson Tomé      ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS955Obg(cOpcPE)
Local lGrava  := .T.
Local lRet	  := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa P.E. para manter a integridade com o Call Center            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "PLS955GV" )
	lGrava := ExecBlock( "PLS955GV", .F., .F., {cOpcPE} )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente inclui se houver integridade com o call center    			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lGrava
	If cPaisLoc == "BRA" .And. Type("lPrim260") <> "U" .And. lPrim260 .And. M->BA1_INFANS = "1"
		If 	Empty(M->BTS_CEPUSR) .Or. Empty(M->BTS_ENDERE) .Or. Empty(M->BTS_NR_END) .Or.;
			Empty(M->BTS_BAIRRO) .Or. Empty(M->BTS_MUNICI) .Or. Empty(M->BTS_ESTADO)
			ApMsgAlert(STR0007) //"Preenchimento obrigatorio dos dados do endereco para usuario titular. Preencha os campos !"
			lRet :=  .F.
		Endif

	    If M->BTS_NACION > "20" .and. lRet
	    
	    	If Empty(M->BTS_DRGUSR)
				ApMsgAlert(STR0008) //"Preenchimento obrigatorio do RG usuario titular estrangeiro. Preencha o campo !"
				lRet :=  .F.
			Else
				lRet :=  .T.
			Endif
			
	    ElseIf lRet
			
			lRet :=  .t.
			
		Endif
	Else
		lRet :=  .T.
	Endif

	If M->BTS_IDADE >= GetNewPar("MV_PLSCPFM", 14)
		If  Empty(M->BTS_CPFUSR)
			Help( ,, 'HLPCPF',,STR0031, 1, 0 ) //"Preenchimento obrigatorio do CPF/CNPJ. Preencha o campo !"
			Return .F.				
		Else
			lRet := .T.			
		EndIf
	Endif
	
	If M->BTS_TIPEND == "1" .AND. (Empty(M->BTS_MUNRES) .OR. Alltrim(M->BTS_MUNRES) == '0')
		lRet := .F.
		ApMsgAlert(STR0032)
	EndIf
	

	If cOpcPE == "I" .And. Empty(M->BTS_BITMAP)
		BTS->(ConfirmSx8())
		BTS->(DbSetOrder(1))
		If BTS->(MsSeek(xFilial("BTS")+M->BTS_MATVID))
			lRet := MsgYesNo(STR0025)
		EndIf
	EndIf

Else
	lRet := .F.  
Endif

If lRet .And. SuperGetMV("MV_PLSHOMO",,.F.) .And. cOpcPE == "A"
	PLSAAtuTab("BTS",.F.,M->BTS_MATVID)
Endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PlsHomoni ³ Autor ³  Anderson Tomé      ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Homonimos                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PlsHomoni(cNomeUsu,cCpfUsu,cCrmUsu,cCnesUsu,cInsEst,cInsMun,dDatNasc,cAlias,cMatvid,Inclui)
Local	cSQL		:=""
Local	nPos		:= 0
Local	cAux		:= ""
Local	aDahomo		:={}
Local	nI			:=0
Local	adados		:={}
Local	aRes		:={}
Local	lRet		:=.t.
Local	lMatv		:=.F.
Local 	aSQL		:= {}
Local lAtuTab		:= .T.
Default cNomeUsu	:=""
Default cCpfUsu		:=""
Default cCrmUsu		:=""
Default cCnesUsu	:=""
Default cInsEst		:=""
Default cInsMun		:=""
Default dDatNasc	:=""
Default cMatvid		:=""

If Empty(cMatvid)
	lMatv:=.T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica  Atraves do Nome do usuario a possivel Existencia de Homonimos    ³
//³ `Para isto foi utilizado a Sequencia das Tres Primeiras letras do Nome     ³
//³  e Sobrenome do Paciente Retirando do Nome paciente os seguintes pseudonome³
//³  DA/DE/DI/DO/DU/JR/I/II/III/DOS/DAS/E/. 								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lMatv
	While (nPos := AT(" ", UPPER(cNomeUsu) +" ")) > 0 .and. !Empty(cNomeUsu)
		cAux   := Substr(UPPER(cNomeUsu), 1,nPos-1)
		cNomeUsu := UPPER(substr(cNomeUsu,nPos+1,len(cNomeUsu)))
		If !Empty(cAux) .and. !UPPER(cAux) $ "DA/DE/DI/DO/DU/JR/I/II/III/DOS/DAS/E/."
			Aadd(aDahomo,UPPER(Substr(cAux,1,3)))
		Endif
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realizando a Consulta de Possiveis  Homonimos na Tabela BTS Vidas        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "SELECT BTS_NOMUSR, BTS_DATNAS, BTS_CPFUSR, BTS_NUMECR, BTS_CNESPE, BTS_INSCES, "
cSQL += "BTS_INSCMU, BTS_SIGLCR, BTS_ESTACR, BTS_DTINSC, BTS_SIGCR2, BTS_ESTCR2, BTS_NUMCR2, "
cSQL += "BTS_DTINS2, BTS_MATVID, BTS_NOMRED, BTS_SEXO, BTS_ESTCIV, BTS_TIPPES, BTS_DRGUSR, "
cSQL += "BTS_CEPUSR, BTS_ENDERE, BTS_NR_END, BTS_COMEND, BTS_BAIRRO, BTS_MUNICI, BTS_ESTADO, "
cSQL += "BTS_TELEFO, BTS_DATNAS, BTS_DTINSC, BTS_NOMFAN, BTS_NUMFAX, BTS_PAGWEB, BTS_CODMUN, "
cSQL += "R_E_C_N_O_ Rec FROM " + RetSQLName("BTS") + " WHERE "
cSQL += "BTS_FILIAL = '" + xFilial("BTS") + "' "

If !lMatv
	If len(aDahomo) > 0
		For ni :=1 to len(aDahomo)
			If ni==1
				cSQL += " AND BTS_NOMUSR LIKE '" + AllTrim(aDahomo[ni]) + "%'  "
			Else
				cSQL += " AND BTS_NOMUSR LIKE '%" + AllTrim(aDahomo[ni]) + "%'  "
			Endif
		Next ni
	Endif
	If !Empty(dDatNasc)    // Se não tiver data de Nascimento não é filtrado
		cSQL += " AND BTS_DATNAS = '" + AllTrim(DTOS(dDatNasc)) + "'  "
	Endif
	If !Empty(cCpfUsu)    // Se não tiver Cpf não é filtrado
		aAdd(aSQL, " BTS_CPFUSR = '" + AllTrim(cCpfUsu) + "'  ")
	Endif
	If !Empty(cCrmUsu)    // Se não tiver Crm não é filtrado
		aAdd(aSQL, " BTS_NUMECR = '" + AllTrim(cCrmUsu) + "'  ")
	Endif
	If !Empty(cCnesUsu)    // Se não tiver CNES não é filtrado
		aAdd(aSQL, " BTS_CNESPE = '" + AllTrim(cCnesUsu) + "'  ")
	Endif
	If !Empty(cInsEst)    // Se não tiver InsEstadual não é filtrado
		aAdd(aSQL, " BTS_INSCES = '" + AllTrim(cInsEst) + "'  ")
	Endif
	If !Empty(cInsMun)    // Se não tiver InscMuni não é filtrado
		aAdd(aSQL, " BTS_INSCMU = '" + AllTrim(cInsMun) + "'   ")
	Endif
	If Len(aSQL) > 0
		cSQL += "AND ("
		For nI := 1 to Len(aSQL)
			cSQL += aSQL[nI]
			If nI < Len(aSQL)
				cSQL += " OR "
			EndIf
		Next nI
		cSQL += ")"
	EndIf
Else
	cSQL += " AND BTS_MATVID = '" + AllTrim(cMatvid) + "'  "
Endif
cSQL += " AND D_E_L_E_T_ = ' ' "

cSQL := ChangeQuery(cSQL)
dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"TrbBTS",.F.,.T.)

If ! TrbBTS->(Eof())

	aadd(adados,{TrbBTS->BTS_NOMUSR ,TrbBTS->BTS_DATNAS ,TrbBTS->BTS_CPFUSR  ,TrbBTS->BTS_NUMECR ,;
				 TrbBTS->BTS_CNESPE ,TrbBTS->BTS_INSCES ,TrbBTS->BTS_INSCMU })

	cMatvid := TrbBTS->BTS_MATVID
Endif
TrbBTS->(DbCloseArea())


If lMatv
	lAtuTab := PLSAAtuTab(cAlias,Inclui,cMatvid)
	Return(lAtuTab)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe em Tela possiveis Homonimos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(adados)
	aRes:=PLSCRIGEN(adados,{ {"Nome","@C",TamSx3("BTS_NOMUSR")[1]},{"DataNasc","@D",TamSx3("BTS_DATNAS")[1]},{"CPF","@C",TamSx3("BTS_CPFUSR")[1]},{"CRM","@C",TamSx3("BTS_NUMECR")[1]},{"CNES","@C",TamSx3("BTS_CNESPE")[1]},{"Ins.Est","@c",TamSx3("BTS_INSCES")[1]},{"Ins.Muni","@D",TamSx3("BTS_INSCMU")[1]} },"Homonimos na Tabela de Vidas")
	If aRes[1]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se confirmou o Homonimo Realiza aTualização da Tabela                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PLSAAtuTab(cAlias,Inclui,cMatvid)
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se não Confirmado o Homonimo Sistema Gera Uma Nova Vida na BTS           ³
	//³ Conforme Alias Passado BAU/BK6/SA2/BB0						             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PLSA955Vid(cAlias)
Endif

Return(lret)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSAAtuTab ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function PLSAAtuTab(cAlias,Inclui,cMatvid)
LOCAL nI        := 0
LOCAL nJ        := 0
LOCAL aAlias 	:= {"BTS","SA2","BK6","BB0","BAU"}
LOCAL aArea     := GetArea()
LOCAL lAtuTab   := .T.
Local cSQLBid 	:=""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Inclusao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If Inclui .Or. (!Inclui .And. Empty(&("M->"+IIF(cAlias =="SA2","A2",cAlias)+"_MATVID")))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona na Vida							                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BTS->(dbsetorder(1))//Filial + MATVID
	BTS->(dbseek (xFilial("BTS")+cMatvid))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Realiza a Atualizacao da Tabela em Memoria	                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:= 1 To &(cAlias+"->( fCount() )")

		cCpoAlias := &(cAlias)->( Field(nI) )

		If !SubStr(cCpoAlias,4,Len(cCpoAlias)) $ "_FILIAL,_CODIGO,_CODBB0,_CODBK6,_COD,_LOJA"

			cCpoBTS := StrTran(cCpoAlias, IIF(cAlias =="SA2","A2",cAlias), "BTS")
			If &( "BTS->(FieldPos('"+cCpoBTS+"'))" ) > 0 .And. !Empty( &("BTS->"+cCpoBTS) )
				&("M->"+cCpoAlias) := &("BTS->"+cCpoBTS)
			EndIf

		EndIf
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica outros campos 						                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(BTS->BTS_NOMUSR)
		&("M->"+IIF(cAlias =="SA2","A2",cAlias)+"_NOME" ) := BTS->BTS_NOMUSR
	Endif

	If cAlias =="SA2"

		If !Empty(BTS->BTS_NOMRED)
			M->A2_NREDUZ  := BTS->BTS_NOMRED
		Endif
		If !Empty(BTS->BTS_TIPPES)
			M->A2_TIPO    := BTS->BTS_TIPPES
		Endif
		If !Empty(BTS->BTS_DRGUSR)
			M->A2_PFISICA := BTS->BTS_DRGUSR
		Endif
		If !Empty(BTS->BTS_CEPUSR)
			M->A2_CEP     := BTS->BTS_CEPUSR
		Endif
		If !Empty(BTS->BTS_ENDERE)
			M->A2_END     := BTS->BTS_ENDERE
		Endif
		If !Empty(BTS->BTS_CODMUN)
			M->A2_COD_MUN := BTS->BTS_CODMUN
		Endif
		If !Empty(BTS->BTS_COMEND)
			M->A2_ENDCOMP := BTS->BTS_COMEND
		Endif
		If !Empty(BTS->BTS_MUNICI)
			M->A2_MUN     := BTS->BTS_MUNICI
		Endif
		If !Empty(BTS->BTS_ESTADO)
			M->A2_EST	  := BTS->BTS_ESTADO
		Endif
		If !Empty(BTS->BTS_TELEFO)
			M->A2_TEL     := BTS->BTS_TELEFO
		Endif
		If !Empty(BTS->BTS_NUMFAX)
			M->A2_FAX     := BTS->BTS_NUMFAX
		Endif
		If !Empty(BTS->BTS_PAGWEB)
			M->A2_HPAGE	  := BTS->BTS_PAGWEB
		Endif
		If !Empty(BTS->BTS_CPFUSR)
			M->A2_CGC     := BTS->BTS_CPFUSR
		Endif
		If !Empty(BTS->BTS_NUMECR)
			M->A2_CONREG  := BTS->BTS_NUMECR
		Endif
		If !Empty(BTS->BTS_INSCES)
			M->A2_INSCR   := BTS->BTS_INSCES
		Endif
		If !Empty(BTS->BTS_INSCMU)
			M->A2_INSCRM  := BTS->BTS_INSCMU
    	Endif
    ElseIf cAlias =="BK6"
	   	If !Empty(BTS->BTS_CPFUSR)
		   	M->BK6_CGC   	:= BTS->BTS_CPFUSR
		Endif
		If !Empty(BTS->BTS_NUMECR)
			M->BK6_CONREG	:= BTS->BTS_NUMECR
		Endif
		If !Empty(BTS->BTS_SIGLCR)
			M->BK6_SIGLA 	:= BTS->BTS_SIGLCR
		Endif
		If !Empty(BTS->BTS_ESTACR)
			M->BK6_ESTCR 	:= BTS->BTS_ESTACR
		Endif
		If !Empty(BTS->BTS_TELEFO)
			M->BK6_TEL  	:= BTS->BTS_TELEFO
		Endif
	ElseIf cAlias =="BB0"
		If !Empty(BTS->BTS_CPFUSR)
			M->BB0_CGC		:= BTS->BTS_CPFUSR
		Endif
		If !Empty(BTS->BTS_NUMECR)
			M->BB0_NUMCR 	:= BTS->BTS_NUMECR
		Endif
		If !Empty(BTS->BTS_SIGLCR)
			M->BB0_CODSIG 	:= BTS->BTS_SIGLCR
		Endif
		If !Empty(BTS->BTS_CEPUSR)
			M->BB0_CEP	    := BTS->BTS_CEPUSR
		Endif
		If !Empty(BTS->BTS_NR_END)
			M->BB0_NUMERO	:= BTS->BTS_NR_END
		Endif
		If !Empty(BTS->BTS_COMEND)
			M->BB0_COMPLE	:= BTS->BTS_COMEND
		Endif
		If !Empty(BTS->BTS_MUNICI)
			M->BB0_CIDADE	:= BTS->BTS_MUNICI
		Endif
		If !Empty(BTS->BTS_ESTADO)
			M->BB0_UF	    := BTS->BTS_ESTADO
		Endif
		If !Empty(BTS->BTS_ESTACR)
			M->BB0_ESTADO	:= BTS->BTS_ESTACR
	    Endif
	ElseIf cAlias =="BAU"
		If !Empty(BTS->BTS_DATNAS)
			M->BAU_NASFUN	:= BTS->BTS_DATNAS
		Endif
		If !Empty(BTS->BTS_CPFUSR)
			M->BAU_CPFCGC	:= BTS->BTS_CPFUSR
		Endif
		If !Empty(BTS->BTS_NUMECR)
			M->BAU_CONREG	:= BTS->BTS_NUMECR
		Endif
		If !Empty(BTS->BTS_CNESPE)
			M->BAU_CNES		:= BTS->BTS_CNESPE
		Endif
		If !Empty(BTS->BTS_INSCES)
			M->BAU_INSCR 	:= BTS->BTS_INSCES
		Endif
		If !Empty(BTS->BTS_INSCMU)
			M->BAU_INSCRM	:= BTS->BTS_INSCMU
		Endif
		If !Empty(BTS->BTS_ESTACR)
			M->BAU_ESTCR 	:= BTS->BTS_ESTACR
		Endif
		If !Empty(BTS->BTS_NUMCR2)
			M->BAU_CONRE2 	:= BTS->BTS_NUMCR2
		Endif
		If !Empty(BTS->BTS_NOMRED)
			M->BAU_NREDUZ 	:= BTS->BTS_NOMRED
		Endif
		If !Empty(BTS->BTS_TIPPES)
			M->BAU_TIPPE  	:= BTS->BTS_TIPPES
		Endif
		If !Empty(BTS->BTS_DRGUSR)
			M->BAU_RG     	:= BTS->BTS_DRGUSR
		Endif
		If !Empty(BTS->BTS_CEPUSR)
			M->BAU_CEP    	:= BTS->BTS_CEPUSR
		Endif
		If !Empty(BTS->BTS_ENDERE)
			M->BAU_END    	:= BTS->BTS_ENDERE
		Endif
		If !Empty(BTS->BTS_NR_END)
			M->BAU_NUMERO 	:= BTS->BTS_NR_END
		Endif
		If !Empty(BTS->BTS_COMEND)
	    	M->BAU_COMPL  	:= BTS->BTS_COMEND
		Endif
		If !Empty(BTS->BTS_CODMUN)
	    	M->BAU_MUN    	:= BTS->BTS_CODMUN
		Endif
		If !Empty(BTS->BTS_MUNICI)
	    	M->BAU_DESMUN   := BTS->BTS_MUNICI
		Endif
		If !Empty(BTS->BTS_ESTADO)
	    	M->BAU_EST    	:= BTS->BTS_ESTADO
		Endif
		If !Empty(BTS->BTS_TELEFO)
	    	M->BAU_TEL    	:= BTS->BTS_TELEFO
		Endif
		If !Empty(BTS->BTS_DTINSC)
	    	M->BAU_DTINCL 	:= BTS->BTS_DTINSC
		Endif
		If !Empty(BTS->BTS_NOMFAN)
	    	M->BAU_NFANTA 	:= BTS->BTS_NOMFAN
		Endif
		If !Empty(BTS->BTS_NUMFAX)
	    	M->BAU_FAX    	:= BTS->BTS_NUMFAX
		Endif
		If !Empty(BTS->BTS_PAGWEB)
			M->BAU_WEB    	:= BTS->BTS_PAGWEB
	    Endif
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ajusta Sexo BAU, pois 0-Masculino e 1-Feminino                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If !Empty(BTS->BTS_SEXO)
			If M->BAU_SEXO  == "1" // 1 - Masculino na Vida
		    	M->BAU_SEXO := '0' // Masculino BAU
		    Else
		    	M->BAU_SEXO := '1'
		    Endif
		Endif
	Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Alteracao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Else
	lAtuTab := MsgYesNo("Deseja Atualizar os cadastros de (Vida, Fornecedor, RDA, Rede não Referenciada e Profissional de Saúde) que tenham o código da Vida vinculado?")
	If lAtuTab
		For nI:= 1 To Len(aAlias)
		    // O Alias Atual nao é atualizado
		    If aAlias[nI] <> cAlias
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se encontrar vinculo com a Vida				                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nRecno:= ExistVida(aAlias[nI],cMatvid)

				If nRecno > 0

					&(aAlias[nI])->(dbGoTo(nRecno))

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Realiza a gravacao das Tabelas especificas		                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					&( aAlias[nI]+"->(RecLock('"+aAlias[nI]+"',.F.))" )

						For nJ:= 1 To &(aAlias[nI]+"->( fCount() )")

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ As caracteristicas dos campos Naiconalide são diferentes nas tabelas.    ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
							If (aAlias[nI])->( Field(nJ) ) <> 'BTS_NACION' .And. (aAlias[nI])->( Field(nJ) ) <> 'BAU_NACION'

								cCpo_aAlias := &(aAlias[nI])->( Field(nJ) )

								If !SubStr(cCpo_aAlias,4,Len(cCpo_aAlias)) $ "_FILIAL,_CODIGO,_MATVID,_CODBB0,_CODBK6,_COD,_LOJA"

									cCpoAlias   := StrTran(cCpo_aAlias, IiF(aAlias[nI] =="SA2","A2",aAlias[nI]),IiF(cAlias =="SA2","A2",cAlias))

									If &(cAlias+"->( FieldPos('"+cCpoAlias+"') )") > 0  .And. !Empty(&("M->"+cCpoAlias))

										cCpo_aAlias  := aAlias[nI]+"->"+cCpo_aAlias
										&cCpo_aAlias := &("M->"+cCpoAlias)

									EndIf
								EndIf
							
							ElseIf (aAlias[nI])->( Field(nJ) ) == 'BTS_NACION'
								If SX5->( MsSeek( xFilial("SX5") + '34', .t. ) ) .AND. cAlias == "BAU"
									
									While SX5->( !Eof() .And. X5_TABELA == '34' )
										If AllTrim( SX5->X5_DESCRI ) $ M->BAU_NACION
											 BTS->BTS_NACION:= AllTrim( SX5->X5_CHAVE )
										ElseIf AllTrim( SX5->X5_DESCSPA ) $ M->BAU_NACION
											 BTS->BTS_NACION:= AllTrim( SX5->X5_CHAVE )
										ElseIf AllTrim( SX5->X5_DESCENG ) $ M->BAU_NACION
											 BTS->BTS_NACION:= AllTrim( SX5->X5_CHAVE )											 											 
										EndIf
										SX5->( DbSkip() ) 
									EndDo
	
								EndIf
							ElseIf cAlias <> "SA2"
								 BAU->BAU_NACION:= TABELA( "34", M->BTS_NACION,.T.)
							EndIf								
							
						Next nJ

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica outros campos 						                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aAlias[nI] =="SA2"
							If cAlias == "BTS"
								If !Empty(M->BTS_NOMUSR)
									SA2->A2_NOME    := M->BTS_NOMUSR
								Endif
								If !Empty(M->BTS_NOMRED)
							  		SA2->A2_NREDUZ  := M->BTS_NOMRED
							    Endif
								If !Empty(M->BTS_TIPPES)
							  		SA2->A2_TIPO    := M->BTS_TIPPES
								Endif
								If !Empty(M->BTS_DRGUSR)
									SA2->A2_PFISICA := M->BTS_DRGUSR
								Endif
							  	If !Empty(M->BTS_CEPUSR)
									SA2->A2_CEP     := M->BTS_CEPUSR
								Endif
								If !Empty(M->BTS_ENDERE)
							    	SA2->A2_END     := M->BTS_ENDERE
								Endif
								If !Empty(M->BTS_CODMUN)
							    	SA2->A2_COD_MUN := M->BTS_CODMUN
								Endif
								If !Empty(M->BTS_COMEND)
									SA2->A2_ENDCOMP := M->BTS_COMEND
								Endif
								If !Empty(M->BTS_MUNICI)
									SA2->A2_MUN     := M->BTS_MUNICI
								Endif
								If !Empty(M->BTS_ESTADO)
									SA2->A2_ESTADO  := M->BTS_ESTADO
									SA2->A2_EST  	:= M->BTS_ESTADO
								Endif
								If !Empty(M->BTS_TELEFO)
									SA2->A2_TEL     := M->BTS_TELEFO
								Endif
								If !Empty(M->BTS_NUMFAX)
									SA2->A2_FAX     := M->BTS_NUMFAX
								Endif
								If !Empty(M->BTS_PAGWEB)
									SA2->A2_HPAGE   := M->BTS_PAGWEB
								Endif
								If !Empty(M->BTS_CPFUSR)
							    	SA2->A2_CGC     := M->BTS_CPFUSR
								Endif
								If !Empty(M->BTS_NUMECR)
							    	SA2->A2_CONREG  := M->BTS_NUMECR
								Endif
								If !Empty(M->BTS_INSCES)
							    	SA2->A2_INSCR   := M->BTS_INSCES
								Endif
								If !Empty(M->BTS_INSCMU)
							    	SA2->A2_INSCRM  := M->BTS_INSCMU
					        	Endif
					        ElseIf cAlias == "BK6"
					        	If !Empty(M->BK6_CGC)
							  		SA2->A2_CEP		:= M->BK6_CGC
								Endif
							ElseIf cAlias =="BB0"
								If !Empty(M->BB0_NUMCR)
									SA2->A2_CONREG  := M->BB0_NUMCR
								Endif
								If !Empty(M->BB0_NUMERO)
									SA2->A2_NR_END  := M->BB0_NUMERO
								Endif
								If !Empty(M->BB0_COMPLE)
									SA2->A2_ENDCOMP := M->BB0_COMPLE
								Endif
								If !Empty(M->BB0_CIDADE)
									SA2->A2_MUN     := M->BB0_CIDADE
								Endif
								If !Empty(M->BB0_UF)
									SA2->A2_EST     := M->BB0_UF
								Endif
							ElseIf cAlias =="BAU"
								If !Empty(M->BAU_CPFCGC)
							    	SA2->A2_CGC     := M->BAU_CPFCGC
								Endif
								If !Empty(M->BAU_TIPPE)
							    	SA2->A2_TIPO    := M->BAU_TIPPE
								Endif
								If !Empty(M->BAU_RG)
							    	SA2->A2_PFISICA := M->BAU_RG
								Endif
								If !Empty(M->BAU_NUMERO)
							    	SA2->A2_NR_END  := M->BAU_NUMERO
								Endif
								If !Empty(M->BAU_COMPL)
							    	SA2->A2_ENDCOMP := M->BAU_COMPL
								Endif
								If !Empty(M->BAU_NFANTA)
							    	SA2->A2_NREDUZ  := M->BAU_NFANTA
								Endif
								If !Empty(M->BAU_WEB)
									SA2->A2_HPAGE   := M->BAU_WEB
							    Endif
							Endif

					    ElseIf aAlias[nI] =="BTS"
					    	If cAlias == "SA2"
								If !Empty(M->A2_NOME)
									BTS->BTS_NOMUSR  := M->A2_NOME
									BTS->BTS_NOMCAR  := M->A2_NOME
								Endif
								If !Empty(M->A2_NREDUZ)
									BTS->BTS_NOMRED  := M->A2_NREDUZ
								Endif
								If !Empty(M->A2_TIPO)
									BTS->BTS_TIPPES  := M->A2_TIPO
								Endif
								If !Empty(M->A2_PFISICA)
									BTS->BTS_DRGUSR  := M->A2_PFISICA
								Endif
								If !Empty(M->A2_CEP)
									BTS->BTS_CEPUSR  := M->A2_CEP
								Endif
								If !Empty(M->A2_END)
									BTS->BTS_ENDERE  := M->A2_END
								Endif
								If !Empty(M->A2_COD_MUN)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³REALIZA CONSULTA NA TABELA BID PARA OBTER CÓDIGO MUNICIPIO 7 POSIÇÕES.
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

									cSQLBid := "SELECT BID_CODMUN FROM " + RetSQLName("BID") + " WHERE BID_CODMUN LIKE '%" + AllTRIM(M->A2_COD_MUN) + "%'"
									cSQLBid := ChangeQuery(cSQLBid)
									dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQLBid),"TrbBID",.F.,.T.)

									If ! TrbBID->(Eof())
										BTS->BTS_CODMUN  := TrbBID->BID_CODMUN //M->A2_COD_MUN
									Endif
									TrbBID->(DbCloseArea())
								Endif
								If !Empty(M->A2_ENDCOMP)
									BTS->BTS_COMEND  := M->A2_ENDCOMP
								Endif
								If !Empty(M->A2_MUN)
									BTS->BTS_MUNICI  := M->A2_MUN
								Endif
								If !Empty(M->A2_EST)
									BTS->BTS_ESTADO  := M->A2_EST
								Endif
								If !Empty(M->A2_TEL)
									BTS->BTS_TELEFO  := M->A2_TEL
								Endif
								If !Empty(M->A2_FAX)
							    	BTS->BTS_NUMFAX	 := M->A2_FAX
								Endif
								If !Empty(M->A2_HPAGE)
							    	BTS->BTS_PAGWEB	 := M->A2_HPAGE
								Endif
								If !Empty(M->A2_CGC)
							    	BTS->BTS_CPFUSR	 := M->A2_CGC
								Endif
								If !Empty(M->A2_CONREG)
							    	BTS->BTS_NUMECR	 := M->A2_CONREG
								Endif
								If !Empty(M->A2_INSCR)
							    	BTS->BTS_INSCES	 := M->A2_INSCR
								Endif
								If !Empty(M->A2_INSCRM)
									BTS->BTS_INSCMU	 := M->A2_INSCRM
						        Endif
							ElseIf cAlias == "BK6"
								If !Empty(M->BK6_NOME)
									BTS->BTS_NOMUSR := M->BK6_NOME
								Endif
								If !Empty(M->BK6_CGC)
									BTS->BTS_CPFUSR := M->BK6_CGC
								Endif
								If !Empty(M->BK6_CONREG)
									BTS->BTS_NUMECR := M->BK6_CONREG
								Endif
								If !Empty(M->BK6_SIGLA)
									BTS->BTS_SIGLCR := M->BK6_SIGLA
								Endif
								If !Empty(M->BK6_ESTCR)
									BTS->BTS_ESTACR := M->BK6_ESTCR
								Endif
								If !Empty(M->BK6_TEL)
									BTS->BTS_TELEFO := M->BK6_TEL
								Endif
							ElseIf cAlias =="BB0"
								If !Empty(M->BB0_NOME)
									BTS->BTS_NOMUSR  := M->BB0_NOME
								Endif
								If !Empty(M->BB0_CGC)
									BTS->BTS_CPFUSR  := M->BB0_CGC
								Endif
								If !Empty(M->BB0_NUMCR)
							    	BTS->BTS_NUMECR  := M->BB0_NUMCR
								Endif
								If !Empty(M->BB0_NUMERO)
							    	BTS->BTS_NR_END  := M->BB0_NUMERO
								Endif
								If !Empty(M->BB0_COMPLE)
							    	BTS->BTS_COMEND  := M->BB0_COMPLE
								Endif
								If !Empty(M->BB0_CIDADE)
									BTS->BTS_MUNICI  := M->BB0_CIDADE
							    Endif
							ElseIf cAlias =="BAU"
								If !Empty(M->BAU_NOME)
									BTS->BTS_NOMUSR  := M->BAU_NOME
								Endif
								If !Empty(M->BAU_CPFCGC)
									BTS->BTS_CPFUSR  := M->BAU_CPFCGC
								Endif
								If !Empty(M->BAU_CONREG)
									BTS->BTS_NUMECR  := M->BAU_CONREG
								Endif
								If !Empty(M->BAU_TIPPE)
									BTS->BTS_TIPPES  := M->BAU_TIPPE
								Endif
								If !Empty(M->BAU_RG)
									BTS->BTS_DRGUSR  := M->BAU_RG
								Endif
								If !Empty(M->BAU_NUMERO)
							    	BTS->BTS_NR_END  := M->BAU_NUMERO
								Endif
								If !Empty(M->BAU_COMPL)
							    	BTS->BTS_COMEND  := M->BAU_COMPL
								Endif
								If !Empty(M->BAU_WEB)
							    	BTS->BTS_PAGWEB  := M->BAU_WEB
								Endif
								If !Empty(M->BAU_NASFUN)
							    	BTS->BTS_DATNAS  := M->BAU_NASFUN
								Endif
								If !Empty(M->BAU_CNES)
							    	BTS->BTS_CNESPE  := M->BAU_CNES
								Endif
								If !Empty(M->BAU_INSCR)
							    	BTS->BTS_INSCES  := M->BAU_INSCR
								Endif
								If !Empty(M->BAU_INSCRM)
							    	BTS->BTS_INSCMU  := M->BAU_INSCRM
								Endif
								If !Empty(M->BAU_ESTCR)
							    	BTS->BTS_ESTACR  := M->BAU_ESTCR
								Endif
								If !Empty(M->BAU_CONRE2)
							    	BTS->BTS_NUMCR2  := M->BAU_CONRE2
								Endif
								If !Empty(M->BAU_NREDUZ)
							    	BTS->BTS_NOMRED  := M->BAU_NREDUZ
								Endif
								If !Empty(M->BAU_CEP)
							    	BTS->BTS_CEPUSR  := M->BAU_CEP
								Endif
								If !Empty(M->BAU_END)
							    	BTS->BTS_ENDERE  := M->BAU_END
								Endif
								If !Empty(M->BAU_MUN)
							    	BTS->BTS_CODMUN  := M->BAU_MUN
								Endif
								If !Empty(M->BAU_DESMUN)
							    	BTS->BTS_MUNICI  := M->BAU_DESMUN
								Endif
								If !Empty(M->BAU_EST)
							    	BTS->BTS_ESTADO  := M->BAU_EST
								Endif
								If !Empty(M->BAU_TEL)
							    	BTS->BTS_TELEFO  := M->BAU_TEL
								Endif
								If !Empty(M->BAU_DTINCL)
							    	BTS->BTS_DTINSC  := M->BAU_DTINCL
								Endif
								If !Empty(M->BAU_NFANTA)
							    	BTS->BTS_NOMFAN  := M->BAU_NFANTA
								Endif
								If !Empty(M->BAU_FAX)
									BTS->BTS_NUMFAX  := M->BAU_FAX
							    Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Ajusta Sexo BAU, pois 0-Masculino e 1-Feminino                           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							    If !Empty(M->BAU_SEXO)
									If BTS->BTS_SEXO  == "1" // 1 - Feminino no BAU
								    	BTS->BTS_SEXO := '2' // Feminino Vida
								    Else
								    	BTS->BTS_SEXO := '1'
								    Endif
								Endif
							Endif

					    ElseIf aAlias[nI] =="BK6"
						   	If cAlias == "SA2"
								If !Empty(M->A2_SIGLCR)
									BK6->BK6_SIGLA 	:= M->A2_SIGLCR
								Endif
							ElseIf cAlias == "BTS"
								If !Empty(M->BTS_NOMUSR)
									BK6->BK6_NOME  	:= M->BTS_NOMUSR
								Endif
								If !Empty(M->BTS_CPFUSR)
									BK6->BK6_CGC   	:= M->BTS_CPFUSR
								Endif
								If !Empty(M->BTS_NUMECR)
									BK6->BK6_CONREG	:= M->BTS_NUMECR
								Endif
								If !Empty(M->BTS_SIGLCR)
									BK6->BK6_SIGLA 	:= M->BTS_SIGLCR
								Endif
								If !Empty(M->BTS_ESTACR)
									BK6->BK6_ESTCR := M->BTS_ESTACR
								Endif
								If !Empty(M->BTS_TELEFO)
									BK6->BK6_TEL  	:= M->BTS_TELEFO
								Endif
							ElseIf cAlias == "BB0"
								If !Empty(M->BB0_NUMCR)
									BK6->BK6_CONREG := M->BB0_NUMCR
								Endif
								If !Empty(M->BB0_CODSIG)
									BK6->BK6_SIGLA  := M->BB0_CODSIG
								Endif
							ElseIf cAlias == "BAU"
								If !Empty(M->BAU_CPFCGC)
									BK6->BK6_CGC   	:=  M->BAU_CPFCGC
								Endif
								If !Empty(M->BAU_SIGLCR)
									BK6->BK6_SIGLA 	:=	M->BAU_SIGLCR
								Endif
							Endif

					    ElseIf aAlias[nI] =="BB0"
						   	If cAlias == "SA2"
								If !Empty(M->A2_CONREG)
									BB0->BB0_NUMCR 	:= M->A2_CONREG
								Endif
								If !Empty(M->A2_NR_END)
									BB0->BB0_NUMERO	:= M->A2_NR_END
								Endif
								If !Empty(M->A2_ENDCOMP)
									BB0->BB0_COMPLE	:= M->A2_ENDCOMP
								Endif
								If !Empty(M->A2_MUN)
									BB0->BB0_CIDADE	:= M->A2_MUN
								Endif
								If !Empty(M->A2_EST)
									BB0->BB0_UF	    := M->A2_EST
								Endif
							ElseIf cAlias == "BTS"
								If !Empty(M->BTS_NOMUSR)
									BB0->BB0_NOME	:= M->BTS_NOMUSR
								Endif
								If !Empty(M->BTS_CPFUSR)
									BB0->BB0_CGC	:= M->BTS_CPFUSR
								Endif
								If !Empty(M->BTS_NUMECR)
									BB0->BB0_NUMCR 	:= M->BTS_NUMECR
								Endif
								If !Empty(M->BTS_SIGLCR)
									BB0->BB0_CODSIG := M->BTS_SIGLCR
								Endif
								If !Empty(M->BTS_CEPUSR)
									BB0->BB0_CEP	:= M->BTS_CEPUSR
								Endif
								If !Empty(M->BTS_NR_END)
									BB0->BB0_NUMERO	:= M->BTS_NR_END
								Endif
								If !Empty(M->BTS_COMEND)
									BB0->BB0_COMPLE	:= M->BTS_COMEND
								Endif
								If !Empty(M->BTS_MUNICI)
									BB0->BB0_CIDADE	:= M->BTS_MUNICI
								Endif
								If !Empty(M->BTS_ESTADO)
									BB0->BB0_UF	    := M->BTS_ESTADO
								Endif
								If !Empty(M->BTS_ESTACR)
									BB0->BB0_ESTADO	:= M->BTS_ESTACR
								Endif
							ElseIf cAlias == "BK6"
								If !Empty(M->BK6_CONREG)
									BB0->BB0_NUMCR := M->BK6_CONREG
								Endif
								If !Empty(M->BK6_SIGLA)
									BB0->BB0_CODSIG:= M->BK6_SIGLA
								Endif
								If !Empty(M->BK6_ESTCR)
									BB0->BB0_ESTADO := M->BK6_ESTCR
								Endif
							ElseIf cAlias == "BAU"
								If !Empty(M->BAU_CPFCGC)
									BB0->BB0_CGC   	:=  M->BAU_CPFCGC
								Endif
								If !Empty(M->BAU_SIGLCR)
							    	BB0->BB0_CODSIG	:=	M->BAU_SIGLCR
								Endif
								If !Empty(M->BAU_NASFUN)
							    	BB0->BB0_DATNAS	:=	M->BAU_NASFUN
								Endif
								If !Empty(M->BAU_ESTCR)
									BB0->BB0_ESTADO := M->BAU_ESTCR
								Endif
								If !Empty(M->BAU_CONREG)
									BB0->BB0_NUMCR := M->BAU_CONREG
								Endif
								If !Empty(M->BAU_END)
									BB0->BB0_ENDERE := M->BAU_END
								Endif
								If !Empty(M->BAU_COMPL)
									BB0->BB0_COMPLE := M->BAU_COMPL
								Endif
								If !Empty(M->BAU_MUN)
									BB0->BB0_CODMUN := M->BAU_MUN
								Endif
								If !Empty(M->BAU_EST)
									BB0->BB0_UF := M->BAU_EST
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Ajusta Sexo BAU, pois 0-Masculino e 1-Feminino                           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							    If !Empty(M->BAU_SEXO)
									If BB0->BB0_SEXO  == "1" // 1 - Feminino no BAU
								    	BB0->BB0_SEXO := '2' // Feminino Profissional
								    Else
								    	BB0->BB0_SEXO := '1'
								    Endif
								Endif
							Endif

					    ElseIf aAlias[nI] =="BAU"
					    	If cAlias == "SA2"
								If !Empty(M->A2_TIPO)
							    	BAU->BAU_TIPPE := M->A2_TIPO
								Endif
								If !Empty(M->A2_PFISICA)
							    	BAU->BAU_RG := M->A2_PFISICA
								Endif
								IF !Empty(M->A2_CGC)
									BAU->BAU_CPFCGC := M->A2_CGC
								Endif
								If !Empty(M->A2_END)
							    	BAU->BAU_END := M->A2_END
								Endif
								If !Empty(M->A2_COD_MUN)

									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³REALIZA CONSULTA NA TABELA BID PARA OBTER CÓDIGO MUNICIPIO 7 POSIÇÕES.
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

									cSQLBid := "SELECT BID_CODMUN FROM " + RetSQLName("BID") + " WHERE BID_CODMUN LIKE '%" + AllTRIM(M->A2_COD_MUN) + "%'"
									cSQLBid := ChangeQuery(cSQLBid)
									dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQLBid),"TrbBID",.F.,.T.)

									If ! TrbBID->(Eof())
										BAU->BAU_MUN := TrbBID->BID_CODMUN //M->A2_COD_MUN
									Endif
									TrbBID->(DbCloseArea())

								Endif
								If !Empty(M->A2_ENDCOMP)
							    	BAU->BAU_COMPL  := M->A2_ENDCOMP
								Endif
								If !Empty(M->A2_HPAGE)
							    	BAU->BAU_WEB	:= M->A2_HPAGE
								Endif
							ElseIf cAlias == "BK6"
								If !Empty(M->BK6_CGC)
							    	BAU->BAU_CPFCGC := M->BK6_CGC
								Endif
								If !Empty(M->BK6_SIGLA)
							    	BAU->BAU_SIGLCR := M->BK6_SIGLA
								Endif
							ElseIf cAlias =="BB0"
								If !Empty(M->BB0_CGC)
							    	BAU->BAU_CPFCGC  := M->BB0_CGC
								Endif
								If !Empty(M->BB0_NUMCR)
							    	BAU->BAU_INSCR   := M->BB0_NUMCR
								Endif
								If !Empty(M->BB0_COMPLE)
							    	BAU->BAU_COMPL   := M->BB0_COMPLE
								Endif
								If !Empty(M->BB0_CODMUN)
									BAU->BAU_MUN     := M->BB0_CODMUN
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Ajusta Sexo BAU, pois 0-Masculino e 1-Feminino                           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							    If !Empty(M->BB0_SEXO)
									If BAU->BAU_SEXO  == "1" // 1 - Masculino no profissional
								    	BAU->BAU_SEXO := '0' // Masculino BAU
								    Else
								    	BAU->BAU_SEXO := '1'
								    Endif
								Endif
							ElseIf cAlias =="BTS"
								If !Empty(M->BTS_NOMUSR)
									BAU->BAU_NOME   := M->BTS_NOMUSR
								Endif
								If !Empty(M->BTS_CPFUSR)
									BAU->BAU_CPFCGC := M->BTS_CPFUSR
								Endif
								If !Empty(M->BTS_NUMECR)
									BAU->BAU_CONREG := M->BTS_NUMECR
								Endif
								If !Empty(M->BTS_TIPPES)
									BAU->BAU_TIPPE  := M->BTS_TIPPES
								Endif
								If !Empty(M->BTS_DRGUSR)
									BAU->BAU_RG     := M->BTS_DRGUSR
								Endif
								If !Empty(M->BTS_NR_END)
									BAU->BAU_NUMERO := M->BTS_NR_END
								Endif
								If !Empty(M->BTS_COMEND)
									BAU->BAU_COMPL  := M->BTS_COMEND
								Endif
								If !Empty(M->BTS_PAGWEB)
									BAU->BAU_WEB    := M->BTS_PAGWEB
								Endif
								If !Empty(M->BTS_DATNAS)
									BAU->BAU_NASFUN := M->BTS_DATNAS
								Endif
								If !Empty(M->BTS_CNESPE)
									BAU->BAU_CNES   := M->BTS_CNESPE
								Endif
								If !Empty(M->BTS_INSCES)
									BAU->BAU_INSCR  := M->BTS_INSCES
								Endif
								If !Empty(M->BTS_INSCMU)
									BAU->BAU_INSCRM := M->BTS_INSCMU
								Endif
								If !Empty(M->BTS_ESTACR)
									BAU->BAU_ESTCR  := M->BTS_ESTACR
								Endif
								If !Empty(M->BTS_NUMCR2)
									BAU->BAU_CONRE2 := M->BTS_NUMCR2
								Endif
								If !Empty(M->BTS_NOMRED)
									BAU->BAU_NREDUZ := M->BTS_NOMRED
								Endif
								If !Empty(M->BTS_CEPUSR)
									BAU->BAU_CEP    := M->BTS_CEPUSR
								Endif
								If !Empty(M->BTS_ENDERE)
									BAU->BAU_END    := M->BTS_ENDERE
								Endif
								If !Empty(M->BTS_CODMUN)
									BAU->BAU_MUN    := M->BTS_CODMUN
								Endif
								If !Empty(M->BTS_ESTADO)
									BAU->BAU_EST    := M->BTS_ESTADO
								Endif
								If !Empty(M->BTS_TELEFO)
									BAU->BAU_TEL    := M->BTS_TELEFO
								Endif
								If !Empty(M->BTS_DTINSC)
									BAU->BAU_DTINCL := M->BTS_DTINSC
								Endif
								If !Empty(M->BTS_NOMFAN)
									BAU->BAU_NFANTA := M->BTS_NOMFAN
								Endif
								If !Empty(M->BTS_NUMFAX)
									BAU->BAU_FAX    := M->BTS_NUMFAX
								Endif
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Ajusta Sexo BAU, pois 0-Masculino e 1-Feminino                           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							    If !Empty(M->BTS_SEXO)
									If BAU->BAU_SEXO  == "1" // 1 - Masculino na Vida
								    	BAU->BAU_SEXO := '0' // Masculino BAU
								    Else
								    	BAU->BAU_SEXO := '1'
								    Endif
								Endif
							Endif
					    Endif

					&(aAlias[nI])->(MsUnlock())
				Endif
			Endif
		Next nI
	Endif
Endif

RestArea(aArea)

Return(lAtuTab)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955Vid ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA955Vid(cAlias)
LOCAL cCodVid := ''
LOCAL nI 	  := 0
LOCAL aArea   := GetArea()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca o novo codigo de vida...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodVid := BTS->(GetSx8Num("BTS","BTS_MATVID"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Realiza a gravacao das Tabelas				                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BTS->(RecLock("BTS",.T.))
	For nI:= 1 To &(cAlias+"->( fCount() )")

		cCpoAlias := &(cAlias)->( Field(nI) )
		cCpoBTS   := StrTran(cCpoAlias, IIF(cAlias =="SA2","A2",cAlias), "BTS")

		If BTS->( FieldPos(cCpoBTS) ) > 0
			cCpoBTS  := "BTS->"+cCpoBTS
			&cCpoBTS := &("M->"+cCpoAlias)
		EndIf

	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Filial		 						                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BTS->BTS_FILIAL  := xFilial("BTS")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Outros Campos 						                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cAlias =="SA2"
		BTS->BTS_NOMUSR  := M->A2_NOME
		BTS->BTS_NOMCAR  := M->A2_NOME
		BTS->BTS_NOMRED  := M->A2_NREDUZ
		BTS->BTS_TIPPES  := M->A2_TIPO
		BTS->BTS_DRGUSR  := M->A2_PFISICA
		BTS->BTS_CEPUSR  := M->A2_CEP
		BTS->BTS_ENDERE  := M->A2_END
		BTS->BTS_CODMUN  := M->A2_COD_MUN
		BTS->BTS_COMEND  := M->A2_ENDCOMP
		BTS->BTS_MUNICI  := M->A2_MUN
		BTS->BTS_ESTADO  := M->A2_EST
		BTS->BTS_TELEFO  := M->A2_TEL
		BTS->BTS_INTERD  := "0"
		BTS->BTS_CORNAT  := "6"
		BTS->BTS_NUMFAX	 := M->A2_FAX
		BTS->BTS_PAGWEB	 := M->A2_HPAGE
		BTS->BTS_CPFUSR	 := M->A2_CGC
		BTS->BTS_NUMECR	 := M->A2_CONREG
		BTS->BTS_INSCES	 := M->A2_INSCR
		BTS->BTS_INSCMU	 := M->A2_INSCRM

    ElseIf cAlias =="BK6"
		BTS->BTS_NOMUSR := M->BK6_NOME
		BTS->BTS_NOMCAR := M->BK6_NOME
		BTS->BTS_NOMRED := M->BK6_NOME
		BTS->BTS_CPFUSR := M->BK6_CGC
		BTS->BTS_TELEFO := M->BK6_TEL
		BTS->BTS_INTERD := "0"
		BTS->BTS_CORNAT := "6"
		BTS->BTS_NUMECR	:= M->BK6_CONREG
		BTS->BTS_SIGLCR	:= M->BK6_SIGLA
		BTS->BTS_ESTACR	:= M->BK6_ESTCR

	ElseIf cAlias =="BB0"
		BTS->BTS_NOMUSR := M->BB0_NOME
		BTS->BTS_NOMCAR := M->BB0_NOME
		BTS->BTS_NOMRED := M->BB0_NOME
		BTS->BTS_CPFUSR := M->BB0_CGC
		BTS->BTS_CEPUSR := M->BB0_CEP
		BTS->BTS_NR_END := M->BB0_NUMERO
		BTS->BTS_COMEND := M->BB0_COMPLE
		BTS->BTS_MUNICI := M->BB0_CODMUN
		BTS->BTS_ESTADO := M->BB0_UF
		BTS->BTS_INTERD := "0"
		BTS->BTS_CORNAT := "6"
		BTS->BTS_NUMECR	:= M->BB0_NUMCR
		BTS->BTS_SIGLCR	:= M->BB0_CODSIG
		BTS->BTS_ESTACR	:= M->BB0_ESTADO

	ELseIf cAlias =="BAU"
		BTS->BTS_NOMUSR := M->BAU_NOME
		BTS->BTS_NOMCAR := M->BAU_NREDUZ
		BTS->BTS_NOMRED := M->BAU_NREDUZ
		BTS->BTS_CPFUSR := M->BAU_CPFCGC
		BTS->BTS_TIPPES := M->BAU_TIPPE
		BTS->BTS_DRGUSR := M->BAU_RG
		BTS->BTS_CEPUSR := M->BAU_CEP
		BTS->BTS_ENDERE := M->BAU_END
		BTS->BTS_NR_END := M->BAU_NUMERO
		BTS->BTS_COMEND := M->BAU_COMPL
		BTS->BTS_CODMUN := M->BAU_MUN
		BTS->BTS_MUNICI := M->BAU_DESMUN
		BTS->BTS_ESTADO := M->BAU_EST
		BTS->BTS_TELEFO := M->BAU_TEL
		BTS->BTS_DATNAS := M->BAU_NASFUN
		BTS->BTS_INTERD := "0"
		BTS->BTS_CORNAT := "6"
		BTS->BTS_NUMECR	:= M->BAU_CONREG
		BTS->BTS_CNESPE	:= M->BAU_CNES
		BTS->BTS_INSCES	:= M->BAU_INSCR
		BTS->BTS_INSCMU	:= M->BAU_INSCRM
		BTS->BTS_ESTACR	:= M->BAU_ESTCR
		BTS->BTS_DTINSC	:= M->BAU_DTINCL
		BTS->BTS_NUMCR2	:= M->BAU_CONRE2
		BTS->BTS_NOMFAN	:= M->BAU_NFANTA
		BTS->BTS_NUMFAX	:= M->BAU_FAX
		BTS->BTS_DTINC 	:= M->BAU_DTINCL
		BTS->BTS_PAGWEB	:= M->BAU_WEB
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o Codigo Vida 						                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BTS->( FieldPos("BTS_MATVID") ) > 0
		BTS->BTS_MATVID  := cCodVid
	Endif
	BTS->(ConfirmSX8())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vincula a Vida no Cadastro Atual.			                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&("M->"+IIF(cAlias =="SA2","A2",cAlias)+"_MATVID") := cCodVid

BTS->( MsUnlock() )

RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ExistVida  ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ExistVida(cAlias,cMatVid)
Local nRecno := 0
Local aArea  := GetArea()
Local cSQL   := ""

If &(cAlias+"->( FieldPos('"+IIF(cAlias =="SA2","A2",cAlias)+"_MATVID'))") > 0
	cSQL:= "SELECT R_E_C_N_O_ RECNOVIDA  FROM  "
	cSQL+= RetSQlName(cAlias)+ " WHERE "
	cSQL+= IIF(cAlias =="SA2","A2",cAlias)+"_FILIAL = '" + xFilial(cAlias) + "' AND "
	cSQL+= IIF(cAlias =="SA2","A2",cAlias)+"_MATVID = '"+cMatVid+"' AND "
	cSQL+= " D_E_L_E_T_ = '' "
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),"QrVida",.F.,.T.)
	If QrVida->(!EOF())
		nRecno := QrVida->(RECNOVIDA)
	Endif
	QrVida->(dbCloseArea())
Endif

RestArea(aArea)

Return nRecno

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PL955VALCNS³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PL955VALCNS()
Local lRet := .T.

If !Empty(alltrim(M->BTS_NRCRNA))
	 lRet := HS_VldCns(M->BTS_NRCRNA)
	 If !lRet
	 	Help( ,, 'BTS_NRCRNA')
	else 
		SIX->(DbSetOrder(1))
	 	IF SIX->( MsSeek("BTS8") ) .And. cPaisLoc == "BRA"       
	 		lRet:= ExistChav("BTS",M->BTS_NRCRNA,8)
	 	EndIf
	 EndIf    
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PLSA955CON ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA955CON(nTipo)

LOCAL nRecBTS := BTS->(Recno())
LOCAL nOrdBTS := BTS->(IndexOrd())
LOCAL cAlias1 := ""
LOCAL cAlias2 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nTipo == 1 ; a validacao esta no CPF                                          ³
//³ nTipo == 2 ; a validacao esta ou no Numero do CR, Estado CR ou Sigla CR       ³
//³ nTipo == 3 ; a validacao esta ou no Numero2 do CR, Estado2 CR ou Sigla2 CR    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nTipo == 1 .and. ! Empty(M->BTS_CPFUSR)
   SA2->(DBSetOrder(3))
   If SA2->(MsSeek(xFilial("SA2")+M->BTS_CPFUSR))
      cAlias1 := "SA2"
      cAlias2 := "BTS"
   Endif
Endif

If nTipo == 2 .And. ! Empty(M->BTS_ESTACR) .And. ! Empty(M->BTS_SIGLCR) .And. ! Empty(M->BTS_NUMECR)
   BB0->(DBSetOrder(4))
   If BB0->(MsSeek(xFilial("BB0")+M->(BTS_ESTACR+BTS_SIGLCR+BTS_NUMECR)))
      cAlias1 := "BB0"
      cAlias2 := "BTS"
   Endif
Endif

If nTipo == 3 .And. ! Empty(M->BTS_ESTCR2) .And. ! Empty(M->BTS_SIGCR2) .And. ! Empty(M->BTS_NUMCR2)
   BB0->(DBSetOrder(4))
   If BB0->(MsSeek(xFilial("BB0")+M->(BTS_ESTCR2+BTS_SIGCR2+BTS_NUMCR2)))
      cAlias1 := "BB0"
      cAlias2 := "BTS"
   Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura dados salvados...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

BTS->(DbSetOrder(nOrdBTS))
BTS->(DbGoTo(nRecBTS))

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX3  ³ Autor ³  Anderson Tomé     ³ Data ³ 02.10.2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
 
Static Function AjustaSX3()
Local aArea := GetArea()

dbSelectArea("SX3")
SX3->(dbSetOrder(2))
If SX3->(MsSeek("BTS_DATCPT")) .And. SX3->X3_RELACAO <> 'Iif(type("M->BA1_DATCPT") = "C", M->BA1_DATCPT,Iif(inclui,CtoD(""),BTS->BTS_DATCPT))'
	SX3->(RecLock("SX3"),.F.)
		SX3->X3_RELACAO := 'Iif(type("M->BA1_DATCPT") = "C", M->BA1_DATCPT,Iif(inclui,CtoD(""),BTS->BTS_DATCPT))'
	SX3->(MsUnlock())
EndIf
If SX3->(MsSeek("BTS_TIPPES")) .And. SX3->X3_RELACAO <> 'IIf(Type("M->BA1_CPFUSR")=="C",IIf(Len(AllTrim(M->BA1_CPFUSR))==11,"F","J"),"")'
	SX3->(RecLock("SX3"),.F.)
		SX3->X3_RELACAO := 'IIf(Type("M->BA1_CPFUSR")=="C",IIf(Len(AllTrim(M->BA1_CPFUSR))==11,"F","J"),"")'
	SX3->(MsUnlock())
EndIf
If SX3->(MsSeek("BTS_CPFUSR")) .And. SX3->X3_RELACAO <> 'Iif(type("M->BA1_CPFUSR") = "C", M->BA1_CPFUSR,Iif(inclui,"",BTS->BTS_CPFUSR))'
	SX3->(RecLock("SX3"),.F.)
		SX3->X3_RELACAO := 'Iif(type("M->BA1_CPFUSR") = "C", M->BA1_CPFUSR,Iif(inclui,"",BTS->BTS_CPFUSR))'
	SX3->(MsUnlock())
EndIf
If SX3->(MsSeek("BTS_CPFUSR")) .And. SX3->X3_VALID <> '(M->BTS_IDADE <18).AND. VAZIO() .OR. (CGC(M->BTS_CPFUSR) .AND. ExistChav("BTS",M->BTS_CPFUSR,3) .AND. PLSA955CON(1))'
	SX3->(RecLock("SX3"),.F.)
		SX3->X3_VALID := '(M->BTS_IDADE <18).AND. VAZIO() .OR. (CGC(M->BTS_CPFUSR) .AND. ExistChav("BTS",M->BTS_CPFUSR,3) .AND. PLSA955CON(1))'
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("BTS_NRCRNA")) .And. SX3->X3_VALID<> 'PL955VALCNS()'
	SX3->(RecLock("SX3"),.F.)
	SX3->X3_VALID := "PL955VALCNS()"
	SX3->(MsUnlock())
EndIf


RestArea(aArea)

Return

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSA955ALT

Alteração de registros no arquivo de vidas

@author Pls Team
@since 22/10/2012
/*/
//--------------------------------------------------------------------------------------------------

Function PLSA955ALT()
Local lEspelhar:=GetNewPar("MV_INTBTGB",.F.)
Local lAchou	:=.T.
Local lSinc:=.F.
	
Local lCentralObr := GetNewPar("MV_PLSEXCO",.F.)//Indica se o sistema utilizara a atualizacao automatica da central de obrigacoes sempre que um cadastro relevante for alterado no Protheus
Local lUsaSIP := "1" $ GetNewPar("MV_PLSTIPO","")
Local lUsaSIB := "2" $ GetNewPar("MV_PLSTIPO","")
Local lSIPSincrono := "1" $ GetNewPar("MV_PLOBRSI","1,2")
Local lSIBSincrono := "2" $ GetNewPar("MV_PLOBRSI","1,2")
LOCAL lCritSib := .F.

Local aCritSib := {}
Local aCmpSIP := {}
Local aOpcSip := {}
Local aDadCob := {}
Local aCmpSipAux := {}
Local aDadCobJob := {}
Local cTipTit := GetNewPar("MV_PLCDTIT","T")

Local nQtdBenef := 0
Local aChave     :={}  
Local aVetTrab   :={}                 
Local nDadCol    := 0

aAreaBTS := BTS->(GetArea())
aAreaBA1 := BA1->(GetArea())
aAreaBA3 := BA3->(GetArea())
	
	If lEspelhar
		DbSelectarea ("GBH")
		GBH->(DbSetOrder(8))
		
		If !Empty(M->BTS_MATVID) .and. GBH->(MsSeek(xFilial("GBH")+M->BTS_MATVID))
			lAchou:=.T.
		Else
			lAchou:= GBH->(MsSeek(xFilial("GBH")+M->BTS_MATVID))
		Endif
		If lAchou
			DbSelectarea ("BBL")
			BBL->(DbSetOrder(2))
			If 	BBL->(MsSeek(xFilial("BBL")+"PLSA955   "+"BTS"+"GBH"))
				RecLock("GBH", .F.)
				
				Do Case
				Case M->BTS_SEXO  == "1"
					GBH->GBH_SEXO:="0"
				Case M->BTS_SEXO == "2"
					GBH->GBH_SEXO:= "1"
				EndCase
				
				Do Case
				Case M->BTS_ESTCIV  == "C"
					GBH->GBH_ESTCIV :="0"
				Case M->BTS_ESTCIV == "S"
					GBH->GBH_ESTCIV:= "1"
				Case  M->BTS_ESTCIV== "D"
					GBH->GBH_ESTCIV:= "2"
				Case  M->BTS_ESTCIV== "M"
					GBH->GBH_ESTCIV:= "3"
				Case  M->BTS_ESTCIV== "V"
					GBH->GBH_ESTCIV:= "4"
				EndCase
				PlsSinc("PLSA955   ","BTS","GBH")
				MsUnlock()
			Else
				If GetNewPar("MV_PLSMSGS","1") == "1"
					MsgAlert(OemtoAnsi(STR0029)) //"Arquivo de sincronismo entre BTS x GBH nao esta integro. Verifique!"
				Endif
			Endif
		Endif
	Endif
	DbSelectarea ("BA1")
	BA1->(DbSetOrder(7))
	BA3->( dbSetorder(01) )
	If BA1->(dbSeek(xFilial("BA1")+M->BTS_MATVID))
		//Posiciono na família
		WHILE (!BA1->(Eof()) .AND. BA1->(BA1_FILIAL+BA1_MATVID) == xFilial("BA1")+M->BTS_MATVID)
			cMatFam := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
			If BA3->( MsSeek(xFilial("BA3")+cMatFam))
				DbSelectarea ("BBL")
				BBL->(DbSetOrder(2))
				If 	BBL->(MsSeek(xFilial("BBL")+"PLSA955   "+"BTS"+"BA1"))
					RecLock("BA1", .F.)
					PlsSinc("PLSA955   ","BTS","BA1")
					MsUnlock()
					lSinc:=.T.
				Endif
				
				//Atualiza endereço de beneficiários que tem a vida como origem dos dados de endereço
				If BA1->BA1_ORIEND $ ' ,4' .OR. (M->(Recno()) == BA1->(Recno()) .AND. M->BA1_ORIEND <> Nil .AND. M->BA1_ORIEND $ " ,4" )//4=Vida
					
					cCepUsr := M->BTS_CEPUSR
					cEndere := M->BTS_ENDERE
					cBairro := M->BTS_BAIRRO
					cMunici := M->BTS_MUNICI
					cEstado := M->BTS_ESTADO
					cCodMun := M->BTS_CODMUN
					cNrEnd :=  M->BTS_NR_END
					cComend := M->BTS_COMEND
					cTipEnd := M->BTS_TIPEND
					cResExt := M->BTS_RESEXT
					
					RecLock("BA1", .F.)
						BA1->BA1_CEPUSR := cCepUsr 
						BA1->BA1_ENDERE := cEndere 
						BA1->BA1_BAIRRO := cBairro 
						BA1->BA1_MUNICI := cMunici 
						BA1->BA1_ESTADO := cEstado 
						BA1->BA1_CODMUN := cCodMun 
						BA1->BA1_NR_END := cNrEnd 
						BA1->BA1_COMEND := cComend 
						BA1->BA1_TIPEND := cTipEnd 
						BA1->BA1_RESEXT := cResExt
					MsUnlock()
					
					//Habilita o uso do conceito de responsável pela família
					lResFam	:= GetNewPar("MV_PLRESFA",.F.) .AND. BA1->( FieldPos("BA1_RESFAM") ) > 0
					lTitular := BA1->BA1_TIPUSU == cTipTit
					lRespon := lResFam .AND. ( (BA1->BA1_RESFAM == '1' .AND. Empty(BA1->BA1_DATBLO) ) .OR. ( Empty(BA1->BA1_RESFAM) .AND. lTitular ) ) 
		
					//Se for titular, busco em todos os dependentes que puxam o endereço do titular
					If lRespon .OR. lTitular
										
						PlAtuEndTi(cMatFam,cCepUsr,cEndere,cBairro,;
									cMunici,cEstado,cCodMun,cNrEnd,cComend,;
									cTipEnd,cResExt)
					EndIf
					
				EndIf
				
				//Rotina que trata e envia os dados dos beneficiários para a Central de Obrigações
				If lCentralObr .AND. (lUsaSIP .OR.  lUsaSIB)
				
					If PlSibEnvANS(BA3->BA3_TIPOUS,BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_CONEMP,BA1->BA1_VERCON,;
									BA1->BA1_SUBCON,BA1->BA1_VERSUB,BA1->BA1_INFANS)
				
						//Primeiro monto o array com os dados do beneficiário aCmpSIP
						aCmpSIP := PlPrDadNio(aDadCob)
						If M->BTS_DATNAS >= STOD("20070101") .AND. Len(Alltrim(M->BTS_DENAVI)) == 11
							cDn := M->BTS_DENAVI
						Else
							cDn := ""
						EndIf
						If Len(aCmpSIP) > 0 
							nPos := aScan(aCmpSIP,{|x|x[1] == 'B3K_DN' })
							If nPos > 0
								aCmpSIP[nPos][2] := cDn
						
							EndIf
						EndIf					
						//Verifico se a linha do beneficiário foi excluida para passar essa informação para o NIO
						nOpcSip := K_Alterar
						
						cMatric	:= RetValor( aCmpSIP , 'B3K_MATRIC')
						cNomBen	:= RetValor( aCmpSIP , 'B3K_NOMBEN')
						
						//Chamo a rotina genérica que atualiza o Núcleo de Informações da Central de Obrigações
						If lSIPSincrono .OR. lSIBSincrono 
							aAdd(aCritSib,{cMatric,cNomBen,""})
							PLSAtuNIO("B3K",aCmpSip,nOpcSip,dDataBase,.F.,;
										.F.,aDadCob,aCritSib)
						Else
							Add(aCmpSIPAux,aCmpSip)
							Add(aOpcSip,nOpcSip)
							Add(aDadCobJob,aDadCob)
						EndIf
					
					EndIf
					
				EndIf
				
				nQtdBenef++
				BA1->(DbSkip())
							
			Else
				lSinc := .T. //Não há o que sincronizar se não tem BA3
			EndIf
		EndDo
		If Len(aCmpSipAux) > 0
			StartJob("PLJOBNIO",GetEnvServer(),.F.,cEmpAnt,cFilAnt,;
						"B3K",aCmpSIPAux,nOpcx,.T./*lMult*/,aOpcSip,;
						dDataBase,.F./*lRotBlo*/,.F./*lBloqueio*/,aDadCobJob)
		Else
			lCritSib := Len(aCritSib) > nQtdBenef
			If lCritSib
				PLSCRIGEN(aCritSib,{ {"Codigo Crit.","@C",5} , {"Descrição","@C",200 } , {"Solução","@C",200 } }, "  Críticas de Beneficiários  ")
				//Se não permite gravar beneficiário criticados, sai da rotina.
				If lCritSib .AND. !GetNewPar("MV_PLGRCRI",.T.)
					MsgAlert("Foram encontradas críticas do SIB no cadastro. Não será possível realizar a gravação.") 
					Return(.F.)
				EndIf
			EndIf
		EndIf
	Else
		lSinc := .T. //Não há o que sincronizar se não tem BA1
	EndIf

   If lSinc                                 
	   aadd(aChave,{"BTS_NRCRNA",BTS->BTS_NRCRNA})
	   
	   Store Header "BTS" TO aHeader For .T.
	         
	   aCols := {}
	
	   AADD(aCols, Array(Len(aHeader)+1) )
	   
	   For nDadCol := 1 To Len(aHeader)               	
		 If aHeader[nDadCol][10] <> "V"
			aCols[1,nDadCol] := &("M->" + AllTrim(aHeader[nDadCol][2]))
		 Endif
	   Next
	
	   aVetTrab:= {BTS->(RECNO())}
	   
	   PLUPTCOLS("BTS",aCols,aHeader,aVetTrab,4,aChave,.F.)

	EndIf
	
	IF !lSinc
		If GetNewPar("MV_PLSMSGS","1") == "1"
			MsgAlert(OemtoAnsi(STR0030)) //"Arquivo de sincronismo entre BTS x BA1 nao esta integro. Verifique!"
			Return(.F.)
		Endif
	Endif

BTS->(RestArea(aAreaBTS))
BA1->(RestArea(aAreaBA1))
BA3->(RestArea(aAreaBA3))
Return(.T.)

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlPrDadNio

Recupera e formata os dados do beneficiário para serem enviados ao NIO

@param aDadCob Dados da cobertura do beneficiário que serão carregados

@author everton.mateus
@since 16/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Static Function PlPrDadNio(aDadCob)

Local aCmpSIP    := {}
Local cCodProd 	:= ""
Local cRegAns 	:= ""

Local cDatCar 	:= ""
Local cCodInt 	:= ""
Local cContrato 	:= ""
Local cForCon 	:= ""
Local cCodSeg 	:= ""
Local lAtenOdon 	:= .F.
Local lPodeBR8 	:= .F.

Local lRotBlo 	:= .F.
Local lBloq	 	:= .F.
Local lTransf		:= .F.

Default aDadCob 	:= {}

//Monto o array com os dados do beneficiário
aCmpSIP := PL260CarDad("BA1","BA3",nil,0,@cContrato,;
						@cCodProd,@cDatCar,@cCodInt,@cRegAns,lRotBlo,;
						lBloq,lTransf)
nBI3Rec := BI3->(Recno())
dbSelectArea("BI3")
BI3->(dbSetOrder(1))
If BI3->(dbSeek(xFilial("BI3")+cCodInt+cCodProd))
	lPodeBR8	:= BI3->BI3_TODOS == "1"
	BII->(DbSetOrder(1))
	If BII->(MsSeek(xFilial("BII")+BI3->BI3_TIPCON))
		cForCon := BII->BII_TIPPLA
	EndIf
	dbSelectArea("BI6")
	BI6->(dbSetOrder(1))
	If BI6->(dbSeek(xFilial("BI6")+BI3->BI3_CODSEG))
		lAtenOdon	:= BI6->BI6_ODONTO == "1"
		cCodSeg := BI6->BI6_SEGSIP
	EndIf
	BI6->(dbCloseArea())
EndIf
//Volto o BI3 para a posição inicial
BI3->(DbGoTo(nBI3Rec))

//Carrega as coberturas do beneficiário.
//O trabalho de levantar itens de cobertura cobertos é do sistema de origem (no caso o PLS)
//Esta mesma função é usada na carga inicial de beneficiários.
cMatric 	:= RetValor( aCmpSIP , 'B3K_MATRIC')
cDatInc 	:= DTOS(RetValor( aCmpSIP , 'B3K_DATINC'))
cRegAns 	:= RetValor( aCmpSIP , 'B3K_CODOPE')
cSexo 		:= RetValor( aCmpSIP , 'B3K_SEXO')
dDatNasc 	:= RetValor( aCmpSIP , 'B3K_DATNAS')

aDadCob := PlCenCarCob("B3O",cMatric,cContrato,cCodProd,DTOS(cDatCar),;
			/*nIncluidos*/,lAtenOdon,{},lPodeBR8,cCodInt,;
			cDatInc,cRegAns,/*cCodObri*/,/*cAnoComp*/,/*cCodComp*/,;
			.F.,cSexo,dDatNasc,cCodSeg,cForCon)

Return aCmpSIP

/*-------------------------*/
Static Function RetValor(aValores,cCampo)
Local xValor 	:= ""

Local nPos 	:= 0

Default cCampo := ""
Default aValores := {}

If Len(aValores) > 0 
	nPos := aScan(aValores,{|x|x[1] == cCampo })
	If nPos > 0
		xValor := aValores[nPos][2] 
	EndIf
EndIf

Return xValor

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PlAtuEndTi

Replica a informação para os dependentes que usam o endereço do titular ou Responsável

@param cMatFam		Matrícula da Família
@param cCepUsr		Cep
@param cEndere		Logradouro
@param cBairro		Bairro
@param cMunici		Municipio
@param cEstado		Estado
@param cCodMun		Município de Residência. Preenchido quando o tipo de endereço é profissional
@param cNrEnd		Número
@param cComend		Complemento
@param cTipEnd 	Tipo de Endereço (Comercial/Residencial)
@param cResExt		Reside no exterior (Sim / Não)

@author everton.mateus
@since 16/05/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PlAtuEndTi(cMatFam,cCepUsr,cEndere,cBairro,;
						cMunici,cEstado,cCodMun,cNrEnd,cComend,;
						cTipEnd,cResExt)
Local lRet := .T.
Local lCentralObr := GetNewPar("MV_PLSEXCO",.F.)//Indica se o sistema utilizara a atualizacao automatica da central de obrigacoes sempre que um cadastro relevante for alterado no Protheus
Local lUsaSIP := "1" $ GetNewPar("MV_PLSTIPO","")
Local lUsaSIB := "2" $ GetNewPar("MV_PLSTIPO","")
Local lSIPSincrono := "1" $ GetNewPar("MV_PLOBRSI","1,2")
Local lSIBSincrono := "2" $ GetNewPar("MV_PLOBRSI","1,2")

Local cTipTit := SuperGetMv("MV_PLCDTIT")

Local aCritSib := {}
Local aCmpSIP := {}
Local aOpcSip := {}
Local aDadCob := {}
Local aCmpSipAux := {}
Local aDadCobJob := {}

Default cMatFam	:= ""
Default cCepUsr	:= ""
Default cEndere	:= ""
Default cBairro	:= ""
Default cMunici	:= ""
Default cEstado	:= ""
Default cCodMun	:= ""
Default cNrEnd	:= ""
Default cComend	:= ""
Default cTipEnd 	:= ""
Default cResExt	:= ""

//Habilita o uso do conceito de responsável pela família
lResFam	:= GetNewPar("MV_PLRESFA",.F.) .AND. BA1->( FieldPos("BA1_RESFAM") ) > 0

aAreaBTS := BTS->(GetArea())
aAreaBA1 := BA1->(GetArea())
aAreaBA3 := BA3->(GetArea())

BA1->(DbSetOrder(1))
If BA1->(dbSeek(xFilial("BA1")+cMatFam ) )
	
	Do While !BA1->(Eof()) .AND. cMatFam == BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
		
		lTitular := BA1->BA1_TIPUSU == cTipTit
		lRespon := lResFam .AND. ( (BA1->BA1_RESFAM == '1' .AND. Empty(BA1->BA1_DATBLO) ) .OR. ( Empty(BA1->BA1_RESFAM) .AND. lTitular ) ) 
		
		If (BA1->BA1_ORIEND == '1' .AND. !lTitular) .OR. ; 
		(BA1->BA1_ORIEND == '5' .AND. !lRespon )   
			BA1->(RecLock("BA1", .F.))
				BA1->BA1_CEPUSR := cCepUsr 
				BA1->BA1_ENDERE := cEndere 
				BA1->BA1_BAIRRO := cBairro 
				BA1->BA1_MUNICI := cMunici 
				BA1->BA1_ESTADO := cEstado 
				BA1->BA1_CODMUN := cCodMun 
				BA1->BA1_NR_END := cNrEnd 
				BA1->BA1_COMEND := cComend 
				If !Empty(cTipEnd)
					BA1->BA1_TIPEND := cTipEnd 
				EndIf
				If !Empty(cTipEnd)
					BA1->BA1_RESEXT := cResExt
				EndIf 
			BA1->(MsUnlock())
		
		EndIf
		
		//Rotina que trata e envia os dados dos beneficiários para a Central de Obrigações
		If lCentralObr .AND. (lUsaSIP .OR.  lUsaSIB)
			
			If PlSibEnvANS(BA3->BA3_TIPOUS,BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_CONEMP,BA1->BA1_VERCON,;
							BA1->BA1_SUBCON,BA1->BA1_VERSUB,BA1->BA1_INFANS)
				
				//Primeiro monto o array com os dados do beneficiário aCmpSIP
				aCmpSIP := PlPrDadNio(aDadCob)
				
				//Verifico se a linha do beneficiário foi excluida para passar essa informação para o NIO
				nOpcSip := K_Alterar
				
				cMatric	:= RetValor( aCmpSIP , 'B3K_MATRIC')
				cNomBen	:= RetValor( aCmpSIP , 'B3K_NOMBEN')
				
				//Chamo a rotina genérica que atualiza o Núcleo de Informações da Central de Obrigações
				If lSIPSincrono .OR. lSIBSincrono 
					aAdd(aCritSib,{cMatric,cNomBen,""})
					PLSAtuNIO("B3K",aCmpSip,nOpcSip,dDataBase,.F.,;
								.F.,aDadCob,aCritSib)
				Else
					Add(aCmpSIPAux,aCmpSip)
					Add(aOpcSip,nOpcSip)
					Add(aDadCobJob,aDadCob)
				EndIf
				
			EndIf
		
		EndIf
		
		BA1->(DbSkip())
	EndDo
	
EndIf

BTS->(RestArea(aAreaBTS))
BA1->(RestArea(aAreaBA1))
BA3->(RestArea(aAreaBA3))

Return lRet

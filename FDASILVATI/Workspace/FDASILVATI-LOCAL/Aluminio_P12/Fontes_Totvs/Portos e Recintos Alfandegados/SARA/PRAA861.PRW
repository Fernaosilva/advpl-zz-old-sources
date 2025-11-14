#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PRAA861.CH'
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE 'FWMVCDEF.CH'

//---------------------------------
/*/{Protheus.doc}TREA001
Requisito 02 do Projeto de Virtualização. Tabela DBS (Tipo de celula)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 13/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------



Function PRAA861()
	Local oBrowse

	oBrowse:= FWMBrowse():New() //Criacao
	oBrowse:SetAlias('DBS')//Informar tabela
	oBrowse:SetDescription(STR0005)//Descricao
	oBrowse:Activate()//Ativar a tela

Return


Static Function ModelDef()

	Local oStructDBS := FWFormStruct(1,'DBS')//Definindo Estrutura da Tabela
	Local oModel:= MPFormModel():New('PRAA861',,{|oModel| A861RDBU(oModel)})//Definicao Modelo para funcao
	oModel:addfields('DBSFields',,oStructDBS)//Incluindo tabela no modelo
	oModel:SetDescription(STR0006)//Descricao

Return oModel



Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA861')//Busca Modelo Definido
	Local oStructDBS := FWFormStruct(2,'DBS')//Busca Estrutura Criada
	Local oView:= FWFormView():New()
	Local bBlocoMagic
	Local oTBrowseButton

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBS',oStructDBS,'DBSFields')

	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela

	oView:SetOwnerView('VIEW_DBS','TELA')//Setando Owner

 	oView:AddUserButton(STR0007,"MAGIC_BMP",{|oView| A861DCOR()})


Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0008    ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0009    ACTION 'ViewDef.PRAA861' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0010    ACTION 'ViewDef.PRAA861' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0011    ACTION 'ViewDef.PRAA861' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0012    ACTION 'ViewDef.PRAA861' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0013    ACTION 'ViewDef.PRAA861' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0014    ACTION 'ViewDef.PRAA861' OPERATION 9 ACCESS 0

Return	aRotina



//---------------------------------
/*/{Protheus.doc}
A função tem A861RDBU como objetivo: 1) não deixar com que exclua o registro caso esteja relacionado a algum campo da tabela de virtualização
									2) habilitar ou desabilitar os campos de cores ou de imagens para celula
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um boolean para a validacao
/*/
//---------------------------------

Static Function A861RDBU( oModel )
	Local nOperation := oModel:GetOperation()
	Local lRet       := .T.

	If nOperation == MODEL_OPERATION_DELETE
				
		//DBU
		If A861VALCEL( FwFldGet("DBS_COD"), FwFldGet("DBS_SIS") )
			Help( ,, 'Help',, STR0001, 1, 0 ) // "Este tipo de célula está registrado na tabela Cadastro de Virtualização"			
			lRet := .F. 
			Return lRet
		EndIf
		//DBT
		If A861VALAR( FwFldGet("DBS_COD"), FwFldGet("DBS_SIS") )						
			Help( ,, 'Help',,STR0004, 1, 0 ) //"Este tipo de célula está registrado como Área Comum na tabela Cadastro de Sistemas"
			lRet := .F. 
			Return lRet
		EndIf

	EndIf

	//Valida os campos de imagens e cores
	If nOperation == 3 .or. nOperation == 4
		If M->DBS_IMG == "0" .and. alltrim(M->DBS_COR) == ""
			Help( ,, 'Help',, STR0002, 1, 0 )
			lRet := .F. 
			Return lRet
		elseif (M->DBS_IMG == "1" .and. alltrim(M->DBS_IMGH) == "") .or. (M->DBS_IMG == "1" .and. alltrim(M->DBS_IMGD) == "")
			Help( ,, 'Help',, STR0003, 1, 0 )
			lRet := .F. 
			Return lRet
		EndIf
	EndIf
	
	if nOperation == 	MODEL_OPERATION_INSERT
		If existCpo("DBS", FwFldGet("DBS_SIS")+FwFldGet("DBS_COD"), 3)
			Help( ,, 'Help',,'Código já informado para o sistema informado.', 1, 0 )
			lRet := .F. 
			Return lRet
		EndIf
	endif

Return lRet


//---------------------------------
/*/{Protheus.doc}
A função A861DCOR tem como objetivo: Apresentar a tela para definir uma cor para a celula
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um boolean para a validacao
/*/
//---------------------------------

function A861DCOR()
	Local oDlgColor
	Local oColorPen
	Local oBtn1
	Local oBtn2
	Local colors
	Local sHexa := ''

	DEFINE MSDIALOG oDlgColor TITLE STR0015 FROM 01,01 TO 250,450 PIXEL

	oColorPen := tColorTriangle():New(001,02,oDlgColor,200,100)

	oColorPen:setcolorini(CLR_HRED)

	oBtn1 := TButton():New( 105,006, 'Ok', oDlgColor,{|| colors:=oColorPen:retColor(),oDlgColor:End() },25,15,,,.F.,.T.,.F.,,.F.,,,.F. )
	oBtn2 := TButton():New( 105,035, STR0016, oDlgColor,{|| oDlgColor:End() },25,15,,,.F.,.T.,.F.,,.F.,,,.F. )

	ACTIVATE MSDIALOG oDlgColor CENTERED

	if colors != nil
		sHexa := A861CDTH(colors)
		while len(sHexa) < 6
			sHexa := '0' + sHexa
		end
		sHexa:= SubStr( sHexa , 5 , 2 ) + SubStr( sHexa , 3 , 2 ) + SubStr( sHexa , 1 , 2 )
		sHexa:= '#' + sHexa
		M->DBS_COR := sHexa
	endif

Return .T.


//---------------------------------
/*/{Protheus.doc}
A funcao  A861CDTH tem como objetivo: converte decimal para hexadecimal
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return uma string em Hexadecimal para cor
/*/
//---------------------------------


static function A861CDTH(nDecimal)
	Local sHexa := ''

	if int(nDecimal/16) == 0
		sHexa := A861CNTLT(int(nDecimal))
	else
		sHexa := A861CDTH(int(nDecimal/16)) + A861CDTH(nDecimal%16)
	endif

return sHexa

//---------------------------------

/*/{Protheus.doc}
A funcao A861CNTLT tem como objetivo: trocar um numero por uma letra para auxiliar a funcao A861CNTLT
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um char definindo uma letra ou um numero
/*/
//---------------------------------
static function A861CNTLT( nNumero )

	Local sLetra := ''

	if nNumero <10
		sLetra := cValtochar(nNumero)
	else
		if nNumero = 10
			sLetra := 'A'
		elseif nNumero = 11
			sLetra := 'B'
		elseif nNumero = 12
			sLetra := 'C'
		elseif nNumero = 13
			sLetra := 'D'
		elseif nNumero = 14
			sLetra := 'E'
		elseif nNumero = 15
			sLetra := 'F'
		endif
	endif

return sLetra

//---------------------------------

/*/{Protheus.doc}
A funcao A861VALAR tem como objetivo: validar se há existencia de area comum relacionada a um sistema
@param
@author Luan Eli Oliveira
@version P11
@since 30/10/2013
@return Retorna um bool, com falso ou verdadeiro
/*/
//---------------------------------
static function A861VALAR( sAreaComum, sSistema ) 
	Local lRet := .F.
	Local cQuery := ''
	Local cAliasTemp := GetNextAlias()

	cQuery := " select 1 "
	cQuery += "   from " + RetSQLName('DBT')
	cQuery += "  where dbt_arcom = '" + sAreaComum + "' "
	cQuery += "    and dbt_cod = '" + sSistema + "' "
	cQuery += "    and " + RetSQLName('DBT') + " .D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp,.F.,.T.)

	dbSelectArea(cAliasTemp)	
	
	if ( (cAliasTemp)->(Fieldget(1)) ) == 1
		lRet := .T.
	else
		lRet := .F. 
	endif	
	
return lRet
	
//---------------------------------

/*/{Protheus.doc}
A funcao A861VALCEL tem como objetivo: validar se há existencia de um tipo cadastrado para uma celula. 
@param
@author Luan Eli Oliveira
@version P11
@since 30/10/2013
@return Retorna um bool, com falso ou verdadeiro
/*/
//---------------------------------
static function A861VALCEL( sTipoCelula, sSistema  )
	Local lRet := .F.
	Local cQuery := ''
	Local cAliasTemp := GetNextAlias()

	cQuery := " select 1 "
	cQuery += "   from " + RetSQLName('DBU')
	cQuery += "  where dbu_tipo = '" + sTipoCelula + "' "
	cQuery += "    and dbu_sis = '" + sSistema + "' "
	cQuery += "    and " + RetSQLName('DBU') + " .D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)

	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTemp, .F.,.T.)

	dbSelectArea(cAliasTemp)	
	
	if ( (cAliasTemp)->(Fieldget(1)) ) == 1
		lRet := .T.
	else
		lRet := .F. 
	endif	
	
return lRet
#INCLUDE "GFEA060.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEA060
Cadastro de Componentes de Frete.
Generico.

@sample
GFEA060()

@author Felipe M., Felipe W.
@since 14/10/09
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFEA060()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GV2")							             // Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA060")					             // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)	 // Descrição do browse //"Cadastro de Componentes de Fretes"
oBrowse:Activate()

Return(Nil)


//---------------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
// Adiciona botões do browse
ADD OPTION aRotina TITLE STR0002 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GFEA060" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GFEA060" OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.GFEA060" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0006 ACTION "VIEWDEF.GFEA060" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0007 ACTION "VIEWDEF.GFEA060" OPERATION 9 ACCESS 0 //"Copiar"
ADD OPTION aRotina TITLE STR0008 ACTION "VIEWDEF.GFEA060" OPERATION 8 ACCESS 0 //"Imprimir"

Return aRotina

//---------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel
Local oStructGV2 := FWFormStruct(1,"GV2")

oStructGV2:RemoveField("GV2_DATCAL")
// cID     Identificador do modelo
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA060", /*bPre*/, /*bPost*/  {|oMod|GFEA060PS(oMod)},/*bCommit*/ , /*bCancel*/)
//oModel:SetVldActivate ({|oMod| GFEA060VL(oMod)})
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA060_GV2", Nil, FWFormStruct(1,"GV2"),/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:SetPrimaryKey({"GV2_FILIAL", "GV2_CDCOMP"})
Return oModel

//---------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA060")
	Local oView  := Nil
	Local oStructGV2 := FWFormStruct(2,"GV2")
	oStructGV2:RemoveField("GV2_DATCAL")
	oView := FWFormView():New()
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
	oView:AddField( "GFEA060_GV2" , oStructGV2, /*cLinkID*/ )	//

	// cID		  	Id do Box a ser utilizado
	// nPercHeight  Valor da Altura do box( caso o lFixPixel seja .T. é a qtd de pixel exato)
	// cIdOwner 	Id do Box Vertical pai. Podemos fazer diversas criações uma dentro da outra.
	// lFixPixel	Determina que o valor passado no nPercHeight é na verdade a qtd de pixel a ser usada.
	// cIDFolder	Id da folder onde queremos criar o o box se passado esse valor, é necessário informar o cIDSheet
	// cIDSheet     Id da Sheet(Folha de dados) onde queremos criar o o box.

	oView:CreateHorizontalBox( "MASTER" , 100,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	// Associa um View a um box
	oView:SetOwnerView( "GFEA060_GV2" , "MASTER" )
Return oView

Function GFEA060PS(oModel)
	Local lRet := .T.
	Local nOpc     := (oModel:GetOperation())
	Local cQuery     := ""
	Local cAliasComp := ""
	
	If nOpc != 5
		If FwFldGet("GV2_ATRCAL") == "11" .AND. FwFldGet("GV2_SERVI") == "2"
			Help( ,, 'HELP',, "Quando o componente utilizar o cálculo sobre a Quantidade de Serviço deverá ser selecionado o campo Serviço", 1, 0) //"Quando o campo Pedágio for SIM, a Categoria do Valor deve ser Pedágio"
			lRet := .F.
		EndIf
		If FwFldGet("GV2_PEDAG") == "2".AND.FwFldGet("GV2_CATVAL") == "4"
			Help( ,, 'HELP',, STR0011, 1, 0) //"Quando o campo Pedágio for NÃO, a Categoria do Valor deve ser diferente de Pedágio"
			lRet := .F.
		EndIf
		If FwFldGet("GV2_ATRCAL") <> "8" .And. FwFldGet("GV2_VLDIAR") == "1"
			oModel:LoadValue("GFEA060_GV2","GV2_VLDIAR","2")
		Endif
		If FwFldGet("GV2_PEDAG") == "1".AND.FwFldGet("GV2_CATVAL") != "4"
			Help( ,, 'HELP',, STR0010, 1, 0) //"Quando o campo Pedágio for SIM, a Categoria do Valor deve ser Pedágio"
			lRet := .F.
		EndIf	
			
	Else   // validação de relacionamento, devido a problemas de dicionario, a validação é feita no programa

		dbSelectArea("GUY")
		dbSetOrder(01)
		dbGoTop()
		While !Eof()
		    If GUY->GUY_CDCOMP == GV2->GV2_CDCOMP
			    Help( ,, 'HELP',, STR0012, 1, 0) //"Não é possivel excluir Componente que possui relacionamento."
				lRet := .F.
		    EndIf
			GUY->(DbSkip(1))
		EndDo

		If lRet
			dbSelectArea("GV1")
			dbSetOrder(01)
			dbGoTop()
			While !Eof()
				If GV1->GV1_CDCOMP == GV2->GV2_CDCOMP
    			    Help( ,, 'HELP',, STR0012, 1, 0) //"Não é possivel excluir Componente que possui relacionamento."
			   		lRet := .F.
			    EndIf
				GV1->(DbSkip(1))
			EndDo
		EndIf
		If lRet
			dbSelectArea("GUC")
			dbSetOrder(01)
			dbGoTop()
			While !Eof()
				If GUC->GUC_CDCOMP == GV2->GV2_CDCOMP
					Help( ,, 'HELP',, STR0012, 1, 0) //"Não é possivel excluir Componente que possui relacionamento."
					lRet := .F.
			    EndIf
				GUC->(DbSkip(1))
			EndDo
		EndIf
		If lRet
			dbSelectArea("GVB")
			dbSetOrder(01)
			dbGoTop()
			While !Eof()
				If GVB->GVB_CDCOMP == GV2->GV2_CDCOMP
				    Help( ,, 'HELP',, STR0012, 1, 0) //"Não é possivel excluir Componente que possui relacionamento."
					lRet := .F.
			    EndIf
				GVB->(DbSkip(1))
			EndDo
		EndIf
		If lRet
			dbSelectArea("GWI")
			dbSetOrder(01)
			dbGoTop()
			While !Eof()
				If GWI->GWI_CDCOMP == GV2->GV2_CDCOMP
    			    Help( ,, 'HELP',, STR0012, 1, 0) //"Não é possivel excluir Componente que possui relacionamento."
			   		lRet := .F.
			    EndIf
				GWI->(DbSkip(1))
			EndDo
		EndIf

	EndIf
	
	// Se o campo Serviço for alterado para Sim, deve verificar se o componente está
	// vinculado a alguma outra tabela que já possui um outro componente de serviço.
	// Neste caso, o sistema só deverá permitir realizar a alteração caso esteja
	// parametrizado com Serviço por Tipo de Ocorrência (MV_SERVTO = 1 - Sim).
	If nOpc == 4 .And. FwFldGet("GV2_SERVI") == "1" .And. GV2->GV2_SERVI == "2" .And. SuperGetMV("MV_SERVTO",.F.,"2") == "2"
	
		cQuery := " SELECT GUY.GUY_NRTAB"
		cQuery +=   " FROM "+RetSQLName("GUY")+" GUY"
		cQuery +=  " INNER JOIN "+RetSQLName("GV2")+" GV2"
		cQuery +=     " ON GV2.GV2_FILIAL = '"+xFilial('GV2')+"'"
		cQuery +=    " AND GV2.GV2_CDCOMP = GUY_CDCOMP"
		cQuery +=    " AND GV2.GV2_SERVI  = '1'"
		cQuery +=    " AND GV2.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE GUY.GUY_FILIAL = '"+xFilial('GUY')+"'"
		cQuery +=    " AND GUY.D_E_L_E_T_ = ' '"
		cQuery +=    " AND EXISTS (SELECT 1"
		cQuery +=                  " FROM "+RetSQLName("GUY")+" GUY2"
		cQuery +=                 " WHERE GUY2.GUY_FILIAL = GUY.GUY_FILIAL"
		cQuery +=                   " AND GUY2.GUY_CDEMIT = GUY.GUY_CDEMIT"
		cQuery +=                   " AND GUY2.GUY_NRTAB  = GUY.GUY_NRTAB"
		cQuery +=                   " AND GUY2.GUY_NRNEG  = GUY.GUY_NRNEG"
		cQuery +=                   " AND GUY2.GUY_CDCOMP = '"+GV2->GV2_CDCOMP+"'"
		cQuery +=                   " AND GUY2.D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)
		cAliasComp := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasComp,.T.,.T.)

		If !(cAliasComp)->(Eof())
			Help(,, 'HELP',,;
			"Não será possível alterar o valor do campo Serviço para 1 - Sim, porque este componente está vinculado " +;
			"a ao menos uma tabela de frete que já possui um componente de serviço. Só é possível vincular mais de "  +;
			"um componente de serviço a uma tabela de frete quando o sistema está parametrizado com Serviço por "     +;
			"Tipo de Ocorrência (MV_SERVTO = 1 - Sim).", 1, 0) 
			lRet := .F.
		EndIf
		(cAliasComp)->(DbCloseArea())

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA060DAC
Retorna a informação descritiva do atributo para cálculo
Função utilizada para exibir no browse a descrição do atributo de cálculo.
Uso Geral.

@author Lidiomar Fernando dos S. Machado
@since 29/04/13
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA060DAC()
	Local cAtrCalc := GV2->GV2_ATRCALC
	Local cDsCbox := "1=Peso da Carga;2=Valor da Carga;3=Quantidade de Itens;4=Volume da Carga;5=Quantidade de Volumes;6=Distância;7=Quantidade de Entregas;8=Valor Fixo;9=Valor do Frete;10=Quantidade ou Peso Alternativo;11=Qtde Serviço"
	Local aDsCbox := {}
	Local nPosDsCbox

	aDsCbox := STRTOKARR(cDsCbox,";")
	nPosDsCbox := aScan(aDsCbox,{|x| Alltrim(cAtrCalc) $ x })

Return StrTran(aDsCbox[nPosDsCbox],Alltrim(cAtrCalc)+"=")

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA060AUT
Rotina para realizar Validações de habilitação do campo GV2_CATVAL, GV2_IDVLRC
Uso Geral.

@author Ana Claudia da Silva
@since 08/10/13
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA060AUT()
Local lRet := .T.

// O campo "Agrupa por" deve ficar desabilitado quando Categoria for igual a 4=Pedágio e quando "Valor p/RC" for igual a 2=Não
    If !(M->GV2_CATVAL == "4").AND.(M->GV2_IDVLRC == "1")
        lRet := .T.
    ELSE
        lRet := .F.
    EndIf

Return lRet

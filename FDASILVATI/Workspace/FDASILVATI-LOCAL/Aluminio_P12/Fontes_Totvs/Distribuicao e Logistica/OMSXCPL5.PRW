#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "OMSXCPL5.CH"

/*/{Protheus.doc} OMSXCPL5
	Programa com model de negócio responsável por consultar registros de falha do cockpit logístico de um movimento DUD
	Uso TMSXCPL1.
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@return return, return_description
@example
(examples)
@see (links_or_references)
/*/

Static Function ModelDef()

Local oModel
Local oStructDUD := FWFormStruct(1,"DUD")

// cID     Identificador do modelo 
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição

oModel := MPFormModel():New("OMSXCPL5", /*bPre*/, /* bPost*/, /*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição

oModel:AddFields("OMSXCPL5_DUD", Nil, oStructDUD,/*bPre*/,/*bPost*/,/*bLoad*/)
 						
oModel:SetDescription( STR0001 ) // Situação do movimento de viagem
oModel:GetModel( "OMSXCPL5_DUD" ):SetDescription( STR0001 ) // "Situação do movimento de viagem"

oModel:SetPrimaryKey({"DUD_FILIAL"+"DUD_FILDOC"+"DUD_DOC"+"DUD_SERIE"+"DUD_FILORI"+"DUD_VIAGEM"})

Return oModel

Static Function ViewDef()
Local oModel := FWLoadModel("OMSXCPL5")
Local oStructDUD := FWFormStruct(2,"DUD",{|cCampo|  AllTrim(cCampo)+"|" $ "DUD_FILIAL|DUD_FILDOC|DUD_DOC|DUD_SERIE|DUD_FILORI|DUD_VIAGEM|DUD_SITCPL|DUD_MSGCPL|DUD_DATCPL|DUD_HORCPL|"})
Local oView := FWFormView():New()

oView:SetModel(oModel)

oView:AddField("OMSXCPL5_DUD", oStructDUD)

oView:CreateHorizontalBox("MASTER", 100)

oView:SetOwnerView("OMSXCPL5_DUD", "MASTER")

Return oView
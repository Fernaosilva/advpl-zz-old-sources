#INCLUDE "GFEA021.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA021()
Cadastro de Regioes


@author Luiz Fernando Soares
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA021()

Local oBrowse 

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("GU9")      // Alias da tabela utilizada
oBrowse:SetMenuDef("GFEA021") // Nome do fonte onde esta a função MenuDef
oBrowse:SetDescription(STR0001)   // Descrição do browse //"Regiões"

oBrowse:Activate()                
 
Return(Nil)

//------------------------------------------------------------------------------------//
//----------------------------FUNCAO MENUDef()----------------------------------------//
//------------------------------------------------------------------------------------//
Static Function MenuDef()

Local aRotina := {}                                           
//-------------------------------------------------------

// Adiciona botões do browse

//-------------------------------------------------------

ADD OPTION aRotina TITLE STR0002    ACTION STR0003           OPERATION 1 ACCESS 0 //"Pesquisar"###"AxPesqui"
ADD OPTION aRotina TITLE STR0004    ACTION "VIEWDEF.GFEA021" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE STR0005    ACTION "VIEWDEF.GFEA021" OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina TITLE STR0006    ACTION "VIEWDEF.GFEA021" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE STR0007    ACTION "VIEWDEF.GFEA021" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE STR0008    ACTION "VIEWDEF.GFEA021" OPERATION 9 ACCESS 0 //"Copiar"
ADD OPTION aRotina TITLE STR0009    ACTION "VIEWDEF.GFEA021" OPERATION 8 ACCESS 0 //"Imprimir"

Return aRotina 


//------------------------------------------------------------------------------------//
//----------------------------FUNCAO ModelDef()---------------------------------------//
//------------------------------------------------------------------------------------//
Static Function ModelDef() 

Local oModel 

// cID     Identificador do modelo
// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
// bPost   Code-Block de validação do formulário de edição
// bCommit Code-Block de persistência do formulário de edição
// bCancel Code-Block de cancelamento do formulário de edição
oModel := MPFormModel():New("GFEA021", /*bPre*/,{ |oX| GFEA021INC( oX ) },/*bPost*/,/*bCommit*/, /*bCancel*/)
// cId          Identificador do modelo
// cOwner       Identificador superior do modelo
// oModelStruct Objeto com  a estrutura de dados
// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
// bPost        Code-Block de validação do formulário de edição
// bLoad        Code-Block de carga dos dados do formulário de edição
oModel:AddFields("GFEA021_GU9", Nil, FWFormStruct(1,"GU9"),/*bPre*/,/*bPost*/,/*bLoad*/)    

oModel:AddGrid("GFEA021_GUA","GFEA021_GU9",FWFormStruct(1,"GUA"),/*bLinePre*/, { |oMdlG| GFEA021BRW( oMdlG ) }/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:GetModel("GFEA021_GUA"):SetUniqueLine({"GUA_NRCID"})
oModel:SetRelation("GFEA021_GUA",{{"GUA_FILIAL",'xFilial("GU9")'},{"GUA_NRREG","GU9_NRREG"}},"GUA_FILIAL+GUA_NRREG")
oModel:SetPrimaryKey({"GU9_FILIAL", "GU9_NRREG"})
oModel:GetModel("GFEA021_GUA"):SetDelAllLine(.T.)

oModel:SetOptional("GFEA021_GUA", .T. )

oModel:AddGrid("GFEA021_GUL","GFEA021_GU9",FWFormStruct(1,"GUL"),/*bLinePre*/,{|oMdlG| GFEA021GUL( oMdlG ) }/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
oModel:GetModel("GFEA021_GUL"):SetUniqueLine({"GUL_CEPINI"})
oModel:SetRelation("GFEA021_GUL",{{"GUL_FILIAL",'xFilial("GU9")'},{"GUL_NRREG","GU9_NRREG"}},"GUL_FILIAL+GUL_NRREG")
oModel:SetPrimaryKey({"GU9_FILIAL", "GU9_NRREG"})
oModel:GetModel("GFEA021_GUL"):SetDelAllLine(.T.)  
//oModel:SetVldActivate ( { |oX| GFEA021DEL( oX ) } )  

oModel:SetOptional("GFEA021_GUL", .T. )

Return(oModel)

//------------------------------------------------------------------------------------//
//----------------------------FUNCAO ViewDef()----------------------------------------//
//------------------------------------------------------------------------------------//

Static Function ViewDef()
Local oModel := FWLoadModel("GFEA021")
Local oView 
Local oStructGUA := FWFormStruct(2,"GUA")
Local oStructGUL := FWFormStruct(2,"GUL")
Local nOpc := oModel:GetOperation()
 
oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField( "GFEA021_GU9" , FWFormStruct(2,"GU9") )
oStructGUA:RemoveField("GUA_NRREG")
oStructGUL:RemoveField("GUL_NRREG")

oView:AddGrid( "GFEA021_GUA" , oStructGUA )
oView:AddGrid( "GFEA021_GUL" , oStructGUL )
oView:CreateHorizontalBox( "MASTER" , 15 )
oView:CreateHorizontalBox( "DETAIL" , 85 )

oView:CreateFolder("IDFOLDER","DETAIL")
oView:AddSheet("IDFOLDER","IDSHEET01",STR0010) //"Regiões X Cidades"
oView:AddSheet("IDFOLDER","IDSHEET02",STR0011) //"Região X Cep"

oView:CreateHorizontalBox( "DETAILCID"  , 100,,,"IDFOLDER","IDSHEET01" )
oView:CreateHorizontalBox( "DETAILCEP"  , 100,,,"IDFOLDER","IDSHEET02" )

oView:SetOwnerView( "GFEA021_GU9" , "MASTER" )
oView:SetOwnerView( "GFEA021_GUA" , "DETAILCID" )
oView:SetOwnerView( "GFEA021_GUL" , "DETAILCEP" )

oView:AddUserButton( 'Relacionar Cidades', 'MAGIC_BMP', {|oModel| GFEA021A(oModel)} )

 
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA021GUL
Rotina de validação do grid da tabela GUL (Faixa de CEP)
Uso Geral.

@param   oMOdelGrid        Model do grid da tabela

@author Luiz Fernando Soares
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
function GFEA021GUL(oModelGrid)
Local lRet       := .T.
Local oModel     := oModelGrid:GetModel( 'GFEA021_GUL' )
local nOpc       := (oModel:GetOperation())

if nOpc == 3 .Or. nOpc == 4
	if FWFldGet( 'GUL_CEPINI' ) > FWFldGet( 'GUL_CEPFIM' ) .and. FWFldGet( 'GUL_CEPFIM' ) <> " "
		PutHelp("PFRM022I",{STR0012},{STR0012},{STR0012}) //"CEP Inicial maior que CEP Final"###"CEP Inicial maior que CEP Final"###"CEP Inicial maior que CEP Final"
		HELP(" ",1,"FRM022I")
		lRet := .F.
	endif
endif

return (lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA021BRW
Rotina de validação do grid da tabela GUA (Regiao X Cidade)
Uso Geral.

@param   oModelGrid        Model do grid da tabela

@author Luiz Fernando Soares
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
function GFEA021BRW (oModelGrid)                                    
Local lRet       := .T.
Local oModel     := oModelGrid:GetModel( 'GFEA021_GUA' )
local nOpc       := (oModel:GetOperation()) 



if nOpc == 3 .Or. nOpc == 4    

    dbSelectArea("GU7")
    dbSetOrder(1)
         
    If GU7->( dbSeek( xFilial( 'GU7' ) + FwFldGet( 'GUA_NRCID' ) ) ) 
    	if GU7->GU7_SIT == "2"        
	    	Help( ,, 'Help',, STR0029, 1, 0 ) //"Cidade com a situação Inativa"
	    	lRet := .F.
	    endif
	//else
	  //	Help( ,, 'Help',, 'Cidade inexistente', 1, 0 )
    endif  
    
endif     


return (lRet) 

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA021INC 
Rotina para Validar os dados no momento da inclusão ou alteração
Uso Geral.

@param   oModel        Objeto do model principal
@author Luiz Fernando Soares
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
function GFEA021INC (oModel)
Local lRet      := .T.
local nOpc      := (oModel:GetOperation())                                                
Local nI        := 0                                
Local nLineaUX  := 0
local cCidade   := ''
Local cQuery    := ''
Local cTmp      := ''
Local aArea     := GetArea()
Local lGUA      := .F. // Flag responsavel por verificar se há algum registro na tabela GUA
Local lGUL      := .F. // Flag responsavel por verificar se há algum registro na tabela GUL

if nOpc == 3 .Or. nOpc == 4
    

	DbSelectArea('GU9')
	Chkfile( 'GU9',,'GU9BF')
    
	If FwFldGet('GU9_DEMCID') == '1'   
    	
    	//Não incluir mais de uma região com o campo Demais Cidades como Sim para a mesma UF.
    	dbSelectArea('GU9BF')
    	dbSetOrder(03)
    	If dbSeek(xFilial('GU9')+FwFldGet('GU9_CDUF'))   
    	    While !Eof() .And. xFilial('GU9')+FwFldGet('GU9_CDUF') == GU9BF->GU9_FILIAL+GU9BF->GU9_CDUF .And. FwFldGet('GU9_NRREG') != GU9BF->GU9_NRREG
	        	If GU9BF->GU9_DEMCID == '1'
	        		Help( ,, 'Help',, STR0025+M->GU9_CDUF, 1, 0 )  //"Já existe um registro com a opção Demais cidades? como 'Sim' para a UF: "
			   		lRet := .F.
	        	EndIf   
        	GU9BF->(dbSkip())
        	EndDo
        EndIf
   
    EndIf
    
    
	oModelGUA := oModel:GetModel( "GFEA021_GUA" )
	nLineaUX := oModelGUA:nLine
	For nI := 1 To oModelGUA:GetQtdLine()
		oModelGUA:GoLine( nI )
	
		If !oModelGUA:IsDeleted() .and. FWFldGet( 'GUA_NRCID' ) <> " "  
			lGUA := .T. // Se há algum registro na tabela GUA 
			dbSelectArea("GU7")
			dbSetOrder(1)
			If !GU7->( dbSeek( xFilial( 'GU7' ) + FwFldGet( 'GUA_NRCID' ) ) )
				Help( ,, 'Help',, STR0030, 1, 0 ) //"Cidade inexistente"
				lRet := .F.
			endif
		endif
			
	Next
	oModelGUA:GoLine( nLineaUX )
	
	dbSelectArea("GU9")
	dbSetOrder(1)
	If M->GU9_DEMCID == "1" .or. M->GU9_SIT == "2"
		oModelGUA := oModel:GetModel( "GFEA021_GUA" )
		nLineaUX := oModelGUA:nLine
		For nI := 1 To oModelGUA:GetQtdLine()
			oModelGUA:GoLine( nI )
			If nI == 1
				If oModelGUA:IsUpDated() //.OR. !Empty( FWFldGet( 'GUA_NRREG' ) )
					PutHelp("PFRM022F",{STR0013},{STR0013},{STR0013}) //"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa"
					PutHelp("SFRM022F",{STR0014},{STR0014},{STR0015}) //"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou Faixa de CEP"
					HELP(" ",1,"FRM022F","FRM022F" )
					lRet := .F.
				EndIf
			Else
				If !oModelGUA:IsDeleted()
					PutHelp("PFRM022F",{STR0013},{STR0013},{STR0013}) //"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa"###"Região Demais Cidades ou Inativa"
					PutHelp("SFRM022F",{STR0014},{STR0014},{STR0015}) //"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou Faixa de CEP"
					HELP(" ",1,"FRM022F","FRM022F" )
					lRet := .F.
				endif
				
			endif
		Next
		oModelGUA:GoLine( nLineaUX )
		
		If lRet
			oModelGUL := oModel:GetModel( "GFEA021_GUL" )
			nLineaUX := oModelGUL:nLine
			For nI := 1 To oModelGUL:GetQtdLine()
				oModelGUL:GoLine( nI )
				If !oModelGUL:IsDeleted() .And. !Empty(FWFldGet('GUL_CEPINI')) 
					lGUL := .T. // Flag para ver se há algum registro na   
				EndIf	
				If nI == 1
					If (oModelGUL:IsUpDated().OR. !Empty( FWFldGet( 'GUL_NRREG' ) )) .and. GU9->GU9_DEMCID == '1'
						PutHelp("PFRM022F",{STR0016},{STR0016},{STR0016}) //"Região setada como Demais Cidades"###"Região setada como Demais Cidades"###"Região setada como Demais Cidades"
						PutHelp("SFRM022F",{STR0014},{STR0014},{STR0015}) //"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou Faixa de CEP"
						HELP(" ",1,"FRM022F","FRM022F" )
						lRet := .F.
					EndIf
				Else
					If !oModelGUL:IsDeleted()
						PutHelp("PFRM022F",{STR0016},{STR0016},{STR0016}) //"Região setada como Demais Cidades"###"Região setada como Demais Cidades"###"Região setada como Demais Cidades"
						PutHelp("SFRM022F",{STR0014},{STR0014},{STR0015}) //"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou CEP"###"Não é possivel incluir Cidade ou Faixa de CEP"
						HELP(" ",1,"FRM022F","FRM022F" )
						lRet := .F.
					endif
					
				endif
			Next
			oModelGUL:GoLine( nLineaUX )
		EndIf
	endif	
	
	if FWFldGet( 'GUA_NRCID' ) <> " " .and. FWFldGet( 'GUL_CEPINI' ) <> " " 
		oModelGUA := oModel:GetModel( "GFEA021_GUA" )
		oModelGUL := oModel:GetModel( "GFEA021_GUL" )
		//nLineaUX := oModelGUA:nLine
		If !oModelGUA:IsDeleted() .and. !oModelGUL:IsDeleted()
			PutHelp("PFRM022D",{STR0017},{STR0017},{STR0017}) //"Região Inválida "###"Região Inválida "###"Região Inválida "
			PutHelp("SFRM022D",{STR0018},{STR0018},{STR0018}) //"Região possui vínculo com cidade e CEP"###"Região possui vínculo com cidade e CEP"###"Região possui vínculo com cidade e CEP"
			HELP(" ",1,"FRM022D","FRM022D" )
			lRet := .F.
		                 
		endif
	endif
	
	IF(SuperGetMV('MV_TIPREG',,'2') == '2')
		cCidade     := FwFldGet('GUA_NRCID')
		cQuery := ""
		cQuery += "SELECT COUNT(*) QTD FROM " + RetSQLName( 'GUA' ) + " GUA "
		cQuery += "WHERE GUA_FILIAL = '   ' "
		cQuery += "AND GUA_NRCID = '" + cCidade + "' "
		cQuery += "AND GUA_NRREG <> '" + FwFldGet('GU9_NRREG') + "' "
		cQuery += "AND D_E_L_E_T_ = ' ' "
		cTmp := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry(,,cQuery), cTmp, .T., .F. )
		If (cTmp)->QTD > 0
			Help( ,, 'Help',, STR0026, 1, 0 )  //"Cidade ja cadastrada para outra regiao"
			lRet := .F.
			
		EndIf
		(cTmp)->(dbCloseArea())
			    
	EndIf  
	
	//Percorre o grid de Ceps para ver se há registro 
	oModelGUL := oModel:GetModel( "GFEA021_GUL" )
	nLineaUX := oModelGUL:nLine
	For nI := 1 To oModelGUL:GetQtdLine()
		oModelGUL:GoLine( nI )
		If !oModelGUL:IsDeleted() .And. !Empty(FWFldGet('GUL_CEPINI')) .And. !Empty(FWFldGet('GUL_CEPFIM')) .And. !lGUL
			lGUL := .T. // Flag para ver se há algum registro 
		EndIf	
	Next
	oModelGUL:GoLine( nLineaUX )
			
	//não permite alterar uma região com relacionamentos de cidades para Demais Cidades como Sim.
	If (lGUA .Or. lGUL) .And. M->GU9_DEMCID == '1'
		Help( ,, 'Help',, STR0028, 1, 0 ) //"Não é possível uma região com cidades ou Cep´s relacionadas e a opção Demais Cidades igual a 'Sim'."
		lRet := .F.
	EndIf 
	
	//Não permite a região ter cidades e ceps cadastrados
	If lGUA .And. lGUL 
		Help( ,, 'Help',, STR0031, 1, 0 ) //"Não é possível uma região com cidades e Cep´s relacionadas."
		lRet := .F.    
	EndIf 
	
	If (!lGUA .And. !lGUL) .And.  M->GU9_DEMCID == '2' 
		Help( ,, 'Help',, 'Deve haver pelo menos um registro nas abas Regiões X Cidades ou Região X Cep .', 1, 0 )
		lRet := .F. 
	EndIf
	
	
GU9BF->( dbCloseArea() )	
	 
endif
Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} ValidaCEP
Rotina chamada no Dicionario para fazer as validacoes referentes 
as faixas de CEP
Uso Geral.

@sample ValidaCEP()

@author Luiz Fernando Soares
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function GFEValCEP()      
Local oModel    := FwModelActive() 
Local oModelGUL := oModel:GetModel( "GFEA021_GUL" )
Local lRet      := .T.
Local nI        := 0   
Local nLin      := oModelGUL:nLine
Local cCEP      := ''
Local cQuery    := ''
Local cTmp      := ''
Local aArea     := GetArea()


If     'GUL_CEPINI' $ ReadVar()
	cCEP     := FwFldGet('GUL_CEPINI')
ElseIf 'GUL_CEPFIM' $ ReadVar()
	cCEP     := FwFldGet('GUL_CEPFIM')
EndIf  
                                                   
For nI := 1 To oModelGUL:GetQtdLine()
	oModelGUL:GoLine( nI )
	If !oModelGUL:IsDeleted()
		If nI <> nLin   // Se a linha nao eh a do proprio campo
			If  oModelGUL:GetValue( 'GUL_CEPINI' )  <= cCEP .AND. cCEP <= oModelGUL:GetValue( 'GUL_CEPFIM' ) 
				PutHelp("PFRM022H",{STR0021},{STR0021},{STR0021}) //"CEP esta contido em faixa ja cadastrada"###"CEP esta contido em faixa ja cadastrada"###"CEP esta contido em faixa ja cadastrada"
				HELP(" ",1,"FRM022H")
				lRet := .F.
			EndIf
		EndIf
	EndIf
Next     

If SuperGetMV('MV_TIPREG',,'2') == '2'
	cQuery := ""
	cQuery += "SELECT COUNT(*) QTD FROM " + RetSQLName( 'GUL' ) + " GUL "
	cQuery += "WHERE GUL_FILIAL = '   ' "
	cQuery += "AND GUL_CEPINI <= '" + cCEP + "' "
	cQuery += "AND GUL_CEPFIM >= '" + cCEP + "' "
	cQuery += "AND GUL_NRREG <> '" + FwFldGet('GU9_NRREG') + "' "
	cQuery += "AND D_E_L_E_T_ = ' ' "
	cTmp := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry(,,cQuery), cTmp, .T., .F. )
	If (cTmp)->QTD > 0
		Help( ,, 'Help',, STR0027 + SuperGetMV('MV_TPREG',,'2'), 1, 0 )  //"Este CEP esta contido em faixa ja cadastrada para outra regiao   "
		lRet := .F.
		
	EndIf
	(cTmp)->(dbCloseArea())
EndIf


oModelGUL:GoLine( nLin )  
RestArea( aArea )
Return lRet

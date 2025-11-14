#include "VDFA040.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VDFA040    ³ Autor ³ Totvs                    ³ Data ³ 19/11/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cadastro de Candidato x Concurso / Controle de Requisitos.         ³±±
±±³          ³                                                                   ³±±
±±³          ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±±±±±±±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄ¿±±
±±³Programador   ³ Data   ³ PRJ/REQ-Chamado ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Nivia F.      ³19/11/13³PRJ. M_RH001     ³-GSP-Cadastro de Candidato x Concurso /     ³±±
±±³              ³        ³REQ. 001851      ³  Controle de Requisitos.                   ³±±
±±³Marcos Pereira³18/12/14³                 ³-Implementacao da Desistencia de Estagiario,³±±
±±³              ³        ³                 ³pois não foi desenvolvido conf.especificacao³±±
±±³              ³        ³                 ³-AjustaSX3 para ajustar x3_when dos campos  ³±±
±±³              ³        ³                 ³ REY_SITUAC e REY_EXONER                    ³±±
±±³              ³        ³                 ³                                            ³±±
±±³Oswaldo L     ³27-04-17³DRHPONTP300      ³ Entre os dias 24-04-17 e 26-04-17			 ³±±
±±³				 ³        ³                 ³ baixamos os fontes do TFS das pastas		 ³±±
±±³              ³        ³					³ MAIN, 12.1.14 e 12.1.16. Conforme			 ³±±
±±³              ³        ³					³ solicitado fizemos merge delas,depois		 ³±±
±±³              ³        ³					³ removemos alteracoes em SX				 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//------------------------------------------------------------------------------
/*/{Protheus.doc} VDFA040
Cadastro de Candidato x Concurso / Controle de Requisitos.

@sample 	VDFA040()

@param		
						
@return		aRotina 

@author	    Nivia Ferreira			
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDFA040()
Local oBrowse

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'SQG' )
oBrowse:SetDescription(STR0001) //'Manutenção dos Candidatos'
oBrowse:AddLegend( "QG_SITUAC=='001' .or. Empty(QG_SITUAC) ", "GREEN" , STR0018)  //"Diponível"
oBrowse:AddLegend( "QG_SITUAC=='002'", "RED"  , STR0019) //"Admitido"
oBrowse:AddLegend( "QG_SITUAC=='FUN'", "BLUE"   , STR0020) //"Servidor"
oBrowse:DisableDetails()
oBrowse:Activate()

Return NIL


//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Incluindo opção no Menu do browse.

@sample 	MenuDef()

@param		
						
@return		aRotina 

@author	    Nivia Ferreira			
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0002  Action 'VIEWDEF.VDFA040' OPERATION 2 ACCESS 0//'Visualizar'
ADD OPTION aRotina Title STR0003  Action 'VIEWDEF.VDFA040' OPERATION 4 ACCESS 0//'Manutenção'

Return aRotina


//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Cria a estrutura a ser usada no Modelo de Dados.

@sample 	ModelDef()

@param		
						
@return		oModel	Retorna o Modelo de dados 

@author	    Nivia Ferreira			
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
// 
Local oStruSQG := FWFormStruct( 1, 'SQG', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruREY := FWFormStruct( 1, 'REY', /*bAvalCampo*/, /*lViewUsado*/ )
Local oStruREZ := FWFormStruct( 1, 'REZ', /*bAvalCampo*/, /*lViewUsado*/ )
Local oModel

                            
bCpoInit1 := {|| oModel:GetValue("SQGMASTER", "QG_CIC") } 
oStruREy:SetProperty('REY_CPF', MODEL_FIELD_INIT, bCpoInit1 )
/*
bCpoInit1 := {|| oModel:GetValue("REYDETAIL", "REY_CPF") } 
oStruREZ:SetProperty('REZ_CPF', MODEL_FIELD_INIT, bCpoInit1 )
*/
oStruREY:SetProperty('REY_CPF',    MODEL_FIELD_OBRIGAT, .F. )
oStruREY:SetProperty('REY_CLASSI',	MODEL_FIELD_VALID,{||VldClassi()})
oStruREY:SetProperty('REY_SITUAC',	MODEL_FIELD_VALID,{||VldCposREY()})
oStruREY:SetProperty('REY_EXONER',	MODEL_FIELD_VALID,{||VldCposREY()})
oStruREZ:SetProperty('REZ_CPF',    MODEL_FIELD_OBRIGAT, .F. )
oStruREZ:SetProperty('REZ_NOME',   MODEL_FIELD_OBRIGAT, .F. )
oStruREZ:SetProperty('REZ_CODCON', MODEL_FIELD_OBRIGAT, .F. )
oStruREZ:SetProperty('REZ_DESCON', MODEL_FIELD_OBRIGAT, .F. )  
oStruREZ:SetProperty('REZ_CODFUN', MODEL_FIELD_OBRIGAT, .F. )

If FUNNAME() == 'VDFM010'
	oStruSQG:SetProperty("QG_CIC",MODEL_FIELD_WHEN,{||.T.})
EndIf	

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('VDFA040MODEL', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'SQGMASTER', /*cOwner*/, oStruSQG )     

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'REYDETAIL', 'SQGMASTER', oStruREY, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:AddGrid( 'REZDETAIL', 'REYDETAIL', oStruREZ, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )    


// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'REYDETAIL', { { 'REY_FILIAL', 'FWxFilial( "REY" )' }, { 'REY_CPF', 'QG_CIC' } }, REY->( IndexKey( 1 ) ) )
oModel:SetRelation( 'REZDETAIL', { { 'REZ_FILIAL', 'FWxFilial( "REZ" )' }, { 'REZ_CPF', 'REY_CPF' }, { 'REZ_CODCON', 'REY_CODCON' },{ 'REZ_CODFUN', 'REY_CODFUN' }} , REZ->( IndexKey( 1 ) ) )
                                          
                                       
// Liga o controle de nao repeticao de linha        
oModel:GetModel( 'REZDETAIL' ):SetUniqueLine( { 'REZ_CODREQ' } ) 
oModel:GetModel( 'REYDETAIL' ):SetUniqueLine( { 'REY_CODCON' } )

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0004 )//'Modelo de Curriculos'

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'SQGMASTER' ):SetDescription( STR0005 )//'Dados do Curriculo'
oModel:GetModel( 'REYDETAIL' ):SetDescription( STR0017 )
oModel:GetModel( 'REZDETAIL' ):SetDescription( STR0006  )//'Requisitos dos Concursos do Curriculo'

                                                    

//Permissão de grid sem dados
oModel:GetModel( 'REZDETAIL' ):SetOptional( .T. )   
oModel:GetModel( 'REYDETAIL' ):SetOptional( .T. )                                            
//Não permite alterar as linhas do grid.
oModel:GetModel( 'REYDETAIL' ):SetNoDeleteLine( .F. )    

Return oModel


//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado.

@sample 	ViewDef()

@param		
						
@return		oView	Retorna o objeto de View criado 

@author	    Nivia Ferreira			
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function ViewDef()

Local oStruSQG := FWFormStruct( 2, 'SQG' )
Local oStruREY := FWFormStruct( 2, 'REY' )
Local oStruREZ := FWFormStruct( 2, 'REZ' ) 

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'VDFA040' )
Local oView
Local nOper   := ALTERA

//Remove campos da struct
oStruREY:RemoveField( 'REY_CPF' )
oStruREY:RemoveField( 'REY_FILIAL' )
oStruREY:RemoveField( 'REY_NOME' )
oStruREZ:RemoveField( 'REZ_FILIAL' )
oStruREZ:RemoveField( 'REZ_CPF' )
oStruREZ:RemoveField( 'REZ_NOME' )
oStruREZ:RemoveField( 'REZ_CODCON' )
oStruREZ:RemoveField( 'REZ_DESCON' )  
oStruREZ:RemoveField( 'REZ_CODFUN' )

oStruSQG:SetProperty('*', MVC_VIEW_CANCHANGE  ,.F.)

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )


//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_SQG', oStruSQG, 'SQGMASTER' )

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_REY',  oStruREY,  'REYDETAIL' )
oView:AddGrid(  'VIEW_REZ',  oStruREZ,  'REZDETAIL' )
                               
// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'SUPERIOR',  20 )
oView:CreateHorizontalBox( 'INFERIOR1', 40 )
oView:CreateHorizontalBox( 'INFERIOR2', 40 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_SQG', 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_REY', 'INFERIOR1')
oView:SetOwnerView( 'VIEW_REZ', 'INFERIOR2')

// Liga a identificacao do componente
oView:EnableTitleView( 'VIEW_SQG' )
oView:EnableTitleView( 'VIEW_REY', STR0007, RGB( 224, 30, 43 )  )//"Funções do Curriculo"
oView:EnableTitleView( 'VIEW_REZ', STR0008, 0 )       //"Requisitos do Curriculo / Função"

oView:AddUserButton(STR0009,"QCLASSI",    {|oView|QCLASSI(),oView:Refresh()}) 								  	//"Reclassificar"
oView:AddUserButton(STR0024,"DESISTENCIA",{|oView|DESISTENCIA(),oView:Refresh()}) 							  	//"Desistência"
oView:AddUserButton(STR0010,"VDFM040",    {|oView|oModel := FWModelActive(),VDFM040(),   oView:Refresh()})     	//"Incl.Fol.Pagto."
oView:AddUserButton(STR0011,"VDF040CANC", {|oView|oModel := FWModelActive(),VDF040CANC(),oView:Refresh()})     	//"Exclui Item Nomeação"

// Define fechamento da tela
oView:SetCloseOnOk( {||.T.} )
Return oView         

                                                  
//------------------------------------------------------------------------------
/*/{Protheus.doc} VDF040CANC
Cancelamento do item.

@sample 	VDF040CANC()

@param	
			
@author	    Nivia Ferreira				
@since		30/07/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Function VDF040CANC()
Local aArea   := GetArea()    
Local cCmd    := ''     
        
dbSelectArea("RI6")
DbSetOrder(1)
//Filial+TabOri+Cpf+FilMat+Mat

If  (RI6->(DbSeek(FWXFILIAL("RI6")+'REY'+FwFldGet( 'REY_CPF' )))) .And. RI6_CLASTP=='01'

	If !Empty(RI6_NUMDOC)
	
		MsgAlert(STR0022)//'Já houve a publicação do Item e não poderá ser excluído.'
		
	ElseIf MsgYesNo(STR0012)//"Confirma a exclusão do item de nomeação ? A data de nomeação e posse também serão excluídas."

		Begin Transaction

	    cCmd := "UPDATE " + RetSqlName( 'REY' )                     +;
   		        " SET  REY_NOMEAC = ' ' " + ","                     +;  
   		        " REY_POSSE= ' ' "                                  +;
    	        " WHERE D_E_L_E_T_= ' ' AND "                       +; 
	            "REY_FILIAL= '" +FwFldGet( 'REY_FILIAL' )+ "' AND " +;  
	            "REY_CPF= '"    +FwFldGet( 'REY_CPF' )   + "' AND " +;  	           
	            "REY_CODCON= '" +FwFldGet( 'REY_CODCON' )+ "' AND " +;  	           	           
	            "REY_CODFUN= '" +FwFldGet( 'REY_CODFUN' )+ "'"           	           	           
	    TCSQLExec(cCmd) 

   
		RecLock("RI6",.F.)
		DbDelete()
		RI6->(MsUnlock())

		MsgAlert(STR0023)//'Excluído com sucesso.'
		
		End Transaction
	Endif
Else	
	Help( ,, 'Help',, STR0013, 1, 0 )//'Não foi encontrado item para ser excluido.'
Endif
         
RestArea(aArea)
Return NIL


//------------------------------------------------------------------------------
/*/ {Protheus.doc} QCLASSI
Query com as regras de Reclassificação.

@sample 	QCLASSI

@param		
						
@return		oView	Retorna o objeto de View criado 

@author	    Nivia Ferreira			
@since		15/08/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------
Static Function QCLASSI()
Local oModel  := FWModelActive()
Local aArea   := GetArea()
Local nOper   := oModel:GetOperation()
Local cQryTmp := ' '
Local nRet    := 0

If VDFCATEG(FwFldGet('REY_CODFUN')) $ 'EG'
	cQryTmp += "SELECT MAX(REY_CLASSI+1) CLASSI" 
    cQryTmp += "FROM "+ RetSqlName("REY") + " REY, " + CRLF
    cQryTmp += " WHERE  " + CRLF
	cQryTmp += " REY.REY_FILIAL  ='"+FwxFilial('REY')+"' AND "+ CRLF 
	cQryTmp += " REY.REY_CODCON ='"+FwFldGet('REY_CODCON')+"' AND "+ CRLF
	cQryTmp += " REY.REY_CODFUN ='"+FwFldGet('REY_CODFUN')+"' AND "+ CRLF
	cQryTmp += " REY.D_E_L_E_T_ =' ' "+ CRLF
	cQryTmp := ChangeQuery(cQryTmp)
	dbUseArea(.T., 'TOPCONN', TcGenQry(,, cQryTmp), 'TRBREY', .F., .T. )
    nRet := TRBREY->CLASSI
    TRBREY->(dbCloseArea())
    If !MsgYesNo( STR0014+AllTrim(Str(nRet))+' ?')//'Confirma a Reclassificação para '
    	nRet := FwFldGet('REY_CLASSI')	
    EndIf
	oModel:SetValue( 'REYDETAIL','REY_CLASSI', nRet ) 
ElseIf nOper == MODEL_OPERATION_UPDATE
	MsgAlert(STR0015)//'Reclassificação disponivel apenas para Estagiário'
EndIf
If nOper <> MODEL_OPERATION_UPDATE
	MsgAlert(STR0016)	//'Reclassificação disponivel apenas para Alteração'
EndIf	

RestArea( aArea )
Return


//------------------------------------------------------------------------------
/*/ {Protheus.doc} VLDCLASSI
Função para Validar o campo REY_CLASSI.
@sample 	QCLASSI
@param		
@return	lRet
@author	Everson S P Junior			
@since		07/11/2013
@version	P11.8
/*/
//------------------------------------------------------------------------------ 
Function VldClassi(lbotão)
lRet	:= .T.

If !REYWHEN() .AND. !IsInCallStack("QCLASSI") .AND. !IsInCallStack("VDFM010") 
	Help( ,, 'Help',, STR0021, 1, 0 )//'Utilizar o Botão Reclassifica em "Ações Relacionadas"'
	lRet	:= .F.
EndIf
Return lRet 


//------------------------------------------------------------------------------
/*/ {Protheus.doc} DESISTENCIA
Query com as regras de Reclassificação.

@sample 	DESISTENCIA

@param		
						
@return		oView	Retorna o objeto de View criado 

@author	    Marcos Pereira
@since		18/12/2014
@version	P11.9
/*/
//------------------------------------------------------------------------------
Static Function DESISTENCIA()
Local oModel  := FWModelActive()
Local aArea   := GetArea()
Local nOper   := oModel:GetOperation()
Local lRet    := .f.
Local oDlg, oMainWnd, oData
Local dDtDesist := ctod("//")

If VDFCATEG(FwFldGet('REY_CODFUN')) $ 'EG'
	If !empty(FwFldGet('REY_NOMEAC')) .or. !empty(FwFldGet('REY_POSSE')) .or. !empty(FwFldGet('REY_EXERCI'))
		MsgAlert(STR0025) //"Já existe data de nomeação/posse/exercício. Não pode inserir a desistência."
	ElseIf !(FwFldGet('REY_SITUAC') $ '1/2/3')
		MsgAlert(STR0026) //"A situação atual não permite a desistência."
	Else

		Begin Sequence
		
		DEFINE MSDIALOG oDlg TITLE STR0027  FROM 9,0 TO 25,62 OF oMainWnd //"Data da Desistência"
		      
			@ 20,030 SAY STR0027 + ":"  PIXEL  //"Data da Desistência" 
			@ 20,100 MSGET oData  VAR dDtDesist   PICTURE "@D" Valid F3 SIZE 45,8 OF oDlg PIXEL HASBUTTON 
	
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||lRet:=.t.,,oDlg:End()},{||oDlg:End()})
		
		End Sequence
		
		If lRet		

			If empty(dDtDesist) .or. dDtDesist > dDataBase
				MsgAlert(STR0028) //"Data inválida."
			Else
				oModel:SetValue( 'REYDETAIL','REY_SITUAC', '4' ) 		//Altera a situacao para 4-Desistencia Definitiva
				oModel:SetValue( 'REYDETAIL','REY_EXONER', dDtDesist ) 	//Altera a data de exoneracao
			EndIf
			
		EndIf
			
    EndIf
ElseIf nOper == MODEL_OPERATION_UPDATE
	MsgAlert(STR0029) //'Desistência disponível apenas para Estagiário'
EndIf
If nOper <> MODEL_OPERATION_UPDATE
	MsgAlert(STR0030) //'Desistência disponível apenas para Alteração'
EndIf	

RestArea( aArea )
Return


//------------------------------------------------------------------------------
/*/ {Protheus.doc} VLDCAMPOS
Função para Validar o campos da REY
@sample 	VLDCAMPOS
@param		
@return	lRet
@author	Marcos Pereira
@since		18/12/2014
@version	P11.9
/*/
//------------------------------------------------------------------------------ 
Function VldCposREY()
lRet	:= .T.

If !REYWHEN() .AND. !IsInCallStack("DESISTENCIA") .AND. !IsInCallStack("VDFM010") 
	Help( ,, 'Help',, STR0031, 1, 0 )//"Utilizar o Botão Desistência em 'Ações Relacionadas'"
	lRet	:= .F.
EndIf
Return lRet 






#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA052.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEA052  ³ Autor  ³  Leandro Drumond       		  ³ Data ³25/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Solicitação de férias via Fluig                             	   	    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEA052()                                                   		    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS   		 ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³                ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/   
Function GPEA052()
Local oBrwSRA
Private cAliasTMP
oBrwSRA := FwMBrowse():New()
oBrwSRA:SetAlias( 'SRA' )
oBrwSRA:SetDescription(OemToAnsi(STR0001)) 	  // "Programação Férias"
oBrwSRA:SetmenuDef( 'GPEA052' )
oBrwSRA:Activate()
Return( NIL )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    ³ Autor ³ Emerson Campos        ³ Data ³ 25/03/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu Funcional                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina   := {}
ADD OPTION aRotina TITLE STR0002	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 	//"Pesquisar"
ADD OPTION aRotina TITLE STR0003	ACTION 'VIEWDEF.GPEA052'	OPERATION 2 ACCESS 0	//"Visualizar"
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.GPEA052'	OPERATION 4 ACCESS 0	//"Atualizar"
	
Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ModelDef   ³ Autor ³ Emerson Campos        ³ Data ³25/03/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Modelo de dados e Regras de Preenchimento               		³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ModelDef()                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ModelDef()
Local oStructSRA := FWFormModelStruct():New()
Local oStructSRF:= FWFormModelStruct():New()
Local oStructAPV //Aprovacao
Local oModel
Local bCpSRA	:= {|cCampo| AllTrim(cCampo)+"|" $ "RA_FILIAL|RA_MAT|RA_NOME|"}
Local bCpSRF	:= {|cCampo| AllTrim(cCampo)+"|" $ "RF_FILIAL|RF_MAT|RF_DATABAS|RF_DATAFIM|RF_DFERAAT|RF_DFERVAT|RF_DATAINI|RF_DFEPRO1|RF_DABPRO1|RF_TEMABPE|RF_PERC13S|RF_DFERANT|"}
Local bCpRH3	:= {|cCampo| AllTrim(cCampo)+"|" $ "RH3_CODIGO|"}
Local bCommit	:= {|oModel| Gp052Commit( oModel ) }
Local bValid   	:= {|| .T. }
Local bWhen    	:= {|| .T. }
Local bRelac   	:= {|| }
Local aAux1		:= {}
Local aAux2		:= {}
Local aAux3		:= {}
Local aAux4		:= {}
Local aAux5		:= {}
Local oStructRH3 := FWFormStruct(1, "RH3",bCpRH3)

oModel:= MpFormModel():New("GPEA052", , , bCommit )

oStructRH3:SetProperty( "RH3_CODIGO", MODEL_FIELD_OBRIGAT, .F. )

oModel:AddFields("GPEA052_RH3", NIL, oStructRH3)
	
W052Str(1, @oStructSRA ,"SRA")
oModel:AddFields("GPEA052_SRA", "GPEA052_RH3", oStructSRA , /*{|model,cOper| cOper != "CANSETVALUE"}*/, /*Pos-Validacao*/, /*{|| LoadDados()}*//*Carga*/)
oStructSRA:SetProperty('RA_MAT' , MODEL_FIELD_KEY, .F. )

W052Str(1, @oStructSRF ,"SRF")
oModel:AddFields("GPEA052_SRF", "GPEA052_SRA", oStructSRF , /*Pre-Validacao*/, /*Pos-Validacao*/, /*{|| LoadDados()}*//*Carga*/)
oModel:SetRelation("GPEA052_SRF",{{"RF_FILIAL",'xFilial("SRF")'},{"RF_MAT","RA_MAT"}},SRF->(IndexKey()))

oStructAPV := FWFormStruct(1,"SRF", bCpSRA) //Para nao carregar nada
oStructAPV:AddField(STR0005,				STR0005,				'TMP_APROVA'	,'C'	,1				,0	,		Nil,	Nil	,	{'1='+STR0005,'2='+STR0006}	,	.T.			,		Nil	,		NIL	,		NIL	,		.F.)	//Aprovar
oStructAPV:AddField(STR0007,				STR0007,				'TMP_OBSAPR'	,'M'	,60				,0	,		Nil,	Nil	,	{}						  	,	.F.			,		Nil	,		NIL	,		NIL	,		.F.)	//Observação

oModel:AddFields("GPEA052_APV", "GPEA052_RH3", oStructAPV , /*Pre-Validacao*/, /*Pos-Validacao*/, /*Carga*/)

oModel:GetModel( "GPEA052_SRF" ):SetDescription( "Teste" )
oModel:GetModel( "GPEA052_SRA" ):SetDescription( "Teste" )
oModel:SetPrimaryKey({"RH3_CODIGO"})
oModel:SetActivate( { |oModel| InitCampo( oModel ) } )
Return(oModel)

Static Function InitCampo(oModel)
Local oModelRH3 := oModel:GetModel( "GPEA052_RH3" )
If oModel:GetOperation() == 3
	oModelRH3:SetValue("RH3_CODIGO", "00000")
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ViewDef    ³ Autor ³ Leandro Drumond       ³ Data ³ 01/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizador de dados da rotina.               				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ViewDef()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ViewDef()
Local oModel
Local oView
Local oStructSRF
Local oStructSRA
Local oStructAPV //Aprovacao
Local oStructRH3 	
Local bCpRH3		:= {|cCampo| AllTrim(cCampo)+"|" $ "RH3_CODIGO|"}
Local bCpSRA		:= {|cCampo| AllTrim(cCampo)+"|" $ "RA_FILIAL|RA_MAT|RA_NOME|"}
Local bCpSRF		:= {|cCampo| AllTrim(cCampo)+"|" $ "RF_FILIAL|RF_MAT|RF_DATABAS|RF_DATAFIM|RF_DFERAAT|RF_DFERVAT|RF_DATAINI|RF_DFEPRO1|RF_DABPRO1|RF_TEMABPE|RF_PERC13S|RF_DFERANT|"}

oModel     			:= FwLoadModel("GPEA052")

oView := FWFormView():New()
oView:SetModel(oModel)
oView:SetDescription(OemToAnsi(STR0001))

oStructRH3 	:= FWFormStruct(2, "RH3",bCpRH3)
oStructRH3:SetNoFolder()
oStructRH3:AddGroup( 'GRUPO0', "", '', 2 ) //'Solicitação de férias para:'
oStructRH3:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPO0' )
oView:AddField( "GPEA052_RH3" , oStructRH3 )

oStructSRA := FWFormStruct(2,"SRA",bCpSRA)
oStructSRA:SetNoFolder()
oStructSRA:AddGroup( 'GRUPO1', STR0008, '', 2 ) //'Solicitação de férias para:'
oStructSRA:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPO1' )

oStructSRA:SetProperty( 'RA_MAT' , MVC_VIEW_CANCHANGE, .T. )
oStructSRA:SetProperty( 'RA_MAT' , MVC_VIEW_LOOKUP, "SRAMAT" )

oView:AddField( "GPEA052_SRA" , oStructSRA )

oStructSRF := FWFormStruct(2,"SRF",bCpSRF)
oStructSRF:SetNoFolder()

oStructSRF:AddGroup( 'GRUPO2', STR0009, '', 2 ) //'Período aquisitivo atual:'
oStructSRF:SetProperty( 'RF_MAT' , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' )
oStructSRF:SetProperty( 'RF_MAT' , MVC_VIEW_CANCHANGE, .F. )


oStructSRF:SetProperty( 'RF_DATABAS' , MVC_VIEW_CANCHANGE, .F. )
oStructSRF:SetProperty( 'RF_DATAFIM' , MVC_VIEW_CANCHANGE, .F. )
oStructSRF:SetProperty( 'RF_DFERAAT' , MVC_VIEW_CANCHANGE, .F. )
oStructSRF:SetProperty( 'RF_DFERVAT' , MVC_VIEW_CANCHANGE, .F. )

oStructSRF:SetProperty( 'RF_DATABAS' , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' )
oStructSRF:SetProperty( 'RF_DATAFIM' , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' )
oStructSRF:SetProperty( 'RF_DFERAAT' , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' )
oStructSRF:SetProperty( 'RF_DFERVAT' , MVC_VIEW_GROUP_NUMBER, 'GRUPO2' )

oStructSRF:AddGroup( 'GRUPO3', STR0010, '', 2 ) //"Primeiro período solicitado:"
oStructSRF:SetProperty( 'RF_DATAINI' , MVC_VIEW_GROUP_NUMBER, 'GRUPO3' )
oStructSRF:SetProperty( 'RF_DFEPRO1' , MVC_VIEW_GROUP_NUMBER, 'GRUPO3' )
oStructSRF:SetProperty( 'RF_DABPRO1' , MVC_VIEW_GROUP_NUMBER, 'GRUPO3' )

oStructSRF:AddGroup( 'GRUPO6', STR0013, '', 2 ) //"Complemento da solicitação de férias:"
oStructSRF:SetProperty( 'RF_TEMABPE' , MVC_VIEW_GROUP_NUMBER, 'GRUPO6' )
oStructSRF:SetProperty( 'RF_PERC13S' , MVC_VIEW_GROUP_NUMBER, 'GRUPO6' )

oStructSRF:RemoveField('RF_DFERANT')
oView:AddField( "GPEA052_SRF" , oStructSRF )


oStructAPV := FWFormStruct(2,"SRF", bCpSRA) //Para nao carregar nada

oStructAPV:AddGroup( 'GRUPO7', STR0014, '', 2 ) //"Aprovar solicitação de férias"
						//Campo					,Ordem		,Titulo						,Descricao		,Help					,Tipo 		,Picture  	,PictVar			,F3			,Editavel	,    Folder	,Group				,Combo				,Tam.Combo 	, Init. 	, 		Virtual
oStructAPV:AddField( 'TMP_APROVA',				'70',		STR0005,					STR0005			,			,			'C',		"@!",					,      ,	.T.,			'',				'',				{'1='+STR0005,'2='+STR0006},	0,					'2',			.F.)
oStructAPV:AddField( 'TMP_OBSAPR',				'71',		STR0007,					STR0007			,			, 			'M',		"@!",					,      ,	.T.,			'',				'',				                 ,	0,					'',			.F.)
oStructAPV:SetProperty( 'TMP_APROVA' , MVC_VIEW_GROUP_NUMBER, 'GRUPO7' )
oStructAPV:SetProperty( 'TMP_OBSAPR' , MVC_VIEW_GROUP_NUMBER, 'GRUPO7' )

oView:AddField( "GPEA052_APV" , oStructAPV )

oView:CreateHorizontalBox("SELRH3"	,1)
oView:CreateHorizontalBox("SELFUNC"	,13)
oView:CreateHorizontalBox("SOLFER"	,70)
oView:CreateHorizontalBox("APROVA"	,16)

oView:SetOwnerView( "GPEA052_RH3","SELRH3")
oView:SetOwnerView( "GPEA052_SRA","SELFUNC")
oView:SetOwnerView( "GPEA052_SRF","SOLFER")
oView:SetOwnerView( "GPEA052_APV","APROVA")

Return(oView)

 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Gp055Commit³ Autor ³ Emerson Campos        ³ Data ³ 01/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Commit do model.               			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp055Commit()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gp052Commit( oModel )
Local nOperation := 3
//Conout('TESTE DO FLUIG(Commit) - FIM')
//Conout('TESTE DO FLUIG(GetWKNumState) - ' + oModel:GetWKNumState()) // Número da atividade
//Conout('TESTE DO FLUIG(GetWKNumProces) - ' + oModel:GetWKNumProces()) // Número da solicitação de processo
//Conout('TESTE DO FLUIG(GetWKDef) - ' + oModel:GetWKDef()) // Cï¿½digo do processo


If oModel:GetWKNumState() == "1" //Numero da atividade - 1 - Solicitação
	fGrvSolFer(oModel)
Else //2 - Aprovacao
	Begin Transaction
		If oModel:GetValue("GPEA052_APV","TMP_APROVA") == "1" //Aprovado
		  	RecLock("RH3",.F.)
		  	RH3->RH3_STATUS = "2" //Aprovada
		  	RH3->RH3_DTATEN = date() //Aprovada
		  	RH3->(MsUnLock())
		  	nOperation := 3
		  	fAprvFerias(oModel,oModel:GetValue("GPEA052_APV","TMP_OBSAPR"))
		Else
		  	RecLock("RH3",.F.)
		  	RH3->RH3_STATUS = "3" //Reprovada
		  	RH3->(MsUnLock())
		  	nOperation := 4
		EndIf
		//fPutHistory( SRA->RA_FILIAL, oModel:GetValue("GPEA052_SRA","RA_MAT"), RH3->RH3_CODIGO,nOperation,"","","")
	
	End Transaction
EndIf



Return .T.

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fGrvSolFer     ³Autor³  Leandro Drumond  ³ Data ³09/04/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Grava informacaoes no RH3 e RH4								³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA052                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fGrvSolFer(oModel)
Local aArea		:= GetArea()
Local aCampos	:= {"RF_FILIAL","RF_MAT","RF_DATAINI","RF_DFEPRO1","RF_DABPRO1","RF_PERC13S","RF_TEMABPE","RF_DATABAS"}
Local aDados	:= {SRA->RA_FILIAL,oModel:GetValue("GPEA052_SRA","RA_MAT"),oModel:GetValue("GPEA052_SRF","RF_DATAINI"),oModel:GetValue("GPEA052_SRF","RF_DFEPRO1"),oModel:GetValue("GPEA052_SRF","RF_DABPRO1"),oModel:GetValue("GPEA052_SRF","RF_PERC13S"),oModel:GetValue("GPEA052_SRF","RF_TEMABPE"),oModel:GetValue("GPEA052_SRF","RF_DATABAS")}
Local cValAux	:= ""
Local nX		:= 0
Local oModelRH3 := oModel:GetModel( "GPEA052_RH3" )
Local cUserId		:= oModel:GetWKUser()
Local cEmail		:= oModel:GetWKUserEmail()
Local aInfo			:= {}
Local cEmp 
Local cFil
Local cMat
Local cDepto
Local cRecno
Local cCPF
Local cFilMatEst
Local aInfo:=FWSFLoadUser(cEmail)
//If Len(aInfo) > 2
//	__cuserId := aInfo[2] //usuario do protheus logado no FLUIG
//EndIf
//
////variavel usada na funcao RhGetFuncInfo
//RhGetFuncInfo(@cEmp,@cFil,@cMat,@cDepto,@cRecno,@cCPF,@cFilMatEst,.F.)
//
Begin Transaction

	DbSelectArea("RH3")
	
	RecLock("RH3",.T.)
	
	RH3->RH3_FILIAL 	:= xFilial("RH3")
	RH3->RH3_CODIGO 	:= GetSX8Num("RH3", "RH3_CODIGO")
	RH3->RH3_MAT	   	:= oModel:GetValue("GPEA052_SRA","RA_MAT")
	RH3->RH3_TIPO	:= "B" //Solicitacao de Ferias
	RH3->RH3_ORIGEM	:= "FLUIG"
	RH3->RH3_STATUS	:= "1"
	RH3->RH3_DTSOLI	:= dDataBase
	RH3->RH3_FILINI	:= SRA->RA_FILIAL
	RH3->RH3_MATINI	:= oModel:GetValue("GPEA052_SRA","RA_MAT")
	RH3->RH3_FILAPR	:= ""//cFil  nao vem do fluig a informação por isso nao gravamos //Filial do Aprovador 
	RH3->RH3_MATAPR	:= ""//cMat nao vem do fluig a informação por isso nao gravamos //Matricula do Aprovador
	RH3->RH3_EMPAPR	:= cEmp
	RH3->RH3_EMPINI	:= cEmp
	RH3->RH3_EMP	:= cEmp
	RH3->RH3_FLUIG	:= Val(oModel:GetWKNumProces())
	
	RH3->(MsUnLock())

	oModelRH3:SetValue("RH3_CODIGO", RH3->RH3_CODIGO )	
	
	//fPutHistory( SRA->RA_FILIAL, oModel:GetValue("GPEA052_SRA","RA_MAT"), RH3->RH3_CODIGO,1,"","","")
	
	DbSelectArea("RH4")
	
	For nX := 1 to Len(aCampos)
		If Posicione("SX3", 2, aCampos[nX], "X3_TIPO")=="C"
			cValAux := aDados[nX]
		ElseIf Posicione("SX3", 2, aCampos[nX], "X3_TIPO")=="D"
			cValAux := DtoS(aDados[nX])
		ElseIf Posicione("SX3", 2, aCampos[nX], "X3_TIPO")=="N"
			cValAux := AllTrim(STR(aDados[nX]))
		EndIf
		
		RecLock("RH4",.T.)
	
			 RH4_FILIAL := xFilial("RH4")
			 RH4_CODIGO := RH3->RH3_CODIGO
			 RH4_ITEM	:= nX
			 RH4_CAMPO	:= aCampos[nX]
			 RH4_DESCAM := Posicione("SX3", 2, aCampos[nX], "X3Descric()")
			 RH4_VALANT	:= "" //Nao importa
			 RH4_VALNOV	:= cValAux
		
		MsUnLock()
	Next nX
	
	ConfirmSX8()
	
End Transaction
	
RestArea(aArea)

Return .T.
static Function fPutHistory(cFilFun, cMatFun, cCode,nOperation,cFilapr,cMatapr,cObs)
	Local nReturnCode := 0
	
	Reclock("RGK",.T.)
	RGK->RGK_FILIAL	:= cFilFun
	RGK->RGK_MAT	:= cMatFun
	RGK->RGK_CODIGO	:= cCode
	RGK->RGK_DATA	:= dDataBase
	RGK->RGK_SEQUEN	:= GetRGKSeq(cCode)
	
	If (nOperation == 1)
		RGK->RGK_FILAPR	:= cFilFun
		RGK->RGK_MATAPR	:= cMatFun
		If RGK->(ColumnPos("RGK_EMP")) > 0
			RGK->RGK_EMP	:= cEmp
		EndIf
	Else
		RGK->RGK_FILAPR	:= cFilapr
		RGK->RGK_MATAPR	:= cMatapr
		If RGK->(ColumnPos("RGK_EMP")) > 0
			RGK->RGK_EMP	:= cEmp
		EndIf
	EndIf
	RGK->RGK_OPERAC	:= AllTrim(Str(nOperation))
	ApdMsMm(RGK->RGK_CODCON, NIL, NIL, cObs, 1, NIL, NIL, "RGK", "RGK_CODCON")
	RGK->( MsUnlock() )
Return nReturnCode
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fAprvFerias    ³Autor³  Leandro Drumond  ³ Data ³10/04/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Grava informacaoes no SRF      								³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA052                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fAprvFerias(oModel)
Local aArea		:= GetArea()
Local aCampos	:= {"RF_FILIAL","RF_MAT","RF_DATAINI","RF_DFEPRO1","RF_DABPRO1","RF_PERC13S","RF_TEMABPE","RF_DATABAS"}
Local aDados	:= {xFilial("SRF"),oModel:GetValue("GPEA052_SRA","RA_MAT"),oModel:GetValue("GPEA052_SRF","RF_DATAINI"),oModel:GetValue("GPEA052_SRF","RF_DFEPRO1"),oModel:GetValue("GPEA052_SRF","RF_DABPRO1"),oModel:GetValue("GPEA052_SRF","RF_PERC13S"),oModel:GetValue("GPEA052_SRF","RF_TEMABPE"),oModel:GetValue("GPEA052_SRF","RF_DATABAS")}
Local nX		:= 0

DbSelectArea("SRF")
SRF->(DbSetOrder(1)) //RF_FILIAL+RF_MAT+DTOS(RF_DATABAS)+RF_PD
If SRF->(DbSeek(xFilial("SRF") + oModel:GetValue("GPEA052_SRA","RA_MAT")+DtoS(oModel:GetValue("GPEA052_SRF","RF_DATABAS"))))
	If RecLock("SRF",.F.)
		
		For nX := 1 to Len(aCampos)
			&(aCampos[nX]) := aDados[nX]
		Next nX
		
		SRF->(MsUnLock()) 
	Else
		conout("Não lock SRF")
	EndIf
Else
	conout("Não achou SRF")
EndIf
RestArea(aArea)


Return Nil
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fFiltraEstrut³ Autor ³ Emerson Campos		   ³ Data ³01/02/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Obtem informacoes do funcionario logado no Fluig             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ViewDef()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fFiltraEstrut()
Local aArea	  		:= GetArea()
Local cEmp			:= ''
Local cFil			:= ''
Local cMat			:= ''
Local cDepto		:= ''
Local cRecno		:= ''
Local cCpf			:= ''
Local cFilMat		:= ''
Local cFiltro		:= ''
RhGetFuncInfo(@cEmp,@cFil,@cMat,@cDepto,@cRecno,@cCpf,@cFilMat)

If !Empty(cFilMat)
	cFiltro	:= "@#SRA->RA_FILIAL+SRA->RA_MAT $ '"+cFilMat+"'@#"
EndIf
RestArea(aArea)	

Return cFiltro 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Gp52PerAq    ³ Autor ³ Leandro Drumond	³ Data ³ 08.04.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Complemento do retorno da consulta padrao SRAMAT			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Gen‚rico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function Gp52PerAq()
Local aArea		:= GetArea()
Local cDataBas	:= ""
Local cDataFim	:= ""

DbSelectArea("SRF")
SRF->(DbSetOrder(1))

VAR_IXB := {'','','',''}
If SRF->(DbSeek(SRA->RA_FILIAL+SRA->RA_MAT))


	While !EoF() .and. SRA->RA_FILIAL+SRA->RA_MAT == SRF->RF_FILIAL+SRF->RF_MAT
		If SRF->RF_STATUS == "1" //Ativo
			cDataBas := DtoS(SRF->RF_DATABAS)
			cDataFim := DtoS(SRF->RF_DATAFIM)
			
			VAR_IXB[1] := SubStr(cDataBas,7,2)+"/"+SubStr(cDataBas,5,2)+"/"+SubStr(cDataBas,1,4)
			VAR_IXB[2] := SubStr(cDataFim,7,2)+"/"+SubStr(cDataFim,5,2)+"/"+SubStr(cDataFim,1,4)
			
			VAR_IXB[3] := SRF->RF_DFERVAT
			VAR_IXB[4] := SRF->RF_DFERAAT
			Exit
		EndIf
		SRF->(DbSkip())
	EndDo

EndIf

RestArea(aArea)

Return SRA->RA_MAT

Function W052Str(nTipo, oStruct ,cGrupo )
Local aArea    := GetArea()
Local bValid   := Nil
Local bWhen    := Nil
Local bRelac   := Nil
Local aTit 		:= {}
Local nI		:= 1
Local aTodos	:= {}

If cGrupo == "SRA" 
 	aTodos	:= {'RA_FILIAL','RA_MAT','RA_NOME'}
 	If nTipo = 1
 		oStruct:AddTable('SRA',,"Funcionarios") 
 	EndIf
Else
	aTodos	:=	{'RF_FILIAL','RF_MAT','RF_DATABAS','RF_DATAFIM','RF_DFERAAT','RF_DFERVAT','RF_DATAINI','RF_DFEPRO1','RF_DABPRO1','RF_TEMABPE','RF_PERC13S','RF_DFERANT'}
	If nTipo = 1
		oStruct:AddTable('SRF',,"Ferias")
	EndIf 
EndIf
dbSelectArea("SX3")
SX3->(dbSetOrder(2))

For nI := 1 To Len(aTodos)
	If SX3->(dbSeek(Alltrim(aTodos[nI])))
		bValid := Nil
	 	If Alltrim(aTodos[nI]) == 'RF_DATABAS'
	 		//bValid := FwbuildFeature(STRUCT_FEATURE_VALID," GP052ATDIAS('RF_DATABAS')  .and. GP52DtIni() ")
	 	ElseIf Alltrim(aTodos[nI]) == 'RF_DATAINI'
			bValid := FwbuildFeature(STRUCT_FEATURE_VALID," VAZIO() .OR. gp052DtValid('RF_DATAINI') ")                                                                                        
	 	ElseIf Alltrim(aTodos[nI]) == 'RF_DFEPRO1'
			bValid := FwbuildFeature(STRUCT_FEATURE_VALID," POSITIVO() .and. Gp052DIAF()")                                                                                        
	 	ElseIf Alltrim(aTodos[nI]) == 'RF_DABPRO1'
			bValid := FwbuildFeature(STRUCT_FEATURE_VALID," POSITIVO() .and. Gp052DIAF()")                                                                                       
	 	EndIf
	 	
		aadd(aTit,{X3Descric(),X3Descric(),aTodos[nI],SX3->X3_TIPO,SX3->X3_TAMANHO ,SX3->X3_DECIMAL,SX3->X3_PICTURE,,,.F.,"GET",bRelac,.F.,bValid})
	EndIf
Next nI
	
For nI := 1 To Len(aTit)
	If nTipo = 1
		oStruct:AddField( ;
			aTit[nI][1]           , ;              // [01] Titulo do campo
			aTit[nI][2]           , ;              // [02] ToolTip do campo
			aTit[nI][3]           , ;              // [03] Id do Field
			aTit[nI][4]           , ;              // [04] Tipo do campo
			aTit[nI][5]           , ;              // [05] Tamanho do campo
			aTit[nI][6]           , ;              // [06] Decimal do campo
			aTit[nI][14]               , ;              // [07] Code-block de validação do campo
			bWhen                 , ;              // [08] Code-block de validação When do campo
			aTit[nI][9]           , ;              // [09] Lista de valores permitido do campo
			.F.                   , ;              // [10] Indica se o campo tem preenchimento obrigatório
			aTit[nI][12]          , ;              // [11] Code-block de inicializacao do campo
			NIL                   , ;              // [12] Indica se trata-se de um campo chave
			Nil                   , ;              // [13] Indica se o campo não pode receber valor em uma operação de update.
			aTit[nI][13])          		           // [14] Indica se o campo é virtual
	Else
		oStruct:AddField( 				      ;
		   		aTit[nI][3]                 , ;              // [01] Campo
				alltrim(strzero(nI+3,2))  	, ;              // [02] Ordem
				aTit[nI][1]                 , ;              // [03] Titulo
				aTit[nI][1]                 , ;              // [04] Descricao
				NIL                    		, ;              // [05] Help
				aTit[nI][11]                  		, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
				aTit[nI][7]                 , ;              // [07] Picture
				                       		, ;              // [08] PictVar
				                  			, ;              // [09] F3
				aTit[nI][10]   	               , ;              // [10] Editavel
				                       , ;              // [11] Folder
				cGrupo                  , ;              // [12] Group
				 aTit[nI][9]                      , ;              // [13] Lista Combo
				                       , ;              // [14] Tam Max Combo
				                       , ;              // [15] Inic. Browse
				aTit[nI][13])                                    // [16] Virtual
			
	EndIf

Next nI

RestArea( aArea )

Return oStruct

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GP052ATDIAS	  ³ Autor ³ Leandro Drumond       ³ Data ³05.02.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza os campo Data Fim Periodo e Dias de Direito dependendo do³±±
±±³          ³tipo de verba selecionada para ATS.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GP052ATDIAS(dDataIni, dDataFim, cPd)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valid de campo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GP052ATDIAS(cDataIni, dDataFim, cPd)

Local oModel	:= FWModelActive()
Local lATS   	:= .F.
Local sDataIni 
Local nDiasDir  := 0

DEFAULT cPd       := oModel:GetValue("GPEA052_SRF","RF_PD")
DEFAULT dDataFim  := CtoD('')
dDataIni := oModel:GetValue("GPEA052_SRF",cDataIni)

If !Empty(dDataIni)

	sDataIni := DtoS(dDataIni)

	If cPd == FGETCODFOL("0001")
	   dDataFim := StoD(StrZero(val(Substr(sDataIni,1,4))+1,4)+Substr(sDataIni,5,4))
	   lAts := .T.
	ElseIf cPd == FGETCODFOL("0002")
	   dDataFim := StoD(StrZero(val(Substr(sDataIni,1,4))+2,4)+Substr(sDataIni,5,4))
	   lAts := .T.   
	ElseIf cPd == FGETCODFOL("0003")
	   dDataFim := StoD(StrZero(val(Substr(sDataIni,1,4))+3,4)+Substr(sDataIni,5,4))
	   lAts := .T.
	ElseIf cPd == FGETCODFOL("0004")
	   dDataFim := StoD(StrZero(val(Substr(sDataIni,1,4))+4,4)+Substr(sDataIni,5,4))
	   lAts := .T.
	ElseIf cPd == FGETCODFOL("0005")
	   dDataFim := StoD(StrZero(val(Substr(sDataIni,1,4))+5,4)+Substr(sDataIni,5,4))
	   lAts := .T.
	EndIf

EndIf

Return ( .T. ) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GP50DtIni   ³ Autor ³ Equipe RH			  ³ Data ³ 17/05/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação do RF_DATABAS, para nao aceitar data menor que a    ³±±
±±³          ³admissão do funcionario                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GP50DtIni()		                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function GP52DtIni()

Local dRFData		:= Ctod("//")
Local lRFDataOk 	:= .T.

Begin Sequence

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³A Data nao Pode esta em Branco                               ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	IF !( lRFDataOk := NaoVazio() )  
		Break
	EndIF

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Carrega o Conteudo da Memoria                                ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
	dRFData := &( ReadVar() )
	If dRFData < SRA->RA_ADMISSA
		Help(" ",1,".GPEA25001.")
		lRFDataOk := .F.
		break
	EndIF  

End Sequence

Return( lRFDataOk )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp052DtValid	  ³ Autor ³ Leandro Drumond       ³ Data ³05.02.2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a data inicio da 1a, 2a e 3a ferias é maior que a data³±±
±±³          ³de inicio do periodo.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp052DtValid(dData)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valid de campo                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function gp052DtValid(cData)
Local oModel 	:= FWModelActive()
Local lRet		:= .T.
          
dData :=   oModel:GetValue("GPEA052_SRF",cData)         
If dData <= oModel:GetValue("GPEA052_SRF","RF_DATABAS")
	Help(,,STR0016,, OemToAnsi(STR0015) ,1,0)
	lRet := .F.
EndIf

//If lRet .and. !Empty(oModel:GetValue("GPEA052_SRF","RF_DATINI2")) 
//	If Empty(oModel:GetValue("GPEA052_SRF","RF_DATAINI")) .or. oModel:GetValue("GPEA052_SRF","RF_DATINI2") < oModel:GetValue("GPEA052_SRF","RF_DATAINI") + oModel:GetValue("GPEA052_SRF","RF_DFEPRO1") + oModel:GetValue("GPEA052_SRF","RF_DABPRO1")
//		Help(,,STR0016,, OemToAnsi(STR0017) ,1,0)
//      	lRet := .F.
//    EndIf
//EndIf  

//If lRet .and. !Empty(oModel:GetValue("GPEA052_SRF","RF_DATINI3")) 
//	If Empty(oModel:GetValue("GPEA052_SRF","RF_DATINI2")) .or. oModel:GetValue("GPEA052_SRF","RF_DATINI3") < oModel:GetValue("GPEA052_SRF","RF_DATINI2") + oModel:GetValue("GPEA052_SRF","RF_DFEPRO2") + oModel:GetValue("GPEA052_SRF","RF_DABPRO2")
//		Help(,,STR0016,, OemToAnsi(STR0018) ,1,0)
//		lRet := .F.
//    EndIf
//EndIf  

Return ( lRet ) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp052DIAF  ³ Autor ³ Antonio Carmo        ³ Data ³ 30.09.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao dos dias de férias, não pode passar de 30 dias.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPEA052                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gp052DIAF()
Local lRet 		:= .T.
Local oModel 	:= FWModelActive()
Local cMod		:= "GPEA052_SRF"
If oModel:GetValue(cMod,"RF_DFEPRO1") > 0 .or. oModel:GetValue(cMod,"RF_DABPRO1") > 0
    If ( oModel:GetValue(cMod,"RF_DFEPRO1") +  oModel:GetValue(cMod,"RF_DABPRO1") ) > 30
		Help(,,STR0016,, OemToAnsi(STR0019) ,1,0,,,,,,'teste','teste1','teste2','teste3' )
		lRet := .F.
    EndIf 
EndIf

//If oModel:GetValue(cMod,"RF_DFEPRO2") > 0 .or. oModel:GetValue(cMod,"RF_DABPRO2") > 0
//    If ( oModel:GetValue(cMod,"RF_DFEPRO1") +  oModel:GetValue(cMod,"RF_DABPRO1") + oModel:GetValue(cMod,"RF_DFEPRO2") +  oModel:GetValue(cMod,"RF_DABPRO2") ) > 30
//		Help(,,STR0016,, OemToAnsi(STR0020) ,1,0,,,,,,'teste','teste1','teste2','teste3' )
//		lRet := .F.
//    EndIf 
//EndIf
//
//If oModel:GetValue(cMod,"RF_DFEPRO3") > 0 .or. oModel:GetValue(cMod,"RF_DABPRO3") > 0
//    If ( oModel:GetValue(cMod,"RF_DFEPRO1") +  oModel:GetValue(cMod,"RF_DABPRO1") + oModel:GetValue("GPEA052_SRF","RF_DFEPRO2") +  oModel:GetValue("GPEA052_SRF","RF_DABPRO2") + oModel:GetValue("GPEA052_SRF","RF_DFEPRO3") +  oModel:GetValue("GPEA052_SRF","RF_DABPRO3")) > 30
//		Help(,,STR0016,, OemToAnsi(STR0021) ,1,0,,,,,,'teste','teste1','teste2','teste3' )
//		lRet := .F.
//    EndIf
//EndIf
//
Return( lRet )

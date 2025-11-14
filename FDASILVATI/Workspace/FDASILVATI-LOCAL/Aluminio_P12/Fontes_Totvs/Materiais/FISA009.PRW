#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FISA009.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA009
Cadastro MVC Para cadastrar informações do BLOCO I x Contabilidade para o EDF SPED Contribuições.

@author Diego Dias Godas
@since 22.12.2016
@version P11

/*/
//-------------------------------------------------------------------
Function FISA009()

	Local   oBrowse := Nil		
	Private EAI_MESSAGE_MVC := ""
	
	IF	AliasIndic("F3F")
		FISA009SX1()
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias("F3F")
		oBrowse:SetDescription(STR0010) // Cadastro Bloco I x Contabilidade do EFD Contribuições		
		oBrowse:SetFilterDefault( "F3F_TPREG=='1'" )  
		oBrowse:Activate()			
	Else
		Help("",1,"Help","Help",STR0001,1,0) // "Tabela F3F não cadastrada no sistema ou campos que precisam de atualizações, execute o compatibilizador U_UPDSIGAFIS !!"
	EndIf
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc}MenuDef                                     
Funcao generica MVC com as opcoes de menu

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------                                                                                            

Static Function MenuDef()

	Local aRotina := {}	
	
	ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.FISA009'	OPERATION 2 ACCESS 0 //'Visualizar'
	ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.FISA009'	OPERATION 3 ACCESS 0 //'Incluir'
	ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.FISA009'	OPERATION 4 ACCESS 0 //'Alterar'
	ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.FISA009'	OPERATION 5 ACCESS 0 //'Excluir'
	ADD OPTION aRotina TITLE STR0006 ACTION 'FISA009Ctb()' 	  	OPERATION 3 ACCESS 0 //'Proc.Ctb'		
	ADD OPTION aRotina TITLE STR0009 ACTION 'VIEWDEF.FISA009' 	OPERATION 8 ACCESS 0 //'Copiar'
	ADD OPTION aRotina TITLE STR0012 ACTION 'FISA009Exc()' 		OPERATION 3 ACCESS 0 //'Excluir Todos'

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc}  ModelDef
Funcao generica MVC do model

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------

Static Function ModelDef()
	//Criação do objeto do modelo de dados
	Local oModel	:= Nil
	    
	//Criação da estrutura de dados utilizada na interface
	Local oStructPAI		:= FWFormStruct(1, "F3F" ,{|cCampo| COMP11STRU(cCampo,"PAI")})
	Local oStructFILHO	:= FWFormStruct(1, "F3F" ,{|cCampo| COMP11STRU(cCampo,"FILHO")})	
	Local oStructNETO		:= FWFormStruct(1, "F3F" ,{|cCampo| COMP11STRU(cCampo,"NETO")})
	
	//Instanciando o modelo
	oModel	:=	MPFormModel():New('FISA009MOD',/*Pre-Validacao*/,/*Pos-Validacao*/,{|oModel|FS009Grava(oModel)}/*Commit*/,/*Cancel*/)	
			
	//Tornando os campos obrigatorios	
	oStructPAI:SetProperty('F3F_CST'  	 , MODEL_FIELD_OBRIGAT, .T. )
	oStructPAI:SetProperty('F3F_ALQPIS' , MODEL_FIELD_OBRIGAT, .T. )
	oStructPAI:SetProperty('F3F_ALQCOF' , MODEL_FIELD_OBRIGAT, .T. )
	oStructPAI:SetProperty('F3F_NATREC' , MODEL_FIELD_OBRIGAT, .T. )
		
	oStructFILHO:SetProperty('F3F_DEBCRE' , MODEL_FIELD_OBRIGAT, .T. )
	oStructFILHO:SetProperty('F3F_BLOCOI' , MODEL_FIELD_OBRIGAT, .T. )
	oStructFILHO:SetProperty('F3F_CONTA'  , MODEL_FIELD_OBRIGAT, .T. )
	
	//Mudando o tamanho do campo no Filho MODEL_FIELD_TAMANHO 
	oStructFILHO:SetProperty('F3F_BLOCOI' , MODEL_FIELD_TAMANHO, 5 )
	
	//Atribuindo formulários para o modelo
	oModel:AddFields( 'FISA009MOD' ,, oStructPAI )    
	oModel:AddGrid( 'FISA009FILHO', 'FISA009MOD', oStructFILHO)
	oModel:AddGrid( 'FISA009NETO', 'FISA009MOD', oStructNETO)//TALVEZ MUDAR AQUI
	
	//Fazendo o relacionamento entre o Pai e Filho
	oModel:SetRelation( "FISA009FILHO" , { { "F3F_FILIAL" , 'xFilial("F3F")' } , { "F3F_IDPAI" , "F3F_ID" } }, F3F->( IndexKey( 1 ) ) )	
	
	//Fazendo o relacionamento entre o Pai e Neto
	oModel:SetRelation( "FISA009NETO" , { { "F3F_FILIAL" , 'xFilial("F3F")' } , { "F3F_IDFIL" , "F3F_ID" } }, F3F->( IndexKey( 1 ) ) )
	
	//Setando a chave primária da rotina
	oModel:SetPrimaryKey({})	
	
	oModel:GetModel( 'FISA009FILHO' ):SetUniqueLine( { 'F3F_BLOCOI','F3F_CONTA' } )
	oModel:GetModel( 'FISA009NETO' ):SetUniqueLine( { 'F3F_BLOCOI','F3F_CONTA' } )
	
	//Adicionando descrição ao modelo
	oModel:SetDescription(STR0010) //Cadastro Bloco I x Contabilidade do EFD Contribuições
	
	//Setando a descrição do formulário
	oModel:GetModel('FISA009MOD'):SetDescription(STR0011) //Registro I100

	oModel:GetModel( 'FISA009FILHO' ):SetDescription("Registro I200") //Registro I200
	
	oModel:GetModel( 'FISA009FILHO' ):SetMaxLine(9999)//Registro I200	
	
	oModel:GetModel( 'FISA009NETO' ):SetDescription("Registro I300") //Registro I300
	
	oModel:GetModel( 'FISA009NETO' ):SetMaxLine(9999)//Registro I300
	
	//Setando o tamanho do campo
	oStructNETO:SetProperty('F3F_INFO'  , MODEL_FIELD_TAMANHO , 100 )
		
Return oModel 


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Funcao generica MVC do View

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	//Criação do objeto do modelo de dados da Interface do Cadastro
	Local oModel     := FWLoadModel( "FISA009" )
	
	//Criação da estrutura de dados utilizada na interface do cadastro	
	Local oStructPAI		:= FWFormStruct(2, "F3F",{|cCampo| COMP11STRU(cCampo,"PAI")})
	Local oStructFILHO	:= FWFormStruct(2, "F3F",{|cCampo| COMP11STRU(cCampo,"FILHO")})
	Local oStructNETO		:= FWFormStruct(2, "F3F",{|cCampo| COMP11STRU(cCampo,"NETO")})
	
	//Criando oView como nulo
	Local oView := Nil
	
	//Criando a view que será o retorno da função e setando o modelo da rotina
	oView := FWFormView():New()
	oView:SetModel( oModel )
	
	//Atribuindo formulários para interface	
	oView:AddField( 'VIEW_PAI', oStructPAI, 'FISA009MOD' )
	
	oView:AddGrid( 'VIEW_FILHO', oStructFILHO, 'FISA009FILHO' )
	
	oView:AddGrid( 'VIEW_NETO', oStructNETO, 'FISA009NETO' )
	
	//Remove os campos que não irão aparecer	
	oStructPAI:RemoveField( 'F3F_TPREG' )
	oStructPAI:RemoveField( 'F3F_ID' )
	
	//Remove os campos que não irão aparecer	
	oStructFILHO:RemoveField( 'F3F_ID' )
	
	//Remove os campos que não irão aparecer	
	oStructNETO:RemoveField( 'F3F_ID' ) 
		
	//Criando um container com nome tela com 100%
	oView:CreateHorizontalBox( 'SUPERIOR_PAI', 30 )
	
	oView:CreateHorizontalBox( 'INFERIOR_FILHO', 35 )
	
	oView:CreateHorizontalBox( 'INFERIOR_NETO', 35 )
	
	//Colocando título do formulário
    oView:EnableTitleView('VIEW_PAI', 'Cadastro Bloco I - Registro I100' )
    oView:EnableTitleView('VIEW_FILHO', 'Cadastro Bloco I - Registro I200' )
    oView:EnableTitleView('VIEW_NETO', 'Cadastro Bloco I - Registro I300' )
    
    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk({||.T.})
     
    //O formulário da interface será colocado dentro do container
    oView:SetOwnerView( 'VIEW_PAI', 'SUPERIOR_PAI' )
	
	oView:SetOwnerView( 'VIEW_FILHO', 'INFERIOR_FILHO' )
	
	oView:SetOwnerView( 'VIEW_NETO', 'INFERIOR_NETO' )
	
	//Deixando não editavél PAI
	oStructPAI:SetProperty( 'F3F_BCPIS'  , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_VLRPIS' , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_BCCOF'  , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_VLRCOF' , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_VALOR'  , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_VDEGER' , MVC_VIEW_CANCHANGE  , .F. )
	oStructPAI:SetProperty( 'F3F_VDEESP' , MVC_VIEW_CANCHANGE  , .F. )
	
	//Deixando não editavél FILHO
	oStructFILHO:SetProperty( 'F3F_VALOR'  , MVC_VIEW_CANCHANGE  , .F. )
	
	//Deixando não editavél NETO
	oStructNETO:SetProperty( 'F3F_VALOR'  , MVC_VIEW_CANCHANGE  , .F. )
	
	//Mudando titulo do campo
	oStructPAI:SetProperty( 'F3F_VALOR'  , MVC_VIEW_TITULO   , 'Valor Fat/Rec' )
	
	//Consulta F3
	oStructFILHO:SetProperty( 'F3F_BLOCOI' , MVC_VIEW_LOOKUP  , { || F009ChgF3("F3F_DEBCRE",'FISA009FILHO') } )	
	
	oStructNETO:SetProperty( 'F3F_BLOCOI' , MVC_VIEW_LOOKUP  , { || F009ChgF3("F3F_DEBCRE",'FISA009NETO') } )
	
Return oView

//-------------------------------------------------------------------

/*/{Protheus.doc} F009ChgF3
Efetua a troca da consulta padrão do campo F3F_BLOCOI.

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------
Static Function F009ChgF3 (cCmpF3,cModel)
Local	oModel	:= 	FWModelActive()
Local	cF3		:=	""
Local	cGet	:=	oModel:GetValue( cModel , cCmpF3 )

If cGet == "1"
	cF3	:=	"CGE"
Else
	cF3	:=	"CGG"
Endif 

Return cF3

//-------------------------------------------------------------------

/*/{Protheus.doc} COMP11STRU
Controle dos campos de cabeçalho.

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------
Static Function COMP11STRU(cCampo,cTipo)

	Local 	lRet 			:= .T.
	Local	cCabecPAIPAI	:=	""
	Local	cItemFILHO		:=	""
	Local	cItemNETO		:=	""

	cCabecPAI	:= "F3F_FILIAL/F3F_ID/F3F_TPREG/F3F_CST/F3F_BCPIS/F3F_ALQPIS/F3F_VLRPIS/F3F_BCCOF/F3F_ALQCOF/F3F_VLRCOF/F3F_NATREC/F3F_CNATRE/F3F_GRPNAT/F3F_DTFIMN/F3F_VALOR/F3F_VDEGER/F3F_VDEESP/"
	
	cItemFILHO	:= "F3F_ID/F3F_DEBCRE/F3F_BLOCOI/F3F_CONTA/F3F_VALOR/"
	
	cItemNETO	:=	"F3F_ID/F3F_DEBCRE/F3F_BLOCOI/F3F_CONTA/F3F_VALOR/F3F_INFO/"
	
	If cTipo = "PAI"
		If !AllTrim( cCampo ) + "/" $ cCabecPAI
			lRet := .F.
		EndIf
	ElseIf cTipo = "FILHO"
		If !AllTrim( cCampo ) + "/" $ cItemFILHO
			lRet := .F.
		EndIf
	Else
		If !AllTrim( cCampo ) + "/" $ cItemNETO
			lRet := .F.
		EndIf	
	EndIf

Return(lRet)

//-------------------------------------------------------------------

/*/{Protheus.doc} FS009Grava
Grava as informações.

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------
Function FISA009Exc()

	If MsgYesNo('Deseja Remover Todos os Registros da Tabela ?')
		If MsgYesNo('Confirma a remoção de todos os Registros ?')
			F3F->(dbGoTop())
			While !F3F->(EOF())
				RecLock('F3F',.F.)
				F3F->(dbDelete())
				F3F->(msUnlock())
				F3F->(dbSkip())
			EndDo
		EndIf
	EndIf

Return

//-------------------------------------------------------------------

/*/{Protheus.doc} FS009Grava
Grava as informações.

@author Diego Dias Godas
@since 21.09.2016
@version P11

/*/
//-------------------------------------------------------------------
Static Function FS009Grava(oModel)

	Local nX		   := 0
	Local aHeaderFil := oModel:GetModel('FISA009FILHO'):GetOldData()[1]
	Local aColsFilho := oModel:GetModel('FISA009FILHO'):GetOldData()[2]
	Local aHeaderNet := oModel:GetModel('FISA009NETO'):GetOldData()[1]
	Local aColsNeto  := oModel:GetModel('FISA009NETO'):GetOldData()[2]
	Local nOperation := oModel:GetOperation()
			
	Local cIDPai		:= ""
	Local cCst 		:= oModel:GetValue ('FISA009MOD',"F3F_CST")
	Local cAlqPis		:= oModel:GetValue ('FISA009MOD',"F3F_ALQPIS")
	Local cAlqCof		:= oModel:GetValue ('FISA009MOD',"F3F_ALQCOF")
	Local cNatRec		:= oModel:GetValue ('FISA009MOD',"F3F_NATREC")
	Local cCNatRe		:= oModel:GetValue ('FISA009MOD',"F3F_CNATRE")
	Local cGrpNat		:= oModel:GetValue ('FISA009MOD',"F3F_GRPNAT")
	Local cDtFimN		:= oModel:GetValue ('FISA009MOD',"F3F_DTFIMN")		
	
	Local nID		:= Ascan(aHeaderFil,{|x|Alltrim(x[2])=="F3F_ID"})
	Local nDebCre	:= Ascan(aHeaderFil,{|x|Alltrim(x[2])=="F3F_DEBCRE"})
	Local nBlocoI	:= Ascan(aHeaderFil,{|x|Alltrim(x[2])=="F3F_BLOCOI"})
	Local nConta	:= Ascan(aHeaderFil,{|x|Alltrim(x[2])=="F3F_CONTA"})
		
	Local lAtl := .F. // Verifica se o registro foi alterado
	Local nLinNov := 0 // Guarda o valor da nova linha a ser INSERIDA na alteração
		
	If	nOperation == 3 	// --- Valida a INCLUSAO ---
		
		// Gravação I100
		RecLock("F3F",.T.)
			F3F_FILIAL	:=	xFilial("F3F")
			F3F_ID		:=	FWUUID("F3F")
			F3F_TPREG	:=	"1"
			F3F_CST	:=	cCst
			F3F_ALQPIS	:=	cAlqPis
			F3F_ALQCOF	:=	cAlqCof
			F3F_NATREC	:=	cNatRec
			F3F_CNATRE	:=	cCNatRe
			F3F_GRPNAT	:=	cGrpNat
			F3F_DTFIMN	:=	cDtFimN		
			
			// Guarda o ID do PAI para gravar no FILHO						
			cIDPai		:= F3F_ID	
		MsUnLock()
	
		// Gravação I200
		For nX := 1 to Len(aColsFilho)			
				If !aColsFilho[nX,Len(aColsFilho[Nx])]
					RecLock("F3F",.T.)
						F3F_FILIAL	 := xFilial("F3F")
						F3F_ID		 := FWUUID("F3F")
						F3F_TPREG   := "2"
						F3F_IDPAI  := cIDPai
						F3F_CST	:=	cCst
						F3F_ALQPIS	:=	cAlqPis
						F3F_ALQCOF	:=	cAlqCof
						F3F_NATREC	:=	cNatRec
						F3F_CNATRE	:=	cCNatRe
						F3F_GRPNAT	:=	cGrpNat
						F3F_DTFIMN	:=	cDtFimN
												
						F3F_DEBCRE	:= aColsFilho[nX,nDebCre]
						F3F_BLOCOI	:= aColsFilho[nX,nBlocoI]
						F3F_CONTA	:= aColsFilho[nX,nConta]											
					MsUnLock()
				EndIf
			
		Next(nX)
		
		nDebCre	:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_DEBCRE"})
		nBlocoI	:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_BLOCOI"})
		nConta		:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_CONTA"})
		nInfo		:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_INFO"})
		
		// Gravação I300
		For nX := 1 to Len(aColsNeto)			
				If !aColsNeto[nX,Len(aColsNeto[Nx])]
					RecLock("F3F",.T.)
						F3F_FILIAL	 := xFilial("F3F")
						F3F_ID		 := FWUUID("F3F")
						F3F_TPREG   := "3"
						F3F_IDFIL  := cIDPai
						F3F_CST	:=	cCst
						F3F_ALQPIS	:=	cAlqPis
						F3F_ALQCOF	:=	cAlqCof
						F3F_NATREC	:=	cNatRec
						F3F_CNATRE	:=	cCNatRe
						F3F_GRPNAT	:=	cGrpNat
						F3F_DTFIMN	:=	cDtFimN
												
						F3F_DEBCRE	:= aColsNeto[nX,nDebCre]
						F3F_BLOCOI	:= aColsNeto[nX,nBlocoI]
						F3F_CONTA	:= aColsNeto[nX,nConta]
						F3F_INFO	:= aColsNeto[nX,nInfo]
					MsUnLock()
				EndIf
			
		Next(nX)
	EndIf	
		
	If	nOperation == 4 // --- Valida a ALTERACAO ---
	  	
	  	// Gravação I100
		RecLock("F3F",.F.)			
			F3F_CST	:=	cCst
			F3F_ALQPIS	:=	cAlqPis
			F3F_ALQCOF	:=	cAlqCof
			F3F_NATREC	:=	cNatRec
			F3F_CNATRE	:=	cCNatRe
			F3F_GRPNAT	:=	cGrpNat
			F3F_DTFIMN	:=	cDtFimN		
			
			// Guarda o ID do PAI para gravar no FILHO						
			cIDPai		:= F3F_ID	
		MsUnLock()
		
		F3F->(dbSetOrder( 1 ))
		
		// Gravação I200
		For nX := 1 to Len(aColsFilho)			
				If !aColsFilho[nX,Len(aColsFilho[Nx])]
					If	F3F->( dbSeek(xFilial('F3F')+aColsFilho[nX,nID],.F.) )	
						RecLock("F3F",.F.)							
							F3F_CST	:=	cCst
							F3F_ALQPIS	:=	cAlqPis
							F3F_ALQCOF	:=	cAlqCof
							F3F_NATREC	:=	cNatRec
							F3F_CNATRE	:=	cCNatRe
							F3F_GRPNAT	:=	cGrpNat
							F3F_DTFIMN	:=	cDtFimN
													
							F3F_DEBCRE	:= aColsFilho[nX,nDebCre]
							F3F_BLOCOI	:= aColsFilho[nX,nBlocoI]
							F3F_CONTA	:= aColsFilho[nX,nConta]											
						MsUnLock()
					Else
						RecLock("F3F",.T.)
							F3F_FILIAL	 := xFilial("F3F")
							F3F_ID		 := FWUUID("F3F")
							F3F_TPREG   := "2"
							F3F_IDPAI  := cIDPai
							F3F_CST	:=	cCst
							F3F_ALQPIS	:=	cAlqPis
							F3F_ALQCOF	:=	cAlqCof
							F3F_NATREC	:=	cNatRec
							F3F_CNATRE	:=	cCNatRe
							F3F_GRPNAT	:=	cGrpNat
							F3F_DTFIMN	:=	cDtFimN
													
							F3F_DEBCRE	:= aColsFilho[nX,nDebCre]
							F3F_BLOCOI	:= aColsFilho[nX,nBlocoI]
							F3F_CONTA	:= aColsFilho[nX,nConta]											
						MsUnLock()
					EndIF	
				Else // Exclui a linha
					If	F3F->( dbSeek(xFilial('F3F')+aColsFilho[nX,nID],.F.) )
						RecLock("F3F",.F.)
							F3F->(dbDelete())
						MsUnLock()
					EndIf	
				EndIf
							
		Next(nX)
		
		nID			:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_ID"})
		nDebCre	:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_DEBCRE"})
		nBlocoI	:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_BLOCOI"})
		nConta		:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_CONTA"})
		nInfo		:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_INFO"})
		
		// Gravação I300
		For nX := 1 to Len(aColsNeto)			
				If !aColsNeto[nX,Len(aColsNeto[Nx])]
					If	F3F->( dbSeek(xFilial('F3F')+aColsNeto[nX,nID],.F.) )
						RecLock("F3F",.F.)							
							F3F_CST	:=	cCst
							F3F_ALQPIS	:=	cAlqPis
							F3F_ALQCOF	:=	cAlqCof
							F3F_NATREC	:=	cNatRec
							F3F_CNATRE	:=	cCNatRe
							F3F_GRPNAT	:=	cGrpNat
							F3F_DTFIMN	:=	cDtFimN
													
							F3F_DEBCRE	:= aColsNeto[nX,nDebCre]
							F3F_BLOCOI	:= aColsNeto[nX,nBlocoI]
							F3F_CONTA	:= aColsNeto[nX,nConta]
							F3F_INFO	:= aColsNeto[nX,nInfo]
						MsUnLock()
					Else
						RecLock("F3F",.T.)
							F3F_FILIAL	 := xFilial("F3F")
							F3F_ID		 := FWUUID("F3F")
							F3F_TPREG   := "3"
							F3F_IDFIL  := cIDPai
							F3F_CST	:=	cCst
							F3F_ALQPIS	:=	cAlqPis
							F3F_ALQCOF	:=	cAlqCof
							F3F_NATREC	:=	cNatRec
							F3F_CNATRE	:=	cCNatRe
							F3F_GRPNAT	:=	cGrpNat
							F3F_DTFIMN	:=	cDtFimN
													
							F3F_DEBCRE	:= aColsNeto[nX,nDebCre]
							F3F_BLOCOI	:= aColsNeto[nX,nBlocoI]
							F3F_CONTA	:= aColsNeto[nX,nConta]
							F3F_INFO	:= aColsNeto[nX,nInfo]
						MsUnLock()
					EndIf	
				Else // Exclui a linha
					If	F3F->( dbSeek(xFilial('F3F')+aColsNeto[nX,nID],.F.) )
						RecLock("F3F",.F.)
							F3F->(dbDelete())
						MsUnLock()
					EndIf	
				EndIf
			
		Next(nX)
		
	Endif
	
	If	nOperation == 5 // --- Valida a EXCLUSAO ---
		F3F->(dbSetOrder( 1 ))
		
		RecLock("F3F",.F.)
			F3F->(dbDelete())
		MsUnLock()
		
		For nX := 1 to Len(aColsFilho)
			If	F3F->( dbSeek(xFilial('F3F')+aColsFilho[nX,nID],.F.) )	
				RecLock("F3F",.F.)
					F3F->(dbDelete())
				MsUnLock()
			EndIF	
		Next(nX)
		
		nID		:= Ascan(aHeaderNet,{|x|Alltrim(x[2])=="F3F_ID"})
		
		For nX := 1 to Len(aColsNeto)
			If	F3F->( dbSeek(xFilial('F3F')+aColsNeto[nX,nID],.F.) )	
				RecLock("F3F",.F.)
					F3F->(dbDelete())
				MsUnLock()
			EndIF	
		Next(nX)
	EndIf
	
Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA009Ctb
Função para realizar a valorização contábil, passando a conta para o retorno
dos movimentos.

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function FISA009Ctb()
	
	Local cMsg	
	Local cPerg	:= 'FIS009'
	
	cMsg	:= 'Consolidação Contábil.'+CHR(13)
	cMsg	+= 'Deseja recalcular o saldo das contas contábeis para os'+CHR(13)
	cMsg	+= 'Registros I300 e consolidar os saldos para depois gerar'+CHR(13)
	cMsg	+= 'o EFD Contribuições? ' 
	
	If Pergunte(cPerg) .and. MsgYesNo(cMsg)
		Processa({|| FProcCtb() }, "Processando saldos contábeis...", "", .T.)
	EndIf
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FProcCtb
Função para realizar o processamento da valorização contábil

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function FProcCtb()	
	
	Local nValor		:= 0
	
	ProcRegua(F3F->(RecCount()))
	F3F->(dbGoTop())
	While !F3F->(EOF())
		IncProc(F3F->F3F_ID)
		If !F3F->F3F_TPREG == '3'
			F3F->(dbSkip())
			Loop
		EndIf
		
		nValor	:= ABS( MovConta( F3F->F3F_CONTA, MV_PAR01, MV_PAR02, "01", "1", 3 ) )
		// Efeito: Retorna o movimento do mês para a conta contábil "2101", partindo do primeiro dia do 
		// mês corrente, até o último dia do mês corrente, para a moeda "01", tipo de saldo "1",
		// em qual tipo de saldo: [1] Movimento Devedor / [2] Movimento Credor / 
		// [3] Movimento do Mes / [4] Saldo Final
	
		RecLock('F3F',.F.)
			F3F->F3F_VALOR	:= nValor		
		F3F->(msUnlock())
	
		F3F->(dbSkip())
	EndDo
	
	FISA009Con(.T.)
	
	MsgAlert('Processamento Finalizado')
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA009Con
Função para realizar a consolidação dos registros I100 e I200

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function FISA009Con(lProc)
	
	Local cMsg	
	Default lProc	:= .F.
	
	cMsg	:= 'Consolidação de Saldos.'+CHR(13)
	cMsg	+= 'Deseja recalcular a valorização dos campos para os Registros'+CHR(13)
	cMsg	+= 'do tipo I100 e I200 para depois gerar o EFD Contribuições?'+CHR(13)
	
	If lProc .or. MsgYesNo(cMsg) 
		Processa({|| FProcCon(lProc) }, "Recalculando Totais...", "", .T.)
	EndIf
Return
	
//-------------------------------------------------------------------
/*/{Protheus.doc} FProcCon
Função para realizar o processamento da consolidação dos registros I100 e I200

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------	
Static Function FProcCon(lProc)

	Local	 nX		:= 0
	Default lProc	:= .F.	
	
	dbSelectArea('F3F')
	dbSetOrder(3)
	
	// SOMATÓRIA DOS REGISTROS TIPO I300 PARA OS REGISTROS DO TIPO I200
	cSql	:= "SELECT F3F_IDFIL AS ID, SUM(F3F_VALOR) AS VALOR, SUBSTRING(F3F_BLOCOI,1,5) AS BLOCOI"
	cSql	+= "FROM "+RetSqlName('F3F')+" "
	cSql	+= "WHERE F3F_FILIAL = '"+xFilial('F3F')+"' "
	cSql	+= "AND F3F_TPREG = '3' "
	cSql	+= "AND D_E_L_E_T_ = ' ' "
	cSql	+= "GROUP BY F3F_FILIAL, F3F_TPREG, F3F_IDFIL, SUBSTRING(F3F_BLOCOI,1,5) "
	
	cSql	:= ChangeQuery(cSql)	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)
	
	ProcRegua(TRB->(LastRec()))
	TRB->(dbGoTop())
	While !TRB->(EOF())
		IncProc(TRB->ID)
		If F3F->( dbSeek(xFilial('F3F')+'2'+TRB->ID+TRB->BLOCOI,.F.) )
			RecLock('F3F',.F.)								
				F3F->F3F_VALOR	:= TRB->VALOR 								
				F3F->F3F_BCPIS	:= TRB->VALOR
				F3F->F3F_BCCOF	:= TRB->VALOR
			F3F->(msUnlock())
		EndIf	
		TRB->(dbSkip())
	EndDo
	TRB->(dbCloseArea())	
	
	// SOMATÓRIA DOS REGISTROS TIPO I200 PARA OS REGISTROS DO TIPO I100
	cSql	:= "SELECT F3F_IDPAI AS ID, SUM(F3F_VALOR) AS VALOR, F3F_BLOCOI AS BLOCOI "
	cSql	+= "FROM "+RetSqlName('F3F')+" "
	cSql	+= "WHERE F3F_FILIAL = '"+xFilial('F3F')+"' "
	cSql	+= "AND F3F_TPREG = '2' "
	cSql	+= "AND D_E_L_E_T_ = ' ' "
	cSql	+= "GROUP BY F3F_FILIAL, F3F_TPREG, F3F_IDPAI, F3F_BLOCOI "	
	
	cSql	:= ChangeQuery(cSql)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),"TRB",.F.,.T.)
	TcSetField("TRB", "VALOR",	"N", 16, 02 )	
	
	F3F->(dbSetOrder( 1 ))
	
	ProcRegua(TRB->(LastRec()))
	TRB->(dbGoTop())
	While !TRB->(EOF())
		IncProc(TRB->ID)
		If F3F->( dbSeek(xFilial('F3F')+TRB->ID,.F.) )
			RecLock('F3F',.F.)
			
			// Se for a primeira vez, então zero os valores, antes de consolidar. Para não somar com valores antigos
			If	nX == 0
				F3F->F3F_VALOR  := 0
				F3F->F3F_VDEGER := 0
				F3F->F3F_VDEESP := 0
				
				nX := 1
			EndIF
			
			If SubStr(TRB->BLOCOI,1,1) == "D" //Deduções/Exclusões
				If SubStr(TRB->BLOCOI,1,4) == "D000" //Exclusções e Deduções de caráter Geral
					F3F->F3F_VDEGER	:= F3F->F3F_VDEGER + TRB->VALOR					
				Else
					F3F->F3F_VDEESP	:= F3F->F3F_VDEESP + TRB->VALOR						
				EndIF
			Else
				F3F->F3F_VALOR	:= F3F->F3F_VALOR + TRB->VALOR									
			EndIF
			
			F3F->F3F_BCPIS	:= IIf(F3F->F3F_VALOR > 0, F3F->(F3F_VALOR-(F3F_VDEGER+F3F_VDEESP)), 0)
			F3F->F3F_BCCOF	:= F3F->F3F_BCPIS
			F3F->F3F_VLRCOF	:= (F3F->F3F_BCCOF *(F3F->F3F_ALQCOF/100))
			F3F->F3F_VLRPIS	:= (F3F->F3F_BCPIS *(F3F->F3F_ALQPIS/100))
			F3F->(msUnlock())
		EndIf	
		TRB->(dbSkip())
	EndDo
	TRB->(dbCloseArea())
	
	If !lProc
		MsgAlert('Processamento Finalizado')
	EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FISA009SX1
Função para criar as perguntas da rotina.

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Static Function FISA009SX1()

	Local nTamGrp  := Len(SX1->X1_GRUPO)
	Local aHelpPor :={} 
	Local aHelpEng :={} 
	Local aHelpSpa :={}

	Aadd( aHelpPor, "Data Inicio Movimento Contabil  "   )
	
	aHelpEng := aHelpSpa := aHelpPor	
	
	PutSx1(PadR("FIS009",nTamGrp),"01","Dt Ini Movimento","Dt Ini Movimento","Dt Ini Movimento","MV_CH1",;
	"D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",;
	aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor :={} 
	aHelpEng :={} 
	aHelpSpa :={}
	
	Aadd( aHelpPor, "Data Final Movimento Contabil  "   )
	
	aHelpEng := aHelpSpa := aHelpPor	
	
	PutSx1(PadR("FIS009",nTamGrp),"02","Dt Fim Movimento","Dt Fim Movimento","Dt Fim Movimento","MV_CH2",;
	"D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",;
	aHelpPor,aHelpEng,aHelpSpa)
		
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FisCtbBlcI
Função para retornar a tabela com os dados para geração do BLOCO I
Quando o bloco I for gerado através das contas contabeis, sem integração com financeiro e PLS.

@author Diego Dias
@since 22/12/2016
@version 11.90
/*/
//-------------------------------------------------------------------
Function FisCtbBlcI(ddataini,ddatafim,cAlias)

	Local cQuery:=" "
	
	Default ddataini	:=	ddatabase
	Default ddatafim	:=	ddatabase
	Default cAlias 	:= "TRB"
	
	// Cálculo pelas contas contábeis
	cQuery:=" SELECT F3F_BLOCOI CLASS, F3F_CONTA CONTA, F3F_INFO INFO, F3F_VALOR VALOR,"	
	cQuery+=" 'XXXXXXXXX' NOTA, 'XXX' SERIE, F3F_CST CSTPIS, 'XXXXXX' CLIENTE,"
	cQuery+=" 'XX' LOJA, F3F_NATREC NATREC, F3F_CNATRE CNATREC, F3F_GRPNAT GRUPONC, F3F_DTFIMN DTFIMNT, "
	cQuery+=" F3F_ALQPIS ALIQPIS, F3F_ALQCOF ALIQCOF  "
	cQuery+=" FROM "+RetSqlName("F3F") + " F3F "
	cQuery+=" WHERE F3F_TPREG = '3'  AND  "
	cQuery+=" F3F.D_E_L_E_T_= ' '  "
		
	cQuery := ChangeQuery(cQuery)
	
	If Select(cAlias) > 0
		&(cAlias+"->")(dbCloseArea())
	EndIf
	
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)

Return(.T.)
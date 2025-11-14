#INCLUDE "FiveWin.ch" 
#INCLUDE "GPEA340.CH"                                                                            
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"

Static aEfd			:= {} 		
Static cEFDAviso
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPEA340    ³ Autor ³ Mauricio Takakura     	      ³ Data ³ 17/11/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Cadastro de Sindicatos em MVC                               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPEA340()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Mauricio T.  ³17/11/2010³00000026740/2010³Reescrever o fonte em MVC.                 ³±±
±±³Mauricio T.  ³14/06/2011³                ³Retorno das Strings para atender a compati-³±±
±±³             ³          ³                ³bilizacao com a versao 10.                 ³±±
±±³Aldo Marini  ³04/07/2011³00000014189/2011³Preparacao para integracao do SIGAPON com  ³±±
±±³             ³SDQWK7    ³  				³o TSA (Totvs Controle de Acesso) via Web   ³±±
±±³             ³          ³  	   			³services, desenvolvidos pela Datasul.	  	³±± 
±±|Raquel Hager ³23/03/2012³00000004750/2012³Cricao da funcao AjustaSX1 para inclusao de³±± 
±±³             ³          ³TEPALE          ³help no campo RCE_CGC. 					³±± 
±±|Luis Artuso  ³21/08/2012³00000020517/2012³Ajuste na funcao AjustaSX1 para inclusao de³±± 
±±³             ³          ³TFOJTR          ³help dos campos:  RCF_ASSJUN, RCE_ASSAGO	³±± 
±±³             ³          ³		        ³RCE_ASSJUN, RCE_ASSSAL, RCE_CONFEV,		³±± 
±±³             ³          ³		        ³RCE_CONJUN, RCE_CONOUT, RCE_CONSAL,		³±± 
±±³             ³          ³		        ³RCE_MENREF, RCE_ASSAGO, RCE_ASSMIN,		³±± 
±±³             ³          ³		        ³RCE_CONMAR, RCE_CONJUL, RCE_CONNOV,		³±± 
±±³             ³          ³		        ³RCE_CONMIN, RCE_MENSAL, RCE_ASSSET,		³±± 
±±³             ³          ³		        ³RCE_ASSMAX, RCE_CONABR, RCE_CONAGO,		³±± 
±±³             ³          ³		        ³RCE_CONDEZ, RCE_CONMAX, RCE_MENMIN,		³±± 
±±³             ³          ³		        ³RCE_ASSREF, RCE_CONJAN, RCE_CONMAI,		³±± 
±±³             ³          ³		        ³RCE_CONSET, RCE_CONREF, RCE_MENSIN,		³±± 
±±³             ³          ³		        ³RCE_MENMAX.								³±± 
±±|Emerson Camp.³24/12/2013³00000031058/2013³Implementação de TudoOk para validar a obri³±± 
±±³             ³          ³TIBQFV          ³gatoriedade do campo RCE_CGC na fs2 eSocial³±±
±±|Mariana M.   ³04/02/2014³TIHP76          ³Ajuste para que o sistema nao gere erro p/ ³±± 
±±³             ³          ³                ³no cadastro de sindicato na 11.9           ³±±  
±±|Mariana M.   ³19/03/2014³TIKJIW          ³Ajuste para que o sistema deixe retirar o  ³±± 
±±³             ³          ³                ³conteudo do campo RCE_CGC por nao ser obri-³±±
±±³             ³          ³                ³gatorio						            ³±±    
±±|Alessandro S ³19/05/2014³TPICX7          ³Ajuste no help do campo RGE_CGC.           ³±± 
±±|Flavio Correa³26/05/2014³M_RH006/326302  ³Ajuste para mensagem Unica 	            ³±± 
±±|Mariana M.   ³23/09/2014³TQKGMI          ³Ajuste no help do campo RGE_CGC e da mensa-³±± 
±±³             ³          ³                ³gem que aparece conforme configuração para-³±±
±±³             ³          ³                ³metro MV_EFDAVIS				            ³±±
±±³Allyson M.   ³24/03/2016³TUMJB3          ³Validacao da exclusao p/ verificar se o    ³±± 
±±³             ³          ³                ³sindicato esta em uso na tabela S061		³±±
±±|Claudinei S. |15/08/2016|TVEYH2		    |Incluído o help do novo campo RCE_PDRESC.  |±±
±±³M. Silveira  ³06/01/2017³        MRH-4434³Ajuste p/ no campo RCE_DESAFA para permitir³±±
±±³             ³          ³                ³calcular ou nao outras contribuicoes.      ³±±
±±³Cecilia Carv.³16/05/2017³DRHPAG-753      ³Ajuste p/ 	nao ocorrer erro se o campo     ³±±
±±³             ³          ³                ³RCE_DESAFA nao existir no ambiente.        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEA340() 

	Local oMBrowse
	Local cFiltraRh
	Local cMsgDic	:= ""

	aEfd   			:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )
	cEFDAviso  		:= If( cPaisLoc == 'BRA' .AND. Findfunction("fEFDAviso"), fEFDAviso(), "0")			//Se nao encontrar este parametro apenas emitira alertas

	//Realiza validacao de dicionario para atualizacao via UPDATE
	fChkUpd( @cMsgDic )
	If !Empty(cMsgDic)
		MsgAlert( cMsgDic ) 
		Return()
	EndIf

	AjustaSX9()

	AjustaSX3() 
	
	AjustaSX1()

	//--Altera o Set Epch para 1920 
	nEpoca := SET( 5,1920)

	oMBrowse := FWMBrowse():New()
	
	oMBrowse:SetAlias("RCE")
	oMBrowse:SetDescription(OemToAnsi(STR0001)) //"Cadastro de Sindicatos"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o filtro utilizando a funcao FilBrowse                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltraRh := CHKRH("GPEA340","RCE","1")
	oMBrowse:SetFilterDefault( cFiltraRh )
	
	oMBrowse:Activate()
	
	//--Retornar Set Epoch Padrao
	SET(5,nEpoca)

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Mauricio Takakura³ Data ³17/11/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Criacao do Menu do Browse                                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA340                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE STR0002  ACTION "PESQBRW"         		OPERATION 1 ACCESS 0 DISABLE MENU 	//'Pesquisar' 
	ADD OPTION aRotina TITLE STR0003  ACTION "VIEWDEF.GPEA340" 		OPERATION 2 ACCESS 0 				//'Visualizar'
	ADD OPTION aRotina TITLE STR0004  ACTION "VIEWDEF.GPEA340" 		OPERATION 3 ACCESS 0				//'Incluir'
	ADD OPTION aRotina TITLE STR0005  ACTION "VIEWDEF.GPEA340" 		OPERATION 4 ACCESS 0				//'Alterar'
	ADD OPTION aRotina TITLE STR0006  ACTION "VIEWDEF.GPEA340" 		OPERATION 5 ACCESS 0				//'Excluir'

Return aRotina                                 

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ModelDef 		³Autor³  Mauricio Takakura³ Data ³17/11/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Modelagem da gravacao.                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA340                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ModelDef()

	Local oModel
	Local oStructRCE
    Local bCommit		:= { |oMdl| Gp340Grav( oMdl ) }
    
    // Blocos de codigo do modelo
	Local bPosValid		:= {|oMdl| fGp340TdOk(oMdl) } 
	
	// Criacao do Objeto de Modelagem de dados da tabela RCE //	
	oModel     := MPFormModel():New("GPEA340", NIL, bPosValid , bCommit )

	oModel:SetDescription( OemToAnsi(STR0001) ) //"Cadastro de Sindicatos" 

	aEfd   			:= If( cPaisLoc == 'BRA', If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )
	cEFDAviso  		:= If( cPaisLoc == 'BRA' .AND. Findfunction("fEFDAviso"), fEFDAviso(), "0")			//Se nao encontrar este parametro apenas emitira alertas	
	
	// Estrutura de campos do Model //
	oStructRCE := FWFormStruct(1, "RCE")
	oStructRCE:RemoveField("RCE_FILIAL")
	
	if (cPaisLoc == "AUS")
		oStructRCE:RemoveField("RCE_NROSEM")	
		oStructRCE:RemoveField("RCE_INI1SM")
		oStructRCE:RemoveField("RCE_FIM1SM")
		oStructRCE:RemoveField("RCE_INI2SM")
		oStructRCE:RemoveField("RCE_FIM2SM")
	endif

	oModel:AddFields("GPEA340_RCE", NIL, oStructRCE)
	oModel:SetPrimaryKey({"RCE_CODIGO"})
	
	oModel:GetModel( "GPEA340_RCE" ):SetDescription( OemToAnsi(STR0001) )  //"Cadastro de Sindicatos"

Return( oModel )

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ViewDef  		³Autor³  Mauricio Takakura³ Data ³17/11/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Regras de Interface com o Usuario                           ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA340                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ViewDef()
	Local oView 
	Local oModel
	Local oStructRCE
	Local aArea := GetArea()
	                           
	// Criacao da Interface //
	oView := FWFormView():New()
	
	// Vincular o View ao Model //
	oModel := FWLoadModel("GPEA340")	
	oStructRCE := FWFormStruct(2, "RCE")

	oStructRCE:RemoveField("RCE_FILIAL")
	
	// Remoção de campos para localização Austrália
	if (cPaisLoc == "AUS")
		oStructRCE:RemoveField("RCE_NROSEM")	
		oStructRCE:RemoveField("RCE_INI1SM")
		oStructRCE:RemoveField("RCE_FIM1SM")
		oStructRCE:RemoveField("RCE_INI2SM")
		oStructRCE:RemoveField("RCE_FIM2SM")
	endif
	
	
	
	oView:SetModel(oModel)
	oView:AddField("GPEA340_RCE", oStructRCE)

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2))
	If SX3->( dbSeek("RCE_DESAFA") )
		If (TamSX3("RCE_DESAFA")[1]) == 3
			oView:SetFieldAction( "RCE_DESAFA", { || fOpDescAfa(), oView:Refresh() } ) 
		EndIf
	EndIf
	RestArea( aArea )
  
	oView:CreateHorizontalBox("FIELDS", 100)
	
	oView:SetOwnerView("GPEA340_RCE", "FIELDS")
	
Return oView

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ AjustaSX9 		³Autor³  Mauricio Takakura³ Data ³24/05/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Ajuste de dicionario da Tabela SX9                          ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEA340                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function AjustaSX9()
	Local aArea := GetArea()
	
	dbSelectArea("SX9")
	aAreaSx9	:= SX9->(GetArea()) 
	dbSetOrder(2)
	
	If dbseek("SRARCE")
		If SX9->X9_EXPDOM <> "RCE_CODIGO" .Or. SX9->X9_EXPCDOM <> "RA_SINDICA"
			RecLock( "SX9" , .F. )
			SX9->X9_EXPDOM	:= "RCE_CODIGO"
			SX9->X9_EXPCDOM := "RA_SINDICA"
			SX9->( MsUnlock() )
		EndIf
	Else
		RecLock( "SX9" , .T. )
		SX9->X9_DOM 	:= "RCE"
		SX9->X9_IDENT	:= "001"
		SX9->X9_CDOM	:= "SRA"
		SX9->X9_EXPDOM	:= "RCE_CODIGO"
		SX9->X9_EXPCDOM	:= "RA_SINDICA"
		SX9->X9_PROPRI	:= "S"
		SX9->X9_LIGDOM	:= "1"
		SX9->X9_LIGCDOM	:= "N"
		SX9->X9_USEFIL	:= "S"
		SX9->X9_ENABLE	:= "S"
		SX9->X9_VINFIL	:= "2"
		SX9->X9_CHVFOR	:= "2"
		SX9->( MsUnlock() )
	EndIf

	RestArea( aAreaSx9 ) 
	RestArea( aArea )

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX3º Autor ³ Ricardo Berti      º Data ³ 15/08/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta campo RCE_HABCOR                        			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPE                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()
	Local aArea := GetArea()

	dbSelectArea("SX3")
	SX3->( dbSetOrder(2))
	If SX3->( dbSeek("RCE_HABCOR") )
		If !"Hab" $ SX3->X3_TITSPA
			Reclock( "SX3", .F.)
	   		SX3->X3_TITSPA := "¿Hab.o Corr?"
		   	SX3->X3_DESCSPA := "Habiles o Corridos"
		   	SX3->X3_CBOXSPA := "1=Habiles;2=Corridos"
   			MsUnlock()
		EndIf
	Endif
	
	If SX3->( dbSeek("RCE_CGC"))
		If SX3->X3_VALID <> "If(!Empty(M->RCE_CGC),CGC(M->RCE_CGC),.T.)"
			RecLock("SX3",.F.)
				SX3->X3_VALID := "If(!Empty(M->RCE_CGC),CGC(M->RCE_CGC),.T.)"
			MsUnlock("SX3")
		EndIf
	EndIf
	

	RestArea( aArea )
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp340Grav   ³ Autor ³ IP-Inovacao           ³ Data ³ 04/07/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao responsavel pelo commit do Cadastro de Sindicatos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Gp340Grav( oMdlSQ3 )                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA340                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Gp340Grav( oMdlSQ3 )
Local lTSREP	:= SuperGetMv( "MV_TSREP" , NIL , .F. )
Local nOperation
Private oObjREP	:= Nil
	
//-- Inicializa a integracao via WebServices TSA
If lTSREP
	oObjREP := PTSREPOBJ():New()	
Endif

// Seta qual é a operacao corrente
nOperation := oMdlSQ3:GetOperation()

/* Realiza os tratamentos necessarios para gravacao dos formularios de edicao. A Gravacao e 
realizada em niveis onde o primeiro elemento do modelo e posteriormente seus filhos sao gravados.*/
FWFormCommit( oMdlSQ3 )

    // Integracao PIMS GRAOS
If (nOperation == 3 .OR. nOperation == 4)

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Executa o WebServices TSA - Sindicato                        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If lTSREP .And. oObjREP:WSSindicatoLegal( 1 )
		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Grava o ontrole de exportacao para o TSA - Sindicato         ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		oObjRep:WSUpdRHExp( "RCE" )
	Endif
	
ElseIf (nOperation == 5)

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Executa o WebServices TSA - Sindicato                        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If lTSREP .And. oObjREP:WSSindicatoLegal( 3 )
		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Grava o ontrole de exportacao para o TSA - Sindicato         ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		oObjRep:WSUpdRHExp( "RCE" )
	Endif

EndIf

Return .T.     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Raquel Hager        º Data ³  13/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Alteracao do Help do campo RCE_CGC.                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEA340                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()
Local aArea		:= GetArea()
Local aHelp		:= 	{}  
Local aHelpE	:= 	{}  
Local aHelpI	:= 	{}  
Local cHelp		:=  ""   
Local lUpdate	:= .T.

If cPaisLoc == "PTG"      
	cHelp	:=  "RCE_CGC"   
	aHelp := { "Informe o numero identificador",;
	           "do Sindicato registado." }	           
	aHelpE:= { "Informe el numero identificador",; 
	            "del Sindicato registrado." }	            
	aHelpI := { "Enter identifier number of",;
	           "registered Union." }	           
	
	PutSX1Help("P"+"RCE_CGC",aHelp,aHelpI,aHelpE,.T.)

 	RestArea(aArea)
Endif


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSJUN"
AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Assistencial em ")
AADD(aHelp , "Junho     ")

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Asistencial  ")
AADD(aHelpE ,"en Junio    						  ")

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Assistential contribution ")
AADD(aHelpI ,"in June.							  ")

PutSX1Help("P"+cHelp,aHelp,aHelpE,aHelpI,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSAGO"
AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Assistencial em ")
AADD(aHelp , "Agosto    ")

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Asistencial  ")
AADD(aHelpE ,"en Agosto    						  ")

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Assistential contribution ")
AADD(aHelpI ,"in August.  						  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSSET"
AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Assistencial em ")
AADD(aHelp , "Setembro. ")

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Asistencial  ")
AADD(aHelpE ,"en Septiembre.					  ")

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Assistential contribution ")
AADD(aHelpI ,"in September.						  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSREF"

AADD(aHelp , "Indicar o Tipo de Referência: Valor ")
AADD(aHelp , "ou Percentual do Calculo da         ")
AADD(aHelp , "Contrib. Assistencial				  ")

AADD(aHelpE ,"Indicar el Tipo de Referencia:      ")
AADD(aHelpE ,"Valor o Porcentaje del Calculo de la")
AADD(aHelpE ," Contrib. Asistencial         	  ")

AADD(aHelpI ,"Indicate Type of Reference: Value   ")
AADD(aHelpI ,"or Percentage of calculation of     ")
AADD(aHelpI ,"Assistential Contribution       	  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSSAL"

AADD(aHelp , "Indicar o Tipo de Composição  	  ")
AADD(aHelp , "Salarial a ser Utilizado para o 	  ")
AADD(aHelp , "Calculo da Contrib. Assistencial:   ")
AADD(aHelp , "Base, Composto, Piso Categoria ou   ")
AADD(aHelp , "Salário Mínimo.        		      ")

AADD(aHelpE ,"Indicar el Tipo de Composicion      ")
AADD(aHelpE ,"Salarial que se Utilizara para el   ")
AADD(aHelpE ,"Calculo de la Contrib.Asistencial:  ")
AADD(aHelpE ," Base, Compuesto, Piso Categoria    ")
AADD(aHelpE ," o Sueldo Minimo.					  ")

AADD(aHelpI ,"Enter type of wage commission to be ")
AADD(aHelpI ,"used for calculus of  Assistential  ")
AADD(aHelpI ,"Contribution: Base, Compound,       ")
AADD(aHelpI ,"Category floor or minimum wage. 	  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSMIN"

AADD(aHelp , "Indicar o Valor Mínimo do Desconto  ")
AADD(aHelp , "da Contrib. Assistencial            ")			      

AADD(aHelpE ,"Indicar el Valor Minimo del 		  ")
AADD(aHelpE ,"Descuento de la Contrib. Asistencial")			    

AADD(aHelpI ,"Enter minimum value discounted in   ")
AADD(aHelpI ,"Assistential Contribution           ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_ASSMAX"

AADD(aHelp , "Indicar o Valor Máximo do Desconto  ")
AADD(aHelp , "da Contrib. Assistencial            ")			      

AADD(aHelpE ,"Indicar el Valor Maximo del 		  ")
AADD(aHelpE ,"Descuento de la Contrib. Asistencial")			    

AADD(aHelpI ,"Enter maximum value discounted in   ")
AADD(aHelpI ,"Assistential Contribution           ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONJAN"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Janeiro               			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Enero							  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in January. ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONFEV"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Fevereiro.            			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Febrero.  	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in February.")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONMAR"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Março.	            			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Marzo.  	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in March.   ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)   


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONABR"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Abril.	            			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Abril.  	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in April.   ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONMAI"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Maio.	            			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Mayo.  	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in May.     ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONJUN"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Junho.              			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Junio. 	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in June.    ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONJUL"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Julho.              			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Julio. 	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in July.    ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONJUL"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Julho.              			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Julio. 	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in July.    ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONAGO"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Agosto.             			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Agosto.  	  					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in August.  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

	
aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONSET"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Setembro.           			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Septiembre. 					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in September")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONOUT"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Outubro.           			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Octubre.	 					  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in October. ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONNOV"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Novembro.          			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Noviembre.						  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in November.")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONDEZ"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Contrib. Confederativa   ")			      
AADD(aHelp , "em Dezembro.          			  ")			     

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Contrib. Confederativa")			    
AADD(aHelpE ,"en Diciembre.						  ")			  

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Confederative in December.")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONREF"

AADD(aHelp , "Indicar o Tipo de Referência: Valor ")
AADD(aHelp , "ou Percentual do Calculo da Contrib.")			      
AADD(aHelp , "Confederativa.                      ")			                  

AADD(aHelpE ,"Indicar el Tipo de Referencia: Valor")
AADD(aHelpE ,"o Porcentaje del Calculo de la 	  ")			    
AADD(aHelpE ,"Contrib. Confederativa              ")			  

AADD(aHelpI ,"Enter type of Reference: Value or   ")
AADD(aHelpI ,"Percentage of contribution 		  ")
AADD(aHelpI ,"calculation Confederative    		  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONSAL"

AADD(aHelp , "Indicar o Tipo de Composição        ")
AADD(aHelp , "Salarial a ser Utilizado para o     ")
AADD(aHelp , "Calculo da Contrib. Confederativa:  ")
AADD(aHelp , "Base, Composto, Piso  Categoria ou  ")
AADD(aHelp , "Salário Mínimo					  ")

AADD(aHelpE ,"Indicar el Tipo de Composicion 	  ")
AADD(aHelpE ,"Salarial que se Utilizara para el   ")
AADD(aHelpE ,"Calculo de la Contrib. Asistencial: ")
AADD(aHelpE ,"Base, Compuesto, Piso Categoria o   ")
AADD(aHelpE ,"Sueldo Minimo.					  ")

AADD(aHelpI ,"Enter type of wage commission to be ")
AADD(aHelpI ,"used for calculus of  Confederative ")
AADD(aHelpI ,"Contribution: Base, Compound 		  ")
AADD(aHelpI ,"Category Floor or Minimum Salary	  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONMIN"

AADD(aHelp , "Indicar o Valor Mínimo do Desconto  ")
AADD(aHelp , "da Contrib. Confederativa		      ")

AADD(aHelpE ,"Indicar el Valor Minimo del		  ")
AADD(aHelpE ,"Descuento de la Contrib.  		  ")
AADD(aHelpE ,"Confederativa						  ")

AADD(aHelpI ,"Enter minimum value discounted in	  ")
AADD(aHelpI ,"Confederative contribution		  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)           


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_CONMAX"

AADD(aHelp , "Indicar o Valor Máximo do Desconto  ")
AADD(aHelp , "da Contrib. Confederativa		      ")

AADD(aHelpE ,"Indicar el Valor Maximo del		  ")
AADD(aHelpE ,"Descuento de la Contrib.  		  ")
AADD(aHelpE ,"Confederativa						  ")

AADD(aHelpI ,"Enter maximum value discounted in	  ")
AADD(aHelpI ,"Confederative contribution		  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)  


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_MENSIN"

AADD(aHelp , "Indicar o Valor ou Percentual para  ")
AADD(aHelp , "Calculo da Mensalidade Sindical     ")			                        

AADD(aHelpE ,"Indicar el Valor o Porcentaje para  ")
AADD(aHelpE ,"Calculo de la Mensualidad Sindical  ")			   

AADD(aHelpI ,"Indicate value or percentage to     ")
AADD(aHelpI ,"calculate Union monthly fee		  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)  


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_MENREF"

AADD(aHelp , "Indicar o Tipo de Referência: Valor ")
AADD(aHelp , "ou Percentual do Calculo da         ")			                        
AADD(aHelp , "Mensalidade Sindical                ")			                        

AADD(aHelpE ,"Indicar el Tipo de Referencia:      ")
AADD(aHelpE ,"Valor o Porcentaje del Calculo de   ")			   
AADD(aHelpE ,"la Mensualidad Sindical 			  ")			   

AADD(aHelpI ,"Enter type of Reference: Value or   ")
AADD(aHelpI ,"Percentage of Union monthly fee     ")
AADD(aHelpI ,"calculation 					      ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)  


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_MENSAL"

AADD(aHelp , "Indicar o Tipo de Composição 		  ")
AADD(aHelp , "Salarial a ser Utilizado para o	  ")
AADD(aHelp , "Calculo da Mensalidade Sindical:    ")
AADD(aHelp , "Base, Composto, Piso Categoria ou	  ")
AADD(aHelp , "Salário Mínimo					  ")

AADD(aHelpE ,"Indicar el Tipo de Composicion	  ")
AADD(aHelpE ,"Salarial que se Utilizara para el	  ")
AADD(aHelpE ,"Calculo de la Mensualidad Sindical: ")
AADD(aHelpE ,"Base, Compuesto, Piso Categoria o   ")
AADD(aHelpE ,"Sueldo Minimo.					  ")

AADD(aHelpI ,"Enter type of wage composition to	  ")
AADD(aHelpI ,"be used of calculate union monthly  ")
AADD(aHelpI ,"contribution: Base, Compound,       ")
AADD(aHelpI ,"Category Floor or Minimum Salary.   ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)  


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_MENMIN"

AADD(aHelp , "Indicar o Valor Mínimo do Desconto  ")
AADD(aHelp , "da Mensalidade Sindical. 			  ")

AADD(aHelpE ,"Indicar el Valor Minimo del         ")
AADD(aHelpE ,"Descuento de la Mensualidad		  ")
AADD(aHelpE ,"Sindical. 						  ")

AADD(aHelpI ,"Enter minimum value discounted in   ")
AADD(aHelpI ,"Union monthly fee					  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)  


aHelp	:=	{}
aHelpE	:=	{}
aHelpI	:=	{}
cHelp		:= "RCE_MENMAX"

AADD(aHelp , "Indicar o Valor Máximo do Desconto  ")
AADD(aHelp , "da Mensalidade Sindical. 			  ")

AADD(aHelpE ,"Indicar el Valor Maximo del         ")
AADD(aHelpE ,"Descuento de la Mensualidad		  ")
AADD(aHelpE ,"Sindical. 						  ")

AADD(aHelpI ,"Enter maximum value discounted in   ")
AADD(aHelpI ,"Union monthly fee					  ")

PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,lUpDate)

If cPaisLoc == "BRA" 
	aHelp	:=	{}
	aHelpE	:=	{}
	aHelpI	:=	{}
	cHelp		:= "RCE_CGC"
	     	
	aHelp := { "Informe o numero CNPJ do Sindicato",;	           
	           "Obrigatório conforme eSocial e HomologNet." }
	aHelpE:= { "Informe el numero identificador",; 
	            "del Sindicato." ,;
	            "Requerida como eSocial y HomologNet." }
	aHelpI := { "Enter identifier number of",;
	           "registered Union." ,;
	           "Required as eSocial and HomologNet." }
	
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)
	
	aHelp	:=	{}
	aHelpE	:=	{}
	aHelpI	:=	{}
	cHelp		:= "RCE_PDRESC"
	AADD(aHelp , "Para os casos em que foi concedido"	)
	AADD(aHelp , "reajuste por dissídio, e a data do"	)
	AADD(aHelp , "dissídio for superior a data de"		)
	AADD(aHelp , "demissão do funcionário, informe"		)
	AADD(aHelp , "quais verbas deverão ser calculadas"	)
	AADD(aHelp , "nas rescisões complementares por"		)
	AADD(aHelp , "dissídio:"							)
	AADD(aHelp , " 1=Todas, Toda verba da rescisão"		)
	AADD(aHelp , "original que não tenha sido Gerada,"	)
	AADD(aHelp , "Informada ou vinda do SIGAPON."		)
	AADD(aHelp , " 2=Somente Aviso, Todas as verbas da"	)
	AADD(aHelp , "rescisão original que sejam de"		)
	AADD(aHelp , "aviso prévio, desde que o reajuste"	)
	AADD(aHelp , "tenha sido concedido até a data"		)
	AADD(aHelp , "projetada do aviso prévio, o valor"	)
	AADD(aHelp , "calculado será proporcional aos"		)
	AADD(aHelp , "dias de aviso no mês do dissídio"		)
	AADD(aHelp , " 3=Aviso + Verbas Rescisórias,"		)
	AADD(aHelp , "Todas as verbas da rescisão"			)
	AADD(aHelp , "original menos a verba de "			)
	AADD(aHelp , "saldo de salário. "					)
	
	AADD(aHelpI , "Para os casos em que foi concedido"	)
	AADD(aHelpI , "reajuste por dissídio, e a data do"	)
	AADD(aHelpI , "dissídio for superior a data de"		)
	AADD(aHelpI , "demissão do funcionário, informe"	)
	AADD(aHelpI , "quais verbas deverão ser calculadas"	)
	AADD(aHelpI , "nas rescisões complementares por"	)
	AADD(aHelpI , "dissídio:"							)
	AADD(aHelpI , " 1=Todas, Toda verba da rescisão"	)
	AADD(aHelpI , "original que não tenha sido Gerada,"	)
	AADD(aHelpI , "Informada ou vinda do SIGAPON."		)
	AADD(aHelpI , " 2=Somente Aviso, Todas as verbas da")
	AADD(aHelpI , "rescisão original que sejam de"		)
	AADD(aHelpI , "aviso prévio, desde que o reajuste"	)
	AADD(aHelpI , "tenha sido concedido até a data"		)
	AADD(aHelpI , "projetada do aviso prévio, o valor"	)
	AADD(aHelpI , "calculado será proporcional aos"		)
	AADD(aHelpI , "dias de aviso no mês do dissídio"	)
	AADD(aHelpI , " 3=Aviso + Verbas Rescisórias,"		)
	AADD(aHelpI , "Todas as verbas da rescisão"			)
	AADD(aHelpI , "original menos a verba de "			)
	AADD(aHelpI , "saldo de salário. "					)
	
	AADD(aHelpE , "Para os casos em que foi concedido"	)
	AADD(aHelpE , "reajuste por dissídio, e a data do"	)
	AADD(aHelpE , "dissídio for superior a data de"		)
	AADD(aHelpE , "demissão do funcionário, informe"	)
	AADD(aHelpE , "quais verbas deverão ser calculadas"	)
	AADD(aHelpE , "nas rescisões complementares por"	)
	AADD(aHelpE , "dissídio:"							)
	AADD(aHelpE , " 1=Todas, Toda verba da rescisão"	)
	AADD(aHelpE , "original que não tenha sido Gerada,"	)
	AADD(aHelpE , "Informada ou vinda do SIGAPON."		)
	AADD(aHelpE , " 2=Somente Aviso, Todas as verbas da")
	AADD(aHelpE , "rescisão original que sejam de"		)
	AADD(aHelpE , "aviso prévio, desde que o reajuste"	)
	AADD(aHelpE , "tenha sido concedido até a data"		)
	AADD(aHelpE , "projetada do aviso prévio, o valor"	)
	AADD(aHelpE , "calculado será proporcional aos"		)
	AADD(aHelpE , "dias de aviso no mês do dissídio"	)
	AADD(aHelpE , " 3=Aviso + Verbas Rescisórias,"		)
	AADD(aHelpE , "Todas as verbas da rescisão"			)
	AADD(aHelpE , "original menos a verba de "			)
	AADD(aHelpE , "saldo de salário. "					)
	PutSX1Help("P"+cHelp,aHelp,aHelpI,aHelpE,.T.)	 	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fGp925TdOk  ³ Autor ³ Emerson Campos        ³ Data ³ 29/06/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo ao Cadastro de Aviso prévio ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fPosValGp925( oMdlRFY )                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oMdlRFY = Objeto do modelo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRetorno = .T. ou .F.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fGp340TdOk(oModel)
Local lRet   	:= .T. 
Local nOperacao	:= oModel:GetOperation()  

If aEfd[2]
	If cEFDAviso <> "2"
		If Empty(oModel:GetValue( 'GPEA340_RCE', 'RCE_CGC' ))
			If cEFDAviso == "1"
				Alert(STR0040)//"O 'CNPJ' do sindicato é um campo obrigatório - desta forma será impeditivo para gravação conforme configuração do parâmetro MV_EFDAVIS."
				lRet	:= .F.
			Else
				//Help( , , 'HELP', , OemToAnsi(STR0027), 1, 0 )
				Alert(STR0039)//"O 'CNPJ' do sindicato é um campo obrigatório - mas não será impeditivo para gravação conforme configuração do parâmetro MV_EFDAVIS."
				lRet := .T.
			EndIf	
		EndIf
	EndIf
EndIf

If lRet .And. nOperacao == MODEL_OPERATION_DELETE
	If fPosTab( "S061", oModel:GetValue( 'GPEA340_RCE', 'RCE_CODIGO' ), "=", 4 ) > 0
		Help( ,, OemToAnsi(STR0010),, OemToAnsi(STR0042), 1, 0 ) //"Atencao"###"Exclusão do sindicato não permitida pois está em uso na tabela auxiliar S061"
		lRet := .F.	
	EndIf	
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³                     º Data ³ 23/01/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IntegDef( cXml, nType, cTypeMsg, cVersaoMsg )

Local aRet := {}

aRet:= GPEI340( cXml, nType, cTypeMsg, cVersaoMsg )

Return aRet  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fOpDescAfa³ Autor ³ Marcelo Silveira      ³ Data ³ 05/12/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define quais as contribuicoes que poderao ser descontadas  ³±±
±±³          ³ de funcionarios afastados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEA010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fOpDescAfa()

Local cTitulo  := OemToAnsi(STR0048) //"Desconta a contribuição de funcionarios afastados"
Local MvPar    :=""
Local MvParDef :=""
Local lRet     := .T.
Local l1Elem   := .F. 

Local oModel   := FWModelActive()

Private aDesc  := {}

MvPar := "M->RCE_DESAFA"
aDesc := {;
			OemToAnsi(STR0049),;	//"A - Assistencial"
			OemToAnsi(STR0050),; 	//"C - Confederativa",;
			OemToAnsi(STR0051) } 	//"S - Mensalidade Sindical"

MvParDef:= "ACS"

f_Opcoes(@MvPar,cTitulo,aDesc,MvParDef,,,l1Elem,1,3)

If MvPar # "M->RCE_DESAFA"
	oModel:LoadValue( 'GPEA340_RCE', 'RCE_DESAFA', MvPar )
EndIf	
	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fChkUpd   ³ Autor ³ Marcelo Silveira      ³ Data ³ 06/01/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Checa se atualizacoes foram processadas no ambiente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Impedir a execucao da rotina caso falte alguma atualizacao. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Static Function fChkUpd( cMsg )

Local aArea		:= {}
Local aAreaSX3	:= {}

DEFAULT cMsg := ""

If cPaisLoc == "BRA"
	aArea		:= GetArea() 
	aAreaSX3	:= SX3->( GetArea() )

	SX3->( dbSetOrder(2) )
	If SX3->( dbSeek("RCE_DESAFA") ) .And. SX3->X3_TAMANHO # 3	
		cMsg := fRhUpdMsg( 332 )
	EndIf

	RestArea( aAreaSX3 )
	RestArea( aArea ) 
EndIf

If cPaisLoc == "PTG"
	aArea		:= GetArea() 
	aAreaSX3	:= SX3->( GetArea() )

	DbSelectArea("RCE")
	IF !( RCE->( FieldPos( "RCE_PORSIN" ) ) > 0 )  //Verificar se o campo existe, caso não exista não foi executado o update
		cMsg := fRhUpdMsg( 98 )
	Endif 

	RestArea( aAreaSX3 )
	RestArea( aArea ) 	
Endif

Return(cMsg)
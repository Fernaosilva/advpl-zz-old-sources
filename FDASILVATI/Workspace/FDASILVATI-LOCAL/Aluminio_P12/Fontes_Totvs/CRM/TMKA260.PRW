#Include 'Protheus.ch'
#INCLUDE 'TMKA260.CH'
#Include 'FWMVCDEF.CH'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATENCAO:                                                                         ³ 
//³O cadastro de PROSPECT e compartilhado pelos modulos CALL CENTER e FIELD SERVICE ³    
//³qualquer alteracao dever ser feita considerando esse compartilhamento            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ TmkA260  ³ Autor ³ Vendas e CRM          ³ Data ³06/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa de atualizacao de PROSPECTS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpX1: Vetor com campos da enchoice utilizado em ExecAuto  ³±±
±±³          ³ ExpN2: Opcao da execauto selecionada:3-inclui,4-altera,etc.³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/   

Function TMKA260(xRotAuto,nOpc)

Local aCores   := {	{"SUS->US_STATUS == '1'", "BR_MARROM"		,STR0016 	},; // Classificado
   						{"SUS->US_STATUS == '2'", "BR_VERMELHO"	,STR0017 	},; // Desenvolvimento
   						{"SUS->US_STATUS == '3'", "BR_AZUL"		,STR0018	},; // Gerente
						{"SUS->US_STATUS == '4'", "BR_AMARELO"	,STR0019 	},; // Standy by
						{"SUS->US_STATUS == '5'", "BR_PRETO"		,STR0020	},; // Cancelado
						{"SUS->US_STATUS == '6'", "BR_VERDE"		,STR0021  	},; // Cliente 
						{"Empty(SUS->US_STATUS)"   , "BR_BRANCO"	,STR0022   }}  // Maling (sem status)
					

Local lTk260Fil	:= FindFunction("U_TK260FIL") // Ponto de entrada para filtrar o Browse SUS
Local lTk260Mem	:= FindFunction("U_TK260MEM") // Ponto de entrada para incluir campos memos de usuario
					
Local cFiltraSUS	:= " "											// Filtro de retorno do ponto de entrada
Local bFiltraBrw	:= " "											// Bloco de codigo do filtro do ponto de entrada
Local aIndexSUS		:= {}											// Indice do SUS
Local aMemUser		:= {} 
Local oBrowse											// Para cadastros em MVC
Local nX := 0 
Private aMemos   := {}

Static lR7	:= (GetRpoRelease() >= "R7")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transacao a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := {}

aRotina :=	MenuDef()					

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := (STR0006) //"Atualizacao de Prospect"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de variaveis para rotina de inclusao automatica    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lTk260Auto := ( xRotAuto <> NIL )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta novos textos de help ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaHelp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta dicionário de dados  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX3()

Tk260Dic()
	
If !lR7
	If lTk260Mem
		aMemUser := U_TK260MEM() 
		If ValType( aMemUser ) == "A"
			AEval( aMemUser, { |x| AAdd( aMemos, x ) } ) 	
		EndIf 	
	EndIf

	If (nOpc == NIL)
		nOpc := 3
	Else
		nOpc := nOpc
	Endif

	If lTk260Auto            
		aRotAuto := xRotAuto
		MBrowseAuto(nOpc,aRotAuto,"SUS") 
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para filtrar o SUS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTk260Fil
			cFiltraSUS := AllTrim( ExecBlock( "TK260FIL", .F., .F. ) )
			If Valtype(cFiltraSUS) == "C" .AND. !Empty( cFiltraSUS )
				bFiltraBrw 	:= {|| FilBrowse( "SUS", @aIndexSUS, @cFiltraSUS )}
				Eval( bFiltraBrw )
				If ( Eof() )
					HELP(" ",1,"RECNO")
				EndIf
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Endereca a funcao de BROWSE                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SUS")
		MBrowse(,,,,"SUS",,,,,,aCores)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza o uso da funcao FilBrowse e retorna os indices padroes.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty( cFiltraSUS ) .AND. Len( aIndexSUS ) > 0
			EndFilBrw( "SUS", aIndexSUS )
		EndIf
	EndIf
Else
	If lTk260Auto
		aRotina := MenuDef()
		FWMVCRotAuto(ModelDef(),"SUS",nOpc,{{"SUSMASTER",xRotAuto}})
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Browse ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('SUS')
		oBrowse:SetDescription(STR0006) // Atualizacao de Prospect.
	
		For nX := 1 To Len(aCores)
			oBrowse:AddLegend(aCores[nX][1],aCores[nX][2],aCores[nX][3])
		Next nX

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para filtrar o SUS³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTk260Fil
			cFiltraSUS := ExecBlock("TK260FIL",.F.,.F.)
			If Valtype(cFiltraSUS) == "C" .AND. !Empty(cFiltraSUS)
				oBrowse:SetFilterDefault(cFiltraSUS)		
			EndIf
		EndIf
	
		oBrowse:Activate()
	EndIf	
Endif

Return (.T.)
	
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    |MenuDef   ³ Autor ³ Vendas  e CRM         ³ Data ³06/01/12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao de definicao do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGATMK                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Local aRotAdic		:= {}						// Retorno do P.E. TK260ROT para entrada automatica
Local lTk260Rot		:= ExistBlock("TK260ROT")	// P.E. para add rotinas no aRotina
Local aRotina		:= {}	          			// Opcoes do programa
Local aPermissoes	:= {}						// Permissoes de acesso aos itens do menu

If !lR7
	If AmIIn(13,73)   // SIGATMK ou SIGACRM
		If (IsInCallStack("FATA320").OR.IsInCallStack("FATA321")) .AND. FindFunction("FT060Permi")
			aPermissoes := FT060Permi(__cUserId, "ACA_ACPROS")
		Else
			aPermissoes := {.T.,.T.,.T.,.T.}
		EndIf
		
		aRotina:= {		{ STR0001,"AxPesqui"	, 0 , 1 , , .F. }}		//"Pesquisar"
		
		If aPermissoes[4]
			aAdd(aRotina,{ STR0002,"Tk260Visu"	, 0 , 2 , , .T. })		//"Visualizar"
		EndIf
		If aPermissoes[1]
			aAdd(aRotina,{ STR0003,"Tk260Inclui"	, 0 , 3 , , .T. })	//"Incluir"
		EndIf
		If aPermissoes[2]
			aAdd(aRotina,{ STR0004,"Tk260Altera"	, 0 , 4 , , .T. })	//"Alterar"
		EndIf
		If aPermissoes[3]
			aAdd(aRotina,{ STR0005,"Tk260Delet"	, 0 , 5 , , .T. })		//"Excluir"
		EndIf
		aAdd(aRotina,{ STR0008,"FtContato"	, 0	, 4 , , .T. })  		//"Contatos"
		aAdd(aRotina,{ STR0009,"MsDocument"	, 0	, 4 , , .T. })  		//"Conhecimento"
		aAdd(aRotina,{ STR0015,"Tk260Legenda", 0 , 2 , , .T. })		//"Legenda"	 
						
	Else
		aRotina:= {	{ STR0001,"AxPesqui"	, 0 , 1 , , .F. },;  //"Pesquisar"
	    	            { STR0002,"Tk260Visu"	, 0 , 2 , , .T. },;  //"Visualizar"
	        	        { STR0003,"Tk260Inclui"	, 0 , 3 , , .T. },;  //"Incluir"
	            	    { STR0004,"Tk260Altera"	, 0 , 4 , , .T. },;  //"Alterar"
	                	{ STR0005,"Tk260Delet"	, 0 , 5 , , .T. },;  //"Excluir"
	                    { STR0007,"Tka260Vis"	, 0 , 6 , , .T. },;  //"Ag.Visita"
				       	{ STR0008,"FtContato"	, 0	, 4 , , .T. },;  //"Contatos"
						{ STR0009,"MsDocument"	, 0	, 4 , , .T. },;  //"Conhecimento"
						{ STR0015,"Tk260Legenda", 0 , 2 , , .T. } }  //"Legenda" 	
	End	If							
Else
	If AmIIn(13,73)   // SIGATMK ou SIGACRM
		If (IsInCallStack("FATA320").OR.IsInCallStack("FATA321")) .AND. FindFunction("FT060Permi")
			aPermissoes := FT060Permi(__cUserId, "ACA_ACPROS")
		Else
			aPermissoes := {.T.,.T.,.T.,.T.}
		EndIf
		
		ADD OPTION aRotina TITLE STR0001 ACTION 'VIEWDEF.TMKA260' 	OPERATION 1	ACCESS 0 //"Pesquisar"
		If aPermissoes[4]
			ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.TMKA260'	OPERATION 2	ACCESS 0 //"Visualizar"
		EndIf
		If aPermissoes[1]
			ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TMKA260'	OPERATION 3	ACCESS 0 //"Incluir"
		EndIf
		If aPermissoes[2]
			ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TMKA260'	OPERATION 4	ACCESS 0 //"Alterar"
		EndIf
		If aPermissoes[3]
			ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TMKA260'	OPERATION 5	ACCESS 0 //"Excluir"
		EndIf
		ADD OPTION aRotina TITLE STR0007 ACTION 'Tka260Vis'			OPERATION 6  	ACCESS 0 //"Ag.Visita"
		ADD OPTION aRotina TITLE STR0015 ACTION 'Tk260Legenda'	    OPERATION 7  	ACCESS 0 //"Legenda"
		ADD OPTION aRotina TITLE STR0008 ACTION 'FtContato'			OPERATION 4  	ACCESS 0 //"Contato"
		ADD OPTION aRotina TITLE STR0009 ACTION 'MsDocument'	    OPERATION 4  	ACCESS 0 //"Conhecimento" 
	Else
		ADD OPTION aRotina TITLE STR0001 ACTION 'VIEWDEF.TMKA260' 	OPERATION 1	ACCESS 0 //"Pesquisar"
		ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.TMKA260'	OPERATION 2	ACCESS 0 //"Visualizar"
		ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.TMKA260'	OPERATION 3	ACCESS 0 //"Incluir"
		ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.TMKA260'	OPERATION 4	ACCESS 0 //"Alterar"
		ADD OPTION aRotina TITLE STR0005 ACTION 'VIEWDEF.TMKA260'	OPERATION 5	ACCESS 0 //"Excluir"
		ADD OPTION aRotina TITLE STR0007 ACTION 'Tka260Vis'			OPERATION 6  	ACCESS 0 //"Ag.Visita"
		ADD OPTION aRotina TITLE STR0015 ACTION 'Tk260Legenda'	    OPERATION 7  	ACCESS 0 //"Legenda"
		ADD OPTION aRotina TITLE STR0008 ACTION 'FtContato'			OPERATION 4  	ACCESS 0 //"Contato"
		ADD OPTION aRotina TITLE STR0009 ACTION 'MsDocument'	    OPERATION 9  	ACCESS 0 //"Conhecimento"
	EndIf
EndIf

 //Somente para clientes que utilizam a integração com a Gestão de Concessionária - Solicitado pela MIL
If SuperGetMV("MV_VEICULO",,"N") == "S"
	If FindFunction("FGX_SUSSA1")
		aAdd(aRotina,{STR0112,"FGX_SUSSA1", 0 , 4 , , .T. }) 	//"Converte em Cliente"
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTk260Rot
	aRotAdic := ExecBlock("TK260ROT" , .F. , .F. )
	If ValType(aRotAdic) == "A"
		AEval(aRotAdic,{|x| AAdd(aRotina,x)})
	Endif
Endif

Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ModelDef  º Autor ³ Vendas CRM         º Data ³ 06/01/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define o modelo de dados (MVC)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA260                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Static Function ModelDef()
Local oModel
Local bCommit 		:= {|oMdl|Tk260CMM(oMdl)}		// Efetua a  validacao
Local oStruSUS		:= FWFormStruct(1,'SUS',/*bAvalCampo*/,/*lViewUsado*/)

oModel := MPFormModel():New('TMKA260',/*bPreValidacao*/,{|oMdl| Tk260Pos(oMdl)},bCommit,/*bCancel*/)
oModel :AddFields('SUSMASTER',/*cOwner*/,oStruSUS,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
oModel:SetVldActivate({|oMdl|Tk260Pre(oMdl)})

Return(oModel)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewDef   º Autor ³ Vendas e CRM       º Data ³ 06/01/12    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Define a interface para cadastro em MVC.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA260                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ViewDef()

Local oView
Local oModel   	:= FWLoadModel('TMKA260')
Local oStruSUS	:= FWFormStruct(2,'SUS')
Local nOpc 		:= oModel:GetOperation()
Local aButtons	:= {}
Local lTK260BUT	:= FindFunction("U_TK260BUT")	// Ponto de entrada para criacao de botoes
Local aRetPE		:= {}							// Array contendo os botoes criados no P.E.
Local nX			:= 0							// Auxiliar de loop

oView := FWFormView():New()
oView :SetModel(oModel)
oView :AddField('VIEW_SUS', oStruSUS,'SUSMASTER')
oView :CreateHorizontalBox('TELA',100)
oView :SetOwnerView('VIEW_SUS','TELA')

If nOpc == MODEL_OPERATION_INSERT 
	aButtons := {{"GEOROTA",{|| fGeoWizard("SUS",M->US_COD+M->US_LOJA,{"M->US_END","M->US_MUN","M->US_EST","M->US_CEP","M->US_BAIRRO"},{|lContinua| CodGeoRev(aCoor,NIL,@lContinua)[6] <> M->US_CEP })},STR0023, STR0024 }}	//Adiciona Botao		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para criacao de botoes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lTK260BUT 
		aRetPe	:= U_Tk260But()
		If ValType(aRetPE) == "A"
			For nX := 1 to Len(aRetPE)
				//AAdd(aButtons,aClone(aRetPE[nX]))
				oView:AddUserButton( aRetPE[nX][4], aRetPE[nX][1] , aRetPE[nX][2] )
			Next nX
		EndIf
	EndIf

	For nX := 1 to Len(aButtons)
		oView:AddUserButton( aButtons[nX][3], aButtons[nX][1], aButtons[nX][2] )	
	Next nX
Else
	If nOpc == MODEL_OPERATION_UPDATE
		aAdd( aButtons, {"GEOROTA", {|| fGeoWizard("SUS",M->US_COD+M->US_LOJA,{"M->US_END","M->US_MUN","M->US_EST","M->US_CEP","M->US_BAIRRO"},{||CodGeoRev(aCoor)[6] <> M->US_CEP})},STR0023, STR0024 } )
	
		// Botão para acessar Script de Campanha
		aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->US_COD, M->US_LOJA) }, STR0025, STR0026 } ) //"Scripts de Campanha", "Scripts"
		
		// Botao para associar contatos
		aAdd(aButtons,{"CLIENTE",{|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0008, STR0008 } ) //"Contatos"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para criacao de botoes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTK260BUT 
			aRetPe	:= U_Tk260But()
			If ValType(aRetPE) == "A"
				For nX := 1 to Len(aRetPE)
					oView:AddUserButton( aRetPE[nX][4], aRetPE[nX][1] , aRetPE[nX][2] )
				Next nX
			EndIf
		EndIf
	EndIf
EndIf
If Type("MODEL_OPERATION_INSERT") == "U" .AND. Type("MODEL_OPERATION_UPDATE") == "U"
	If lTK260BUT 
		aRetPe	:= U_Tk260But()
		If ValType(aRetPE) == "A"
			For nX := 1 to Len(aRetPE)
				oView:AddUserButton( aRetPE[nX][4], aRetPE[nX][1] , aRetPE[nX][2] )
			Next nX
		EndIf
	EndIf
EndIf

Return(oView)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tka260Vis ³ Autor ³ Vendas Clientes       ³ Data ³16.11.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programacao das Visitas dos Representantes Comerciais aos   ³±±
±±³          ³prospects.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1: logico                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Conrado Q.³07/03/07³912   ³BOPS 119542 - Retirado o ajuste de diciona- ³±±
±±³          ³        ³      ³rio.                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tka260Vis()
If ( Pergunte("TMK260",.T.) )
	FtVisProsp(MV_PAR02,MV_PAR01)
Endif

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TK260Inclu³ Autor ³ Vendas Clientes       ³ Data ³ 04/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Programa de Inclusao de Prospects                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Alias da tabela utilizada                           ³±±
±±³          ³ ExpN2: Recno do registro                                   ³±±
±±³          ³ ExpN3: Opcao da operacao selecionada:3-inclui,4-altera,etc.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Hanna C.  ³15/01/07³811   ³BOPS 117107 - Inclusao da chamada da funcao ³±±
±±³          ³        ³      ³Tk260TudOk, no momento de confirmar a tela  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk260Inclui(cAlias,nReg,nOpc)

Local aArea		:= GetArea()					// Armazena posicionamento atual
Local aAreaSA3	:= SA3->(GetArea())			// Armazena posicionamento atual do SA3
Local lTmk260		:= ExistBlock("TMK260")		// P.E. Depois da gravacao do Prospect
Local nOpcA		:= 0 							// Retorno da gravacao (OK ou CANCELA)
Local aButtons	:= {{"GEOROTA",{|| fGeoWizard("SUS",M->US_COD+M->US_LOJA,{"M->US_END","M->US_MUN","M->US_EST","M->US_CEP","M->US_BAIRRO"},{|lContinua| CodGeoRev(aCoor,NIL,@lContinua)[6] <> M->US_CEP })},STR0023, STR0024 }}	//Adiciona Botao
Local lTK260BUT	:= FindFunction("U_TK260BUT")	// Ponto de entrada para criacao de botoes
Local aRetPE	:= {}							// Array contendo os botoes criados no P.E.
Local nX		:= 0							// Auxiliar de loop
Local lAtuADL	:= .F.							// Indica se a tabela ADL deve ser atualizada
Local lNewWArea	:= ADL->(FieldPos("ADL_CGC")) > 0// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. SUS->(FieldPos("US_VEND")) > 0

If ( Type("lTk260Auto") == "U" )
	lTk260Auto := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK260BUT 
	aRetPe	:= U_Tk260But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

If ( Type("lTk260Auto") == "U" .OR. !lTk260Auto )
	nOpcA  := AxInclui(cAlias, nReg, nOpc,/*aAcho*/,/*cFunc*/,/*aCpos*/,"Tk260TudOk(nOpc)",/*lF3*/,/*cTransact*/,aButtons,/*aParam*/,/*aRotAuto*/,/*lVirtual*/) 
Else
	nOpcA  := AxInclui(cAlias, nReg, nOpc,/*aAcho*/,/*cFunc*/,/*aCpos*/,"Tk260TudOk(nOpc)",/*lF3*/,/*cTransact*/,aButtons,/*aParam*/,aRotAuto,/*lVirtual*/) 		
EndIf

If (nOpcA == 1)
	DbSelectArea(cAlias)
	If lTmk260
		ExecBlock("TMK260",.F.,.F.,{} )
	Endif
Endif


If nOpcA == 1 .AND. lAtuADL .AND. !Empty(SUS->US_VEND)
	If lNewWArea
		If FindFunction("Ft520Inc")
			Ft520Inc(SUS->US_VEND,"SUS",SUS->US_COD,SUS->US_LOJA)
		EndIf
	Else
		Ft520AltEn(	3				, SUS->US_VEND	,"SUS"	, SUS->US_COD	,;
					SUS->US_LOJA	)
	EndIf
EndIf

RestArea(aAreaSA3)
//Se for incluido um prospect pelo atendimento nao restauro a area    
If (!((AllTrim(FunName()) == "TMKA503A") .Or. ;
       (AllTrim(FunName()) ==  "TMKA271")) .And. ;
       (nOpcA == 1))  
	RestArea(aArea)
EndIf


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TKA260DEL ³ Autor ³ Vendas Clientes       ³ Data ³27/12/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao da exclusao do Prospect                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := Tka260Del()                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Validacao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CALL CENTER / FIELD SERVICE                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tka260Del()

Local aArea      := GetArea()				// Salva a area atual
Local lRet       := .T.						// Retorno da funcao
Local nCont 	 := 0						// Contador para seek nas filiais do SIGAMAT.EMP
Local nRecnoSM0  := SM0->(RecNo())			// Posicao do SM0
Local aSM0CodFil := {}						// Array com as filiais do SM0 
Local cAliasSCJ  := ""

// Preenche um array com as filiais
DbSelectArea("SM0")
DbGoTop()
While ! Eof()
	If SM0->M0_CODIGO == cEmpAnt
		Aadd(aSM0CodFil, FWGETCODFILIAL)
	Endif
	DbSkip()
End
DbGoTo(nRecnoSM0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Orcamento no Televendas SUA               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SUA")
DbSetOrder(6)//UA_CLIENTE+UA_LOJA+DTOS(UA_EMISSAO)

If FWModeAccess("SUA",3) == "E" .AND. FWModeAccess("SA1",3) == "C"
	aFiliais := aClone(aSM0CodFil)
Else
	aFiliais := {xFilial()}
Endif

For nCont := 1 TO Len(aFiliais)		
   	If DbSeek(aFiliais[nCont]+SUS->US_COD+SUS->US_LOJA) .AND. SUA->UA_PROSPEC 
		// Essa informacao nao podera ser apagada do sistema porque esta relacionada diretamente com as tabelas de atendimento
   	    Help("  ",1,"TMKNDELREL") 
		lRet := .F.
		Exit
	Endif
Next nCont			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Atendimento no Telemarketing SUC          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SUC")
DbSetOrder(2)//UC_ENTIDAD+UC_CHAVE
	
If FWModeAccess("SUC",3) == "E" .AND. FWModeAccess("SUS",3) == "C"
	aFiliais := aClone(aSM0CodFil)
Else
	aFiliais := {xFilial()}
Endif

For nCont := 1 TO Len(aFiliais)		
   	If DbSeek(aFiliais[nCont]+'SUS'+SUS->US_COD+SUS->US_LOJA)
		// Essa informacao nao podera ser apagada do sistema porque esta relacionada diretamente com as tabelas de atendimento
   	    Help("  ",1,"TMKNDELREL") 
		lRet := .F.
		Exit
	Endif
Next nCont			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se este prospect esta associado a uma oportunidade  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select( "AD1" ) == 0
	ChkFile("AD1")
EndIf

AD1->( DbSetOrder( 4 ) ) 	
If AD1->( DbSeek( xFilial( "AD1" ) + SUS->US_COD + SUS->US_LOJA ) ) 
	Help( " ", 1, "TM260OPOR" ) // Existe oportunid. com prospect -> cadastrar 
	lRet := .F. 
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe vinculo do prospect no cadastro de Apontamento de Visitas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	#IFDEF TOP
		lRet := TK260ApVis()
	#ENDIF
Endif 

#IFDEF TOP
 	If AliasInDic("SCJ")
		cAliasSCJ := GetNextAlias()
		cQuery    := ""
		cQuery += " SELECT COUNT(*) QTDPRO FROM " + RetSqlName("SCJ")
		cQuery += " WHERE "
		cQuery += " CJ_FILIAL  = '" + xFilial("SCJ") + "' AND "
		cQuery += " CJ_PROSPE = '" + SUS->US_COD     + "' AND "
		cQuery += " CJ_LOJPRO = '" + SUS->US_LOJA     + "' AND "
		cQuery += " D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSCJ,.F.,.T. )
		
		If (cAliasSCJ)->QTDPRO > 0
			Help(" ",1,"NODELETA",,STR0034,2,0 )
			lRet := .F.
		Endif
		
		(cAliasSCJ)->(dbCloseArea())
	EndIf
#ENDIF

DbSelectArea("SUS")
If lRet 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os contatos                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FtContato( Alias(), RecNo(), 2, , 3 ) 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a amarracao com os conhecimentos                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MsDocument( Alias(), RecNo(), 2, , 3 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclusao da Geocodificacao da entidade       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GeoSavCoor(xFilial("SUS"),"SUS",SUS->US_COD+SUS->US_LOJA,/*cLatitude*/,/*cLongitude*/,.F.,.T.)
Endif 		

RestArea(aArea)
Return(lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk260Altera³ Autor ³ Vendas Clientes      ³ Data ³ 16/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa de Alteracao de Prospects	                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN1 = Opcao do MENU                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CALL CENTER                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: Alias da tabela utilizada                           ³±±
±±³          ³ ExpN2: Recno do registro                                   ³±±
±±³          ³ ExpN3: Opcao da operacao selecionada:3-inclui,4-altera,etc.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Hanna C.  ³15/01/07³811   ³BOPS 117107 - Inclusao da chamada da funcao ³±±
±±³          ³        ³      ³Tk260TudOk, no momento de confirmar a tela  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Tk260Altera(cAlias,nReg,nOpc)

Local aArea		:= GetArea()					// Armazena posicionamento atual
Local aAreaSA3	:= SA3->(GetArea())			// Armazena posicionamento atual do SA3
Local nOpca   	:= 0
Local lRet 	 	:= .T. 							// Retorno do P.E. TMK260A
Local lTMK260A	:= FindFunction("U_TMK260A") 		// P.E. antes da alteracao do cadastro
Local lTMK260D	:= FindFunction("U_TMK260D") 		// P.E. depois da alteracao do cadastro
Local aButtons  := {}							// Vetor com botoes do usuario
Local lTK260BUT	:= FindFunction("U_TK260BUT")	// Ponto de entrada para criacao de botoes
Local aRetPE	:= {}							// Array contendo os botoes criados no P.E.
Local nX		:= 0							// Auxiliar de loop
Local lAtuADL	:= .F.							// Indica se a tabela ADL deve ser atualizada
Local cVendAnt	:= SUS->US_VEND					// Vendedor do prospect
Local cCGCAnt	:= SUS->US_CGC					// CGC do prospect
Local cNomeAnt	:= SUS->US_NOME					// Nome do prospect
Local lNewWArea	:= ADL->(FieldPos("ADL_CGC")) > 0// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. SUS->(FieldPos("US_VEND")) > 0

aAdd( aButtons, {"GEOROTA", {|| fGeoWizard("SUS",M->US_COD+M->US_LOJA,{"M->US_END","M->US_MUN","M->US_EST","M->US_CEP","M->US_BAIRRO"},{||CodGeoRev(aCoor)[6] <> M->US_CEP})},STR0023, STR0024 } )

// Botao para acessar Script de Campanha
aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->US_COD, M->US_LOJA) }, STR0025, STR0026 } ) //"Scripts de Campanha", "Scripts"

// Botao para associar contatos
aAdd(aButtons,{"CLIENTE",{|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0008, STR0008 } ) //"Contatos"

//Botão para visualizar imagem integrada com o uMov.me
If FindFunction("Tk710VerImg") .AND. FieldPos("US_IMGUMOV") > 0
	aAdd(aButtons,{"IMG.uMov.me",{|| SaveInter(),Tk710VerImg(M->US_IMGUMOV),RestInter()}, STR0032, STR0032 } ) //"IMG.uMov.me"
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK260BUT 
	aRetPe	:= U_Tk260But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

If lTMK260A
	lRet := U_TMK260A()

	// Se o retorno for .F. nao prossegue com o cancelamento
	If (ValType(lRet) <> "L")
		Return(.F.)
	ElseIf !lRet
		Return(.F.)
	Endif 
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia para processamento dos Gets          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Type("lTk260Auto") == "U" .OR. !lTk260Auto )
	
	nOpcA := AxAltera( cAlias, nReg, nOpc,/*aAcho*/,/*aCpos*/,/*nColMens*/,/*cMensagem*/,"Tk260TudOk(nOpc)",/*cTransact*/,/*cFunc*/,aButtons)
	
	If lTMK260D
		U_TMK260D(nOpca,nReg)
	Endif

Else
	nOpcA := AxAltera(cAlias,nReg,nOpc,/*aAcho*/,/*aCpos*/,/*nColMens*/,/*cMensagem*/,/*TudOk()*/,/*cTransact*/,/*cFunc*/,aButtons,/*aParam*/,aRotAuto,/*lVirtual*/)
Endif

If nOpcA == 1 .AND. lAtuADL
	If lNewWArea
		If FindFunction("FT520Inc")
			If Empty(cVendAnt) .AND. !Empty(SUS->US_VEND)
				Ft520Inc(SUS->US_VEND,"SUS",SUS->US_COD,SUS->US_LOJA)
			ElseIf !Empty(cVendAnt) .AND. SUS->US_VEND <> cVendAnt
				Ft520Alt(cVendAnt,SUS->US_VEND,"SUS",SUS->US_COD,SUS->US_LOJA)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a tabela de referencia ADL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			#IFDEF TOP
				If ((cCGCAnt <> SUS->US_CGC) .OR. (cNomeAnt <> SUS->US_NOME)) .AND. FindFunction("Ft520AtuEn")
					Ft520AtuEn("SUS",SUS->US_COD,SUS->US_LOJA,SUS->US_NOME,SUS->US_CGC)
				EndIf
			#ENDIF
		EndIf
	Else
		Ft520AltEn(	4				, SUS->US_VEND	,"SUS"	, SUS->US_COD	,;
					SUS->US_LOJA	)
	EndIf
EndIf

RestArea(aAreaSA3)
RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk260Delet³ Autor ³ Vendas Clientes       ³ Data ³26/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina de exclusao do prospect                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := Tka260Delet()                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Alias utilizado                                   ³±±
±±³          ³ nReg   - Numero do registro (recno) a ser excluido         ³±±
±±³          ³ nOpc   - Opcao do menu selecionada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 -> Indica se o usuario confirmou a exclusao          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CALL CENTER / FIELD SERVICE                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260Delet(cAlias,nReg,nOpc)

Local aArea		:= GetArea()		// Armazena posicionamento atual
Local aAreaACH	:= ACH->(GetArea())// Armazena posicionamento atual do ACH
Local aAreaSA3	:= SA3->(GetArea())// Armazena posicionamento atual do SA3
Local cFunc		:= "Tk260AtACH"		//Rotina para atualizar o cadastro de suspect
Local nOpcA		:= 0 
Local lAtuADL	:= .F.				// Indica se a tabela ADL deve ser atualizada
Local cCodSusp	:= ""				// Codigo do suspect que gerou este prospect
Local cLojSusp	:= ""				// Loja do suspect que gerou este prospect
Local cVenSusp	:= ""				// Vendedor associado ao suspect
Local cVend		:= ""				// Vendedor associado ao prospect
Local cCodigo	:= ""				// Codigo do prospect
Local cLoja		:= ""				// Loja do prospect
Local lNewWArea	:= ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea

SX2->(DbSetOrder(1))

lAtuADL := SX2->(DbSeek("ADL")) .AND. SUS->(FieldPos("US_VEND")) > 0

If ( Type("lTk260Auto") == "U" )
	lTk260Auto := .F.
Endif

If Tka260Del()
	    //pos validacao
	cVend	:= SUS->US_VEND
	cCodigo	:= SUS->US_COD
	cLoja	:= SUS->US_LOJA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se foi originado a partir de um suspect, para refazer³
	//³a amarracao com a ADL                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ACH")
	DbSetOrder(4) //ACH_FILIAL+ACH_CODPRO+ACH_LOJPRO
	
	If DbSeek(xFilial("ACH")+cCodigo+cLoja)

		cCodSusp:= ACH->ACH_CODIGO
		cLojSusp:= ACH->ACH_LOJA

		If ACH->(FieldPos("ACH_VEND")) > 0
			cVenSusp := ACH->ACH_VEND
		Else
			cVenSusp := cVend
		EndIf

	EndIf
	
	DbSelectArea("SUS")
	RegToMemory("SUS")

	nOpcA	:= AxDeleta(cAlias,nReg,nOpc,cFunc) 

EndIf 

If nOpcA == 2 .AND. lAtuADL .AND. !Empty(cVend) 
	If lNewWArea
		If FindFunction("Ft520Inc")
	    	//Remove amarracao com prospect
			Ft520Del(cVend,"SUS",cCodigo,cLoja) 
	
			If !Empty(cCodSusp)
				//Inclui amarracao com suspect
				Ft520Inc(cVenSusp,"ACH",cCodSusp,cLojSusp) 
			EndIf
		EndIf
	Else

		Ft520AltEn(	5		, cVend	,"SUS"	, cCodigo	,;
					cLoja	)
	
		If !Empty(cCodSusp)
			Ft520AltEn( 3		, cVenSusp	,"ACH"	, cCodSusp	,;
						cLojSusp)		
		EndIf	

	EndIf

EndIf

RestArea(aAreaACH)
RestArea(aAreaSA3)
RestArea(aArea)

Return nOpcA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk260AtACH³ Autor ³ Vendas Clientes       ³ Data ³26/11/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Atualiza o cadastro de suspect vinculado ao prospect,exclu-³±±
±±³          ³indo as amarracoes entre estes cadastros.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tk260AtACH()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CALL CENTER / FIELD SERVICE                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260AtACH()
Local lRet		:= .T.
Local aArea		:= GetArea()

DbSelectArea("ACH")
DbSetOrder(4) //ACH_FILIAL+ACH_CODPRO+ACH_LOJPRO

If DbSeek(xFilial("ACH")+SUS->(US_COD+US_LOJA))
	RecLock("ACH",.F.)
	Replace ACH->ACH_CODPRO With ""
	Replace ACH->ACH_LOJPRO With ""
	Replace ACH->ACH_STATUS With "0"
	Replace ACH->ACH_DTCONV With CtoD("")
	MsUnLock()
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK260Legenda ºAutor  ³Vendas Clientes  º Data ³  04/11/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legendas do browse de cadastro de Prospect                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CALL CENTER                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tk260Legenda()
                     // Legenda
BrwLegenda(cCadastro,STR0015  ,{ 	{"BR_BRANCO"   ,STR0022} ,; // Mailing 
									{"BR_MARROM"   ,STR0016} ,; // Classificado
   							    	{"BR_VERMELHO" ,STR0017} ,; // Desenvolvimento
   									{"BR_AZUL"     ,STR0018} ,; // Gerente
									{"BR_AMARELO"  ,STR0019} ,; // Standy by
									{"BR_PRETO"    ,STR0020} ,; // Cancelado
									{"BR_VERDE"    ,STR0021}})  // Cliente

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK260Visua   ºAutor  ³Vendas Clientes  º Data ³01/04/2004   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de visualizacao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpC1: Alias da tabela utilizada                           º±±
±±º          ³ ExpN2: Recno do registro                                   º±±
±±º          ³ ExpN3: Opcao da operacao selecionada:3-inclui,4-altera,etc.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³CALL CENTER                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260Visu(cAlias,nReg,nOpc)

Local aArea		:= GetArea()					// Armazena posicionamento atual
Local aAreaSA3	:= SA3->(GetArea())			// Armazena posicionamento atual do SA3
Local aButtons  := {}
Local lTK260BUT	:= FindFunction("U_TK260BUT")	// Ponto de entrada para criacao de botoes
Local aRetPE	:= {}							// Array contendo os botoes criados no P.E.
Local nX		:= 0							// Auxiliar de loop
Local xRet		:= Nil							// Retorno

aAdd( aButtons, { "GEOROTA", {|| fGeoWizard("SUS",M->US_COD+M->US_LOJA,{"M->US_END","M->US_MUN","M->US_EST","M->US_CEP","M->US_BAIRRO"},{||CodGeoRev(aCoor)[6] <> M->US_CEP})},STR0023, STR0024 } )

// Botao para acessar Script de Campanha
aAdd( aButtons, { "PRODUTO", {|| TkLstScr( nOpc, cAlias, M->US_COD, M->US_LOJA) }, "Scripts de Campanha", "Scripts" } )

// Botao para associar contatos
aAdd(aButtons,{"CLIENTE",{|| SaveInter(),FtContato( cAlias, nReg, nOpc ),RestInter()}, STR0008, STR0008 } ) //"Contatos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para criacao de botoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lTK260BUT 
	aRetPe	:= U_Tk260But()
	If ValType(aRetPE) == "A"
		For nX := 1 to Len(aRetPE)
			AAdd(aButtons,aClone(aRetPE[nX]))
		Next nX
	EndIf
EndIf

xRet := AxVisual(cAlias,nReg,nOpc,/*aAcho*/,/*nColMens*/,/*cMensagem*/,/*cFunc*/,aButtons)

RestArea(aAreaSA3)
RestArea(aArea)

Return(xRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Tk260Dic  ³ Autor ³ Vendas Clientes       ³ Data ³01/02/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta o dicionario pontualmente.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Call Center e Faturamento                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Norbert W ³28.05.07³ 9.12 ³ Bops 125982 - Corrigido o gatilho para a   ³±±
±±³          ³        ³      ³ selecao do cliente do prospect.            ³±±
±±³Conrado Q ³27.08.07³ 9.12 ³ Bops 131114 - Corrigido o gatilho para a   ³±±
±±³          ³        ³      ³ exibicao do nome do prospect que virou     ³±±
±±³          ³        ³      ³ cliente.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tk260Dic()

Local aArea			:= GetArea()
Local cReservRef	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajuste do incializador padrao da tela do campo de descricao do cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("US_DESCCLI")
	If Alltrim(X3_RELACAO) <> 'Tk260DscCl()'
		RecLock("SX3",.F.)
		Replace SX3->X3_RELACAO With 'Tk260DscCl()'
		MsUnlock()	
    Endif
Endif

DbSeek("US_NOME")
cReservRef	:= SX3->X3_RESERV

If DbSeek("US_EST") .AND. !X3Obrigat(SX3->X3_CAMPO)
	RecLock("SX3",.F.)
	Replace SX3->X3_RESERV	With cReservRef
	MsUnLock()
EndIf

If DbSeek("US_END") .AND. !X3Obrigat(SX3->X3_CAMPO)
	RecLock("SX3",.F.)
	Replace SX3->X3_RESERV	With cReservRef
	MsUnLock()
EndIf

If DbSeek("US_MUN") .AND. !X3Obrigat(SX3->X3_CAMPO)
	RecLock("SX3",.F.)
	Replace SX3->X3_RESERV	With cReservRef
	MsUnLock()
EndIf

If DbSeek( "UH_MIDIA" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

If DbSeek( "UH_DESC" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

If DbSeek( "UH_VALIDO" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

If DbSeek( "UH_DISPLAY" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

If DbSeek( "UH_TIPO" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

If DbSeek( "UH_DTIPO" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf	

If DbSeek( "UH_BOUND" )
	RecLock("SX3",.F.)
	SX3->X3_USADO := Chr(132) + Chr(130) + Chr(132) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) + ;
        Chr(231) + Chr(231) + Chr(231) + Chr(231) + Chr(231) 
	SX3->(MsUnLock())
EndIf

DbSelectArea("SX7")
DbSetOrder(1)
If DbSeek("US_CODCLI 001")
	If(AllTrim(Upper(SX7->X7_REGRA)) == "!EMPTY(SUS->US_CODCLI) .AND. !EMPTY(SUS->US_LOJACLI)")
		RecLock("SX7",.F.)
		Replace SX7->X7_REGRA	With "SA1->A1_NOME"
		Replace SX7->X7_CONDIC	With ""
		Replace SX7->X7_TIPO  	With "P"
		Replace SX7->X7_SEEK  	With "S"		
		Replace SX7->X7_CHAVE	With "xFilial('SA1')+M->US_CODCLI+M->US_LOJACLI"
		MsUnLock()
	EndIf
EndIf

RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260TudOkºAutor  ³Vendas Clientes     º Data ³  12/01/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se pode gravar o prospect no momento de clicar no    º±±
±±º          ³botao OK                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ ExpN1: Opcao da operacao selecionada:3-inclui,4-altera,etc.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260TudOk(nOpc)

Local aArea		:= GetArea()				// Armazena o posicionamento atual
Local lRet		:= .T.						// Retorno da funcao, .T. efetua a gravacao e .F. nao grava
Local lTmk260OK	:= ExistBlock("TMK260OK")	// P.E. no momento de clicar no botao OK

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se existe PE para verificar se grava ou nao o registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lTmk260OK
	lRet := ExecBlock("TMK260OK",.F.,.F.,{nOpc})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se o retorno eh logico³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( ValType( lRet ) <> "L" )
		lRet := .F.
	Endif 
Endif    

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260CGC  ºAutor  ³Vendas Clientes     º Data ³  12/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do CPF/CNPJ do Prospect                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Call Center                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260CGC(cCgc)

Local aArea		:= GetArea()
Local lRet		:= .T.
Local cValCnpj	:= SuperGetMv("MV_VALCNPJ",,"1")	//Validacao do CNPJ: 1 - Notifica e permite a inclusao  2 - nao inclui CNPJs duplicados.  

Default cCgc	:= M->US_CGC

If !Empty(cCgc)
	lRet := CGC(cCgc) 
		
	//Verifico se o CNPJ está sendo utilizado em outra entidade
	If lRet .AND. !(Existchav("SUS",cCgc,4,"US_CGC") .AND. FreeForUse("SUS",cCgc) .AND. TmkVeEnt(cCgc,"SUS"))
		If cValCnpj == "1"			
			If ( Type("lTk260Auto") == "U" .OR. !lTk260Auto )
				Aviso(STR0028,STR0070,{STR0071},2)//"Atenção"##"O Cnpj Informado já está sendo utilizado"##"OK"
			EndIf
			lRet := .T.
		Else 
			lRet := .F.
		EndIf
	EndIf
	
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMKA260RotºAutor  ³Vendas CRM          º Data ³  03/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o array aRotina do TMKA260                          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA030                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMKA260Rot()
Return MenuDef()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260DscCli ºAutor  ³ Mauricio Canalle º Data ³  27/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Incializador do campo virtual SUS_DESCCLI                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tk260DscCl()                                  
Local lRet := '' 

// Se for inclusao deve ser iniciado com branco           
// Se nao for inclusao deve verificar se os campos SUS->US_CODCLI+SUS->US_LOJACLI estao preenchidos, para buscar 
// no SA1 a descricao. Se nao estiverem devolve branco           
If !Inclui
   lRet := IF(!Empty(SUS->US_CODCLI+SUS->US_LOJACLI),Posicione("SA1",1,xFilial("SA1")+SUS->US_CODCLI+SUS->US_LOJACLI,"A1_NOME"),"")
Endif

Return lRet   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260CMM  ºAutor  ³ Vendas e CRM       º Data ³  01/02/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a validacao durante a gravacao.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Tk260CMM( oModel )

Local lTmk260		:= FindFunction("U_TMK260")											// P.E. Depois da gravacao do Prospect
Local lAtuADL 	:= (AliasInDic("ADL") .AND. SUS->(FieldPos("US_VEND")) > 0)														// Indica se a tabela ADL deve ser atualizada
Local lNewWArea	:= ADL->(FieldPos("ADL_CGC")) > 0	// Indica se utiliza a nova workarea
Local aArea		:= GetArea()							// Armazena posicionamento atual
Local aAreaSA3	:= SA3->(GetArea())					// Armazena posicionamento atual do 
Local nOpc			:= oModel:GetOperation()
Local aAreaACH	:= ACH->(GetArea())					// Armazena posicionamento atual do ACH
Local lRet			:= .T.	
Local cVendAnt	:= SUS->US_VEND					// Vendedor do prospect
Local cCGCAnt		:= SUS->US_CGC					// CGC do prospect
Local cNomeAnt	:= SUS->US_NOME					// Nome do prospect
Local cCodSusp	:= ""				// Codigo do suspect que gerou este prospect
Local cLojSusp	:= ""				// Loja do suspect que gerou este prospect
Local cVenSusp	:= ""				// Vendedor associado ao suspect
Local cVend		:= ""				// Vendedor associado ao prospect
Local cCodigo		:= ""				// Codigo do prospect
Local cLoja		:= ""				// Loja do prospect


FWFormCommit( oModel )

If nOpc == MODEL_OPERATION_INSERT
	If lAtuADL .AND. !Empty(SUS->US_VEND)
		If lNewWArea
			If FindFunction("Ft520Inc")
				Ft520Inc(SUS->US_VEND,"SUS",SUS->US_COD,SUS->US_LOJA)
			EndIf
		Else
			Ft520AltEn(	3				, SUS->US_VEND	,"SUS"	, SUS->US_COD	,;
						SUS->US_LOJA	)
		EndIf
	EndIf
	
	SX2->(DbSetOrder(1))
	
	If lTmk260
		U_TMK260()
	Endif
	RestArea(aAreaSA3)
	RestArea(aArea)
ElseIf nOpc == MODEL_OPERATION_DELETE

	cVend		:= SUS->US_VEND
	cCodigo	:= SUS->US_COD
	cLoja		:= SUS->US_LOJA

	//Verifica se foi originado a partir de um suspect, para refazer
	//a amarracao com a ADL
	DbSelectArea("ACH")
	DbSetOrder(4) //ACH_FILIAL+ACH_CODPRO+ACH_LOJPRO
	
	If DbSeek(xFilial("ACH")+cCodigo+cLoja)

		cCodSusp:= ACH->ACH_CODIGO
		cLojSusp:= ACH->ACH_LOJA

		If ACH->(FieldPos("ACH_VEND")) > 0
			cVenSusp := ACH->ACH_VEND
		Else
			cVenSusp := cVend
		EndIf

	EndIf	
	
	lRet := Tk260AtACH() 
	If lAtuADL .AND. !Empty(cVend) 
		If lNewWArea
			If FindFunction("Ft520Inc")
		    	//Remove amarracao com prospect
				Ft520Del(cVend,"SUS",cCodigo,cLoja) 
		
				If !Empty(cCodSusp)
					//Inclui amarracao com suspect
					Ft520Inc(cVenSusp,"ACH",cCodSusp,cLojSusp) 
				EndIf
			EndIf
		Else
			Ft520AltEn(	5		, cVend	,"SUS"	, cCodigo	,;
						cLoja	)
			If !Empty(cCodSusp)
				Ft520AltEn( 3		, cVenSusp	,"ACH"	, cCodSusp	,;
							cLojSusp)	
			EndIf	
		EndIf	
	EndIf	
	RestArea(aAreaACH)
	RestArea(aAreaSA3)
	RestArea(aArea)
Else
	If nOpc == MODEL_OPERATION_UPDATE
		If lAtuADL
			If lNewWArea
				If FindFunction("FT520Inc")
					If Empty(cVendAnt) .AND. !Empty(SUS->US_VEND)
						Ft520Inc(SUS->US_VEND,"SUS",SUS->US_COD,SUS->US_LOJA)
					ElseIf !Empty(cVendAnt) .AND. FwFldGet("US_VEND") <> cVendAnt
						Ft520Alt(cVendAnt,FwFldGet("US_VEND"),"SUS",SUS->US_COD,SUS->US_LOJA)
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza a tabela de referencia ADL³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					#IFDEF TOP
						If ((cCGCAnt <> FwFldGet("US_CGC")) .OR. (cNomeAnt <> FwFldGet("US_NOME"))) .AND. FindFunction("Ft520AtuEn")
							Ft520AtuEn("SUS",SUS->US_COD,SUS->US_LOJA,SUS->US_NOME,SUS->US_CGC)
						EndIf
					#ENDIF
				EndIf
			Else
				Ft520AltEn(	4				, SUS->US_VEND	,"SUS"	, SUS->US_COD	,;
							SUS->US_LOJA	)
			EndIf
		EndIf
	EndIf	
	RestArea(aAreaSA3)
	RestArea(aArea)	
Endif


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260Pre  ºAutor  ³ Vendas e CRM       º Data ³  01/02/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua a validacao antes da gravacao.                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CALL CENTER                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Tk260Pre(oModel)

Local nOpc	  := oModel:GetOperation()
Local lRet 	  := .T.
Local cBoxSUS := '#If(FindFunction("TkxRetOri"),TkxRetOri(),"")'
Local aArea	  := GetArea()

If nOpc == MODEL_OPERATION_DELETE
	lRet:= Tka260Del()
EndIf 

//Atualiza X3_CBOX do campo US_ORIGEM
dbSelectArea("SX3")
dbSetOrder(2)
If dbSeek("US_ORIGEM") .And. (SX3->X3_CBOX!=cBoxSUS) 
	RecLock("SX3",.F.)
	SX3->X3_CBOX := cBoxSUS
	SX3->(MsUnLock())
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TK260ApVis ³ Autor ³ Marco Aurelio - Mano    ³ Data ³26/12/11  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Verifica se existe vinculo do prospect no cadastro de          ³±±
±±³          ³apontamento de visitas.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TK260ApVis()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMKA260                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/             
Static Function TK260ApVis()
Local cAliasTRB := GetNextAlias()	// Nome do arquivo temporario
Local cQuery    := ""				// Auxiliar para execucao de query
Local aArea     := GetArea()		// Salva area atual para posterior restauracao
Local lRet      := .T.				// Conteudo de retorno

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Query para pesquisar o prospect na tabela de Apontamento de Visitas(AD5) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT * "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela base do filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "FROM "  
cQuery += RetSqlName("AD5")+" AD5 "	 // Apontamento do Contato/Visita 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Condicoes de filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "WHERE "
cQuery += "AD5_FILIAL = '"+ xFilial("AD5")+"' AND "
cQuery += "AD5_PROSPE = '"+ SUS->US_COD   +"' AND "
cQuery += "AD5_LOJPRO = '"+ SUS->US_LOJA  +"' AND "
cQuery += "AD5.D_E_L_E_T_  <> '*'"

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTRB,.T.,.T.)

If !(cAliasTRB)->(Eof())

	Help("  ",1,"PROSPNODEL") 
	lRet := .F.
	
EndIf

(cAliasTRB)->(DbCloseArea())

RestArea(aArea)

Return(lRet)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaHelp    ³ Autor ³Marco Aurelio - Mano  ³ Data ³27/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta os helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Help para validacao do cadastro de Apontamento de Visitas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Problema
aHelpPor := {"Exclusão não permitida deste prospect ", "pois existe vínculo do mesmo no ","cadastro de Apontamento de Visitas." }
aHelpEng := {"Exclusão não permitida deste prospect ", "pois existe vínculo do mesmo no ","cadastro de Apontamento de Visitas." }
aHelpSpa := {"Exclusão não permitida deste prospect ", "pois existe vínculo do mesmo no ","cadastro de Apontamento de Visitas." }

PutHelp("PPROSPNODEL", aHelpPor, aHelpEng, aHelpSpa,.T.) 

//Solucao
aHelpPor := {"Exclua primeiramente o Apontamento de ","Visitas cadastrada para este prospect." }
aHelpEng := {"Exclua primeiramente o Apontamento de ","Visitas cadastrada para este prospect." }
aHelpSpa := {"Exclua primeiramente o Apontamento de ","Visitas cadastrada para este prospect." }

PutHelp("SPROSPNODEL", aHelpPor, aHelpEng, aHelpSpa,.T.) 

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260Pos  º Autor ³ Vendas CRM         º Data ³  10/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao antes da gravacao                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Tk260Pos(oMdl)

Local lRet := .T.
Local aArea := GetArea()  
Local lTmk260OK	:= ExistBlock("TMK260OK")	// P.E. no momento de clicar no botao OK
Local nOperation := oMdl:GetOperation()

If  SUS->(FieldPos("US_ORIGEM")) > 0 .And. SUS->(FieldPos("US_ENTORI"))>0  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida o campo US_ENTORI como obrigatorio se a origem for um Mailing³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  ( oMdl:GetValue("SUSMASTER","US_ORIGEM") $ "1|2|5|7" ) .And. Empty(oMdl:GetValue("SUSMASTER","US_ENTORI"))   
	 	Help(,,STR0028,,STR0027,1,0) //"O campo Ent. Origem tem que ser preenchido"
	  	lRet := .F. 
	EndIf  
EndIf
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se existe PE para verificar se grava ou nao o registro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .AND. lTmk260OK
	lRet := ExecBlock("TMK260OK",.F.,.F.,{nOperation})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida se o retorno eh logico³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( ValType( lRet ) <> "L" )
		lRet := .F.
	Endif 
Endif

RestArea(aArea)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk260VldEntº Autor ³ Vendas CRM        º Data ³  22/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao da origem para saber se o campo          º±±
±±º          ³ACH_ENTORI pode ser editavel.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk260VldEnt()
Local lRet := .F.

If M->US_ORIGEM $ "1|2|5|7" 
	 lRet := .T.
EndIf

Return (lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK260VldCd º Autor ³ Vendas CRM        º Data ³  22/05/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua a validacao para saber se o codigo que o usuario     º±±
±±º          ³digitou existe na tabela	                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³TmkA341                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                 
Function TK260VldCd()   
Local lRet	:=	.F. 

// 1=Mailing;2=Campanha;3=Web;4=Indicacao;5=Evento;6=Anuncio;7=Parceiro;8=Relacoes publicas;9=Seminario;A=Boca-a-boca;B=Outros

Do Case
	Case M->US_ORIGEM == "1" .AND. !Empty(M->US_ENTORI)		//1=Mailing
		lRet := ExistCpo("SA2", M->US_ENTORI)
	Case M->US_ORIGEM == "2" .AND. !Empty(M->US_ENTORI)		//2=Campanha
		lRet := ExistCpo("SUO", M->US_ENTORI)
	Case M->US_ORIGEM == "5" .AND. !Empty(M->US_ENTORI)		//5=Evento
		lRet := ExistCpo("ACD", M->US_ENTORI)
	Case M->US_ORIGEM == "7" .AND. !Empty(M->US_ENTORI)	 	//7=Parceiro 
		lRet := ExistCpo("AC4", M->US_ENTORI)
	Case Empty(M->US_ENTORI)
		lRet := .T.
EndCase
Return(lRet) 


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk260Mile

Importa layout do acelerador MILE referente ao adapter TMKA260 (Prospect)

@sample 	Tk260Mile() 

@param		
	
@return	Verdeiro ou Falso

@author	Aline Kokumai
@since		21/06/2013       
@version	P11.80   
/*/
//------------------------------------------------------------------------------
Function Tk260Mile()

Local lRetorno		:= .T.									//Retorno da função
Local cCode 		:= 'SUSLAY01'							//Codigo do layout
Local cDesc 		:= STR0029								//Descrição do layout: 'LAYOUT IMPORTACAO DE PROSPECT'
Local cAdapter		:= 'TMKA260'							//Nome do adapter
Local cType		:= '1'									//Código tipo
Local cAtivo		:= '1'									//Código ativo
Local cLayout		:= "" 


//XML do Layout
		cLayout := 		'<?xml version="1.0" encoding="UTF-8"?><CFGA600 Operation="4" version="1.01">'+;
							'<XZ1MASTER modeltype="FIELDS" >'+;
							'<XZ1_LAYOUT order="1"><value>SUSLAY01</value></XZ1_LAYOUT>'+;
							'<XZ1_TYPE order="2"><value>2</value></XZ1_TYPE>'+;
							'<XZ1_DESC order="3"><value>'+STR0029+'</value></XZ1_DESC>'+;
							'<XZ1_ADAPT order="4"><value>TMKA260</value></XZ1_ADAPT>'+;
							'<XZ1_STRUC order="5"><value>2</value></XZ1_STRUC>'+;
							'<XZ1_SEPARA order="6"><value>;</value></XZ1_SEPARA>'+;
							'<XZ1_TYPEXA order="7"><value>1</value></XZ1_TYPEXA>'+;
							'<XZ1_SEPINI order="8"><value>2</value></XZ1_SEPINI>'+;
							'<XZ1_SEPFIN order="9"><value>2</value></XZ1_SEPFIN>'+;
							'<XZ1_TABLE order="10"><value>SUS</value></XZ1_TABLE>'+;
							'<XZ1_DESTAB order="11"><value>'+STR0030+'</value></XZ1_DESTAB>'+; //PROSPECTS
							'<XZ1_ORDER order="12"><value>1</value></XZ1_ORDER>'+;
							'<XZ1_SOURCE order="13"><value>0000</value></XZ1_SOURCE>'+;
							'<XZ1_TIPDAT order="17"><value>1</value></XZ1_TIPDAT>'+;
							'<XZ1_DECSEP order="18"><value>2</value></XZ1_DECSEP>'+;
							'<XZ1_EMULTC order="19"><value>2</value></XZ1_EMULTC>'+;
							'<XZ1_DETOPC order="20"><value>2</value></XZ1_DETOPC>'+;
							'<XZ1_IMPEXP order="22"><value>1</value></XZ1_IMPEXP>'+;
							'<XZ1_VERSIO order="23"><value>1.0</value></XZ1_VERSIO>'+;
							'<XZ1_MVCOPT order="24"><value>2</value></XZ1_MVCOPT>'+;
							'<XZ1_MVCMET order="25"><value>1</value></XZ1_MVCMET>'+;
							'<XZ2DETAIL modeltype="GRID">'+;
								'<struct>'+;
									'<XZ2_LAYOUT order="1"></XZ2_LAYOUT>'+;
									'<XZ2_SEQ order="2"></XZ2_SEQ>'+;
									'<XZ2_CHANEL order="3"></XZ2_CHANEL>'+;
									'<XZ2_SUPER order="4"></XZ2_SUPER>'+;
								'</struct>'+;
								'<items>'+;
									'<item id="1" deleted="0" >'+;
										'<XZ2_SEQ>01</XZ2_SEQ>'+;
										'<XZ2_CHANEL>01</XZ2_CHANEL>'+;
											'<XZ3DETAIL modeltype="FIELDS" >'+;
											'<XZ3_CHANEL order="2"><value>01</value></XZ3_CHANEL>'+;
											'<XZ3_DESC order="3"><value>'+STR0031+'</value></XZ3_DESC>'+; //CANAL 01
											'<XZ3_IDOUT order="4"><value>SUSMASTER</value></XZ3_IDOUT>'+;
											'<XZ3_OCCURS order="5"><value>1</value></XZ3_OCCURS>'+;
											'</XZ3DETAIL>'+;
												'<XZ4DETAIL modeltype="GRID" optional="1">'+;
													'<struct>'+;
														'<XZ4_LAYOUT order="1"></XZ4_LAYOUT>'+;
														'<XZ4_CHANEL order="2"></XZ4_CHANEL>'+;
														'<XZ4_SEQ order="3"></XZ4_SEQ>'+;
														'<XZ4_FIELD order="4"></XZ4_FIELD>'+;
														'<XZ4_TYPFLD order="5"></XZ4_TYPFLD>'+;
														'<XZ4_EXEC order="6"></XZ4_EXEC>'+;
														'<XZ4_COND order="7"></XZ4_COND>'+;
														'<XZ4_NOVAL order="8"></XZ4_NOVAL>'+;
														'<XZ4_DESC order="9"></XZ4_DESC>'+;
														'<XZ4_OBS order="10"></XZ4_OBS>'+;
														'<XZ4_SOURCE order="11"></XZ4_SOURCE>'+;
													'</struct>'+;
													'<items>'+;
															'<item id="1" deleted="0" >'+;
																'<XZ4_SEQ>001</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_COD</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_COND>.F.</XZ4_COND>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform ( RetTitle("US_COD"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0001</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="2" deleted="0" >'+;
																'<XZ4_SEQ>002</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_LOJA</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_LOJA"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0002</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="3" deleted="0" >'+;
																'<XZ4_SEQ>003</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_NOME</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_NOME"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0003</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="4" deleted="0" >'+;
																'<XZ4_SEQ>004</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_TIPO</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_TIPO"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0004</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="5" deleted="0" >'+;
																'<XZ4_SEQ>005</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_END</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_END"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0005</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="6" deleted="0" >'+;
																'<XZ4_SEQ>006</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_MUN</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_MUN"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0006</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="7" deleted="0" >'+;
																'<XZ4_SEQ>007</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_EST</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_EST"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0007</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="8" deleted="0" >'+;
																'<XZ4_SEQ>008</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_BAIRRO</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_BAIRRO"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0008</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="9" deleted="0" >'+;
																'<XZ4_SEQ>009</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_CEP</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_CEP"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0009</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="10" deleted="0" >'+;
																'<XZ4_SEQ>010</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_PAIS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_PAIS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0010</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="11" deleted="0" >'+;
																'<XZ4_SEQ>011</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_NREDUZ</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_NREDUZ"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0011</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="12" deleted="0" >'+;
																'<XZ4_SEQ>012</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_DDI</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_DDI"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0012</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="13" deleted="0" >'+;
																'<XZ4_SEQ>013</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_DDD</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_DDD"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0013</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="14" deleted="0" >'+;
																'<XZ4_SEQ>014</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_TEL</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_TEL"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0014</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="15" deleted="0" >'+;
																'<XZ4_SEQ>015</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_FAX</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_FAX"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0015</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="16" deleted="0" >'+;
																'<XZ4_SEQ>016</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_EMAIL</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_EMAIL"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0016</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="17" deleted="0" >'+;
																'<XZ4_SEQ>017</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_URL</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_URL"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0017</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="18" deleted="0" >'+;
																'<XZ4_SEQ>018</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_STATUS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_STATUS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0018</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="19" deleted="0" >'+;
																'<XZ4_SEQ>019</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_ORIGEM</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_ORIGEM"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0019</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="20" deleted="0" >'+;
																'<XZ4_SEQ>020</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_ENTORI</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_ENTORI"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0020</XZ4_SOURCE></item>'+;
															'<item id="21" deleted="0" >'+;
																'<XZ4_SEQ>021</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_CGC</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_EXEC>IIF(!Empty(xA),Strtran(Strtran(Strtran( xA, &quot;-&quot;, &quot;&quot; ),&quot;/&quot;,&quot;&quot;),&quot;.&quot;,&quot;&quot;),&quot;&quot;)</XZ4_EXEC>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_CGC"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0021</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="22" deleted="0" >'+;
																'<XZ4_SEQ>022</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_CNAE</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_CNAE"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0022</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="23" deleted="0" >'+;
																'<XZ4_SEQ>023</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_MIDIA</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_MIDIA"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0023</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="24" deleted="0" >'+;
																'<XZ4_SEQ>024</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_ULTVIS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>D</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_ULTVIS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0024</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="25" deleted="0" >'+;
																'<XZ4_SEQ>025</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_VEND</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_VEND"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0025</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="26" deleted="0" >'+;
																'<XZ4_SEQ>026</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0026</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="27" deleted="0" >'+;
																'<XZ4_SEQ>027</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV2</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV2"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0027</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="28" deleted="0" >'+;
																'<XZ4_SEQ>028</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV3</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV3"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0028</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="29" deleted="0" >'+;
																'<XZ4_SEQ>029</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV4</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV4"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0029</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="30" deleted="0" >'+;
																'<XZ4_SEQ>030</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV5</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV5"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0030</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="31" deleted="0" >'+;
																'<XZ4_SEQ>031</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV6</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV6"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0031</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="32" deleted="0" >'+;
																'<XZ4_SEQ>032</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV7</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV7"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0032</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="33" deleted="0" >'+;
																'<XZ4_SEQ>033</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SATIV8</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SATIV8"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0033</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="34" deleted="0" >'+;
																'<XZ4_SEQ>034</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_INSCR</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_INSCR"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0034</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="35" deleted="0" >'+;
																'<XZ4_SEQ>035</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_ALIQIR</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>N</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_ALIQIR"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0035</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="36" deleted="0" >'+;
																'<XZ4_SEQ>036</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_GRPTRIB</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_GRPTRIB"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0036</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="37" deleted="0" >'+;
																'<XZ4_SEQ>037</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_NATUREZ</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_NATUREZ"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0037</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="38" deleted="0" >'+;
																'<XZ4_SEQ>038</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_RECCOFI</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_RECCOFI"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0038</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="39" deleted="0" >'+;
																'<XZ4_SEQ>039</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_RECCSLL</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_RECCSLL"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0039</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="40" deleted="0" >'+;
																'<XZ4_SEQ>040</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_RECISS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_RECISS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0040</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="41" deleted="0" >'+;
																'<XZ4_SEQ>041</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_RECINSS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_RECINSS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0041</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="42" deleted="0" >'+;
																'<XZ4_SEQ>042</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_CONTRIB</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_CONTRIB"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0042</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="43" deleted="0" >'+;
																'<XZ4_SEQ>043</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_RECPIS</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_RECPIS"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0043</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="44" deleted="0" >'+;
																'<XZ4_SEQ>044</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_SUFRAMA</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_SUFRAMA"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0044</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="45" deleted="0" >'+;
																'<XZ4_SEQ>045</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_TPESSOA</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_TPESSOA"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0045</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="46" deleted="0" >'+;
																'<XZ4_SEQ>046</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_TRASLA</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_TRASLA"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0046</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="47" deleted="0" >'+;
																'<XZ4_SEQ>047</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_LC</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>N</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_LC"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0047</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="48" deleted="0" >'+;
																'<XZ4_SEQ>048</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_VENCLC</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>D</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_VENCLC"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0048</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="49" deleted="0" >'+;
																'<XZ4_SEQ>049</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_MOEDALC</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>N</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_MOEDALC"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0049</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="50" deleted="0" >'+;
																'<XZ4_SEQ>050</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_FATANU</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>N</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_FATANU"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0050</XZ4_SOURCE>'+;
															'</item>'+;
															'<item id="51" deleted="0" >'+;
																'<XZ4_SEQ>051</XZ4_SEQ>'+;
																'<XZ4_FIELD>US_QTFUNC</XZ4_FIELD>'+;
																'<XZ4_TYPFLD>C</XZ4_TYPFLD>'+;
																'<XZ4_NOVAL>2</XZ4_NOVAL>'+;
																'<XZ4_DESC>'+ Transform(RetTitle("US_QTFUNC"), "@!") +'</XZ4_DESC>'+;
																'<XZ4_SOURCE>0051</XZ4_SOURCE>'+;
															'</item>'+;
													'</items>'+;
												'</XZ4DETAIL>'+;
												'<XZ5DETAIL modeltype="GRID" optional="1">'+;
													'<struct>'+;
														'<XZ5_LAYOUT order="1"></XZ5_LAYOUT>'+;
														'<XZ5_CHANEL order="2"></XZ5_CHANEL>'+;
														'<XZ5_SEQ order="3"></XZ5_SEQ>'+;
														'<XZ5_FIELD order="4"></XZ5_FIELD>'+;
														'<XZ5_TYPFLD order="5"></XZ5_TYPFLD>'+;
														'<XZ5_EXEC order="6"></XZ5_EXEC>'+;
														'<XZ5_COND order="7"></XZ5_COND>'+;
														'<XZ5_OBS order="8"></XZ5_OBS>'+;
														'<XZ5_SOURCE order="9"></XZ5_SOURCE>'+;
													'</struct>'+;
												'</XZ5DETAIL>'+; 
									'</item>'+;
								'</items>'+;
							'</XZ2DETAIL>'+;
						'</XZ1MASTER>'+;
				'</CFGA600>'			


DbSelectArea("XXJ")
RecLock("XXJ",.T.)
XXJ->XXJ_CODE 		:= cCode
XXJ->XXJ_DESC 		:= cDesc
XXJ->XXJ_ADAPT	:= cAdapter
XXJ->XXJ_LAYOUT	:= cLayout
XXJ->XXJ_TYPE		:= cType
XXJ->XXJ_ACTIVE	:= cAtivo
XXJ->(MsUnLock())
	
Return(lRetorno)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX3 ³ Autor ³ antenor.silva       ³   Data ³25/08/15  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Ajusta o dicionario pontualmente.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Call Center e Faturamento                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Antenor   ³25.08.15³ Corrigido o when para a inclusão do prospect.     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX3()
Local aArea	:= GetArea()

DbSelectArea("SX3")
DbSetOrder(2)

If cPaisLoc == "ANG" 
	If DbSeek("US_EST") .And. AllTrim(SX3->X3_WHEN) == 'Empty(M->US_CODMUN)'
		RecLock("SX3",.F.)
		SX3->X3_WHEN := ''
		MsUnlock()
	EndIf
EndIf

RestArea(aArea)

Return

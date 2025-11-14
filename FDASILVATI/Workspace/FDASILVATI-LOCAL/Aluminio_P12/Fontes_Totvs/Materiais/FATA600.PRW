#INCLUDE "PROTHEUS.CH"
#INCLUDE "FATA600.CH"
#INCLUDE "DBTREE.CH"  
#INCLUDE 'FWMVCDEF.CH' 

#DEFINE FIELD_VIRTUAL 14      
#DEFINE FIELD_IDFIELD  3
#DEFINE DEF_TFJ_ATIVO "1"//TFJ_STATUS

#DEFINE CAMPO_PROD 	1
#DEFINE VALOR_PROD 	2
#DEFINE CAMPO_ITEM 	3
#DEFINE VALOR_ITEM 	4
#DEFINE MUDOU_PROD 	5

Static aConfigAlo := {}			// Configuracao da alocacao de recurso.
Static aCamposAbo := {}			// Campos da estrutura ABO.
Static lR7				:= (GetRpoRelease() >= "R7") 	//Release R7
Static lDelete		:= .F.								//Variavel para verificar linhas deletadas na rotina de Beneficios do Contrato	
Static lCondPgTab	:= .F.			//Flag para indicar se a tabela de preço possui condição de pagamento
Static oOrcServico   := Nil  		// modelo de dados do orçamento de serviços
Static lRemOrcServ   := .F.
Static lOrcServico   := FindFunction("Tx119Rel") .And. Tx119Rel()
Static lGetBenefic   := FindFunction('At350LodBen')
Static aPosItensOrc 	:= {}
Static aItOrcSerRem 	:= {}
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FATA600     ³ Autor ³Vendas CRM             ³ Data ³ 06/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Proposta comercial											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum					 									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FATA600()

Local nX       := 0
Local aSavARot := If(Type("aRotina")<>"U",aRotina,{})
Local cSavcCad := If(Type("cCadastro")<>"U",cCadastro,"")

Local aCores 		:= {	{ "ADY->ADY_STATUS=='A'" , "BR_VERDE", STR0184  },; 		//"Proposta em aberto"
							{ "ADY->ADY_STATUS=='B'" , "BR_VERMELHO", STR0185},;		//"Proposta fechada"
							{ "ADY->ADY_STATUS=='C'" , "BR_PRETO", STR0186},;		//"Proposta cancelada"
							{ "ADY->ADY_STATUS=='D'" , "BR_AMARELO", STR0187},;		//"Proposta não aprovada"
							{ "ADY->ADY_STATUS=='F'" , "BR_MARROM", STR0189}}		//"Proposta bloqueada"
Local aCoresNew := {}
Local lFT600COR := ExistBlock("FT600COR")
Local lFT600FIL := ExistBlock("FT600FIL")

Private cCadastro := STR0001 //"Proposta Comercial"
Private aRotina   := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para alterar cores do Browse do Cadastro    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFT600COR
	aCoresNew := ExecBlock("FT600COR",.F.,.F.,{aCores})
	If ValType( aCoresNew ) == "A"
		aCores := aClone(aCoresNew)
	EndIf
Endif

If !lR7 .And. !ADY->(FieldPos("ADY_DTREVI")) > 0 .And. !AGP->(FieldPos("AGP_DTREVI")) > 0 
	mBrowse( 6, 1,22,75,"ADY",,,,,,aCores)
Else
	If Type("M->AD1_NROPOR") <> "U"
		cFilter := "ADY_OPORTU == '" + M->AD1_NROPOR + "'"
	Else
		cFilter := ""
	EndIf
	If lFT600FIL
		cFilter += " .AND. "+ExecBlock("FT600FIL",.F.,.F.,{cFilter})
	EndIf
		
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('ADY')
	For nX := 1 To Len(aCores)
		oBrowse:AddLegend(aCores[nX][1],aCores[nX][2],aCores[nX][3]) 
	Next nX  
	
	oBrowse:SetDetails(.F.)
	oBrowse:lLocate := .T.
	oBrowse:SetFilterDefault(cFilter)
	oBrowse:SetChgAll(.F.) 
	oBrowse:SetSeeAll(.F.) 
	oBrowse:Activate()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura os dados de Entrada                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina   := aClone(aSavARot)
cCadastro := cSavcCad

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Mnt     ³ Autor ³Vendas CRM             ³ Data ³ 06/05/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Responsavel pela inclusao, alteracao e visualizacao			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias 		- Alias em uso									³±±
±±³			 ³ nRec 		- Posicao do registro							³±±
±±³			 ³ nOPc 		- Opcao selecionada na aRotina					³±±
±±³			 ³ cNumOpAD1	- Numero da oportunidade de venda				³±±
±±³			 ³ nOPc 		- Revisao da oportunidade de venda				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600Mnt(	cAlias,		nReg,	nOpcx	)     
					
Local aArea			:= GetArea()			//Armazena a area para poder restaurar se usuario cancelar
Local aAreaSA3		:= SA3->(GetArea())
Local aCposEn		:= Nil
Local aPosObj		:= Array(3)
Local aObjects		:= {}                        
Local aSize			:= MsAdvSize() 
Local cCadastro		:= STR0001				//"Proposta Comercial"
Local cOldFilter	:= ""
Local oDlg
Local oLayer		:= FWLayer():new()
Local nPos			:= 0
Local nUsado		:= 0
Local nCntFor		:= 0
Local nOpcA			:= 0
Local nPItem		:= 0
Local nSaveSx8		:= 0
Local cSeek			:= Nil
Local cWhile		:= Nil
Local aProdSel		:= {}					//Array de produtos selecionadas atraves da categoria
Local aNoFields		:= {}					//Lista de campos que nao serao exibidos no aCols
Local lIncBkp		:= INCLUI				// Backup das variaveis INCLUI e ALTERA
Local lAltBlp		:= ALTERA				// Backup das variaveis INCLUI e ALTERA
Local lFt600Ini		:= ExistBlock("FT600INI")  
Local oMsmGet		:= Nil
Local bCampo 		:= { |cCampo| ( cAlias )->( FieldGet( ( cAlias )->( FieldPos( cAlias + "_" + cCampo ) ) ) ) }
Local cNRopor   	:= ""
Local cRevisa   	:= ""   
Local cTipo			:= "2"   					// Tipo de modelo a ser utilizado no simulador 2=Proposta

Local aHEAD1		:= {}
Local aCOL1			:= {}
Local aHEAD2		:= {}
Local aCOL2			:= {}

Local lRelease      := FtRelease()
Local lMultVist 	:= SuperGetMv("MV_MULVIST",,.F.)   // Multipla Vistorias
Local lCopia		:= Iif(nOpcx == 8,.T.,.F.)  

// Variaveis que sera utilizada na adequacao do produto padrao x TDI
Local nOpcGD 		:= GD_INSERT+GD_DELETE+GD_UPDATE 													// Tipo de operacao do objeto MsNewGetDados().	
Local lFt600OpGd	:= ExistBlock("FT600OPCGD")   		   										   		// Ponto de entrada para controlar a operacao dos objetos MsNewGetDados() de Produto / Acessorios. 
Local lNewSHoras 	:= ( AF1->(FieldPos("AF1_VERSAO")) > 0 .AND. ADZ->(FieldPos("ADZ_PMSVER")) > 0 )	// Variavel que controla se o novo simulador de horas esta implantado.

// Criacao de variaveis 
Local lFt600WkUsr	:= ExistBlock("FT600WKUSR")
Local cWrkUsr		:= "" 

Static oGetDad1
Static oGetDad2
Static oLisDad1
Static oLisDad2
Static aCronoFin
Static aCOTot    
Static aTipo09
Static oFolder

PRIVATE aGETS   := {}
PRIVATE aTELA   := {}

PRIVATE aHETot := {STR0037,STR0036} //"Total Geral da Proposta"###"R$" 

oGetDad1	:= Nil
oGetDad2	:= Nil
oLisDad1	:= Nil
oLisDad2	:= Nil
aCronoFin 	:= {}
aCOTot 		:= {}
aTipo09		:= {}



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para multipla vistoria tecnica remove os campos ³
//³ADY_VISTEC|ADY_CODVIS|ADY_SITVIS da enchoice.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
If ( ( lMultVist .AND. ADY->(FieldPos("ADY_CODVIS")) > 0 .AND. IIf(Type("__lPyme") <> "U",__lPyme,.F.) == .F. ) .OR. nModulo <> 28  )
	
	aCposEn := {}                  
	
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek("ADY")   

	While SX3->(!EOF()) .And. SX3->X3_ARQUIVO == "ADY"
		If ( X3USO(SX3->X3_USADO) .AND. cNivel >= SX3->X3_NIVEL .AND. !AllTrim(SX3->X3_CAMPO) $ "ADY_VISTEC|ADY_CODVIS|ADY_SITVIS" )
			aAdd(aCposEn,AllTrim(SX3->X3_CAMPO))         
		Endif
		SX3->(dbSkip())
	EndDo  
	
EndIf	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta as variaveis INCLUI e ALTERA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx == 3
	cCadastro := STR0001+" - "+STR0215				//"Proposta Comercial"//INCLUIR
	INCLUI	:= .T.
	ALTERA	:= .F.
ElseIf nOpcx == 4 .OR. lCopia
	If !lCopia
		cCadastro := STR0001+" - "+STR0216			//"Proposta Comercial"//ALTERAR
	Else
		cCadastro := STR0001+" - "+upper(STR0191)	       //"Proposta Comercial"//COPIA
	EndIf
	INCLUI	:= .F.
	ALTERA	:= .T.
	nOpcx 	:= 4
Else
	cCadastro := STR0001+" - "+STR0217      //"Proposta Comercial"//VISUALIZAR
	INCLUI	:= .F.
	ALTERA	:= .F.
EndIf

AjustaSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o indice 4 para a tabela ADJ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Ft600ChkIX()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Variaveis de Memoria                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(cAlias)
dbSetOrder(1)
If !INCLUI .AND. nReg <> 0
	DbGoTo(nReg)
	If lRelease
		cNRopor 	:= Eval( bCampo, "PROPOS" ) 
		cRevisa	 	:= Eval( bCampo, "PREVIS" ) 
	EndIf	
EndIf

RegToMemory( cAlias, INCLUI , .F. )  

// PE para carregar as informações da oportunidade no cabeçalho da proposta comercial durante a inclusão
If lFt600WkUsr
	cWrkUsr := ExecBlock("FT600WKUSR",.F.,.F.)
	If ValType(cWrkUsr) <> "C"
		cWrkUsr := ""
	EndIf
EndIf 
	
If (nOpcx <> 2 .AND. M->ADY_STATUS == "F") 

	Aviso(STR0212,STR0213,{STR0214},1)//Atencao//Proposta Bloqueada!//OK

Else
	
	If INCLUI .AND. (IsInCallStack("FATA300") .OR. IsInCallStack("FT300Prop")) .OR. ( lFt600WkUsr .AND. !Empty(cWrkUsr) .AND. IsInCallStack(cWrkUsr) ) 
	
		M->ADY_OPORTU	:= M->AD1_NROPOR
		M->ADY_REVISA	:= M->AD1_REVISA
		M->ADY_DESOPO	:= M->AD1_DESCRI
		
		If ADY->(FieldPos("ADY_VEND")) > 0
			M->ADY_VEND := SA3->A3_COD
		EndIf
		
		If !Empty(M->AD1_CODCLI)
			M->ADY_CODIGO	:=	M->AD1_CODCLI
			M->ADY_LOJA		:= 	M->AD1_LOJCLI
			M->ADY_DESENT	:= 	M->AD1_NOMCLI
			M->ADY_CLIENT	:=	M->AD1_CODCLI  
			M->ADY_LOJENT	:= 	M->AD1_LOJCLI
			If lRelease
				M->ADY_CLIENT	:=	M->AD1_CODCLI  
				M->ADY_LOJENT	:= 	M->AD1_LOJCLI
			EndIf  
			M->ADY_DSCENT	:= 	M->AD1_NOMCLI
			M->ADY_ENTIDA	:= "1"
		Else
			M->ADY_CODIGO	:=	M->AD1_PROSPE
			M->ADY_LOJA		:= 	M->AD1_LOJPRO
			M->ADY_DESENT	:= 	M->AD1_NOMPRO
			M->ADY_ENTIDA	:= "2"
		EndIf
		
		If lRelease
			If Empty(M->ADY_PREVIS)
				M->ADY_PREVIS := "01" 
			EndIf
		EndIf
			
	ElseIf ALTERA .AND. (IsInCallStack("FATA300") .OR. IsInCallStack("FT300Prop"))
		If ADY->(FieldPos("ADY_VEND")) > 0
			M->ADY_VEND := SA3->A3_COD
		EndIf
	EndIf
	
	If lRelease
		If INCLUI .OR. lCopia
			cNRopor		:= M->ADY_PROPOS
			cRevisa		:= M->ADY_PREVIS
		EndIf
	EndIf	
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do aHeader e aCols                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("ADZ") 
	If lRelease 
		cWhile 	:= "ADZ_FILIAL+ADZ_PROPOS+ADZ_REVISA+ADZ_FOLDER"  
		aNoFields	:= {"ADY_PROPOS"}
	
		cSeek  		:= xFilial("ADZ") + cNRopor + cRevisa + "1"
	
		FillGetDados(	nOpcx 		, "ADZ", 3	, cSeek,; 
					{||&(cWhile)}, /*{|| bCond,bAct1,bAct2}*/,aNoFields,; 
		   			/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, /*bMontAcols*/, INCLUI,; 
					@aHead1, @aCol1,{|aC,aH|Fat600Item(aC,aH)}, /*bBeforeCols*/,;
					/*bAfterHeader*/, /*cAliasQry */)  
				
		cSeek  		:= xFilial("ADZ") + cNRopor + cRevisa + "2"
	
		FillGetDados(	nOpcx 		, "ADZ", 3	, cSeek,; 
					{||&(cWhile)}, /*{|| bCond,bAct1,bAct2}*/,aNoFields,; 
		   			/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, /*bMontAcols*/, INCLUI,; 
					@aHead2, @aCol2,{|aC,aH|Fat600Item(aC,aH)}, /*bBeforeCols*/,;
					/*bAfterHeader*/, /*cAliasQry */)
	Else 
		
		cWhile 		:= "ADZ_FILIAL+ADZ_PROPOS+ADZ_FOLDER"  
		aNoFields	:= {"ADY_PROPOS"}
	
		cSeek  		:= xFilial("ADZ") + M->ADY_PROPOS + "1"
	
		FillGetDados(	nOpcx 		, "ADZ", 2	, cSeek,; 
					{||&(cWhile)}, /*{|| bCond,bAct1,bAct2}*/,aNoFields,; 
		   			/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, /*bMontAcols*/, INCLUI,; 
					@aHead1, @aCol1,{|aC,aH|Fat600Item(aC,aH)}, /*bBeforeCols*/,;
					/*bAfterHeader*/, /*cAliasQry */)  
				
		cSeek  		:= xFilial("ADZ") + M->ADY_PROPOS + "2"
	
		FillGetDados(	nOpcx 		, "ADZ", 2	, cSeek,; 
					{||&(cWhile)}, /*{|| bCond,bAct1,bAct2}*/,aNoFields,; 
		   			/*aYesFields*/, /*lOnlyYes*/, /*cQuery*/, /*bMontAcols*/, INCLUI,; 
					@aHead2, @aCol2,{|aC,aH|Fat600Item(aC,aH)}, /*bBeforeCols*/,;
					/*bAfterHeader*/, /*cAliasQry */)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Habilita a Tecla F4, F5³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey(VK_F4,{|| aProdSel := A600Categoria(M->ADY_OPORTU,M->ADY_TABELA,oGetDad1,oGetDad2,oLisDad1,oLisDad2,aCOTot,aCronoFin) }) //Categoria de Produtos
	
	If FindFunction("FATA530B") .AND. Iif(Type("__lPyme") <> "U",__lPyme,.F.) == .F.
		SetKey(VK_F5,{|| A600Servicos(M->ADY_PROPOS,M->ADY_OPORTU,M->ADY_TABELA) }) 		//Serviços (PMS)
	EndIf
	
	oMainWnd:CoorsUpdate()	// Atualiza as corrdenadas da Janela MAIN
	nMyWidth  := oMainWnd:nClientWidth - 10
	nMyHeight := oMainWnd:nClientHeight - 30
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To nMyHeight,nMyWidth PIXEL
	
	oLayer:Init(oDlg,.F.)
	
	oLayer:addLine("CABECALHO"	, 25, .F.)
	oLayer:addCollumn("COL",100, .T. , "CABECALHO")
	aPosObj[1] := oLayer:getColPanel("COL","CABECALHO")
	
	oLayer:addLine("ITENS"		, 45, .F.)
	oLayer:addCollumn("COL",100, .T. , "ITENS")
	aPosObj[2] := oLayer:getColPanel("COL","ITENS")
	
	oLayer:addLine("DETALHES"	, 30, .F.)
	oLayer:addCollumn("COL",100, .T. , "DETALHES")
	aPosObj[3] := oLayer:getColPanel("COL","DETALHES")
	
	
	oMsmGet := MsmGet():New(cAlias,nReg,nOpcx,,,,aCposEn,{0,0, nMyHeight/4,nMyWidth/2},/*aCpos*/,3,,,,aPosObj[1])
	oMsmGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT
	
	oFolder := TFolder():New(1,1,{STR0002,STR0003,STR0004},,aPosObj[2],,,, .T., .F.,1,1) //"Produto(s)"###"Acessorio(s)"###"Cronograma Financeiro"
	oFolder:Align 	:= CONTROL_ALIGN_ALLCLIENT
	
	                                                                   
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Produto(s) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ 
	//Ponto de entrada para controlar a operacao do objeto MsNewGetDados de Produtos. 
	If lFt600OpGd
		nOpcGD := ExecBlock("FT600OPCGD",.F.,.F.,{"GDPRD",nOpcGD})
		If ValType(nOpcGD) <> "N"
			nOpcGD := GD_INSERT+GD_DELETE+GD_UPDATE
		EndIf
	EndIf
	oGetDad1 := MsNewGetDados():New(1,1,1,1,If(ALTERA .OR. INCLUI,nOpcGD,0),;
				{||A600LOk(@oGetDad1)},,"+ADZ_ITEM",,,,"A600Fok(1)",,{||A600Del(1)},oFolder:aDialogs[1],aHead1,aCol1)
	
	oGetDad1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acessorio(s) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Ponto de entrada para controlar a operacao do objeto MsNewGetDados de Acessorios. 
	If lFt600OpGd
		nOpcGD := ExecBlock("FT600OPCGD",.F.,.F.,{"GDACE",nOpcGD})
		If ValType(nOpcGD) <> "N"
			nOpcGD := GD_INSERT+GD_DELETE+GD_UPDATE
		EndIf
	EndIf
	oGetDad2 := MsNewGetDados():New(1,1,1,1,If(ALTERA .OR. INCLUI,nOpcGD,0),;
				{||A600LOk(@oGetDad2)},,"+ADZ_ITEM",,,,"A600Fok(2)",,{||A600Del(2)},oFolder:aDialogs[2],aHead2,aCol2)
	
	oGetDad2:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cronograma Financeiro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oLisDad1 := TCBrowse():New(1,1,1,1,,{STR0005,STR0006,STR0007},{30,100,100},oFolder:aDialogs[3],,,,,,,,,,,,,,.T.) //"Parcela"###"Vencimento"###"Valor"
	oLisDad1:SetArray(aCronoFin)
	aadd(aCronoFin ,{"",Dtoc(dDataBase),0}) //Cria linha em branco
	oLisDad1:bLine := {||{ aCronoFin[oLisDad1:nAt,01],aCronoFin[oLisDad1:nAt,02],Transform(aCronoFin[oLisDad1:nAt,03],"@E 999,999,999,999.99") }} 
	oLisDad1:Align := CONTROL_ALIGN_ALLCLIENT
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Total Geral da Proposta ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oLisDad2 := TCBrowse():New(1,1,1,1,,{STR0035,SuperGetMv("MV_SIMB1")},{120,120},aPosObj[3],,,,,,,,,,,,,,.T.) //"Totais da Proposta comercial"###"R$"
	oLisDad2:SetArray(aCOTot)
	aadd(aCOTot ,{STR0037,0}) //"Total Geral da Proposta:"
	oLisDad2:bLine := {||{ aCOTot[oLisDad2:nAt,01],Transform(aCOTot[oLisDad2:nAt,02],"@E 999,999,999,999.99") }} 
	oLisDad2:Align := CONTROL_ALIGN_ALLCLIENT
	 
	If !INCLUI .OR. lCopia      
		IniTp09()
		A600CroFinance()	//Atualiza cronograma financeiro 
		If Len(aCronoFin) == 0
			aadd(aCronoFin ,{"",Dtoc(dDataBase),0})
		EndIf
		A600Total()			//Atualiza total geral	
	EndIf
	
	If lCopia
		INCLUI	:= .T.
		ALTERA	:= .F.
		nOpcx	:= 3 
		RegToMemory( cAlias, INCLUI , .F. )
	
		If INCLUI .AND. (IsInCallStack("FATA300") .OR. IsInCallStack("FT300Prop"))
	
			M->ADY_OPORTU	:= M->AD1_NROPOR
			M->ADY_REVISA	:= M->AD1_REVISA
			M->ADY_DESOPO	:= M->AD1_DESCRI
		
			If ADY->(FieldPos("ADY_VEND")) > 0
				M->ADY_VEND := SA3->A3_COD
			EndIf
		
			If !Empty(M->AD1_CODCLI)
				M->ADY_CODIGO	:=	M->AD1_CODCLI
				M->ADY_LOJA	:= 	M->AD1_LOJCLI
				M->ADY_DESENT	:= 	M->AD1_NOMCLI
				M->ADY_CLIENT	:=	M->AD1_CODCLI  
				M->ADY_LOJENT	:= 	M->AD1_LOJCLI
				If lRelease
					M->ADY_CLIENT	:=	M->AD1_CODCLI  
					M->ADY_LOJENT	:= 	M->AD1_LOJCLI
				EndIf  
				M->ADY_DSCENT	:= 	M->AD1_NOMCLI
				M->ADY_ENTIDA	:= "1"	
			Else
				M->ADY_CODIGO	:=	M->AD1_PROSPE
				M->ADY_LOJA		:= 	M->AD1_LOJPRO
				M->ADY_DESENT	:= 	M->AD1_NOMPRO
				M->ADY_ENTIDA	:= "2"
			EndIf
		
			If lRelease
				If Empty(M->ADY_PREVIS)
					M->ADY_PREVIS := "01" 
				EndIf
			EndIf
			
			//Atualiza alguns campos da GetDados
			A600AtuCopia(oGetDad1,oGetDad2)
			 
		EndIf
	EndIf
	
	If lFt600Ini
		ExecBlock( "FT600INI", .F.,.F., {nOpcx,oGetDad1,oGetDad2} )
	EndIf
	
	lRemOrcServ := .F.
	aItOrcSerRem := {}
	
	If oOrcServico != Nil
		oOrcServico:DeActivate()
		oOrcServico:Destroy()
		oOrcServico := NIL			
	EndIf
	
	If lOrcServico
		
		DbSelectArea('TFJ')
		TFJ->( DbSetOrder( 4 ) ) // TFJ_FILIAL+TFJ_STATUS+TFJ_PROPOS+TFJ_PREVIS
	
		If TFJ->( DbSeek( xFilial('TFJ')+DEF_TFJ_ATIVO+M->ADY_PROPOS+M->ADY_PREVIS ) )
			
			n := 0 // necessário para PROTHEUSFUNCTIONMVC.PRX no cadastro MVC
	
			lIncBkp	:= INCLUI				// Backup das variaveis INCLUI e ALTERA
			lAltBkp	:= ALTERA				// Backup das variaveis INCLUI e ALTERA
				
				At740SCalc( .F. )
				oOrcServico := FwLoadModel('TECA740')
				At740SCalc( .T. )
	
			oOrcServico:SetOperation( MODEL_OPERATION_INSERT )
			
			oMdlOrcSer := FwLoadModel('TECA740')
			oMdlOrcSer:SetOperation( MODEL_OPERATION_UPDATE )		
			
			If oMdlOrcSer:Activate() .And. oOrcServico:Activate() .And. At740CpyMdl( oMdlOrcSer, oOrcServico )
			
				cRevisa := oMdlOrcSer:GetValue('TFJ_REFER','TFJ_PREVIS')
				oOrcServico:SetValue('TFJ_REFER', 'TFJ_PREVIS', Soma1( cRevisa ) )
				
				oMdlOrcSer:DeActivate()
				oMdlOrcSer:Destroy()
			
			EndIf
			
			INCLUI := lIncBkp 
			ALTERA := lAltBkp 
			 
		EndIf
	EndIf
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT A600EnchoiceBar(	oDlg,;
													{||;
														nOpcA := If(oGetDad1:TudoOk().And.A600TudoOk(oGetDad1,oGetDad2).And.Obrigatorio(aGets,aTela),1,0),;
														If(nOpcA==1,If(A600ValGrv(nOpcx,oGetDad1,oGetDad2,nSaveSx8 ),oDlg:End(),Nil),;
														Nil)},;
													{||(nOpcA := 2, A600Clean(),oDlg:End())},nOpcx,oGetDad1,oGetDad2,oLisDad1,oLisDad2,aCronoFin )	// "Gravando proposta..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desabilita a Tecla F4 e F5                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SetKey(VK_F4,Nil)
	SetKey(VK_F5,Nil)
		
	If ( nOpcA == 2 .And. INCLUI)	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se foi feita alguma simulação de horas na proposta.³
		//³Se sim, essa simulação deve ser excluída para evitar que o  ³
		//³próximo a usar a simulação inicie com um já preenchida.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lNewSHoras 
			AF1->(DbSetOrder(4)) //AF1_FILIAL+AF1_CODORC+AF1_TIPO
			If AF1->(DbSeek(xFilial("AF1")+M->ADY_PROPOS+cTipo))
				FTAExcAF1(Nil,AF1->(Recno()))
			EndIf
		Else 
			AF1->(DbSetOrder(10)) //AF1_FILIAL+AF1_CODORC+AF1_ORCAME+AF1_VERSAO
			If AF1->(DbSeek(xFilial("AF1")+M->ADY_PROPOS))
				FTAExcAF1(Nil,AF1->(Recno()))
			EndIf	
		EndIf	
	EndIF
	
	If nOpca <> 1
		While (GetSx8Len() > nSaveSx8)
			RollBackSX8()
		End
	EndIf	        
EndIf
	
MsUnLockAll()  

RestArea(aAreaSA3)
RestArea(aArea)

INCLUI	:= lIncBkp
ALTERA	:= lAltBlp

aConfigAlo	:= {}
aCamposAbo  := {}

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A600GrvRun    ³ Autor ³ Vendas CRM            ³ Data ³02/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Encapsula a gravação da proposta.                    	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpcx - Opção de edição da proposta;                      	   ³±±
±±³          ³ oGetDad1 - GetDados dos produtos;                          	   ³±±
±±³          ³ oGetDad2 - GetDados dos acessórios;                        	   ³±±
±±³          ³ nSaveSx8 - Código salvo do semáforo.                      	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600GrvRun(nOpcx,oGetDad1,oGetDad2,nSaveSx8,lBlqProp)

Local lIntECM := SuperGetMv("MV_CRMXECM",,.F.)

	If Inclui .OR. Altera
		Begin Transaction
			A600GrvProp(nOpcx,oGetDad1,oGetDad2,lBlqProp)
			While (GetSx8Len() > nSaveSx8)
				ConfirmSX8()
			End
			EvalTrigger()
			If lBlqProp .AND. lIntECM
	   		 	A600ECM()
	  		EndIf
		End Transaction
	
		If A600OpcImp()
		If MsgYesNo(STR0047) //"Deseja imprimir a proposta?"
			A600Impr()
		EndIf
	EndIf
	EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600EnchoiceBar³ Autor ³ Vendas CRM            ³ Data ³17.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ EnchoiceBar especifica do FATA600                    	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlg: 	Objeto Dialog                                     	   ³±±
±±³          ³ bOk:  	Code Block para o Evento Ok                       	   ³±±
±±³          ³ bCancel: Code Block para o Evento Cancel                   	   ³±±
±±³          ³ nOpc:	nOpc transmitido pela mbrowse                     	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600EnchoiceBar(oDlg, bOk, bCancel, nOpc, oGetDad1, oGetDad2, oLisDad1, oLisDad2, aCronoFin )

Local aButtons    	:= {} 
Local aUsrButtons 	:= {} 
Local lFT600BUT		:= ExistBlock("FT600BUT") 	//Ponto de entrada para adicionar botoes na EnchoiceBar
Local lFT600APRV	:= ExistBlock("FT600APRV")	//Ponto de entrada para indicar se serao exibidos as funcoes de aprovacao da proposta
Local lAprova		:= .F.
Local lR5           := FtRelease() 
Local lRelease       := If(lR7 .AND. nModulo == 28,FindFunction("TxRelease") .AND. TxRelease(),.F.) 
Local cCodVis		:= ""     
Local lMultVist 	:= SuperGetMv("MV_MULVIST",,.F.)   // Multiplas Vistorias
Local aVistoria		:= {}  

Local aButMntUsr 	:= {}
//Opcoes habilitadas para inclusao e alteracao
If	nOpc == 3 .OR. nOpc == 4
	
	//"Categoria de Produtos"###"Categoria"
	Aadd( aButtons, {"PENDENTE"		, {|| aProdSel := A600Categoria(M->ADY_OPORTU,M->ADY_TABELA,oGetDad1,oGetDad2,oLisDad1,oLisDad2,aCOTot, aCronoFin) }, STR0008, STR0009 , {|| .T.}} )
	
	If FindFunction("FATA530B")
		//"Simulação de Projeto"###"Simulação" 
		Aadd( aButtons, {"PROJETPMS"	, {|| A600Servicos(M->ADY_PROPOS,M->ADY_OPORTU,M->ADY_TABELA)}, STR0010, STR0011 , {|| .T.}} )
	EndIf   

	If ( nModulo == 28 .AND. ADY->(FieldPos("ADY_CODVIS")) > 0 .AND. IIf(Type("__lPyme") <> "U",__lPyme,.F.) == .F. )  
	
		If !lMultVist 
			// Somente Vist.Tec x Proposta  somente para Gestao de Servicos 
			If ( ( AD1->AD1_VISTEC == "1" .AND. !Empty(AD1->AD1_CODVIS) .AND. AD1->AD1_SITVIS $ "1|2|3" ) .AND.;
			   ( M->ADY_VISTEC == "2" .AND. Empty(M->ADY_CODVIS) .AND. M->ADY_SITVIS == "4" ) )
				Aadd( aButtons, {"", {|| A600VsVist(AD1->AD1_CODVIS)},STR0145,STR0145,,{||.T.}} )	 //"Visualizar Vistoria"
			ElseIf ( M->ADY_VISTEC == "1" .AND. !Empty(M->ADY_CODVIS) .AND. M->ADY_SITVIS $ "1|2|3" )
				Aadd( aButtons, {"", {|| A600VsVist(M->ADY_CODVIS)},STR0145,STR0145,,{||.T.}} )	 //"Visualizar Vistoria"
			EndIf 
			
			If ( M->ADY_VISTEC == "1" .AND. !Empty(M->ADY_CODVIS) .AND. M->ADY_SITVIS == "3" )
				Aadd( aButtons, {"", {|| TECA280(M->ADY_CODVIS,oGetDad1,oGetDad2)},STR0144,STR0144,,{||.T.}} )	 // "Vis.Tec x Proposta" 
			ElseIf ( M->ADY_VISTEC == "2" .AND. Empty(M->ADY_CODVIS) .AND. M->ADY_SITVIS == "4" )  
				If ( AD1->AD1_VISTEC == "1" .AND. !Empty(AD1->AD1_CODVIS) .AND. AD1->AD1_SITVIS == "3" )		
			  		Aadd( aButtons, {"", {|| A600ImpVis(AD1->AD1_CODVIS)},STR0146,STR0146,,{|| .T.}} )	// "Importar Vistoria Tecnica"   
			  	EndIf	
			EndIf 
		Else
	   		aVistoria := A600LtVist(M->ADY_OPORTU)
			If Len(aVistoria) > 0 
				// Consulta Vistoria(s) Técnica
	   			Aadd( aButtons, {"", {|| A600ConVis(aVistoria,oGetDad1,oGetDad2)},STR0147,STR0147,,{|| .T.}} )	// "Vistoria(s) Técnica"  
	   		EndIf
	   	EndIf
	   	// Configuracao de alocacao de recursos somente para o Release 11.8
	   	If ( FindFunction("TxRelease") .AND. TxRelease() )
	   		Aadd( aButtons, {"", {|| TECA340(oGetDad1,oGetDad2,aConfigAlo) },STR0172,STR0172,,{||.T.}} )	 // "Conf. de Alocação"
	   		
	   		If lOrcServico
				
			   	Aadd( aButtons, {'', {|| At600SeAtu( nOpc )}, STR0125, STR0194,,} )  // 'Atualizar' ### 'Atualiza Orc. Serviços'
		   		Aadd( aButtons, {'', {|| At600SeExc( nOpc )}, STR0193, STR0195,,} )  // 'Remover' ### 'Remover Orc. Serviços'
		   		
		   	EndIf
	   	EndIf	                  
	EndIf 		
   	
Endif 

If	nOpc == 2
	//"Impressao da proposta comercial"###"Impressao"
	Aadd( aButtons, {"IMPRESSAO"	, {|| A600Impr()}, STR0012, STR0013 , {|| .T.}} )
	
	If lOrcServico
		Aadd( aButtons, {'', {|| At600OrcView( nOpc )}, STR0023, STR0208,,} )  // 'Visualizar' ### 'Vis. Orcçam. Serv.'
   	EndIf
	 	
Endif

If lFT600APRV
 	lAprova := ExecBlock("FT600APRV",.F.,.F.,{nOpc})	
	If ValType(lAprova) <> "L"
		lAprova := .T.
	Endif
EndIf

If 	(nOpc == 2 .AND. SCJ->CJ_STATUS == "F") .OR. lAprova
	Aadd( aButtons, {"SDUSETDEL" , {|| Ft600Aprv(.T.,oDlg)}	, STR0014, STR0015, {|| .T. }} )  //"Aprovar proposta"###"Aprovar"
	Aadd( aButtons, {"SHORTCUTDEL" , {|| Ft600Aprv(.F.,oDlg)}, STR0016, STR0046, {|| .T. }} ) //"Reprovar proposta"###"Reprovar"
Endif

//Botao para a consulta de time de vendas
Aadd( aButtons, {"BMPGROUP" , {|| A600TimeV(M->ADY_OPORTU, M->ADY_REVISA)}	,STR0017,STR0018, {|| .T. }} ) //"Time de vendas"###"Time"
If lR5 
	Aadd( aButtons, {"RELATORIO", {|| Fa600Impos(nOpc,oGetDad1,oGetDad2)},STR0059,STR0058 }) //Impostos
	If lRelease .AND. FindFunction("TECA350")
		Aadd( aButtons, {"RELATORIO", {|| TECA350(A600LdPROD())},STR0176,STR0177 }) //"Beneficios"##"Ben. do Contrato"
	EndIf	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para inclusao de botoes do usuario          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	ExistBlock( "FT600BUT" ) 
	If ValType( aUsrButtons := ExecBlock( "FT600BUT", .F.,.F., {nOpc,oGetDad1,oGetDad2} ) ) == "A"
		AEval( aUsrButtons, { |x| AAdd( aButtons, x ) } ) 
	EndIf 	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para usuario controlar os botoes da proposta comercial   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	ExistBlock( "FT600CTBUT" ) 
	aButMntUsr := ExecBlock("FT600CTBUT", .F.,.F.,{aButtons})
	If ValType(aButMntUsr) <> "A"  
		aButMntUsr := {}
	Else
		aButtons := aClone(aButMntUsr)
	EndIf
EndIf
 

Return(EnchoiceBar(oDlg,bOK,bcancel,,aButtons))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600GrvPropºAutor  ³Vendas CRM         º Data ³  05/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de gravacao da proposta                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600GrvProp(nOpcx,oGetDad1,oGetDad2,lBlqProp)

Local cFilADZ		:= xFilial("ADZ")
Local nCntFor 		:= 1  
Local nCntFor2		:= 1
Local nUsado		:= Len(oGetDad1:aHeader)
Local nPRecno		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_REC_WT"})
Local nPProd		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"})
Local cRevisAtu 	:= ""												     // Numero da revisão atual
Local nPosDest    	:= 0													// Posição dos campos do AGP
Local nRecDelADY  	:= 0 													// Posição na tabela do registro
Local cNomeOrigem 	:= ""													// Nome do campo de origem
Local cNomeDest   	:= ""													// Nome do campo de destino
Local nLoop       	:= 0 													// Contador
Local nRevis      	:= 0													//Variavel para ajustar tamanho do campo Revisao da prosposta
Local lR5         	:= FtRelease()
Local nX		  	:= 0																				// Incremento utilizado para gravar a configuracao da alocacao de recurso.
Local nI		  	:= 0																				// Incremento utilizado para gravar a configuracao da alocacao de recurso.
Local nCont			:= 0
Local nPos		  	:= 0																				// Posicao atual do elemento.
Local nPProp		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PROPOS"})						// Posicao do campo no aHeader.
Local nPRevProp		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_REVISA"}) 						// Posicao do campo no aHeader.
Local nPItem		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})   						// Posicao do campo no aHeader.
Local nPQtdVen		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"}) 						// Posicao do campo no aHeader.
Local nPrdAloc		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRDALO"}) 						// Posicao do campo no aHeader.
Local nPTpProd		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TPPROD"}) 						// Posicao do campo no aHeader.
Local nPosTotal     := 0																				// Total definido na configuracao da alocacao de recurso.
Local cFolder		:= "" 																				// Folder atual.
Local aABODuplic	:={}
Local nSaveSX2		:= 0	
Local lRelease		:= If(lR7 .AND. nModulo == 28,FindFunction("TxRelease") .AND. TxRelease(),.F.)
Local aABPDuplic	:= {}
Local aRet 			:= {}       
// Gera revisão da proposta comercial automaticamente?
Local lRevProp 		:= SuperGetMv("MV_REVPROP",,.T.)

//----------------------------------------------------
//  Variáveis para gravação dos beneícios do contrato
Local aGravben    := {}

DbSelectArea("ADY")
DbSetOrder(1)

// Gera revisao do cabecalho e dos itens da proposta comercial automaticamente.
If lR5 .AND. lRevProp

	DbSeek(xFilial("ADY") + M->ADY_PROPOS)
	
	nRevis := TamSX3("ADY_PREVIS")[1]  // recebe tamanho do campo revisao da proposta
	
	If ADY->( FieldPos( "ADY_DTREVI" ) ) > 0
		M->ADY_DTREVI := dDataBase
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Incrementa a revisao da Proposta                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !INCLUI .AND. !EMPTY(ADY->ADY_PREVIS)
		
		cRevisAtu 	  	:= M->ADY_PREVIS
		M->ADY_PREVIS	:= Soma1( cRevisAtu, nRevis )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Efetua a gravacao na tabela espelho a partir da 2o. Revisao.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("AGP")
		DbSetOrder(1)
	 					
		If M->ADY_PREVIS >= "02"
			
			ADY->( Recno() )				
			RecLock( "AGP", .T. )
					
			For nLoop := 1 To ADY->( FCount() )
						
				cNomeOrigem := ADY->( FieldName( nLoop ) )
				cNomeDest   := "AGP" + SubStr( cNomeOrigem, 4, 7 )
						
				If AllTrim( cNomeDest ) == "AGP_FILIAL"
					AGP->AGP_FILIAL := xFilial( "AGP" )
				Else
					If !Empty( nPosDest := AGP->( FieldPos( cNomeDest ) ) )
						AGP->( FieldPut( nPosDest, ADY->( FieldGet( nLoop ) ) ) )
					EndIf
				EndIf
						
			Next nLoop
					
			AGP->( MsUnLock() )
			AGP->( FKCommit() )
					
			nRecDelADY := ADY->( Recno() )
		
		EndIf	

	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do Cabecalho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ADY")
	DbSetOrder(1)
   												    
	If ( DbSeek(xFilial("ADY")+M->ADY_PROPOS) )
		RecLock("ADY",.F.)
	Else
		RecLock("ADY",.T.)
	EndIf

	For nCntFor := 1 To ADY->(FCount())

		If ( FieldName(nCntFor)<>"ADY_FILIAL" )
			FieldPut(nCntFor,M->&(FieldName(nCntFor)))
		Else
			ADY->ADY_FILIAL := xFilial("ADY")
		EndIf
	
	Next nCntFor

	If lBlqProp
		ADY->ADY_STATUS := "F"
	Else
		ADY->ADY_STATUS := "A"
	EndIf
	
	ADY->(MsUnLock())
						   	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos Itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDad1:aCols)

		If ( !oGetDad1:aCols[nCntFor][nUsado+1] )
		
			If Empty(oGetDad1:aCols[nCntFor][nPProd])
				Loop
			EndIf
		  
			RecLock("ADZ",.T.)
		
			For nCntFor2 := 1 To nUsado
				If ( oGetDad1:aHeader[nCntFor2][10] <> "V" )					
					FieldPut(FieldPos(oGetDad1:aHeader[nCntFor2][2]),oGetDad1:aCols[nCntFor][nCntFor2])
				EndIf				
			Next nCntFor2
		
			ADZ->ADZ_REVISA := M->ADY_PREVIS
			ADZ->ADZ_PROPOS := M->ADY_PROPOS
			ADZ->ADZ_FOLDER := "1" //Folder 1 = Produtos
			ADZ->ADZ_FILIAL	:= cFilADZ   

			ADZ->(MsUnLock())

		Endif			 
	
		oGetDad1:aCols[nCntFor][nPRecno] := ADZ->(Recno())
	
	Next nCntFor

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos Itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDad2:aCols)

		If ( !oGetDad2:aCols[nCntFor][nUsado+1] )
	
			If  Empty(oGetDad2:aCols[nCntFor][nPProd])
				Loop
			EndIf
  
			RecLock("ADZ",.T.)
			
			For nCntFor2 := 1 To nUsado
				If ( oGetDad2:aHeader[nCntFor2][10] <> "V" )					
					FieldPut(FieldPos(oGetDad2:aHeader[nCntFor2][2]),oGetDad2:aCols[nCntFor][nCntFor2])
				EndIf				
			Next nCntFor2
		
			ADZ->ADZ_REVISA := M->ADY_PREVIS
			ADZ->ADZ_PROPOS := M->ADY_PROPOS
			ADZ->ADZ_FOLDER := "2" //Folder 2 = Acessorios		                                         
			ADZ->ADZ_FILIAL	:= cFilADZ  

			ADZ->(MsUnLock()) 
		
		Endif
	          
		oGetDad2:aCols[nCntFor][nPRecno] := ADZ->(Recno())

	Next nCntFor 
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao do Cabecalho ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( DbSeek(xFilial("ADY")+M->ADY_PROPOS) )
		RecLock("ADY",.F.)
	Else
		RecLock("ADY",.T.)
	EndIf

	For nCntFor := 1 To ADY->(FCount())

		If ( FieldName(nCntFor)<>"ADY_FILIAL" )
			FieldPut(nCntFor,M->&(FieldName(nCntFor)))
		Else
			ADY->ADY_FILIAL := xFilial("ADY")
		EndIf
	
	Next nCntFor

	If lBlqProp
		ADY->ADY_STATUS := "F"
	Else
		ADY->ADY_STATUS := "A"
	EndIf

	ADY->(MsUnLock())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos Itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDad1:aCols)

		If ( !oGetDad1:aCols[nCntFor][nUsado+1] )
		
			If Empty(oGetDad1:aCols[nCntFor][nPProd])
				Loop
			EndIf
		
			If oGetDad1:aCols[nCntFor][nPRecno] > 0
				ADZ->(DbGoTo(oGetDad1:aCols[nCntFor][nPRecno])) 
				RecLock("ADZ",.F.)
			Else   
				RecLock("ADZ",.T.)
			EndIf
		
			For nCntFor2 := 1 To nUsado
				If ( oGetDad1:aHeader[nCntFor2][10] <> "V" )					
					FieldPut(FieldPos(oGetDad1:aHeader[nCntFor2][2]),oGetDad1:aCols[nCntFor][nCntFor2])
				EndIf				
			Next nCntFor2
		
			ADZ->ADZ_PROPOS := M->ADY_PROPOS
			ADZ->ADZ_REVISA := M->ADY_PREVIS
			ADZ->ADZ_FOLDER := "1" //Folder 1 = Produtos
			ADZ->ADZ_FILIAL	:= cFilADZ   

			ADZ->(MsUnLock())

		Else
		        
			If oGetDad1:aCols[nCntFor][nPRecno] > 0
				ADZ->(DbGoTo(oGetDad1:aCols[nCntFor][nPRecno])) 
				RecLock("ADZ",.F.)
				DbDelete()
				ADZ->(MsUnLock())
			EndIf
			
		Endif			 
	
		oGetDad1:aCols[nCntFor][nPRecno] := ADZ->(Recno())
	
	Next nCntFor

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao dos Itens ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(oGetDad2:aCols)

		If ( !oGetDad2:aCols[nCntFor][nUsado+1] )
	
			If  Empty(oGetDad2:aCols[nCntFor][nPProd])
				Loop
			EndIf

			If oGetDad2:aCols[nCntFor][nPRecno] > 0
				ADZ->(DbGoTo(oGetDad2:aCols[nCntFor][nPRecno])) 
				RecLock("ADZ",.F.)
			Else   
				RecLock("ADZ",.T.)                 
			EndIf

			For nCntFor2 := 1 To nUsado
				If ( oGetDad2:aHeader[nCntFor2][10] <> "V" )					
					FieldPut(FieldPos(oGetDad2:aHeader[nCntFor2][2]),oGetDad2:aCols[nCntFor][nCntFor2])
				EndIf				
			Next nCntFor2
		
			ADZ->ADZ_PROPOS := M->ADY_PROPOS
			ADZ->ADZ_REVISA := M->ADY_PREVIS
			ADZ->ADZ_FOLDER := "2" //Folder 2 = Acessorios		                                         
			ADZ->ADZ_FILIAL	:= cFilADZ  

			MsUnLock() 
	
		Else
	
			If oGetDad2:aCols[nCntFor][nPRecno] > 0
				ADZ->(DbGoTo(oGetDad2:aCols[nCntFor][nPRecno])) 
				RecLock("ADZ",.F.)
				DbDelete()
				ADZ->(MsUnLock())
			EndIf
		
		Endif
	          
		oGetDad2:aCols[nCntFor][nPRecno] := ADZ->(Recno())

	Next nCntFor 
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gravacao da configuracao de alocacao de recurso somente para 11.8.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( FindFunction("TxRelease") .AND. TxRelease() .AND. nPrdAloc > 0 )
	
	DbSelectArea("ABO")
	DbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravação do configuracao da alocacao para folder produto.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFolder := "1"
	For nX := 1 To Len(oGetDad1:aCols)
		
		nPos := aScan(aConfigAlo,{|x| x[1] == cFolder+oGetDad1:aCols[nX][nPItem]+oGetDad1:aCols[nX][nPProd]})
		
		If ( nPos > 0 .AND. !aTail(oGetDad1:aCols[nX]) .AND. oGetDad1:aCols[nX][nPrdAloc] == "1" )
			
			RecLock("ABO",.T.)
			For nI := 1 To Len(aCamposAbo)
				If !aCamposAbo[nI][FIELD_VIRTUAL]
					Do Case
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_PROPOS"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := M->ADY_PROPOS
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_REVPRO"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := M->ADY_PREVIS
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_TPPROD"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := oGetDad1:aCols[nX][nPTpProd]
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_FATOR"
							nPosTotal := aScan(aCamposAbo,{|x| x[FIELD_IDFIELD] == "ABO_TOTAL"})
							If aConfigAlo[nPos][2][nPosTotal] <> oGetDad1:aCols[nX][nPQtdVen]
								&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := 0
							Else
								&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := aConfigAlo[nPos][2][nI]
							EndIf
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_TOTAL"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := oGetDad1:aCols[nX][nPQtdVen]
						OtherWise
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := aConfigAlo[nPos][2][nI]
					EndCase
				EndIf
			Next nI
			MsUnLock()
			
		ElseIf ( !aTail(oGetDad1:aCols[nX]) .AND. oGetDad1:aCols[nX][nPrdAloc] == "1" )
			
			If DbSeek(	xFilial("ABO")+oGetDad1:aCols[nX][nPProp]+oGetDad1:aCols[nX][nPRevProp]+;
				cFolder+oGetDad1:aCols[nX][nPItem]+oGetDad1:aCols[nX][nPProd] )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limpa o array para duplicar o registro.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aABODuplic := {}
				
				For nI := 1 To ABO->(FCount())
					aAdd(aABODuplic,{FieldName(nI),&("ABO->"+FieldName(nI))})
				Next nI
				
				If Len(aABODuplic) > 0
					
					RecLock("ABO",.T.)
					For nI := 1 To Len(aABODuplic)
						Do Case
							Case AllTrim(aABODuplic[nI][1]) == "ABO_PROPOS"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := M->ADY_PROPOS
							Case AllTrim(aABODuplic[nI][1]) == "ABO_REVPRO"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := M->ADY_PREVIS
							Case AllTrim(aABODuplic[nI][1]) == "ABO_TPPROD"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := oGetDad1:aCols[nX][nPTpProd]
							Case AllTrim(aABODuplic[nI][1]) == "ABO_FATOR"
								nPosTotal := aScan(aABODuplic,{|x| x[1] == "ABO_TOTAL"})
								If aABODuplic[nPosTotal][2] <> oGetDad1:aCols[nX][nPQtdVen]
									&("ABO->"+AllTrim(aABODuplic[nI][1])) := 0
								Else
									&("ABO->"+AllTrim(aABODuplic[nI][1])) := aABODuplic[nI][2]
								EndIf
							Case AllTrim(aABODuplic[nI][1]) == "ABO_TOTAL"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := oGetDad1:aCols[nX][nPQtdVen]
							OtherWise
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := aABODuplic[nI][2]
						EndCase
					Next nI
					MsUnLock()
					
				EndIf
				
			EndIf
			
		EndIf
		
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravação do configuracao da alocacao para folder acessorio.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFolder := "2"
	For nX := 1 To Len(oGetDad2:aCols)
		
		nPos := aScan(aConfigAlo,{|x| x[1] == cFolder+oGetDad2:aCols[nX][nPItem]+oGetDad2:aCols[nX][nPProd]})
		
		If ( nPos > 0 .AND. !aTail(oGetDad2:aCols[nX]) .AND. oGetDad2:aCols[nX][nPrdAloc] == "1" )
			
			RecLock("ABO",.T.)
			For nI := 1 To Len(aCamposAbo)
				If !aCamposAbo[nI][FIELD_VIRTUAL]
					Do Case
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_PROPOS"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := M->ADY_PROPOS
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_REVPRO"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := M->ADY_PREVIS
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_TPPROD"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := oGetDad2:aCols[nX][nPTpProd]
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_FATOR"
							nPosTotal := aScan(aCamposAbo,{|x| x[FIELD_IDFIELD] == "ABO_TOTAL"})
							If aConfigAlo[nPos][2][nPosTotal] <> oGetDad2:aCols[nX][nPQtdVen]
								&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := 0
							Else
								&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := aConfigAlo[nPos][2][nI]
							EndIf
						Case Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_TOTAL"
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := oGetDad2:aCols[nX][nPQtdVen]
						OtherWise
							&(Alltrim(aCamposAbo[nI][FIELD_IDFIELD])) := aConfigAlo[nPos][2][nI]
					EndCase
				EndIf
			Next nI
			MsUnLock()
			
		ElseIf ( !aTail(oGetDad2:aCols[nX]) .AND. oGetDad2:aCols[nX][nPrdAloc] == "1" )
			
			If DbSeek(	xFilial("ABO")+oGetDad2:aCols[nX][nPProp]+oGetDad2:aCols[nX][nPRevProp]+;
				cFolder+oGetDad2:aCols[nX][nPItem]+oGetDad2:aCols[nX][nPProd] )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Limpa o array para duplicar o registro.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aABODuplic := {}
				
				For nI := 1 To ABO->(FCount())
					aAdd(aABODuplic,{FieldName(nI),&("ABO->"+FieldName(nI))})
				Next nI
				
				If Len(aABODuplic) > 0
					
					RecLock("ABO",.T.)
					For nI := 1 To Len(aABODuplic)
						Do Case
							Case AllTrim(aABODuplic[nI][1]) == "ABO_PROPOS"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := M->ADY_PROPOS
							Case AllTrim(aABODuplic[nI][1]) == "ABO_REVPRO"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := M->ADY_PREVIS
							Case AllTrim(aABODuplic[nI][1]) == "ABO_TPPROD"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := oGetDad2:aCols[nX][nPTpProd]
							Case AllTrim(aABODuplic[nI][1]) == "ABO_FATOR"
								nPosTotal := aScan(aABODuplic,{|x| x[1] == "ABO_TOTAL"})
								If aABODuplic[nPosTotal][2] <> oGetDad2:aCols[nX][nPQtdVen]
									&("ABO->"+AllTrim(aABODuplic[nI][1])) := 0
								Else
									&("ABO->"+AllTrim(aABODuplic[nI][1])) := aABODuplic[nI][2]
								EndIf
							Case AllTrim(aABODuplic[nI][1]) == "ABO_TOTAL"
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := oGetDad2:aCols[nX][nPQtdVen]
							OtherWise
								&("ABO->"+AllTrim(aABODuplic[nI][1])) := aABODuplic[nI][2]
						EndCase
					Next nI
					MsUnLock()
					
				EndIf
				
			EndIf
			
		EndIf
		
	Next nX
		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
// Gravação do Beneficio do Contrato		  ³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lRelease
	DbSelectArea("ABP")
	DbSetOrder(1)//ABP_FILIAL+ABP_COD+ABP_ENTIDA+ABP_REVISA+ABP_CODPRO+ABP_ITEM+ABP_BENEFI
	
	aGravben := IIF( lGetBenefic, At350LodBen(), {} )
	If Len(aGravBen) > 0		//Realizará a gravação quando a rotina de benefícios foi acionada.
	
		For nI := 1 To Len( aGravBen[1] ) 
			
			If Alltrim( aGravBen[1, nI, 2] )=="ABP_FILIAL"
				nPFilial := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_COD"
				nPCod := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_ENTIDA"
				nPEntida := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_REVISA"
				nPRevisa := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_CODPRO"
				nPCodPro := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_ITEM"
				nPItem := nI
			ElseIf Alltrim( aGravBen[1, nI, 2] )=="ABP_BENEFI"
				nPBenefi := nI
			EndIf
			
		Next nI
		For nCont :=2 To Len(aGravBen)	
			For nI := 1 To Len(aGravBen[nCont])
				If !Atail(aGravBen[nCont,nI])
					If ABP->( DbSeek( aGravBen[nCont,nI,nPFilial]+aGravBen[nCont,nI,nPCod]+aGravBen[nCont,nI,nPEntida]+;
						aGravBen[nCont,nI,nPRevisa]+aGravBen[nCont,nI,nPCodPro]+aGravBen[nCont,nI,nPItem]+aGravBen[nCont,nI,nPBenefi] ) )
					
						Reclock( "ABP", .F. )
					Else
					
						Reclock( "ABP", .T. )
					EndIf
					
					For nCntFor := 1 To Len( aGravBen[1] )
					
						ABP->( &(aGravBen[ 1, nCntFor, 2]) ) := aGravBen[ nCont, nI, nCntFor ]
					
					Next nCntFor
					
					ABP->ABP_FILIAL := xFilial("ABP")
					
					ABP->( MsUnlock() )
				Else
				
					If ABP->( DbSeek( aGravBen[nCont,nI,nPFilial]+aGravBen[nCont,nI,nPCod]+aGravBen[nCont,nI,nPEntida]+;
						aGravBen[nCont,nI,nPRevisa]+aGravBen[nCont,nI,nPCodPro]+aGravBen[nCont,nI,nPItem]+aGravBen[nCont,nI,nPBenefi] ) )
						
						Reclock( "ABP", .F. )
						ABP->( DbDelete() )
						ABP->( MsUnlock() )
					
					EndIf
				
				EndIf
			next nI
		next nCont	
	Else									// Atualiza a revisão nos benefícios caso não tenha sido criado o oModel no Teca350, isso quando a rotina de benefícios não for acionada pela proposta comercial.
		If DbSeek(xFilial("ABP") + PADR(M->ADY_PROPOS, 15) + '1' + cRevisAtu)

			While ABP->(!EOF()) .AND. ABP->ABP_FILIAL == xFilial("ABP") .AND. TRIM(ABP->ABP_COD) == TRIM(M->ADY_PROPOS) .AND. ABP->ABP_REVISA == cRevisAtu
				For nI := 1 To ABP->(FCount())
					aAdd(aRet,{FieldName(nI),&("ABP->"+FieldName(nI))})
				Next nI
				aAdd(aABPDuplic,aRet)
				aRet := {}
				ABP->(DbSkip())
			End
			For nI:= 1 to Len(aABPDuplic)
				RecLock("ABP",.T.)
				For nCntFor := 1 To ABP->(FCount())
					Do Case
					Case ( FieldName(nCntFor) == "ABP_COD" )
						FieldPut(nCntFor,aABPDuplic[nI][nCntFor][2])
					Case ( FieldName(nCntFor) == "ABP_REVISA" )
						FieldPut(nCntFor,M->ADY_PREVIS)
					OtherWise
						FieldPut(nCntFor,aABPDuplic[nI][nCntFor][2])
					EndCase
				Next nCntFor
				ABP->( MsUnLock() )
			Next nI
		EndIf
	
	EndIf
	
	If lOrcServico
	
		If !lRemOrcServ
			
			// variável que precisa ser criada para fazer a validação dentro dos fontes do frame.
			Private n := 0
			
			//----------------------------------------------------
			//  Realizar a gravação do orçamento de serviços
			If oOrcServico <> Nil .And. oOrcServico:lActivate 
				
				At740SCmt( .T. )
				
				If !( oOrcServico:VldData() .And. oOrcServico:CommitData() )
					Help(,,'AT600ORCSER',, STR0196,1,0) // 'Não foi possível gravar o orçamento de serviços. Orçamento não será vinculado à Proposta'
				EndIf
				oOrcServico:DeActivate()					
				oOrcServico:Destroy()				
				oOrcServico := NIL
				
				At740SCmt( .F. )
				
			Else

				//--------------------------------------------------------------------------------
				//   Quando o objeto não está carregado verifica se há algum orçamento gravado
				DbSelectArea('TFJ')
				TFJ->( DbSetOrder( 4 ) ) //TFJ_FILIAL+TFJ_STATUS+TFJ_PROPOS+TFJ_PREVIS
				
				If TFJ->( DbSeek( xFilial('TFJ')+DEF_TFJ_ATIVO+M->ADY_PROPOS+cRevisAtu ) )
				
					oOrcServico := FwLoadModel( 'TECA740' )
					oOrcServico:SetOperation( MODEL_OPERATION_UPDATE )
					
					lStatus := oOrcServico:Activate()
					
					If lStatus
						
						oMdlCopia := FwLoadModel('TECA740')
						oMdlCopia:SetOperation( MODEL_OPERATION_INSERT )
						
						lStatus := oMdlCopia:Activate()
						
						If lStatus 
						
							lStatus := At740CpyMdl( @oOrcServico, @oMdlCopia )
							lStatus := lStatus .And. oMdlCopia:SetValue( 'TFJ_REFER', 'TFJ_PREVIS', M->ADY_PREVIS )
							
							If lStatus
								
								At740SCmt( .T. )
								
								lStatus := oMdlCopia:VldData() .And. oMdlCopia:CommitData()
								
								At740SCmt( .F. )
								
								If !lStatus
									
									ViewErroMvc( oMdlCopia )
									oMdlCopia:DeActivate()
									oMdlCopia:Destroy()
								Else
								
									oMdlCopia:DeActivate()
									oOrcServico:DeActivate()
									oOrcServico:Destroy()
									
								EndIf
								
							Else
								
								ViewErroMvc( oMdlCopia )
								oMdlCopia:DeActivate()
								oMdlCopia:Destroy()
								
							EndIf
							
						Else
							
							ViewErroMvc( oMdlCopia )
							
							oMdlCopia:DeActivate()
							oMdlCopia:Destroy()
							
						EndIf
						
					Else
						
						ViewErroMvc( oOrcServico )
						
						oOrcServico:DeActivate()
						oOrcServico:Destroy()
						
					EndIf // -> condição de apuração do erro na ativação do modelo com os dados anteriores
				
				EndIf // -> condição do seek na revisão incrementada
				
			EndIf  // -> condição se o objeto está ativo
		Else
		
			If oOrcServico <> Nil
			
				If oOrcServico:lActivate
					oOrcServico:CancelData()
					oOrcServico:DeActivate()
				EndIf
			
				oOrcServico:Destroy()
			
			EndIf
		
		EndIf // -> condição de remoção do orçamento de serviço 
	
	EndIf
	
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o orcamento de vendas (SCJ/SCK)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

A600Orc(M->ADY_PROPOS	, M->ADY_OPORTU	, M->ADY_REVISA	, M->ADY_ENTIDA	,;
		M->ADY_CODIGO	, M->ADY_LOJA 	, M->ADY_DESENT	,  nOpcx	 	,; 
		M->ADY_TABELA	, @oGetDad1		, @oGetDad2		)

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600TudoOk³ Autor ³Vendas CRM             ³ Data ³16.01.2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da Enchoice                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600TudoOk(oGetDad1,oGetDad2)

Local lRetorno 	:= .T.
Local nLin		:= 0
Local nJ		:= 0
Local nCol		:= 0
Local nPProd	:= 0
Local oGet		:= Nil
Local nUsado	:= 0
Local lFt600Tok	:= FindFunction("U_FT600TOK")		//Ponto de entrada para validacao do usuario
Local lProd     := .T.
Local nProd     := 0

For nJ := 1 to 2      
	
	If nJ == 1
		oGet 	:= oGetDad1
		nPProd	:= aScan(oGet:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
	Else
		oGet 	:= oGetDad2 
		nPProd	:= aScan(oGet:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
	EndIf
	
		For nLin := 1 to Len(oGet:aCols)
		
			If lProd .OR. nProd > 0
				If!aTail(oGet:aCols[nLin])
					If Empty(oGet:aCols[nLin,nPProd])
						nProd ++
			   		Else
						lProd := .F.	
			   		EndIf
	   			EndIf
	    	EndIf
	    
	    Next nLin
		
	nUsado	:= Len(oGet:aHeader)	
	
	For nCol := 1 to Len(oGet:aHeader)
	    
		If	X3Obrigat(oGet:aHeader[nCol,2])
	
	  		For nLin := 1 to Len(oGet:aCols)				
							
				If Empty( oGet:aCols[nLin,nCol] ) .AND. ( !oGet:lNewLine ) .AND. ( !Empty(oGet:aCols[nLin,nPProd]) ) 	.AND. ( !oGet:aCols[nLin,nUsado+1] )
				   
					MsgAlert(STR0048 + AllTrim(RetTitle(oGet:aHeader[nCol,2])) +; //"Campo obrigatorio nao preenchido: "
						STR0049 + If( nJ == 1, STR0002, STR0003 )) //" - Aba "
					lRetorno	:= .F.
					Exit                
					
				Endif 			
			
			Next nLin
				
		Endif 
	    
	   	If !lRetorno
		   	Exit
		EndIf
								    
	Next nCol	
	
Next nJ

If lProd
	Aviso(STR0069,STR0087,{STR0065},2) //"Atencao !"##"Produto ou Acessorio devem ser preenchidos na proposta !"##"Ok"
	lRetorno := .F.
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida os itens quanto a sua configuracao dentro do contrato ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno .AND. GetRpoRelease("R5") .AND. M->ADY_TPCONT $ "23"
	If ExistBlock("FT600VTC")
		lRetorno := ExecBlock( "FT600VTC", .F.,.F., {M->ADY_TPCONT} )
	Else
		lRetorno := A600CntOk(oGetDad1,oGetDad2, M->ADY_TPCONT) 
	Endif
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se existir o ponto de entrada para validacao por parte do usuario³
//³aciona o ponto.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lRetorno .AND. lFt600Tok
	uRetPE	:= U_Ft600TOk(oGetDad1,oGetDad2)
	If ValType(uRetPE) == "L"
		lRetorno := uRetPE
	EndIf
EndIf

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    |Fat310ITem  ºAutor ³Vendas CRM           º Data ³ 21/02/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Inclui na primeira linha do acols o numero do item 		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1 - Elemento do aCols                                   º±±
±±º          ³ExpA2 - Elemento do aHeader                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Apontamento                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fat600Item(aCols,aHeader)

Local nX   := 0

If INCLUI .AND. ((nX := aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})) > 0)
	aCols[1,nX] := "01"
EndIf  

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Categoria³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Aciona rotina de caterorio e selecao de produto (FATA610)	 ³±±
±±³			 ³ e preenhe a proposta com os produtos selecionados			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aProdSel - Array contendo os produtos selecionados			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cOportunida 	- Numero da oportunidade de venda				 ³±±
±±³			 ³ oGetItens  	- Objeto dos itens (produtos)					 ³±±
±±³			 ³ cTabPrc 		- Codigo da tabela de preco						 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      
Static Function A600Categoria(	cOportunida	, cTabPrc	, oGetDad1	, oGetDad2	,;
								oLisDad1	, oLisDad2	, aCOTot	, aCronoFin	,;
								aProdSel	)

Local nPos			:= 0	//Conteudo zero sera substituido pela posicao do campo na FieldGet
Local nC		 	:= 0	//Usado no FOR/NEXT
Local nI		 	:= 0	//Usado no FOR/NEXT
Local cMoedaPr 		:= "1"
Local lF600CAT		:= FindFunction("U_FT600CAT")  //Ponto de entrada para tratar os produtos que sao selecionados atraves da categoria de produtos
Local nValor		:= 0
Local lCalc			:= .F.
Local cItemProd		:= "01"
Local nUsado 		:= 0
Local oGet
Local nPosPrd		:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_PRODUT" } )
Local nPosQtd		:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_QTDVEN" } )
Local nPosPrc		:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_PRCVEN" } )
Local nPosIte		:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_ITEM"   } )
Local nPosVlt		:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_TOTAL"   } )
Local nPosVlDes	:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_VALDES"   } )
Local nLinAtu		:= 0   
Local cItemPai		:= ""
Local lFt600Sel		:= ExistBlock("FT600SEL")
Local nPrcVen		:= 0
Local nValDes		:= 0
Local nVlTotal		:= 0  
Local lRelease    := FtRelease("R7")

// Criado ponto de entrada para usuario montar sua propria rotina de categoria de produtos retornando um array com os produtos/acessorios. 
// Documentar como o array devera ser retornado.
Local lFt600MCPrd 	:= ExistBlock("FT600MCPRD")
Local lFt600CpVar 	:= ExistBlock("FT600CPVAR")
Local cCondPag		:= ""


If	!Empty(cOportunida) .AND. !Empty(cTabPrc)
	
	If 	aProdSel == Nil
	   	If !lFt600MCPrd	   
   			aProdSel := FATA610() //Rotina de selecao de categoria e produtos
   		Else
   			aProdSel := ExecBlock("FT600MCPRD", .F.,.F., {oGetDad1,oGetDad2} )   
   			If ValType(aProdSel) <> "A" 
   				aProdSel := {}
   			EndIf
   		EndIf
	EndIf
	 
	For nC:=1 To Len(aProdSel)
	
		If	aProdSel[nC,5] == "P"
			oGet := oGetDad1		//Produto
		Else
			oGet := oGetDad2		//Acessorio
		Endif			 
		
		nUsado	:= Len(oGet:aHeader)		
		nLinAtu	:= oGet:nAt

		If !Empty(oGet:aCols[nLinAtu][nPosPrd])
			cItemProd := Soma1(oGet:aCols[Len(oGet:aCols)][nPosIte])
			aadd( oGet:aCols , Array(nUsado+1) )
			nACols := Len(oGet:aCols)
		Else
			nACols := nLinAtu  
			cItemProd := oGet:aCols[nACols][nPosIte]
		Endif
		
		nPos   := 0
		nValor := 0
		
		If aProdSel[nC,5] == "P"
			cItemPai	:= cItemProd 
		EndIf
		
		dbSelectArea("DA1")
		dbSetOrder(1)
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		dbSeek(xFilial("SB1")+aProdSel[nC,1])
	
		For nI := 1 To Len(oGet:aHeader)	
			
			Do Case  
			
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_ITEM"
					oGet:aCols[nAcols][nI] := cItemProd
	
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_PRODUT"
					oGet:aCols[nAcols][nI] := aProdSel[nC,1]
				
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_DESCRI"
					oGet:aCols[nAcols][nI] := SB1->B1_DESC
				
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_UM"
					oGet:aCols[nAcols][nI] := SB1->B1_UM
				
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_MOEDA"
					If DA1->(DbSeek(xFilial("DA1") + M->ADY_TABELA + aProdSel[nC,1])) .AND. (DA1->DA1_MOEDA <> 0 )
						oGet:aCols[nAcols][nI] := Str(DA1->DA1_MOEDA,1)
					Else
						oGet:aCols[nAcols][nI] := SB1->B1_MCUSTD
					EndIf
				     
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_CONDPG"
					
					If lFt600CpVar
						cCondPag := ExecBlock("FT600CPVAR",.F.,.F.,{"A600CATEGORIA","ADZ_CONDPG",aProdSel[nC]})
						If ValType(cCondPag) == "C" 
							oGet:aCols[nAcols][nI] := cCondPag	
						Else
					   		oGet:aCols[nAcols][nI] := A600CondPgto(M->ADY_TABELA)		
						EndIf
					Else
						oGet:aCols[nAcols][nI] := A600CondPgto(M->ADY_TABELA)
					EndIf
	
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_TES"
					If lRelease .And. !Empty("M->ADY_TES")
						oGet:aCols[nAcols][nI] := M->ADY_TES	
					Else
						oGet:aCols[nAcols][nI] := SB1->B1_TS
					EndIf
					
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_QTDVEN"
					oGet:aCols[nAcols][nI] := aProdSel[nC,6]
	
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_PRCVEN" 
				
					If	lF600CAT
						//Passa por parametro o codigo do produto
						nValor := U_FT600CAT(aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5])
						If 	ValType(nValor) <> "N"
							nValor := 0
						EndIf
					Endif  
					
					If	nValor == 0
						nValor := A600TabPreco(cTabPrc,aProdSel[nC,1])
					Endif
				
					oGet:aCols[nAcols][nI] := nValor
	
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_PRCTAB" 
				
					If	lF600CAT	//Ponto de entrada tambem acionado para o campo ADZ_PRCTAB 
						nValor := U_FT600CAT(aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5])
						If 	ValType(nValor) <> "N"
							nValor := 0
						EndIf
					Endif  
						
					If nValor == 0
						nValor := A600TabPreco(cTabPrc,aProdSel[nC,1]) 
					Endif
						
					oGet:aCols[nAcols][nI] := nValor    
					
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_TOTAL"
					oGet:aCols[nAcols][nI] := oGet:aCols[nAcols][nPosQtd]*oGet:aCols[nAcols][nPosPrc]

				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_DESCON"
					If lRelease .And. M->ADY_DESCON > 0
						oGet:aCols[nAcols][nI] := M->ADY_DESCON
						A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, nValor, aProdSel[nC,6], .T.)
						oGet:aCols[nAcols][nPosPrc] 		:= nPrcVen
						oGet:aCols[nAcols][nPosVlt]		:= nVlTotal
						oGet:aCols[nAcols][nPosVlDes] 	:= nValDes
					Else
						oGet:aCols[nAcols][nI] := CriaVar(oGet:aHeader[nI][2],.T.)	
					EndIf
				
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_VALDES"
					If lRelease .And. M->ADY_DESCON > 0 .And. nValDes > 0
						oGet:aCols[nAcols][nPosVlDes] 	:= nValDes
					Else
						oGet:aCols[nAcols][nI] := CriaVar(oGet:aHeader[nI][2],.T.)	
					EndIf
				
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_ITPAI" .AND.  aProdSel[nC,5] <> "P"
					oGet:aCols[nAcols][nI] := cItemPai
				
				Case lRelease .And. AllTrim(oGet:aHeader[nI,2]) == "ADZ_TPPROD"
					If !Empty("M->ADY_TPPROD")
						oGet:aCols[nAcols][nI] := M->ADY_TPPROD
					Else
						oGet:aCols[nAcols][nI] := CriaVar(oGet:aHeader[nI][2],.T.)	
					EndIf
				
				Case lRelease .And. AllTrim(oGet:aHeader[nI,2]) == "ADZ_LOCAL"
					If !Empty("M->ADY_LOCAL")
						oGet:aCols[nAcols][nI] := M->ADY_LOCAL
					Else
						oGet:aCols[nAcols][nI] := CriaVar(oGet:aHeader[nI][2],.T.)	
					EndIf
					
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_ALI_WT"
					oGet:aCols[nAcols][nI] := "ADZ"
	
				Case AllTrim(oGet:aHeader[nI,2]) == "ADZ_REC_WT"
					oGet:aCols[nAcols][nI] := 0
	                   
				Otherwise
					oGet:aCols[nAcols][nI] := CriaVar(oGet:aHeader[nI][2],.T.)

            EndCase

		Next nI
		
		oGet:aCols[nAcols,nUsado+1] := .F.
		
	 Next nC
	
	If lFt600Sel
		ExecBlock( "FT600SEL", .F.,.F., {oGetDad1,oGetDad2} )
	EndIf

ElseIf	Empty(cOportunida)
	MsgAlert(STR0020,STR0019) //#"Informe a oportunidade de venda !","Atencao"
	Return(.F.)
Else
	MsgAlert(STR0021,STR0019) //#"Informe a tabela de preco !","Atencao"
	Return(.F.)
Endif                                       

oGetDad1:Refresh()
oGetDad2:Refresh()

A600CroFinance() //Atualiza cronograma financeiro

A600Total()	//Atualiza total geral

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Servicos³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama rotina FATA530 (Simulacao - GPI)						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cProposta     - Numero da proposta 							³±±
±±³          ³ cOportunidade - Numero da oportunidade						³±±
±±³          ³ cTabPrc		 - Tabela de preco								³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600Servicos(cProposta,cOportunida,cTabPrc)

Local aArea			:= GetArea()
Local nPos			:= 0	//Conteudo zero sera substituido pela posicao do campo na FieldGet
Local nC		 	:= 0	//Usado no FOR/NEXT
Local nL		 	:= 0	//Usado no FOR/NEXT
Local aHeadSrv		:= {}
Local aColsSrv 		:= {}
Local nCalcula 		:= 0   //Total do item
Local nPosPrc
Local nLin 	   		:= 0 
Local nPrTab		:= 0
Local cMoedaPr 		:= "1"	//Moeda
Local nPosCond
Local nX			:= 0    
Local nPItem		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM" 		})
Local nPOrcam		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PMS" 		})
Local nPProd		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"	})
Local nPDescr		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCRI"	})
Local nPUM			:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_UM"  		})
Local nPMoeda		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_MOEDA"		})
Local nPTES			:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TES"		})
Local nPCond		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_CONDPG" 	})
Local nPQuant		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN" 	})
Local nPPrVen		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN" 	})
Local nPPrTab		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCTAB" 	})
Local nPTotal		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL" 	}) 
Local nPTProd		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_TPPROD"})
Local nPLocal		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_LOCAL"})
Local nPDescon		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_DESCON"})
Local nPValDes		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_VALDES"})
Local cProxItem		:= ""
Local cCliente		:= ""
Local cLoja	   		:= ""
Local cTipo	  		:= "2"   // Tipo de modelo a ser utilizado no simulador 2=Proposta
Local nPDel			:= Len(oGetDad1:aHeader) + 1  
Local aLinhaBco		:= aClone(oGetDad1:aCols[1]) 

Local nPrcVen		:= 0 
Local nValDes		:= 0
Local nVlTotal		:= 0
Local lRelease    	:= FtRelease("R7")  

// Variaveis criadas para adequacoes do fata600 do TDI com o do padrao.
Local lNewSHoras 	:= ( AF1->(FieldPos("AF1_VERSAO")) > 0 .AND. ADZ->(FieldPos("ADZ_PMSVER")) > 0 ) // Variavel que controla se o novo simulador de horas esta implantado.
Local nPmsVer		:= 0
Local aRet 			:= {}  
Local cAF1Seek		:= ""
Local cVerPms		:= ""
Local lDelAcols		:= .F.   
Local lFt600CpVar 	:= ExistBlock("FT600CPVAR")
		
If lNewSHoras
	nPmsVer	:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PMSVER" })
Endif

If M->ADY_ENTIDA == "1"
	cCliente	:= M->ADY_CODIGO
	cLoja		:= M->ADY_LOJA
EndIf

If	!Empty(cOportunida) .And. !Empty(cTabPrc)
	
	aRet := FATA530B(3,cProposta)
	
	If aRet[1]
		
		If !lNewSHoras
			AF1->(dbSetOrder(4))
			cAF1Seek := cProposta+cTipo
		Else
			AF1->(dbSetOrder(10))
			cAF1Seek := cProposta+aRet[2]+aRet[3]
		EndIf
		
		If AF1->(dbSeek(xFilial("AF1")+cAF1Seek))
			If 	lNewSHoras
				cVerPms := AF1->AF1_VERSAO
			EndIf
			Ft530Prod(@aHeadSrv,@aColsSrv,AF1->AF1_ORCAME,,cVerPms)
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga itens deletados do orcamento do PMS na Proposta³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nX := 1 to Len(oGetDad1:aCols)
			
			If !lNewSHoras
				If oGetDad1:aCols[nX][nPOrcam] == AF1->AF1_ORCAME
					lDelAcols := .T.
				EndIf
			Else
				If oGetDad1:aCols[nX][nPOrcam] == AF1->AF1_ORCAME .AND. oGetDad1:aCols[nX][nPmsVer] == AF1->AF1_VERSAO
					lDelAcols := .T.
				EndIf
			EndIf
			
			If lDelAcols
				oGetDad1:aCols[nX][nPDel] := (aScan(aColsSrv,{|x| AllTrim(x[1]) == AllTrim(oGetDad1:aCols[nX][nPProd])}) == 0)
			EndIf
			
			lDelAcols := .F.
			
		Next nX
		
		If	Len(aColsSrv)>0
			
			nLin 		:= Len(oGetDad1:aCols)
			cProxItem	:= oGetDad1:aCols[nLin][nPItem]
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Limpa a linha de referencia³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nC := 1 to Len(oGetDad1:aHeader)
				If ("ALI_WT" $ oGetDad1:aHeader[nC][2])
					Loop
				ElseIf ("REC_WT" $ oGetDad1:aHeader[nC][2])
					aLinhaBco[nC] := 0
				Else
					aLinhaBco[nC] := Criavar(oGetDad1:aHeader[nC][2],.T.)
				EndIf
			Next nC
			
			aLinhaBco[Len(aLinhaBco)] := .F.
			
			DbSelectArea("DA1")
			DbSetOrder(1)
			
			DbSelectArea("SB1")
			DbSetOrder(1)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui os produtos contidos no simulador de horas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nC := 1 To Len(aColsSrv)
				
				SB1->(dbSeek(xFilial("SB1")+aColsSrv[nC,1])) 
							
				If DA1->(DbSeek(xFilial("DA1") + M->ADY_TABELA + aColsSrv[nC,1])) .AND. (DA1->DA1_MOEDA <> 0 )
					cMoedaPr := Str(DA1->DA1_MOEDA,1)
				ElseIf Val(SB1->B1_MCUSTD) <> 0
					cMoedaPr := Alltrim(Str(Val(SB1->B1_MCUSTD)))
				Endif
				
				nPrTab	:= MaTabPrVen(cTabPrc,aColsSrv[nC,1],aColsSrv[nC,4],cCliente,cLoja,Val(cMoedaPr))
				nPos 	:= aScan(oGetDad1:aCols,{|x|AllTrim(x[nPProd]) == AllTrim(aColsSrv[nC,1]) })
				
				If lFt600CpVar
					cMoedaPr := ExecBlock("FT600CPVAR",.F.,.F.,{"A600SERVICOS","ADZ_MOEDA",oGetDad1,oGetDad2,aHeadSrv,aColsSrv,nC})
					If ValType(cMoedaPr) <> "C"
						If DA1->(DbSeek(xFilial("DA1") + M->ADY_TABELA + aColsSrv[nC,1])) .AND. (DA1->DA1_MOEDA <> 0 )
							cMoedaPr := Str(DA1->DA1_MOEDA,1)
						ElseIf Val(SB1->B1_MCUSTD) <> 0
							cMoedaPr := Alltrim(Str(Val(SB1->B1_MCUSTD)))
						Endif	
					EndIf
					
					nPrTab := ExecBlock("FT600CPVAR",.F.,.F.,{"A600SERVICOS","ADZ_PRCTAB",oGetDad1,oGetDad2,aHeadSrv,aColsSrv,nC} )	
					If ValType(nPrTab) <> "N"  
						nPrTab	:= MaTabPrVen(cTabPrc,aColsSrv[nC,1],aColsSrv[nC,4],cCliente,cLoja,Val(cMoedaPr))
					EndIf
				EndIf
				
				If nPos == 0
					
					If !Empty(oGetDad1:aCols[nLin][nPProd])
						AAdd(oGetDad1:aCols,aClone(aLinhaBco))
						cProxItem := Soma1(cProxItem)
						oGetDad1:aCols[Len(oGetDad1:aCols)][nPItem] := cProxItem
					Endif
					
					nLin	:= Len(oGetDad1:aCols)
					oGetDad1:GoTo(nLin)
					oGetDad1:aCols[nLin][Len(oGetDad1:aCols[nLin])] := .F.
					nCalcula := 0
					
					oGetDad1:aCols[nLin][nPProd]	:= aColsSrv[nC,1]							//Codigo do produto
					oGetDad1:aCols[nLin][nPDescr]	:= aColsSrv[nC,2]							//Descricao
					oGetDad1:aCols[nLin][nPUM] 		:= aColsSrv[nC,3]							//Unidade de medida
					oGetDad1:aCols[nLin][nPMoeda] 	:= cMoedaPr									//Moeda
					
					
					If lRelease .And. !Empty("M->ADY_TES")														//TES
						oGetDad1:aCols[nLin][nPTES] := M->ADY_TES
					Else
						oGetDad1:aCols[nLin][nPTES] 	:= SB1->B1_TS
					EndIf
					
					oGetDad1:aCols[nLin][nPCond] 	:= A600CondPgto(M->ADY_TABELA)				//Condicao de pagamento
					oGetDad1:aCols[nLin][nPQuant] 	:= aColsSrv[nC,4]							//Quantidade
					oGetDad1:aCols[nLin][nPPrTab] 	:= nPrTab									//Preco de venda (tabela de preco)
					oGetDad1:aCols[nLin][nPOrcam] 	:= AF1->AF1_ORCAME					  		//Orcamento PMS.
					
					If lNewSHoras
						oGetDad1:aCols[nLin][nPmsVer] := AF1->AF1_VERSAO					  	// Versao do Orcamento PMS.
					Endif 	
					
					If lRelease .And. M->ADY_DESCON > 0
						oGetDad1:aCols[nLin][nPDescon] := M->ADY_DESCON
						A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, nPrTab, aColsSrv[nC,4], .T.)
						oGetDad1:aCols[nLin][nPPrVen] 		:= nPrcVen
						oGetDad1:aCols[nLin][nPTotal]		:= nVlTotal
						oGetDad1:aCols[nLin][nPValDes] 		:= nValDes
					Else
						oGetDad1:aCols[nLin][nPPrVen] 	:= nPrTab									//Preco de venda
						oGetDad1:aCols[nLin][nPTotal] 	:= aColsSrv[nC,4] * nPrTab			  		//Valor total
					EndIf
					
					If lRelease .And. !Empty("M->ADY_TPPROD")
						oGetDad1:aCols[nLin][nPTProd]	:= M->ADY_TPPROD
					EndIf
					If lRelease .And. !Empty("M->ADY_LOCAL")
						oGetDad1:aCols[nLin][nPLocal]	:= M->ADY_LOCAL
					EndIf
					
				Else
					
					nLin	:= nPos
					oGetDad1:GoTo(nLin)
					
					oGetDad1:aCols[nLin][nPQuant] 	:= aColsSrv[nC,4]							//Quantidade
					oGetDad1:aCols[nLin][nPPrVen] 	:= nPrTab									//Preco de venda
					oGetDad1:aCols[nLin][nPPrTab] 	:= nPrTab									//Preco de venda (tabela de preco)
					oGetDad1:aCols[nLin][nPTotal] 	:= aColsSrv[nC,4] * nPrTab			  		//Valor total
					oGetDad1:aCols[nLin][nPOrcam] 	:= AF1->AF1_ORCAME					  		//Orcamento PMS.
				
					If lNewSHoras
						oGetDad1:aCols[nLin][nPmsVer] := AF1->AF1_VERSAO					  	// Versao do Orcamento PMS.
					Endif 	
								
				Endif
				
			Next nC
			
			oGetDad1:lNewLine:=.F.
			oGetDad1:Refresh()
			oGetDad1:GoTo(1)
			
			A600CroFinance() 	//Atualiza cronograma financeiro
			A600Total()			//Atualiza total geral
			
		Endif
		
	Else
		
		If lNewSHoras .AND. aRet[4]
			AF1->(DbSetOrder(9)) //AF1_FILIAL+AF1_ORCAME+AF1_VERSAO
			If AF1->(DbSeek(xFilial("AF1")+aRet[2]+aRet[3]))
				FTAExcAF1(Nil,AF1->(Recno()))
			EndIf	
		EndIf               
		
	Endif
	
ElseIf	Empty(cOportunida)
	MsgAlert(STR0020,STR0019) //#"Informe a oportunidade de venda !","Atencao"
	Return(.F.)
Else
	MsgAlert(STR0021,STR0019) //#"Informe a tabela de preco !","Atencao"
	Return(.F.)
Endif

oGetDad1:Refresh()

RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600CondPgto ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche a condicao de pagamento do produto					 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cCondPg - Condicao de pagamento                             	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/      

Function A600CondPgto(cTabPrc)

Local cCondPg		:= SuperGetMV("MV_INICOND",,"") //Condicao de pagamento
Local cEntidade	:= M->ADY_ENTIDA 
Local cCodEnt		:= M->ADY_CODIGO
Local cLojEnt		:= M->ADY_LOJA
Local lRelease   	:= FtRelease("R7")

If	Empty(cCondPg)

	dbSelectArea("DA0")
	dbSetOrder(1)
	If	dbSeek(xFilial("DA0")+cTabPrc) .AND. !Empty(DA0->DA0_CONDPG)
		cCondPg := DA0->DA0_CONDPG
		lCondPgTab := .T.
	Else
		If lRelease .And. !Empty("M->ADY_CONDPG")
			cCondPg := M->ADY_CONDPG	
		Else
			If SubsTr(cEntidade,1) == "1" //1=Cliente / 2=Prospect
				dbSelectArea("SA1") 
				dbSetOrder(1)
				If	dbSeek(xFilial("SA1")+cCodEnt+cLojEnt)
					cCondPg := SA1->A1_COND
				Else
					dbSelectArea("SE4")
					dbSetOrder(1)
					dbGotop()
					cCondPg := SE4->E4_CODIGO
				Endif
			Else		
				dbSelectArea("SE4")
				dbSetOrder(1)
				dbGotop()
				cCondPg := SE4->E4_CODIGO
			Endif
		EndIf 		
	Endif 
	
Endif	

Return(cCondPg)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600CroFinance³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cronograma financeiro										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600CroFinance()

Local aArea			:= GetArea()
Local aVencto 		:= {}
Local aCronoAtu		:= {}
Local nC			:= 0
Local nA			:= 0
Local nS			:= 0
Local nI			:= 0
Local nPosData		:= 0
Local cTipoPar		:= SuperGetMv("MV_1DUP")
Local cSequencia    := " "
Local nPosProd 		:= aScan( oGetDad1:aHeader, { |x| Alltrim(x[2]) == "ADZ_PRODUT" } )
Local nPosTot 		:= aScan( oGetDad1:aHeader, { |x| Alltrim(x[2]) == "ADZ_TOTAL" } )
Local nPosCond 		:= aScan( oGetDad1:aHeader, { |x| Alltrim(x[2]) == "ADZ_CONDPG" } )
Local nPos1Venc		:= aScan( oGetDad1:aHeader, { |x| Alltrim(x[2]) == "ADZ_DT1VEN" } )
Local nRegFld1		:= Len(oGetDad1:aCols)+Len(oGetDad2:aCols)
Local aProdutos		:= {}
Local lFT600CRO		:= ExistBlock("FT600CRO") //Ponto de entrada para filtrar produtos a serem considerados no Cronograma Financeiro
Local lAdCronograma	:= .T.   
                  
// Variaveis criadas
Local lFt600CroVe 	:= ExistBlock("FT600CRVEN")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sempre limpa o cronograma financeiro para refazer o processo e garantir a integridade das informacoes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Len(aCronoFin)>0
	For nC:=1 To Len(aCronoFin)
		Adel(aCronoFin,1)
		ASize(aCronoFin,Len(aCronoFin)-1)
	Next nC
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa produto a produto e valida a existencia de parcelas ³
//³com o mesmo vencimento havendo soma o valor do produto na     ³
//³parcela, caso contrario cria uma nova parcela.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aProdutos,A600Pack(oGetDad1:aCols,.T.)) //Produto(s)
aAdd(aProdutos,A600Pack(oGetDad2:aCols,.T.)) //Acessorio(s) 

For nS:=1 TO Len(aProdutos)	//Folder Produto(s)
	
	For nI:=1 To Len(aProdutos[nS])
		
		lAdCronograma := .T.
		
		DbSelectArea("SE4")
		DbSetOrder(1)
		IF	dbSeek(xFilial("SE4")+aProdutos[nS][nI][nPosCond])
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada para tratar produtos a serem considerados no Cronograma³
			//³ Financeiro.																³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	lFT600CRO
				lAdCronograma := ExecBlock("FT600CRO",.F.,.F.,{ aProdutos[nS][nI][nPosProd], oGetDad1, oGetDad2, nS, nI, oFolder:nOption } )
				If 	ValType(lAdCronograma) <> "L"
					lAdCronograma := .F.
				EndIf
			Endif
		
			If	E4_TIPO <> "9" .AND. lAdCronograma
					
				If lFt600CroVe
					aVencto := ExecBlock("FT600CRVEN",.F.,.F.,{aProdutos[nS][nI][nPosTot],aProdutos[nS][nI][nPosCond], aProdutos[nS][nI][nPos1Venc]})
					If ValType(aVencto) <> "A"
			  			aVencto := {}
			    	EndIf
				EndIf
			      	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza cronograma financeiro para condicao diferente do tipo 9³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lFt600CroVe  
			   		aVencto := Condicao(aProdutos[nS][nI][nPosTot],aProdutos[nS][nI][nPosCond],0,dDatabase,0)
			    EndIf
			
				For nA:=1 To Len(aVencto)
					// -> Verificar se esse item com Eduardo Gomes se vai causar impacto no TDI. 
					If	!Empty(aProdutos[nS][nI][nPos1Venc]) .AND. aProdutos[nS][nI][nPos1Venc] <> dDataBase .AND. nA == 1
						aVencto[nA,1] := aProdutos[nS][nI][nPos1Venc]
					Endif
					
					// Tratamento para evitar de cair o vencimento nos finais de semana.
					aVencto[nA,1] := DataValida(aVencto[nA,1])
					
					nPosData := aScan( aCronoAtu, { |x| x[1] == aVencto[nA,1] } )
					
					If	nPosData == 0
						Aadd(aCronoAtu,{aVencto[nA,1],aVencto[nA,2]})
					Else
						aCronoAtu[nPosData,2] += aVencto[nA,2]
					Endif
					
				Next nA
				
			Endif
			
		Endif			
		
	Next nI
	
Next nS

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza cronograma financeiro para condicao de pagamento tipo 9³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	Len(aTipo09)>0 
	
	For nA:=1 To Len(aTipo09)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para tratar produtos a serem considerados no Cronograma³
		//³ Financeiro.																³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	lFT600CRO
			lAdCronograma := ExecBlock("FT600CRO" , .F., .F.,{aTipo09[nA,1], oGetDad1, oGetDad2, nS, nI, oFolder:nOption }  ) 
			If 	ValType(lAdCronograma) <> "L"
				lAdCronograma := .F.
			EndIf
		Endif

		If	lAdCronograma             
			    
			// Tratamento para evitar de cair o vencimento nos finais de semana.
			aTipo09[nA,2] := Datavalida(aTipo09[nA,2])
					
			If	Len(aCronoAtu)>0
				nPosData := aScan( aCronoAtu, { |x| x[1] == aTipo09[nA,2] } )
			Else 
				nPosData := 0
			Endif 					
					
			If	nPosData == 0
				aadd(aCronoAtu,{aTipo09[nA,2],aTipo09[nA,3]})
			Else
				aCronoAtu[nPosData,2] += aTipo09[nA,3]
			Endif 		
			
		Endif 			
			
	Next nA
		
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata o iniciador da parcela inicial ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	cTipoPar == "A"
	cSequencia	:= "9"
Else 
	cSequencia	:= "0"
Endif		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena as parcelas pela data de vencimento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCronoAtu := ASort(aCronoAtu,,,{|parc1,parc2|parc1[1]<parc2[1]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza cronograma financeiro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nC:=1 To Len(aCronoAtu)

	cSequencia := Soma1(cSequencia)

	If	nC == 1
		aadd(aCronoFin,{"",CtoD(Space(8)),0})
		aCronoFin[nC,1] := Substr(cSequencia,1,1)
		aCronoFin[nC,2] := aCronoAtu[nC,1]
		aCronoFin[nC,3] := aCronoAtu[nC,2]
	Else
		AAdd(aCronoFin,{SubStr(cSequencia,1,1),aCronoAtu[nC,1],aCronoAtu[nC,2]}) 
	Endif 
	
	If cSequencia == "Z"
		cSequencia := "0"
	Endif
	
Next nC

oLisDad1:Refresh()

RestArea(aArea)   

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MenuDef     ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do aRotina (Menu funcional)                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina                                                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
     
Private aRotina := {	{ STR0022	,"AxPesqui"		,0,1,0,.F.},; //"Pesquisar"
						{ STR0023	,"A600Mnt"			,0,2,,.T.},;  //"Visualizar"
						{ STR0024	,"A600Mnt"			,0,3,,.T.},;  //"Incluir"
						{ STR0025	,"A600Mnt"			,0,4,,.T.},;  //"Alterar"
						{ STR0026	,"A600Impr"		,0,5,,.T.},;  //"Impressao"
						{ STR0027 	,"A600Lgd"			,0,2,,.T.},;	//Legenda
						{ STR0190  ,"A300MontCo"		,0,6,,.T.},; //"Comparar Prop"
						{ STR0191	,"A600Mnt"			,0,9,,.T.} }  //"Copiar"

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Lgd     ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe legendas existentes para a proposta comercial			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. (Verdadeiro)                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600Lgd() //Mudar o nome para A600Legenda apos desabilitar a FATA600

Local aCores := {	{ 'ENABLE'    , STR0028 },; //"Proposta em aberto"
					{ 'DISABLE'   , STR0029 },; //"Proposta fechada"
					{ 'BR_PRETO'  , STR0030 },; //"Proposta cancelada"	
					{ 'BR_AMARELO', STR0031 },; //"Proposta não aprovada"
					{ 'BR_MARROM' , STR0033 }}  //"Proposta bloqueada"
					
Local lFT600LEG := ExistBlock("FT600LEG") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada para alterar cores da legenda    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lFT600LEG
	aCoresNew := ExecBlock("FT600LEG",.F.,.F.,{aCores})
	If ValType( aCoresNew ) == "A"
		aCores := aClone(aCoresNew)
	EndIf
Endif
					
BrwLegenda(cCadastro,STR0034,aCores)
	
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600LOk	  ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da linha                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. (Verdadeiro)                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600LOk()
Local lReturn := .T.

If 	ExistBlock( "FT600LOK" ) 
	lReturn := ExecBlock( "FT600LOK", .F.,.F. ) 
EndIf 	 
	   
Return(lReturn)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Total	  ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Totalizacao da ´proposta                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum		                                            	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600Total(nGet)

Local nT1
Local nT2
Local nD
Local nPosTot 	:= aScan( oGetDad1:aHeader, { |x| Alltrim(x[2]) == "ADZ_TOTAL" } )
Local nPMoedaP	:= aScan( oGetDad1:aHeader, { |x| AllTrim(x[2]) == "ADZ_MOEDA"	} )
Local nPMoedaA	:= aScan( oGetDad2:aHeader, { |x| AllTrim(x[2]) == "ADZ_MOEDA"	} )
Local nTotProd	:= 0
Local nTotAces	:= 0
Local nTotPros	:= 0   
Local lFt600Tot := ExistBlock("FT600TOT")
Local aRetPE	:= {}
Local cVar		:= AllTrim(ReadVar())
Default nGet := 2     

For nT1:=1 To Len(oGetDad1:aCols)
	If !aTail(oGetDad1:aCols[nT1])
		nMoed := IIF(nGet==1,Val(IIf("ADZ_MOEDA"$cVar .And. oGetDad1:nAT == nT1,M->ADZ_MOEDA,oGetDad1:aCols[nT1,nPMoedaP])),Val(oGetDad1:aCols[nT1,nPMoedaP]))
		If oGetDad1:aCols[nT1,nPosTot] > 0
			nTotPdM := xMoeda(oGetDad1:aCols[nT1,nPosTot], nMoed, 1, dDataBase)
		Else
			nTotPdM := oGetDad1:aCols[nT1,nPosTot]
		EndIf
		nTotProd += nTotPdM
	EndIf
Next nT1
       
For nT2:=1 To Len(oGetDad2:aCols)
	If !aTail(oGetDad2:aCols[nT2])
		nMoed := IIF(nGet==2,Val(IIf("ADZ_MOEDA"$cVar.And. oGetDad2:nAT == nT2,M->ADZ_MOEDA,oGetDad2:aCols[nT2,nPMoedaA])),Val(oGetDad2:aCols[nT2,nPMoedaA]))
		If oGetDad2:aCols[nT2,nPosTot] > 0
			nTotPdA := xMoeda(oGetDad2:aCols[nT2,nPosTot], nMoed, 1, dDataBase)
		Else
			nTotPdA := oGetDad2:aCols[nT2,nPosTot]
		EndIf
		nTotAces += nTotPdA
	EndIf
Next nT2

nTotPros := (nTotProd+nTotAces)

For nD:=1 To Len(aCOTot)
	Adel(aCOTot,1)
	ASize(aCOTot,Len(aCOTot)-1)
Next nD

aadd(aCOTot ,{STR0038	,nTotProd })	//"Total Geral de Produtos:"
aadd(aCOTot ,{STR0039	,nTotAces })	//"Total Geral de Acessorios:"
aadd(aCOTot ,{Replicate("-",120) , })
aadd(aCOTot ,{STR0040	,nTotPros })	//"Total Geral da Proposta:" 

If lFt600Tot
	aRetPE := ExecBlock("FT600TOT",.F.,.F.,{oGetDad1, oGetDad2, aCOTot, oFolder } )
	If ValType(aRetPE) == "A"
		aCOTot := aClone(aRetPE)
	EndIf
EndIf

oLisDad2:Refresh()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600DescEntºAutor  ³Vendas CRM         º Data ³  07/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a descricao da entidade                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A600DescEnt(cTipoEnt, cCodEnt, cLojEnt)

Local aArea 	:= GetArea()
Local cNomeEnt	:= Space(TamSX3("ADY_DESENT")[1])

iF	cTipoEnt == "1" //Cliente
 	dbSelectArea("SA1")
 	dbSetOrder(1)
 	If	dbSeek(xFilial("SA1") + cCodEnt + cLojEnt)
 		cNomeEnt := SA1->A1_NOME
 	Endif
Else 
 	dbSelectArea("SUS") 
 	dbSetOrder(1)
 	If	dbSeek(xFilial("SUS") + cCodEnt + cLojEnt)
 		cNomeEnt := SUS->US_NOME
 	Endif
Endif

RestArea(aArea)

Return(cNomeEnt)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600Fok   ºAutor  ³Vendas CRM          º Data ³  03/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o campo digitado e preenche informacoes no aCols.    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A600Fok(nGet)

Local aArea		:= GetArea()
Local lRet		:= .T.
Local cVar		:= AllTrim(ReadVar())    
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local nTamProd	:= TamSX3("ADZ_PRODUT")[1]
Local nPDesc	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCRI"	})
Local nPUm		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_UM"		})
Local nPTES		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_TES"	})
Local nPMoeda	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_MOEDA"	})
Local nPTotal	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL"	})
Local nPQtVen	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"	})
Local nPPrVen	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN"	})
Local nPPrTab	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCTAB"	})
Local nPPrDesc	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCON"	})
Local nPVlDesc	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_VALDES"	})
Local nPProd	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"	})
Local nPItem	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"	})
Local nPItPai	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_ITPAI"	})
Local nPCond	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_CONDPG"	})
Local nPrdAloc	:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRDALO"	})
Local nPCodVis	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_CODVIS"})
Local nPItemVi	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEMVI"})
Local nPTProd	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_TPPROD"})
Local nPLocal	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_LOCAL"})
Local nPrcPE	:= 0
Local nQuant	:= 0
Local nPrDesc	:= 0
Local nValUnit	:= 0
Local nItemT9	:= 0  
Local nX		:= 0
Local cCodVis	:= If(nPCodVis > 0,aCols[N][nPCodVis],"")
Local cItemVi	:= If(nPItemVi > 0,aCols[N][nPItemVi],"")
Local bTotal	:= Nil 
Local cCliente	:= ""
Local cLoja		:= "" 
Local lAtuTot	:= .T.  
Local lFT600JRS	:= ExistBlock("FT600JRS")  
Local aPrdSel	:= {}
Local lFT600Qtd	:= FindFunction("U_FT600QTD")
Local lFT600Prd	:= FindFunction("U_FT600PRD")
Local lRelease   	:= FtRelease("R7")   

//Variaveis Criadas
Local nQtdProd 	 	:= 1
Local nPrcVenda		:= 0
Local lFt600CpVar		:= ExistBlock("FT600CPVAR") 
Local lFT600Prc	 	:= ExistBlock("FT600PRC")   
Local lFt600Cpg	 	:= ExistBlock("FT600CPG")
Local lFT600DtVd1		:= ExistBlock("FT600DTVD1")
Local nPercDesc	 	:= 0	
Local nValDesc	 	:= 0
Local lFT600COL1		:= ExistBlock("FT600COL1")
Local lHasOrcSer  := ( nGet == 1 .And. lOrcServico .And. IsItOrcServ( aCols[n][nPItem] ) )

If lFt600CpVar
  	nQtdProd := ExecBlock("FT600CPVAR",.F.,.F.,{"A600FOK","ADZ_QTDVEN",oGetDad1,oGetDad2,aHeader,aCols,n})
 	If ValType(nQtdProd) <> "N" 
		nQtdProd := 1
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nao valida linha deletada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aTail(aCols[N])
	lRet := .F.
EndIf

If M->ADY_ENTIDA == "1"
	cCliente	:= M->ADY_CODIGO
	cLoja		:= M->ADY_LOJA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fórmula para o cálculo do total:                      ³
//³Quantidade * Preço unitário                           ³
//³Fórmula para o cálculo do preço unitário:             ³
//³Preço de tabela - (Valor total de desconto/Quantidade)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bTotal		:= {| nQtd, nUnit	, nDecs				| Round(nQtd * nUnit,nDecs) }
bPrUnit		:= {| nQtd, nPrTab	, nValDesc	, nDecs	| Round(nPrTab - (nValDesc/nQtd),nDecs) }

If lRet .AND. !Empty(cCodVis) .AND. !Empty(cItemVi) .AND. (cVar == "M->ADZ_PRODUT" .OR. cVar == "M->ADZ_QTDVEN")             
	DbSelectArea("AAU")
	DbSetOrder(1)
	If dbSeek(xFilial("AAU")+cCodVis+cItemVi)
		If AllTrim(AAU->AAU_OBRIG) == "1"
			lRet 	:= .F.
			lAtuTot := .F.
			MsgAlert(STR0178,STR0096) //"Este Item não pode ser Alterado pois é um produto Obrigatório" ,Atenção!
		EndIf
	EndIf	
EndIf

If lRet 
	
	Do case
	
		//ÚÄÄÄÄÄÄÄ¿
		//³Produto³
		//ÀÄÄÄÄÄÄÄÙ
		Case lRet .AND. cVar == "M->ADZ_PRODUT"
			
			If Empty(M->ADY_TABELA)
				lRet := .F.
				MsgStop(STR0021,STR0019) //"Informe a tabela de preço"###"Atenção"
			ElseIf lHasOrcSer .And. !GetMv('MV_GSORCPR', ,.F.)
				lRet := .F.
				Help(,,'ALTORCSER01',, STR0197 + CRLF + ; // 'Não é permitido alterar o produto referência do Orçamento de Serviços na Proposta'
									   STR0198, 1,0) // 'Faça a alteração no Orçamento de Serviços'
			EndIf		
			
			If lRet
			
				If	lFT600PRD
					lRet := U_FT600PRD(@oGetDad1,@oGetDad2,@oFolder)
					If	ValType(lRet) <> "L"
						lRet := .F.
					EndIf
				EndIf		
			    
				If lRet     
				
					DbSelectArea("DA1")
					DbSetOrder(1)
					
					DbSelectArea("SB1")
					DbSetOrder(1)
			
					If DbSeek(xFilial("SB1")+M->ADZ_PRODUT)
						
						If nPrdAloc > 0
							aCols[n][nPrdAloc] := "2"
						EndIf
						
						//Se trocar de produto, limpa o acols para reaproveitar a linha
						If (nGet == 1) .AND. (AllTrim(M->ADZ_PRODUT) <> AllTrim(aCols[N][nPProd]))
							aPrdSel	 := A600Prd(M->ADZ_PRODUT,nQtdProd) 			
						EndIf
						
						If (Len(aPrdSel) > 1)
							
							lAtuTot	:= .F. 
							
							//Se o produto pai modificado continha filhos, apaga-os
							If aScan(oGetDad2:aCols,{|x|x[nPItPai] == aCols[N][nPItem]}) > 0
								For nX := 1 to Len(oGetDad2:aCols)
									If oGetDad2:aCols[nX][nPItPai] == aCols[N][nPItem]
										oGetDad2:aCols[nX][Len(oGetDad2:aCols[nX])] := .T.
									EndIf
								Next nX
							EndIf
							
							A600Categoria(	M->ADY_OPORTU	, M->ADY_TABELA	, oGetDad1	, oGetDad2	,;
											oLisDad1		, oLisDad2 		, aCOTot	, aCronoFin	,;
											aPrdSel   		)
								
						Else
							
							aCols[N][nPDesc]	:= SB1->B1_DESC
							aCols[N][nPUm]		:= SB1->B1_UM
							If lRelease .And. !Empty("M->ADY_CONDPG")
								aCols[N][nPCond] := A600CondPgto(M->ADY_TABELA)
							EndIf
							If lRelease .And.  !Empty("M->ADY_TES")
								aCols[N][nPTES]		:= M->ADY_TES
							Else
								aCols[N][nPTES]		:= SB1->B1_TS  
							EndIf
							
							If DA1->(DbSeek(xFilial("DA1") + M->ADY_TABELA + M->ADZ_PRODUT)) .AND. (DA1->DA1_MOEDA <> 0)
								aCols[N][nPMoeda]	:= Str(DA1->DA1_MOEDA,1)
							Else
								If SB1->(FieldPos("B1_MOEDA")) > 0
									aCols[N][nPMoeda]	:= Str(SB1->B1_MOEDA,1)
								EndIf
							EndIf
							
							aCols[N][nPQtVen]	:= nQtdProd
							
							nPrcVenda := MaTabPrVen(M->ADY_TABELA,M->ADZ_PRODUT,aCols[N][nPQtVen],cCliente,cLoja,Val(aCols[N][nPMoeda]))
							
							If lFt600CpVar
								nPrcVenda := ExecBlock("FT600CPVAR",.F.,.F.,{"A600FOK","ADZ_PRCVEN",oGetDad1,oGetDad2,aHeader,aCols,n} )
								If ValType(nPrcVenda) <> "N"
									nPrcVenda := MaTabPrVen(M->ADY_TABELA,M->ADZ_PRODUT,aCols[N][nPQtVen],cCliente,cLoja,Val(aCols[N][nPMoeda]))
								EndIf 
								
								aCols[N][nPPrVen]	:= nPrcVenda
								
							Else
							
								aCols[N][nPPrVen]	:= nPrcVenda
								aCols[N][nPPrTab]	:= aCols[N][nPPrVen]
								aCols[N][nPTotal] := Eval(bTotal,aCols[N][nPQtVen],aCols[N][nPPrVen],nDecimais)   
								
							Endif 													
							
	    					// Só executa alteração nos valores quando não for importado do orçamento de serviços
	    					// Preço Unitário, Prc Tabela e Vlr Total
	    					If !lHasOrcSer
	    						aCols[N][nPPrVen]	:= MaTabPrVen(M->ADY_TABELA,M->ADZ_PRODUT,aCols[N][nPQtVen],cCliente,cLoja,Val(aCols[N][nPMoeda]))//,nMoeda,dDataVld,nTipo,lExec,lAtuEstado)      
	    						aCols[N][nPPrTab]	:= aCols[N][nPPrVen]
	    						aCols[N][nPTotal]	:= Eval(bTotal,aCols[N][nPQtVen],aCols[N][nPPrVen],nDecimais)
	    					EndIf

							If lRelease .And. M->ADY_DESCON > 0
								aCols[N][nPPrDesc]	:= M->ADY_DESCON
								A600AtuDesc()
							Else
								aCols[N][nPPrDesc]	:= 0
								aCols[N][nPVlDesc]	:= 0  
							EndIf
							
							If lRelease .And. !Empty("M->ADY_TPPROD")
								aCols[N][nPTProd]	:= M->ADY_TPPROD	
							EndIf
							If lRelease .And. !Empty("M->ADY_LOCAL")
								aCols[N][nPLocal]	:= M->ADY_LOCAL
							EndIf 
												
						EndIf
					Else 
						lRet := .F.
					EndIf 
				
				EndIf
				
			EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄ¿
		//³Quantidade³
		//ÀÄÄÄÄÄÄÄÄÄÄÙ
		Case lRet .AND. cVar == "M->ADZ_QTDVEN"
			
			If	lFT600QTD
				lRet := U_FT600QTD(@oGetDad1,@oGetDad2,@oFolder)
				If	ValType(lRet) <> "L"
					lRet := .F.
				EndIf
	    	EndIf		
      
	  		If lRet .And. lHasOrcSer 
	  			lRet := .F.
	  			Help(,,'ALTORCSER02',, STR0199 + CRLF + ; // 'Não é permitido alterar a quantidade de um item do Orçamento de Serviços na Proposta'
	  								   STR0198 ,1,0) // 'Faça a alteração no Orçamento de Serviços'
	  		EndIf

			If lRet 
				
				If M->ADZ_QTDVEN >= 0
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o valor total.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					nPrcVenda := MaTabPrVen(M->ADY_TABELA,aCols[N][nPProd],M->ADZ_QTDVEN,cCliente,cLoja,Val(aCols[N][nPMoeda]))
					
					If lFt600CpVar
						nPrcVenda := ExecBlock("FT600CPVAR",.F.,.F.,{"A600FOK","ADZ_PRCVEN",oGetDad1,oGetDad2,aHeader,aCols,n} )
						If ValType(nPrcVenda) <> "N"
							nPrcVenda := MaTabPrVen(M->ADY_TABELA,aCols[N][nPProd],M->ADZ_QTDVEN,cCliente,cLoja,Val(aCols[N][nPMoeda])) 
						EndIf 
						
						aCols[N][nPPrVen]	:= nPrcVenda
						
					Else
					
						aCols[N][nPPrVen]	:= nPrcVenda
						aCols[N][nPPrTab]	:= aCols[N][nPPrVen]
						aCols[N][nPTotal]	:= Eval(bTotal,M->ADZ_QTDVEN,aCols[N][nPPrVen],nDecimais)
						
					Endif 						
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Só calcula o desconto total se foi dado algum desconto.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If aCols[N][nPVlDesc] > 0 .Or. aCols[N][nPPrDesc] > 0
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Calcula o desconto total.³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCols[N][nPVlDesc]	:= (M->ADZ_QTDVEN*aCols[N][nPPrTab]) - aCols[N][nPTotal]
						If aCols[N][nPVlDesc] == 0
							aCols[N][nPPrDesc] := 0
						EndIf
					EndIf
					
				Else
					lRet := .F.
				EndIf
			
			EndIf
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor unitario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		Case cVar == "M->ADZ_PRCVEN"
		
			If lFT600Prc
				lRet := ExecBlock("FT600PRC",.F.,.F.,{@oGetDad1,@oGetDad2,@oFolder})
				If	ValType(lRet) <> "L"
					lRet := .F.
				EndIf
			EndIf              
		    
			If lRet     
			
	    		If lHasOrcSer
	    			lRet := .F.
	    			Help(,,'ALTORCSER03',, STR0200 + CRLF + ; // 'Não é permitido alterar o valor de um item do Orçamento de Serviços na Proposta'
	    								   STR0198 ,1,0)  // 'Faça a alteração no Orçamento de Serviços' 
	    		EndIf

				If M->ADZ_PRCVEN >= 0
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Calcula o valor total baseado no novo preço unitário.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols[N][nPTotal]	:= Eval(bTotal,aCols[N][nPQtVen],M->ADZ_PRCVEN,nDecimais)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Zera o desconto, pois a rotina automática não aceita desconto³
					//³sobre preço unitário informado manualmente.                  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					aCols[N][nPPrDesc]	:= nPercDesc 
					aCols[N][nPVlDesc]	:= nValDesc
					
					If lFt600CpVar
						nPercDesc := ExecBlock("FT600CPVAR",.F.,.F.,{"A600FOK","ADZ_DESCON",oGetDad1,oGetDad2,aHeader,aCols,n} )
						If ValType(nPercDesc) == "N"
							aCols[N][nPPrDesc]	:= nPercDesc    
						EndIf   
						nValDesc := ExecBlock("FT600CPVAR",.F.,.F.,{"A600FOK","ADZ_VALDES",oGetDad1,oGetDad2,aHeader,aCols,n} )
						If ValType(nValDesc) == "N"
							aCols[N][nPPrDesc]	:= nValDesc   
						EndIf                               
					EndIf   
					
				Else
					lRet := .F.
				EndIf
			
			EndIf 
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor de desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		Case lRet .AND. cVar == "M->ADZ_VALDES"
			
			If lHasOrcSer
				lRet := .F.
				Help(,,'ALTORCSER04',, STR0201 + CRLF + ; // 'Não é permitido alterar o percentual de desconto de um item do Orçamento de Serviços na Proposta'
									   STR0198 ,1,0) // 'Faça a alteração no Orçamento de Serviços'
			Else 
		      If (M->ADZ_VALDES >= 0) .AND. (M->ADZ_VALDES < (aCols[N][nPQtVen] * aCols[N][nPPrVen])) 
		      
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		        //³Pega o percentual relativo ao valor do desconto informado.³
		        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        aCols[N][nPPrDesc]	:= Round((M->ADZ_VALDES/(aCols[N][nPQtVen]*aCols[N][nPPrTab]))*100,nDecimais)
		        
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		        //³Calcula o valor unitário com o desconto informado.³
		        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        aCols[N][nPPrVen]	:= Eval(bPrUnit	, aCols[N][nPQtVen], aCols[N][nPPrTab], M->ADZ_VALDES, nDecimais)
		        
		        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		        //³Calcula o valor total baseado no novo preço unitário.³
		        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		        aCols[N][nPTotal]	:= Eval(bTotal	, aCols[N][nPQtVen], aCols[N][nPPrVen], nDecimais)
		      
		      Else
		        lRet := .F.
		      EndIf
			EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Percentual de desconto³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		Case lRet .AND. cVar == "M->ADZ_DESCON"
			
		If lHasOrcSer 
			lRet := .F.
			Help(,,'ALTORCSER05',, STR0202 + CRLF + ; // 'Não é permitido alterar o valor de desconto de um item do Orçamento de Serviços na Proposta'
								   STR0198 ,1,0)  // 'Faça a alteração no Orçamento de Serviços'
		Else 

			If (M->ADZ_DESCON >= 0) .AND. (M->ADZ_DESCON < 100)	
	
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pega o valor relativo ao percentual do desconto informado.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
				aCols[N][nPVlDesc]	:= ((aCols[N][nPPrTab]*aCols[N][nPQtVen]) * M->ADZ_DESCON) / 100
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o valor unitário com o desconto informado.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				aCols[N][nPPrVen]	:= Eval(bPrUnit, aCols[N][nPQtVen], aCols[N][nPPrTab], aCols[N][nPVlDesc], nDecimais )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Calcula o valor total baseado no novo preço unitário.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aCols[N][nPTotal]	:= Eval(bTotal, aCols[N][nPQtVen],aCols[N][nPPrVen],nDecimais)						
				
			Else
				lRet := .F.
			EndIf
    	
    EndIf

		Case lRet .AND. cVar == "M->ADZ_CONDPG" .And. !GetMv('MV_GSORCPR', ,.F.)
	
			If lHasOrcSer 
				lRet := .F.
				Help(,,'ALTORCSER06',, STR0203 + CRLF + ; // 'Não é permitido alterar condição de pagamento de um item do Orçamento de Serviços na Proposta'
									   STR0198 ,1,0) // 'Faça a alteração no Orçamento de Serviços'
			Else 
	
				DbSelectArea("SE4")
				DbSetOrder(1)
				
				If dbSeek(xFilial("SE4")+M->ADZ_CONDPG)
				
					If lFt600Cpg
						lRet := ExecBlock("FT600CPG",.F.,.F.,{oGetDad1,oGetDad2,ADZ_CONDPG,nGet} )
						If	ValType(lRet) <> "L" 
							lRet := .F.
					 	EndIf
					EndIf
			        
					If lRet 
					
						If	SE4->E4_TIPO == "9"
										
							//Caso seja condicao de pagamento tipo 9 valida o valor total do produto
							If	aCols[N][nPTotal] <=0
								MsgAlert(STR0051,STR0019) //"Calcule o valor total do produto !"###"Atenção"
								Return(.F.)
							Endif
						
						    If !A600Tipo9(M->ADZ_CONDPG,aClone(aHeader),aClone(aCols),N,SE4->E4_COND)
						    	Return(.F.)
						    EndIf
						    
						Else        
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿		
							//|Verifica se o item esta incluido na lista de parcelas do tipo 9, caso afirmativo|
							//|exclui as parcelas, evitando que sejam calculadas no cronograma financeiro      |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							For nItemT9 := Len(aTipo09) To 1 Step -1                                       
								If (aTipo09[nItemT9,5] == aCols[N][nPItem]) .AND. (AllTrim(aTipo09[nItemT9,1]) == AllTrim(aCols[N][nPProd]))
									Adel(aTipo09,nItemT9)
									ASize(aTipo09,Len(aTipo09)-1)										
								EndIf
							Next nItemT9		    
						Endif 
						
						nValUnit	:= aCols[N][nPPrVen]
						
						If	lFT600JRS
							nPrcPE := ExecBlock( "FT600JRS",.F.,.F.,{ oGetDad1, oGetDad2, 	ADZ_CONDPG, nGet } )
							If 	ValType(nPrcPE) == "N"
								nValUnit := nPrcPE
							EndIf
						Endif
						                                 
						aCols[N][nPCond]	:= M->ADZ_CONDPG
						
						If nGet == 1
							oGetDad1:aCols[N][nPCond]	:= M->ADZ_CONDPG
						ElseIf nGet == 2
							oGetDad2:aCols[N][nPCond]	:= M->ADZ_CONDPG
						EndIf
						
						nQuant				:= aCols[N][nPQtVen]			
						nPrDesc	   			:= aCols[N][nPPrDesc]		
						aCols[N][nPTotal]	:= Eval(bTotal,nQuant,nValUnit,nDecimais)
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Zera o desconto, pois a rotina automática não aceita desconto³
						//³sobre preço unitário informado manualmente.                  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aCols[N][nPPrDesc]	:= 0
						aCols[N][nPVlDesc]	:= 0			
									
			        EndIf
			   
			   EndIf
			   
			EndIf
		
		Case lRet .AND. cVar == "M->ADZ_DT1VEN" 
		
			If lFT600DtVd1
				lRet := ExecBlock("FT600DTVD1",.F.,.F.,{oGetDad1,nGet} )
				If	ValType(lRet) <> "L" 
					lRet := .F.
				EndIf
			EndIf
					
	EndCase
	
	If lRet .AND. lFT600COL1
	
		lRet := ExecBlock("FT600COL1",.F.,.F.,{cVar,nGet,aHeader,aCols,n} )
		
	EndIf
	
EndIf
	
If lRet .AND. lAtuTot
	A600CroFinance() 	//Atualiza cronograma financeiro
	A600Total(nGet)			//Atualiza total geral
EndIf

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600Prd   ºAutor  ³Vendas CRM          º Data ³  08/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preenche a lista de produtos acessorios referentes ao item  º±±
±±º          ³atual                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A600Prd(cProduto,nQtdProd)

Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local aRet		:= {} 
Local cCateg	:= ""

Default nQtdProd := 1

DbSelectArea("SB1")
DbSetOrder(1)

If DbSeek(xFilial("SB1")+cProduto)

	AAdd(aRet,{SB1->B1_COD,SB1->B1_DESC,cCateg,"000000","P",nQtdProd})
	
	//Valida a existencia de acessorios (KIT) para o produto selecionado
	A610Acessorio(SB1->B1_COD,cCateg,@aRet,nQtdProd)
	
EndIf

RestArea(aAreaSB1)
RestArea(aArea)

Return aRet     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600Del   ºAutor  ³Vendas CRM          º Data ³  07/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Delecao de itens da getdados                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600Del(nGetNum)

Local lRet		:= .T.            
Local nPItem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEM"  })
Local nPItPai	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITPAI" })
Local nPCodVis	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_CODVIS"})
Local nPItemVi	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEMVI"})
Local nPDel		:= Len(aCols[N])
Local lDelet	:= aCols[N][nPDel]
Local cItemDel	:= aCols[N][nPItem]  
Local cCodVis	:= If(nPCodVis > 0,aCols[N][nPCodVis],"")
Local cItemVi	:= If(nPItemVi > 0,aCols[N][nPItemVi],"")
Local nX		:= 0
Local lCtrlDel	:= SuperGetMv("MV_PROPDEL",,.T.) 
Local lFt600EXC	:= FindFunction("U_FT600EXC")		//Ponto de entrada para validacao do usuario
                             
//Inverte o estado pois esta validacao eh chamada antes da troca de estado
aCols[N][nPDel]	:= !lDelet                       

If lRemOrcServ .Or. ( nGetNum == 1 .And. lOrcServico .And. AliasInDic('TFJ') .And. IsItOrcServ( cItemDel ) ) 
	lRet := .F.
	Help(,,'DELORCSER',, STR0204,1,0) // 'Não é possível excluir diretamente um orçamento de serviços, realize pela opção no ações relacionadas'
ElseIf Len( aItOrcSerRem ) > 0 .And. aScan( aItOrcSerRem, cItemDel ) > 0
	lRet := .F.
	Help(,,'DELLINSERV',, STR0211,1,0) // 'Não é permitido reativar uma linha deletada pela importação dos produtos referência'
EndIf

If lRet
  If !Empty(cCodVis) .AND. !Empty(cItemVi)
  	dbSelectArea("AAU")
  	dbSetOrder(1)
  	If dbSeek(xFilial("AAU")+cCodVis+cItemVi)
  		If AllTrim(AAU->AAU_OBRIG) == "1"
  			lRet := .T.
  			aCols[n][nPDel] := .T.
  			MsgAlert(STR0179,STR0096 )    //"Este Item não pode ser Deletado pois é um produto Obrigatório","Ateção!"
  			Return lRet
  		EndIf
  	EndIf
  EndIf
  
  If lCtrlDel
  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  	//³ Caso o ponto de entrada seja criado pelo usuario o tratamento de³
  	//³exclusao feita pela rotina FATA600 nao sera considerado, apenas  ³
  	//³o ponto de entrada.                                              ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	If	lFt600EXC
  		lRet := U_FT600EXC(@oGetDad1,@oGetDad2,@oFolder)
  		If	ValType(lRet) <> "L"
  			lRet := .F.
  		   	Return (lRet)
  		EndIf
  		
  	Else		
  
  		If nGetNum == 1 //Aba de produtos
  					
  			For nX := 1 to Len(oGetDad2:aCols)
  						
  				//Produto pai sendo deletado / acessorios sendo excluidos
  				If (oGetDad2:aCols[nX][nPItPai] == cItemDel) .AND. !lDelet
  					oGetDad2:aCols[nX][nPDel]	:= .T. //Deleta filho
  				EndIf
  				
  				//Produto pai sendo restaurado / acessorios sendo restaurados
  				If (oGetDad2:aCols[nX][nPItPai] == cItemDel) .AND. lDelet
  					oGetDad2:aCols[nX][nPDel]	:= .F. //Deleta filho
  				EndIf
  		
  			Next nX  
  					
  			oGetDad2:Refresh()
  			
  		EndIf
  		
  	Endif		
  	
  Endif 		

EndIf

A600CroFinance()	//Atualiza cronograma financeiro
A600Total()			//Atualiza total geral

//If	!lFt600EXC
	aCols[n][nPDel] := lDelet
//Endif 	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600Pack  ºAutor  ³Vendas CRM          º Data ³  03/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Remove os itens nao selecionados do array(aCols ou nao)     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³aPar1 - Array a ser tratado pela rotina                     º±±
±±º          ³lPar1 - Logico que indica se o array tem a estrutura de um  º±±
±±º          ³        aCols.                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600Pack(_aArray, _laCols)

Local _nCont	:=	0
Local _aRet		:=	{}

_laCols := IIf( _laCols == NIL, .F., _laCols)

If _laCols
	
	// aPack para aCols
	For _nCont := 1 to Len(_aArray)
		//Se a linha nao foi deletada
		If !ATail(_aArray[_nCont])
			aAdd(_aRet,_aArray[_nCont])
		EndIf
	Next _nCont
	
Else
	
	// aPack para qualquer Array
	For _nCont := 1 to Len(_aArray)
		
		//Se o elemento nao foi deletado
		If _aArray[_nCont] <> NIL
			If ValType(_aArray[_nCont]) == "A"
				_aArray[_nCont] := A600Pack(_aArray[_nCont])
				If !Empty(_aArray[_nCont])
					aAdd(_aRet,_aArray[_nCont])
				EndIf
			Else
				aAdd(_aRet,_aArray[_nCont])
			EndIf
		EndIf
		
	Next _nCont
	
EndIf

Return _aRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Orc      ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do orcamento de venda					 			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet - (.T./.F.)                                            	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cProposta		- Numero da proposta						 ³±±
±±³          ³ cOportunidade	- Numero da oportunidade	  				 ³±±
±±³          ³ cRevisao			- Revisao da oportunidade					 ³±±
±±³          ³ cEntidade		- Tipo de entidade (1-Cliente","2-Prospect)	 ³±±
±±³          ³ cCodEnt			- Codigo da entidade						 ³±±
±±³          ³ cLojEnt			- Loja da entidade							 ³±±
±±³          ³ cDescEnt			- Descricao da entidade						 ³±±
±±³          ³ cCliEnt			- Codigo cliente de entrega					 ³±±
±±³          ³ cLojaEnt			- Codigo da Loja de entrega					 ³±±
±±³          ³ cTabPrc			- Codigo da tabela de preco					 ³±±
±±³          ³ nOpc				- Opcao do aRotina 							 ³±±
±±³          ³ aItemOpor		- Itens da oportunidade de venda 			 ³±±
±±³          ³ cTpVend			- Tipo de venda informado na oportunidade	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600Orc(cProposta	, cOportunida	, cRevisao	, cEntidade	,;
						cCodEnt		, cLojEnt		, cDescEnt	, nOpc		,; 
						cTabPrc		, oGetDad1 	,;
						oGetDad2	)
						
Local aArea			:= (GetArea())											//Salva o posicionamento do TR1
Local aOrcamentos	:= {}													//Array que armazena todos os orcamentos antes de grava-los
Local aOrcXPgto		:= {}										 			//Array que vincula o codigo do orcamento para cada cond. pagto.
Local aCabOrc 		:= {}										 			//Array usado para cabecalho do orcamento 
Local aItensOrc 	:= {}													//Array usado para itens do orcamaneto
Local aItemDel		:= {}													//Itens que devem ser excluidos
Local aRegs			:= {}													//Array copia do aItensOrc
Local cCodPag		:= Space(TamSX3("E4_CODIGO")[1])						//Guarda a condicao de pagamento
Local cOrcamento	:= IF(nOpc==3,Space(TamSX3("CJ_NUM")[1]),SCJ->CJ_NUM)	//Numero do orcamento
Local lRet			:=.T.									   				//Utilizada para retorno (.T./.F.)
Local nX			:= 0									   				//Contador de loop
Local nY			:= 0										  			//Contador de loop
Local nItem			:= 0													//Contador de itens
Local nPos			:= 0										 			//Indice de busca em vetores
Local nCab			:= 0													//Numero do cabecalho utilizado
Local nTp09			:= 0
Local nPosOrc		:= 0										 			//Posicao do codigo do orcamento no item da execauto
Local nPositem		:= 0										  			//Posicao do item do orcamento no vetor de itens da ExecAuto
Local nPosDel		:= 0										   			//Posicao do campo AUTDELETA no item do execauto
Local cProxItem
Local nNumItem 		:= Len(oGetDad1:aCols)+Len(oGetDad2:aCols)				//Total de itens (produtos)
Local cProxParc		:= "0"
Local cItem			:= ""										   			//Item do orcamento
Local aColsBk		:= {} 													//Faz um backup do aCols antes de executar a MsExecAuto
Local nTamCli		:= TamSX3("CJ_CLIENTE")[1]
Local nTamLoj		:= TamSX3("CJ_LOJA")[1]
Local cCodCli		:= Space(nTamCli)
Local cLojCli		:= Space(nTamLoj)
Local cCodPro		:= Space(TamSX3("CJ_PROSPE")[1])
Local cLojPro		:= Space(TamSX3("CJ_LOJPRO")[1])
Local cClEntr       := Space(TamSX3("CJ_CLIENT")[1])                      	// Variavel que recebe o codigo do cliente de entrega
Local cLojEntr      := Space(TamSX3("CJ_LOJAENT")[1])                     	// Variavel que recebe o codigo da loja de entrega do cliente
Local cCliEnt       := ""                                                   // Variavel para receber cliente de entrega
Local cLojaEnt      := ""                                                   // Variavel para receber loja de entrega
Local cCliOrc		:= ""													// Cliente salvo no orcamento
Local cLojOrc		:= ""													// Loja salva no orcamento
Local nRecDel		:= 0 
Local nTamCk_Item	:= TamSX3("CK_ITEM")[1]
Local nNumParc		:= SuperGetMv("MV_NUMPARC") 				   			// Numero de parcelas permitidas para tipo 9
Local nRec			:= 0 
Local lIncDel		:= .T.										  			//Indica se deve ser incluido o registro removido no execauto
Local lDelOrc		:= .F.										  			//Indica se todo o orcamento deve ser excluido
Local lOrcBloq		:= .F.										   			//Indica se todos os orcamentos devem ser bloqueados
Local aRecSCJ		:= {}										  			//Lista de registros do SCJ
Local cFilAD1		:= {}										   			//Filtro existente na AD1
Local nCodTp9		:= 0
Local nRecLidos 	:= 0
Local nProxItem		:= 0
Local cMoedaPr 		:= "1"
Local lFT600GRV		:= ExistBlock("FT600GRV") 					   			//Ponto de entrada acionado apos a gravacao da proposta comercial
Local lFT600FGR		:= ExistBlock("FT600FGR") 					   			//Ponto de entrada acionado apos a gravacao de todos os orcamentos da proposta
Local dDiaPrim		:= Ctod("") 
Local nVlrGravar	:= 0 										  			//Recebe o preco unitario do produto
Local cCliPad		:= SuperGetMv("MV_ORCLIPD",,"00000101")					//Codigo do cliente padrao do MV_ORCLIPD
Local aDadosPro		:= {}													//Codigo e loja do cliente gravados no prospect
Local aProdutos		:= {}													//Produtos vendidos na proposta 
Local aTmp			:= {}
Local nPProd		:= 0
Local lNewWArea		:= ADL->(FieldPos("ADL_CGC")) > 0						// Indica se utiliza a nova workarea
Local cCmpVend    	:= "CJ_VEND1"												//Este campo não existe no dicionario, deve ser criado pelo adm do sistema para atender necessidade do orçamento de vendas
Local cLocal		:= ""														//Este campo irá informar o armazen padrão do produto para o orçamento.

//Criacao de variaveis
Local lNewSHoras 	:= ( AF1->(FieldPos("AF1_VERSAO")) > 0 .AND. ADZ->(FieldPos("ADZ_PMSVER")) > 0 )
Local nPPms 		:= 0
Local nPmsVer		:= 0

Private lMsErroAuto	:= .F.													//Trata a geracao de erro da MSExecAuto

aTmp := aClone(oGetDad1:aCols)
For nX := 1 to Len(aTmp)
	AAdd(aProdutos,aClone(aTmp[nX]))
Next nX

aTmp := aClone(oGetDad2:aCols)
For nX := 1 to Len(aTmp)
	AAdd(aProdutos,aClone(aTmp[nX]))
Next nX

If	nOpc == 2
	Return(.T.)
Endif 

MsgRun( STR0052,STR0001,{|| '.T.' }) //"Aguarde gravando proposta comercial..."###"Proposta comercial"

SCK->(DbSetOrder(5))	//CK_FILIAL+CK_PROPOST
SCK->(DbSeek(xFilial("SCK")+cProposta))

//Armazena o codigo de cada orcamento e sua condicao de pagamento
While !SCK->(Eof()) 					.AND.;
	SCK->CK_FILIAL	== xFilial("SCK")	.AND.;
	SCK->CK_PROPOST	== cProposta
	
	AAdd(aOrcXPgto,{SCK->CK_NUM,;
					Posicione("SCJ",1,xFilial("SCJ")+SCK->CK_NUM,"CJ_CONDPAG"),;
					SCK->CK_DT1VEN,;
					Posicione("SCJ",1,xFilial("SCJ")+SCK->CK_NUM,"CJ_MOEDA"),;
					SCK->CK_CLIENTE,;
					SCK->CK_LOJA })
					
	SCK->(DbSkip())
End

//Ajusta o indice correto das tabelas utilizadas nesta rotina
SCJ->(DbSetOrder(1))	//CJ_FILIAL+CJ_NUM+CJ_CLIENTE+CJ_LOJA  
SE4->(dbSetOrder(1))	//E4_FILIAL+E4_CODIGO
SB1->(dbSetOrder(1))	//B1_FILIAL+B1_COD

nPProd		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
nPCond		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_CONDPG" })
nPMoeda		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_MOEDA"  })
nPDt1Ven	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_DT1VEN" })
nPOrcame	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_ORCAME" })
nPPropos	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_PROPOS" })
nPPrcVen	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRCVEN" })
nPValDes	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_VALDES" })
nPPerDes	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_DESCON" })
nPItemOr	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEMOR" })
nPQuant		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_QTDVEN" })
nPTes		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_TES"    }) 
nPDescri	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_DESCRI" }) 
nPPrcTab	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRCTAB" }) 
nPItem		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEM"   }) 
nPPms		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2]) == "ADZ_PMS"    }) 

If lNewSHoras
	nPmsVer := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PMSVER" })
Endif

nPDel		:= Len(oGetDad1:aHeader) + 1                                    

aSort(aProdutos,,,{|x,y| x[nPCond]+x[nPOrcame]+x[nPItemOr]+x[nPItem] < y[nPCond]+y[nPOrcame]+y[nPItemOr]+y[nPItem] })

For nItem := 1 to Len(aProdutos)
	
	If Empty(aProdutos[nItem][nPProd])
	    Loop
	Endif        

	If	aProdutos[nItem][nPDel] .AND. Empty(aProdutos[nItem][nPOrcame])
		Loop
	Endif

	SE4->( dbSeek(xFilial("SE4") + aProdutos[nItem][nPCond]) )	
	
	If 	aProdutos[nItem][nPCond] <> cCodPag .OR.;
		SE4->E4_TIPO == "9" .OR. aProdutos[nItem][nPMoeda] <> cMoedaPr .OR.;
		aProdutos[nItem][nPDt1Ven] <> dDiaPrim
	
		//Busca algum orcamento ja existente para a mesma condicao de pagamento
		If	SE4->E4_TIPO == "9"
		
			If !Empty(aProdutos[nItem][nPOrcame])
				nPos := aScan(aOrcXPgto,{|x| x[1] == aProdutos[nItem][nPOrcame]})	//Pesquisa pelo orcamento existente
				//Se o item passou a ser tipo 9 e nao era tipo 9 antes, cria um novo cabecalho
				If (nPos > 0) .AND. (aProdutos[nItem][nPCond] <> aOrcXPgto[nPos][2])
					nPos := 0                        
				EndIf
			Else
				nPos := 0
			EndIf
		Else
			nPos := aScan(aOrcXPgto,{|x| x[2] == aProdutos[nItem][nPCond] .AND. x[3] == aProdutos[nItem][nPDt1Ven] .AND. Alltrim(Str(x[4])) == aProdutos[nItem][nPMoeda] })	//Pesquisa pela condicao de pagamento
		EndIf

		If nPos == 0
			nOpc := 3
			cOrcamento	:= A600SeqNum("SCJ","CJ_NUM")
		Else
			nOpc := 4
			cOrcamento 	:= aOrcXPgto[nPos][1]
			cCliOrc		:= aOrcXPgto[nPos][5]
			cLojOrc		:= aOrcXPgto[nPos][6]

			If	Empty( aProdutos[nItem][nPPropos]) .AND. SE4->E4_TIPO == "9" .AND.  aProdutos[nItem][nPMoeda] <> "1"
				cOrcamento	:= A600SeqNum("SCJ","CJ_NUM")
			Endif

		EndIf           
		
		cProxItem := "00"
		
		If	SubsTr(cEntidade,1,1) == "1" //Cliente

			cCodCli := cCodEnt
			cLojCli	:= cLojEnt
			cNomeEn	:= Posicione("SA1",1,xFilial("SA1")+cCodEnt+cLojEnt,"A1_NOME") 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for inclusao de orcamento para um prospect ja convertido³
			//³para cliente, grava apenas informacoes do cliente          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cCodCli) .AND. (cCodCli <> SubStr(cCliPad,1,nTamCli))
				cCodPro		:= ""
				cLojPro		:= ""
			EndIf
			
		Else

			cCodPro		:= cCodEnt
			cLojPro		:= cLojEnt
			
			aDadosPro	:= GetAdvFVal("SUS",{"US_CODCLI","US_LOJACLI"},xFilial("SUS")+cCodPro+cLojPro,1,{"",""})		
			
			If Empty(cCliOrc)
				cCodCli		:= aDadosPro[1]
				cLojCli		:= aDadosPro[2]
			Else
				cCodCli		:= cCliOrc
				cLojCli		:= cLojOrc
			EndIf
			
			If	Empty(cCodCli) //Grava como cliente padrao
				cCodCli := SubStr(cCliPad,1,nTamCli)
				cLojCli	:= SubStr(cCliPad,nTamCli+1,nTamLoj)
			Endif
			    
			cNomeEn	:= Posicione("SA1",1,xFilial("SA1")+cCodCli+cLojCli,"A1_NOME")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for inclusao de orcamento para um prospect ja convertido³
			//³para cliente, grava apenas informacoes do cliente          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cCodCli) .AND. (cCodCli <> SubStr(cCliPad,1,nTamCli))
				cCodPro		:= ""
				cLojPro		:= ""
			EndIf
			
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe campo de cliente e loja de entrega,³
		//³senao utiliza o codigo e loja do cliente              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If ADY->(FieldPos("ADY_CLIENT")) > 0 .AND. ADY->(FieldPos("ADY_LOJENT")) > 0
            If !Empty(M->ADY_CLIENT)
        		cClEntr  := M->ADY_CLIENT     
				cLojEntr := M->ADY_LOJENT
        	Else
        		cClEntr  := cCodCli    
				cLojEntr := cLojCli
        	EndIF
        Else  
        	cClEntr  := cCodCli    
			cLojEntr := cLojCli
        EndIf
        	
		nCab := aScan(aOrcamentos,{|x| x[1][1][2] == cOrcamento })
		
		If nCab == 0
			//Cabecalho do orcamento
			aCabOrc := {	{"CJ_NUM",      cOrcamento	  					,nil},;
							{"CJ_EMISSAO",	dDataBase	  					,nil},;
							{"CJ_CLIENTE",	cCodCli		  					,nil},;
							{"CJ_LOJA",		cLojCli		  					,nil},;
							{"CJ_NOMCLI",	cNomeEn		  					,nil},;
							{"CJ_PROSPE",	cCodPro		  					,nil},;
							{"CJ_LOJPRO",	cLojPro		  					,nil},;
							{"CJ_CLIENT",	cClEntr		  					,nil},;
							{"CJ_LOJAENT",	cLojEntr	  					,nil},;
							{"CJ_CONDPAG",	aProdutos[nItem][nPCond]		,nil},;
							{"CJ_TABELA",	cTabPrc		  					,nil},;
							{"CJ_DESC1",	0			  					,nil},;
							{"CJ_DESC2",	0			   					,nil},;
							{"CJ_DESC3",    0			  					,nil},;
							{"CJ_DESC4",    0			  					,nil},;
							{"CJ_STATUS",   "A"			  					,nil},;
							{"CJ_FRETE",	0			  			  		,nil},;
							{"CJ_SEGURO",	0			  			  		,nil},;
							{"CJ_DESPESA",	0			   			   		,nil},;
							{"CJ_FRETAUT",	0			   			  		,nil},;
							{"CJ_MOEDA",    Val( aProdutos[nItem][nPMoeda]),nil},;
							{"CJ_TIPLIB",   "1"			   					,nil},;	
							{"CJ_TPCARGA",  "2"			  					,nil},;	
							{"CJ_DESCONT",  0			   					,nil},;	
							{"CJ_PDESCAB",  0			   					,nil},;	
							{"CJ_PROPOST",  cProposta	   					,nil},;	
							{"CJ_TXMOEDA",  1			   					,nil},;
							{"CJ_NROPOR" ,  cOportunida	   					,nil},;
							{"CJ_REVISA" ,  cRevisao	   					,nil}}	
							
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Acrescenta vendedor se existir campo na tabela SCJ                      ³ 
			//³Foi considerado somente o Vendedor 1 visto que a oportunidade utiliza   ³
			//³somente um vendedor                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SCJ->(FieldPos(cCmpVend)) > 0 .And. AD1->(FieldPos("AD1_VEND")) > 0
				 Aadd(aCabOrc,{cCmpVend,M->AD1_VEND,nil})
			EndIf
		EndIf

		SE4->(dbSeek(xFilial("SE4")+aProdutos[nItem][nPCond]))

		If	SE4->E4_TIPO == "9"
		
			If	Len(aTipo09) > 0
			
				nCodTp9 := aScan(aTipo09,{|x| AllTrim(x[1]) == AllTrim(aProdutos[nItem][nPProd]) })
				
				If	nCodTp9 <> 0
				
					nProxItem := 0
					nRecLidos := 1 

					For nTp09 := 1 To nNumParc
					
						If	nRecLidos > nNumParc
							Exit 
						Endif 
					
						cProxParc := Soma1(cProxParc)
                            
						If	nTp09 == 1
							nProxItem := nCodTp9
						Endif
						
						nRecLidos +=1 
	
						If	nProxItem <= Len(aTipo09) .AND. Rtrim(aTipo09[nProxItem,1]) == Rtrim(aProdutos[nItem][nPProd]) .AND.;
							aTipo09[nProxItem,3] > 0
									
							aadd(aCabOrc,{"CJ_PARC"+cProxParc,aTipo09[nProxItem,3],Nil})
							aadd(aCabOrc,{"CJ_DATA"+cProxParc,aTipo09[nProxItem,2],Nil})
								
						Else										
							
							aadd(aCabOrc,{"CJ_PARC"+cProxParc,0,Nil})
							aadd(aCabOrc,{"CJ_DATA"+cProxParc,Ctod(" / / "),Nil})
							
						Endif 										
					
						nProxItem += 1
						
					Next nTp09

				Endif					
				
				cProxParc := "0"
				
			Endif
			
		Endif
		
		If 	Len(aCabOrc) > 0
			AAdd(aOrcamentos,{aCabOrc,{},nOpc})
			nCab := Len(aOrcamentos)
		EndIf
		aCabOrc		:= {}
		cProxParc 	:= "0"
	Endif
	
	//Posiciona no cadasto de produtos
	SB1->(dbSeek(xFilial("SB1")+aProdutos[nItem][nPProd]))
	cProxItem := "00"
    If ValType(aOrcamentos[nCab][2])=="A"
		AEval(aOrcamentos[nCab][2], {|x|If(Val(x[1][2])>Val(cProxItem),cProxItem:=x[1][2],"")})
	EndIf                                                               
	cProxItem	:= Soma1(cProxItem)
	
	nVlrGravar := aProdutos[nItem][nPPrcVen] + (aProdutos[nItem][nPValDes]/aProdutos[nItem][nPQuant])
	
	cLocal := PadR(AllTrim(SB1->B1_LOCPAD),TamSX3("B1_LOCPAD")[1])
	
	If nOpc == 3 .OR. (aProdutos[nItem][nPOrcame] <> cOrcamento)
		cItem	:= cProxItem
	Else
		cItem	:= aProdutos[nItem][nPItemOr]
		While aScan(aOrcamentos[nCab][2],{|x|x[1][2] == cItem}) > 0
			cItem := Soma1(cItem)
		End
	EndIf
	
	aRegs :=	{	{"CK_ITEM"    	,cItem										,Nil},;
					{"CK_PRODUTO"  	,aProdutos[nItem][nPProd]				  	,NIL},;
					{"CK_PROSP"		,cCodPro								 	,NIL},;
					{"CK_LJPRO"		,cLojPro								 	,NIL},;				
					{"CK_UM"	 	,SB1->B1_UM								   	,NIL},;
					{"CK_ITEMPRO"	,aProdutos[nItem][nPItem]			  		,NIL},;
					{"CK_PROPOST"	,cProposta							  		,NIL},; 
					{"CK_NORCPMS"	,If(nPPms>0,aProdutos[nItem][nPPms],"")	,NIL},; 
					{"CK_DT1VEN"	,aProdutos[nItem][nPDt1Ven]			  		,NIL},;
					{"CK_LOCAL"    	,cLocal          							,NIL},;
					{"CK_CLIENTE"  	,cCodCli        						 	,NIL},; 
					{"CK_LOJA"     	,cLojCli           						 	,NIL},;
					{"CK_NUM"   	,cOrcamento									,NIL},;					
					{"CK_DESCRI"   	,aProdutos[nItem][nPDescri]				 	,NIL},;
					{"CK_ENTREG"  	,dDataBase     							  	,NIL},;				 				
					{"CK_PRUNIT"  	,aProdutos[nItem][nPPrcTab]				 	,NIL},;				
					{"CK_QTDVEN"  	,aProdutos[nItem][nPQuant]				   	,NIL}}
	
	If lNewSHoras
		aAdd(aRegs,{"CK_NVERPMS",aProdutos[nItem][nPmsVer],Nil} )
	Endif  
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se há desconto, uma ordem diferente deve ser adicionada, para³
	//³que o desconto seja considerado.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aProdutos[nItem][nPValDes] > 0 .Or. aProdutos[nItem][nPPerDes] > 0
		aAdd(aRegs, {"CK_PRCVEN"  	,nVlrGravar								 	,NIL} )
		aAdd(aRegs,	{"CK_DESCONT"	,aProdutos[nItem][nPPerDes]				 	,NIL} )
		If aProdutos[nItem][nPValDes] > 0
			aAdd(aRegs,	{"CK_VALDESC"	,aProdutos[nItem][nPValDes]				 	,NIL} )
		EndIf
		aAdd(aRegs,	{"CK_TES"     	,aProdutos[nItem][nPTes]				 	,NIL} )		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Em outros casos, ou no caso de alteração manual do preço³
	//³unitário, a ordem dos campos deve ser essa.             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else                                                                                        
		aAdd(aRegs,	{"CK_DESCONT"	,aProdutos[nItem][nPPerDes]				 	,NIL} )
		aAdd(aRegs,	{"CK_VALDESC"	,aProdutos[nItem][nPValDes]				 	,NIL} )
		aAdd(aRegs,	{"CK_TES"     	,aProdutos[nItem][nPTes]				 	,NIL} )			
		aAdd(aRegs,	{"CK_PRCVEN"  	,nVlrGravar								 	,NIL} )
	EndIf
	
	aAdd(aRegs, 	{"AUTDELETA"	,If(aProdutos[nItem][nPDel],"S","")		,NIL} )	

	//Soma os itens deletedos
	nRec += 1					
	
	If	aRegs[aScan(aRegs,{|x|AllTrim(x[1]) == "AUTDELETA"}),2] == "S"
		nRecDel += 1
	Endif		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o item deve ser apagado no orcamento de origem³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aProdutos[nItem][nPOrcame]) .AND. (aProdutos[nItem][nPOrcame] <> cOrcamento)
		
		//Copia o registro a ser apagado
		AAdd(aItemDel,aClone(aRegs))
		nPos	:= Len(aItemDel)
		
		//Forca a delecao da linha
		If (nX := aScan(aItemDel[nPos],{|x|x[1]=="AUTDELETA"})) >0
			aItemDel[nPos][nX][2] := "S"
		Else
			AAdd(aItemDel[nPos],{"AUTDELETA","S",NIL})
		EndIf 		

		//Grava o codigo do orcamento original
		If (nX := aScan(aItemDel[nPos],{|x|x[1]=="CK_NUM"})) >0
			aItemDel[nPos][nX][2] := aProdutos[nItem][nPOrcame]
		Else
			AAdd(aItemDel[nPos],{"CK_NUM",aProdutos[nItem][nPOrcame],NIL})
		EndIf

		//Grava o item do orcamento original
		If (nX := aScan(aItemDel[nPos],{|x|x[1]=="CK_ITEM"})) >0
			aItemDel[nPos][nX][2] := aProdutos[nItem][nPItemOr]
		Else
			AAdd(aItemDel[nPos],{"CK_ITEM",aProdutos[nItem][nPItemOr],NIL})
		EndIf		
			
	EndIf
					
	cCodPag 	:= 	aProdutos[nItem][nPCond]
	cMoedaPr	:= 	aProdutos[nItem][nPMoeda]
	dDiaPrim	:=  aProdutos[nItem][nPDt1Ven]

	SE4->(dbSeek(xFilial("SE4")+aProdutos[nItem][nPCond]))
	AAdd(aOrcamentos[nCab][2],aClone(aRegs))
	aSort(aOrcamentos[nCab][2],,,{|a,b| a[1,2] < b[1,2] }) //Ordena os itens do orcamento
	aRegs := {}
	
	//Atualiza o orcamento de destino do produto
	aProdutos[nItem][nPOrcame] := cOrcamento

Next nItem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordena os itens do orcamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//aSort(aOrcamentos[nCab][2],,,{|a,b| a[1,2] < b[1,2] })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui os registros que devem ser apagados nos itens da³
//³execauto                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aItemDel)

	//Posicao do codigo do orcamento
	nPosOrc		:= aScan(aItemDel[nX],{|x|x[1]=="CK_NUM"})
	nPositem 	:= aScan(aItemDel[nX],{|x|x[1]=="CK_ITEM"})
	cOrcamento 	:= aItemDel[nX][nPosOrc][2]
	cItem		:= aItemDel[nX][nPositem][2] 
	lIncDel		:= .T.

	//Pesquisa o orcamento a ter o item incluido
	nCab := aScan(aOrcamentos,{|x| x[1][1][2] == cOrcamento })
	
	If nCab > 0    
	    
	    //Verifica se existe um item valido com o mesmo numero do item a ser deletado
		For nY := 1 to Len(aOrcamentos[nCab][2])
			nPositem 	:= aScan(aOrcamentos[nCab][2][nY],{|x|x[1]=="CK_ITEM"})    
			If aOrcamentos[nCab][2][nY][nPosItem][2] == cItem
				lIncDel	:= .F.
				Exit
			EndIf
		Next nY

		//Inclui o item que deve ser removido 
		If lIncDel
			AAdd(aOrcamentos[nCab][2],aClone(aItemDel[nX]))
		EndIf
	Else     
		//Exclui todo o orcamento
		AAdd(aOrcamentos,{{{"CJ_NUM",  cOrcamento	,nil}},{},5})
		If lIncDel
			AAdd(aOrcamentos[Len(aOrcamentos)][2],aClone(aItemDel[nX]))
		EndIf
	EndIf

Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todos os itens do orcamento serao apagados³
//³Se sim, executa a exclusao de todo o orcamento        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aOrcamentos)

	lDelOrc := .T.  

	//Pula os orcamentos que ja serao apagados
	If aOrcamentos[nX][3] <> 5
		For nY := 1 to Len(aOrcamentos[nX][2])
			nPosDel := aScan(aOrcamentos[nX][2][nY],{|x|x[1]=="AUTDELETA"})
			If nPosDel > 0 .AND. aOrcamentos[nX][2][nY][nPosDel][2] <> "S"
				lDelOrc := .F.
			EndIf
		Next nY
	EndIf
	
	//Se todos os itens estao deletados, deleta o orcamento
	If lDelOrc
		aOrcamentos[nX][3] := 5
	EndIf
	
Next nX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a gravacao de todos os orcamentos armazenados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Regra valida somente para a rotina FATA300 (Oportunidade de venda)		
If	ISINCALLSTACK("FATA300") .OR. ISINCALLSTACK("FATA320")

	If	Type("aCOLS") <> "U" 
		aColsBk		:= aClone(aCols)
	Endif		

	aCols		:= Nil
	
Endif

Begin Transaction

nX := 1 

While  nX <= Len(aOrcamentos) .AND.  !lMsErroAuto

	//Valida se todos os itens estao deletados
	If	nRecDel == nNumItem
		DisarmTransaction()
		MsgAlert(STR0053,STR0019) //"Não é permitida a exclusão de todos os itens da proposta !"###"Atenção"		
		Return(.F.)
		nRecDel	:= 0
	Endif 			
	
	MSExecAuto({|x,y,z|Mata415(x,y,z)},aOrcamentos[nX][1],aOrcamentos[nX][2],aOrcamentos[nX][3])
		
	If	lMsErroAuto 
		lRet := .F.
		DisarmTransaction()
		Mostraerro()
	Else

		If	Len(aOrcamentos[nX][2]) > 0 			
		
			A600VdOp(	cOportunida	, cRevisao			, aOrcamentos[nX][1][1][2], aOrcamentos[nX][2],;
						aProdutos	, oGetDad1:aHeader	, cProposta	)
			
			If	lFT600GRV // Ponto de entrada acionado apos a gravacao da proposta comercial
				lExecucao := ExecBlock( "FT600GRV",.F.,.F.,{nOpc,cProposta})
				If 	ValType(lExecucao) <> "L"
					lExecucao := .F.
				EndIf
			Endif 
			
		Endif 			
		
	EndIf	
	nX++
End

If 	lRet .AND. !Empty(cProposta)	

	If	IsInCallStack("FATA300")
		cVend	:= M->AD1_VEND
		cProsp	:= M->AD1_PROSPE
		cLojPro	:= M->AD1_LOJPRO
	Else
		cFilAD1 := AD1->(DbFilter())
		AD1->(DbClearFilter())
		AD1->(DbSetOrder(1))//AD1_FILIAL+AD1_NROPOR+AD1_REVISA
		AD1->(DbSeek(xFilial("AD1")+cOportunida))
		cVend	:= AD1->AD1_VEND
		cProsp	:= AD1->AD1_PROSPE
		cLojPro	:= AD1->AD1_LOJPRO	 
		If !Empty(cFilAD1)	  
			DbSelectArea("AD1")
			Set Filter To &cFilAD1
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o vinculo de amarracao de orcamento do cliente para o³
	//³vendedor(Tabela ADL)                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	If !lNewWArea
		Ft520InsPr(	nOpc	, cVend		, "SUS"			, cProsp	,;
					cLojPro	, cProposta	, cOportunida+cRevisao		)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica o status dos orcamentos - Se um orcamento ficar³
	//³bloqueado por regra, bloqueia todos os outros           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SCJ->(DbSetOrder(4))//CJ_FILIAL+CJ_PROPOST
	SCJ->(DbSeek(xFilial("SCJ")+cProposta))

	While !SCJ->(Eof()) .AND.;
		SCJ->CJ_FILIAL	== xFilial("SCJ") .AND.;
		SCJ->CJ_PROPOST	== cProposta .AND.;
		!lOrcBloq
		
		If SCJ->CJ_STATUS == "F"
			lOrcBloq := .T.
		EndIf
		
		AAdd(aRecSCJ,SCJ->(Recno()))				
		SCJ->(DbSkip())

	End

	If lOrcBloq
		For nX := 1 to Len(aRecSCJ)
			SCJ->(DbGoTo(aRecSCJ[nX]))
			RecLock("SCJ",.F.)
			SCJ->CJ_STATUS := "F"
			MsUnLock()
		Next nX
	EndIf
EndIf
End Transaction

If lFT600FGR // Ponto de entrada apos a gravacao dos orcamentos
	ExecBlock( "FT600FGR",.F.,.F.,{nOpc, cProposta, oGetDad1, oGetDad2, aCOTot, oFolder})
Endif 
       
//Regra valida somente para a rotina FATA300 (Oportunidade de venda)
If	ISINCALLSTACK("FATA300") .OR. ISINCALLSTACK("FATA320")
	If	ValType(aColsBk) == "A" .AND. (Len(aColsBK) > 1)
		aCols		:= aClone(aColsBk)
	Endif		
Endif

If	lRet
	ConfirmSX8()
Endif

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A600VdOp  | Autor ³ Vendas CRM                  ³ Data ³09.02.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica se tem itens da Proposta Comercial para atualizar na     ³±±
±±³          ³ Oportunidade e atualiza o cabacalho da oportunidade               ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Totvs                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600VdOp(	cOportunida	, cRevisao	, cOrcamento	, aItensOrc	,;
							aItemOpor	, aHeadItens, cProposta		)

Local aArea		 := GetArea()
Local aAreaADZ	 := ADZ->(GetArea())
Local nI         := 0																//Indice do laco
Local nPosProdut := 0																//Posicao do campo produto no array
Local nPosItem	 := 0																//Posicao do campo Item
Local nPosNumOrc := 0																//Posicao do campo Num. Orcamento
Local nPosPropost:= 0																//Posicao do campo Prosposta
Local nAUTDELETA := 0																//Posicao do AUTDELETA   
Local nItItem	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_ITEM" })		//Posicao do item (produtos da proposta)
Local nItProp	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_PROPOS" })		//Posicao da proposta (produtos da proposta)
Local nItOrca	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_ORCAME" })		//Posicao do orcamento(produtos da proposta)
Local nItProd	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_PRODUT" })		//Posicao do produto (produtos da proposta)
Local nItRecno	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_REC_WT" })		//Posicao do recno (produtos da proposta)  
Local nItItemOr	 := aScan( aHeadItens, { |x| AllTrim(x[2]) == "ADZ_ITEMOR" })		//Posicao do item-Orcamento (produtos da proposta)  
Local nPosOport	 := 0
Local nOpAd1	 := 0

For nI := 1 To Len(aItensOrc)
	nPosProdut	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_PRODUTO" } )
	nPosItem	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_ITEM" } )
	nPosNumOrc	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_NUM" } )
	nPosPropost	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_PROPOST" } )
	nAUTDELETA	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "AUTDELETA" } )
                                           
	nPOsOport := aScan( aItemOpor, {|x| AllTrim(x[nItProd]) == AllTrim(aItensOrc[nI][nPosProdut][2])	.AND.;
					(x[nItProp]	== aItensOrc[nI][nPosPropost][2] .OR. Empty(x[nItProp])) 				.AND.;
					(x[nItOrca]	== aItensOrc[nI][nPosNumOrc][2]  .OR. Empty(x[nItOrca]))} ) 
	
	If nPOsOport > 0					
		ADZ->(DbGoTo(aItemOpor[nPOsOport][nItRecno]))
		RecLock("ADZ",.F.)
		ADZ->ADZ_ORCAME	:= cOrcamento
		ADZ->ADZ_ITEMOR	:= aItensOrc[nI][nPosItem][2]
		MsUnLock()
	EndIf
					
  	If		nPOsOport <> 0 .AND. aItensOrc[nI][nAUTDELETA][2] == "S"
	  		nOpAd1 := 5 //Exclui
	ElseIf	nPOsOport == 0 .AND. aItensOrc[nI][nAUTDELETA][2] == "S"
	  		nOpAd1 := 5 //Exclui
	ElseIf	nPOsOport <> 0 
			nOpAd1 := 4 //Altera
	Else
			nOpAd1 := 3 //Inclui
	Endif  
		
	A600GrOp(	nOpAd1		, nI		, cOportunida	, cRevisao	,;
				aItensOrc	, cProposta	) 	         

Next nI

RestArea(aAreaADZ)
RestArea(aArea)

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A600GrOp  | Autor ³ Vendas CRM                    ³ Data ³09.02.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza os itens da Proposta Comercial na Oportunidade             ³±±
±±³          ³                                                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Totvs                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A600GrOp(	nOpcOpor	, nLinha	, cOportunida	, cRevisao	,;
							aItensOrc	, cProposta		)

Local lContinua  := .T. //Se encontrou o item na tabela
Local lInclui	 := .F.
Local nOpcADJ	 := 0																//Tratamento dado ao ADJ (ler documentacao abaixo)
Local nPosProdut := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRODUTO" } ) 	//Posicao do campo produto
Local nPosPrUnit := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRCVEN" } )  	//Posicao do campo preco unitario
Local nPosPrTab	 := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRCTAB" } )  	//Posicao do campo preco de tabela
Local nPosQtdVen := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_QTDVEN" } ) 	//Posicao do campo quantidade
Local nPosDescon := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_DESCONT" } ) 	//Posicao do campo percentual de desconto
Local nPosValdes := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_VALDESC" } ) 	//Posicao do campo valor do desconto
Local nPosOrcame := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_NUM" } ) 		//Posicao do campo numero do orcamento
Local nPosItem	 := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_ITEM" } ) 		//Posicao do campo Item
Local nPosNumOrc := aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_NUM" } ) 		//Posicao do campo Num. Orcamento
Local nPosPropost:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PROPOST" } )	//Posicao do campo Prosposta
Local cCategoria := ""
Local nVlrUnit	 := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel nOpcADJ, utilizada para  pode ter 3 valores:                                ³
//³1 - Apaga registros manuais e considera somente os das propostas                       ³
//³2 - Mantem o registro lancado na ADJ manualmente e exibe os registros das propostas    ³
//³3 - Mantem os manuais e não exibe (apesar de gravar) os registros gerados por propostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nOpcADJ	 := SuperGetMv("MV_FATMNTP",,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Localiza categoria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	nOpcOpor <> 5                                                                  

	DbSelectArea("ACV")
	DbSetOrder(5)//ACV_FILIAL+ACV_CODPRO+ACV_CATEGO                                                                                                                                
	
	If 	ACV->(DbSeek(xFilial("ACV")+aItensOrc[nLinha][nPosProdut][2]))  

		cCategoria := ACV->ACV_CATEGO
		
		dbSelectArea("ACU")
		dbSetorder(1)
		
		If	ACU->(DbSeek(xFilial("ACU")+cCategoria))
		
			cCategoria := ACU->ACU_CODPAI
				
			While !EOF()
			
				ACU->(DbSeek(xFilial("ACU")+ACU->ACU_CODPAI))
			
				If	Empty(ACU->ACU_CODPAI)
					cCategoria := ACU->ACU_COD
					Exit
				Endif
				
			Enddo
		
		Endif
	   	
	EndIf
EndIf

DbSelectArea("ADJ")
DbSetOrder(4) //ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM
    
If	lContinua

	lInclui	:= !ADJ->(dbSeek(xFilial("ADJ")+cOportunida+cRevisao+aItensOrc[nLinha][nPosPropost][2]+aItensOrc[nLinha][nPosNumOrc][2]+"0"+aItensOrc[nLinha][nPosItem][2]))
	
    RecLock("ADJ", lInclui )
    
	    If nOpcOpor == 5
	    	ADJ->(DbDelete())
	    Else
	        ADJ->ADJ_FILIAL    	:= xFilial("ADJ")
			ADJ->ADJ_NROPOR    	:= cOportunida
			ADJ->ADJ_REVISA    	:= cRevisao
			ADJ->ADJ_CATEG     	:= cCategoria
			ADJ->ADJ_PROD      	:= aItensOrc[nLinha][nPosProdut][2]
	     	ADJ->ADJ_QUANT     	:= aItensOrc[nLinha][nPosQtdVen][2]			

			If	aItensOrc[nLinha][nPosValdes][2] > 0 .OR. aItensOrc[nLinha][nPosDescon][2] > 0 
				ADJ->ADJ_PRUNIT    	:= (aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]-aItensOrc[nLinha][nPosValdes][2])/aItensOrc[nLinha][nPosQtdVen][2]
		        ADJ->ADJ_VALOR     	:= (aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]-aItensOrc[nLinha][nPosValdes][2])/aItensOrc[nLinha][nPosQtdVen][2]*aItensOrc[nLinha][nPosQtdVen][2]	
			Else
				ADJ->ADJ_PRUNIT    	:= aItensOrc[nLinha][nPosPrUnit][2]
		        ADJ->ADJ_VALOR     	:= aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]
			Endif		     	
            
			//--- CRIAR PONTO DE ENTRADA OU PARAMETRO PARA A GRAVACAO DOS CAMPOS ABAIXO
			//ADJ->ADJ_TPVEND		:= cTpVend
			ADJ->ADJ_PROPOS		:= cProposta
			ADJ->ADJ_NUMORC		:= aItensOrc[nLinha][nPosOrcame][2]
			ADJ->ADJ_ITEM     	:= "0"+aItensOrc[nLinha][nPosItem][2]	     	
            
	    EndIf
	    
		ADJ->(MsUnlock())
		
	MsUnlock()
    
    If nOpcADJ == 1  
    
		DbSelectArea("ADJ")
		DbSetOrder(3)
		dbSeek(xFilial("ADJ")+ cOportunida + cRevisao)
		
		While (ADJ->ADJ_NROPOR + ADJ->ADJ_REVISA == cOportunida + cRevisao) .AND. !EOF()
	
	    	If	Empty(ADJ->ADJ_PROPOS) .AND. Empty(ADJ->ADJ_NUMORC)
	    		RecLock("ADJ",.F.)
	    		dbDelete()
	   			MsUnlock()
	    	Endif
		
			dbSelectArea("ADJ")
			dbSkip()
			
		End
		  
	EndIf

EndIf
   
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600OpVen ºAutor  ³Vendas CRM          º Data ³  14/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validacao do campo do codigo da oportunidade                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A600OpVen()
					
Local aArea			:= GetArea()
Local lRetorno 		:=.T.
Local cVar			:= ReadVar()
Local cRevisa		:= ""

dbSelectArea("AD1")
dbSetOrder(1)    

If AllTrim(cVar) == "M->ADY_REVISA"
	cRevisa	:= M->ADY_REVISA
EndIf

If AD1->(DbSeek( xFilial("AD1") + M->ADY_OPORTU + cRevisa ))
	
	M->ADY_DESOPO 	:= AD1->AD1_DESCRI
	M->ADY_REVISA 	:= AD1->AD1_REVISA

	If	!Empty(AD1->AD1_CODCLI) //Considera Cliente
		M->ADY_CODIGO 	:= AD1->AD1_CODCLI
		M->ADY_LOJA		:= AD1->AD1_LOJCLI
		M->ADY_DESENT	:= Posicione("SA1",1,xFilial("SA1")+AD1->AD1_CODCLI+AD1->AD1_LOJCLI,"A1_NOME")
		M->ADY_ENTIDA	:= "1"
	Else //Considera Prospect
		M->ADY_CODIGO 	:= AD1->AD1_PROSPE
		M->ADY_LOJA		:= AD1->AD1_LOJPRO
		M->ADY_DESENT	:= Posicione("SUS",1,xFilial("SUS")+AD1->AD1_PROSPE+AD1->AD1_LOJPRO,"US_NOME")
		M->ADY_ENTIDA	:= "2"
	EndIf

Else    

	If !Empty(ADY->ADY_PREVIS) 
		ADY_PREVIS := "01"
 	EndIf
	   
   	HELP(" ",1,"REGNOIS")
	lRetorno :=.F.
	
Endif 

RestArea(aArea) 

Return lRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600Tipo9 ºAutor  ³Vendas CRM          º Data ³  02/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600Tipo9(cCodTp9,aHdProp,aColProp,nLinProp,cE4_COND)

Local aArea		:= GetArea()				//Salva a area anterior
Local aHeadAnt 	:= aClone(aHeader)			//Salva o aHeader
Local oDlg									//Tela
Local oGetParc								//Getdados da Parcela
Local nOpcA		:= 0						//Opcao de escolha  OK - CANCELA
Local nLinha	:= 0						//Contador de Linha
Local aTipo9 	:= {}						//Array com as parcelas         
Local nTotal 	:= 0						//Valor Total do pedido	
Local nValParc  := 0						//Valor Total da Parcela
Local nCabeca   := 0						//Tamanho do aHeader
Local nPos		:= 0   
Local nPProduto	:= aScan(aHdProp,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
Local aColsAnt 	:= aClone(aCols)			//Salva o aCols
Local nP		:= 0
Local nNAnt		:= N						//Salva o N
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se no TIPO 9  da condicao estiver especificado "%" so ³
//³pode ser preenchido os valores das parcelas em %      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lValor	:= !(AllTrim(cE4_COND) $ "%")				//TRUE - so pode preencher em Dinheiro / FALSE - so pode preencher em %
Local nOpAux    := 3
Local cUsado	:= str2bin("x       x     x x       x       x       x       x       x       x       x       x       x       x       x       x  x    ")

AjustaHelp()

aHeader := {}
aCols 	:= {}
n		:= 1

If lValor 
	AADD(aHeader,{	"Parcela",;								//01 - X3TITULO()            //"Valor da Parcela"
					"L4_VALOR",;							//02 - X3_CAMPO
					"@E 999,999.99",;						//03 - X3_PICTURE
					10,;									//04 - X3_TAMANHO
					2,;										//05 - X3_DECIMAL
					"Positivo()",;							//06 - X3_VALID
					cUsado,;								//07 - X3_USADO
					"N",;									//08 - X3_TIPO
					"",;									//09 - X3_ARQUIVO
					"" 	} )									//10 - X3_CONTEXT
Else
	AADD(aHeader,{	"Percentual",;								//01 - X3TITULO()		//"Percentual da Parcela"
					"L4_COMP",;								//02 - X3_CAMPO
					"@E 999.99",;							//03 - X3_PICTURE
					5,;										//04 - X3_TAMANHO
					2,;										//05 - X3_DECIMAL
					"Positivo()",;							//06 - X3_VALID
					cUsado,;								//07 - X3_USADO
					"N",;									//08 - X3_TIPO
					"",;									//09 - X3_ARQUIVO
					"" 	} )									//10 - X3_CONTEXT
Endif
				
AADD(aHeader,{	"Data",;												//01 - X3TITULO()		//"Data"
				"L4_DATA",;												//02 - X3_CAMPO
				"",;													//03 - X3_PICTURE
				8,;														//04 - X3_TAMANHO
				0,;														//05 - X3_DECIMAL
				"NaoVazio()",;											//06 - X3_VALID
				cUsado,;												//07 - X3_USADO
				"D",;													//08 - X3_TIPO
				"",;													//09 - X3_ARQUIVO
				"" 	} )													//10 - X3_CONTEXT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se as parcelas devem ser recalculadas  ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If	Len(aTipo09)>0
	
	For nP:=1 To Len(aTipo09)
		
		If	Alltrim(aTipo09[nP,1]) == Alltrim( aColProp[nLinProp,nPProduto] )
			aadd( aCols, {aTipo09[nP,3],aTipo09[nP,2],.F. } )
		Endif 
		
	Next nP
	
	nOpAux := 4
		
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Array com 1 elemento vazio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols := Array(1, Len(aHeader) + 1)
	aCols[1][1] := 0
	aCols[1][2] := dDatabase ///CTOD("")
	aCols[1][3] := .F.			//Linha de controle de DELECAO
	
Endif

n := Len(aCols)

DEFINE MSDIALOG oDlg FROM 10,20 TO 200,450 TITLE STR0054 PIXEL //"Valor da Parcela e Vencimento"

oGetParc := MSGetDados():New(01,02,80,215,nOpAux,Nil,"AlwaysTrue","",.T.,,,.F.,SuperGetMv("MV_NUMPARC"))
oGetParc:oBrowse:bDelete:={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(aCols[n])],"AlwaysTrue",oGetParc:oBrowse:Refresh(.F.)}
oGetParc:oBrowse:Refresh(.T.)
	
DEFINE SBUTTON FROM 81,150 TYPE 1 ACTION (nOpcA := 1,IIF(A600Tp9Tot(@aCols,cCodTp9,aHdProp,aColProp,nLinProp,lValor),oDlg:End(),nOpcA:=0)) ENABLE OF oDlg
DEFINE SBUTTON FROM 81,185 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o Operador nao confirmou as parcelas da condicao - limpa o retorno do array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
N		:= nNAnt
aHeader	:= aClone(aHeadAnt)
aCols	:= aClone(aColsAnt)
RestArea(aArea)

Return(nOpcA == 1) 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Tp9Tot  ³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida parcelas e vencimentos informados para condicao tipo	³±±
±±³          ³ 9.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet - (.T./.F.)                                           	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCols - aCols contendo as parcelas e vencimentos informados	³±±
±±³          ³ cCodTp9 - Codigo da condicao de pagamento                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A600Tp9Tot(aCols,cCodTp9,aHdProp,aColProp,nLinProp,lValor)

Local lRet		:= .T.
Local nS		:= 0
Local nSomaIt	:= 0
Local nPos		:= 0 
Local nPosCod	:= aColProp[nLinProp,aScan(aHdProp,{|x|AllTrim(x[2]) == "ADZ_PRODUT" })]	//Conteudo do campo Produto
Local nPosTot 	:= aColProp[nLinProp,aScan(aHdProp,{|x|AllTrim(x[2]) == "ADZ_TOTAL"  })]	//Conteudo do campo Valor do Desconto
Local nPosItem 	:= aColProp[nLinProp,aScan(aHdProp,{|x|AllTrim(x[2]) == "ADZ_ITEM"   })]	//Conteudo do campo Item
Local nPosProd 	:= 0
Local nParcelas	:= SuperGetMv("MV_NUMPARC") 	// Numero de parcelas permitidas para tipo 9
Local nUltLinha	:= 1							// Número da última linha válida
Local cParcela  := "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0"
Local cChave 	:= ""
Local cChave1	:= ""  
Local dData		:= dDatabase	// Data Inicial

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Relacao entre nParcelas (MV_NUMPARC) e Base de Dados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParcelas > 4
	cChave   := "CJ_DATA"+Subs(cParcela,nParcelas,1)
	cChave1  := "CJ_PARC"+Subs(cParcela,nParcelas,1)
	aAreaSX3 := SX3->(GetArea())
	DbSelectArea("SX3")
	DbSetOrder(2)
	If !DbSeek(cChave) .or. !DbSeek(cChave1)
		Help(" ",1,"TMKTIP905") //"A quantidade de parcelas nao esta compativel. Verificar junto ao administrador do sistema relacao entre parametro MV_NUMPARC e dicionario de dados"
		Return(.F.)        
	EndIf
	Restarea(aAreaSX3)
EndIf	

For nS:=1 To Len(aCols)
	If	!aCols[nS,3]
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida a Data informada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols[nS][2]) .OR. (aCols[nS][2] < dDataBase)
			Help(" ",1,"A600TP9A" )	//"A data esta incorreta"
			Return(.F.)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida Data da ultima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        If nS > 1
		    dData := aCols[nUltLinha][2]
		Endif
		    
		If (aCols[nS][2] < dData)
			Help(" ",1,"A600TP9B" )	//"As datas das parcelas precisam ser crescentes"
			Return(.F.)
		Endif	

		If Empty(aCols[nS][1]) 
			If lValor
				MsgStop(STR0142)	//"Não foi informado o valor da parcela." 
			Else
				MsgStop(STR0143)	//"Não foi informado o percentual da parcela." 
			EndIf
			Return(.F.)
		Endif

		If lValor
			nSomaIt += aCols[nS,1]
		Else
			nSomaIt += A410Arred((nPosTot * aCols[nS,1]) / 100,"UB_VRUNIT")
		EndIf

		nUltLinha := nS
	Endif 			
Next nS

If nSomaIt > nPosTot
	MsgAlert(STR0055,STR0019) //"Valor da(s) parcela(s) maior que o total do item !"###"Atencao"
	lRet := .F.
ElseIf nSomaIt < nPosTot
	MsgAlert(STR0056,STR0019) //"Valor da(s) parcela(s) menor que o total do item !"###"Atencao"
	lRet := .F.
Endif 

nSomaIt := 0

If lRet

	For nS:=1 To Len(aTipo09)
		
		nPosProd := aScan( aTipo09, { |x| x[1] == nPosCod } )
		
		If	nPosProd <> 0
			Adel(aTipo09,nPosProd)
			ASize(aTipo09,Len(aTipo09)-1)
		Endif
			
	Next nS

	For nS:=1 To Len(aCols)
		If	!aCols[nS,3]	
			aadd( aTipo09,{nPosCod, aCols[nS,2], aCols[nS,1],cCodTp9, nPosItem, oFolder:nOption} )
		Endif			
	Next nS
	
Endif

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IniTp09   ºAutor  ³Vendas CRM          º Data ³  15/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inicializa o vetor aTipo09 com as parcelas previamente      º±±
±±º          ³salvas.                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function IniTp09()

Local aArea		:= GetArea()
Local aAreaSCJ	:= SCJ->(GetArea())
Local aAreaSCK	:= SCK->(GetArea())
Local nAba		:= 0
Local nIt		:= 0
Local aCols		:= {}
Local aHeader	:= {}  
Local nPProd	:= 0 
Local nPOrc		:= 0
Local nPOrcIt	:= 0   
Local nPItem 	:= 0
Local nNumParc	:= SuperGetMv("MV_NUMPARC")
Local cProxParc	:= "" 
Local dDtVenc	:= Nil
Local nVlParc	:= 0  
Local nPc		:= 0

dbSelectArea("SE4")	//E4_FILIAL+E4_CODIGO
dbSetOrder(1)

DbSelectarea("SCJ")	//CJ_FILIAL+CJ_NUM+CJ_CLIENTE+CJ_LOJA
DbSetOrder(1)

DbSelectArea("SCK")
DbSetOrder(1)  		//CK_FILIAL+CK_NUM+CK_ITEM+CK_PRODUTO

For nAba := 1 to 2  
	
	If nAba == 1    
		aCols	:= oGetDad1:aCols
		aHeader	:= oGetDad1:aHeader  
	Else
		aCols	:= oGetDad2:aCols  
		aHeader	:= oGetDad2:aHeader
	EndIf                            

	nPProd	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })  
	nPOrc	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ORCAME" })  
	nPOrcIt	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEMOR" })  
	nPItem	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEM" })  
               
	For nIt := 1 to Len(aCols)
	
		If  SCK->(DbSeek(xFilial("SCK") + aCols[nIt][nPOrc] + aCols[nIt][nPOrcIt] + aCols[nIt][nPProd])) 
		 
			SCJ->(DbSeek(xFilial("SCJ") + SCK->CK_NUM + SCK->CK_CLIENTE + SCK->CK_LOJA ))
			SE4->(DbSeek(xFilial("SE4") + SCJ->CJ_CONDPAG))
		
			If	SE4->E4_TIPO == "9" 
			
				cProxParc := "0"
		
				For nPc:=1 To nNumParc
				
					cProxParc := Soma1(cProxParc)
				
					dDtVenc := &("SCJ->CJ_DATA"+Substr(cProxParc,1,1))
					nVlParc	:= &("SCJ->CJ_PARC"+Substr(cProxParc,1,1))
					
					//produto / data de vencimento / valor / condicao de pagamento / Item
					If	nVlParc > 0
						aadd( aTipo09,{SCK->CK_PRODUTO, dDtVenc , nVlParc ,SCJ->CJ_CONDPAG, aCols[nIt][nPItem] } )
					Endif				
					
				Next 			
		
			Endif 
			
		EndIf
	
	Next nIt
	
Next nAba

RestArea(aAreaSCJ)
RestArea(aAreaSCK)
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600EntNm ºAutor  ³Vendas CRM          º Data ³  17/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ºRetorna o nome da entidade para os parametros informados    º±±
±±º          º                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ºFATA600                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametrosº cEnt 	- Entidade (SA1-Cliente,SUS-Prospect,ACH-Suspect) º±±
±±º			 º cCod 	- Codigo da entidade                              º±±
±±º			 º cLoja 	- Loja da entidade                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A600EntNm(cEnt,cCod,cLoja)

Local cRet		:= ""
Local aArea		:= GetArea()
Local cCpoRet   := ""

Do case
	Case cEnt == "SA1"
		cCpoRet	:= "A1_NOME"
	Case cEnt == "SUS"
		cCpoRet	:= "US_NOME"
	Case cEnt == "ACH"
		cCpoRet	:= "ACH_RAZAO"
EndCase                     

If !Empty(cCpoRet)
	cRet := Posicione(cEnt,1,xFilial(cEnt)+cCod+cLoja,cCpoRet)
EndIf

RestArea(aArea)

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600TimeV ºAutor  ³Vendas CRM          º Data ³  28/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibicao do time de vendas associado a oportunidade da pro- º±±
±±º          ³posta atual                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Fata600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600TimeV(cOportun,cRevisao)

Local aArea		:= GetArea()					// Armazena a area atual
Local aAreaSA3	:= SA3->(GetArea())			// Armazena o posicionamento do SA3
Local aAreaAD2	:= AD2->(GetArea())			// Armazena o posicionamento do AD2
Local aAreaSUM	:= SUM->(GetArea())			// Armazena o posicionamento do SUM
Local aVend		:= {}							// Lista de vendedores

Local cFilAD2	:= xFilial("AD2")				// Filial da tabela AD2
Local cFilSA3	:= xFilial("SA3")				// Filial da tabela SA3
Local cFilSUM	:= xFilial("SUM")				// Filial da tabela SUM

Local oDlg		:= Nil  						// Objeto da tela
Local oLBox		:= Nil							// Objeto da Listbox 

// Criacao de variaveis 
Local lFt600TVnd := ExistBlock("FT600TVND")   


Default cRevisao := ""

If !lFt600TVnd

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona o indice utilizado para cada tabela³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SA3")
	DbSetOrder(1)//A3_FILIAL+A3_COD
	
	DbSelectArea("SUM")
	DbSetOrder(1)//A3_FILIAL+A3_COD
	
	DbSelectArea("AD2")
	DbSetOrder(1)//AD2_FILIAL+AD2_NROPOR+AD2_REVISA+AD2_VEND   
	DbSeek(cFilAD2+cOportun+cRevisao)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Percorre o time de vendas da oportunidade associada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !AD2->(Eof()) 			.AND.;
		AD2->AD2_FILIAL	== cFilAD2	.AND.;
		AD2->AD2_NROPOR	== cOportun	.AND.;
		AD2->AD2_REVISA	== cRevisao
		
		SA3->(DbSeek(cFilSA3+AD2->AD2_VEND))	//Posiciona Vendedor
		SUM->(DbSeek(cFilSUM+SA3->A3_CARGO))	//Localiza o cargo do vendedor
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Armazena os dados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd(aVend,{AD2->AD2_VEND,AllTrim(Capital(SA3->A3_NOME)),AllTrim(Capital(SUM->UM_DESC))})
		
		AD2->(DbSkip())              
		
	End

Else
	
	aVend := ExecBlock("FT600TVND",.F.,.F.,{cOportun,cRevisao})
	If ValType(aVend) <> "A"
		aVend := {}
	EndIf

EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se encontrou vendedores para a oportunidade, monta a tela³
//³com a listbox para exibicao do time                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aVend) > 0

	DEFINE MSDIALOG oDlg TITLE STR0017 + " - " + STR0042 + cOportun FROM 0,0 TO 300,665 PIXEL  //"Time de vendas"###"Oportunidade:"
	
	//Label
	@ 03,03 TO 145,295 LABEL STR0017 PIXEL OF oDlg   
	
	//Listbox
	@ 12,08 ListBox oLBox Fields HEADER STR0043,STR0044,STR0045;  //"Codigo"###"Nome"###"Cargo"
	Size 280,126 Of oDlg Pixel
	
	//Atribuicao do conteudo da listbox
	oLBox:SetArray(aVend)
	oLBox:bLine := {||{	aVend[oLBox:nAt,01],;
				 		aVend[oLBox:nAT,02],;
						aVend[oLBox:nAT,03]}} 
	
	//Botoes
	DEFINE SBUTTON FROM 005,300 TYPE 1 ENABLE OF oDlg Action (oDlg:End())
	
	ACTIVATE MSDIALOG oDlg CENTERED 

Else

	MsgInfo(STR0041) //"Time de vendas não encontrado para a oportunidade desta proposta"

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura o posicionamento das tabelas utilizadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSA3)
RestArea(aAreaAD2)
RestArea(aAreaSUM)
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600TabPreco³ Autor ³Vendas CRM             ³ Data ³ 25/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Preenche o preco de venda do produto 						³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NumPRC - Valor do produto                                   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTabPrc - Codigo da tabela de preco							³±±
±±³          ³ cCodPro - Codigo do produto									³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600TabPreco(cTabPrc,cCodPro,nMoeda)

Local aAreaAtu	:= GetArea()   						//Guarda a area atual 
Local nNumPRC 	:= 0 								//Preco do produto
Local laRound	:= SuperGetMV("MV_FT600RD",,.F.)   //Aplica arredondamento no preco de venda da tabela de preco.

DEFAULT nMoeda := 1

dbSelectArea("DA1")
dbSetOrder(1)
If	dbSeek(xFilial("DA1")+cTabPrc+cCodPro) .AND. DA1->DA1_PRCVEN > 0  
	nNumPRC := xMoeda(DA1->DA1_PRCVEN,DA1->DA1_MOEDA,nMoeda)
Else 
	dbSelectArea("SB1")
	dbSetOrder(1)	
	If	dbSeek(xFilial("SB1")+cCodPro)	.AND. B1_PRV1 > 0
		nNumPRC := B1_PRV1
	Endif
Endif 

If laRound
	nNumPRC := Round(nNumPRC,TamSX3("ADZ_PRCVEN")[2])
Endif 

RestArea(aAreaAtu)

Return(nNumPRC)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600SeqNum  ³ Autor ³Vendas CRM             ³ Data ³ 08/02/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca o proximo numero sequencial da proposta comercial e 	³±±
±±³			 ³ orcamento de venda.											³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cProxNum - Numero sequencial                                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias - Alias da tabela em uso                             	³±±
±±³			 ³ cCampo -	Campo usado para sequencia                         	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600SeqNum(cAlias, cCampo)

Local aArea		:= GetArea()
Local aAreaSCJ	:= SCJ->(GetArea())
Local cFilSCJ	:= xFilial("SCJ")
Local cProxNum
Local nQualndex := 1
Local lNumOk	:= .F.
Local nTamCpo	:= 0

If	cCampo == "CJ_PROPOST"
	
	nTamCpo		:= TamSX3("CJ_PROPOST")[1]
	nQualndex 	:= 4
	
	cProxNum 	:= NextNumero(cAlias,nQualndex,cCampo,.T.)
	
	//Verifica se o numero esta disponivel na tabela e se nenhum outro usuario reservou este numero
	DbSelectArea("SCJ")
	DbSetOrder(4) //CJ_FILIAL+CJ_PROPOST
	lNumOk := SCJ->(!DbSeek(cFilSCJ+cProxNum)) .AND. LockByName(_Ft600Lock+cProxNum,.T.)
	
	//Se nao foi possivel utilizar o numero, continua incrementando ate conseguir um numero livre
	While !lNumOk
		cProxNum := Soma1(cProxNum,nTamCpo)
		lNumOk := SCJ->(!DbSeek(cFilSCJ+cProxNum)) .AND. LockByName(_Ft600Lock+cProxNum,.T.)
	End
	
Else 
           
	cProxNum 	:= GetSx8Num(cAlias, cCampo,, nQualndex)
	
	dbSelectArea(cAlias)
	dbSetOrder(nQualndex)
			
	While dbSeek( xFilial( cAlias ) + cProxNum )
		ConfirmSX8()
		cProxNum := GetSx8Num(cAlias, cCampo,, nQualndex)
	End
	
Endif	

RestArea(aAreaSCJ)
RestArea(aArea)

Return(cProxNum)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A600Impr    ³ Autor ³Vendas CRM             ³ Data ³ 15/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de proposta comercial		                      	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A600Impr() 

Local lFT600IMP	:= FindFunction("U_FT600IMP")	//Ponto de entrada para customizar a impressao da proposta

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso o ponto de entrada FT600IMP exista a impressao da proposta           ³
//³comercial sera feita atraves dele caso contrario sera usada a rotina padrao³
//³FATR600                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	lFT600IMP
	lRetorno := U_FT600IMP()
	If	ValType(lRetorno) == "L"
		lRetorno := .T.
	EndIf
Else 
	FATR600()
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ft600Aprv ºAutor  ³Vendas CRM          º Data ³  21/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Aprovacao/Reprovacao de orcamentos                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Aprv(lAprova,oDlg)

Local aArea		:= GetArea()
Local cAlias	:= "SCJ"
Local nOpc		:= 2
Local nRec		:= 0

DbSelectArea("SCJ")
DbSetOrder(4) //CJ_FILIAL+CJ_PROPOST
DbSeek(xFilial("SCJ")+M->ADY_PROPOS)

nRec := SCJ->(Recno())

If lAprova
	A502Libera(cAlias,nRec,nOpc,oDlg)
Else 
	A502Desapr(cAlias,nRec,nOpc,oDlg)
EndIf

RestArea(aArea)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ft600ChkIXºAutor  ³Vendas Crm          º Data ³  30/01/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Checa a existencia do indice 4 para a tabela ADL            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600ChkIX()

Local aArea		:= GetArea()
Local lReabre	:= Select("ADJ") > 0

DbSelectArea("SIX")
DbSetOrder(1)

If !DbSeek("ADJ4")

	If lReabre
		ADJ->(DbCloseArea())
	EndIf

	RecLock("SIX",.T.)
	SIX->INDICE		:= "ADJ"
	SIX->ORDEM		:= "4"
	SIX->CHAVE		:= "ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM"
	SIX->DESCRICAO	:= "Oportunidade+Revisao+No.Proposta+No.Orcamento+Item"
	SIX->DESCSPA	:= "Oportunidade+Revisao+No.Proposta+No.Orcamento+Item"
	SIX->DESCENG	:= "Oportunidade+Revisao+No.Proposta+No.Orcamento+Item"
	SIX->PROPRI		:= "S"
	SIX->SHOWPESQ	:= "N"	
	MsUnLock()
	
	If lReabre
		ChkFile("ADJ")
	EndIf

EndIf

RestArea(aArea)

Return Nil 

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FA600Impos³ Autor ³ Vendas CRM            ³ Data ³22.12.2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Fa600Impos(nOpc, oGetDad1,oGetDad2)                          ³±±
±±³          ³Funcao de calculo dos impostos contidos na Proposta Comercial³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nOpc                                                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta funcao efetua os calculos de impostos (ICMS,IPI,ISS,etc)³±±
±±³          ³com base nas funcoes fiscais, a fim de possibilitar ao usua- ³±±
±±³          ³rio o valor de desembolso financeiro.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Fa600Impos( nOpc, oGetDad1, oGetDad2 )

Local aArea		 := GetArea()
Local aAreaSA1	 := SA1->(GetArea())
Local aAreaADZ   := ADZ->(GetArea())
Local aTitles    := {STR0058} 											//"Impostos"
Local aDupl      := {}
Local aVencto    := {}
Local aRentab    := {}
Local nX         := 0
Local nAcerto    := 0
Local nPrcLista  := 0
Local nValMerc   := 0
Local nDesconto  := 0
Local nAcresFin  := 0
Local nQtdPeso   := 0
Local nItem      := 0
Local cParc      := ""
Local dDataCnd   := M->ADY_DATA
Local lCondVenda := .F.  												// Template GEM - Se existe condicao de venda
Local oDlg
Local oDupl
Local oFolder
Local oRentab 
Local nZ         := 0  												    // Contador do Acols 
Local nCodPro    := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_PRODUT"})  // Posicao do campo ADZ_PRODUT
Local nQtdVen    := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_QTDVEN"})  // Posicao do campo ADZ_QTDVEN
Local nTes       := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_TES"   })  // Posicao do campo ADZ_TES
Local nValor     := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_TOTAL" })  // Posicao do campo ADZ_VALOR
Local nPrUnit    := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_PRCTAB"})  // Posicao do campo ADZ_PRCTAB
Local nPrcVen    := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_PRCVEN"})  // Posicao do campo ADZ_PRCVEN
Local nValDes    := aScan(aHeader,{|x| AllTrim(x[2])=="ADZ_VALDES"})  // Posicao do campo ADZ_VALDES
Local cF600Cla	 := ""
Local nBkp		 := nil
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona Registros                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
dbSetOrder(1)
MsSeek(xFilial("SA1")+If(!Empty(M->ADY_CLIENT),M->ADY_CLIENT,M->ADY_CLIENTE)+M->ADY_LOJENT)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a funcao fiscal                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisSave()
MaFisEnd()

MaFisIni(Iif(Empty(M->ADY_CLIENT),M->ADY_CODIGO,M->ADY_CLIENT)          ,; 							// 1-Codigo Cliente/Fornecedor
	Iif(!Empty(M->ADY_LOJENT),M->ADY_LOJENT,M->ADY_LOJA)                ,; 							// 2-Loja do Cliente/Fornecedor
	"C"                                                                   ,; 							// 3-C:Cliente , F:Fornecedor
	"N"                                                                   ,; 							// 4-Tipo da NF
	Nil                                                                   ,;
	Nil                                                                   ,;
	Nil                                                                   ,;
	Nil                                                                   ,;
	Nil                                                                   ,; 
	"MATA461"                                                             ,; 							// 10-Nome da rotina que esta utilizando a funcao                          
   	Nil                                                                   ,;                          
   	Nil                                                                   ,;                         
    If (SubsTr(M->ADY_ENTIDA,1,1)<> "1" .AND. Empty(M->ADY_CLIENT),M->ADY_CODIGO + M->ADY_LOJA,"")) // 13- Codigo e Loja do Prospect 
 
//Na argentina o calculo de impostos depende da serie.
If cPaisLoc == 'ARG'
	MaFisAlt('NF_SERIENF',LocXTipSer('SA1',MVNOTAFIS))
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrega os itens para a funcao fiscal         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("ADZ")
dbGotop()

For nZ := 1 TO 2
	If nZ == 1
		aCols := oGetDad1:aCols
	Else
		aCols := oGetDad2:aCols
	EndIf 
	
	For nX := 1 to Len(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a linha foi deletada                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ( !aCols[nX][Len(aHeader)+1] .And. !Empty(aCols[nX][nCodPro]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona Registros                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SB1->(dbSetOrder(1))
			If SB1->(MsSeek(xFilial("SB1")+aCols[nX][nCodPro]))
				nQtdPeso := aCols[nX][nQtdVen]*SB1->B1_PESO
			EndIf
			SB2->(dbSetOrder(1))
			SB2->(MsSeek(xFilial("SB2")+aCols[nX][nCodPro]+SB1->B1_LOCPAD))
			SF4->(dbSetOrder(1))
			SF4->(MsSeek(xFilial("SF4")+aCols[nX][nTes]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula o preco de lista                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValMerc  := aCols[nX][nValor]
			nPrcLista := aCols[nX][nPrUnit]
			nQtdPeso  := 0
			nItem++
			If ( nPrcLista == 0 )
				nPrcLista := A410Arred(nValMerc/aCols[nX][nQtdVen],"ADZ_PRCVEN")
			EndIf
			nAcresFin := A410Arred(aCols[nX][nPrcVen]*SE4->E4_ACRSFIN/100,"D2_PRCVEN")
			nValMerc  += A410Arred(nAcresFin*aCols[nX][nQtdVen],"D2_TOTAL")
			nDesconto := A410Arred(nPrcLista*aCols[nX][nQtdVen],"D2_DESCON")-nValMerc
			nDesconto := IIf(nDesconto==0,aCols[nX][nValDes],nDesconto)
			nDesconto := Max(0,nDesconto)
			nPrcLista += nAcresFin
			
			//Para os outros paises, este tratamento e feito no programas que calculam os impostos.
			If cPaisLoc=="BRA"
				nValMerc  += nDesconto
			Endif
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Agrega os itens para a funcao fiscal         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisAdd((aCols[nX][nCodPro]),;   	// 1-Codigo do Produto ( Obrigatorio )
			(aCols[nX][nTes]),;	   			// 2-Codigo do TES ( Opcional )
			(aCols[nX][nQtdVen]),;    			// 3-Quantidade ( Obrigatorio )
			nPrcLista,;		   					// 4-Preco Unitario ( Obrigatorio )
			nDesconto,;    						// 5-Valor do Desconto ( Opcional )
			"",;	   		   					// 6-Numero da NF Original ( Devolucao/Benef )
			"",;								// 7-Serie da NF Original ( Devolucao/Benef )
			0,;				   					// 8-RecNo da NF Original no arq SD1/SD2
			0,;				   					// 9-Valor do Frete do Item ( Opcional )
			0,;									// 10-Valor da Despesa do item ( Opcional )
			0,;				   					// 11-Valor do Seguro do item ( Opcional )
			0,;				   					// 12-Valor do Frete Autonomo ( Opcional )
			nValMerc,;							// 13-Valor da Mercadoria ( Obrigatorio )
			0)				   					// 14-Valor da Embalagem ( Opiconal )
			
			SB1->(dbSetOrder(1))
			If SB1->(MsSeek(xFilial("SB1")+aCols[nX][nCodPro]))
				nQtdPeso := aCols[nX][nQtdVen]*SB1->B1_PESO
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Altera peso para calcular frete              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisAlt("IT_PESO",nQtdPeso,nItem)
			MaFisAlt("IT_PRCUNI",nPrcLista,nItem)
			MaFisAlt("IT_VALMERC",nValMerc,nItem)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento efetuado para atender ao calculo  ³
			//³do FCI.									    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			n := nx	//incialização manual da variável N para verificar acols
			cF600Cla := CodSitTri()
			MaFisAlt("IT_CLASFIS", cF600Cla,nX)
		EndIf
		dbSelectArea("ADZ")
		dbSkip()
	Next nX 

Next nY
n := nBkp
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a tela de exibicao dos valores fiscais ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0062) FROM 09,00 TO 28,80 //"Planilha Financeira"
oFolder := TFolder():New(001,001,aTitles,{"HEADER"},oDlg,,,, .T., .F.,315,140)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Folder 1                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaFisRodape(1,oFolder:aDialogs[1],,{005,001,310,60},Nil,.T.)
@ 070,005 SAY RetTitle("F2_FRETE")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 070,105 SAY RetTitle("F2_SEGURO")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 070,205 SAY RetTitle("F2_DESCONT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 085,005 SAY RetTitle("F2_FRETAUT")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 085,105 SAY RetTitle("F2_DESPESA")	SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 085,205 SAY RetTitle("F2_VALFAT")		SIZE 40,10 PIXEL OF oFolder:aDialogs[1]
@ 070,050 MSGET MaFisRet(,"NF_FRETE")		PICTURE PesqPict("SF2","F2_FRETE",16,2)		SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 070,150 MSGET MaFisRet(,"NF_SEGURO")  	PICTURE PesqPict("SF2","F2_SEGURO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 070,250 MSGET MaFisRet(,"NF_DESCONTO")	PICTURE PesqPict("SF2","F2_DESCONTO",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 085,050 MSGET MaFisRet(,"NF_AUTONOMO")	PICTURE PesqPict("SF2","F2_FRETAUT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 085,150 MSGET MaFisRet(,"NF_DESPESA")		PICTURE PesqPict("SF2","F2_DESPESA",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 085,250 MSGET MaFisRet(,"NF_BASEDUP")		PICTURE PesqPict("SF2","F2_VALFAT",16,2)	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 105,005 TO 106,310 PIXEL OF oFolder:aDialogs[1]
@ 110,005 SAY OemToAnsi(STR0060)   SIZE 40,10 PIXEL OF oFolder:aDialogs[1] //"Total da Nota"
@ 110,050 MSGET MaFisRet(,"NF_TOTAL")      PICTURE PesqPict("SF2","F2_VALBRUT",16,2) 	SIZE 50,07 PIXEL WHEN .F. OF oFolder:aDialogs[1]
@ 110,270 BUTTON OemToAnsi(STR0061)			SIZE 040,11 FONT oFolder:aDialogs[1]:oFont ACTION oDlg:End() OF oFolder:aDialogs[1] PIXEL		//"Sair"

ACTIVATE MSDIALOG oDlg CENTERED
MaFisEnd()
MaFisRestore()

RestArea(aAreaADZ)
RestArea(aAreaSA1)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600CR  ³ Autor ³Vendas Clientes         ³ Data ³ 14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de comparacao das revisoes da Proposta Comercial.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias do arquivo                                       ³±±
±±³          ³ExpC2: Proposta                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Verdadeiro                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ft600CR(cAlias,cPropos,aPropos)

Local aLstHeader	:= {}
Local aLstCols		:= {}
Local cLine			:= "{||}"
Local lRet			:= .F.                        
Local aCmp			:= {}
Local cVar     		:= ""
Local nOpca			:= 0
Local oDlg
Local oBold
Local oFont1
Local oBMP
Local oList
Local oBut1
Local oBut2
Local oBut3	
Local oOk      := LoadBitmap( GetResources(), "LBOK" )
Local oNo      := LoadBitmap( GetResources(), "LBNO" )  

Default cAlias 	:= "ADY"
Default cPropos	:= ""	
Default aPropos	:= {}

DbSelectArea(cAlias)
DbSetOrder(1)

If !Empty(cPropos)
	Dbseek(xFilial(cAlias) + cPropos)
EndIf

lRet := Ft600Rev((cAlias)->ADY_PROPOS, @aLstHeader, @aLstCols, @cLine,(cAlias)->ADY_OPORTU,aPropos)

If Len(aLstCols) > 1 .And. lRet
	
	DEFINE DIALOG oDlg TITLE STR0063 FROM 0,-300 TO 470,600 OF oMainWnd PIXEL //"Comparador das revisões"

	DEFINE FONT oBold 	NAME "Arial"   		SIZE 0, -13 BOLD
	DEFINE FONT oFont1	NAME "Courier New" 	SIZE 7,15
	
	@  0, 0  BITMAP oBmp RESNAME "PROJETOAP" oF oDlg SIZE 30, 1000 NOBORDER WHEN .F. PIXEL ADJUST
	
	@ 03, 40 SAY STR0064 FONT oBold PIXEL //"Selecione as revisões que deseja comparar"
	
	@ 14, 30 TO 16 ,450 LABEL '' OF oDlg   PIXEL

	@ 40, 30 LISTBOX oList VAR cVar Fields SIZE 420, 170 ON DBLCLICK (Ft300Click(@aLstCols,oList:nAt)) OF oDlg PIXEL FONT oFont1
	
	oList:aHeaders := aLstHeader
	oList:SetArray(aLstCols)
	oList:bLine := &(cLine)
	oList:nFreeze := 1

	@ 22 , 412 BUTTON STR0023  SIZE 039, 013 OF oDlg PIXEL Action(Ft300Vis(aLstCols,oList:nAt))//"Visualizar"

	@ 218, 369 BUTTON STR0065  SIZE 039, 013 OF oDlg PIXEL Action(iIf(Ft300ROk(aLstCols,@aCmp),(nOpca := 1,oDlg:End()),)) //"OK"
	@ 218, 412 BUTTON STR0066  SIZE 039, 013 OF oDlg PIXEL Action( nOpca := 0, oDlg:End()) //"Cancelar"
   
	ACTIVATE MSDIALOG oDlg CENTERED  

	If nOpca == 1
		Processa({||Ft600Cmp(aCmp)}, STR0067, STR0068,.F.)//"Processando"###"Comparando as revisões da Proposta comercial..."
	EndIf
Else 
   Aviso(STR0069,STR0070,{STR0065})
   Return(.F.)
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Rev  ³ Autor ³Vendas Clientes        ³ Data ³ 14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna as revisoes das Propostas de Vendas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Proposta                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1 -> Revisoes da Proposta                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Rev(cNrPro, aLstHeader, aLstCols, cLine,cNrOpr,aPropos)

Local aArea    	:= GetArea()
Local aAreaSX3		:= SX3->(GetArea())
Local aAreaADY		:= ADY->(GetArea())
Local aRevisoes	:= {}
Local nConta		:= 0
Local cAliasAGP 	:= "AGP"
Local lQuery		:= .F.
Local aCampos   	:= {}
Local aCamposUsu	:= {}

Local cPropos		:= ""	
Local nI			:= 0

#IFDEF TOP 
	Local aStru		:= {}
	Local cQuery	:= ""
	Local nStru		:= 1 
#ENDIF 	

Default aPropos	:= {}
Default cNrOpr		:= ""

aCampos	:= {	"ADY_PROPOS"	,;
				"ADY_PREVIS"	,;
				"ADY_ENTIDA"	,;
				"ADY_CODIGO"	,;
				"ADY_LOJA"	    ,;
				"ADY_TABELA"    ,;
				"ADY_DATA"        }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona campos do usuário.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nConta := 1 To Len(aCamposUsu)
	aAdd(aCampos, "")
	aIns(aCampos, aCamposUsu[nConta][2])
	aCampos[aCamposUsu[nConta][2]] := aCamposUsu[nConta][1]
Next nConta

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega todas as revisoes da oportunidade de venda.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("AGP")
DbSetOrder(1)
#IFDEF TOP
	
	If Len(aPropos) > 0
		For nI := 1 To Len(aPropos)
			If Empty(cPropos)
				cPropos += "'"+aPropos[nI][1]+"'"
			Else
				cPropos += "," + "'"+aPropos[nI][1]+"'"
			EndIf	
		Next nI
	EndIf
	
	lQuery    := .T.
	cAliasAGP := GetNextAlias()
	aStru	  := AGP->(dbStruct())
	
	cQuery := "SELECT AGP.*, AGP.R_E_C_N_O_ AGPRECNO "
	cQuery += "FROM "+RetSqlName("AGP")+" AGP "
	cQuery += "WHERE AGP.AGP_FILIAL='"+xFilial("AGP")+"' AND "
	If !Empty(cPropos) .AND. lR7
		cQuery +=       "AGP.AGP_PROPOS IN("+cPropos+") AND "
	Else
		cQuery +=       "AGP.AGP_PROPOS='"+cNrPro+"' AND "
	EndIf
	cQuery +=       "AGP.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(AGP->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAGP,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasAGP,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru
#ELSE
	DbSeek(xFilial("AGP")+cNrPro)
#ENDIF

If Empty(cPropos) .AND. !lR7
	While !Eof() .AND. (xFilial("AGP") + cNrPro == (cAliasAGP)->AGP_FILIAL + (cAliasAGP)->AGP_PROPOS)
		aAdd(aRevisoes,{})
		aAdd(aRevisoes[Len(aRevisoes)], .F.)
		For nConta := 1 To Len(aCampos)
			aAdd(aRevisoes[Len(aRevisoes)], (cAliasAGP)->&(StrTran(aCampos[nConta], "ADY", "AGP")))
		Next
		
		If aRevisoes[Len(aRevisoes)][4] == '1'
			aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
		Else
			aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
		EndIf
				
		aAdd(aRevisoes[Len(aRevisoes)], "AGP")
		aAdd(aRevisoes[Len(aRevisoes)], If(lQuery,(cAliasAGP)->AGPRECNO,(cAliasAGP)->(Recno())))	
		dbSkip()
	End
	aAdd(aRevisoes,{})
	
	DbSelectArea("ADY")
	ADY->(DbSetOrder(1))
	
	For nConta := 1 To Len(aCampos)
		aAdd(aRevisoes[Len(aRevisoes)], &("ADY->" + aCampos[nConta]))
	Next


	If aRevisoes[Len(aRevisoes)][4] == '1'
		aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
	Else
		aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
	EndIf 

	aAdd(aRevisoes[Len(aRevisoes)], "ADY")
	aAdd(aRevisoes[Len(aRevisoes)], ADY->(Recno()))
Else
	While !Eof() .AND. (xFilial("AGP") + cNrOpr == (cAliasAGP)->AGP_FILIAL + (cAliasAGP)->AGP_OPORTU)
		aAdd(aRevisoes,{})
		aAdd(aRevisoes[Len(aRevisoes)], .F.)
		For nConta := 1 To Len(aCampos)
			aAdd(aRevisoes[Len(aRevisoes)], (cAliasAGP)->&(StrTran(aCampos[nConta], "ADY", "AGP")))
		Next
		
		If aRevisoes[Len(aRevisoes)][4] == '1'
			aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
		Else
			aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
		EndIf
				
		aAdd(aRevisoes[Len(aRevisoes)], "AGP")
		aAdd(aRevisoes[Len(aRevisoes)], If(lQuery,(cAliasAGP)->AGPRECNO,(cAliasAGP)->(Recno())))	
		dbSkip()
	End
	
	DbSelectArea("ADY")
	ADY->(DbSetOrder(1))

	For nI := 1 To Len(aPropos)
		If ADY->(DbSeek(xFilial("ADY")+aPropos[nI][1]))
			If ADY->ADY_PREVIS > "01"
				aAdd(aRevisoes,{})
				aAdd(aRevisoes[Len(aRevisoes)], .F.)
				For nConta := 1 To Len(aCampos)
					aAdd(aRevisoes[Len(aRevisoes)], &("ADY->" + aCampos[nConta]))			
				Next nConta
				If aRevisoes[Len(aRevisoes)][4] == '1'
					aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
				Else
					aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
				EndIf 
	
				aAdd(aRevisoes[Len(aRevisoes)], "ADY")
				aAdd(aRevisoes[Len(aRevisoes)], ADY->(Recno()))
			EndIf		
		EndIf	
	Next nI

	aSort(aRevisoes,,,{ |x,y| X[2]+X[3] < Y[2]+Y[3] } )
	
EndIf

If lQuery
	DbSelectArea(cAliasAGP)
	DbCloseArea()
	DbSelectArea("AGP")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o Header e o Cols do LISTBOX.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(2))

aLstHeader	:= {""}
aLstCols	:= aRevisoes
cLine		:= "{||{ If(aLstCols[oList:nAt,1],oOk,oNo),"
For nConta := 1 To Len(aCampos)
	SX3->(DbSeek(aCampos[nConta]))
	aAdd(aLstHeader, RetTitle(aCampos[nConta]))
	If SX3->X3_TIPO == "N"
		cLine += "PadL(AllTrim(Transform(aLstCols[oList:nAt,"+LTrim(Str((nConta+1)))+"],'"+Trim(SX3->X3_PICTURE)+"')),"+cValToChar(SX3->X3_TAMANHO)+"),"
	Else
		cLine += "aLstCols[oList:nAt," + AllTrim(Str((nConta+1))) + "],"
	EndIf
Next nConta
cLine := SubStr(cLine, 0, Len(cLine)-1) + "}}"

RestArea(aAreaSX3)
RestArea(aAreaADY)
RestArea(aArea)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Cmp  ³ Autor ³Vendas Clientes        ³ Data ³ 14/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa de comparacao das revisoes da Proposta Comercial.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Alias das Revisoes                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Cmp(aCmp)
Local oDlg
Local oTree
Local oTree2
Local oMenu
Local oMenu2
Local aOpVComp := {}
Local aOrigem  := {}
Local aDestino := {}
Local aButtons := {}
Local aObjects := {}
Local aPosObj  := {}
Local aInfo    := {}
Local aSize    := MsAdvSize(.T.)
/*
ESTRUTURA DO RETORNO DA Ft600Tree
[1] - Alias
[2] - Chave
[3] - Descricao
[4] - Cargo
[5] - Cargo Pai
[6] - Tipo Diferenca (N - Normal, C - Change, E - Deleted, I - Inserted)
[7] - E Recurso ? (Truee,False)
[8] - Indica tipo do produto(1-Produto, 2-Acessorio)
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um array com a estrutura do tree de oportunidade de venda      ³
//³que sera utilizado como base na comparacao.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOrigem := Ft600Tree(aCmp[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um array com a estrutura do tree de oportunidade de venda      ³
//³que sera utilizado como base na comparacao.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDestino:= Ft600Tree(aCmp[2])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um array com a estrutura do tree de oportunidade de venda      ³
//³da comparacao entre as versoes.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aOpVComp:= Ft600Compara(aOrigem,aDestino)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a  tela com o tree da versao base e com o tree da versao³
//³resultado da comparacao.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aObjects, { 100, 100, .T., .T., .F. } )  
aAdd( aObjects, { 100, 100, .T., .T., .F. } )  
aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4],3,3 } 
aPosObj:= MsObjSize( aInfo, aObjects, .T.,.T. )  

DEFINE MSDIALOG oDlg TITLE STR0073 FROM aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL //"Comparação das Revisões"
	MENU oMenu POPUP
		MENUITEM STR0023 ACTION Ft300VisDet(@oTree,aOrigem) //"Visualizar"
	ENDMENU

	MENU oMenu2 POPUP 
		MENUITEM STR0023 ACTION Ft300VisDet(@oTree2,aOpVComp)//"Visualizar"
		MENUITEM STR0074 ACTION Ft600Item(oTree,oTree2,aOrigem,aOpVComp,aCmp[1],aCmp[2])//"Comparar"
	ENDMENU

	oTree:= dbTree():New(aPosObj[1,1], aPosObj[1,2],aPosObj[1,3],aPosObj[1,4], oDlg,,,.T.)
	oTree:bRClicked := {|o,x,y|  oMenu:Activate(x-80,y-150,oTree) } // Posição x,y em relação a Dialog 
	oTree:bChange   := {|| Ft600CtrMenu(1,oMenu,oTree)}
	oTree:lShowHint := .F. 
	Ft600MontaTree(@oTree,aOrigem)
	
	oTree2:= dbTree():New(aPosObj[2,1], aPosObj[2,2],aPosObj[2,3],aPosObj[2,4], oDlg,,,.T.)
	oTree2:bRClicked := {|o,x,y|  oMenu2:Activate(x-700,y-150,oTree2) } // Posição x,y em relação a Dialog 
	oTree2:bChange   := {|| Ft600CtrMenu(2,oMenu2,oTree2)}
	oTree2:lShowHint := .F. 
	Ft600MontaTree(@oTree2,aOpVComp)
	
	AAdd( aButtons, { "DBG09"   , { || Ft600Inf() }, STR0075 } ) //"Legenda"
   	AAdd( aButtons, { "PMSSETADOWN", { || Ft300Nav(1,aOpVComp,@oTree,@oTree2) }, STR0076, STR0076 } )  //"Proxima Diferenca"
   	AAdd( aButtons, { "PMSSETAUP"  , { || Ft300Nav(2,aOpVComp,@oTree,@oTree2) }, STR0077, STR0077 } )  //"Diferenca Anterior"

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {||oDlg:End()} ,{||oDlg:End()},,aButtons)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Tree  ³ Autor ³ Vendas Clientes       ³ Data ³ 17/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que monta o Tree da Prosposta Comercial.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Revisoes da oportunidade                                ³±±
±±³          ³ExpN2: Linha correspondente a revisao selecionada              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Vetor estruturado para utilizacao na Tree               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Tree(aCmp)
Local aTree    := {}
Local aArea    := GetArea()
Local aStru		:= {}
Local bCampo   := {|cCampo|(aCmp[1])->(FieldGet((aCmp[1])->(FieldPos(aCmp[1]+"_"+cCampo))))}
Local cCargoPai:= ""
Local cCargo   := ""
Local cPropor	:= ""
Local cPrevisa	:= ""
Local cAliasADZ:= "ADZ"
Local cAliasAux:= "ADZ"
Local cQuery	:= ""
Local nStru		:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Insere a Proposta Comercial    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(aCmp[1])
dbGoTo(aCmp[2])

cPropor	:= Eval(bCampo,"PROPOS")
cPrevis	:= Eval(bCampo,"PREVIS")

cCargoPai:= Pad("ADYAGP"+Eval(bCampo,"FILIAL")+cPropor,50)
aAdd(aTree,{aCmp[1],Eval(bCampo,"FILIAL")+cPropor+cPrevis,STR0078+"  "+ cPropor+" - "+STR0079+cPrevis,cCargoPai,StrZero(0,50),"N",.F.,"",""})//"Proposta"##"Revisão "

DbSelectArea("ADZ")
DbSetOrder(3)
#IFDEF TOP
	cAliasADZ := GetNextAlias()
	aStru		 := ADZ->(dbStruct())

	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("ADZ")+" ADZ "
	cQuery += "WHERE ADZ.ADZ_FILIAL='"+xFilial("ADZ")+"' AND "
	cQuery +=       "ADZ.ADZ_PROPOS='"+cPropor+"' AND "
	cQuery +=       "ADZ.ADZ_FOLDER='1'           AND "
	cQuery +=       "ADZ.ADZ_REVISA='"+cPrevis+"' AND "
	cQuery +=       "ADZ.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(ADZ->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasADZ,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasADZ,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru
#ELSE
	DbSeek(xFilial("ADZ")+cNrOpor+cRevisa)	
#ENDIF
While !Eof() .AND. (cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS+(cAliasADZ)->ADZ_REVISA ==;
		xFilial("ADZ")+cPropor+cPrevis
   	If !Empty((cAliasADZ)->ADZ_PRODUT).AND.(cAliasADZ)->ADZ_FOLDER == "1" //Produto
		cCargo:= Pad("ADZ"+(cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS +(cAliasADZ)->ADZ_FOLDER+(cAliasADZ)->ADZ_ITEM,50)
		aAdd(aTree,{"ADZ",(cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS+(cAliasADZ)->ADZ_REVISA+(cAliasADZ)->ADZ_FOLDER+(cAliasADZ)->ADZ_ITEM,(cAliasADZ)->ADZ_DESCRI,cCargo,cCargoPai,"N",.F.,"1",(cAliasADZ)->ADZ_PRODUT+(cAliasADZ)->ADZ_FOLDER})
   	EndIf
	dbSkip()
End

DbSelectArea("ADZ")
DbSetOrder(3)
#IFDEF TOP
	cAliasAUX := GetNextAlias()
	aStru		 := ADZ->(dbStruct())

	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("ADZ")+" ADZ "
	cQuery += "WHERE ADZ.ADZ_FILIAL='"+xFilial("ADZ")+"' AND "
	cQuery +=       "ADZ.ADZ_PROPOS='"+cPropor+"' AND "
	cQuery +=       "ADZ.ADZ_FOLDER='2'           AND "
	cQuery +=       "ADZ.ADZ_REVISA='"+cPrevis+"' AND "
	cQuery +=       "ADZ.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(ADZ->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAUX,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasAUX,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru
#ELSE
	DbSeek(xFilial("ADZ")+cNrOpor+cRevisa)	
#ENDIF
While !Eof() .AND. (cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_REVISA ==;
		xFilial("ADZ")+cPropor+cPrevis
   	If !Empty((cAliasAUX)->ADZ_PRODUT).AND.(cAliasAUX)->ADZ_FOLDER == "2" //Acessorios
		cCargo:= Pad("ADZ"+(cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_FOLDER+(cAliasAUX)->ADZ_ITEM,50)
		aAdd(aTree,{"ADZ",(cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_REVISA+(cAliasAUX)->ADZ_FOLDER+(cAliasAUX)->ADZ_ITEM,(cAliasAUX)->ADZ_DESCRI,cCargo,cCargoPai,"N",.F.,"2",(cAliasADZ)->ADZ_PRODUT+(cAliasADZ)->ADZ_FOLDER})
   	EndIf
	dbSkip()
End

#IFDEF TOP
	DbSelectArea(cAliasADZ)
	DbCloseArea()
	DbSelectArea("ADZ")
	DbSelectArea(cAliasAUX)
	DbCloseArea()
#ENDIF

RestArea(aArea)

Return(aTree)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Compara ³ Autor ³Vendas Clientes        ³ Data ³ 20/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Compara as revisoes da Proposta de venda em forma de array.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Vetor de origem                                           ³±±
±±³          ³ExpA2: Vetor de destino                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Vetor estruturado para utilizacao na Tree                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600          	                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Compara(aOrigem,aDestino)
Local aArea    	:= GetArea()
Local aOpVComp 	:= {}
Local nItem    	:= 0
Local nPos     	:= 0
Local nTamChave 	:= Len(XFilial("ADY"))+TamSX3("ADY_PROPOS")[1]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a comparacao de todos os itens das revisoes da Proposta    ³
//³e informa se existem modificacoes ou nao.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa a estrutura da revisao base.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nItem:= 1 To Len(aOrigem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o item da Proposta comercial a ser comparada.   ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos:= Ascan(aDestino,{|x| x[4] == aOrigem[nItem,4]})
	If (nPos > 0)
		If Ft600Check(aOrigem[nItem,1],aDestino[nPos,1],aOrigem[nItem,2],aDestino[nPos,2])
			Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],aDestino[nPos,3],;
							aDestino[nPos,4],aDestino[nPos,5],aDestino[nPos,6],aDestino[nPos,7],aDestino[nPos,8]})
		Else
			Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],Alltrim(aDestino[nPos,3]) + STR0080,; //" - Modificado"
							aDestino[nPos,4],aDestino[nPos,5],"M",aDestino[nPos,7],aDestino[nPos,8]})
		EndIf
	Else
		If SubStr(aOrigem[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1]) == SubStr(aDestino[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1])          
			Aadd(aOpVComp,{aOrigem[nItem,1],aOrigem[nItem,2],AllTrim(aOrigem[nItem,3]) + STR0081,; //" - Excluido"
							aOrigem[nItem,4],aOrigem[nItem,5],"E",aOrigem[nItem,7],aOrigem[nItem,8]})
		EndIf
	EndIf
Next nItem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa a existencia de novos itens na estrutura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nItem:= 1 To Len(aDestino)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o item no projeto a ser comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos:= Ascan(aOrigem,{|x| x[4] == aDestino[nItem,4]})
	If (nPos == 0)
		If SubStr(aOrigem[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1]) == SubStr(aDestino[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1])
			Aadd(aOpVComp,{aDestino[nItem,1],AllTrim(aDestino[nItem,2]),AllTrim(aDestino[nItem,3]) + STR0082,; //" - Incluido"
							aDestino[nItem,4],aDestino[nItem,5],"I",aDestino[nItem,7],aDestino[nItem,8]})
		Else
			If Len(aOrigem) >= nItem
				nPos:= Ascan(aDestino,{|x| x[9] == aOrigem[nItem,9]})
			Else
				nPos := 0
			EndIf	
			If (nPos > 0)
				If Ft600Check(aOrigem[nItem,1],aDestino[nPos,1],aOrigem[nItem,2],aDestino[nPos,2],.T.)
					Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],aDestino[nPos,3],;
							aDestino[nPos,4],aDestino[nPos,5],aDestino[nPos,6],aDestino[nPos,7],aDestino[nPos,8]})
				Else
					Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],Alltrim(aDestino[nPos,3]) + STR0080,; //" - Modificado"
							aDestino[nPos,4],aDestino[nPos,5],"M",aDestino[nPos,7],aDestino[nPos,8]})
				EndIf
			Else
				Aadd(aOpVComp,{aDestino[nItem,1],AllTrim(aDestino[nItem,2]),AllTrim(aDestino[nItem,3]),; //" - Incluido"
							aDestino[nItem,4],aDestino[nItem,5],"I",aDestino[nItem,7],aDestino[nItem,8]})		
			EndIf
		EndIf						
	EndIf
Next nItem

RestArea(aArea)

Return(aOpVComp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Check   ³ Autor ³Vendas Clientes        ³ Data ³ 20/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica os dados das revisoes da Proposta de venda.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias de origem                                           ³±±
±±³          ³ExpC2: Alias de destino                                          ³±±
±±³          ³ExpC3: Chave de origem                                           ³±±
±±³          ³ExpC4: Chave de destino                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Validacao                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600           	                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Check(cAliasOrig,cAliasDest,cOrigem,cDestino,lPropos)

Local lRet  	:= .T.
Local aStrut	:= {}
Local aDados	:= {}
Local nCampo	:= 0
Local cCampo	:= ""
Local cPrefx	:= ""

Default lPropos	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa cada item das versoes do projeto para identificar as alteracoes.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAliasOrig)
If cAliasOrig == "ADZ"
	DbsetOrder(3)
Else
	DbSetOrder(1)
EndIf
If DbSeek(cOrigem,.T.)
	aStrut:= &(cAliasOrig + "->(dbStruct())")
	aDados:= Array(1,Len(aStrut))

	aEval(aStrut,{|cValue,nIndex| aDados[1,nIndex]:= {aStrut[nIndex,1],FieldGet(FieldPos(aStrut[nIndex,1]))}})
	
	DbSelectArea(cAliasDest)
	If cAliasDest == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	
	If DbSeek(cDestino,.T.)
		cPrefx := PrefixoCpo(cAliasDest)	
		For	nCampo:= 1 To Len(aDados[1])
			cCampo := cPrefx + SUBSTRING(aDados[1,nCampo,1],AT("_",aDados[1,nCampo,1]),Len(aDados[1,nCampo,1]))
			If !("REVISA" $ aDados[1,nCampo,1]) .AND. !("PREVIS" $ aDados[1,nCampo,1]) .AND. !("HISTOR" $ aDados[1,nCampo,1]) .AND. (aDados[1,nCampo,2] <> (cAliasDest)->&(cCampo)  )
				If lPropos .And. !((cCampo) == "ADZ_ITEMOR" .Or. (cCampo) == "ADZ_ORCAME" .Or. (cCampo) == "ADZ_PROPOS" .Or. (cCampo) == "ADZ_ITEM" .Or. (cCampo) == "ADZ_REVISA") 
					lRet:= .F.
					Exit
				ElseIf !lPropos
					lRet:= .F.
					Exit
				EndIf	
			EndIf
		Next
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Item    | Autor ³Vendas Clientes       ³ Data ³ 20/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que exibe os dados a serem comparados.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto com a tree de origem                              ³±±
±±³          ³ExpO2: Objeto com a tree de destino                             ³±±
±±³          ³ExpA3: Vetor com estrutura da tree original                     ³±±
±±³          ³ExpA4: Vetor com a comparacao entre a tree original e destino   ³±±
±±³          ³ExpA5: Vetor com estrutura da revisao atual                     ³±±
±±³          ³ExpA6: Vetor com estrutura da revisao posterior                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Verdadeiro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Item(	oTree,	oTree2,	aOrigem,	aOpVComp,;
							aCmp1,	aCmp2)
Local aArea    := GetArea()       
Local aDados   := {}
Local aStrut   := {}
Local nPosComp := 0
Local nPosOrig := 0
Local cAlias   := ""
Local cSeekComp:= ""
Local cSeekOrig:= ""
Local cRevisa1	:= ""
Local cRevisa2	:= ""
Local bCampo1  := {|cCampo|(aCmp1[1])->(FieldGet((aCmp1[1])->(FieldPos(aCmp1[1]+"_"+cCampo))))}
Local bCampo2  := {|cCampo|(aCmp2[1])->(FieldGet((aCmp2[1])->(FieldPos(aCmp2[1]+"_"+cCampo))))}

Local cPosOrig	:= ""

DbSelectArea(aCmp1[1])
dbGoTo(aCmp1[2])
cRevisa1	:= Eval(bCampo1,"PREVIS")

DbSelectArea(aCmp2[1])
dbGoTo(aCmp2[2])
cRevisa2	:= Eval(bCampo2,"PREVIS")

Aadd(aDados,{"",{STR0079 +cRevisa1,CLR_BLACK},{STR0079+cRevisa2,CLR_BLACK},"_PREVIS"}) //"Revisão "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica as informacoes do item que se deseja comparar.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosComp := Ascan(aOpVComp,{|x| x[4] == oTree2:GetCargo()})
If (nPosComp > 0)
	cAlias   := aOpVComp[nPosComp,1]
	cSeekComp:= aOpVComp[nPosComp,2]
	oTree:TreeSeek(aOpVComp[nPosComp,4])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona e armazena os dados do item a ser comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf	
	If DbSeek(cSeekComp)
		aStrut:= Ft300Strut(cAlias)
	
		aEval(aStrut,{|cValue,nIndex| Aadd(aDados,{ aStrut[nIndex,1],;
													{"",CLR_BLACK}	 ,;
													{If(aOpVComp[nPosComp,6] <> "E",If(Empty(aStrut[nIndex,3]).AND. aStrut[nIndex][8]=="C",FieldGet(FieldPos(aStrut[nIndex,2])),Transform(FieldGet(FieldPos(aStrut[nIndex,2])),aStrut[nIndex,3])),;
													""),;
													CLR_BLACK},;
													SubStr(aStrut[nIndex][2],at("_",astrut[nIndex][2]),Len(aStrut[nIndex][2]))})})
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica os dados dos itens a serem comparados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosOrig:= Ascan(aOrigem,{|x| x[4] == oTree2:GetCargo()})
If (nPosOrig > 0)
	cAlias   := aOrigem[nPosOrig,1]
	cSeekOrig:= aOrigem[nPosOrig,2]
	oTree2:TreeSeek(aOrigem[nPosOrig,4])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona e armazena os dados do item comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	If DbSeek(cSeekOrig)	
		aStrut:= Ft300Strut(cAlias)	
		Ft600MtDad(aStrut,@aDados,cAlias)
	EndIf
ElseIf nPosComp == 1
	cAlias   := aOrigem[nPosComp,1]
	cSeekOrig:= aOrigem[nPosComp,2]
	oTree2:TreeSeek(aOrigem[nPosComp,4])	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona e armazena os dados do item comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	
	If DbSeek(cSeekOrig)	
		aStrut:= Ft300Strut(cAlias)	
		Ft600MtDad(aStrut,@aDados,cAlias)
	EndIf
		
ElseIf nPosComp > 1 .And. SubStr(oTree:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1,TamSX3("ADY_PROPOS")[1]) <> SubStr(oTree2:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1,TamSX3("ADY_PROPOS")[1])
	cPosOrig:= SubStr(oTree2:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1 + TamSX3("ADY_PROPOS")[1],3)
	If cPosOrig > "0"
		cAlias   := SubStr(oTree2:GetCargo(),1,Len(aCmp1[1]))
		cSeekOrig:= aOrigem[1][2] + cPosOrig
		oTree2:TreeSeek(cAlias + SubStr(aOrigem[1][2],1,Len(xFilial(aCmp1[1])) + TamSX3("ADY_PROPOS")[1]) + cPosOrig)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona e armazena os dados do item comparado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea(cAlias)
		If cAlias == "ADZ"
			DbsetOrder(3)
		Else
			DbSetOrder(1)
		EndIf
		If DbSeek(cSeekOrig)	
			aStrut:= Ft300Strut(cAlias)	
			Ft600MtDad(aStrut,@aDados,cAlias)
		EndIf
	Else
		aEval(aStrut,{|cValue,nIndex| (aDados[nIndex+1,2,2]:= aDados[nIndex+1,3,2]:=If(aDados[nIndex+1,2,1] == aDados[nIndex+1,3,1],CLR_BLACK,CLR_HRED)) })
	EndIf	
Else
	aEval(aStrut,{|cValue,nIndex| (aDados[nIndex+1,2,2]:= aDados[nIndex+1,3,2]:=If(aDados[nIndex+1,2,1] == aDados[nIndex+1,3,1],CLR_BLACK,CLR_HRED)) })
EndIf

PmsDispBox(aDados,3,"",{40,120,120},,3,,RGB(250,250,250))

Return(.T.)
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600CtrMenu ³ Autor ³Vendas Clientes       ³ Data ³ 20/01/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que controla as propriedades do Menu PopUp.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Indice da tree                                           ³±±
±±³          ³ExpO2: Objeto do menu                                           ³±±
±±³          ³ExpO3: Objeto da tree                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Verdadeiro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600CtrMenu(nTree,oMenu,oTree)
Local cAlias	:= SubStr(oTree:GetCargo(),1,3)

If (cAlias $ "ADYAGP")
	oMenu:aItems[1]:Enable()
	If (nTree == 2)
		oMenu:aItems[2]:Enable()
	EndIf
Else
	oMenu:aItems[1]:Disable()
	If (nTree == 2)
		oMenu:aItems[2]:Enable()
	EndIf
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600MontaTree ³ Autor ³Vendas Clientes        ³ Data ³ 26/09/2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria o tree a partir do array. 				    			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da Tree                                              ³±±
±±³          ³ExpA2: Vetor com estrutura da tree                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Verdadeiro                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA300           	                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600MontaTree(oTree,aTree)
Local nItem := 0
Local cRes  := ""
Local cTipo := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta um tree a partir do array com a estrutura informados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(Len(aTree))

oTree:Reset()
oTree:BeginUpdate()	

For nItem:= 1 To Len(aTree)
	cTipo:= aTree[nItem,6]

	Do Case
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os bitmaps da Proposta Comercial.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case (aTree[nItem,1] $ "AGPADY")
			If (cTipo == "N")
				cRes:= "BPMSEDT4"
			Else
				cRes:= "BPMSEDT1"
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os bitmaps do Produto.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	Case (aTree[nItem,8] == "1")
			If (cTipo == "N")
				cRes:= "PMSTASK4"
			ElseIf (cTipo == "I")
				cRes:= "BMPINCLUIR"
			ElseIf (cTipo == "E")
				cRes:= "EXCLUIR"
			ElseIf (cTipo == "P")
				cRes:= "BPMSTSK4A_MDI"
			Else
				cRes:= "NOTE"
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica os bitmaps do Acessorio.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	Case (aTree[nItem,8] == "2")
			If (cTipo == "N")
				cRes:= "PMSTASK2"
			ElseIf (cTipo == "I")
				cRes:= "SDUSETDEL"
			ElseIf (cTipo == "E")
				cRes:= "SDUDRPTBL"
			ElseIf (cTipo == "P")
				cRes:= "BPMSTSK2A_MDI"
			Else
				cRes:= "S4WB005N"
			EndIf
    End Case
    
	oTree:TreeSeek(aTree[nItem,5])
	If nItem == 1
		oTree:AddItem(aTree[nItem,3]+Space(100),aTree[nItem,4],cRes,cRes,,,2)
	Else 
		oTree:AddItem(aTree[nItem,3],aTree[nItem,4],cRes,cRes,,,2)
	EndIf	
	IncProc()

Next nItem

DBENDTREE oTree
oTree:TreeSeek(aTree[1,4])
oTree:EndUpdate()
oTree:Refresh()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ft600Inf  ³ Autor ³Vendas Clientes        ³ Data ³ 30/09/2003    	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Legenda do comparador da oportunidade de venda.                	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1 -> Verdadeiro                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³FATA600                                                         	 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600Inf()
Local oDlg
Local oBmp1
Local oBmp2
Local oBmp3
Local oBmp4
Local oBmp5
Local oBmp6
Local oBmp7
Local oBmp8
Local oBmp9
Local oBmp10
Local oBut1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria tela com os bitmaps utilizados no tree para correta identificacao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DEFINE MSDIALOG oDlg TITLE STR0075 OF oMainWnd PIXEL FROM 0,0 TO 165,550 //"Legenda"

@ 2,3 TO 80,273 LABEL STR0075 PIXEL //"Legenda"

@ 8,10 BITMAP oBmp1 RESNAME "BPMSEDT1" SIZE 16,16 NOBORDER PIXEL
@ 8,20 SAY STR0001+STR0084 OF oDlg PIXEL //"Proposta Comercial"###" - Modificada"

@ 8,150 BITMAP oBmp2 RESNAME "BPMSEDT4" SIZE 16,16 NOBORDER PIXEL
@ 8,160 SAY STR0001+STR0083 OF oDlg PIXEL //"Proposta Comercial"###" - Não Alterada"

@ 20,10 BITMAP oBmp3 RESNAME "EXCLUIR" SIZE 16,16 NOBORDER PIXEL
@ 20,20 SAY STR0085+STR0081 OF oDlg PIXEL //"Produto"###" - Excluido"

@ 32,10 BITMAP oBmp4 RESNAME "NOTE" SIZE 16,16 NOBORDER PIXEL
@ 32,20 SAY STR0085+STR0080 OF oDlg PIXEL //"Produto"###" - Modificado"

@ 44,10 BITMAP oBmp5 RESNAME "BMPINCLUIR" SIZE 16,16 NOBORDER PIXEL
@ 44,20 SAY STR0085+STR0082 OF oDlg PIXEL //"Produto"###" - Incluido"

@ 56,10  BITMAP oBmp6 RESNAME "PMSTASK4" SIZE 16,16 NOBORDER PIXEL
@ 56,20  SAY STR0085+STR0083 OF oDlg PIXEL //"Produto"###" - Não Alterado"

@ 20,150 BITMAP oBmp7 RESNAME "SDUDRPTBL" SIZE 16,16 NOBORDER PIXEL
@ 20,160 SAY STR0086+STR0081 OF oDlg PIXEL //"Acessorio"###" - Excluido"

@ 32,150 BITMAP oBmp8 RESNAME "S4WB005N" SIZE 16,16 NOBORDER PIXEL
@ 32,160 SAY STR0086+STR0080 OF oDlg PIXEL //"Acessorio"###" - Modificado"

@ 44,150 BITMAP oBmp9 RESNAME "SDUSETDEL" SIZE 16,16 NOBORDER PIXEL
@ 44,160 SAY STR0086+STR0082 OF oDlg PIXEL //"Acessorio"###" - Incluido"

@ 56,150 BITMAP oBmp10 RESNAME "PMSTASK2" SIZE 16,16 NOBORDER PIXEL
@ 56,160 SAY STR0086+STR0083 OF oDlg PIXEL //"Acessorio"###" - Não Alterado"


DEFINE SBUTTON oBut1 FROM 65,244 TYPE 1  ACTION (oDlg:End())  ENABLE of oDlg

ACTIVATE MSDIALOG oDlg CENTERED

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ft600MtDadºAutor  ³Vendas CRM          º Data ³  19/01/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Preenche os dados da tabela de origem na estrutura de compa-º±±
±±º          ³racao                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ft600MtDad(aStrut,aDados,cAlias)

Local nLin	:= 0
Local cPref	:= PrefixoCpo(cAlias)
Local cCampo:= ""
Local nCpo	:= 0

For nLin := 2 to Len(aDados)
	
	cCampo	:= AllTrim(cPref + aDados[nLin,4])
	nCpo	:= aScan(aStrut,{|x| AllTrim(x[2]) == cCampo })
	
	If nCpo > 0
		If Empty(aStrut[nCpo,3]) .AND. aStrut[nCpo][8]=="C"
			aDados[nLin,2,1]:= FieldGet(FieldPos(aStrut[nCpo,2]))
		Else
			aDados[nLin,2,1]:= Transform(FieldGet(FieldPos(aStrut[nCpo,2])), aStrut[nCpo,3] )
		EndIf
		
		If	(ValType(aDados[nLin,2,1]) == "C" .AND. AllTrim(aDados[nLin,2,1]) == AllTrim(aDados[nLin,3,1]) ) .OR.;
			(aDados[nLin,2,1] == aDados[nLin,3,1])
			
			aDados[nLin,2,2]:= CLR_BLACK
			aDados[nLin,3,2]:= CLR_BLACK
			
		Else
		
			aDados[nLin,2,2]:= CLR_HRED
			aDados[nLin,3,2]:= CLR_HRED
		
		EndIf
	EndIf
Next nLin

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ValGrv  ºAutor  ³Vendas CRM          º Data ³  23/02/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida cada item da proposta se obteve excesso de desconto  º±±
±±º			 ³ou acrescimo.    						     			  	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro / Falso 				                      º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpN1: Opcao selecionada na aRotina                         º±±
±±º			 ³ExpO2: GetDados dos produtos                                º±±
±±º			 ³ExpO3: GetDados dos acessorios                              º±±
±±º			 ³ExpN4: Codigo salvo do semaforo                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600ValGrv(nOpcx,oGetDad1,oGetDad2,nSaveSx8)

Local aAreaACA  	:= ACA->(GetArea())   												//Guarda area atual.
Local aColsPrd  	:= oGetDad1:aCols    										   		//Acols de Produtos.
Local aColsAce  	:= oGetDad2:aCols    										   		//Acols de Acessorios.
Local cCodRepr  	:= ""																//Codigo do Grupo Representante.
Local nPosItem  	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_ITEM"}) 	    //Item.
Local nPosPVen  	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_PRCVEN"})  		//Preco Base.
Local nPosPBse  	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_PRCTAB"})  		//Preco da Tabela.
Local nPosDesc 		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_DESCON"})  		//% de Desconto.
Local nPosMoed 	 	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_MOEDA"})       //Moeda.
Local cSimbPrd  	:= SuperGetMv("MV_SIMB1")+Space(1) 									//Simbolo da Moeda padrao.
Local cSimbVar  	:= ""                     											//Simbolo da Moeda variavel.
Local cCodInt   	:= ""																//Codigo inteligente do vendedor.
Local aVdSup    	:= {}				  												//Retorna array vendedores superior
Local aMsgTmpPrd	:= {}      															//Array temporario que ira armazenar as mensagens da pasta produtos.
Local aMsgTmpAce	:= {}      															//Array temporario que ira armazenar as mensagens da pasta acessorios.
Local cMsgFinal 	:= STR0104			  												//"O limite estipulado para seu grupo foi excedido,deseja continuar a gravação?"
Local lRetorno  	:= .T.																//Retorno da validacao.
Local lBlqProp  	:= .F. 						   										//Define se a proposta comercial será bloqueada.
Local nPMxDesc  	:= 0 																//Percentual maximo de desconto.
Local nVMxDesc  	:= 0 																//Valor maximo de desconto.
Local nPMxAcr   	:= 0 																//Percentual maximo para acrescimo.
Local nVMxAcr  	 	:= 0 																//Valor maximo para acrescimo.
Local nPos      	:= 0                                                                //Posicao do array aMsgTmpPrd / aMsgTmpAce.
Local nX        	:= 0                                                                //Incremento utilizado no laco For.
Local nI 	    	:= 0															    //Incremento utilizado no laco For.
Local nPrdAloc 		:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_PRDALO"})      	//Produto de Alocacao.
Local nPFolder  	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_FOLDER"})      	//Folder.
Local nPProd    	:= aScan(oGetDad1:aHeader,{|x| AllTrim(x[2])=="ADZ_PRODUT"})      	//Produto.
Local nPosAbo   	:= 0 																//Posicao do item na ABO.
Local cChave		:= ""																//Chave	de busca.
Local cFolder		:= ""																//Folder atual.



If ( FindFunction("TxRelease") .AND. TxRelease() .AND. nPrdAloc > 0 )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Validacao dos produtos de alocacao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("ABO")
	DbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida pasta produtos. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFolder := "1"
	For nX := 1 To Len(oGetDad1:aCols)
		If oGetDad1:aCols[nX][nPrdAloc] == "1" .AND. !aTail(oGetDad1:aCols[nX])
			If !DbSeek(	xFilial("ABO")+M->ADY_PROPOS+M->ADY_PREVIS+cFolder+oGetDad1:aCols[nX][nPosItem]+oGetDad1:aCols[nX][nPProd] )
				cChave := cFolder+oGetDad1:aCols[nX][nPosItem]+oGetDad1:aCols[nX][nPProd]
				nPosAbo := aScan(aConfigAlo,{|x| x[1] == cChave } )
				If nPosAbo == 0
					MsgStop(STR0173,STR0174) 	//"Na aba produtos existem produtos do tipo alocação que não foram configurados."#"Atenção"
					lRetorno := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next nX
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida pasta acessorios. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		cFolder := "2"
		For nX := 1 To Len(oGetDad2:aCols)
			If oGetDad2:aCols[nX][nPrdAloc] == "1"  .AND. !aTail(oGetDad2:aCols[nX])
				If !DbSeek(	xFilial("ABO")+M->ADY_PROPOS+M->ADY_PREVIS+cFolder+oGetDad2:aCols[nX][nPosItem]+oGetDad2:aCols[nX][nPProd] )
					cChave := cFolder+oGetDad2:aCols[nX][nPosItem]+oGetDad2:aCols[nX][nPProd]
					nPosAbo := aScan(aConfigAlo,{|x| x[1] == cChave } )
					If nPosAbo == 0
						MsgStop(STR0175,STR0174) // "Na aba acessórios existem produtos do tipo alocação que não foram configurados."#"Atenção"
						lRetorno := .F.
						Exit
					EndIf
				EndIf
			EndIf
		Next nX
	EndIf
	
EndIf


If lRetorno
	
	If ( ADY->(FieldPos("ADY_VEND"))> 0 .AND. ACA->(FieldPos("ACA_PACRMX")) > 0 )
		
		cCodRepr :=	POSICIONE("SA3",1,xFilial("SA3")+M->ADY_VEND,"A3_GRPREP")
		cCodInt  := POSICIONE("SA3",1,xFilial("SA3")+M->ADY_VEND,"A3_NVLSTR")
		aVdSup   := Ft520Sup(cCodInt)
		
		DbSelectArea("ACA")
		DbSetOrder(1)
		
		If  DbSeek(xFilial("ACA")+cCodRepr)
			
			nPMxAcr  := ACA->ACA_PACRMX
			nVMxAcr  := ACA->ACA_VACRMX
			nPMxDesc := ACA->ACA_PDSCMX
			nVMxDesc := ACA->ACA_VDSCMX
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pasta Produtos. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nX := 1 To Len(aColsPrd)
			
			If !aTail(aColsPrd[nX]) .AND. !Empty(aColsPrd[nX][nPProd])
				
				cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+aColsPrd[nX][nPosMoed]))+Space(1)     			//Simbolo variavel
				
				If aColsPrd[nX][nPosPVen] > aColsPrd[nX][nPosPBse]
					
					nPos := aScan(aMsgTmpPrd,{|x| AllTrim(x[1]) == STR0105}) 								//"acréscimo"
					nCPPrcVen :=  aColsPrd[nX][nPosPBse] + ((aColsPrd[nX][nPosPBse]/100) * nPMxAcr)     	//Preco de Venda com percentual de acrescimo.
					nCVPrcVen :=  aColsPrd[nX][nPosPBse] + nVMxAcr 										  	//Preco de Venda com valor de acrescimo.
					
					If  nPMxAcr <> 0
						
						If  aColsPrd[nX][nPosPVen] >  nCPPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpPrd,{STR0105,{{STR0107+aColsPrd[nX][nPosItem]+STR0106,;  							    //acréscimo//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})     	   		//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpPrd[nPos][2],{STR0107+aColsPrd[nX][nPosItem]+STR0106,; 								//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}) 			   		//"Valor máximo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
					If  nVMxAcr <> 0
						
						If aColsPrd[nX][nPosPVen] > nCVPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpPrd,{STR0105,{{STR0107+aColsPrd[nX][nPosItem]+STR0111,;								//acréscimo//"Item - "//" - atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}})			   		//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpPrd[nPos][2],{STR0107+aColsPrd[nX][nPosItem]+STR0111,; 								//"Item - "//" - atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(Transform(nCVPrcVen,"@E 999,999,999.99")))})					//"Valor máximo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
				ElseIf aColsPrd[nX][nPosPVen] < aColsPrd[nX][nPosPBse]
					
					nPos := aScan(aMsgTmpPrd,{|x| AllTrim(x[1]) == STR0112})							    //"desconto"
					nCPPrcVen :=  aColsPrd[nX][nPosPBse] - ((aColsPrd[nX][nPosPBse]/100) * nPMxDesc)  	//Preco de Venda com percentual de desconto
					nCVPrcVen :=  aColsPrd[nX][nPosPBse] - nVMxDesc  							   	   		//Preco de Venda com valor de desconto
					
					
					If nPMxDesc <>  0
						
						If   aColsPrd[nX][nPosDesc] > nPMxDesc
							
							If nPos == 0
								aAdd(aMsgTmpPrd,{STR0112,{{STR0107+aColsPrd[nX][nPosItem]+STR0106,; 								//"desconto"//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})			   		//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpPrd[nPos][2],{STR0107+aColsPrd[nX][nPosItem]+STR0106,;							   		//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))})   				//"Valor máximo permitido: "
								
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
					If nVMxDesc <> 0
						
						If  aColsPrd[nX][nPosPVen] < nCVPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpPrd,{STR0112,{{STR0107+aColsPrd[nX][nPosItem]+STR0111,;  								//"desconto"//"Item -//"- atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0113+cSimbVar+Alltrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}}) 		   		//"Valor mínimo permitido: "
							Else
								aAdd(aMsgTmpPrd[nPos][2],{STR0107+aColsPrd[nX][nPosItem]+STR0111,;									//"Item -//"- atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsPrd[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0113+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))})			   		//"Valor mínimo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pasta Acessorios. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nX := 1 To Len(aColsAce)
			
			If !aTail(aColsAce[nX]) .AND. !Empty(aColsAce[nX][nPProd])
				
				cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+aColsAce[nX][nPosMoed]))+Space(1)     				//Simbolo variavel
				
				If aColsAce[nX][nPosPVen] > aColsAce[nX][nPosPBse]
					
					nPos := aScan(aMsgTmpAce,{|x| AllTrim(x[1]) == STR0105}) 								 	//"acréscimo"
					nCPPrcVen :=  aColsAce[nX][nPosPBse] + ((aColsAce[nX][nPosPBse]/100) * nPMxAcr)     		//Preco de Venda com percentual de acrescimo.
					nCVPrcVen :=  aColsAce[nX][nPosPBse] + nVMxAcr 										 		//Preco de Venda com valor de acrescimo.
					
					If  nPMxAcr <> 0
						
						If  aColsAce[nX][nPosPVen] >  nCPPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpAce,{STR0105,{{STR0107+aColsAce[nX][nPosItem]+STR0106,;  							    //acréscimo//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})     			//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpAce[nPos][2],{STR0107+aColsAce[nX][nPosItem]+STR0106,; 								//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}) 			   		//"Valor máximo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
					If  nVMxAcr <> 0
						
						If aColsAce[nX][nPosPVen] > nCVPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpAce,{STR0105,{{STR0107+aColsAce[nX][nPosItem]+STR0111,;								//acréscimo//"Item - "//" - atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}})					//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpAce[nPos][2],{STR0107+aColsAce[nX][nPosItem]+STR0111,; 								//"Item - "//" - atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(Transform(nCVPrcVen,"@E 999,999,999.99")))})					//"Valor máximo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
				ElseIf aColsAce[nX][nPosPVen] < aColsAce[nX][nPosPBse]
					
					nPos := aScan(aMsgTmpAce,{|x| AllTrim(x[1]) == STR0112})							    //"desconto"
					nCPPrcVen :=  aColsAce[nX][nPosPBse] - ((aColsAce[nX][nPosPBse]/100) * nPMxDesc)  	//Preco de Venda com percentual de desconto.
					nCVPrcVen :=  aColsAce[nX][nPosPBse] - nVMxDesc  							   			//Preco de Venda com valor de desconto.
					
					
					If nPMxDesc <>  0
						
						If   aColsAce[nX][nPosDesc] > nPMxDesc
							
							If nPos == 0
								aAdd(aMsgTmpAce,{STR0112,{{STR0107+aColsAce[nX][nPosItem]+STR0106,; 								//"desconto"//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})					//"Valor máximo permitido: "
							Else
								aAdd(aMsgTmpAce[nPos][2],{STR0107+aColsAce[nX][nPosItem]+STR0106,;									//"Item - "//" - atingiu por percentual."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))})   				//"Valor máximo permitido: "
								
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
					If nVMxDesc <> 0
						
						If  aColsAce[nX][nPosPVen] < nCVPrcVen
							
							If nPos == 0
								aAdd(aMsgTmpAce,{STR0112,{{STR0107+aColsAce[nX][nPosItem]+STR0111,;  								//"desconto"//"Item -//"- atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),; 		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),; 		//"Valor liberado: "
								STR0113+cSimbVar+Alltrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}}) 				//"Valor mínimo permitido: "
							Else
								aAdd(aMsgTmpAce[nPos][2],{STR0107+aColsAce[nX][nPosItem]+STR0111,;									//"Item -//"- atingiu por valor máximo."
								STR0108+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPBse],"@E 999,999,999.99"))),;		//"Preço de tabela: "
								STR0109+cSimbVar+AllTrim(cValToChar(TransForm(aColsAce[nX][nPosPVen],"@E 999,999,999.99"))),;		//"Valor liberado: "
								STR0113+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))})					//"Valor mínimo permitido: "
							EndIf
							
							Loop
							
						EndIf
						
					EndIf
					
				EndIf
				
			EndIf
			
		Next nX
		
		If Len(aMsgTmpPrd) > 0 .OR. Len(aMsgTmpAce) > 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pasta Produtos. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			For nI := 1 To Len(aMsgTmpPrd)
				
				If nI == 1
					cMsgFinal += chr(10)+chr(10)+STR0180+chr(10)	//"Pasta - Produtos"
				EndIf
				
				If aMsgTmpPrd[nI][1] == STR0105 //"acréscimo"
					cMsgFinal += chr(10)+STR0114+aMsgTmpPrd[nI][1]+STR0115+chr(10)+; 												//"Limite de "//" estipulado."
					"-----------------------------------------------"+chr(10)+;
					IIF(nPMxAcr <> 0,STR0116+AllTrim(cValToChar(nPMxAcr))+" %"+chr(10),"")+; 	   									//"Percentual máximo: "
					IIF(nVMxAcr <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxAcr,"@E 999,999,999.99")))+chr(10),"")+; 	//"Valor máximo: "
					"-----------------------------------------------"
				Else
					cMsgFinal += chr(10)+STR0114+aMsgTmpPrd[nI][1]+STR0115+chr(10)+; 												//"Limite de "//" estipulado."
					"-----------------------------------------------"+chr(10)+;
					IIF(nPMxDesc <> 0,STR0116+AllTrim(cValToChar(nPMxDesc))+" %"+chr(10),"")+;									//"Percentual máximo: "
					IIF(nVMxDesc <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxDesc,"@E 999,999,999.99")))+chr(10),"")+;	//"Valor máximo: "
					"-----------------------------------------------"
				EndIf
				
				For nX := 1 To Len(aMsgTmpPrd[nI][2])
					
					cMsgFinal += chr(10)+aMsgTmpPrd[nI][2][nX][1]+chr(10)+aMsgTmpPrd[nI][2][nX][2]+;
					chr(10)+aMsgTmpPrd[nI][2][nX][3]+chr(10)+aMsgTmpPrd[nI][2][nX][4]+chr(10)+;
					"-----------------------------------------------"
					
				Next nX
				
			Next nI
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pasta Acessorios. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			For nI := 1 To Len(aMsgTmpAce)
				
				If nI == 1
					cMsgFinal += chr(10)+chr(10)+STR0181+chr(10)	//"Pasta - Acessórios"
				EndIf
				
				If aMsgTmpAce[nI][1] == STR0105 //"acréscimo"
					cMsgFinal += chr(10)+STR0114+aMsgTmpAce[nI][1]+STR0115+chr(10)+; 			   									//"Limite de "//" estipulado."
					"-----------------------------------------------"+chr(10)+;
					IIF(nPMxAcr <> 0,STR0116+AllTrim(cValToChar(nPMxAcr))+" %"+chr(10),"")+; 										//"Percentual máximo: "
					IIF(nVMxAcr <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxAcr,"@E 999,999,999.99")))+chr(10),"")+; 	//"Valor máximo: "
					"-----------------------------------------------"
				Else
					cMsgFinal += chr(10)+STR0114+aMsgTmpAce[nI][1]+STR0115+chr(10)+; 			   									//"Limite de "//" estipulado."
					"-----------------------------------------------"+chr(10)+;
					IIF(nPMxDesc <> 0,STR0116+AllTrim(cValToChar(nPMxDesc))+" %"+chr(10),"")+;									//"Percentual máximo: "
					IIF(nVMxDesc <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxDesc,"@E 999,999,999.99")))+chr(10),"")+; //"Valor máximo: "
					"-----------------------------------------------"
				EndIf
				
				For nX := 1 To Len(aMsgTmpAce[nI][2])
					
					cMsgFinal += chr(10)+aMsgTmpAce[nI][2][nX][1]+chr(10)+aMsgTmpAce[nI][2][nX][2]+;
					chr(10)+aMsgTmpAce[nI][2][nX][3]+chr(10)+aMsgTmpAce[nI][2][nX][4]+chr(10)+;
					"-----------------------------------------------"
					
				Next nX
				
			Next nI
			
			If AVISO(STR0096,cMsgFinal,{STR0118,STR0119},3) == 1    //Sim#Não
				If Len(aVdSup) > 0   //A proposta sera bloqueada somente se o vendedor tiver superiores na sua estrutura de venda.
					lBlqProp := .T.
				EndIf
				MsgRun(STR0057,,{|| A600GrvRun(nOpcx,oGetDad1,oGetDad2,nSaveSx8,lBlqProp) } )
			Else
				lRetorno := .F.
			EndIf
			
		Else
			MsgRun(STR0057,,{|| A600GrvRun(nOpcx,oGetDad1,oGetDad2,nSaveSx8,lBlqProp) } )
		EndIf
		
	Else
		MsgRun(STR0057,,{|| A600GrvRun(nOpcx,oGetDad1,oGetDad2,nSaveSx8,lBlqProp) } )
	EndIf
	
EndIf
RestArea(aAreaACA)

Return(lRetorno)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600LProp	  ºAutor  ³Vendas CRM          º Data ³  23/02/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Localiza proposta bloqueada.  							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro / Falso 				                      º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Codigo do Vendedor                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600LProp(cCodVSup)

Local aArea := GetArea()  													//Guarda area atual.
Local cQuery   := ""     							   						//Armazena a query.
Local cCodInt  := POSICIONE("SA3",1,xFilial("SA3")+cCodVSup,"A3_NVLSTR") 	//Codigo inteligente.
Local aVendSub := Ft520Sub(cCodInt)              							//Array com vendedores subordinados.
Local cVendSub := ""                                                        //Vendedores superiores.
Local cAlias   := "LCPBLQ"                                                  //Tabela temporaria.
Local lAchou	   := .F.
Local nX 	   := 0                  									    //Incremento utilizado no laco For.

If Len(aVendSub) > 0
	
	For nX := 1 to Len(aVendSub)
		cVendSub += "'"+aVendSub[nX]+"',"
	Next nX
	
	cVendSub := Substr(cVendSub,1,Len(cVendSub)-1)
	
	cQuery := "SELECT 1 RETORNO "
	
	If Alltrim(TcGetDB()) == "DB2"
		cQuery += " FROM TABLE (VALUES 1) AS TBX "
	ElseIf Alltrim(TcGetDB()) == "ORACLE"
		cQuery += " FROM DUAL "  
	Else 		
		cQuery += " FROM "+ RetSqlName('ADY') + " TBX "  
  	EndIf
	
	cQuery	+= " WHERE EXISTS(SELECT ADY_STATUS FROM " + RetSqlName("ADY")
	cQuery	+= " WHERE ADY_FILIAL = '"+xFilial("ADY")+"' AND ADY_VEND IN ("+cVendSub+")  AND  ADY_STATUS = 'F' AND D_E_L_E_T_ = ' ')"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	
	If (cAlias)->(!EOF())  .AND. (cAlias)->RETORNO > 0
		lAchou := .T.
	EndIf
	
	(cAlias)->(dbclosearea())
	
EndIf

RestArea(aArea)

Return(lAchou)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600DesbP   ºAutor  ³Vendas CRM          º Data ³  23/02/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela para aprovacao das proposta(s) bloqueada(s).           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro                                            º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Codigo do Vendedor                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600DesbP(cCodVSup)

Local oGrpProp      		//Objeto Grupo Box
Local oGrpPesq	   			//Objeto Grupo Box
Local oBtn1         		//Objeto Button Pesquisar
Local oBtn2    				//Objeto Button Proximo
Local oBtn3    				//Objeto Button Visualizar
Local oBtn4   				//Objeto Button Aprovar
Local oBtn5    				//Objeto Button Sair
Local oBtn6    				//Objeto Button Sair
Local oGet1    				//Objeto Get
Local oPanel1  				//Objeto Panel
Local oPanel2 				//Objeto Panel
Local oBrwPBlq 			    //Objeto Browse Proposta bloqueadas
Local cGet1 := Space(60)    //Espaco na caixa de texto
Local aPropBlq := A600BProp(cCodVSup)
Static oDlg 				//Objeto MSDialog Proposta(s) bloqueada(s)

If Len(aPropBlq) > 0
	
	DEFINE MSDIALOG oDlg TITLE STR0088 FROM 000, 000  TO 340,791 PIXEL  //Proposta(s) Bloqueada(s)
	
	oPanel1 := TPanel():New(00,00,/*cText*/,oDlg,/*oFont*/,/*lCentered*/,;
	/*uParam7*/,/*nClrText*/,/*nClrBack*/,;
	350,145,/*lLowered*/,/*lRaised*/)
	
	oPanel2 := TPanel():New(00,00,/*cText*/,oDlg,/*oFont*/,/*lCentered*/,;
	/*uParam7*/,/*nClrText*/,/*nClrBack*/,;
	350,026,/*lLowered*/,/*lRaised*/)
	
	@ 001, 001 GROUP oGrpProp TO 143, 397 PROMPT STR0089 OF oPanel1 PIXEL  //"Proposta bloqueadas criadas pelos vendedores em sua célula de vendas"
	@ 000, 001 GROUP oGrpPesq TO 024, 200 PROMPT STR0090 OF oPanel2 PIXEL //"Pesquisa"
	@ 008, 004 MSGET oGet1 VAR cGet1 SIZE 093, 010 OF oPanel2 PIXEL
	@ 008, 108 BUTTON oBtn1 PROMPT STR0091 SIZE 037, 012 OF oPanel2 PIXEL ACTION IIF(A600Pesq(oBrwPBlq,cGet1, .T. ),oGet1:SetColor(CLR_BLACK,CLR_WHITE),oGet1:SetColor(CLR_WHITE,CLR_HRED))//"&Pesquisar"
	@ 008, 156 BUTTON oBtn2 PROMPT STR0092 SIZE 037, 012 OF oPanel2 PIXEL ACTION IIF(A600Pesq(oBrwPBlq,cGet1, .F. ),oGet1:SetColor(CLR_BLACK,CLR_WHITE),oGet1:SetColor(CLR_WHITE,CLR_HRED))//"Proximo"
	@ 008, 214 BUTTON oBtn3 PROMPT STR0093 SIZE 037, 012 OF oPanel2 PIXEL ACTION A600Mnt("ADY",oBrwPBlq:aArray[oBrwPBlq:nAt,5],2)//"&Visualizar"
	@ 008, 262 BUTTON oBtn4 PROMPT STR0125 SIZE 037, 012 OF oPanel2 PIXEL ACTION IIF(A600RProp(oBrwPBlq,cCodVSup),oDlg:End(),Nil) //"Atualizar"
	@ 008, 310 BUTTON oBtn5 PROMPT STR0094 SIZE 037, 012 OF oPanel2 PIXEL ACTION IIF(A600AProp(oBrwPBlq),oDlg:End(),Nil)//"Aprovar"
	@ 008, 358 BUTTON oBtn6 PROMPT STR0097 SIZE 037, 012 OF oPanel2 PIXEL ACTION oDlg:End()//"&Sair"
	
	oBrwPBlq := FWBrwProp(oPanel1,aPropBlq)
	
	// Don't change the Align Order
	oPanel1:Align := CONTROL_ALIGN_ALLCLIENT
	oPanel2:Align := CONTROL_ALIGN_BOTTOM
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
Else
	AVISO(STR0096,STR0098,{STR0099},1)  //"Não há proposta(s) bloqueada(s) para aprovação"//"Fechar"
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600BProp   ºAutor  ³Vendas CRM          º Data ³  23/02/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca propostas bloqueadas.   							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpA1: Propostas Bloqueadas	     	                      º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Codigo do Vendedor                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600BProp(cCodVSup)

Local aArea     := GetArea()  													//Guarda area atual.
Local cQuery    := ""     							   						//Armazena a query.
Local cEntidad  := ""       													//Entidade Cliente ou  Prospect.
Local cNome     := ""                 										//Nome.
Local cCodInt   := POSICIONE("SA3",1,xFilial("SA3")+cCodVSup,"A3_NVLSTR") 	//Codigo inteligente.
Local aVendSub  := Ft520Sub(cCodInt)              							//Array com vendedores subordinados.
Local cVendSub  := ""                                                        //Vendedores superiores.
Local cAlias    := "TMPBLQ"                                                  //Tabela temporaria.
Local aRet := {}
Local nX 	    := 0                  									    //Incremento utilizado no laco For.

If Len(aVendSub) > 0
	
	For nX := 1 to Len(aVendSub)
		cVendSub += "'"+aVendSub[nX]+"',"
	Next nX
	
	cVendSub := Substr(cVendSub,1,Len(cVendSub)-1)
	
	cQuery	:= "SELECT ADY_PROPOS,ADY_DATA,ADY_ENTIDA,ADY_CODIGO,ADY_LOJA,R_E_C_N_O_ FROM " + RetSqlName("ADY")
	cQuery	+= " WHERE ADY_FILIAL = '"+xFilial("ADY")+"' AND ADY_VEND IN ("+cVendSub+")  AND  ADY_STATUS = 'F' AND D_E_L_E_T_ = ' '"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	
	While (cAlias)->(!EOF())
		
		If (cAlias)->ADY_ENTIDA == "1"
			cEntidad := STR0122 //"Cliente"
			cNome := POSICIONE("SA1",1,xFilial("SA1")+(cAlias)->ADY_CODIGO+(cAlias)->ADY_LOJA,"A1_NOME")
		Else
			cEntidad := STR0123 //"Prospect"
			cNome := POSICIONE("SUS",1,xFilial("SSU")+(cAlias)->ADY_CODIGO+(cAlias)->ADY_LOJA,"US_NOME")
		EndIf
		
		aAdd(aRet,{(cAlias)->ADY_PROPOS,STOD((cAlias)->ADY_DATA),cEntidad,cNome,(cAlias)->R_E_C_N_O_})
		
		(cAlias)->(DbSkip())
	End
	
	(cAlias)->(dbclosearea())
	
EndIf

RestArea(aArea)

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FWBrwProp  ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Browse para marcacao da(s) proposta(s) bloqueada(s)        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpO: Objeto oBrowse                                       º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpO1: Objeto oPanel1                                      º±±
±±º          ³ExpA2: Proposta(s) bloqueada(s)                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FwBrwProp(oPanel1,aPropBlq)

Local oBrowse   						   					//Objeto Browse
Local aBrowse  		:= aPropBlq        					  	//Array com a(s) proposta(s) bloqueada(s)
Local nRow 			:= 09  		   						  	//coordenada vertical.
Local nCol      	:= 03 	   		   						//coordenada horizontal.
Local nWidth    	:= 392			   						//largura em pixels do objeto.
Local nHeight   	:= 130		  	    	 				//altura em pixels do objeto.
Local aHeaders  	:={STR0100,STR0101,STR0102,STR0103}    //título dos campos no cabeçalho. ##"Proposta"#"Data"#"Entidade"#"Nome"##
Local aColSizes 	:={30,30,35,142}           				// largura das colunas.
Local bLDblClick 	:= {|| }								//bloco de codigo que será executado quando clicar duas vezes no objeto.
Local uParam20 		:= .F.    								//Compatibilidade.
Local lPixel    	:=.T.    							    //Considera as coordenadas passadas em pixels.
Local uParam24  	:=.F.    							    //Compatibilidade.


oBrowse := TCBrowse():New(nRow,nCol,nWidth,nHeight,/*bLine*/,aHeaders,aColSizes,;
oPanel1,/*cField*/,/*uValue1*/,/*uValue2*/,/*bChange*/,bLDblClick,;
/*bRClick*/,/*oFont*/,/*oCursor*/,/*nClrFore*/,/*nClrBack*/,/*cMsg*/,;
uParam20,/*cAlias*/,lPixel,/*bWhen*/,uParam24,/*bValid*/,/*lHScroll*/,/*lVScroll*/)

oBrowse:SetArray(aBrowse)
oBrowse:bLine := {|| {;
aBrowse[oBrowse:nAt,1],;
aBrowse[oBrowse:nAt,2],;
aBrowse[oBrowse:nAt,3],;
aBrowse[oBrowse:nAt,4];
}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Troca a imagem no duplo click do mouse.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowse:bLDblClick := {|| A600Mnt("ADY",aBrowse[oBrowse:nAt,5],2) ,;
oBrowse:DrawSelect()}

// Scroll type
oBrowse:nScrollType := 0

Return(oBrowse)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600AProp  ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Aprova proposta bloqueada.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro / Falso                                   º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpO1: Objeto oBrwPBlq                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600AProp(oBrwPBlq)

Local aAreaADY := ADY->(GetArea())     		   	 //Guarda area atual
Local cProposta  := oBrwPBlq:aArray[oBrwPBlq:nAt,1] //Codigo da proposta
Local lFecha   := .F.         						 //Fecha a tela proposta(s) bloqueada(s)
Local lIntECM := SuperGetMv("MV_CRMXECM",,.F.)
Local cIdECM := ""

DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)
	
	If ADY->ADY_STATUS == "F"
		
		If MSGYESNO(STR0095,STR0096) //"&Aprovar" //"Deseja fazer aprovação desta proposta?"//"Atenção!"
			
			RecLock("ADY",.F.)
			ADY->ADY_STATUS := "A"
			MsUnlock()
			
			If lIntECM
				
				DbSelectArea("AGY")
				DbSetOrder(2)
				
				If DbSeek(xFilial("AGY")+ADY->ADY_PROPOS+ADY->ADY_PREVIS)
					cIdECM := AllTrim(AGY->AGY_IDECM)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza o status da proposta no ECM.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
						MsgRun(STR0129,,{|| A600ATECM(cEmpAnt,cFilAnt,cProposta,cIdECM,"S")}) //"Aprovando a proposta no By You ECM..."
					EndIf
						
				EndIf
				
			EndIf
			
			aDel(oBrwPBlq:aArray,oBrwPBlq:nAt)
			aSize(oBrwPBlq:aArray,Len(oBrwPBlq:aArray)-1)
			
		EndIf
		
	ElseIf ADY->ADY_STATUS == "A"
		AVISO(STR0096,STR0124,{STR0099},1) //"Atenção!"//"Proposta já foi aprovada por outro usuário!"//"Fechar"
		aDel(oBrwPBlq:aArray,oBrwPBlq:nAt)
		aSize(oBrwPBlq:aArray,Len(oBrwPBlq:aArray)-1)
	EndIf
	
	If Len(oBrwPBlq:aArray) == 0
		lFecha := .T.
	Else
		oBrwPBlq:Refresh()
	EndIf
	
EndIf

RestArea(aAreaADY)

Return(lFecha)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600RProp  ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o Browse									         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro/Falso                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpO1: Objeto Browse                                       º±±
±±º          ³ExpC2: Codigo do Vendendor                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600RProp(oBrwPBlq,cCodVSup)

Local aBrwRProp := A600BProp(cCodVSup)
Local lFecha  := .F.

oBrwPBlq:SetArray(aBrwRProp)

oBrwPBlq:bLine := {|| {;
aBrwRProp[oBrwPBlq:nAt,1],;
aBrwRProp[oBrwPBlq:nAt,2],;
aBrwRProp[oBrwPBlq:nAt,3],;
aBrwRProp[oBrwPBlq:nAt,4]}}

If Len(oBrwPBlq:aArray) == 0
	lFecha := .T.
	AVISO(STR0096,STR0098,{STR0099},1)  //"Não há proposta(s) bloqueada(s) para aprovação"//"Fechar"
	aBrwRProp := {}
Else
	oBrwPBlq:Refresh()
EndIf

oBrwPBlq:Refresh()

Return(lFecha)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³A600Pesq  ºAutor  ³Vendas CRM          º Data ³  31/01/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Localiza as propostas bloqueadas no objeto browse           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³A600DesbP                                                   º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro/Falso                                      º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpO1: Objeto Browse                                        º±±
±±º          ³ExpC2: String a ser localizada                              º±±
±±º          ³ExpL2: Procura desde o inicio                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600Pesq(oBrowse,cString,lInicio)

Static nStartLine	   			// Controle de proxima procura
Static nStartCol				// Coluna inicial
Local nCount 	:= 0			// Contador temporário
Local nCount2	:= 0			// Contador temporário
Local lAchou	:= .F.			// Se encontrou a informacao desejada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a variável da linha inicial de procura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(nStartLine) <> "N"
	nStartLine := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a variável da coluna inicial de procura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(nStartCol) <> "N"
	nStartCol := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se é para procurar desde o início.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInicio
	nStartLine	:= 1
	nStartCol	:= 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura em todas as linhas e colunas pelo conteúdo solicitado.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount := nStartLine To Len(oBrowse:aArray)
	For nCount2 := nStartCol To Len(oBrowse:aArray[nCount])
		If ValType(oBrowse:aArray[nCount][nCount2]) $('C,D')
			If Upper(AllTrim(cString)) $ Upper(AllTrim(oBrowse:aArray[nCount][nCount2]))
				oBrowse:nAt := nCount
				oBrowse:Refresh()
				nStartLine	:= nCount
				nStartCol	:= nCount2 + 1
				lAchou := .T.
				Exit
			EndIf
		EndIf
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se já encontrou um resultado, saia.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAchou
		Exit
	Else
		nStartCol := 1
	EndIf
Next
Return lAchou

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ECM    ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria um processo de aprovacao de proposta no ECM.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600ECM()

Local aRet 	   	:= {} 													  	   		//Array com retorno da funcao BIStartTask.
Local cECMUser  := SuperGetMv("MV_ECMUSER",,"adm")                                  //Usuario com acesso ao ECM
Local cECMPsw   := SuperGetMv("MV_ECMPSW",,"adm")                                  //Senha de acesso ao ECM
Local cCodInt   := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_NVLSTR")		//Codigo inteligente do vendedor.
Local aVendSup  := Ft520Sup(cCodInt)  												//Retorna array vendedores superior
Local aUsrSup 	:= {} 									    	                    //Usuarios dos vendedores superior
Local cXML 		:= A600PXML(ADY->ADY_PROPOS) 							    		//Retorna XML com os dados da proposta.
Local nPos 		:= 0    															//Posicao do array utilizado no tratamento de erro.
Local nX   		:= 0    															//Incremento utilizado no laco For.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com usuarios dos vendedores superior ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nX := 1 to Len(aVendSup)
	If Len(aVendSup[nX][2]) > 2 .AND. !Empty(aVendSup[nX][3])
		aAdd(aUsrSup,AllTrim(aVendSup[nX][3]))
	EndIf
Next nX

If Len(aUsrSup) > 0
	
	aRet := BIStartTask("FATA600",ADY->ADY_PROPOS+ADY->ADY_PREVIS,"FATA600",STR0121,cXML,{},.T.,0,aUsrSup,cECMUser,"MD5:" + md5(cECMPsw))  //Proposta bloqueada.
	
	nPos := aScan( aRet, { |x| x[1] == "ERROR" } )
	if nPos > 0
		msgStop(STR0120+ aRet[nPos][2] )
	endif
	
EndIf


If Len(aVendSup) > 0 .AND. nPos == 0
	
	DbSelectArea("AGY")
	DbSetOrder(1)
	
	For nX := 1 To Len(aVendSup)
		RecLock("AGY",.T.)
		AGY->AGY_FILIAL	:= xFilial("AGY")
		AGY->AGY_IDECM 	:= aRet[2][2]
		AGY->AGY_PROPOS := ADY->ADY_PROPOS
		AGY->AGY_REVPRO := ADY->ADY_PREVIS
		AGY->AGY_CODUSR	:= aVendSup[nX][3]
		AGY->AGY_USER	:= AllTrim(UsrRetName(aVendSup[nX][3]))
		MsUnLock()
	Next nX
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³BiEcmInteg ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorno dos parametros do ECM ao WebService.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro                                           º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Processo                             			     º±±
±±º          ³ExpC2: Id do Processo										 º±±
±±º          ³ExpC3: Id do ECM											 º±±
±±º          ³ExpC4: Parametros											 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function biEcmInteg(xTpProcess,xIdPrt,xIdEcm,xParams)

Local cTpProc := xTpProcess		//Processo.
Local cIdPrt  := xIdPrt			//Id Protheus.
Local cIdECM  := xIdEcm			//Id ECM.
Local cParams := xParams   		//Params de retorno.

Do Case
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³SIGAFAT - Atualiza o status da Proposta	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Case cTpProc == "FATA600"
		A600ATProp(cIdPrt,cParams,cIdECM)
EndCase

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ATProp ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o status da proposta.							 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro		                                     º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Codigo da Proposta                                  º±±
±±º			 ³ExpC2: Parametros		                                     º±±
±±º			 ³ExpC3: Id do ECM			                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600ATProp(cProposta,cParams,cIdECM)

Local aAreaADY := ADY->(GetArea())  //Guarda a area atual
Local cStatus  := Substr(cParams,Len(cParams),1)  //Retorna o status de aprovacao da proposta.
Local cUsuario := Substr(cParams,1,At("|",cParams)-1)
 
If cStatus == "S"
	
	DbSelectArea("ADY")
	DbSetOrder(1)
	     
	If DbSeek(xFilial("ADY")+cProposta)
		
		If 	ADY->ADY_STATUS == "F"
			RecLock("ADY",.F.)
			ADY->ADY_STATUS := "A"
			MsUnlock()
		EndIf 
		
	EndIf
	
	DbSelectArea("AGY")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AGY")+PADR(cIdECM,TAMSX3("AGY_IDECM")[1])+PADR(cUsuario,TAMSX3("AGY_USER")[1]))
		
		If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
			RecLock("AGY",.F.)
			AGY->AGY_STATUS := cStatus
			AGY->AGY_TPAPV  := "U"
			AGY->AGY_DTFIM  := DDATABASE
			MsUnLock()
			
			StartJob("A600ATECM",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cProposta,cIdECM,cStatus,.T.)
			
		EndIf
		
		
		
	EndIf
	
ElseIf cStatus == "N"
	
	DbSelectArea("AGY")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AGY")+PADR(cIdECM,TAMSX3("AGY_IDECM")[1])+PADR(cUsuario,TAMSX3("AGY_USER")[1]))
		
		If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
			RecLock("AGY",.F.)
			AGY->AGY_STATUS := cStatus
			AGY->AGY_TPAPV  := "U"
			AGY->AGY_DTFIM  := DDATABASE
			MsUnLock()
			
			StartJob("A600ATECM",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cProposta,cIdECM,cStatus,.T.)
			
		EndIf
		
		
	EndIf
	
EndIf

RestArea(aAreaADY) //Restaura a area

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ECM    ºAutor  ³Vendas CRM          º Data ³  31/01/11 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria XML com os dados da proposta.			             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                    º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro                                           º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºParametros³ExpC1: Codigo da Proposta                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600PXML(cProposta)

Local aAreaADY  := ADY->(GetArea())						   						//Guarda a area atual
Local aAreaACA  := ACA->(GetArea())						   						//Guarda a area atual
Local aAreaAD1  := AD1->(GetArea())                           						//Guarda a area atual
Local aAreaADZ  := ADZ->(GetArea()) 						   						//Guarda a area atual
Local cSimb 	:= Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)   						//Moeda padrao
Local cCodRepr  := ""															    //Codigo do grupo representante
Local cNomVend  := ""															    //Nome do vendedor
Local cEntidad  := ""
Local cNome 	:= ""
Local cXml 		:= ""  										   						//Armazena XML com os dados da proposta
Local cSimbVar  := ""               												//Moeda variavel
Local cDscOp    := ""               						 					    //Descricao da oportunidade
Local cDescRep  := ""                                        					    //Descricao do representante
Local dDtCad    := ""              							   						//Data de cadastro da oportunidade
Local nTotProp 	:= 0                 						 						//Valor total da proposta
Local nPMxDesc  := 0 			     						   						//Percentual maximo de desconto.
Local nVMxDesc  := 0 		         						   						//Valor maximo de desconto.
Local nPMxAcr   := 0 				 						   						//Percentual maximo para acrescimo.
Local nVMxAcr   := 0 		        						  						//Valor maximo para acrescimo.


DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)
	
	cCodRepr  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_GRPREP")    //Codigo do grupo representante
	cNomVend  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_NOME")      //Nome do vendedor
	
	
	DbSelectArea("AD1")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AD1")+ADY->ADY_OPORTU)
		cDscOp   := Alltrim(AD1->AD1_DESCRI)
		dDtCad	 := AD1->AD1_DATA
	EndIf
	
	DbSelectArea("ACA")
	DbSetOrder(1)
	
	If DbSeek(xFilial("ACA")+cCodRepr)
		
		cDescRep := Alltrim(ACA->ACA_DESCRI)
		nPMxAcr  := ACA->ACA_PACRMX
		nVMxAcr  := ACA->ACA_VACRMX
		nPMxDesc := ACA->ACA_PDSCMX
		nVMxDesc := ACA->ACA_VDSCMX
		
	EndIf
	
	
	If ADY->ADY_ENTIDA == "1"
		cEntidad := Upper(STR0122) //"Cliente"
		cNome := POSICIONE("SA1",1,xFilial("SA1")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"A1_NOME")
	Else
		cEntidad := Upper(STR0123)   //"Prospect"
		cNome := POSICIONE("SUS",1,xFilial("SSU")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"US_NOME")
	EndIf
	
	
	cXml += '<?xml version="1.0" encoding="ISO-8859-1"?>'
	cXml += '<?xml-stylesheet type="text/xsl" href="proposta.xsl"?>'
	cXml += '<FATA600>'
	cXml += '<ADY_PROPOS>'
	cXml += '<value>'+ADY->ADY_PROPOS+'</value>'
	cXml += '</ADY_PROPOS>'
	cXml += '<ADY_OPORTU>'
	cXml += '<value>'+ADY->ADY_OPORTU+'</value>'
	cXml += '</ADY_OPORTU>'
	cXml += '<AD1_DESCRI>'
	cXml += '<value>'+AllTrim(cDscOp)+'</value>'
	cXml += '</AD1_DESCRI>'
	cXml += '<ADY_ENTIDA>'
	cXml += '<value>'+cEntidad+'</value>'
	cXml += '</ADY_ENTIDA>'
	cXml += '<ADY_CODIGO>'
	cXml += '<value>'+AllTrim(cNome)+'</value>'
	cXml += '</ADY_CODIGO>'
	cXml += '<A3_COD>'
	cXml += '<value>'+AllTrim(ADY->ADY_VEND)+'</value>'
	cXml += '</A3_COD>'
	cXml += '<A3_NOME>'
	cXml += '<value>'+AllTrim(cNomVend)+'</value>'
	cXml += '</A3_NOME>'
	cXml += '<AD1_DATA>'
	cXml += '<value>'+DToc(dDtCad)+'</value>'
	cXml += '</AD1_DATA>'
	cXml += '<ACA_GRPREP>'
	cXml += '<value>'+cCodRepr+'</value>'
	cXml += '</ACA_GRPREP>'
	cXml += '<ACA_DESCRI>'
	cXml += '<value>'+Alltrim(cDescRep)+'</value>'
	cXml += '</ACA_DESCRI>'
	cXml += '<ACA_PACRMX>'
	cXml += '<value>'+Alltrim(cValToChar(nPMxAcr))+" %"+'</value>'
	cXml += '</ACA_PACRMX>'
	cXml += '<ACA_VACRMX>'
	cXml += '<value>'+cSimb+Alltrim(cValToChar(Transform(nVMxAcr,"@E 999,999,999.99")))+'</value>'
	cXml += '</ACA_VACRMX>'
	cXml += '<ACA_PDSCMX>'
	cXml += '<value>'+Alltrim(cValToChar(nPMxDesc))+" %"+'</value>'
	cXml += '</ACA_PDSCMX>'
	cXml += '<ACA_VDSCMX>'
	cXml += '<value>'+cSimb+Alltrim(cValToChar(Transform(nVMxDesc,"@E 999,999,999.99")))+'</value>'
	cXml += '</ACA_VDSCMX>'
	cXml += '<STATUS>'
	cXml += '<value>'+Upper(STR0128)+'</value>' //Em aprovacao
	cXml += '</STATUS>'
	
	cXml += '<itens>'
	
	DbSelectArea("ADZ")
	DbSetOrder(3)
	
	If DbSeek(xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS)
		
		While ADZ->(!EOF()) .AND. ADZ->ADZ_FILIAL == xFilial("ADZ") .AND.  ADZ->ADZ_PROPOS == ADY->ADY_PROPOS .AND. ADZ->ADZ_REVISA == ADY->ADY_PREVIS
			
			cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+ADZ->ADZ_MOEDA))+Space(1) // Moeda selecionada pelo usuario
			
			cXml += '<item>'
			cXml += '<ADZ_ITEM>'
			cXml += '<value>'+ADZ->ADZ_ITEM+'</value>'
			cXml += '</ADZ_ITEM>'
			cXml += '<ADZ_PRODUT>'
			cXml += '<value>'+AllTrim(ADZ->ADZ_PRODUT)+'</value>'
			cXml += '</ADZ_PRODUT>'
			cXml += '<ADZ_DESCRI>'
			cXml += '<value>'+AllTrim(ADZ->ADZ_DESCRI)+'</value>'
			cXml += '</ADZ_DESCRI>'
			cXml += '<ADZ_UM>'
			cXml += '<value>'+ADZ->ADZ_UM+'</value>'
			cXml += '</ADZ_UM>'
			cXml += '<ADZ_CONDPG>'
			cXml += '<value>'+AllTrim(POSICIONE("SE4",1,xFilial("SE4")+ADZ->ADZ_CONDPG,"E4_DESCRI"))+'</value>'
			cXml += '</ADZ_CONDPG>'
			cXml += '<ADZ_QTDVEN>'
			cXml += '<value>'+cValToChar(ADZ->ADZ_QTDVEN)+'</value>'
			cXml += '</ADZ_QTDVEN>'
			cXml += '<ADZ_PRCVEN>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCVEN,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_PRCVEN>'
			cXml += '<ADZ_PRCTAB>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCTAB,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_PRCTAB>'
			cXml += '<ADZ_DESCON>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_DESCON,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_DESCON>'
			cXml += '<ADZ_VALDES>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_VALDES,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_VALDES>'
			cXml += '<ADZ_TOTAL>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_TOTAL,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_TOTAL>'
			cXml += '</item>'
			
			nTotProp += ADZ->ADZ_TOTAL
			
			ADZ->(DbSkip())
			
		End
	EndIf
	
	cXml += '</itens>'
	cXml += '<ADZ_NTOTP>'
	cXml += '<value>'+Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)+AllTrim(cValToChar(Transform(nTotProp,"@E 999,999,999.99")))+'</value>'
	cXml += '</ADZ_NTOTP>'
	cXml += '</FATA600>'
	
EndIf

RestArea(aAreaADY) //Restaura area
RestArea(aAreaACA) //Restaura area
RestArea(aAreaAD1) //Restaura area
RestArea(aAreaADZ) //Restaura area

Return(cXML)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FtRelease ºAutor  ³Microsiga           º Data ³  04/13/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para verficar o release 11.5                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA600                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FtRelease(cVersion)

Local lRelease := .F.

Default cVersion := "R5"

Do Case
	Case cVersion == "R7" .And. lR7
		lRelease := ADY->(FieldPos("ADY_CONDPG")) > 0 .AND. ADY->(FieldPos("ADY_TES")) > 0 .AND. ADY->(FieldPos("ADY_DESCON")) > 0 .AND. ADY->(FieldPos("ADY_TPPROD")) > 0 .AND. ADY->(FieldPos("ADY_LOCAL")) > 0
	
	Case cVersion == "R5"
		lRelease := ADY->(FieldPos("ADY_PREVIS")) > 0 .AND. ADZ->(FieldPos("ADZ_REVISA")) > 0 .AND. AliasInDic("AGP")
EndCase

Return(lRelease) 
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600OpcImp ºAutor  ³Vendas CRM      º Data ³ 06/06/2011º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ha necessidade de habilitar a opcao de     º±±
±±º 	     ³impressao da proposta comercial.					     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                º±±
±±ºÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄº±±
±±ºRetorno   ³ExpL: Verdadeiro / Falso	                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function A600OpcImp()

Local lRet 		:= .F.      						    // Retorno da Funcao
Local lDocument	:= .F.                               	// Define se o modelo de documento word ("DOT") foi encontrado no servidor
Local lFunction  	:= .F.                               	// Define se o RdMake para impressao de proposta foi compilada no RPO
Local cUsrFunc	 	:= ""                                	// Nome do RdMake
Local lFT600IMP	:= FindFunction("U_FT600IMP")		   	// Ponto de entrada para customizar a impressao da proposta
Local cPathServer	:= Alltrim(SuperGetMv("MV_DOCAR"))	// Diretorio que estao os DOTS originais ("\sigaadv\samples\documents\crm\portugues")
Local cExt	     	:= ".DOT"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso ponto de entrada lFT600IMP for compilado ³
//³no RPO, habilitar a opcao de impressao.	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lFT600IMP
	lRet := .T.
	Return( lRet )
EndIf

DbSelectArea("AG1")
DbSetOrder(1)

DbSelectArea("AG2")
DbSetOrder(1)

DbSelectArea("AG4")
DbSetOrder(1)

If AG1->(DbSeek(xFilial("AG1")))

	While AG1->(!EOF())  .AND. AG1->AG1_FILIAL == xFilial("AG1")
		
		If AG2->(DbSeek(xFilial("AG2")+AG1->AG1_CODIGO))
			
			While AG2->(!EOF()) .AND. AG2->AG2_FILIAL == xFilial("AG2")
				
				If AG4->(DbSeek(xFilial("AG4")+AG2->AG2_COMPAS))
					
					If !Empty(AG4->AG4_FUNCAO)
						cUsrFunc  := "U_"+AllTrim(AG4->AG4_FUNCAO)
						lFunction := FindFunction(cUsrFunc)
					EndIf
					
					If !Empty(AG4->AG4_DOCWOR)
						cDocWord := AllTrim(AG4->AG4_DOCWOR)
						If File(cPathServer+cDocWord+cExt)
							lDocument := .T.
						EndIf
					EndIf
					
					If lFunction .AND. lDocument
						lRet := .T.
						Return( lRet )
					EndIf
					
				EndIf
				
				AG2->(DbSkip())
			End
			
		EndIf
		
		AG1->(DbSkip())
	End

EndIf

Return( lRet )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600CntOk ºAutor  ³Vendas CRM          º Data ³  13/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a consistencia dos itens da proposta para a geracao  º±±
±±º          ³dos contratos                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³EXPO1 - GetDados de produtos                                º±±
±±º          ³EXPO2 - GetDados de acessorios                              º±±
±±º          ³EXPC3 - Tipo do contrato(2-Pre-Determinado,3-Fixo)          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA600                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600CntOk(oGetDad1, oGetDad2, cTpContrt)

Local aArea		:= GetArea()
Local aAreaSF4	:= SF4->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())

Local lRet		:= .T.

Local nJ		:= 0
Local nPProd	:= 0
Local nPosTp	:= 0
Local nPosTes	:= 0
Local nLin		:= 0

Local oGet		:= Nil

Local cAba		:= ""
Local cTipo		:= ""
Local cTES		:= ""

SB1->(DbSetOrder(1))
SF4->(DbSetOrder(1))

For nJ := 1 to 2      
	
	If nJ == 1
		oGet 	:= oGetDad1
		cAba	:= STR0002 //"Produto(s)"
	Else
		oGet 	:= oGetDad2 
		cAba	:= STR0003 //"Acessorio(s)"
	EndIf

	nPProd	:= aScan(oGet:aHeader,{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
	nPosTp	:= aScan(oGet:aHeader,{|x| AllTrim(x[2]) == "ADZ_TPPROD" })
	nPosTes := aScan(oGet:aHeader,{|x| AllTrim(x[2]) == "ADZ_TES"    })
	
	For nLin := 1 to Len(oGet:aCols)
		If!aTail(oGet:aCols[nLin]) .AND. !Empty(oGet:aCols[nLin][nPProd])
		
			cTipo	:= oGet:aCols[nLin][nPosTp]
			cTES	:= oGet:aCols[nLin][nPosTes]
			
			//Valida quanto ao tipo de produto 
			If Empty(cTipo)
				MsgStop(STR0130 + cValToChar(nLin) + STR0131 + cAba) //"Por favor, selecione o tipo de produto para o item "###" na aba "
				lRet := .F. 
				Exit
			Else
				SF4->(Dbseek( xFilial("SF4") + cTES ))
				//Valida a TES de acordo com o tipo de cada produto
				Do Case
					//Validacao para produto Kit Basico
					Case cTipo == "1"
						If SF4->F4_DUPLIC <> "S" .OR. SF4->F4_ESTOQUE <> "S"
							MsgStop(STR0132 + cValToChar(nLin) + " (" + STR0133 + cAba+ ") " + STR0134+; //"O item "###"aba "###"foi informado como Kit Básico."
									STR0135) //" O TES utilizado neste produto deve movimentar estoque e gerar duplicatas."
							lRet := .F. 
							Exit
						EndIf
					//Validacao para produto de envio Mensal a cobrar
					Case cTipo == "2"
						//Contrato Pre-Determinado
						If cTpContrt == "2"
							If SF4->F4_DUPLIC <> "S" .OR. SF4->F4_ESTOQUE <> "N"
								MsgStop(STR0132 + cValToChar(nLin) + " (" + STR0133 + cAba+ ") " + STR0136+; //"foi informado como Mensal."
										STR0137) //" O TES utilizado neste produto deve gerar duplicatas e não movimentar estoque."
								lRet := .F. 
								Exit
							EndIf
						//Contrato Fixo
						Else
							If SF4->F4_DUPLIC <> "N" .OR. SF4->F4_ESTOQUE <> "N"
								MsgStop(STR0132 + cValToChar(nLin) + " (" + STR0133 + cAba+ ") " + STR0136+;
										STR0138) //" O TES utilizado neste produto não deve gerar duplicatas e nem movimentar estoque."
								lRet := .F. 
								Exit
							EndIf
						EndIf						
					//Validacao para produto de Demanda
					Case cTipo == "3"
						//Contrato Pre-Determinado
						If cTpContrt == "2"
							If SF4->F4_DUPLIC <> "S" .OR. SF4->F4_ESTOQUE <> "N"
								MsgStop(STR0132 + cValToChar(nLin) + " (" + STR0133 + cAba+ ") " + STR0139+; //"foi informado como Demanda."
										STR0137)
								lRet := .F. 
								Exit
							EndIf
						//Contrato Fixo
						Else
							If SF4->F4_DUPLIC <> "N" .OR. SF4->F4_ESTOQUE <> "N"
								MsgStop(STR0132 + cValToChar(nLin) + " (" + STR0133 + cAba+ ") " + STR0139+;
										STR0138)
								lRet := .F. 
								Exit
							EndIf
						EndIf
						If lRet .AND. SB1->(DbSeek(xFilial("SB1")+oGet:aCols[nLin][nPProd])) .AND. Empty(SB1->B1_GRUPO)
							MsgStop(STR0140 + cValToChar(nLin) + STR0133 + cAba + STR0141)
							lRet := .F.
						EndIf
				End Case
			EndIf
		EndIf    
    Next nLin
	
	If !lRet
		Exit
	End
	
Next nJ

RestArea(aAreaSB1)
RestArea(aAreaSF4)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHelpºAutor  ³Vendas CRM          º Data ³  16/04/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz ajustes de help no sistema.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()

Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpEsp	:= {}

aHelpPor :=	{"A data da parcela está incorreta."}
aHelpEng :=	{"The installment date is incorrect."}
aHelpEsp :=	{"La fecha de la cuota esta incorrecta."}

PutHelp("PA600TP9A",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Informe uma data válida e verifique se ",;
			 "1) ela é maior ou igual as datas ",;
			 "anteriores informadas ",;
			 "2) se ela é menor que a data de hoje."}

aHelpEng :=	{"Inform a valid date and check if ",;
			 "1) it is greater than or equal to ",;
			 "the previous ones informed ",;
			 "2) it is smaller than the today date."}

aHelpEsp :=	{"Informe una fecha validad y verifique si ",;
			 "1) esta es mayor o igual a las ",;
			 "fechas anteriores informadas ",;
			 "2) si ella es menor que la fecha de hoy."}
			 
PutHelp("SA600TP9A",aHelpPor,aHelpEng,aHelpEsp,.T.)


aHelpPor :=	{"As datas das parcelas precisam ser ",;
			 "crescentes."}

aHelpEng :=	{"The installment dates must be ",;
			 "consecutive."}
			 
aHelpEsp :=	{"Las fechas de las cuotas tienen que ",;
			 "ser crecientes."}

PutHelp("PA600TP9B",aHelpPor,aHelpEng,aHelpEsp,.T.)

aHelpPor :=	{"Verifique os valores das datas ",;
			 "informadas: ",;
			 "1) nas parcelas anteriores ",;
			 "2) veja se a data informada não é ",;
			 "anterior a hoje."}

aHelpEng :=	{"Check the date values ",;
			 "informed: ",;
			 "1) in previous installments ",;
			 "2) if the date informed is not ",;
			 "previous to the today one."}

aHelpEsp :=	{"Verifique los valores de las ",;
			 "fechas informadas: ",;
			 "1) en las cuotas anteriores ",;
			 "2) vea si la fecha informada no ",;
			 "es anterior al dia de hoy."}
			 
PutHelp("SA600TP9B",aHelpPor,aHelpEng,aHelpEsp,.T.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX3 ºAutor  ³Vendas CRM          º Data ³  06/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajustes no dicionário de dados.							  º±±
±±º          ³		                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3()

Local aArea 	 := GetArea()
Local aAreaSX3 := SX3->(GetArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera o X3_USADO dos campos da Proposta/Itens para³
//³serem utilizados também pelo módulo SIGACRM.		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 73	//Costumer Relationship Management
	SX3->(dbSetOrder(1))
	If SX3->(dbSeek("ADY"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ADY"
			If SX3->X3_CAMPO <> "ADY_FILIAL" .And. SX3->X3_PROPRI <> "U" .And. SX3->X3_USADO <> "€€€€€€€€€€€€€€ "
				RecLock("SX3", .F.)
				REPLACE X3_USADO WITH "€€€€€€€€€€€€€€ "
				MsUnLock()
			EndIf
			SX3->(dbSkip())
		EndDo
	EndIf
	If SX3->(dbSeek("ADZ"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "ADZ"
			If SX3->X3_CAMPO <> "ADZ_FILIAL" .And. SX3->X3_PROPRI <> "U" .And. SX3->X3_USADO <> "€€€€€€€€€€€€€€ "
				RecLock("SX3", .F.)
				REPLACE X3_USADO WITH "€€€€€€€€€€€€€€ "
				MsUnLock()	
			EndIf
			SX3->(dbSkip())
		EndDo
	EndIf
EndIf

SX3->(dbSetOrder(2))
If SX3->(dbSeek("ADY_TABELA")) .And. AllTrim(SX3->X3_VALID) <> 'ExistCpo("DA0") .AND. MaVldTabPrc(M->ADY_TABELA) .And. If(FindFunction("A600ReplcAlt"),A600ReplcAlt(6),.T.)'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'ExistCpo("DA0") .AND. MaVldTabPrc(M->ADY_TABELA) .And. If(FindFunction("A600ReplcAlt"),A600ReplcAlt(6),.T.)'
	SX3->(MsUnlock())
EndIf

RestArea(aAreaSX3)
RestArea(aArea)

Return Nil     


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ImpVisºAutor  ³Vendas CRM          º Data ³  13/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importa Vistoria Tecnica para proposta comercial.			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo da Vistoria	                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                      	              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600ImpVis(cCodVis)

Local aAreaAAU	 := AAU->(GetArea())
Local nPItem	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})		// Item.
Local nPProd	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"})		// Produto.
Local nPDescr	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCRI"})		// Descricao.
Local nPUM		 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_UM"})  		// Unidade primaria.
Local nPMoeda	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_MOEDA"})		// Moeda.
Local nPQuant	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"})		// Quantidade.
Local nPPrVen	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN"})		// Preco de venda.
Local nPPrTab	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCTAB"}) 	// Preco de tabela.
Local nPTotal	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL"})		// Valor total.
Local nPTpPrd	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TPPROD"}) 	// Tipo de produto.
Local nPItPai	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITPAI"})		// Item pai.
Local nPFolder	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_FOLDER"}) 	// Folder.
Local nPLocal	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_LOCAL"})		// Local do item			
Local nPCodVis	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_CODVIS"})	// Codigo da Vistoria		
Local nPItVis	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEMVI"})	// Codigo Item da vistoria	
Local cItemPai	 := ""																// Item Pai.
Local aProduto	 := {}  															// Array com produtos.
Local aAcessorio := {}																// Array com acessorio.
Local aPrdSel	 := {} 																// Array com produto x acessorio.
Local nLinha	 := 0  																// Linha atual.
Local nX		 := 0 																// Incremento utilizado no For.
Local nI		 := 0																// Incremento utilizado no For.
Local lRetorno	 := .T. 															// Retorno da validacao.
Local oGetAtu	 := Nil  															// Getdados atual.
Local nTamCodAbs := TamSX3("ABS_LOCAL")[1]

DbSelectArea("AAU")
DbSetOrder(1)

If !Empty(M->ADY_TABELA)
	
	If DbSeek(xFilial("AAU")+cCodVis)
		
		While(AAU->(!Eof()) .AND. AAU->AAU_FILIAL == xFilial("AAU") .AND. AAU->AAU_CODVIS == cCodVis )
			
			If AAU->AAU_FOLDER == "1"
				
				aAdd(aProduto,{	AAU->AAU_ITEM	 ,;		// Item
								AAU->AAU_PRODUT	 ,;		// Cod. Produto
			   					AAU->AAU_UM		 ,;		// Unidade
								AAU->AAU_MOEDA	 ,;		// Moeda
			   					AAU->AAU_QTDVEN	 ,;		// Quantidade
			   					AAU->AAU_PRCVEN  ,;		// Preco de Venda
								AAU->AAU_PRCTAB  ,;		// Preco de Tabela
								AAU->AAU_VLRTOT  ,;		// Valor Total
								AAU->AAU_TPPROD	 ,;		// Tipo de Produto
			   					AAU->AAU_ITPAI	 ,;		// Item Pai
								AAU->AAU_FOLDER	 ,;		// Pasta		
								If ( AAU->(FieldPos("AAU_LOCAL"))>0, AAU->AAU_LOCAL, Space(nTamCodAbs) ),; // Local do item	
							    	AAU->AAU_CODVIS	 } )	// Codigo da Vistoria		
			
							
			
			Else
				
				aAdd(aAcessorio,{ AAU->AAU_ITEM		,; 	// Item
				                  AAU->AAU_PRODUT	,; 	// Cod. Produto
			                      AAU->AAU_UM		,; 	// Unidade
				                  AAU->AAU_MOEDA	,; 	// Moeda
			                      AAU->AAU_QTDVEN	,; 	// Quantidade
				                  AAU->AAU_PRCVEN	,; 	// Preco de Venda
			                      AAU->AAU_PRCTAB	,; 	// Preco de Tabela
				                  AAU->AAU_VLRTOT	,; 	// Valor Total
			                      AAU->AAU_TPPROD	,; 	// Tipo de Produto
				                  AAU->AAU_ITPAI	,; 	// Item Pai
				                  AAU->AAU_FOLDER	,;	// Pasta
				                 If ( AAU->(FieldPos("AAU_LOCAL"))>0, AAU->AAU_LOCAL, Space(nTamCodAbs) ),; // Local do item
							            AAU->AAU_CODVIS	} )	// Codigo da Vistoria	
			EndIf
			AAU->(DbSkip())
		End
		
	EndIf
	
	If Len(aProduto) > 0
		
		For nX := 1 To Len(aProduto)
			
			aAdd(aPrdSel,{ "P"			   	   ,;   // Produto
		   					aProduto[nX][2]	   ,;	// Cod. Produto
							aProduto[nX][3]	   ,;	// Unidade
							aProduto[nX][4]	   ,;	// Moeda
							aProduto[nX][5]	   ,;	// Quantidade
		   					aProduto[nX][6]	   ,;	// Preco de Venda
							aProduto[nX][7]	   ,;	// Preco de Tabela
							aProduto[nX][8]	   ,;	// Valor Total
							aProduto[nX][9]	   ,;	// Tipo de Produto
							aProduto[nX][10]  ,;	// Item Pai
							aProduto[nX][11]  ,;	// Pasta
							aProduto[nX][12]  ,;	// Local do item		
							aProduto[nX][13]  ,;	// Codigo da Vistoria	
							aProduto[nX][1]		})	// Codigo Item da vistoria
			
			nPos := aScan(aAcessorio,{|x| x[10] == aProduto[nX][1]})
			
			If nPos > 0
				
				For nI := Len(aAcessorio) To 1 Step -1
					
					If ( aAcessorio[nI][10] == aProduto[nX][1] )
						
						aAdd(aPrdSel,{ "A"  				,;  // Acessorio
										aAcessorio[nI][2] 	,;	// Cod. Produto
					   					aAcessorio[nI][3] 	,;	// Unidade
										aAcessorio[nI][4] 	,;	// Moeda
					   					aAcessorio[nI][5] 	,;	// Quantidade
										aAcessorio[nI][6] 	,;	// Preco de Venda
										aAcessorio[nI][7] 	,;	// Preco de Tabela
										aAcessorio[nI][8] 	,;	// Valor Total
					   					aAcessorio[nI][9] 	,;	// Tipo de Produto
										aAcessorio[nI][10]	,;	// Item Pai
					   					aAcessorio[nI][11]	,;	// Pasta
					   					aAcessorio[nI][12]	,;	// Local do item		
					   					aAcessorio[nI][13]	,;	// Codigo da Vistoria	
					   					aAcessorio[nI][1] })  // Codigo Item da vistoria
					   					
						aDel(aAcessorio,nI)
						aSize(aAcessorio,(Len(aAcessorio)-1))  
						
					EndIf
				Next nI
			EndIf
		Next nX
	EndIf
	
	If Len(aAcessorio) > 0
		
		For nX := 1 To Len(aAcessorio)
			
			aAdd(aPrdSel,{ "A" 	,;	// Acessorio
			aAcessorio[nX][2]	,;	// Cod. Produto
			aAcessorio[nX][3] 	,;	// Unidade
			aAcessorio[nX][4] 	,;	// Moeda
			aAcessorio[nX][5] 	,;	// Quantidade
			aAcessorio[nX][6] 	,;	// Preco de Venda
			aAcessorio[nX][7] 	,;	// Preco de Tabela
			aAcessorio[nX][8] 	,;	// Valor Total
			aAcessorio[nX][9] 	,;	// Tipo de Produto
			aAcessorio[nX][10]	,;	// Item Pai
			aAcessorio[nX][11]	,;	// Pasta
			aAcessorio[nX][12]	,;	// Local do item		
			aAcessorio[nX][13]	,;	// Codigo da Vistoria	
			aAcessorio[nX][1] })  // Codigo Item da vistoria
		Next nX
		
	EndIf
	
	If Len(aPrdSel) > 0
		
		For nX := 1 To Len(aPrdSel)
			
			If aPrdSel[nX][1] == "P"
				oGetAtu := oGetDad1
			Else
				oGetAtu := oGetDad2
			EndIf
			
			nLinha := Len(oGetAtu:aCols)
			
			If !Empty(oGetAtu:aCols[nLinha][nPProd])
				oGetAtu:AddLine()
				nLinha := Len(oGetAtu:aCols)
			EndIf
			
			If aPrdSel[nX][1] == "P"
				cItemPai := oGetAtu:aCols[nLinha][nPItem]
			EndIf
			
			oGetAtu:GoTo(nLinha)
			
			oGetAtu:aCols[nLinha][nPProd]	:= aPrdSel[nX][2]                                                	// Produto
			oGetAtu:aCols[nLinha][nPDescr]	:= Posicione("SB1",1,xFilial("SB1")+aPrdSel[nX][2],"B1_DESC")		// Descricao
			oGetAtu:aCols[nLinha][nPUM]		:= aPrdSel[nX][3]    								   				// Unidade
			oGetAtu:aCols[nLinha][nPMoeda]	:= aPrdSel[nX][4]													// Moeda
			oGetAtu:aCols[nLinha][nPQuant]	:= aPrdSel[nX][5]													// Quantidade
			oGetAtu:aCols[nLinha][nPPrVen]	:= aPrdSel[nX][6]													// Preco de Venda
			oGetAtu:aCols[nLinha][nPPrTab]	:= aPrdSel[nX][7]													// Preco de Tabela
			oGetAtu:aCols[nLinha][nPTotal]	:= aPrdSel[nX][8]													// Valor Total
			oGetAtu:aCols[nLinha][nPTpPrd]	:= aPrdSel[nX][9]  													// Tipo de Produto
			oGetAtu:aCols[nLinha][nPItPai]	:= cItemPai	 														// Item Pai														
			oGetAtu:aCols[nLinha][nPFolder]	:= aPrdSel[nX][11]        											// Pasta
			If nPLocal > 0			
				oGetAtu:aCols[nLinha][nPLocal]	:= aPrdSel[nX][12]        											// Local do item
			EndIf
			If nPCodVis > 0			 	
				oGetAtu:aCols[nLinha][nPCodVis]	:= aPrdSel[nX][13]        											// Codigo da Vistoria
			EndIf
			If 	nPItVis > 0	
				oGetAtu:aCols[nLinha][nPItVis]	:= aPrdSel[nX][14]        											// Codigo Item da vistoria
			EndIf	
			                                                       	
		Next nX
		
		oGetDad1:lNewLine:=.F.
		oGetDad1:Refresh()
		
		oGetDad2:lNewLine:=.F.           
		oGetDad2:Refresh()
		//"Vistoria técnica importada com sucesso!"#Atencao
		MsgAlert(STR0148,STR0149)
		
	EndIf
	
Else
	//"Informe a tabela de preço!"#Atencao
	MsgAlert(STR0150,STR0149)
EndIf

RestArea(aAreaAAU)

Return( .T. )  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600LtVistºAutor  ³Vendas CRM          º Data ³  13/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Busca as vistorias tecnicas para oportunidade de venda.	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo da Vistoria	                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Static Function A600LtVist(cOport)    

Local aArea      := AAT->(GetArea())        					// Area atual.
Local aAreaAAT   := AAT->(GetArea())                         	// Area da tabela AAT.
Local aRet	     := {}  										// Array com as vistorias.
Local aLegenda   := {}  										// Array com as legendas.  
Local cNome	     := ""   										// Nome do tecnico.
Local nPos 	   	 := 0											// Posicao do elemento a ser procurado.
Local oAberto    := LoadBitMap(GetResources(),"BR_VERDE")     	// Legenda verde.       
Local oAgendado  := LoadBitMap(GetResources(),"BR_AMARELO")  	// Legenda amarelo. 
Local oConcluido := LoadBitMap(GetResources(),"BR_VERMELHO") 	// Legenda vermelho.
Local oCancelado := LoadBitMap(GetResources(),"BR_PRETO")     	// Legenda preto.

aAdd(aLegenda,{"1",oAberto})
aAdd(aLegenda,{"2",oAgendado})
aAdd(aLegenda,{"3",oConcluido})
aAdd(aLegenda,{"4",oCancelado})

DbSelectArea("AAT")
DbSetOrder(2)


If DbSeek(xFilial("AAT")+cOport)  

	While( AAT->(!Eof()) .AND. AAT->AAT_FILIAL == xFilial("AAT");
	      .AND. AAT->AAT_OPORTU == cOport )   
		nPos := aScan(aLegenda,{|x| x[1]==AAT->AAT_STATUS})  
		cNome := Alltrim( Posicione("AA1",1,xFilial("AA1")+AAT->AAT_VISTOR,"AA1_NOMTEC") )
		aAdd(aRet,{ aLegenda[nPos][2]	,;
	    			AAT->AAT_CODVIS		,;  
	    			AAT->AAT_VISTOR		,;
	    			cNome				,;
	    			AAT->AAT_PROPOS		,; 
	    			AAT->AAT_PREVIS		,;
	    			AAT->AAT_EMISSA		,;
	    			AAT->AAT_DTINI		,;
	    			AAT->AAT_HRINI		,;
	    			AAT->AAT_DTFIM		,;
	    			AAT->AAT_HRFIM		,;
	    			AAT->AAT_STATUS })
		
		AAT->(DbSkip())
	End	
	
EndIf


RestArea(aArea)
RestArea(aAreaAAT)

Return(aRet)        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600ConVisºAutor  ³Vendas CRM          º Data ³  13/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta Vistoria Tecnica.	  							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1 - Vistorias Tecnica	                   		          º±± 
±±º			 ³ExpO2 - Getdados Produtos	                   		          º±±  
±±º		     ³ExpO3 - Getdados Acessorios	                   		      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/     
Function A600ConVis(aVistoria,oGetDad1,oGetDad2)

Local oBtnVis 	 := Nil		// Botao visuaizar.
Local oBtnImp 	 := Nil		// Botao importar.
Local oBtnVxp 	 := Nil		// Botao vistoria x proposta.
Local oBtnSai 	 := Nil 	// Botao sair.
Local oGroup1 	 := Nil		// Grupo vistoria tecnica.
Local oGroup2	 := Nil 	// Grupo status.
Local oListVist  := Nil     // Listbox vistoria tecnica.
Local oDlgVis    := Nil   	// Dialog consulta viatoria tecnica. 
Local oAberto    := Nil		// Legenda aberto. 
Local oAgendado  := Nil  	// Legenda agendado.
Local oConcluido := Nil		// Legenda concluido.
Local oCancelado := Nil		// Legenda cancelado.   
Local oBold 	 := Nil		// Formatacao.


DEFINE MSDIALOG oDlgVis  TITLE STR0151 FROM 000, 000  TO 340, 680 COLORS 0, 16777215 PIXEL  // "Consulta Vistoria Técnica"

@ 002, 004 GROUP oGroup1 TO 124, 339 PROMPT STR0152 OF oDlgVis  COLOR 0, 16777215 PIXEL  // "Vistoria(s) Técnica"
@ 012, 009 LISTBOX oListVist FIELDS COLSIZES 10,30,30,110,25,40,35,40,35;
		HEADER  ""		   	,;
				STR0153		,; //"Vistoria"
	   			STR0154  	,; //"Vistoriador" 
	   			STR0155		,; //"Nome" 
	   			STR0170		,; //"Proposta"
	   			STR0171		,; //"Revisão"	
	   			STR0156		,; //"Emissao"
				STR0157		,; //"Data de Inicio"
				STR0158		,; //"Hora de Inicio"
				STR0159   	,; //"Data Final"
	   			STR0160   	,; //"Hora Final"
		SIZE 330, 108 OF oDlgVis  PIXEL;
		ON CHANGE (	( IIF(!Empty(oListVist:aArray[oListVist:nAt,5]) .AND. (oListVist:aArray[oListVist:nAt,5] == M->ADY_PROPOS ) .AND.;
					oListVist:aArray[oListVist:nAt,12] == "3",oBtnVxp:bWhen := {||.T.},oBtnVxp:bWhen := {||.F.}) ),;
					( IIF(oListVist:aArray[oListVist:nAt,12] == "3" .AND. ( Empty(oListVist:aArray[oListVist:nAt,5]) .OR.;
					(oListVist:aArray[oListVist:nAt,5] == M->ADY_PROPOS ) ),oBtnImp:bWhen := {||.T.},oBtnImp:bWhen := {||.F.}),;
					(oBtnVxp:SetFocus(),oBtnImp:SetFocus(),oListVist:SetFocus()) ) )

                                                         
oListVist:SetArray(aVistoria)
oListVist:bLine := {|| {	aVistoria[oListVist:nAt,1]		,;
							aVistoria[oListVist:nAt,2]		,;
					   		aVistoria[oListVist:nAt,3]		,;
							aVistoria[oListVist:nAt,4]		,;
					   		aVistoria[oListVist:nAt,5]		,;
					   		aVistoria[oListVist:nAt,6]		,;
					   		aVistoria[oListVist:nAt,7]		,;
					   		aVistoria[oListVist:nAt,8]		,;
					   		aVistoria[oListVist:nAt,9]		,;
					   		aVistoria[oListVist:nAt,10] 	,;
					   		aVistoria[oListVist:nAt,11]		}}
						
DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD

@ 128, 004 GROUP oGroup2 TO 146, 339 PROMPT STR0161 OF oDlg COLOR 0, 16777215 PIXEL      // "Status"

@ 136,010 BITMAP oAberto    RESNAME "BR_VERDE" 		OF oDlgVis  SIZE 20,10 PIXEL NOBORDER 
@ 136,020 SAY STR0162 FONT oBold OF oDlgVis PIXEL SIZE 50,10	// "Aberto"
@ 136,050 BITMAP oAgendado  RESNAME "BR_AMARELO" 	OF oDlgVis  SIZE 20,10 PIXEL NOBORDER   
@ 136,060 SAY STR0163 FONT oBold OF oDlgVis PIXEL SIZE 50,10   	// "Agendado"
@ 136,100 BITMAP oConcluido RESNAME "BR_VERMELHO"	OF oDlgVis SIZE 20,10 PIXEL NOBORDER 
@ 136,110 SAY STR0164 FONT oBold OF oDlgVis PIXEL SIZE 50,10  	// "Concluido"
@ 136,150 BITMAP oCancelado RESNAME "BR_PRETO" 		OF oDlgVis  SIZE 20,10 PIXEL NOBORDER 
@ 136,160 SAY STR0165 FONT oBold OF oDlgVis PIXEL SIZE 50,10   // "Cancelado"

@ 152, 075 BUTTON oBtnImv PROMPT STR0182 SIZE 060, 012 OF oDlgVis Action A600RelVis(oListVist:aArray[oListVist:nAt,2]) PIXEL    // "Imprimir Modelo"
@ 152, 141 BUTTON oBtnVis PROMPT STR0166 SIZE 040, 012 OF oDlgVis  PIXEL ACTION A600VsVist(oListVist:aArray[oListVist:nAt,2])   // "Visualizar"
@ 152, 187 BUTTON oBtnImp PROMPT STR0167 SIZE 040, 012 OF oDlgVis ACTION A600ImpVis(oListVist:aArray[oListVist:nAt,2])  PIXEL 		// "Importar"
@ 152, 233 BUTTON oBtnVxp PROMPT STR0168 SIZE 060, 012 OF oDlgVis ACTION TECA280(oListVist:aArray[oListVist:nAt,2],oGetDad1,oGetDad2)  PIXEL // "Vistoria x Proposta"
@ 152, 299 BUTTON oBtnSai PROMPT STR0169 SIZE 040, 012 OF oDlgVis ACTION oDlgVis:End()  PIXEL    // "Sair"

ACTIVATE MSDIALOG oDlgVis  CENTERED

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600VsVistºAutor  ³Vendas CRM          º Data ³  13/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Visualiza Vistoria Tecnica.	  							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1 - Codigo Vistoria Tecnica              		          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A600VsVist(cCodVis)

Local lRetorno := .T.  // Retorno da validacao

Private n 			

DbSelectArea("AAT")
DbSetOrder(1)

If !Empty(cCodVis)
	
	DbSelectArea("AAT")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AAT")+cCodVis)
		FWExecView(Upper(STR0166),"VIEWDEF.TECA270",1,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)    // Visualizar
	EndIf
	
EndIf

Return(lRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³At600VdAlo ºAutor  ³Vendas CRM          º Data ³ 23/10/12     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se o produto esta configurado para alocacao.  		    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL - Verdadeiro		             	          			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum													    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600							                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/            
Function At600VdAlo()

Local aArea		:= GetArea()
Local lRetorno	:= Pertence("12") 
Local nPProd	:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"})		// Produto. 
Local nPTpProd	:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TPPROD"})		// Tipo do Produto. 

If lRetorno
	
	If M->ADZ_PRDALO  == "1"
		DbSelectArea("SB1")
		DbSetOrder(1)
		
		If DbSeek(xFilial("SB1")+aCols[n][nPProd])  
			If !(SB1->B1_TIPO == "MO" .AND. SB1->B1_UM == "HR")
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³	 Problema: Este produto não está configurado para alocação. 								                     ³
				//³	 Solucao: Selecione um produto do tipo Mão de Obra (MO) e com sua unidade de medida configurada como horas (HR). ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lRetorno := .F.
				Help("",1,"AT600ALOC")
			EndIf
		EndIf
		If lRetorno
			If Empty(aCols[n][nPTpProd])
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³	 Problema: O tipo de produto não foi definido para este item. 					     ³
				//³	 Solucao: Informe os tipos de produtos: 1-Material Operacional, 2-Mensal, 3-Demanda. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                   
				lRetorno := .F.
				Help("",1,"AT600TPPROD")	
			EndIf
		EndIf
	EndIf	   
	
EndIf  

RestArea(aArea)

Return( lRetorno )

/* 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³At600RAloc ºAutor  ³Vendas CRM          º Data ³ 23/10/12     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a configuracao da alocacao de recurso para proposta.  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ExpL - Verdadeiro		             	          			    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1 - Modelo de Dados Itens da Proposta. 				    º±±
±±º			 ³ExpO2 - Modelo de Dados Conf. de Alocacao de Recurso. 		º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³FATA600							                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/             
Function At600RAloc(oMdlGrid,oMdlFields)

Local oStructAbo	:= oMdlFields:GetStruct()		  								   		// Retorna a estrutura atual.
Local nPItem		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})			// Item da proposta comercial.
Local nPQtdVen		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"}) 			// Quantidade de venda.
Local nPPrVen		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN"})			// Preco de venda.
Local nPTotal		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL" })			// Valor total. 
Local cFolder		:= ""																	// Folder da proposta.
Local cItem			:= ""																	// Item da proposta.  
Local cProdut		:= ""																	// Produto da proposta. 
Local nX		  	:= 0 																	// Incremento utilizado no laco For.
Local nI			:= 0													 				// Incremento utilizado no laco For.
Local nPos			:= 0 																	// Posicao do elemento.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa os array estatico. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aConfigAlo := {}
aCamposAbo := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna os campos da estrutura esta estrutura sera utilizada na gravacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCamposAbo := aClone( oStructAbo:GetFields() )

For nX := 1 To oMdlGrid:Length()
	oMdlGrid:GoLine(nX)
	cFolder := oMdlGrid:GetValue("ADZ_FOLDER")
	cItem	:= oMdlGrid:GetValue("ADZ_ITEM") 
	cProdut	:= oMdlGrid:GetValue("ADZ_PRODUT")
	aAdd(aConfigAlo,{cFolder+cItem+cProdut,Array(Len(aCamposAbo))})
	For nI := 1 To Len(aCamposAbo)
		
		aConfigAlo[nX][2][nI] := oMdlFields:GetValue(Alltrim(aCamposAbo[nI][3]))
		
		If Alltrim(aCamposAbo[nI][FIELD_IDFIELD]) == "ABO_TOTAL"
			If cFolder == "1"
				nPos := aScan(oGetDad1:aCols,{|x| x[nPItem] == cItem }) 
				If nPos > 0 
					oGetDad1:aCols[nPos][nPQtdVen]	:= aConfigAlo[nX][2][nI]  								   		// Quantidade
			  		oGetDad1:aCols[nPos][nPTotal]	:= (aConfigAlo[nX][2][nI] * oGetDad1:aCols[nPos][nPPrVen])	// Valor total		
				EndIf	
			ElseIf cFolder == "2"
				nPos := aScan(oGetDad2:aCols,{|x| x[nPItem] == cItem }) 
				If nPos > 0 
					oGetDad2:aCols[nPos][nPQtdVen]	:= aConfigAlo[nX][2][nI]   									// Quantidade
					oGetDad2:aCols[nPos][nPTotal]	:= (aConfigAlo[nX][2][nI] * oGetDad2:aCols[nPos][nPPrVen])	// Valor total
				EndIf
			EndIf
		EndIf
		
	Next nI
Next nX   

oGetDad1:Refresh()
oGetDad2:Refresh()

A600CroFinance() 
A600Total()

Return( .T. ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600LdPROD  ³Microsiga           º Data ³  01/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Prepara array de produtos para load no beneficio     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA600                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600LdPROD()   
Local aRet			:= {}
Local nPCod		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT"})
Local nPDesc		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCRI"})
Local nPItemPr		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})
Local nI			:= 0


For nI := 1 to Len(oGetDad1:aCols)
	If !GDDeleted(nI, oGetDad1:aHeader, oGetDad1:aCols)//se a linha nao estiver apagada, envia para tela de beneficio
		Aadd(aRet, {PADR(M->ADY_PROPOS,15), '1', M->ADY_PREVIS, oGetDad1:aCols[nI][nPCod],oGetDad1:aCols[nI][nPDesc],oGetDad1:aCols[nI][nPItemPr]})
	EndIf
Next nI

Return (aRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A600RelVisºAutor  ³Microsiga           º Data ³  01/08/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a chamada da função que Imprimi os documentos via      º±±
±±º          ³ integracao com WORD.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FATA600                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A600RelVis(cCodVis)   

Local lRet	:= .T.
Local cTemplate	:= "VistoriaTec"

DbSelectArea("AAT")
DbSetOrder(1)

If DbSeek(xFilial("AAT")+cCodVis) 

	If A600OpcImp()
		If MsgYesNo(STR0183) //"Deseja imprimir a Vistoria?"
			FATR600(cTemplate)
		EndIf
	EndIf    

EndIf

Return (lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600AtuDesc

Atualiza o Preço de venda quando um % de Desconto for dado no campo ADY_DESCON

@sample			A600AtuDesc(nPrcVen,nValDes,nVlTotal,nValor,nQTDVen,lCateg)

@param1			nPrcVen
@param2			nValDes
@param3			nVlTotal
@param4			nValor
@param5			nQTDVen
@param36		lCateg

@author		CRM e Serviços
@since			17/06/2013
@version		P1180                
/*/
//------------------------------------------------------------------------------
Static Function A600AtuDesc(nPrcVen,nValDes,nVlTotal,nValor,nQTDVen,lCateg)
Local lRet 		:= .T.
Local aArea		:= GetArea()
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local nPTotal		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL"	})
Local nPQtVen		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"	})
Local nPPrVen		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN"	})
Local nPPrTab		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCTAB"	})
Local nPVlDesc		:= aScan(aHeader,{|x|AllTrim(x[2]) == "ADZ_VALDES"	})

Default lCateg := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fórmula para o cálculo do total:                      ³
//³Quantidade * Preço unitário                           ³
//³Fórmula para o cálculo do preço unitário:             ³
//³Preço de tabela - (Valor total de desconto/Quantidade)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bTotal		:= {| nQtd, nUnit	, nDecs				| Round(nQtd * nUnit,nDecs) }
bPrUnit	:= {| nQtd, nPrTab	, nValDesc	, nDecs	| Round(nPrTab - (nValDesc/nQtd),nDecs) }

If lCateg

	If (M->ADY_DESCON >= 0) .AND. (M->ADY_DESCON < 100)	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega o valor relativo ao percentual do desconto informado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nValDes	:= ((nValor*nQTDVen) * M->ADY_DESCON) / 100
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor unitário com o desconto informado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		nPrcVen	:= Eval(bPrUnit, nQTDVen, nValor, nValDes, nDecimais )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor total baseado no novo preço unitário.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
		nVlTotal	:= Eval(bTotal, nQTDVen,nPrcVen,nDecimais)		
	Else
		lRet := .F.
	EndIf
Else

	If (M->ADY_DESCON >= 0) .AND. (M->ADY_DESCON < 100)	
	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega o valor relativo ao percentual do desconto informado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		aCols[N][nPVlDesc]	:= ((aCols[N][nPPrTab]*aCols[N][nPQtVen]) * M->ADY_DESCON) / 100
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor unitário com o desconto informado.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		aCols[N][nPPrVen]	:= Eval(bPrUnit, aCols[N][nPQtVen], aCols[N][nPPrTab], aCols[N][nPVlDesc], nDecimais )
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula o valor total baseado no novo preço unitário.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[N][nPTotal]	:= Eval(bTotal, aCols[N][nPQtVen],aCols[N][nPPrVen],nDecimais)						
				
	Else
		lRet := .F.
	EndIf

EndIf
		
RestArea(aArea)
		
Return(lRet)	

//Replica as alterações para o Acols
//------------------------------------------------------------------------------
/*/{Protheus.doc} A600ReplcAlt

Replica as alterações para o Acols, utilizado no valid dos campos ADY_CONDPG/ADY_TES/ADY_DESCON
ADY_TPPROD/ADY_LOCAL

@sample			A600ReplcAlt(nPos)

@param1			nPos

@author		CRM e Serviços
@since			17/06/2013
@version		P1180                
/*/
//------------------------------------------------------------------------------
Static Function A600ReplcAlt(nPos)
Local lRet 			:= .T.
Local nPosPgt		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_CONDPG"})
Local nPosDesc		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_DESCON"})
Local nPosPrc		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCVEN"})
Local nPosTab		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRCTAB" })
Local nPosVlt		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TOTAL"})
Local nPosVlDes		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_VALDES"})
Local nPosQtdVen	:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_QTDVEN"})
Local nPosPrd		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_PRODUT" } )
Local nPosTes		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TES" } )
Local nPosTpProd	:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_TPPROD" } )
Local nPosLocal		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_LOCAL" } )
Local nX			:= 0
Local nPrcVen		:= 0
Local nVlTotal		:= 0
Local nValDes		:= 0
Local lRelease  	:= FtRelease()

Local nPosItem		:= aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == "ADZ_ITEM"})
Local lHasOrcSer 	:= ( lOrcServico .And. AliasInDic('TFJ') )

If lRelease
	Do Case
	
		//Alteração da forma de pagamento
		Case nPos == 1
			//Só vai replicar quando a tabela de preço não possui condição de pagamento.
			If !lCondPgTab
				For nX:= 1 To Len(oGetDad1:Acols)
					If (M->ADY_CONDPG <> oGetDad1:Acols[nX][nPosPgt]) .And. !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX]) .And. ;
							!( lHasOrcSer .And. IsItOrcServ( oGetDad1:Acols[nX][nPosItem] ) )	
						oGetDad1:Acols[nX][nPosPgt] := M->ADY_CONDPG	
					EndIf
				Next nX
				
				For nX:= 1 To Len(oGetDad2:Acols)
					If (M->ADY_CONDPG <> oGetDad2:Acols[nX][nPosPgt]) .And. !Empty(oGetDad2:Acols[nX][nPosPrd]) .AND. !aTail(oGetDad2:Acols[nX])	
						oGetDad2:Acols[nX][nPosPgt] := M->ADY_CONDPG	
					EndIf
				Next nX
				oGetDad1:Refresh()
				oGetDad2:Refresh()
				A600CroFinance() //Atualiza cronograma financeiro
			EndIf
			
		//Alteração da porcentagem de desconto
		Case nPos == 2 
			For nX:= 1 To Len(oGetDad1:Acols)
				If (M->ADY_DESCON <> oGetDad1:Acols[nX][nPosDesc]) .AND. !aTail(oGetDad1:Acols[nX]) .And. ;
							!( lHasOrcSer .And. IsItOrcServ( oGetDad1:Acols[nX][nPosItem] ) )
					oGetDad1:Acols[nX][nPosDesc] := M->ADY_DESCON
					A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, oGetDad1:aCols[nX][nPosTab], oGetDad1:aCols[nX][nPosQtdVen], .T.)
					oGetDad1:aCols[nX][nPosPrc] 		:= nPrcVen
					oGetDad1:aCols[nX][nPosVlt]		:= nVlTotal
					oGetDad1:aCols[nX][nPosVlDes] 	:= nValDes	
				EndIf
			Next nX
			
			For nX:= 1 To Len(oGetDad2:Acols)
				If (M->ADY_DESCON <> oGetDad2:Acols[nX][nPosDesc]) .AND. !aTail(oGetDad2:Acols[nX])	
					oGetDad2:Acols[nX][nPosDesc] := M->ADY_DESCON
					A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, oGetDad2:aCols[nX][nPosTab], oGetDad2:aCols[nX][nPosQtdVen], .T.)
					oGetDad2:aCols[nX][nPosPrc] 		:= nPrcVen
					oGetDad2:aCols[nX][nPosVlt]		:= nVlTotal
					oGetDad2:aCols[nX][nPosVlDes] 	:= nValDes	
				EndIf
			Next nX
			oGetDad1:Refresh()
			oGetDad2:Refresh()
			A600Total()  //Atualiza o total da proposta
			nPrcVen	:= 0
			nVlTotal	:= 0
			nValDes	:= 0	
			
		//Alteração da TES
		Case nPos == 3
			For nX:= 1 To Len(oGetDad1:Acols)
				If (M->ADY_TES <> oGetDad1:Acols[nX][nPosTes]) .And. !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX]) .And. ;
							!( lHasOrcSer .And. IsItOrcServ( oGetDad1:Acols[nX][nPosItem] ) )	
					oGetDad1:Acols[nX][nPosTes] := M->ADY_TES	
				EndIf
			Next nX
			
			For nX:= 1 To Len(oGetDad2:Acols)
				If (M->ADY_TES <> oGetDad2:Acols[nX][nPosTes]) .And. !Empty(oGetDad2:Acols[nX][nPosPrd]) .AND. !aTail(oGetDad2:Acols[nX])	
					oGetDad2:Acols[nX][nPosTes] := M->ADY_TES	
				EndIf
			Next nX
			oGetDad1:Refresh()
			oGetDad2:Refresh()
			
			//Alteração do tipo do Produto	
			Case nPos == 4
			For nX:= 1 To Len(oGetDad1:Acols)
				If (M->ADY_TPPROD <> oGetDad1:Acols[nX][nPosTpProd]) .And. !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX]).And. ;
							!( lHasOrcSer .And. IsItOrcServ( oGetDad1:Acols[nX][nPosItem] ) )	
					oGetDad1:Acols[nX][nPosTpProd] := M->ADY_TPPROD	
				EndIf
			Next nX
			
			For nX:= 1 To Len(oGetDad2:Acols)
				If (M->ADY_TPPROD <> oGetDad2:Acols[nX][nPosTpProd]) .And. !Empty(oGetDad2:Acols[nX][nPosPrd]) .AND. !aTail(oGetDad2:Acols[nX])	
					oGetDad2:Acols[nX][nPosTpProd] := M->ADY_TPPROD	
				EndIf
			Next nX
			oGetDad1:Refresh()
			oGetDad2:Refresh()
			
			//Alteração do tipo do Produto	
			Case nPos == 5
			For nX:= 1 To Len(oGetDad1:Acols)
				If (M->ADY_LOCAL <> oGetDad1:Acols[nX][nPosLocal]) .And. !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX]).And. ;
							!( lHasOrcSer .And. IsItOrcServ( oGetDad1:Acols[nX][nPosItem] ) )	
					oGetDad1:Acols[nX][nPosLocal] := M->ADY_LOCAL	
				EndIf
			Next nX
			
			For nX:= 1 To Len(oGetDad2:Acols)
				If (M->ADY_LOCAL <> oGetDad2:Acols[nX][nPosLocal]) .And. !Empty(oGetDad2:Acols[nX][nPosPrd]) .AND. !aTail(oGetDad2:Acols[nX])	
					oGetDad2:Acols[nX][nPosLocal] := M->ADY_LOCAL	
				EndIf
			Next nX
			oGetDad1:Refresh()
			oGetDad2:Refresh()
		
				//Alteração da tabela de preço	
		Case nPos == 6
			For nX:= 1 To Len(oGetDad1:Acols)
				If !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX])	
					nValor	:= A600TabPreco(M->ADY_TABELA,oGetDad1:Acols[nX][nPosPrd]) 
					oGetDad1:Acols[nX][nPosTab] := nValor
					oGetDad1:Acols[nX][nPosPrc] := nValor
					oGetDad1:Acols[nX][nPosVlDes] := 0
					oGetDad1:Acols[nX][nPosDesc] := 0
					oGetDad1:Acols[nX][nPosVlt] := nValor*oGetDad1:Acols[nX][nPosQtdVen]
				EndIf
			Next nX
		
			For nX:= 1 To Len(oGetDad2:Acols)
				If !Empty(oGetDad2:Acols[nX][nPosPrd]) .AND. !aTail(oGetDad2:Acols[nX])	
					nValor := A600TabPreco(M->ADY_TABELA,oGetDad2:Acols[nX][nPosPrd])	
					oGetDad2:Acols[nX][nPosTab] := nValor
					oGetDad2:Acols[nX][nPosPrc] := nValor
					oGetDad2:Acols[nX][nPosVlDes] := 0
					oGetDad2:Acols[nX][nPosDesc] := 0
					oGetDad2:Acols[nX][nPosVlt] := nValor*oGetDad2:Acols[nX][nPosQtdVen]
				EndIf
			Next nX
			oGetDad1:Refresh()
			oGetDad2:Refresh()	
		
			A600CroFinance()	//Atualiza cronograma financeiro
			A600Total()			//Atualiza total geral				
	EndCase
EndIf

Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600AtuCopia

Função para Atualizar alguns campos quando é utilizado a copia da proposta

@sample			A600AtuCopia(oGetDad1,oGetDad2)

@param1			oGetDad1
@param2			oGetDad2

@author		CRM e Serviços
@since			17/06/2013
@version		P1180                
/*/
//------------------------------------------------------------------------------
Static Function A600AtuCopia(oGetDad1,oGetDad2)
Local nX			:= 0
Local nPosProp		:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_ORCAME" } )
Local nPosOrc		:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_PROPOS" } )
Local nPosRev		:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_REVISA" } )
Local nPosPrd		:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_PRODUT" } )
Local nPosFolder	:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_FOLDER" } )
Local nPosItFo		:= aScan(aHeader,{ |x| AllTrim(x[2]) == "ADZ_ITEMOR" } )

//Atualiza o cabeçalho
M->ADY_TABELA := ADY->ADY_TABELA

If ADY->(FieldPos("ADY_TES")) > 0 .And. !Empty(ADY->ADY_TES)
	M->ADY_TES := ADY->ADY_TES
EndIf

If ADY->(FieldPos("ADY_CONDPG")) > 0 .And.!Empty(ADY->ADY_CONDPG)
	M->ADY_CONDPG := ADY->ADY_CONDPG
EndIf

If ADY->(FieldPos("ADY_DESCON")) > 0 .And.!Empty(ADY->ADY_DESCON)
	M->ADY_DESCON := ADY->ADY_DESCON
EndIf

If ADY->(FieldPos("ADY_TPPROD")) > 0 .And.!Empty(ADY->ADY_TPPROD)
	M->ADY_TPPROD := ADY->ADY_TPPROD
EndIf

If ADY->(FieldPos("ADY_LOCAL")) > 0 .And.!Empty(ADY->ADY_LOCAL	)
	M->ADY_LOCAL	 := ADY->ADY_LOCAL	
EndIf

//Atualiza a Grid(Produto e Acessorio)
For nX:= 1 To Len(oGetDad1:Acols)
	If !Empty(oGetDad1:Acols[nX][nPosPrd]) .And. !aTail(oGetDad1:Acols[nX])	
		oGetDad1:Acols[nX][nPosProp] 	:= ""	
		oGetDad1:Acols[nX][nPosOrc] 		:= ""
		oGetDad1:Acols[nX][nPosRev] 		:= ""
		oGetDad1:Acols[nX][nPosFolder] 	:= ""	
		oGetDad1:Acols[nX][nPosItFo] 	:= ""		
	EndIf
Next nX
			
For nX:= 1 To Len(oGetDad2:Acols)
	If !Empty(oGetDad2:Acols[nX][nPosPrd]) .And. !aTail(oGetDad2:Acols[nX])	
		oGetDad2:Acols[nX][nPosProp] 	:= ""	
		oGetDad2:Acols[nX][nPosOrc] 		:= ""
		oGetDad2:Acols[nX][nPosRev] 		:= ""
		oGetDad2:Acols[nX][nPosFolder] 	:= ""	
		oGetDad2:Acols[nX][nPosItFo] 	:= ""	
	EndIf
Next nX

Return ( .T. )	

//------------------------------------------------------------------------------
/*/{Protheus.doc} At600OrcView
	Função para exibir o orçamento de serviços
	
@sample			At600OrcView

@since			14/11/2013
@version		P11.90                
/*/
//------------------------------------------------------------------------------
Function At600OrcView()

DbSelectArea('TFJ')
TFJ->( DbSetOrder( 2 ) ) //TFJ_FILIAL + TFJ_PROPOS + TFJ_REVIS

If TFJ->( DbSeek( xFilial('TFJ')+M->ADY_PROPOS+M->ADY_PREVIS ) )
	
	FWExecView( STR0209,'VIEWDEF.TECA740', MODEL_OPERATION_VIEW, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  // 'Orçamento Serviços'
									{||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ )
Else
	MsgInfo( STR0210, STR0069 )  // 'Não existe Orçamento de Serviços para essa Proposta/Revisão' ### 'Atenção!' 
EndIf

Return 

//------------------------------------------------------------------------------
/*/{Protheus.doc} At600OrcSer
	Ação do botão para chamada da interface do orçamento de serviços, 
faz a carga dos dados do model para só realizar a gravação quando a proposta 
também estiver sendo gravada.

@sample			At600OrcSer

@since			19/09/2013
@version		P11.90                
/*/
//------------------------------------------------------------------------------
Function At600SeAtu( nOpc )

Local lRet       := .T.
Local aErro      := {}

Local lConfirm   := .F.
Local oMdlCpy    := Nil
Local cXmlLoad   := ''

Local lAltBkp    := Altera
Local lIncBkp    := Inclui

Local lCpyDados  := .F.

Local xAux       := Nil

Private n	// variável necessária para mvc
Private nSaveSx8Len := GetSx8Len()  // controle dos locks de sxe/sxf

// -------------------------------
//  Inicializa o conteúdo sempre que a janela for chamada
aSize( aPosItensOrc, 0)
aPosItensOrc := {}

DbSelectArea('TFJ')
TFJ->( DbSetOrder( 2 ) ) //TFJ_FILIAL + TFJ_PROPOS + TFJ_REVIS

If TFJ->( DbSeek( xFilial('TFJ')+M->ADY_PROPOS+M->ADY_PREVIS ) )

	nOpc := MODEL_OPERATION_UPDATE
	lCpyDados := .T.
Else

	nOpc := MODEL_OPERATION_INSERT
	
	//--------------------------------------------------
	//  Condiciona a abertura do orçamento de serviços
	// com a opção selecionada no menu para oportunidade e proposta (visualizar, alterar, incluir, etc)
	If oOrcServico == Nil
		lCpyDados := .F.
	Else
		lCpyDados := .T.
	EndIf
EndIf

//-------------------------------------------------------------------------------------------------
//  Condiciona a abertura do orçamento de serviços
// com a opção selecionada no menu para oportunidade e proposta (visualizar, alterar, incluir, etc)
//-------------------------------------------------------------------------------------------------
If !lCpyDados
	
	At740SCalc( .F. )  // Desabilita o uso de calc no model (não carrega as structs dos calcs)
	
	oOrcServico := FwLoadModel('TECA740')
	
	At740SCalc( .T. )  // habilita o uso de calc no model (carrega as structs dos calcs)	

//------------------------------------------------------------------------------------------------
//  Caso o model esteja ativo, é pq está sendo realizada uma segunda abertura da interface
// sem ter ocorrido a gravação dos dados do modelo, por isso executa uma cópia dos dados 
// para um outro modelo e ao final voltará a preencher os dados com
//------------------------------------------------------------------------------------------------ 
Else
	
	If oOrcServico == Nil
	
		At740SCalc( .F. )  // Desabilita o uso de calc no model (não carrega as structs dos calcs)
		
		oOrcServico := FwLoadModel('TECA740')
		
		oOrcServico:SetOperation( nOpc )
		lRet := oOrcServico:Activate()
		
		At740SCalc( .T. )  // habilita o uso de calc no model (carrega as structs dos calcs)
	
	ElseIf !oOrcServico:lActivate
		
		oOrcServico:Destroy()
			At740SCalc( .F. )
		oOrcServico := FwLoadModel('TECA740')
			At740SCalc( .T. )
		oOrcServico:SetOperation( nOpc )
		lRet := oOrcServico:Activate()

	EndIf
	
	If lRet
		oMdlCpy := FwLoadModel('TECA740')
		oMdlCpy:SetOperation( MODEL_OPERATION_INSERT )
		lRet := oMdlCpy:Activate()
		
		lRet := lRet .And. At740CpyMdl( oOrcServico, oMdlCpy )
	EndIf
	
	If lRet 
		
		//---------------------------------------------------------
		//  Captura as informações atuais dos itens já atualizados na proposta
		// aPosItensOrc[ campoProd, Prod, campoItem, Item, mudou? ]
		aAdd( aPosItensOrc, { 'TFJ_GRPRH', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_GRPRH'), 'TFJ_ITEMRH', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_ITEMRH'), .F. } )
		aAdd( aPosItensOrc, { 'TFJ_GRPMI', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_GRPMI'), 'TFJ_ITEMMI', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_ITEMMI'), .F. } )
		aAdd( aPosItensOrc, { 'TFJ_GRPMC', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_GRPMC'), 'TFJ_ITEMMC', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_ITEMMC'), .F. } )
		aAdd( aPosItensOrc, { 'TFJ_GRPLE', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_GRPLE'), 'TFJ_ITEMLE', oMdlCpy:GetModel('TFJ_REFER'):GetValue('TFJ_ITEMLE'), .F. } )
		
		At740SLoad( oMdlCpy ) // atribui o model com o conteúdo copiado para carga na view da rotina
		
	Else
		ViewErroMvc( oOrcServico )
		ViewErroMvc( oMdlCpy )
	EndIf
	
EndIf

If oOrcServico <> Nil
	
	If lRet
		
		At740SCmt( .F. )
		
		lConfirm := ( FWExecView( STR0209,'VIEWDEF.TECA740', MODEL_OPERATION_INSERT, /*oDlg*/, {||.T.} /*bCloseOk*/, ;  // 'Orçamento Serviços'
									{||.T.}/*bOk*/,/*nPercRed*/,/*aButtons*/, {||.T.}/*bCancel*/ ) == 0 )
		
		At740SLoad( Nil )
		
		If lConfirm
			
			At740SCmt( .T. )
			lRemOrcServ := .F.
			cXmlLoad := At740GXML()
			
			If oOrcServico:lActivate
				oOrcServico:CancelData() // limpa os dados para fazer a carga corretamente após fechar a rotina confirmando
				oOrcServico:DeActivate()
			EndIf
			
			If !Empty( cXmlLoad ) .And. ( lRet := oOrcServico:LoadXMLData( cXmlLoad ) )
			
				If nOpc == MODEL_OPERATION_INSERT 
					
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_PROPOS', M->ADY_PROPOS )
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_PREVIS', IIF( lIncBkp, M->ADY_PREVIS, Soma1( M->ADY_PREVIS ) ) )
					
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_ENTIDA', M->ADY_ENTIDA )
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_CODENT', M->ADY_CODIGO )
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_LOJA'  , M->ADY_LOJA )
				
				Else
					// o valor revisão somente será alterado na proposta, quando for realizada a gravação dela
					// mas o orçamento de serviços, já estará com o conteúdo a ser gravado corretamente
					lRet := lRet .And. oOrcServico:SetValue( 'TFJ_REFER', 'TFJ_PREVIS', Soma1( M->ADY_PREVIS ) )
					
				EndIf
			
				If lRet
					//---------------------------------------------------------------------------------
					//  Chama a função para preenchimento dos dados do orçamento na proposta comercial
					// utiliza as variáveis static 
					SetDadosOrc()
				Else
					
					// Captura e exibe o erro em mvc
					ViewErroMvc()
					
				EndIf
			Else
			
				Help(,,'ORCSERLOADXML',, STR0205,1,0) // 'Não foi possível carregar os dados do XML verfique os erros'
				
			EndIf
			
		EndIf
	EndIf
EndIf

Altera    := lAltBkp // bkp é necessário por que a execview altera o conteúdo
Inclui    := lIncBkp 

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} At600SeExc
	Ação do botão para chamada da interface do orçamento de serviços, 
faz a carga dos dados do model para só realizar a gravação quando a proposta 
também estiver sendo gravada.

@sample			At600OrcSer

@since			19/09/2013
@version		P11.90                
/*/
//------------------------------------------------------------------------------
Function At600SeExc( nOpc )

Local lRet := .F.
Local lMsg := .T.

Private n := 0 // utilizada na função FwInitCpo 

DbSelectArea('TFJ')
TFJ->( DbSetorder( 2 ) ) //TFJ_FILIAL+TFJ_PROPOS+TFJ_PREVIS

If TFJ->( DbSeek( xFilial('TFJ')+M->ADY_PROPOS+M->ADY_PREVIS ) )
	
	If oOrcServico == Nil  // remove sem abrir ou utilizado orçamento de serviços quando acessou a proposta

		oOrcServico := FwLoadModel('TECA740')

		oOrcServico:SetOperation( MODEL_OPERATION_DELETE )
		lRet := oOrcServico:Activate()
		
	ElseIf oOrcServico:lActivate  // remove tendo visualizado ou alterado o orçamento de serviços
	
		lRet := .T.
	
	Else // objeto não está carrgado, mas existe orçamento de serviço vinculado
	
		oOrcServico:SetOperation( MODEL_OPERATION_DELETE )
		lRet := oOrcServico:Activate()
		
	EndIf
	
ElseIf oOrcServico <> Nil .And. oOrcServico:lActivate  // exclui quando não houve a gravação/persistência dos dados no banco

	lRet := .T.

Else

	lMsg := .F.
	Help(,,'REMORCSER01',, STR0206,1,0) // 'Não existe orçamento de serviço vinculado à proposta'
	
EndIf	

If lRet

	//-------------------------------------------------------
	//   Chama rotina para excluir as linhas do grid
	DelDadosOrc()

	lRemOrcServ := .T.
	
ElseIf lMsg

	Help(,,'REMORCSER02',, STR0207,1,0) // 'Não foi possível remover o Orçamento de Serviços'

EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} SetDadosOrc()
	 Faz a inclusão dos valores do orçamento de serviços na proposta comercial

@sample			SetDadosOrc()

@since			27/09/2013
@version		P11.90                
/*/
//------------------------------------------------------------------------------
Static Function SetDadosOrc(  )

Local nPItem	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_ITEM'})	// Item.
Local nPProd	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_PRODUT'})	// Produto.
Local nPDescr	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_DESCRI'})	// Descricao.
Local nPUM		 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_UM'})  	// Unidade primaria.
Local nPMoeda	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_MOEDA'})	// Moeda.
Local nPQuant	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_QTDVEN'})	// Quantidade.
Local nPPrVen	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_PRCVEN'})	// Preco de venda.
Local nPPrTab	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_PRCTAB'}) 	// Preco de tabela.
Local nPTotal	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_TOTAL'})	// Valor total.
Local nPFolder	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_FOLDER'}) 	// Folder.
Local nPCondPg	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_CONDPG'}) 	// Cond. Pagamento
Local nPTES 	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_TES'}) 	// TES
Local nPosDel   := Len( oGetDad1:aHeader ) + 1

Local aRefs     := {  { 'TFJ_GRPRH', /*cProduto*/, 'TFJ_TOTRH', /*nValor*/, 'TFJ_ITEMRH' }, ;
						{ 'TFJ_GRPMI', /*cProduto*/, 'TFJ_TOTMI', /*nValor*/, 'TFJ_ITEMMI' }, ;
						{ 'TFJ_GRPMC', /*cProduto*/, 'TFJ_TOTMC', /*nValor*/, 'TFJ_ITEMMC' }, ;
						{ 'TFJ_GRPLE', /*cProduto*/, 'TFJ_TOTLE', /*nValor*/, 'TFJ_ITEMLE' } }

Local xAux      := Nil
Local nI        := 0
Local nX        := 0
Local nItem     := Len(oGetDad1:Acols)
Local aPosDel    := {}
Local lItUsado    := .F.

Local lAtuDadosFin := .F.

// identifica os produtos e os valores gerais dos agrupamentos
For nI := 1 To Len( aRefs )

	aRefs[nI, 2] := oOrcServico:GetValue( 'TFJ_REFER', aRefs[nI,1] ) // captura o código do produto referência
	aRefs[nI, 4] := oOrcServico:GetValue( 'TFJ_REFER', aRefs[nI,3] )  // inserido para 
	
Next nI

// Agrupa os valores caso seja necessário
xAux := {}
For nI := 1 To Len( aRefs )
	
	// verifica se o produto já existe na referências para somar o valor
	If ( nX := aScan( xAux, {|x| x[1] == aRefs[nI, 2] } ) ) == 0
					//  produto     , valor 
		aAdd( xAux, { aRefs[nI, 2], aRefs[nI, 4], {aRefs[nI,5]} } )
	Else
		xAux[nX, 2] += aRefs[ nI, 4]
		aAdd( xAux[nX, 3], aRefs[nI, 5] )
	EndIf
	
Next nI

aRefs := aClone( xAux )

aSize( xAux, 0)
xAux := Nil

//----------------------------------------------
//  Realiza os acertos para atualizar os itens corretos da proposta
//  verifica: itens e produtos da tfj antes e dps da atualização do orçamento de serviços
If Len( aPosItensOrc ) > 0
	
	For nI := 1 To Len( aPosItensOrc )
		
		// ------------------------
		//   verifica se mudou o código do produto
		If aPosItensOrc[nI,VALOR_PROD] <> oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_PROD] )
			
			aPosItensOrc[nI,MUDOU_PROD] := .T.
			
			//-------------------------
			//  verifica se tem algum item com este mesmo produto
			//  e atribui o item correto para o item da TFJ
			If ( nItem := aScan( aPosItensOrc, {|x| x[2] == oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_PROD] ) } ) ) > 0 
			
				nItem := aPosItensOrc[ nItem, VALOR_ITEM ]
				oOrcServico:SetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM], nItem )
			Else
			
				oOrcServico:SetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM], ' ' )
			EndIf
			
		EndIf
	
	Next nI
	
	//--------------------------------
	//  Verifica se é necessário apagar as linhas anteriores
	For nI := 1 To Len( aPosItensOrc )
		
		xAux := .F.
		// avalia se o item sofreu alteração do produto
		If aPosItensOrc[nI,MUDOU_PROD]
			
			// itera sobre os itens registrados no model para saber quais estão sendo utilizados ainda
			For nX := 1 To Len( aPosItensOrc )
			
				xAux := ( aPosItensOrc[nI,VALOR_PROD] == oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nX,CAMPO_PROD] ) )
				
				If xAux
					Exit
				EndIf
			Next nX
			
			If !xAux .And. aScan( aPosDel, {|x| x[1] == aPosItensOrc[nI,VALOR_ITEM] } ) == 0
				aAdd( aPosDel, { aPosItensOrc[nI,VALOR_ITEM], .T. } )
			EndIf
		
		EndIf
	Next nI
	
	xAux := {}
	//--------------------------------
	//  Avalia se há algum item pode ser reaproveitado com algum outro
	// produto a ser importado
	For nX := 1 To Len(aPosDel)
	
		If aPosDel[nX,2]
			
			lItUsado := .F.
			
			For nI := 1 To Len( aPosItensOrc )
				
				//  quando encontrar produto sem item para atualizar 
				// insere o código do item que seria deletado
				If Empty( oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM] ) )
					
					//  verifica se é um produto em que já foi realizada a alteração 
					// do item para importar a informação
					If ( nItem := aScan( xAux, {|x| x[1] == oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_PROD] ) } ) ) > 0
						
						oOrcServico:SetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM], xAux[nItem,2] )
						
					// garante que não seja usado o mesmo código de item para um produto diferente
					ElseIf !lItUsado
						lItUsado := .T.
						
						aAdd( xAux, { 	oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_PROD] ) ,; // código produto
										oOrcServico:GetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM] ) } ) // código do item
						
						oOrcServico:SetValue( 'TFJ_REFER', aPosItensOrc[nI,CAMPO_ITEM], aPosDel[nX,1] )
						
						aPosDel[nX,2] := .F.
					EndIf
				EndIf
			
			Next nI
		EndIf
		
	Next nX
	
	// Deleta os produtos referências que não serão utilizados
	For nX := 1 To Len( aPosDel )
		If aPosDel[nX,2] .And. ;
			( nItem := aScan( oGetDad1:Acols, {|x| Alltrim(x[nPItem])==aPosDel[nX,1]} ) ) > 0
			// remove e adiciona a um array para inibir o cancelamento de deleção da linha
			oGetDad1:Acols[ nItem, nPosDel ] := .T.
			aAdd( aItOrcSerRem, aPosDel[nX,1] )
			
		EndIf
	Next nX
	
	xAux := Nil
EndIf

DbSelectArea( 'SB1' )
SB1->( DbSetOrder( 1 ) ) //B1_FILIAL+B1_COD
nItem := Len(oGetDad1:Acols)
// Forma o conteúdo para incorporação nas linhas da Proposta
For nI := 1 To Len( aRefs )

	If aRefs[nI, 2] <> 0.00 // somente insere a linha caso tenha valor
		
		SB1->( DbSeek( xFilial('SB1')+aRefs[nI,1] ) )
		xAux := oOrcServico:GetValue( 'TFJ_REFER', aRefs[nI, 3, 1] )
		
		If !Empty( xAux )
		
			nItem := aScan( oGetDad1:Acols, {|x| Alltrim(x[nPItem])==xAux} )
		
		ElseIf !Empty( oGetDad1:Acols[nItem,nPProd] ) .Or. aTail( oGetDad1:Acols[nItem] )
		
			oGetDad1:AddLine()
			nItem := Len(oGetDad1:Acols)
			
		EndIf
		
		oGetDad1:Acols[ nItem, nPProd  ] := aRefs[nI, 1]       // Código do Produto
		oGetDad1:Acols[ nItem, nPDescr ] := SB1->B1_DESC       // Descrição do Produto
		oGetDad1:Acols[ nItem, nPUM    ] := SB1->B1_UM        // Unidade de medida do Produto
		oGetDad1:Acols[ nItem, nPMoeda ] := "1"               // moeda padrão para o item
		oGetDad1:Acols[ nItem, nPCondPg] := oOrcServico:GetValue('TFJ_REFER', 'TFJ_CONDPG')  // condição de pagamento
		oGetDad1:Acols[ nItem, nPTes   ] := oOrcServico:GetValue('TFJ_REFER', 'TFJ_TES')  // TES do item na ADZ
		oGetDad1:Acols[ nItem, nPQuant ] := 1                 // quantidade do item
		oGetDad1:Acols[ nItem, nPPrVen ] := aRefs[nI, 2]       // Valor total do Agrupamento
		oGetDad1:Acols[ nItem, nPPrTab ] := 0.00              // não deve ter valor de tabela por padrão
		oGetDad1:Acols[ nItem, nPTotal ] := aRefs[nI, 2]       // Valor total do item
		oGetDad1:Acols[ nItem, nPFolder] := "1"               // Aba de Produto
		
		// Atribui a numeração dos itens para controlar o posicionamento do produtos de referência 
		For nX := 1 To Len( aRefs[nI, 3] )
			oOrcServico:SetValue( 'TFJ_REFER', aRefs[nI, 3, nX], oGetDad1:Acols[ nItem, nPItem ] )
		Next nX
		
		oGetDad1:Acols[ nItem, nPosDel ] := .F.
		
		oGetDad1:lNewLine:=.F.
		oGetDad1:Refresh()
		
		lAtuDadosFin := .T.
		
	EndIf

Next nI

If lAtuDadosFin
	A600CroFinance()	//Atualiza cronograma financeiro
	A600Total()			//Atualiza total geral
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} DelDadosOrc
	 Deleta os itens do orçamento de serviços do grid de produtos da proposta comercial

@sample			DelDadosOrc()

@since			27/09/2013
@version		P11.90
/*/
//------------------------------------------------------------------------------
Static Function DelDadosOrc()

Local aRefs     := { 'TFJ_ITEMRH', 'TFJ_ITEMMI', 'TFJ_ITEMMC', 'TFJ_ITEMLE' }
Local nI        := 0
Local nPosDel   := Len( oGetDad1:aHeader ) + 1
Local nLinha     := 0
Local nPItem	 := aScan(oGetDad1:aHeader,{|x|AllTrim(x[2]) == 'ADZ_ITEM'})	// Item.
Local lAtuDados := .F.

For nI := 1 To Len( aRefs )
	
	nLinha := aScan( oGetDad1:Acols, {|x| x[nPItem]==oOrcServico:GetValue('TFJ_REFER', aRefs[nI]) } )
	
	If nLinha > 0
		
		oGetDad1:Acols[ nLinha, nPosDel ] := .T.
		oGetDad1:Refresh()
		lAtuDadosFin := .T.
		
	EndIf
	
Next nI

If lAtuDados
	A600CroFinance()	//Atualiza cronograma financeiro
	A600Total()			//Atualiza total geral
EndIf

Return

//------------------------------------------------------------------------------
/*/{Protheus.doc} ViewErroMvc
	 Captura e Exibe o Erro em MVC na carga dos dados do orçamento de serviços

@sample			ViewErroMvc()

@since			30/09/2013
@version		P11.90
/*/
//------------------------------------------------------------------------------
Static Function ViewErroMvc( oObjMdl )

Local aErro := {}

DEFAULT oObjMdl := oOrcServico

aErro := oObjMdl:GetErrorMessage()

If Len(aErro) > 0
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_IDFORMERR] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_IDFIELDERR] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_ID] ) + ']' )
	AutoGrLog( '[' + AllToChar( aErro[MODEL_MSGERR_MESSAGE] ) + '|' + AllToChar( aErro[MODEL_MSGERR_SOLUCTION] ) + ']' )
	
	MostraErro()
EndIf

Return 

//------------------------------------------------------------------------------
/*/{Protheus.doc} IsItOrcServ
	 Identifica se há algum orçamento de serviço vinculado ao item da proposta

@sample		IsItOrcServ()

@since		30/09/2013
@version	P11.90

@param 		cItem, Char, código do item a ser validado

@return 	lRet, Logico, indica se o item é ou não vinculado a um orçamento de serviços
/*/
//------------------------------------------------------------------------------
Static Function IsItOrcServ( cItem )

Local aCposItem := { 'TFJ_ITEMRH', 'TFJ_ITEMMI', 'TFJ_ITEMMC', 'TFJ_ITEMLE' }
Local nX       := 0

Local lRet     := .F.

Default cItem := ''

If oOrcServico <> Nil .And. oOrcServico:lActivate .And. !Empty(cItem)
	For nX := 1 To Len( aCposItem )
	
		If oOrcServico:GetValue('TFJ_REFER', aCposItem[nX])==cItem
		
			lRet := .T.
			Exit
		EndIf
	
	Next nX

EndIf

Return lRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600Clean
	 Faz a limpeza do objeto 

@sample		A600Clean()

@since		30/09/2013
@version	P11.90

@param 		cItem, Char, código do item a ser validado

@return 	lRet, Logico, indica se o item é ou não vinculado a um orçamento de serviços
/*/
//------------------------------------------------------------------------------
Function A600Clean()

lRemOrcServ := .F.

If oOrcServico <> Nil
	
	If oOrcServico:lActivate
		oOrcServico:CancelData()
		oOrcServico:DeActivate()
	EndIf
	
	oOrcServico:Destroy()
	oOrcServico := Nil
EndIf

Return 

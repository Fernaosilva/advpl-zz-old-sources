#INCLUDE "Acaa190.ch" 
#INCLUDE "Protheus.ch"                                

/*/                                                 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ ACAA190  ณ Autor ณ Edney Soares de Souza ณ Data ณ 04/12/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Cadastramento de Bolsas.                                   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Void                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAESP                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ      ณ                                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACAA190()
                                                                           
Local aCores 						
Private aRotina := MenuDef() //Implementa Menu funcional

Private cCadastro := STR0006		//"Cadastro de Bolsas"
Private aSize	  := MsAdvSize(,.F.,430)
Private aObjects  := {}
Private aPosObj   := {}
Private aSizeAut  := MsAdvSize() //"devolve o tamanho da tela atualmente no micro do usuario"      

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

if JC4->( FieldPos( "JC4_ATIVO" ) ) > 0
	aCores :=	{{ "JC4_ATIVO == '1'", "BR_VERDE"		},;		// Versao Atual da Bolsa
				{  "JC4_ATIVO == '2'", "BR_VERMELHO"	} }	    // Versao Antiga da Bolsa
endif

aAdd( aObjects, { 100,  80, .T., .F. } )
aAdd( aObjects, { 100, 100, .T., .T. } )

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

// Ajuste de dicionario de dados
AjustaSX()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
mBrowse( 6, 1,22,75,"JC4",,,,,,aCores)      

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณACA190Man ณ Autor ณ Rafael Rodrigues      ณ Data ณ 04/09/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Esta rotina permite a manutencao de Visualizacao, Inclusao,ณฑฑ
ฑฑณ          ณ Alteracao e Exclusao das Bolsas.                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ ACA190Man(cAlias,nReg,nOpc)                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ cAlias= Alias do arquivo                                   ณฑฑ
ฑฑณ          ณ nReg  = Numero do registro                                 ณฑฑ
ฑฑณ          ณ nOpc  = Opcao selecionada                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA190                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA190Man(cAlias,nReg,nOpc)

Local oDlg                     		// Janela de dados
Local i			:= 0  				// Contador de laco For/Next
Local nOpca		:= 0  				// Recebe o valor de saida da DIALOG - Quando "1"
Local nSaveSX8	:= GetSX8Len()
Local aBotoes   := {}          		// Botoes Especificos da Enchoice
Local nInd		:= 0   
Local lVlINT	:= .F.             // Utilizada para retorno da funcao que Valida Integridade com outras Tabelas

Private lDelete := .F.				// Utilizada para nao dar duas mensagens consecutivas
Private cVerAnt 	:= ""          		// Variavel auxiliar que recebe a Versao Anterior
Private aCols	:= {}
Private aHeader	:= {} 

Private aHeaderVal := {}
Private aColsVal := {}      

Private aHeaderPar := {}
Private aColsPar := {}   

Private nUsado := 0
Private aTela[0][0]
Private aGets[0]
Private oGetD   
Private oGetVal 
Private oGetPar 
Private nGDItens
Private oPanel  
Private aArray := {}  
Private aEmptyCols:= {}						// Array auxiliar para preenchimento do Acols.       
Private lPrepare := .T.						// Variavel auxiliar do X3_RELACAO do campo JH4_DCURPA

                             
if nOpc == 4 .Or. nOpc == 5
	if !SoftLock("JC4") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif	
endif	



//******************************************************************************************************************
// Em caso de operacao de Exclusao, valida se pode ser excluido antes de processar tudo.
//******************************************************************************************************************
if nOpc == 5 .and. AC190VlINT()

	Aviso( STR0007, STR0012, {"Ok"} ) //Problema - Esta bolsa ja foi concedida a alunos, e nใo poderแ ser excluํda.
	Return
//******************************************************************************************************************
// Em caso de operacao de Alteracao, valida se pode ser Alterada.
//******************************************************************************************************************
Elseif nOpc == 4 .and. AC190VlINT()
   
	Aviso( STR0007, STR0032, {"Ok"} ) //Problema - Algumas Informacoes serao Bloqueadas devido a Bolsa de Estudos selecionada estar relacionada com outra Entidade.
	lVlINT := .T.
	
Endif

RegToMemory( cAlias, nOpc == 3 )

//*****************************************************************************************************************
//Adiciona Novos Botoes na Enchoice
//*****************************************************************************************************************
if TCCanOpen( RetSQLName("JH4") )

	aAdd(aBotoes,{"TABPRICE",  {|| AC190VlCP(nOpc) }, STR0021, STR0022 })//"Valores do Curso Padrao" ### "Valores"

endif

if nOpc == 3 .and. !Empty( M->JC4_COD )
	JC4->( dbSetOrder(1) )
	while JC4->( dbSeek( xFilial("JC4")+M->JC4_COD ) )
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
		M->JC4_COD := GetSXENum( "JC4", "JC4_COD" )
	end
endif

SX3->( dbSetOrder(1) )
SX3->( dbSeek("JDD") )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera o aHeader para os campos da GetDados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
while SX3->( !eof() ) .and. SX3->X3_ARQUIVO == "JDD"
	
	if X3USO(SX3->X3_USADO) .and. cNivel >= SX3->X3_NIVEL
		
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
						AllTrim(SX3->X3_CAMPO)	,;
						SX3->X3_PICTURE			,;
						SX3->X3_TAMANHO			,;
						SX3->X3_DECIMAL			,;
						SX3->X3_VALID			,;
						SX3->X3_USADO			,;
						SX3->X3_TIPO			,;
						SX3->X3_ARQUIVO			,;
						SX3->X3_CONTEXT			} )
		
	endIf
	
	SX3->( dbSkip() )
	
end

JDD->( dbSetOrder(1) )

If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0                       
	//**********************************************************************************************************
	// Caso exista o campo Versao dbSeek pela Chave Nova
	//**********************************************************************************************************		
	JDD->( dbSeek( xFilial("JDD")+M->JC4_COD+M->JC4_VERSAO ) )
	while !JDD->( eof() ) .and. JDD->JDD_FILIAL == xFilial("JDD") .and. JDD->JDD_COD == M->JC4_COD .and. JDD->JDD_VERSAO == M->JC4_VERSAO
	
		aAdd( aCols, Array(len(aHeader)+1) )
	
		for i := 1 to len( aHeader )
			if aHeader[i][10] <> "V"
				aCols[len(aCols)][i] := JDD->( FieldGet( FieldPos( aHeader[i][2] ) ) )
			else
				aCols[len(aCols)][i] := JDD->( CriaVar( aHeader[i][2] ) )
			endif
		next i
	
		aCols[len(aCols)][len(aHeader)+1] := .F.
			
		JDD->(dbSkip())
	end

Else
	//**********************************************************************************************************
	// Caso nao exista o campo Versao, dbSeek pela Chave Antiga
	//**********************************************************************************************************				
	JDD->( dbSeek( xFilial("JDD")+M->JC4_COD ) )
	while !JDD->( eof() ) .and. JDD->JDD_FILIAL == xFilial("JDD") .and. JDD->JDD_COD == M->JC4_COD
	
		aAdd( aCols, Array(len(aHeader)+1) )
	
		for i := 1 to len( aHeader )
			if aHeader[i][10] <> "V"
				aCols[len(aCols)][i] := JDD->( FieldGet( FieldPos( aHeader[i][2] ) ) )
			else
				aCols[len(aCols)][i] := JDD->( CriaVar( aHeader[i][2] ) )
			endif
		next i
	
		aCols[len(aCols)][len(aHeader)+1] := .F.
			
		JDD->(dbSkip())
	end
Endif

if Empty( aCols )

	aAdd( aCols, Array(len(aHeader)+1) )

	for i := 1 to len( aHeader )
		aCols[len(aCols)][i] := JDD->( CriaVar( aHeader[i][2] ) )
	next i

	aCols[len(aCols)][len(aHeader)+1] := .F.
	
	GDFieldPut("JDD_ITEM", "01", 1)
	
endif

//******************************************************************************************************************
// Tratamento da Auto-Numeracao da Versao da Bolsa de Estudos
//******************************************************************************************************************
If JC4->( FieldPos("JC4_VERSAO") ) > 0 
	
	If nOpc == 3	// Incluir
		M->JC4_VERSAO := "000001"
	ElseIf nOpc == 6	// Nova versao
		cVerAnt := M->JC4_VERSAO
		M->JC4_VERSAO := Soma1( JC4->JC4_VERSAO,TamSX3("JC4_VERSAO")[1])
	EndIf
		
Endif                      


DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
EnChoice( cAlias, nReg,If(nOpc == 4 .and. lVlINT, 2, nOpc),,,,, aPosObj[1],, , , , , , ,.T. )
                          
oPanel := TPanel():New(aPosObj[2,1], aPosObj[2,2], "Itens do Conv๊nio", oDlg, NIL, .T., .F., NIL, NIL, aPosObj[2,4]-4, aPosObj[2,3] - aPosObj[1,3], .T., .F. )
                                                                                                  	
oGetd := MsGetDados():New(0,0, aPosObj[2,3] - aPosObj[1,3],aPosObj[2,4]-4,If(nOpc==6.Or.nOpc==4,4,nOpc),"AC190LOk","AlwaysTrue","+JDD_ITEM", Str(nOpc,1)$"34", , , , , , , , , oPanel )

if M->JC4_CONVEN == "1"
	oPanel:Show()
else                        
	oPanel:Hide()
endif

lPrepare := .F.

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela) .and. oGetd:TudoOk() .and. ACA190Obr(nOpc),(nOpca:=1,oDlg:End()),nOpca := 0)},{||oDlg:End()},,aBotoes)

if ( nOpcA == 1 ) .and. ( nOpc # 2 )
	
	begin transaction

		ACA190Grv(nOpc, nSaveSX8)

	end transaction
Else
	If nOpc == 3
		RollBackSX8()
	Endif
Endif	

If nOpc == 4
	if JC4->( dbGoTo( nReg ) )
		JC4->( msUnlock() )
	endif
Endif

dbSelectArea(cAlias)

JC4->(MSUNLOCK())	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190LOk  บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida as mudanca de linha.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190LOk( nOpc )
Local lRet 		:= .T.                
Local nInd		:= 0
Local cSeek
Local bWhile

if !GDDeleted() 

	if M->JC4_CONVEN == "1" 
			
		For nInd := 1 to Len(aCols)
			If lRet		    
			    //**********************************************************************************************************
			    // Verifica a Duplicidade de Registros na GetDados
			    //**********************************************************************************************************	
		    	If GDFieldGet("JDD_CURSO", nInd) == GDFieldGet("JDD_CURSO", n) .and.; 
		    	   GDFieldGet("JDD_PERIO1", nInd) == GDFieldGet("JDD_PERIO1", n) .and.;
				   GDFieldGet("JDD_PERIO2", nInd) == GDFieldGet("JDD_PERIO2", n) .and.;	    	   
				   GDFieldGet("JDD_TURNO", nInd) == GDFieldGet("JDD_TURNO", n) .and.;
				   GDFieldGet("JDD_UNIDAD", nInd) == GDFieldGet("JDD_UNIDAD", n) .and.;
		    	   nInd <> n .and. !GDDeleted(nInd)
		    		
		    		Aviso( STR0007, STR0023, {"Ok"} ) // Problema ### Duplicidade de Registros	
		    		lRet := .F.      
		    		
		    	ElseIf GDFieldGet("JDD_CURSO", nInd) == GDFieldGet("JDD_CURSO", n) .and.;    	   
					   GDFieldGet("JDD_TURNO", nInd) == GDFieldGet("JDD_TURNO", n) .and.;     		
					   GDFieldGet("JDD_UNIDAD", nInd) == GDFieldGet("JDD_UNIDAD", n) .and.;
			   		   GDFieldGet("JDD_PERIO2", nInd) >= GDFieldGet("JDD_PERIO1", n) .and. nInd <> n .and. !GDDeleted(nInd) .and. n > nInd
			   		   
					Aviso( STR0007, STR0030, {"Ok"} ) // Problema ### Periodo informado no Sistema. Entre com a informacao Corretamente.	
		    		lRet := .F.    
		    		
		    	ElseIf GDFieldGet("JDD_CURSO", nInd) == GDFieldGet("JDD_CURSO", n) .and.;    	   
					   GDFieldGet("JDD_TURNO", nInd) == GDFieldGet("JDD_TURNO", n) .and.;     		
					   GDFieldGet("JDD_UNIDAD", nInd) == GDFieldGet("JDD_UNIDAD", n) .and.;
               		   GDFieldGet("JDD_PERIO2", n) >= GDFieldGet("JDD_PERIO1", nInd) .and. nInd <> n .and. !GDDeleted(nInd) .and. n <= nInd
               		   
					Aviso( STR0007, STR0030, {"Ok"} ) // Problema ### Periodo informado no Sistema. Entre com a informacao Corretamente.
		    		lRet := .F.    	    		  	    		
		    	Endif
			Endif		
		Next    	

		If lRet	
			if	Empty( GDFieldGet("JDD_CURSO") )  .or. Empty( GDFieldGet("JDD_PERIO1") ) .or. ;
				Empty( GDFieldGet("JDD_PERIO2") ) .or. Empty( GDFieldGet("JDD_TURNO") )  .or. ;
				Empty( GDFieldGet("JDD_UNIDAD") )
		
				lRet := .F.       
				Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
		       
		    Elseif Empty( GDFieldGet("JDD_PERMAX") )
	 			If JDD->( FieldPos( "JDD_DIAPG1" ) ) > 0                       	
					If (Empty( GDFieldGet("JDD_DIAPG1")) .and. !Empty( GDFieldGet("JDD_VALOR1")) ) .or. ;
		    		   (!Empty( GDFieldGet("JDD_DIAPG1")) .and. Empty( GDFieldGet("JDD_VALOR1")))	                                
				
						lRet := .F.       
						Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
		
					ElseIf (Empty( GDFieldGet("JDD_DIAPG2")) .and. !Empty( GDFieldGet("JDD_VALOR2"))) .or. ;
		    		   (!Empty( GDFieldGet("JDD_DIAPG2")) .and. Empty( GDFieldGet("JDD_VALOR2")))	                                   
		    		     		   
						lRet := .F.       
						Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
		    		
		    		ElseIf (Empty( GDFieldGet("JDD_DIAPG3")) .and. !Empty( GDFieldGet("JDD_VALOR3"))) .or. ;
		    		   (!Empty( GDFieldGet("JDD_DIAPG3")) .and. Empty( GDFieldGet("JDD_VALOR3")))	                                   
		    		     		   
						lRet := .F.       
						Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
		    		                                  
			    	ElseIf (Empty( GDFieldGet("JDD_DIAPG4")) .and. !Empty( GDFieldGet("JDD_VALOR4")) ) .or. ;
		    		   (!Empty( GDFieldGet("JDD_DIAPG4")) .and. Empty( GDFieldGet("JDD_VALOR4")) )	                                   
		    		     		   
						lRet := .F.       
						Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
						
					ElseIf Empty( GDFieldGet("JDD_DIAPG1")) .and. Empty( GDFieldGet("JDD_VALOR1")) .and. Empty( GDFieldGet("JDD_DIAPG2")) .and. Empty( GDFieldGet("JDD_VALOR2")) .and. Empty( GDFieldGet("JDD_DIAPG3")) .and. Empty( GDFieldGet("JDD_VALOR3")) .and. Empty( GDFieldGet("JDD_DIAPG4")) .and. Empty( GDFieldGet("JDD_VALOR4"))
						lRet := .F.       
						Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.
					
		   			Endif
				Endif			
			Endif      
		Endif
	endif
	
	JC5->( dbSetOrder( 4 ) )		
	If JC5->( FieldPos( "JC5_VERBOL" ) ) > 0
		JC5->( dbSeek( cSeek := xFilial( "JC5" ) + M->JC4_COD + M->JC4_VERSAO ) )
	 	bWhile := {|| xFilial("JC5")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL == cSeek}
	Else
	 	JC5->( dbSeek( cSeek := xFilial( "JC5" ) + M->JC4_COD ) )
	 	bWhile := {|| xFilial("JC5")+JC5->JC5_TIPBOL == cSeek}
	Endif
	
	Do While JC5->( ! EoF() ) .And. Eval(bWhile)
  
		JDD->( dbSetOrder( 1 ) )
		If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0                       
			//**********************************************************************************************************
			// Caso exista o campo Versao, dbSeek pela Chave Nova
			//**********************************************************************************************************		
			JDD->( dbSeek( xFilial( "JDD" ) + M->JC4_COD + M->JC4_VERSAO + GDFieldGet("JDD_ITEM")))
			cCondicao := {||GDFieldGet("JDD_CURSO") <> JDD->JDD_CURSO .or. GDFieldGet("JDD_UNIDAD") <> JDD->JDD_UNIDAD .or. GDFieldGet("JDD_TURNO")  <> JDD->JDD_TURNO .or. GDFieldGet("JDD_PERIO1") <> JDD->JDD_PERIO1 .or. GDFieldGet("JDD_PERIO2") <> JDD->JDD_PERIO2 .or. GDFieldGet("JDD_PERMAX") <> JDD->JDD_PERMAX .or. ;
						    GDFieldGet("JDD_DIAPG1") <> JDD->JDD_DIAPG1 .or. GDFieldGet("JDD_DIAPG2") <> JDD->JDD_DIAPG2 .or. GDFieldGet("JDD_DIAPG3") <> JDD->JDD_DIAPG3 .or. GDFieldGet("JDD_DIAPG4") <> JDD->JDD_DIAPG4 .or. ;
						    GDFieldGet("JDD_VALOR1") <> JDD->JDD_VALOR1 .or. GDFieldGet("JDD_VALOR2") <> JDD->JDD_VALOR2 .or. GDFieldGet("JDD_VALOR3") <> JDD->JDD_VALOR3 .or. GDFieldGet("JDD_VALOR4") <> JDD->JDD_VALOR4}
		Else
			//**********************************************************************************************************
			// Caso nao exista o campo Versao, dbSeek pela Chave Antiga
			//**********************************************************************************************************			
			JDD->( dbSeek( xFilial( "JDD" ) + M->JC4_COD + GDFieldGet("JDD_ITEM")))
			cCondicao := {||GDFieldGet("JDD_CURSO") <> JDD->JDD_CURSO .or. GDFieldGet("JDD_UNIDAD") <> JDD->JDD_UNIDAD .or. GDFieldGet("JDD_TURNO")  <> JDD->JDD_TURNO .or. GDFieldGet("JDD_PERIO1") <> JDD->JDD_PERIO1 .or. GDFieldGet("JDD_PERIO2") <> JDD->JDD_PERIO2 .or. GDFieldGet("JDD_PERMAX") <> JDD->JDD_PERMAX}
		Endif
	
		if Eval(cCondicao)
					
			JAH->( dbSetOrder( 1 ) )
			JBE->( dbSetOrder( 3 ) )	                       
			
			JAH->( dbSeek( xFilial("JAH") + JC5->JC5_CURSO ) )			
			JBE->( dbSeek( xFilial("JBE") + "1" + JC5->( JC5_NUMRA + JC5_CURSO ) ) )
				
			if JDD->JDD_CURSO  == JAH->JAH_CURSO  .And.;
				JDD->JDD_UNIDAD == JAH->JAH_UNIDAD .And.;
				JDD->JDD_TURNO  == JAH->JAH_TURNO	.And.;
				JBE->JBE_PERLET >= JDD->JDD_PERIO1 .And.;
				JBE->JBE_PERLET <= JDD->JDD_PERIO2
				                          
				// Problema ### Este curso nใo pode ser alterado, pois existem alunos matriculados com este tipo de bolsa.
				Aviso( STR0007, STR0018, {"Ok"} )
				lRet := .F.
				exit
					
			endif    
		Endif
			     
		JC5->( dbSkip() )
			
	enddo          
			
else

	JAH->( dbSetOrder( 1 ) ) 
		
	JBE->( dbSetOrder( 3 ) )

	JC5->( dbSetOrder( 4 ) )

	If JC5->( FieldPos( "JC5_VERBOL" ) ) > 0
		JC5->( dbSeek( cSeek := xFilial( "JC5" ) + M->JC4_COD + M->JC4_VERSAO ) )
	 	bWhile := {|| xFilial("JC5")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL == cSeek}
	Else
	 	JC5->( dbSeek( cSeek := xFilial( "JC5" ) + M->JC4_COD ) )
	 	bWhile := {|| xFilial("JC5")+JC5->JC5_TIPBOL == cSeek}
	Endif
	
	Do While JC5->( ! EoF() ) .And. Eval(bWhile)
		
		JAH->( dbSeek( xFilial("JAH") + JC5->JC5_CURSO ) )
			
		JBE->( dbSeek( xFilial("JBE") + "1" + JC5->( JC5_NUMRA + JC5_CURSO ) ) )
			
		if GDFieldGet("JDD_CURSO")  == JAH->JAH_CURSO  .And.;
			GDFieldGet("JDD_UNIDAD") == JAH->JAH_UNIDAD .And.;
			GDFieldGet("JDD_TURNO")  == JAH->JAH_TURNO	.And.;
			JBE->JBE_PERLET >= GDFieldGet("JDD_PERIO1") .And.;
			JBE->JBE_PERLET <= GDFieldGet("JDD_PERIO2")
			                          
			// Problema ### Este curso nใo pode ser excluํdo, pois existem alunos matriculados com este tipo de bolsa.
			Aviso( STR0007, STR0017, {"Ok"} )
			lRet := .F.
			exit
				
		endif
		     
		JC5->( dbSkip() )
		
	enddo
		
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA190Obr บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida as consistencias dos campos nao obrigatorios.        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA190Obr( nOpc )
local lRet	:= .T.

if Str(nOpc,1)$"346"

	// Para Bolsas com Conv๊nio ้ obrigat๓ria a informa็ใo da vig๊ncia da bolsa.
	if M->JC4_CONVEN == "1" .and. ( Empty(M->JC4_VIGEN1) .or. Empty(M->JC4_VIGEN2) )

		lRet := .F.
		Aviso( STR0007, STR0013, {"Ok"} )

	// Para Bolsas sem Conv๊nio ้ obrigat๓ria a informa็ใo do percentual mแximo.
	elseif M->JC4_CONVEN == "2" .and. Empty(M->JC4_PERMAX)
        
		If TCCanOpen( RetSQLName("JH4") )
			if !AC190VLG()
				lRet := .T.			
	
			Else
				lRet := .F.
			Endif
        
			//******************************************************************************************************************
			//Ponto de Entrada para Validacoes Especificas para permitir informar Valores de Cursos.
			//****************************************************************************************************************** 
			if ExistBlock("AC190Obrig") .and. !lRet
				lRet := ExecBlock( "AC190Obrig", .F., .F.)
			Endif       
		else
			lRet := .F.					
		Endif
			
        If !lRet
			Aviso( STR0007, STR0014, {"Ok"} )		        
        Endif
	
	Endif

endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA190LOk บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida as linhas digitadas.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA190Grv( nOpc, nSaveSX8 )
Local i, j , x, nInd
Local lRet := .F.

if nOpc == 5	// Excluir

	Begin Transaction
	
	if TCCanOpen( RetSQLName("JH4") )
	         
		JH7->( dbSetOrder(1) )
		While JH7->( dbSeek(xFilial("JH7")+M->JC4_COD+M->JC4_VERSAO) ) .and. JH7->( !Eof() )
			RecLock("JH7", .F.)
			JH7->( dbDelete() )
			JH7->( msUnlock() )
		end
		
		JH4->( dbSetOrder(1) )
		While JH4->( dbSeek(xFilial("JH4")+M->JC4_COD+M->JC4_VERSAO)) .and. JH4->( !Eof() )
			RecLock("JH4", .F.)
			JH4->( dbDelete() )
			JH4->( msUnlock() )
		End
		
	Endif	       
	
	JDD->( dbSetOrder(1) )    
	
	If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0                       
		//**********************************************************************************************************
		// Caso exista o campo Versao, dbSeek pela Chave Nova
		//**********************************************************************************************************		
	 	While JDD->( dbSeek(xFilial("JDD")+M->JC4_COD+M->JC4_VERSAO) ) .and. JDD->( !Eof() )
			RecLock("JDD", .F.)
			JDD->( dbDelete() )
			JDD->( msUnlock() )
		End    
	Else
		//**********************************************************************************************************
		// Caso nao exista o campo Versao, dbSeek pela Chave Antiga
		//**********************************************************************************************************		
	 	While JDD->( dbSeek(xFilial("JDD")+M->JC4_COD) ) .and. JDD->( !Eof() )
			RecLock("JDD", .F.)
			JDD->( dbDelete() )
			JDD->( msUnlock() )
		End
	Endif
	
	JC4->( dbSetOrder(1) )	
	If JC4->( FieldPos( "JC4_VERSAO" ) ) > 0                
		While JC4->( dbSeek(xFilial("JC4")+M->JC4_COD+M->JC4_VERSAO) ) .and. JC4->( !Eof() )
			RecLock("JC4", .F.)
			JC4->( dbDelete() )
			JC4->( msUnlock() )
		End    
		
		If JC4->( dbSeek(xFilial("JC4")+M->JC4_COD) )
			While JC4->JC4_FILIAL+JC4->JC4_COD == xFilial("JC4")+M->JC4_COD .and. JC4->( !Eof() )		
				JC4->( dbSkip() )
			End   
			
			JC4->( dbSkip(-1) )  
			RecLock("JC4", .F.)
			JC4->JC4_ATIVO := "1"
			JC4->( msUnlock() )
		Endif
		
	Else
		While JC4->( dbSeek(xFilial("JC4")+M->JC4_COD) ) .and. JC4->( !Eof() )
			RecLock("JC4", .F.)
			JC4->( dbDelete() )
			JC4->( msUnlock() )
		End   
	Endif
	    
	End Transaction

elseif Str(nOpc,1)$"346"	// Inclusao/Alteracao/Nova Versao

	JC4->( dbSetOrder(1) )
	if JC4->( FieldPos( "JC4_VERSAO" ) ) > 0
		JC4->( dbSeek( xFilial("JC4")+M->JC4_COD+M->JC4_VERSAO ) )
	else
		JC4->( dbSeek( xFilial("JC4")+M->JC4_COD ) )
	endif
	
	RecLock("JC4", JC4->( !Found() ))

	M->JC4_FILIAL	:= xFilial("JC4")
	
	for i := 1 to JC4->( FCount() )

		if &( "M->"+JC4->( FieldName(i) ) ) <> nil
			JC4->( FieldPut( i, &( "M->"+JC4->( FieldName(i) ) ) ) )
		endif

	next i

	JC4->( msUnlock() )                                   
	
    If JC4->( FieldPos( "JC4_VERSAO" ) ) > 0 .and. nOpc == 6 
		If	JC4->( dbSeek( xFilial("JC4")+M->JC4_COD+cVerAnt ) )
			RecLock("JC4", .F.)
			JC4->JC4_ATIVO := "2"		
			JC4->( msUnlock() )
		EndIf
	EndIf
	
	if nOpc == 3
		While (GetSX8Len() > nSaveSX8)
			ConfirmSX8()
		End
	endif

	// Soh grava itens se for tipo Convenio.
	if M->JC4_CONVEN == "1"

		JDD->( dbSetOrder(1) )

		for i := 1 to len( aCols )

			If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0                       
				//**********************************************************************************************************
				// Caso exista o campo Versao, dbSeek pela Chave Nova
				//**********************************************************************************************************		
				JDD->( !dbSeek(xFilial("JDD")+M->JC4_COD+M->JC4_VERSAO+GDFieldGet("JDD_ITEM", i)) )
			Else
				//**********************************************************************************************************
				// Caso nao exista o campo Versao, dbSeek pela Chave Antiga
				//**********************************************************************************************************		
				JDD->( !dbSeek(xFilial("JDD")+M->JC4_COD+GDFieldGet("JDD_ITEM", i)) )
			Endif                                                                      
			
			RecLock("JDD", JDD->( !Found() ))

			if GDDeleted( i ) .and. JDD->( Found() )

				JDD->( dbDelete() )

			elseif !GDDeleted( i )
			
				JDD->JDD_FILIAL	:= xFilial("JDD")
				JDD->JDD_COD	:= M->JC4_COD
				//*************************************************************************************************
				// Caso exista o campo Versao, Gravar na Tabela
				//*************************************************************************************************
				If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0
					JDD->JDD_VERSAO	:= M->JC4_VERSAO
				Endif
				
				for j := 1 to len( aHeader )

					if aHeader[j,10] <> "V"
						JDD->( FieldPut( FieldPos( aHeader[j,2] ), GDFieldGet( aHeader[j,2], i ) ) )
					endif

				next j

			endif

			JDD->( msUnlock() )

		next i
    
	else	// Se nao for convenio, elimina os itens existentes. (se for alterado o JC4_CONVEN, por exemplo).
	

		JDD->( dbSetOrder(1) )         		
		If JDD->( FieldPos( "JDD_VERSAO" ) ) > 0                       
			//**********************************************************************************************************
			// Caso exista o campo Versao, dbSeek pela Chave Nova
			//**********************************************************************************************************		
			while JDD->( dbSeek(xFilial("JDD")+M->JC4_COD+M->JC4_VERSAO) )
				RecLock("JDD", .F.)
				JDD->( dbDelete() )
				JDD->( msUnlock() )
			end
		Else
			//**********************************************************************************************************
			// Caso nao exista o campo Versao, dbSeek pela Chave Antiga
			//**********************************************************************************************************		
			while JDD->( dbSeek(xFilial("JDD")+M->JC4_COD) )
				RecLock("JDD", .F.)
				JDD->( dbDelete() )
				JDD->( msUnlock() )
			end
		Endif                             	
	endif     
	
	//**************************************************************************************************************
	// Grava os Itens dos Valores de Curso Padrao
	//**************************************************************************************************************
	if TCCanOpen( RetSQLName("JH4") )
	
		//******************************************************************************************************************
		//Se o Percentual Maximo estiver preenchido a rotina nao podera permitir informar valores de outros Cursos.
		//****************************************************************************************************************** 
		if !Empty(M->JC4_PERMAX)
		     Return
		Endif

		If Len(aColsVal) > 0 
	
			JH4->( dbSetOrder(1) )
	
			For i := 1 To Len( aColsVal )

				JH4->( !dbSeek(xFilial("JH4")+M->JC4_COD+M->JC4_VERSAO+aColsVal[i][1]) )
	
				RecLock("JH4", JH4->( !Found() ))
	            
				If GDDeleted( i, aHeaderVal, aColsVal ) .and. JH4->( Found() )
					For nInd := 1 To Len( aColsVal )
						If aColsVal[i][1] == aColsVal[nInd][1] .and. nInd <> i .and. !GDDeleted( nInd, aHeaderVal, aColsVal )					
							lRet := .T.						
						Endif
					Next              
					
					If !lRet 
						//**************************************************************************************************************
						// Deleta os Itens dos Valores por Parcelas
						//**************************************************************************************************************            
						JH7->( dbSetOrder(1) )
						
						For x := 1 To Len( aArray[i] )
						
							If JH7->( dbSeek(xFilial("JH7")+M->JC4_COD+M->JC4_VERSAO+aColsVal[i][1]+aArray[i][x][1]) )
								RecLock("JH7", .F. )
							EndIf
				
							If JH7->( Found() ) 
								JH7->( dbDelete() )   
								JH7->( msUnlock() )
							Endif
							
						Next x
						
						//**************************************************************************************************************
						// Deleta os Valores do Curso Padrao
						//**************************************************************************************************************            				
						JH4->( dbDelete() )     
						JH4->( msUnlock() )  			
						
					EndIf
								
				elseif !GDDeleted( i, aHeaderVal, aColsVal )
				
					JH4->JH4_FILIAL	:= xFilial("JH4")
					JH4->JH4_BOLSA	:= M->JC4_COD
					JH4->JH4_VERSAO	:= M->JC4_VERSAO					

					JH4->JH4_CURPAD	:= GDFieldGet( "JH4_CURPAD", i,, aHeaderVal, aColsVal )
					JH4->JH4_TIPO1	:= GDFieldGet( "JH4_TIPO1", i,, aHeaderVal, aColsVal )
					JH4->JH4_VALOR1	:= GDFieldGet( "JH4_VALOR1", i,, aHeaderVal, aColsVal ) 
					JH4->JH4_TIPO2	:= GDFieldGet( "JH4_TIPO2", i,, aHeaderVal, aColsVal )  
					JH4->JH4_VALOR2	:= GDFieldGet( "JH4_VALOR2", i,, aHeaderVal, aColsVal )				
					JH4->JH4_TIPO3	:= GDFieldGet( "JH4_TIPO3", i,, aHeaderVal, aColsVal )  
					JH4->JH4_VALOR3	:= GDFieldGet( "JH4_VALOR3", i,, aHeaderVal, aColsVal )				
					JH4->JH4_TIPO4	:= GDFieldGet( "JH4_TIPO4", i,, aHeaderVal, aColsVal )  
					JH4->JH4_VALOR4	:= GDFieldGet( "JH4_VALOR4", i,, aHeaderVal, aColsVal )						
				
					JH4->(MsUnlock())
					
					//**************************************************************************************************************
					// Grava os Itens dos Valores por Parcelas
					//**************************************************************************************************************            
					JH7->( dbSetOrder(1) )
					
					For x := 1 To Len( aArray[i] )
					    
						If !Empty(GDFieldGet( "JH7_TIPO1", x,, aHeaderPar, aArray[i] ))
							JH7->( !dbSeek(xFilial("JH7")+M->JC4_COD+M->JC4_VERSAO+aColsVal[i][1]+aArray[i][x][1]) )
				
							RecLock("JH7", JH7->( !Found() ))
						    
							If GDDeleted( x, aHeaderPar, aArray[i]  ) .and. JH7->( Found() )
							    
								JH7->( dbDelete() )
							Else
				
								JH7->JH7_FILIAL	:= xFilial("JH7")
								JH7->JH7_BOLSA	:= M->JC4_COD       
								JH7->JH7_VERSAO	:= M->JC4_VERSAO       								
								JH7->JH7_CURPAD	:= GDFieldGet( "JH4_CURPAD", i,, aHeaderVal, aColsVal )
								JH7->JH7_PARCEL := GDFieldGet( "JH7_PARCEL", x,, aHeaderPar, aArray[i] )
								JH7->JH7_TIPO1	:= GDFieldGet( "JH7_TIPO1" , x,, aHeaderPar, aArray[i] )
								JH7->JH7_VALOR1	:= GDFieldGet( "JH7_VALOR1" , x,, aHeaderPar, aArray[i] )
								JH7->JH7_TIPO2	:= GDFieldGet( "JH7_TIPO2" , x,, aHeaderPar, aArray[i] )
								JH7->JH7_VALOR2	:= GDFieldGet( "JH7_VALOR2" , x,, aHeaderPar, aArray[i] )
								JH7->JH7_TIPO3	:= GDFieldGet( "JH7_TIPO3" , x,, aHeaderPar, aArray[i] )  
								JH7->JH7_VALOR3	:= GDFieldGet( "JH7_VALOR3" , x,, aHeaderPar, aArray[i] )		
								JH7->JH7_TIPO4	:= GDFieldGet( "JH7_TIPO4" , x,, aHeaderPar, aArray[i] )
								JH7->JH7_VALOR4	:= GDFieldGet( "JH7_VALOR4" , x,, aHeaderPar, aArray[i] )				
							Endif
				
					   		JH7->( msUnlock() )         
						Else
							If JH7->( dbSeek(xFilial("JH7")+M->JC4_COD+M->JC4_VERSAO+aColsVal[i][1]) )
								RecLock("JH7", .F. )

								JH7->( dbDelete() )   
								JH7->( msUnlock() )
							EndIf

						Endif
					Next x
	
				Endif		
				
			Next i
	  
		Endif

	Endif
 
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Vig  บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida as datas de vigencia da Bolsa.                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Vig()
local lRet		:= .T.
local dData1	:= M->JC4_VIGEN1
local dData2	:= M->JC4_VIGEN2

if !Empty( dData1 ) .and. !Empty( dData2 )

	if dData1 > dData2
		lRet := .F.
		Aviso( STR0007, STR0008, {"Ok"} )
	endif

endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Cur  บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o curso selecionado, verificando se existe alguma    บฑฑ
ฑฑบ          ณversao ativa do mesmo.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Cur()
local lRet	:= .T.

JAF->( dbSetOrder(6) )

if JAF->( !dbSeek(xFilial("JAF")+"1"+&(ReadVar())) )

	lRet := .F.
	Aviso( STR0007, STR0015, {"Ok"} )

endif

// Se alterado o curso, zera os periodos, para garantir que os periodos serao validados na digitacao.
if &(ReadVar()) <> GDFieldGet("JDD_CURSO")

	GDFieldPut("JDD_PERIO1", CriaVar("JDD_PERIO1"))
	GDFieldPut("JDD_PERIO2", CriaVar("JDD_PERIO2"))

endif

Return lRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Per  บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os periodos dos itens de bolsa.                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Per()
local lRet	:= .T.
local cPer1	:= if( ReadVar() == "M->JDD_PERIO1", &(ReadVar()), GDFieldGet("JDD_PERIO1") )
local cPer2	:= if( ReadVar() == "M->JDD_PERIO2", &(ReadVar()), GDFieldGet("JDD_PERIO2") )

if Empty(GDFieldGet("JDD_CURSO"))

	lRet := .F.
	Aviso( STR0007, STR0010, {"Ok"} )

else

	JAF->( dbSetOrder(6) )
	JAF->( !dbSeek(xFilial("JAF")+"1"+GDFieldGet("JDD_CURSO")) )

	JAW->( dbSetOrder(1) )	// JAW_FILIAL+JAW_CURSO+JAW_VERSAO+JAW_PERLET

	if ReadVar() == "M->JDD_PERIO1" .and. JAW->( !dbSeek(xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+cPer1) )

		lRet := .F.
		Aviso( STR0007, STR0011, {"Ok"} )

	elseif ReadVar() == "M->JDD_PERIO2" .and. JAW->( !dbSeek(xFilial("JAW")+JAF->JAF_COD+JAF->JAF_VERSAO+cPer2) )

		lRet := .F.
		Aviso( STR0007, STR0011, {"Ok"} )
	
	elseif !Empty( cPer1 ) .and. !Empty( cPer2 ) .and. cPer1 > cPer2

		lRet := .F.
		Aviso( STR0007, STR0009, {"Ok"} )

	endif

endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Conv บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o campo JC4_CONVEN.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Conv()
local lRet	:= .T.

if M->JC4_CONVEN == "1"
	oPanel:Show()
	M->JC4_PERMAX := 0
else
	If AC190LOk()
		oPanel:Hide()
		M->JC4_VIGEN1 := ctod(space(8))
		M->JC4_VIGEN2 := ctod(space(8))
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Nao permite alterar caso o aluno jah tenha algum convenio            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lRet := .F.
	Endif
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Tipo บAutor  ณRafael Rodrigues    บ Data ณ  04/09/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o campo JC4_TPCONV.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Tipo()
local lRet	:= .T.

if M->JC4_TPCONV <> "2"
	M->JC4_CONVEN := "2"

	//**************************************************************************************************************
	// Caso tenha preenchido Valores por Curso nao pode alterar o Tipo da Bolsa para Indicacao
	//**************************************************************************************************************
	If M->JC4_TPCONV == "5" .and. !AC190VLG()
		Aviso( STR0007, STR0028, {"Ok"} ) // Problema ### Para inclusao de Valores por Curso, o Tipo de Bolsa nao podera ser Indicacao. 
		lRet := .F.   
	Endif
	
endif

// Para atualizar a exibicao da GetDados, se necessario.
AC190Conv()      

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190Par  บAutor  ณFlavia Monzano      บ Data ณ  25/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o campo JC4_NUMMAT.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190Par()
Local lRet := .T.

If Empty(Alltrim(M->JC4_NUMMAT)) .and. M->JC4_INCMAT == "1"
	lRet := .F.   
Endif                 

If lRet .AND. !Empty(Alltrim(M->JC4_NUMMAT)) .and. M->JC4_INCMAT == "2"	
	M->JC4_NUMMAT := " "		
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190WhPM บAutor  ณFlavia Monzano      บ Data ณ  26/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o campo JDD_PERMAX.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190WhPM()
Local lRet := .F.

If Empty(GDFieldGet("JDD_DIAPG1")) .and. Empty(GDFieldGet("JDD_VALOR1")) .and. ;
   Empty(GDFieldGet("JDD_DIAPG2")) .and. Empty(GDFieldGet("JDD_VALOR2")) .and. ;
   Empty(GDFieldGet("JDD_DIAPG3")) .and. Empty(GDFieldGet("JDD_VALOR3")) .and. ;   
   Empty(GDFieldGet("JDD_DIAPG4")) .and. Empty(GDFieldGet("JDD_VALOR4"))
	lRet := .T.   
Endif

Return lRet        

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC190VlCP ณ Autor ณ Flavia Monzano        ณ Data ณ 26/07/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ            
ฑฑณDescrio ณ Rotina de Inclusao/Alteracao de Valores do Curso Padrao.   ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ AC190VlCP(nOpc)				                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA190                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function AC190VlCP(nOpc)

Local i			:= 0  					// Contador de laco For/Next
Local oDlgVlCP                       	// Janela de Dados.
Local aArea  	:= Getarea()     		// Salva Ambiente.
Local nOpca     := 0  					// Recebe o valor de saida da DIALOG - Quando "1". 
Local nInd 		:= 0                  	// Variavel utilizada no For-Next.      
Local nIndx 	:= 0                  	// Variavel utilizada no For-Next.       
Local nIndy 	:= 0                  	// Variavel utilizada no For-Next.  
Local nParBO   	:= GetNewPar("MV_ACPARBO",6)
Local cVersao	:= If (nOpc == 6, cVerAnt, M->JC4_VERSAO)

lPrepare := .T.

//******************************************************************************************************************
//Se o campo Percentual Maximo estiver preenchido a rotina nao podera permitir informar Valores de Cursos.
//****************************************************************************************************************** 
if !Empty(M->JC4_PERMAX)      
	Aviso( STR0007, STR0027, {"Ok"} ) // Problema ### Para inclusao de Valores por Curso, o Percentual Maximo nao podera estar preenchido. 
	Return (Nil)
Endif

//******************************************************************************************************************
//Se o campo Convenio estiver preenchido com 1-Sim a rotina nao podera permitir informar Valores de Cursos.
//****************************************************************************************************************** 
if M->JC4_CONVEN == "1"      
	Aviso( STR0007, STR0029, {"Ok"} ) // Problema ### Para inclusao de Valores por Curso, o campo Convenio devera ser preenchido com 2-Nao. 
	Return (Nil)  
	
Endif

//******************************************************************************************************************
//Se o campo Tipo de Bolsa for 5-Indicacao a rotina nao podera permitir informar Valores de Cursos.
//****************************************************************************************************************** 
if M->JC4_TPCONV == "5"      
	Aviso( STR0007, STR0028, {"Ok"} ) // Problema ### Para inclusao de Valores por Curso, o Tipo de Bolsa nao podera ser Indicacao. 
	Return (Nil)  	
Endif

//******************************************************************************************************************
//Ponto de Entrada para Validacoes Especificas para permitir informar Valores de Cursos.
//****************************************************************************************************************** 
if ExistBlock("AC190Vld")
	if !ExecBlock( "AC190Vld", .F., .F.)
	    Return (Nil)
	Endif
Endif

//******************************************************************************************************************
//Carrega a GetDados com os Valores por Curso
//****************************************************************************************************************** 
If Len(aColsVal) == 0

	//*****************************************************************************************************************
	//Gera o aHeader para os campos da GetDados
	//*****************************************************************************************************************
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JH4") )
	While SX3->( !Eof() .And. X3_ARQUIVO == "JH4" )
		
		If X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )
	
			Aadd( aHeaderVal,	{ alltrim( X3Titulo() )	,;
								SX3->X3_CAMPO	,; 
								SX3->X3_PICTURE	,;
								SX3->X3_TAMANHO	,;
								SX3->X3_DECIMAL	,;
								SX3->X3_VALID	,;
								SX3->X3_USADO	,;
								SX3->X3_TIPO	,;
								SX3->X3_F3		,;
								SX3->X3_CONTEXT } )
		EndIf
	
		SX3->( dbSkip() )
	Enddo
		
	//******************************************************************************************************************
	//Gera o aCols para os campos da GetDados
	//******************************************************************************************************************
	JH4->( dbSetOrder( 1 ) )
	If JH4->( dbSeek( xFilial( "JH4" )+M->JC4_COD+cVersao ) )		
	
		While JH4->JH4_FILIAL+JH4->JH4_BOLSA+JH4->JH4_VERSAO == xFilial( "JH4" )+M->JC4_COD+cVersao .and. JH4->( !eof() )
			
			AADD(aColsVal,Array(Len(aHeaderVal)+1))

			For nInd := 1 To Len(aHeaderVal)      
				
				if aHeaderVal[nInd,10] == "V"
					aColsVal[Len(aColsVal)][nInd] := CriaVar( Alltrim(aHeaderVal[nInd,2]) )
				else
					aColsVal[Len(aColsVal)][nInd] := JH4->( FieldGet(FieldPos(Alltrim(aHeaderVal[nInd,2]))) )
				endif
				
			Next nInd
				
			//**********************************************************************************************************
			//Atribui .F. para a coluna que identifica a linha deletada.
			//**********************************************************************************************************
			aColsVal[Len(aColsVal)][Len(aHeaderVal)+1] := .F.
			
			JH4->( dbSkip() )
				
		EndDo	  
	
	Else
	 
		aColsVal := Array( 1, Len(aHeaderVal) +  1 )
		
		For nInd := 1 To Len(aHeaderVal)      
			If Alltrim(aHeaderVal[nInd,2]) == "JH4_ITEM"
				aColsVal[Len(aColsVal)][nInd] := "01"
			Else
				//******************************************************************************************************
				//Cria as Variaveis de Tela.
				//******************************************************************************************************
				aColsVal[Len(aColsVal)][nInd] := CriaVar( Alltrim(aHeaderVal[nInd,2]) )
			EndIf				
		Next nInd	
		
		//**************************************************************************************************************
		//Atribui .F. para a coluna que identifica a linha deletada.
		//**************************************************************************************************************
		aColsVal[Len(aColsVal)][Len(aHeaderVal)+1] := .F.

	Endif

	//******************************************************************************************************************
Else
                       
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Devido a uma nao conformidade na GetDados em nao permitir que a 1a linha venha como ณ
	//ณ status de deletada, forcamos a recuperacao de todas as linhas da aColsVal.          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aEval( aColsVal, { |x| x[Len(x)] := .F. } )

Endif

//*****************************************************************************************************************
//Carrega a GetDados com os Valores por Parcela
//*****************************************************************************************************************
If Len (aArray) == 0

	//*****************************************************************************************************************
	//Gera o aHeader para os campos da GetDados
	//*****************************************************************************************************************
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JH7") )
	While SX3->( !Eof() .And. X3_ARQUIVO == "JH7" )
		
		If X3USO(SX3->X3_USADO) .And. ( cNivel >= SX3->X3_NIVEL )
			
			Aadd( aHeaderPar,	{ alltrim( X3Titulo() )	,;
			SX3->X3_CAMPO	,;
			SX3->X3_PICTURE	,;
			SX3->X3_TAMANHO	,;
			SX3->X3_DECIMAL	,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_F3	,;
			SX3->X3_CONTEXT } )
		EndIf
		
		SX3->( dbSkip() )
	Enddo

	JH7->( dbSetOrder( 1 ) )
	
	For nInd := 1 To Len(aColsVal)
	
		aAdd( aArray, {} )
	
		
		If JH7->( dbSeek( xFilial( "JH7" )+M->JC4_COD+cVersao+aColsVal[nInd][1] ) )
			
			While JH7->JH7_FILIAL+JH7->JH7_BOLSA+JH7->JH7_VERSAO+JH7->JH7_CURPAD == xFilial( "JH7" )+M->JC4_COD+cVersao+aColsVal[nInd][1] .and. JH7->( !eof() )
				
				AADD(aArray[nInd],Array(Len(aHeaderPar)+1))
				
				For nIndx := 1 To Len(aHeaderPar)
					
					if aHeaderPar[nInd,10] == "V"
						aArray[nInd,len(aArray[nInd]),nIndx] := CriaVar( Alltrim(aHeaderPar[nIndx,2]) )
					else
						aArray[nInd,len(aArray[nInd]),nIndx] := JH7->( FieldGet(FieldPos(Alltrim(aHeaderPar[nIndx,2]))) )
					endif
					
				Next nIndx
				
				//**********************************************************************************************************
				//Atribui .F. para a coluna que identifica a linha deletada.
				//**********************************************************************************************************
				aArray[nInd, Len(aArray[nInd]), Len(aHeaderPar)+1] := .F.
				
				JH7->( dbSkip() )
				
			EndDo
			
		Else
			
			For nIndy := 1 To nParBO
				
				AADD(aArray[nInd],Array(Len(aHeaderPar)+1))
				
				For nIndx := 1 To Len(aHeaderPar)
					
					if aHeaderPar[nIndx,2] == "JH7_PARCEL"
		
						aArray[nInd,len(aArray[nInd]),nIndx] := StrZero(nIndy, TamSX3("JH7_PARCEL")[1])
					
					Else
						//******************************************************************************************************
						//Cria as Variaveis de Tela.
						//******************************************************************************************************
						aArray[nInd,len(aArray[nInd]),nIndx] := CriaVar( Alltrim(aHeaderPar[nIndx,2]) )
					Endif
					
				Next nIndx          
				
				//**************************************************************************************************************
				//Atribui .F. para a coluna que identifica a linha deletada.
				//**************************************************************************************************************
				aArray[nInd, Len(aArray[nInd]), Len(aHeaderPar)+1] := .F.
			Next nIndy       
			
		Endif
		//******************************************************************************************************************
		
	Next nInd
		For nIndy := 1 To nParBO
			AADD(aEmptyCols,Array(Len(aHeaderPar)+1))
			For nIndx := 1 To Len(aHeaderPar)		
				if aHeaderPar[nIndx,2] == "JH7_PARCEL"
			   		aEmptyCols [nIndy][nIndx] := StrZero(nIndy, TamSX3("JH7_PARCEL")[1])		
				Else
			   		aEmptyCols [nIndy][nIndx] := CriaVar( Alltrim(aHeaderPar[nIndx, 2]) )
				Endif
						
			Next nIndx          
					
			aEmptyCols [nIndy][Len(aHeaderPar)+1] := .F.
   		Next nIndy
	
	aColsPar := aClone(aEmptyCols)
	
Else
	aColsPar := aClone(aArray[1])
Endif

DEFINE MSDIALOG oDlgVlCP TITLE STR0021 From 0,0 to 500,1000 OF oMainWnd PIXEL   //"Valores do Curso Padrao"

oGetVal:= MsNewGetDados():New(15,1,120,500,if(nOpc==2 .or. nOpc==5, Nil,GD_INSERT+GD_DELETE+GD_UPDATE),"ACVlCPLOk()","ACVlCPTOk()","+JH4_ITEM",/*alteraveis*/,/*freeze*/,120,/*fieldok*/,/*superdel*/,"ACVlCPDel()",oDlgVlCP,aHeaderVal,aColsVal)
oGetVal:oBrowse:bChange := {|| ACVlCPChg(aEmptyCols) }   

oGetPar:= MsNewGetDados():New(130,1,250,500,if(nOpc==2 .or. nOpc==5, Nil,GD_UPDATE),"ACVlPRLOk()","ACVlPRTOk()",,,,120,,,,oDlgVlCP,aHeaderPar,aColsPar)

lPrepare := .F.

ACTIVATE MSDIALOG oDlgVlCP ON INIT EnchoiceBar(oDlgVlCP,{|| If(oGetVal:TudoOk() .and. oGetPar:TudoOk(),(nOpca:=1,oDlgVlCP:End()),nOpca := 0)},{||oDlgVlCP:End()})

//******************************************************************************************************************
//Zera os Arrays da GetDados Valores dos Cursos
//******************************************************************************************************************

If nOpca == 0                                        
	aHeaderVal 	:= {}
	aHeaderPar 	:= {}
	aColsVal 	:= {}
	aColsPar 	:= {}
	aArray		:= {}  
	aEmptyCols	:= {}
EndIf

RestArea(aArea)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlCPChg บAutor  ณFlavia Monzano      บ Data ณ  28/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Mudanca de Linha na GetDados Valores Curso Padrao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlCPChg(aEmptyCols)

If oGetVal:nAt > Len(aArray)
	oGetPar:SetArray(aClone(aEmptyCols))
Else
	oGetPar:SetArray(aClone(aArray[oGetVal:nAt]),.T.)       
EndIf   

oGetPar:Refresh()     

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc190DPJH4บAutor  ณFlavia Monzano      บ Data ณ  27/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Mudanca de Linha na GetDados Valores Curso Padrao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac190DPJH4()
Local lRet 	:= .T.       
Local nInd	:= 0

For nInd := 1 to Len(aColsVal)
	    
	    //**********************************************************************************************************
	    // Verifica a Duplicidade de Registros na GetDados
	    //**********************************************************************************************************	
    	If aColsVal[nInd][1] == M->JH4_CURPAD .and. nInd <> n .and. !GDDeleted(nInd)
    		Aviso( STR0007, STR0023, {"Ok"} ) // Problema ### Duplicidade de Registros	
    		lRet := .F.   
    	Endif
	
Next       

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlCPDel บAutor  ณFlavia Monzano      บ Data ณ  01/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Delecao de Linha na GetDados Valores Curso Padrao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlCPDel()
Local lRet 	:= .T.       

JC5->( dbSetOrder( 4 ) )		
JC5->( dbSeek( xFilial( "JC5" ) + M->JC4_COD + M->JC4_VERSAO ) )
		
Do While	JC5->( ! EoF() ) .And. xFilial("JC5") + JC5->JC5_TIPBOL + JC5->JC5_VERBOL == JC5->JC5_FILIAL + M->JC4_COD + M->JC4_VERSAO
							
	JAH->( dbSetOrder( 1 ) )
	JBE->( dbSetOrder( 3 ) )	                       
					
	JAH->( dbSeek( xFilial("JAH") + JC5->JC5_CURSO ) )			
	JBE->( dbSeek( xFilial("JBE") + "1" + JC5->( JC5_NUMRA + JC5_CURSO ) ) )
						
	if GDFieldGet("JH4_CURPAD")   == JAH->JAH_CURSO  
						                          
		If !lDelete
			// Problema ### Este curso nใo pode ser alterado, pois existem alunos matriculados com este tipo de bolsa.
			Aviso( STR0007, STR0018, {"Ok"} )
			lRet := .F.
			lDelete := .T.
			exit
		Else
			lDelete := .F.		
		Endif
					
	endif    
							     
	JC5->( dbSkip() )
					
enddo          

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlCPLOk บAutor  ณFlavia Monzano      บ Data ณ  27/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Mudanca de Linha na GetDados Valores Curso Padrao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlCPLOk()
Local lRet 	:= .T.       
Local nInd	:= 0
                                 
aColsVal := aClone(oGetVal:aCols)

If !GDDeleted() 

	For nInd := 1 to Len(aColsVal)
		    
	    //**********************************************************************************************************
	    // Verifica a Duplicidade de Registros na GetDados (Registro com Curso Padrao em Branco)
	    //**********************************************************************************************************	
    	If aColsVal[nInd][1] == aColsVal[n][1] .and. nInd <> n .and. !GDDeleted(nInd)
    		Aviso( STR0007, STR0023, {"Ok"} ) // Problema ### Duplicidade de Registros	
    		lRet := .F.   
    	Endif
		
	Next    	

	If lRet
	
	    //**********************************************************************************************************
	    // Verifica se os Tipos de Pagamento  estao ou nao informados, seu preenchimento se faz obrigatorio 
	    //quando confirma o cadastro
	    //**********************************************************************************************************									   
		If Empty(GdFieldGET("JH4_TIPO1")) .and. Empty(GdFieldGET("JH4_TIPO2")) .and. Empty(GdFieldGET("JH4_TIPO3")) .and. Empty(GdFieldGET("JH4_TIPO4"))
		  
	        lRet := .F.       
	   		Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.          
        
		//**********************************************************************************************************
    	// Caso existe algum Tipo de Pagamento preenchido com 1-Informado, preeencher campo valor Obrigatoriamente 
	    //**********************************************************************************************************
		ElseIf (GDFieldGet("JH4_TIPO1") = "1" .and. Empty( GDFieldGet("JH4_VALOR1") ) ) .or. (GDFieldGet("JH4_TIPO2") = "1" .and. Empty( GDFieldGet("JH4_VALOR2") ) ) .or. (GDFieldGet("JH4_TIPO3") = "1" .and. Empty( GDFieldGet("JH4_VALOR3") ) ) .or. (GDFieldGet("JH4_TIPO4") = "1" .and. Empty( GDFieldGet("JH4_VALOR4") ) )

		   	lRet := .F.       
		 	Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados. 
		 		   			    			
	    //**********************************************************************************************************
	    // Caso existe algum Tipo de Pagamento preenchido, TODOS deverao ter preenchimento obrigatorio 
	    //**********************************************************************************************************									   
		ElseIf !Empty(GdFieldGET("JH4_TIPO1")) .or. !Empty(GdFieldGET("JH4_TIPO2")) .or. !Empty(GdFieldGET("JH4_TIPO3")) .or. !Empty(GdFieldGET("JH4_TIPO4"))
		
			If Empty(GdFieldGET("JH4_TIPO1")) .or. Empty(GdFieldGET("JH4_TIPO2")) .or. Empty(GdFieldGET("JH4_TIPO3")) .or. Empty(GdFieldGET("JH4_TIPO4"))				
				lRet := .F.       
	   			Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.          				
			Endif					       	
	    
	    //**********************************************************************************************************
	    // Caso o Tipo de Pagamento esteja preenchido como Informado, obrigar preenchimento do campo Valor
	    //**********************************************************************************************************									   
	   	ElseIf (GdFieldGET("JH4_TIPO1") =="1" .AND. EMPTY(GdFieldGET("JH4_VALOR1"))) .or. (GdFieldGET("JH4_TIPO2") =="1" .AND. EMPTY(GdFieldGET("JH4_VALOR2"))) .or. (GdFieldGET("JH4_TIPO3") =="1" .AND. EMPTY(GdFieldGET("JH4_VALOR3"))) .or. (GdFieldGET("JH4_TIPO4") =="1" .AND. EMPTY(GdFieldGET("JH4_VALOR4")))
	        
	       	lRet := .F.       
			Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.          

		EndIf
	
	    //**********************************************************************************************************
	    // Caso tenha Alterado Verifica se existem alunos com essa Bolsa de Estudos
	    //**********************************************************************************************************									   		
		JH4->( dbSetOrder( 1 ) )
		If JH4->( dbSeek( xFilial( "JH4" ) + M->JC4_COD + M->JC4_VERSAO + GDFieldGet("JH4_CURPAD")))
		
			JC5->( dbSetOrder( 4 ) )		
			JC5->( dbSeek( xFilial( "JC5" ) + M->JC4_COD + M->JC4_VERSAO ) )
		
			Do While	JC5->( ! EoF() ) .And. xFilial("JC5") + JC5->JC5_TIPBOL + JC5->JC5_VERBOL == JC5->JC5_FILIAL + M->JC4_COD + M->JC4_VERSAO
						
				if GDFieldGet("JH4_TIPO1")  <> JH4->JH4_TIPO1  .or.;
					GDFieldGet("JH4_VALOR1") <> JH4->JH4_VALOR1 .or.;
					GDFieldGet("JH4_TIPO2")  <> JH4->JH4_TIPO2	.or.;
					GDFieldGet("JH4_VALOR2") <> JH4->JH4_VALOR2 .or.;
					GDFieldGet("JH4_TIPO3") <> JH4->JH4_TIPO3 .or. ;
					GDFieldGet("JH4_VALOR3") <> JH4->JH4_VALOR3 .or. ;					
					GDFieldGet("JH4_TIPO4") <> JH4->JH4_TIPO4 .or. ;
					GDFieldGet("JH4_VALOR4") <> JH4->JH4_VALOR4					
					
					JAH->( dbSetOrder( 1 ) )
					JBE->( dbSetOrder( 3 ) )	                       
					
					JAH->( dbSeek( xFilial("JAH") + JC5->JC5_CURSO ) )			
					JBE->( dbSeek( xFilial("JBE") + "1" + JC5->( JC5_NUMRA + JC5_CURSO ) ) )
						
					if JH4->JH4_CURPAD  == JAH->JAH_CURSO  
						                          
						// Problema ### Este curso nใo pode ser alterado, pois existem alunos matriculados com este tipo de bolsa.
						Aviso( STR0007, STR0018, {"Ok"} )
						lRet := .F.
						exit
							
					endif    
				Endif
					     
				JC5->( dbSkip() )
					
			enddo          
		
		Endif		

		
	EndIf	
endif

If lRet
	If n > Len(aArray)
		aadd (aArray, aClone(oGetPar:aCols))
	Else
		aArray[n] := aClone(oGetPar:aCols)
	EndIf
EndIf                                         

Return lRet   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlCPTOk บAutor  ณFlavia Monzano      บ Data ณ  27/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o TudoOK - GetDados Valores Curso Padrao.   		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlCPTOk()
Local lRet 	:= .T.

	if !ACVlCPLOk()
		lRet := .F.       
	Endif                                                                 

Return lRet          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlPRTOk บAutor  ณFlavia Monzano      บ Data ณ  27/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o TudoOK - GetDados Valores Parcelas   .   		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ nOpc  = Opcao selecionada				                  ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlPRTOk()
Local lRet 	:= .T.

	if !ACVlPRLOk()
		lRet := .F.       
	Endif                                                                 
	
Return lRet          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlPRLOk บAutor  ณFlavia Monzano      บ Data ณ  29/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida Mudanca de Linha na GetDados Valores por Parcela.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlPRLOk()
Local lRet 	:= .T.    
Local nInd 	:= 0  
Local nIndx	:= 0  
                                 
If !GDDeleted()
 	
	//**********************************************************************************************************
    // Caso existe algum Tipo de Pagamento preenchido com 1-Informado, preeencher campo valor Obrigatoriamente 
    //**********************************************************************************************************									   	
	If (GDFieldGet("JH7_TIPO1") = "1" .and. Empty( GDFieldGet("JH7_VALOR1") ) ) .or. (GDFieldGet("JH7_TIPO2") = "1" .and. Empty( GDFieldGet("JH7_VALOR2") ) ) .or. (GDFieldGet("JH7_TIPO3") = "1" .and. Empty( GDFieldGet("JH7_VALOR3") ) ) .or. (GDFieldGet("JH7_TIPO4") = "1" .and. Empty( GDFieldGet("JH7_VALOR4") ) )

	   	lRet := .F.       
	 	Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.    	
	 	
	//**********************************************************************************************************
    // Caso existe algum Tipo de Pagamento preenchido, TODOS deverao ter preenchimento obrigatorio 
    //**********************************************************************************************************									   
	ElseIf !Empty(GdFieldGET("JH7_TIPO1")) .or. !Empty(GdFieldGET("JH7_TIPO2")) .or. !Empty(GdFieldGET("JH7_TIPO3")) .or. !Empty(GdFieldGET("JH7_TIPO4"))
	
		If Empty(GdFieldGET("JH7_TIPO1")) .or. Empty(GdFieldGET("JH7_TIPO2")) .or. Empty(GdFieldGET("JH7_TIPO3")) .or. Empty(GdFieldGET("JH7_TIPO4"))				
			lRet := .F.       
   			Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.          				
		Endif					       	
    
    //**********************************************************************************************************
    // Caso o Tipo de Pagamento esteja preenchido como Informado, obrigar preenchimento do campo Valor
    //**********************************************************************************************************									   
   	ElseIf (GdFieldGET("JH7_TIPO1") =="1" .AND. EMPTY(GdFieldGET("JH7_VALOR1"))) .or. (GdFieldGET("JH7_TIPO2") =="1" .AND. EMPTY(GdFieldGET("JH7_VALOR2"))) .or. (GdFieldGET("JH7_TIPO3") =="1" .AND. EMPTY(GdFieldGET("JH7_VALOR3"))) .or. (GdFieldGET("JH7_TIPO4") =="1" .AND. EMPTY(GdFieldGET("JH7_VALOR4")))
        
       	lRet := .F.       
		Aviso( STR0007, STR0016, {"Ok"} ) // Problema ### Existem campos obrigatorios nao informados.          
	EndIf
		
Endif

//**********************************************************************************************************
// Caso tenha Alterado Verifica se existem alunos com essa Bolsa de Estudos
//**********************************************************************************************************									   		
JH7->( dbSetOrder( 1 ) )
If JH7->( dbSeek( xFilial( "JH7" ) + M->JC4_COD + M->JC4_VERSAO + GDFieldGet("JH4_CURPAD", oGetVal:nAt,, oGetVal:aHeader, oGetVal:aCols) + GDFieldGet("JH7_PARCEL")))
		
	JC5->( dbSetOrder( 4 ) )		
	JC5->( dbSeek( xFilial( "JC5" ) + M->JC4_COD + M->JC4_VERSAO ) )
				
	Do While	JC5->( ! EoF() ) .And. (xFilial("JC5") + JC5->JC5_TIPBOL + JC5->JC5_VERBOL == JC5->JC5_FILIAL + M->JC4_COD + M->JC4_VERSAO)
						
			if GDFieldGet("JH7_TIPO1")   <> JH7->JH7_TIPO1  .or.;
				GDFieldGet("JH7_VALOR1") <> JH7->JH7_VALOR1 .or.;
				GDFieldGet("JH7_TIPO2")  <> JH7->JH7_TIPO2	.or.;
				GDFieldGet("JH7_VALOR2") <> JH7->JH7_VALOR2 .or.;
				GDFieldGet("JH7_TIPO3")  <> JH7->JH7_TIPO3 .or. ;
				GDFieldGet("JH7_VALOR3") <> JH7->JH7_VALOR3 .or. ;					
				GDFieldGet("JH7_TIPO4")  <> JH7->JH7_TIPO4 .or. ;
				GDFieldGet("JH7_VALOR4") <> JH7->JH7_VALOR4					
					
				JAH->( dbSetOrder( 1 ) )
				JBE->( dbSetOrder( 3 ) )	                       
					
				JAH->( dbSeek( xFilial("JAH") + JC5->JC5_CURSO ) )			
				JBE->( dbSeek( xFilial("JBE") + "1" + JC5->( JC5_NUMRA + JC5_CURSO ) ) )
						
				if GDFieldGet("JH4_CURPAD", oGetVal:nAt,, oGetVal:aHeader, oGetVal:aCols)  == JAH->JAH_CURSO  
						                          
					// Problema ### Este curso nใo pode ser alterado, pois existem alunos matriculados com este tipo de bolsa.
					Aviso( STR0007, STR0018, {"Ok"} )
					lRet := .F.
					exit
							
				endif    
			Endif
					     
			JC5->( dbSkip() )
					
		enddo          
		
Endif


If lRet
	//**************************************************************************************************************
	// Preenche os Valores das Parcelas Automaticamente
	//**************************************************************************************************************
	For nInd := 1 To Len(aCols)
		For nIndx := 2 To Len (aHeaderPar)
			If Empty(aCols[nInd,nIndx]) .and. n == 1     
				If AllTrim(aHeaderPar[nIndx-1,2]) == "JH7_TIPO1" .or. AllTrim(aHeaderPar[nIndx-1,2]) == "JH7_TIPO2" .or. AllTrim(aHeaderPar[nIndx-1,2]) == "JH7_TIPO3" .or. AllTrim(aHeaderPar[nIndx-1,2]) == "JH7_TIPO4"
					If GDFieldGet( aHeaderPar[nIndx-1,2], nInd,, aHeaderPar, aCols ) == "1"
						aCols[nInd,nIndx] := GDFieldGet( aHeaderPar[nIndx,2], n,, aHeaderPar, aCols )
					Endif  	                             
				elseIf AllTrim(aHeaderPar[nIndx,2]) == "JH7_TIPO1" .or. AllTrim(aHeaderPar[nIndx,2]) == "JH7_TIPO2" .or. AllTrim(aHeaderPar[nIndx,2]) == "JH7_TIPO3" .or. AllTrim(aHeaderPar[nIndx,2]) == "JH7_TIPO4"				
					If Empty(GDFieldGet( aHeaderPar[nIndx,2], nInd,, aHeaderPar, aCols ))
						aCols[nInd,nIndx] := GDFieldGet( aHeaderPar[nIndx,2], n,, aHeaderPar, aCols )
					Endif  	                             				
				Endif					
			Endif
		Next nIndx
	Next nInd
	
	If oGetVal:nAt > Len(aArray)	
		aAdd( aArray, {} )
	Endif
	aArray[oGetVal:nAt] := aClone(oGetPar:aCols)
	
	oGetPar:Refresh()                     
	
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACVlCPAlt บAutor  ณFlavia Monzano      บ Data ณ  29/07/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se pode ser alterada a Chave da Tabela JH4.          บฑฑ
ฑฑบ          ณCampo JH4_CODCUR.                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACVlCPAlt()
Local lRet := .T.
                                                     
aColsVal:= aClone (oGetVal:aCols)

JH4->( dbSetOrder(1) )
If JH4->( dbSeek(xFilial("JH4")+M->JC4_COD+M->JC4_VERSAO+aColsVal[n][1]) )  
	if Empty(aColsVal[n][3]) .and. Empty(aColsVal[n][5]) .and. Empty(aColsVal[n][7]) .and. Empty(aColsVal[n][9])
		lRet := .T.
	Else   		
		lRet := .F.   
	Endif
Endif      

JH4->(DBGoBottom()) 
JH4->(DBSkip()) 

Return lRet      

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuncao    ณACA190Leg ณ Autor ณ Fernando Fonseca dos Santos ณ Data ณ 11/11/05  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Legenda                                                    		 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Bolsas	                                                  		 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function ACA190Leg()

BrwLegenda( STR0006, STR0024, { { 'ENABLE',  STR0025 },; //"Cadastro de Bolsas"###"Legenda"###"Versao Atual"
{ 'DISABLE', STR0026 } } ) //"Versao Anterior"

Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACA190VAL บAutor  ณFernando Fonseca    บ Data ณ  21/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o codigo da Bolsa digitada na Get Superior do 		  บฑฑ	
ฑฑบ          ณCadastro de Bolsas										  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACA190VAL()
Local nA
Local lRet :=.T.
Local cCodCur := M->JH4_CURPAD

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o Curso ja foi cadastrado						 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len(aColsVal) > 1
	For nA := 1 To Len( aColsVal )
		If !GDDeleted(nA) .and. nA <> n
			If cCodCur == GDFieldGet('JH4_CURPAD', nA) 
				Help(" ",1,"JAGRAVADO")			
				lRet := .F.
				Exit		
			EndIf
		EndIf			
	Next nA
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณMicrosiga           บ Data ณ  02/07/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjusta diferencas de dicionario de dados                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AjustaSX()

Local lProu   := SE1->( FieldPos("E1_VLPROU") ) > 0 
SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JDD_CURSO" ) .and. Upper(Alltrim(X3_VALID)) <> Upper(Alltrim('ExistCpo("JAF",M->JDD_CURSO,1) .and. AC190Cur()')) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= 'ExistCpo("JAF",M->JDD_CURSO,1) .and. AC190Cur()'
	SX3->( msUnlock() )
endif

If lProu
	if SX3->( dbSeek("JC4_TPCONV") ) .and. Alltrim(SX3->X3_CBOX) <> '1=Proprio;2=Empresa;3=Fies;4=Profae;5=Prouni'
			RecLock("SX3",.F.)
			SX3->X3_CBOX	:= '1=Proprio;2=Empresa;3=Fies;4=Profae;5=Prouni'
			SX3->X3_CBOXSPA := '1=Proprio;2=Empresa;3=Fies;4=Profae;5=Prouni'
			SX3->X3_CBOXENG := '1=Proprio;2=Empresa;3=Fies;4=Profae;5=Prouni'
			SX3->( msUnlock() )
	endif 
	
	if SX3->( dbSeek("JC4_TPCONV") ) .and. Upper(Alltrim(SX3->X3_VALID)) <> Upper(Alltrim('Pertence("12345") .and. AC190Tipo()')) 
		RecLock("SX3",.F.)
		SX3->X3_VALID	:= 'Pertence("12345") .and. AC190Tipo()'
		SX3->( msUnlock() )
	endif 
Endif

Return              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190DPG  บAutor  ณFlavia Monzano      บ Data ณ  27/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFormata os campos Dia de Pagamento						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ cCampo  = Campo						                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190DPG(cCampo)

If cCampo == "JDD_DIAPG1"           
	M->JDD_DIAPG1 := If (Empty(AllTrim(M->JDD_DIAPG1)), " ", StrZero( Val(M->JDD_DIAPG1), TamSX3("JDD_DIAPG1")[1], 0 ))
elseif cCampo == "JDD_DIAPG2"
	M->JDD_DIAPG2 := If (Empty(AllTrim(M->JDD_DIAPG2)), " ", StrZero( Val(M->JDD_DIAPG2), TamSX3("JDD_DIAPG2")[1], 0 ))
elseif cCampo == "JDD_DIAPG3"
	M->JDD_DIAPG3 := If (Empty(AllTrim(M->JDD_DIAPG3)), " ", StrZero( Val(M->JDD_DIAPG3), TamSX3("JDD_DIAPG3")[1], 0 ))
elseif cCampo == "JDD_DIAPG4"
	M->JDD_DIAPG4 := If (Empty(Alltrim(M->JDD_DIAPG4)), " ", StrZero( Val(M->JDD_DIAPG4), TamSX3("JDD_DIAPG4")[1], 0 ))	
Endif            

Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190VLG  บAutor  ณFlavia Monzano      บ Data ณ  27/11/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao utilizada no When dos campos da enchoice. E' utiliza-บฑฑ
ฑฑบ          ณda para delabilitar alguns campos                           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190VLG()
Local lRet 			:= .T.		// Retorno da funcao. Se TRUE, deixa o campo ativo, se FALSE desabilita o campo
Local lTudoDel		:= .T.		// Identifica se todos as linhas da aCols estao deletadas
Local nX			:= 1		// Variavel utilizada para controle de laco
Local nPosJH4_TIPO	:= aScan( aHeaderVal, { |x| Alltrim(Upper(x[2])) == "JH4_TIPO1" } )	// Identifica o posicionamento do campo JH4_TIPO1 na aHaderVal
                                 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Se a tabela JH4, sempre retorna true para deixar o campo habilitado  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !TCCanOpen( RetSQLName("JH4") )
	Return .T.
Endif
       
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se esta' tudo deletado apenas se o aCols for maior que zero ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If Len( aColsVal ) > 0
	aEval( aColsVal, { |x| If( ! x[Len(x)], lTudoDel := .F., Nil ) } )
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se estiver tudo deletado pode habilitar o campo                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !lTudoDel
		lRet := .F.	 // Desabilita o campo
	Endif
Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se a aCols estiver vazia nao pode considerar os campos como deletadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lTudoDel := .F.
Endif

If !lTudoDel 
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se ha' pelo menos um campo preenchido                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	While nX <= Len(aColsVal) .And. lRet	
		If nPosJH4_TIPO > 0 .And. !Empty( aColsVal[nX][nPosJH4_TIPO] ) .And. !aColsVal[nX][Len(aColsVal[nX])]
			lRet := .F.	 // Desabilita o campo
		Endif
		nX ++ 
	End       
	       
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se nao conseguiu verificar pela aCols, verifica se ha' pelo menos    ณ
	//ณ um campo preenchido na tabela                                        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		JH4->( dbSetOrder( 1 ) )
		If JH4->( dbSeek( xFilial( "JH4" )+M->JC4_COD+M->JC4_VERSAO ) )
			lRet := .F.	// Desabilita o campo
		Endif
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190VlINTบAutor  ณFlavia Monzano      บ Data ณ  01/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validar a integridade das Tabelas de Bolsas     บฑฑ
ฑฑบ          ณJC4 / JDD / JH4 / JH7                                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190VlINT()
Local lRet := .F.

//******************************************************************************************************************
// Valida Integridade com a Tabela JC5 - Alunos x Bolsas
//******************************************************************************************************************
JC5->( dbSetOrder(4) )	// Filial + Codigo da Bolsa + Versao
If JC5->( FieldPos( "JC5_VERBOL" ) ) > 0
	JC5->( dbSeek( xFilial("JC5")+JC4->JC4_COD+JC4->JC4_VERSAO ) )
Else
	JC5->( dbSeek( xFilial("JC5")+JC4->JC4_COD ) )	
Endif
	
If JC5->( Found() )
	lRet := .T.    
endif      

//******************************************************************************************************************
// Valida Integridade com a Tabela JA2 - Alunos
//******************************************************************************************************************
If JA2->( FieldPos( "JA2_VERBOL" ) ) > 0
	JA2->( dbSetOrder(11) )	// Filial + Codigo da Bolsa + Versao
	If JA2->( dbSeek( xFilial("JA2")+JC4->JC4_COD+JC4->JC4_VERSAO ) )
		lRet := .T.
	endif      
Endif
     
//******************************************************************************************************************
// Valida Integridade com a Tabela JA1 - Candidatos
//******************************************************************************************************************
If JA1->( FieldPos( "JA1_VERBOL" ) ) > 0
	JA1->( dbSetOrder(10) )	// Filial + Codigo da Bolsa + Versao
	If JA1->( dbSeek( xFilial("JA1")+JC4->JC4_COD+JC4->JC4_VERSAO ) )
		lRet := .T.
	endif      
Endif

//******************************************************************************************************************
// Valida Integridade com a Tabela JCR - Externos
//******************************************************************************************************************
If JCR->( FieldPos( "JCR_VERBOL" ) ) > 0
	JCR->( dbSetOrder(4) )	// Filial + Codigo da Bolsa + Versao
	If JCR->( dbSeek( xFilial("JCR")+JC4->JC4_COD+JC4->JC4_VERSAO ) )
		lRet := .T.
	endif      
Endif

//******************************************************************************************************************
//Ponto de Entrada para validar Integridade de Tabelas Especificas.
//****************************************************************************************************************** 
if ExistBlock("AC190INT")
	if ExecBlock( "AC190INT", .F., .F.)
	    lRet := .T.
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC190CPRELบAutor  ณFlavia Monzano      บ Data ณ  21/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para retornar o conteudo do X3_RELACAO do campo	  บฑฑ
ฑฑบ          ณJH4_DCURPA                                       			  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA190                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC190CPREL()
Local cRet := ""
  
if !inclui .and. lPrepare
	if !Empty(GDFieldGet("JH4_CURPAD", n, , aHeaderVal,aColsVal))                                                                            
		cRet := Posicione("JAF",1,xFilial("JAF")+JH4->JH4_CURPAD,"JAF_DESC")
	Endif
Endif

Return cRet
                                                                           
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa               ณ
//ณ ----------- Elementos contidos por dimensao ------------              ณ
//ณ 1. Nome a aparecer no cabecalho                                       ณ
//ณ 2. Nome da Rotina associada                                           ณ
//ณ 3. Usado pela rotina                                                  ณ
//ณ 4. Tipo de Transao a ser efetuada                                   ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados                      ณ
//ณ    2 - Simplesmente Mostra os Campos                                  ณ
//ณ    3 - Inclui registros no Bancos de Dados                            ณ
//ณ    4 - Altera o registro corrente                                     ณ
//ณ    5 - Remove o registro corrente do Banco de Dados                   ณ
//ณ    6 - Tratamento da Auto-Numeracao da Versao da Bolsa de Estudos     ณ
//ณ    2 - Legenda do MBrowse				                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aRotina := {}

	aRotina	:= 	{ 	{ STR0001, "axPesqui" , 0, 1},;	 // "Pesquisar"
					{ STR0002, "ACA190Man", 0, 2},;	 		 // "Visualizar"
					{ STR0003, "ACA190Man", 0, 3, 81},;	 // "Incluir"
					{ STR0004, "ACA190Man", 0, 4, 82},;	 // "Alterar"     
					{ STR0005, "ACA190Man", 0, 5, 3},; 	 // "Excluir"
					{ STR0019, "ACA190Man", 0, 6},;	 		 // "Nova Versao"
					{ STR0024, "ACA190Leg"  , 0, 2}}		 // "Legenda"

Return aRotina

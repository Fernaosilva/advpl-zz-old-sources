#Include "Protheus.ch"
#Include "Acaa240.ch"
#Include "ACADEF.ch"
                   
Static aPrefixo  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se validação do cadastro de Responsáveis Financeiros ³
//³é obrigatória ou não durante o cadastro de Alunos.            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Static MV_ACRESP := GetNewPar("MV_ACRESP",.T.)
                                                      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA240  ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastramento de Alunos.                                   ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite o cadastramento do aluno com os dados cadastrais,  ³±±
±±³          ³ responsaveis e bolsas.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Regiane R.  ³Jun/2005³ ---  ³Proj. Customizacoes no GE (Monitoria)     ³±±
±±³Barreira    ³        ³      ³Criacao do Folder Monitoria que permite   ³±±
±±³            ³        ³      ³visualizar as Monitorias Concursadas ou   ³±±
±±³            ³        ³      ³incluir/alterar/excluir Nao Concursadas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabiana     ³Jun/2005³ ---  ³Proj. Customizacoes no GE (Diplomas)      ³±±
±±³Leal        ³        ³      ³Criacao do Folder Diplomas que permite    ³±±
±±³Pereira     ³        ³      ³visualizar os Diplomas dispon. dos alunos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Carlos A.   ³Ago/2005³ ---  ³Proj. Customizacoes no GE (Pos Graduacao) ³±±
±±³Queiroz     ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAA240()

Local aCores := { 	{ "JA2_STATUS == '1'", "BR_VERDE"    },;  // Aluno Efetivo
					{ "JA2_STATUS == '2'", "BR_VERMELHO" },;  // Aluno Provisorio
					{ "JA2_STATUS == '3'", "BR_AZUL"     } }  // Aluno Arquivado
          
Private lExistJES := TCCanOpen(RetSqlName("JES"))
Private lExistJDU := TCCanOpen(RetSqlName("JDU"))                                         
Private lExistJH5 := TCCanOpen(RetSqlName("JH5"))
Private lExistJGZ := TCCanOpen(RetSqlName("JGZ"))
Private lEnade	 := JBE->(FieldPos("JBE_ENADE")) > 0 
Private lNotasFis := TCCanOpen(RetSqlName("JJ6"))

Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsAnt 	:= {}
Private aColsF1		:= {}
Private aColsF2		:= {}
Private aColsF3		:= {}
Private aColsF4		:= {}  
Private aColsF5		:= {}
Private aColsF8		:= {}
Private aColsF9		:= {}
Private aColsF10	:= {}
Private aColsF11	:= {}

Private aHeaderF1	:= {}
Private aHeaderF2	:= {}
Private aHeaderF3	:= {}
Private aHeaderF4	:= {}  
Private aHeaderF5	:= {}  
Private aHeaderF8	:= {}  
Private aHeaderF9	:= {}  
Private aHeaderF10	:= {}  
Private aHeaderF11	:= {}
Private aRotina   := MenuDef() // implementa menu funcional
Private aMemoObs  := {{"JC5_MEMO1", "JC5_OBSERV" }}
Private aMemoReg  := {{"JCM_MEMO1", "JCM_OBSERV" }}
Private aMemos    := {{"JA2_MEMO1", "JA2_OBSERV" },{"JA2_MEMO2", "JA2_DISPRO" }}

Private cCadastro 	:= STR0006		//Cadastro de Alunos"
Private oGetF1
Private oGetF2
Private oGetF3 
Private oGetF4 
Private oGetF5 
Private oGetF8
Private oGetF9
Private oGetF10
Private oGetF11
Private oFolder 
Private oEnch 

Private nLinhaF1	:= 1
Private nLinhaF2	:= 1
Private nLinhaF3	:= 1 
Private nLinhaF4	:= 1 
Private nLinhaF5	:= 1 
Private nLinhaF7	:= 1 
Private nLinhaF8	:= 1 
Private nLinhaF9	:= 1 
Private nLinhaF10	:= 1 
Private nLinhaF11	:= 1 
Private nEstou		:= 1

Private lRefresh
Private lVisual
Private lInclui
Private lAltera
Private lExclui
Private lConfFree	:= .F.
Private aUserFol    := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//Funcoes para ajuste de dicionário.
AjustaSX()

dbSelectArea( "JA2" )
dbSetOrder( 1 )

IF Len(DTOC(dDataBase)) == 8
	SET CENTURY ON
Endif
If FunName() == "ACAA241"
	ACA240Man("JA2",1,3)
Else
	ACmBrowse( 6, 1,22,75,"JA2",,,,,,aCores)
EndIf
IF Len(DTOC(dDataBase)) == 8
	SET CENTURY OFF
Endif

Return
                                    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240Man ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a manutencao de Visualizacao, Inclusao,³±±
±±³          ³ Alteracao e Exclusao de alunos e responsaveis e bolsas.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA240Man(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := cAlias -> Alias do arquivo                        ³±±
±±³          ³ ExpN1 := nReg   -> Numero do registro                      ³±±
±±³          ³ ExpN2 := nOpc   -> Opcao selecionada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA240Man(cAlias,nReg,nOpc)
Local nX 		:= 0
Local nInd		:= 0
Local nPosPer	:= 0
Local nPosAno	:= 0

Local aSizeAut 	:= MsAdvSize()
Local aObjects	:= {}
Local aInfo 	:= {}
Local aPosObj	:= {}
Local aTitles 	:= {STR0007,;// "Responsaveis"
					STR0008,;// "Bolsas"
					STR0012,;// "Documentos"
					STR0013,;// "Cursos"
					STR0015,;// "Regime Domiciliar"
					STR0032,;// "Financeiro"
					STR0033 }// "Dependências"
					
Local aButtons 	:= {}
Local aAC240But := {}
Local aDadosJA2 := {}
Local aDadosJC1 := {}
Local aDadosJC5 := {}
Local aDadosJC6 := {} 
Local aDadosJCM := {} 
Local aDadosJES := {} 
Local aDadosJDU := {} 
Local aDadosJH5 := {} 
Local aDadosJJ6 := {}
Local aListTit  := {} 
Local aListDep  := {} 
Local aPosGetD  := {}
Local cBLinFi   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adicionado dia 05/11/05 - Cadastro de Membros X Famílas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDadosJHP := {}
Local lLinJHPVazia
Local cKeyJHP       := ""
Local nPosNomMem
Local nPosParent
Local nPosPercen
Local nPosItem
Local cCampo        := ""
Local cItem         := ""
Local cItem2        := ""
Local cChave        := ""

Local cVarTit := ""
Local cVarDep := ""
Local cDiscip := ""
Local cNumRA  := ""
Local cMemo   := ""

Local bOk 		
Local bCancel 
Local bOkExclui

Local oDlg
Local oMainWnd

Local oListDep
Local oEnable  := LoadBitmap( GetResources(), "ENABLE" )
Local oDisable := LoadBitmap( GetResources(), "DISABLE" )
Local aCposEdit		:= {}
Local nBolsa := 0
Local cBolsa := ""
Local nVlrBolsa := 0
Local nValor  := 0
Local nPer    := 0
Local nMax    := 0
Local cENADE  := Iif(lEnade, "JBE_ENADE", "")
Local lValid  := .T.
Local nOpcA   := 1 // 0 = nao ok,1 = ok
Local lAprovComp := .f. 
Local aDiscRp := {}
Local nCont
Local i := 0

Local nPosCur2 := 0
Local nPosAno2 := 0
Local nPosPer2 := 0      

local lLibera := .T.
Local lEntra  := .T.
Local lCumpriu:= .F.                                 
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC")) > 0
Local lTemJC7	:= .F.
Local cQuery	:= "" 
Local cQuery1	:= ""
Local lAprovEquiv := .f. 
Local lAprov := .f.

Private lExecHelp := .T.
Private oListTit
If FunName() == "ACAA241"
	Private Inclui		:= .T.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adicionado dia 02/02/06 por MC - Adiciona o folder apenas se o Arquivo JES existir base.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
If lNotasFis
	 Aadd(aTitles, STR0127) // "Diferimento"
EndIf

If lExistJES
	// Aadd(aTitles, STR0057) // "Monitoria"  // Retirado folder conforme bops - 104378.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adicionado dia 02/02/06 por MC - Adiciona o folder apenas se o Arquivo JDU existir base.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJDU
  // Aadd(aTitles, STR0055) // "Diplomas/Certificados"      // Retirado folder conforme bops - 104378.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adicionado dia 02/02/06 por MC - Adiciona o folder apenas se o Arquivo JH5 existir base.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJH5
   // Aadd(aTitles, STR0064) // "Trabalhos de Conclusão" // Retirado folder conforme bops - 104378.
EndIf

If ExistBlock("AC240NFol")
	aTitles	:= ExecBlock("AC240NFol", .F. , .F., {aTitles})
EndIf
If nOpc == 4 .or. nOpc == 5
	If !SoftLock("JA2")
		Return 
	EndiF
Endif

lVisual 	:= (nOpc == 2)
lInclui		:= (nOpc == 3)
lAltera		:= (nOpc == 4)
lExclui 	:= (nOpc == 5)
lConfFree	:= .F.

if JA2->JA2_STATUS == "3"	// Aluno Arquivado
	aAdd( aButtons, {'NOTE',    {|| ACM030Recu( M->JA2_NUMRA )}, STR0052, STR0053 } ) //"Recupera aluno arquivado" ## "Rec.Alu."
endif

If JA2->( FieldPos("JA2_INDICA") ) > 0 .and. JA2->( FieldPos("JA2_PERIND") ) > 0 .AND. JCR->( FieldPos("JCR_INDICA") ) > 0
	aAdd( aButtons, {'AUTOM', {|| AC240IND()}, STR0071, STR0072 } ) // "Alunos Indicados" - "Indicacoes"
Endif

if ExistBlock("AC240But")
	aAC240But := ExecBlock("AC240But",.F.,.F.)
	for nX := 1 to len( aAC240But )
		aAdd( aButtons, aAC240But[nX] )
	next nX
endif

If lInclui

	cNumRA := Criavar("JA2_NUMRA")

	// Verifica se os parametros de Ano Letivo e/ou Período do Ano não está preenchido, para a geracao do num de RA
	if GetNewPar("MV_ACRAPAR",.F.) .And. (Empty(GetMV("MV_ANOLET")) .or. Empty(GetMV("MV_PERANO")))
		Aviso(STR0030, STR0115, {"Ok"} )  ////"Atenção"###"O parâmetro de Ano Letivo e/ou Período do Ano não está preenchido. O número do RA não poderá ser montado. Entre em contato com o usuário responsável."
		Return
	endif
	
EndIf

If (Empty(cNumRA) .and. !lInclui) .or. ( !Empty(cNumRA) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializacao das variaveis para o gerenciamento das getdados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader 	:= {}
	aCols 		:= {}
	aColsAnt	:= {}
	aColsF1		:= {}
	aColsF2		:= {}
	aColsF3		:= {} 
	aColsF4		:= {}  
	aColsF5		:= {}  
	aColsF8		:= {}  
	aColsF9		:= {}  
	aColsF10	:= {}  
	aColsF11	:= {}	
	aHeaderF1	:= {}
	aHeaderF2	:= {}
	aHeaderF3	:= {}
	aHeaderF4	:= {}  
	aHeaderF5	:= {}  
	aHeaderF9	:= {}  
	aHeaderF8	:= {}  
	aHeaderF10	:= {}  
	aHeaderF11	:= {}
	aUserFol    := {} 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Carrega definicoes de objetos para calculo automatico         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aAdd( aObjects, { 200, 200, .T., .T. })
	aAdd( aObjects, { 130, 130, .T., .T. })
	
	aInfo    := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
	aPosObj  := MsObjSize( aInfo, aObjects, .T. )
	aPosGetD := { 2, 2, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 } 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta as variaveis de memoria da enchoice                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("JA2")
	While !Eof() .And. (X3_ARQUIVO == "JA2")
	
		If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
	
			If lInclui
				If AllTrim(SX3->X3_CAMPO) == "JA2_NUMRA"
					M->&(SX3->X3_CAMPO) := cNumRA
				Else			                                                       
			    	M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
				Endif
				aAdd(aDadosJA2, { AllTrim(SX3->X3_CAMPO), M->&(SX3->X3_CAMPO), X3_CONTEXT } )
			Else

				dbSelectArea("JA2")

				If SX3->X3_CONTEXT # "V"
					If AllTrim(SX3->X3_CAMPO) == "JA2_WPSS"
						// Desembaralha
						/* Embaralha( cString , nAcao )
						   Se nAcao = 0 , embaralha
						   Se nAcao = 1 , desembaralha
						 */
						M->&(SX3->X3_CAMPO) := padr(Embaralha(UPPER(Alltrim(FieldGet( FieldPos(SX3->X3_CAMPO) ))),1),TamSX3("JA2_WPSS")[1] )
						aAdd(aDadosJA2, { AllTrim(SX3->X3_CAMPO), Embaralha(UPPER(Alltrim(FieldGet( FieldPos(SX3->X3_CAMPO) ))),1), SX3->X3_CONTEXT } )
					Else
						M->&(SX3->X3_CAMPO) := FieldGet( FieldPos(SX3->X3_CAMPO) )
						aAdd(aDadosJA2, { AllTrim(SX3->X3_CAMPO), FieldGet( FieldPos(SX3->X3_CAMPO) ), SX3->X3_CONTEXT } )
					EndIf
					
                Else
			    	M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
			    EndIf
			    
				dbSelectArea("SX3")
				
			Endif			         

		Endif
		
		dbSkip()
		
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a entrada de dados do arquivo                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private aTELA[0][0],aGETS[0]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Responsaveis"      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSeek("JC1")
	While !Eof() .And. (X3_ARQUIVO == "JC1")
		If !(Alltrim(X3_CAMPO) $ "JC1_NUMRA") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
			aAdd( aHeaderF1, { Alltrim(X3Titulo()),;
			AllTrim(X3_CAMPO),;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO,;
			X3_CONTEXT } )
			 
			aAdd( aDadosJC1, { AllTrim(X3_CAMPO), X3_CONTEXT } )
		Endif	
		dbSkip()
	Enddo
	If !lInclui
		JC1->( dbSetOrder(1) )
		JC1->( dbSeek(xFilial("JC1")+M->JA2_NUMRA) )
		While JC1->( !Eof() .and. xFilial("JC1")+M->JA2_NUMRA == JC1_FILIAL+JC1_NUMRA )
			aAdd( aColsF1, Array(Len(aHeaderF1)+1))			
			For nX := 1 to Len(aColsF1[1])-1
				aColsF1[Len(aColsF1)][nX] := JC1->( FieldGet( FieldPos(aDadosJC1[nX][1]) ) )
			Next nX
			aColsF1[Len(aColsF1)][Len(aHeaderF1)+1] := .F.
			JC1->( dbSkip() )
		end
	Endif
	
	If lInclui .or. Empty(aColsF1)
	
		aColsF1 := Array(1,Len(aHeaderF1)+1)
	
		For nX:=1 to Len(aHeaderF1)
			If AllTrim(aHeaderF1[nX][2]) == "JC1_ITEM" 
				aColsF1[1][nX] := "01"
			Else
				aColsF1[1][nX] := CriaVar(aHeaderF1[nX][2])
			EndIf
		Next nX
	
		aColsF1[1][Len(aHeaderF1)+1] := .F.
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Bolsas"               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSeek("JC5")
	While !Eof() .And. (X3_ARQUIVO == "JC5") 
		If !(Alltrim(X3_CAMPO) $ "JC5_NUMRA|JC5_NOMEAL" .And. Alltrim(X3_CAMPO) <> "JC5_NOME" ) .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)

			aAdd( aHeaderF2, { Alltrim(X3Titulo()),;
			AllTrim(X3_CAMPO),;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO,;
			X3_CONTEXT } )
	
			aAdd( aDadosJC5, { AllTrim(X3_CAMPO), X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo
	
	//Calcular a bolsa tipo indicação antes de alimentar acols de bolsas
	If JC5->( FieldPos("JC5_PERBOL") ) > 0 .AND. JC5->( FieldPos("JC5_VLRBOL") ) > 0 .AND. JA2->( FieldPos("JA2_PERIND") ) > 0 .AND. JCR->( FieldPos("JCR_INDICA") ) > 0
		If !Inclui
			//aRet[1] = JA2_NUMRA
			//aRet[2] = ALUNO/EXTERNO
			//aRet[3] = JA2_NOME
			//aRet[4] = STATUS DO INDICADO (1=ATIVO; 2=ENCERRADO; 3=POSSIVEL INDICADO)
			//aRet[5] = CODIGO DA BOLSA
			//aRet[6] = VERSAO DA BOLSA
			//aRet[7] = Valor DA BOLSA
			//aRet[8] = % DA BOLSA

			aInd := AcBolsaInd(M->JA2_NUMRA)
			dbSelectArea("JC5")
			dbSetOrder(1)   // JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_VERBOL
			
			If Len(aInd) > 0
				cChave := aInd[1][5] + aInd[1][6]
				nValor := 0
				nPer   := 0
				nMax   := 100
				For nX := 1 to Len(aInd)
					if cChave <> aInd[nX][5] + aInd[nX][6]
						IF JC5->(dbSeek(xFilial("JC5")+M->JA2_NUMRA+aInd[nX-1][5]+aInd[nX-1][6]))					
							//**********************************************************************************************
							// Tratamento para Renovacao de Bolsa
			                //**********************************************************************************************							
							While !JC5->(Eof()) .and. JC5->JC5_FILIAL+JC5->JC5_NUMRA+JC5->JC5_TIPBOL+JC5->JC5_VERBOL == xFilial("JC5")+M->JA2_NUMRA+aInd[nX-1][5]+aInd[nX-1][6]
                            	If JC5->JC5_DTVAL2 > dDatabase
                            		exit
                            	Endif
								JC5->(dbSkip())
							End							
							
							If nPer > nMax
								If nMax > 0
									nPer := nMax
								Else
									nPer := 0
								Endif
							Endif
							nMax := nMax - nPer
							RecLock("JC5",.F.)
							JC5->JC5_PERBOL := nPer
							JC5->JC5_VLRBOL := nValor
							If (Empty(JC5->JC5_CURSO),JC5->JC5_CURSO  := Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_NUMRA,"JBE_CODCUR"), Nil)
							If (Empty(JC5->JC5_DTVAL1), JC5->JC5_DTVAL1 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA1"), Nil)
							If (Empty(JC5->JC5_DTVAL2), JC5->JC5_DTVAL2 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA2"), Nil)
							MsUnlock()
							cChave := aInd[nX][5] + aInd[nX][6]
							nValor := 0
							nPer   := 0

						Endif
					Endif
					If aInd[nX][4] == "1"//Bolsa ativa, soma
						nValor += aInd[nX][7]
						nPer   += aInd[nX][8]
					Endif

				Next nX
				
				JC5->(dbGoTop())
				IF JC5->(dbSeek(xFilial("JC5")+M->JA2_NUMRA+aInd[nX-1][5]+aInd[nX-1][6]))
					//**********************************************************************************************
					// Tratamento para Renovacao de Bolsa
	                //**********************************************************************************************							
					While !JC5->(Eof()) .and. JC5->JC5_FILIAL+JC5->JC5_NUMRA+JC5->JC5_TIPBOL+JC5->JC5_VERBOL == xFilial("JC5")+M->JA2_NUMRA+aInd[nX-1][5]+aInd[nX-1][6]
                       	If JC5->JC5_DTVAL2 > dDatabase
                       		exit
                       	Endif
						JC5->(dbSkip())
					End							

					If nPer > nMax
						If nMax > 0
							nPer := nMax
						Else
							nPer := 0
						Endif
					Endif
					RecLock("JC5",.F.)
					JC5->JC5_PERBOL := nPer
					JC5->JC5_VLRBOL := nValor
  					If (Empty(JC5->JC5_CURSO),JC5->JC5_CURSO  := Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_NUMRA,"JBE_CODCUR"), Nil)
					If (Empty(JC5->JC5_DTVAL1), JC5->JC5_DTVAL1 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA1"), Nil)
					If (Empty(JC5->JC5_DTVAL2), JC5->JC5_DTVAL2 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA2"), Nil)
					MsUnlock()
					nValor := 0
					nPer   := 0
				Endif

			Endif
		Endif
	Endif

	dbSelectArea("JC5")
	dbSetOrder(3)   // JC5_FILIAL+JC5_NUMRA+JC5_BOLSA
	If !lInclui
	
		dbSeek(xFilial("JC5")+M->JA2_NUMRA)
	
		While !Eof() .And. xFilial("JC5")+M->JA2_NUMRA == JC5->JC5_FILIAL+JC5->JC5_NUMRA
	
			aAdd( aColsF2, Array(Len(aHeaderF2)+1) )
	
			For nX := 1 To Len(aColsF2[1])-1
				If aDadosJC5[nX,2] # "V"
					aColsF2[Len(aColsF2)][nX] := FieldGet( FieldPos(aDadosJC5[nX][1]) )
				Else
					aColsF2[Len(aColsF2)][nX] := CriaVar(aDadosJC5[nX,1])
				Endif   
	
			Next nX
	
			aColsF2[Len(aColsF2)][Len(aHeaderF2)+1] := .F.
			dbSkip()
	
		Enddo
	Endif
	
	If lInclui .or. Empty(aColsF2)     
	
		aColsF2 := Array(1,Len(aHeaderF2)+1)	
		For nX:=1 to Len(aHeaderF2)
			If AllTrim(aHeaderF2[nX][2]) == "JC5_ITEM" 
				aColsF2[1][nX] := "01"
			Else
				aColsF2[1][nX] := CriaVar(aHeaderF2[nX][2])
			EndIf
		Next nX
		aColsF2[1][Len(aHeaderF2)+1] := .F.
	Endif
	
	If Type("aMemoObs") == "A"   
	
		For nInd := 1 To Len(aMemoObs)
			cMemo := aMemoObs[nInd][2]
	
			If ExistIni(cMemo)
				&cMemo := InitPad(SX3->X3_RELACAO)
			Else
				&cMemo := ""
			EndIf
		Next

	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Documentos"           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSeek("JC6")
	While !Eof() .And. (X3_ARQUIVO == "JC6")
		If !"JC6_NUMRA"$X3_CAMPO .and. X3Uso(X3_USADO) .and. cNivel >= X3_NIVEL
			aAdd( aHeaderF3, { 	Alltrim(X3Titulo()),;
								AllTrim(X3_CAMPO),;
								X3_PICTURE,;
								X3_TAMANHO,;
								X3_DECIMAL,;
								X3_VALID,;
								X3_USADO,;
								X3_TIPO,;
								X3_ARQUIVO,;
								X3_CONTEXT } )
	
			aAdd( aDadosJC6, { AllTrim(X3_CAMPO), X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo
	
	dbSelectArea("JC6")
	dbSetOrder(1)   // JC6_FILIAL+JC6_NUMRA+JC6_CODCUR+JC6_DOC
	If !lInclui
	
		dbSeek(xFilial("JC6")+M->JA2_NUMRA)
	
		While !Eof() .And. xFilial("JC6")+M->JA2_NUMRA == JC6->JC6_FILIAL+JC6->JC6_NUMRA
	
			aAdd( aColsF3, Array(Len(aHeaderF3)+1) )
	
			For nX := 1 To Len(aColsF3[1])-1
	
				If aDadosJC6[nX,2] # "V"
					aColsF3[Len(aColsF3)][nX] := FieldGet( FieldPos(aDadosJC6[nX][1]) )
				Else
					aColsF3[Len(aColsF3)][nX] := CriaVar(aDadosJC6[nX,1])
				Endif   
	
			Next nX
	
			aColsF3[Len(aColsF3)][Len(aHeaderF3)+1] := .F.
	
			dbSkip()
	
		Enddo
	Endif
	
	If lInclui .or. Empty(aColsF3)
	
		aColsF3 := Array(1,Len(aHeaderF3)+1)	
		For nX:=1 to Len(aHeaderF3)
			If AllTrim(aHeaderF3[nX][2]) == "JC6_ITEM" 
				aColsF3[1][nX] := "01"
			Else
				aColsF3[1][nX] := CriaVar(aHeaderF3[nX][2])
			EndIf
		Next nX
		aColsF3[1][Len(aHeaderF3)+1] := .F.
		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Cursos"               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSeek("JBE")
	While !Eof() .And. (X3_ARQUIVO == "JBE")
		If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
	
			aAdd( aHeaderF4, { Alltrim(X3Titulo()),;
			AllTrim(X3_CAMPO),;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO,;
			X3_CONTEXT } )

			If ( SX3->X3_PROPRI == "U" .or. Alltrim(SX3->X3_CAMPO)$"JBE_KITMAT|JBE_DTENC|JBE_DCOLAC|JBE_DATADI" + cENADE) .and. SX3->X3_VISUAL <> "V"
				aAdd( aCposEdit, SX3->X3_CAMPO ) // armazena campos de usurio para que possam ser alterados
			endif 
		Endif
		dbSkip()
	Enddo
	
	dbSelectArea("JBE")
	dbSetOrder(1)   // JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_TURMA  
	
	If !lInclui
	  	dbSeek(xFilial("JBE")+M->JA2_NUMRA)
	
		While JBE->JBE_FILIAL+JBE->JBE_NUMRA == xFilial("JBE")+M->JA2_NUMRA
	
			aAdd( aColsF4, Array(Len(aHeaderF4)+1) )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona JAR para pegar Periodo e Ano Letivo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JAR")
			dbSetOrder(1)   // Curso+Periodo
		
		  	dbSeek(xFilial("JAR")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI)
			
			dbSelectArea("JBE")
	
			
			For nX := 1 To Len(aHeaderF4)
				If AllTrim(aHeaderF4[nX][2]) == "JBE_CODCUR" 
					nPosCur2 := nX
				ElseIf  AllTrim(aHeaderF4[nX][2]) == "JBE_ANOLET" 
					nPosAno2 := nX
				ElseIf  AllTrim(aHeaderF4[nX][2]) == "JBE_PERIOD" 
					nPosPer2 := nX
				endif
					
				If  AllTrim(aHeaderF4[nX][2]) == "JAR_PERIOD" 
					aColsF4[Len(aColsF4)][nX] := JAR->JAR_PERIOD				 
				ElseIf AllTrim(aHeaderF4[nX][2]) == "JAR_ANOLET" 
					aColsF4[Len(aColsF4)][nX] := JAR->JAR_ANOLET				 
				ElseIf AllTrim(aHeaderF4[nX][2]) == "JBE_DTIPO"
					aColsF4[Len(aColsF4)][nX] := Tabela( "FW", JBE->JBE_TIPO, .F. )
				Else
					If aHeaderF4[nX][10] # "V"
						aColsF4[Len(aColsF4)][nX] := FieldGet( FieldPos(aHeaderF4[nX][2]) )
					Else                     
						aColsF4[Len(aColsF4)][nX] := CriaVar(aHeaderF4[nX][2])
					Endif   
				EndIf
			Next nX
	
			aColsF4[Len(aColsF4)][Len(aHeaderF4)+1] := .F.

			Asort(aColsF4,,, { |x,y| x[nPosCur2] + x[nPosAno2] + x[nPosPer2] < y[nPosCur2] + y[nPosAno2] + y[nPosPer2] })
			dbSkip()

		Enddo  
		
	Endif
	
	If lInclui .or. Empty(aColsF4)
		aColsF4 := Array(1,Len(aHeaderF4)+1)	
	
		For nX:=1 to Len(aHeaderF4)
			If AllTrim(aHeaderF4[nX][2]) == "JBE_ITEM" 
	  			aColsF4[1][nX] := "01"
			Else
		  		aColsF4[1][nX] := CriaVar(aHeaderF4[nX][2])
		  	EndIf
		Next nX
	
		aColsF4[1][Len(aHeaderF4)+1] := .F.
	Endif                             
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alimenta o aCols e aHeader do Folder de "Regime Domiciliar"    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SX3")
	dbSeek("JCM")
	While !Eof() .And. (X3_ARQUIVO == "JCM")
		If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
	
			aAdd( aHeaderF5, { Alltrim(X3Titulo()),;
			AllTrim(X3_CAMPO),;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO,;
			X3_CONTEXT } )
	
			aAdd( aDadosJCM, { AllTrim(X3_CAMPO), X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo
	
	dbSelectArea("JCM")
	dbSetOrder(1)   // JCM_FILIAL+JCM_NUMRA+JCM_DATA1
	
	If !lInclui
	  	dbSeek(xFilial("JCM")+M->JA2_NUMRA)
	
		While JCM->JCM_FILIAL+JCM->JCM_NUMRA == xFilial("JCM")+M->JA2_NUMRA
	
			aAdd( aColsF5, Array(Len(aHeaderF5)+1) )
	
			For nX := 1 To Len(aHeaderF5)
	
				If aHeaderF5[nX][10] # "V"
					aColsF5[Len(aColsF5)][nX] := FieldGet( FieldPos(aHeaderF5[nX][2]) )
				Else
					aColsF5[Len(aColsF5)][nX] := CriaVar(aHeaderF5[nX][2])
				Endif   
		
			Next nX
	
			aColsF5[Len(aColsF5)][Len(aHeaderF5)+1] := .F.
	
			dbSkip()
			
		Enddo  
		
	Endif
	
	If lInclui .or. Empty(aColsF5)
		aColsF5 := Array(1,Len(aHeaderF5)+1)	
	
		For nX:=1 to Len(aHeaderF5)
	  		aColsF5[1][nX] := CriaVar(aHeaderF5[nX][2])
		Next nX
	
		aColsF5[1][Len(aHeaderF5)+1] := .F.
	Endif                             

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array para ListBox do Folder "Financeiro" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SE1")			// Contas a receber
	dbSetOrder(18)				// Ordem: RA + Vencimento + Prefixo
  	dbSeek(xFilial("SE1")+M->JA2_NUMRA)

	if ExistBlock('Ac240LFi')
 		aListTit := ExecBlock('Ac240LFi',.F.,.F.,{M->JA2_NUMRA})
	else
		While SE1->E1_FILIAL+SE1->E1_NUMRA == xFilial("SE1")+M->JA2_NUMRA
	
			Aadd(aListTit, {  Empty(SE1->E1_SALDO),;
									SE1->E1_NUM,;
									SE1->E1_PARCELA,;
									SE1->E1_PREFIXO,;
									SE1->E1_TIPO,;
									TransForm(SE1->E1_VALOR,PesqPict("SE1","E1_VALOR")),;
									SE1->E1_VENCTO,;
									TransForm(SE1->E1_SALDO,PesqPict("SE1","E1_SALDO")) })
	
			dbSkip()
			
		Enddo  
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao houver titulo, adiciona ao array um elemento em branco.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aListTit)
			Aadd(aListTit, { .T., "", "", "", "", "", "", "" })
		EndIf	
	endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera array para ListBox do Folder "Dependencias" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBE->( dbSetOrder(3) )
	JC7->( dbSetOrder(1) )   	// Ordem: RA+Curso+Periodo Letivo+Turma+Disciplina+Local+Dia da Semana+Horario 
	
    JBE->( dbSeek( xFilial("JBE")+"1"+ M->JA2_NUMRA ) )
    
    While JBE->(!EOF()) .AND. JBE->(JBE_FILIAL + JBE_ATIVO + JBE_NUMRA ) ==  xFilial("JBE")+"1"+ M->JA2_NUMRA
	
		JC7->( DBSeek(xFilial("JC7")+M->JA2_NUMRA + JBE->JBE_CODCUR ) )
		While JC7->JC7_FILIAL+JC7->JC7_NUMRA +JC7->JC7_CODCUR == xFilial("JC7")+M->JA2_NUMRA + JBE->JBE_CODCUR

			If cDiscip # JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA+JC7->JC7_DISCIP
	
				cDiscip := JC7->JC7_NUMRA+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA+JC7->JC7_DISCIP
	
				//verifica se disciplina pertence a componente e se esta aprovado
				lAprovComp := ACVerDPComp(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP )                                                                 	            
				
	        	If 	JC7->JC7_SITUAC $ "345A" .and.;	// 3=Reprovado por Nota; 4=Reprovado por Falta; 5=Reprovado por Nota e Falta
					!lAprovComp 					// reprovado no componente ou não existe componente
					
					lAprovEquiv := .f.
					lAprov := .f.
					JAH->(dbSetOrder(1))
					JAH->(dbSeek(xFilial("JAH")+JC7->JC7_CODCUR))    
					
					
					//verifica se disciplina esta aprovada em algum outro periodo
					cQuery1 := " SELECT count(*) CONT FROM " + RetSqlName("JC7") + " JC7 "
					cQuery1 += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
					cQuery1 += " AND JC7.JC7_DISCIP =  '" + JC7->JC7_DISCIP + "' "
					cQuery1 += " AND JC7.JC7_CODCUR = '" + JC7->JC7_CODCUR + "'  " 
					cQuery1 += " AND JC7.JC7_NUMRA = '" + JC7->JC7_NUMRA + "'  "
					cQuery1 += " AND JC7.JC7_HABILI = '" + JC7->JC7_HABILI + "'  " 
					cQuery1 += " AND JC7.JC7_TURMA = '" + JC7->JC7_TURMA + "'  " 
					cQuery1 += " AND JC7.JC7_SITUAC IN ( '2', '1', '8' )  " 
					cQuery1 += " AND JC7.D_E_L_E_T_ = ' ' "  
																			
					cQuery1 := ChangeQuery( cQuery1 )
					If Select("QJC7") > 0
						QJC7->( dbCloseArea() )	
					Endif
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery1), "QJC7", .F., .F. )
						
					If QJC7->CONT > 0      
						lAprov := .T.
						QJC7->( dbCloseArea() )
						JC7->( dbSkip() )
						Loop 
					Endif 
					QJC7->( dbCloseArea() )

					If !lAprov
						//verifica se aluno esta realizando DEP em disciplina equivalente
				   		cQuery := " SELECT JC8.JC8_DISC2 DISCIP FROM " + RetSqlName("JC8") + " JC8 "
						cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
						cQuery += " AND JC8.JC8_DISC1 =  '" + JC7->JC7_DISCIP + "' "
						cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
						cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
						cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
						cQuery += " AND JC8.JC8_TIPO in ('1', '2','3' ) "
						cQuery += " AND JC8.D_E_L_E_T_ = ' ' " 
						cQuery += " UNION "
				   		cQuery += " SELECT JC8.JC8_DISC1 DISCIP FROM " + RetSqlName("JC8") + " JC8 "
						cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
						cQuery += " AND JC8.JC8_DISC2 =  '" + JC7->JC7_DISCIP + "' "
						cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
						cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
						cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
						cQuery += " AND JC8.JC8_TIPO in ('1') "
						cQuery += " AND JC8.D_E_L_E_T_ = ' ' " 
						
						cQuery := ChangeQuery( cQuery )
						If Select("EQVJC8") > 0
							EQVJC8->( dbCloseArea() )	
						Endif
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "EQVJC8", .F., .F. )
						
						If EQVJC8->(!EOF())
							cQuery1 := " SELECT count(*) CONT FROM " + RetSqlName("JC7") + " JC7 "
							cQuery1 += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
							cQuery1 += " AND JC7.JC7_DISCIP =  '" + EQVJC8->DISCIP + "' "
							cQuery1 += " AND JC7.JC7_CODCUR = '" + JC7->JC7_CODCUR + "'  " 
							cQuery1 += " AND JC7.JC7_NUMRA = '" + JC7->JC7_NUMRA + "'  "
							cQuery1 += " AND JC7.JC7_HABILI = '" + JC7->JC7_HABILI + "'  " 
							cQuery1 += " AND JC7.JC7_TURMA = '" + JC7->JC7_TURMA + "'  " 
							cQuery1 += " AND JC7.JC7_SITUAC IN ( '2', '1', '8' )  " 
							cQuery1 += " AND JC7.D_E_L_E_T_ = ' ' "  
																				
							cQuery1 := ChangeQuery( cQuery1 )
							If Select("QJC7") > 0
								QJC7->( dbCloseArea() )	
							Endif
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery1), "QJC7", .F., .F. )
							
							If QJC7->CONT > 0      
								lAprovEquiv := .T.
								EQVJC8->( dbCloseArea() )
								JC7->( dbSkip() )
						   		Loop 
							Endif
							
							QJC7->( dbCloseArea() ) 
						Endif
						EQVJC8->( dbCloseArea() )
					EndIf	
                    
					if !lAprovEquiv .and. !lAprov
						JAY->(dbSetOrder(3))  
						If !JAY->(dbSeek(xFilial("JAY")+ JC7->JC7_DISCIP + JAH->JAH_CURSO + JAH->JAH_VERSAO )) 
						
							JC7->( dbSkip() )
							Loop 
						Else
							If JC7->JC7_PERLET <> JAY->JAY_PERLET
								JC7->( dbSkip() )
								Loop 
							EndIf						
						EndIf						
                    EndIf
					
					JAE->( dbSetOrder(1) )	 	// Ordem: Codigo
					
					JAE->( dbSeek(xFilial("JAE")+JC7->JC7_DISCIP) )
					
					Aadd(aListDep, {	JC7->JC7_CODCUR,;
										Posicione("JAH",1,xFilial("JAH")+JC7->JC7_CODCUR,"JAH_DESC"),;
										JC7->JC7_PERLET,;
										JC7->JC7_HABILI,;
										Posicione("JDK",1,xFilial("JDK") + JC7->JC7_HABILI,"JDK_DESC"),;
										JC7->JC7_TURMA,;
										JC7->JC7_DISCIP,;
										AllTrim(JAE->JAE_DESC),;  
										Posicione("JAY",1,xFilial("JAY") + Posicione("JAH",1,xFilial("JAH") + JC7->JC7_CODCUR,"JAH_CURSO") + Posicione("JAH",1,xFilial("JAH") + JC7->JC7_CODCUR,"JAH_VERSAO") + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_DISCIP,"JAY_CARGA")})
				
					//inclui as disciplinas que o aluno foi aprovado porem reprovado pelo componente
					aDiscRp := ACVerRPComp( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP )
					nCont := 1
					While nCont <= Len(aDiscRp)
						nElem := Ascan( aListDep, aDiscRp[nCont][1] )
						If Empty( nElem )                                 
						
							JAE->( dbSeek(xFilial("JAE")+aDiscRp[nCont][1]) )

							Aadd(aListDep, {	aDiscRp[nCont][4],;
										Posicione("JAH",1,xFilial("JAH")+aDiscRp[nCont][4],"JAH_DESC"),;
										aDiscRp[nCont][2],;
										aDiscRp[nCont][5],;
										Posicione("JDK",1,xFilial("JDK") + aDiscRp[nCont][5],"JDK_DESC"),;
										aDiscRp[nCont][3],;
										aDiscRp[nCont][1],;
										AllTrim(JAE->JAE_DESC),;
										Posicione("JAY",1,xFilial("JAY") + Posicione("JAH",1,xFilial("JAH") + aDiscRp[nCont][4],"JAH_CURSO") + Posicione("JAH",1,xFilial("JAH") + aDiscRp[nCont][4],"JAH_VERSAO") + aDiscRp[nCont][2] + aDiscRp[nCont][5] + aDiscRp[nCont][1],"JAY_CARGA")})

						EndIf       
						nCont++
					EndDo

			
			
				EndIf                       
				
			EndIf
			
			JC7->( dbSkip() )
		Enddo 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui no aListDep todas as disciplinas obrigatorias para o curso³
		//³as quais o aluno nao tenha cursado e nao esteja matriculado      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek( xFilial("JAH")+JBE->JBE_CODCUR ) )

		JAY->( dbSetOrder(1) )
		JAY->( dbSeek( xFilial("JAY")+JAH->( JAH_CURSO+JAH_VERSAO ) ) )

		while JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO ) == xFilial("JAY")+JAH->( JAH_CURSO+JAH_VERSAO ) .and. (JAY->JAY_PERLET < JBE->JBE_PERLET .or. JBE->JBE_TIPO =="2") .and. JAY->( !eof() )
			lEntra := .T.
			If JAY->JAY_TIPO == "1" .or. (JBE->JBE_TIPO =="2" .and. JAY->JAY_STATUS == "1" )   
				if lNaoCic .and. JAH->JAH_MANCIC == "1"
					
					cQuery := "select count(*) QUANT "
					cQuery += "  from "+RetSQLName("JBE")+" JBE "
					cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
		   			cQuery += "   and JBE_NUMRA  = '"+JBE->JBE_NUMRA+"' "
		   			cQuery += "   and JBE_CODCUR = '"+JAH->JAH_CODIGO+"' "
					cQuery += "   and JBE_PERLET = '"+JAY->JAY_PERLET+"' "
					cQuery += "   and D_E_L_E_T_ <> '*' "
					
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
					TCSetField( "QRY", "QUANT", "N", 10, 0 )
	
					lEntra := QRY->QUANT > 0
        		    
        		    QRY-> ( dbCloseArea() )	 
		 			
 				endif
        
				if lEntra

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se o aluno cursou, esta matriculado ou foi dispensado desta disciplina.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lCumpriu := .F.
					cQuery := "select count(*) QUANT "
					cQuery += "  from "+RetSQLName("JC7")+" JC7 "
					cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
		   			cQuery += "   and JC7_NUMRA  = '"+M->JA2_NUMRA+"' "
		   			cQuery += "   and JC7_DISCIP = '"+JAY->JAY_CODDIS+"' "
					cQuery += "   and JC7_HABILI = '"+Posicione( "JC7", 1, xFilial("JC7") + M->JA2_NUMRA + JAH->JAH_CODIGO + JAY->JAY_PERLET, "JC7_HABILI" )+"' "
					cQuery += "   and JC7_SITUAC in ('1','2','6','8') "
					cQuery += "   and D_E_L_E_T_ <> '*' "
	
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
					TCSetField( "QRY", "QUANT", "N", 10, 0 )
	
					lCumpriu := QRY->QUANT > 0
	
					QRY-> ( dbCloseArea() )
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Caso nao encontre aprovacao, matricula nem dispensa na JC7, ³
					//³procura aproveitamento de estudos na JCO.                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lCumpriu
						cQuery := "select count(*) QUANT "
						cQuery += "  from "+RetSQLName("JCO")+" JCO "
			   			cQuery += " where JCO_FILIAL = '"+xFilial("JCO")+"' "
			   			cQuery += "   and JCO_NUMRA  = '"+M->JA2_NUMRA+"' "
			   			cQuery += "   and JCO_DISCIP = '"+JAY->JAY_CODDIS+"' "
						cQuery += "   and D_E_L_E_T_ <> '*' "
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
						TCSetField( "QRY", "QUANT", "N", 10, 0 )
	
						lCumpriu := QRY->QUANT > 0
						QRY-> ( dbCloseArea() )
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Em ultimo caso, procura aprovacao ou dispensa em uma disciplina equivalente.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lCumpriu
						lCumpriu := ACEquiv( M->JA2_NUMRA, JAY->JAY_CODDIS, .T., .T., .T. )
					EndIf
	                lTemJC7 := .F. 
   					lTemJC7 := JC7->( DBSeek(xFilial("JC7")+M->JA2_NUMRA + JBE->JBE_CODCUR + JAY->JAY_PERLET + JAY->JAY_HABILI  + JBE->JBE_TURMA + JAY->JAY_CODDIS) )
					//verifica se disciplina pertence a componente e se esta aprovado
					lAprovComp := ACVerDPComp(M->JA2_NUMRA, JAH->JAH_CODIGO, JAY->JAY_PERLET, JAY->JAY_HABILI,  JAY->JAY_CODDIS )                                                                 
	
					If !lCumpriu .and. !lAprovComp  .And. lTemJC7
						nElem := Ascan( aListDep, {|x| alltrim(x[7]) == alltrim(JAY->JAY_CODDIS) } )
						If nElem == 0
							JAE->( dbSeek(xFilial("JAE")+JAY->JAY_CODDIS) )
					
							Aadd(aListDep, {	JAH->JAH_CODIGO,;
										JAH->JAH_DESC,;
										JAY->JAY_PERLET,;
										JAY->JAY_HABILI,;
										Posicione("JDK",1,xFilial("JDK") + JAY->JAY_HABILI,"JDK_DESC"),;
										JBE->JBE_TURMA,;
										JAY->JAY_CODDIS,;
										AllTrim(JAE->JAE_DESC),;
										JAY->JAY_CARGA })

						
		   				EndIf
		   			EndIf
	  			EndIf
			EndIf	 
			JAY->(DBSkip())
		EndDo
		
		JBE->(DBSkip())
	Enddo  
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se nao houver titulo, adiciona ao array um elemento em branco.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(aListDep)
		Aadd(aListDep, {"", "", "", "", "", "", "", "", "" })
	EndIf

	If Type("aMemoReg") == "A"   
	
		For nInd := 1 To Len(aMemoReg)
			cMemo := aMemoReg[nInd][2]
	
			If ExistIni(cMemo)
				&cMemo := InitPad(SX3->X3_RELACAO)
			Else
				&cMemo := ""
			EndIf
		Next
	
	EndIf                                                                


	If lExistJES

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o aCols e aHeader do Folder de "Monitoria"            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSeek("JES")
		While !Eof() .And. (X3_ARQUIVO == "JES") 
			If (Alltrim(X3_CAMPO) $ "JES_CODDIS|JES_DDISCI|JES_CODCUR|JES_DCURSO|JES_PERLET|JES_CODHAB|JES_DHABIL|JES_SITMON|JES_DTSIT|JES_DTINI|JES_DTFIM|JES_TIPCON|JES_NUMINS|JES_DTMAIL|JES_BOLSA|JES_CODBOL|JES_TIPBOL|JES_VLRBOL|JES_PERBOL|JES_VLRAUX|JES_CARSEM|JES_CARGA") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
				aAdd( aHeaderF8, { Alltrim(X3Titulo()),;
				AllTrim(X3_CAMPO),;
				X3_PICTURE,;
				X3_TAMANHO,;
				X3_DECIMAL,;
				X3_VALID,;
				X3_USADO,;
				X3_TIPO,;
				X3_ARQUIVO,;
				X3_CONTEXT } )
		
				aAdd( aDadosJES, { AllTrim(X3_CAMPO), X3_CONTEXT } )
			Endif
			dbSkip()
		Enddo
		
		dbSelectArea("JES")
		dbSetOrder(1)   // JES_FILIAL + JES_NUMRA + JES_CODCUR + JES_PERLET + JES_CODHAB + JES_CODDIS + DTOS(JES_DTINI) + DTOS(JES_DTFIM)
		If !lInclui
		
			dbSeek(xFilial("JES")+M->JA2_NUMRA)
		
			While !Eof() .And. xFilial("JES")+M->JA2_NUMRA == JES->JES_FILIAL+JES->JES_NUMRA
				aAdd( aColsF8, Array(Len(aHeaderF8)+1) )
				For nX := 1 To Len(aColsF8[1])-1
					If aDadosJES[nX,2] # "V"
						aColsF8[Len(aColsF8)][nX] := FieldGet( FieldPos(aDadosJES[nX][1]) )
					Else
						aColsF8[Len(aColsF8)][nX] := CriaVar(aDadosJES[nX,1])
					Endif   
				Next nX
				aColsF8[Len(aColsF8)][Len(aHeaderF8)+1] := .F.
				dbSkip()
			Enddo
		Endif
		
		If lInclui .or. Empty(aColsF8)     
		
			aColsF8 := Array(1,Len(aHeaderF8)+1)	
			For nX:=1 to Len(aHeaderF8)
				aColsF8[1][nX] := CriaVar(aHeaderF8[nX][2])
			Next nX
			aColsF8[1][Len(aHeaderF8)+1] := .F.
		Endif
	Endif
	If lExistJDU
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o aCols e aHeader do Folder de "Diplomas/Certificados"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSeek("JDU")
		While !Eof() .And. (X3_ARQUIVO == "JDU") 
			If !(Alltrim(X3_CAMPO) $ "JDU_FILIAL|JDU_NUMRA|JDU_VERSAO|JDU_DTMAIL|JDU_STASIT") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
				aAdd( aHeaderF9, { Alltrim(X3Titulo()),;
				AllTrim(X3_CAMPO),;
				X3_PICTURE,;
				X3_TAMANHO,;
				X3_DECIMAL,;
				X3_VALID,;
				X3_USADO,;
				X3_TIPO,;
				X3_ARQUIVO,;
				X3_CONTEXT } )
		
				aAdd( aDadosJDU, { AllTrim(X3_CAMPO), X3_CONTEXT } )
			Endif
			dbSkip()
		Enddo
		
		dbSelectArea("JDU")
		dbSetOrder(3)   // JDU_NUMRA+JDU_ITEM
		If !lInclui//lVisual
		
			dbSeek(xFilial("JDU")+M->JA2_NUMRA)
		
			While !Eof() .And. xFilial("JDU")+M->JA2_NUMRA == JDU->JDU_FILIAL+JDU->JDU_NUMRA
		
				aAdd( aColsF9, Array(Len(aHeaderF9)+1) )
		
				For nX := 1 To Len(aColsF9[1])-1
					If aDadosJDU[nX,2] # "V"
						aColsF9[Len(aColsF9)][nX] := FieldGet( FieldPos(aDadosJDU[nX][1]) )
					Else
						aColsF9[Len(aColsF9)][nX] := CriaVar(aDadosJDU[nX,1])
					Endif   
		
				Next nX
		
				aColsF9[Len(aColsF9)][Len(aHeaderF9)+1] := .F.
				dbSkip()
		
			Enddo
		Endif
	
		If Empty(aColsF9)     
			aColsF9 := Array(1,Len(aHeaderF9)+1)	
			For nX:=1 to Len(aHeaderF9)
				aColsF9[1][nX] := CriaVar(aHeaderF9[nX][2])
			Next nX
			aColsF9[1][Len(aHeaderF9)+1] := .F.
		Endif
	
		If Type("aMemoObs") == "A"   
		
			For nInd := 1 To Len(aMemoObs)
				cMemo := aMemoObs[nInd][2]
		
				If ExistIni(cMemo)
					&cMemo := InitPad(SX3->X3_RELACAO)
				Else
					&cMemo := ""
				EndIf
			Next
		
		EndIf
	Endif
	
	If lExistJH5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Desenvolvido por carlos queiroz em 08/08/05 em virtude de customizacoes para ³
		//³o cliente Universo(Salgado de Oliveira).                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o aCols e aHeader do Folder de "Trabalhos de Conclusao"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		dbSeek("JH5")
		While !Eof() .And. (X3_ARQUIVO == "JH5")
			If !(Alltrim(X3_CAMPO) $ "JH5_NUMRA") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
				aAdd( aHeaderF10, { Alltrim(X3Titulo()),;
				AllTrim(X3_CAMPO),;
				X3_PICTURE,;
				X3_TAMANHO,;
				X3_DECIMAL,;
				X3_VALID,;
				X3_USADO,;
				X3_TIPO,;
				X3_ARQUIVO,;
				X3_CONTEXT } )
				 
				aAdd( aDadosJH5, { AllTrim(X3_CAMPO), X3_CONTEXT } )
			Endif	
			dbSkip()
		Enddo
		
		dbSelectArea("JH5")
		dbSetOrder(1)
		If !lInclui
			dbSeek(xFilial("JH5")+M->JA2_NUMRA)
			While !Eof() .And. xFilial("JH5")+M->JA2_NUMRA == JH5->JH5_FILIAL+JH5->JH5_NUMRA
				aAdd( aColsF10, Array(Len(aHeaderF10)+1))			
				For nX := 1 to Len(aColsF10[1])-1
	
						If AllTrim(aHeaderF10[nX][2]) == "JH5_DESCUR" 
							aColsF10[Len(aColsF10)][nX] := Posicione("JAH",1,xFilial("JAH")+JH5->JH5_CODCUR,"JAH_DESC")
				        elseif AllTrim(aHeaderF10[nX][2]) == "JH5_DESDIS" 
							aColsF10[Len(aColsF10)][nX] := Posicione("JAE",1,xFilial("JAE")+JH5->JH5_CODDIS,"JAE_DESC")			        
				        else                                            
				        	aColsF10[Len(aColsF10)][nX] := FieldGet( FieldPos(aDadosJH5[nX][1]) )
				        EndIf
				
				Next nX
				aColsF10[Len(aColsF10)][Len(aHeaderF10)+1] := .F.
				dbSkip()
			Enddo
		Endif
		
		If lInclui .or. Empty(aColsF10)
		
			aColsF10 := Array(1,Len(aHeaderF10)+1)
		
			For nX:=1 to Len(aHeaderF10)
				If AllTrim(aHeaderF10[nX][2]) == "JH5_ITEM" 
					aColsF10[1][nX] := "01"
				Else
					aColsF10[1][nX] := CriaVar(aHeaderF10[nX][2])
				EndIf
			Next nX
		
			aColsF10[1][Len(aHeaderF10)+1] := .F.
		Endif
	Endif

	if JA2->( FieldPos("JA2_CODFAM") ) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o aCols e aHeader do Folder de "Familias X Membros"³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cKeyJHP := xFilial("JHP")+JA2->JA2_CODFAM
		
		dbSelectArea("JHP")		// Itens do Curso X Periodo Letivo
		dbSetOrder(1)   		// Ordem: Codigo do Curso + Periodo Letivo
		lLinJHPVazia := !DbSeek(cKeyJHP)
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Folder notas Fiscais                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If lNotasFis
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta o aCols e aHeader do Folder de "Notas Fiscais"         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SX3->(dbSeek("JJ6"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "JJ6"
			If !(Alltrim(SX3->X3_CAMPO) $ "JJ6_NUMRA|JJ6_FILIAL") .And. (X3Uso(SX3->X3_USADO)) .And. (cNivel >= SX3->X3_NIVEL)
				aAdd( aHeaderF11, { Alltrim(X3Titulo()),;
				AllTrim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
				 
				aAdd( aDadosJJ6, { AllTrim(SX3->X3_CAMPO), SX3->X3_CONTEXT } )
			Endif	
			SX3->(dbSkip())
		Enddo
		
		
		JJ6->(dbSetOrder(1)) //JJ6_FILIAL+JJ6_NUMRA+JJ6_CURSO+JJ6_PERLET+JJ6_CLIENT                                                                                                            
		If !lInclui
			JJ6->( dbSeek(xFilial("JJ6")+M->JA2_NUMRA ) )
			While JJ6->( !Eof() ) .And. JJ6->(JJ6_FILIAL+JJ6_NUMRA) == xFilial("JJ6")+M->JA2_NUMRA
				aAdd( aColsF11, Array(Len(aHeaderF11)+1))			
				For nX := 1 to Len(aColsF11[1])-1
		        	aColsF11[Len(aColsF11)][nX] := JJ6->(FieldGet( FieldPos(aDadosJJ6[nX][1]) ))
				Next nX
				aColsF11[Len(aColsF11)][Len(aHeaderF11)+1] := .F.
				JJ6->(dbSkip())
			Enddo
		Endif
		
		If lInclui .or. Empty(aColsF11)
		
			aColsF11 := Array(1,Len(aHeaderF11)+1)
		
			For nX:=1 to Len(aHeaderF11)
				aColsF11[1][nX] := CriaVar(aHeaderF11[nX][2])
			Next nX
		
			aColsF11[1][Len(aHeaderF11)+1] := .F.
		Endif
	Endif

	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta tela de entrada                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE STR0006 FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL
	
	oEnch := MsMGet():New("JA2", nReg, nOpc, , , , , aPosObj[1], , 3, , , , , , .T. )
	oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{},oDlg,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)	
	
	oFolder:bSetOption := ( {|nNewOption| Aca240Opti( nNewOption, aTitles ) })
	                                                                                                               
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do primeiro folder - "Responsaveis"       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := aClone(aHeaderF1)
	aCols := aClone(aColsF1)
	oGetF1 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(1)","AlwaysTrue" ,"+JC1_ITEM", .T., , , , , , , , , oFolder:aDialogs[1] )
	oGetF1:oBrowse:bChange:={||A240ChgLin(oGetF1)}

	if ExistBlock("AC240USU")
		lLibera	:= ExecBlock("AC240USU",.F.,.F.,{oGetF1,oGetF2,oGetF3,oGetF5})
		
		oGetF1:LACTIVE := Iif(Valtype(lLibera)== "L",.T.,Iif(Len(lLibera)>= 1, lLibera[1], .T.))
	
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do segundo folder - "Bolsas"                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := aClone(aHeaderF2)
	aCols := aClone(aColsF2)
	aColsAnt := aClone(aCols)
	oGetF2 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(2)", "ACA240TOk()","+JC5_ITEM", .T., , , , , , , , , oFolder:aDialogs[2] )
	oGetF2:oBrowse:lDisablePaint := .t.
	oGetF2:oBrowse:bChange:={||A240ChgLin(oGetF2),if(GetNewPar("MV_ACMNBOL","2") == "1",A240IsBlockPermBolsa(oGetF2),.T.)} 
	if GetNewPar("MV_ACMNBOL","2") == "1"
		oGetF2:OBROWSE:BGOTFOCUS:={ ||A240IsBlockPermBolsa(oGetF2)}
	endif   
		
	//Parametro: MV_ACMNBOL             Conteudo do parametro: (1=Sim; 2=Nao)
	//Esse parametro permite configurar se usuarios que possuem acesso somente ao GE podem ou nao alterar a bolsa do aluno
	//"1=Sim" => Usuarios do GE efetuam alteracao da bolsa do aluno somente dentro do periodo de matricula?
	//"2=Nao" => Usuarios poderao alterar a bolsa do aluno em qualquer momento.

	
	if ExistBlock("AC240USU")
		lLibera	:= ExecBlock("AC240USU",.F.,.F.,{oGetF1,oGetF2,oGetF3,oGetF5})
		
		oGetF2:LACTIVE := Iif(Valtype(lLibera)== "L",lLibera,Iif(Len(lLibera)>= 2, lLibera[2], .T.))
	
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do terceiro folder - "Documentos"            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := aClone(aHeaderF3)
	aCols := aClone(aColsF3)
	oGetF3 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(3)", "AlwaysTrue","+JC6_ITEM", .T., , , , , , , , , oFolder:aDialogs[3] )
	oGetF3:oBrowse:lDisablePaint := .t.
	oGetF3:oBrowse:bChange:={||A240ChgLin(oGetF3)}
	
	if ExistBlock("AC240USU")
		lLibera	:= ExecBlock("AC240USU",.F.,.F.,{oGetF1,oGetF2,oGetF3,oGetF5})
		
		oGetF3:LACTIVE := Iif(Valtype(lLibera)== "L",.T.,Iif(Len(lLibera)>= 3, lLibera[3], .T.))
	
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do quarto folder - "Cursos"                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := aClone(aHeaderF4)
	aCols   := aClone(aColsF4)  
	
	dbSelectArea("JBE")	
	
	oGetF4 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(4)", "AlwaysTrue", , .T., aCposEdit, , , Len(aColsF4), , , , , oFolder:aDialogs[4] )
	oGetF4:oBrowse:lDisablePaint := .t.
	oGetF4:oBrowse:bChange:={||A240ChgLin(oGetF4)}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do quinto folder - "Regime Domiciliar"       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeader := aClone(aHeaderF5)
	aCols := aClone(aColsF5)  
	dbSelectArea("JCM")
	oGetF5 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(5)", "AlwaysTrue", , .T., , , , , , , , "Aca240Del" , oFolder:aDialogs[5] )
	oGetF5:oBrowse:lDisablePaint := .t.
	oGetF5:oBrowse:bChange:={||A240ChgLin(oGetF5)}
	
	if ExistBlock("AC240USU")
		lLibera	:= ExecBlock("AC240USU",.F.,.F.,{oGetF1,oGetF2,oGetF3,oGetF5})
		
		oGetF5:LACTIVE := Iif(Valtype(lLibera)== "L",.T.,Iif(Len(lLibera)>= 5, lLibera[5], .T.))
	
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do sexto folder - "Financeiro" ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    if ExistBlock('Ac240HFi')
		//Ponto de entrada para customizar os campos exibidos
		@ 2,2 LISTBOX oListTit VAR cVarTit Fields HEADER SIZE aPosObj[2,4]-9, aPosObj[2,3]-aPosObj[2,1]-17 OF oFolder:aDialogs[6] PIXEL               
		oListTit:aHeaders := ExecBlock('Ac240HFi',.F.,.F.,{})
		oListTit:SetArray(aListTit)
		
		//Monta o bloco bLine
		cBLinFi := " oListTit:bLine := { || {"
		For nX := 1 to len(oListTit:aHeaders)
			cBLinFi += "aListTit[oListTit:nAt," + alltrim(str(nX)) + "]" + iif(nX < len(oListTit:aHeaders),",","")
		Next nX 
		cBLinFi += "}}"
        &(cBLinFi)
    else
    	@ 2,2 LISTBOX oListTit VAR cVarTit Fields HEADER "",STR0034,STR0035,STR0036,STR0037,STR0038,STR0039,STR0040 SIZE aPosObj[2,4]-9, aPosObj[2,3]-aPosObj[2,1]-17 OF oFolder:aDialogs[6] PIXEL	// "Numero"#"Parcela"#"Prefixo"#"Tipo"#"Valor"#"Vencimento"#"Saldo"            
		oListTit:SetArray(aListTit)
		oListTit:bLine := { || { Iif(aListTit[oListTit:nAt][1],oDisable,oEnable), aListTit[oListTit:nAt,2],aListTit[oListTit:nAt,3],aListTit[oListTit:nAt,4],aListTit[oListTit:nAt,5],aListTit[oListTit:nAt,6],aListTit[oListTit:nAt,7],aListTit[oListTit:nAt,8]}}
	endif
	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do setimo folder - "Dependencia"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	@ 2,2 LISTBOX oListDep VAR cVarDep Fields HEADER 	STR0041,STR0042,STR0043,STR0049,STR0050,STR0044,STR0041,STR0045,STR0046 SIZE aPosObj[2,4]-9, aPosObj[2,3]-aPosObj[2,1]-17 OF oFolder:aDialogs[7] PIXEL // "Código"#"Curso"#"Série"#"Habilitação"#"Descrição"#"Turma"#"Código"#"Disciplina"#"Carga/Hr"

	oListDep:SetArray(aListDep)
	oListDep:bLine := { || { aListDep[oListDep:nAt,1],aListDep[oListDep:nAt,2],aListDep[oListDep:nAt,3],aListDep[oListDep:nAt,4],aListDep[oListDep:nAt,5],aListDep[oListDep:nAt,6],aListDep[oListDep:nAt,7],aListDep[oListDep:nAt,8],aListDep[oListDep:nAt,9]}}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do oitavo folder - "Monitoria"               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJES
		aHeader := aClone(aHeaderF8)
		aCols := aClone(aColsF8)
		oGetF8 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(8)", "AlwaysTrue",,.T.,,,,,,,,, oFolder:aDialogs[8] )
		oGetF8:oBrowse:lDisablePaint := .t.
		oGetF8:oBrowse:bChange:={||A240ChgLin(oGetF8)}
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do nono folder - "Diplomas/Certificados"     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJDU
		aHeader := aClone(aHeaderF9)
		aCols := aClone(aColsF9)
		oGetF9 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, 2, "AlwaysTrue", "AlwaysTrue","+JDU_ITEM",.F.,,,,,,,,, oFolder:aDialogs[9] )
		oGetF9:oBrowse:lDisablePaint := .t.
		oGetF9:oBrowse:bChange:={||A240ChgLin(oGetF9)}
	Endif


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desenvolvido por carlos queiroz em 08/08/05 em virtude de customizacoes para ³
	//³o cliente Universo(Salgado de Oliveira).                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do decimo folder - "Trabalhos de Conclusao"  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJH5
		aHeader := aClone(aHeaderF10)
		aCols := aClone(aColsF10)
		oGetF10 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "ACA240LOk(10)", "AlwaysTrue","+JH5_ITEM", .T., , , , , , , , , oFolder:aDialogs[10] )
		oGetF10:oBrowse:lDisablePaint := .t.
		oGetF10:oBrowse:bChange:={||A240ChgLin(oGetF10)}
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do folder - "Notas fiscais"                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNotasFis
		aHeader := aClone(aHeaderF11)
		aCols := aClone(aColsF11)
		oGetF11 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, 2, "AlwaysTrue", "AlwaysTrue",,.F.,,,,,,,,, oFolder:aDialogs[ aScan(aTitles,{ |X| alltrim(x) == "Diferimento"} ) ] )
		oGetF11:oBrowse:lDisablePaint := .t.
		oGetF11:oBrowse:bChange:={||A240ChgLin(oGetF11)}
	Endif
	
	If ExistBlock("AC240Fol")
		//Ponto de entrada para inclusao de nova folder
		aUserFol := ExecBlock("AC240Fol", .F. , .F. ,{@oFolder,nOpc,@oDlg} )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Blocos de codigo para a EnchoiceBar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	aHeader := aClone(aHeaderF1)
	aCols := aClone(aColsF1)

	DbSelectArea("JA2")
	bOk := {||aEval(aDadosJA2, {|x| x[2] := M->&(x[1]), If(oFolder:nOption==1,aColsF1:=aClone(aCols),;
	If(oFolder:nOption==2,aColsF2:=aClone(aCols),If(oFolder:nOption==3,aColsF3:=aClone(aCols),;
	If(oFolder:nOption==4,aColsF4:=aClone(aCols),If(oFolder:nOption==5,aColsF5:=aClone(aCols),;
	If(lExistJES .and. oFolder:nOption==8,acolsF8:=aClone(aCols),If(lExistJDU .and. oFolder:nOption==9,aColsF9:=aClone(aCols),;
	If(lExistJH5 .and. oFolder:nOption==10,aColsF10:=aClone(aCols),If(existblock("AC240OKF"),aUserFol:=ExecBlock("AC240OKF",.F., .F., {ofolder,aUserFol}),nil) )))))))) } ),;
	If(Obrigatorio(aGets,aTela) .and. Aca240TOk() .and. Aca240Grav(aDadosJA2,aDadosJC1,aDadosJC5,aDadosJC6,aDadosJCM,aDadosJES,aDadosJH5,aColsF1,aColsF2,aColsF3,aColsF5,aColsF8,aColsF10,nOpc, aCposEdit),(nOpcA:=1,oDlg:End()),nOpcA:=0)}
	bOkExclui := { || If( Aca240Exc(), oDlg:End(),nOpcA:=0 ) }
	bCancel := {|| nOpcA:=0, oDlg:End() }
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, If(nOpc==5,bOkExclui,bOk), bCancel, , aButtons )

	if lInclui .and. ExistBlock("AcaConfRA")
		ExecBlock( "AcaConfRA", .F., .F., nOpcA == 1 )
	ElseIf lInclui .And. Empty(nOpcA)
		RollBackSX8()
	endif

EndIf
	
JA2->(MSUNLOCK())	

CursorArrow()
Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240Opti³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a mudanca dos folders para identificar qual aCols ³±±
±±³          ³ deve ser utilizado.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240Opti( ExpN1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±³          ³ ExpN1 := Determina o folder 1 - responsaveis / 2 - bolsas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Opti( nNewOption, aTitles )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Desabilita os controles ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oFolder:nOption == 1
    DbSelectarea("JC1")
	aColsF1 	:= aClone(aCols)
	aHeaderF1 	:= aClone(aHeader)
	nLinhaF1	:= n
	oGetF1:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == 2
    DbSelectarea("JC5")
	aColsF2 	:= aClone(aCols)
	aHeaderF2 	:= aClone(aHeader)
	nLinhaF2 	:= n
	oGetF2:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == 3
    DbSelectarea("JC6")
	aColsF3 	:= aClone(aCols)
	aHeaderF3 	:= aClone(aHeader)
	nLinhaF3 	:= n
	oGetF3:oBrowse:lDisablePaint := .T.
ElseIf oFolder:nOption == 4 
    DbSelectarea("JBE")
	aColsF4 	:= aClone(aCols)      
	aHeaderF4 	:= aClone(aHeader) 
	nLinhaF4 	:= n 
	oGetF4:oBrowse:lDisablePaint := .T. 
ElseIf oFolder:nOption == 5
    DbSelectarea("JCM")
	aColsF5 	:= aClone(aCols)      
	aHeaderF5 	:= aClone(aHeader) 
	nLinhaF5 	:= n 
	oGetF5:oBrowse:lDisablePaint := .T. 
ElseIf oFolder:nOption == 6
	oFolder:Refresh(.T.)
ElseIf oFolder:nOption == 7
	oFolder:Refresh(.T.)
ElseIf oFolder:nOption == 8
	If lExistJES
	    DbSelectarea("JES")
		aColsF8 	:= aClone(aCols)
		aHeaderF8 	:= aClone(aHeader)
		nLinhaF8 	:= n
		oGetF8:oBrowse:lDisablePaint := .T.
	elseif ExistBlock("AC240ChF")
		//ponto de entrada para tratamento de mudança de folder
		aUserFol := ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
	Endif
ElseIf oFolder:nOption == 9
	If lExistJDU
	    DbSelectarea("JDU")
		aColsF9		:= aClone(aCols)
		aHeaderF9	:= aClone(aHeader)
		nLinhaF9 	:= n
		oGetF9:oBrowse:lDisablePaint := .T.
	elseif ExistBlock("AC240ChF")
		aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
	Endif
ElseIf oFolder:nOption == 10  // folder trabalho de conclusao por carlos queiroz - 08/08/05 (cliente Universo)
	If lExistJH5
		aColsF10 	:= aClone(aCols)
		aHeaderF10 	:= aClone(aHeader)
		nLinhaF10 	:= n
		oGetF10:oBrowse:lDisablePaint := .T.
	elseif ExistBlock("AC240ChF")
		aUserFol := ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
	Endif
elseif ExistBlock("AC240ChF")
aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
Endif

If nNewOption == 1
    DbSelectarea("JC1")
	aCols 		:= aClone(aColsF1)
	aHeader 	:= aClone(aHeaderF1)
	n 			:= nLinhaF1
	oGetF1:oBrowse:lDisablePaint := .F.
	oGetF1:ForceRefresh()
ElseIf nNewOption == 2          
    DbSelectarea("JC5")
	aCols 		:= aClone(aColsF2)
	aHeader		:= aClone(aHeaderF2)
	n 			:= nLinhaF2
	oGetF2:oBrowse:lDisablePaint := .F.
	oGetF2:ForceRefresh()
ElseIf nNewOption == 3
    DbSelectarea("JC6")
	aCols 		:= aClone(aColsF3)
	aHeader		:= aClone(aHeaderF3)
	n 			:= nLinhaF3
	oGetF3:oBrowse:lDisablePaint := .F.
	oGetF3:ForceRefresh()
ElseIf nNewOption == 4 
    DbSelectarea("JBE")
	aCols 		:= aClone(aColsF4)
	aHeader		:= aClone(aHeaderF4)
	n 			:= nLinhaF4
	oGetF4:oBrowse:lDisablePaint := .F.
	oGetF4:ForceRefresh()
ElseIf nNewOption == 5
    DbSelectarea("JCM")
	aCols 		:= aClone(aColsF5)
	aHeader		:= aClone(aHeaderF5)
	n 			:= nLinhaF5
	oGetF5:oBrowse:lDisablePaint := .F.
	oGetF5:ForceRefresh()
ElseIf nNewOption == aScan(aTitles,{ |X| alltrim(x) == STR0127} ) //"Diferimento"
	If lNotasFis
	    DbSelectarea("JBH") 
		aCols 		:= aClone(aColsF11)
		aHeader		:= aClone(aHeaderF11)
		n 			:= nLinhaF11
		oGetF11:oBrowse:lDisablePaint := .F.
		oGetF11:ForceRefresh()
	Endif
ElseIf nNewOption == 8
    If lExistJES
	    DbSelectarea("JES")
		aCols 		:= aClone(aColsF8)
		aHeader		:= aClone(aHeaderF8)
		n 			:= nLinhaF8
		oGetF8:oBrowse:lDisablePaint := .F.
		oGetF8:ForceRefresh()
	Else
		if ExistBlock("AC240ChF")
			aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
		Else	
			MsgAlert(STR0077,STR0078) //"Opcao nao disponivel." ### "Atencao"
		EndIf	
	Endif
ElseIf nNewOption == 9
	If lExistJDU
	    DbSelectarea("JDU")
		aCols 		:= aClone(aColsF9)
		aHeader		:= aClone(aHeaderF9)
		n 			:= nLinhaF9
		oGetF9:oBrowse:lDisablePaint := .F.
		oGetF9:ForceRefresh()
	Else
		if ExistBlock("AC240ChF")
			aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
		Else	
			MsgAlert(STR0077,STR0078) //"Opcao nao disponivel." ### "Atencao"
		EndIf	
	Endif
ElseIf nNewOption == 10
	If lExistJH5
	    DbSelectarea("JH5")
		aCols 		:= aClone(aColsF10)
		aHeader		:= aClone(aHeaderF10)
		n 			:= nLinhaF10
		oGetF10:oBrowse:lDisablePaint := .F.
		oGetF10:ForceRefresh()
	Else
		if ExistBlock("AC240ChF")
			aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
		Else	
			MsgAlert(STR0077,STR0078) //"Opcao nao disponivel." ### "Atencao"
		EndIf	
	Endif
Elseif ExistBlock("AC240ChF")
	aUserFol := 	ExecBlock("AC240ChF", .F., .F., {aUserFol,nNewOption,@oFolder})	
Endif

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240Grav³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a gravacao dos dados do aluno.                         ³±±
±±³          ³ Grava tambem no SA1 - cadastro de clientes.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240Grav( ExpA1,ExpA2,ExpA3,ExpA4,ExpA5,ExpN1)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±³          ³ ExpA1 := array com os dados do aluno (JA2)                 ³±±
±±³          ³ ExpA2 := array com os dados do responsavel (JC1)           ³±±
±±³          ³ ExpA3 := array com os dados da bolsa (JC5)                 ³±±
±±³          ³ ExpA4 := array com os dados do aCols - Folder 1 - respons. ³±±
±±³          ³ ExpA5 := array com os dados do aCols - Folder 2 - bolsa    ³±±
±±³          ³ ExpN1 := numero da opcao selecionada                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Grav(aDadosJA2,aDadosJC1,aDadosJC5,aDadosJC6,aDadosJCM,aDadosJES,aDadosJH5,aColsF1,aColsF2,aColsF3,aColsF5,aColsF8,aColsF10,nOpc, aCposEdit)
Local lAtudados  := .T.
Local cCodCli
Local cLojaCli
Local cKitMat    := ""															// Conteudo do campo Kit de Matricula (JBE_KITMAT)
Local dDtENC     := ""															// Conteudo do campo Data ENC (JBE_DTENC)
Local dDColac    := ""															// Conteudo do campo Data Colação (JBE_DCOLAC)
Local dDataDI    := ""															// Conteudo do campo Data Diploma (JBE_DATADI)
Local cChave     := ""															// Chave para procura na tabela JBE (JBE_CODCUR+JBE_PERLET)
Local nPosTipo   := aScan( aHeaderF1, { |x| Alltrim(x[2]) == "JC1_TIPO" } )		
Local nPosItem   := Ascan( aHeaderF1, { |x| AllTrim(x[2]) == "JC1_ITEM" } )   	// Posicao do campo item no aCols
Local nPosItem2  := Ascan( aHeaderF2, { |x| AllTrim(x[2]) == "JC5_ITEM" } )   	// Posicao do campo item no aCols
Local nPosObs    := Ascan( aHeaderF2, { |x| AllTrim(x[2]) == "JC5_OBSERV"})   	// Posicao do campo item no aCols
Local nPosReg    := Ascan( aHeaderF5, { |x| AllTrim(x[2]) == "JCM_OBSERV"})   	// Posicao do campo item no aCols
Local nPosItem5  := Ascan( aHeaderF5, { |x| AllTrim(x[2]) == "JCM_DATA1" } )   	// Posicao do campo item no aCols

Local nPosTipBol := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_TIPBOL" } )
Local nPosVerbol := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_VERBOL" } )
Local nPosDTVAL1 := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_DTVAL1" } )
Local nPosDTVAL2 := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_DTVAL2" } )
Local nPosPERBOL := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_PERBOL" } )
Local nPosCurBol := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_CURSO" } )

Local nPosDoc    := Ascan( aHeaderF3, { |x| AllTrim(x[2]) == "JC6_DOC" } )		// Posicao do campo Documento no aCols de Documentos
Local nPosKitMat := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_KITMAT" } )	// Posicao do campo Kit Matricula no aCols de Cursos
Local nPosDtENC  := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_DTENC" } )	// Posicao do campo Data ENC no aCols de Cursos
Local nPosDColac := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_DCOLAC" } )	// Posicao do campo Data Colação no aCols de Cursos
Local nPosDataDI := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_DATADI" } )	// Posicao do campo Data Diploma no aCols de Cursos
Local nPosCodCur := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_CODCUR" } )	// Posicao do campo Curso no aCols de Cursos
Local nPosPerLet := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_PERLET" } )	// Posicao do campo Periodo Letivo no aCols de Cursos
Local nPosHabili := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_HABILI" } )	// Posicao do campo Habilitacao no aCols de Cursos
Local nPosTurma	 := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_TURMA" } )	// Posicao do campo Turma no aCols de Curso
Local nPosAtivo	 := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_ATIVO" } )	// Posicao do campo Turma no aCols de Curso

Local nJESCodDis := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CODDIS" } )	// Posicao do campo Disciplina no aCols de Monitorias
Local nJESCodCur := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CODCUR" } )	// Posicao do campo Curso no aCols de Monitorias
Local nJESPerLet := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_PERLET" } )	// Posicao do campo Periodo Letivo no aCols de Monitorias
Local nJESCodHab := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CODHAB" } )	// Posicao do campo Habilitacao no aCols de Monitorias
Local nJESDtIni  := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_DTINI" } )	// Posicao do campo Data de Inicio no aCols de Monitorias
Local nJESDtFim  := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_DTFIM" } )	// Posicao do campo Data Final no aCols de Monitorias
Local nJESBolsa  := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_BOLSA" } )	// Posicao do campo Bolsa no aCols de Monitorias
Local nJESCodBol := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CODBOL" } )	// Posicao do campo Codigo da Bolsa no aCols de Monitorias
Local nJESVlrAux := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_VLRAUX" } )	// Posicao do campo Valor da Bolsa Auxilio no aCols de Monitorias
Local nJESCarSem := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CARSEM" } )	// Posicao do campo Carga Horaria Semanal no aCols de Monitorias
Local nJESCarga  := Ascan( aHeaderF8, { |x| AllTrim(x[2]) == "JES_CARGA" } )	// Posicao do campo Carga Horaria Total Cumprida no aCols de Monitorias
Local nPosItem10 := Ascan( aHeaderF10, { |x| AllTrim(x[2]) == "JH5_ITEM" } )   // Posicao do campo item no aCols. // carlos queiroz -  08/08/05

Local aCpoCli 	 := {}
Local nPosCpo    := 0
Local nInd       := 0
Local nCpo       := 0
Local nX         := 0
Local cItem      := "  "
Local i          := 0
Local nAprov     := 0
Local aArea
Local nACPAPRO   := GetNewPar("MV_ACPAPRO", 0)
Local nRecno	 := 0															// Variavel para controle de registros para integracao com o Acervo
Local nPosRa	 := 0
Local lUsaCliente 	 := GetNewPar("MV_ACUSACL", .F.)
Local lExistJES := TCCanOpen(RetSqlName("JES"))
Local lExistJH5 := TCCanOpen(RetSqlName("JH5"))
Local lExistJGZ := TCCanOpen(RetSqlName("JGZ")) 
Local nPosTPParc	:= JAH->( FieldPos("JAH_TPPARC") )
Local nValor		:= 0
Local nParBolsa		:= 0
Local nPercBol		:= 0      
Local nPosPercBl	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_PERBOL" } )
Local nPosVlrBol	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_VLRBOL" } )
Local cParBolsa		:= ""
Local lTiraVlBolsa  := .T.
Local lRetroat      := .F.
Local nVlrBolsa     := 0

If nOpc == 2  // Visualizacao 
	Return .T.
Endif

JA2->(dbSetOrder(1))
JA2->(MsSeek(xFilial("JA2")+M->JA2_NUMRA))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se hah algum campo obrigatorio na Enchoice ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("AC240Ok")
	If !U_AC240Ok( nOpc )
		Return .F.
	Endif
endif

Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JA2 - Cadastro de Alunos      ³
//³                                                ³
//³O posicionamento da tabela e o Loop de gravacao ³ 
//³sao feitos atraves da funcao WEB. Parametros    ³
//³1§ Par: O nro do RA do Aluno                    ³
//³2§ Par: O array de dados                        ³
//³3§ Par: Indicacao do ERP se houve uma inclusao  ³
//³4§ Par: .T. Se foi uma chamada da WEB           ³		
//³        .F. Se foi uma chamada do ERP           ³		
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada antes de gravacao da Inclusao dos dados do cadastro de alunos,     ³
//³podendo ser alterado o numero do RA a ser gravado.								   ³
//³Deve ser retornado o RA desejado (em formato caractere).							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 3) .And. ExistBlock("AC240RA") //Se for inclusao e existir o PE "AC240RA"
	M->JA2_NUMRA := ExecBlock("AC240RA", .F., .F.)
	nPosRa	:= aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_NUMRA" } )
	aDadosJa2[nPosRa][2] := M->JA2_NUMRA //Atualiza o Array na posicao do RA que sera gravado na tabela JA2
Endif

 WEBGALU(M->JA2_NUMRA,aDadosJA2,lInclui, .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com os campos do cliente.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aCpoCli, {"A1_FILIAL" ,xFilial("SA1"), } )

If Inclui
	cLojaCli := "01"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ja existe o Codigo do Cliente.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1")
	SA1->( dbSetOrder(3) )	 	
	if lUsaCliente .and. M->JA2_TIPCPF == "1" .and. SA1->(dbSeek(xFilial() + M->JA2_CPF )) 
	    If SA1->A1_NUMRA == M->JA2_NUMRA
			cCodCli := SA1->A1_COD
		Else
			SA1->( dbSetOrder(1) )
			cCodCli  := GetSXENum("SA1","A1_COD")
			dbSeek(xFilial() + cCodCli + cLojaCli)		
			If Found()
				While .T.
					cCodCli := Soma1(cCodCli, Len(SA1->A1_COD))
					dbSeek(xFilial() + cCodCli + cLojaCli)
				
					If !Found()
						Exit
					EndIf
				EndDo
			EndIf
		EndIf
	else
		SA1->( dbSetOrder(1) )
		cCodCli  := GetSXENum("SA1","A1_COD")
		dbSeek(xFilial() + cCodCli + cLojaCli)		
		If Found()
			While .T.
				cCodCli := Soma1(cCodCli, Len(SA1->A1_COD))
				dbSeek(xFilial() + cCodCli + cLojaCli)
			
				If !Found()
					Exit
				EndIf
			EndDo
		EndIf
	endif
	
	Aadd(aCpoCli, { "A1_COD" , cCodCli, Nil } )
	Aadd(aCpoCli, { "A1_LOJA", "01"   , Nil } )
	
	ConfirmSX8()           
	
	If ExistBlock("ACAtAlu1")
		U_ACAtAlu1("JA2")
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o codigo do cliente no JA2 - cadastro de aluno.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JA2")
	RecLock("JA2", .F.)
	
	JA2->JA2_CLIENT := cCodCli
	JA2->JA2_LOJA   := "01"

	JA2->( msUnLock() )

	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JA2")
	EndIf

Else
	cCodCli  := JA2->JA2_CLIENT
	cLojaCli := JA2->JA2_LOJA
	
	Aadd( aCpoCli, {"A1_COD" , cCodCli , Nil } )
	Aadd( aCpoCli, {"A1_LOJA", cLojaCli, Nil } )
EndIf

Aadd( aCpoCli, {"A1_NOME"   , M->JA2_NOME           , Nil } )
Aadd( aCpoCli, {"A1_NREDUZ" , M->JA2_NOME           , Nil } )
If  lInclui
	Aadd( aCpoCli, {"A1_PESSOA" , "F"                   , Nil } )
Endif
Aadd( aCpoCli, {"A1_TIPO"   , "F"                   , Nil } )
Aadd( aCpoCli, {"A1_END"    , Alltrim(M->JA2_END)+if(!Empty(M->JA2_NUMEND),", "+M->JA2_NUMEND,""), Nil } )
Aadd( aCpoCli, {"A1_MUN"    , M->JA2_CIDADE         , Nil } )
Aadd( aCpoCli, {"A1_EST"    , M->JA2_EST            , Nil } )
Aadd( aCpoCli, {"A1_BAIRRO" , M->JA2_BAIRRO         , Nil } )
Aadd( aCpoCli, {"A1_CEP"    , M->JA2_CEP            , Nil } )
Aadd( aCpoCli, {"A1_TEL"    , M->JA2_FRESID         , Nil } )
Aadd( aCpoCli, {"A1_ENDCOB" , Alltrim(M->JA2_ENDCOB)+if( !Empty( M->JA2_NUMCOB ), ", "+M->JA2_NUMCOB, "" ), Nil } )
Aadd( aCpoCli, {"A1_CGC"    , M->JA2_CPF            , Nil } )
Aadd( aCpoCli, {"A1_EMAIL"  , M->JA2_EMAIL          , Nil } )
Aadd( aCpoCli, {"A1_RG"     , M->JA2_RG             , Nil } )
Aadd( aCpoCli, {"A1_DTNASC" , M->JA2_DTNASC         , Nil } )
Aadd( aCpoCli, {"A1_BAIRROC", M->JA2_BAICOB         , Nil } )
Aadd( aCpoCli, {"A1_CEPC"   , M->JA2_CEPCOB         , Nil } )
Aadd( aCpoCli, {"A1_MUNC"   , M->JA2_CIDCOB         , Nil } )
Aadd( aCpoCli, {"A1_ESTC"   , M->JA2_ESTCOB         , Nil } )
Aadd( aCpoCli, {"A1_NATUREZ", &(GetMv("MV_ACNATMT")), Nil } )
Aadd( aCpoCli, {"A1_NUMRA"  , M->JA2_NUMRA			, Nil } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do SA1 - Clientes com os dados do aluno.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SA1")
dbSetOrder(1)   // A1_FILIAL+A1_COD+A1_LOJA
RecLock("SA1", !dbSeek( xFilial("SA1") + cCodCli + cLojaCli ) )

For nInd := 1 To Len(aCpoCli)
	Replace &(aCpoCli[nInd,1]) With aCpoCli[nInd,2]
Next

SA1->(MsUnlock())

if JA2->( FieldPos("JA2_CODMEM") > 0 )
	if !Empty( JA2->JA2_CODMEM )
		JHP->( dbSetOrder(1) )
		if JHP->( dbSeek( xFilial("JHP")+JA2->JA2_CODFAM+JA2->JA2_CODMEM ) ) .and. Empty( JHP->JHP_CLIENT )
			RecLock( "JHP", .F. )
			JHP->JHP_CLIENT	:= JA2->JA2_CLIENT
			JHP->JHP_LOJA	:= JA2->JA2_LOJA
			JHP->( msUnlock() )
		endif
	endif
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JC1 - Responsaveis                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC1")
dbSetOrder(1)   // JC1_FILIAL+JC1_NUMRA+JC1_ITEM

aHeader := aClone(aHeaderF1)
aCols   := aClone(aColsF1)

For nInd:=1 To Len(aCols)

	lAtuDados := .F.
	If JC1->( dbSeek( xFilial("JC1")+M->JA2_NUMRA+aCols[nInd][nPosItem] ) )

		RecLock("JC1",.F.)
	    
		If (nOpc == 5) .or. GDDeleted(nInd)
			JC1->( dbDelete() )
			JC1->( msUnLock() )
		Else
			lAtuDados := .t.
		EndIf
	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosTipo])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JC1",.T.)

			JC1->JC1_FILIAL := xFilial("JC1")
			JC1->JC1_NUMRA  := M->JA2_NUMRA
			JC1->JC1_ITEM   := aCols[nInd][nPosItem]

			lAtuDados := .t.
			ConfirmSX8()			
	    EndIf

	EndIf

	If lAtuDados
		For nCpo:=1 To JC1->( FCount() )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := JC1->( GDFieldPos(Field(nCpo)) )
		
			If nPosCpo > 0 
				JC1->( FieldPut(nCpo,aCols[nInd][nPosCpo]) )
			EndIf

		Next nCpo
	
		JC1->(MsUnLock())
	
		if GDFieldPos("JC1_CLIENT") > 0 .and. Empty( GDFieldGet("JC1_CLIENT", nInd) )
			AC240CliRF()
		endif
	EndIf

Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JC5 - Aluno x Bolsas                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC5")
dbSetOrder(3)    // JC5_FILIAL+JC5_NUMRA+JC5_ITEM

aHeader := aClone(aHeaderF2)
aCols := aClone(aColsF2)

For nInd:=1 To Len(aCols)

	JC4->(DbSetOrder(1))//JC4_FILIAL+JC4_COD+JC4_VERSAO
	
	If JC4->( FieldPos("JC4_VERSAO") ) > 0
		JC4->(MsSeek(xFilial("JC4")+aCols[nInd][2]+aCols[nInd][3]))
	Else
    	JC4->(MsSeek(xFilial("JC4")+aCols[nInd][2]))
   	Endif
	
	lAtuDados := .F.
	dbSelectArea("JC5")
	If MsSeek(xFilial("JC5")+M->JA2_NUMRA+aCols[nInd][nPosItem2])

		RecLock("JC5",.F.)
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)  
		
			dbDelete()

			JC5->(MsUnLock())      
			
			If JA2->( FieldPos("JA2_INDICA") ) > 0
	            If Posicione("JC4",1,xFilial("JC4")+aCols[nInd][nPosTipBol]+aCols[nInd][nPosVerBol] ,"JC4_TPCONV") == "5"
					aArea := JA2->(GetArea())
	            	cChave := xFilial("JA2")+M->JA2_NUMRA+aCols[nInd][nPosTipBol]+aCols[nInd][nPosVerBol]
	            	JA2->(dbSetOrder(10))//JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL
	            	JA2->(MsSeek(cChave))
	            	While !JA2->(EOF()) .AND. cChave == JA2->(JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL)
	            		RecLock("JA2",.F.)
	            		JA2->JA2_INDICA := ""
	            		JA2->JA2_TIPIND := ""
	            		JA2->JA2_VERBOL := ""
	            		JA2->JA2_PERIND := 0
	            		JA2->(MsUnLock())
	            		
	            		JA2->(DbSkip())
	            	End
	            	RestArea(aArea)
	            Endif
			Endif             
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAtuDados := .t.
		
		EndIf

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosTipBol])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JC5",.T.)

			JC5->JC5_FILIAL := xFilial("JC5")
			JC5->JC5_NUMRA  := M->JA2_NUMRA
			JC5->JC5_ITEM   := aCols[nInd][nPosItem2]

			lAtuDados := .t.
			
	    EndIf

	EndIf

	If lAtuDados

		For nCpo:=1 To FCount()           
  			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))		
			If nPosCpo > 0 
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf
		Next nCpo 
	
		// soh grava memo se houver texto para gravar
		if !Empty( aCols[nInd][nPosObs] ) .or. !Empty(JC5->JC5_MEMO1)
			if !Empty( JC5->JC5_MEMO1 )
				// alteracao
	     		MSMM(JC5->JC5_MEMO1,,,aCols[nInd][nPosObs],1,,,"JC5","JC5_MEMO1")
			else
				// inclusao
	     		MSMM(,,,aCols[nInd][nPosObs],1,,,"JC5","JC5_MEMO1")
			endif
		endif

		JC5->(MsUnLock())                                                                                                          
		
		//*************************************************************************************************************************                                                 
		//Tratamento para Bolsa de Estudos do Tipo FIES
		//*************************************************************************************************************************
		IF JC4->JC4_TPCONV == "3" .and. lExistJGZ
			JBE->(dbSetOrder(3))	//JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			JBE->(MsSeek(xFilial("JBE")+"1"+M->JA2_NUMRA+GdFieldGet("JC5_CURSO")+"ZZ",.T.))
			JBE->(dbSkip(-1))
			If xFilial("JBE")+M->JA2_NUMRA+GdFieldGet("JC5_CURSO") == JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR)
				If VAL(JBE->JBE_PERLET) > 1
					nAprov := AcPercApro(M->JA2_NUMRA,JBE->JBE_CODCUR,StrZero(Val(JBE->JBE_PERLET)-1,2),JBE->JBE_HABILI)
		
					Reclock("JC5",.F.)
					If nAprov < nACPAPRO  .and. Posicione("JGW",1,xFilial("JGW")+GdFieldGet("JC5_NRLOTE", nInd), "JGW_STATUS") = "1"
						MsgAlert(STR0079 + Str(nAprov) + "% " + STR0080 + AllTrim(Str(nACPAPRO)) + "%" ) //"O percentual de aproveitamento do aluno " ### " esta abaixo do percentual minimo estipulado pelo MEC "
						JC5->JC5_STABOL := "2"
					Else
						JC5->JC5_STABOL := "1"
					Endif
					MsUnlock()
				Endif
			Endif
			If lExistJGZ .and. ( GetNewPar("MV_ACLOTE", 2) == 2 )

				cChave := xFilial("SE1")+M->JA2_NUMRA
				SE1->(dbSetOrder(18))//E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO
				SE1->(MsSeek(cChave))
	
				While !SE1->(EOF()) .AND. cChave == SE1->(E1_FILIAL+E1_NUMRA)
					If SE1->(E1_SALDO) == 0
						If aCols[nInd][nPosDTVAL1] <= SE1->E1_EMISSAO .AND. SE1->E1_EMISSAO <= aCols[nInd][nPosDTVAL2]
							JGZ->(dbSetOrder(1))//JGZ_FILIAL+JGZ_NUMRA+JGZ_CODCUR+JGZ_NUM+JGZ_PREFIX+JGZ_PARCEL+JGZ_TIPO
							If JGZ->(MsSeek(xFilial("JGZ")+M->JA2_NUMRA+GdFieldGet("JC5_CURSO")+ SE1->(E1_NUM+E1_PREFIXO+E1_PARCELA+E1_TIPO)))
								RecLock("JGZ",.F.)
							Else
								RecLock("JGZ",.T.)
								JGZ->JGZ_FILIAL := xFilial("JGZ")
								JGZ->JGZ_NUMRA  := M->JA2_NUMRA
								JGZ->JGZ_CODCUR := GdFieldGet("JC5_CURSO")
							Endif
							JGZ->JGZ_SALDO  := SE1->E1_VALOR * (aCols[nInd][nPosPERBOL]/100)
							JGZ->JGZ_VUTILI := 0
							JGZ->JGZ_VREST  := JGZ->JGZ_SALDO - JGZ_VUTILI
							JGZ->JGZ_NUM    := SE1->E1_NUM
							JGZ->JGZ_PARCEL := SE1->E1_PARCELA
							JGZ->JGZ_PREFIX := SE1->E1_PREFIXO
							JGZ->JGZ_TIPO   := SE1->E1_TIPO
							MsUnlock()
						Endif
					Endif
					SE1->(DbSkip())
				End
			Endif
		Endif
	   
		cQuery := " SELECT JBE_CODCUR CURSO, JBE_PERLET PERLET, JBE_HABILI HABILI" 
	    cQuery += " FROM "+RetSQLName("JBE")+" JBE, "
	    cQuery += RetSQLName("JC5")+ " JC5 "
	    cQuery += " WHERE    "
	    cQuery += "	JBE.JBE_FILIAL = '"+xFilial("JBE")+" ' " 
	   	cQuery += " AND	JC5.JC5_FILIAL = '"+xFilial("JC5")+" ' "
	    cQuery += " AND JBE.JBE_CODCUR = JC5.JC5_CURSO "
	    cQuery += "	AND JBE.JBE_NUMRA = '"+M->JA2_NUMRA+" ' "
	    cQuery += " AND JBE.JBE_ATIVO = '1' " 
	    cQuery += " AND JBE.JBE_SITUAC = '2' " 
	    cQuery += " AND JBE.D_E_L_E_T_ <> '*'   "
	 	cQuery += " AND JC5.D_E_L_E_T_ <> '*'   " 
	 		    
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYBOL", .F., .F. )  
	
		If !Empty(QRYBOL->CURSO) .AND. !Empty(QRYBOL->PERLET)
			ACDifer(M->JA2_NUMRA, QRYBOL->CURSO, QRYBOL->PERLET, QRYBOL->HABILI,.F. , lAtuDados, aCols[nInd][nPosDTVAL1])
			
		Endif
	
		QRYBOL->(DbClosearea())	
	EndIf

Next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JC6 - Aluno x Documentos                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JC6")
dbSetOrder(1)    // JC6_FILIAL+JC6_NUMRA+JC6_ITEM+JC6_CODCUR+JC6_DOC

aHeader := aClone(aHeaderF3)
aCols := aClone(aColsF3)
nX := 0

For nInd := 1 To Len(aCols)

	If GDDeleted(nInd) .Or. Empty(aCols[nInd][nPosDoc])
		Loop
	EndIf
	nX ++

	If JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA+STRZERO(nX,TamSx3("JC6_ITEM")[1])))
		JC6->(RecLock("JC6",.F.))
  	Else
		JC6->(RecLock("JC6",.T.))
   			JC6->JC6_FILIAL := xFilial("JC6")
		JC6->JC6_NUMRA  := M->JA2_NUMRA
		JC6->JC6_ITEM   := STRZERO(nX,TamSx3("JC6_ITEM")[1])
    EndIf

	For nCPo := 1 To Len(aHeader)
		If aHeader[nCPo][10] != "V" .and. ! aHeader[nCPo][2] $ "JC6_FILIAL;JC6_NUMRA;JC6_ITEM"
			JC6->(FieldPut(FieldPos(aHeader[nCPo][2]), aCols[nInd][nCPo]))
		EndIf
	Next nC
	
	JC6->(MsUnlock())

Next nInd

JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA+STRZERO(nX+1,TamSx3("JC6_ITEM")[1]),.T.))
While xFilial("JC6")+M->JA2_NUMRA == JC6->(JC6_FILIAL+JC6_NUMRA) .and. ! JC6->(Eof())
	JC6->(RecLock("JC6",.F.))
	JC6->(DbDelete())
	JC6->(MsUnlock())
	JC6->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JBE - Aluno x Cursos                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBE")
dbSetOrder(1)   //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA+JBE_SEQ                                                                                         

aHeader	:= aClone(aHeaderF4)
aCols 	:= aClone(aColsF4)                                    

for nInd := 1 to Len(aCols)
                                                       
 	cChave := aCols[nInd][nPosCodCur] + aCols[nInd][nPosPerLet] + aCols[nInd][nPosHabili] +  aCols[nInd][nPosTurma] 
                                                                                                
	if ! Empty( nPosKitMat )
		cKitMat := aCols[nInd][nPosKitMat]
	else
	 	cKitMat := ""
	endif
	
	if ! Empty( nPosDtENC )
		dDtENC  := aCols[nInd][nPosDtENC]
	else
	 	dDtENC  := ctod("")
	endif
	
	if ! Empty( nPosDColac )
		dDColac  := aCols[nInd][nPosDColac]
	else
	 	dDColac := ctod("")
	endif
	
	if ! Empty( nPosDataDI )
		dDataDI  := aCols[nInd][nPosDataDI]
	else
	 	dDataDI := ctod("")
	endif

	JBE->( dbSeek( xFilial("JBE") + M->JA2_NUMRA + cChave ) )
	while JBE->( ! EoF() .And. JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA == xFilial("JBE") + M->JA2_NUMRA + cChave )
		
		// Verifica o Status 
		If JBE->JBE_ATIVO ==  aCols[nInd][nPosAtivo]
			JBE->( RecLock( "JBE", .F. ) )
	        for nCpo := 1 to len( aCposEdit )
				JBE->( FieldPut( FieldPos( aCposEdit[nCpo] ), GDFieldGet( aCposEdit[nCpo], nInd ) ) )
			next nCpo
			JBE->( MsUnlock() )	
		Endif
		
		
		JBE->( dbSkip() )
	end
	
next nInd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JCM - Aluno x Regime Domiciliar         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JCM")
dbSetOrder(1)    // JCM_FILIAL+JCM_NUMRA+JCM_DATA1

aHeader := aClone(aHeaderF5)
aCols := aClone(aColsF5)

For nInd:=1 To Len(aCols)

	lAtuDados := .F.
	If MsSeek(xFilial("JCM")+M->JA2_NUMRA+DTOS(aCols[nInd][nPosItem5]))

		RecLock("JCM",.F.)
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpc == 5) .or. GDDeleted(nInd)

			dbDelete()

			JCM->(MsUnlock())

		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Quando Alteracao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lAtuDados := .t.
		
		EndIf

	Else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inclui se a linha do aCols nao estiver deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !GDDeleted(nInd) .And. !Empty(aCols[nInd][nPosItem5])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclusao de registros e atualizacao de campos chaves ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("JCM",.T.)

			JCM->JCM_FILIAL := xFilial("JCM")
			JCM->JCM_NUMRA  := M->JA2_NUMRA
			JCM->JCM_DATA1   := aCols[nInd][nPosItem5]

			lAtuDados := .t.
			
	    EndIf

	EndIf

	If lAtuDados

		For nCpo:=1 To FCount()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³grava somente se o campo da estrutura existe no aCols³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosCpo := GDFieldPos(Field(nCpo))
		
			If nPosCpo > 0 
				FieldPut(nCpo,aCols[nInd][nPosCpo])
			EndIf

		Next nCpo

		// soh grava memo se houver texto para gravar
		if !Empty( aCols[nInd][nPosReg] ) .or. !Empty(JCM->JCM_MEMO1)
			if !Empty( JC5->JC5_MEMO1 )
				// alteracao
	     		MSMM(JCM->JCM_MEMO1,,,aCols[nInd][nPosReg],1,,,"JCM","JCM_MEMO1")
			else
				// inclusao
	     		MSMM(,,,aCols[nInd][nPosReg],1,,,"JCM","JCM_MEMO1")
			endif
		endif
	
		JCM->(MsUnlock())
	
	EndIf
Next nInd

If lExistJES
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a gravacao do JES - Aluno x Monitorias                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JES")
	dbSetOrder(1)   // JES_FILIAL + JES_NUMRA + JES_CODCUR + JES_PERLET + JES_CODHAB + JES_CODDIS + DTOS(JES_DTINI) + DTOS(JES_DTFIM)
	
	aHeader	:= aClone(aHeaderF8)
	aCols 	:= aClone(aColsF8)
	
	For nInd:=1 To Len(aCols)
	
		lAtuDados := .F.
	
		If MsSeek(xFilial("JES")+M->JA2_NUMRA+aCols[nInd][nJESCodCur]+aCols[nInd][nJESPerLet]+aCols[nInd][nJESCodHab]+aCols[nInd][nJESCodDis]+DTOS(aCols[nInd][nJESDtIni])+DTOS(aCols[nInd][nJESDtFim]))
	
			RecLock("JES",.F.)
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc == 5) .or. GDDeleted(nInd)
				dbDelete()
				JES->(MsUnLock())
				
				If GDFieldGet("JES_TIPCON",nInd) == '1'	//Tipo Concursado 1 = Sim
	
					dbSelectArea('JEP')	//Alunos Inscritos
					dbSetOrder( 1 ) 	//JEP_FILIAL + JEP_NUMINS + JEP_CODCON + JEP_NUMRA +  JEP_CODCUR + JEP_PERLET + JEP_CODHAB + JEP_CODDIS
					If JEP->( MsSeek( xFilial("JEP") + GDFieldGet( "JES_NUMINS",nInd) ) )
		
						dbSelectArea('JEL')	//Concurso x Disciplinas 
						dbSetOrder( 1 ) 	//JEL_FILIAL + JEL_CODCON + JEL_CODDIS
						If JEL->( MsSeek( xFilial("JEL") + JEP->JEP_CODCON + JEP->JEP_CODDIS) )
							RecLock( "JEL", .F. )
								JEL->JEL_VAGUTI := (JEL->JEL_VAGUTI - 1)
							MsUnLock()
						EndIf
					EndIf
				EndIf
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando Alteracao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAtuDados := .T.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui se a linha do aCols nao estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !GDDeleted(nInd) .and. !Empty(aCols[nInd][nJESCodDis]) .and. !Empty(aCols[nInd][nJESCodCur]) .and. ;
				!Empty(aCols[nInd][nJESPerLet]) .and. !Empty(aCols[nInd][nJESDtIni]) .and. !Empty(aCols[nInd][nJESDtFim])
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos		³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JES",.T.)
					JES->JES_FILIAL := xFilial("JES")
					JES->JES_NUMRA  := M->JA2_NUMRA
					JES->JES_CODDIS := aCols[nInd][nJESCodDis]
					JES->JES_CODCUR := aCols[nInd][nJESCodCur]
					JES->JES_PERLET := aCols[nInd][nJESPerLet]
					JES->JES_CODHAB := aCols[nInd][nJESCodHab]
					JES->JES_SITMON := "1" //Ativo
					JES->JES_DTSIT  := dDataBase
					JES->JES_DTINI  := 	aCols[nInd][nJESDtIni]
					JES->JES_DTFIM  := 	aCols[nInd][nJESDtFim]
					JES->JES_TIPCON := "2" //Nao
					JES->JES_BOLSA  := 	aCols[nInd][nJESBolsa]
					JES->JES_CODBOL := 	aCols[nInd][nJESCodBol]
					JES->JES_VLRAUX := 	aCols[nInd][nJESVlrAux]
					JES->JES_CARSEM := 	aCols[nInd][nJESCarSem]
					JES->JES_CARGA  := 	aCols[nInd][nJESCarga]
								
					lAtuDados := .t.
		    EndIf
		EndIf
	
		If lAtuDados
			For nCpo:=1 To FCount()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³grava somente se o campo da estrutura existe no aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCpo := GDFieldPos(Field(nCpo))
		
				If nPosCpo > 0 
					FieldPut(nCpo,aCols[nInd][nPosCpo])
				EndIf
	
			Next nCpo
		
			JES->(MsUnLock())
		EndIf
	Next nInd
Endif

If lExistJH5
	dbSelectArea("JH5")
	dbSetOrder(1)    //JH5_FILIAL+JH5_NUMRA+JH5_ITEM+JH5_CODCUR+JH5_CODDIS
	
	aHeader := aClone(aHeaderF10)
	aCols := aClone(aColsF10)
	
	For nInd:=1 To Len(aCols)
	
		lAtuDados := .F.
		If MsSeek(xFilial("JH5")+M->JA2_NUMRA+aCols[nInd][nPosItem10])
	
			RecLock("JH5",.F.)
		    
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se o processamento for de Exclusao ou a linha do aCols estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (nOpc == 5) .or. GDDeleted(nInd)
	
				dbDelete()
	
				JH5->(MsUnLock())
	
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Quando Alteracao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lAtuDados := .t.
			
			EndIf
	
		Else
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Inclui se a linha do aCols nao estiver deletada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !GDDeleted(nInd)
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Inclusao de registros e atualizacao de campos chaves ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("JH5",.T.)
	
				JH5->JH5_FILIAL := xFilial("JH5")
				JH5->JH5_NUMRA  := M->JA2_NUMRA
				JH5->JH5_ITEM   := aCols[nInd][nPosItem10]
	
				lAtuDados := .t.
				
		    EndIf
	
		EndIf
	
		If lAtuDados
	
			For nCpo:=1 To FCount()
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³grava somente se o campo da estrutura existe no aCols³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nPosCpo := GDFieldPos(Field(nCpo))
			
				If nPosCpo > 0 
					FieldPut(nCpo,aCols[nInd][nPosCpo])
				EndIf
	
			Next nCpo
			JH5->(MsUnLock())
	
		EndIf
	Next nInd
Endif	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a gravacao do JC5 - Aluno x Bolsas para o aluno que   ³
//³                        realizou a indicacao.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If JA2->( FieldPos("JA2_INDICA") ) > 0
	If !Empty(M->JA2_INDICA)
		JC5->(dbSetOrder(1))//JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_VERBOL
		
		If !JC5->(MsSeek(xFilial("JC5")+M->JA2_INDICA+M->JA2_TIPIND+M->JA2_VERBOL)) //PROCURA ESTE TIPO DE BOLSA CADASTRADO
			JC5->(DbSetOrder(3))
			JC5->(MsSeek(xFilial("JC5")+M->JA2_INDICA+"ZZ",.T.))
			JC5->(dbSkip(-1))
			If JC5->(JC5_FILIAL+JC5_NUMRA) == xFilial("JC5")+M->JA2_INDICA //ACHOU
				cItem := StrZero(Val(JC5->JC5_ITEM) + 1,2)
			Else
				cItem := '01'
			Endif
			RecLock("JC5",.T.)	
			JC5->JC5_FILIAL := xFilial("JC5")
			JC5->JC5_NUMRA  := M->JA2_INDICA
			JC5->JC5_ITEM   := cItem
			JC5->JC5_TIPBOL := M->JA2_TIPIND
			JC5->JC5_VERBOL := M->JA2_VERBOL
			JC5->JC5_CURSO  := Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")
			JC5->JC5_DTVAL1 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA1")
			JC5->JC5_DTVAL2 := Posicione("JAR",1,xFilial("JAR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_CODCUR")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_PERLET")+Posicione("JBE",3,xFilial("JBE")+"1"+M->JA2_INDICA,"JBE_HABILI"),"JAR_DATA2")
			JC5->JC5_PERDE  := "2"
			JC5->JC5_CLIENT := Posicione("JA2",1,xFilial("JA2")+M->JA2_INDICA, "JA2_CLIENT")
			JC5->JC5_LOJA   := Posicione("JA2",1,xFilial("JA2")+M->JA2_INDICA, "JA2_LOJA")
			JC5->JC5_MATR   := Posicione("JC4",1,xFilial("JC4")+M->JA2_TIPIND+M->JA2_VERBOL,"JC4_INCMAT")
			JC5->JC5_STABOL := "1"
			JC5->JC5_PERRES := JC4->JC4_PERRES
			JC5->JC5_VLRRES := JC4->JC4_VLRRES
			MsUnlock()
		Endif
	Endif
Endif
	
End Transaction

DbSelectArea("JA2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o ponto de entrada deixar o arquivo desposicionado nao terei problemas na integra- ³
//³cao com o Gestão de Acervos                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nRecno := JA2->(Recno())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada apos gravacao da Inclusao e Alteracao dos dados do cadastro de alunos³
//³A tabela JA2 ja esta posicionada no registro atualizado                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Str(nOpc,1,0) $ "34" .And. ExistBlock("AC240Grv")
	ExecBlock("AC240Grv", .F., .F., {aUserFol})
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o módulo Gestão de Acervos estiver sendo utilizado gerar o funcionário³
//³como um usuário do Acervo.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetNewPar("MV_GACATIV",.F.)
	GacxInteg( nOpc, "JA2", nRecno )
Endif
                                                                       
Return( .T. )



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240Exc ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 27/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz a exclusao do aluno, responsaveis e bolsas.            ³±±
±±³          ³ Exclui tambem no SA1 - cadastro de clientes.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Exc
Local lRet     	:= .T.
Local nInd     	:= 0
Local cCliente 	:= ""
Local cLoja    	:= ""
Local lValid   	:= .T.
Local aArea
Local nRecno	:= 0		//Recno do arquivo JA2 para exclusão
Local cBolsa    := ""
Local cVerBol   := ""
Local cRA       := ""
Local lExistJDU := TCCanOpen(RetSqlName("JDU"))
Local lExistJH5 := TCCanOpen(RetSqlName("JH5"))
Local lUsaCliente := GetNewPar("MV_ACUSACL", .F.)
Local lTemTit   := .F.  
Local cQuery    := ""
Local aAreaSE1  := {}

If ExistBlock("ACAlComp",.F.,.F.)
	lValid := ExecBlock("ACAlComp",.F.,.F.,{ JA2->JA2_NUMRA,JA2->JA2_CLIENT,JA2->JA2_LOJA })
Endif

If lExistJDU
	//Verifica se o Aluno possui algum Diploma/Certificado.
	dbSelectArea("JDU")
	dbGoTop()
	dbSetOrder(3)   //Numero RA+Item
	If Dbseek(xFilial("JDU")+JA2->JA2_NUMRA)
		Aviso(STR0024, STR0056, {"Ok"} )	//"Este aluno nao poderá ser excluído, pois possui pelo menos um diploma/certificado."
		Return .T.
	EndIf
Endif

dbSelectArea("SA1")

If lValid
	
	SA1 -> ( dbSetOrder(1) )   // A1_FILIAL+A1_COD+A1_LOJA
	If SA1 -> ( dbSeek( xFilial("SA1")+JA2->JA2_CLIENT+JA2->JA2_LOJA ) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe Contas a Receber deste cliente       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SE1")                                                
		
		if !lUsaCliente          
			SE1->(dbSetOrder(2))   // E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			SE1->(dbSeek(xFilial("SE1")+JA2->JA2_CLIENT+JA2->JA2_LOJA))
			if SE1->(Found())
			  	lTemTit := .T.
			endif
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se possui o parametro MV_ACUSACL igual a True, entao busca titulos pelo RA e nao pelo Cod Client³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aAreaSE1:= getArea()
			cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('SE1')
			cQuery += " WHERE E1_FILIAL = '" + xFilial('SE1') + "' " 
			cQuery += " AND E1_NUMRA = '" + JA2->JA2_NUMRA + "' " 
			cQuery += " AND D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRYSE1')>0,QRYSE1->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSE1", .F., .F.)
			lTemTit := iif(QRYSE1->TOTAL > 0,.T.,.F.)			
			iif(Select('QRYSE1')>0,QRYSE1->(dbCloseArea()),Nil)			
			restArea(aAreaSE1)
		endif
		
		dbSetOrder(1)   // E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If lTemTit
			Help(" ",1,"ACAA240_05") // Aluno com titulo cadastrado, nao pode ser excluido.
			
			dbSelectArea("JA2")
			
			lRet := .F.
		EndIf
	EndIf
	
	If lRet

		JC7->( dbSetOrder(1) )
		If JC7->( dbSeek(xFilial("JC7")+JA2->JA2_NUMRA) )
			lRet := .F.
			Aviso( STR0024, STR0027, {"Ok"} )
		Endif

	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o Gestão de Acervos estiver ativo, verificar se não existem movimentacoes para o aluno³
	//³as mensagens já estao dentro da função                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. GetNewPar("MV_GACATIV",.F.)
		lRet := Gaca040_10(JA2->JA2_CLIENT,JA2->JA2_LOJA)
	EndIf	
	
	If lRet
	   
		Begin Transaction
		
			dbSelectArea("JC1")
			MsSeek(xFilial("JC1")+M->JA2_NUMRA)
			While xFilial("JC1")+M->JA2_NUMRA == JC1->JC1_FILIAL+JC1->JC1_NUMRA
				
				RecLock("JC1",.F.,.T.)
				dbDelete()
				JC1->(MsUnlock())
				dbSkip()
			End
			
			dbSelectArea("JC5")
			MsSeek(xFilial("JC5")+M->JA2_NUMRA)
			While xFilial("JC5")+M->JA2_NUMRA == JC5->JC5_FILIAL+JC5->JC5_NUMRA
				
				If Type("aMemoObs") == "A"
					For nInd := 1 To Len(aMemoObs)
						if !Empty( &(aMemoObs[nInd][1]) )
							MSMM(&(aMemoObs[nInd][1]),,,,2)
						endif
					Next
				EndIf
				
				If JA2->( FieldPos("JA2_INDICA") ) > 0
					If Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL, "JC4_TPCONV") == "5"
						aArea := JA2->(GetArea())
						cChave := xFilial("JA2")+M->JA2_NUMRA+JC5->JC5_TIPBOL+JC5->JC5_VERBOL
						JA2->(dbSetOrder(10))//JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL
						JA2->(MsSeek(cChave))
						While !JA2->(EOF()) .AND. cChave == JA2->(JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL)
							RecLock("JA2",.F.)
							JA2->JA2_INDICA := ""
							JA2->JA2_TIPIND := ""
							JA2->JA2_VERBOL := ""
							JA2->JA2_PERIND := 0
							JA2->(MsUnLock(10))
							
							JA2->(DbSkip())
						End
						RestArea(aArea)
						
					Endif
				Endif				

				RecLock("JC5",.F.,.T.)
				dbDelete()
				JC5->(MsUnlock())
				
				dbSkip()
			End
			
			dbSelectArea("JC6")
			MsSeek(xFilial("JC6")+M->JA2_NUMRA)
			While xFilial("JC6")+M->JA2_NUMRA == JC6->JC6_FILIAL+JC6->JC6_NUMRA
				
				RecLock("JC6",.F.,.T.)
				dbDelete()
				Jc6->(MsUnlock())
				dbSkip()
			End
			
			dbSelectArea("JCM")
			MsSeek(xFilial("JCM")+M->JA2_NUMRA)
			While xFilial("JCM")+M->JA2_NUMRA == JCM->JCM_FILIAL+JCM->JCM_NUMRA
				
				If Type("aMemoReg") == "A"
					For nInd := 1 To Len(aMemoReg)
						if !Empty( &(aMemoReg[nInd][1]) )
							MSMM(&(aMemoReg[nInd][1]),,,,2)
						endif
					Next
				EndIf
				
				RecLock("JCM",.F.,.T.)
				dbDelete()
				JCM->(MsUnlock())
				dbSkip()
			End
			
			//Carlos Queiroz - 08/08/05
			If lExistJH5
				dbSelectArea("JH5")
				MsSeek(xFilial("JH5")+M->JA2_NUMRA)
				While xFilial("JH5")+M->JA2_NUMRA == JH5->JH5_FILIAL+JH5->JH5_NUMRA
					RecLock("JH5",.F.,.T.)
					dbDelete()
					JH5->(MsUnlock())
					dbSkip()
				End
			EndIf				
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga o codigo do cliente no JA2 - cadastro de aluno.        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cCliente := JA2->JA2_CLIENT
			cLoja    := JA2->JA2_LOJA
			
			dbSelectArea("JA2")
			RecLock("JA2", .F.)
			JA2->JA2_CLIENT := ""
			JA2->JA2_LOJA   := ""
			MsUnLock()
			FKCommit()
			
			dbSelectArea("SA1")
			If dbSeek( xFilial("SA1")+cCliente+cLoja )
				RecLock("SA1",.F.,.T.)
				dbDelete()
				SA1->(MsUnlock())
			EndIf
			
			dbSelectArea("JA2")
			If Type("aMemoObs") == "A"
				For nInd := 1 To Len(aMemos)
					if !Empty( &(aMemos[nInd][1]) )
						MSMM(&(aMemos[nInd][1]),,,,2)
					endif
				Next
			EndIf
			
			If ExistBlock("ACAtAlu1")
				U_ACAtAlu1("JA2")
			EndIf
			
			nRecno := JA2->(Recno())
			
			If JA2->( FieldPos("JA2_TIPIND") ) > 0
				if !Empty(JA2->( FieldPos("JA2_TIPIND")))
					cBolsa  := JA2->JA2_TIPIND
					cVerBol := JA2->JA2_VERBOL
					cRA     := JA2->JA2_INDICA
				Endif
			Endif
						
			RecLock("JA2",.F.)
			dbDelete()
			MsUnLock()

			
			If ExistBlock("ACAtAlu2")
				U_ACAtAlu2("JA2")
			EndIf

			if !Empty(JA2->( FieldPos("JA2_TIPIND")))
			
				JA2->(dbSetOrder(10))//JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL
				If !JA2->(MsSeek(xFilial("JA2")+cRA+cBolsa+cVerBol))
					JC5->(dbSetOrder(1))//JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_VERBOL
					If JC5->(MsSeek(xFilial("JC5")+cRa+cBolsa+cVerBol))
						RecLock("JC5",.F.)
						dbDelete()
						MsUnLock()
					Endif
				Endif
			Endif
	
		End Transaction

	EndIf

	If lRet .and. ExistBlock("AC240Exc")
		//ponto de entrada para exclusao de dados do usuario
		lRet := ExecBlock("AC240Exc", .F., .F.,{aUserFol})
	EndIf
Endif // Retorno do PE

If lRet .And. nRecno > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se o módulo Gestão de Acervos estiver sendo utilizado gerar o funcionário³
	//³como um usuário do Acervo.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GetNewPar("MV_GACATIV",.F.)
		GacxInteg( 5 , "JA2", nRecno )
	Endif
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240Perc³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a verificacao do campo Percentual.     ³±±
±±³          ³ Permite a digitacao do campo se o responsavel for do tipo  ³±±
±±³          ³ financeiro ou ambos.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240Perc( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Perc()
Local lRet 			:= .T.
Local nPosJC1_TIPO	:= aScan(aHeaderF1,{|x| Alltrim(x[2])=="JC1_TIPO" } )
Local nPerc := &(ReadVar())

If aCols[n][nPosJC1_TIPO] == "1" .And. nPerc != 0.00
	Help(" ",1,"ACAA240_06")   //"Nao preencher o campo para responsavel academico."

	lRet := .F.
	
Endif
If aCols[n][nPosJC1_TIPO] == "1" .OR. aCols[n][nPosJC1_TIPO] == "4"
	If nPerc > 0.00
		Help(" ",1,"ACAA240_06")   //"Nao preencher o campo para responsavel academico."
		lRet := .F.
	EndIf
Else
	If nPerc <= 0.00  .Or. nPerc > 100.0
		Help(" ",1,"ACAA240_11") //"Percentual invalido!"
	
		lRet := .F.
	EndIf		
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240PBol³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 26/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a verificacao do campo Percentual na   ³±±
±±³          ³ opcao de Bolsas. O percentual da bolsa nao pode ser maior  ³±±
±±³          ³ do que o percentual maximo da bolsa (JC4_PERMAX).          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240PBol( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240PBol()
Local lRet 		:= .T.
Local nPerc 	:= &(ReadVar())
Local cCurso    := ""

JC4 -> ( dbSetOrder(1) )   // JC4_FILIAL+JC4_COD+JC4_VERSAO
If JC5->( FieldPos("JC5_VERBOL") ) > 0
	JC4 -> ( dbSeek( xFilial("JC4") + GDFieldGet("JC5_TIPBOL") + GDFieldGet("JC5_VERBOL")) )
Else
	JC4 -> ( dbSeek( xFilial("JC4") + GDFieldGet("JC5_TIPBOL") ) )
Endif

if JC4->JC4_CONVEN == "1" // Bolsa convenio, deve-se verificar o percentual no JDD.

	cCurso := Posicione("JAH",1,xFilial("JAH")+GDFieldGet("JC5_CURSO"),"JAH_CURSO")
	
	JDD->( dbSetOrder(2) )
	JDD->( dbSeek( xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+cCurso ) )
	
	while JDD->( !eof() ) .and. JDD->(JDD_FILIAL+JDD_COD+JDD_CURSO) == xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+cCurso

		if JBE->JBE_PERLET >= JDD->JDD_PERIO1 .and. JBE->JBE_PERLET <= JDD->JDD_PERIO2
			lRet := .T.
			exit
		endif

		JDD->( dbSkip() )

	end

	lRet := lRet .and. ( nPerc <= JDD->JDD_PERMAX )
		
	if !lRet
		Help(" ",1,"ACAA240_07")   //"Percentual informado maior do que o percentual maximo da bolsa."
	endif

elseIf ( nPerc > JC4->JC4_PERMAX ) .and. ( JC4->JC4_PERMAX > 0 )

	Help(" ",1,"ACAA240_07")   //"Percentual informado maior do que o percentual maximo da bolsa."

	lRet := .F.
	
endif

If !Empty(GDFieldGet("JC5_PERBOL"))

	GDFieldPut("JC5_VLRBOL", 0)

Endif

If GDFieldGet("JC5_VLRBOL") != 0.00 .And. nPerc != 0.00

	lRet := .F.                    
	Help(" ",1,"ACAA240_08") //"O campo Valor da Bolsa ja foi informado."
	
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240LOk ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 29/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina verifica se o campo esta em branco ou nao.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240LOk(  Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240LOk(nGetD)
Local lRet 		:= .T.         
Local lObrigat  := .f.         
Local nCols     := 0
Local cCampo    := Iif( Len(aHeader) > 0, Iif( Left(aHeader[1,2],3) == "JC1", "JC1_NOME", Iif(Left(aHeader[1,2],3)=="JC5","JC5_TIPBOL","JC6_DOC" )), "" )				
Local nPosicao	:= aScan(aHeader,{|x| Alltrim(x[2])==cCampo } )
Local nPosPERBOL := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_PERBOL" } )
//Local nCols2     := 0    //carlos queiroz
//Local aHeaderAux := {}   //carlos queiroz
//Local aColsAux   := {}   //carlos queiroz
Local ncpo1 := 0
Local ncpo2 := 0
Local ncpo3 := 0
Local ncpo4 := 0
Local ncpo5 := 0
Local ncpo6 := 0
Local i := 0
Local nx := 0
Local ny := 0
Local nBolAlu := 0
Local nAtuDisc := 0 // carlos queiroz
Local cTpConv	:= ""
Local nPosVerBol:= 0	// Posicao do campo JC5_VERBOL	(Versao da Bolsa)
Local nPosConCom:= 0	// Posicao do campo JC5_CONCOM	(Bolsa Concomitante)
Local cChvBolsa := ""

//Local cCampo    := Iif( Left(aHeader[1,2],3) == "JC1", "JC1_NOME", Iif(Left(aHeader[1,2],3)=="JC5","JC5_TIPBOL","JC6_DOC" ))
Local nBolsas   := GetNewPar("MV_ACQTBOL", 99)

If  (!GDDeleted(n) .and. Len(aHeader) > 0) .or. nGetD == 2
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida dados do ENADE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If lEnade
		If !Empty(GDFieldGet("JBE_DTENC",n)) .And. Empty(GDFieldGet("JBE_ENADE",n))
			MsgAlert(STR0109) //Informe a situação do aluno para o ENADE
			lValid	:= .F.
			lRet	:= .F.
		Elseif Empty(GDFieldGet("JBE_DTENC",n)) .And. !Empty(GDFieldGet("JBE_ENADE",n))
			MsgAlert(STR0110) //Informe a data do ENADE
			lValid	:= .F.
			lRet	:= .F.
		Endif
	Endif

	If nGetD == 1 // Responsavel

		If ( Empty(GDFieldGet("JC1_TIPO",n)) .or. Empty(GDFieldGet("JC1_NOME",n)) ) 

       		lObrigat := .t.
	        
        EndIf
		If lRet .AND. GDFieldGet("JC1_TIPO") $ "2/3" .AND. GDFieldGet("JC1_PERC") == 0
			Alert(STR0125)
			lRet := .F.
		Endif        
        	
	ElseIf nGetD == 2 // Bolsa

		iF GdDeleted(n)       

			If JC5->( FieldPos("JC5_VERBOL") ) > 0
				JC4->(dbSetOrder(1))
				iF Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL"),"JC4_TPCONV") == "5"//Indicacao
					MsgAlert(STR0091,STR0078) //"Não é possível excluir uma bolsa do tipo indicação."#"Atenção"
					lRet := .F.
				Endif
			Endif            
		Else                                                              

			If (!Empty(GDFieldGet("JC5_TIPBOL")) .and. ( Empty(GDFieldGet("JC5_DTVAL1")) .or. Empty(GDFieldGet("JC5_DTVAL2")) )) .or.; 
				(Empty(GDFieldGet("JC5_TIPBOL")) .and. ( !Empty(GDFieldGet("JC5_DTVAL1")) .or. !Empty(GDFieldGet("JC5_DTVAL2")) ))
    	    	lObrigat := .t.
			Else
				for nCols := 1 to len(aCols)
					if !GDDeleted(nCols) .and. nCols <> n
						if ExistBlock('AC240VBl')
						   //Ponto de entrada permite incluir validação exclusiva do usuario.
						   lRet := ExecBlock('Ac240VBl',.F.,.F.,{M->JA2_NUMRA,aCols})
						else
							if GDFieldGet("JC5_TIPBOL", nCols) == GDFieldGet("JC5_TIPBOL") .and. GDFieldGet("JC5_CURSO", nCols) == GDFieldGet("JC5_CURSO")
								if !( GDFieldGet("JC5_DTVAL1", nCols) > GDFieldGet("JC5_DTVAL2") .or. GDFieldGet("JC5_DTVAL2", nCols) < GDFieldGet("JC5_DTVAL1") )
									Aviso( STR0047, STR0048, {"Ok"} )	//"Problema"###"Tipo de Bolsa já cadastrado para este intervalo de datas."
									lRet := .f.
									Exit
								endif
							endif
						endif
					endif
				next nCols
				if lRet
					//Valida quando for Bolsa do Tipo Empresa
					If JC5->( FieldPos("JC5_VERBOL") ) > 0
						cChvBolsa := xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL")
					Else
						cChvBolsa := xFilial("JC4")+GdFieldGet("JC5_TIPBOL")
					Endif
					If Posicione("JC4",1,cChvBolsa,"JC4_TPCONV") == "2" //2=Bolsa tipo Empresa
						//Ponto de Entrada para tratar validacao quando a Bolsa cadastrada p/ o aluno for do tipo Empresa
						if ExistBlock("A240VBOEM")
							lRet := ExecBlock("A240VBOEM",.F.,.F.,{aHeaderF2,aCols,n})
						else
							if Empty(GdFieldGet("JC5_CLIENT")) //Verifica se o Cliente/Empresa foi informado
								lRet := .F.
								Aviso( STR0030, STR0116, {"Ok"})	// "Atencao" - "Para Bolsa tipo Empresa é obrigatório o preenchimento do campo Cliente."
							endif
						endif
					Endif
				endif
				If !Empty(JC5->( FieldPos("JC5_PERRES") ))
					If lRet .AND. !Empty(JC5->( FieldPos("JC5_PERRES") ))
						If GDFieldGet("JC5_PERMIN") <> 0//JC5_PERRES OBRIGATORIO
							If Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL"),"JC4_TPCONV") == "2"
								If GDFieldGet("JC5_PERRES") == 0
									lObrigat := .T.
								Else
									If GDFieldGET("JC5_PERRES") < GDFieldGET("JC5_PERMIN")
										Aviso( STR0030, STR0073, {"Ok"})	// "Atencao" - "O Percentual de Restituicao do Aluno não pode ser menor que o Percentual Minimo de Restituicao."
										lRet := .F.
									Endif
								Endif
							Endif
						Else
							lRet := .T.
							GDFieldPut("JC5_PERRES", 0)
						Endif
					Endif
			    Endif
			    If  !Empty(JC5->( FieldPos("JC5_VLRRES") ))
					If lRet .AND. !Empty(JC5->( FieldPos("JC5_VLRRES") ))
						If GDFieldGet("JC5_VLRMIN") <> 0//JC5_PERRES OBRIGATORIO
							If GDFieldGet("JC5_VLRRES") == 0
								lObrigat := .T.
							Else
								If GDFieldGET("JC5_VLRRES") < GDFieldGET("JC5_VLRMIN")
									Aviso( STR0030, STR0074, {"Ok"}) // "Atencao" - "O Valor de Restituição do Aluno não pode ser menor que o Valor Mínimo de Restituição."
									lRet := .F.
								Endif
							Endif
						Else
							lRet := .T.
							GDFieldPut("JC5_VLRRES", 0)
						Endif
					Endif
				Endif
		        If  !Empty(JC5->( FieldPos("JC5_NRLOTE") ))
					If lRet .and. GetNewPar("MV_ACLOTE", 2) == 1
						If Empty(GdFieldGet("JC5_NRLOTE")) .OR. Empty(GdFieldGet("JC5_TIPDES"))
							lObrigat := .T.
						Endif
					Endif
				Endif
				If  !Empty(JC5->( FieldPos("JC5_CHAPA") ))
					If lRet .and. JC4->JC4_TPCONV == "6" //JC5_CHAPA OBRIGATORIO
						If Empty(GdFieldGet("JC5_CHAPA"))
							lObrigat := .T.
						Endif
					Endif
				Endif
				If  !Empty(JC5->( FieldPos("JC5_CHAIND") ))
					If lRet .and. JC4->JC4_TPCONV == "7" //JC5_CHAIND OBRIGATORIO
						If Empty(GdFieldGet("JC5_CHAIND"))
							lObrigat := .T.
						Endif
					Endif
				Endif
				If lRet .And. ExistBlock("A240VLJC5")
					lObrigat := ExecBlock("A240VLJC5",.F.,.F.)
				Endif
				If lRet .And. JC4->JC4_TPCONV == "7" .and. JC5->( FieldPos("JC5_CHAIND") ) > 0 //Bolsa do tipo parente
					If empty(GdFieldGet("JC5_CHAIND"))
						lRet := .F.
					Else
						JC5->(DbSetOrder(6))   
						IF JC5->(dbSeek(xFilial("JC5")+M->JA2_NUMRA+GdFieldGet("JC5_CHAIND")))
							MsgAlert (STR0081,STR0082)  // "Nao e permitido a indicacao cruzada de bolsas." ### "Duplicado"
							lRet := .F.
						ENDIF
					Endif
				Endif
	        	nPosVerBol := JC5->( FieldPos("JC5_VERBOL") )
	        	nPosConCom := JC5->( GDFieldPos("JC5_CONCOM") ) 
//				If	nPosVerBol > 0 .Or. nPosConCom > 0 // Versao de Bolsa e Bolsa Concomitante 
		        	nTotBolsa := aCols[n][nPosPERBOL]	        	
		        	nBolAlu := 1     
		        	For i = 1 To Len(aCols)
						If !GDDeleted(i) .and. i <> n     
							If GdFieldGet("JC5_DTVAL1", n) >= GdFieldGet("JC5_DTVAL1", i) 	.and. GdFieldGet("JC5_DTVAL2", n) <= GdFieldGet("JC5_DTVAL2", i)				 		
						 		If GdFieldGet("JC5_CURSO", n) == GdFieldGet("JC5_CURSO", i)   
							 		If nPosVerBol > 0
								 	    cTpConv := Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL"),"JC4_TPCONV")
								 	EndIf
								 	If i < n
									 	If nPosVerBol > 0 .And. cTpConv <> "5"
											nBolAlu := nBolAlu + 1
										ElseIf nPosConCom == 0 .Or. ( nPosConCom > 0 .And. GDFieldGet("JC5_CONCOM") <> "1" )
											nBolAlu := nBolAlu + 1
										Endif
										nTotBolsa := nTotBolsa + aCols[i][nPosPERBOL]								
								 	else
							 		 	If GdFieldGet("JC5_DTVAL1", i) <= GdFieldGet("JC5_DTVAL2", n)               
											If nPosVerBol > 0 .And. cTpConv <> "5"
												nBolAlu := nBolAlu + 1
											ElseIf nPosConCom == 0 .Or. ( nPosConCom > 0 .And. GDFieldGet("JC5_CONCOM") <> "1" )
												nBolAlu := nBolAlu + 1
											Endif
											nTotBolsa := nTotBolsa + aCols[i][nPosPERBOL]								
								 	 	Endif	
									Endif    
						 	 	Endif
						 	Endif
						Endif
		        	Next
	       			If lRet .and. nBolAlu > nBolsas
		    			MsgAlert(STR0090 + Str(nBolsas),STR0078)//"O número de máximo de bolsas permitido em um mesmo período é "##"Atenção"
	    				lRet := .F.
		    		Endif
	        	    If lRet .and. ExistBlock('Ac240PeB')
	   		    		//Ponto de entrada permite incluir validação exclusiva do usuario.
						lRet := ExecBlock('Ac240PeB',.F.,.F.,{M->JA2_NUMRA,aCols})
	        	    Elseif lRet .and. nTotBolsa > 100
		        		MsgAlert(STR0083,STR0084) //"A soma dos percentuais das bolsas nao pode ser maior que 100%." ### "Erro"
		        		lRet := .F.
	    	    	Endif
//				Endif				
			Endif
		endif
	ElseIf nGetD == 3  //  Documentos
		If Empty( GDFieldGet("JC6_DOC") ) .or. Empty( GDFieldGet("JC6_CODCUR") )
	       	lObrigat := .t.
  		EndIf
		If GDDupKey({{2},{4}})
			Help(" ",1,"ACAA240_02") // Documento ja informado
			lRet := .f.
		EndIf
	ElseIf nGetD == 5  // Regime Domiciliar

		If Empty(GDFieldGet("JCM_DATA1",n)) .or. Empty(GDFieldGet("JCM_DATA2",n))
	        
        	lObrigat := .t.
        	
        EndIf

		IF GDFieldGet("JCM_DATA1",n) > GDFieldGet("JCM_DATA2",n) .or.;
		   GDFieldGet("JCM_DATA2",n) < GDFieldGet("JCM_DATA1",n)
			MsgAlert(STR0017) //"Período digitado incorretamente."
			
			lRet := .f.
					   
		EndIF

		For nCols := 1 to len(aCols)
			If aCols[nCols][1] == aCols[n][1] .and. ! nCols == n .and. ! GDDeleted(nCols)
			
				MsgAlert(STR0016) //"Período já informado."
			
				lRet := .f.
				Exit
			
			EndIf			
    	Next nCols
	
	ElseIf nGetD == 8  // Monitoria

		If ( Empty(GDFieldGet("JES_CODDIS",,.T.)) .or. Empty(GDFieldGet("JES_CODCUR",,.T.)) .or. Empty(GDFieldGet("JES_PERLET",,.T.)) .or. ;
			Empty(GDFieldGet("JES_DTINI",,.T.)) .or. Empty(GDFieldGet("JES_DTFIM",,.T.))	.or. ;
			( GDFieldGet("JES_BOLSA",,.T.) == "3" .and. Empty(GDFieldGet("JES_VLRAUX",,.T.)) ) )

       		lObrigat := .t.
        EndIf
        
		If Len(aCols) > 1
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Loop para verificar se a monitoria ja foi informada em outra linha do aCols  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			For nCols := 1 to Len(aCols)
				If !GDDeleted(nCols) .and. nCols <> n
					If GDFieldGet("JES_CODDIS", nCols) == GDFieldGet("JES_CODDIS",,.T.) .and. ;
						GDFieldGet("JES_CODCUR", nCols) == GDFieldGet("JES_CODCUR",,.T.) .and. ;
						GDFieldGet("JES_PERLET", nCols) == GDFieldGet("JES_PERLET",,.T.) .and. ;
						GDFieldGet("JES_CODHAB", nCols) == GDFieldGet("JES_CODHAB",,.T.) .and. ;
						GDFieldGet("JES_DTINI", nCols) == GDFieldGet("JES_DTINI",,.T.) .and. ;
 						GDFieldGet("JES_DTFIM", nCols) == GDFieldGet("JES_DTFIM",,.T.)
 						
						Aviso(STR0024, STR0058, {"Ok"} )	// "Monitoria ja informada"
						lRet := .F.
						Exit
					Endif
				Endif
			Next nCols

		EndIf

	ElseIf nGetD == 9  // Diplomas e Certificados
	
	ElseIf nGetD == 10  // Trabalhos de Conclusao

		If lExistJH5
			//carlos queiroz - 08/08
			dbselectarea("JH5")	
			For ncpo1 := 1 To Len(aHeader)
				For ncpo2 := 1 to Len(aCols)
					If Trim(aHeader[ncpo1][2]) == "JH5_CODDIS"
						If !GDDeleted(ncpo2)
							cDiscAtu := aCols[ncpo2][ncpo1]
							nAtuDisc := ncpo2
						EndIf
						ncpo6 := ncpo2
					EndIf
				next
			next
	
		 	ncpo5 := ncpo2-1
			For ncpo3 := 1 To Len(aHeader)
				For ncpo4 := 1 to ncpo5
					If Trim(aHeader[ncpo3][2]) == "JH5_CODDIS"
						If !GDDeleted(ncpo4) 
							cDiscAnt := aCols[ncpo4][ncpo3]
							
							if cDiscAtu == cDiscAnt .and. ncpo5 <> ncpo4
								If !GDDeleted(ncpo4) .and. ncpo4 <> nAtuDisc
										msgalert(STR0065+alltrim(GDFIELDGET("JH5_CODDIS",n))+STR0066+chr(13)+STR0067,STR0068+alltrim(GDFIELDGET("JH5_CODDIS",n))+STR0069) //"A disciplina "###" já relacionada nesta pasta de Trabalho de Conclusão."###"Altere ou delete a linha marcada em que se encontra a disciplina duplicada."###"Disciplina "###" duplicada!!!"
										ncpo4 := ncpo5
										lRet := .f.
								endif
							endif
							
						EndIf
					EndIf
				next
			next
		Endif

	EndIf

	If lObrigat
		Help(" ",1,"OBRIGAT")

		lRet := .F.
	EndIf		
	
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A220ChgLin³ Autor ³ Marco Aurelio         ³ Data ³ 11/11/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Avalia se a nova linha da GetDados esta vazia e forca entrada³±±
±±³          ³do campo descricao da disciplina em branco                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A220ChgLin()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA220		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240ChgLin(oGetd)
Local lRet := .T.

if valtype(oGetF2) != "U" .and. empty(aCols[n][2]) .and. oGetF2:lNewLine
	lRet := .F.		
    aCols[n][3]:=  Space(tamsx3("JC5_DTIPBO")[1])	
    aCols[n][5]:=  Space(tamsx3("JC5_DCURSO")[1])
	oGetF2:oBrowse:Refresh()	
endif

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240VLBO³ Autora³ Priscila A. Prado     ³ Data ³ 08/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a verificacao do campo Valor da Bolsa. ³±±
±±³          ³ Permite a digitacao do campo se o campo Percentual da Bolsa³±±
±±³          ³ nao tenha sido digitado.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240VLBO( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240VLBO()
Local lRet 			:= .T.
Local nPosJC5_PERC	:= aScan(aHeaderF2,{|x| Alltrim(x[2])=="JC5_PERBOL" } )
Local nPerc := &(ReadVar())

If aCols[n][nPosJC5_PERC] != 0.00 .And. nPerc != 0.00
	Help(" ",1,"ACAA240_09") //"O campo Percentual ja foi informado."

	lRet := .F. 
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240DTBO³ Autora³ Priscila A. Prado     ³ Data ³ 08/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a verificacao do campo Data Final da   ³±±
±±³          ³ Bolsa, valida que esse campo seja maior que a Data Inicial ³±±
±±³          ³ da Bolsa.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240DTBO( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240DtBo()
local lRet		:= .T.
local dData1	:= if( ReadVar() == "M->JC5_DTVAL1", &(ReadVar()), GDFieldGet("JC5_DTVAL1") )
local dData2	:= if( ReadVar() == "M->JC5_DTVAL2", &(ReadVar()), GDFieldGet("JC5_DTVAL2") )

if !Empty( dData1 ) .and. !Empty( dData2 ) .and. dData1 > dData2

	lRet := .F.
	Help(" ",1,"ACAA240_10") //"A Data Final deve ser maior que a Data Inicial"

else

	JC4->( dbSetOrder(1) )
	JC4->( dbSeek( xFilial("JC4")+GDFieldGet("JC5_TIPBOL") ) )

	if JC4->JC4_CONVEN == "1"

		if lRet .and. !Empty( dData1 ) .and. ( dData1 < JC4->JC4_VIGEN1 .or. dData1 > JC4->JC4_VIGEN2 )

			lRet := .F.
			Aviso( STR0024, STR0025, {"Ok"} ) //"Problema" ### "A data inicial deve estar dentro do prazo de vigência do convênio."

		endif

		if lRet .and. !Empty( dData2 ) .and. ( dData2 < JC4->JC4_VIGEN1 .or. dData2 > JC4->JC4_VIGEN2 )

			lRet := .F.
			Aviso( STR0024, STR0026, {"Ok"} ) //"Problema" ### "A data final deve estar dentro do prazo de vigência do convênio."

		endif

	endif
	
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240VCli³ Autor ³ Edney Soares de Souza ³ Data ³ 14/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna .T. apenas quando o tipo de bolsa for Privado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240VCli( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240VCli()
Local nPosBolsa	:= aScan(aHeaderF2,{|x| Alltrim(x[2])=="JC5_TIPBOL" } )

JC4 -> ( dbSetOrder(1) )   // JC4_FILIAL+JC4_COD
JC4 -> ( dbSeek( xFilial("JC4") + aCols[n,nPosBolsa] ) )

If JC4->JC4_TPCONV == "2"
	Return .T.
Endif

Return .F.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A240Bolsa ³ Autor ³ Priscila A. Prado     ³ Data ³ 16/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se nao existe outra bolsa do mesmo tipo na acols      ³±±
±±³          ³(X3_VALID campo         )									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A240Bolsa ()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA240		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240Bolsa()
Local dTipo   := &(ReadVar())	// Valor digitado no campo Tipo - aCols
Local lRet    := .T. 			// Conteudo de retorno
Local nInd    := 0				// Indexador de laco For/Next  	  
Local nPosCod := 0            	// Posicao referente ao codigo no array aCols
Local nPosCod2 := aScan( aHeader, { |x| Alltrim(x[2])=="JC5_TIPBOL" } ) 

If Len(aCols) > 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para verificar se o tipo ja foi informado em outra linha do aCols  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aCols)
		If  !aCols[nInd][Len(aHeader)+1]  
		  
			IIF(aCols[nInd][nPosCod2] == dTipo, nPosCod := nPosCod2, nPosCod := 0) 

			If nPosCod > 0 

					Help(" ",1,"ACAA240_03")
	
					lRet := .f.
			
					Exit
			        
			EndIf
		EndIf
	Next

EndIf

Return ( lRet )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A240Docum ³ Autor ³ Priscila A. Prado     ³ Data ³ 16/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se nao existe outro documento igual     na acols      ³±±
±±³          ³(X3_VALID campo         )									   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A240Docum ()							    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA240		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240Docum()
Local dDoc   := &(ReadVar())	// Valor digitado no campo Documento aCols
Local lRet    := .T. 			// Conteudo de retorno
Local nInd    := 0				// Indexador de laco For/Next  	  
Local nPosCod := 0            	// Posicao referente ao codigo no array aCols
Local nPosCod2 := aScan( aHeader, { |x| Alltrim(x[2])=="JC6_DOC" } ) 

If Len(aCols) > 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Loop para verificar se o documento ja foi informado em outra linha do aCols  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aCols)
		If  !aCols[nInd][Len(aHeader)+1]  
		  
			IIF(aCols[nInd][nPosCod2] == dDoc, nPosCod := nPosCod2, nPosCod := 0) 

			If nPosCod > 0 

					Help(" ",1,"ACAA240_04")
	
					lRet := .f.
			
					Exit
			        
			EndIf
		EndIf
	Next

EndIf

Return ( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WEBGALU  ³ Autor ³ Mauro C. PichiliAni   ³ Data ³ 15/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao faz o cadastramento de dados na tabela JA2.    ³±±
±±³          ³                                                            ³±±       
±±³          ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lRet := WCADALU(cNumRa,aDadosJA2,lInclui,lWeb)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aDadosJA2 = Array multid. de retorno dos dados do aluno    |±±
±±³ 		 ³      1§ Posicao: Nome do campo ( SX3->X3_CAMPO )           ³±±
±±³ 		 ³      2§ Posicao: Conteudo do campo                         ³±±
±±³ 		 ³      3§ Posicao:  X3_CONTEXT                               ³±±
±±³ 		 ³ cNumRa =   Numero do RA do Aluno                           ³±±
±±³ 		 ³ lInclui =   Indicacao do ERP se eh uma inclusao ou nao     ³±±
±±³ 		 ³ lWeb = .T. foi chamada pelo site. .F. foi chamada pelo ERP ³±±
±±³ 		 ³ lRet = .T. cadastrou OK , .F. houve um erro no cadastro    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP e WEB                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WEBGALU(cNumRa,aDadosJA2,lInclui,lWeb)

Local aCep		:= {}
Local aCepCob	:= {}

Local nPEnd		:= aScan( aDadosJA2, { |x| Alltrim(x[1]) == "JA2_END"	} )
Local nPEndCob	:= aScan( aDadosJA2, { |x| Alltrim(x[1]) == "JA2_ENDCOB"} )
Local nPBai		:= aScan( aDadosJA2, { |x| Alltrim(x[1]) == "JA2_BAIRRO"} )
Local nPBaiCob	:= aScan( aDadosJA2, { |x| Alltrim(x[1]) == "JA2_BAICOB"} )

Local cEnd		:= if( nPEnd	> 0, aDadosJA2[ nPEnd	 ][ 2 ], "" )
Local cEndCob	:= if( nPEndCob	> 0, aDadosJA2[ nPEndCob ][ 2 ], "" )
Local cBai		:= if( nPBai	> 0, aDadosJA2[ nPBai	 ][ 2 ], "" )
Local cBaiCob	:= if( nPBaiCob	> 0, aDadosJA2[ nPBaiCob ][ 2 ], "" )
Local cMemo  	:= ""

Local lAppend
Local nErro		:= 0
Local nX
Local lRet		:= .T. // Retorno da funcao
Local lCGC		:= .T.
Local cReturn	:= ""
Local nPos1		:= 0
Local nPos2		:= 0              
Local nInd      := 0
Local cCGC		:= ""

Local cBolsaAnt := ""
Local cVerBolAnt := ""
Local cIndAnt   := ""
Local aArea

Default lWeb    := .F.
Default lInclui := .F.

/* Seleciona a tabela e seta a ordem */
dbSelectArea("JA2")
dbSetOrder(1)

If lWeb

	/* Verifica se o RA existe mesmo */
	If dbSeek(xFilial("JA2")+cNumRa)
	
		/* Checa se pode ser locado o registro */
		If !lInclui
		
		   lCGC := .F.
		   nPos1 := aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CPF" } )
		   If nPos1 > 0
              //lCGC := CGC(cMinhaVar , 'M->cMinhaVar')
              cCGC := aDadosJa2[nPos1][2]
		      lCGC := CGC(cCGC,"M->cCGC")
		   EndIf    
		   If lCGC
		      nPos1		:= aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CEP" } ) 
	 	      nPos2		:= aScan( aDadosJA2, { |x| Alltrim(x[1])=="JA2_CEPCOB" } )
	 	      If nPos1 > 0 .OR. nPos2 > 0
	             If aDadosJa2[nPos1][2] == aDadosJa2[nPos2][2]	 	   
	 	            If nPos1 > 0 .and. nPos2 > 0
		               If nPos1 > 0   
	    	   	          aCep		:= Cep(aDadosJa2[nPos1][2],5)
	    	   	          aCepCob	:= Cep(aDadosJa2[nPos2][2],5)
	    		          If Empty(aCep[3])
                             nErro := 3
                          Else
                             M->JA2_END		:= if( !Empty(aCEP[1]), aCEP[1], cEnd )
                             M->JA2_BAIRRO	:= if( !Empty(aCEP[2]), aCEP[2], cBai )
                             M->JA2_CIDADE	:= aCEP[3]
                             M->JA2_EST		:= aCEP[4]
                             
                             M->JA2_ENDCOB	:= if( !Empty(aCEPCob[1]), aCEPCob[1], cEndCob )
                             M->JA2_BAICOB	:= if( !Empty(aCEPCob[2]), aCEPCob[2], cBaiCob )
                             M->JA2_CIDCOB	:= aCEPCob[3]
                             M->JA2_ESTCOB	:= aCEPCob[4]
                          EndIf   
		                EndIf
		             EndIf   
		          Else
	   		        If nPos1 > 0
                       aCep  := Cep(aDadosJa2[nPos1][2],5)
	   		           If Empty(aCep[3])
	   		              nErro:= 1+nErro
                       Else
                          M->JA2_END	:= if( !Empty(aCEP[1]), aCEP[1], cEnd )
                          M->JA2_BAIRRO	:= if( !Empty(aCEP[2]), aCEP[2], cBai )
                          M->JA2_CIDADE	:= aCEP[3]
                          M->JA2_EST	:= aCEP[4]                    
                       EndIf
	                EndIf
			        If nPos2 > 0   
	    	           aCep  := Cep(aDadosJa2[nPos2][2],5)
				       If Empty(aCep[3])
				          nErro := 2+nErro
                       Else
                          M->JA2_ENDCOB	:= if( !Empty(aCEP[1]), aCEP[1], cEndCob )
                          M->JA2_BAICOB	:= if( !Empty(aCEP[2]), aCEP[2], cBaiCob )
                          M->JA2_CIDCOB	:= aCEP[3]
                          M->JA2_ESTCOB	:= aCEP[4]                    
                       EndIf  
                    EndIf    		          
		         EndIf
		      EndIf
		   EndIf
		   If !lCGC                                          
		      nErro := 4 
		   EndIf   
		   If nErro >0                          
		      If     nErro == 3
		             cReturn := Alltrim(aCep[5])+STR0020 // " - Residencial/Cobranca " 
		      ElseIf nErro == 1
                     cReturn := Alltrim(aCep[5])+STR0021 // " - Residencial " 
              ElseIf nErro == 2
                     cReturn := Alltrim(aCep[5])+STR0022 // " - Cobranca "
              ElseIf nErro == 4
                     cReturn := STR0023 // " CPF Invalido "
              EndIf
              If nErro <> 2 
                 Return cReturn
              EndIf
           EndIf   
		EndIf
		
		If ExistBlock("ACAtAlu1")
			U_ACAtAlu1("JA2")
		EndIf

            RecLock("JA2",.F.)   
		// Executa o code-block de gravacao de campos
		// passando como parametro o array multi-fimensional
		// no formato array[n][1] Nome do CAmpo , [n][2] Conteudo Caracter
		// O Code-block recebe cada linha do array em x , e passa como
		// parametros para a strfieldput() x[1] , x[2]
		aEval( aDadosJA2 , { | x | StrFieldPut( x[1] , x[2] ) } )
	
		If !lInclui
			JA2->JA2_END	:= M->JA2_END
			JA2->JA2_BAIRRO	:= M->JA2_BAIRRO
			JA2->JA2_CIDADE	:= M->JA2_CIDADE
			JA2->JA2_EST	:= M->JA2_EST
			If nErro <> 2   
			   JA2->JA2_ENDCOB	:= M->JA2_ENDCOB
			   JA2->JA2_BAICOB	:= M->JA2_BAICOB
			   JA2->JA2_CIDCOB	:= M->JA2_CIDCOB
			   JA2->JA2_ESTCOB	:= M->JA2_ESTCOB
            EndIf    
        EndIf   
		MsUnLock()

		If ExistBlock("ACAtAlu2")
			U_ACAtAlu2("JA2")
		EndIf

    Endif        
    
Else

	lAppend := .F.
	
	If lInclui .And. !dbSeek(xFilial("JA2")+cNumRa)
		lAppend := .T.
	Else
		If ExistBlock("ACAtAlu1")
			U_ACAtAlu1("JA2")
		EndIf
	Endif	

	RecLock("JA2",lAppend)
		
	For nX := 1 To Len(aDadosJA2)
		
		JA2->JA2_FILIAL := xFilial("JA2")
				
		If aDadosJA2[nX][3] <> "V"
			If aDadosJA2[nX][1] == "JA2_WPSS"
				// Embaralha
				/*
				 Embaralha( cString , nAcao )
				 Se nAcao = 0 , embaralha
				 Se nAcao = 1 , desembaralha
				*/
				FieldPut( FieldPos(aDadosJA2[nX][1]), Embaralha(UPPER(Alltrim(aDadosJA2[nX][2])),0) )
			Else
			    If !Empty(aDadosJA2[nX][2])    
			    	If aDadosJA2[nX][1] == "JA2_INDICA" .AND. aDadosJA2[nX][2] <> JA2->JA2_INDICA .and. !Empty(JA2->JA2_INDICA)
			    		cBolsaAnt  := JA2->JA2_TIPIND
			    		cVerBolAnt := JA2->JA2_VERBOL
			    		cIndAnt    := JA2->JA2_INDICA
			    	Endif
				Endif
				FieldPut( FieldPos(aDadosJA2[nX][1]), aDadosJA2[nX][2] )
			Endif
		Endif
				
	Next nX

	If Empty(JA2->JA2_WPSS)
		JA2->JA2_WPSS := StrZero(Int(Randomize(0, 10^TamSx3("JA2_WPSS")[1])),TamSx3("JA2_WPSS")[1])
	Endif

	If Type("aMemos") == "A"
		For nInd := 1 To Len(aMemos)
			cMemo := aMemos[nInd][2]
			// soh grava se tiver texto no memo
			if !Empty( &cMemo ) .or. !Empty( &(aMemos[nInd,1]) )
				If Empty( &(aMemos[nInd,1]) )
					// inclusao
					MSMM(,TamSx3(aMemos[nInd][2])[1],,&cMemo,1,,,"JA2",aMemos[nInd][1])
				Elseif Empty( &cMemo )
					// exclusao
					MSMM(&(aMemos[nInd,1]),TamSx3(aMemos[nInd][2])[1],,,2,,,"JA2",aMemos[nInd][1])
				Else
					// alteracao
					MSMM(&(aMemos[nInd,1]),TamSx3(aMemos[nInd][2])[1],,&cMemo,1,,,"JA2",aMemos[nInd][1])
				EndIf
			endif
		Next
	EndIf

	If lAppend
		ConfirmSx8()
	Endif	
	
	If JC5->( FieldPos("JC5_VERBOL") ) > 0
	
		If !Empty(cBolsaAnt) //Alterou a bolsa
			JA2->(MsUnLock())
			aArea := JA2->(GetArea())
			JC5->(dbSetOrder(1))//JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_VERBOL
			If JC5->(MsSeek(xFilial("JC5")+cIndAnt+cBolsaAnt+cVerBolAnt))
				JA2->(dbSetOrder(10))//JA2_FILIAL+JA2_INDICA+JA2_TIPIND+JA2_VERBOL
				If !JA2->(MsSeek(xFilial("JA2")+cIndAnt+cBolsaAnt+cVerBolAnt))
					Reclock("JC5",.F.)
					JC5->(dbDelete())
					JC5->(MsUnlock())
				Endif
			Endif
			JA2->(RestArea(aArea))
		Endif
	Endif
	
	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JA2")
	EndIf

Endif
If lWeb
   Return cReturn
Else
   Return lRet
EndIf   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240CPF ³ Autora³ Priscila A. Prado     ³ Data ³ 18/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina permite a verificacao do campo CPF no folder   ³±±
±±³          ³ "Responsavel", para que o campo nao deixe de ser preenchi- ³±±
±±³          ³ do.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240CPF ( Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240CPF()
Local lRet := .T.
Local cCPF := &(ReadVar())

If Empty(cCPF) 					//Verifica se nao esta vazio o CPF do Responsavel.
	Help(" ",1,"ACAA240_13") 	//C.P.F. do responsável inválido, verifique se o mesmo está preenchido corretamente.

	lRet := .F.
	
Endif

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ACA240TOk ³ Autora³ Elizabeth A.E.Tamaoki ³ Data ³ 29/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta rotina verifica se o campo esta em branco ou nao.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ACA240TOk(  Void )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := Retorno da funcao (.T. ou .F.)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240TOk()
Local lRet         := .t.
Local nInd         := 0
Local nA           := 0
Local nPosData1    := 0
Local nPosData2    := 0
Local nMaxDias     := 0
Local nPosCodCid   := 0
Local nDias        := 0
Local cCodGestante := 0
Local dData2       := Ctod("  /  /  ")
Local aColsAntL	   := aClone( aCols )
Local aHeadAnt	   := aClone( aHeader )
Local nAnt		   := n

Local nCols		   := 0   // carlos queiroz
Local aColsAux     := {}  // carlos queiroz
Local aHeaderAux   := {}  // carlos queiroz
Local cTipResp      := ""
Local nPercF       
Local nPercA

Local nPosDtEnc    := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_DTENC" } )
Local nPosEnade    := Ascan( aHeaderF4, { |x| AllTrim(x[2]) == "JBE_ENADE" } )

Local cChvBolsa := ""

If ExistBlock("AC240TOK") .And. !ExecBlock("AC240TOK",.F.,.F.,{aHeaderF2,aColsF2})
	Return .F.
EndIf

if oFolder:nOption == 2
	aCols	:= aClone( aColsF2 )
	aHeader	:= aClone( aHeaderF2 )
	lRet	:= ACA240LOk(2)
endif
if oFolder:nOption == 10
	if !empty(aColsF10)
		aColsAux   := aClone(aCols)
		aHeaderAux := aClone(aHeader)
	
		aCols	:= {}
		aHeader	:= {}
		iF lRet
			aCols	:= aClone( aColsF10 )
			aHeader	:= aClone( aHeaderF10 )
			n       := nLinhaF10
			lRet	:= ACA240LOk(10)        // incluido por carlos queiroz em 12/08/05
		Endif
	endif
		
		aCols	:= {}
		aHeader	:= {}
			
		aCols	:= aClone( aColsAux )
		aHeader	:= aClone( aHeaderAux )
Endif	

IF oFolder:nOption == 8
	aCols	:= aClone( aColsF8 )
	aHeader	:= aClone( aHeaderF8 )

	If lRet .and. Len(aCols) == 1  .and.;
		Empty(GDFieldGet("JES_CODDIS",,.T.) ) .and.;
		Empty(GDFieldGet("JES_CODCUR",,.T.) ) .and.;
		Empty(GDFieldGet("JES_PERLET",,.T.) ) .and.;
		Empty(GDFieldGet("JES_CODHAB",,.T.) ) .and.;
		Empty(GDFieldGet("JES_DTINI",,.T.) ) .and.;
		Empty(GDFieldGet("JES_DTFIM",,.T.) ) .and.;
		Empty(GDFieldGet("JES_CARSEM",,.T.) ) .and.;
		Empty(GDFieldGet("JES_CARGA",,.T.) )

		lRet := .T.
	Else
		For nInd := 1 To Len(aCols)	
			If ( Empty(GDFieldGet("JES_CODDIS",nInd)) .or. Empty(GDFieldGet("JES_CODCUR",nInd)) .or. Empty(GDFieldGet("JES_PERLET",nInd)) .or.;
				Empty(GDFieldGet("JES_DTINI",nInd)) .or. Empty(GDFieldGet("JES_DTFIM",nInd))	) .or.;
				( GDFieldGet("JES_BOLSA",nInd) == "3" .and. Empty(GDFieldGet("JES_VLRAUX",nInd)) )	 .and. !GdDeleted(nInd)
	
				Help(" ",1,"OBRIGAT")
				lRet := .F.
	
	        EndIf
		Next
	EndIf
EndIf

aCols	:= aClone( aColsF1 )
aHeader	:= aClone( aHeaderF1 )
n		:= 1

If	lRet .and.;
 	Empty(GDFieldGet("JC1_TIPO",n) ) .and.;
	Empty(GDFieldGet("JC1_NOME",n) ) .and.;
	Empty(GDFieldGet("JC1_RG"  ,n) ) .and.;
	Empty( GDFieldGet("JC1_CPF",n) ) .and.;
	Len(aCols) == 1

	lRet := .t.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifca se validação do Responsável Financeiro será efetuada³
	//³após a inclusão do cadastro do Aluno.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if MV_ACRESP
		If ((dDatabase - M->JA2_DTNASC) / 365) < 18
			MsgStop(STR0019)
			lRet := .F.
		EndIf
	endif
EndIf

If lRet
	//Valida a pasta "Bolsas"
	aCols	:= aClone( aColsF2 )
	aHeader	:= aClone( aHeaderF2 )
	
	For nInd := 1 to len(aCols)
	
		if !aCols[nInd][Len(aHeader)+1]
			//Verifica se algum campo ficou sem preencher
			If (!Empty(GDFieldGet("JC5_TIPBOL",nInd)) .and. ( Empty(GDFieldGet("JC5_DTVAL1",nInd)) .or. Empty(GDFieldGet("JC5_DTVAL2",nInd)) )) .or.; 
				(Empty(GDFieldGet("JC5_TIPBOL",nInd)) .and. ( !Empty(GDFieldGet("JC5_DTVAL1",nInd)) .or. !Empty(GDFieldGet("JC5_DTVAL2",nInd)) ))
	    	    	Aviso( STR0030, STR0128+STR0008, {"Ok"})	// "Atencao"###"Existe(m) campo(s) em branco na pasta Bolsas"
	    	    	lRet := .F.
	    	    	Exit
		   	endif
	    	
			If JC5->( FieldPos("JC5_VERBOL") ) > 0
				cChvBolsa := xFilial("JC4")+GdFieldGet("JC5_TIPBOL",nInd)+GdFieldGet("JC5_VERBOL",nInd)
			Else
				cChvBolsa := xFilial("JC4")+GdFieldGet("JC5_TIPBOL",nInd)
			EndIf
			If Posicione("JC4",1,cChvBolsa,"JC4_TPCONV") == "2" //2=Bolsa tipo Empresa
				//Ponto de Entrada para tratar validacao quando a Bolsa cadastrada p/ o aluno for do tipo Empresa
				if ExistBlock("A240VBOEM")
					lRet := ExecBlock("A240VBOEM",.F.,.F.,{aHeaderF2,aCols,nInd})
					Exit
				else
					if Empty(GdFieldGet("JC5_CLIENT")) //Verifica se o Cliente/Empresa foi informado
						Aviso( STR0030, STR0116, {"Ok"})	// "Atencao" - "Para Bolsa tipo Empresa é obrigatório o preenchimento do campo Cliente."
						lRet := .F.
						Exit
					endif
				endif
			Endif
		
		endif
	Next

EndIf

If lRet
	//Valida a pasta "Responsaveis"
	aCols	:= aClone( aColsF1 )
	aHeader	:= aClone( aHeaderF1 )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄP¿
	//³Verifica somatória de percentuais - Responsáveis Financeiros / Ambos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄPÙ
	nPercF := 0      
	nPercA := 0
	
	For nInd := 1 to len(aCols)
		if !GdDeleted(nInd) .and. !Empty(GDFieldGet("JC1_PERC",nInd))
			cTipResp := GDFieldGet("JC1_TIPO",nInd)
			if cTipResp == "2" // Responsável Financeiro
				nPercF += GDFieldGet("JC1_PERC",nInd)
			elseif cTipResp == "3"
				nPercA += GDFieldGet("JC1_PERC",nInd) // Ambos
			endif
		endif
	next nInd
	
	if nPercF <> 0 .and. nPercF > 100.00
		Aviso(STR0047,STR0062,{"OK"})  // "Problema" ### "Somatoria dos percentuais cadastrados como Ambos ultrapassa 100% => valor "
		lRet := .F.
	endif
	
	if nPercA <> 0 .and. nPercA > 100.00
		Aviso(STR0047,STR0063 + Alltrim(Str(nPercA)),{"OK"}) 
		lRet := .F.
	endif
	
	If nPercF + nPercA > 100.00
			Aviso(STR0047,STR0070,{ "Ok" } )
		lRet := .F.
	endif
	nInd := 0
	
	For nInd := 1 To Len(aCols)		
			
		If	!GdDeleted(nInd) .and.;
			( !Empty(GDFieldGet("JC1_TIPO",nInd)) .or. !Empty(GDFieldGet("JC1_NOME",nInd)) .or. !Empty(GDFieldGet("JC1_RG",nInd)) .or. !Empty(GDFieldGet("JC1_CPF",nInd)) ) .and.; 
			( Empty(GDFieldGet("JC1_TIPO",nInd)) .or. Empty(GDFieldGet("JC1_NOME",nInd)) .or. Empty(GDFieldGet("JC1_RG",nInd)) .or. Empty(GDFieldGet("JC1_CPF",nInd)) )
			
			Aviso( STR0030, STR0128+STR0007, {"Ok"})	// "Atencao"###"Existe(m) campo(s) em branco na pasta Responsáveis"
			lRet := .f.
			Exit
		EndIf
			
	Next
    For nInd := 1 To Len(aCols)		
		If lRet .AND. GDFieldGet("JC1_TIPO",nInd) $ "2/3" .AND. GDFieldGet("JC1_PERC",nInd) == 0
			Alert(STR0125)      
   			lRet := .F.
   			Exit
		Endif												
	Next

EndIf

If lRet .And. !Empty(aColsF5)
	nPosData1    := Ascan(aHeaderF5, { |x| x[2] == "JCM_DATA1"  })
	nPosData2    := Ascan(aHeaderF5, { |x| x[2] == "JCM_DATA2"  })
	nPosCodCid   := Ascan(aHeaderF5, { |x| x[2] == "JCM_CODCID" })
	cCodGestante := RTrim(GetMv("MV_ACCODGE"))

	For nA := 1 To Len(aColsF5)
		If aColsF5[nA][Len(aHeaderF5) + 1] .Or. Empty(aColsF5[nA][nPosCodCid])
			Loop
		EndIf

		/*
		If aColsF5[nA][nPosData1] < M->JA2_DATA
			Help(" ",1,"ACAA240_12")  // Data inferior a data de Matricula do aluno.
			lRet := .F.
			Exit
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se as datas estao corretas (data 1 menor ou igual que a data 2).³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aColsF5[nA][nPosData1] <= dData2 .Or. aColsF5[nA][nPosData2] < aColsF5[nA][nPosData1]
			MsgStop(STR0018)
			lRet := .f.
			Exit
		EndIf
		*/
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o periodo de Regime Domiciliar e valido.                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nMaxDias := Iif(RTrim(aColsF5[nA][nPosCodCid]) $ cCodGestante, GetMv("MV_ACGESTA"), GetMv("MV_ACDOENC"))
		nDias    := aColsF5[nA][nPosData2] - aColsF5[nA][nPosData1]

		If nDias > nMaxDias
			MsgStop(STR0028 + Str(nMaxDias,3) + STR0029)

			lRet := .f.

			Exit
		EndIf

		// dData2 := aColsF5[nA][nPosData2]
	Next nA
EndIf

If lEnade
	aHeader := aClone(aHeaderF4)
	aCols   := aClone(aColsF4)  
	For nA := 1 To Len(aCols) //Folder Cursos
		If !Empty(aCols[nA, nPosDtEnc]) .And. Empty(aCols[nA, nPosEnade])
			MsgAlert(STR0109) //Informe a situação do aluno para o ENADE
			lValid	:= .F.
			lRet	:= .F.
			Exit
		Elseif Empty(aCols[nA, nPosDtEnc]) .And. !Empty(aCols[nA, nPosEnade])
			MsgAlert(STR0110) //Informe a data do ENADE
			lValid	:= .F.
			lRet	:= .F.
			Exit			
		Endif
	Next nInd
Endif

If lRet 
	A240BolsaRet()
EndIf

if !lRet
	aCols	:= aClone( aColsAntL )
	aHeader	:= aClone( aHeadAnt )
	n		:= nAnt
endif

Return(lRet)		

/*
Funcao		StrFieldPut(cCampo,cValor)
Autor		Julio Wittwer
Data 		03/04/2002
Descricao	Grava conteudo caraccter em campo passado como parametro
realizando a conversão do dado caracter para o tipo do campo que está
sendo atualizado. 
Retorno     Retorna .T. caso tenha achado o campo e feito a  atualização
*/
Function StrFieldPut(cCampo,cValor)
Local nCampo := fieldpos(cCampo)
Local cTipo  , xValue := NIL
IF nCampo>0
	cTipo := valtype(fieldget(nCampo))
	If cTipo$"CM"
		xValue := cValor
	ElseIf cTipo="N"
		xValue := val(cValor)
	ElseIf cTipo="D" 
		xValue := ctod(cValor)
	ElseIf cTipo="L"
		xValue := (cValor==".T.")
	Endif
	FieldPut(nCampo,xValue)
Endif
Return (nCampo>0)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Aca240Leg ºAutor  ³ Marcos Cesar       º Data ³  11/04/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Legenda da ACmBrowse do cadastro de alunos.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Acaa240                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Leg()

Local aLegenda	:= {{ "BR_VERDE"   , STR0010 },;  // "Aluno Provisorio"
					{ "BR_VERMELHO", STR0011 },;  // "Aluno Efetivo"
					{ "BR_AZUL"    , STR0051 } }  // "Aluno Arquivado"

BrwLegenda(STR0014,STR0009,aLegenda)  // "Alunos" , "Legenda"

Return .T.
          

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³A240Regime³ Autor ³ Priscila A. Prado     ³ Data ³ 31/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se o perido do Regime Domiciliar eh superior a data   ³±±
±±³          ³de matricula do aluno (X3_VALID campo         )			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³A240Regime()	   						    				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA240		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240Regime()

Local cCampo := ReadVar()
Local dData  := &(ReadVar()) // Valor digitado no campo Data1 ou Data2 do Regime domiciliar
Local lRet   := .T.          // Conteudo de retorno

If cCampo <> "M->JCM_CODCID" .And. dData < M->JA2_DATA

	Aviso( STR0030, STR0031, {"Ok"} )

	lRet := .F.

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o ponto de entrada, caso exista.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. !aCols[n][Len(aHeader) + 1] .And. ExistBlock("Acaa240A")
	lRet := ExecBlock("Acaa240A",.f.,.f.)
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Aca240Del³ Autor ³ Marcos Cesar          ³ Data ³ 09/07/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o tempo maximo do Regime Domiciliar sera ultra- ³±±
±±³          ³ passado caso o usuario esteja desmarcando uma linha excluida³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Aca240Del()	   						    			       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa240		    										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca240Del()

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa o ponto de entrada, caso exista.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExecHelp
	If ExistBlock("Acaa240A")
		lRet := ExecBlock("Acaa240A",.f.,.f.)
	EndIf

	lExecHelp := .F.
Else
	lExecHelp := .T.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac240PMax ³ Autor ³ Rafael Rodrigues      ³ Data ³ 05/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Percentual maximo de bolsa, de acordo com o tipo ³±±
±±³          ³ de bolsa selecionado.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240PMax( cBolsa, cCurso, cNumRA, cVersao )
local nRet		:= 0
Local cChave    := ""

default cBolsa	:= Space( TamSX3("JC5_TIPBOL")[1] )
default cCurso	:= Space( TamSX3("JC5_CURSO")[1] )
default cNumRA	:= Space( TamSX3("JA2_NUMRA")[1] )
default cVersao	:= If (JC5->( FieldPos("JC5_VERBOL") ) > 0, Space( TamSX3("JC5_VERBOL")[1] ), "")


If JC4->( FieldPos("JC4_VERSAO") ) > 0
	JC4->( dbSetOrder(3) )  // filial + ativo + codigo                       
	JC4->( dbSeek( xFilial("JC4")+"1" + cBolsa  ) )
Else
	JC4->( dbSetOrder(1) )
	JC4->( dbSeek( xFilial("JC4")+cBolsa ) )
Endif

if JC4->JC4_CONVEN <> "1"
	If InAddLine()
		nRet := 0
	Else
		nRet := JC4->JC4_PERMAX
	Endif
else

	JBE->( dbSetOrder(3) )
	JBE->( dbSeek(xFilial("JBE")+"1"+cNumRA+cCurso) )

	cCurso := Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_CURSO")

	JDD->( dbSetOrder(2) )

	If JDD->( FieldPos("JDD_VERSAO") ) > 0
		cChave := xFilial("JDD")+cBolsa+cVersao+cCurso
		JDD->( dbSeek( cChave ) )
		while JDD->( !eof() ) .and. JDD->(JDD_FILIAL+JDD_COD+JDD_VERSAO+JDD_CURSO) == cChave
		
			if JBE->JBE_PERLET >= JDD->JDD_PERIO1 .and. JBE->JBE_PERLET <= JDD->JDD_PERIO2
				nRet := JDD->JDD_PERMAX
				exit
			endif
	
			JDD->( dbSkip() )
	
		end
	Else
		cChave := xFilial("JDD")+cBolsa+cCurso
		JDD->( dbSeek( cChave ) )
		while JDD->( !eof() ) .and. JDD->(JDD_FILIAL+JDD_COD+JDD_CURSO) == cChave
		
			if JBE->JBE_PERLET >= JDD->JDD_PERIO1 .and. JBE->JBE_PERLET <= JDD->JDD_PERIO2
				nRet := JDD->JDD_PERMAX
				exit
			endif
	
			JDD->( dbSkip() )
	
		end
	
	Endif
	
endif

Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac240TBol ³ Autor ³ Rafael Rodrigues      ³ Data ³ 06/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o tipo de bolsa selecionada, e zera a coluna curso  ³±±
±±³          ³ colunas de datas, cliente, loja e Matricula.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240TBol()
   
Local cCodBolsa := &(ReadVar())

if cCodBolsa <> GDFieldGet("JC5_TIPBOL")

	GDFieldPut("JC5_CURSO" , Criavar("JC5_CURSO" ))
	GDFieldPut("JC5_DCURSO", Criavar("JC5_DCURSO"))
	GDFieldPut("JC5_DTVAL1", Criavar("JC5_DTVAL1"))
	GDFieldPut("JC5_DTVAL2", Criavar("JC5_DTVAL2"))
	GDFieldPut("JC5_CLIENT", Criavar("JC5_CLIENT"))
	GDFieldPut("JC5_LOJA"  ,  Criavar("JC5_LOJA"  ))
	GDFieldPut("JC5_MATR"  ,  Criavar("JC5_MATR"  ))

	If (JC5->( FieldPos("JC5_NRLOTE") ) > 0, GDFieldPut("JC5_NRLOTE", Criavar("JC5_NRLOTE")), Nil)
	If (JC5->( FieldPos("JC5_STALOT") ) > 0, GDFieldPut("JC5_STALOT", ""), Nil)
	If (JC5->( FieldPos("JC5_VLRMIN") ) > 0, GDFieldPut("JC5_VLRMIN", 0), Nil)
	If (JC5->( FieldPos("JC5_VLRRES") ) > 0, GDFieldPut("JC5_VLRRES", 0), Nil)                    

	If (JC5->( FieldPos("JC5_TIPDES") ) > 0, GDFieldPut("JC5_TIPDES", Criavar("JC5_TIPDES")), Nil)
	If (JC5->( FieldPos("JC5_DTIPDE") ) > 0, GDFieldPut("JC5_DTIPDE", ""), Nil)
	If (JC5->( FieldPos("JC5_DTLIB")  ) > 0, GDFieldPut("JC5_DTLIB" , Criavar("JC5_DTLIB")), Nil)
	If (JC5->( FieldPos("JC5_CHAPA")  ) > 0, GDFieldPut("JC5_CHAPA" , Criavar("JC5_CHAPA")), Nil)
	If (JC5->( FieldPos("JC5_CHAIND") ) > 0, GDFieldPut("JC5_CHAIND", Criavar("JC5_CHAIND")),Nil)
	If (JC5->( GDFieldPos("JC5_CONCOM") ) > 0, GDFieldPut("JC5_CONCOM", Posicione("JC4",1,xFilial("JC4")+cCodBolsa,"JC4_CONCOM")),Nil)
	If (JC5->( FieldPos("JC5_DOADOR") ) > 0, GDFieldPut("JC5_DOADOR", Criavar("JC5_DOADOR")),Nil)
                 
endif

if TCCanOpen(RetSqlName("JJG")) .and. TCCanOpen(RetSqlName("JJH"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a concessao da bolsa esta em dia ou atrasada. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( GDFieldGet("JC5_TIPBOL") )
	
		JJH->( dbSetOrder(2) )
			
		If JJH->( MsSeek( xFilial("JJH") + cCodBolsa ) )
		
			JJG->( dbSetOrder(1) )
			JJG->( MsSeek( xFilial("JJG") + JJH->JJH_CODIGO ) )
			
			lOk := (JJG->JJG_DATAI <= dDataBase .And. JJG->JJG_DATAF >= dDataBase)
				
			If !lOk
				// Atencao ### "Esta bolsa de estudos será concedida fora do período do seu calêndário. O status será gravado como Concessão Atrasada."
				Aviso(STR0030, STR0104, {"Ok"} )
				If JC5->( FieldPos("JC5_CONCEC") ) > 0
					GDFieldPut("JC5_CONCEC","2")
				EndIf
			EndIf
			
		EndIf
	
	EndIf

endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac240Cur  ³ Autor ³ Rafael Rodrigues      ³ Data ³ 06/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When do campo JC5_CURSO.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240Cur()
local lRet := .F. 

If JC5->( FieldPos("JC5_VERBOL") ) > 0
	JC4->( dbSetOrder(1) )
	JC4->( dbSeek(xFilial("JC4")+GDFieldGet("JC5_TIPBOL")+GDFieldGet("JC5_VERBOL")))
	
	if JC4->JC4_CONVEN == "1"
	
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek(xFilial("JAH")+M->JC5_CURSO) )
	
		JDD->( dbSetOrder(2) )
		JDD->( dbSeek(xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+GDFieldGet("JC5_VERBOL")+JAH->JAH_CURSO))          
		
		JBE->( dbSetOrder(3) )
		JBE->( dbSeek(xFilial("JBE")+"1"+M->JA2_NUMRA+M->JC5_CURSO))
			
		do while JDD->(!eof() .and. xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+GDFieldGet("JC5_VERBOL")+JAH->JAH_CURSO == JDD_FILIAL + JDD_COD + JDD_VERSAO + JDD_CURSO)
			if JBE->JBE_PERLET >= JDD->JDD_PERIO1 .and. JBE->JBE_PERLET <= JDD->JDD_PERIO2 .and. JAH->JAH_TURNO == JDD->JDD_TURNO .and. JAH->JAH_UNIDAD == JDD->JDD_UNIDAD
		   		GDFieldPut("JC5_DTVAL1", JC4->JC4_VIGEN1)
		   		GDFieldPut("JC5_DTVAL2", JC4->JC4_VIGEN2)  
		   		GDFieldPut("JC5_PERBOL", JDD->JDD_PERMAX)
		   		lRet := .T.
		   		Exit
			endif
			JDD->(dbskip())
		enddo
	Else
		lRet := .T.
	endif      
Else

	JC4->( dbSetOrder(1) )
	JC4->( dbSeek(xFilial("JC4")+GDFieldGet("JC5_TIPBOL")))
	
	if JC4->JC4_CONVEN == "1"
	
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek(xFilial("JAH")+M->JC5_CURSO) )
	
		JDD->( dbSetOrder(2) )
		JDD->( dbSeek(xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+JAH->JAH_CURSO))          
		
		JBE->( dbSetOrder(3) )
		JBE->( dbSeek(xFilial("JBE")+"1"+M->JA2_NUMRA+M->JC5_CURSO))
			
		do while JDD->(!eof() .and. xFilial("JDD")+GDFieldGet("JC5_TIPBOL")+JAH->JAH_CURSO == JDD_FILIAL + JDD_COD + JDD_CURSO)
			if JBE->JBE_PERLET >= JDD->JDD_PERIO1 .and. JBE->JBE_PERLET <= JDD->JDD_PERIO2 .and. JAH->JAH_TURNO == JDD->JDD_TURNO .and. JAH->JAH_UNIDAD == JDD->JDD_UNIDAD
		   		GDFieldPut("JC5_DTVAL1", JC4->JC4_VIGEN1)
		   		GDFieldPut("JC5_DTVAL2", JC4->JC4_VIGEN2)  
		   		GDFieldPut("JC5_PERBOL", JDD->JDD_PERMAX)
		   		lRet := .T.
		   		Exit
			endif
			JDD->(dbskip())
		enddo
	Else
		lRet := .T.
	endif      
Endif
	
if lRet == .F.    
	// Problema ### Curso não cadastrado para a bolsa definida.
	Aviso( STR0024, STR0054, {"Ok"} ) //"Problema" ### "Curso näo cadastrado para a bolsa definida."
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac240WCur ³ Autor ³ Rafael Rodrigues      ³ Data ³ 06/09/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When do campo JC5_CURSO.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240WCur()
Return !Empty( GdFieldGet("JC5_TIPBOL") )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240AtivoºAutor  ³Edney Souza         º Data ³  08/19/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Informa o status do campo JBE_ATIVO daquela linha do acols º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Aba Cursos do cadastro de Alunos                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC240Ativo
Return aCols[n,GDFieldPos("JBE_ATIVO")]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240ENC  ºAutor  ³Edney Souza         º Data ³  08/20/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Informa o status do campo JAF_PROVAO daquele curso no acolsº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Aba Cursos do cadastro de Alunos                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC240ENC
Return Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+aCols[n,GDFieldPos("JBE_CODCUR")],"JAH_CURSO")+JAH->JAH_VERSAO,"JAF_PROVAO")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ACA240SXB ³ Autor ³ Cesar Eduardo Valadao ³ Data ³18/03/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Funcao da Consulta Analitica do SXB                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Chamada pelo SXB Tipo 8                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA240SXB
Private nLinhaF1	:= 1
Private nLinhaF2	:= 1
Private nLinhaF3	:= 1 
Private nLinhaF4	:= 1 
Private nLinhaF5	:= 1 
Private nLinhaF9	:= 1 
Private nLinhaF7	:= 1 
Private nLinhaF8	:= 1 

ACA240Man("JA2", JA2->(Recno()), 2)
Return(NIL)     
/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACA240Mem³ Autor ³ Denis D. Almeida      ³ Data ³ 05/11/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera o aCols com todos os Membros Cadastrados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ACA240Mem()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lMem = Determina que a rotina foi chamada a partir da     ³±±
±±³          ³        validacao do campo JA2_CODFAM                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ Gestão Educacional                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador³ Data     ³ BOPS ³  Motivo da Alteracao                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando A ³07/08/07  ³127497³Alteraçao feita para caso já haja dados ³±±
±±³           ³          ³      ³dos responsaveis do aluno na alteração  ³±±
±±³           ³          ³      ³mante-los.								 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACA240Mem(lMem)

Local lRet       := .T.  // Conteudo de retorno
Local nInd       := 0
Local aArea      := GetArea()
Local nPosNomMem := Ascan( aHeaderF8, { | x | AllTrim(x[2]) == "JHP_NOMMEM" } )
Local nPosNomRes := Ascan( aHeaderF1, { | x | AllTrim(x[2]) == "JC1_NOME"   } )
Local nPosItemR  := aScan( aHeaderF1, { | x | Alltrim(x[2]) == "JC1_ITEM"   } )
Local nPosPerRes := aScan( aHeaderF1, { | x | Alltrim(x[2]) == "JC1_PERC"   } )
Local nPosCodMem := aScan( aHeaderF1, { | x | Alltrim(x[2]) == "JC1_CODMEM" } )
Local aRespons   := {}
Local i          := 0
Local cItem      := 0
Local nX         := 0
Local cPai
Local cMae
Local aBkpColsF1 := aClone( aColsF1 )   
Local lAcoVazio := .F.           // informa se o Acols está vazio para ser preenchido

if Empty( M->JA2_CODFAM ) .or. Empty( M->JA2_CODMEM )
	Return .T.
endif

If lMem
	If (Inclui .or. Altera) .AND. (Len(aColsF1)== 1  .AND. Empty(aColsF1[1][3]) )
		aColsF1  := {}   
		lAcoVazio := .T.
	EndIf
	If lAcoVazio
		dbSelectArea("JHP")
		
		cItem2 := Repl("0",TamSx3("JC1_ITEM")[1])
		
		JHP->( dbSetOrder(1) )
		if JHP->( dbSeek( xFilial("JHP")+M->JA2_CODFAM+M->JA2_CODMEM ) )
			cPai	:= JHP->JHP_ITPAI
			cMae	:= JHP->JHP_ITMAE
			
			if !Empty( cPai )
				JHP->( dbSeek( xFilial("JHP")+M->JA2_CODFAM+cPai ) )
		
				if aScan( aColsF1, {|x| Alltrim(x[nPosNomRes]) == Alltrim(JHP->JHP_NOMMEM)  } ) == 0
					aAdd(aColsF1, Array( Len(aHeaderF1)+1 ) )
			
					For nInd:=1 to Len(aHeaderF1)
						cCampo := Alltrim( aHeaderF1[nInd,2] )
						
						If cCampo == "JC1_ITEM"
							cItem2  := SomaIt(cItem2)
							aColsF1[Len(aColsF1)][nPosItemR] := cItem2
						ElseIf cCampo == "JC1_NOME"
							aColsF1[Len(aColsF1)][nPosNomRes] := JHP->JHP_NOMMEM
						ElseIf cCampo == "JC1_PERC"
							aColsF1[Len(aColsF1)][nPosPerRes] := if( Empty(cMae), 100, 50 )
						ElseIf cCampo == "JC1_CODMEM"
							aColsF1[Len(aColsF1)][nPosCodMem] := JHP->JHP_ITEM
						ElseIf JHP->( FieldPos( StrTran( cCampo, "JC1_", "JHP_" ) ) ) > 0
							aColsF1[Len(aColsF1)][nInd] := JHP->( FieldGet( FieldPos( StrTran( cCampo, "JC1_", "JHP_" ) ) ) )
						Else
							aColsF1[Len(aColsF1)][nInd] := JC1->(CriaVar(cCampo))
						Endif
					Next nInd
				
					aColsF1[Len(aColsF1)][len(aHeaderF1)+1] := .F.
				endif
			endif
	
			if !Empty( cMae )
				JHP->( dbSeek( xFilial("JHP")+M->JA2_CODFAM+cMae ) )
		
				if aScan( aColsF1, {|x| Alltrim(x[nPosNomRes]) == Alltrim(JHP->JHP_NOMMEM)  } ) == 0
					aAdd(aColsF1, Array( Len(aHeaderF1)+1 ) )
			
					For nInd:=1 to Len(aHeaderF1)
						cCampo := Alltrim( aHeaderF1[nInd,2] )
						
						If cCampo == "JC1_ITEM"
							cItem2  := SomaIt(cItem2)
							aColsF1[Len(aColsF1)][nPosItemR] := cItem2
						ElseIf cCampo == "JC1_NOME"
							aColsF1[Len(aColsF1)][nPosNomRes] := JHP->JHP_NOMMEM
						ElseIf cCampo == "JC1_PERC"
							aColsF1[Len(aColsF1)][nPosPerRes] := if( Empty(cPai), 100, 50 )
						ElseIf cCampo == "JC1_CODMEM"
							aColsF1[Len(aColsF1)][nPosCodMem] := JHP->JHP_ITEM
						ElseIf JHP->( FieldPos( StrTran( cCampo, "JC1_", "JHP_" ) ) ) > 0
							aColsF1[Len(aColsF1)][nInd] := JHP->( FieldGet( FieldPos( StrTran( cCampo, "JC1_", "JHP_" ) ) ) )
						Else
							aColsF1[Len(aColsF1)][nInd] := JC1->(CriaVar(cCampo))
						Endif
					Next nInd
				
					aColsF1[Len(aColsF1)][len(aHeaderF1)+1] := .F.
				endif
			endif
			
			JHP->( dbSkip() )
		endif
	 Endif
	dbSelectArea("JC1")
	dbSetOrder(1)

	if Empty( aColsF1 )
		aColsF1 := aClone( aBkpColsF1 )
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os objetos.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aCols 		:= aClone(aColsF1)
	aHeader		:= aClone(aHeaderF1)
	n 			:= nLinhaF1
	oGetF1:oBrowse:lDisablePaint := .F.
	oGetF1:ForceRefresh()
EndIf

RestArea( aArea )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Flavia Monzano      º Data ³ 29/03/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que adiciona condicoes nos gatilhos para  		  º±±
±±º			 | preenchimento do Endereco de Cobranca.                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA240                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local aArea      :=  GetArea()
Local cUniqJC5   := ""
Local cReservx   := '’À'
Local nTam       := 0
Local cRelac     := 'CTOD("")'


SX7->( dbSetOrder(1) )
SX3->( dbSetOrder(2) )
                       
If SX3->(dbSeek("JAH_DESC"))
	nTam := SX3->X3_TAMANHO
 	If SX3->(dbSeek("JBE_DCURSO"))
		RECLOCK( "SX3", .F.)
  		SX3->X3_TAMANHO := nTam
		SX3->( MsUnlock() )
   EndIf    
EndIf

IF SX3->(dbSeek("JA2_PROFIS"))                       
	RECLOCK( "SX3", .F.)
    
    IF Alltrim(SX3->X3_RESERV)  !=  cReservx
		SX3->X3_RESERV  := cReservx
    ENDIF                        
    
    SX3->( MsUnlock() )
    
ENDIF

If SX3->(DbSeek("JC5_CURSO ")) .AND. AllTrim(SX3->X3_VALID) <> "A240ExitJBE(M->JC5_CURSO) .and. Ac240Cur()"
	RecLock("SX3",.F.)
	SX3->X3_VALID := "A240ExitJBE(M->JC5_CURSO) .and. Ac240Cur()"
	SX3->( msUnlock() )
EndIf        

IF SX3->(DBSeek("JA2_CPF   ")) .and. AllTrim(X3_RESERV) <> "’A"
	RecLock("SX3",.F.)
	SX3->X3_RESERV := "’A" // X3_RESERV editavel
	SX3->X3_OBRIGAT := "€"  // opcao obrigatorio marcado
	SX3->( msUnlock() )	
EndIF

if SX3->( dbSeek("JC5_CLIENT") .and. Upper(Alltrim(X3_VALID)) <> Upper(Alltrim('ExistCpo("SA1",M->JC5_CLIENT,1) .And. If(ALTERA,A240CodCli(M->JC5_CLIENT),.T.)')) )
	RecLock("SX3",.F.)
	SX3->X3_VALID	:= 'ExistCpo("SA1",M->JC5_CLIENT,1) .And. If(ALTERA,A240CodCli(M->JC5_CLIENT),.T.)'
	SX3->X3_TRIGGER	:= "S"
	SX3->( msUnlock() )
	
	if SX3->( dbSeek("JC5_LOJA") ) .and. Upper(Alltrim(X3_VALID)) <> 'ExistCpo("SA1",GDFieldGet("JC5_CLIENT")+M->JC5_LOJA,1)'
		RecLock("SX3",.F.)
		SX3->X3_VALID	:= 'ExistCpo("SA1",GDFieldGet("JC5_CLIENT")+M->JC5_LOJA,1)'
		SX3->X3_F3		:= "SA1"
		SX3->( msUnlock() )
	endif
	
	
	if SX7->( !dbSeek("JC5_CLIENT"+"001") )
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "JC5_CLIENT"
		SX7->X7_SEQUENC	:= "001"
		SX7->X7_REGRA	:= "SA1->A1_LOJA"
		SX7->X7_CDOMIN	:= "JC5_LOJA"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "S"
		SX7->X7_ALIAS	:= "SA1"
		SX7->X7_ORDEM	:= 1
		SX7->X7_CHAVE	:= 'xFilial("SA1")+M->JC5_CLIENT'
		SX7->X7_PROPRI	:= "S"
		SX7->( msUnlock() )
	endif	
	
	if JA2->( FieldPos("JA2_CODFAM") ) > 0
		if SX3->( dbSeek( "JC1_CLIENT" ) .and. X3_TRIGGER <> "S" )
			RecLock("SX3",.F.)
			SX3->X3_TRIGGER	:= "S"
			SX3->( msUnlock() )
		endif
	endif

	if SX3->( dbSeek( "JBE_DTPTRA" ) .and. Alltrim(X3_RELACAO) <> 'if(Inclui,"",Tabela("FL",JBE->JBE_TPTRAN,.F.))' )
		RecLock( "SX3", .F. )
		SX3->X3_RELACAO := 'if(Inclui,"",Tabela("FL",JBE->JBE_TPTRAN,.F.))'
		SX3->X3_INIBRW	:= 'Tabela("FL",JBE->JBE_TPTRAN,.F.)'
		SX3->( msUnlock() )
	endif

	
	if SX7->( dbseek( "JA2_NUMEND" +  "001" ) ) .and. SX7->X7_CONDIC <> "M->JA2_END == M->JA2_ENDCOB"
		RecLock( "SX7", .F. )
	   	SX7->X7_CONDIC := "M->JA2_END == M->JA2_ENDCOB"                             		   	
		MsUnlock()                	 
	endif 
	
	if SX3->( dbSeek( "JA2_TIPDEF" ) )	
	 	if AllTrim(SX3->X3_VALID) <> 'Pertence("1234")'
			RecLock( "SX3", .F. )
			Replace SX3->X3_VALID With 'Pertence("1234")'
	 		MsUnlock()                	
	 	endif
	 	     
	 	if AllTrim(SX3->X3_CBOX) <> '1=Visual;2=Auditiva;3=Fisico;4=Nenhum'
			RecLock( "SX3", .F. )
			Replace SX3->X3_CBOX With '1=Visual;2=Auditiva;3=Fisico;4=Nenhum'
	 		MsUnlock()                	
	 	endif
	
	 	if AllTrim(SX3->X3_RELACAO) <> '"4"'
			RecLock( "SX3", .F. )
			Replace SX3->X3_RELACAO With '"4"'
	 		MsUnlock()                	
	 	endif 	                 
	endif
endif
if SX7->( dbseek( "JA2_CODMEM" +  "014" ) ) 
  	Reclock("SX7",.F.)  
Else
   	Reclock("SX7",.T.)
EndIf
SX7->X7_CAMPO	:=	"JA2_CODMEM"
SX7->X7_SEQUENC	:=	"014"
SX7->X7_CDOMIN	:=	"JA2_DTNASC"
SX7->X7_TIPO	:=  "P"
SX7->X7_REGRA   :=  'JHP->JHP_DTNASC'
SX7->X7_SEEK 	:=  "N"
SX7->( msUnlock() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ@¿
//³Verifica e atualiza se necessario os indices JC5_UNQ³
// FABIO PEREIRA RIBEIRO 					06/03/2006
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ@Ù

SX2->( dbSetOrder(1) )
if SX2->( dbSeek("JC5") ) .AND. SX2->X2_UNICO <> 'JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_ITEM+JC5_DTVAL1+JC5_DTVAL2'    
	Reclock("SX2",.F.)
	SX2->X2_UNICO := 'JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_ITEM+JC5_DTVAL1+JC5_DTVAL2'    
	SX2->( MSUnlock() )
	cUniqJC5 := Alltrim(SX2->X2_UNICO)
endif
if Select( "JC5" ) > 0
	JC5->( dbCloseArea() )
endif     

SX3->( dbSetOrder(2) )
If SX3->(dbSeek("JC5_DTVAL1")) .AND. SX3->X3_RELACAO != cRelac
   RecLock("SX3",.F.)
   SX3->X3_RELACAO := cRelac
   SX3->(MsUnlock())
Endif

If SX3->(dbSeek("JC5_DTVAL2")) .AND. SX3->X3_RELACAO != cRelac
   RecLock("SX3",.F.)
   SX3->X3_RELACAO := cRelac
   SX3->(MsUnlock())
Endif

If SX3->(dbSeek("JC1_EST")) .AND. !Alltrim(SX3->X3_PICTURE) == "@!"
   RecLock("SX3",.F.)
   SX3->X3_PICTURE := "@!"  
   SX3->(MsUnlock())
Endif

If SX3->(dbSeek("JC1_CEP")) .AND. SX3->X3_TRIGGER <> "S" 
   RecLock("SX3",.F.)
   SX3->X3_TRIGGER := "S"
   SX3->(MsUnlock())
Endif


if ! SX7->( dbSeek("JC1_CEP   "+"001") )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO	:= "JC1_CEP   "
	SX7->X7_SEQUENC	:= "001"
	SX7->X7_REGRA	:= "JC2->JC2_LOGRAD"
	SX7->X7_CDOMIN	:= "JC1_END"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->( msUnlock() )
endif	

if ! SX7->( dbSeek("JC1_CEP   "+"002") )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO	:= "JC1_CEP   "
	SX7->X7_SEQUENC	:= "002"
	SX7->X7_REGRA	:= "JC2->JC2_BAIRRO"
	SX7->X7_CDOMIN	:= "JC1_BAIRRO"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->( msUnlock() )
endif	

if ! SX7->( dbSeek("JC1_CEP   "+"003") )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO	:= "JC1_CEP   "
	SX7->X7_SEQUENC	:= "003"
	SX7->X7_REGRA	:= "JC2->JC2_CIDADE"
	SX7->X7_CDOMIN	:= "JC1_CIDADE"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->( msUnlock() )
endif	

if ! SX7->( dbSeek("JC1_CEP   "+"004") )
	RecLock("SX7",.T.)
	SX7->X7_CAMPO	:= "JC1_CEP   "
	SX7->X7_SEQUENC	:= "004"
	SX7->X7_REGRA	:= "JC2->JC2_ESTADO"
	SX7->X7_CDOMIN	:= "JC1_EST"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:= "N"
	SX7->X7_PROPRI	:= "S"
	SX7->( msUnlock() )
endif
             
dbSelectArea("SX7")
dbSetOrder(1)
SX7->( dbseek("JA2_CEP")) 

If ALLTRIM(SX7->X7_CDOMIN) == "JA2_END"
	While ALLTRIM(SX7->X7_CAMPO) == "JA2_CEP" .AND. ALLTRIM(SX7->X7_SEQUENC) <> "010"
		RECLOCK("SX7",.F.)
		SX7->( dbDelete() )
	    SX7->(MsUnlock())   
		SX7->( dbSkip() )	    
	End

	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="001"
	SX7->X7_REGRA	:="M->JA2_CEP                                                                                          "
	SX7->X7_CDOMIN	:="JA2_CEPCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_CONDIC	:="Empty(M->JA2_ENDCOB)"
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="002"
	SX7->X7_REGRA	:="JC2->JC2_ESTADO                                                                                     "
	SX7->X7_CDOMIN	:="JA2_ESTCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_CONDIC	:="Empty(M->JA2_ENDCOB)"
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="003"
	SX7->X7_REGRA	:="JC2->JC2_CIDADE                                                                                     "
	SX7->X7_CDOMIN	:="JA2_CIDCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_CONDIC	:="Empty(M->JA2_ENDCOB)"
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="004"
	SX7->X7_REGRA	:="JC2->JC2_BAIRRO"
	SX7->X7_CDOMIN	:="JA2_BAICOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_CONDIC	:="Empty(M->JA2_ENDCOB)"
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="005"
	SX7->X7_REGRA	:="JC2->JC2_LOGRAD" 
	SX7->X7_CDOMIN	:="JA2_ENDCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_CONDIC	:="Empty(M->JA2_ENDCOB)"
	SX7->X7_PROPRI	:="S"
	SX7->(MsUnlock())  
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="006"
	SX7->X7_REGRA	:="JC2->JC2_ESTADO"
	SX7->X7_CDOMIN	:="JA2_EST"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="007"
	SX7->X7_REGRA	:="JC2->JC2_CIDADE"                                                                                     "
	SX7->X7_CDOMIN	:="JA2_CIDADE"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="008"
	SX7->X7_REGRA	:="JC2->JC2_BAIRRO"
	SX7->X7_CDOMIN	:="JA2_BAIRRO"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEP"   
	SX7->X7_SEQUENC	:="009"
	SX7->X7_REGRA	:="JC2->JC2_LOGRAD"
	SX7->X7_CDOMIN	:="JA2_END"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="N"
	SX7->X7_ORDEM	:= 0
	SX7->X7_PROPRI	:="S"  
	SX7->(MsUnlock())
	
Endif

dbSelectArea("SX7")
dbSetOrder(1)
SX7->( dbseek("JA2_CEPCOB")) 

If ALLTRIM(SX7->X7_ALIAS) <> "JC2"
	While ALLTRIM(SX7->X7_CAMPO) == "JA2_CEPCOB" .AND. ALLTRIM(SX7->X7_SEQUENC) <> "005"
		RECLOCK("SX7",.F.)
		SX7->( dbDelete() )
	    SX7->(MsUnlock())   
		SX7->( dbSkip() )	    
	End

	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEPCOB"   
	SX7->X7_SEQUENC	:="001"
	SX7->X7_REGRA	:="JC2->JC2_LOGRAD"
	SX7->X7_CDOMIN	:="JA2_ENDCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="S"
    SX7->X7_ALIAS	:="JC2"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:="xfilial()+M->JA2_CEPCOB"
	SX7->X7_PROPRI	:="S"
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEPCOB"   
	SX7->X7_SEQUENC	:="002"
	SX7->X7_REGRA	:="JC2->JC2_BAIRRO"
	SX7->X7_CDOMIN	:="JA2_BAICOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="S"
    SX7->X7_ALIAS	:="JC2"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:="xfilial()+M->JA2_CEPCOB"
	SX7->X7_PROPRI	:="S"
	SX7->(MsUnlock())
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEPCOB"   
	SX7->X7_SEQUENC	:="003"
	SX7->X7_REGRA	:="JC2->JC2_CIDADE"
	SX7->X7_CDOMIN	:="JA2_CIDCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="S"
    SX7->X7_ALIAS	:="JC2"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:="xfilial()+M->JA2_CEPCOB"
	SX7->X7_PROPRI	:="S"
	SX7->(MsUnlock())	     
	
	RECLOCK("SX7",.T.)
	SX7->X7_CAMPO	:="JA2_CEPCOB"   
	SX7->X7_SEQUENC	:="004"
	SX7->X7_REGRA	:="JC2->JC2_ESTADO"
	SX7->X7_CDOMIN	:="JA2_ESTCOB"
	SX7->X7_TIPO	:="P"
	SX7->X7_SEEK	:="S"
    SX7->X7_ALIAS	:="JC2"
	SX7->X7_ORDEM	:= 1
	SX7->X7_CHAVE	:="xfilial()+M->JA2_CEPCOB"
	SX7->X7_PROPRI	:="S"
	SX7->(MsUnlock())	

Endif

if SX7->( !dbSeek("JC5_TIPBOL"+"004") )
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "JC5_TIPBOL"
		SX7->X7_SEQUENC	:= "004"
		SX7->X7_REGRA	:= "0"
		SX7->X7_CDOMIN	:= "JC5_VLRBOL"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "N"
		SX7->( msUnlock() )
endif

If JC5->(FieldPos("JC5_VERBOL")) > 0
	If SX7->(!DbSeek("JC5_TIPBOL" + "005" ) )
		RecLock("SX7",.T.)
		SX7->X7_CAMPO	:= "JC5_TIPBOL"
		SX7->X7_SEQUENC	:= "005"
		SX7->X7_REGRA	:= "JC4->JC4_VERSAO"
		SX7->X7_CDOMIN	:= "JC5_VERBOL"
		SX7->X7_TIPO	:= "P"
		SX7->X7_SEEK	:= "N"
		SX7->X7_PROPRI	:= "S"
		SX7->( msUnlock() )	
	EndIf
EndIf
RestArea( aArea )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A240When  ³ Autor ³Regiane Rocha Barreira ³ Data ³ 05/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When dos campos JES - Alunos Monitores.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240When()

Local lRet := .T.

If Upper(FUNNAME()) == "ACAA240" .AND. lAltera

	If GDFieldGet("JES_TIPCON", n) == '1'
		lRet := .F.
	Else
		If AllTrim(StrTran(Upper(ReadVar()),"M->","")) $ "JES_CODDIS|JES_CODCUR|JES_PERLET|JES_CODHAB|JES_DTINI|JES_DTFIM" .AND. ;
			( !Empty (GDFieldGet("JES_CODDIS") ) .and.;
			!Empty( GDFieldGet("JES_CODCUR") ) .and.;
			!Empty( GDFieldGet("JES_PERLET") ) .and.;
			!Empty( GDFieldGet("JES_DTINI") ) .and.;
			!Empty( GDFieldGet("JES_DTFIM") ) )

			lRet := .F.
		EndIf
	EndIf
EndIf

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC240DTMON³ Autora³ Regiane R. Barreira   ³ Data ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos de data de inicio/fim da monitoria. 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC240DTMON(ExpN1,ExpD1)						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero correspondente ao campo data 			      ³±±
±±³          ³         1. Data Inicio       2. Data Final				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240DtMon(nData)

Local lRet	:= .T.
Local nCols := 0

If nData == 1
	If GDFieldGet("JES_DTINI",,.T.) < dDataBase
		Aviso(STR0024, STR0059, {"Ok"} )	//"Problema" ### "A data inicial da monitoria deve ser maior que a data do sistema."
		lRet := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Loop para verificar se a monitoria ja foi informada em outra linha do aCols  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nCols := 1 to Len(aCols)
			If !GDDeleted(nCols) .and. nCols <> n
				If GDFieldGet("JES_CODDIS", nCols) == GDFieldGet("JES_CODDIS") .and. ;
					GDFieldGet("JES_CODCUR", nCols) == GDFieldGet("JES_CODCUR") .and. ;
					GDFieldGet("JES_PERLET", nCols) == GDFieldGet("JES_PERLET") .and. ;
					GDFieldGet("JES_CODHAB", nCols) == GDFieldGet("JES_CODHAB")
					
					If GDFieldGet("JES_DTINI",,.T.) <= GDFieldGet("JES_DTFIM", nCols)
						Aviso(STR0024, STR0060, {"Ok"} )	//"Problema" ### "A data inicial para esta monitoria deve ser maior que a data final da monitoria naterior."
						lRet := .F.
						Exit
					Endif
		
				Endif
			EndIf
		Next nCols
	EndIf
Else
	If GDFieldGet("JES_DTFIM",,.T.) < GDFieldGet("JES_DTINI")
		Aviso(STR0024, STR0061, {"Ok"} )	//"Problema" ### "A data final da monitoria deve ser maior que a data inicial."
		lRet := .F.
	Endif
EndIf

Return(lRet)
           
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC240IND ³ Autor ³Alessandro Eric        ³ Data ³ 22/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualizar as indicacoes.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC240IND()   
Local aArea := GetArea()
Local aStru := {}
Local aRotinaBKP := ""
Local i := 0
Local cChave := ""
Local nValor := 0
Local nPer   := 0
Local aBolsa := {}
Local nMax   := 100
Private aCampos := {}

Private aCores := {	{ "TRB->JBE_SITUAC == '1'", "BR_VERDE"	 },;  // Aluno Matriculado e ativo
					{ "TRB->JBE_SITUAC == '2'", "BR_AZUL"    },;  // Possivel indicado
					{ "TRB->JBE_SITUAC == '3'", "BR_VERMELHO"} }  // Aluno Encerrado

AADD(aStru,{ "JA2_NUMRA" , "C",TamSx3("JA2_NUMRA") [1],0})
AADD(aStru,{ "TRB_TIPO"  , "C",7,0})
AADD(aStru,{ "JA2_NOME"  , "C",TamSx3("JA2_NOME")  [1],0})
If JA2->( FieldPos("JA2_INDICA") ) > 0
AADD(aStru,{ "JA2_INDICA", "C",TamSx3("JA2_INDICA")[1],0})
Endif
AADD(aStru,{ "JBE_SITUAC", "C",TamSx3("JBE_SITUAC")[1],0})
AADD(aStru,{ "JBE_ATIVO" , "C",TamSx3("JBE_ATIVO") [1],0})
AADD(aStru,{ "JA2_PERIND", "N",06,0})
AADD(aStru,{ "TRB_BOLSA" , "C",06,2})
AADD(aStru,{ "TRB_VERBOL", "C",06,0})
AADD(aStru,{ "JA2_PERTOT", "N",06,2})

cFileTRB1 := CriaTrab(aStru,.T.)
dbUseArea(.T.,,cFileTRB1,"TRB",.F.,.F.)

IndRegua("TRB",cFileTRB1,"JA2_NUMRA",,,STR0076)
dbClearIndex()

dbSetIndex(cFileTRB1 + OrdBagExt())

DbSetOrder(1)

aInd := AcBolsaInd(M->JA2_NUMRA)

If Len(aInd) == 0
	MsgAlert(STR0075 + M->JA2_NOME, STR0030) // "Nao existem alunos indicados por: " - "Atencao"
Else

	If Len(aInd) > 0
		cChave := aInd[1][5] + aInd[1][6]
	Endif

	nValor := 0
	nPer   := 0

	For i := 1 to Len(aInd)
		if cChave <> aInd[i][5] + aInd[i][6]
			aadd(aBolsa,{aInd[i-1][5],aInd[i-1][6],nValor, nPer})
			cChave := aInd[i][5] + aInd[i][6]
			nValor := 0
			nPer   := 0
		Endif

		If aInd[i][4] == "1"//Bolsa ativa, soma
			nValor += aInd[i][7]
			nPer   += aInd[i][8]
		Endif
	Next i

	If nPer > nMax
		If nMax > 0
			nPer := nMax
		Else
			nPer := 0
		Endif
	Endif
	nMax := nMax - nPer

	aadd(aBolsa,{aInd[i-1][5],aInd[i-1][6],nValor, nPer})

	For i = 1 to len(aInd)
		//aRet[1] = JA2_NUMRA
		//aRet[2] = ALUNO/EXTERNO
		//aRet[3] = JA2_NOME
		//aRet[4] = STATUS DO INDICADO (1=ATIVO; 2=ENCERRADO; 3=POSSIVEL INDICADO)
		//aRet[5] = CODIGO DA BOLSA
		//aRet[6] = VERSAO DA BOLSA
		//aRet[7] = Valor DA BOLSA
		//aRet[8] = % DA BOLSA

		RecLock("TRB",.T.)
		TRB->JA2_NUMRA  := aInd[i][1]
		TRB->TRB_TIPO   := aInd[i][2]
		TRB->JA2_NOME   := aInd[i][3]
		TRB->JBE_SITUAC := aInd[i][4]
		TRB->TRB_BOLSA  := aInd[i][5]
		TRB->TRB_VERBOL := aInd[i][6]
		TRB->JA2_PERIND := aInd[i][8]
		TRB->JA2_PERTOT := aBolsa[aScan(aBolsa,{|x|x[1]+x[2] ==  aInd[i][5]+aInd[i][6]})][4]
		MsUnlock()

	Next i
	
	aRotinaBKP := aRotina
	aRotina := {{ STR0009,"Aca240LInd", 0, 6 }}//"Legenda"

	dbSelectArea("TRB")
	
	aCampos := {{AllTrim(RetTitle("JA2_NUMRA")) ,"JA2_NUMRA"  ,"C",15,0,"@!"},;
				                  {STR0037        ,"TRB_TIPO"   ,"C", 7,0,"@!"},; //"Tipo"
				{AllTrim(RetTitle("JA2_NOME"))  ,"JA2_NOME"    ,"C",60,0,"@!"},;
				                  {STR0102       ,"TRB_BOLSA"  ,"C",6,0,"@!"},; //"Bolsa"
				                  {STR0103,"TRB_VERBOL" ,"C",6,0,"@!"},; //"Versão Bolsa"
				{AllTrim(RetTitle("JA2_PERIND")),"JA2_PERIND"  ,"N", 6,2,"@E 999.99"},;
				                      {"% Total" ,"JA2_PERTOT"  ,"N",06,2,"@E 999.99"}}

	ACmBrowse( 6,1,10,10,"TRB",aCampos ,,,,, aCores,,,,)

	aRotina := aRotinaBKP
Endif

TRB->(dbCloseArea())	
RestArea (aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC240WhJC5³ Autor ³Alessandro Eric        ³ Data ³ 19/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When dos campos JC5 - Alunos X Bolsas.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC240WhJC5()
Local lRet := .F.
Local cTPCONV := ""
Local cAltPer := ""

cTPCONV := If (JC5->( FieldPos("JC5_VERBOL") ) > 0, Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL"),"JC4_TPCONV"), Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL"),"JC4_TPCONV"))
cAltPer := If (JC5->( FieldPos("JC5_VERBOL") ) > 0, Posicione("JC4",1,xFilial("JC4")+GdFieldGet("JC5_TIPBOL")+GdFieldGet("JC5_VERBOL"),"JC4_ALTPER"), "")

If ReadVar() == "M->JC5_CHAPA"
	If cTPCONV == "6"
		lRet := .T.
	Else
		lRet := .F.		
	Endif
ElseIf ReadVar() == "M->JC5_CHAIND"
	If cTPCONV == "7"
		lRet := .T.
	Else
		lRet := .F.		
	Endif
ElseIf ReadVar() == "M->JC5_PERRES"
	If cAltPer <> "2"
		lRet := .T.
	Else
		lRet := .F.		
	Endif
ElseIf ReadVar() == "M->JC5_VLRRES"
	If cAltPer <> "2"
		lRet := .T.
	Else
		lRet := .F.
	Endif 
ElseIf ReadVar() == "M->JC5_PERBOL"
	If cAltPer == "2"
		lRet := .F.
	Else
		lRet := .T.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o When dos campos especificos da tabela JC5 - Alunos X Bolsas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ExistBlock("A240WHJC5")
		lRet := If(ExecBlock("A240WHJC5",.F.,.F.)<>Nil, ExecBlock("A240WHJC5",.F.,.F.), lRet)
	Endif

ElseIf ReadVar() == "M->JC5_TIPBOL"
	If cTPCONV == "5"
		lRet := .F.
	Else
		lRet := .T.
	Endif

ElseIf ExistBlock("A240WHJC5")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna o When dos campos especificos da tabela JC5 - Alunos X Bolsas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := ExecBlock("A240WHJC5",.F.,.F.)
Else
	lRet := .T.
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Aca240LIndºAutor  ³Alessandro Eric     º Data ³  24/08/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Legenda da MBrowse do cadastro de indicados.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Acaa240                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Aca240LInd

Local aLegenda	:= {{"BR_VERDE"   , STR0087 },;//"Ativo"
					{"BR_AZUL"    ,	 STR0088 },; //"Possível Indicado"
					{"BR_VERMELHO", STR0089 }} //"Encerrado"

BrwLegenda(STR0086,STR0009,aLegenda) // "Indicados"#"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240INDICºAutor  ³Alessandro Eric     º Data ³  08/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para validar se o campo JA2_INDICA podera ser        º±±
±±º          ³alterado                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240INDIC(lAlert)
Local lRet := .T.
Local aArea := GetArea()
Local cQuery := ""

if Empty( aPrefixo )
	aPrefixo := ACPrefixo()
endif

//******************************************************************************************************************
// Verifica se o Aluno Indicado possui algum Titulo Finaceiro gerado com Prefixo MES para o 
// Curso e Periodo Letivo que o Aluno encontra-se Matriculado e Ativo.                                                                 
//******************************************************************************************************************
cQuery := "select SE1.E1_NUMRA "
cQuery += "from " + RetSqlName("JBE") + " JBE "
cQuery += "join " + RetSqlName("SE1") + " SE1 on SE1.E1_NUMRA = JBE.JBE_NUMRA and SE1.E1_NRDOC = JBE.JBE_CODCUR || JBE.JBE_PERLET "
cQuery += "where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "      and JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "                          
cQuery += "      and JBE.JBE_NUMRA  = '" + M->JA2_NUMRA + "' "
cQuery += "      and JBE.JBE_ATIVO = '1' and JBE.JBE_SITUAC = '2'"
cQuery += "      and SE1.D_E_L_E_T_ = ' ' and JBE.D_E_L_E_T_ = ' '"
cQuery += " 	 and SE1.E1_PREFIXO  = '" + aPrefixo[__MES] + "' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

If QUERY->(EOF())
	lRet := .T.
Else
	lRet := .F.
	QUERY->(dbCloseArea())
	Return lRet
Endif

QUERY->(dbCloseArea())

//******************************************************************************************************************
// Verifica se o Aluno Beneficiario possui algum Titulo Financeiro gerado com Prefixo MES para o 
// Curso e Periodo Letivo que o Aluno encontra-se Matriculado e Ativo.                                                                 
//******************************************************************************************************************
cQuery := "select SE1.E1_NUMRA "
cQuery += "from " + RetSqlName("JBE") + " JBE "
cQuery += "join " + RetSqlName("SE1") + " SE1 on SE1.E1_NUMRA = JBE.JBE_NUMRA and SE1.E1_NRDOC = JBE.JBE_CODCUR || JBE.JBE_PERLET "
cQuery += "where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "      and JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "                          
cQuery += "      and JBE.JBE_NUMRA  = '" + M->JA2_INDICA + "' "
cQuery += "      and JBE.JBE_ATIVO = '1' and JBE.JBE_SITUAC = '2'"
cQuery += "      and SE1.D_E_L_E_T_ = ' ' and JBE.D_E_L_E_T_ = ' '"
cQuery += " 	 and SE1.E1_PREFIXO  = '" + aPrefixo[__MES] + "' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

If QUERY->(EOF())
	lRet := .T.
Else
	lRet := .F.
Endif

QUERY->(dbCloseArea())
		
If !lRet .and. lAlert
	// O Aluno ###### ja possui Titulos Financeiro Gerados.
	MsgAlert(STR0092 + M->JA2_INDICA + STR0093, STR0078)
Endif                   

//*****************************************************************************************************************
// Impedi a Indicacao Cruzada
//*****************************************************************************************************************
If lRet                 
	If Posicione("JA2",1,xFilial("JA2")+M->JA2_INDICA,"JA2_INDICA") == M->JA2_NUMRA
         lRet := .F.
	Endif
Endif

RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240VLBOLºAutor  ³Fabiana Leal        º Data ³  30/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para validar o campo JES_CODBOL (So podera incluir   º±±
±±º          ³uma bolsa em monitoria caso ela ja esteja cadastrada para   º±±
±±º          ³o aluno no Folder Bolsas (Tabela JC5)                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³GE                                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240VLBOL()

Local lRet := .F.
Local aArea := GetArea()
  
dbSelectArea("JC5")
JC5->(dbSetOrder(2)) //JC5_FILIAL+JC5_BOLSA
If JC5->( MsSeek( xFilial("JC5") + M->JES_CODBOL  ) )
	While (JC5->(JC5_FILIAL+JC5_BOLSA) == xFilial("JC5") + M->JES_CODBOL)
		If M->JA2_NUMRA == JC5->JC5_NUMRA
			lRet := .T.		
			Exit		
		EndIf
		JC5->(dbSkip())
	EndDo
EndIf

If !lRet 
	MsgStop( STR0101 ) //"Bolsa nao pertence ao aluno do cadastro."
EndIf    

RestArea( aArea )

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac240WPER ³ Autor ³ Alessandro Eric       ³ Data ³ 07/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o When do campo JA2_PERIND.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240WPer()
Local aArea := GetArea()
Local lRet := .F.
	If Posicione("JC4",1,xFilial("JC4")+M->JA2_TIPIND+M->JA2_VERBOL,"JC4_ALTPER") == "1" //pode alterar
		lRet := .T.
	Endif
	RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC240INI ³ Autor ³ Alessandro Eric       ³ Data ³ 10/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o X3_RELACAO dos campos da tabela JC5.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA240                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac240INI(cCampo)

Local aArea := GetArea()
Local cRet
Local lFunc240 := .F.

// -- Verifica quem esta chamando a rotina e faz o tratamento adequado -- Rodrigo Gomes
If FunName() == "ACAA555"
	lFunc240 := !Empty(JC5->JC5_TIPBOL)
Else
	lFunc240 := !Empty(JC5->JC5_TIPBOL) .and. len(acols) == 0
EndIf

If Alltrim(cCampo) == "JC5_DTIPBO" 
	If lFunc240
		if JC5->( FieldPos("JC5_VERBOL") > 0 )		
			cRet := Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL,"JC4_DESC")
		else
			cRet := Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL,"JC4_DESC")		
		Endif
	Else
		If Len(aCols) == 0 
			cRet := ""
		ElseIf Empty(GdFieldGet("JC5_TIPBOL"))
			cRet := ""
		Else
			If JC5->( FieldPos("JC5_VERBOL") > 0 )
				cRet := Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL,"JC4_DESC")
			Else
				cRet := Posicione("JC4",1,xFilial("JC4")+JC5->JC5_TIPBOL,"JC4_DESC")			
			Endif
		EndIf
	Endif
ElseIf Alltrim(cCampo) == "JC5_DCURSO"
	If lFunc240
		If JC5->( FieldPos("JC5_VERBOL") > 0 )
			cRet := Posicione("JAH",1,xFilial("JAH")+JC5->JC5_CURSO+JC5->JC5_VERBOL,"JAH_DESC")
		Else
			cRet := Posicione("JAH",1,xFilial("JAH")+JC5->JC5_CURSO,"JAH_DESC")		
		Endif
	Else
		If Len(aCols) == 0 
			cRet := ""
		ElseIf Empty(GdFieldGet("JC5_TIPBOL"))
			cRet := ""
		Else
			If JC5->( FieldPos("JC5_VERBOL") > 0 )
				cRet := Posicione("JAH",1,xFilial("JAH")+JC5->JC5_CURSO+JC5->JC5_VERBOL,"JAH_DESC")
			Else
				cRet := Posicione("JAH",1,xFilial("JAH")+JC5->JC5_CURSO,"JAH_DESC")			
			Endif
		Endif
	Endif
Endif

RestArea(aArea)

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240GPai ºAutor  ³Microsiga           º Data ³  12/26/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240GPai( cFamilia, cMembro )
Local cRet	:= ""
Local aArea	:= JHP->( GetArea() )

Default cFamilia	:= M->JA2_CODFAM
Default cMembro		:= M->JA2_CODMEM

if !Empty( cFamilia ) .and. !Empty( cMembro )
	if JHP->( JHP_CODFAM+JHP_ITEM ) <> cFamilia+cMembro
		JHP->( dbSetOrder(1) )
		if JHP->( dbSeek( xFilial("JHP")+cFamilia+cMembro ) )
			JHP->( RestArea( aArea ) )
			Return ""
		endif
	endif
	
	if !Empty( JHP->JHP_ITPAI )
		cRet := Posicione( "JHP", 1, xFilial("JHP")+JHP->JHP_CODFAM+JHP->JHP_ITPAI, "JHP_NOMMEM" )
	endif
endif

JHP->( RestArea( aArea ) )

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240GMae ºAutor  ³Microsiga           º Data ³  12/26/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240GMae( cFamilia, cMembro )
Local cRet	:= ""
Local aArea	:= JHP->( GetArea() )

Default cFamilia	:= M->JA2_CODFAM
Default cMembro		:= M->JA2_CODMEM

if !Empty( cFamilia ) .and. !Empty( cMembro )
	if JHP->( JHP_CODFAM+JHP_ITEM ) <> cFamilia+cMembro
		JHP->( dbSetOrder(1) )
		if JHP->( dbSeek( xFilial("JHP")+cFamilia+cMembro ) )
			JHP->( RestArea( aArea ) )
			Return ""
		endif
	endif
	
	if !Empty( JHP->JHP_ITMAE )
		cRet := Posicione( "JHP", 1, xFilial("JHP")+JHP->JHP_CODFAM+JHP->JHP_ITMAE, "JHP_NOMMEM" )
	endif
endif

JHP->( RestArea( aArea ) )

Return cRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240CliRFºAutor  ³Rafael Rodrigues    º Data ³ 28/Dez/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera um cliente para o responsavel financeiro               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240CliRF( cNumRA, cCodResp )
Local cCliente 	 		:= ""
Local cLoja	   	  		:= "01" 

Default cNumRA		:= ""
Default cCodResp	:= ""

if !Empty( cNumRA ) .and. !Empty( cCodResp )
	JC1->( dbSetOrder(1) )
	JC1->( dbSeek( xFilial("JC1")+cNumRA+cCodResp ) )
endif

if JC1->( !eof() )  

	SA1->(DBSetOrder(3)) //A1_FILIAL, A1_CGC, R_E_C_N_O_, D_E_L_E_T_
	If SA1->(DBSeek(xFilial("SA1") + padr(JC1->JC1_CPF, TamSx3("A1_CGC")[1]) )) 
	    While SA1->( ! EoF() .And.  A1_FILIAL + A1_CGC == xFilial("SA1") + padr(JC1->JC1_CPF, TamSx3("A1_CGC")[1]))
		    If SA1->A1_COD <> JA2->JA2_CLIENT  .And. Empty(SA1->A1_NUMRA)
				cCliente := SA1->A1_COD 
				cLoja    := SA1->A1_LOJA
				exit 
		    Endif
			SA1->( DbSkip() )
		End
	Else
		cCliente	:= GetSxeNum("SA1","A1_COD")
		cLoja		:= "01"
	EndIf
	
	If Empty(cCliente)
		cCliente	:= GetSxeNum("SA1","A1_COD")
		cLoja		:= "01" 
	Endif  

	RecLock("JC1",.F.)
	JC1->JC1_CLIENT := cCliente
	JC1->JC1_LOJA   := cLoja
	JC1->( msUnlock() )
	
	if JA2->( FieldPos("JA2_CODFAM") > 0 )
		JA2->( dbSetOrder(1) )
		JA2->( dbSeek( xFilial("JA2")+JC1->JC1_NUMRA ) )
		
		if !Empty( JA2->JA2_CODFAM ) .and. JC1->( FieldPos("JC1_CODMEM") > 0 .and. !Empty( JC1_CODMEM ) )
			JHP->( dbSetOrder(1) )
			if JHP->( dbSeek( xFilial("JHP")+JA2->JA2_CODFAM+JC1->JC1_CODMEM ) ) .and. Empty( JHP->JHP_CLIENT )
				RecLock("JHP", .F.)
				JHP->JHP_CLIENT := JC1->JC1_CLIENT
				JHP->JHP_LOJA   := JC1->JC1_LOJA
				JHP->( msUnlock() )
			endif
		endif
	endif
	
	SA1->(DBSetOrder(1))
	if !SA1->(DBSeek(xFilial("SA1") + JC1->JC1_CLIENT + JC1->JC1_LOJA))
		RecLock("SA1", .T.)
		SA1->A1_FILIAL  := xFilial("SA1")
		SA1->A1_COD     := JC1->JC1_CLIENT
		SA1->A1_LOJA    := JC1->JC1_LOJA
		SA1->A1_PESSOA  := "F"
		SA1->A1_TIPO    := "F"
		SA1->A1_NATUREZ := &(GetMv("MV_ACNATMT"))
	else
		RecLock("SA1", .F.)
	endif
	SA1->A1_NOME    := JC1->JC1_NOME
	SA1->A1_NREDUZ  := JC1->JC1_NOME
	if JC1->( FieldPos("JC1_END") ) > 0
		SA1->A1_END     := Alltrim(JC1->JC1_END)+if(!Empty(JC1->JC1_NUMEND),","+JC1->JC1_NUMEND,"")
	endif
	if JC1->( FieldPos("JC1_CIDADE") ) > 0
		SA1->A1_MUN     := JC1->JC1_CIDADE
	endif
	if JC1->( FieldPos("JC1_EST") ) > 0
		SA1->A1_EST     := JC1->JC1_EST
	endif
	if JC1->( FieldPos("JC1_BAIRRO") ) > 0
		SA1->A1_BAIRRO  := JC1->JC1_BAIRRO
	endif
	if JC1->( FieldPos("JC1_CEP") ) > 0
		SA1->A1_CEP     := JC1->JC1_CEP
	endif
	SA1->A1_CGC     := JC1->JC1_CPF
	SA1->A1_EMAIL   := JC1->JC1_EMAIL
	SA1->A1_RG      := JC1->JC1_RG
	if JC1->( FieldPos("JC1_DTNASC") ) > 0
		SA1->A1_DTNASC  := JC1->JC1_DTNASC
	endif
	SA1->( MsUnLock() )
	
	ConfirmSX8()
endif

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC240DtEncºAutor  ³Eduardo de Souza    º Data ³ 31/Out/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a data informada eh valida                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240DTENC()
Local lRet		 := .T.

If !Empty(M->JBE_DTENC)
	If Year(M->JBE_DTENC) <> Val(GdFieldGet("JBE_ANOLET", n))
		MsgAlert(STR0114) //O ano da prova do Enade deve ser o mesmo ano do período letivo que se deseja atualizar.
		lRet := .F.
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A240SEnadeºAutor  ³Eduardo de Souza    º Data ³31/Out/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a situacao do aluno, perante o ENADE                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A240SEnade( cNumRa, cCodCur)
Local cQuery	:= ""
Local cRet		:= STR0113 //Dispensado do ENADE pelo MEC nos termos do art. 5º da Lei nº 10861/2004
/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o aluno for dispensado ou o campo "JBE_ENADE" nao estiver preenchido,³
//³pode utilizar a mensagem do MEC.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cQuery := "SELECT JBE_ENADE, JBE_DTENC "
cQuery += " FROM " + RetSQLName("JBE") + " JBE "
cQuery += " WHERE JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += " AND JBE.D_E_L_E_T_ = ' ' "
cQuery += " AND JBE_NUMRA  = '" + cNumRa  + "' "
cQuery += " AND JBE_CODCUR = '" + cCodCur + "' "
cQuery += " AND JBE_ENADE  <> ' ' "
cQuery += " ORDER BY JBE_DTENC DESC "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"qryENADE", .F., .F.)

If qryENADE->(!Eof())
	Do Case
		Case qryENADE->JBE_ENADE == "1" //Nao compareceu
			cRet := STR0111 //ENADE - ALUNO NAO COMPARECEU AO EXAME
		Case qryENADE->JBE_ENADE == "2" //Compareceu
			cRet := STR0112 + DTOC(STOD(qryENADE->JBE_DTENC)) //ENADE - Data de Realização do Exame: XXXXXXX"		
	EndCase
Endif
qryENADE->(dbCloseArea())

DbSelectArea("JA2")

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A240BolsaRetºAutor ³ Gustavo Henrique  º Data ³ 03/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica criterios para calculo de saldos para bolsa       º±±
±±º          ³ do tipo retroativa.                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A240BolsaRet()

Local aArea			:= GetArea()
Local aAreaJA2		:= JA2->(GetArea())
Local aAreaJC5		:= JC5->(GetArea())

Local nPosTipBol	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_TIPBOL" } )
Local nPosCodCur	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_CURSO"  } )
Local nPosDtVal1	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_DTVAL1" } )
Local nPosDtVal2	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_DTVAL2" } )
Local nPosPercBl	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_PERBOL" } )
Local nPosVlrBol	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_VLRBOL" } )
Local nPosItem  	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_ITEM"   } )
Local nPosMatR  	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_MATR"   } )
Local nPosDTPBol  	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_DTIPBO" } )
Local nPosCodBol    := aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_BOLSA"  } )
Local nLenBolsas	:= Len(aColsF2)
Local nInd			:= 0
Local nPosTPParc	:= JAH->( FieldPos("JAH_TPPARC") )

Local nValRetro		:= 0
Local nValBolsa     := 0
Local nValor		:= 0
Local nParBolsa		:= 0
Local nPercBol		:= 0 
Local dDatVal1      := CtoD("  /  /  ")
Local dDatVal2      := CtoD("  /  /  ")

Local cParBolsa		:= ""
Local cParIni		:= ""
Local cCodCur		:= ""
Local cPerLet		:= ""
Local cHabili		:= ""
Local cMV1DUP		:= GetMv("MV_1DUP")
Local cDescrServ	:= ""   
Local aServxBol		:= {}
Local nPos			:= 0
Local lServxBol 	:= .F.
Local i 			:= 0
Local a

Local lPlanPag		:= .F.
Local lAchoJC5      := .F.
Local lRetroat      := .F.
Local nVlrBolsa     := 0
Local nVlrRest      := 0
Local nDel          := len(aHeaderF2)+1
Local lBolsaAlter   := .F.
Local nTxBolsa      := 0
Local cCodForma     := ""
Local lServMENSAL   := .F.
Local nVlrTmpBolsa  := 0
Local lTemJBE       := .F.
Local aCurBolsa     := {}
Local nX            := 0
Local lTelaPlano    := .F. //Para indicar se ira exibir ou nao a tela de plano de pagamento do aluno
Local nBolsDel      := 0
Local cLiqBrto      := ""
Local lFVencto      := .F.
			
//Percorre as bolsa para verificar se houve inclusao/alteracao/exclusao da bolsa
For nInd := 1 To nLenBolsas
    
    JAH->( dbSetOrder(1) ) //JAH_FILIAL+JAH_CODIGO
    if nPosTpParc > 0 //Implementacao de formas de pagamento
	    
	    if Empty(aColsF2[nInd,nPosCodCur])
			
			JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			lTemJBE := ( JBE->( MsSeek( xFilial("JBE") + "2" + M->JA2_NUMRA ) ) .and. JBE->JBE_SITUAC == "1" ) .or. ( JBE->( MsSeek( xFilial("JBE") + "1" + M->JA2_NUMRA ) ) )  //Matriculado ou Pre-matriculado
			
			if lTemJBE
				JAH->( MsSeek( xFilial("JAH") + JBE->JBE_CODCUR ) )
				
				If JAH->JAH_TPPARC == "2" //2=Forma de Pagamento
					cDescCur := AllTrim(Posicione("JAH",1,xFilial("JAH")+JBE->JBE_CODCUR, "JAH_DESC"))  
					If !Empty(aColsF2[nInd,nPosCodBol]) .AND. !lVisual 
					    If ((Empty(aColsF2[nInd,nPosDtVal1]) .and. Empty(aColsF2[nInd,nPosDtVal2])) .or.;
							(dDatabase <= aColsF2[nInd,nPosDtVal2]))
//					        (dDatabase >= aColsF2[nInd,nPosDtVal1] .and. dDatabase <= aColsF2[nInd,nPosDtVal2]))
							If Aviso(STR0030, STR0122 + AllTrim(aColsF2[nInd,nPosDTPBol]) + STR0123 + JBE->JBE_CODCUR+" - "+cDescCur+" ?", {STR0119,STR0120}) == 1 //"Deseja associar a bolsa "###" ao curso "###?
								aColsF2[nInd,nPosCodCur] := JBE->JBE_CODCUR
								cCodCur := JBE->JBE_CODCUR
								cPerLet	:= JBE->JBE_PERLET
								cHabili	:= JBE->JBE_HABILI
							EndIf
						endif
					EndIf
				endif
			endif
		else
			JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			lTemJBE := ( JBE->( MsSeek( xFilial("JBE") + "2" + M->JA2_NUMRA ) ) .and. JBE->JBE_SITUAC == "1" ) .or. ( JBE->( MsSeek( xFilial("JBE") + "1" + M->JA2_NUMRA ) ) )  //Matriculado ou Pre-matriculado
			cCodCur := JBE->JBE_CODCUR
			cPerLet	:= JBE->JBE_PERLET
			cHabili	:= JBE->JBE_HABILI
		endif
	endif
		
	JC5->( dbSetOrder(3) )
	lAchoJC5 := JC5->( MsSeek( xFilial("JC5") + M->JA2_NUMRA + aColsF2[nInd,nPosItem] ) ) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se houve inclusao/alteracao/exclusao da bolsa  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lAchoJC5 .Or.;                                  //Se for nova bolsa incluida
	 (lAchoJC5 .and. aColsF2[nInd,nDel])          .or.; //Se a bolsa foi deletada  
	 (aColsF2[nInd,nPosCodCur] # JC5->JC5_CURSO)  .or.; //Se foi alterado o codigo do curso
	 (aColsF2[nInd,nPosTipBol] # JC5->JC5_TIPBOL) .or.; //Se foi alterado o codigo da BOLSA
	 (aColsF2[nInd,nPosPercBl] # JC5->JC5_PERBOL) .or.; //Se foi alterado o percentual da bolsa
	 (aColsF2[nInd,nPosVlrBol] # JC5->JC5_VLRBOL) .or.; //Se foi alterado o valor da bolsa
	 (aColsF2[nInd,nPosDtVal1] # JC5->JC5_DTVAL1) .or.; //Se foi alterada a data de validade inicial da bolsa
 	 (aColsF2[nInd,nPosDtVal2] # JC5->JC5_DTVAL2) .or.; //Se foi alterada a data de validade final da bolsa
 	 (nPosMatR > 0 .and. aColsF2[nInd,nPosMatR] # JC5->JC5_MATR) //Se foi alterada a regra para aplicar a bolsa tambem na Matricula
	 	
	 	lBolsaAlter := .T. //Indica que houve alguma alteracao na bolsa
	 	
	EndIf

Next nInd

if lBolsaAlter .and. lTemJBE //se teve alguma alteracao nas bolsas do aluno, recalcula o valor da bolsa para as parcelas de formas de pagamento (tabela JIF)

   	JIE->( dbSetOrder(2) )//JIE_FILIAL+JIE_NUMRA+JIE_CLIENT+JIE_LOJA
   	JIF->( dbSetOrder(1) )//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
   	JIG->( dbSetOrder(2) )//JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente executa o Recalculo da bolsa se existir o campo de tipo de          ³
	//³ parcelamento e o mesmo estiver com o valor 2=Forma de Pagamento             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(1) )
	JAH->( MsSeek( xFilial("JAH") + cCodCur ) )
	
	If nPosTpParc > 0 .And. JAH->JAH_TPPARC == "2" //2=Forma de pagamento
					
		JIE->( MsSeek( xFilial("JIE") + M->JA2_NUMRA ) )                
	                   
		Do While JIE->( ! EoF() .And. JIE_FILIAL+JIE_NUMRA == xFilial("JIE") + M->JA2_NUMRA ) 
	    
		    JIG->( MsSeek( xFilial("JIG") + JIE->JIE_CODPLA + cCodCur + cPerlet + cHabili) )
		    
		    Do While JIG->( ! EoF() .And. JIG_FILIAL+JIG_CODPLA+JIG_CODCUR +JIG_PERLET +JIG_HABILI == xFilial("JIF")+JIE->JIE_CODPLA+ cCodCur + cPerlet + cHabili )
		                                   
				JIF->( MsSeek( xFilial("JIF") + JIE->JIE_CODPLA + JIG->JIG_CODSER + JIG->JIG_CHAVE) )
		
				Do While JIF->( ! EoF() .And. JIF_FILIAL+JIF_CODPLA+JIF_CODSER + JIF_CHAVE== xFilial("JIF")+JIE->JIE_CODPLA+JIG->JIG_CODSER + JIG->JIG_CHAVE )
					
					lTelaPlano := .T.
					nVlrTmpBolsa := 0
					nValor := JIF->JIF_VALOR
                    //Alteração de algum dado em Bolsa já aplicada.
	            	if Empty(JIF->JIF_NUMTIT) .and. JIF->JIF_VBOLSA > 0//Titulo ainda nao gerado e Bolsa sa já aplicada.
						RecLock("JIF",.F.)
				 		JIF->JIF_VBOLSA	:= 0
						JIF->( MsUnlock() )
					EndIf	
					//Percorre as bolsa para efetuar o recalculo do valor de bolsa para as parcelas 
					For nInd := 1 To nLenBolsas
					    
					    if aColsF2[nInd,nDel]
					    	nBolsDel++
			            	if Empty(JIF->JIF_NUMTIT) //Titulo ainda nao gerado
								RecLock("JIF",.F.)
						 		JIF->JIF_VBOLSA	:= 0
								JIF->( MsUnlock() )
								loop
							endif
					    endif
						If ((Empty(aColsF2[nInd,nPosDtVal1]) .and. Empty(aColsF2[nInd,nPosDtVal2])) .or.;
					        (JIF->JIF_VENCTO >=aColsF2[nInd,nPosDtVal1] .and. JIF->JIF_VENCTO <= aColsF2[nInd,nPosDtVal2]))					    
					        lFVencto:= .F.
							If !aColsF2[nInd,nDel] .and. !Empty(aColsF2[nInd,nPosCodCur]) //Aplica o valor da bolsa se a bolsa nao foi deletada 
					
								JIG->( dbSetOrder(2) ) //JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
								JIG->( dbSeek( xFilial("JIG")+JIF->JIF_CODPLA+cCodCur+cPerLet+cHabili+JIF->JIF_CODSER ) )
								
								cDescrServ := Alltrim(Posicione("JI7",1,xFilial("JI7")+JIF->JIF_CODSER,"JI7_DESSER"))
								
								if cCodForma <> JIG->JIG_CODFOR
									nValRetro := 0
								endif
								
								cCodForma := JIG->JIG_CODFOR
								
								JF6->( dbSetOrder(2) ) //JF6_FILIAL+JF6_CODSER+JF6_CODFOR
								JF6->( dbSeek( xFilial("JF6")+JIF->JIF_CODSER+cCodForma ) )
								
						    	lServMENSAL := JIF->JIF_CODSER == "001" //Verifica se eh servico de mensalidade "001"
							
								JC4->( dbSetOrder(1) )
								JC4->( MsSeek( xFilial("JC4") + aColsF2[nInd, nPosTipBol] ) )
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Calcula o valor de bolsa retroativa para os titulos que jah foram pagos ou gerados ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								if JC4->( FieldPos("JC4_RETROA") > 0 ) .And. JC4->JC4_RETROA == "1" 	// Conceito de bolsa retroativa ativado
							
									nParBolsa := Val(JC4->JC4_PARCEL)
								 	cParBolsa := StrZero(nParBolsa,3)
								 	cLiqBrto  := JC4->JC4_LIQBRU
								 	
								 	lRetroat := .T. //Indica que aplica o Conceito de bolsa retroativa 
								Else
									nParBolsa := Val(JC4->JC4_PARCEL)
								 	cParBolsa := StrZero(nParBolsa,3)
								 	cLiqBrto  := JC4->JC4_LIQBRU

								 	lRetroat := .F. //Indica que não aplica o Conceito de bolsa retroativa 								
								endif
								
								//nValRetro	:= 0
								nPercBol	:= aColsF2[ nInd, nPosPercBl ]
								nVlrBolsa	:= aColsF2[ nInd, nPosVlrBol ]
								dDatVal1	:= aColsF2[nInd,nPosDtVal1]	
								dDatVal2	:= aColsF2[nInd,nPosDtVal2]
								
								lServxBol := .F. 
								nPos := aScan( aServxBol, { |x| Alltrim(x[1]) == AllTrim(JIF->JIF_CODSER)+AllTrim(aColsF2[nInd][2]) } ) 
								
					            If nPos == 0
									If Aviso(STR0030, STR0117 + cDescrServ + STR0118 +  aColsF2[nInd][2] + " - " + AllTrim(aColsF2[nInd][3]) + " ?", {STR0119,STR0120}) == 1    // "Deseja associar o serviço de " / " a Bolsa " / " ? {SIM/NÃO}
										aAdd(aServxBol, {JIF->JIF_CODSER+aColsF2[nInd][2] , .T.})
										lServxBol := .T.
									Else
										aAdd( aServxBol, {JIF->JIF_CODSER+aColsF2[nInd][2], .F.})
										lServxBol := .F.							
									Endif
								Else
									If aServxBol[nPos][2]
										lServxBol := .T.
									Endif
								Endif
								
								if lServxBol
									If lRetroat //Aplica o Conceito de bolsa retroativa
										if JIF->JIF_PARCEL >= cParBolsa
											if !Empty(JIF->JIF_NUMTIT) //Titulo ja gerado
												if nPercBol > 0 //Considera o percentual da Bolsa
													nValRetro += (JIF->JIF_VALOR * nPercBol) /100
												else //Considera o valor da Bolsa
													nValRetro += nVlrBolsa
												endif
											Else
												If nValRetro > 0
													//Verifica se Aplica bolsa para a parcela
									    			if Val(JIF->JIF_PARCEL) > 1 .or. !lServMENSAL .or. (lServMENSAL .and. JF6->JF6_COBMAT == "1" .and. Val(JIF->JIF_PARCEL) == 1 .and. aColsF2[nInd,nPosMatR] == "1") .or.; //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
									    			(lServMENSAL .and. JF6->JF6_COBMAT == "2" .and. Val(JIF->JIF_PARCEL) == 1) // se for MES e nao cobra mat concede bolsa
									    	    		//Se estiver dentro da vigencia
												    	If (JIF->JIF_VENCTO >= aColsF2[nInd,nPosDtVal1]) .and. (JIF->JIF_VENCTO <= aColsF2[nInd,nPosDtVal2])
												    	   	if aColsF2[nInd,nPosPercBl] > 0
													    		nTxBolsa := aColsF2[nInd,nPosPercBl]/100
													    	Else
													    	    nTxBolsa := aColsF2[nInd,nPosVlrBol]
													    	Endif
													    	
															if aColsF2[nInd,nPosPercBl] > 0 .and. nVlrTmpBolsa == 0
																nVlrTmpBolsa := JIF->JIF_VALOR * nTxBolsa
															elseif aColsF2[nInd,nPosPercBl] > 0
																nVlrTmpBolsa += Iif(cLiqbrto == '1',(JIF->JIF_VALOR-nVlrTmpBolsa),JIF->JIF_VALOR) * nTxBolsa
															elseif nVlrTmpBolsa == 0
																nVlrTmpBolsa := nTxBolsa
															else 
																nVlrTmpBolsa += nTxBolsa
															endif
													    Endif												    	
												    endif												
												EndIf
											endif
										endif
									Else //Nao aplica o conceito de bolsa retroativa, entao considera bolsa somente para parcelas (JIF) que ainda nao possuem titulos gerados
										if Empty(JIF->JIF_NUMTIT) //Titulo ainda nao gerado
									    	//Verifica se Aplica bolsa para a parcela
									    	if Val(JIF->JIF_PARCEL) > 1 .or. !lServMENSAL .or. (lServMENSAL .and. JF6->JF6_COBMAT == "1" .and. Val(JIF->JIF_PARCEL) == 1 .and. aColsF2[nInd,nPosMatR] == "1") .or.;  //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
									    	(lServMENSAL .and. JF6->JF6_COBMAT == "2" .and. Val(JIF->JIF_PARCEL) == 1 ) // se for MES e nao cobra mat concede bolsa
									    		//Se estiver dentro da vigencia
										    	IF (JIF->JIF_VENCTO >= aColsF2[nInd,nPosDtVal1]) .and. (JIF->JIF_VENCTO <= aColsF2[nInd,nPosDtVal2])
										    	   	if aColsF2[nInd,nPosPercBl] > 0
											    		nTxBolsa := aColsF2[nInd,nPosPercBl]/100
											    	Else
											    	    nTxBolsa := aColsF2[nInd,nPosVlrBol]
											    	Endif
											    	
													if aColsF2[nInd,nPosPercBl] > 0 .and. nVlrTmpBolsa == 0
														nVlrTmpBolsa := JIF->JIF_VALOR * nTxBolsa
													elseif aColsF2[nInd,nPosPercBl] > 0
														nVlrTmpBolsa += Iif(cLiqbrto == '1',(JIF->JIF_VALOR-nVlrTmpBolsa),JIF->JIF_VALOR) * nTxBolsa
													elseif nVlrTmpBolsa == 0
														nVlrTmpBolsa := nTxBolsa
													else 
														nVlrTmpBolsa += nTxBolsa
													endif
											    Endif
										    	
										    endif
											
										endif
									EndIf	                      
								endif
							EndIf	
						Else
							lFVencto:= .T.
						endif	
					
					Next nInd
					
					//Se todas as bolsas foram deletadas
		            if nBolsDel == nLenBolsas
		            	if Empty(JIF->JIF_NUMTIT) //Titulo ainda nao gerado
							RecLock("JIF",.F.)
					 		JIF->JIF_VBOLSA	:= 0
							JIF->( MsUnlock() )
						endif
		            endif
					If !lFVencto
						if lRetroat //Aplica o Conceito de bolsa retroativa
							if JIF->JIF_PARCEL >= cParBolsa
								if Empty(JIF->JIF_NUMTIT) //Titulo ainda nao gerado
									RecLock("JIF",.F.)
									//Trata a atribuicao do valor da bolsa retroativa
									If nValRetro > 0 //Ainda existe valor de bolsa retroativa acumulado
										nVlrRest := (JIF->JIF_VALOR - JIF->JIF_VBOLSA)
										if nValRetro > nVlrRest
								 			JIF->JIF_VBOLSA	:= JIF->JIF_VBOLSA + nVlrRest
											nValRetro		-= nVlrRest - nVlrTmpBolsa
										else      
											If nVlrTmpBolsa == JIF->JIF_VALOR
								 			   JIF->JIF_VBOLSA	:= JIF->JIF_VBOLSA + nVlrTmpBolsa
	                                        else
	                                            If nVlrTmpBolsa + nValretro > JIF->JIF_VALOR
	                                            	JIF->JIF_VBOLSA	:= nVlrTmpBolsa + (JIF->JIF_VALOR - nVlrTmpBolsa)
	                                            	If nValRetro > nVlrTmpBolsa
		                                            	nValRetro	:= nValretro - nVlrTmpBolsa
		                                            Else 
														nValRetro	-= nValRetro  
													EndIf
	                                            Else
									 				JIF->JIF_VBOLSA	:= JIF->JIF_VBOLSA + (nVlrTmpBolsa + nValretro)
													nValRetro		-= nValRetro  
												EndIf
											EndIf
										endif
									else           
							    	   	if nPercBol > 0
								    		nTxBolsa := nPercBol/100
								    	Else
								    	    nTxBolsa := nVlrBolsa
								    	Endif
								    	
										if nPercBol > 0 .and. nVlrTmpBolsa == 0
											nVlrTmpBolsa := JIF->JIF_VALOR * nTxBolsa
										elseif nPercBol > 0
											nVlrTmpBolsa += (JIF->JIF_VALOR-nVlrTmpBolsa) * nTxBolsa
										elseif nVlrTmpBolsa == 0
											nVlrTmpBolsa := nTxBolsa
										else 
											nVlrTmpBolsa += nTxBolsa
										endif
							 			JIF->JIF_VBOLSA	:= nVlrTmpBolsa
									endif								
									JIF->( MsUnlock() )
								endif
							endif
						else
							if Empty(JIF->JIF_NUMTIT) //Titulo ainda nao gerado
								RecLock("JIF",.F.)
					 			JIF->JIF_VBOLSA	:= nVlrTmpBolsa
								JIF->( MsUnlock() )
							endif
						endif
					endif
		
					JIF->( dbSkip() )
			
				EndDo
			
				JIG->( dbSkip() )
			EndDo		
		
			JIE->( dbSkip() )
		EndDo
		
		If nValRetro > 0
			MsgAlert(STR0124+Alltrim(Transform(nValRetro,PesqPict("SE1","E1_VALOR")))) //"Após aplicação da(s) Bolsa(s) Retroativa(s), ainda sobrará o valor de R$ "
		Endif
		
    endif

	if lTelaPlano //Abre a tela de Plano de Pagamentos do aluno
		ACSetPlPag( M->JA2_NUMRA, cCodCur, cPerLet, cHabili, GetServ(cCodCur, cPerLet, cHabili))
	endif
endif

RestArea( aArea )
RestArea( aAreaJA2 )
RestArea( aAreaJC5 )
	
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A240Doador  ºAutor ³ Gustavo Henrique  º Data ³ 08/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica criterios para permitir que seja informado um     º±±
±±º          ³ aluno (irmao) doador de bolsa de estudos.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC240Doador()

Local lRet  	:= .T.
Local aArea		:= GetArea()  
Local aAreaJA2	:= JA2->(GetArea())
Local cRA		:= M->JA2_NUMRA  
Local cVBolIrm	:= ""       
Local cQuery	:= ""
Local cRADoador	:= &(ReadVar())
Local nCont		:= 0
                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vetor com o valor do curso ou mensalidade do aluno a ser beneficiado pela bolsa ³
//³ de estudos (1o. parametro) e aluno doador da bolsa tipo irmao (2o. parametro)   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aValCur  	:= {}
   
cVBolIrm := GetNewPar( "MV_ACVBIRM", "2" )

JC5->( dbSetOrder(8)) // JC5_FILIAL + JC5_DOADOR

lRet := ! JC5->( MsSeek( xFilial("JC5") + cRA ) )

If ! lRet               
	// "Este aluno não poderá receber o benefício de desconto na bolsa pois já beneficiou o irmão "
	cMensagem := STR0105 + Posicione("JA2",1,xFilial("JA2")+JC5->JC5_NUMRA,"JA2_NOME")
Else	

	lRet := ! JC5->( MsSeek( xFilial("JC5") + cRADoador ) )
	
	If !lRet                
		// "Este aluno não poderá ser informado pois já beneficiou o irmão "
		cMensagem := STR0106 + Posicione("JA2",1,xFilial("JA2")+JC5->JC5_NUMRA,"JA2_NOME")
	EndIf

EndIf

If !lRet          
	// "Atenção"
	Aviso( STR0030, cMensagem, {"Ok"} )
Else

	lRet := !Empty( GDFieldGet("JC5_CURSO") )
	         
	If !lRet             
		// "Atenção" ### "O curso do aluno deve ser informado antes do RA do aluno doador do benefício da bolsa."
		Aviso( STR0030, STR0107, {"Ok"})
	Else
                                                                                                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa o parametro que indica se deve verificar valores de mensalidade antes  ³
		//³ da concessao da bolsa tipo irmao											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cVBolIrm == "1"
	                                      
	 		aValCur := { 0, 0 }
	                     
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Compara os valores dos cursos do aluno beneficiario e do aluno doador ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nCont := 1 To 2
	                                                        
				JBE->( dbSetOrder(3) )
				JBE->( MsSeek( xFilial("JBE") + "1" + Iif( nCont == 1, cRA + GDFieldGet("JC5_CURSO"), cRADoador ) ) )
					                   
				If nCont == 1
					                                                
					JAH->( dbSetOrder(1) )
					JAH->( MsSeek( xFilial("JAH") + JBE->JBE_CODCUR ) )
			
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se deve buscar os valores por Forma de Pagamento ou Curso Vig. x Financeiro ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If JAH->( FieldPos("JAH_TPPARC") > 0 ) .And. JAH->JAH_TPPARC == "2"
						aValCur[1] += A240RetVal( cRA )
					Else                                                                                         
						cQuery := "SELECT SUM(JB5_VALOR) VALTOT"
						cQuery += "FROM " + RetSqlName("JB5") + " JB5 "
						cQuery += "WHERE "
						cQuery += "JB5_FILIAL = '" + xFilial("JB5")  + "' AND "
						cQuery += "JB5_CODCUR = '" + JBE->JBE_CODCUR + "' AND "
						cQuery += "JB5_PERLET = '" + JBE->JBE_PERLET + "' AND "
						cQuery += "JB5_HABILI = '" + JBE->JBE_HABILI + "' AND "
						cQuery += "D_E_L_E_T_ <> '*' "
						cQuery := ChangeQuery(cQuery)
							
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )
							
						aValCur[1] += TRB->VALTOT
						
						TRB->( dbCloseArea() )					
						dbSelectArea("JC5")
					EndIf
	    
				Else
	
					Do While JBE->( ! EoF() .And. JBE_FILIAL + JBE_NUMRA == xFilial("JBE") + cRADoador )
		
						JAH->( dbSetOrder(1) )
						JAH->( MsSeek( xFilial("JAH") + JBE->JBE_CODCUR ) )
			
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se deve buscar os valores por Forma de Pagamento ou Curso Vig. x Financeiro ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If JAH->( FieldPos("JAH_TPPARC") > 0 ) .And. JAH->JAH_TPPARC == "2"
							aValCur[2] += A240RetVal( cRADoador, .T. )
						Else                                                                                         
							cQuery := "SELECT SUM(JB5_VALOR) VALTOT"
							cQuery += "FROM " + RetSqlName("JB5") + " JB5 "
							cQuery += "WHERE "
							cQuery += "JB5_FILIAL = '" + xFilial("JB5")  + "' AND "
							cQuery += "JB5_CODCUR = '" + JBE->JBE_CODCUR + "' AND "
							cQuery += "JB5_PERLET = '" + JBE->JBE_PERLET + "' AND "
							cQuery += "JB5_HABILI = '" + JBE->JBE_HABILI + "' AND "
							cQuery += "D_E_L_E_T_ <> '*' "
							cQuery := ChangeQuery(cQuery)
							
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )
							
							aValCur[2] += TRB->VALTOT
							TRB->( dbCloseArea() )					
							dbSelectArea("JC5")
							
						EndIf
	                     
	     				JBE->( dbSkip() )
	                    
					EndDo
	
				EndIf
				
			Next nCont	
	
			lRet := (aValCur[1] <= aValCur[2])
			 
			If !lRet   
				// "Atenção" ### "O valor da mensalidade do aluno beneficiário deve ser menor que o valor da mensalidade do aluno doador."
				Aviso( STR0030, STR0108, {"Ok"} )
			EndIf
			
	    EndIf
	
	EndIf
	
EndIf

RestArea( aArea )
RestArea( aAreaJA2 )

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A240RetVal ºAutor³ Gustavo Henrique   º Data ³  08/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna o valor total do curso que os responsaveis finan_  º±±
±±º			 ³ ceiros pagam para a instituicao, referente ao curso em que º±±
±±º			 ³ o aluno estah matriculado.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Numero do RA do aluno                              º±±
±±º			 ³ EXPL2 - Indica se o numero de RA eh do irmao doador.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A240RetVal( cNumRA, lDoador )

Local aArea  := GetArea()
Local nRet	 := 0                         
Local cQuery := ""

Default lDoador := .F.

cQuery := "SELECT	JIE.JIE_CODPLA, JIE.JIE_NUMRA, JIE.JIE_CLIENT, JIE.JIE_LOJA, "
cQuery += "			JC1.JC1_PERC, JIG.JIG_CODFOR, JF6.JF6_VALTOT "
cQuery += "FROM " + RetSqlName("JIE") + " JIE "
cQuery += "INNER JOIN " + RetSqlName("JBE") + " JBE ON "
cQuery += "		JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
cQuery += "		JBE.JBE_ATIVO = '1' AND "
cQuery += "		JBE.JBE_NUMRA = JIE_NUMRA AND "
If !lDoador
	cQuery += "JBE.JBE_CODCUR = '" + GDFieldGet("JC5_CURSO") + "' AND "
EndIf	
cQuery += "		JBE.D_E_L_E_T_ <> '*' "
cQuery += "INNER JOIN " + RetSqlName("JIG") + " JIG ON "
cQuery += "		JIG.JIG_FILIAL = '" + xFilial("JIG") + "' AND "
cQuery += "		JIG.JIG_CODPLA = JIE.JIE_CODPLA AND "
cQuery += "		JIG.JIG_CODCUR = JBE.JBE_CODCUR AND "
cQuery += "		JIG.JIG_PERLET = JBE.JBE_PERLET AND "
cQuery += "		JIG.JIG_HABILI = JBE.JBE_HABILI AND "
cQuery += "		JIG.JIG_CODSER = '001' AND "
cQuery += "		JIG.D_E_L_E_T_ <> '*' "
cQuery += "INNER JOIN " + RetSqlName("JF6") + " JF6 ON "
cQuery += "		JF6.JF6_FILIAL = '" + xFilial("JF6") + "' AND "
cQuery += "		JF6.JF6_CODFOR = JIG.JIG_CODFOR AND "
cQuery += "		JF6.D_E_L_E_T_ <> '*' "
cQuery += "LEFT JOIN " + RetSqlName("JC1") + " JC1 ON "
cQuery += "		JC1.JC1_FILIAL = '" + xFilial("JC1") + "' AND "
cQuery += "		JC1.JC1_TIPO IN ('2','3') AND "
cQuery += "		JC1.JC1_CLIENT = JIE.JIE_CLIENT AND "
cQuery += "		JC1.JC1_LOJA = JIE.JIE_LOJA AND "
cQuery += "		JC1.D_E_L_E_T_ <> '*' "
cQuery += "WHERE 
cQuery += "		JIE.JIE_FILIAL = '" + xFilial("JIE") + "' AND "
cQuery += "		JIE.JIE_NUMRA = '" + cNumRA + "' AND "
cQuery += "		JIE.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY JIE.JIE_NUMRA, JIE.JIE_CODPLA, JIE.JIE_CLIENT, JIE.JIE_LOJA, JIG.JIG_CODFOR "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )

Do While ! EoF() 

	If TRB->JC1_PERC > 0 
		nRet += TRB->( (JF6_VALTOT * JC1_PERC) / 100)
	Else	
		nRet += TRB->JF6_VALTOT
	EndIf
	     
	dbSkip()

EndDo                                             
              
dbCloseArea()
dbSelectArea("JC5")

RestArea( aArea )

Return( nRet )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A240WhenDoad ºAutor³ Gustavo Henrique º Data ³  09/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna se deve editar o campo de RA Doador, apenas para osº±±
±±º          ³ casos de bolsas de estudo do tipo 8=Irmao.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A240WhenDoad()
Return( (Posicione("JC4", 1, xFilial("JC4")+GDFieldGet("JC5_TIPBOL"), "JC4_TPCONV") == "8") )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GetServ  ºAutor  ³Gustavo Henrique    º Data ³  10/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca os servicos do curso, periodo letivo e habilitacao   º±±
±±º          ³ em que o aluno estah matriculado.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetServ(cCurso,cPerLet,cHabilitacao)
Local aRet		:= {}
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()

cQuery := "select JAR_CODCUR, JAR_PERLET, JAR_HABILI "
cQuery += "  from "+RetSQLName("JAR")+" JAR"
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JAR_CODCUR = '"+cCurso+"'"
cQuery += "   and JAR_PERLET >= '"+cPerLet+"'"
if !Empty( cHabilitacao )
	cQuery += "   and JAR_HABILI = '"+cHabilitacao+"'"
endif
cQuery += " order by JAR_CODCUR, JAR_PERLET, JAR_HABILI"

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),cAlias,.F.,.F.)

while (cAlias)->( !eof() )
	(cAlias)->( aAdd( aRet, Array(6) ) )
	aRet[len(aRet),1] := JAR_PERLET == cPerLet .and. Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_VALOR") == "1"	// Marcado?
	aRet[len(aRet),2] := "001"	// Codigo do servico
	aRet[len(aRet),3] := Alltrim( Posicione("JI7",1,xFilial("JI7")+"001","JI7_DESSER") )+" "+Alltrim( cCurso )+", "+cPerLet+if( !Empty(cHabilitacao), ", HABILITAÇÃO EM "+Upper(Alltrim(Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC"))), "")	// Descricao
	aRet[len(aRet),4] := aRet[len(aRet),1]	// Pode desmarcar?
	aRet[len(aRet),5] := cCurso+cPerLet+cHabilitacao	// Chave
	aRet[len(aRet),6] := ACServPag( M->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, "001", cCurso+cPerLet+cHabilitacao )

	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A240IsBlockPermBolsa³Autor: Renato Ceadareanu º Data ³  24/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Retorna se o usuario logado tem permissao para edição da bolsa 	 º±±
±±º          ³ do aluno caso esteja fora do periodo de matricula	      		 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                          		 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A240IsBlockPermBolsa( oGetF2 ) 
Local lBlock	:= .F.
Local aUser 	:= {}                                                                                
Local aArea  	:= GetArea()
Local nPosCur 	:= aScan( aHeaderF2, { |x| Alltrim(x[2]) == "JC5_CURSO" } )
Local cCodCur 	:= aCols[n][nPosCur]
Local cPerLet	:= ""
Local cHabili	:= ""
Local cQuery 	:= "" 
Local nPos		:= 0

if Empty(cCodCur)
	JBE->( dbSetOrder(3) ) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
	if JBE->(DbSeek(xFilial("JBE")+"1"+M->JA2_NUMRA)) .or. ( JBE->(DbSeek(xFilial("JBE")+"2"+M->JA2_NUMRA)) .and. JBE->JBE_SITUAC == "1" ) //Matriculado ou Pre-Matriculado
		cCodCur := JBE->JBE_CODCUR
	endif
endif

if !Empty(cCodCur)     

	//Verifica se o usuario possui acesso ao modulo do Financeiro (SIGAFIN)
	PswSeek(__CUSERID)                      
	aUser := PswRet()

	nPos := Ascan(aUser[3],{|x| substr(x,1,2) == "06"})
	If nPos > 0 
	    if Subs(aUser[3][nPos],3,1) == "X"
	         lBlock := .T.
	    else
	         lBlock := .F.	    
	    endif
	else
	    lBlock := .T.		
	endif 
	if lBlock
		cQuery := "SELECT MAX(R_E_C_N_O_) RECJBE "
		cQuery += "  FROM "+RetSQLName("JBE")+" JBE "
		cQuery += " WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
		cQuery += "   AND JBE_NUMRA  = '"+M->JA2_NUMRA+"'"
		cQuery += "   AND JBE_CODCUR = '"+cCodCur+"'"
		cQuery += "   AND D_E_L_E_T_ = ' '"
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),"QRYALU",.F.,.F.)
		
		if QRYALU->( !EoF() )
			JBE->( dbGoTo( QRYALU->RECJBE ) )
			cPerLet := JBE->JBE_PERLET
			cHabili := JBE->JBE_HABILI
			
			QRYALU->( dbCloseArea() )
			                         
			dbSelectArea("JAR")
			JAR->( dbSetOrder(1) ) //JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
			JAR->( dbSeek(xFilial("JAR")+cCodCur+cPerLet+cHabili) )
			if dDataBase >= JAR->JAR_DTMAT1  .AND.  dDataBase <= JAR->JAR_DTMAT2 
			    lBlock := .F.
			else
				lBlock := .T.
			endif
		else
			lBlock := .F.
		endif
	endif 
endif

if lBlock //Bloqueia
	MsgStop(STR0121) //"Nao é possível alterar a bolsa"
	oGetF2:LACTIVE := .F. //Para nao permitir editar o aCols de bolsas
else
	oGetF2:LACTIVE := .T. //Para permitir editar o aCols de bolsas
endif


if ExistBlock("AC240USU")
 	lLibera := ExecBlock("AC240USU")
	oGetF2:LACTIVE := lLibera

endif



RestArea( aArea )

return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A240ExitJBE   ³ Autor ³Alberto Deviciente³ Data ³27/Set/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada do codigo do curso na bolsa                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240ExitJBE(cCodCur)
Local lRet 		:= .T.
Local aAreaAnt 	:= GetArea()
Local aAreaJBE 	:= JBE->(GetArea())
Local lExist    := .F.

JBE->(dbSetOrder(3)) //JBE_FILIAL+JBE_ATIVO+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA

lExist := JBE->(DbSeek(xFilial("JBE")+"1"+M->JA2_NUMRA+cCodCur)) .or. ( JBE->(DbSeek(xFilial("JBE")+"2"+M->JA2_NUMRA+cCodCur)) .and. JBE->JBE_SITUAC == "1" ) //Matriculado ou Pre-Matriculado

if !lExist
	Help(" ", 1, "REGNOIS")
	lRet := .F.
EndIf

 If lRet
  If (GEExistCpo('JBE','1'+M->JA2_NUMRA+M->JC5_CURSO,3)) .or. (GEExistCpo('JBE','2'+M->JA2_NUMRA+M->JC5_CURSO,3))
   lRet := .T.
  Else
   lRet := .F.
  endIf 
  
endif


JBE->(RestArea(aAreaJBE))
RestArea(aAreaAnt)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A240CodCli	 ³ Autor ³   Marcio Menon   ³ Data ³ 26/02/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o código do cliente da bolsa empresa digitado  ³±±
±±³          ³ no campo JC5_CLIENT é diferente do código do cliente aluno.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional - ACAA240                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A240CodCli(cClient)

Local lRet      := .T.
Local lACBolem 	:= GetNewPar("MV_ACBOLEM",.F.)
Local cLoja		:= "01"

If !lACBolem
	If JA2->JA2_CLIENT == cClient .And. JA2->JA2_LOJA == cLoja
	    MsgAlert(STR0126,STR0078)	//"Não pode ser utilizado o código de cliente do aluno. Favor escolher outro cliente."
    	lRet := .F.
	EndIf
EndIf

Return lRet               
                               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()

Local  aRet := {}
Local  i
Local  aRotina  	:= {	{ STR0001, "AxPesqui" , 0, 1 },;  		// "Pesquisar"
							{ STR0002, "Aca240Man", 0, 2 },;  		// "Visualizar"
							{ STR0003, "Aca240Man", 0, 3, 81 },;  	// "Incluir"
							{ STR0004, "Aca240Man", 0, 4, 82 },;  	// "Alterar"
							{ STR0005, "Aca240Man", 0, 5, 3 },;  	// "Excluir"
							{ STR0009, "Aca240Leg", 0, 6 } }	  	// "Legenda"

//Ponto de Entrada para inclusao de novos botoes na Browse (aRotina)
If ExistBlock( "AC240Bot" )
	aRet := ExecBlock( "AC240Bot", .F., .F., {len(aRotina)} )
	For i:=1 to len(aRet)
		aAdd(aRotina,aRet[i])
	Next i
endif
Return aRotina 


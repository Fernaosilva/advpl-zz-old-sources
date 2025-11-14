#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'TMSAW10.CH'
//-- Diretivas indicando as colunas dos ajustes/reajustes 
#define AJCODPAS		1
#define AJPERAJU		2
#define AJPONPER		3
#define AJINTERV		4
#define AJVALMIN		5
#define AJPERDES		6
#define AJPERACR		7
#define AJVALAJU		8
#define AJEXCMIN		9
#define AJGRVINT		10
#define AJPERMDE		11
#define AJPERMAC		12
#define AJPERMAJ		13
#define AJITEM			14
#define AJCDRORI		15
#define AJCDRDES		16
#define AJVALATE		17

Static lTMW10DWA := ExistBlock("TMW10DWA")
Static lTMW10FPB := ExistBlock("TMW10FPB")
Static lTMW10PBR := ExistBlock("TMW10PBR")
Static lTMW10DVD := ExistBlock("TMW10DVD")
Static lTMW10DVO := ExistBlock("TMW10DVO")
Static lTMW10DVC := ExistBlock("TMW10DVC")
Static lTMW10MNT := ExistBlock("TMW10MNT")
Static lTMW10LIB := ExistBlock("TMW10LIB")

Static lTMSItCt  := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10  ³ Autor ³ Eduardo de Souza      ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Proposta Comercial - Wizard                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10()

Local aCores   := {}
Local aHlpPor1 := {"Componente baseado em Peso, o campo ","Calc.do Peso não pode ser 'Não Tem'."}
Local aHlpIng1 := {}
Local aHlpEsp1 := {}

Private cCadastro := OemToAnsi(STR0001) // 'Proposta Comercial'
Private aRotina   := MenuDef()

DbSelectArea('DWH')
DbSetOrder(1)

//-- Verifica a existencia de propostas vencidas.
DW7->(DbSetOrder(5))
If DW7->(MsSeek(xFilial("DW7")+cFilAnt+"1")) .Or. ;
	DW7->(MsSeek(xFilial("DW7")+cFilAnt+"2"))
	If DW7->DW7_PRZVLD < dDataBase
		If MsgYesNo(OemToAnsi(STR0036)) // "Existem propostas vencidas, deseja cancelar todas ?"
			//-- Processa Canceladas
			MsgRun(OemToAnsi(STR0038),OemToAnsi(STR0037),{|| TmsAW10Venc() } ) // "Cancelando propostas vencidas..." ### "Aguarde..."
		EndIf
	EndIf
EndIf

//Cria as Tabelas de Manutencao.
DBSelectArea("DWI")
DBSelectArea("DWJ")            
DBSelectArea("DWK")

DbSelectArea('DW7')
DbSetOrder(1)

Aadd(aCores,{"DW7_STATUS=='1'",'BR_AMARELO'	}) // Pendente
Aadd(aCores,{"DW7_STATUS=='2'",'BR_VERDE'		}) // Em Aberto
Aadd(aCores,{"DW7_STATUS=='3'",'BR_AZUL'		}) // Aprovado
Aadd(aCores,{"DW7_STATUS=='4'",'BR_VERMELHO'	}) // Reprovado
Aadd(aCores,{"DW7_STATUS=='9'",'BR_CINZA'		}) // Cancelado

mBrowse(6,1,22,75,'DW7',,,,,,aCores)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSW10Mnt ³ Autor ³ Eduardo de Souza      ³ Data ³ 24/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao - Proposta Comercial                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10Mnt(ExpC1,ExpN1,ExpN2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Mnt(cAlias,nReg,nOpcx)

Local oDlg
Local oEnchDW7
Local oEnchDW8
Local oEnchDW9
Local aButtons   := {}
Local aSize      := {}
Local aInfo      := {}
Local aObjects   := {}
Local aPosObj    := {}
Local aPosObjF   := {}
Local aTitulos   := {}
Local aPaginas   := {}
Local nControl   := 0
Local aNoFields  := {}
Local aYesFields := {}
Local nOpca      := 0
Local aAreaDW7   := {}
Local cFilOri    := cFilAnt
Local cNumPro    := ''
Local cMay       := ''
Local aVisual    := {}
Local cNoFields  := ''
Local cCod       := ''
Local cLoja      := ''
Local cSeekDWD   := xFilial('DWD')+Repl('z',Len(DW7->DW7_FILORI))+Replicate('z',Len(DW7->DW7_NUMPRO))
Local nA			  
Local cNumPri    := ''
Local lProDig    
Local nCnt1      := 0
Local nCnt       := 0 
Local cNumOri    := ''
Local lRetPE     := .F.

Private oFolder
Private oGetD
Private aSetKey   := {}
Private aCols     := {}
Private aHeader   := {}
Private cCodNeg   := ''
Private cSerAnt   := ''
Private aEstados  := {}
Private aEstTrp   := {}
Private cRegOri   := ''
Private cRegDes   := ''
Private lTransp   := .F.
Private lTodos    := .F.
Private lPraca    := .F.
Private lCapInt   := .F.
Private lCapIntP  := .F.
Private aValFx    := {}
Private aDesEst   := {}
Private cCdrOri   := CriaVar("DT0_CDRORI",.F.)
Private cCdrDes   := CriaVar("DT0_CDRDES",.F.)
Private lGrvDW8   := .F.
Private lGrvSUS   := .F.
Private lSUSComp  := .F.
Private aSUSComp  := {}
Private lGrvEst   := .F.
Private lGrvDWI   := .F.
Private lGrvDWJ   := .F.
Private lAchouDW8 := .F.
Private lAchouSUS := .F.
Private cEstDW7   := ''
Private cTipFre   := ''
Private aPolCom   := {} 
Private lAprova   := .F.
Private aAlter
Private aAlterGD
Private aPenden   := {}
Private cStatus   := StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
Private lReajuste := .F.
Private cTextoObs := ''
Private lStatus	:= .F.

nOpcx := aRotina[nOpcx][4]

//-- Controle da Proposta por mais de um usuario
If nOpcx <> 3 .AND. nOpcx <> 2
	If !SoftLock("DW7")
		Return .F.	
	EndIf
EndIf

//-- Ponto de Entrada 
If lTMW10MNT
	lRetPE := ExecBlock( 'TMW10MNT', .F., .F., {nOpcx} )
	If ValType(lRetPE) <> 'L'
		lRetPE:= .F.
	EndIf
	If !lRetPE
		Return .F.
	EndIf
EndIf

//-- Apresenta a pendencia na visualizacao.
If nOpcx <> 2 .And. ( nOpcx == 3 .Or. DW7->DW7_STATUS <> StrZero(1,Len(DW7->DW7_STATUS)) ) //-- Pendente
	cNoFields += 'DW7_PENDEN'
EndIf
//-- Apresenta a reprovacao na visualizacao.
If nOpcx <> 7 .And. !( nOpcx == 2 .And. DW7->DW7_STATUS == StrZero(4,Len(DW7->DW7_STATUS)) )
	cNoFields += 'DW7_MOTREP'
EndIf

//-- Aprovacao da proposta
If nOpcx == 7
	Help("", 1, "TMSAW1053", , "Esta opção não esta disponível, favor entrar em contato com o suporte TOTVS." , 1, 0) //"Esta opção não esta disponível, favor entrar em contato com o suporte TOTVS."
	Return .F.
	
	lAprova := .T.
	nOpcx   := 4
EndIf

//-- Reajuste e Copia de proposta comercial
If nOpcx == 8 .Or. nOpcx == 9
	If nOpcx == 8 //Reajuste		
		lReajuste := .T.
		//-- Somente podera ser reajustada as proposta em aberto ou aprovada.
		IF (DW7->DW7_STATUS == StrZero(1,Len(DW7->DW7_STATUS)) .OR. ;
							  DW7->DW7_STATUS == StrZero(4,Len(DW7->DW7_STATUS)) .OR. ;
							  DW7->DW7_STATUS == StrZero(9,Len(DW7->DW7_STATUS)))
			Help("",1,"TMSAW1026") //"Para reajustar uma proposta ela deverá estar com Status 'Em Aberto' ou 'Aprovada"
			Return .F.
		EndIf           

	   IF !Empty(DW7->DW7_NUMPRI)
			Help("",1,"TMSAW1016",,STR0114,1) //"Negociacao comercial esta vinculada a outra proposta."
			Return .F.			
		EndIf
	   
		cFilOri := DW7->DW7_FILORI
		cNumPro := DW7->DW7_NUMPRO			
		aAreaDW7 := DW7->(GetArea())
		DW7->(DbSetOrder(3))
		If ( DW7->(MsSeek(xFilial("DW7")+DW7->DW7_CODCLI+DW7->DW7_LOJCLI+DW7->DW7_SERVIC+StrZero(1,Len(DW7->DW7_STATUS)))) .Or. ;
			DW7->(MsSeek(xFilial("DW7")+DW7->DW7_CODCLI+DW7->DW7_LOJCLI+DW7->DW7_SERVIC+StrZero(2,Len(DW7->DW7_STATUS)))) ) .And. ;
			DW7->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) //-- Reajuste
			Help("",1,"TMSAW1022",,STR0113,1) //"Ja existe proposta de reajuste para esse cliente / servico."
			RestArea( aAreaDW7 )						
			Return .F.
		EndIf        
		//-- Preparando a Inclusao do Reajuste do Cliente Na proposta complementar
		nRecNumPro := 0
		DW7->(DbSetOrder(4))
		If DW7->(DbSeek(xFilial("DW7")+cFilOri+cNumPro))
	   	nRecNumPro := DW7->(Recno())
		EndIf
		RestArea( aAreaDW7 )			
      cNumOri := DW7->DW7_NUMPRO      
	EndIf              

	If nOpcx == 9 //Copia
		//-- Somente podera ser copiada a proposta pendente, em aberto ou aprovada.
		IF (DW7->DW7_STATUS == StrZero(4,Len(DW7->DW7_STATUS)) .OR. ;
								  DW7->DW7_STATUS == StrZero(9,Len(DW7->DW7_STATUS)))
			Help("",1,"TMSAW1052") //"O status da proposta nao permite a Copia."
			Return .F.
		EndIf        
	   IF !Empty(DW7->DW7_NUMPRI)
			Help("",1,"TMSAW1016",,STR0114,1) //"Negociacao comercial esta vinculada a outra proposta."
			Return .F.			
		EndIf

	   IF !Empty(DW7->DW7_NUMORI)
			Help("",1,"TMSAW1016",,STR0131,1) //"Não e permitida a copia de proposta do tipo Reajuste"
			Return .F.			
		EndIf
	
		//-- Preparando a Inclusao da proposta complementar
		cFilOri := DW7->DW7_FILORI
		cNumPro := DW7->DW7_NUMPRO			
		aAreaDW7 := DW7->(GetArea())

		nRecNumPro := 0
		DW7->(DbSetOrder(4))
		If DW7->(DbSeek(xFilial("DW7")+cFilOri+cNumPro))
			nRecNumPro := DW7->(Recno())
		EndIf
		RestArea( aAreaDW7 )			
		
		cNumOri := DW7->DW7_NUMPRO    
	EndIf

	If !MsgYesNO(STR0072) //"Esta opção grava os dados definitivamente em uma nova Proposta, Deseja Continuar?"
		Return .F.
	Endif     

	TmsAW10Cop() //Copia os Dados da Proposta atual para uma nova
    
	//-- Preparando a Inclusao do Reajuste do Cliente Na proposta complementar
	If nRecNumPro > 0		
		cNumPro := DW7->DW7_NUMPRO
		DW7->(DbGoto(nRecNumPro))
		TmsAW10Cop(cNumPro) 
	EndIf
	nOpcx     := 2 
	cTextoObs := MSMM(DW7->DW7_CODOBS)	      
	
EndIf	

//-- Verifica se podera ser efetuada a manutencao da proposta.
If	!( nOpcx == 5 .And. DW7->DW7_STATUS == StrZero(9,Len(DW7->DW7_STATUS)) ) .And. ; //-- Cancelada
	( nOpcx == 4 .Or. nOpcx == 5 ) .And. ;
	DW7->DW7_STATUS <> StrZero(1,Len(DW7->DW7_STATUS)) .And. ; //-- Pendente
	DW7->DW7_STATUS <> StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
	Help("",1,"TMSAW1001",,STR0124,1) //"Somente sera permitido a manutencao de proposta pendente ou em aberto."
	Return .F.                                
EndIf

//-- Somente podera ser aprovada as proposta em aberto.
If lAprova .And. DW7->DW7_STATUS <> StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
	Help("",1,"TMSAW1026",,STR0125,1) //"O status da proposta nao esta em aberto."
	Return .F.
EndIf

//-- Somente podera ser liberada as propostas pendentes
If nOpcx == 6 
	If DW7->DW7_STATUS <> StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
		Help("",1,"TMSAW1019",,STR0126,1) //"O status da proposta nao esta pendente."
		Return .F.
	EndIf
	If ( DW7->DW7_TIPPRO != StrZero(2,Len(DW7->DW7_TIPPRO)) ) .And. Posicione("DW5",1,xFilial("DW5")+DW7->DW7_CODNEG,"DW5_NEGCMP") == StrZero(1,Len(DW5->DW5_NEGCMP)) //-- Reajuste
		aAreaDW7:= DW7->(GetArea())
		DW7->(dbSetOrder(4))
		If DW7->(!dbSeek(xFilial("DW7")+DW7->DW7_FILORI+DW7->DW7_NUMPRO))
			MsgAlert(STR0053) //"Não existe proposta complementar vinculada a esta proposta"
			RestArea(aAreaDW7)
			Return .F.
		EndIf
		RestArea(aAreaDW7)
	EndIF
EndIf

//-- Permite a digitacao dos campos apenas na inclusao e na alteracao.
If nOpcx <> 3 .And. nOpcx <> 4
	aAlter   := {}
	aAlterGD := {}
EndIf

Aadd(aSetKey ,{ VK_F4      , {|| TMSAW10Est(Iif(Empty(M->DW7_NUMPRI),IIf(lAprova,2,nOpcx),2)) } } )
aAdd(aButtons,{ "WEB"      , {|| TMSAW10Est(Iif(Empty(M->DW7_NUMPRI),IIf(lAprova,2,nOpcx),2)) } , STR0018 + "...    F4 ", STR0062 } ) //"Selecao de Estados" //"Estados"

Aadd(aSetKey ,{ VK_F5      , {|| TmsAW10FEst(IIf(lAprova,2,nOpcx)) } } )
aAdd(aButtons,{ "PRECO"    , {|| TmsAW10FEst(IIf(lAprova,2,nOpcx))} , STR0027 + "...    F5 ", STR0080 } ) //"Proposta em Branco //"Em Branco"

Aadd(aSetKey ,{ VK_F6      , {|| TmsAW10Fx(Iif(lAprova,2,nOpcx)) } } )
Aadd(aButtons,{ "RELATORIO", {|| TmsAW10Fx(Iif(lAprova,2,nOpcx)) }, STR0016+"/"+STR0081 + "...    F6 ", STR0082 } ) //'Faixa diferenciada' //"Desconto "###"Dif/Desc"

Aadd(aSetKey ,{ VK_F7      , {|| TmsAW10Cli(Iif(lAprova,2,nOpcx),@oEnchDW7) } } )
aAdd(aButtons,{ "USER"     , {|| TmsAW10Cli(Iif(lAprova,2,nOpcx),@oEnchDW7)} , STR0021 + "...    F7 ", STR0083} ) //"Cliente Novo" //"Client.Novo"

Aadd(aSetKey ,{ VK_F8      , {|| TmsAW10Per(Iif(lAprova,2,nOpcx)) } } )
aAdd(aButtons,{ "BMPUSER"  , {|| TmsAW10Per(Iif(lAprova,2,nOpcx))} , STR0010 + "...    F8 ", STR0010 } ) //"Perfil"

//-- Atualiza as variaveis utilizadas na tela de Estados.
If nOpcx <> 3
	cCdrOri := DW7->DW7_CDRORI
	TMSAW10Reg(cCdrOri,@cRegOri)
	cCdrDes := DW7->DW7_CDRDES
	TMSAW10Reg(cCdrDes,@cRegDes)
	If DW7->DW7_TIPPRC == "1"
		lPraca := .T.
	ElseIf DW7->DW7_TIPPRC == "2"
		lCapIntP := .T.
	ElseIf DW7->DW7_TIPPRC == "3"	
		lCapInt := .T.
	EndIf
	cEstDW7 := DW7->DW7_ESTADO
EndIf

//-- Teclas de Atalhos
TmsKeyOn( aSetKey )

//-- Monta os vetores com as opcoes no Folder
Aadd(aTitulos,OemToAnsi(STR0012))//"Ajuste"
Aadd(aPaginas,"AJUSTE")
nControl++

//-- Apresenta a pasta do contrato na aprovacao
If nOpcx == 2 .Or. lAprova
	Aadd(aTitulos,OemToAnsi(STR0011))//"Contrato"
	Aadd(aPaginas,"CONTRATO")
	nControl++
EndIf

//-- Dimensoes padroes
aSize   := MsAdvSize()
AAdd( aObjects, { 100, 050, .T., .T. } )
AAdd( aObjects, { 100, 050, .T., .T. } )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj  := MsObjSize( aInfo, aObjects ,.T.)

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

//-- Inicializa Proposta
SX3->(DbSetOrder(1))
SX3->(dBSeek('DW7'))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'DW7'
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		If SX3->X3_CAMPO $ cNoFields
			SX3->(DbSkip())
			Loop	                      
		EndIf
		Aadd( aVisual, SX3->X3_CAMPO)
		If( SX3->X3_CONTEXT == 'V' .Or. Inclui )
			M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
		Else
			M->&( SX3->X3_CAMPO) := DW7->(FieldGet(FieldPos(SX3->X3_CAMPO)))
		EndIf                                            		     
	EndIf	
	SX3->(DbSkip())
EndDo                     

//-- Proposta Interncional
lProDig  := Type('M->DW7_PRODIG') != 'U'

//-- Incializa o politica comercial
If nOpcx <> 3
	cTipFre   := M->DW7_TIPFRE
	aPolCom   := TMSAW10PC(M->DW7_TIPFRE,M->DW7_SERVIC,Iif(lTMSItCt,M->DW7_CNEGCT,""))
	//-- Verifica se eh propostas de reajuste.
	lReajuste := ( M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) ) 
EndIf

//-- Inicializa Cliente
SUS->(DbSetOrder(1))
cCod  := Left(M->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
cLoja := Left(M->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
If SUS->(MsSeek(xFilial("SUS")+cCod+cLoja)) //-- Nao copia cliente
	RegToMemory("SUS",.F.)
	lAchouSUS := .T.
Else
	RegToMemory("SUS",.T.)
EndIf

//-- Inicializa Perfil
DW8->(DbSetOrder(1))
If DW8->(MsSeek(xFilial("DW8")+M->DW7_FILORI+M->DW7_NUMPRO)) //-- Nao copia perfil
	RegToMemory("DW8",.F.)
	lAchouDW8 := .T.
Else
	RegToMemory("DW8",.T.)
EndIf

//-- Proposta Comercial
oEnchDW7 := MsMGet():New("DW7",nReg,nOpcx,,,,aVisual,aPosObj[1],aAlter,3,,,,,,.T.)

//--Montagem do Folder
oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitulos,aPaginas,oDlg,,,,.T.,.F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1])

oFolder:aPrompts[1] := OemToAnsi(STR0012) //"Ajuste"

//-- Apresenta a pasta do contrato na aprovacao
If nOpcx == 2 .Or. lAprova
	oFolder:aPrompts[2] := OemToAnsi(STR0011) //"Contrato" 
EndIf

If !lReajuste
	Aadd(aNoFields,"DWA_PERMDE")
	Aadd(aNoFields,"DWA_PERMAC")
	Aadd(aNoFields,"DWA_PERMAJ")
EndIf


//-- Inicializa Ajustes - Carrega aCols / aHeader
TMSFillGetDados(Iif(lAprova,2,nOpcx), "DWA", 1, xFilial("DWA") + M->DW7_FILORI + M->DW7_NUMPRO, Iif(nOpcx <> 3,{ || DWA->DWA_FILIAL + DWA->DWA_FILORI + DWA->DWA_NUMPRO }, {|| ''}), { || .T. }, aNoFields, aYesFields)
oGetD:=MSGetDados():New(000, 000, aPosObj[2,3]-aPosObj[2,1]-12, aPosObj[2,4]-aPosObj[2,2]-1, Iif(lAprova,2,nOpcx), 'TMSAW10LOk(1)','TMSAW10TOk(1)',, nOpcx<>2	,aAlterGD,,,,,,,'AllWaysFalse',oFolder:aDialogs[1])
oGetD:oBrowse:bAdd := { || .f. } // Nao Permite a inclusao de Linhas

//-- Apresenta a pasta do contrato na aprovacao
If nOpcx == 2 .Or. lAprova
	//-- Inicializa Contrato
	DW9->(DbSetOrder(1))
	If DW9->(MsSeek(xFilial("DW9")+M->DW7_FILORI+M->DW7_NUMPRO))
		RegToMemory("DW9",.F.)
	Else
		RegToMemory("DW9",.T.)
		M->DW9_FATCUB := Posicione("DW5",1,xFilial("DW5")+DW7->DW7_CODNEG,"DW5_FATCUB")
	EndIf
	//-- Atualiza as variaveis com dados do perfil.
	If lAprova .And. lAchouDW8
		M->DW9_TAXCTR := M->DW8_TAXCTR
		M->DW9_PESCTR := M->DW8_PESCTR
		M->DW9_NFCTR  := M->DW8_NFCTR
		M->DW9_AJUOBR := M->DW8_AJUOBR
		M->DW9_AGRNFC := M->DW8_AGRNFC
	EndIf
	oEnchDW9:= MsMGet():New("DW9",DW9->(Recno()),nOpcx,,,,,{ 000,000,aPosObj[2,3]-aPosObj[2,1]-12,aPosObj[2,4]-aPosObj[2,2]-1},aAlter,3,,,,oFolder:aDialogs[2],,.T.,,,.T.)
EndIf

//-- Incializa o array de estados
If nOpcx <> 3
	TMSAW10Est(Iif(lAprova,2,nOpcx),.F.)
	For nA := 1 To Len(aCols)	
		n := nA
		TmsAW10Fx(Iif(lAprova,2,nOpcx),.F.)
	Next	

	//-- Inicializa descontos por regiao
	SaveInter()
	aHeadDWA := AClone(aHeader)
	aColsDWA := AClone(aCols)
	aCols    := {}
	aHeader  := {}

	If !lReajuste
		aNoFields := {}
		Aadd(aNoFields,"DWD_PERMDE")
		Aadd(aNoFields,"DWD_PERMAC")
		Aadd(aNoFields,"DWD_PERMAJ")
	EndIf
	//-- Sempre cria aCols e aHeader em branco
	TMSFillGetDados(Iif(lAprova,2,nOpcx), "DWD", 1, cSeekDWD,{ || .T. }, { || .T. }, aNoFields, aYesFields)
	TMSAW10PBrc(nOpcx,aHeadDWA,aColsDWA)
	RestInter()
EndIf

oGetD:ForceRefresh()

// Ajusta SXE e SXF caso estejam corrompidos.
If nOpcx == 3 
	aAreaDW7:= DW7->(GetArea())
	cFilOri := M->DW7_FILORI
	cNumPro := M->DW7_NUMPRO
	cMay    := AllTrim(xFilial('DW7'))+cFilOri+cNumPro
	FreeUsedCode()
	DW7->(DbSetOrder(1))
	While DW7->(dbSeek(xFilial('DW7')+cFilOri+cNumPro)) .Or. !MayIUseCode(cMay)
		//-- Confirma numero
		ConfirmSX8()
		cNumPro := CriaVar("DW7_NUMPRO")
		FreeUsedCode()
		cMay := AllTrim(xFilial('DW7'))+cFilOri+cNumPro
	EndDo
	M->DW7_NUMPRO := cNumPro
	RestArea(aAreaDW7)
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(oGetD:TudoOk() .And. TMSW10Obr(nOpcx),(oDlg:End(),nOpca := 1),.F.) }, ;
																{|| oDlg:End() },, aButtons ) CENTERED

If nOpcx <> 2 
	If nOpca == 1
		If !lAprova .And. ( nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 5 )
			//-- Confirma numero
			Begin Transaction
				TMSAW10Grv(nOpcx)
				If lProDig .And. M->DW7_PRODIG == "1" .And. nOpcx <> 5//-- Proposta Digitada
					TMSAW10Dig(nOpcx)
					If (nOpcx == 4 .And. lGrvDWJ)		                                                 
						//-- Altera servico no ajustes da proposta
						MsgRun(STR0037,,{|| TMSAW10Sju() })  //"Aguarde"
					EndIf
				Else
					If nOpcx <> 4 .OR. (nOpcx == 4 .And. lGrvDWI)		
						//-- Inclui ajustes da proposta
						MsgRun(OemToAnsi(STR0076),OemToAnsi(STR0037),{|| TMSAW10Aju(nOpcx) })  //"Aguarde, gerando ajustes na Manutenção da proposta..."" ### "Aguarde..."
					EndIf
					If (nOpcx == 4 .And. lGrvDWJ)		                                                 
						//-- Altera servico no ajustes da proposta
						MsgRun(STR0037,,{|| TMSAW10Sju() })  //"Aguarde"												
					EndIf
				EndIf					
			End Transaction
			If (__lSX8)  
				If	!lAchouSUS .And. Inclui
					ConfirmSX8() //-- Confirma numero do SUS			
				EndIf 
				ConfirmSX8()
			EndIf
		ElseIf nOpcx == 6 //-- Liberacao da proposta
			Begin Transaction
				TMSAW10Lib()
			End Transaction					
		ElseIf lAprova //-- Aprovacao da proposta	
			Begin Transaction
				TMSAW10Grv()
			End Transaction								
			TMSAW10Apr()
		EndIf
	Else
		//-- Volta numero
		If	(__lSX8)
			If	!lAchouSUS .And. Inclui
				RollBackSX8() //-- Volta numero do SUS			
			EndIf
			RollBackSX8()
		EndIf	
	EndIf
	//-- Controle da Proposta por mais de um usuario
	If nOpcx <> 3 
		DW7->(MsUnlock())
	EndIf	
EndIf

//-- Teclas de Atalhos
TmsKeyOff( aSetKey )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Leg³ Autor ³ Eduardo de Souza      ³ Data ³ 27/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a Legenda                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Leg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Leg()

Local aStatus := {}

Aadd( aStatus, {'BR_AMARELO' , OemToAnsi(STR0022) } ) // 'Pendente'
Aadd( aStatus, {'BR_VERDE'   , OemToAnsi(STR0013) } ) // 'Em Aberto'
Aadd( aStatus, {'BR_AZUL'    , OemToAnsi(STR0015) } ) // 'Aprovada'
Aadd( aStatus, {'BR_VERMELHO', OemToAnsi(STR0014) } ) // 'Reprovado'
Aadd( aStatus, {'BR_CINZA'   , OemToAnsi(STR0051) } ) // 'Cancelado'

BrwLegenda( cCadastro, OemToAnsi(STR0017), aStatus ) //'Status'

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Vld³ Autor ³ Eduardo de Souza      ³ Data ³ 27/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos campos                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Vld()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Vld(cCampo)

Local lRet       := .T.
Local aAreaDW7   := {}
Local nValMin    := 0
Local nCnt       := 0
Local nValor     := 0
Local nSeek      := 0
Local aItContrat := {}
Local nDiasVld   := GetMv("MV_VLDPRO",.F.,30)
Local lPonPer    := .F.
Local lTMW10Obs  := ExistBlock("TMW10OBS")
Local nCnt1		  := 0 
Local cYesFields := "DW7_CODCLI,DW7_LOJCLI,DW7_NOMCLI,DW7_SERVIC,DW7_DESSER,DW7_CODVEN,DW7_NOMVEN,DW7_FATMED,DW7_VALMER,DW7_COND,DW7_CODPRO,DW7_DESPRO,DW7_TAXEMB"
Local nRecSX3    := 0
Local cCpoSX3    := ''
Local lIncluiOld := INCLUI
Local cPolSev	  := ''
Local nPos		  := 0
Local nMud       := 0
Default cCampo   := ReadVar()

DbSelectArea("SX3")
dbSetOrder(2)	
SX3->(DbSeek('DW7_FATCUB'))
If ( (UPPER(StrTran(StrTran((AllTrim(SX3->X3_RELACAO)),' ',''),"'",'"'))!= 'VAL(GETMV("MV_FATCUB",,0))' ))
    nMud:=1
ElseIf ( !empty(VAL(GETMV("MV_FATCUB",,0))) )
	M->DW7_FATCUB := VAL(GETMV("MV_FATCUB",,0))
	nMud:=1
Endif

If cCampo == 'M->DW7_DATA'
	M->DW7_PRZVLD := M->DW7_DATA + nDiasVld
	
ElseIf cCampo == 'M->DW7_CODNEG'

	If M->DW7_CODNEG <> cCodNeg
		If lRet := TMSW10Vld('M->DW7_NUMPRI')
			cCodNeg := M->DW7_CODNEG
			aCols   := {}
			DW5->(DbSetOrder(1))
			If DW5->(MsSeek(xFilial("DW5")+M->DW7_CODNEG))
				//-- Gatilha Taxa Embutida do tipo de negociacao
				M->DW7_TAXEMB := DW5->DW5_TAXEMB
				M->DW7_PRODIG := DW5->DW5_PRODIG
				DW6->(DbSetOrder(1))
				If DW6->(MsSeek(xFilial("DW6")+M->DW7_CODNEG))
					While DW6->(!Eof()) .And. DW6->DW6_FILIAL + DW6->DW6_CODNEG == xFilial("DW6") + M->DW7_CODNEG
						//-- Busca valor minimo na politica comercial.
						nValMin := 0
						lPonPer := .F.
						cPolSev := M->DW7_SERVIC						
						If Empty(cPolSev)
							DWE->(DbSetOrder(1))
							If DWE->(DBSeek(xFilial("DWE")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE))
								M->DW7_SERVIC :=  DWE->DWE_SERVIC
								M->DW7_DESSER := Tabela('L4',M->DW7_SERVIC,.F.)														
								If lTMSItCt
									M->DW7_CNEGCT :=  DWE->DWE_CNEGCT
								EndIf
							EndIf
						EndIf
						DWF->(DbSetOrder(1))
						If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_SERVIC+DW6->DW6_CODPAS))
							If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DWF->DWF_SERVIC))+DW6->DW6_CODPAS))
								nValMin := DWF->DWF_VALMIN
								lPonPer := ( DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) ) // Ponto Percentual
							EndIf
						Else
							nValMin := DWF->DWF_VALMIN
							lPonPer := ( DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) ) // Ponto Percentual
						EndIf
						//-- Inclui nova linha na aCols
						TMSA210Cols()
						n := Len(aCols)
						GDFieldPut('DWA_CODPAS',DW6->DW6_CODPAS,n)
						GDFieldPut('DWA_DESCRI',Posicione("DT3",1,xFilial("DT3")+DW6->DW6_CODPAS,"DT3_DESCRI"),n)
						GDFieldPut('DWA_VALMIN',nValMin,n)
						GDFieldPut('DWA_CALPES',DT3->DT3_CALPES,n)
						//-- Utiliza ponto percentual
						If lPonPer
							GDFieldPut('DWA_PONPER',StrZero(1,Len(DWF->DWF_DESC)),n) //-- Sim
						EndIf
						//-- Ponto de Entrada para inicializar o DWA
						If lTMW10DWA
							ExecBlock("TMW10DWA",.F.,.F.)
						EndIf
						DW6->(DbSkip())
					EndDo
				EndIf
				//-- Atualiza a politica comercial.
				aPolCom := TMSAW10PC(DW5->DW5_TIPFRE,M->DW7_SERVIC,Iif(lTMSItCt,M->DW7_CNEGCT,""))
				cTipFre := DW5->DW5_TIPFRE
				If ( nMud != 1 )
					M->DW7_FATCUB := DW5->DW5_FATCUB
				Endif
			EndIf
			oGetD:ForceRefresh()
			
			If !Inclui
				//-- Atualiza DWI
				lGrvDWI := .T.
				lStatus := .T.
			EndIf
	
		EndIf
	EndIf
	
	//Alimenta com a observacao do tipo de negociacao
	If Empty(M->DW7_CODCLI) .And. Empty(M->DW7_LOJCLI)
		DbSelectArea("DW5")
		DW5->(DbSetOrder(1))
		If DW5->(MsSeek(xFilial("DW5")+M->DW7_CODNEG))
			M->DW7_OBS := MSMM(DW5->DW5_CODOBS)
			cTextoObs  := M->DW7_OBS
		EndIf
	EndIf

ElseIf cCampo == 'M->DW7_SERVIC'

	If M->DW7_SERVIC <> cSerAnt
		cSerAnt := M->DW7_SERVIC
		If !Empty(M->DW7_SERVIC)
			//-- Valida o codigo do servico digitado.
			DC5->( DbSetOrder( 1 ) )
			If DC5->( ! MsSeek( xFilial('DC5') + M->DW7_SERVIC, .F. ) )
				Help(' ',1,'TMSA04013',,STR0030+M->DW7_SERVIC,4,1)
				lRet := .F.
			ElseIf DC5->DC5_TIPTRA <> M->DW7_TIPTRA
				Help("",1,"TMSAW1005",,STR0086,1) //"Tipo de transporte do servico diferente do tipo de transporte da negociacao."
				lRet := .F.
			ElseIf DC5->DC5_CATSER <> StrZero(1,Len(DC5->DC5_CATSER)) //-- Negociacao
				Help("",1,"TMSAW1020",,STR0087,1) //"Tipo de servico diferente de negociacao."
				lRet := .F.
			ElseIf M->DW7_TIPPRO == Strzero(2,Len(DW7->DW7_TIPPRO)) //-- Tipo Proposta 1=Normal ### 2=Reajuste
	
				TMSPesqServ('DW7',M->DW7_CODCLI,M->DW7_LOJCLI,,,@aItContrat,;
								.F., M->DW7_TIPFRE,,,, M->DW7_TABFRE, M->DW7_TIPTAB,,,cCdrOri,cCdrDes )
	
	
				nSeek := Ascan(aItContrat, { |x| x[3] == &(ReadVar()) })
				If nSeek == 0
					Help('',1,"TMSA05040") // Servico Invalido ...
					lRet := .F.
				EndIf
			EndIf
		EndIf
		//-- Atualiza a politica comercial.
		If lRet
			aPolCom := TMSAW10PC(M->DW7_TIPFRE,M->DW7_SERVIC)
	
			//-- Atualiza DWJ
			lGrvDWJ:= .T.
			//-- Recria Ajuste, pois o usuario pode ter informado dados que sejam invalidos para o servico atual
			If !Empty(M->DW7_SERVIC)
				cCodNeg := ' '
				TMSW10Vld('M->DW7_CODNEG')
			EndIf
		EndIf 
	EndIf
	
ElseIf cCampo == 'M->DW7_NUMPRI'
	If !Empty(M->DW7_NUMPRI)
		aAreaDW7 := DW7->(GetArea())
		DW7->(dbSetOrder(1))
		If DW7->(!dbSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRI))
			Help("",1,"REGNOIS") //Nao existe registro relacionado a este codigo.
			lRet := .F.
		ElseIf DW7->DW7_STATUS <> StrZero(9,Len(DW7->DW7_STATUS))
			lRet := ExistChav("DW7",M->DW7_FILORI+M->DW7_NUMPRI,4)
		EndIf			
		If lRet .And. !lReajuste
			If M->DW7_CODNEG == DW7->DW7_CODNEG
				Help("",1,"TMSAW1014",,STR0088,1) //"Negociacao comercial devera ser diferente da negociacao da proposta informada."
				lRet := .F.	
			ElseIf Posicione("DW5",1,xFilial("DW5")+DW7->DW7_CODNEG,"DW5_NEGCMP") <> StrZero(1,Len(DW5->DW5_NEGCMP)) //-- Negociacao complementar "Sim"
				Help("",1,"TMSAW1015",,STR0089,1) //"Negociacao comercial da proposta nao esta configurada para negociacao complementar."
				lRet := .F.	
			ElseIf M->DW7_TIPFRE <> DW5->DW5_TIPFRE
				Help("",1,"TMSAW1038",,STR0090,1) //"O tipo de frete da proposta complementar devera ser o mesmo da proposta principal."
				lRet := .F.	
			ElseIf M->DW7_TABFRE+M->DW7_TIPTAB == DW5->DW5_TABFRE+DW5->DW5_TIPTAB
				Help("",1,"TMSAW1039",,STR0091,1) //"O tabela de frete da proposta complementar devera ser diferente da proposta principal."
				lRet := .F.	
			EndIf
			//-- Inicializa campos da proposta principal
			If lRet
				//-- modifica INCLUI para atender campos virtuais
				INCLUI := .F.
				SX3->(dbSetOrder(1))
				SX3->(dbSeek("DW7"))
				While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DW7"
					SX3->(dbSkip())
					nRecSX3 := SX3->(Recno())
					SX3->(dbSkip(-1))
					If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. (AllTrim(SX3->X3_CAMPO) $ cYesFields .Or. SX3->X3_PROPRI == "U")
						cCpoSX3 := AllTrim(SX3->X3_CAMPO)
						If SX3->X3_CONTEXT == "V"
							M->&(cCpoSX3) := CriaVar(cCpoSX3)
						Else
							M->&(cCpoSX3) := DW7->(FieldGet(FieldPos(cCpoSX3)))
						EndIf
					EndIf
					SX3->(dbGoTo(nRecSX3))
				EndDo
				//-- Retorna INCLUI
				INCLUI := lIncluiOld
				//-- Inicializa variaveis da Proposta principal
				TmsAW10Pri()
			EndIf
		EndIf
		RestArea( aAreaDW7 )
	EndIf

ElseIf cCampo == 'M->DW7_STATUS'
	If lAprova .And. M->DW7_STATUS <> StrZero(3,Len(DW7->DW7_STATUS)) .And. ;
		M->DW7_STATUS <> StrZero(4,Len(DW7->DW7_STATUS))
		Help("",1,"TMSAW1027",,STR0092,1) //"Somente podera ser informado o status 'Aprovado' ou 'Reprovado'."
		lRet := .F.	
	EndIf

ElseIf cCampo == 'M->DWA_PROBRC'
	For nCnt:= 1 To Len(aCols) 
		GDFieldPut('DWA_PROBRC',M->DWA_PROBRC,nCnt) //-- Preenche todos os componentes para proposta em branco
	Next 
	
	//-- Atualiza DWI
	lGrvDWI := .T.
	
ElseIf cCampo == 'M->DWA_PERDES'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		If M->DWA_PERDES > 100
			Help("", 1, "TMSAW1017", , STR0139, 1) //-- Desconto nao pode ser maior que 100%
			lRet := .F.
		Else
			If ( lRet := TMSAW10Des(GDFieldGet("DWA_CODPAS",n),M->DWA_PERDES,,,,.T.,,,aClone(aEstados)))						
				GDFieldPut('DWA_PERACR',0,n)
				If GDFieldGet('DWA_PONPER',n) == "1" //-- Ponto percentual
					GDFieldPut('DWA_PERAJU',0,n)	
				Else				
					GDFieldPut('DWA_PERAJU',100-M->DWA_PERDES,n)	
				EndIf				
				//-- Atualiza DWI
				lGrvDWI := .T.
			EndIf
		EndIf
	EndIf

ElseIf cCampo == 'M->DWA_PERACR'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		GDFieldPut('DWA_PERDES',0,n)	
		If GDFieldGet('DWA_PONPER',n) == "1" //-- Ponto percentual
			GDFieldPut('DWA_PERAJU',0,n)	
		Else		
			GDFieldPut('DWA_PERAJU',100+M->DWA_PERACR,n)	
		EndIf		
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf

ElseIf cCampo == 'M->DWA_PERAJU'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf

	If lRet
		//-- zera o valor do desconto quando negativo.
		If (100-M->DWA_PERAJU) < 0
			GDFieldPut('DWA_PERDES',0,n)
			GDFieldPut('DWA_PERACR',M->DWA_PERAJU-100,n)
		Else
			If ( lRet := TMSAW10Des(GDFieldGet("DWA_CODPAS",n),100-M->DWA_PERAJU,,,,.T.,,,aClone(aEstados)))
				GDFieldPut('DWA_PERACR',0,n)
				GDFieldPut('DWA_PERDES',100-M->DWA_PERAJU,n)	
			EndIf
		EndIf
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf

ElseIf cCampo == 'M->DWA_PERMDE'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		//-- nao permite informar desconto maior que 100%
		If M->DWA_PERMDE > 100
			lRet := .F.
		Else
			If ( lRet := TMSAW10Des(GDFieldGet("DWA_CODPAS",n),M->DWA_PERMDE,,,,.T.,,,aClone(aEstados)))						
				GDFieldPut('DWA_PERMAC',0,n)
				GDFieldPut('DWA_PERMAJ',100-M->DWA_PERMDE,n)	
				//-- Atualiza DWI
				lGrvDWI := .T.
			EndIf
		EndIf
	EndIf

ElseIf cCampo == 'M->DWA_PERMAC'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		GDFieldPut('DWA_PERMDE',0,n)	
		GDFieldPut('DWA_PERMAJ',100+M->DWA_PERMAC,n)	
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf

ElseIf cCampo == 'M->DWA_PERMAJ'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf

	If lRet
		//-- zera o valor do desconto quando negativo.
		If (100-M->DWA_PERMAJ) < 0
			GDFieldPut('DWA_PERMDE',0,n)
			GDFieldPut('DWA_PERMAC',M->DWA_PERMAJ-100,n)
		Else
			If ( lRet := TMSAW10Des(GDFieldGet("DWA_CODPAS",n),100-M->DWA_PERMAJ,,,,.T.,,,aClone(aEstados)))
				GDFieldPut('DWA_PERMAC',0,n)
				GDFieldPut('DWA_PERMDE',100-M->DWA_PERMAJ,n)	
			EndIf
		EndIf
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf

ElseIf cCampo == 'M->DWD_CODREG'
	If M->DW7_TIPFRE == StrZero(1,Len(DW5->DW5_TIPFRE)) //-- CIF
		cEst := Posicione("DUY",1,xFilial("DUY")+M->DWD_CODREG,"DUY_EST")
		If Ascan( aEstados, { |x| x[1] .And. x[2] == cEst } ) == 0
			Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
			lRet := .F.
		EndIf
		If lRet
			lRet := TMSW10Ori(M->DWD_CODREG)
		EndIf
	Else
		If Empty(TMSW10Reg(M->DWD_CODREG))
			Help("",1,"TMSAW1041",,STR0094 + Chr(13) + STR0095,1) //"Está região não está configurada para "###"filial origem ou o estado origem não foi selecionado."
			lRet := .F.
		EndIf
	EndIf

ElseIf cCampo == 'M->DWD_PERDES'
	//-- nao permite informar desconto maior que 100%
	If M->DWD_PERDES > 100
		lRet := .F.
	ElseIf !VldValFx(cCodPas)
	   lRet := .F.
	Else
		If ( lRet := TMSAW10Des(cCodPas,M->DWD_PERDES,GDFieldGet("DWD_CODREG",n),,,.T.))
			If GDFieldGet('DWD_PONPER') == "1" //-- Ponto percentual
				GDFieldPut('DWD_PERAJU',0,n)	
			Else				
				GDFieldPut('DWD_PERAJU',100-M->DWD_PERDES,n)	
			EndIf
			GDFieldPut('DWD_PERACR',0,n)
		EndIf
	EndIf
	
	If M->DWD_PERDES > 0 
		GdFieldPut('DWD_VALAJU',0,n) //Zera o valor caso o percentual tenha sido digitado
	EndIf

ElseIf cCampo == 'M->DWD_PERACR'
	GDFieldPut('DWD_PERDES',0,n)
	If GDFieldGet('DWD_PONPER') == "1" //-- Ponto percentual
		GDFieldPut('DWD_PERAJU',0,n)	
	Else		
		GDFieldPut('DWD_PERAJU',100+M->DWD_PERACR,n)
	EndIf
	
	If !lReajuste .And. !VldValFx(cCodPas) 
	   lRet := .F.
   Else
		If M->DWD_PERACR > 0 .And. !lReajuste
			GdFieldPut('DWD_VALAJU',0,n) //Zera o valor caso o percentual tenha sido digitado
		EndIf
	EndIf
	
ElseIf cCampo == 'M->DWD_PERAJU'
	//-- zera o valor do desconto quando negativo.
	If (100-M->DWD_PERAJU) < 0
		GDFieldPut('DWD_PERDES',0,n)
		GDFieldPut('DWD_PERACR',M->DWD_PERAJU-100,n)
	ElseIf !VldValFx(cCodPas) 
	   lRet := .F.
	Else
		If ( lRet := TMSAW10Des(cCodPas,100-M->DWD_PERAJU,GDFieldGet("DWD_CODREG",n),,,.T.))
			GDFieldPut('DWD_PERACR',0,n)
			GDFieldPut('DWD_PERDES',100-M->DWD_PERAJU,n)	
		EndIf
	EndIf

ElseIf cCampo == 'M->DW7_TIPPRO'
	lReajuste := ( M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) ) //-- Reajuste

ElseIf cCampo == 'M->DW7_CODCLI' .Or. cCampo == 'M->DW7_LOJCLI'
	//Alimenta com a observacao do PE
	If lTMW10Obs .And. !Empty(M->DW7_CODCLI) .And. !Empty(M->DW7_LOJCLI)
		M->DW7_OBS := ExecBlock("TMW10OBS",.F.,.F.,{M->DW7_CODCLI,M->DW7_LOJCLI})
		cTextoObs  := M->DW7_OBS
	EndIf        	
	If !Empty(M->DW7_CODCLI) .And. !Empty(M->DW7_LOJCLI)
		M->DW7_CODVEN := Posicione("SA1",1,xFilial("SA1")+M->DW7_CODCLI+M->DW7_LOJCLI,"A1_VEND")
		M->DW7_NOMVEN := Posicione("SA3",1,xFilial("SA3")+M->DW7_CODVEN,"A3_NOME")
	EndIf		
ElseIf cCampo == 'M->DWD_VALAJU'

	If !VldValFx(cCodPas)
	   lRet := .F.
   Else
		//--Zera os percentuais caso o valor seja digitado
		//--Alimenta o percentual pois ainda nao foi calculado o valor
		If M->DWD_VALAJU > 0
			GdFieldPut('DWD_PERDES',0,n)
			GdFieldPut('DWD_PERACR',0,n)
			If GDFieldGet('DWD_PONPER') == "1" //-- Ponto percentual
				GDFieldPut('DWD_PERAJU',0,n)	
			Else				
				GdFieldPut('DWD_PERAJU',100,n)
			EndIf
		EndIf
	EndIf
ElseIf cCampo == 'M->DWD_PERMDE'
	//-- nao permite informar desconto maior que 100%
	If M->DWD_PERMDE > 100
		lRet := .F.
	ElseIf !VldValFx(cCodPas)
	   lRet := .F.
	Else
		If ( lRet := TMSAW10Des(cCodPas,M->DWD_PERMDE,GDFieldGet("DWD_CODREG",n),,,.T.))
			GDFieldPut('DWD_PERMAJ',0,n)	
			GDFieldPut('DWD_PERMAJ',100-M->DWD_PERMDE,n)	
			GDFieldPut('DWD_PERMAC',0,n)
		EndIf
	EndIf
	
	If M->DWD_PERMDE > 0 .And. !lReajuste
		GdFieldPut('DWD_VALAJU',0,n) //Zera o valor caso o percentual tenha sido digitado
	EndIf

ElseIf cCampo == 'M->DWD_PERMAC'
	GDFieldPut('DWD_PERMDE',0,n)
	GDFieldPut('DWD_PERMAJ',100+M->DWD_PERMAC,n)
	
ElseIf cCampo == 'M->DWD_PERMAJ'
	//-- zera o valor do desconto quando negativo.
	If (100-M->DWD_PERMAJ) < 0
		GDFieldPut('DWD_PERMDE',0,n)
		GDFieldPut('DWD_PERMAC',M->DWD_PERMAJ-100,n)
	ElseIf !VldValFx(cCodPas) 
	   lRet := .F.
	Else
		If ( lRet := TMSAW10Des(cCodPas,100-M->DWD_PERMAJ,GDFieldGet("DWD_CODREG",n),,,.T.))
			GDFieldPut('DWD_PERMAC',0,n)
			GDFieldPut('DWD_PERMDE',100-M->DWD_PERMAJ,n)	
		EndIf
	EndIf

ElseIf 'M->DWA_' $ cCampo
	//-- Atualiza DWI
	lGrvDWI := .T.	
	
ElseIf cCampo == 'M->DWB_PERDES'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		//-- nao permite informar desconto maior que 100%
		If M->DWB_PERDES > 100
			lRet := .F.
		Else
			If ( lRet := TMSAW10Des(cCodPas,M->DWB_PERDES,,,,.T.,,@GDFieldGet("DWB_ITEM",n),aClone(aEstados)))						
				GDFieldPut('DWB_PERACR',0,n)
				If GDFieldGet('DWB_PONPER',n) == "1" //-- Ponto percentual
					GDFieldPut('DWB_PERAJU',0,n)	
				Else				
					GDFieldPut('DWB_PERAJU',100-M->DWB_PERDES,n)	
				EndIf				
				//-- Atualiza DWI
				lGrvDWI := .T.
			EndIf
		EndIf
	EndIf

	If M->DWB_PERDES > 0
		GdFieldPut('DWB_VALAJU',0,n) //Zera o valor caso o percentual tenha sido digitado
	EndIf

ElseIf cCampo == 'M->DWB_PERACR'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		GDFieldPut('DWB_PERDES',0,n)	
		If GDFieldGet('DWB_PONPER',n) == "1" //-- Ponto percentual
			GDFieldPut('DWB_PERAJU',0,n)	
		Else		
			GDFieldPut('DWB_PERAJU',100+M->DWB_PERACR,n)	
		EndIf		
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf

	If M->DWB_PERACR > 0
		GdFieldPut('DWB_VALAJU',0,n) //Zera o valor caso o percentual tenha sido digitado
	EndIf

ElseIf cCampo == 'M->DWB_PERAJU'
	If Len( aEstados ) == 0
		Help("",1,"TMSAW1010",,STR0093,1) //"Estado da regiao nao foi selecionado para o componente."
		lRet := .F.
	EndIf
   
	If lRet
		//-- zera o valor do desconto quando negativo.
		If (100-M->DWB_PERAJU) < 0
			GDFieldPut('DWB_PERDES',0,n)
			GDFieldPut('DWB_PERACR',M->DWB_PERAJU-100,n)
		Else
			If ( lRet := TMSAW10Des(cCodPas,100-M->DWB_PERAJU,,,,.T.,,,aClone(aEstados)))
				GDFieldPut('DWB_PERACR',0,n)
				GDFieldPut('DWB_PERDES',100-M->DWB_PERAJU,n)	
			EndIf
		EndIf
		//-- Atualiza DWI
		lGrvDWI := .T.
	EndIf
	
ElseIf cCampo == 'M->DWB_VALAJU'

	//--Zera os percentuais caso o valor seja digitado
	//--Alimenta o percentual pois ainda nao foi calculado o valor
	If M->DWB_VALAJU > 0
		GdFieldPut('DWB_PERDES',0,n)
		GdFieldPut('DWB_PERACR',0,n)
		If GDFieldGet('DWB_PONPER') == "1" //-- Ponto percentual
			GDFieldPut('DWB_PERAJU',0,n)	
		Else				
			GdFieldPut('DWB_PERAJU',100,n)
		EndIf
	EndIf

ElseIf cCampo == 'M->DWI_CDRORI'
	lRet := ExistCpo('DUY',M->DWI_CDRORI,1)
	If lRet .And. !Empty(M->DWI_CDRDES)
		lRet := ExistChav('DWI',M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC,1)
		If lRet .And. DW7->DW7_TIPTRA == '4' //-- Rodoviario Internacional
			aTrTime := TmsTmpEntr(DW7->DW7_TIPTRA, M->DWI_CDRORI, M->DWI_CDRDES, Iif(!Empty(DW7->DW7_CODCLI),DW7->DW7_CODCLI,''), Iif(!Empty(DW7->DW7_LOJCLI),DW7->DW7_LOJCLI,''))
			If Len(aTrTime) > 0
				M->DWI_TRTIME := Int(Val(aTrTime[2])/24)
			EndIf				
		EndIf				
	EndIf		
	If lRet		
		M->DWI_REGORI := Posicione('DUY',1,xFilial('DUY')+M->DWI_CDRORI,'DUY_DESCRI')    
		M->DWI_ESTORI := Posicione('DUY',1,xFilial('DUY')+M->DWI_CDRORI,'DUY_EST')  
	EndIf		
	
ElseIf cCampo == 'M->DWI_CDRDES'
	lRet := ExistCpo('DUY',M->DWI_CDRDES,1)
	If lRet .And. !Empty(M->DWI_CDRORI)
		lRet := ExistChav('DWI',M->DWI_FILORI+M->DWI_NUMPRO+M->DWI_CDRORI+M->DWI_CDRDES+M->DWI_CODPRO+M->DWI_SERVIC,1)
		If lRet .And. DW7->DW7_TIPTRA == '4' //-- Rodoviario Internacional
			aTrTime := TmsTmpEntr(DW7->DW7_TIPTRA, M->DWI_CDRORI, M->DWI_CDRDES, Iif(!Empty(DW7->DW7_CODCLI),DW7->DW7_CODCLI,''), Iif(!Empty(DW7->DW7_LOJCLI),DW7->DW7_LOJCLI,''))
			If Len(aTrTime) > 0
				M->DWI_TRTIME := Int(Val(aTrTime[2])/24)
			EndIf				
		EndIf			
	EndIf
	If lRet
		M->DWI_REGDES := Posicione('DUY',1,xFilial('DUY')+M->DWI_CDRDES,'DUY_DESCRI')     
		M->DWI_ESTDES := Posicione('DUY',1,xFilial('DUY')+M->DWI_CDRDES,'DUY_EST')                                                                     
	EndIf		
	
ElseIf cCampo == 'M->DW9_TPCONT'
	If M->DW9_TPCONT == "1" //-- Tempo Vitalicio
		M->DW9_FIMVIG := Ctod('')
	EndIf
	
ElseIf cCampo == 'M->DWI_METRO3'
	M->DWI_PESOM3 := (M->DWI_METRO3 * DW7->DW7_FATCUB)

ElseIf cCampo == 'M->DW7_CODCON'
	lRet := ExistCpo('SU5',M->DW7_CODCON,1)
	If lRet 
		M->DW7_NOMCON := Posicione('SU5',1,xFilial('SU5')+M->DW7_CODCON,'U5_CONTAT')
	EndIf
	
ElseIf cCampo == 'M->DW7_NOMCON'
	If M->DW7_NOMCON != Posicione('SU5',1,xFilial('SU5')+M->DW7_CODCON,'U5_CONTAT')
		M->DW7_CODCON := CriaVar('DW7_CODCON',.F.)
	EndIf

ElseIf cCampo == 'M->DW7_CNEGCT'

	If !Vazio()
		//-- Valida o codigo do servico digitado.
		DDB->( DbSetOrder( 1 ) )
		If DDB->( ! MsSeek( xFilial('DDB') + M->DW7_CNEGCT, .F. ) )
			Help(' ', 1, 'TMSAW1048')   //-- Código de negociação não localizado.
			lRet := .F.
		EndIf
	EndIf
	//-- Atualiza a politica comercial.
	If lRet
		aPolCom := TMSAW10PC(M->DW7_TIPFRE,M->DW7_SERVIC,M->DW7_CNEGCT)
		//-- Atualiza DWJ
		lGrvDWJ:= .T.			
	EndIf   
			
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10LOk³ Autor ³ Eduardo de Souza      ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da Linha GetDados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10LOk(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Indica a origem da chamada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10LOk(nOpcao)

Local lRet        := .F.
Local nCnt        := 0
Local nPosVlFx    := 0
Local nPosItem    := 0
Local nPosVlMin   := 0
Local	nPosFx      := 0
Local	nMinRange   := 0
Local nMaxRange   := 0
Local	nCont       := 0

If ( lRet := MaCheckCols(aHeader,aCols,n) )
	
	If nOpcao == 2 //-- 'Fx.Peso diferenciada'
		If !GDDeleted(n)
			nPosVlFx   := GDFieldPos("DWB_VALATE")
			nPosItem   := GDFieldPos("DWB_ITEM")
			nPosVlMin  := GDFieldPos("DWB_VALMIN")
			For nCnt := 1 To Len(aCols)
				If !GDDeleted(nCnt) 
					If aCols[nCnt,nPosVlMin] > aCols[nCnt,nPosVlFx]
						Help("",1,"TMSAW1002",,STR0098+RetTitle("DWB_VALMIN")+STR0096+StrZero(nCnt,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
						lRet := .F.
						Exit
					EndIf						
					If nCnt < n
						If aCols[n,nPosVlFx] <= aCols[nCnt,nPosVlFx]
							Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALATE"))+STR0096+StrZero(nCnt,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
							lRet := .F.
							Exit
						ElseIf !Empty(aCols[n,nPosVlMin]) .And. aCols[n,nPosVlMin] <= aCols[nCnt,nPosVlMin]
							Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALMIN"))+STR0096+StrZero(nCnt,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
							lRet := .F.
							Exit
						EndIf 
					ElseIf nCnt > n
						If aCols[n,nPosVlFx] >= aCols[nCnt,nPosVlFx]
							Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALATE"))+STR0096+StrZero(nCnt,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
							lRet := .F.
							Exit
						ElseIf !Empty(aCols[n,nPosVlMin]) .And. aCols[n,nPosVlMin] >= aCols[nCnt,nPosVlMin]
							Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALMIN"))+STR0096+StrZero(nCnt,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
							lRet := .F.
							Exit
						EndIf	
					EndIf
				EndIf
			Next nCnt
			//-- Valida a Digitacao das faixas diferenciada dentro da tabela 
			If lRet
				nPosFx:= Ascan(aColsFx,{|x| x[nPosVlFx] >= aCols[n,nPosVlFx] }) //-- Localiza a Faixa
				If nPosFx > 0
					//--Prepara o Minimo e Maximo da Faixa 
					If nPosFx == 1
						nMinRange:= 1
						nMaxRange:= aColsFx[nPosFx,nPosVlFx]
					Else
						nMinRange:= aColsFx[(nPosFx-1),nPosVlFx]+1
						nMaxRange:= aColsFx[nPosFx,nPosVlFx]
					EndIf					
					nCont := 0
					For nCnt := 1 To Len(aCols)
						If (((aCols[nCnt,nPosVlFx] >= nMinRange ) .And. (aCols[nCnt,nPosVlFx] <= nMaxRange)) .And. !GDDeleted(nCnt))
							nCont++
						EndIf
					Next
					If nCont > 1
						Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALATE"))+STR0096+StrZero(n,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
						lRet := .F.
					EndIf
				Else
					Help("",1,"TMSAW1002",,STR0098+AllTrim(RetTitle("DWB_VALATE"))+STR0096+StrZero(n,2)+STR0097,1) //"Campo "###" do item "###" inválido ou já existente"
					lRet := .F.	
				EndIf
			EndIf
		EndIf
		
	ElseIf nOpcao == 3 //-- Desconto por regiao
		lRet := GDDeleted(n) .Or. GDCheckKey( {'DWD_CODREG'}, 4 )
	ElseIf nOpcao == 1 //--aCols do folder 'Ajuste'
		DT3->(DbSetOrder(1))
		//--Componentes baseado em Peso e obrigatorio preencher o campo Calc.do Peso
		If DT3->(MsSeek(xFilial("DT3")+GDFieldGet('DWA_CODPAS',n)))
			If DT3->DT3_TIPFAI == StrZero(1,Len(DT3->DT3_TIPFAI)) .And. GDFieldGet('DWA_CALPES',n) == StrZero(0,Len(GDFieldGet('DWA_CALPES',n)))
				Help("",1,"TMSAW1043",,AllTrim(GDFieldGet('DWA_DESCRI',n)),3,1)
				lRet := .F.
			EndIf
		EndIf	
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Est³ Autor ³ Eduardo de Souza      ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Selecao dos Estados                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Est()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10Est(nOpcx,lMostra)

Local cTitCdrOri := RetTitle('DT0_CDRORI')
Local cTitRegOri := RetTitle('DT0_REGORI')
Local cTitCdrDes := RetTitle('DT0_CDRDES')
Local cTitRegDes := RetTitle('DT0_REGDES')

Local oDlgEsp
Local oLbx
Local oTransp
Local oTodos
Local oPraca
Local oRegOri
Local oRegDes
Local oFilExp 
Local lFilExp     := .F.
Local cLbx        := ''
Local cQuery      := ''
Local cAliasQry   := ''
Local nOpcA       := 0
Local oNoMarked   := LoadBitmap( GetResources(),'LBNO' )
Local oMarked	   := LoadBitmap( GetResources(),'LBOK' )
Local aOldEst     := aClone(aEstados)
Local aArea       := GetArea()
Local lTranspOld  := lTransp
Local lTodosOld   := lTodos
Local cCdrOriOld  := cCdrOri
Local cRegOriOld  := cRegOri
Local cCdrDesOld  := cCdrDes
Local cRegDesOld  := cRegDes
Local lPracaOld   := lPraca
Local lCapIntOld  := lCapInt
Local lCapIntPOld := lCapIntP
Local lFOB        := M->DW7_TIPFRE == StrZero(2,Len(DW5->DW5_TIPFRE)) //-- FOB
Local cHead1      := ''
Local cHead2      := ''
Local lMarca      := .F.
Local cMV_FilExp  := SuperGetMv("MV_TMSFEXP",.F.,"")
Local oCombOrd    
Local cCombOrd    := ''
Local aCombOrd    := {}
Local nOldOrdU    := 1
Local lProDig     := Type('M->DW7_PRODIG') != 'U'
Local aSX512      := {}
Local nX          := 1

Default lMostra   := .T.

If lMostra .And. lProDig .And. M->DW7_PRODIG == "1" //-- Sim
	MsgAlert(STR0129) //"Funcionalidade não utilizada em propostas digitadas"
	Return .F.
ElseIf Empty(M->DW7_TIPFRE)
	Help("",1,"TMSAW1011",,STR0099,1) //"O Tipo do frete nao encontrado."
	Return .F.
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

//-- Zera o array de estados quando o tipo de frete da negociacao for diferente.
If cTipFre <> M->DW7_TIPFRE
	aDesEst  := {}
	aEstados := {}
	lTransp  := .F.
	lTodos   := .F.
	cCdrOri  := CriaVar("DUY_GRPVEN")
	cCdrDEs  := CriaVar("DUY_GRPVEN")
	cRegOri  := ''
	cRegDes  := ''
	lPraca   := .F.
	lCapInt  := .F.
	lCapIntP := .F.
EndIf

If Empty(aEstados)
	If lFOB
		aEstados := aClone(TMSAW10Fil())
	Else
		aSX512 	 := FwGetSX5("12",)
		For nX := 1 to 28
			lMarca := .F.
			If AllTrim(aSX512[nX,3]) $ cEstDW7
				lMarca := .T.
			EndIf
			aAdd(aEstados, { lMarca, AllTrim(aSX512[nX,3]),aSX512[nX,4] } )
		Next nX	
	EndIf
	cTipFre  := M->DW7_TIPFRE
Else
	Asort(aEstados,,,{ | x, y 	| x[2] < y[2] })
EndIf

//-- Restaura Area
RestArea( aArea )

If lMostra
	DEFINE MSDIALOG oDlgEsp TITLE STR0062 FROM 00,00 TO 350,600 PIXEL //"Estados"
	
	If lFOB
		lPraca := .T.
		cHead1 := AllTrim(Posicione('SX3', 2, 'DUY_FILIAL', 'X3Titulo()')) //"Filial"
		cHead2 := AllTrim(Posicione('SX3', 2, 'DUY_DESCRI', 'X3Titulo()')) //"Descricao"
		//-- Regiao Destino
		@ 041,010 SAY cTitCdrDes SIZE 35,9 OF oDlgEsp PIXEL // 'Reg.Destino'
		@ 040,050 MsGet oCdrDes VAR cCdrDes VALID ( Vazio(cCdrDes) .Or. TMSW10Ori(cCdrDes,M->DW7_TIPFRE) ) .And. ;
			TMSAW10Reg(cCdrDes,@cRegDes,@oRegDes) ;
			PICTURE "@!" F3 "DUY" SIZE 30,9 OF oDlgEsp PIXEL
		oCdrDes:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
		
		@ 052,010 SAY cTitRegDes SIZE 35,9 OF oDlgEsp PIXEL // 'Reg.Destino'
		@ 053,050 MsGet oRegDes VAR cRegDes WHEN .F. PICTURE "@!" SIZE 100,9 OF oDlgEsp PIXEL
	
		//-- 'Filiais de Origens'
		@ 040,175 TO 068,295 LABEL STR0063 OF oDlgEsp PIXEL //"Filiais de Origens"
		If !Empty(cMv_FilExp)
			@ 047,180 CHECKBOX oFilExp VAR lFilExp PROMPT STR0064 SIZE 060,9 ; //"Filiais Expedidoras"
				ON CLICK( TMSAW10FExp(@oFilExp,lFilExp), oLbx:Refresh() , If(lTodos,(lTodos:=.F.,oTodos:Refresh()),) ) ;
				OF oDlgEsp PIXEL
			oFilExp:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
		EndIf

		//-- 'Marca Todos'
		@ 057,180 CHECKBOX oTodos VAR lTodos PROMPT OemToAnsi(STR0020) SIZE 050,9 ;
			ON CLICK( aEval( aEstados, { |Marca| Marca[1] := lTodos } ), oLbx:Refresh(),;
			If(lFilExp,(lFilExp:=.F.,oFilExp:Refresh()),) ) OF oDlgEsp PIXEL
			oTodos:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
		
		aCombOrd:= {cHead2,cHead1}
		@ 044,245 SAY "Ordem" OF oDlgEsp PIXEL 
		@ 051,240 COMBOBOX oCombOrd VAR cCombOrd ITEMS aCombOrd SIZE 50,50 OF oDlgEsp PIXEL ;
			  ON CHANGE Iif( nOldOrdU <> oCombOrd:nAt,;
			  				(nOldOrdU := oCombOrd:nAt,;
							Iif( oCombOrd:nAt == 1,	Asort(aEstados,,,{ | x, y 	| x[3] < y[3] }) ,;
								                     Asort(aEstados,,,{ | x, y 	| x[2] < y[2] })) ,;
						   oLbx:UpsTable(),oLbx:Refresh() ) ,"") 			                   
		Asort(aEstados,,,{ | x, y 	| x[3] < y[3] })						   			
	Else
		If !lPraca .And. !lCapInt
			lCapIntP := .T.
		EndIf
		cHead1 := 'UF'
		cHead2 := 'Descricao'
		//-- Regiao Origem
		@ 041,010 SAY cTitCdrOri SIZE 30,9 OF oDlgEsp PIXEL // 'Reg.Origem'
		@ 040,050 MsGet oCdrOri VAR cCdrOri VALID ( Vazio(cCdrOri) .Or. TMSW10Ori(cCdrOri,M->DW7_TIPFRE) ) .And. ;
			TMSAW10Reg(cCdrOri,@cRegOri,@oRegOri) ;
			PICTURE "@!" F3 "DUY" SIZE 30,9 OF oDlgEsp PIXEL			
		oCdrOri:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
		
		@ 052,010 SAY cTitRegOri SIZE 30,9 OF oDlgEsp PIXEL // 'Reg.Origem'
		@ 053,050 MsGet oRegOri VAR cRegOri WHEN .F. PICTURE "@!" SIZE 100,9 OF oDlgEsp PIXEL
	
		//-- 'Estados de Destino'
		@ 040,175 TO 068,295 LABEL STR0065 OF oDlgEsp PIXEL //"Estados de Destino"
		@ 047,180 CHECKBOX oTransp VAR lTransp PROMPT STR0066 SIZE 110,9 ; //"Estados atendidos pela transportadora"
			ON CLICK( TMSAW10ETrp(@oTransp,lTransp), oLbx:Refresh() , If(lTodos,(lTodos:=.F.,oTodos:Refresh()),) ) ;
			OF oDlgEsp PIXEL
		oTransp:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
		
		//-- 'Marca Todos'
		@ 057,180 CHECKBOX oTodos VAR lTodos PROMPT OemToAnsi(STR0020) SIZE 050,9 ;
			ON CLICK( aEval( aEstados, { |Marca| Marca[1] := lTodos } ), oLbx:Refresh(), ;
			If(lTransp,(lTransp:=.F.,oTransp:Refresh()),) ) OF oDlgEsp PIXEL
		oTodos:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
	EndIf

	@ 070, 000 LISTBOX oLbx VAR cLbx ;
		FIELDS HEADER ' ' ,;
				cHead1 ,;
				cHead2 ;
		SIZE	300,089 ;
		OF oDlgEsp ;
		ON DBLCLICK If(nOpcx==3.Or.nOpcx==4,aEstados[oLbx:nAT,1] := !aEstados[oLbx:nAT,1],.F.) PIXEL
	
	oLbx:SetArray( aEstados )
	oLbx:bLine	:= { || { Iif(aEstados[ oLbx:nAT, 1 ] , oMarked, oNoMarked ), aEstados[ oLbx:nAT, 2 ], aEstados[ oLbx:nAT, 3 ]}}
	
	//-- 'Praca a Praca'
	@ 162,010 CHECKBOX oPraca VAR lPraca PROMPT OemToAnsi(STR0024) SIZE 60,9 ;
		ON CLICK( lCapIntP := .F., oCapIntP:Refresh(), lCapInt := .F., oCapInt:Refresh() ) ;
		OF oDlgEsp PIXEL
		oPraca:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
	
	//-- 'Capital / Interior Padrão'
	@ 162,115 CHECKBOX oCapIntP VAR lCapIntP PROMPT OemToAnsi(STR0025) SIZE 85,9 ;
		ON CLICK( lPraca := .F., oPraca:Refresh(), lCapInt := .F., oCapInt:Refresh() ) ;
		WHEN !lFOB OF oDlgEsp PIXEL
		oCapIntP:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
	
	//-- 'Só Capital / Interior'
	@ 162,220 CHECKBOX oCapInt VAR lCapInt PROMPT OemToAnsi(STR0026) SIZE 85,9 ;
		ON CLICK( lPraca := .F., oPraca:Refresh(), lCapIntP := .F., oCapIntP:Refresh() ) ;
		WHEN !lFOB OF oDlgEsp PIXEL
		oCapInt:lReadOnly := !(nOpcx==3.Or.nOpcx==4)
	
	ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{|| nOpcA :=TMSAW10Con(nOpcx) , oDlgEsp:End()},{||oDlgEsp:End()}) CENTERED
	
	If nOpcA == 1
		If nOpcx <> 3
			lGrvDWI := .T.
			lStatus := .T.
		Endif		
		lGrvEst := .T.
		aDesEst := {}
	Else
		aEstados := aClone(aOldEst)
		lTransp  := lTranspOld
		lTodos   := lTodosOld
		cCdrOri  := cCdrOriOld
		cRegOri  := cRegOriOld
		cCdrDes  := cCdrDesOld
		cRegDes  := cRegDesOld
		lPraca   := lPracaOld
		lCapInt  := lCapIntOld
		lCapIntP := lCapIntPOld
	EndIf
EndIf

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return aEstados

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Reg³ Autor ³ Eduardo de Souza      ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Regiao                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Reg()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Cod.Regiao Origem                                  ³±±
±±³          ³ ExpC2 - Regiao Origem                                      ³±±
±±³          ³ ExpO1 - Objeto Regiao Origem                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Reg(cCodReg,cRegiao,oRegiao)

cRegiao:= Posicione("DUY",1,xFilial("DUY")+cCodReg,"DUY_DESCRI")
If oRegiao <> NIL
	oRegiao:Refresh()
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10ETrp³ Autor ³ Eduardo de Souza     ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza estados atendidos pela transportadora             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10ETrp()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10ETrp(oTransp,lTransp)

Local cAliasQry  := ''
Local cQuery     := ''
Local nCnt       := 0
Local nPos       := 0
Local aArea      := GetArea()
Local cMV_EstTrp := SuperGetMv("MV_TMSETRP",.F.,"")
Local cEstTrp    := ''

If Empty(aEstTrp)
	cAliasQry := GetNextAlias()
	cQuery := " SELECT DUY_EST "
	cQuery += "  FROM " + RetSqlName("DUY")
	cQuery += "  WHERE DUY_FILIAL = '" + xFilial("DUY") + "' "
	If !Empty(cMV_EstTrp)
		aEstTrp := StrTokArr(cMv_EstTrp, ",") //-- Transforma o conteudo do parametro em Array
		For nCnt := 1 To Len(aEstTrp)
			If !Empty(aEstTrp[nCnt])
				cEstTrp += Iif(!Empty(cEstTrp), ", ", "")
    			cEstTrp += "'" + aEstTrp[nCnt] + "'"
    		Endif
		next
		cQuery += Iif(!Empty(cEstTrp), "    AND DUY_GRPVEN IN (" + cEstTrp + ") ", "")
	EndIf
	cQuery += "    AND DUY_CATGRP = '" + StrZero(1,Len(DUY->DUY_CATGRP)) + "' " //-- Estado
	cQuery += "    AND DUY_EST <> ' ' "
	cQuery += "    AND D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY DUY_EST "
	cQuery += " ORDER BY DUY_EST "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While (cAliasQry)->(!Eof())	
		aAdd(aEstTrp, (cAliasQry)->DUY_EST )
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
EndIf
//-- Marca somente os estados atendidos pela transportadora.
aEval( aEstados, { |Marca| Marca[1] := .F. } )

If lTransp
	For nCnt := 1 To Len(aEstTrp)
		If ( nPos := Ascan( aEstados, { |x| x[2] == aEstTrp[nCnt] } ) ) > 0
			aEstados[nPos,1] := .T.
		EndIf
	Next nCnt
EndIf

oTransp:Refresh()

//-- Restaura Area
RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsAW10Fx ³ Autor ³ Eduardo de Souza     ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 'Fx.Peso diferenciada'                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10Fx(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Fx(nOpcx,lMostra)

Local oDlg
Local oGetD2
Local aNoFields  := {}
Local aYesFields := {}
Local aSize      := {}
Local aObjects   := {}
Local aInfo      := {}
Local aPosObj    := {}
Local nOpca      := 0
Local lAchou     := .F.
Local nPos       := 0
Local nPos1      := 0  
Local aButtons	  := {}
Local nA			  := n
Local lProDig    := Type('M->DW7_PRODIG') != 'U'
                                      
Default lMostra  := .T.

Private cCodPas  := GDFieldGet("DWA_CODPAS",n)
Private cPonper  := GDFieldGet("DWA_PONPER",n)
Private aColsFx  := {}

If lMostra .And. lProDig .And. M->DW7_PRODIG == "1" //-- Sim
	MsgAlert(STR0129) //"Funcionalidade não utilizada em propostas digitadas"
	Return .F.
ElseIf Empty(cCodPas)
	Help("",1,"TMSAW1003",,STR0100,1) //"Componente nao informado !!!"
	Return .F.
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

//-- Salva Area
SaveInter()

aCols   := {}
aHeader := {}

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj  := MsObjSize( aInfo, aObjects ,.T.)

//-- Carrega aCols / aHeader
If ( nPos := Ascan( aValFx, { |x| x[1] == cCodPas } ) ) == 0
	TMSFillGetDados(nOpcx, "DWB", 1, xFilial("DWB") + M->DW7_FILORI + M->DW7_NUMPRO + cCodPas, Iif(nOpcx <> 3,{ || DWB->DWB_FILIAL + DWB->DWB_FILORI + DWB->DWB_NUMPRO + DWB->DWB_CODPAS }, {|| ''}), { || .T. }, aNoFields, aYesFields)
Else
	aCols   := aClone(aValFx[nPos,2])
	aHeader := aClone(aValFx[nPos,3])
	lAchou  := .T.
	aEval( aCols, { |Marca| Marca[Len(aHeader)+1] := .F. } )
EndIf

//-- Atualiza o nome do campo 'Valor Faixa' com o tipo da faixa do componente.
DT3->(DbSetOrder(1))
If ( nPos1 := Ascan( aHeader, { |x| x[2] == "DWB_VALATE" } ) ) > 0
	If DT3->(MsSeek(xFilial("DT3")+cCodPas))
		aHeader[nPos1,1] := RetTitle("DWB_VALATE") + " ( " + TMSValField('DT3->DT3_TIPFAI',.F.) + " ) "
	EndIf
EndIf	
If ( nPos1 := Ascan( aHeader, { |x| x[2] == "DWB_VALMIN" } ) ) > 0
	If DT3->(MsSeek(xFilial("DT3")+cCodPas))
		aHeader[nPos1,1] := RetTitle("DWB_VALMIN") + " ( " + TMSValField('DT3->DT3_TIPFAI',.F.) + " ) "
	EndIf
EndIf

//-- Alimenta o primeiro item
If Empty(GDFieldGet("DWB_ITEM",1))
	aCols[1,GDFieldPos("DWB_ITEM")]  := StrZero(1,Len(DWB->DWB_ITEM))	
	aCols[1,GDFieldPos("DWB_PONPER")]:= cPonper                      
EndIf                                                              


If lMostra

	DEFINE MSDIALOG oDlg TITLE STR0016+"/"+STR0081 + " - " + Posicione("DT3",1,xFilial("DT3")+cCodPas,"DT3_DESCRI") FROM aSize[7],00 TO aSize[6]/2,aSize[5]/2 PIXEL //-- 'Fx.Peso diferenciada' //"Desconto "
//	oGetD2:=MSGetDados():New(aPosObj[1,1]/2+5, aPosObj[1,2]/2, aPosObj[1,3]/2-22, aPosObj[1,4]/2+2, nOpcx, 'TMSAW10LOk(2)','TMSAW10TOk(2)','+DWB_ITEM', Iif(lReajuste,.F.,nOpcx<>2),aAlterGD,,,,,,,)	
	oGetD2:=MSGetDados():New(aPosObj[1,1]/2+20, aPosObj[1,2]/2, aPosObj[1,3]/2-22, aPosObj[1,4]/2+2, nOpcx, 'TMSAW10LOk(2)','TMSAW10TOk(2)','+DWB_ITEM', Iif(lReajuste,.F.,nOpcx<>2),aAlterGD,,,,,,,)	
	If lReajuste 
		oGetD2:oBrowse:bAdd := { || .F. } // Nao Permite a inclusao de Linhas	
	EndIf
	
	//-- Atualiza aCols corrigindo a falha na GetDados
	If(lAchou,aCols := AClone(aValFx[nPos,2]),.T.)

   //-- Chamada para controle de valid na faixa diferenciada
	TmsAW10Fd(nOpcx,oGetD2,.F.) 

	aAdd(aButtons,{ 'BUDGETY'  , {|| TmsAW10Fd(IIf(lReajuste,2,nOpcx),oGetD2,.T.)} , STR0084, STR0085 } )  //"Faixas para Desconto"###"Faixa Desc"
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| If(oGetD2:TudoOk(),(oDlg:End(),nOpca := 1),.F.) },;
																	 {|| oDlg:End() },,aButtons ) CENTERED                                                                                        
Else	
	If lReajuste .And. GDFieldGet("DWB_VALATE",n) <> 0 
		nOpca :=1                                                                                                         	
	Else
		If GDFieldGet("DWB_VALATE",n) <> 0 .AND.(GDFieldGet("DWB_VALAJU",n) <> 0 .OR. GDFieldGet("DWB_PERAJU",n) <> 100) 
			nOpca :=1                                                                                                         
		EndIf
	EndIf
EndIf                                                                                    

If nOpca == 1 .AND. nOpcx <> 2   
	If Len(aValFx) > 0
		lGrvDWI := .T.                 
	EndIf	
	If ( nPos := Ascan( aValFx, { |x| x[1] == cCodPas } ) ) > 0
		aValFx[nPos,2] := aClone(aCols)
	Else
		aAdd( aValFx, { cCodPas, aClone(aCols), aClone(aHeader) } )
	EndIf                
EndIf

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

//-- Restaura Area
RestInter()

If nOpca == 1 .AND. nOpcx <> 2
	//-- Zera valores usados na Faixa Diferenciada
	GdFieldPut('DWA_PERDES',0,nA)
	GdFieldPut('DWA_PERACR',0,nA)
	GdFieldPut('DWA_INTERV',0,nA)
	GdFieldPut('DWA_VALMIN',0,nA)
	If GDFieldGet('DWA_PONPER',nA) == "1" //-- Ponto percentual
		GDFieldPut('DWA_PERAJU',0,nA)
	Else
		GDFieldPut('DWA_PERAJU',100,nA)
	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsAW10Cli³ Autor ³ Eduardo de Souza     ³ Data ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Clientes                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10Cli(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Cli(nOpcx,oEnchDW7)

Local oDlg
Local oEnchSUS
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local nOpca     := 0
Local aSUS      := {}
Local nCnt      := 0
Local bCampo    := { |nCPO| Field( nCPO ) }
Local aAlterSUS := {}
Local cCliGen	 := AllTrim(SuperGetMV('MV_CLIGEN'))
Local cCpoDW8   := ''
Local nI        := 0
Private aTELA[0][0]
Private aGETS[0]

If M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) //-- Reajuste
	Help("",1,"TMSAW1006",,STR0101,1) //"Nao sera permitido o preenchimento do cliente para proposta de reajuste."
	Return .F.
EndIf

//-- Valida se o codigo do cliente esta preenchido na inclusao.
If !Empty(M->DW7_CODCLI) .Or. !Empty(M->DW7_CODCLI)
	Help("",1,"TMSAW1004",,STR0102,1) //"O codigo do cliente esta preenchido."
	Return .F.
EndIf

If !lAchouSUS .And. !( nOpcx == 3 .Or. nOpcx == 4 )
	Help("",1,"TMSAW1013",,STR0103,1) //"Cliente nao encontrado."
	Return .F.
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

//-- armazena as informacoes do cliente, para restaurar no cancelamento.
DbSelectArea("SUS")
For nCnt := 1 To FCount()
	If !( FieldName(nCnt) $ 'US_COD/US_LOJA' )
		Aadd( aAlterSUS, FieldName(nCnt) )
	EndIf
	aADD(aSUS,M->&(Eval(bCampo,nCnt)))
Next nCnt	             

//-- Alimenta o codigo e loja do prospect com o numero + filial origem da proposta.
M->US_COD  := Left(M->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
M->US_LOJA := Left(M->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))

If lSUSComp //Proposta Complementar
	For nCnt := 1 To FCount()
		If !( FieldName(nCnt) $ 'US_COD/US_LOJA' )
			M->&(Eval(bCampo,nCnt)):= aSUSComp[nCnt]
		EndIf
	Next nCnt
	aSUS := Aclone(aSUSComp)
	nOpcx := 2
EndIf           

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj  := MsObjSize( aInfo, aObjects ,.T.)

DEFINE MSDIALOG oDlg TITLE STR0021 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL //-- "Cliente Novo"

oEnchSUS:= MsMGet():New("SUS",SUS->(Recno()),nOpcx,,,,,aPosObj[1],aAlterSUS,3,,,,,,.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela),(oDlg:End(),nOpca := 1),.F.) }, ;
																{|| oDlg:End() } ) CENTERED

If nOpca == 1
	lGrvSUS := .T.
	If Empty(M->DW7_CODCLI) .And. Empty(M->DW7_CODCLI)
		M->DW7_NOMCLI := M->US_NOME
		oEnchDW7:Refresh()
	EndIf
	If !lGrvDW8
		//-- Preenche o perfil do cliente generico na proposta para clientes novos.
		DbSelectArea("DUO")
		DbSetOrder(1)
		If MsSeek(xFilial("DUO")+cCliGen)
			For nI := 1 To FCount()
				cCpoDW8 := "DW8_" + SubStr(FieldName(nI),At("_",FieldName(nI))+1)
				If cCpoDW8 <> "DW8_FILIAL"
					&("M->"+cCpoDW8) := &(DUO->(FieldName(nI)))
				EndIf
			Next nI
		EndIf
	EndIf
Else
	//-- Restaura as informacoes iniciais do cliente
	DbSelectArea("SUS")
	For nCnt := 1 To Len(aSUS)
		M->&(Eval(bCampo,nCnt)):= aSUS[nCnt]
	Next nCnt
EndIf

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Grv³ Autor ³ Eduardo de Souza     ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao da proposta comercial                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10Grv(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Grv(nOpcx)

Local nValMin    := 0
Local nPesMin    := 0
Local cCodPas    := ''
Local nCnt       := 0
Local nCnt1      := 0
Local nCnt2      := 0
Local bCampo     := { |nCPO| Field( nCPO ) }
Local cEstados   := ''
Local cPenden    := ''
Local aAreaDW7   := {}
Local aItContrat := {}
Local nValMinDWF := 0 
Local cCodReg    := ''
Local cCod       := ''
Local cLoja      := ''
Local nLinMemo   := 0
Local cTxtMemo1  := ''
Local cTxtMemo2  := ''
Local lTextoDiff := .F.
Local aColsDWA   := {}
Local nPosPBC    := 0
Local cFilori	  := ""
Local cNumPro	  := ""	
Local cCodCli 	  := ""
Local cLojCli 	  := ""
Local cCodApr    := ""
Local dDatApr    := Ctod(Space(8))
Local cHorApr    := ""   
Local lGrava     := .F.

Default nOpcx := 0

//-- Salva Area
SaveInter()

If lAprova .Or. nOpcx == 3 .Or. nOpcx == 4 // Incluir ou Alterar

	If !lAprova 
	   If nOpcx == 4 // Se for Alteracao Excluir no DWA o Contrato antigo e incluir o novo
			//-- Descontos
			If DW7->DW7_CODNEG <> M->DW7_CODNEG
				DWA->(DbSetOrder(1))
				If DWA->(DBSeek(xFilial("DWA")+M->DW7_FILORI+M->DW7_NUMPRO))
					While DWA->(!Eof()) .And. DWA->DWA_FILIAL + DWA->DWA_FILORI + DWA->DWA_NUMPRO == xFilial("DWA") + M->DW7_FILORI + M->DW7_NUMPRO
						RecLock("DWA",.F.)
						DWA->(DbDelete())
						DWA->(MsUnlock())
						DWA->(DbSkip())
					EndDo
				EndIf	

				//-- Descontos por regiao
				DWD->(DbSetOrder(1))
				If DWD->(MsSeek(xFilial("DWD")+M->DW7_FILORI+M->DW7_NUMPRO))
					While DWD->(!Eof()) .And. DWD->DWD_FILIAL + DWD->DWD_FILORI + DWD->DWD_NUMPRO == xFilial("DWD") + M->DW7_FILORI + M->DW7_NUMPRO
						RecLock("DWD",.F.)
						DWD->(DbDelete())
						DWD->(MsUnlock())
						DWD->(DbSkip())
					EndDo
				EndIf
			
				//-- Valor Faixa
				DWB->(DbSetOrder(1))
				If DWB->(MsSeek(xFilial("DWB")+M->DW7_FILORI+M->DW7_NUMPRO))
					While DWB->(!Eof()) .And. DWB->DWB_FILIAL + DWB->DWB_FILORI + DWB->DWB_NUMPRO == xFilial("DWB") + M->DW7_FILORI + M->DW7_NUMPRO
						RecLock("DWB",.F.)
						DWB->(DbDelete())
						DWB->(MsUnlock())
						DWB->(DbSkip())
					EndDo
				EndIf

				//-- Atualiza DWI
				lGrvDWI:= .T.				
			EndIf
		EndIf	
			
		//-- Verifica se existe proposta comercial para todos os servicos do contrato.
		If M->DW7_TIPPRO == Strzero(2,Len(DW7->DW7_TIPPRO)) //-- Tipo Proposta 1=Normal ### 2=Reajuste
			aAreaDW7 := DW7->(GetArea())
			DW7->(DbSetOrder(3))

			TMSPesqServ('DW7', M->DW7_CODCLI, M->DW7_LOJCLI,,, @aItContrat,;
							.F., M->DW7_TIPFRE,,,, M->DW7_TABFRE, M->DW7_TIPTAB,,,cCdrOri,cCdrDes,,,,,,,,Iif(lTMSItCt,M->DW7_CNEGCT,""))

			For nCnt := 1 To Len(aItContrat)
				If aItContrat[nCnt,3] + Iif(lTMSItCt,aItContrat[nCnt,6],"") <> M->DW7_SERVIC + Iif(lTMSItCt,M->DW7_CNEGCT,"")
					If !DW7->(MsSeek(xFilial("DW7")+M->DW7_CODCLI+M->DW7_LOJCLI+aItContrat[nCnt,3]+StrZero(1,Len(DW7->DW7_STATUS)))) .And. ;
						!DW7->(MsSeek(xFilial("DW7")+M->DW7_CODCLI+M->DW7_LOJCLI+aItContrat[nCnt,3]+StrZero(2,Len(DW7->DW7_STATUS))))
						cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
						If Ascan( aPenden, { |x| x[2] == '01' } ) == 0
							Aadd( aPenden, { OemToAnsi(STR0031), '01' } ) //-- "Servicos do contrato sem proposta."
						EndIf
					EndIf
				EndIf
			Next nCnt
			RestArea( aAreaDW7 )
		EndIf
	
		//-- Verifica condicao de pagamento e se a negociacao depende da complementar.
		DW5->(DbSetOrder(1))
		If DW5->(MsSeek(xFilial("DW5")+M->DW7_CODNEG))
			If M->DW7_COND <> DW5->DW5_COND
				cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
				If Ascan( aPenden, { |x| x[2] == '02' } ) == 0
					Aadd( aPenden, { OemToAnsi(STR0040), '02' } ) //-- "Condicao de pagamento diferente da informada no tipo de negociacao."
				EndIf
			EndIf
			aAreaDW7 := DW7->(GetArea())
			If DW5->DW5_NEGCMP == StrZero(1,Len(DW5->DW5_NEGCMP)) .And. ; //-- Negociacao Complementar
				( Posicione("DW7",4,xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO,"DW7_STATUS") == StrZero(1,Len(DW7->DW7_STATUS)) .Or. ; //-- Pendente
				Empty(DW7->DW7_STATUS) )
				cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
				If Ascan( aPenden, { |x| x[2] == '03' } ) == 0
					Aadd( aPenden, { OemToAnsi(STR0032), '03' } ) //-- "No aguardo da proposta complementar."
				EndIf
			EndIf
			RestArea( aAreaDW7 )
		EndIf
	
		//-- Verifica se o status da proposta sera 'Pendente'.
		DW6->(DbSetOrder(1))
		For nCnt := 1 To Len(aCols)
			//-- Valida valor/peso minimo obrigatorio
			nValMin := GDFieldGet("DWA_VALMIN",nCnt)
			nPesMin := GDFieldGet("DWA_PESMIN",nCnt)
			cCodPas := GDFieldGet("DWA_CODPAS",nCnt)
			If nValMin == 0 .Or. nPesMin == 0
				If DW6->(MsSeek(xFilial("DW6")+M->DW7_CODNEG+cCodPas))
					If nValMin == 0 .And. DW6->DW6_VALMIN == StrZero(1,Len(DW6->DW6_VALMIN)) // -- Valor minimo obrigatorio
						cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
						If Ascan( aPenden, { |x| x[2] == cCodPas+'04' } ) == 0
							Aadd( aPenden, { STR0043 + cCodPas + " - " + OemToAnsi(STR0034), cCodPas+'04' } ) //-- "Divergencia no valor minimo da politica comercial."
						EndIf
	            ElseIf nPesMin == 0 .And. DW6->DW6_PESMIN == StrZero(1,Len(DW6->DW6_PESMIN))// -- Peso minimo obrigatorio
						cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
						If Ascan( aPenden, { |x| x[2] == cCodPas+'05' } ) == 0
							Aadd( aPenden, { STR0043 + cCodPas + " - " + OemToAnsi(STR0033), cCodPas+'05' } ) //-- "Peso obrigatorio nao informado."
						EndIf
					EndIf
				EndIf
			EndIf
			//-- valida valor minimo da politica comercial.
			DW5->(DbSetOrder(1))
			If DW5->(MsSeek(xFilial("DW7")+M->DW7_CODNEG))
				//-- Busca valor minimo na politica comercial.
				nValMinDWF := 0
				DWF->(DbSetOrder(1))
				If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+M->DW7_TIPFRE+M->DW7_SERVIC+cCodPas))
					If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+M->DW7_TIPFRE+Space(Len(DWF->DWF_SERVIC))+cCodPas))
						nValMinDWF := DWF->DWF_VALMIN
					EndIf
				Else
					nValMinDWF := DWF->DWF_VALMIN
				EndIf
				If nValMin <> nValMinDWF
					cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
					If Ascan( aPenden, { |x| x[2] == cCodPas+'04' } ) == 0
						Aadd( aPenden, { STR0043 + cCodPas + " - " + OemToAnsi(STR0034), cCodPas+'04' } ) //-- "Divergencia no valor minimo da politica comercial."
					EndIf
				EndIf
			EndIf
			If GDFieldGet("DWA_PROBRC",nCnt) == StrZero(1,Len(DWA->DWA_PROBRC)) //-- Sim
				cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
				If Ascan( aPenden, { |x| x[2] == '06' } ) == 0
					Aadd( aPenden, { OemToAnsi(STR0039), '06' } ) // "Proposta Em Branco."					
				EndIf
			EndIf
		Next nCnt

		//--Se foi alterado a observacao e
		// necessario voltar o status da proposta para 'Pendente'
		nLinMemo := MlCount(M->DW7_OBS,250)		
		For nCnt := 1 To nLinMemo
			cTxtMemo1 += MemoLine(M->DW7_OBS,250,nCnt)
		Next nCnt
		
		If !Inclui
			nLinMemo := MlCount(MSMM(DW7->DW7_CODOBS),250)
			For nCnt := 1 To nLinMemo
				cTxtMemo2 += MemoLine(MSMM(DW7->DW7_CODOBS),250,nCnt)
			Next nCnt

			nLinMemo := MlCount(MSMM(DW7->DW7_CODPEN),250)
			lTextoDiff := .F.
			For nCnt := 1 To nLinMemo
				If STR0052 $ MemoLine(MSMM(DW7->DW7_CODPEN),250,nCnt)
					lTextoDiff := .T.
				EndIf
			Next nCnt
		ElseIf !Empty(cTextoObs)
			nLinMemo := MlCount(cTextoObs,250)
			For nCnt := 1 To nLinMemo
				cTxtMemo2 += MemoLine(cTextoObs,250,nCnt)
			Next nCnt
		EndIf

  		If cTxtMemo1 <> cTxtMemo2 .Or. lTextoDiff
			cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
			If Ascan( aPenden, { |x| x[2] == '09' } ) == 0
				Aadd( aPenden, { STR0052, '09' } ) //-- "As Alterações nas observaçoes sugeridas podem implicar em respectivas correções de cadastros - Aprovar a proposta somente após a manutenção dos respectivos itens."
			EndIf
		EndIf
	
		If nOpcx == 4 .And. lStatus .And. cStatus <> StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente // Alterar			
			cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
			If Ascan( aPenden, { |x| x[2] == '10' } ) == 0
				Aadd( aPenden, { STR0079, '10' } ) //"Alterações nos Estados e/ou Tipo Negoc."
			EndIf
		EndIf              

	EndIf
	
	//-- Descontos
	For nCnt := 1 To Len(aCols)
		DWA->(DbSetOrder(1))
		If !DWA->(DBSeek(xFilial("DWA")+M->DW7_FILORI+M->DW7_NUMPRO+GDFieldGet("DWA_CODPAS",nCnt)))
			RecLock("DWA",.T.)
		Else
			RecLock("DWA",.F.)
		EndIf
		For nCnt1 := 1 To Len(aHeader)
			If aHeader[nCnt1,10] != 'V'
				DWA->(FieldPut(FieldPos(aHeader[nCnt1,2]),GDFieldGet(aHeader[nCnt1,2],nCnt)))
			EndIf
		Next nCnt1
		DWA->DWA_FILIAL := xFilial("DWA")
		DWA->DWA_FILORI := M->DW7_FILORI
		DWA->DWA_NUMPRO := M->DW7_NUMPRO
		DWA->(MsUnlock())
	Next nCnt
   
   aColsDWA := aClone(aCols)    
   nPosPBC  := GdFieldPos('DWA_PROBRC')
	//-- Desconto por regiao
	For nCnt1 := 1 To Len(aDesEst)
		cCodPas := aDesEst[nCnt1,1]
		//-- Verifica o campo Prop em Branco
		lProbrc := Ascan(aColsDWA,{|x| x[1] == cCodPas .And. x[nPosPBC] == "1" }) <> 0  
		aCols   := aClone(aDesEst[nCnt1,2])
		aHeader := aClone(aDesEst[nCnt1,3])
		For nCnt := 1 To Len(aCols)
			nValMin := GDFieldGet("DWD_VALMIN",nCnt)
			cCodReg := GDFieldGet("DWD_CODREG",nCnt)
			If !GdDeleted(nCnt) .And. !Empty(GDFieldGet("DWD_CODREG",nCnt)) .And. lProbrc
				//-- valida valor minimo da politica comercial.
				DW5->(DbSetOrder(1))
				If DW5->(MsSeek(xFilial("DW7")+M->DW7_CODNEG))
					//-- Busca valor minimo na politica comercial.
					nValMinDWF := 0
					DWF->(DbSetOrder(1))
					If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+M->DW7_TIPFRE+M->DW7_SERVIC+cCodPas))
						If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+M->DW7_TIPFRE+Space(Len(DWF->DWF_SERVIC))+cCodPas))
							nValMinDWF := DWF->DWF_VALMIN
						EndIf
					Else
						nValMinDWF := DWF->DWF_VALMIN
					EndIf
					If nValMin <> nValMinDWF
						cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
						If Ascan( aPenden, { |x| x[2] == cCodPas+cCodReg+'04' } ) == 0
							Aadd( aPenden, { STR0043 + cCodPas + STR0044 + cCodReg + " - " + OemToAnsi(STR0034), cCodPas+cCodReg+'04' } ) //-- "Divergencia no valor minimo da politica comercial."
						EndIf
					EndIf
				EndIf
				
				lGrava:= .F.
				DWD->(DbSetOrder(1))        
				If DWD->(MsSeek(xFilial("DWD")+M->DW7_FILORI+M->DW7_NUMPRO+cCodPas+GDFieldGet("DWD_ITEM",nCnt)))
					While DWD->(!Eof()) .And. DWD->DWD_FILIAL + DWD->DWD_FILORI + DWD->DWD_NUMPRO + DWD->DWD_CODPAS + DWD->DWD_ITEM == ;
							xFilial("DWD") + M->DW7_FILORI + M->DW7_NUMPRO + cCodPas + GDFieldGet("DWD_ITEM",nCnt)
							If DWD->DWD_CODREG == GDFieldGet("DWD_CODREG",nCnt)
								lGrava:= .T. 
								RecLock("DWD",.F.)
								Exit
							EndIf                
							DWD->(DbSkip())
					EndDo             
				Else
					lGrava:= .T.   
					RecLock("DWD",.T.)
				EndIf      

				If lGrava
					For nCnt2 := 1 To Len(aHeader)
						If aHeader[nCnt2,10] != 'V'
							DWD->(FieldPut(FieldPos(aHeader[nCnt2,2]),GDFieldGet(aHeader[nCnt2,2],nCnt)))
						EndIf
					Next nCnt2
					DWD->DWD_FILIAL := xFilial("DWD")
					DWD->DWD_FILORI := M->DW7_FILORI
					DWD->DWD_NUMPRO := M->DW7_NUMPRO
					DWD->DWD_CODPAS := cCodPas
					DWD->(MsUnlock())
				EndIf					
			Else
				DWD->(DbSetOrder(1))
				If DWD->(MsSeek(xFilial("DWD")+M->DW7_FILORI+M->DW7_NUMPRO+cCodPas+GDFieldGet("DWD_ITEM",nCnt)))
					While DWD->(!Eof()) .And. DWD->DWD_FILIAL + DWD->DWD_FILORI + DWD->DWD_NUMPRO + DWD->DWD_CODPAS + DWD->DWD_ITEM == ;
							xFilial("DWD") + M->DW7_FILORI + M->DW7_NUMPRO + cCodPas + GDFieldGet("DWD_ITEM",nCnt)
					   If DWD->DWD_CODREG == GDFieldGet("DWD_CODREG",nCnt)
							RecLock("DWD",.F.)
							DWD->(DbDelete())
							DWD->(MsUnlock())					   
							Exit
						EndIf
						DWD->(DbSkip())
					EndDo
				EndIf
			EndIf
		Next nCnt
	Next nCnt1

	//-- Valor Faixa
	For nCnt1 := 1 To Len(aValFx)
		cCodPas := aValFx[nCnt1,1]
		aCols   := aClone(aValFx[nCnt1,2])
		aHeader := aClone(aValFx[nCnt1,3])
		For nCnt := 1 To Len(aCols)
			If !GdDeleted(nCnt) .And. GDFieldGet("DWB_VALATE",nCnt) <> 0
			
				//-- Atualiza o Status da Prosposta avaliando a faixa maxima de desconto (Percentual Ajuste) informada na politica comercial.
				TMSAW10Des(cCodPas,GDFieldGet("DWB_PERDES",nCnt),,,,.F.,,@GDFieldGet("DWB_ITEM",nCnt),aClone(aEstados))
									
				DWB->(DbSetOrder(1))
				If !DWB->(MsSeek(xFilial("DWB")+M->DW7_FILORI+M->DW7_NUMPRO+cCodPas+GDFieldGet("DWB_ITEM",nCnt)))
					RecLock("DWB",.T.)
				Else
					RecLock("DWB",.F.)
				EndIf
				For nCnt2 := 1 To Len(aHeader)
					If aHeader[nCnt2,10] != 'V'
						DWB->(FieldPut(FieldPos(aHeader[nCnt2,2]),GDFieldGet(aHeader[nCnt2,2],nCnt)))
					EndIf
				Next nCnt2
				DWB->DWB_FILIAL := xFilial("DWB")
				DWB->DWB_FILORI := M->DW7_FILORI
				DWB->DWB_NUMPRO := M->DW7_NUMPRO
				DWB->DWB_CODPAS := cCodPas
				DWB->(MsUnlock())
			Else
				DWB->(DbSetOrder(1))
				If DWB->(MsSeek(xFilial("DWB")+M->DW7_FILORI+M->DW7_NUMPRO+cCodPas+GDFieldGet("DWB_ITEM",nCnt)))
					RecLock("DWB",.F.)
					DWB->(DbDelete())
					DWB->(MsUnlock())
				EndIf
			EndIf
		Next nCnt
	Next nCnt1

	//-- Cliente
	If lGrvSUS
		DbSelectArea("SUS")
		DbSetOrder(1)
		cCod  := Left(M->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
		cLoja := Left(M->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
		If SUS->(dbSeek(xFilial("SUS")+cCod+cLoja))
			RecLock('SUS',.F.)
		Else
			RecLock('SUS',.T.)
		EndIf	 
		If lSUSComp
			M->US_COD  := cCod
			M->US_LOJA := cLoja			
			For nCnt := 1 To Len(aSUSComp)
				If !( FieldName(nCnt) $ 'US_COD/US_LOJA' )
					M->&(Eval(bCampo,nCnt)):= aSUSComp[nCnt]
				EndIf
			Next nCnt					
		EndIf
		For nCnt := 1 TO FCount()
			If FieldName(nCnt) == 'US_FILIAL'
				FieldPut(nCnt,xFilial("SUS"))
			ElseIf Type('M->'+FieldName(nCnt)) <> 'U'
				FieldPut(nCnt,M->&(Eval(bCampo,nCnt)))
			EndIf
		Next nCnt
		SUS->(MsUnlock())
	EndIf

	//-- Perfil
	If lGrvDW8
		DbSelectArea("DW8")
		DbSetOrder(1)
		If DW8->(MsSeek(xFilial("DW8")+M->DW7_FILORI+M->DW7_NUMPRO))
			RecLock('DW8',.F.)
		Else
			RecLock('DW8',.T.)
		EndIf	
		For nCnt := 1 TO FCount()
			If FieldName(nCnt) == 'DW8_FILIAL'
				FieldPut(nCnt,xFilial("DW8"))
			ElseIf Type('M->'+FieldName(nCnt)) <> 'U'
				FieldPut(nCnt,M->&(Eval(bCampo,nCnt)))
			EndIf
		Next nCnt
		DW8->DW8_FILORI := M->DW7_FILORI
		DW8->DW8_NUMPRO := M->DW7_NUMPRO
		DW8->(MsUnlock())
		//-- Gravacao do campo observacao
		MSMM( &( "DW8_CDOCTR" ), TamSx3( "DW8_OBSCTR" )[ 1 ],, &( "DW8_OBSCTR" ), 1,,, 'DW8', "DW8_CDOCTR" )
	EndIf

	If lGrvEst
		//-- Atualiza Estados
		ASort( aEstados,,,{|x,y| x[1] > y[1] })
		For nCnt := 1 To Len(aEstados)
			//-- Somente estados marcados
			If !aEstados[nCnt,1]
				Exit
			EndIf
			If !Empty(aEstados[nCnt,2])
				cEstados += aEstados[nCnt,2]+";"
			EndIf
		Next nCnt
	EndIf
   
	If nOpcx == 4 .And. lReajuste //No apos a criacao do Reajuste o status e sempre 2
		cStatus := StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto		
	EndIf

	//-- Proposta Comercial
	DbSelectArea("DW7")
	RecLock('DW7',nOpcx==3)
	For nCnt := 1 TO FCount()
		If FieldName(nCnt) == 'DW7_FILIAL'
			FieldPut(nCnt,xFilial("DW7"))
		ElseIf Type('M->'+FieldName(nCnt)) <> 'U'
			FieldPut(nCnt,M->&(Eval(bCampo,nCnt)))
		EndIf
	Next nCnt
	DW7->DW7_STATUS := cStatus
	//-- Atualiza a quantidade de alteracoes
	If nOpcx == 4
		DW7->DW7_SEQUEN := Soma1(M->DW7_SEQUEN)
	EndIf	
	//-- Gravacao do campo observacao
	For nCnt := 1 To Len(aPenden)
		cPenden += aPenden[nCnt,1] + CRLF
	Next nCnt
	If lGrvEst
		DW7->DW7_CDRORI := cCdrOri
		DW7->DW7_CDRDES := cCdrDes
		DW7->DW7_TIPPRC := If(lPraca,"1",If(lCapIntP,"2","3"))
		DW7->DW7_ESTADO := cEstados
	EndIf	
	If lAprova 
		DW7->DW7_USERAP := RetCodUsr()
		DW7->DW7_DATAPR := dDATABASE
		DW7->DW7_HORAPR := STrTran(Left(Time(),5),":","")  
	EndIf
	DW7->(MsUnlock())	         
	If !lAprova 
		MSMM( &( "DW7_CODPEN" ), TamSx3( "DW7_PENDEN" )[ 1 ],, cPenden   ,1,,, 'DW7', "DW7_CODPEN" )
	Else
		cFilOri := DW7->DW7_FILORI
		cNumPro := DW7->DW7_NUMPRO
		cCodCli := DW7->DW7_CODCLI
		cLojCli := DW7->DW7_LOJCLI
		cCodApr := DW7->DW7_USERAP
		dDatApr := DW7->DW7_DATAPR
		cHorApr := DW7->DW7_HORAPR   
		//-- Atualiza a proposta complementar    		
		aAreaDW7 := DW7->(GetArea())
		DW7->(DbSetOrder(4))
		If DW7->(dbSeek(xFilial("DW7")+cFilOri+cNumPro))
			//-- Valida se o codigo do cliente esta preenchido
			RecLock("DW7",.F.)
			If Empty(DW7->DW7_CODCLI) .And. Empty(DW7->DW7_LOJCLI)			
				DW7->DW7_CODCLI := cCodCli
				DW7->DW7_LOJCLI := cLojCli
			EndIf                        			
			DW7->DW7_USERAP := cCodApr
			DW7->DW7_DATAPR := dDatApr
			DW7->DW7_HORAPR := cHorApr
			MsUnlock()
		EndIf
		RestArea( aAreaDW7 )		
	EndIf
	//Observacao da Proposta Comercial
	MSMM( &( "DW7_CODOBS" ), TamSx3( "DW7_OBS"    )[ 1 ],, M->DW7_OBS,1,,, 'DW7', "DW7_CODOBS" )

	If !lAprova .And. !lReajuste
		//-- Atualiza o status da proposta principal / complementar 
		TMSAW10ASt(M->DW7_FILORI,M->DW7_NUMPRO,M->DW7_NUMPRI,cStatus,nOpcx,M->DW7_TIPPRO)
	EndIf

ElseIf nOpcx == 5 //-- Excluir

	//-- Descontos
	DWA->(DbSetOrder(1))
	If DWA->(DBSeek(xFilial("DWA")+M->DW7_FILORI+M->DW7_NUMPRO))
		While DWA->(!Eof()) .And. DWA->DWA_FILIAL + DWA->DWA_FILORI + DWA->DWA_NUMPRO == xFilial("DWA") + M->DW7_FILORI + M->DW7_NUMPRO
			RecLock("DWA",.F.)
			DWA->(DbDelete())
			DWA->(MsUnlock())
			DWA->(DbSkip())
		EndDo
	EndIf

	//-- Descontos por regiao
	DWD->(DbSetOrder(1))
	If DWD->(MsSeek(xFilial("DWD")+M->DW7_FILORI+M->DW7_NUMPRO))
		While DWD->(!Eof()) .And. DWD->DWD_FILIAL + DWD->DWD_FILORI + DWD->DWD_NUMPRO == xFilial("DWD") + M->DW7_FILORI + M->DW7_NUMPRO
			RecLock("DWD",.F.)
			DWD->(DbDelete())
			DWD->(MsUnlock())
			DWD->(DbSkip())
		EndDo
	EndIf

	//-- Valor Faixa
	DWB->(DbSetOrder(1))
	If DWB->(MsSeek(xFilial("DWB")+M->DW7_FILORI+M->DW7_NUMPRO))
		While DWB->(!Eof()) .And. DWB->DWB_FILIAL + DWB->DWB_FILORI + DWB->DWB_NUMPRO == xFilial("DWB") + M->DW7_FILORI + M->DW7_NUMPRO
			RecLock("DWB",.F.)
			DWB->(DbDelete())
			DWB->(MsUnlock())
			DWB->(DbSkip())
		EndDo
	EndIf

	//-- Cliente
	SUS->(DbSetOrder(1))
	cCod  := Left(M->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
	cLoja := Left(M->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
	If SUS->(MsSeek(xFilial("SUS")+cCod+cLoja))
		RecLock("SUS",.F.)
		SUS->(DbDelete())
		SUS->(MsUnlock())
		SUS->(DbSkip())
	EndIf

	//-- Perfil
	DW8->(DbSetOrder(1))
	If DW8->(MsSeek(xFilial("DW8")+M->DW7_FILORI+M->DW7_NUMPRO))
		RecLock("DW8",.F.)
		DW8->(DbDelete())
		DW8->(MsUnlock())
		//-- Exclui observacao
		MSMM(DW8->DW8_CDOCTR,,,,2)
		DW8->(DbSkip())
	EndIf

	//-- Proposta Comercial
	RecLock("DW7",.F.)
	DW7->(DbDelete())
	DW7->(MsUnlock())
	
	//Excluir a Observacao da Proposta
	MSMM(DW7->DW7_CODOBS,,,,2)

	//-- Atualiza o status da proposta principal / complementar
	TMSAW10ASt(M->DW7_FILORI,M->DW7_NUMPRO,M->DW7_NUMPRI,cStatus,nOpcx,M->DW7_TIPPRO)

EndIf

//-- Restaura Area
RestInter()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsAW10Per³ Autor ³ Eduardo de Souza     ³ Data ³ 29/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Perfil                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10Per()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Per(nOpcx)

Local oDlg
Local oEnchDW8
Local aSize    := {}
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local nOpca    := 0
Local nCnt     := 0
Local aDW8     := {}
Local bCampo   := { |nCPO| Field( nCPO ) }
Private aTELA[0][0]
Private aGETS[0]

If !lAchouDW8 .And. !( nOpcx == 3 .Or. nOpcx == 4 .Or. lAprova )
	Help("",1,"TMSAW1007",,STR0104,1) //"Perfil do cliente nao encontrado."
	Return .F.
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)

//-- armazena as informacoes do perfil, para restaurar no cancelamento.
DbSelectArea("DW8")
For nCnt := 1 To FCount()
	aADD(aDW8,M->&(Eval(bCampo,nCnt)))
Next nCnt	

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 100, 100, .T., .T. } )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj  := MsObjSize( aInfo, aObjects ,.T.)

DEFINE MSDIALOG oDlg TITLE STR0010 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL //-- Perfil

oEnchDW8:= MsMGet():New("DW8",DW8->(Recno()),nOpcx,,,,,aPosObj[1],aAlter,3,,,,,,.T.)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(Obrigatorio(aGets,aTela),(oDlg:End(), nOpca:= 1),.F.) }, ;
																{|| oDlg:End() } ) CENTERED

If nOpca == 1
	lGrvDW8 := .T.
Else
	//-- Restaura as informacoes iniciais do perfil
	DbSelectArea("DW8")
	For nCnt := 1 To Len(aDW8)
		M->&(Eval(bCampo,nCnt)):= aDW8[nCnt]
	Next nCnt
EndIf

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10Obr ³ Autor ³ Eduardo de Souza      ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida informacoes obrigatorias                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10Obr()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSW10Obr(nOpcx)

Local lRet     := .T.
Local cCodCli  := ''
Local cLojCli  := ''
Local nCnt     := 0
Local aAreaDW7 := DW7->(GetArea())
Local aArea    := GetArea()
Local lProDig  := Type('M->DW7_PRODIG') != 'U'
Local n2Cnt    := 0

//-- Verifica se os campos obrigatorios foram preenchidos
DbSelectArea("DW7")
DbSetOrder(1)
For nCnt := 1 To FCount()
	If X3Obrigat(FieldName(nCnt)) .And. Empty(&('M->'+FieldName(nCnt)))
		Help(" ",1,"OBRIGAT",,RetTitle(FieldName(nCnt)),4)
		lRet := .F.
		Exit
	EndIf
Next nCnt

If lRet
	If lAprova
		DWI->(DbSetOrder(1))
		If !DWI->(MsSeek(xFilial("DWI")+M->DW7_FILORI+M->DW7_NUMPRO))
			Help("",1,"TMSAW1040",,STR0105,1) //"Nao foi localizado nenhum ajuste da proposta."
			lRet := .F.
		
		//-- Verifica se o existe a proposta eh complementar
		ElseIf !Empty(Posicione("DW7",4,xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO,"DW7_STATUS")) .And. ;
			( DW7->DW7_STATUS == StrZero(1,Len(DW7->DW7_STATUS)) .Or. ; //-- Pendente
				Empty(DW7->DW7_SERVIC) .Or. Iif(lTMSItCt,Empty(DW7->DW7_CNEGCT),.T.) ) //-- Servico nao informado
			Help("",1,"TMSAW1037",,STR0106,1) //"A proposta complementar nao esta 'Em Aberto' ou servico nao informado."
			lRet := .F.
	
		ElseIf !Empty(M->DW7_NUMPRI) .And. M->DW7_TIPPRO <> StrZero(2,Len(DW7->DW7_TIPPRO)) // Reajuste
			Help("",1,"TMSAW1036",,STR0107,1) //"A aprovacao devera ser realizada atraves da proposta principal."
			lRet := .F.
	
		//-- Verifica se o servico foi informado.
		ElseIf Empty(M->DW7_SERVIC)
			Help("",1,"TMSAW1021",,STR0108,1) //"O servico devera ser informado."
			lRet := .F.

		//-- Verifica se a negociacao foi informada.
		ElseIf lTMSItCt 
			If Empty(M->DW7_CNEGCT)
				Help(' ', 1, 'TMSAW1049')   //-- A negociacao deverá ser informada.
				lRet := .F.
			EndIf
				
		//-- Valida se foi informado o status da proposta	
		ElseIf M->DW7_STATUS <> StrZero(3,Len(DW7->DW7_STATUS)) .And. M->DW7_STATUS <> StrZero(4,Len(DW7->DW7_STATUS))
			Help("",1,"TMSAW1028")
			lRet := .F.
	
		//-- Valida se foi preenchido o motivo da reprovacao.
		ElseIf M->DW7_STATUS == StrZero(4,Len(DW7->DW7_STATUS)) .And. Empty( M->DW7_MOTREP )
			Help("",1,"TMSAW1029",,STR0109,1) //"O motivo da reprovacao dever ser preenchido."
			lRet := .F.
		EndIf
	
		//-- Valida Inclusao do Cliente
		If lRet .And. Empty(M->DW7_CODCLI) .And. Empty(M->DW7_LOJCLI)
			If TMSAW10ICli()
				M->DW7_CODCLI := SA1->A1_COD
				M->DW7_LOJCLI := SA1->A1_LOJA
			Else
				//-- Valida se o codigo do cliente esta preenchido na inclusao.
				If Empty(M->DW7_CODCLI) .Or. Empty(M->DW7_CODCLI)
					Help("",1,"TMSAW1004",,STR0110,1) //"O codigo do cliente devera ser preenchido."
					lRet := .F.
				EndIf
			EndIf	
		EndIf
	
		//-- Verifica se os campos obrigatorios do contrato estao preenchidos
		If lRet .And. M->DW7_STATUS == StrZero(3,Len(DW7->DW7_STATUS)) //-- Aprovado
			DbSelectArea("DW9")
			DbSetOrder(1)
			For nCnt := 1 To FCount()
				If X3Obrigat(FieldName(nCnt)) .And. Empty(&('M->'+FieldName(nCnt)))
					Help(" ",1,"TMSAW1045",,RetTitle(FieldName(nCnt)),3)
					lRet := .F.
					Exit
				EndIf
			Next nCnt
		EndIf
		
		If lRet
			If !LockByName("APR_PROP"+M->DW7_CODCLI+M->DW7_LOJCLI,.T.,.F.)
				MsgInfo(STR0055,STR0059)  //"A aprovação da proposta não poderá ser efetuada, pois existe outro usuario realizando a aprovação deste cliente ..."###"ATENCAO"
				lRet := .F.
			EndIf
		EndIf
	
	Else
		If M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) //-- Reajuste
			If Empty(M->DW7_CODCLI) .Or. Empty(M->DW7_CODCLI)
				Help("",1,"TMSAW1009",,STR0111,1) //"Para proposta de reajuste o cliente devera ser informado."
				lRet := .F.
			ElseIf Empty(M->DW7_SERVIC)
				Help("",1,"TMSAW1021",,STR0112,1) //"Para proposta de reajuste o servico devera ser informado."
				lRet := .F.
			EndIf
			If lRet .And. ( nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 6 )
			
				lTemPer  := .F.
				If Len(aValFx) > 0
					For nCnt := 1 To Len(aValFx)
						For n2Cnt := 1 To Len(aValFx[nCnt,2])
							If aValFx[nCnt,2,n2Cnt,Ascan(aValFx[nCnt,3],{|x| x[2]="DWB_PERACR"})] > 0
								lTemPer := .T.
								Exit
							EndIf
						Next n2Cnt
						If lTemPer
							Exit
						EndIf
					Next nCnt
				EndIf
				If !lTemPer .And. GdFieldGet("DWA_PROBRC",1) == "1"  //Proposta em branco
					For nCnt := 1 To Len(aDesEst)
						For n2Cnt := 1 To Len(aDesEst[nCnt,2])
							If aDesEst[nCnt,2,n2Cnt,Ascan(aDesEst[nCnt,3],{|x| x[2]="DWD_PERACR"})] > 0 .OR. aDesEst[nCnt,2,n2Cnt,Ascan(aDesEst[nCnt,3],{|x| x[2]="DWD_PERMAC"})] > 0
								lTemPer := .T.
								Exit
							EndIf
						Next n2Cnt
						If lTemPer
							Exit
						EndIf
					Next nCnt
				EndIf
				If !lTemPer .And. GdFieldGet("DWA_PROBRC",1) == "2"  //Proposta Simples
					For nCnt:=1 To Len(aCols)
						If GdFieldGet("DWA_PERACR",nCnt) > 0 .Or. GdFieldGet("DWA_PERMAC",nCnt) > 0
							lTemPer := .T.
							Exit
						EndIf
					Next	
				EndIf
				If !lTemPer
					Help(" ",1,"OBRIGAT",,STR0132,4) //"Para proposta de reajuste o percentual de acrescimo devera ser informado."
					lRet := .F.
				EndIf
			EndIF
		EndIf
		
		If lRet .And. lTMSItCt .And. (nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 6)
			If Empty(M->DW7_CNEGCT)
				Help(' ', 1, 'TMSAW1050')   //-- A negociação deve ser informada para a Proposta Comercial.
				lRet := .F.
			EndIf
		EndIf
		
		If lRet .And. Empty(M->DW7_NOMCLI)
			Help("",1,"TMSAW1012")
			lRet := .F.
		EndIf
		
		//-- Valida se existe eh negociacao complementar e se esta vinculada a outra proposta.
		If lRet .And. nOpcx == 5
			aAreaDW7 := DW7->(GetArea())
			If Posicione("DW5",1,xFilial("DW5")+DW7->DW7_CODNEG,"DW5_NEGCMP") == StrZero(1,Len(DW5->DW5_NEGCMP)) .And. ; //-- Negociacao complementar "Sim"
				!Empty(Posicione("DW7",4,xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO,"DW7_NUMPRO"))
				Help("",1,"TMSAW1016",,STR0114,1) //"Negociacao comercial esta vinculada a outra proposta."
				lRet := .F.	
			EndIf
			RestArea( aAreaDW7 )
		EndIf
		
		//-- Validacao da politica comercial
		If lRet .And. ( nOpcx == 3 .Or. nOpcx == 4 )
			lRet := TMSAW10VPC(nOpcx)
		EndIf
	
		//-- Validacoes do botao 'Estados'
		If lRet .And. Iif(lProDig,(M->DW7_PRODIG != '1'),.T.)
			If M->DW7_TIPFRE == StrZero(1,Len(DW5->DW5_TIPFRE)) //-- CIF
				If Empty(cCdrOri)
					Help("",1,"TMSAW1031")
					lRet := .F.				
				EndIf
			Else
				If Empty(cCdrDes)
					Help("",1,"TMSAW1032",,STR0115,1) //"Regiao destino devera ser informada."
					lRet := .F.				
				EndIf
			EndIf
			//-- Valida tipo da praca
			If lRet .And. !lPraca .And. !lCapInt .And. !lCapIntP
				Help("",1,"TMSAW1033",,STR0116,1) //"O Tipo da praca devera ser informado."
				lRet := .F.	
			EndIf
			//-- Verifica se pelo menos um estado foi preenchido.
			If lRet .And. Ascan( aEstados, { |x| x[1] == .T. } ) == 0
				Help("",1,"TMSAW1030",,STR0117,1) //"Pelo menos um estado devera ser informado."
				lRet := .F.	
			EndIf
		EndIf
	EndIf
EndIf

RestArea( aAreaDW7 )
RestArea( aArea )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsAW10FEst³ Autor ³ Eduardo de Souza     ³ Data ³ 01/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desconto por Regiao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10FEst(ExpN1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do Browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10FEst(nOpcx)

Local   oDlg,nA
Local   oGetD2
Local   aNoFields  := {}
Local   aYesFields := {}
Local   aSize      := {}
Local   aObjects   := {}
Local   aInfo      := {}
Local   aPosObj    := {}
Local   nOpcA      := 0
Local   nValMin    := GDFieldGet("DWA_VALMIN",n)
Local   lProBrc    := GDFieldGet("DWA_PROBRC",n) == '1'
Local   aButtons   := {}
Local   aHeadDWA   := Aclone(aHeader)
Local   aColsDWA   := Aclone(aCols)
Local   nPos       := 0
Local   cSeekDWD   := xFilial('DWD')+Repl('z',Len(DW7->DW7_FILORI))+Replicate('z',Len(DW7->DW7_NUMPRO))
Local   lDelItem   := .F.
Local   oDelItem   := {}
Local   oRplExcl   := {}
Local   lRplDigi   := .F.
Local   oRplDigi   := {}
Local   lRepDigi   := .F.
Local   oRepDigi   := {}
Local   oPanel     := {}
Local   nPPriori   := 0
Local   nPEst      := 0
Local   lZeraDWA   := .F.
Local   lProDig    := Type('M->DW7_PRODIG') != 'U'
Private cCodPas    := GDFieldGet("DWA_CODPAS",n)
Private lRplExcl   := .T.

If lProDig .And. M->DW7_PRODIG == "1" //-- Sim
	MsgAlert(STR0129) //"Funcionalidade não utilizada em propostas digitadas"
	Return .F.
ElseIf Empty(cCodPas)
	Help("",1,"TMSAW1003",,STR0100,1) //"Componente nao informado !!!"
	Return .F.
ElseIf !lProBrc
	MsgAlert(STR0056,STR0059) //"Não existe componente configurado para proposta em branco"###"ATENCAO"
	Return .F.
ElseIf Len(aEstados) == 0
	Help("",1,"TMSAW1010",,STR0118,1) //"Estado da regiao nÃo foi selecionado para o componente."
	Return .F.
EndIf

CursorWait()
//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)
//-- Salva Area
SaveInter()
aCols   := {}
aHeader := {}

If !lReajuste
	Aadd(aNoFields,"DWD_PERMDE")
	Aadd(aNoFields,"DWD_PERMAC")
	Aadd(aNoFields,"DWD_PERMAJ")
EndIf

//-- Sempre cria aCols e aHeader em branco
TMSFillGetDados(nOpcx, "DWD", 1, cSeekDWD,{ || .T. }, { || .T. }, aNoFields, aYesFields)

If Empty(aDesEst)
	TmsAW10PBrc(nOpcx,aHeadDWA,aColsDWA)	
	lZeraDWA := .T.
EndIf	       

CursorArrow()

//-- Dimensoes padroes
aSize := MsAdvSize()
AAdd( aObjects, { 90, 90, .T., .T. } )
AAdd( aObjects, { 15, 15, .T., .T. } )

aInfo    := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
aPosObj  := MsObjSize( aInfo, aObjects ,.T.)

DEFINE MSDIALOG oDlg TITLE STR0027 + " - " + Posicione("DT3",1,xFilial("DT3")+cCodPas,"DT3_DESCRI") FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL //-- "Desc./Valor Digitado"

//-- Carrega aCols / aHeader
If ( nPos := Ascan( aDesEst, { |x| x[1] == cCodPas } ) ) > 0
	aCols  := aClone(aDesEst[nPos,2])
	aHeader:= aClone(aDesEst[nPos,3])
EndIf

//-- Deixa o aCols em ordem de estado+prioridade
nPEst     := GdFieldPos("DWD_EST")
nPPriori  := GdFieldPos("DWD_PRIORI")
ASort(aCols,,,{ | x, y | x[nPEst]+x[nPPriori] < y[nPEst]+y[nPPriori] })

If Empty(GDFieldGet("DWD_ITEM",1))
	aCols[1,GDFieldPos("DWD_ITEM")]:= StrZero(1,Len(DWD->DWD_ITEM))
EndIf
		
oGetD2:= MSGetDados():New(aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4], nOpcx, 'TMSAW10LOk(3)','TMSAW10TOk(3)','+DWD_ITEM', Iif(lReajuste,.F.,nOpcx<>2)	,aAlterGD,,,,,,, "If(lRplExcl,TMSAW10Chk(2),.T.)",oDlg)
oGetD2:oBrowse:bAdd := { || .F. } // Nao Permite a inclusao de Linhas

Aadd(aButtons,	{'PESQUISA'  , {|| TmsAW10Psq(@oGetD2) },STR0061  }) //"Pesquisa"

oPanel := TPanel():New(aPosObj[2,1],aPosObj[2,2],"",oDlg,,,,,CLR_WHITE,(aPosObj[2,4]-aPosObj[2,2]), (aPosObj[2,3]-aPosObj[2,1]), .T.)

@ 005,005 CHECKBOX oDelItem VAR lDelItem PROMPT STR0068 SIZE 168, 08; //"Apaga/Restaura itens"
	                          ON CLICK(Aeval(aCols,{ | e | e[Len(aHeader)+1] := lDelItem }),oGetD2:oBrowse:Refresh(), If(lRplExcl,TMSAW10Chk(2),'')) WHEN !lReajuste OF oPanel PIXEL

@ 015,005 CHECKBOX oRepDigi VAR lRepDigi PROMPT STR0069 SIZE 168, 08; //"Repetir valores digitados em todos os itens"
	                          ON CLICK(TMSAW10Chk(1),oGetD2:oBrowse:Refresh()) OF oPanel PIXEL

@ 005,170 CHECKBOX oRplExcl VAR lRplExcl PROMPT STR0070 SIZE 168, 08; //"Replica itens excluídos/ativos em todos os componentes"
	                          ON CLICK(TMSAW10Chk(2),oGetD2:oBrowse:Refresh()) OF oPanel PIXEL

@ 015,170 CHECKBOX oRplDigi VAR lRplDigi PROMPT STR0071 SIZE 168, 08; //"Replica valores digitados em todos os componentes"
	                          ON CLICK(TMSAW10Chk(3),oGetD2:oBrowse:Refresh()) OF oPanel PIXEL

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| If(oGetD2:TudoOk(),(oDlg:End(),nOpcA := 1),.F.) },;
																 {|| oDlg:End() },, aButtons ) CENTERED
If nOpcx <> 2																 
	If nOpcA == 1
		lGrvDWI := .T.
	 	aDesEst[nPos,2] := AClone(aCols)
	EndIf	
EndIf

//-- Inicializa Teclas de Atalhos
TmsKeyOn(aSetKey)

//-- Restaura Area
RestInter()

If lZeraDWA 
	//-- Zera valores carregados na proposta em branco
	For nA := 1 To Len(aCols)
		GdFieldPut('DWA_PERDES',0,nA)
		GdFieldPut('DWA_PERACR',0,nA)
		GdFieldPut('DWA_INTERV',0,nA)
		GdFieldPut('DWA_VALMIN',0,nA)
		If GDFieldGet('DWA_PONPER',nA) == "1" //-- Ponto percentual
			GDFieldPut('DWA_PERAJU',0,nA)
		Else
			GDFieldPut('DWA_PERAJU',100,nA)
		EndIf
	Next nA
EndIf	

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Chk ³ Autor ³ Richard Anderson     ³ Data ³ 26/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Acoes do Check Box                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Chk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10Chk(nAcao)

Local nA,nB    
Local xValor   := ''
Local nPValor  := 0
Local nPCodReg := GdFieldPos('DWD_CODREG')
Local aValor   := {}
Local nPCols   := 0
Local cCpReaj  := "DWD_PERDES.DWD_PERACR.DWD_PERAJU.DWD_PERMDE.DWD_PERMAC.DWD_PERMAJ.DWD_PERAJU" 

If nAcao == 1
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("DWD"))                                   	
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DWD"
		If (nPValor := Ascan(aHeader,{ | e | e[2] == AllTrim(SX3->X3_CAMPO) .And. e[2] <> "DWD_CODREG" .And. IIf(lReajuste,(e[2] $ cCpReaj),.T.)	})) > 0 .And. SX3->X3_VISUAL <> "V" 	
			xValor := aCols[n,nPValor]
			Aeval(aCols,{ | e | e[nPValor] := xValor })
		EndIf
		SX3->(dbSkip())
	EndDo
ElseIf nAcao == 2          
	For nA := 1 To Len(aDesEst)
		If aDesEst[nA,1] == cCodPas
			Loop
		EndIf
		For nB := 1 To Len(aDesEst[nA,2])
			If (nPCols := Ascan(aCols,{ | e | e[nPCodReg] == aDesEst[nA,2,nB,nPCodReg] })) > 0 
				aDesEst[nA,2,nB,Len(aHeader)+1] := GdDeleted(nPCols)
			EndIf
		Next nB							
	Next nA
ElseIf nAcao == 3
	SX3->(dbSetOrder(1))
	SX3->(dbSeek("DWD"))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DWD"
		If (nPValor := Ascan(aHeader,{ | e | e[2] == AllTrim(SX3->X3_CAMPO) .And. e[2] <> "DWD_CODREG"  .And. IIf(lReajuste,(e[2] $ cCpReaj),.T.) })) > 0 .And. SX3->X3_VISUAL <> "V"
			xValor := aCols[n,nPValor]
			Aadd(aValor,{ nPValor, xValor })
		EndIf
		SX3->(dbSkip())
	EndDo
	For nA := 1 To Len(aDesEst)
		If aDesEst[nA,1] == cCodPas
			Loop
		EndIf				
		For nB := 1 To Len(aValor)
			Aeval(aDesEst[nA,2],{ | e | e[aValor[nB,1]] := aValor[nB,2] })
		Next nB
	Next nA
EndIf				

Return(.T.)
	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Fil ³ Autor ³ Eduardo de Souza     ³ Data ³ 03/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filiais da Transportadora                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Fil()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Fil()

Local aAreaSM0  := SM0->(GetArea())
Local aFilTrp   := {}
Local lMarca    := .F.
Local cFilOri   := SuperGetMv("MV_TMSFORI",.F.,"") //Filiais que serao exibidas na MarkBrowse
Local cCodFil   := ''
Local aFilOri   := {}
Local nPosCmp   := 0
Local lRet      := .T.

//--Se o parametro nao estiver vazio, alimenta o
// array com as filiais do parametro
If !Empty(cFilOri)
	While lRet
		nPosCmp := At(",",cFilOri)
		If nPosCmp == 0
			lRet := .F.
		Else
			cCodFil := SubStr(cFilOri,1,(nPosCmp - 1))
			cFilOri := SubStr(cFilOri,(nPosCmp + 1))
			AAdd(aFilOri,cCodFil)
		EndIf
	EndDo
	If !Empty(cFilOri)
		AAdd(aFilOri,cFilOri)
	EndIf
EndIf

If SM0->(MsSeek(cEmpAnt))
	While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt
		lMarca := .F.
		If FWLSVldEmp() >= 0
			If SM0->M0_CODFIL $ cEstDW7
				lMarca := .T.
			EndIf
			//--Se existir o parametro so habilita as filiais do parametro
			If Len(aFilOri) > 0
				If Ascan(aFilOri,SM0->M0_CODFIL) > 0
					Aadd( aFilTrp, { lMarca, SM0->M0_CODFIL, SM0->M0_FILIAL } )
				EndIf
			 //--Senao existir o parametro, inclui todas filiais habilitadas do sigamat
			Else
				Aadd( aFilTrp, { lMarca, SM0->M0_CODFIL, SM0->M0_FILIAL } )
			EndIf
		EndIf
		SM0->(DbSkip())
	EndDo
EndIf

RestArea( aAreaSM0 )



Return aFilTrp

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TmsW10Ini ³ Autor ³ Eduardo de Souza     ³ Data ³ 03/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializa campos                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsW10Ini(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Campo                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsW10Ini(cCampo)

Local cRet      := ''
Local cCod      := ''
Local cLoja     := ''
Private cTipTra := ''

If !Inclui
	If cCampo == "DW7_DESTPT"
		cTipTra := DW7->DW7_TIPTRA
		cRet    := TMSValField("cTipTra",.F.,"DC5_DESTPT")
	ElseIf cCampo == "DW7_NOMCLI"
		If !Empty(DW7->DW7_CODCLI) .And. !Empty(DW7->DW7_LOJCLI)
			cRet := Posicione("SA1",1,xFilial("SA1")+DW7->DW7_CODCLI+DW7->DW7_LOJCLI,"A1_NOME")
		Else
	 		cCod  := Left(DW7->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
			cLoja := Left(DW7->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
			cRet := Posicione("SUS",1,xFilial("SUS")+cCod+cLoja,"US_NOME")
		EndIf
	ElseIf cCampo == 'DWA_PERDES'
		//-- zera o valor do desconto quando negativo.
		cRet := 0
		If (100-DWA->DWA_PERAJU) > 0
			cRet := 100-DWA->DWA_PERAJU
		EndIf
	ElseIf cCampo == 'DWA_PERACR'
		//-- zera o valor do acrescimo quando negativo.
		cRet := 0
		If (DWA->DWA_PERAJU-100) > 0
			cRet := DWA->DWA_PERAJU-100
		EndIf
	ElseIf cCampo == 'DWA_PONPER'
		cRet := StrZero(2,Len(DWF->DWF_DESC)) //-- Nao
		DW5->(DbSetOrder(1))
		If DW5->(MsSeek(xFilial("DW5")+M->DW7_CODNEG))
			If lTMSItCt
				DWF->(DbSetOrder(2))
				If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_CNEGCT+M->DW7_SERVIC+DWA->DWA_CODPAS))
					If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_CNEGCT+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
						If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DW7->DW7_CNEGCT))+M->DWF_SERVIC+DWA->DWA_CODPAS))
							If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DW7->DW7_CNEGCT))+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
								If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
									cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
								EndIf
							EndIf
						Else
							If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
								cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
							EndIf
						EndIf
					Else
						If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
							cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
						EndIf
					EndIf
				Else
					If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
						cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
					EndIf
				EndIf
			Else
				DWF->(DbSetOrder(1))
				If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_SERVIC+DWA->DWA_CODPAS))
					If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
						If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
							cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
						EndIf
					EndIf
				Else
					If DWF->DWF_DESC == StrZero(2,Len(DWF->DWF_DESC)) // Ponto Percentual
						cRet := StrZero(1,Len(DWF->DWF_DESC)) //-- Sim
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf cCampo == 'DWD_PERDES'
		//-- zera o valor do desconto quando negativo.
		cRet := 0
		If !Empty(GDFieldGet("DWD_CODREG",n)) .And. (100-DWD->DWD_PERAJU) > 0
			cRet := 100-DWD->DWD_PERAJU
		EndIf
	ElseIf cCampo == 'DWD_PERACR'
		//-- zera o valor do acrescimo quando negativo.
		cRet := 0
		If (DWD->DWD_PERAJU-100) > 0
			cRet := DWD->DWD_PERAJU-100
		EndIf
	ElseIf cCampo == 'DWD_PERMDE'
		//-- zera o valor do desconto quando negativo.
		cRet := 0
		If !Empty(GDFieldGet("DWD_CODREG",n)) .And. (100-DWD->DWD_PERMAJ) > 0 .AND. (DWD->DWD_PERMAJ <> 0)
			cRet := 100-DWD->DWD_PERMAJ
		EndIf
	ElseIf cCampo == 'DWD_PERMAC'
		//-- zera o valor do acrescimo quando negativo.
		cRet := 0
		If (DWD->DWD_PERMAJ-100) > 0 .AND. (DWD->DWD_PERMAJ <> 0)
			cRet := DWD->DWD_PERMAJ-100
		EndIf
	ElseIf cCampo == 'DWB_PERACR'
		//-- zera o valor do acrescimo quando negativo.
		cRet := 0
		If (DWB->DWB_PERAJU-100) > 0
			cRet := DWB->DWB_PERAJU-100
		EndIf
	EndIf

EndIf

Return cRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10CDW7 ³ Autor ³ Eduardo de Souza     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta DW7                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10CDW7()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10CDW7()
Local oTempTable := NIL
Local aCampos    := {}
Local cAliasTRB  := CriaTrab(NIL,.F.)
Local cAliasTRB1 := CriaTrab(NIL,.F.)
Local aOldRot    := aClone(aRotina)
Local aArea      := GetArea()
Local aPesqui    := {}
Private nOpcSel  := 0

//-- Salva Area
SaveInter()

Var_Ixb := {}

Aadd(aCampos, { "FILORI"  , "C", TamSX3("DW7_FILORI")[1], 0 })
Aadd(aCampos, { "NUMPRO"  , "C", TamSX3("DW7_NUMPRO")[1], 0 })
Aadd(aCampos, { "CODNEG"  , "C", TamSX3("DW7_CODNEG")[1], 0 })
Aadd(aCampos, { "DESNEG"  , "C", TamSX3("DW5_DESNEG")[1], 0 })

oTempTable := FWTemporaryTable():New(cAliasTRB)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"FILORI","NUMPRO"} )
oTempTable:Create()

cQuery := " SELECT DW7_FILORI, DW7_NUMPRO, DW7_CODNEG, DW5_DESNEG "
cQuery += "   FROM " + RetSqlName("DW7") + " DW7 "
cQuery += "   JOIN " + RetSqlName("DW5") + " DW5 "
cQuery += "     ON  DW5_FILIAL = '" + xFilial("DW5")+ "' "
cQuery += "     AND DW5_CODNEG = DW7_CODNEG "
cQuery += "     AND DW5_NEGCMP = '" + StrZero(1,Len(DW5->DW5_NEGCMP)) + "' " //-- Negociacao complementar
cQuery += "     AND DW5.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DW7_FILIAL = '" +  xFilial("DW7")+ "' "
cQuery += "     AND DW7_STATUS = '" + StrZero(1,Len(DW7->DW7_STATUS)) + "' " //-- Pendente
cQuery += "     AND DW7_FILORI = '" + M->DW7_FILORI+ "' "
cQuery += "     AND NOT EXISTS (SELECT 1 FROM " + RetSqlName("DW7") + " DW72 "
cQuery += "                      WHERE DW72.DW7_FILORI = DW7.DW7_FILORI "
cQuery += "                        AND DW72.DW7_NUMPRI = DW7.DW7_NUMPRO "
cQuery += "                        AND DW72.DW7_STATUS <> '9' "
cQuery += "                        AND DW72.D_E_L_E_T_ = ' ') "
cQuery += "     AND DW7.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)

//-- Atualiza arquivoo de trabalho, utilizado para apresentacao dos dados no MaWndBrowse.
While (cAliasTRB1)->(!Eof())
	RecLock(cAliasTRB,.T.)
	(cAliasTRB)->FILORI := (cAliasTRB1)->DW7_FILORI
	(cAliasTRB)->NUMPRO := (cAliasTRB1)->DW7_NUMPRO
	(cAliasTRB)->CODNEG := (cAliasTRB1)->DW7_CODNEG
	(cAliasTRB)->DESNEG := (cAliasTRB1)->DW5_DESNEG
	MsUnlock()
	(cAliasTRB1)->(DbSkip())
EndDo
(cAliasTRB1)->(DbCloseArea())
RestArea( aArea )

aCampos := {}
Aadd( aCampos, { "FILORI" , PesqPict("DW7","DW7_FILORI"), RetTitle("DW7_FILORI") , TamSX3("DW7_FILORI")[1] } )
Aadd( aCampos, { "NUMPRO" , PesqPict("DW7","DW7_NUMPRO"), RetTitle("DW7_NUMPRO") , TamSX3("DW7_NUMPRO")[1] } )
Aadd( aCampos, { "CODNEG" , PesqPict("DW7","DW7_CODNEG"), RetTitle("DW7_CODNEG") , TamSX3("DW7_CODNEG")[1] } )
Aadd( aCampos, { "DESNEG" , PesqPict("DW5","DW5_DESNEG"), RetTitle("DW5_DESNEG") , TamSX3("DW5_DESNEG")[1] } )

Aadd(aPesqui,{RetTitle("DW7_FILORI")+" + "+RetTitle("DW7_NUMPRO"),1})
	
aRotina	:= { {STR0028 ,"TMSConfSel",0,2,,,.T.} } //"&Confirmar"
	
(cAliasTRB)->(DbGotop())
MaWndBrowse(0,0,300,600,STR0001,cAliasTRB,aCampos,aRotina,,,,.T.,,,aPesqui,"",.F.)
	
Var_Ixb := (cAliasTRB)->NUMPRO
	
//-- Apaga os arquivos temporarios
oTempTable:Delete()
aRotina := aClone(aOldRot)

//-- Restaura Area
RestInter()

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSWA10Sta ³ Autor ³ Eduardo de Souza     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Status da proposta principal                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSWA10Sta(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Proposta                                           ³±±
±±³          ³ ExpC2 - Descricao da pendencia                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSWA10Sta(cFilOri,cNumPro)

Local aAreaDW7   := DW7->(GetArea())
Local cStatus    := StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
Local nValMinDWF := 0

//-- Verifica se o status da proposta sera 'Pendente'.
DW6->(DbSetOrder(1))
DW7->(DbSetOrder(1))
If DW7->(MsSeek(xFilial("DW7")+cFilOri+cNumPro)) 
	DW5->(DbSetOrder(1))
	If DW5->(MsSeek(xFilial("DW7")+DW7->DW7_CODNEG))
		DWA->(DbSetOrder(1))
		If DWA->(MsSeek(xFilial("DWA")+DW7->DW7_FILORI+DW7->DW7_NUMPRO))
			While DWA->(!Eof()) .And. DWA->DWA_FILIAL + DWA->DWA_FILORI + DWA->DWA_NUMPRO == xFilial("DWA") + DW7->DW7_FILORI + DW7->DW7_NUMPRO
				//-- Valida valor/peso minimo obrigatorio
				If DWA->DWA_VALMIN == 0 .Or. DWA->DWA_PESMIN == 0
					If DW6->(MsSeek(xFilial("DW6")+DW7->DW7_CODNEG+DWA->DWA_CODPAS))
						If DWA->DWA_VALMIN == 0 .And. DW6->DW6_VALMIN == StrZero(1,Len(DW6->DW6_VALMIN)) // -- Valor minimo obrigatorio
							cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
							If Ascan( aPenden, { |x| x[2] == DWA->DWA_CODPAS+'04' } ) == 0
								Aadd( aPenden, { STR0043 + DWA->DWA_CODPAS + " - " + OemToAnsi(STR0034), DWA->DWA_CODPAS+'04' } ) //-- "Divergencia no valor minimo da politica comercial."
							EndIf
						EndIf
						If DWA->DWA_PESMIN == 0 .And. DW6->DW6_PESMIN == StrZero(1,Len(DW6->DW6_PESMIN)) // -- Peso minimo obrigatorio
							cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
							If Ascan( aPenden, { |x| x[2] == DWA->DWA_CODPAS+'05' } ) == 0
								Aadd( aPenden, { STR0043 + DWA->DWA_CODPAS + " - " + OemToAnsi(STR0033), DWA->DWA_CODPAS+'05' } ) //-- "Peso obrigatorio nao informado."
							EndIf
						EndIf
					EndIf
				EndIf
				//-- Busca valor minimo na politica comercial.
				nValMinDWF := 0
				If lTMSItCt
					DWF->(DbSetOrder(2))
					If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_CNEGCT+M->DW7_SERVIC+DWA->DWA_CODPAS))
						If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_CNEGCT+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
							If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DW7->DW7_CNEGCT))+M->DWF_SERVIC+DWA->DWA_CODPAS))
								If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DW7->DW7_CNEGCT))+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
									nValMinDWF := DWF->DWF_VALMIN
								EndIf
							Else
								nValMinDWF := DWF->DWF_VALMIN
							EndIf
						Else
							nValMinDWF := DWF->DWF_VALMIN
						EndIf
					Else
						nValMinDWF := DWF->DWF_VALMIN
					EndIf
				Else
					DWF->(DbSetOrder(1))
					If !DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+M->DW7_SERVIC+DWA->DWA_CODPAS))
						If DWF->(MsSeek(xFilial("DWF")+DW5->DW5_CODPOL+DW5->DW5_TIPFRE+Space(Len(DWF->DWF_SERVIC))+DWA->DWA_CODPAS))
							nValMinDWF := DWF->DWF_VALMIN
						EndIf
					Else
						nValMinDWF := DWF->DWF_VALMIN
					EndIf
				EndIf
				//-- valida valor minimo da politica comercial.
				If DWA->DWA_VALMIN <> nValMinDWF
					cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
					If Ascan( aPenden, { |x| x[2] == DWA->DWA_CODPAS+'04' } ) == 0
						Aadd( aPenden, { STR0043 + DWA->DWA_CODPAS + " - " + OemToAnsi(STR0034), DWA->DWA_CODPAS+'04' } ) //-- "Divergencia no valor minimo da politica comercial."
					EndIf
				EndIf
				If DWA->DWA_PROBRC == StrZero(1,Len(DWA->DWA_PROBRC)) //-- Sim
					cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
					If Ascan( aPenden, { |x| x[2] == '06' } ) == 0
						Aadd( aPenden, { OemToAnsi(STR0039), '06' } ) // "Proposta Em Branco."
					EndIf
				EndIf
				DWA->(DbSkip())
			EndDo
		EndIf
	EndIf
EndIf

RestArea( aAreaDW7 )

Return cStatus	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Des ³ Autor ³ Eduardo de Souza     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Analisa desconto de acordo com a politica comercial        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Des(ExpN1,ExpC2,ExpN1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Alias                                              ³±±
±±³          ³ ExpC2 - Componente                                         ³±±
±±³          ³ ExpN1 - Desconto                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Des(cCodPas,nDesc,cCodReg,lExcEst,cNoEst,lAviso,lValid,cFaixaMax,aEstDes)

Local lRet      := .F.
Local nDescPC   := 0
Local nCnt      := 0
Local nValFxAnt := 0
Local nPos      := 0
Local nPosEst   := 0
Local nFaixa    := 0
Local nPEst     := 0
Local lComp     := .T.
Local cEst      := ''
Local nTaxAbe   := 0
Local nCtn1     := 0
Local lFOB	  	 := M->DW7_TIPFRE == StrZero(2,Len(DW5->DW5_TIPFRE)) //-- FOB
Local lResp		 := Nil 
Local aEstAux	 := {}
Local cEstPol   := ''

Default nDesc     := 0
Default cCodReg   := ''
Default lExcEst   := .F.
Default cNoEst    := ''
Default lValid    := .T.
Default cFaixaMax := ''     
Default aEstDes   := {{.F.," "}}

//-- Elimina os Estados / Filiais que nao foram escolhidas
If Len(aEstDes) > 1
	If lFOB
		For nCnt := 1 To Len(aEstDes)
			If aEstDes[nCnt,1]
				If Ascan(aEstAux,{|x| x[2] == Alltrim(TMSAW10Sm0(aEstDes[nCnt,2])) }) == 0
					Aadd(aEstAux,{aEstDes[nCnt,1],Alltrim(TMSAW10Sm0(aEstDes[nCnt,2]))})
				EndIf
			EndIf
		Next
		aEstDes := aClone(aEstAux)
	Else
		For nCnt := 1 To Len(aEstDes)
			If aEstDes[nCnt,1]
				Aadd(aEstAux,{aEstDes[nCnt,1],aEstDes[nCnt,2]})
			EndIf
		Next
		aEstDes := aClone(aEstAux)
	EndIf
EndIf

// Inibir a validacao da politica comercial no reajuste
If M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) //-- Reajuste
	nDesc   := 0 
	lExcEst := .F.
EndIf

If nDesc == 0 .And. !lExcEst
	lRet := .T.
Else
	If ( nPos := Ascan( aPolCom, { |x| x[1] == cCodPas } ) ) > 0
		//-- Tipo de Valor ( 1=Medio de Faturamento / 2=Medio de Mercadoria )
		If aPolCom[nPos,2] == StrZero(1,Len(DWG->DWG_TIPVAL))
			nValor := M->DW7_FATMED
			Iif(nValor <= 0, Help("", 1, "TMSAW1024", , STR0141, 1),) //-- Fat.Medio deve ser maior que 0.
		Else
			nValor := M->DW7_VALMER
			Iif(nValor <= 0, Help("", 1, "TMSAW1025", , STR0142, 1),) //-- Vlr.R$/KG deve ser maior que 0.
		EndIf
		If nValor > 0
			
			For nCnt := 1 To Len(aPolCom[nPos,3])
				If nValor <= aPolCom[nPos,3,nCnt,1] .And. nValFxAnt < nValor
					//-- Verificacao do Faixa de desconto
					If (lValid .And. Val(cFaixaMax) > 0)
						If (Val(cFaixaMax) > Val(aPolCom[nPos,3,nCnt,5]))
							Loop
						EndIf
					EndIf
					nFaixa    := nCnt
					nValFxAnt := aPolCom[nPos,3,nCnt,1]
					nDescPC   := aPolCom[nPos,3,nCnt,2]
					nTaxAbe   := aPolCom[nPos,3,nCnt,3]
					cFaixaMax := aPolCom[nPos,3,nCnt,5]
				EndIf
			Next nCnt

			For nCtn1 := 1 To Len(aEstDes)
				
				//-- Busca desconto por regiao
				If !Empty(cCodReg) .And. nFaixa > 0
					cEst := Posicione("DUY",1,xFilial("DUY")+cCodReg,"DUY_EST")
					nPosEst := Ascan(aPolCom[nPos,3,nFaixa,4], { |x| x[1] == cEst } )
					If nPosEst > 0
						nDescPC   := aPolCom[nPos,3,nFaixa,4,nPosEst,2]
						cFaixaMax := aPolCom[nPos,3,nFaixa,4,nPosEst,3]
					EndIf
				ElseIf nFaixa > 0 
					cEstPol := aEstDes[nCtn1,2]
					
					nPosEst := Ascan(aPolCom[nPos,3,nFaixa,4], { |x| x[1] == cEstPol } )
					If nPosEst > 0
						nDescPC   := aPolCom[nPos,3,nFaixa,4,nPosEst,2]
						cFaixaMax := aPolCom[nPos,3,nFaixa,4,nPosEst,3]
					EndIf				
				EndIf
				
				If lValid
					//-- Qdo definido que nao utiliza a taxa embutida e o valor para a taxa aberta for (Zero),
					//   sera verificado o desconto normal.
					
					//-- Verifica se o desconto informado esta na faixa da politica comercial.
					If ((	M->DW7_TAXEMB == StrZero(1,Len(DW7->DW7_TAXEMB)) .And. nTaxAbe == 0 ) .Or. ;
						M->DW7_TAXEMB == StrZero(2,Len(DW7->DW7_TAXEMB)))
						lRet := ( nDesc <= nDescPC )
					Else
						lRet := ( nDesc <= nTaxAbe )
					EndIf
					
					If !lRet
						If lAviso .And. ValType(lResp) <> 'U' .And. (Len(aEstDes) > 1) .And. !lExcEst
						   lRet := lResp
						 	Exit
						EndIf
						If !lAviso .Or. ( lAviso .And. MsgYesNo(OemToAnsi(STR0042)) ) // "Desconto acima do permitido na politica comercial, deseja continuar ?"							
							If !lAviso 
								cStatus := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
								If !Empty(cCodReg)
									If Ascan( aPenden, { |x| x[2] == cCodPas+cCodReg+'07' } ) == 0
										Aadd( aPenden, { STR0043 + cCodPas + STR0044 + cCodReg + " - " + OemToAnsi(STR0041), cCodPas+cCodReg+'07' } ) //-- "Desconto divergente da politica comercial."
									EndIf
								ElseIf !Empty(cEstPol)
									If Ascan( aPenden, { |x| x[2] == cCodPas+cEstPol+'07' } ) == 0
										Aadd( aPenden, { STR0043 + cCodPas + STR0044 + cEstPol + " - " + OemToAnsi(STR0041), cCodPas+cEstPol+'07' } ) //-- "Desconto divergente da politica comercial."
									EndIf
								Else
									If Ascan( aPenden, { |x| x[2] == cCodPas+'07' } ) == 0
										Aadd( aPenden, { STR0043 + cCodPas + " - " + OemToAnsi(STR0041), cCodPas+'07' } ) //-- "Desconto divergente da politica comercial."
									EndIf
								EndIf
							EndIf
							lRet := .T.
						EndIf
						If lAviso 
							lResp := lRet
						EndIf
					EndIf
					
					//-- Verifica se foram informadas as excecoes dos estados.
					If lRet .And. lExcEst .And. nFaixa >  0
						If Empty(cEstPol)
							nPEst := GDFieldPos("DWD_CODREG")
							For nCnt := 1 To Len(aPolCom[nPos,3,nFaixa,4])
								cEst  := aPolCom[nPos,3,nFaixa,4,nCnt,1]
								If !Empty(cEst)
									If Ascan( aCols, { |x| !x[Len(aHeader)+1] .And. ;
										Posicione("DUY",1,xFilial("DUY")+x[nPEst],"DUY_EST") == cEst } ) == 0 .And. ;
										Ascan( aEstados, { |x| x[1] .And. x[2] == cEst } ) > 0
										If lComp
											cNoEst := SubStr(cNoEst,1,Len(cNoEst)-2)
											cNoEst += Chr(13)+Chr(10)+'Componente: ' + cCodPas + " - "
											lComp  := .F.
										EndIf
										cNoEst += cEst + " / "
									EndIf
								EndIf
							Next nCnt
						EndIf
					EndIf
				EndIf
			Next nCtn1		
						
		EndIf
	Else
		Help("", 1, "TMSAW1018", , STR0140, 1) //-- Nao foi possivel identificar a Politica Comercial do Tipo de Negociacao/Servico informados.
	EndIf
EndIf

If !lValid .Or. ( nDesc == 0 .And. lExcEst )
	lRet := .T.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10PC ³ Autor ³ Eduardo de Souza     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a politica comercial                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10PC(ExpC1,ExpC2,ExpC3)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Tipo de Frete                                      ³±±
±±³          ³ ExpC2 - Servico                                            ³±±
±±³          ³ ExpC3 - Negociacao do contrato                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10PC(cTipFre,cServic,cCNegCt)

Local aDados    := {}
Local cPtPerc   := ''
Local cTipVal   := ''
Local aRet      := {}
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local cCodPas   := ''
Local aArea     := GetArea()
DEFAULT cCNegCt := ""

cQuery := " SELECT DWF_CODPAS, DWF_DESC, DWG_TIPVAL, DWG_ITEM, "
cQuery += "   		 DWG_VALOR , DWG_DESC, DWG_TAXABE, DWH_EST , "
cQuery += "   		 DWH_DESC, DWG_VALATE, DWH_VALATE "
cQuery += "   FROM " + RetSqlName("DW5") + " DW5 "
cQuery += "   JOIN " + RetSqlName("DWF") + " DWF "
cQuery += "     ON  DWF_FILIAL = '" + xFilial("DWF") + "' "
cQuery += "     AND DWF_CODPOL = DW5_CODPOL "
cQuery += "     AND DWF.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("DWG") + " DWG "
cQuery += "     ON  DWG_FILIAL = '" + xFilial("DWG") + "' "
cQuery += "     AND DWG_CODPOL = DWF_CODPOL "
cQuery += "     AND DWG_TIPFRE = DWF_TIPFRE "
If lTMSItCt
	cQuery += "     AND DWG_CNEGCT = DWF_CNEGCT "
EndIf
cQuery += "     AND DWG_SERVIC = DWF_SERVIC "
cQuery += "     AND DWG_CODPAS = DWF_CODPAS "
cQuery += "     AND DWG.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("DWH") + " DWH "
cQuery += "     ON  DWH_FILIAL = '" + xFilial("DWH") + "' "
cQuery += "     AND DWH_CODPOL = DWG_CODPOL "
cQuery += "     AND DWH_TIPFRE = DWG_TIPFRE "
If lTMSItCt
	cQuery += "     AND DWH_CNEGCT = DWG_CNEGCT "
EndIf
cQuery += "     AND DWH_SERVIC = DWG_SERVIC "
cQuery += "     AND DWH_CODPAS = DWG_CODPAS "
cQuery += "     AND DWH_ITEDWG = DWG_ITEM "
cQuery += "     AND DWH.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DW5_FILIAL = '" + xFilial("DW5") + "' "
cQuery += "     AND DW5_CODNEG = '" + M->DW7_CODNEG + "' "
cQuery += "     AND DW5_TIPFRE = '" + cTipFre + "' "
cQuery += "     AND DW5.D_E_L_E_T_ = ' ' "
cQuery += "     AND ( DWF_SERVIC = '" + cServic + "' OR DWF_SERVIC = ' ')" 
If lTMSItCt .And. !Empty(cCNegCt)
	cQuery += "     AND ( DWF_CNEGCT = '" + cCNegCt + "' OR DWF_CNEGCT = ' ')" 
EndIf
cQuery += " ORDER BY DWF_CODPAS, DWG_ITEM, DWH_EST DESC "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

While (cAliasQry)->(!Eof())
	cPtPerc := (cAliasQry)->DWF_DESC
	cTipVal := (cAliasQry)->DWG_TIPVAL
	cCodPas := (cAliasQry)->DWF_CODPAS
	aDados  := {}
	While (cAliasQry)->(!Eof()) .And. (cAliasQry)->DWF_CODPAS == cCodPas
		lPula := .T.
		cItem := (cAliasQry)->DWG_ITEM
		aAdd( aDados, { (cAliasQry)->DWG_VALOR, (cAliasQry)->DWG_DESC, (cAliasQry)->DWG_TAXABE, {}, (cAliasQry)->DWG_VALATE } )
		While (cAliasQry)->(!Eof()) .And. (cAliasQry)->DWF_CODPAS == cCodPas .And. (cAliasQry)->DWG_ITEM == cItem
			lPula := .F.
			Aadd( aDados[Len(aDados),4], { (cAliasQry)->DWH_EST, (cAliasQry)->DWH_DESC, (cAliasQry)->DWH_VALATE } )
			(cAliasQry)->(DbSkip())
		EndDo
		If lPula
			(cAliasQry)->(DbSkip())
		EndIf
	EndDo
	aAdd( aRet, { cCodPas, cTipVal, aClone(aDados), cPtPerc } )
EndDo

(cAliasQry)->(DbCloseArea())
RestArea( aArea )

Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10TOk³ Autor ³ Eduardo de Souza      ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao final das linhas da GetDados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10TOk(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Indica a origem da chamada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10TOk(nOpcao)

Local nCnt := 0
Local lRet := .T.
Local nOld := n

For nCnt := 1 To Len(aCols)
	If !GDDeleted(nCnt)
		If !(lRet := TMSAW10LOk(nOpcao))
			Exit
		EndIf
	EndIf
Next nCnt

n := nOld

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Lib³ Autor ³ Eduardo de Souza      ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Liberacao da proposta                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Lib()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Lib()

Local lRet     	:= .F.
Local cCodUser	:= ''
Local aAreaDW7 	:= DW7->(GetArea())
Local aRet     	:= TmsSenha()

//-- Valida se o usuario tem acesso a rotina de Liberacao
If aRet[1]
	lRet := TmsAcesso(aRet[2],'TMSAW10',@cCodUser,6)
EndIf

//Ponto de entrada para manipular a validacao da liberacao da proposta]
If lRet .AND. lTMW10LIB
	lRet := ExecBlock( 'TMW10LIB', .F., .F., {aRet[2],cCodUser} )
	If ValType(lRet) <> 'L'
		lRet:= .F.
	EndIf            

EndIf

If lRet
	RecLock("DW7",.F.)
	DW7->DW7_USER   := cCodUser
	DW7->DW7_STATUS := StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
	MsUnlock() 
	//-- Atualiza o status da proposta principal / complementar
	DW7->(dbSetOrder(4))
	If DW7->(MsSeek(xFilial("DW7")+DW7->DW7_FILORI+DW7->DW7_NUMPRO)) .And. DW7->DW7_STATUS == StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
		RecLock("DW7",.F.)
		DW7->DW7_USER   := cCodUser
		DW7->DW7_STATUS := StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
		DW7->(MsUnlock())
	EndIf
	RestArea( aAreaDW7 )
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Svc ³ Autor ³ Eduardo de Souza     ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Servicos de transportes                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Svc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10Svc()

Local   aItContrat := {}
Local   cQuery     := ""
Local   aArea      := GetArea()
Local   cAliasQry  := GetNextAlias()
Local   aServic    := {}
Local   aSX5L4     := {}
Local	 cChaveSx5  := ""
Private nOpcSel    := 0

VAR_IXB := ''

If Type('M->DW7_TIPPRO') <> 'N' .Or. M->DW7_TIPPRO == Strzero(1,Len(DW7->DW7_TIPPRO)) //-- Tipo Proposta 1=Normal ### 2=Reajuste
	
	aSX5L4 	 := FwGetSX5("L4",)
	
	cQuery := "SELECT DC5_SERVIC FROM "
	cQuery += RetSqlName("DC5")+" DC5 "
	cQuery += " WHERE DC5.DC5_FILIAL = '"+xFilial("DC5")+"'"
	cQuery += "   AND DC5.DC5_CATSER = '1'"
	cQuery += "   AND DC5.D_E_L_E_T_ = ' ' 
	cQuery := ChangeQuery(cQuery)
	DbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While (cAliasQry)->(!Eof())	
	
		If Ascan(aSX5L4,{|x| Alltrim(x[3]) == AllTrim((cAliasQry)->DC5_SERVIC) }) > 0
		
			cChaveSx5 := Ascan(aSX5L4,{|x| Alltrim(x[3]) == AllTrim((cAliasQry)->DC5_SERVIC) })
		
			Aadd( aServic, { .F., (cAliasQry)->DC5_SERVIC, aSX5L4[cChaveSx5,4] } )
			
		Endif
			
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
	If TMSABrowse( aServic, STR0057,,,,.T., {'Código Serviço','Descrição'} )	  //"Serviços de Negociação"
		nOpcao  := Ascan(aServic, { |x| x[1] == .T. })
		VAR_IXB := aServic[nOpcao,2]
		nOpcSel := 1
	EndIf		
Else
	TMSPesqServ('DW7', M->DW7_CODCLI, M->DW7_LOJCLI,,,@aItContrat,,;
					M->DW7_TIPFRE,,,, M->DW7_TABFRE, M->DW7_TIPTAB,,.F., cCdrOri, cCdrDes,,,,,,,,Iif(lTMSItCt,M->DW7_CNEGCT,""))
	VAR_IXB := M->DW7_SERVIC
	nOpcSel := 1
EndIf

RestArea(aArea)

Return nOpcSel == 1

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10ASt ³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza status dos dependentes                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10ASt(ExpC1,ExpC2,ExpC3)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Proposta                                           ³±±
±±³          ³ ExpC2 - Proposta Principal                                 ³±±
±±³          ³ ExpC3 - Status                                             ³±±
±±³          ³ ExpN1 - Opcao do browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10ASt(cFilOri,cNumPro,cNumPri,cStatus,nOpcx,cTipPro)

Local aAreaDW7  := DW7->(GetArea())
Local nCnt      := 0
Local cPenden   := ''
Default cFilOri := ''
Default cNumPro := ''
Default cNumPri := ''

If nOpcx == 3 .Or. nOpcx == 4 //-- Inclusao ### Alteracao
	//Atualiza a proposta Principal atraves da complementar 
	If !Empty(cNumPri)
		If cStatus == StrZero(2,Len(DW7->DW7_STATUS)) //-- Em Aberto
			cStatus := TMSWA10Sta(cFilOri,cNumPri)
		EndIf
		DW7->(DbSetOrder(1))
		If DW7->(MsSeek(xFilial("DW7")+cFilOri+cNumPri))
			RecLock("DW7",.F.)
			DW7->DW7_STATUS := cStatus
			DW7->(MsUnlock())
			//-- Gravacao do campo observacao
			DbSelectArea("DW7")
			For nCnt := 1 To Len(aPenden)
				cPenden += aPenden[nCnt,1] + CRLF
			Next nCnt
			MSMM( &( "DW7_CODPEN" ), TamSx3( "DW7_PENDEN" )[ 1 ],, cPenden, 1,,, 'DW7', "DW7_CODPEN" )
		EndIf
	EndIf
ElseIf nOpcx == 5 //-- Exclusao
	If !Empty(cNumPri)
		DW7->(DbSetOrder(1))
		If DW7->(MsSeek(xFilial("DW7")+cFilOri+cNumPri))
			RecLock("DW7",.F.)
			DW7->DW7_STATUS := StrZero(1,Len(DW7->DW7_STATUS)) //-- Pendente
			DW7->(MsUnlock())
		EndIf
	EndIf
EndIf

RestArea( aAreaDW7 )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10VPC ³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao da politica comercial                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10VPC(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Opcao do browse                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10VPC(nOpcx)

Local lRet    := .T.
Local nCnt    := 1
Local nCnt1   := 0
Local cEstad  := ''
Local cNoEst  := ''
Local cCodPas := ''
Local lComp   := .T.
Local lExcEst := .T.
Local lProBrc := .F.

lProBrc:= GDFieldGet("DWA_PROBRC",nCnt) == StrZero(1,Len(DWA->DWA_PROBRC)) //-- Sim

//-- Valida descontos por regiao na Proposta em Branco
If lProBrc
	//-- Salva Area
	SaveInter()
	aCols   := {}
	aHeader := {}
	For nCnt1 := 1 To Len(aDesEst)
		cCodPas := aDesEst[nCnt1,1]
		aCols   := aClone(aDesEst[nCnt1,2])
		aHeader := aClone(aDesEst[nCnt1,3])
		lExcEst := .T.
		lComp   := .T.
		For nCnt := 1 To Len(aCols)
			If Empty(GDFieldGet("DWD_CODREG",nCnt))
				Loop
			EndIf
			If !( lRet := TMSAW10Des(cCodPas,GDFieldGet("DWD_PERDES",nCnt),GDFieldGet("DWD_CODREG",nCnt),lExcEst,@cNoEst,.F.))
				If lComp
					cEstad := SubStr(cEstad,1,Len(cEstad)-2)
					cEstad += 'Componente: ' + cCodPas + " - "
					lComp  := .F.
				EndIf
				cEstad += GDFieldGet("DWD_EST",nCnt) + " / "
			EndIf
			lExcEst := .F. //-- Valida excecao do estado uma vez por componente.
		Next nCnt
	Next nCnt1
	//-- Restaura Area
	RestInter()
ElseIf !lProBrc //-- Valida descontos informados
	For nCnt := 1 To Len(aCols)
		TMSAW10Des(GDFieldGet("DWA_CODPAS",nCnt),GDFieldGet("DWA_PERDES",nCnt),,,,.F.,,,aClone(aEstados))
	Next nCnt
EndIf

If !lRet .Or. !Empty(cNoEst)
	If !Empty(cEstad)
		Help("",1,"TMSAW1034",,STR0119 + SubStr(cEstad,1,Len(cEstad)-2) ,1) //"Estados com desconto maior do que o permitido na politica comercial: "
		lRet := .F.
	ElseIf !Empty(cNoEst)
		Help("",1,"TMSAW1035",,STR0120 + SubStr(cNoEst,1,Len(cNoEst)-2),1) //"Exceção de estado nao informada para os seguintes estados: "
		lRet := .F.
	Else
		Help("",1,"TMSAW1023",,STR0121,1) //"Descontos informados nao estao de acordo com a politica comercial."
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10ICli³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao do cliente na aprovacao da proposta.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10ICli() 				                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10ICli()

Static lTMW10CLI := ExistBlock("TMW10CLI")
Local lRet       := .F.
Local aRet       := {}
Local lInclui    := .F.
Local cCadOld    := cCadastro
Private cCodCli  := Space(Len(DW7->DW7_CODCLI))
Private cLojCli  := Space(Len(DW7->DW7_LOJCLI))

//-- Codigo do cliente
If lTMW10CLI
	aRet := ExecBlock("TMW10CLI",.F.,.F.)
	If ValType(aRet) == 'A' .And. !Empty(aRet)
		cCodCli := aRet[1]
		cLojCli := aRet[2]
	EndIf
EndIf

If !Empty(cCodCli) .And. !Empty(cLojCli)
	SA1->(DbSetOrder(1))
	If !SA1->(MsSeek(xFilial("SA1")+cCodCli+cLojCli))
		lInclui := .T.
		lRet    := .T.
	EndIf
Else
	lInclui := .T.
EndIf

If lInclui
	cCadastro := 'Clientes - Incluir' 
	Inclui:= .T.
	nOpcA:=AxInclui("SA1",0,3,,"TMSAW10ACli()",,"MA030TudOk()")
	cCadastro := cCadOld
	If nOpcA == 1
		lRet := .T.		
	EndIf         
	
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Apr ³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aprovacao da proposta                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Apr()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Apr()

Local nCnt     := 0
Local aAreaDW7 := {}
Local bCampo   := { |nCPO| Field( nCPO ) }
Local cCod     := ''
Local cLoja    := ''
Local lGrvIAju := .F. 
Local cAliaTDVC := CriaTrab(NIL,.F.)
Local cAliaTDVD := CriaTrab(NIL,.F.)
Local cAliaTDVO := CriaTrab(NIL,.F.)
Local cAlCpTDVC := CriaTrab(NIL,.F.)
Local cAlCpTDVD := CriaTrab(NIL,.F.)
Local cAlCpTDVO := CriaTrab(NIL,.F.)
Local lGDW7		 := .F.
Local aMsgErr   := {}
Local aQtdTmp   := {}
Local aQCpTmp	 := {}
Local lPrju     := .F.

//-- Gravacao do campo do motivo de reprovacao
If M->DW7_STATUS == StrZero(4,Len(DW7->DW7_STATUS)) //-- Reprovado
	begin Transaction	
		DbSelectArea("DW7")
		DbSetOrder(1)
		
		//-- Atualiza o status
		RecLock("DW7",.F.)
		DW7->DW7_STATUS := M->DW7_STATUS
		MsUnlock()
		MSMM( &( "DW7_CODREP" ), TamSx3( "DW7_MOTREP" )[ 1 ],, &( "DW7_MOTREP" ), 1,,, 'DW7', "DW7_CODREP" )
		
		//-- Atualiza o status da proposta complementar
		aAreaDW7 := DW7->(GetArea())
		DW7->(DbSetOrder(4))
		If DW7->(MsSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO))
			RecLock("DW7",.F.)
			DW7->DW7_STATUS := M->DW7_STATUS
			MsUnlock()
		EndIf
		RestArea( aAreaDW7 )
	End Transaction			
Else
	aMsgErr := {}	   

	//-- Preparando a Inclusao do ajuste do Cliente
	MsgRun(STR0060,OemToAnsi(STR0037),{|| TmsAW10IAju(@cAliaTDVC,@cAliaTDVD,@cAliaTDVO) } ) //"Gerando ajustes do cliente"
	aQtdTmp := {}
	//-- Prepara para Insert no Top
	MsgRun(STR0060,OemToAnsi(STR0037),{|| lPrju:= TMSAW10Prju(cAliaTDVC,cAliaTDVD,cAliaTDVO,aMsgErr,@aQtdTmp) } ) //"Gerando ajustes do cliente"
	
	//-- Preparando a Inclusao do ajuste do Cliente Na proposta complementar
	aAreaDW7 := DW7->(GetArea())
	DW7->(DbSetOrder(4))
	If DW7->(DbSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO))
		If lPrju 		
			//-- Inclusao do ajuste do Cliente
			MsgRun(STR0060+STR0130,OemToAnsi(STR0037),{|| TmsAW10IAju(@cAlCpTDVC,@cAlCpTDVD,@cAlCpTDVO) } ) //"Gerando ajustes do cliente" //" Prop.Complementar "
			aQCpTmp := {}
			//-- Prepara para Insert no Top
			MsgRun(STR0060+STR0130,OemToAnsi(STR0037),{|| lPrju:= TMSAW10Prju(cAlCpTDVC,cAlCpTDVD,cAlCpTDVO,aMsgErr,@aQCpTmp) } ) //"Gerando ajustes do cliente" //" Prop.Complementar "
		EndIf
	EndIf
	RestArea( aAreaDW7 )
	
	If lPrju						
		begin Transaction
			DbSelectArea("DW7")
			DbSetOrder(1)
			
			//Grava os Ajustes
			MsgRun(STR0077,OemToAnsi(STR0037),{|| lGrvIAju:=TMSAW10GAju(cAliaTDVC,cAliaTDVD,cAliaTDVO,aMsgErr,aQtdTmp) } ) //"Gravando ajustes do cliente..."###"Aguarde..."
			
			If lGrvIAju
				//-- Atualiza o status da proposta principal
				RecLock("DW7",.F.)
				DW7->DW7_STATUS := M->DW7_STATUS
				MsUnlock()
				
				//-- Gravacao do contrato da proposta
				DbSelectArea("DW9")
				DbSetOrder(1)
				If !DW9->(MsSeek(xFilial("DW9")+M->DW7_FILORI+M->DW7_NUMPRO))
					RecLock('DW9',.T.)
					For nCnt := 1 TO FCount()
						If FieldName(nCnt) == 'DW9_FILIAL'
							FieldPut(nCnt,xFilial("DW9"))
						ElseIf Type('M->'+FieldName(nCnt)) <> 'U'
							FieldPut(nCnt,M->&(Eval(bCampo,nCnt)))
						EndIf
					Next nCnt
					DW9->DW9_FILORI := M->DW7_FILORI
					DW9->DW9_NUMPRO := M->DW7_NUMPRO
					DW9->(MsUnlock())
					//-- Gravacao do campo observacao
					MSMM( &( "DW9_CODMEM" ), TamSx3( "DW9_MEMO" )[ 1 ],, &( "DW9_MEMO" ), 1,,, 'DW9', "DW9_CODMEM" )
				EndIf
				
				//-- Inclusao do Contrato (AAM)
				TMSAW10ICtr()
				
				//-- Inclusao do Perfil do Cliente
				TMSAW10IPer()
				
				//-- Inclusao do ajuste do Cliente Na proposta complementar
				aAreaDW7 := DW7->(GetArea())
				DW7->(DbSetOrder(4))
				If DW7->(DbSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO))
					
					//-- Inclusao do ajuste do Cliente
					MsgRun(STR0077+STR0130,OemToAnsi(STR0037),{|| lGrvIAju:= TMSAW10GAju(cAlCpTDVC,cAlCpTDVD,cAlCpTDVO,aMsgErr,aQCpTmp) } ) //"Gravando ajustes do cliente..."###"Aguarde..." //" Prop.Complementar "
					
					If lGrvIAju
						RecLock("DW7",.F.)
						DW7->DW7_STATUS := M->DW7_STATUS
						MsUnlock()
					EndIf
				EndIf
				RestArea( aAreaDW7 )
			EndIf
	
		End Transaction
		
	EndIf

	If Len(aMsgErr) > 0
		TmsMsgErr( aMsgErr )
	EndIf	                           					
	
EndIf

UnLockByName("APR_PROP"+DW7->DW7_CODCLI+DW7->DW7_LOJCLI,.T.,.F.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSW10WHN ³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a digitacao do campo                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10WHN()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Whn(cCampo)

Local   lRet   := .T.
Local   lProDig := Type('M->DW7_PRODIG') != 'U' .And. (M->DW7_PRODIG == '1') //-- Proposta Digitada
Default cCampo  := AllTrim(ReadVar())
If "DWA_PERAJU" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	Else
		lRet := lAprova
		If !lAprova
			lRet := !(GdFieldGet("DWA_PONPER",n) == "1") .AND. (GDFieldGet("DWA_PROBRC",n) == "2") //-- Ponto percentual e Proposta em Branco
			If lRet
				lRet := VldValFx(GDFieldGet("DWA_CODPAS",n))
			EndIf
		EndIf
	EndIf
ElseIf "DWA_VALMIN" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	EndIf
ElseIf "DWA_PERACR" $ cCampo
	If lProDig .Or. ( lReajuste .And. GDFieldGet("DWA_PERDES",n)== 100 )
		lRet := .F.
	Else
		lRet := (GDFieldGet("DWA_PROBRC",n) == "2") //-- Proposta em Branco
		If lRet
			lRet := VldValFx(GDFieldGet("DWA_CODPAS",n))
		EndIf
	EndIf
ElseIf "DWA_PERDES" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	Else
		lRet := (GDFieldGet("DWA_PROBRC",n) == "2") //-- Proposta em Branco
		If lRet
			lRet := VldValFx(GDFieldGet("DWA_CODPAS",n))
		EndIf
	EndIf
ElseIf "DWA_INTERV" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	Else
		lRet := (GDFieldGet("DWA_PROBRC",n) == "2") //-- Proposta em Branco
		If lRet
			lRet := VldValFx(GDFieldGet("DWA_CODPAS",n))
		EndIf
	EndIf
ElseIf "DWA_PERMAC" $ cCampo
	If lProDig
		lRet := .F.
	Else
		lRet := (GDFieldGet("DWA_PROBRC",n) == "2") //-- Proposta em Branco
	EndIf
ElseIf "DWA_" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	EndIf
ElseIf "DWD_PERAJU" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	Else
		lRet := lAprova
		If !lAprova
			lRet := !(GdFieldGet("DWD_PONPER",n) == "1") //-- Ponto percentual
		EndIf
	EndIf
ElseIf "DWD_VALMIN" $ cCampo
	If lProDig .Or. lReajuste
		lRet := .F.
	EndIf      
ElseIf "DWD_PERACR" $ cCampo
	If lProDig .Or. ( lReajuste .And. GDFieldGet("DWD_PERDES",n)== 100 )
		lRet := .F.
	EndIf	
ElseIf "DW7_FILORI" $ cCampo                               
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_NUMPRI" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Posicione("DW5",1,xFilial("DW5")+M->DW7_CODNEG,"DW5_NEGCMP") == StrZero(2,Len(DW5->DW5_NEGCMP))  //-- Negociacao complementar "Nao"
	EndIf
ElseIf "DW7_SERVIC" $ cCampo                               
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf		
ElseIf "DW7_CNEGCT" $ cCampo                               
	If lReajuste
		lRet := .F.   
	EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf		
ElseIf "DW7_CODCLI" $ cCampo                               
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_LOJCLI" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_CODVEN" $ cCampo
	lRet := Empty(M->DW7_NUMPRI)
ElseIf "DW7_FATMED" $ cCampo
	lRet := Empty(M->DW7_NUMPRI)
ElseIf "DW7_VALMED" $ cCampo
	lRet := Empty(M->DW7_NUMPRI)
ElseIf "DW7_COND" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_TAXEMB" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_FATCUB" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_CODPROD" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := Empty(M->DW7_NUMPRI)
	EndIf
ElseIf "DW7_CODNEG" $ cCampo
	If lReajuste
		lRet := .F.   
   EndIf
	If lRet
		lRet := !lAprova
	EndIf
Elseif "DW7_STATUS" $ cCampo
	lRet := lAprova
EndIf	


Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10IPer³ Autor ³ Eduardo de Souza     ³ Data ³ 07/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao do perfil do cliente na aprovacao da proposta.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10IPer()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10IPer()

Local nCnt   := 0
Local cCampo := ''

//-- Para a gravacao de outros campos que nao forem default do sistema,
//-- devera ser criado o campo com nome identico no DW8/DUO.
DW8->(DbSetOrder(1))
If DW8->(MsSeek(xFilial("DW8")+M->DW7_FILORI+M->DW7_NUMPRO)) .And. ;
	!DUO->(MsSeek(xFilial("DUO")+M->DW7_CODCLI+M->DW7_LOJCLI))
	If MsgYesNo(OemToAnsi(STR0045)) // "Deseja incluir o perfil informado para o cliente ?"
		//-- Gravacao do perfil do cliente
		RecLock("DUO",.T.)
		DbSelectArea("DW8")
		For nCnt := 1 To FCount()
			cCampo := "DUO_"+SubSTr(FieldName( nCnt ),5)
			If cCampo == 'DUO_FILIAL'
				DUO->DUO_FILIAL := xFilial('DUO')
			Else
				//-- Verifica se o campo existe
				&("DUO->"+cCampo) := &(FieldName( nCnt ))
			EndIf
		Next nCnt
		DUO->DUO_CODCLI := M->DW7_CODCLI
		DUO->DUO_LOJCLI := M->DW7_LOJCLI
		MsUnlock()
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10ICtr³ Autor ³ Eduardo de Souza     ³ Data ³ 08/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao do contrato do cliente na aprovacao da proposta.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10ICtr()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10ICtr()

Static lTMW10AAM  := ExistBlock("TMW10AAM")
Static lTMW10DUX  := ExistBlock("TMW10DUX")
Static lTMW10DT9  := ExistBlock("TMW10DT9")
Local nCnt        := 0
Local nCnt1       := 0
Local nCnt2       := 0
Local nCnt3       := 0
Local aCposAAM    := {}
Local aCposDUX    := {}
Local aCposDT9    := {}
Local aCposAAMUsr := {}
Local aCposDUXUsr := {}
Local aCposDT9Usr := {}
Local cTabAlt     := ''
Local cTipAlt     := ''
Local aAreaDW7    := DW7->(GetArea())
Local nPCodPas    := GDFieldPos("DWA_CODPAS")
Local nPPerCob    := GDFieldPos("DWA_PERCOB")
Local nPCalPes    := GDFieldPos("DWA_CALPES")
Local nPPesMin    := GDFieldPos("DWA_PESMIN")
Local cItem       := ''
Local cContrt     := ''
Local aContrt     := {}
Local lRecAAM     := .T.
Local aServCtr    := TMSAW10SCt() //-- Retorna os servicos para geracao do contrato
Local cCodPas     := ''    
Local aAreaDT3    := DT3->(GetArea())
Local aCposDDC    := {}
Local cItemDDC    := ""

//-- Campos de usuario (AAM)
If lTMW10AAM
	aCposAAMUsr := ExecBlock("TMW10AAM",.F.,.F.)
	If ValType(aCposAAMUsr) <> 'A'
		aCposAAMUsr := {}
	EndIf
EndIf

//-- Campos de usuario (DUX)
If lTMW10DUX
	aCposDUXUsr := ExecBlock("TMW10DUX",.F.,.F.)
	If ValType(aCposDUXUsr) <> 'A'
		aCposDUXUsr := {}
	EndIf
EndIf

//-- Campos de usuario (DT9)
If lTMW10DT9
	aCposDT9Usr := ExecBlock("TMW10DT9",.F.,.F.)
	If ValType(aCposDT9Usr) <> 'A'
		aCposDT9Usr := {}
	EndIf
EndIf

//-- Verifica se devera gerar contrato para o cliente.
If TMSAW10NCt(@cContrt) .And. !Empty(cContrt)
	AAM->(DbSetOrder(1))
	If AAM->(MsSeek(xFilial("AAM")+cContrt))
		RecLock("AAM",.F.)
		AAM->AAM_TPCONT := StrZero(2,Len(AAM->AAM_TPCONT)) // Determinado
		AAM->AAM_FIMVIG := ( M->DW9_INIVIG - 1 ) 		
		If AAM->AAM_FIMVIG < dDataBase  
			AAM->AAM_STATUS := StrZero(3,Len(AAM->AAM_STATUS)) // Encerrado
		EndIf	
		AAM->(MsUnlock())
		If lTMSItCt //-- Encerra itens do contrato
			DDC->(DbSetOrder(1))
			If DDC->(MsSeek(xFilial("DDC") + cContrt))
				While DDC->(!Eof()) .And. DDC->(DDC_FILIAL + DDC_NCONTR) == xFilial("DDC") + cContrt
					RecLock("DDC",.F.)
					DDC->DDC_TPCONT := StrZero(2,Len(DDC->DDC_TPCONT)) // Determinado
					DDC->DDC_FIMVIG := (M->DW9_INIVIG - 1)
					If DDC->DDC_FIMVIG < dDataBase  
						DDC->DDC_STATUS := StrZero(3,Len(AAM->AAM_STATUS)) // Encerrado
					EndIf	
					DDC->(MsUnlock())
					DDC->(DbSkip())
				EndDo
			EndIf
		EndIf
		cContrt := '' 
	EndIf
EndIf

If !Empty(cContrt)
	AAM->(DbSetOrder(1))
	If AAM->(MsSeek(xFilial("AAM")+cContrt))
		lRecAAM := .F.
		cContrt := AAM->AAM_CONTRT
	EndIf	
Else
	cContrt := CriaVar("AAM_CONTRT")                        
EndIf

//-- Cabecalho do contrato
Aadd( aCposAAM, { "AAM_FILIAL" , xFilial("AAM")} )
Aadd( aCposAAM, { "AAM_CONTRT" , cContrt			} )
Aadd( aCposAAM, { "AAM_CODCLI" , M->DW7_CODCLI 	} )
Aadd( aCposAAM, { "AAM_LOJA"   , M->DW7_LOJCLI 	} )
Aadd( aCposAAM, { "AAM_TIPFRE" , M->DW7_TIPFRE 	} )
Aadd( aCposAAM, { "AAM_SELSER" , StrZero(1,Len(AAM->AAM_SELSER)) } )
Aadd( aCposAAM, { "AAM_TPCONT" , M->DW9_TPCONT  } )
Aadd( aCposAAM, { "AAM_ABRANG" , StrZero(1,Len(AAM->AAM_ABRANG)) } )
Aadd( aCposAAM, { "AAM_STATUS" , StrZero(1,Len(AAM->AAM_STATUS)) } )
Aadd( aCposAAM, { "AAM_CLASSI" , M->DW9_CLASSI } )
Aadd( aCposAAM, { "AAM_INIVIG" , M->DW9_INIVIG } )
Aadd( aCposAAM, { "AAM_FIMVIG" , M->DW9_FIMVIG } )
Aadd( aCposAAM, { "AAM_CPAGPV" , M->DW7_COND   } )
Aadd( aCposAAM, { "AAM_CODMEM" , M->DW9_CODMEM } )
Aadd( aCposAAM, { "AAM_REAAUT" , M->DW9_REAAUT } )
Aadd( aCposAAM, { "AAM_TAXCTR" , M->DW9_TAXCTR } )
Aadd( aCposAAM, { "AAM_PESCTR" , M->DW9_PESCTR } )
Aadd( aCposAAM, { "AAM_NFCTR"  , M->DW9_NFCTR  } )
Aadd( aCposAAM, { "AAM_AJUOBR" , M->DW9_AJUOBR } )
Aadd( aCposAAM, { "AAM_AGRNFC" , M->DW9_AGRNFC } )

//-- Alimenta os campos de usuario
For nCnt := 1 To Len(aCposAAMUsr)
	Aadd( aCposAAM, { aCposAAMUsr[nCnt,1] , aCposAAMUsr[nCnt,2] } )
Next nCnt

RecLock("AAM",lRecAAM)
For nCnt := 1 To Len(aCposAAM)
	&('AAM->'+aCposAAM[nCnt,1]) := aCposAAM[nCnt,2]
Next nCnt
AAM->(MsUnlock())

If lTMSItCt
	cItemDDC := Soma1(TMSAW10Ite(cContrt,2))
	//-- Item do Contrato
	Aadd( aCposDDC, { "DDC_FILIAL" , xFilial("DDC") } )
	Aadd( aCposDDC, { "DDC_NCONTR" , cContrt } )
	Aadd( aCposDDC, { "DDC_ITEM" , cItemDDC } )
	Aadd( aCposDDC, { "DDC_CODNEG" , M->DW7_CNEGCT } )
	Aadd( aCposDDC, { "DDC_TPCONT" , M->DW9_TPCONT } )
	Aadd( aCposDDC, { "DDC_INIVIG" , M->DW9_INIVIG } )
	Aadd( aCposDDC, { "DDC_FIMVIG" , M->DW9_FIMVIG } )
	Aadd( aCposDDC, { "DDC_STATUS" , StrZero(1,Len(AAM->AAM_STATUS)) } )
	
	
	DDC->(DbSetOrder(2))
	If DDC->(MsSeek(xFilial("DDC") + cContrt + M->DW7_CNEGCT))
		RecLock("DDC",.F.)
	Else
		RecLock("DDC",.T.)
	EndIf
	
	For nCnt := 1 To Len(aCposDDC)
		&('DDC->' + aCposDDC[nCnt,1]) := aCposDDC[nCnt,2]
	Next nCnt
	DDC->(MsUnlock())
EndIf

//-- Busca a tabela complementar (Alternativa)
DW7->(DbSetOrder(4))
If DW7->(MsSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO))
	cTabAlt := DW7->DW7_TABFRE
	cTipAlt := DW7->DW7_TIPTAB
EndIf
RestArea(aAreaDW7)

For nCnt3 := 1 To Len(aServCtr)
	//-- Verifica se devera ser gerado dados para o servico.
	If !aServCtr[nCnt3,3]
		Exit
	EndIf
	//-- Atualiza o item do contrato
	If Empty(cItem)
		cItem := Soma1(TMSAW10Ite(cContrt,1))
	Else
		cItem := Soma1(cItem)
	EndIf
	//-- Itens do contrato
	If lTMSItCt
		Aadd( aCposDUX, { "DDA_FILIAL" , xFilial("DDA")		} )
		Aadd( aCposDUX, { "DDA_NCONTR" , cContrt				} )
		Aadd( aCposDUX, { "DDA_ITEM"   , cItem	 } )
		Aadd( aCposDUX, { "DDA_CODNEG" , aServCtr[nCnt3,1]} )
		Aadd( aCposDUX, { "DDA_SERVIC" , aServCtr[nCnt3,2]} )
		Aadd( aCposDUX, { "DDA_FATCUB" , M->DW9_FATCUB 	} )
		Aadd( aCposDUX, { "DDA_TABFRE" , M->DW7_TABFRE 	  	} )
		Aadd( aCposDUX, { "DDA_TIPTAB" , M->DW7_TIPTAB   	} )
		Aadd( aCposDUX, { "DDA_TABALT" , cTabAlt         	} )
		Aadd( aCposDUX, { "DDA_TIPALT" , cTipAlt         	} )
	Else
		Aadd( aCposDUX, { "DUX_FILIAL" , xFilial("DUX")		} )
		Aadd( aCposDUX, { "DUX_NCONTR" , cContrt				} )
		Aadd( aCposDUX, { "DUX_ITEM"   , cItem	 } )
		Aadd( aCposDUX, { "DUX_SERVIC" , aServCtr[nCnt3,2]} )
		Aadd( aCposDUX, { "DUX_FATCUB" , M->DW9_FATCUB 	} )
		Aadd( aCposDUX, { "DUX_TABFRE" , M->DW7_TABFRE 	  	} )
		Aadd( aCposDUX, { "DUX_TIPTAB" , M->DW7_TIPTAB   	} )
		Aadd( aCposDUX, { "DUX_TABALT" , cTabAlt         	} )
		Aadd( aCposDUX, { "DUX_TIPALT" , cTipAlt         	} )
	EndIf
	//-- Alimenta os campos de usuario
	For nCnt := 1 To Len(aCposDUXUsr)
		Aadd( aCposDUX, { aCposDUXUsr[nCnt,1] , aCposDUXUsr[nCnt,2] } )
	Next nCnt

	If lTMSItCt
		DDA->(DbSetOrder(2))
		If DDA->(MsSeek(xFilial("DDA")+AAM->AAM_CONTRT+aServCtr[nCnt3,1]+aServCtr[nCnt3,2]))
			RecLock("DDA",.F.)
		Else
			RecLock("DDA",.T.)
		EndIf
		For nCnt := 1 To Len(aCposDUX)
			&('DDA->'+aCposDUX[nCnt,1]) := aCposDUX[nCnt,2]
		Next nCnt
		DDA->(MsUnlock())
	Else
		DUX->(DbSetOrder(2))
		If DUX->(MsSeek(xFilial("DUX")+AAM->AAM_CONTRT+aServCtr[nCnt3,2]))
			RecLock("DUX",.F.)
		Else
			RecLock("DUX",.T.)
		EndIf
		For nCnt := 1 To Len(aCposDUX)
			&('DUX->'+aCposDUX[nCnt,1]) := aCposDUX[nCnt,2]
		Next nCnt
		DUX->(MsUnlock())
	EndIf

	//-- configuracao dos componentes do contrato.
	For nCnt1 := 1 To Len(aCols)
		aCposDT9 := {}
		cCodPas  := aCols[nCnt1,nPCodPas]  
		
		DT3->(DbSetOrder(1))
		DT3->(MsSeek(xFilial("DT3")+cCodPas))
		
		If aCols[nCnt1,nPPerCob] <> 100 .Or. aCols[nCnt1,nPPesMin] <> 0 .Or. aCols[nCnt1,nPCalPes] <> DT3->DT3_CALPES
			Aadd( aCposDT9, { "DT9_FILIAL" , xFilial("DT9")		} )
			Aadd( aCposDT9, { "DT9_NCONTR" , cContrt				} )
			If lTMSItCt
				Aadd( aCposDT9, { "DT9_CODNEG" , aServCtr[nCnt3,1]	} )
			EndIf
			Aadd( aCposDT9, { "DT9_SERVIC" , aServCtr[nCnt3,2]	} )
			Aadd( aCposDT9, { "DT9_CODPAS" , aCols[nCnt1,nPCodPas] } )
			Aadd( aCposDT9, { "DT9_PERCOB" , aCols[nCnt1,nPPerCob] } )
			Aadd( aCposDT9, { "DT9_CALPES" , aCols[nCnt1,nPCalPes] } )
			Aadd( aCposDT9, { "DT9_PESO"   , aCols[nCnt1,nPPesMin] } )
			//-- Alimenta os campos de usuario
			For nCnt2 := 1 To Len(aCposDT9Usr)
				Aadd( aCposDUX, { aCposDT9Usr[nCnt2,1] , aCposDT9Usr[nCnt2,2] } )
			Next nCnt2
			//-- Gravacao da configuracao dos componentes.
			DT9->(DbSetOrder(1))
			If DT9->(MsSeek(xFilial("DT9")+cContrt+aServCtr[nCnt3,1]+aCols[nCnt1,nPCodPas]))
				RecLock("DT9",.F.)
			Else
				RecLock("DT9",.T.)
			EndIf
			For nCnt := 1 To Len(aCposDT9)
				&('DT9->'+aCposDT9[nCnt,1]) := aCposDT9[nCnt,2]
			Next nCnt
			DT9->(MsUnlock())
		EndIf
	Next nCnt1
Next nCnt
RestArea(aAreaDT3)

If __lSX8
	ConfirmSX8()
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10SCt³ Autor ³ Eduardo de Souza      ³ Data ³ 10/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna os servicos para geracao do contrato               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW10SCt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAW10                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10SCt()

Local aServic   := {}
Local aAreaDW7  := DW7->(GetArea())
Local cQuery    := ''
Local cAliasQry := ''

//aServic[1] - Servico
//aServic[2] - Define se devera ser atualizado no contrato.
aAdd ( aServic, { M->DW7_CNEGCT, M->DW7_SERVIC, .T. } )

DW7->(DbSetOrder(4))
If DW7->(MsSeek(xFilial("DW7")+M->DW7_FILORI+M->DW7_NUMPRO))
	If lTMSItCt
		If Ascan( aServic, { |x| x[1] == DW7->DW7_SERVIC } ) == 0
			aAdd ( aServic, { DW7->DW7_CNEGCT, DW7->DW7_SERVIC, .T. } )
		EndIf
	Else
		If Ascan( aServic, { |x| x[1] == DW7->DW7_SERVIC } ) == 0
			aAdd ( aServic, { "", DW7->DW7_SERVIC, .T. } )
		EndIf
	EndIf
EndIf

If M->DW7_TIPPRO == StrZero(2,Len(DW7->DW7_TIPPRO)) //-- Reajuste
	cAliasQry := GetNextAlias()
	cQuery := " SELECT DW7_SERVIC "
	If lTMSItCt
		cQuery += ",DW7_CNEGCT "
	EndIf
	cQuery += "   FROM " + RetSQLName("DW7")
	cQuery += "   WHERE DW7_FILIAL   = '" + xFilial("DW7") + "' "
	cQuery += "     AND DW7_CODCLI   = '" + M->DW7_CODCLI  + "' "
	cQuery += "     AND DW7_LOJCLI   = '" + M->DW7_LOJCLI  + "' "
	cQuery += "     AND ( DW7_STATUS = '" + StrZero(1,Len(DW7->DW7_STATUS)) + "' "
	cQuery += "        OR DW7_STATUS = '" + StrZero(2,Len(DW7->DW7_STATUS)) + "' ) "
	cQuery += "     AND DW7_TIPPRO = '" + StrZero(2,Len(DW7->DW7_STATUS)) + "' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While (cAliasQry)->(!Eof())	
		If lTMSItCt
			If Ascan( aServic, { |x| x[1] == (cAliasQry)->DW7_SERVIC } ) == 0
				aAdd ( aServic, { (cAliasQry)->DW7_CNEGCT, (cAliasQry)->DW7_SERVIC, .F. } )
			EndIf
		Else
			If Ascan( aServic, { |x| x[1] == (cAliasQry)->DW7_SERVIC } ) == 0
				aAdd ( aServic, { "", (cAliasQry)->DW7_SERVIC, .F. } )
			EndIf
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
EndIf

RestArea( aAreaDW7 )

Return aServic

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Aju³ Autor ³ Richard Anderson     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclui ajustes da proposta                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Aju()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Aju(nOpcx)

Local aArea     := GetArea()
Local nPos      := 0
Local nPos2     := 0
Local nCnt1     := 0
Local nCnt2     := 0
Local nCnt3     := 0
Local nCnt4     := 0
Local nQuery    := Iif(DW7->DW7_TIPPRC <> "1",2,1)
Local cFilOri   := DW7->DW7_FILORI
Local cNumPro   := DW7->DW7_NUMPRO
Local cNumPri   := DW7->DW7_NUMPRI
Local cNumOri   := DW7->DW7_NUMORI
Local aRegOri   := TmsNivSup(DW7->DW7_CDRORI,,.T.)
Local cRegOri   := ""
Local cRegSel   := AllTrim(DW7->DW7_ESTADO)
Local cRegAju   := ""
Local cCodPro   := DW7->DW7_CODPRO
Local cServic   := DW7->DW7_SERVIC
Local cTipFre   := DW7->DW7_TIPFRE
Local cCdrDes   := DW7->DW7_CDRDES
Local aRegDes   := TmsNivSup(DW7->DW7_CDRDES,,.T.)
Local cRegDes   := ""
Local cAliasDWA := CriaTrab(NIL,.F.)
Local cAliasDWB := CriaTrab(NIL,.F.)
Local cAliasDWD := CriaTrab(NIL,.F.)
Local cAliasQry := CriaTrab(NIL,.F.)
Local cAliasDTK := CriaTrab(NIL,.F.)
Local cAliasDW6 := CriaTrab(NIL,.F.)
Local cAliasDT1 := CriaTrab(NIL,.F.)
Local cAliasDT0 := CriaTrab(NIL,.F.)
Local cQuery    := ""
Local aComp     := {}
Local aCompPri  := {}
Local aCompAux  := {}
Local aAjuste   := {}
Local aAjuExc   := {}
Local cRegDWD   := ""
Local cCompMin  := ""
Local nPerAju   := 0
Local nInterv   := 0
Local	nPerMin   := 0
Local	nValMin   := 0
Local aDadosDWI := {}
Local cCodReg   := ""
Local aCodReg   := {}
Local lPonPer   := .F.
Local nPrcAtu   := 0
Local nPrcAtuRea:= 0
Local nPerDes   := 0
Local nPerAcr   := 0
Local nPerDesPri:= 0
Local nPerAcrPri:= 0
Local lTaxEmb   := IIf(lReajuste,.T.,(DW7->DW7_TAXEMB == "1"))
Local cCompAju  := ""
Local aFxDeAte  := {}
Local cFaixaMax := ""
Local aDadosPro := {}
Local nValAju   := 0
Local n1Cnt     := 0
Local n2Cnt     := 0
Local nExcMin   := 0
Local cFilAtu   := cFilAnt
Local lOk       := .T.
Local lProBrc   := .F.
Local nValAjuPri:= 0
Local cNegct    := Iif(lTMSItCt,DW7->DW7_CNEGCT,'')  

//-- Faixas da Proposta
Local aFaixas   := {}
Local nFxMin    := 0
Local nFxAju    := 0
Local aFxMin    := {}
Local aFxAju    := {}
Local nFxMinAnt := 0
Local nFxAjuAnt := 0
Local nPrcAtuAju:= 0
Local	nPerMDePri:= 0
Local	nPerMAcPri:= 0
Local	nPerMAjPri:= 0
Local	nPerMDeAtu:= 0
Local	nPerMAcAtu:= 0
Local	nPerMAjAtu:= 0
Local nPos3     := 0
Local aCompFaixa:= {}   
Local nTaxEmb   := 0  
Local lValAju   := .F.

Local nQtdAju   := 0
Local cCdROri	:= ''

DWJ->(DbSetOrder(Iif(lTMSItCt,2,1)))

//-- Apaga dados de DWI da proposta atual
cQuery := "DELETE FROM "+RetSqlName("DWI")
cQuery += " WHERE DWI_FILIAL = '"+xFilial("DWI")+"'"
cQuery += "   AND DWI_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWI_NUMPRO = '"+cNumPro+"'"
TCSqlExec( cQuery )
TCRefresh(RetSqlName("DWI"))                             
DWI->(DbGoTop())

//-- Apaga dados de DWJ da proposta atual
cQuery := "DELETE FROM "+RetSqlName("DWJ")
cQuery += " WHERE DWJ_FILIAL = '"+xFilial("DWJ")+"'"
cQuery += "   AND DWJ_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWJ_NUMPRO = '"+cNumPro+"'"
TCSqlExec( cQuery )
TCRefresh(RetSqlName("DWJ"))                             
DWJ->(DbGoTop())

//-- Apaga dados de DWK da proposta atual
cQuery := "DELETE FROM "+RetSqlName("DWK")
cQuery += " WHERE DWK_FILIAL = '"+xFilial("DWK")+"'"
cQuery += "   AND DWK_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWK_NUMPRO = '"+cNumPro+"'"
TCSqlExec( cQuery )
TCRefresh(RetSqlName("DWK"))                             
DWK->(DbGoTop())

If nOpcx <> 5
	//-- Obtem as regioes de origens superiores
	If cTipFre == "1" //-- CIF
		For nCnt1 := 1 To Len(aRegOri)
			If DW7->DW7_TIPPRC == "1" .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROPCA") == "2"
				Loop
			ElseIf DW7->DW7_TIPPRC == "2" .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROCPP") == "2"
				Loop
			ElseIf DW7->DW7_TIPPRC == "3" .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROCPI") == "2"
				Loop
			EndIf
			If !Empty(cRegOri)
				cRegOri += "',"
			EndIf
			cRegOri += "'"+aRegOri[nCnt1]
		Next nCnt1
		If !Empty(cRegOri)
			cRegOri += "'"
		EndIf
	Else
		For nCnt1 := 1 To Len(aRegDes)
			If DW7->DW7_TIPPRC == "1" .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROPCA") == "2"
				Loop
			ElseIf DW7->DW7_TIPPRC == "2" .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROCPP") == "2"
				Loop
			ElseIf DW7->DW7_TIPPRC == "3" .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROCPI") == "2"
				Loop
			EndIf
			If !Empty(cRegDes)
				cRegDes += "',"
			EndIf
			cRegDes += "'"+aRegDes[nCnt1]
		Next nCnt1
		If !Empty(cRegDes)
			cRegDes += "'"
		EndIf
	EndIf
	cQuery := "SELECT DW6_CODPAS, DW6_VALDE, DW6_VALATE "
	cQuery += "  FROM "+RetSqlName("DW6")
	cQuery += " WHERE DW6_FILIAL = '"+xFilial("DW6")+"'"
	cQuery += "   AND DW6_CODNEG = '"+M->DW7_CODNEG+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '" 
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDW6)
	While (cAliasDW6)->(!Eof())
		Aadd(aFxDeAte,{(cAliasDW6)->DW6_CODPAS, (cAliasDW6)->DW6_VALDE , (cAliasDW6)->DW6_VALATE })
		(cAliasDW6)->(dbSkip())
	EndDo
	(cAliasDW6)->(dbCloseArea())

	//-- Alteracao realizada para Expresso Aracatuba por estar com LIB e/ou BIN anterior a 06/2006 
	//-- realizado no banco antes de ler a query
	DWA->(dBCommit())	

	If lReajuste
	   cQuery := "SELECT	DWJ_CDRORI, DWJ_CDRDES, DWJ_PERAJU, DWJ_ITEM, DWJ_CODPAS, DWJ_INTERV, DWK_PERMIN, DWK_EXCMIN, DWA_PONPER, DWA_VALMIN, DWA_GRVINT
		cQuery += "  FROM "+RetSqlName("DWJ")+" DWJ "
		cQuery += "LEFT JOIN "+RetSqlName("DWK")+" DWK ON DWK.DWK_FILIAL = DWJ.DWJ_FILIAL "
		cQuery += "  AND DWK.DWK_FILORI = DWJ.DWJ_FILORI "
		cQuery += "  AND DWK.DWK_NUMPRO = DWJ.DWJ_NUMPRO "
		cQuery += "  AND DWK.DWK_CDRORI = DWJ.DWJ_CDRORI "
		cQuery += "  AND DWK.DWK_CDRDES = DWJ.DWJ_CDRDES "
		cQuery += "  AND DWK.DWK_CODPAS = DWJ.DWJ_CODPAS "
		cQuery += "  AND DWK.D_E_L_E_T_ = ' ' "
		cQuery += "LEFT JOIN "+RetSqlName("DWA")+" DWA  ON DWA.DWA_FILIAL = DWJ.DWJ_FILIAL "
		cQuery += "  AND DWA.DWA_FILORI = DWJ.DWJ_FILORI "
		cQuery += "  AND DWA.DWA_NUMPRO = DWJ.DWJ_NUMPRO "
		cQuery += "  AND DWA.DWA_CODPAS = DWJ.DWJ_CODPAS "			
		cQuery += "  AND DWA.D_E_L_E_T_ = ' ' "		      
		cQuery += " WHERE DWJ.DWJ_FILIAL = '"+xFilial("DWJ")+"'"
		cQuery += "  AND DWJ.DWJ_FILORI = '"+cFilOri+"'"
		cQuery += "  AND DWJ.DWJ_NUMPRO = '"+cNumOri+"'"
		cQuery += "  AND DWJ.D_E_L_E_T_ = ' '" 
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWA)
		TcSetField(cAliasDWA,"DWJ_PERAJU","N",TamSX3("DWJ_PERAJU")[1],TamSX3("DWJ_PERAJU")[2])
		TcSetField(cAliasDWA,"DWJ_INTERV","N",TamSX3("DWJ_INTERV")[1],TamSX3("DWJ_INTERV")[2])
		TcSetField(cAliasDWA,"DWK_PERMIN","N",TamSX3("DWK_PERMIN")[1],TamSX3("DWK_PERMIN")[2])		
		TcSetField(cAliasDWA,"DWA_VALMIN","N",TamSX3("DWA_VALMIN")[1],TamSX3("DWA_VALMIN")[2])
		TcSetField(cAliasDWA,"DWK_EXCMIN","N",TamSX3("DWK_EXCMIN")[1],TamSX3("DWK_EXCMIN")[2])
		While (cAliasDWA)->(!Eof()) 
      	nPerDes := 0
         nPerAcr := 0      		
         If (cAliasDWA)->DWJ_PERAJU < 100
            nPerDes := (100 - (cAliasDWA)->DWJ_PERAJU)
         Else
            nPerAcr := ((cAliasDWA)->DWJ_PERAJU - 100)
         EndiF			
			nPerMDePri:= 0
			nPerMAcPri:= 0
			nPerMAjPri:= 100
			If (cAliasDWA)->DWK_PERMIN <> 0
				nPerMAjPri:= (cAliasDWA)->DWK_PERMIN
				If nPerMAjPri < 100
					nPerMDePri := (100 - nPerMAjPri)
				Else
					nPerMAcPri := (nPerMAjPri - 100)
				EndIf
			EndIf
			Aadd(aCompPri,{(cAliasDWA)->DWJ_CODPAS,; 
								(cAliasDWA)->DWJ_PERAJU,; 
								(cAliasDWA)->DWA_PONPER,; 
								(cAliasDWA)->DWJ_INTERV,; 
								(cAliasDWA)->DWA_VALMIN,; 
								nPerDes,; 
								nPerAcr,; 
								 0,;                      
								(cAliasDWA)->DWK_EXCMIN,;
								(cAliasDWA)->DWA_GRVINT,;
								nPerMDePri,;
								nPerMAcPri,;
								nPerMAjPri,;
								(cAliasDWA)->DWJ_ITEM,;			
								(cAliasDWA)->DWJ_CDRORI,;			
								(cAliasDWA)->DWJ_CDRDES})			
			(cAliasDWA)->(dbSkip())
		EndDo
		(cAliasDWA)->(dbCloseArea())
	EndIf
	
	cQuery := "SELECT DWA.DWA_CODPAS, DWA.DWA_PERAJU, DWA.DWA_PONPER, DWA.DWA_INTERV, DWA.DWA_VALMIN, DWA.DWA_PERDES, DWA.DWA_PERACR, DWA.DWA_EXCMIN, "
	cQuery += "  DWA.DWA_PROBRC, DWA.DWA_GRVINT "
	cQuery += ", DWA.DWA_PERMDE, DWA.DWA_PERMAC, DWA.DWA_PERMAJ"
	cQuery += "  FROM "+RetSqlName("DWA")+" DWA "
	//-- Componentes Nao sao cobrados na proposta Original
	//If lReajuste
	//	cQuery += "  ,"+RetSqlName("DWA") +" DWA2"
   //EndIf
	cQuery += " WHERE DWA.DWA_FILIAL = '"+xFilial("DWA")+"'"
	cQuery += "   AND DWA.DWA_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DWA.DWA_NUMPRO = '"+cNumPro+"'"
	cQuery += "   AND DWA.DWA_PERDES <> 100"
	cQuery += "   AND DWA.D_E_L_E_T_ = ' '"               
	//-- Componentes Nao sao cobrados na proposta Original	        
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWA)
	TcSetField(cAliasDWA,"DWA_PERAJU","N",TamSX3("DWA_PERAJU")[1],TamSX3("DWA_PERAJU")[2])
	TcSetField(cAliasDWA,"DWA_PERDES","N",TamSX3("DWA_PERDES")[1],TamSX3("DWA_PERDES")[2])
	TcSetField(cAliasDWA,"DWA_PERACR","N",TamSX3("DWA_PERACR")[1],TamSX3("DWA_PERACR")[2])
	TcSetField(cAliasDWA,"DWA_INTERV","N",TamSX3("DWA_INTERV")[1],TamSX3("DWA_INTERV")[2])
	TcSetField(cAliasDWA,"DWA_VALMIN","N",TamSX3("DWA_VALMIN")[1],TamSX3("DWA_VALMIN")[2])
	TcSetField(cAliasDWA,"DWA_EXCMIN","N",TamSX3("DWA_EXCMIN")[1],TamSX3("DWA_EXCMIN")[2])
	TcSetField(cAliasDWA,"DWA_PERMDE","N",TamSX3("DWA_PERMDE")[1],TamSX3("DWA_PERMDE")[2])
	TcSetField(cAliasDWA,"DWA_PERMAC","N",TamSX3("DWA_PERMAC")[1],TamSX3("DWA_PERMAC")[2])	
	TcSetField(cAliasDWA,"DWA_PERMAJ","N",TamSX3("DWA_PERMAJ")[1],TamSX3("DWA_PERMAJ")[2])
	While (cAliasDWA)->(!Eof())	
		Aadd(aComp,{	(cAliasDWA)->DWA_CODPAS,;
		 					(cAliasDWA)->DWA_PERAJU,;
		 					(cAliasDWA)->DWA_PONPER,;
							(cAliasDWA)->DWA_INTERV,;
							(cAliasDWA)->DWA_VALMIN,;
							(cAliasDWA)->DWA_PERDES,;
							(cAliasDWA)->DWA_PERACR,;
							 0,;
							(cAliasDWA)->DWA_EXCMIN,;
							(cAliasDWA)->DWA_GRVINT })
	 	Aadd(aComp[Len(aComp)],(cAliasDWA)->DWA_PERMDE) 
	 	Aadd(aComp[Len(aComp)],(cAliasDWA)->DWA_PERMAC)
		Aadd(aComp[Len(aComp)],(cAliasDWA)->DWA_PERMAJ)
		If !lProBrc .And. (cAliasDWA)->DWA_PROBRC == StrZero(1,Len(DWA->DWA_PROBRC))
			lProBrc := .T.
		EndIf
		(cAliasDWA)->(dbSkip())
	EndDo
	(cAliasDWA)->(dbCloseArea())
	
	For nCnt1 := 1 To Len(cRegSel) Step 3
		Aadd(aAjuste,{Substr(cRegSel,nCnt1,2),AClone(aComp),Iif(cTipFre == "1","E","F")})
	Next nCnt1

	//-- Alteracao realizada para Expresso Aracatuba por estar com LIB e/ou BIN anterior a 06/2006 
	//-- realizado no banco antes de ler a query
	DWB->(dBCommit())			
	
	//-- Faixas da proposta
	If lReajuste
		cQuery := "SELECT DWJ_CDRORI, DWJ_CODPAS, DWJ_ITEM, DWJ_CDRDES, DWJ_PERAJU, DWJ_INTERV, "
      	cQuery += " DWB_CODPAS, DWB_VALATE, DWB_VALMIN, DWB_ITEM, DWB_PONPER,DWB_GRVINT "
	  	cQuery += "  FROM "+RetSqlName("DWJ")+" DWJ "
      	cQuery += " JOIN "+RetSqlName("DWB")+" DWB ON DWB.DWB_FILIAL = DWJ.DWJ_FILIAL "
      	cQuery += "   AND DWB.DWB_FILORI = DWJ.DWJ_FILORI "
      	cQuery += "   AND DWB.DWB_NUMPRO = DWJ.DWJ_NUMPRO "
      	cQuery += "   AND DWB.DWB_CODPAS = DWJ.DWJ_CODPAS " 
      	cQuery += "   AND DWB.DWB_VALATE = DWJ.DWJ_VALATE "
      	cQuery += "   AND DWB.D_E_L_E_T_ = ' ' " 		
      	cQuery += " WHERE DWJ.DWJ_FILIAL = '"+xFilial("DWJ")+"'"
      	cQuery += "   AND DWJ.DWJ_FILORI = '"+cFilOri+"'"
      	cQuery += "   AND DWJ.DWJ_NUMPRO = '"+cNumOri+"'"
      	cQuery += "   AND DWJ.D_E_L_E_T_ = ' ' "
	   	cQuery += " ORDER BY DWJ_CODPAS, DWJ_ITEM"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWB)
		TcSetField(cAliasDWB,"DWB_VALATE","N",TamSX3("DWB_VALATE")[1],TamSX3("DWB_VALATE")[2])
		TcSetField(cAliasDWB,"DWB_VALMIN","N",TamSX3("DWB_VALMIN")[1],TamSX3("DWB_VALMIN")[2])
		TcSetField(cAliasDWB,"DWJ_PERAJU","N",TamSX3("DWJ_PERAJU")[1],TamSX3("DWJ_PERAJU")[2])
		TcSetField(cAliasDWB,"DWJ_INTERV","N",TamSX3("DWJ_INTERV")[1],TamSX3("DWJ_INTERV")[2])
		While (cAliasDWB)->(!Eof())
     		nPerDes := 0
         nPerAcr := 0       		
         If (cAliasDWB)->DWJ_PERAJU < 100
            nPerDes := (100 - (cAliasDWB)->DWJ_PERAJU)
         Else
            nPerAcr := ((cAliasDWB)->DWJ_PERAJU - 100)
         EndiF			
			Aadd(aCompFaixa,{(cAliasDWB)->DWJ_CODPAS,; 
								(cAliasDWB)->DWJ_PERAJU,; 
								(cAliasDWB)->DWB_PONPER,; 
								(cAliasDWB)->DWJ_INTERV,; 
								(cAliasDWB)->DWB_VALMIN,; 
								nPerDes,; 
								nPerAcr,; 
								 0,;                      
								 0,;
								(cAliasDWB)->DWB_GRVINT,;
								0,;
								0,;
								0,;
								(cAliasDWB)->DWJ_ITEM,;
								(cAliasDWB)->DWJ_CDRORI,;
								(cAliasDWB)->DWJ_CDRDES,;
								(cAliasDWB)->DWB_VALATE})			
			(cAliasDWB)->(dbSkip())  
		EndDo
		(cAliasDWB)->( dbCloseArea() ) 	       
	EndIf
	cQuery := "SELECT DWB_CODPAS, DWB_VALATE, DWB_VALAJU, DWB_VALMIN, DWB_ITEM, DWB_PERAJU, DWB_PONPER, DWB_INTERV, DWB_PERDES, DWB_PERACR, DWB_GRVINT "
	cQuery += "  FROM "+RetSqlName("DWB")
	cQuery += " WHERE DWB_FILIAL = '"+xFilial("DWB")+"'"                   	
	cQuery += "   AND DWB_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DWB_NUMPRO = '"+cNumPro+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY DWB_CODPAS,DWB_VALATE"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWB)
	TcSetField(cAliasDWB,"DWB_VALATE","N",TamSX3("DWB_VALATE")[1],TamSX3("DWB_VALATE")[2])
	TcSetField(cAliasDWB,"DWB_VALAJU","N",TamSX3("DWB_VALAJU")[1],TamSX3("DWB_VALAJU")[2])
	TcSetField(cAliasDWB,"DWB_VALMIN","N",TamSX3("DWB_VALMIN")[1],TamSX3("DWB_VALMIN")[2])
	TcSetField(cAliasDWB,"DWB_PERDES","N",TamSX3("DWB_PERDES")[1],TamSX3("DWB_PERDES")[2])
	TcSetField(cAliasDWB,"DWB_PERACR","N",TamSX3("DWB_PERACR")[1],TamSX3("DWB_PERACR")[2])
	TcSetField(cAliasDWB,"DWB_INTERV","N",TamSX3("DWB_INTERV")[1],TamSX3("DWB_INTERV")[2])
	While (cAliasDWB)->(!Eof())
		If (nPos := Ascan(aFaixas,{ | e | e[1] == (cAliasDWB)->DWB_CODPAS })) == 0
			Aadd(aFaixas,{ (cAliasDWB)->DWB_CODPAS, {} } )
			Aadd(aFaixas[Len(aFaixas),2],;
					{(cAliasDWB)->DWB_VALATE,;
					 (cAliasDWB)->DWB_VALAJU,;
					 (cAliasDWB)->DWB_VALMIN,;
					 (cAliasDWB)->DWB_ITEM  ,;
					 (cAliasDWB)->DWB_PERAJU,;
					 (cAliasDWB)->DWB_PONPER,;
					 (cAliasDWB)->DWB_INTERV,;
					 (cAliasDWB)->DWB_PERDES,;										
					 (cAliasDWB)->DWB_PERACR,;
					 (cAliasDWB)->DWB_GRVINT } )
		Else
			Aadd(aFaixas[nPos,2],;
				 {(cAliasDWB)->DWB_VALATE,;
				  (cAliasDWB)->DWB_VALAJU,;
				  (cAliasDWB)->DWB_VALMIN,;
				  (cAliasDWB)->DWB_ITEM  ,;
				  (cAliasDWB)->DWB_PERAJU,;
				  (cAliasDWB)->DWB_PONPER,;
				  (cAliasDWB)->DWB_INTERV,;
				  (cAliasDWB)->DWB_PERDES,;										
				  (cAliasDWB)->DWB_PERACR,;
				  (cAliasDWB)->DWB_GRVINT } )
		EndIf
		(cAliasDWB)->(dbSkip())
	EndDo
	(cAliasDWB)->( dbCloseArea() )	

	//-- Alteracao realizada para Expresso Aracatuba por estar com LIB e/ou BIN anterior a 06/2006 
	//-- realizado no banco antes de ler a query
	DWD->(dBCommit())	

	//-- Excecoes de desconto por regiao
	If lReajuste
		cQuery := "SELECT DWJ_CDRORI, DWJ_CODPAS, DWJ_ITEM, DWJ_CDRDES, DWJ_PERAJU, DWJ_INTERV, DWK_PERMIN, DWK_EXCMIN, DWD_CODREG, DWD_PONPER, DWD_GRVINT "
		cQuery += "  FROM "+RetSqlName("DWJ")+" DWJ "
		cQuery += " LEFT JOIN "+RetSqlName("DWK")+" DWK ON DWK.DWK_FILIAL = DWJ.DWJ_FILIAL "
  		cQuery += "   AND DWK.DWK_FILORI = DWJ.DWJ_FILORI "
      	cQuery += "   AND DWK.DWK_NUMPRO = DWJ.DWJ_NUMPRO "
      	cQuery += "   AND DWK.DWK_CDRORI = DWJ.DWJ_CDRORI "
		If cTipFre == "1" //-- CIF
			cQuery += "   AND DWK.DWK_CDRDES = DWJ.DWJ_CDRDES "			
		Else
			cQuery += "   AND DWK.DWK_CDRDES = DWJ.DWJ_CDRORI "
		EndIf
      	cQuery += "   AND DWK.DWK_CODPAS = DWJ.DWJ_CODPAS "
      	cQuery += "   AND DWK.D_E_L_E_T_ = ' ' "
      	cQuery += " JOIN "+RetSqlName("DWD")+" DWD ON DWD.DWD_FILIAL = DWJ.DWJ_FILIAL "
      	cQuery += "   AND DWD.DWD_FILORI = DWJ.DWJ_FILORI "
      	cQuery += "   AND DWD.DWD_NUMPRO = DWJ.DWJ_NUMPRO "
      	cQuery += "   AND DWD.DWD_CODPAS = DWJ.DWJ_CODPAS "
      	cQuery += "   AND DWD.DWD_CODREG = DWJ.DWJ_CDRDES "  
      	cQuery += "   AND DWD.D_E_L_E_T_ = ' ' " 		
      	cQuery += " WHERE DWJ.DWJ_FILIAL = '"+xFilial("DWJ")+"'"
      	cQuery += "   AND DWJ.DWJ_FILORI = '"+cFilOri+"'"
      	cQuery += "   AND DWJ.DWJ_NUMPRO = '"+cNumOri+"'"
      	cQuery += "   AND DWJ.D_E_L_E_T_ = ' ' "
	   	cQuery += " ORDER BY DWD_CODREG,DWJ_CODPAS, DWJ_ITEM"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWD)
		TcSetField(cAliasDWD,"DWJ_PERAJU","N",TamSX3("DWJ_PERAJU")[1],TamSX3("DWJ_PERAJU")[2])
		TcSetField(cAliasDWD,"DWD_PERDES","N",TamSX3("DWD_PERDES")[1],TamSX3("DWD_PERDES")[2])
		TcSetField(cAliasDWD,"DWD_PERACR","N",TamSX3("DWD_PERACR")[1],TamSX3("DWD_PERACR")[2])
		TcSetField(cAliasDWD,"DWJ_INTERV","N",TamSX3("DWJ_INTERV")[1],TamSX3("DWJ_INTERV")[2])
		TcSetField(cAliasDWD,"DWK_PERMIN","N",TamSX3("DWK_PERMIN")[1],TamSX3("DWK_PERMIN")[2])				
		TcSetField(cAliasDWD,"DWK_EXCMIN","N",TamSX3("DWK_EXCMIN")[1],TamSX3("DWK_EXCMIN")[2])		
		While (cAliasDWD)->(!Eof())
			cRegDWD  := (cAliasDWD)->DWD_CODREG
			aCompAux := {} 
			While (cAliasDWD)->(!Eof()) .And. (cAliasDWD)->DWD_CODREG == cRegDWD
				nPerDes := 0
				nPerAcr := 0
				If (cAliasDWD)->DWJ_PERAJU < 100
					nPerDes := (100 - (cAliasDWD)->DWJ_PERAJU)
				Else
					nPerAcr := ((cAliasDWD)->DWJ_PERAJU - 100)
				EndiF
				nPerMDePri:= 0
				nPerMAcPri:= 0
				nPerMAjPri:= 100
				If (cAliasDWD)->DWK_PERMIN <> 0
					nPerMAjPri:= (cAliasDWD)->DWK_PERMIN
					If nPerMAjPri < 100
						nPerMDePri := (100 - nPerMAjPri)
					Else
						nPerMAcPri := (nPerMAjPri - 100)
					EndIf
				EndIf
				Aadd(aCompAux,{(cAliasDWD)->DWJ_CODPAS,;
									(cAliasDWD)->DWJ_PERAJU,;
									(cAliasDWD)->DWD_PONPER,;
									(cAliasDWD)->DWJ_INTERV,;
									0,;
									nPerDes,;
									nPerAcr,;
									0,;
									(cAliasDWD)->DWK_EXCMIN,;
									(cAliasDWD)->DWD_GRVINT,;
									nPerMDePri,;
									nPerMAcPri,;
									nPerMAjPri,;
									(cAliasDWD)->DWJ_ITEM,;
									(cAliasDWD)->DWJ_CDRORI,;
									(cAliasDWD)->DWJ_CDRDES})
				(cAliasDWD)->(dbSkip())
			EndDo			
			If (nPos := Ascan(aAjuExc,{ | e | e[1] == cRegDWD })) > 0 
			   aAjuExc[nPos,2] := AClone(aCompAux)
			Else
				Aadd(aAjuExc,{cRegDWD,AClone(aCompAux),"R"})                                                                                                      
			EndIf				
		EndDo
		(cAliasDWD)->( dbCloseArea() ) 
   EndIf
   
	cQuery := "SELECT DWD_CODREG, DWD_CODPAS, DWD_PERAJU, DWD_PONPER, DWD_INTERV, DWD_PERDES, DWD_PERACR, DWD_VALMIN, DWD_VALAJU, DWD_GRVINT "
	cQuery += ", DWD_PERMDE, DWD_PERMAC, DWD_PERMAJ"
	cQuery += "  FROM "+RetSqlName("DWD")
	cQuery += " WHERE DWD_FILIAL = '"+xFilial("DWD")+"'"
	cQuery += "   AND DWD_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DWD_NUMPRO = '"+cNumPro+"'"
	cQuery += "   AND D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY DWD_CODREG,DWD_CODPAS"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWD)
	TcSetField(cAliasDWD,"DWD_PERAJU","N",TamSX3("DWD_PERAJU")[1],TamSX3("DWD_PERAJU")[2])
	TcSetField(cAliasDWD,"DWD_PERDES","N",TamSX3("DWD_PERDES")[1],TamSX3("DWD_PERDES")[2])
	TcSetField(cAliasDWD,"DWD_PERACR","N",TamSX3("DWD_PERACR")[1],TamSX3("DWD_PERACR")[2])
	TcSetField(cAliasDWD,"DWD_INTERV","N",TamSX3("DWD_INTERV")[1],TamSX3("DWD_INTERV")[2])
	TcSetField(cAliasDWD,"DWD_VALAJU","N",TamSX3("DWD_VALAJU")[1],TamSX3("DWD_VALAJU")[2])
	TcSetField(cAliasDWD,"DWD_PERMDE","N",TamSX3("DWD_PERMDE")[1],TamSX3("DWD_PERMDE")[2])
	TcSetField(cAliasDWD,"DWD_PERMAC","N",TamSX3("DWD_PERMAC")[1],TamSX3("DWD_PERMAC")[2])	
	TcSetField(cAliasDWD,"DWD_PERMAJ","N",TamSX3("DWD_PERMAJ")[1],TamSX3("DWD_PERMAJ")[2])
	If (cAliasDWD)->(!Eof())
		aAjuste := {}
		While (cAliasDWD)->(!Eof())
			cRegDWD  := (cAliasDWD)->DWD_CODREG
			aCompAux := AClone(aComp)		
			While (cAliasDWD)->(!Eof()) .And. (cAliasDWD)->DWD_CODREG == cRegDWD
				If (cAliasDWD)->DWD_PERDES == 100 //-- Exclui o Componente desta regiao 
					If (nPos := Ascan(aCompAux,{ | e | e[1] == (cAliasDWD)->DWD_CODPAS })) > 0
						aDel(aCompAux,nPos)
						aSize(aCompAux , Len(aCompAux)-1 )
					EndIf
				EndIf       
				If (nPos := Ascan(aCompAux,{ | e | e[1] == (cAliasDWD)->DWD_CODPAS })) > 0
					aCompAux[nPos,AJPERAJU] := (cAliasDWD)->DWD_PERAJU
					aCompAux[nPos,AJPONPER] := (cAliasDWD)->DWD_PONPER
					aCompAux[nPos,AJINTERV] := (cAliasDWD)->DWD_INTERV
					aCompAux[nPos,AJVALMIN] := (cAliasDWD)->DWD_VALMIN
					aCompAux[nPos,AJPERDES] := (cAliasDWD)->DWD_PERDES
					aCompAux[nPos,AJPERACR] := (cAliasDWD)->DWD_PERACR
					aCompAux[nPos,AJVALAJU] := (cAliasDWD)->DWD_VALAJU					
					aCompAux[nPos,AJGRVINT]:= (cAliasDWD)->DWD_GRVINT   
					aCompAux[nPos,AJPERMDE] := (cAliasDWD)->DWD_PERMDE
				 	aCompAux[nPos,AJPERMAC] := (cAliasDWD)->DWD_PERMAC 
				 	aCompAux[nPos,AJPERMAJ] := (cAliasDWD)->DWD_PERMAJ
				EndIf
				(cAliasDWD)->(dbSkip())
			EndDo				
			Aadd(aAjuste,{cRegDWD,AClone(aCompAux),"R"})
		EndDo
	EndIf
	(cAliasDWD)->( dbCloseArea() )

	cCdROri	:= GetMv("MV_CDRORI",,"")
	
	For nCnt1 := 1 To Len(aAjuste)
		If aAjuste[nCnt1,3] == "F" //-- Filial
			cFilAnt := aAjuste[nCnt1,1]
			aCodReg := TmsNivSup(cCdROri)
			If aCodReg == NIL .Or. Empty(aCodReg)
				aCodReg := { cCdROri }
			EndIf
			cRegAju := ""
			For nCnt3 := 1 To Len(aCodReg)
				If !Empty(cRegAju)
					cRegAju += "',"
				EndIf
				cRegAju += "'"+aCodReg[nCnt3]
			Next nCnt3
			If !Empty(cRegAju)
				cRegAju += "'"
			EndIf
			cFilAnt := cFilAtu
		Else
			cRegAju := "'"+aAjuste[nCnt1,1]+"'"
		EndIf
		cCompAju  := ""
		cCompMin  := ""
		For nCnt2 := 1 To Len(aAjuste[nCnt1,2])
			If !Empty(cCompAju)
				cCompAju += "',"			
			EndIf
			cCompAju += "'"+aAjuste[nCnt1,2,nCnt2,AJCODPAS]
			//-- Verifica componente com valor minimo e excessao
			If aAjuste[nCnt1,2,nCnt2,AJVALMIN] > 0 .Or. aAjuste[nCnt1,2,nCnt2,AJEXCMIN] > 0
				If !(aAjuste[nCnt1,2,nCnt2,1] $ cCompMin)
					If !Empty(cCompMin)
						cCompMin += "',"			
					EndIf
					cCompMin += "'"+aAjuste[nCnt1,2,nCnt2,AJCODPAS]
				EndIf
			EndIf			
		Next		
		If !Empty(cCompAju)
			cCompAju += "'"
		EndIf		
		
		//-- Retorna o valor minimo da regiao
		For n1Cnt := 1 To Len(aDesEst)
			For n2Cnt := 1 To Len(aDesEst[n1Cnt,2])
				If aDesEst[n1Cnt,2,n2Cnt,Ascan(aDesEst[n1Cnt,3],{|x| x[2]="DWD_VALMIN"})] > 0
					If !(aDesEst[n1Cnt,1] $ cCompMin)
						If !Empty(cCompMin)
							cCompMin += "',"			
						EndIf
						cCompMin += "'"+aDesEst[n1Cnt,1]
					EndIf
				EndIf
			Next n2Cnt
		Next n1Cnt

		If !Empty(cCompMin)
			cCompMin += "'"
		EndIf		
		
		RestArea(aArea)
		
		For nCnt4 := 1 To nQuery
			aDadosDWI := {}
			
			//-- Recupera dados em (DTO e DT1)
		
			cQuery := "SELECT * FROM ( "
			cQuery += "SELECT DT1_TABFRE TABFRE, DT1_TIPTAB TIPTAB, DT1_CDRORI CDRORI, "+Iif(nCnt4 == 2,"DWL_CDRDES CDRDES","DT1_CDRDES CDRDES")+", DT1_CODPRO CODPRO, DT1_ITEM ITEM, DT1_CODPAS CODPAS, DT1_VALATE VALATE, DT1_FATPES FATPES, DT1_VALOR VALOR, DT1_INTERV INTERV "
			cQuery += ", 0 TAXEMB "
			cQuery += "  FROM "
			cQuery += RetSqlName("DT1")+" DT1, "
			If DW7->DW7_TIPPRC == "1" //-- Praça a Praça
				cQuery += RetSqlName("DUY")+" DUY "
			Else			
				//-- Capital/Interior Padrão e Capital/Interior
				cQuery += RetSqlName("DUY")+" DUY, "
				If nCnt4 == 1
					cQuery += RetSqlName("DWM")+" DWM  "
				Else
					cQuery += RetSqlName("DWL")+" DWL  "
				EndIf
			EndIf			
			cQuery += " WHERE  DUY.DUY_FILIAL  = '"+xFilial("DUY")+"' "
			If aAjuste[nCnt1,3] == "E" //-- Estado
				cQuery += "AND  DUY.DUY_EST     = "+cRegAju
			Else //-- Filial ou Regiao 
				cQuery += "AND  DUY.DUY_GRPVEN IN ("+cRegAju+")"
			EndIf
			cQuery += " AND NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWM")+" DWM2"
			cQuery += "                   WHERE DWM2.DWM_FILIAL = '"+xFilial("DWM")+"'"
			cQuery += "                     AND DWM2.DWM_CODREG = DUY_GRPVEN"          
			cQuery += "                     AND (DWM2.DWM_TIPTRA  = ' ' OR DWM2.DWM_TIPTRA = '"+DW7->DW7_TIPTRA+"') "
			If DW7->DW7_TIPPRC == StrZero(1,Len(DW7->DW7_TIPPRC)) //-- Praca a Praca
				cQuery += "                  AND DWM2.DWM_PROPCA = '2'"
			ElseIf DW7->DW7_TIPPRC == StrZero(2,Len(DW7->DW7_TIPPRC)) //-- Capital Interior Padrao
				cQuery += "                  AND DWM2.DWM_PROCPP = '2'"
			ElseIf DW7->DW7_TIPPRC == StrZero(3,Len(DW7->DW7_TIPPRC)) //-- So Capital Interior
				cQuery += "                  AND DWM2.DWM_PROCPI = '2'"
			EndIf
			cQuery += "                     AND DWM2.D_E_L_E_T_ = ' ')"
			cQuery += "   AND  DUY.D_E_L_E_T_  = ' '"
		  	If DW7->DW7_TIPPRC <> "1" .And. cTipFre == "1" //-- Capital/Interior Padrão e Capital/Interior (CIF)
				If nCnt4 == 1
					cQuery += " AND  DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND (DWM.DWM_CODREG  = DUY_GRPVEN OR DWM.DWM_EST = DUY_GRPVEN) "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+DW7->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
					cQuery += " AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWL")+" DWL "
					cQuery += "                    WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += "                      AND DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += "                      AND DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += "                      AND DWL.D_E_L_E_T_  = ' ' )" 
				Else
					cQuery += " AND  DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += " AND  DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += " AND  DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += " AND  DWL.D_E_L_E_T_  = ' '"
				EndIf
			EndIf
			cQuery += "   AND  DT1.DT1_FILIAL  = '"+xFilial("DT1")+"'"
			cQuery += "   AND  DT1.DT1_TABFRE  = '"+M->DW7_TABFRE+"'"
			cQuery += "   AND  DT1.DT1_TIPTAB  = '"+M->DW7_TIPTAB+"'"
			If cTipFre == "1" //-- CIF
				cQuery += "AND  DT1.DT1_CDRORI IN ("+cRegOri+") "
			   If DW7->DW7_TIPPRC == "1" //-- Praca a Praca
					cQuery += " AND  DT1.DT1_CDRDES  = DUY_GRPVEN "
				Else					
			   	If nCnt4 == 1
						cQuery += " AND  DT1.DT1_CDRDES  = DUY_GRPVEN "
					Else
						cQuery += " AND  DT1.DT1_CDRDES  = DWL_CDRBAS "
					EndIf					
				EndIf				
			Else
				cQuery += "AND  DT1.DT1_CDRORI  = DUY_GRPVEN "
				cQuery += "AND  DT1.DT1_CDRDES IN ("+cRegDes+") "
			EndIf
			If !Empty(cCodPro)
				cQuery += " "
				cQuery += "AND (DT1.DT1_CODPRO  = '"+cCodPro+"' OR DT1.DT1_CODPRO = ' ')"
			EndIf				
			cQuery += "   AND  DT1.DT1_CODPAS IN ("+cCompAju+")"
			cQuery += "   AND  DT1.D_E_L_E_T_  = ' '"
			cQuery += " UNION ALL "
			cQuery += "SELECT DTG_TABFRE TABFRE, DTG_TIPTAB TIPTAB, DT0_CDRORI CDRORI, "+Iif(nCnt4 == 2,"DWL_CDRDES CDRDES","DT0_CDRDES CDRDES")+", DT0_CODPRO CODPRO, DTG_ITEM ITEM, DTG_CODPAS CODPAS, DTG_VALATE VALATE, DTG_FATPES FATPES, DTG_VALOR VALOR, DTG_INTERV INTERV"
			cQuery += ", DTG_TAXEMB TAXEMB"
			cQuery += "  FROM "
			cQuery += RetSqlName("DT0")+" DT0, "
			cQuery += RetSqlName("DTG")+" DTG, "
			If DW7->DW7_TIPPRC == "1" //-- Praça a Praça
				cQuery += RetSqlName("DUY")+" DUY "
			Else			
				//-- Capital/Interior Padrão e Capital/Interior
				cQuery += RetSqlName("DUY")+" DUY, "
				If nCnt4 == 1
					cQuery += RetSqlName("DWM")+" DWM  "
				Else
					cQuery += RetSqlName("DWL")+" DWL  "
				EndIf
			EndIf			
			cQuery += " WHERE  DUY.DUY_FILIAL  = '"+xFilial("DUY")+"' "
			If aAjuste[nCnt1,3] == "E" //-- Estado
				cQuery += "AND  DUY.DUY_EST     = "+cRegAju
			Else //-- Filial ou Regiao
				cQuery += "AND  DUY.DUY_GRPVEN IN ("+cRegAju+")"
			EndIf
			cQuery += " AND NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWM")+" DWM2"
			cQuery += "                   WHERE DWM2.DWM_FILIAL = '"+xFilial("DWM")+"'"
			cQuery += "                     AND DWM2.DWM_CODREG = DUY_GRPVEN"
			cQuery += "                     AND (DWM2.DWM_TIPTRA  = ' ' OR DWM2.DWM_TIPTRA = '"+DW7->DW7_TIPTRA+"') "			
			If DW7->DW7_TIPPRC == StrZero(1,Len(DW7->DW7_TIPPRC)) //-- Praca a Praca
				cQuery += "                  AND DWM2.DWM_PROPCA = '2'"
			ElseIf DW7->DW7_TIPPRC == StrZero(2,Len(DW7->DW7_TIPPRC)) //-- Capital Interior Padrao
				cQuery += "                  AND DWM2.DWM_PROCPP = '2'"
			ElseIf DW7->DW7_TIPPRC == StrZero(3,Len(DW7->DW7_TIPPRC)) //-- So Capital Interior
				cQuery += "                  AND DWM2.DWM_PROCPI = '2'"
			EndIf
			cQuery += "                     AND DWM2.D_E_L_E_T_ = ' ')"
			cQuery += "   AND  DUY.D_E_L_E_T_  = ' '"
			If DW7->DW7_TIPPRC <> "1" .And. cTipFre == "1" //-- Capital/Interior Padrão e Capital/Interior (CIF)
				If nCnt4 == 1
					cQuery += " AND  DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND (DWM.DWM_CODREG  = DUY_GRPVEN OR DWM.DWM_EST = DUY_GRPVEN ) "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+DW7->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
					cQuery += " AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWL")+" DWL "
					cQuery += "                    WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += "                      AND DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += "                      AND DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += "                      AND DWL.D_E_L_E_T_  = ' ' )" 
				Else
					cQuery += " AND  DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += " AND  DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += " AND  DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += " AND  DWL.D_E_L_E_T_  = ' '"
				EndIf				
			EndIf
			cQuery += "   AND  DT0.DT0_FILIAL  = '"+xFilial("DT0")+"'"
			cQuery += "   AND  DT0.DT0_TABFRE  = '"+M->DW7_TABFRE+"' "
			cQuery += "   AND  DT0.DT0_TIPTAB  = '"+M->DW7_TIPTAB+"' "
			If cTipFre == "1" //-- CIF
				cQuery += "AND  DT0.DT0_CDRORI IN ("+cRegOri+") "
			   If DW7->DW7_TIPPRC == "1" //-- Praca a Praca
					cQuery += " AND  DT0.DT0_CDRDES  = DUY_GRPVEN "
				Else					
			   	If nCnt4 == 1
						cQuery += " AND  DT0.DT0_CDRDES  = DUY_GRPVEN "
					Else
						cQuery += " AND  DT0.DT0_CDRDES  = DWL_CDRBAS "
					EndIf					
				EndIf				
			Else
				cQuery += "AND  DT0.DT0_CDRORI  = DUY_GRPVEN "
				cQuery += "AND  DT0.DT0_CDRDES  = '"+cCdrDes+"'"
			EndIf
			If !Empty(cCodPro)
				cQuery += " "
				cQuery += "AND (DT0.DT0_CODPRO  = '"+cCodPro+"' OR DT0.DT0_CODPRO = ' ')"
			EndIf				
			cQuery += "   AND  DT0.DT0_TABTAR <> ' '"
			cQuery += "   AND  DT0.D_E_L_E_T_  = ' '"
		   cQuery += "   AND  DTG.DTG_FILIAL  = '"+xFilial("DTG")+"'"
		   cQuery += "   AND  DTG.DTG_TABFRE  = DT0_TABFRE"
		   cQuery += "   AND  DTG.DTG_TIPTAB  = DT0_TIPTAB"
		   cQuery += "   AND  DTG.DTG_TABTAR  = DT0_TABTAR"
			cQuery += "   AND  DTG.DTG_CODPAS IN ("+cCompAju+")"
		   cQuery += "   AND  DTG.D_E_L_E_T_  = ' ' ) AJUCLI "
		   cQuery += "  ORDER BY CDRORI,CDRDES,CODPRO,CODPAS,ITEM"
			cQuery := ChangeQuery(cQuery)                         			
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
			TcSetField(cAliasQry,"VALATE","N",TamSX3("DT1_VALATE")[1],TamSX3("DT1_VALATE")[2])
			TcSetField(cAliasQry,"FATPES","N",TamSX3("DT1_FATPES")[1],TamSX3("DT1_FATPES")[2])
			TcSetField(cAliasQry,"VALOR" ,"N",TamSX3("DT1_VALOR" )[1],TamSX3("DT1_VALOR" )[2])
			TcSetField(cAliasQry,"INTERV","N",TamSX3("DT1_INTERV")[1],TamSX3("DT1_INTERV")[2])
			TcSetField(cAliasQry,"TAXEMB","N",TamSX3("DTG_TAXEMB")[1],TamSX3("DTG_TAXEMB")[2])
         
			If (cAliasQry)->(Eof())
				(cAliasQry)->(dbCloseArea())
			Else
				While (cAliasQry)->(!Eof())
				
					If cTipFre == "1" //-- CIF
						cCodReg := (cAliasQry)->CDRDES
					Else
						cCodReg := (cAliasQry)->CDRORI
					EndIf						
					
					If lTMW10FPB .And. lProBrc
						lOk := ExecBlock("TMW10FPB",.F.,.F.,{ (cAliasQry)->CODPAS, cTipFre, cCodReg })
						If ValType(lOk) <> "L"
							lOk := .T.
						EndIf
						If !lOk
							(cAliasQry)->(dbSkip())
							Loop
						EndIf								
					EndIf
				
					cChave    := (cAliasQry)->(CDRORI+CDRDES+CODPRO+CODPAS)
					aFxMin    := {}
					aFxAju    := {}
					nFxAjuAnt := 0
					nFxMinAnt := 0
					
					While (cAliasQry)->(!Eof()) .And. (cAliasQry)->(CDRORI+CDRDES+CODPRO+CODPAS) == cChave
						nPerAju    := 0
						nInterv    := 0
						lPonPer    := .F.
						nPerDes    := 0
						nPerAcr    := 0
						nPerAjuPri := 0
						nPerDesPri := 0
						nPerAcrPri := 0 
						nValAjuPri := 0
						nValAju    := 0
						lGrvInt	  := .F.
						
						//-- Tratamento de desconto         
						If (nPos2  := Ascan(aAjuste[nCnt1,2],{ | e | e[1] == (cAliasQry)->CODPAS })) > 0
							nPerAju := aAjuste[nCnt1,2,nPos2,AJPERAJU]
							nInterv := aAjuste[nCnt1,2,nPos2,AJINTERV]
							nPerDes := aAjuste[nCnt1,2,nPos2,AJPERDES]
							nPerAcr := aAjuste[nCnt1,2,nPos2,AJPERACR]
							nValAju := aAjuste[nCnt1,2,nPos2,AJVALAJU]
							If aAjuste[nCnt1,2,nPos2,AJPONPER] == "1"
								lPonPer := .T.
							EndIf							           
							lGrvInt := (aAjuste[nCnt1,2,nPos2,AJGRVINT] == StrZero(1,Len(DWA->DWA_GRVINT)))
							If lReajuste                
								If (nPos := Ascan(aAjuExc,{ | e | e[1] == cCodReg })) > 0 ;
								 					.And. (nPos2 := Ascan(aAjuExc[nPos,2],{ | e | e[AJCDRORI] == (cAliasQry)->CDRORI ;
								 					.And. e[AJCDRDES] == (cAliasQry)->CDRDES ;
												   .And. e[AJCODPAS] == (cAliasQry)->CODPAS ;
												   .And. e[AJITEM] == (cAliasQry)->ITEM })) > 0
								   //-- Proposta em Branco
									nPerAjuPri := aAjuExc[nPos,2,nPos2,AJPERAJU]
									nPerDesPri := aAjuExc[nPos,2,nPos2,AJPERDES]
									nPerAcrPri := aAjuExc[nPos,2,nPos2,AJPERACR]
								ElseIf (nPos2 := Ascan(aCompPri,{ | e | e[AJCDRORI] == (cAliasQry)->CDRORI ;
												 .And. e[AJCDRDES] == (cAliasQry)->CDRDES;
												 .And. e[AJCODPAS] == (cAliasQry)->CODPAS ;
												 .And. e[AJITEM] == (cAliasQry)->ITEM })) > 0
								   //-- Proposta Normal								
									nPerAjuPri := aCompPri[nPos2,AJPERAJU]
									nPerDesPri := aCompPri[nPos2,AJPERDES]
									nPerAcrPri := aCompPri[nPos2,AJPERACR]      
								EndIf
							EndIf
						EndIf
						
						If !lGrvInt
							nInterv := (cAliasQry)->INTERV
						EndIf						
	
						nPrcAtu := (cAliasQry)->VALOR
						nTaxEmb := (cAliasQry)->TAXEMB  
						
						If !lTaxEmb 
							//-- Se nao for taxa embutida, diminui a taxa do preco
							nPrcAtu := nPrcAtu - nTaxEmb 
						EndIf
						nPrcAtuRea := nPrcAtu
						//-- Tratamento para proposta de reajuste						
						If lReajuste
							nPerAjuPri := ((nPrcAtu * (nPerAjuPri / 100)) / (cAliasQry)->VALOR)
							nPrcAtu := nPrcAtu * nPerAjuPri
						EndIf						
						//-- Tratamento para o valor digitado
						lValAju:= .F.
						If nValAju > 0 .And. !lReajuste        
							lValAju:= .T.
						EndIf
							
						//-- Tratamento para ponto percentual
						If lPonPer .And. !lValAju
							If nPerDes > 0
								nPerAju := ((nPrcAtu - nPerDes) / nPrcAtuRea) * 100
							ElseIf nPerAcr > 0
								nPerAju := ((nPrcAtu + nPerAcr) / nPrcAtuRea) * 100
							Else
								nPerAju := Iif(lReajuste,(nPerAjuPri * 100),100)
							EndIf
						Else 
							nValOri := (cAliasQry)->VALOR
							If nCnt4 == 2   
								cQuery :=" SELECT * FROM ( "
								cQuery +="  SELECT DT1_VALOR VALOR "
								cQuery +="    FROM "+RetSqlName("DT1")+" DT1 "
								cQuery +="    WHERE DT1.DT1_FILIAL = '"+xFilial("DT1")+"'"
								cQuery +="      AND DT1.DT1_TABFRE = '"+(cAliasQry)->TABFRE +"'" 
								cQuery +="      AND DT1.DT1_TIPTAB = '"+(cAliasQry)->TIPTAB +"'" 
								cQuery +="      AND DT1.DT1_CDRORI = '"+(cAliasQry)->CDRORI +"'" 
	  							If lReajuste .And. cTipFre == "1" .And. DW7->DW7_TIPPRC <> "1" //-- Praca a Praca									
									cQuery +="   AND DT1.DT1_CDRDES = (SELECT DWL.DWL_CDRBAS FROM " +RetSqlName("DWL")+" DWL"  
									cQuery += "  WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
									cQuery +="   AND DWL.DWL_CDRORI = '"+(cAliasQry)->CDRORI +"'"   
									cQuery +="   AND DWL.DWL_CDRDES = '"+(cAliasQry)->CDRDES+"'" 
									cQuery +="   AND DWL.D_E_L_E_T_ = ' ')" 
								Else
									cQuery +="   AND DT1.DT1_CDRDES = '"+(cAliasQry)->CDRDES +"'"
								EndIF	
								cQuery +="      AND DT1.DT1_ITEM   = '"+(cAliasQry)->ITEM   +"'"
								cQuery +="      AND DT1.DT1_CODPRO = '"+(cAliasQry)->CODPRO +"'"
								cQuery +="      AND DT1.DT1_CODPAS = '"+(cAliasQry)->CODPAS +"'"
								cQuery +="      AND DT1.D_E_L_E_T_ = ' '" 
								cQuery +="UNION ALL 
								cQuery +="SELECT DTG_VALOR VALOR 
								cQuery +="  FROM "+RetSqlName("DT0")+" DT0 ,"+RetSqlName("DTG")+" DTG "
								cQuery +="  WHERE DT0.DT0_FILIAL = '"+xFilial("DT0")+"'"
								cQuery +="    AND DT0.DT0_TABFRE = '"+(cAliasQry)->TABFRE+"'" 
								cQuery +="    AND DT0.DT0_TIPTAB = '"+(cAliasQry)->TIPTAB+"'" 
								cQuery +="    AND DT0.DT0_CDRORI = '"+(cAliasQry)->CDRORI+"'" 
	  							If lReajuste .And. cTipFre == "1" .And. DW7->DW7_TIPPRC <> "1" //-- Praca a Praca									
									cQuery +="   AND DT0.DT0_CDRDES  = (SELECT DWL.DWL_CDRBAS FROM " +RetSqlName("DWL")+" DWL"  
									cQuery += "  WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
									cQuery +="   AND DWL.DWL_CDRORI = '"+(cAliasQry)->CDRORI +"'"   
									cQuery +="   AND DWL.DWL_CDRDES = '"+(cAliasQry)->CDRDES+"'" 
									cQuery +="   AND DWL.D_E_L_E_T_ = ' ')" 
								Else
							  		cQuery +="    AND DT0.DT0_CDRDES = '"+(cAliasQry)->CDRDES+"'" 
							  	EndIf	
								cQuery +="    AND DT0.DT0_CODPRO = '"+(cAliasQry)->CODPRO+"'" 
								cQuery +="    AND DT0.DT0_TABTAR <> ' ' " 
								cQuery +="    AND DT0.D_E_L_E_T_ = ' ' "
								cQuery +="    AND DTG.DTG_FILIAL = '"+xFilial("DTG")+"'"
								cQuery +="    AND DTG.DTG_TABFRE = DT0_TABFRE "
								cQuery +="    AND DTG.DTG_TIPTAB = DT0_TIPTAB "
								cQuery +="    AND DTG.DTG_TABTAR = DT0_TABTAR "
								cQuery +="    AND DTG.DTG_CODPAS = '"+(cAliasQry)->CODPAS+"'" 
								cQuery +="    AND DTG.DTG_ITEM   = '"+(cAliasQry)->ITEM+"'" 
								cQuery +="    AND DTG.D_E_L_E_T_ = ' ' ) AJUCLI 								    								    
								cQuery := ChangeQuery(cQuery)
								dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDT1,.T.,.T.)
								TcSetField(cAliasDT1,"VALOR" ,"N",TamSX3("DT1_VALOR" )[1],TamSX3("DT1_VALOR" )[2])
								If !(cAliasDT1)->(Eof())
									nValOri := (cAliasDT1)->VALOR	
								EndIf
								(cAliasDT1)->(dbCloseArea())
							EndIf

							If lValAju  
								//-- Tratamento para o valor digitado      
								nPerAju:= 0
					   	  		If !lTaxEmb 
									//-- Se nao for taxa embutida, diminui a taxa do preco
									nValOri:= nValOri - nTaxEmb 
								EndIf
								If !lReajuste
									nPerAju := ((nValAju * 100) / nValOri)  
								EndIf          
							Else
								//-- Calcula novo percentual de ajuste sem a taxa embutida
								nPerAju := ((nPrcAtu * (nPerAju / 100)) / nValOri) * 100  
							EndIf						
						EndIf
							//-- Retorna a faixa maxima de desconto (Percentual Ajuste) informada na politica comercial.
						TMSAW10Des((cAliasQry)->CODPAS,nPerAju,cCodReg,,,,.F.,@cFaixaMax)
						//-- Tratamento das faixas que permitem ajustes.
						If (nPos := Ascan(aFxDeAte,{ | e | e[1] == (cAliasQry)->CODPAS })) > 0 .And. ;
							(cAliasQry)->ITEM >= aFxDeAte[nPos,2] .And. (cAliasQry)->ITEM <= aFxDeAte[nPos,3]
							If Val((cAliasQry)->ITEM) > Val(cFaixaMax) .And. Val(cFaixaMax) <> 0
								nPerAju := 100
							EndIf
						Else
							nPerAju := 100    
						EndIf
					 
						//-- Tratamento das faixas da proposta
						If (nPos  := Ascan(aFaixas ,{ | e | e[1] == (cAliasQry)->CODPAS })) > 0          
							For nCnt2 := 1 To Len(aFaixas[nPos,2])	                                        							
								nFxMin := aFaixas[nPos,2,nCnt2,3] 
								nFxAju := aFaixas[nPos,2,nCnt2,1] 
							   If aFaixas[nPos,2,nCnt2,10] == StrZero(1,Len(DWA->DWA_GRVINT)) //lGrvInt
								   nInterv := aFaixas[nPos,2,nCnt2,7] 	 
								EndIf   
								If nFxMin > nFxMinAnt .And. nFxMin <= (cAliasQry)->VALATE  								
									Aadd(aFxMin, { (cAliasQry)->ITEM, nFxMin, nPrcAtuRea,       0, nInterv, nFxAju,  (cAliasQry)->CDRORI, (cAliasQry)->CDRDES, (cAliasQry)->CODPRO, (cAliasQry)->CODPAS, Iif(!lTaxEmb,(cAliasQry)->TAXEMB,0),Iif(lReajuste,nPrcAtu,0)})
								ElseIf ( nFxAju > nFxAjuAnt .And. nFxAju <= (cAliasQry)->VALATE ) .Or. ( nCnt2 == Len(aFaixas[nPos,2])	 .And. nFxAju > 0 .And. nFxAju <= (cAliasQry)->VALATE )
									//-- Se valor fixo, calcula o novo percentual de ajuste
									If aFaixas[nPos,2,nCnt2,2] > 0  
										nPerAju := (aFaixas[nPos,2,nCnt2,2] / nPrcAtuRea) * 100
									Else
										//-- Se Ponto Percentual, calcula o novo percentual de ajuste
									  	If lPonPer
									  		If aFaixas[nPos,2,nCnt2,8] > 0
												nPerAju := ((nPrcAtuRea - aFaixas[nPos,2,nCnt2,8]) / nPrcAtuRea) * 100
									  		ElseIf aFaixas[nPos,2,nCnt2,9] > 0
												nPerAju := ((nPrcAtuRea + aFaixas[nPos,2,nCnt2,9]) / nPrcAtuRea) * 100
									 		EndIf
										Else
											//-- Se Porcentagem, assume o novo percentual de ajuste
											If aFaixas[nPos,2,nCnt2,5] <> 100
												If !lTaxEmb
													nPerAju := (((nPrcAtuRea *(aFaixas[nPos,2,nCnt2,5]/100))/ (cAliasQry)->VALOR))*100
												Else	
											  		nPerAju := aFaixas[nPos,2,nCnt2,5]	 						
											  	EndIf	
											EndIf
									  	EndIf
									EndIf								
									//-- Tratamento para proposta de reajuste						
									If lReajuste                
										If (nPos3 := Ascan(aCompFaixa,{ | e | e[AJCDRORI] == (cAliasQry)->CDRORI ;
														 .And. e[AJCDRDES] == (cAliasQry)->CDRDES;
														 .And. e[AJCODPAS] == (cAliasQry)->CODPAS ;
														 .And. e[AJVALATE] == nFxAju })) > 0														 
											nPerAjuPri := aCompFaixa[nPos3,AJPERAJU]
											nPerDesPri := aCompFaixa[nPos3,AJPERDES]
											nPerAcrPri := aCompFaixa[nPos3,AJPERACR]      
											nPerAjuPri := ((nPrcAtuRea * (nPerAjuPri / 100)) / nPrcAtuRea)
											If !lValAju	     
												//Gera o novo percentual    
												nPerAju    := (((nPrcAtuRea * nPerAjuPri) * (nPerAju / 100)) / nPrcAtuRea) * 100
											EndIf	
										EndIf
									EndIf
									
									If	M->DW7_TIPFRE == StrZero(2,Len(DW5->DW5_TIPFRE)) //-- FOB
										If lValAju .And. Len(aFxMin) > 0
											nPerAju	:= (nValAju * 100)/ nPrcAtuRea
										EndIf
									EndIf	
									
									If (Len(aFxAju) < Len(aFaixas[nPos,2]))                   
										Aadd(aFxAju, { (cAliasQry)->ITEM , nFxAju, nPrcAtuRea, nPerAju, nInterv, nFxAju, (cAliasQry)->CDRORI, (cAliasQry)->CDRDES, (cAliasQry)->CODPRO, (cAliasQry)->CODPAS, Iif(!lTaxEmb,(cAliasQry)->TAXEMB,0)})										
									EndIf
								EndIf
							Next nCnt2
							nFxAjuAnt := (cAliasQry)->VALATE
							nFxMinAnt := (cAliasQry)->VALATE
						Else
							If DWJ->(!DbSeek(xFilial("DWJ")+cFilOri+cNumPro+(cAliasQry)->CDRORI+(cAliasQry)->CDRDES+(cAliasQry)->CODPRO+cServic+(cAliasQry)->CODPAS+(cAliasQry)->ITEM))
								RecLock("DWJ",.T.)
								DWJ->DWJ_FILIAL := xFilial("DWJ")
								DWJ->DWJ_FILORI := cFilOri
								DWJ->DWJ_NUMPRO := cNumPro      
								DWJ->DWJ_CDRORI := (cAliasQry)->CDRORI
								DWJ->DWJ_CDRDES := (cAliasQry)->CDRDES
								DWJ->DWJ_CODPRO := (cAliasQry)->CODPRO
								DWJ->DWJ_SERVIC := cServic
								DWJ->DWJ_CODPAS := (cAliasQry)->CODPAS
								DWJ->DWJ_ITEM   := (cAliasQry)->ITEM
								DWJ->DWJ_VALATE := (cAliasQry)->VALATE
								DWJ->DWJ_FATPES := (cAliasQry)->FATPES
								DWJ->DWJ_PERAJU := nPerAju
								DWJ->DWJ_INTERV := nInterv
								DWJ->DWJ_RGOTAB := (cAliasQry)->CDRORI
								DWJ->DWJ_RGDTAB := (cAliasQry)->CDRDES
								DWJ->DWJ_PRDTAB := (cAliasQry)->CODPRO
								If lTMSItCt
									DWJ->DWJ_CNEGCT:= cNegct
								EndIf
								MsUnLock()
								nQtdAju ++
								//-- Armazena dados para gravacao do DWI
								If Ascan(aDadosDWI,{ | e | e[1]+e[2]+e[3]+e[4]+e[5]+e[6] == cFilOri+cNumPro+(cAliasQry)->(CDRORI+CDRDES+CODPRO)+cServic }) == 0
									Aadd(aDadosDWI,{ cFilOri,cNumPro,(cAliasQry)->CDRORI,(cAliasQry)->CDRDES,(cAliasQry)->CODPRO,cServic,Iif(lTMSItCt,cNegct,'') })
								EndIf
							EndIf
						EndIf					
						(cAliasQry)->(dbSkip())
					EndDo
					For nCnt3 := 1 To Len(aFxMin)
						If (nPos := Ascan(aFxAju, { | e | e[2] == aFxMin[nCnt3,6] })) > 0
							//-- Calcula o novo preco a partir do ajuste
							nPrcAtuAju := (aFxAju[nPos,3] * aFxAju[nPos,4]) / 100
							//-- Aplica a fracao
							If aFxAju[nPos,5] > 0
								If lReajuste .And. lValAju
									nValAju := (aFxAju[nPos,4]  * aFxMin[nCnt3,12]) / 100
								Else	
									nValAju := (nPrcAtuAju / aFxAju[nPos,5]) * aFxMin[nCnt3,2]
								EndIf
							Else
								nValAju :=  nPrcAtuAju 
							EndIf
							//-- Caso nao exista taxa embutida na faixa
							//-- soma a taxa embutida novamente no componente minimo
							If !lTaxEmb .And. Empty(aFxAju[nPos,11])
								aFxMin[nCnt3,3] += aFxMin[nCnt3,11]
							EndIf
							aFxMin[nCnt3,4] := (nValAju / aFxMin[nCnt3,3]) * 100
							//-- Grava o valor do ajuste para as faixas do frete minimo
							If DWJ->(!DbSeek(xFilial("DWJ")+cFilOri+cNumPro+aFxMin[nCnt3,7]+aFxMin[nCnt3,8]+aFxMin[nCnt3,9]+cServic+aFxMin[nCnt3,10]+aFxMin[nCnt3,1]))
								RecLock("DWJ",.T.)
								DWJ->DWJ_FILIAL := xFilial("DWJ")
								DWJ->DWJ_FILORI := cFilOri
								DWJ->DWJ_NUMPRO := cNumPro
								DWJ->DWJ_CDRORI := aFxMin[nCnt3,07]
								DWJ->DWJ_CDRDES := aFxMin[nCnt3,08]
								DWJ->DWJ_CODPRO := aFxMin[nCnt3,09]
								DWJ->DWJ_SERVIC := cServic
								DWJ->DWJ_CODPAS := aFxMin[nCnt3,10]
								DWJ->DWJ_ITEM   := aFxMin[nCnt3,01]								
								DWJ->DWJ_VALATE := aFxMin[nCnt3,02]
								DWJ->DWJ_FATPES := aFxMin[nCnt3,02]
								DWJ->DWJ_PERAJU := aFxMin[nCnt3,04]
								DWJ->DWJ_INTERV := aFxMin[nCnt3,05]
								DWJ->DWJ_RGOTAB := aFxMin[nCnt3,07]
								DWJ->DWJ_RGDTAB := aFxMin[nCnt3,08]
								DWJ->DWJ_PRDTAB := aFxMin[nCnt3,09]
								If lTMSItCt
									DWJ->DWJ_CNEGCT:= cNegct
								EndIf								
								MsUnLock()
								nQtdAju ++
								//-- Armazena dados para gravacao do DWI
								If Ascan(aDadosDWI,{ | e | e[1]+e[2]+e[3]+e[4]+e[5]+e[6] == cFilOri+cNumPro+aFxMin[nCnt3,7]+aFxMin[nCnt3,8]+aFxMin[nCnt3,9]+cServic }) == 0
									Aadd(aDadosDWI,{ cFilOri,cNumPro,aFxMin[nCnt3,7],aFxMin[nCnt3,8],aFxMin[nCnt3,9],cServic,Iif(lTMSItCt,cNegct,'') })
								EndIf
							EndIf
						EndIf
					Next nCnt3
					For nCnt3 := 1 To Len(aFxAju)
						If DWJ->(!DbSeek(xFilial("DWJ")+cFilOri+cNumPro+aFxAju[nCnt3,7]+aFxAju[nCnt3,8]+aFxAju[nCnt3,9]+cServic+aFxAju[nCnt3,10]+aFxAju[nCnt3,1]))
							RecLock("DWJ",.T.)
							DWJ->DWJ_FILIAL := xFilial("DWJ")
							DWJ->DWJ_FILORI := cFilOri
							DWJ->DWJ_NUMPRO := cNumPro
							DWJ->DWJ_CDRORI := aFxAju[nCnt3,07]
							DWJ->DWJ_CDRDES := aFxAju[nCnt3,08]
							DWJ->DWJ_CODPRO := aFxAju[nCnt3,09]
							DWJ->DWJ_SERVIC := cServic
							DWJ->DWJ_CODPAS := aFxAju[nCnt3,10]
							DWJ->DWJ_ITEM   := aFxAju[nCnt3,01]							
							DWJ->DWJ_VALATE := aFxAju[nCnt3,02]
							DWJ->DWJ_FATPES := aFxAju[nCnt3,02]
							DWJ->DWJ_PERAJU := aFxAju[nCnt3,04]
							DWJ->DWJ_INTERV := aFxAju[nCnt3,05]
							DWJ->DWJ_RGOTAB := aFxAju[nCnt3,07]
							DWJ->DWJ_RGDTAB := aFxAju[nCnt3,08]
							DWJ->DWJ_PRDTAB := aFxAju[nCnt3,09]
							If lTMSItCt
								DWJ->DWJ_CNEGCT:= cNegct
							EndIf
							 
							MsUnLock()
							nQtdAju ++
							//-- Armazena dados para gravacao do DWI
							If Ascan(aDadosDWI,{ | e | e[1]+e[2]+e[3]+e[4]+e[5]+e[6] == cFilOri+cNumPro+aFxAju[nCnt3,7]+aFxAju[nCnt3,8]+aFxAju[nCnt3,9]+cServic }) == 0
								Aadd(aDadosDWI,{ cFilOri,cNumPro,aFxAju[nCnt3,7],aFxAju[nCnt3,8],aFxAju[nCnt3,9],cServic,Iif(lTMSItCt,cNegct,'') })
							EndIf
						EndIf
					Next nCnt3																	
				EndDo				
				//-- Gravacao do DWI
				For nCnt3 := 1 To Len(aDadosDWI)
					RecLock("DWI",.T.)
					DWI->DWI_FILIAL := xFilial("DWI")
					DWI->DWI_FILORI := aDadosDWI[nCnt3,1]
					DWI->DWI_NUMPRO := aDadosDWI[nCnt3,2]
					DWI->DWI_CDRORI := aDadosDWI[nCnt3,3]
					DWI->DWI_CDRDES := aDadosDWI[nCnt3,4]
					DWI->DWI_CODPRO := aDadosDWI[nCnt3,5]
					DWI->DWI_SERVIC := aDadosDWI[nCnt3,6]
					If lTMSItCt
						DWI->DWI_CNEGCT:= aDadosDWI[nCnt3,7]
					EndIf
					
					MsUnLock()
				Next nCnt3
				(cAliasQry)->(dbCloseArea())
				
				//-- Grava dados em DWK
				If !Empty(cCompMin)
					cQuery := " SELECT DTK.* FROM "
					cQuery += RetSqlname("DUY") + " DUY,"
					cQuery += RetSqlName("DTK") + " DTK "
					cQuery += " WHERE  DUY.DUY_FILIAL = '"+xFilial("DUY")+"'"
					If aAjuste[nCnt1,3] == "E" //-- Estado
						cQuery  += " AND  DUY.DUY_EST     = "+cRegAju
					Else //-- Filial ou Regiao
						cQuery  += " AND  DUY.DUY_GRPVEN IN ("+cRegAju+")"
					EndIf			
					cQuery += "   AND  DUY.D_E_L_E_T_ = ' '"
					cQuery += "   AND  DTK.DTK_FILIAL = '"+xFilial("DTK")+"'"
					cQuery += "   AND  DTK.DTK_TABFRE = '"+M->DW7_TABFRE+"' "
					cQuery += "   AND  DTK.DTK_TIPTAB = '"+M->DW7_TIPTAB+"' "
					If cTipFre == "1" //-- CIF
						cQuery += " AND  DTK.DTK_CDRORI IN ("+cRegOri+") "
						cQuery += " AND  DTK.DTK_CDRDES  = DUY_GRPVEN "
					Else
						cQuery += " AND  DTK.DTK_CDRORI  = DUY_GRPVEN "
						cQuery += " AND  DTK.DTK_CDRDES IN ("+cRegDes+") "
					EndIf					
					cQuery += "   AND (DTK.DTK_CODPRO  = '"+cCodPro+"' OR DTK.DTK_CODPRO = ' ')"
					cQuery += "   AND  DTK.DTK_CODPAS IN ("+cCompMin+")"
					cQuery += "   AND  ( DTK.DTK_VALMIN > 0 OR DTK.DTK_EXCMIN > 0 ) "
					cQuery += "   AND  DTK.D_E_L_E_T_  = ' '"
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDTK,.T.,.T.)
					While (cAliasDTK)->(!Eof())
						nPerMin := 0
						nValMin := 0
						nExcMin := 0
						If !lReajuste .And. lProBrc
							//-- Retorna o valor minimo da regiao
							If cTipFre == "1" //-- CIF
								If (nPos1 := Ascan( aDesEst, { |x| x[1] == (cAliasDTK)->DTK_CODPAS })) > 0
									If (nPos2 := Ascan( aDesEst[nPos1,2], { |x| x[2] == (cAliasDTK)->DTK_CDRDES })) > 0
										nValMin := aDesEst[nPos1,2,nPos2,Ascan(aDesEst[nPos1,3],{|x| x[2]="DWD_VALMIN"})]
									EndIf
								EndIf
							Else
								If (nPos1 := Ascan( aDesEst, { |x| x[1] == (cAliasDTK)->DTK_CODPAS })) > 0
									If (nPos2 := Ascan( aDesEst[nPos1,2], { |x| x[2] == (cAliasDTK)->DTK_CDRORI })) > 0
										nValMin := aDesEst[nPos1,2,nPos2,Ascan(aDesEst[nPos1,3],{|x| x[2]="DWD_VALMIN"})]
									EndIf
								EndIf
							EndIf
						EndIf
						If (nPos := Ascan(aAjuste[nCnt1,2],{ | e | e[1] == (cAliasDTK)->DTK_CODPAS })) > 0
							If nValMin == 0
								nValMin := aAjuste[nCnt1,2,nPos,AJVALMIN]
							EndIf
							nExcMin := aAjuste[nCnt1,2,nPos,AJEXCMIN]
							If lReajuste
								If aAjuste[nCnt1,2,nPos,AJPONPER] == "1"
									lPonPer := .T.
								EndIf							           	
								If cTipFre == "1" //-- CIF
									cCodReg := (cAliasDTK)->DTK_CDRDES
								Else
									cCodReg := (cAliasDTK)->DTK_CDRORI									
								EndIf								
								If (nPos3 := Ascan(aAjuExc,{ | e | e[1] == cCodReg })) > 0 ;
								 					.And. (nPos2 := Ascan(aAjuExc[nPos3,2],{ | e | e[AJCDRORI] == (cAliasDTK)->DTK_CDRORI ;
								 					.And. e[AJCDRDES] == (cAliasDTK)->DTK_CDRDES ;
												   .And. e[AJCODPAS] == (cAliasDTK)->DTK_CODPAS })) >0 
								   //-- Proposta em Branco
									nPerMDeAtu := aAjuExc[nPos3,2,nPos2,AJPERMDE]
									nPerMAcAtu := aAjuExc[nPos3,2,nPos2,AJPERMAC]
									nPerMAjAtu := aAjuExc[nPos3,2,nPos2,AJPERMAJ]
								ElseIf (nPos2 := Ascan(aCompPri,{ | e | e[AJCDRORI] == (cAliasDTK)->DTK_CDRORI ;
									.And. e[AJCDRDES] == (cAliasDTK)->DTK_CDRDES;
									.And. e[AJCODPAS] == (cAliasDTK)->DTK_CODPAS})) > 0
									nPerMDeAtu := aCompPri[nPos2,AJPERMDE]
									nPerMAcAtu := aCompPri[nPos2,AJPERMAC]
									nPerMAjAtu := aCompPri[nPos2,AJPERMAJ]
								EndIf

								If nPerMAjAtu != 100
									nPerAju := nPerMAjAtu								
									nValMin := ((cAliasDTK)->DTK_VALMIN * (nPerAju / 100))									
								EndIf
								nPerMDeAtu := aAjuste[nCnt1,2,nPos,AJPERMDE]
								nPerMAcAtu := aAjuste[nCnt1,2,nPos,AJPERMAC]
								nPerMAjAtu := aAjuste[nCnt1,2,nPos,AJPERMAJ]
								If nPerMAjAtu != 100                        
									nValMin := (nValMin * (nPerMAjAtu / 100))
								EndIf
							EndIf
						EndIf

						If nValMin > 0 .Or. nExcMin > 0
							nPerMin := (nValMin / (cAliasDTK)->DTK_VALMIN) * 100
							RecLock("DWK",.T.)
							DWK->DWK_FILIAL := xFilial("DWK")
							DWK->DWK_FILORI := cFilOri
							DWK->DWK_NUMPRO := cNumPro
							DWK->DWK_CDRORI := (cAliasDTK)->DTK_CDRORI
							DWK->DWK_CDRDES := (cAliasDTK)->DTK_CDRDES
							DWK->DWK_CODPRO := (cAliasDTK)->DTK_CODPRO
							DWK->DWK_SERVIC := cServic
							DWK->DWK_CODPAS := (cAliasDTK)->DTK_CODPAS
							DWK->DWK_PERMIN := nPerMin
							DWK->DWK_INTERV := 0
							DWK->DWK_EXCMIN := nExcMin
							If lTMSItCt
								DWK->DWK_CNEGCT:= cNegct
							EndIf
							MsUnLock()
							nQtdAju ++
						EndIf
						(cAliasDTK)->(dbSkip())
					EndDo
					(cAliasDTK)->(dbCloseArea())
				EndIf
			EndIf		
			RestArea(aArea)
		Next nCnt4

	Next nCnt1

	If nQtdAju == 0
		Help(' ', 1, 'TMSAW1051')   //-- Não foram gerados ajustes para a proposta comercial.
	EndIf

EndIf

RestArea(aArea)

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10IAju³ Autor ³ Richard Anderson     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara para os ajustes do cliente de acordo com a proposta³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10IAju()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TmsAW10IAju(cAliaTDVC,cAliaTDVD,cAliaTDVO)

Local aArea     := GetArea()
Local cTabFre   := DW7->DW7_TABFRE
Local cTipTab   := DW7->DW7_TIPTAB
Local cCodCli   := DW7->DW7_CODCLI
Local cLojCli   := DW7->DW7_LOJCLI
Local cFilOri   := DW7->DW7_FILORI
Local cNumPro   := DW7->DW7_NUMPRO
Local lTipPRC   := (DW7->DW7_TIPPRC <> StrZero(1,Len(DW7->DW7_TIPPRC)))
Local cTipTra   := DW7->DW7_TIPTRA
Local cQuery    := ""
Local cSeqTab   := "99"
Local cAliasQry := CriaTrab(NIL,.F.)
Local cAliasDWJ := CriaTrab(NIL,.F.)
Local cAliasDWK := CriaTrab(NIL,.F.)
Local aRegSup   := {}
Local aRegDes   := {}
Local cRegDes   := ""
Local nA        := 0
Local nCnt      := 0
Local aCampos   := {}
Local cAli2TDVC := CriaTrab(NIL,.F.)
Local cAli2TDVD := CriaTrab(NIL,.F.)
Local cAli2TDVO := CriaTrab(NIL,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho para processar pela sequencia.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := DVC->(dbStruct())
//-- Cria tabela Temporária 
While TCCanOpen( cAliaTDVC ) .And. !TCDelFile( cAliaTDVC )
	cAliaTDVC := CriaTrab(NIL,.F.)
EndDo
CriaTmpDb("",cAliaTDVC,aCampos)
dbUseArea( .T.,"TOPCONN",cAliaTDVC,cAliaTDVC, .T., .F. )

//-- Atualiza Temporario DVC
If lTMSItCt
	TcSqlExec("Create index "+cAliaTDVC+"0A on " + cAliaTDVC+" ( DVC_CDRORI,DVC_CDRDES,DVC_CODPRO,DVC_SERVIC, DVC_CODNEG )")

	cQuery :="INSERT INTO "+cAliaTDVC+" (DVC_FILIAL, DVC_TABFRE, DVC_TIPTAB,DVC_SEQTAB,DVC_CODCLI, DVC_LOJCLI, DVC_CDRORI,DVC_CDRDES ,DVC_CODPRO ,DVC_SERVIC, DVC_CODNEG, R_E_C_N_O_) "
	cQuery +=" SELECT '"+xFilial("DVC")+"' DVC_FILIAL,'"+cTabFre+"' DVC_TABFRE, "
	cQuery +="'"+cTipTab+"' DVC_TIPTAB, '"+cSeqTab+"' DVC_SEQTAB,'"+cCodCli+"' DVC_CODCLI, '"+cLojCli+"' DVC_LOJCLI, DWI_CDRORI, DWI_CDRDES, DWI_CODPRO,DWI_SERVIC,DWI_CNEGCT, R_E_C_N_O_  FROM "
Else
	TcSqlExec("Create index "+cAliaTDVC+"0A on " + cAliaTDVC+" ( DVC_CDRORI,DVC_CDRDES,DVC_CODPRO,DVC_SERVIC )")

	cQuery :="INSERT INTO "+cAliaTDVC+" (DVC_FILIAL, DVC_TABFRE, DVC_TIPTAB,DVC_SEQTAB,DVC_CODCLI, DVC_LOJCLI, DVC_CDRORI,DVC_CDRDES ,DVC_CODPRO ,DVC_SERVIC, R_E_C_N_O_) "
	cQuery +=" SELECT '"+xFilial("DVC")+"' DVC_FILIAL,'"+cTabFre+"' DVC_TABFRE, "
	cQuery +="'"+cTipTab+"' DVC_TIPTAB, '"+cSeqTab+"' DVC_SEQTAB,'"+cCodCli+"' DVC_CODCLI, '"+cLojCli+"' DVC_LOJCLI, DWI_CDRORI, DWI_CDRDES, DWI_CODPRO,DWI_SERVIC,  R_E_C_N_O_  FROM "
EndIf
	
cQuery += RetSqlName("DWI")+" DWI "
cQuery += " WHERE DWI_FILIAL = '"+xFilial("DWI")+"'"
cQuery += "   AND DWI_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWI_NUMPRO = '"+cNumPro+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"
TCSqlExec( cQuery )                              
TCRefresh(cAliaTDVC)                             

//-- Renumera o RECNO do temporario
If "ORACLE" $ Upper(TcGetDb())
	cQuery := "UPDATE " + cAliaTDVC + " SET R_E_C_N_O_ = 1 + ROWNUM "
	TCSqlExec( cQuery )
Else
	cQuery := "SELECT R_E_C_N_O_ FROM "+cAliaTDVC+" ORDER BY R_E_C_N_O_ "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	nA := 2
	While (cAliasQry)->(!Eof())
		cQuery := "UPDATE " + cAliaTDVC + " SET R_E_C_N_O_ = ("+Str(nA)+") WHERE R_E_C_N_O_ ="+Str((cAliasQry)->R_E_C_N_O_)
		TCSqlExec( cQuery )
      nA++  
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
EndIf

TCRefresh(cAliaTDVC)                             


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho para processar pela sequencia.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := DVD->(dbStruct())
//-- Cria tabela Temporária do Alias 
While TCCanOpen( cAliaTDVD ) .And. !TCDelFile( cAliaTDVD )
	cAliaTDVD := CriaTrab(NIL,.F.)
EndDo
CriaTmpDb("",cAliaTDVD,aCampos)
dbUseArea( .T.,"TOPCONN",cAliaTDVD,cAliaTDVD, .T., .F. )
If lTMSItCt
	TcSqlExec("Create index "+cAliaTDVD+"0A on " + cAliaTDVD+" ( DVD_CDRORI,DVD_CDRDES,DVD_CODPRO,DVD_SERVIC,DVD_CODPAS,DVD_ITEM,DVD_CODNEG)")
Else
	TcSqlExec("Create index "+cAliaTDVD+"0A on " + cAliaTDVD+" ( DVD_CDRORI,DVD_CDRDES,DVD_CODPRO,DVD_SERVIC,DVD_CODPAS,DVD_ITEM )")
EndIf			
														
//-- Atualiza Temporario DVD
cQuery :="INSERT INTO "+cAliaTDVD+" (DVD_FILIAL, DVD_TABFRE, DVD_TIPTAB, DVD_SEQTAB, DVD_CODCLI, DVD_LOJCLI, "
cQuery +=" DVD_CDRORI, DVD_CDRDES, DVD_CODPRO, DVD_SERVIC, DVD_ITEM, DVD_CODPAS, "
If lTMSItCt
	cQuery +=" DVD_VALATE, DVD_FATPES, DVD_PERAJU, DVD_INTERV, DVD_RGOTAB, DVD_RGDTAB, DVD_PRDTAB, DVD_CODNEG, R_E_C_N_O_) "
Else
	cQuery +=" DVD_VALATE, DVD_FATPES, DVD_PERAJU, DVD_INTERV, DVD_RGOTAB, DVD_RGDTAB, DVD_PRDTAB, R_E_C_N_O_) "
EndIf	
cQuery +=" SELECT '"+xFilial("DVD")+"' DVD_FILIAL,'"+cTabFre+"' DVD_TABFRE, "
cQuery +="'"+cTipTab+"' DVD_TIPTAB, '"+cSeqTab+"' DVD_SEQTAB,'"+cCodCli+"' DVD_CODCLI, '"+cLojCli+"' DVD_LOJCLI, "
cQuery +=" DWJ_CDRORI, DWJ_CDRDES, DWJ_CODPRO, DWJ_SERVIC, DWJ_ITEM, DWJ_CODPAS, "
If lTMSItCt
	cQuery +=" DWJ_VALATE, DWJ_FATPES, DWJ_PERAJU, DWJ_INTERV, DWJ_RGOTAB, DWJ_RGDTAB, DWJ_PRDTAB, DWJ_CODNEG, R_E_C_N_O_  FROM "
Else
	cQuery +=" DWJ_VALATE, DWJ_FATPES, DWJ_PERAJU, DWJ_INTERV, DWJ_RGOTAB, DWJ_RGDTAB, DWJ_PRDTAB, R_E_C_N_O_  FROM "
EndIf	
cQuery += RetSqlName("DWJ")+" DWJ "
cQuery += " WHERE DWJ_FILIAL = '"+xFilial("DWJ")+"'"
cQuery += "   AND DWJ_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWJ_NUMPRO = '"+cNumPro+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"
TCSqlExec( cQuery ) 
TCRefresh(cAliaTDVD)                             

//-- Renumera o RECNO do temporario
If "ORACLE" $ Upper(TcGetDb())
	cQuery := "UPDATE " + cAliaTDVD + " SET R_E_C_N_O_ = 1 + ROWNUM "
	TCSqlExec( cQuery )
Else
	cQuery := "SELECT R_E_C_N_O_ FROM "+cAliaTDVD+" ORDER BY R_E_C_N_O_ "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	nA := 2
	While (cAliasQry)->(!Eof())
		cQuery := "UPDATE " + cAliaTDVD + " SET R_E_C_N_O_ = ("+Str(nA)+") WHERE R_E_C_N_O_ ="+Str((cAliasQry)->R_E_C_N_O_)
		TCSqlExec( cQuery )
      nA++  
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
EndIf
TCRefresh(cAliaTDVD)                             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho para processar pela sequencia.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampos := DVO->(dbStruct())
//-- Cria tabela Temporária do Alias 
While TCCanOpen( cAliaTDVO ) .And. !TCDelFile( cAliaTDVO )
	cAliaTDVO := CriaTrab(NIL,.F.)
EndDo
CriaTmpDb("",cAliaTDVO,aCampos)
dbUseArea( .T.,"TOPCONN",cAliaTDVO,cAliaTDVO, .T., .F. )
If lTMSItCt
	TcSqlExec("Create index "+cAliaTDVO+"0A on " + cAliaTDVO+" ( DVO_CDRORI,DVO_CDRDES,DVO_CODPRO,DVO_SERVIC,DVO_CODPAS,DVO_CODNEG )")
Else
	TcSqlExec("Create index "+cAliaTDVO+"0A on " + cAliaTDVO+" ( DVO_CDRORI,DVO_CDRDES,DVO_CODPRO,DVO_SERVIC,DVO_CODPAS )")
EndIf	

cQuery :="INSERT INTO "+cAliaTDVO+" (DVO_FILIAL, DVO_TABFRE, DVO_TIPTAB, DVO_SEQTAB, DVO_CODCLI, DVO_LOJCLI, "
cQuery +=" DVO_CDRORI, DVO_CDRDES, DVO_CODPRO, DVO_SERVIC, DVO_CODPAS, "
If lTMSItCt
	cQuery +=" DVO_INTERV, DVO_EXCMIN, DVO_PERMIN, DVO_PERAJU, DVO_CODNEG, R_E_C_N_O_) "
Else
	cQuery +=" DVO_INTERV, DVO_EXCMIN, DVO_PERMIN, DVO_PERAJU, R_E_C_N_O_) "
EndIf
	
cQuery +=" SELECT '"+xFilial("DVO")+"' DVO_FILIAL,'"+cTabFre+"' DVO_TABFRE, "
cQuery +="'"+cTipTab+"' DVO_TIPTAB, '"+cSeqTab+"' DVO_SEQTAB,'"+cCodCli+"' DVO_CODCLI, '"+cLojCli+"' DVO_LOJCLI, "
cQuery +=" DWK_CDRORI, DWK_CDRDES, DWK_CODPRO, DWK_SERVIC, DWK_CODPAS, "
If lTMSItCt
	cQuery +=" DWK_INTERV, DWK_EXCMIN, DWK_PERMIN, DWK_PERAJU, DWK_CNEGCT, R_E_C_N_O_  FROM "
Else
	cQuery +=" DWK_INTERV, DWK_EXCMIN, DWK_PERMIN, DWK_PERAJU, R_E_C_N_O_  FROM "
EndIf
	
cQuery += RetSqlName("DWK")+" DWK "
cQuery += " WHERE DWK_FILIAL = '"+xFilial("DWK")+"'"
cQuery += "   AND DWK_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWK_NUMPRO = '"+cNumPro+"'"
cQuery += "   AND D_E_L_E_T_ = ' '"
TCSqlExec( cQuery ) 
TCRefresh(cAliaTDVO)

//-- Renumera o RECNO do temporario
If "ORACLE" $ Upper(TcGetDb())
	cQuery := "UPDATE " + cAliaTDVO + " SET R_E_C_N_O_ = 1 + ROWNUM "
	TCSqlExec( cQuery )
Else
	cQuery := "SELECT R_E_C_N_O_ FROM "+cAliaTDVO+" ORDER BY R_E_C_N_O_ "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	nA := 2
	While (cAliasQry)->(!Eof())
		cQuery := "UPDATE " + cAliaTDVO + " SET R_E_C_N_O_ = ("+Str(nA)+") WHERE R_E_C_N_O_ ="+Str((cAliasQry)->R_E_C_N_O_)
		TCSqlExec( cQuery )
      nA++  
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
EndIf
TCRefresh(cAliaTDVO)

//-- Se não for proposta praca a praca, localiza regioes cadastradas no cadastro de capital/interior para gravar o preço
//-- nas regioes inferiores
If lTipPRC
	
	//-- Atualiza DVC e DVD
	cQuery := "SELECT DWJ.*, DUY_GRPSUP, DUY_CDRCOL FROM "
	cQuery += RetSqlName("DWJ")+" DWJ "
	cQuery += "  JOIN "
	cQuery += RetSqlName("DUY")+" DUY "
	cQuery += "    ON DUY.DUY_FILIAL = '"+xFilial("DUY")+"'"
	cQuery += "   AND DUY_GRPVEN     = DWJ_CDRDES "
	cQuery += "   AND DUY.D_E_L_E_T_ = ' ' "
	cQuery += "  JOIN "
	cQuery += RetSqlName("DWM")+" DWM "
	cQuery += "    ON DWM.DWM_FILIAL = '"+xFilial("DWM")+"'"
	cQuery += "   AND DWM.DWM_EST    = DUY_EST    "
	cQuery += "   AND DWM.DWM_CODREG = DUY_GRPVEN "
	cQuery += "   AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+cTipTra+"') "
	cQuery += "   AND DWM.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE DWJ.DWJ_FILIAL = '"+xFilial("DWJ")+"'"
	cQuery += "   AND DWJ.DWJ_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DWJ.DWJ_NUMPRO = '"+cNumPro+"'"
	cQuery += "   AND DWJ.D_E_L_E_T_ = ' '" 
	cQuery += " ORDER BY DWJ_CDRORI,DWJ_CDRDES,DWJ_CODPRO,DWJ_SERVIC,DWJ_CODPAS,DWJ_ITEM "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWJ)
	While (cAliasDWJ)->(!Eof())
		//-- Regioes de Destino
		If !Empty((cAliasDWJ)->DUY_CDRCOL)
			aRegSup := TmsNivSup((cAliasDWJ)->DWJ_CDRDES,,.T.)
		Else
			aRegSup := { (cAliasDWJ)->DWJ_CDRDES }
		EndIf
		For nA := 1 To Len(aRegSup)
			aRegDes := {}
			TmsNivInf(aRegSup[nA], @aRegDes,,.T.)
			If aRegDes <> NIL .And. Len(aRegDes) > 1
				Exit
			EndIf
		Next nA			
		If aRegDes == NIL .Or. Empty(aRegDes)
			(cAliasDWJ)->(dbSkip())
			Loop
		EndIf		
		If DWV->(DBSeek(xFilial("DWV")+(cAliasDWJ)->DWJ_CDRDES))
			While DWV->(!Eof()) .AND. (DWV->DWV_CODREG == (cAliasDWJ)->DWJ_CDRDES)
				Aadd(aRegDes,{DWV->DWV_CDRBAS,1})
				DWV->(DbSkip())
			EndDo
		EndIf
		For nCnt := 1 To Len(aRegDes)
			cRegDes := aRegDes[nCnt,1]
			//-- Nao grava preco para a filial
			If Posicione("DUY",1,xFilial("DUY")+cRegDes,"DUY_CATGRP") == "2"
				Loop
			ElseIf !Empty((cAliasDWJ)->DUY_CDRCOL) 
				If DUY->DUY_GRPSUP != (cAliasDWJ)->DWJ_CDRDES .And. Posicione("DUY",1,xFilial("DUY")+DUY->DUY_GRPSUP,"DUY_GRPSUP") != (cAliasDWJ)->DWJ_CDRDES
					Loop
				EndIf	
			EndIf
			
			cQuery := " SELECT R_E_C_N_O_ FROM "+cAliaTDVC
			cQuery += " WHERE DVC_CDRORI = '"+(cAliasDWJ)->DWJ_CDRORI +"' AND "
			cQuery += " DVC_CDRDES = '"+cRegDes+"' AND "
			cQuery += " DVC_CODPRO = '"+(cAliasDWJ)->DWJ_CODPRO+"' AND "
			cQuery += " DVC_SERVIC = '"+(cAliasDWJ)->DWJ_SERVIC+"'"
			If lTMSItCt
				cQuery += " DVC_CODNEG = '"+(cAliasDWJ)->DWJ_CNEGCT+"'"
			EndIf	  
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAli2TDVC)
			
			If (cAli2TDVC)->(Eof())
				RecLock(cAliaTDVC,.T.)
				(cAliaTDVC)->DVC_FILIAL := xFilial("DVC")
				(cAliaTDVC)->DVC_TABFRE := cTabFre
				(cAliaTDVC)->DVC_TIPTAB := cTipTab
				(cAliaTDVC)->DVC_CODCLI := cCodCli
				(cAliaTDVC)->DVC_LOJCLI := cLojCli
				(cAliaTDVC)->DVC_CDRORI := (cAliasDWJ)->DWJ_CDRORI
				(cAliaTDVC)->DVC_CDRDES := cRegDes
				(cAliaTDVC)->DVC_CODPRO := (cAliasDWJ)->DWJ_CODPRO
				(cAliaTDVC)->DVC_SERVIC := (cAliasDWJ)->DWJ_SERVIC
				(cAliaTDVC)->DVC_SEQTAB := cSeqTab
				If lTMSItCt
					(cAliaTDVC)->DVC_CODNEG := (cAliasDWJ)->DWJ_CNEGCT
				EndIf
				MsUnLock()
				
			EndIf
			(cAli2TDVC)->(dBCloseArea())
			
			cQuery := " SELECT R_E_C_N_O_ FROM "+cAliaTDVD
			cQuery += " WHERE DVD_CDRORI = '"+(cAliasDWJ)->DWJ_CDRORI +"' AND "
			cQuery += " DVD_CDRDES = '"+cRegDes+"' AND "
			cQuery += " DVD_CODPRO = '"+(cAliasDWJ)->DWJ_CODPRO+"' AND "
			cQuery += " DVD_SERVIC = '"+(cAliasDWJ)->DWJ_SERVIC+"' AND "
			cQuery += " DVD_CODPAS = '"+(cAliasDWJ)->DWJ_CODPAS+"' AND "
			cQuery += " DVD_ITEM   = '"+(cAliasDWJ)->DWJ_ITEM+"'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAli2TDVD)
			
			//-- Grava itens do ajuste para as regioes inferiores
			
			If (cAli2TDVD)->(Eof())
				RecLock(cAliaTDVD,.T.)
				(cAliaTDVD)->DVD_FILIAL := xFilial("DVD")
				(cAliaTDVD)->DVD_TABFRE := cTabFre
				(cAliaTDVD)->DVD_TIPTAB := cTipTab
				(cAliaTDVD)->DVD_CODCLI := cCodCli
				(cAliaTDVD)->DVD_LOJCLI := cLojCli
				(cAliaTDVD)->DVD_CDRORI := (cAliasDWJ)->DWJ_CDRORI
				(cAliaTDVD)->DVD_CDRDES := cRegDes
				(cAliaTDVD)->DVD_CODPRO := (cAliasDWJ)->DWJ_CODPRO
				(cAliaTDVD)->DVD_SERVIC := (cAliasDWJ)->DWJ_SERVIC
				(cAliaTDVD)->DVD_SEQTAB := cSeqTab
				(cAliaTDVD)->DVD_ITEM   := (cAliasDWJ)->DWJ_ITEM
				(cAliaTDVD)->DVD_CODPAS := (cAliasDWJ)->DWJ_CODPAS
				(cAliaTDVD)->DVD_VALATE := (cAliasDWJ)->DWJ_VALATE
				(cAliaTDVD)->DVD_FATPES := (cAliasDWJ)->DWJ_FATPES
				(cAliaTDVD)->DVD_PERAJU := (cAliasDWJ)->DWJ_PERAJU
				(cAliaTDVD)->DVD_INTERV := (cAliasDWJ)->DWJ_INTERV
				(cAliaTDVD)->DVD_RGOTAB := (cAliasDWJ)->DWJ_CDRORI
				(cAliaTDVD)->DVD_RGDTAB := (cAliasDWJ)->DWJ_CDRDES
				(cAliaTDVD)->DVD_PRDTAB := (cAliasDWJ)->DWJ_CODPRO
				If lTMSItCt
					(cAliaTDVD)->DVD_CODNEG := (cAliasDWJ)->DWJ_CNEGCT
				EndIf
				MsUnLock()
			EndIf
			(cAli2TDVD)->(dBCloseArea())
			dBSelectArea(cAliasDWJ)
			
		Next nCnt
		(cAliasDWJ)->(dbSkip())
	EndDo
	(cAliasDWJ)->(dbCloseArea())
	
	//-- Atualiza DVO
	cQuery := "SELECT DWK.* FROM "
	cQuery += RetSqlName("DWK")+" DWK "
	cQuery += "  JOIN "
	cQuery += RetSqlName("DUY")+" DUY "
	cQuery += "    ON DUY.DUY_FILIAL = '"+xFilial("DUY")+"'"
	cQuery += "   AND DUY_GRPVEN     = DWK_CDRDES "
	cQuery += "   AND DUY.D_E_L_E_T_ = ' ' "
	cQuery += "  JOIN "
	cQuery += RetSqlName("DWM")+" DWM  "
	cQuery += "    ON DWM.DWM_FILIAL = '"+xFilial("DWM")+"'"
	cQuery += "   AND DWM.DWM_EST    = DUY_EST    "
	cQuery += "   AND DWM.DWM_CODREG = DUY_GRPVEN "
	cQuery += "   AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+cTipTra+"') "
	cQuery += "   AND DWM.D_E_L_E_T_ = ' ' "
	cQuery += " WHERE DWK.DWK_FILIAL = '"+xFilial("DWJ")+"'"
	cQuery += "   AND DWK.DWK_FILORI = '"+cFilOri+"'"
	cQuery += "   AND DWK.DWK_NUMPRO = '"+cNumPro+"'"
	cQuery += "   AND DWK.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY DWK_CDRORI,DWK_CDRDES,DWK_CODPRO,DWK_SERVIC,DWK_CODPAS "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWK)
	While (cAliasDWK)->(!Eof())
		//-- Regioes de Destino
		aRegDes := {}

		If DWV->(DBSeek(xFilial("DWV")+(cAliasDWK)->DWK_CDRDES))
			While DWV->(!Eof()) .AND. (DWV->DWV_CODREG == (cAliasDWK)->DWK_CDRDES)
				Aadd(aRegDes,{DWV->DWV_CDRBAS,1})
				DWV->(DbSkip())
			EndDo
		EndIf

		TmsNivInf((cAliasDWK)->DWK_CDRDES, @aRegDes,,.T.)
		For nCnt := 1 To Len(aRegDes)
			cRegDes := aRegDes[nCnt,1]
			//-- Nao grava preco para a filial
			If Posicione("DUY",1,xFilial("DUY")+cRegDes,"DUY_CATGRP") == "2"
				Loop
			EndIf
			
			//-- Grava itens do ajuste para as regioes inferiores
			cQuery := " SELECT R_E_C_N_O_ FROM "+cAliaTDVO
			cQuery += " WHERE DVO_CDRORI = '"+(cAliasDWK)->DWK_CDRORI +"' AND "
			cQuery += " DVO_CDRDES = '"+cRegDes+"' AND "
			cQuery += " DVO_CODPRO = '"+(cAliasDWK)->DWK_CODPRO+"' AND "
			cQuery += " DVO_SERVIC = '"+(cAliasDWK)->DWK_SERVIC+"' AND "
			cQuery += " DVO_CODPAS = '"+(cAliasDWK)->DWK_CODPAS+"'"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAli2TDVO)
			
			If (cAli2TDVO)->(Eof())
				RecLock(cAliaTDVO,.T.)
				(cAliaTDVO)->DVO_FILIAL := xFilial("DVO")
				(cAliaTDVO)->DVO_TABFRE := cTabFre
				(cAliaTDVO)->DVO_TIPTAB := cTipTab
				(cAliaTDVO)->DVO_CODCLI := cCodCli
				(cAliaTDVO)->DVO_LOJCLI := cLojCli
				(cAliaTDVO)->DVO_CDRORI := (cAliasDWK)->DWK_CDRORI
				(cAliaTDVO)->DVO_CDRDES := cRegDes
				(cAliaTDVO)->DVO_CODPRO := (cAliasDWK)->DWK_CODPRO
				(cAliaTDVO)->DVO_SERVIC := (cAliasDWK)->DWK_SERVIC
				(cAliaTDVO)->DVO_SEQTAB := cSeqTab
				(cAliaTDVO)->DVO_CODPAS := (cAliasDWK)->DWK_CODPAS
				(cAliaTDVO)->DVO_INTERV := (cAliasDWK)->DWK_INTERV
				(cAliaTDVO)->DVO_EXCMIN := (cAliasDWK)->DWK_EXCMIN
				(cAliaTDVO)->DVO_PERMIN := (cAliasDWK)->DWK_PERMIN
				(cAliaTDVO)->DVO_PERAJU := (cAliasDWK)->DWK_PERAJU
				If lTMSItCt
					(cAliaTDVO)->DVO_CODNEG := (cAliasDWK)->DWK_CNEGCT
				EndIf
				MsUnLock()
			EndIf
			(cAli2TDVO)->(dBCloseArea())
			dBSelectArea(cAliasDWK)
			
		Next nCnt
		(cAliasDWK)->(dbSkip())
	EndDo
	(cAliasDWK)->(dbCloseArea())
EndIf

If lTMW10DVC
	(cAliaTDVC)->(DbGotop())
	While (cAliaTDVC)->(!Eof())
		ExecBlock('TMW10DVC',.F.,.F.,{cAliaTDVC})
		(cAliaTDVC)->(dbSkip())
	EndDo
EndIf

If lTMW10DVD
	(cAliaTDVD)->(DbGotop())
	While (cAliaTDVD)->(!Eof())
		ExecBlock('TMW10DVD',.F.,.F.,{cAliaTDVD})
		(cAliaTDVD)->(dbSkip())
	EndDo
EndIf

If lTMW10DVO
	(cAliaTDVO)->(DbGotop())
	While (cAliaTDVO)->(!Eof())
		ExecBlock('TMW10DVO',.F.,.F.,{cAliaTDVO})
		(cAliaTDVO)->(dbSkip())
	EndDo
EndIf

RestaRea(aArea)

Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Prju³ Autor ³ Telso Carneiro       ³ Data ³ 04/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara para a gravacao os ajustes do cliente de acordo    ³±±
±±³          ³ com a proposta    													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Prju()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSAW10Prju(cAliaTDVC,cAliaTDVD,cAliaTDVO,aMsgErr,aQtdTmp)
Local lRet 		   := .T.     
Local cQtdTmp   	:= ''
Local nQtdTmp   	:= 0
Local nErrQry
Local nA				:= 0
Local aTpAlias    :={{cAliaTDVC,"DVC"},{cAliaTDVD,"DVD"},{cAliaTDVO,"DVO"}} 
Local nCnt			:= 0
Local aTemp			:={}
Local cQuery	   := ''
Local aARea			:= GetArea()
Local cAliasQry 	:= CriaTrab(NIL,.F.)
Local nMax			:= 0

lRet := MultLock("DVC",{"GERAJU"},1)

If lRet 

	For nA:= 1 To Len(aTpAlias)
		
		//-- Descobre o Maior Recno da tabela a ser gravada
		cQuery := "SELECT MAX(R_E_C_N_O_) R_E_C_N_O_ FROM "
		cQuery += RetSqlName(aTpAlias[nA,2])
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
		If (cAliasQry)->(!Eof())
			nMax := (cAliasQry)->R_E_C_N_O_
		EndIf
		(cAliasQry)->(dbCloseArea())
		
		//-- Descobre a quantidade do temporario
		cQtdTmp:= CriaTrab(NIL,.F.)
		cQuery := "SELECT COUNT(*) QTD_TMP FROM " + aTpAlias[nA,1]
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQtdTmp, .F., .T.)
		nQtdTmp   := Iif((cQtdTmp)->( Eof() ), 0, (cQtdTmp)->QTD_TMP )
		(cQtdTmp)->( dbCloseArea() )
		
		If nQtdTmp > 0 
			//-- Prepara o ultimo registro para na perder o insert que esta deletado na tabela
			cQuery := "UPDATE " + aTpAlias[nA,1] + " SET D_E_L_E_T_ = '*' WHERE R_E_C_N_O_ = "+Alltrim(Str(nQtdTmp + 1))
			TCSqlExec( cQuery )
			TCRefresh(aTpAlias[nA,1])
			
			aTemp  := {}
			cQtdTmp:= CriaTrab(NIL,.F.)
			cQuery := "SELECT * FROM " + aTpAlias[nA,1] + " WHERE D_E_L_E_T_ = '*' AND R_E_C_N_O_ = "+Alltrim(Str(nQtdTmp + 1))
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQtdTmp, .F., .T.)
			If (cQtdTmp)->( !Eof() )
				For nCnt := 1 TO Len((aTpAlias[nA,2])->(dbStruct()))
					aAdd(aTemp,(cQtdTmp)->(FieldGet(nCnt)))
				Next nCnt
			EndiF
			(cQtdTmp)->( dbCloseArea() )
			
			nQtdTmp += nMax + 1  
			
			//-- Inclui UM Registro em branco + a quantidade de registros do temporario.
			cQuery :="INSERT INTO "+RetSqlName(aTpAlias[nA,2])+" (R_E_C_N_O_, D_E_L_E_T_ ) "
			cQuery +=" VALUES ("+Alltrim(Str(nQtdTmp))+", '*') "
			nErrQry := TCSqlExec( cQuery )
			If nErrQry <> 0
				Aadd(aMsgErr,{"Inclui ultimo Registro Proposta Comercial "+DW7->DW7_NUMPRO+" Tab.Cliente -> Erro no INSERT do " + aTpAlias[nA,2] + ': ' +AllTrim(Str(nErrQry)) + ' Cliente: '+cCodCli+'/'+cLojCli,'01',''})
				lRet := .F.
			EndIf
			
			If !lRet
				Exit
			EndIf
			Aadd(aQtdTmp,{aTpAlias[nA,2],nMax,nQtdTmp,aClone(aTemp)})
			
			TCRefresh(RetSqlName(aTpAlias[nA,2]))
		EndIf
	Next nA
EndIf

RestArea(aArea)

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10GAju³ Autor ³ Telso Carneiro       ³ Data ³ 04/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os ajustes do cliente de acordo com a proposta       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10GAju()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSAW10GAju(cAliaTDVC,cAliaTDVD,cAliaTDVO,aMsgErr,aQtdTmp)
Local lRet 			:= .F.
Local lLock			:= .F.
Local aARea			:= GetArea()
Local lResp 		:= .F.
Local aCampos     := {}
Local cCampos 		:= ""
Local cQuery  		:= ""
Local nMaxDVC		:= 0
Local cAliasQry 	:= CriaTrab(NIL,.F.)
Local cSeqTab   	:= "" 
Local cTabFre   	:= DW7->DW7_TABFRE
Local cTipTab  	:= DW7->DW7_TIPTAB
Local cCodCli   	:= DW7->DW7_CODCLI
Local cLojCli   	:= DW7->DW7_LOJCLI
Local cQtdTmp   	:= ''
Local nQtdTmp   	:= 0
Local nErrQry
Local nA				:= 0
Local aTpAlias    :={{cAliaTDVC,"DVC"},{cAliaTDVD,"DVD"},{cAliaTDVO,"DVO"}} 
Local nCnt			:= 0
Local aTemp			:={}
Local nPosQ       := 0
  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Trava pelo Cliente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := MultLock("DVC",{"INC_AJU"+M->DW7_CODCLI+M->DW7_LOJCLI},1)
If !lRet
	DisarmTransaction()
Else  

	For nA:= 1 To Len(aTpAlias)
		
		lRet := .T.
		
		If aTpAlias[nA,2] == "DVC"
			cQuery := "SELECT MAX(DVC_SEQTAB) SEQTAB FROM "
			cQuery += RetSqlName("DVC")
			cQuery += " WHERE DVC_FILIAL = '"+xFilial("DVC")+"'"
			cQuery += "   AND DVC_CODCLI = '"+cCodCli+"'"
			cQuery += "   AND DVC_LOJCLI = '"+cLojCli+"'"
			cQuery += "   AND DVC_TABFRE = '"+cTabFre+"'"
			cQuery += "   AND DVC_TIPTAB = '"+cTipTab+"'"
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
			If (cAliasQry)->(Eof()) .Or. Empty((cAliasQry)->SEQTAB)
				cSeqTab := StrZero(1,Len(DVC->DVC_SEQTAB))
			Else
				cSeqTab := Soma1((cAliasQry)->SEQTAB)
			EndIf
			(cAliasQry)->(dbCloseArea())
		EndIf
		
		//-- Nova Sequencia dos ajustes no Temporario
		cQuery := "UPDATE " + aTpAlias[nA,1] + " SET "+aTpAlias[nA,2]+"_SEQTAB = '"+cSeqTab+"' "
		TCSqlExec( cQuery )
		TCRefresh(aTpAlias[nA,1])
		
		If Len(aQtdTmp) > 0 .And.  (nPosQ := Ascan(aQtdTmp,{|x| x[1] == aTpAlias[nA,2] })) > 0
			nMax := aQtdTmp[nPosQ,2]		
		Else
			//-- Descobre o Maior Recno da tabela a ser gravada
			cQuery := "SELECT MAX(R_E_C_N_O_) R_E_C_N_O_ FROM "
			cQuery += RetSqlName(aTpAlias[nA,2])
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
			If (cAliasQry)->(!Eof())
				nMax := (cAliasQry)->R_E_C_N_O_
			EndIf
			(cAliasQry)->(dbCloseArea())
		EndIf
				
		aCampos := (aTpAlias[nA,2])->(dbStruct())
		cCampos := ""
		aEval(aCampos,{|x| cCampos+=x[1]+","})
		
		cQuery :="INSERT INTO "+RetSqlName(aTpAlias[nA,2])+" ("+cCampos+" D_E_L_E_T_, R_E_C_N_O_) "
		cQuery +=" SELECT "+cCampos+" D_E_L_E_T_, ("+Str(nMax)+"+ R_E_C_N_O_) R_E_C_N_O_ FROM "
		cQuery += aTpAlias[nA,1] + " WHERE D_E_L_E_T_ = ' ' "
		nErrQry := TCSqlExec( cQuery )
		If nErrQry <> 0
			Aadd(aMsgErr,{"Proposta Comercial "+DW7->DW7_NUMPRO+" Tab.Cliente -> Erro no INSERT do " + aTpAlias[nA,2] + ': ' +AllTrim(Str(nErrQry)) + ' Cliente: '+cCodCli+'/'+cLojCli,'01',''})
			lRet := .F.
		EndIf
		
		If !lRet
			//se o top teve problemas para gravar alguma tabela desfaz transacao
			DisarmTransaction()
			Exit
		EndIf
		
		TCRefresh(RetSqlName(aTpAlias[nA,2]))
		
		//-- Recupera o ultimo registro para na perder o insert EM BRANCO que esta deletado na tabela
		If Len(aQtdTmp) > 0 .And.  (nPosQ := Ascan(aQtdTmp,{|x| x[1] == aTpAlias[nA,2] })) > 0
			DbSelectArea(aTpAlias[nA,2])
			DbGoto(aQtdTmp[nPosQ,3])
			RecLock(aTpAlias[nA,2],.F.)
			DBRECALL()
			For nCnt := 1 TO Len(aQtdTmp[nPosQ,4])
			   If FieldName(nCnt) == (aTpAlias[nA,2]+"_SEQTAB") 
			   	FieldPut(nCnt,cSeqTab) //-- Nova Sequencia dos ajustes 
			   Else
					FieldPut(nCnt,aQtdTmp[nPosQ,4,nCnt])
				EndIf
			Next nCnt
			MsUnlock()
		EndIf		
	Next nA	
	
EndIf
		
(cAliaTDVC)->(dbCloseArea())
cQuery := " DROP TABLE "+(cAliaTDVC)
TCSqlExec( cQuery )

(cAliaTDVD)->(dbCloseArea())
cQuery := " DROP TABLE "+(cAliaTDVD)
TCSqlExec( cQuery )

(cAliaTDVO)->(dbCloseArea())
cQuery := " DROP TABLE "+(cAliaTDVO)
TCSqlExec( cQuery )

RestArea(aArea)

Return(lRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10NCt³ Autor ³ Eduardo de Souza      ³ Data ³ 11/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o numero do contrato que devera ser alterado.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW10NCt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAW10                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10NCt(cContrt)

Local aContrt  := {}
Local lGeraCtr := .T.
Local nCnt     := 0
Local aServCtr := TMSAW10SCt() //-- Retorna os servicos para geracao do contrato

//-- Verifica se existe contrato para o cliente
aContrt := TMSContrat( M->DW7_CODCLI, M->DW7_LOJCLI,M->DW9_INIVIG, , .F., M->DW7_TIPFRE, .F.,,,,,,,,,,,,,,, M->DW7_CNEGCT)
If !Empty(aContrt)
	lGeraCtr := .F.
	cContrt  := aContrt[1,1]
	//-- Verifica se existe contrato para os servicos
	For nCnt := 1 To Len(aServCtr)
		aContrt := TMSContrat(M->DW7_CODCLI,M->DW7_LOJCLI,M->DW9_INIVIG,aServCtr[nCnt,2],.F.,M->DW7_TIPFRE,.F.,,,,,,,,,,,,,,, aServCtr[nCnt,1])
		If !Empty(aContrt)
			If M->DW7_TABFRE + M->DW7_TIPTAB <> aContrt[1,3] + aContrt[1,4]
				cContrt  := aContrt[1,1]
				lGeraCtr := .T.
				aContrt  := {}
				Exit
			EndIf
		EndIf
	Next nCnt
EndIf

//-- Verifica a data de viagencia do contrato
If !lGeraCtr
	AAM->(DbSetOrder(1))
	If AAM->(MsSeek(xFilial("AAM")+cContrt)) .And. AAM->AAM_INIVIG < M->DW9_INIVIG
		aContrt := TMSContrat(M->DW7_CODCLI,M->DW7_LOJCLI,M->DW9_INIVIG,,.F.,M->DW7_TIPFRE,.F.,"2",,,,,,,,,,,,,, M->DW7_CNEGCT)
		If !Empty(aContrt)
			cContrt  := aContrt[1,1]
			lGeraCtr := .F.
			//-- Atualiza a data de fim de vigencia
			RecLock("AAM",.F.)
			AAM->AAM_FIMVIG := ( M->DW9_INIVIG - 1 )
			AAM->(MsUnlock())			
		Else
			lGeraCtr := .T.
			cContrt  := AAM->AAM_CONTRT
		EndIf
	EndIf
Else
	//-- Verifica se existe proxima vigencia de contrato para o cliente.
	aContrt := TMSContrat(M->DW7_CODCLI,M->DW7_LOJCLI,M->DW9_INIVIG,,.F.,M->DW7_TIPFRE,.F.,"2",,,,,,,,,,,,,, M->DW7_CNEGCT)
	If !Empty(aContrt)
		cContrt  := aContrt[1,1]
		lGeraCtr := .F.
	EndIf
EndIf

Return lGeraCtr

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Ite³ Autor ³ Eduardo de Souza      ³ Data ³ 11/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o numero do contrato que devera ser alterado.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW10Ite()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSAW10                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Ite(cContrt,nAcao)

Local cItem     := '00'
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local aArea     := GetArea()

If nAcao == 1
	cQuery := " SELECT MAX(DUX_ITEM) DUX_ITEM " 
	cQuery += "   FROM " + RetSqlName("DUX")
	cQuery += "   WHERE DUX_FILIAL = '" + xFilial("DUX") + "' "
	cQuery += "     AND DUX_NCONTR = '" + cContrt + "' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->(!Eof())
		cItem := (cAliasQry)->DUX_ITEM
	EndIf
	
	(cAliasQry)->(DbCloseArea())
Else
	cQuery := " SELECT MAX(DDC_ITEM) DDC_ITEM " 
	cQuery += "   FROM " + RetSqlName("DDC")
	cQuery += "   WHERE DDC_FILIAL = '" + xFilial("DDC") + "' "
	cQuery += "     AND DDC_NCONTR = '" + cContrt + "' "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)
	
	If (cAliasQry)->(!Eof())
		cItem := (cAliasQry)->DDC_ITEM
	EndIf
	
	(cAliasQry)->(DbCloseArea())
EndIf

RestArea( aArea )

Return cItem

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TmsAW10Venc³ Autor ³ Eduardo de Souza     ³ Data ³ 12/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cancelamento Automatico de propostas vencidas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10Venc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Venc()

Local cQuery := ''

cQuery := " UPDATE " + RetSqlName("DW7")
cQuery += "   SET DW7_STATUS = '" + StrZero(9,Len(DW7->DW7_STATUS)) + "' "
cQuery += "   WHERE DW7_FILIAL = '" + xFilial("DW7") + "' "
cQuery += "     AND DW7_FILORI = '" + cFilAnt + "' "
cQuery += "     AND ( DW7_STATUS = '" + StrZero(1,Len(DW7->DW7_STATUS)) + "'  "
cQuery += "        OR DW7_STATUS = '" + StrZero(2,Len(DW7->DW7_STATUS)) + "' )"
cQuery += "     AND DW7_PRZVLD < '" + DtoS(dDataBase) + "' "
cQuery += "     AND D_E_L_E_T_ = ' ' "
TCSqlExec( cQuery )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³TmsAW10PBrc³ Autor ³ Eduardo de Souza     ³ Data ³ 13/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Carrega regioes para a proposta em branco.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsAW10PBrc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10PBrc(nOpcx,aHeadDWA,aColsDWA)

Local nCnt1     := 0
Local nCnt2     := 0
Local nCnt3     := 0
Local nCnt4     := 0
Local nQuery    := Iif(lPraca,1,2)
Local cQuery    := ''
Local cAliasQry := GetNextAlias()
Local aArea     := GetArea()
Local aRegOri   := TmsNivSup(cCdrOri)
Local aRegDes   := TmsNivSup(cCdrDes)
Local cRegOri   := ''
Local cRegDes   := ''
Local aAjuste   := {}
Local cRegSel   := ''
Local aCodReg   := {}
Local cRegAju   := ''
Local cFilAtu   := cFilAnt
Local cCompAju  := ''
Local aStruDWD  := DWD->(dbStruct())
Local cItem     := ''
Local nA        := 0
Local nB        := 0
Local nItem     := 0
Local cCodPas   := ''
Local nPCodPas  := 0
Local nPColDWA  := 0
Local nPPasDWA  := GDFieldPos('DWA_CODPAS',aHeadDWA)
Local nPCodReg  := GdFieldPos("DWD_CODREG")
Local cCodReg   := ''
Local cPriori   := ''
Local lOk       := .T.
Local cCdROri	:= ''

If nOpcx <> 3 
	cQuery := "SELECT DWD.*, DUY_DESCRI DESCRI, DUY_EST EST FROM "
	cQuery += RetSqlName("DWD")+" DWD, "
	cQuery += RetSqlName("DUY")+" DUY  "
	cQuery += " WHERE DWD.DWD_FILIAL = '"+xFilial("DWD")+"'"
	cQuery += "   AND DWD.DWD_FILORI = '"+DW7->DW7_FILORI+"'"
	cQuery += "   AND DWD.DWD_NUMPRO = '"+DW7->DW7_NUMPRO+"'"
	cQuery += "   AND DWD.D_E_L_E_T_ = ' '"
	cQuery += "   AND DUY.DUY_FILIAL = '"+xFilial("DUY")+"'"
	cQuery += "   AND DUY.DUY_GRPVEN = DWD_CODREG"
	cQuery += "   AND DUY.D_E_L_E_T_ = ' '"
	cQuery += " ORDER BY DWD_FILIAL, DWD_CODPAS, DWD_CODREG "
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
	For nCnt3 := 1 To Len(aStruDWD)
		If aStruDWD[nCnt3][2]<>"C"
			TcSetField(cAliasQry,aStruDWD[nCnt3][1],aStruDWD[nCnt3][2],aStruDWD[nCnt3][3],aStruDWD[nCnt3][4])
		EndIf
	Next nCnt3
	While (cAliasQry)->(!Eof())
		cCodPas := (cAliasQry)->DWD_CODPAS
		aCols   := {}
		While (cAliasQry)->(!Eof()) .And. (cAliasQry)->DWD_CODPAS == cCodPas
			If (nPCodPas := Ascan(aDesEst, { | e | e[1] == cCodPas })) == 0
				aAdd( aDesEst, { cCodPas, {}, aClone(aHeader) } )
				nPCodPas := Len(aDesEst)
			EndIf							
			//-- Inclui nova linha no aCols
			TMSA210Cols()
			nB := Len(aCols)
			For nA := 1 To Len(aHeader)
				If AllTrim(aHeader[nA,2]) == "DWD_REGIAO"
					GDFieldPut('DWD_REGIAO',(cAliasQry)->DESCRI,nB)	
				ElseIf AllTrim(aHeader[nA,2]) == "DWD_EST"
					GDFieldPut('DWD_EST'   ,(cAliasQry)->EST,nB)
				ElseIf aHeader[nA,10] == "V"
					GdFieldPut(aHeader[nA,2],CriarVar(aHeader[nA,2],.T.))
				Else
					GdFieldPut(aHeader[nA,2],(cAliasQry)->(FieldGet(FieldPos(aHeader[nA,2]))),nB)
				EndIf
			Next nA
			Aadd(aDesEst[nPCodPas,2],AClone(aCols[nB]))
			(cAliasQry)->(dbSkip())
		EndDo
	EndDo
	(cAliasQry)->(DbCloseArea())
EndIf

If nOpcx == 3 .Or. nOpcx == 4	
	For nCnt1 := 1 To Len(aColsDWA)
		If !Empty(cCompAju)
			cCompAju += "',"			
		EndIf
		cCompAju += "'"+GDFieldGet("DWA_CODPAS",nCnt1,,aHeadDWA,aColsDWA)
	Next nCnt1
	If !Empty(cCompAju)
		cCompAju += "'"
	EndIf		
	
	If M->DW7_TIPFRE != StrZero(2,Len(DW5->DW5_TIPFRE)) //-- CIF e CIF/FOB
		For nCnt1 := 1 To Len(aRegOri)
			If lPraca .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROPCA") == "2"
				Loop
			ElseIf lCapIntP .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROCPP") == "2"
				Loop
			ElseIf lCapInt  .And. Posicione("DWM",2,xFilial("DWM")+aRegOri[nCnt1],"DWM_PROCPI") == "2"
				Loop
			EndIf
			If !Empty(cRegOri)
				cRegOri += "',"
			EndIf
			cRegOri += "'"+aRegOri[nCnt1]
		Next nCnt1
		If !Empty(cRegOri)
			cRegOri += "'"
		EndIf
	Else
		For nCnt1 := 1 To Len(aRegDes)
			If lPraca .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROPCA") == "2"
				Loop
			ElseIf lCapIntP .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROCPP") == "2"
				Loop
			ElseIf lCapInt  .And. Posicione("DWM",2,xFilial("DWM")+aRegDes[nCnt1],"DWM_PROCPI") == "2"
				Loop
			EndIf
			If !Empty(cRegDes)
				cRegDes += "',"
			EndIf
			cRegDes += "'"+aRegDes[nCnt1]
		Next nCnt1
		If !Empty(cRegDes)
			cRegDes += "'"
		EndIf
	EndIf
	
	For nCnt1 := 1 To Len(aEstados)
		//-- Somente estados marcados
		If !aEstados[nCnt1,1]
			Loop
		EndIf
		If !Empty(aEstados[nCnt1,2])
			cRegSel += aEstados[nCnt1,2]+";"
		EndIf
	Next nCnt1
	
	For nCnt1 := 1 To Len(cRegSel) Step 3
		Aadd(aAjuste,{Substr(cRegSel,nCnt1,2),Iif(M->DW7_TIPFRE != "2","E","F")})
	Next nCnt1
	
	cCdROri	:= GetMv("MV_CDRORI",,"")
	
	For nCnt1 := 1 To Len(aAjuste)
		If aAjuste[nCnt1,2] == "F" //-- Filial
			cFilAnt := aAjuste[nCnt1,1]
			aCodReg := TmsNivSup(cCdROri)
			If aCodReg == NIL .Or. Empty(aCodReg)
				aCodReg := { cCdROri }
			EndIf
			cRegAju := ""
			For nCnt3 := 1 To Len(aCodReg)
				If !Empty(cRegAju)
					cRegAju += "',"
				EndIf
				cRegAju += "'"+aCodReg[nCnt3]
			Next nCnt3
			If !Empty(cRegAju)
				cRegAju += "'"
			EndIf
			cFilAnt := cFilAtu
		Else
			cRegAju := "'"+aAjuste[nCnt1,1]+"'"
		EndIf
		For nCnt4 := 1 To nQuery
			cQuery := "SELECT CODPAS, CDRORI, CDRDES, MIN(DESCRI) DESCRI, MIN(EST) EST, MIN(PRIORI) PRIORI FROM ( "
			cQuery += "SELECT DT1_CODPAS CODPAS, DT1_CDRORI CDRORI,"+Iif(nCnt4 == 2,"DWL_CDRDES CDRDES","DT1_CDRDES CDRDES")+", DUY_DESCRI DESCRI, DUY_EST EST, DWM_PRIORI PRIORI "
			cQuery += "  FROM "
			cQuery += RetSqlName("DT1")+" DT1, "
			If lPraca //-- Praça a Praça
				cQuery += RetSqlName("DUY")+" DUY "
				cQuery += "LEFT JOIN "
				cQuery += RetSqlName("DWM")+" DWM "
				cQuery += " ON   DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
				cQuery += " AND  DWM.DWM_CODREG  = DUY_GRPVEN "
				cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
				cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
			Else
				//-- Capital/Interior Padrão e Capital/Interior
				If nCnt4 == 1
					cQuery += RetSqlName("DUY")+" DUY, "
					cQuery += RetSqlName("DWM")+" DWM  "
				Else
					cQuery += RetSqlName("DUY")+" DUY "
					cQuery += "LEFT JOIN "
					cQuery += RetSqlName("DWM")+" DWM "
					cQuery += " ON   DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND  DWM.DWM_CODREG  = DUY_GRPVEN "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' ', "
					cQuery += RetSqlName("DWL")+" DWL "
				EndIf
			EndIf			
			cQuery += " WHERE  DUY.DUY_FILIAL  = '"+xFilial("DUY")+"' "
			If aAjuste[nCnt1,2] == "E" //-- Estado
				cQuery += "AND  DUY.DUY_EST     = "+cRegAju
			Else //-- Filial ou Regiao 
				cQuery += "AND  DUY.DUY_GRPVEN IN ("+cRegAju+")"
			EndIf
			cQuery += " AND NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWM")+" DWM2"
			cQuery += "                   WHERE DWM2.DWM_FILIAL = '"+xFilial("DWM")+"'"
			cQuery += "                     AND DWM2.DWM_CODREG = DUY_GRPVEN"
			If lPraca //-- Praca a Praca
				cQuery += "                  AND DWM2.DWM_PROPCA = '2'"
			ElseIf lCapIntP //-- Capital Interior Padrao
				cQuery += "                  AND DWM2.DWM_PROCPP = '2'"
			ElseIf lCapInt  //-- So Capital Interior
				cQuery += "                  AND DWM2.DWM_PROCPI = '2'"
			EndIf
			cQuery += "                     AND DWM2.D_E_L_E_T_ = ' ')"
			cQuery += "   AND  DUY.D_E_L_E_T_  = ' '"
		  	If !lPraca .And. M->DW7_TIPFRE  != "2" //-- Capital/Interior Padrão e Capital/Interior (CIF) ou (CIF/FOB)
				If nCnt4 == 1
					cQuery += " AND  DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND (DWM.DWM_CODREG  = DUY_GRPVEN OR DWM.DWM_EST = DUY_GRPVEN) "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
					cQuery += " AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWL")+" DWL "
					cQuery += "                    WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += "                      AND DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += "                      AND DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += "                      AND DWL.D_E_L_E_T_  = ' ' )" 
				Else
					cQuery += " AND  DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += " AND  DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += " AND  DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += " AND  DWL.D_E_L_E_T_  = ' '"
				EndIf
			EndIf
			cQuery += "   AND  DT1.DT1_FILIAL  = '"+xFilial("DT1")+"'"
			cQuery += "   AND  DT1.DT1_TABFRE  = '"+M->DW7_TABFRE+"'"
			cQuery += "   AND  DT1.DT1_TIPTAB  = '"+M->DW7_TIPTAB+"'"
			If M->DW7_TIPFRE  != "2" //-- CIF ou CIF/FOB
				cQuery += "AND  DT1.DT1_CDRORI IN ("+cRegOri+") "
			   If lPraca //-- Praca a Praca
					cQuery += " AND  DT1.DT1_CDRDES  = DUY_GRPVEN "
				Else					
			   	If nCnt4 == 1
						cQuery += " AND  DT1.DT1_CDRDES  = DUY_GRPVEN "
					Else
						cQuery += " AND  DT1.DT1_CDRDES  = DWL_CDRBAS "
					EndIf					
				EndIf				
			Else
				cQuery += "AND  DT1.DT1_CDRORI  = DUY_GRPVEN "
				cQuery += "AND  DT1.DT1_CDRDES IN ("+cRegDes+") "
			EndIf
			If !Empty(M->DW7_CODPRO)
				cQuery += " "
				cQuery += "AND (DT1.DT1_CODPRO  = '"+M->DW7_CODPRO+"' OR DT1.DT1_CODPRO = ' ')"
			EndIf				
			cQuery += "   AND  DT1.DT1_CODPAS IN ("+cCompAju+")"
			cQuery += "   AND  DT1.D_E_L_E_T_  = ' '"
			If nOpcx == 4
				cQuery += "AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWD")+" DWD2 "
				cQuery += "                   WHERE DWD2.DWD_FILIAL = '"+xFilial("DWD")+"'"
				cQuery += "                     AND DWD2.DWD_FILORI = '"+DW7->DW7_FILORI+"'"
				cQuery += "                     AND DWD2.DWD_NUMPRO = '"+DW7->DW7_NUMPRO+"'"
				cQuery += "                     AND DWD2.DWD_CODPAS = DT1_CODPAS"
				cQuery += "                     AND DWD2.DWD_CODREG = DT1_CDRDES"
				cQuery += "                     AND DWD2.D_E_L_E_T_ = ' ' )"
			EndIf				
			cQuery += " UNION ALL "
			cQuery += "SELECT DTG_CODPAS CODPAS, DT0_CDRORI CDRORI,"+Iif(nCnt4 == 2,"DWL_CDRDES CDRDES","DT0_CDRDES CDRDES")+", DUY_DESCRI DESCRI, DUY_EST EST, DWM_PRIORI PRIORI "
			cQuery += "  FROM "
			cQuery += RetSqlName("DT0")+" DT0, "
			cQuery += RetSqlName("DTG")+" DTG, "
			If lPraca //-- Praça a Praça
				cQuery += RetSqlName("DUY")+" DUY "
				cQuery += "LEFT JOIN "
				cQuery += RetSqlName("DWM")+" DWM "
				cQuery += " ON   DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
				cQuery += " AND  DWM.DWM_CODREG  = DUY_GRPVEN"
				cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
				cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
			Else			
				//-- Capital/Interior Padrão e Capital/Interior
				If nCnt4 == 1
					cQuery += RetSqlName("DUY")+" DUY, "
					cQuery += RetSqlName("DWM")+" DWM  "
				Else
					cQuery += RetSqlName("DUY")+" DUY  "
					cQuery += "LEFT JOIN "
					cQuery += RetSqlName("DWM")+" DWM "
					cQuery += " ON   DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND  DWM.DWM_CODREG  = DUY_GRPVEN "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' ', "
					cQuery += RetSqlName("DWL")+" DWL  "
				EndIf
			EndIf			
			cQuery += " WHERE  DUY.DUY_FILIAL  = '"+xFilial("DUY")+"' "
			If aAjuste[nCnt1,2] == "E" //-- Estado
				cQuery += "AND  DUY.DUY_EST     = "+cRegAju
			Else //-- Filial ou Regiao
				cQuery += "AND  DUY.DUY_GRPVEN IN ("+cRegAju+")"
			EndIf
			cQuery += " AND NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWM")+" DWM2"
			cQuery += "                   WHERE DWM2.DWM_FILIAL = '"+xFilial("DWM")+"'"
			cQuery += "                     AND DWM2.DWM_CODREG = DUY_GRPVEN"
			If lPraca //-- Praca a Praca
				cQuery += "                  AND DWM2.DWM_PROPCA = '2'"
			ElseIf lCapIntP //-- Capital Interior Padrao
				cQuery += "                  AND DWM2.DWM_PROCPP = '2'"
			ElseIf lCapInt  //-- So Capital Interior
				cQuery += "                  AND DWM2.DWM_PROCPI = '2'"
			EndIf
			cQuery += "                     AND DWM2.D_E_L_E_T_ = ' ')"
			cQuery += "   AND  DUY.D_E_L_E_T_  = ' '"
			If !lPraca .And. M->DW7_TIPFRE != "2" //-- Capital/Interior Padrão e Capital/Interior (CIF) ou (CIF/FOB)
				If nCnt4 == 1
					cQuery += " AND  DWM.DWM_FILIAL  = '"+xFilial("DWM")+"' "
					cQuery += " AND (DWM.DWM_CODREG  = DUY_GRPVEN OR DWM.DWM_EST = DUY_GRPVEN) "
					cQuery += " AND (DWM.DWM_TIPTRA  = ' ' OR DWM.DWM_TIPTRA = '"+M->DW7_TIPTRA+"') "
					cQuery += " AND  DWM.D_E_L_E_T_  = ' '"
					cQuery += " AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWL")+" DWL "
					cQuery += "                    WHERE DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += "                      AND DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += "                      AND DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += "                      AND DWL.D_E_L_E_T_  = ' ' )" 
				Else
					cQuery += " AND  DWL.DWL_FILIAL  = '"+xFilial("DWL")+"' "
					cQuery += " AND  DWL.DWL_CDRORI IN ("+cRegOri+") "
					cQuery += " AND  DWL.DWL_CDRDES  = DUY_GRPVEN "  
					cQuery += " AND  DWL.D_E_L_E_T_  = ' '"
				EndIf				
			EndIf
			cQuery += "   AND  DT0.DT0_FILIAL  = '"+xFilial("DT0")+"'"
			cQuery += "   AND  DT0.DT0_TABFRE  = '"+M->DW7_TABFRE+"' "
			cQuery += "   AND  DT0.DT0_TIPTAB  = '"+M->DW7_TIPTAB+"' "
			If M->DW7_TIPFRE  != "2" //-- CIF ou CIF/FOB
				cQuery += "AND  DT0.DT0_CDRORI IN ("+cRegOri+") "
			   If lPraca //-- Praca a Praca
					cQuery += " AND  DT0.DT0_CDRDES  = DUY_GRPVEN "
				Else					
			   	If nCnt4 == 1
						cQuery += " AND  DT0.DT0_CDRDES  = DUY_GRPVEN "
					Else
						cQuery += " AND  DT0.DT0_CDRDES  = DWL_CDRBAS "
					EndIf					
				EndIf				
			Else
				cQuery += "AND  DT0.DT0_CDRORI  = DUY_GRPVEN "
				cQuery += "AND  DT0.DT0_CDRDES  = '"+cCdrDes+"'"
			EndIf
			If !Empty(M->DW7_CODPRO)
				cQuery += " "
				cQuery += "AND (DT0.DT0_CODPRO  = '"+M->DW7_CODPRO+"' OR DT0.DT0_CODPRO = ' ')"
			EndIf				
			cQuery += "   AND  DT0.DT0_TABTAR <> ' '"
			cQuery += "   AND  DT0.D_E_L_E_T_  = ' '"
			cQuery += "   AND  DTG.DTG_FILIAL  = '"+xFilial("DTG")+"'"
			cQuery += "   AND  DTG.DTG_TABFRE  = DT0_TABFRE"
			cQuery += "   AND  DTG.DTG_TIPTAB  = DT0_TIPTAB"
			cQuery += "   AND  DTG.DTG_TABTAR  = DT0_TABTAR"
			cQuery += "   AND  DTG.DTG_CODPAS IN ("+cCompAju+")"
			cQuery += "   AND  DTG.D_E_L_E_T_  = ' ' "
			If nOpcx == 4
				cQuery += "AND  NOT EXISTS ( SELECT 1 FROM "+RetSqlName("DWD")+" DWD2 "
				cQuery += "                   WHERE DWD2.DWD_FILIAL = '"+xFilial("DWD")+"'"
				cQuery += "                     AND DWD2.DWD_FILORI = '"+DW7->DW7_FILORI+"'"
				cQuery += "                     AND DWD2.DWD_NUMPRO = '"+DW7->DW7_NUMPRO+"'"
				cQuery += "                     AND DWD2.DWD_CODPAS = DTG_CODPAS"
				cQuery += "                     AND DWD2.DWD_CODREG = DT0_CDRDES"
				cQuery += "                     AND DWD2.D_E_L_E_T_ = ' ' )"
			EndIf
			cQuery += " ) AJUCLI "
			cQuery += " GROUP  BY CODPAS,CDRORI,CDRDES"
			cQuery += " ORDER  BY CODPAS,PRIORI,CDRORI,CDRDES"
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.T.,.T.)
			If (cAliasQry)->(Eof())
				(cAliasQry)->(dbCloseArea())
			Else			
				While (cAliasQry)->(!Eof())
					cCodPas := (cAliasQry)->CODPAS
					aCols   := {}
					While (cAliasQry)->(!Eof()) .And. (cAliasQry)->CODPAS == cCodPas
						If M->DW7_TIPFRE != "2" //-- CIF ou CIF/FOB
							cCodReg := (cAliasQry)->CDRDES
						Else
							cCodReg := (cAliasQry)->CDRORI
						EndIf							
					
						If lTMW10FPB
							lOk := ExecBlock("TMW10FPB",.F.,.F.,{ cCodPas, M->DW7_TIPFRE, cCodReg })
							If ValType(lOk) <> "L"
								lOk := .T.
							EndIf
							If !lOk
								(cAliasQry)->(dbSkip())
								Loop
							EndIf								
						EndIf
						
						If (nPCodPas := Ascan(aDesEst, { | e | e[1] == cCodPas })) == 0
							aAdd( aDesEst, { cCodPas, {}, aClone(aHeader) } )
							nPCodPas := Len(aDesEst)
						EndIf
						If Ascan(aDesEst[nPCodPas,2],{| e | e[nPCodReg] == cCodReg }) > 0
							(cAliasQry)->(dbSkip())
							Loop
						EndIf
						//-- Inclui nova linha na aCols
						TMSA210Cols()
						nB := Len(aCols)
						If (nItem := Len(aDesEst[nPCodPas,2])) == 0
					   		cItem := StrZero(0,Len(DWD->DWD_ITEM))
						Else            
							If Empty(cItem)   
								cItem :=StrZero(nItem,Len(DWD->DWD_ITEM))
							Else    
								cItem :=GDFieldGet('DWD_ITEM',nItem,,AClone(aDesEst[nPCodPas,3]),AClone(aDesEst[nPCodPas,2]))
							EndIf   
						EndIf
						If Empty((cAliasQry)->PRIORI)
							cPriori := Replicate("9",Len(DWM->DWM_PRIORI))
						Else
							cPriori := (cAliasQry)->PRIORI
						EndIf							
						GDFieldPut('DWD_ITEM'  ,Soma1(cItem)       ,nB)
						GDFieldPut('DWD_CODREG',cCodReg            ,nB)
						GDFieldPut('DWD_REGIAO',(cAliasQry)->DESCRI,nB)
						GDFieldPut('DWD_EST'   ,(cAliasQry)->EST   ,nB)
						GDFieldPut('DWD_PRIORI',cPriori            ,nB) 
				
						//-- Inicia valores dos componentes
						If (nPColDWA := Ascan(aColsDWA,{ | e | e[nPPasDWA] == cCodPas })) > 0
							GdFieldPut('DWD_PERDES',GdFieldGet('DWA_PERDES',nPColDWA,,aHeadDWA,aColsDWA),nB)
							GdFieldPut('DWD_PERACR',GdFieldGet('DWA_PERACR',nPColDWA,,aHeadDWA,aColsDWA),nB)
							GdFieldPut('DWD_PERAJU',GdFieldGet('DWA_PERAJU',nPColDWA,,aHeadDWA,aColsDWA),nB)
							GdFieldPut('DWD_INTERV',GdFieldGet('DWA_INTERV',nPColDWA,,aHeadDWA,aColsDWA),nB)
							GdFieldPut('DWD_VALMIN',GdFieldGet('DWA_VALMIN',nPColDWA,,aHeadDWA,aColsDWA),nB)
							GdFieldPut('DWD_PONPER',GdFieldGet('DWA_PONPER',nPColDWA,,aHeadDWA,aColsDWA),nB)
						EndIf							
						
						aCols[nB,Len(aHeader)+1] := (nOpcx == 4)
						
						Aadd(aDesEst[nPCodPas,2],AClone(aCols[nB]))
						
						(cAliasQry)->(dbSkip())
					EndDo
				EndDo
				(cAliasQry)->(dbCloseArea())
			EndIf
		Next nCnt4
	Next nCnt1	
EndIf

//-- Permite manipulacao do ARRAY dos destinos/origens (Proposta em Branco)
If lTMW10PBR
	aDesUsr := ExecBlock("TMW10PBR",.F.,.F.,{ AClone(aDesEst), M->DW7_TIPFRE })
	If ValType(aDesUsr) == "A" .And. ( Len(aDesUsr) == Len(aDesEst) )
		aDesEst := AClone(aDesUsr)
	EndIf
EndIf	
	
RestArea( aArea )

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10CDW9 ³ Autor ³ Eduardo de Souza     ³ Data ³ 19/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta DW9                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10CDW9()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10CDW9()

Local oTempTable := NIL
Local aCampos    := {}
Local cAliasTRB  := CriaTrab(NIL,.F.)
Local cAliasTRB1 := CriaTrab(NIL,.F.)
Local aOldRot    := aClone(aRotina)
Local aPswRet	  := PswRet()
Local cUsr       := If(Len(aPswRet) >0,aPswRet[1,1],"")
Local aGrp       := If(Len(aPswRet) >0,aPswRet[1,10],{})
Local cGrupos    := ''
Local nCnt       := 0
Local aArea      := GetArea()
Local aPesqui    := {}
Private nOpcSel  := 0

//-- Salva Area
SaveInter()

//-- Armazena grupos do usuario
For nCnt := 1 To Len(aGrp)
   cGrupos += "'" + aGrp[nCnt] + "',"
Next nCnt
cGrupos := Substr(cGrupos,1,Len(cGrupos) - 1)

Var_Ixb := {}

Aadd(aCampos, { "CODNEG"  , "C", TamSX3("DW5_CODNEG")[1], 0 })
Aadd(aCampos, { "DESNEG"  , "C", TamSX3("DW5_DESNEG")[1], 0 })

/* Cria o arquivo de trabalho e seu primeiro indice. */
oTempTable := FWTemporaryTable():New(cAliasTRB)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"CODNEG"} )
oTempTable:AddIndex("02", {"DESNEG"} )
oTempTable:Create()

cQuery := " SELECT DW5_CODNEG, DW5_DESNEG  "
cQuery += "   FROM " + RetSqlName("DWN") + " DWN "
cQuery += "   JOIN " + RetSqlName("DW5") + " DW5 "
cQuery += "     ON  DW5_FILIAL = '" + xFilial("DW5")+ "' "
cQuery += "     AND DW5_CODNEG = DWN_CODNEG "
cQuery += "     AND DW5_DATINI <= '" + DtoS(dDataBase) + "' "
cQuery += "     AND (DW5_DATFIM >= '" + DtoS(dDataBase) + "' Or DW5_DATFIM = ' ') "
cQuery += "     AND DW5.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DWN_FILIAL = '" + xFilial("DWN")+ "' "
If !Empty(cGrupos)
	cQuery += "     AND ( DWN_USER   = '" + cUsr + "' "
	cQuery += "        OR DWN_GRUSER IN ( "+cGrupos+" ) )"
Else
	cQuery += "     AND DWN_USER = '" + cUsr + "' "
EndIf
cQuery += "     AND DWN.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)

//-- Atualiza arquivoo de trabalho, utilizado para apresentacao dos dados no MaWndBrowse.
While (cAliasTRB1)->(!Eof())
	RecLock(cAliasTRB,.T.)
	(cAliasTRB)->CODNEG := (cAliasTRB1)->DW5_CODNEG
	(cAliasTRB)->DESNEG := (cAliasTRB1)->DW5_DESNEG
	MsUnlock()
	(cAliasTRB1)->(DbSkip())
EndDo
(cAliasTRB1)->(DbCloseArea())
RestArea( aArea )

aCampos := {}
Aadd( aCampos, { "CODNEG" , PesqPict("DW5","DW5_CODNEG"), RetTitle("DW5_CODNEG") , TamSX3("DW5_CODNEG")[1] } )
Aadd( aCampos, { "DESNEG" , PesqPict("DW5","DW5_DESNEG"), RetTitle("DW5_DESNEG") , TamSX3("DW5_DESNEG")[1] } )
	
aRotina	:= { {STR0028 ,"TMSConfSel",0,2,,,.T.} } //"&Confirmar"
	
(cAliasTRB)->(DbGotop())
Aadd(aPesqui,{"Codigo",1})
Aadd(aPesqui,{"Descricao",2})

MaWndBrowse(0,0,300,600,STR0049,cAliasTRB,aCampos,aRotina,,,,.T.,,,aPesqui,"",.F.)
	
Var_Ixb := (cAliasTRB)->CODNEG
	
//-- Apaga os arquivos temporarios
oTempTable:Delete()

aRotina := aClone(aOldRot)

//-- Restaura Area
RestArea( aArea )
RestInter()

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10VDW5 ³ Autor ³ Eduardo de Souza     ³ Data ³ 19/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao do tipo de negociacao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10VDW5()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10VDW5()

Local cAliasTRB1 := GetNextAlias()
Local aPswRet	  := PswRet()
Local cUsr       := If( Len(aPswRet) > 0, aPswRet[1,1],"")
Local aGrp       := If( Len(aPswRet) > 0, aPswRet[1,10],{})
Local cGrupos    := ''
Local lRet       := .F.
Local nCnt       := 0
Local aArea      := GetArea()

//-- Armazena grupos do usuario
For nCnt := 1 To Len(aGrp)
   cGrupos += "'" + aGrp[nCnt] + "',"
Next nCnt
cGrupos := Substr(cGrupos,1,Len(cGrupos) - 1)

cQuery := " SELECT COUNT(DWN_FILIAL) CNT "
cQuery += "   FROM " + RetSqlName("DWN") + " DWN "
cQuery += "   JOIN " + RetSqlName("DW5") + " DW5 "
cQuery += "     ON  DW5_FILIAL = '" + xFilial("DW5")+ "' "
cQuery += "     AND DW5_CODNEG = DWN_CODNEG "
cQuery += "     AND DW5_DATINI <= '" + DtoS(dDataBase) + "' "
cQuery += "     AND (DW5_DATFIM >= '" + DtoS(dDataBase) + "' Or DW5_DATFIM = ' ') "
cQuery += "     AND DW5.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DWN_FILIAL = '" + xFilial("DWN")+ "' "
cQuery += "     AND DWN_CODNEG = '" + M->DW7_CODNEG + "' "
If !Empty(cGrupos)
	cQuery += "     AND ( DWN_USER   = '" + cUsr + "' "
	cQuery += "        OR DWN_GRUSER IN ( "+cGrupos+" ) )"
Else
	cQuery += "     AND DWN_USER = '" + cUsr + "' "
EndIf
cQuery += "     AND DWN.D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)

//-- Atualiza arquivoo de trabalho, utilizado para apresentacao dos dados no MaWndBrowse.
If (cAliasTRB1)->CNT > 0
	lRet := .T.
Else
	Help("",1,"TMSAW1042",,STR0134,1) //"Negociação não liberada para este usuário."
EndIf

(cAliasTRB1)->(DbCloseArea())

RestArea( aArea )

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10ACli³ Autor ³ Eduardo de Souza     ³ Data ³ 06/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inclusao do cliente na aprovacao da proposta.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10ACli() 				                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10ACli()

Static lTMW10SA1 := ExistBlock("TMW10SA1")
Local aCposUsr   := {}
Local nCnt       := 0

//-- Campos de usuario
If lTMW10SA1
	aCposUsr := ExecBlock("TMW10SA1",.F.,.F.)
	If ValType(aCposUsr) <> 'A'
		aCposUsr := {}
	EndIf
EndIf

M->A1_FILIAL := xFilial("SA1")
M->A1_COD    := cCodCli
M->A1_LOJA   := cLojCli
M->A1_NOME   := M->US_NOME	
M->A1_NREDUZ := M->US_NREDUZ
M->A1_CGC    := M->US_CGC
M->A1_DDD    := M->US_DDD
M->A1_TEL    := M->US_TEL
M->A1_FAX    := M->US_FAX
M->A1_EMAIL  := M->US_EMAIL
M->A1_HPAGE  := M->US_URL
M->A1_SATIV1 := M->US_SATIV
M->A1_END    := M->US_END
M->A1_MUN    := M->US_MUN
M->A1_EST    := M->US_EST
M->A1_CEP    := M->US_CEP
M->A1_TIPO   := M->US_TIPO
//-- Alimenta os campos de usuario
For nCnt := 1 To Len(aCposUsr)
	&('M->'+aCposUsr[nCnt,1]) := aCposUsr[nCnt,2]
Next nCnt

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10CDW0 ³ Autor ³ Eduardo de Souza     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta DW0                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSW10CDW0()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10CDW0()

Local oTempTable  := NIL
Local aCampos     := {}
Local cAliasTRB   := CriaTrab(NIL,.F.)
Local cAliasTRB1  := CriaTrab(NIL,.F.)
Local aOldRot     := aClone(aRotina)
Local aPesqui     := {}
Local cFilAli     := TMSAW10Ali() //-- Filiais Alianca
Local cRegiao     := ''
Local aSx3Box     := {}
Local cCatGrp     := ''
Local aArea       := GetArea()
Private nOpcSel   := 0

//-- Salva Area
SaveInter()

If M->DW7_TIPFRE <> StrZero(2,Len(DW7->DW7_TIPFRE)) //-- FOB
	cRegiao := TMSW10Reg(,M->DW7_TIPFRE) //-- Regiao Origem dos estados selecionados
EndIf

Var_Ixb := {}

Aadd(aCampos, { "GRPVEN"  , "C", TamSX3("DUY_GRPVEN")[1], 0 })
Aadd(aCampos, { "DESCRI"  , "C", TamSX3("DUY_DESCRI")[1], 0 })
Aadd(aCampos, { "EST"     , "C", TamSX3("DUY_EST"   )[1], 0 })
Aadd(aCampos, { "FILDES"  , "C", TamSX3("DUY_FILDES")[1], 0 })
Aadd(aCampos, { "CATGRP"  , "C", 30, 0 })

oTempTable := FWTemporaryTable():New(cAliasTRB)
oTempTable:SetFields( aCampos )
oTempTable:AddIndex("01", {"GRPVEN"} )
oTempTable:AddIndex("02", {"DESCRI"} )
oTempTable:Create()

cQuery := " SELECT DUY_GRPVEN, DUY_DESCRI, DUY_EST, DUY_FILDES, DUY_CATGRP "
cQuery += "   FROM " + RetSqlName("DUY")
cQuery += "   WHERE DUY_FILIAL = '" + xFilial("DUY") + "' "
If !Empty(cRegiao)
	cQuery += "     AND DUY_GRPVEN IN ( " + cRegiao + " ) "
Else
	cQuery += "     AND DUY_FILDES <> ' ' "
EndIf
If !Empty(cFilAli)
	cQuery += "     AND DUY_FILDES NOT IN ( " + cFilAli + " ) "
EndIf
cQuery += "     AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB1, .F., .T.)

//-- Atualiza arquivoo de trabalho, utilizado para apresentacao dos dados no MaWndBrowse.
While (cAliasTRB1)->(!Eof())
	aSx3Box := RetSx3Box( Posicione('SX3', 2, 'DUY_CATGRP', 'X3CBox()' ),,, 1 )
	cCatGrp := AllTrim( aSx3Box[ Ascan( aSx3Box, { |x| x[ 2 ] == (cAliasTRB1)->DUY_CATGRP } ) , 3 ] )
	RecLock(cAliasTRB,.T.)
	(cAliasTRB)->GRPVEN := (cAliasTRB1)->DUY_GRPVEN
	(cAliasTRB)->DESCRI := (cAliasTRB1)->DUY_DESCRI
	(cAliasTRB)->EST    := (cAliasTRB1)->DUY_EST
	(cAliasTRB)->FILDES := (cAliasTRB1)->DUY_FILDES
	(cAliasTRB)->CATGRP := cCatGrp
	MsUnlock()
	(cAliasTRB1)->(DbSkip())
EndDo
(cAliasTRB1)->(DbCloseArea())
RestArea( aArea )

aCampos := {}
Aadd(aCampos, { "GRPVEN"  , PesqPict("DUY","DUY_GRPVEN"), RetTitle("DUY_GRPVEN") , TamSX3("DUY_GRPVEN")[1] } )
Aadd(aCampos, { "DESCRI"  , PesqPict("DUY","DUY_DESCRI"), RetTitle("DUY_DESCRI") , TamSX3("DUY_DESCRI")[1] } )
Aadd(aCampos, { "EST"     , PesqPict("DUY","DUY_EST")   , RetTitle("DUY_EST")    , TamSX3("DUY_EST")[1]    } )
Aadd(aCampos, { "FILDES"  , PesqPict("DUY","DUY_FILDES"), RetTitle("DUY_FILDES") , TamSX3("DUY_FILDES")[1] } )
Aadd(aCampos, { "CATGRP"  , PesqPict("DUY","DUY_CATGRP"), RetTitle("DUY_CATGRP") , TamSX3("DUY_CATGRP")[1] } )

Aadd(aPesqui,{RetTitle("DUY_GRPVEN"),1})
Aadd(aPesqui,{RetTitle("DUY_DESCRI"),2})
aRotina	:= { {STR0028 ,"TMSConfSel",0,2,,,.T.} } //"&Confirmar"
	
(cAliasTRB)->(DbGotop())
MaWndBrowse(0,0,300,600,STR0050,cAliasTRB,aCampos,aRotina,,,,.T.,,,aPesqui,"",.F.)
	
Var_Ixb := (cAliasTRB)->GRPVEN
	
//-- Apaga os arquivos temporarios
oTempTable:Delete()

aRotina := aClone(aOldRot)

//-- Restaura Area
RestArea( aArea )
RestInter()

Return( nOpcSel == 1 )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Ali³ Autor ³Eduardo de Souza       ³ Data ³ 22/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna as filiais validas           					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSAW10Ali()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Ali()

Local cFilAli  := ''
Local aAreaSM0 := SM0->(GetArea())

If SM0->(MsSeek(cEmpAnt))
	While SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt
		If !FWLSVldEmp() >= 0
			cFilAli += ",'" + SM0->M0_CODFIL + "'"
		EndIf
		SM0->(DbSkip())
	EndDo
EndIf

RestArea( aAreaSM0 )

Return SubStr(cFilAli,2)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10Ori ³ Autor ³Eduardo de Souza       ³ Data ³ 23/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao das regioes               					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSW10Ori()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Ori(cCdrOri,cTipFre)

Local lRet := ExistCpo("DUY",cCdrOri,1)

If lRet
	If cTipFre == StrZero(1,Len(DW5->DW5_TIPFRE)) //-- CIF
		If Empty(TMSW10Reg(cCdrOri,cTipFre))
			Help("",1,"TMSAW1041",,STR0094 + Chr(13) + STR0095,1)//"Está região não está configurada para "###"filial origem ou o estado origem não foi selecionado."
			lRet := .F.
		EndIf
	Else
		If Empty(Posicione("DUY",1,xFilial("DUY")+cCdrOri,"DUY_FILDES"))
			Help("",1,"TMSAW1041",,STR0135 + Chr(13) + STR0136,1)//"Está região não está configurada para nenhuma "###"filial de destino."
			lRet := .F.
		EndIf
	EndIf
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSW10Reg ³ Autor ³Eduardo de Souza       ³ Data ³ 23/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna as regioes dos estados      					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSW10Reg()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSW10Reg(cCodReg,cTipFre)

Local cRegiao    := ""
Local aEstados1  := aClone(aEstados)
Local cFilExp 	  := SuperGetMv("MV_TMSFEXP",.F.,"")  //--1=Filiais CIF
Local cMV_FilExp := ''
Local nPosAt  	  := At("1=",cFilExp)
Local nPosAtFim  := At("2=",cFilExp)           
Local nCnt       := 0
Local cContPar   := ""  //Conteudo do Parametro  "MV_CDRORI"

Default cCodReg  := ""
Default cTipFre  := StrZero(2,Len(DW5->DW5_TIPFRE)) //-- FOB

IF nPosAt <> 0 .OR. nPosAtFim <> 0
	cMV_FilExp := Subs(cFilExp,nPosAt+2,nPosAtFim-3)
Else
	cMV_FilExp := cFilExp	
EndIf	


//-- Marca somente os estados atendidos pela transportadora.
If cTipFre == StrZero(2,Len(DW5->DW5_TIPFRE)) //-- FOB
	ASort( aEstados1,,,{|x,y| x[1] > y[1] })
	For nCnt := 1 To Len(aEstados1)
		If !aEstados1[nCnt,1]
			Exit
		EndIf
		cContPar := SUPERGETMV("MV_CDRORI", .F.,"",aEstados1[nCnt,2])
		If Empty(cCodReg) .Or. ( !Empty(cCodReg) .And. Alltrim(cCodReg) == Alltrim(cContPar) )
			If !(Alltrim(cContPar) $ cRegiao)
				cRegiao += ",'" + AllTrim(cContPar) + "'"
			EndIf
		EndIf
	Next nCnt
Else
	While !Empty(cFilExp := IIF(At(",",cMv_FilExp) > 0, SubStr(cMv_FilExp,1,At(",",cMv_FilExp)-1), Padr(cMv_FilExp,Len(DW5->DW5_FILIAL))))
		If At(",",cMv_FilExp) > 0 
			cMv_FilExp := SubStr(cMv_FilExp,At(",",cMv_FilExp)+1)
		Else
			cMv_FilExp := ""
		EndIf
		cContPar := SUPERGETMV("MV_CDRORI", .F.,"", cFilExp)
		If Empty(cCodReg) .Or. ( !Empty(cCodReg) .And. Alltrim(cCodReg) == Alltrim(cContPar) )
			If !(Alltrim(cContPar) $ cRegiao)
				cRegiao += ",'" + AllTrim(cContPar) + "'"
			EndIf
		EndIf		
	EndDo
EndIf

Return SubStr(cRegiao,2)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10FExp³ Autor ³ Eduardo de Souza     ³ Data ³ 28/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza as filiais de origens                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10FExp()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10FExp(oFilExp,lFilExp)

Local nCnt       := 0
Local nPos       := 0
Local aArea      := GetArea()
Local cFilExp 	  := SuperGetMv("MV_TMSFEXP",.F.,"")  //--2=Filiais expedidoras
Local nPosAt	  := At("2=",cFilExp)
Local cMV_FilExp := ''

If nPosAt <> 0
	cMV_FilExp := Subs(cFilExp,nPosAt+2)
Else
	cMV_FilExp := cFilExp
EndIf

//-- Marca somente os estados atendidos pela transportadora.
aEval( aEstados, { |Marca| Marca[1] := .F. } )

If lFilExp
	For nCnt := 1 To Len(aEstados)
		If aEstados[nCnt,2] $ cMV_FilExp
			aEstados[nCnt,1] := .T.
		EndIf
	Next nCnt
EndIf

oFilExp:Refresh()

RestArea( aArea )

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsAW10Psq³ Autor ³ Telso Carneiro        ³ Data ³ 18/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa Regioes                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Psq(ExpO1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - List Box                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsAW10Psq(oLbx)

Local aCbx		:= {}
Local cCampo	:= ''
Local cOrd
Local lSeek		:= .F.
Local nOrdem	:= 1
Local nSeek		:= 0
Local oCbx
Local oDlg
Local oPsqGet 
Local nPosPri := GdFieldPos("DWD_PRIORI")
Local nPosEST := GdFieldPos("DWD_EST")
Local nPosREG := GdFieldPos("DWD_REGIAO")
Local nPosCOD := GdFieldPos("DWD_CODREG")

Aadd( aCbx, aHeader[nPosEST,1]+" + "+aHeader[nPosPri,1]) 
Aadd( aCbx, aHeader[nPosEST,1]+" + "+aHeader[nPosREG,1]) 
Aadd( aCbx, aHeader[nPosCOD,1])
Aadd( aCbx, aHeader[nPosREG,1]) 

cCampo := Space( 40 )

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE STR0061 //"Pesquisa"

@ 05,05 COMBOBOX oCbx VAR cOrd ITEMS aCbx SIZE 206,36 PIXEL OF oDlg ON CHANGE nOrdem := oCbx:nAt

@ 22,05 MSGET oPsqGet VAR cCampo SIZE 206,10 PIXEL

DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())
DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If	lSeek
	cCampo := AllTrim( cCampo )
	If nOrdem == 1
		ASort( aCols,,,{|x,y| x[nPosEST] + x[nPosPri] < y[nPosEST] + y[nPosPri]  })
		nSeek  := Ascan( aCols,{ |x| Alltrim(x[nPosEST]) + Alltrim(x[nPosPri]) == cCampo } )
	ElseIf nOrdem == 2 	 
		ASort( aCols,,,{|x,y| x[nPosEST] + x[nPosREG] < y[nPosEST] + y[nPosREG]  })
		nSeek  := Ascan( aCols,{ |x| Alltrim(x[nPosEST]) + Alltrim(x[nPosREG]) == cCampo } )
	ElseIf nOrdem == 3
   	ASort( aCols,,,{|x,y| x[nPosCOD] < y[nPosCOD]   })        
  		nSeek  := Ascan( aCols,{ |x| Alltrim(x[nPosCOD]) == cCampo } )
	ElseIf nOrdem == 4                                       
		ASort( aCols,,,{|x,y| x[nPosREG] < y[nPosREG]   }) 
		nSeek  := Ascan( aCols,{ |x| Alltrim(x[nPosREG]) == cCampo } )			
	EndIf
EndIf

If	nSeek > 0
	oLbx:oBrowse:nAT := nSeek
	oLbx:oBrowse:Refresh()
EndIf

oLbx:oBrowse:SetFocus()

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsAW10Pri³ Autor ³ Telso Carneiro        ³ Data ³ 27/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa Regioes                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Pri()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Pri()

Local cCod       := ''
Local cLoja      := ''
Local nCnt		  := 0 
Local bCampo     := { |nCPO| Field( nCPO ) }

//-- Inicializa variaveis de origem e destino
lGrvEst := .T.
aEstados:= {}
aDesEst := {}
cCdrOri := DW7->DW7_CDRORI
TMSAW10Reg(cCdrOri,@cRegOri)
cCdrDes := DW7->DW7_CDRDES
TMSAW10Reg(cCdrDes,@cRegDes)
cEstDW7 := DW7->DW7_ESTADO
If DW7->DW7_TIPPRC == "1"
	lPraca := .T.
ElseIf DW7->DW7_TIPPRC == "2"
	lCapIntP := .T.
ElseIf DW7->DW7_TIPPRC == "3"	
	lCapInt := .T.
EndIf
TMSAW10Est(4,.F.)       

aSUSComp:= {}
SUS->(DbSetOrder(1))
cCod  := Left(DW7->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
cLoja := Left(DW7->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
//-- armazena as informacoes do cliente, para gravar na confirmacao.
If SUS->(dbSeek(xFilial("SUS")+cCod+cLoja)) //-- Nao copia cliente
	For nCnt := 1 To SUS->(FCount())
		aADD(aSUSComp,SUS->&(Eval(bCampo,nCnt)))
	Next nCnt
	lGrvSUS := .T.
	lSUSComp:= .T.
EndIf

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsAW10Cop³ Autor ³ Telso Carneiro        ³ Data ³ 17/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Copia Proposta                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Cop()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsAW10Cop(cNumPri)

Local aAreaDW7  := {}
Local cFilOri	 := ""
Local cNumPro	 := ""
Local cNumOri   := ""
Local cMay      := ""  
Local aCampos	 := {}
Local cTexto	 := ""
Local nDiasVld  := GetMv("MV_VLDPRO",.F.,30)
Local lInclui   := Inclui
Local nCnt1     := 0
Local aRegOri   := {}
Local cRegOri   := ""            
Local aRegDes   := {}
Local cRegDes   := ""
Local cAliasDWD := CriaTrab(NIL,.F.)
Local cAliasDWK := CriaTrab(NIL,.F.)
Local lProbrc   := .F.
Local nPosAju   := 0
Local cPenden   := ""
Local aPenden   := {}
Local cCodReg   := ""  
Local nValor    := 0
Local nValMin   := 0 
Local aCampos1  := {}
Local aCampos2  := {}
Local cStatus   := ''    
Local cObs      := ''

Default cNumPri := ''

CursorWait()

Begin Transaction

	RegToMemory("DW7",.F.)
	aAreaDW7:= DW7->(GetArea())
	cFilOri := M->DW7_FILORI
	cNumPro := M->DW7_NUMPRO
	cNumOri := M->DW7_NUMPRO
	cTipFre := M->DW7_TIPFRE   
	cTabFre := M->DW7_TABFRE
	cTipTab := M->DW7_TIPTAB
	cStatus := M->DW7_STATUS  
	cObs    := MSMM(M->DW7_CODOBS)

	cMay    := AllTrim(xFilial('DW7'))+cFilOri+cNumPro
	FreeUsedCode()
	DW7->(DbSetOrder(1))
	While DW7->(dbSeek(xFilial('DW7')+cFilOri+cNumPro)) .Or. !MayIUseCode(cMay)
		//-- Confirma numero
		ConfirmSX8()
		cNumPro := CriaVar("DW7_NUMPRO")
		FreeUsedCode()
		cMay := AllTrim(xFilial('DW7'))+cFilOri+cNumPro
	EndDo
	RestArea(aAreaDW7)
	
	Aadd( aCampos, { 'DW7_FILORI', cFilOri } )
	Aadd( aCampos, { 'DW7_NUMPRO', cNumPro } )
	Aadd( aCampos, { 'DW7_DATA'  , dDatabase } )
	Aadd( aCampos, { 'DW7_PRZVLD', dDatabase + nDiasVld } )
	Aadd( aCampos, { 'DW7_USER'  , '' } )
	Aadd( aCampos, { 'DW7_USERDG', RetCodUsr() } )
	Aadd( aCampos, { 'DW7_USERAP', '' } )
	Aadd( aCampos, { 'DW7_DATAPR', CTOD(Space(8)) } )		
	Aadd( aCampos, { 'DW7_HORAPR', '' } )  		

	Aadd( aCampos, { 'DW7_NUMPRI', cNumPri } )
	Aadd( aCampos, { 'DW7_NUMORI', cNumOri } )

	If lReajuste	   
		Aadd( aCampos, { 'DW7_TIPPRO', StrZero(2,Len(DW7->DW7_TIPPRO))} )
		Aadd( aCampos, { 'DW7_STATUS', StrZero(1,Len(DW7->DW7_STATUS)) } ) //'Pendente'
		If Ascan( aPenden, { |x| x[2] == '11' } ) == 0
			Aadd( aPenden, { OemToAnsi(STR0133), '11' } ) //"Proposta de Reajuste Incompleta"
		EndIf                                                                           
	Else                                                           	
		If !Empty(DW7->DW7_CODPEN)  //Se tem ou teve Pendencia, deve copiar a Proposta com status Pendente para ser aprovado   
			Aadd( aCampos, { 'DW7_STATUS', StrZero(1,Len(DW7->DW7_STATUS)) } )		 //'Pendente'
		Else
			If cStatus != StrZero(1,Len(DW7->DW7_STATUS))  //'Pendente'
				Aadd( aCampos, { 'DW7_STATUS', StrZero(2,Len(DW7->DW7_STATUS)) } ) 	//'Em Aberto'
			EndIf
		EndIf  
	EndIf
	Aadd( aCampos, { 'DW7_CODOBS'  , '' } )
	
	TmsCopyReg( aCampos )  
	
	//Grava novo codigo para a observacao da Proposta Comercial  
	DW7->(DbSetOrder(1))
	If DW7->(dbSeek(xFilial('DW7')+cFilOri+cNumPro))
		RecLock("DW7",.F.)   	
		MSMM( &( "DW7_CODOBS" ), TamSx3( "DW7_OBS"    )[ 1 ],, cObs,1,,, 'DW7', "DW7_CODOBS" )
		MsUnlock()
	EndIf	
	RestArea(aAreaDW7)
        
	//-- Descontos
	DBSelectArea("DWA")
	DWA->(DbSetOrder(1))
	If DWA->(DBSeek(xFilial("DWA")+M->DW7_FILORI+M->DW7_NUMPRO))
		lProbrc := (DWA->DWA_PROBRC == "1") //-- Proposta em branco
		aCampos := {}
		Aadd( aCampos, { 'DWA_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWA_NUMPRO', cNumPro } )
		If lReajuste 
			Inclui := .T.  			
			Aadd( aCampos, { 'DWA_PERMDE', Criavar('DWA_PERMDE') } )
			Aadd( aCampos, { 'DWA_PERMAC', Criavar('DWA_PERMAC') } )
			Aadd( aCampos, { 'DWA_PERMAJ', Criavar('DWA_PERMAJ') } )
			aCampos2 := aClone(aCampos)
			Aadd( aCampos, { 'DWA_PERACR', Criavar('DWA_PERACR') } )
			Aadd( aCampos, { 'DWA_PERDES', Criavar('DWA_PERDES') } )
			Aadd( aCampos, { 'DWA_PERAJU', Criavar('DWA_PERAJU') } )							
			aCampos1 := aClone(aCampos)
			nPosAju := Ascan(aCampos,{|x| x[1]=='DWA_PERAJU'})						
			Inclui := lInclui                                                                        			
		EndIf
		While DWA->(!Eof()) .And. DWA->DWA_FILIAL + DWA->DWA_FILORI + DWA->DWA_NUMPRO == xFilial("DWA") + M->DW7_FILORI + M->DW7_NUMPRO
			If lReajuste         
			   If DWA->DWA_PERDES == 100
					aCampos:= aClone(aCampos2)
			   Else                               
			      If Len(aCampos) == Len(aCampos2)
						aCampos:= aClone(aCampos1)			      	
					EndIf							      
					aCampos[nPosAju,2] := IIf(DWA->DWA_PONPER = '1', 0,100)				
				EndIf
			EndIf
			TmsCopyReg( aCampos )
			DWA->(DbSkip())
		EndDo
	EndIf
	
	//-- Descontos por regiao
	DBSelectArea("DWD")
	DWD->(DbSetOrder(1))
	If DWD->(DBSeek(xFilial("DWD")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DWD_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWD_NUMPRO', cNumPro } )
		If lReajuste
			Inclui := .T.
			Aadd( aCampos, { 'DWD_PERMDE', Criavar('DWD_PERMDE') } )
			Aadd( aCampos, { 'DWD_PERMAC', Criavar('DWD_PERMAC') } )
			Aadd( aCampos, { 'DWD_PERMAJ', Criavar('DWD_PERMAJ') } )
			aCampos2 := aClone(aCampos)
			Aadd( aCampos, { 'DWD_PERACR', Criavar('DWD_PERACR') } )
			Aadd( aCampos, { 'DWD_PERDES', Criavar('DWD_PERDES') } )			
			Aadd( aCampos, { 'DWD_PERAJU', Criavar('DWD_PERAJU') } )
			aCampos1 := aClone(aCampos)
			nPosAju := Ascan(aCampos,{|x| x[1]=='DWD_PERAJU'})
			Inclui := lInclui
		EndIf
		While DWD->(!Eof()) .And. DWD->DWD_FILIAL + DWD->DWD_FILORI + DWD->DWD_NUMPRO == xFilial("DWD") + M->DW7_FILORI + M->DW7_NUMPRO
			If lReajuste 
   			If DWD->DWD_PERDES == 100
					aCampos:= aClone(aCampos2)
			   Else                               
			      If Len(aCampos) == Len(aCampos2)
						aCampos:= aClone(aCampos1)			      	
					EndIf							      
					aCampos[nPosAju,2] := IIf(DWD->DWD_PONPER = '1', 0,100)
				EndIf
			EndIf
			TmsCopyReg( aCampos )
			DWD->(DbSkip())
		EndDo
	EndIf
	
	//-- Valor Faixa
	DBSelectArea("DWB")
	DWB->(DbSetOrder(1))
	If DWB->(DBSeek(xFilial("DWB")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DWB_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWB_NUMPRO', cNumPro } )
      If lReajuste     
	      Inclui := .T.
  			Aadd( aCampos, { 'DWB_PERACR', Criavar('DWB_PERACR') } )
			Aadd( aCampos, { 'DWB_PERDES', Criavar('DWB_PERDES') } )			
			Aadd( aCampos, { 'DWB_PERAJU', Criavar('DWB_PERAJU') } )
			nPosAju := Ascan(aCampos,{|x| x[1]=='DWB_PERAJU'})			
			Inclui := lInclui
		EndIf      
		While DWB->(!Eof()) .And. DWB->DWB_FILIAL + DWB->DWB_FILORI + DWB->DWB_NUMPRO == xFilial("DWB") + M->DW7_FILORI + M->DW7_NUMPRO
			If lReajuste 
				aCampos[nPosAju,2] := IIf(DWB->DWB_PONPER = '1', 0,100)
			EndIf
			TmsCopyReg( aCampos )
			DWB->(DbSkip())
		EndDo
	EndIf
	
	//-- Cliente
	If Empty(M->DW7_CODCLI) .And. Empty(M->DW7_LOJCLI)
		DBSelectArea("SUS")
		SUS->(DbSetOrder(1))
		cCod  := Left(M->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
		cLoja := Left(M->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
		aCampos := {}
		Aadd( aCampos, { 'US_COD' , cNumPro } )
		Aadd( aCampos, { 'US_LOJA', cFilOri } )
		
		If SUS->(DBSeek(xFilial("SUS")+cCod+cLoja))
			TmsCopyReg( aCampos )
		EndIf
	EndIf
	
	
	//-- Perfil
	DBSelectArea("DW8")
	DW8->(DbSetOrder(1))
	If DW8->(MsSeek(xFilial("DW8")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DW8_FILORI', cFilOri } )
		Aadd( aCampos, { 'DW8_NUMPRO', cNumPro } )
		
		cTexto := MSMM(DW8->DW8_CDOCTR)
		TmsCopyReg( aCampos )
		MSMM(DW8->DW8_CDOCTR,,,cTexto,1,,, 'DW8', "DW8_CDOCTR" )
	EndIf
	
	//-- dados de DWI da proposta atual
	DBSelectArea("DWI")
	DWI->(DbSetOrder(1))
	If DWI->(DBSeek(xFilial("DWI")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DWI_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWI_NUMPRO', cNumPro } )
		While DWI->(!Eof()) .And. DWI->DWI_FILIAL + DWI->DWI_FILORI + DWI->DWI_NUMPRO == xFilial("DWI") + M->DW7_FILORI + M->DW7_NUMPRO
			TmsCopyReg( aCampos )
			DWI->(DbSkip())
		EndDo
	EndIf
	
	//-- dados de DWJ da proposta atual
	DBSelectArea("DWJ")
	DWJ->(DbSetOrder(1))
	If DWJ->(DBSeek(xFilial("DWJ")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DWJ_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWJ_NUMPRO', cNumPro } )
		While DWJ->(!Eof()) .And. DWJ->DWJ_FILIAL + DWJ->DWJ_FILORI + DWJ->DWJ_NUMPRO == xFilial("DWJ") + M->DW7_FILORI + M->DW7_NUMPRO
			TmsCopyReg( aCampos )
			DWJ->(DbSkip())
		EndDo
	EndIf
	
	//-- dados de DWK da proposta atual
	DBSelectArea("DWK")
	DWK->(DbSetOrder(1))
	If DWK->(DBSeek(xFilial("DWK")+M->DW7_FILORI+M->DW7_NUMPRO))
		aCampos := {}
		Aadd( aCampos, { 'DWK_FILORI', cFilOri } )
		Aadd( aCampos, { 'DWK_NUMPRO', cNumPro } )
		While DWK->(!Eof()) .And. DWK->DWK_FILIAL + DWK->DWK_FILORI + DWK->DWK_NUMPRO == xFilial("DWK") + M->DW7_FILORI + M->DW7_NUMPRO
			TmsCopyReg( aCampos )
			DWK->(DbSkip())
		EndDo
	EndIf
	
	If lReajuste
		//-- Alteracao realizada para Expresso Aracatuba por estar com LIB e/ou BIN anterior a 06/2006
		//-- realizado no banco antes de ler a query
		DWD->(dBCommit())
		
		cQuery := "SELECT * "
		cQuery += "  FROM "+RetSqlName("DWJ")+" DWJ "
		cQuery += "LEFT JOIN "+RetSqlName("DWK")+" DWK ON DWK.DWK_FILIAL = DWJ.DWJ_FILIAL "
		cQuery += "  AND DWK.DWK_FILORI = DWJ.DWJ_FILORI "
		cQuery += "  AND DWK.DWK_NUMPRO = DWJ.DWJ_NUMPRO "
		cQuery += "  AND DWK.DWK_CDRORI = DWJ.DWJ_CDRORI "
		cQuery += "  AND DWK.DWK_CDRDES = DWJ.DWJ_CDRDES "
		cQuery += "  AND DWK.DWK_CODPAS = DWJ.DWJ_CODPAS "
		cQuery += "  AND DWK.D_E_L_E_T_ = ' ' "
      cQuery += " JOIN "+RetSqlName("DWD")+" DWD ON DWD.DWD_FILIAL = DWJ.DWJ_FILIAL "
      cQuery += "   AND DWD.DWD_FILORI = DWJ.DWJ_FILORI "
      cQuery += "   AND DWD.DWD_NUMPRO = DWJ.DWJ_NUMPRO "
      cQuery += "   AND DWD.DWD_CODPAS = DWJ.DWJ_CODPAS "
      cQuery += "   AND DWD.DWD_CODREG = DWJ.DWJ_CDRDES "  
      cQuery += "   AND DWD.D_E_L_E_T_ = ' ' " 		
      cQuery += " WHERE DWJ.DWJ_FILIAL = '"+xFilial("DWJ")+"'"
      cQuery += "   AND DWJ.DWJ_FILORI = '"+M->DW7_FILORI+"'"
      cQuery += "   AND DWJ.DWJ_NUMPRO = '"+M->DW7_NUMPRO+"'"
		cQuery += "   AND DWJ.DWJ_PERAJU <> 100 "
      cQuery += "   AND DWJ.D_E_L_E_T_ = ' ' "
	   cQuery += " ORDER BY DWD_CODREG,DWJ_CODPAS, DWJ_ITEM"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDWD)
		TcSetField(cAliasDWD,"DWJ_PERAJU","N",TamSX3("DWJ_PERAJU")[1],TamSX3("DWJ_PERAJU")[2])
		TcSetField(cAliasDWD,"DWK_PERMIN","N",TamSX3("DWK_PERMIN")[1],TamSX3("DWK_PERMIN")[2])		
		TcSetField(cAliasDWD,"DWK_EXCMIN","N",TamSX3("DWK_EXCMIN")[1],TamSX3("DWK_EXCMIN")[2])
		While (cAliasDWD)->(!Eof())		
			nValor := 0
			DTG->(dbSetOrder(1))
			DT0->(dbSetOrder(1))
			DT1->(dbSetOrder(1))
			DT0->(MsSeek(xFilial("DT0")+M->DW7_TABFRE+M->DW7_TIPTAB+(cAliasDWD)->(DWJ_RGOTAB+DWJ_RGDTAB)) )
			If DT1->(MsSeek(xFilial("DT1")+M->DW7_TABFRE+M->DW7_TIPTAB+(cAliasDWD)->(DWJ_RGOTAB+DWJ_RGDTAB+DWJ_PRDTAB+DWD_CODPAS+DWJ_ITEM)))
				nValor := DT1->DT1_VALOR
			ElseIf DTG->(MsSeek(xFilial("DTG")+M->DW7_TABFRE+M->DW7_TIPTAB+DT0->DT0_TABTAR+(cAliasDWD)->(DWD_CODPAS+DWJ_ITEM)))
				nValor := DTG->DTG_VALOR
			EndIf
			nValor := (nValor * ((cAliasDWD)->DWJ_PERAJU /100) )
			If cTipFre == "1" //-- CIF
				cCodReg := (cAliasDWD)->DWJ_CDRDES
			Else
				cCodReg := (cAliasDWD)->DWJ_CDRORI
			EndIf
			nValMin := 0
			DTK->(dbSetOrder(1))
			If DTK->(DbSeek(xFilial("DTK")+M->DW7_TABFRE+M->DW7_TIPTAB+(cAliasDWD)->(DWK_CDRORI+DWK_CDRDES+DWK_CODPRO+DWK_CODPAS)))
				nValMin := ((cAliasDWD)->DWK_PERMIN * (DTK->DTK_VALMIN / 100	))
			EndIf               
							
			DWD->(DbSetOrder(2))
			If DWD->(DBSeek(xFilial("DWD")+cFilOri+cNumPro+(cAliasDWD)->DWD_CODPAS+cCodReg))
				RecLock("DWD",.F.)
				If DWD->DWD_VALMIN <> nValMin							
					DWD->DWD_VALMIN := nValMin												
				EndIf	                                          
				If DWD->DWD_VALAJU <> nValor
					DWD->DWD_VALAJU := nValor				
				EndIf				
				MsUnlock()
			EndIf
			(cAliasDWD)->(DbSkip())
		EndDo
		(cAliasDWD)->(DbCloseArea())
		DWD->(DbSetOrder(1))
	EndIf
	
End Transaction

DW7->(DbSetOrder(1))
DW7->(dbSeek(xFilial('DW7')+cFilOri+cNumPro))                       
If lReajuste .And. Len(aPenden) > 0
	For nCnt1 := 1 To Len(aPenden)
		cPenden += aPenden[nCnt1,1] + CRLF
	Next nCnt1
	MSMM( &( "DW7_CODPEN" ), TamSx3( "DW7_PENDEN" )[ 1 ],, cPenden, 1,,, 'DW7', "DW7_CODPEN" )
EndIf

CursorArrow()
Return



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Sju³ Autor ³ Telso Carneiro       ³ Data ³ 22/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Altera os ajustes da proposta                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Sju()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Sju()

Local aArea     := GetArea()
Local cFilOri   := DW7->DW7_FILORI
Local cNumPro   := DW7->DW7_NUMPRO
Local cServic   := DW7->DW7_SERVIC
Local cNegct    := DW7->DW7_CNEGCT
Local cQuery    := "" 
Local aAreaDW7  := {}
Local cNumOri   := ""            

//-- Atualiza o status da proposta complementar
aAreaDW7 := DW7->(GetArea())
DW7->(DbSetOrder(4))
If DW7->(DBSeek(xFilial("DW7")+cFilOri+cNumPro))
	cNumOri := DW7->DW7_NUMPRO
	RecLock("DW7",.F.)
	DW7->DW7_SERVIC := cServic
	If lTMSItCt
		DW7->DW7_CNEGCT := cNegct  
	EndIf	
	MsUnlock()         
EndIf	
RestArea( aAreaDW7 )
If !Empty(cNumOri)
	cNumPro := "'"+cNumPro+"',"+"'"+cNumOri+"'"
Else
	cNumPro := "'"+cNumPro+"'"
EndIf	

DWI->(DbSetOrder(1))
//-- Altera dados de DWI da proposta atual e complementar
cQuery := " UPDATE " + RetSqlName("DWI") + " SET DWI_SERVIC = '"+cServic+"'"
If lTMSItCt
	cQuery += " , DWI_CNEGCT = '"+cNegct+"' "
EndIf
cQuery += " WHERE DWI_FILIAL = '"+xFilial("DWI")+"'"
cQuery += "   AND DWI_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWI_NUMPRO IN (" + cNumPro + ") "
cQuery += "   AND DWI_SERVIC <> '"+cServic+"'"
cQuery += "   AND D_E_L_E_T_ = ' ' "
TCSqlExec( cQuery )
DWI->(DbGoTop())

DWJ->(DbSetOrder(1))
//-- Altera dados de DWJ da proposta atual e complementar
cQuery := " UPDATE " + RetSqlName("DWJ") + " SET DWJ_SERVIC = '"+cServic+"'"
If lTMSItCt
	cQuery += " , DWJ_CNEGCT = '"+cNegct+"'"
EndIf
cQuery += " WHERE DWJ_FILIAL = '"+xFilial("DWJ")+"'"
cQuery += "   AND DWJ_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWJ_NUMPRO IN (" + cNumPro + ") "
cQuery += "   AND DWJ_SERVIC <> '"+cServic+"'"
cQuery += "   AND D_E_L_E_T_ = ' ' "
TCSqlExec( cQuery )
DWJ->(DbGoTop())

DWK->(DbSetOrder(1))
//-- Altera dados de DWK da proposta atual e complementar
cQuery := " UPDATE " + RetSqlName("DWK") + " SET DWK_SERVIC = '"+cServic+"'"
If lTMSItCt
	cQuery += " , DWK_CNEGCT = '"+cNegct+"'"
EndIf
cQuery += " WHERE DWK_FILIAL = '"+xFilial("DWK")+"'"
cQuery += "   AND DWK_FILORI = '"+cFilOri+"'"
cQuery += "   AND DWK_NUMPRO IN (" + cNumPro + ") "
cQuery += "   AND DWK_SERVIC <> '"+cServic+"'"
cQuery += "   AND D_E_L_E_T_ = ' ' "
TCSqlExec( cQuery )
DWK->(DbGoTop())

RestArea(aArea)

Return(Nil)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Local aSubRot  := {{OemToAnsi(STR0047),'TMSW10Mnt',	0, 8 },; // 'Reajuste'
						  	{OemToAnsi(STR0008),'TMSW10Mnt',	0, 9 },; // 'Copiar'
						  	{OemToAnsi(STR0035),'TMSAW20'  ,	0, 10},; // 'Manutenção"
						  	{OemToAnsi(STR0048),'U_RTMSR14',	0, 11}} // 'Imprimir"
     
Private aRotina   := {	{OemToAnsi(STR0002),'AxPesqui' ,0, 1 ,0,.F.},; // 'Pesquisar'
								{OemToAnsi(STR0003),'TMSW10Mnt',0, 2 ,0,NIL },; // 'Visualizar'
								{OemToAnsi(STR0004),'TMSW10Mnt',0, 3 ,0,NIL },; // 'Incluir'
								{OemToAnsi(STR0005),'TMSW10Mnt',0, 4 ,0,NIL },; // 'Alterar'
								{OemToAnsi(STR0006),'TMSW10Mnt',0, 5 ,0,NIL },; // 'Excluir'
								{OemToAnsi(STR0023),'TMSW10Mnt',0, 6 ,0,NIL },; // 'Liberar'
								{OemToAnsi(STR0007),'TMSW10Mnt',0, 7 ,0,NIL },; // 'Aprovar'
								{OemToAnsi(STR0067),aSubRot    ,0, 10,0,NIL},; // "Mais Opcoes"
								{OemToAnsi(STR0009),'TMSW10Leg',0, 12,1,.F.}}  // 'Legenda'


If ExistBlock("TMW10MNU")
	ExecBlock("TMW10MNU",.F.,.F.)
EndIf

Return(aRotina)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Con³ Autor ³ Telso Carneiro       ³ Data ³ 30/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Aviso da Alteracao dos ajustes da proposta                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Con(nOpcx)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Con(nOpcx)
Local nOpcao := 1

IF nOpcx <> 2 .AND. nOpcx <> 3 .AND. nOpcx <> 5
	If !MsgYesNo(STR0073+CHR(13)+CHR(10)+STR0074,STR0059) //"A confirmacao desta tela implicará em alteração na manuteção da proposta,"###" Confirma ?"###"ATENCAO"
		nOpcao := 0   
	EndIf
Endif
Return(nOpcao)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Fd ³ Autor ³ Telso Carneiro       ³ Data ³ 06/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega o Acols com as Faixa da Tabela p/ Faixa p/Desconto ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Fd(nOpcx)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Fd(nOpcx,oGetD2,lMostra)
Local cQuery		:= ''
Local cAliasDTG   := GetNextAlias()
Local nUsado      := Len( aHeader )
Local aArea			:= GetArea()
Local lInclui     := Inclui
Local nCnt1			:= 0
Local aRegOri     := {}
Local cRegOri     := ''
Local aRegDes     := {}
Local cRegDes     := ''
Local lRet		   := .T.
Local aColsAux		:= {}

If nOpcx <> 2 
	If lMostra
		lRet := MsgYesNo(OemToAnsi(STR0127)) //"Deseja carregar as Faixas Originais da Tabela?"
	EndIf	

	If lRet
		//-- Pesquisa para encontrar a primeira Regiao da tabela.
		If DT0->(DbSeek(xFilial("DT0")+M->DW7_TABFRE+M->DW7_TIPTAB))
		
			aRegOri   := TmsNivSup(DT0->DT0_CDRORI,,.T.)

			For nCnt1 := 1 To Len(aRegOri)
				If !Empty(cRegOri)
					cRegOri += "',"
				EndIf
				cRegOri += "'"+aRegOri[nCnt1]
			Next nCnt1
			If !Empty(cRegOri)
				cRegOri += "'"
			EndIf

			aRegDes   := TmsNivSup(DT0->DT0_CDRDES,,.T.)

			For nCnt1 := 1 To Len(aRegDes)
				If !Empty(cRegDes)
					cRegDes += "',"
				EndIf
				cRegDes += "'"+aRegDes[nCnt1]
			Next nCnt1
			If !Empty(cRegDes)
				cRegDes += "'"
			EndIf

			Inclui := .T.
			cQuery := "SELECT DTG_ITEM ITEM, DTG_VALATE VALATE, DTG_INTERV INTERV "
			cQuery += "  FROM "+RetSqlName("DTG")+" DTG "
			cQuery += " WHERE DTG_FILIAL = '"+xFilial("DTG")+"'"
			cQuery += "   AND DTG_TABFRE = '"+DT0->DT0_TABFRE+"'"
			cQuery += "   AND DTG_TIPTAB = '"+DT0->DT0_TIPTAB+"'"
			cQuery += "   AND DTG_TABTAR = '"+DT0->DT0_TABTAR+"'"
			cQuery += "   AND DTG_CODPAS = '"+cCodPas+"'"
			cQuery += "   AND DTG.D_E_L_E_T_ = ' '"
			cQuery += "UNION ALL "
			cQuery += "SELECT DT1_ITEM ITEM, DT1_VALATE VALATE, MIN(DT1_INTERV) INTERV "
			cQuery += "  FROM "+RetSqlName("DT1")+" DT1 "
			cQuery += " WHERE DT1_FILIAL = '"+xFilial("DT1")+"'"
			cQuery += "   AND DT1_TABFRE = '"+DT0->DT0_TABFRE+"'"
			cQuery += "   AND DT1_TIPTAB = '"+DT0->DT0_TIPTAB+"'"
			cQuery += "   AND DT1_CDRORI IN ("+cRegOri+") "
			cQuery += "   AND DT1_CDRDES IN ("+cRegDes+") "
			cQuery += "   AND DT1_CODPRO = '"+DT0->DT0_CODPRO+"'"
			cQuery += "   AND DT1_CODPAS = '"+cCodPas+"'"
			cQuery += "   AND DT1.D_E_L_E_T_ = ' '"
			cQuery += " GROUP BY DT1_ITEM,DT1_VALATE "
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasDTG)
			aColsAux := {}

			While (cAliasDTG)->(!Eof())
				Aadd(aColsAux,Array(nUsado+1))
				Aeval( aHeader, {|aCampo, nI| aColsAux[Len(aColsAux)][nI] := ("DWB")->( CriaVar(aHeader[nI,2],.T.) ) } )
				aColsAux[Len(aColsAux)][nUsado+1] := .F.
				
				aColsAux [Len(aColsAux)][GDFieldPos("DWB_ITEM"  )]:= (cAliasDTG)->ITEM  
				aColsAux [Len(aColsAux)][GDFieldPos("DWB_VALATE")]:= (cAliasDTG)->VALATE
				aColsAux [Len(aColsAux)][GDFieldPos("DWB_INTERV")]:= (cAliasDTG)->INTERV
				aColsAux [Len(aColsAux)][GDFieldPos("DWB_PONPER")]:= cPonPer
				(cAliasDTG)->(dbSkip())
			EndDo
			(cAliasDTG)->(dbCloseArea())   

			If lMostra
				aCols	  := aClone(aColsAux)
			Else 
				aColsFx := aClone(aColsAux)				
			EndiF

			oGetD2:ForceRefresh()

			//-- Atualiza DWI
			lGrvDWI := .T.
			Inclui := lInclui
	
		EndIf
		
	EndIf
EndIf

RestArea(aArea)
Return(Nil)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldValFx  ºAutor  ³Telso Carneiro      º Data ³  30/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o Array da Faixa Diferenciada/Desconto               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function VldValFx(cCodPas)
Local lRet := .T.
Local nPos := 0      
Local nDet := 0

If (nPos := Ascan( aValFx, { |x| x[1] == cCodPas } ) ) > 0
	aEval (aValFx[nPos,2], {|x| If(x[Len(x)],nDet++,"") })
	If nDet < Len(aValFx[nPos,2])
		lRet := .F.
	EndIf
EndIf

If !lRet
	Help("",1,"TMSAW1010",,"Verifique a "+STR0016+"/"+STR0081,1) //'Fx.Peso diferenciada/Desconto "
EndIf
   
Return(lRet)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Sm0³ Autor ³ Telso Carneiro       ³ Data ³ 27/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa o estado da Filial para o tipo FOB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Sm0(nOpcx)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Sm0(cSm0Fil)
Local cSM0Est := ''

If SM0->(MsSeek(cEmpAnt+cSm0Fil))
	If SM0->(!Eof()) .And. SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL == cSm0Fil
		If FWLSVldEmp() >= 0
        	cSM0Est := SM0->M0_ESTENT
		EndIf
	EndIf
EndIf
Return(cSM0Est)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAW10Dig³ Autor ³ Richard Anderson     ³ Data ³ 25/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Digitação da Proposta Comercial                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Dig(nOpcx)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAW10                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAW10Dig(nOpcx)

Local   aArea    := GetArea()
Local   aInfo    := {}
Local   aPosObj  := {}
Local   aObjects := {}
Local   aSize    := MsAdvSize()
Local   nOpcA    := 0
Local   nReg     := 0
Local	  cCod     := ''
Local	  cLoja    := ''
Local	  cRet     := ''
Local   aVisual  := {}
Local   oDlg, oEnchoice 

Private __lDigDWI:= .T.

If nOpcx == 4 .And. !MsgYesNo(STR0137)//"Deseja incluir novos ajustes para o cliente?"
	Return NIL
EndIf	

//-- Teclas de Atalhos
TmsKeyOff( aSetKey )

SaveInter()

While .T.

	DWI->(dbGoTo(0))
	
	aGets     := {}
	aTela     := {}
	cCadastro := STR0138 //"Ajustes da Proposta"
	__lDigDWI := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define as posicoes da Getdados a partir do folder    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aObjects := { {  100, 100, .T., .T. } }
	
	aInfo		:= { aSize[1], aSize[2], aSize[3], aSize[4], 5, 5 }
	
	aPosObj	:= MsObjSize( aInfo, aObjects, .T. )
	
	SX3->(dbSetOrder(1))
	SX3->(dbSeek('DWI'))
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == 'DWI'       
		If	x3uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL
		   	//-- Campos do Internacional  
			If DW7->DW7_TIPTRA != '4' .And. AllTrim(SX3->X3_CAMPO) $ 'DWI_PESO.DWI_PESOM3.DWI_METRO3.DWI_TRTIME'     
		   	 	SX3->(dbSkip())
		   		Loop	                      
		   	EndIf       
			Aadd(aVisual, SX3->X3_CAMPO)		
			M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)   	
		EndIf
		SX3->(dbSkip())
	EndDo						
	
	M->DWI_FILORI := DW7->DW7_FILORI
	M->DWI_NUMPRO := DW7->DW7_NUMPRO
	M->DWI_TABFRE := DW7->DW7_TABFRE
	M->DWI_TIPTAB := DW7->DW7_TIPTAB
	M->DWI_CODPRO := DW7->DW7_CODPRO
	M->DWI_SERVIC := DW7->DW7_SERVIC
	If lTMSItCt
		M->DWI_CNEGCT :=  DW7->DW7_CNEGCT
		M->DWI_DNEGCT :=  POSICIONE("DDB",1,XFILIAL("DDB") + DW7->DW7_CNEGCT,"DDB_DESCRI")
	EndIf
	M->DWI_DESSER := Tabela('L4',M->DWI_SERVIC,.F.)
	If !Empty(DW7->DW7_CODCLI) .And. !Empty(DW7->DW7_LOJCLI)
		cRet  := Posicione("SA1",1,xFilial("SA1")+DW7->DW7_CODCLI+DW7->DW7_LOJCLI,"A1_NOME")
	Else
		cCod  := Left(DW7->DW7_NUMPRO+Space(Len(SUS->US_COD )),Len(SUS->US_COD ))
		cLoja := Left(DW7->DW7_FILORI+Space(Len(SUS->US_LOJA)),Len(SUS->US_LOJA))
		cRet  := Posicione("SUS",1,xFilial("SUS")+cCod+cLoja,"US_NOME")
	EndIf
	M->DWI_NOMCLI := cRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem da Tela  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],00 To aSize[6],aSize[5] OF oMainWnd PIXEL
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desenha Enchoice ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oEnchoice := MsMGet():New('DWI',nReg, nOpcx, , , ,aVisual ,aPosObj[1],, 3,,,,,, .T. )
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||Iif(Obrigatorio(aGets,aTela),(nOpcA := 1,oDlg:End()),nOpcA := 0)},{||(nOpcA := 0,oDlg:End())}) CENTERED
	
	If nOpcA == 1
		__lDigDWI := .F.
		TMSAW20('DWI',nReg,3,.F.,.F.,aVisual)
		//-- Nao chama novamente a tela, qd for inclusao
		MBRCHGLoop()
	Else
		Exit
	EndIf
EndDo
	
RestInter()
RestArea(aArea)

//-- Teclas de Atalhos
TmsKeyOn( aSetKey )
	
Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAW10Whe   ³ Autor ³Valdemar Roberto       ³ Data ³26.01.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Muda o When dos Campos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAW10Whe()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³Retorno   ³ Logico                                                        ³±±      
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±      
±±³ Uso      ³ TMSAW10                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAW10Whe(cCampo)
Local lRet := .T.

DEFAULT cCampo := ReadVar()

If cCampo $ 'M->DW7_CNEGCT'
	If !lTMSItCt
		lRet := .F.
	EndIf
EndIf

Return lRet

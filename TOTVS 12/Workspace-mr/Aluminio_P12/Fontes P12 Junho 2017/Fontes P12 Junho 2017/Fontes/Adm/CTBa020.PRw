#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "CTBA020.CH"

Static lCTB020AUT := .F.
Static lDefTopCtb := IfDefTopCTB()
Static __lCtrCtb  := .F.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CTBA020  ³ Autor ³ Pilar S Albaladejo    ³ Data ³ 29/10/99        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cadastramento de Contas Contabeis - SIGACTB                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA020()                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³              ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³J. Peñaloza   ³27/01/15³ PREQ-2120 ³Se agrega grid para visualizar las visiones±±
±±³              ³        ³           ³de gestión asociadas a las cuentas contabl.±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³G. Santacruz  ³05/05/15³PCDEF-28916³Se modifica la rutina de borrado en CTS    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³G. Santacruz  ³07/05/15³PCDEF-30366³Se modifica la rutina de Actualizacion de  ±±
±±³              ³        ³           ³CTS.Se modifica filtro de la consulta CVF  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³G. Santacruz  ³11/05/15³PCDEF-31119³Visualizar el contenido del campo CTS_NOME ±±
±±³              ³        ³           ³en vez de CTS_DESCCG.                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function CTBA020(aRotAuto,nOpcAuto,aRotItem)

Local nOrdemSX3
Local nRecnoSX3

Local aCores := {	{ "CT1_BLOQ == '1'" , "BR_VERMELHO"	},; // Conta Bloqueada
					{ "CT1_BLOQ == '2' .AND. ( ( Empty( CT1_DTEXIS ) .Or. CT1_DTEXIS <= dDatabase ) .AND. ( Empty( CT1_DTEXSF ) .Or. CT1_DTEXSF >= dDatabase ) ) .AND. ( ( Empty( CT1_DTBLIN ) .OR. CT1_DTBLIN >= dDatabase ) .Or. ( Empty( CT1_DTBLFI ) .Or. CT1_DTBLFI <= dDatabase ) )" , "BR_VERDE"   	},; // Sem Restrição
					{ "CT1_BLOQ == '2' .AND. ( ! Empty( CT1_DTEXIS ) .AND. CT1_DTEXIS >= dDatabase )" , "BR_AMARELO"	},; // Exercicio Não Iniciado
					{ "CT1_BLOQ == '2' .AND. ( ! Empty( CT1_DTEXSF ) .AND. CT1_DTEXSF <= dDatabase )" , "BR_CINZA"		},; // Exercicio Finalizado
					{ "CT1_BLOQ == '2' .AND. ( ( ! Empty( CT1_DTBLIN ) .AND. CT1_DTBLIN <= dDatabase ) .OR. ( ! Empty( CT1_DTBLFI ) .Or. CT1_DTBLFI >= dDatabase ) )" , "BR_LARANJA"}} // Bloqueado no periodo


PRIVATE aFolder	:= {}
Private oFold020

PRIVATE aRotina   := {}
PRIVATE cCadastro := OemToAnsi(STR0006)  //"Plano de Contas"
PRIVATE cCvdCodPla:= ""
PRIVATE lExstCdPla:= .F.
Private oGetVis   :=nil
Private nPVis:=0

DEFAULT aRotAuto := {}
DEFAULT aRotItem := {}
DEFAULT nOpcAuto := 3

If !(cPaisLoc $ "DOM|MEX")
	aFolder:={STR0068,STR0069} //Visión Gerencial //Plan de Cuentas Referencial
   
Else
    aFolder:={STR0068} //Visión Gerencial
endif   

__lCtrCtb       := SuperGetMV("MV_CTRCTB",.F.,"2") == "1"

aRotina   := MenuDef()

SetFunName('CTBA020')
// Verificar existencia do campo "CVD_CODPLA"
SX3->(DbSetOrder(2))
If SX3->(DbSeek("CVD_CODPLA"))
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		lExstCdPla := .T.
	ENDIF
Else
	cCvdCodPla:= "*" //Para não proibir alteração do campo
EndIf
SX3->(DbSetOrder(1))

If Len(aRotAuto) > 0
	lCTB020AUT := .T.
Else
	SetKey(VK_F12,{|a,b|AcessaPerg("CTB020",.T.)})
EndIf
             
Pergunte("CTB020",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						³
//³ mv_par01		// Gera Cod. Reduz.? Autom/Formula/Digit 	³
//³ mv_par02		// Formula Cod Reduzido   				 	³
//³ mv_par03		// Gera Cta Sup? Autom/Formula/Digit	  	³
//³ mv_par04		// Formula Cta Sup							³
//³ mv_par05		// Cta Variacao Monetaria					³
//³ mv_par06		// Cta Redutora da Variacao				  	³
//³ mv_par07		// Conta de Lucros e Perdas				  	³
//³ mv_par08		// Conta Ponte de Lucros e Perdas		  	³
//³ mv_par09		// Cadastro em arvore (Nao/Sim/Perguntar) 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Alteração no campo X3_RESERV referente ao campo CT1_BOOK  e CT1_TRNSEF da tabela SX3, para permitir que 
// atraves do configurador, o usuario consiga alterar o tamanho do campo CT1_BOOK da tabela CT1

dbSelectArea("SX3")
nOrdemSX3 := IndexOrd()           
nRecnoSX3 := Recno()


dbSetOrder(nOrdemSX3)
DbGoto(nRecnoSX3)

dbSelectArea("CT1")
If cPaisLoc == "ANG" .AND. ExistBlock("CT998X5LL")
	CT998x5LL()
Endif

If lCTB020Aut
	PRIVATE aAutoCab   := Aclone(aRotAuto)
	PRIVATE aAutoItens := aRotItem
	MBrowseAuto(nOpcAuto,aAutoCab,"CT1")
Else  
	If mv_par09 == 2
		CtbaTree("CT1")
		SET KEY VK_F12 to
		Return	
	ElseIf mv_par09 == 3
		If MsgYesNo(STR0010)
			CtbaTree("CT1")
			SET KEY VK_F12 to
			Return
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse( 6, 1,22,75,"CT1",,,,,,aCores)
	dbSetOrder(1)
	SET KEY VK_F12 to
EndIf

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ctba020del³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de exclusao de Contas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctba020del(cAlias,nReg,nOpc)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GENERICO                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ctba020Del(cAlias,nReg,nOpc)

Local lRet		:= .T.
Local cCtaSup
Local oDlg
LOCAL nOpcA 	:= 0
Local nOrder 	:= IndexOrd()
Local lCtb020Vld := ExistBlock("CTB020VLD")
Local i
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aRegNo    := {}
Local nUsado    := 0
Local nX        := 0   

Local aButtons  := {}
Local lCT020But	:= ExistBlock("CT020BUT")     
Local lCT20ExcA := ExistBlock("CT20EXCA")   //P.E. executado antes da exclusao da conta  
Local lCT20ExcD := ExistBlock("CT20EXCD")  // P.E. executado depois da exclusao da conta  
Local lCT020Exc := ExistBlock("CT020EXC")
Local lPcoSync  := .F. //Verifico se a integracao do PCO esta ativada e se esta sincronizado com o CTB
Local lPcoExcl  := .T.
Local aHeadCTS:={}
Local aColsCTS:={}
Local aColsOr := {}

Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]

dbSelectArea(cAlias)
dbSetOrder(1)

If !SoftLock(cAlias)
	Return
EndIf    
               
If lCT20ExcA
	ExecBlock("CT20EXCA",.F.,.F.)
Endif

//Fará a verificação somente para topconect
	lPcoSync  := GetMV("MV_PCOINTE") == "1" .And. GetMV("MV_PCOSINC") == "2" //Verifico se a integracao do PCO esta ativada e se esta sincronizado com o CTB

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os dados da Enchoice                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "CT1", .F., .T. )                                             

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aheader                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("CVD")
While !Eof() .And. SX3->X3_ARQUIVO=="CVD"
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		nUsado++
		Aadd(aHeader,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE ,;
			SX3->X3_TAMANHO ,;
			SX3->X3_DECIMAL ,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO ,;
			SX3->X3_CONTEXT } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do acols                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CVD")
dbSetOrder(1)
MsSeek(xFilial("CVD")+M->CT1_CONTA)
While !Eof() .And. xFilial("CVD") == CVD->CVD_FILIAL .And. M->CT1_CONTA == CVD->CVD_CONTA
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		If aHeader[nX][10]=="V"
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
		Else
			aCols[Len(aCols)][nX] := CVD->(FieldGet(FieldPos(aHeader[nX][2])))
		EndIf
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
	aadd(aRegNo,CVD->(RecNo()))
	dbSelectArea("CVD")
	dbSkip()
EndDo
If Empty(aCols)
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
EndIf

If lCtb020Vld
	If !ExecBlock("CTB020VLD", .F., .F.,nOpc)
		Return
    EndIf
EndIf
             
LlenaCTS(@aHeadCTS,@aColsCTS,@aColsOr) //Monta aCols y aheader de CTS (Vision Gerencial)
             
If lCT020BUT
	aButtons := ExecBlock("CT020BUT",.F.,.F.,aButtons)
Endif

If !lCTB020AUT		// SE FOR ROTINA AUTOMATICA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do tamanho dos objetos                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .f. } )	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }                                        
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	If !(cPaisLoc $ "DOM|MEX")
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {'',''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	else
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	endif	
	
	EnChoice( "CT1", nReg, nOpc, , , , , aPosObj[1],NaoAltera(cAlias,{"CT1_DC"}),3)
	oGetVis:=MsNewGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba20LOk()" ,"VisionesOk()" ,nil,nil, 0, 999,"AllwaysTrue" ,"",nil ,  oFold020:aDialogs[1], aHeadCTS, aColsCTS) //Visiones Gerenciales
	
	If !(cPaisLoc $ "DOM|MEX")
		  oGetD:=MsGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba020LOk","Ctba020TOk","",.T.,,1,,999,"Ctba020FOk",,,,oFold020:aDialogs[2])
	EndIf
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 2,Ctba020TOk(),oDlg:End()}, {|| nOpca := 1,oDlg:End()},,aButtons)
Else
	nOpcA := 2
EndIf

If nOpcA == 2
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Saldo da Conta permite a     ³
	//³ delecao da mesma.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ExiSalCQ("CT1",/*cFiltro*/,/*dDtIni*/,/*dDtFin*/,CT1->CT1_CONTA,/*cCC*/,/*cItem*/,/*cClasse*/) 
		lRet := .F.
		If !lCTB020AUT
			Help(" ",1,"CTAMOVIM")
		EndIf
	EndIf
	
	(cAlias)->(MsGoTo( nReg )  )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe sint‚tica em nivel superior       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lCTB020AUT  	//Se for rotina automática...
		dbSelectArea("CT1") 	//...Posicionar a CT1, pois não está criando a EnChoice que posiciona a tabela
		DbSetOrder(1) 	//Se faz necessário posicionar para realizar a validação abaixo
		dbSeek(xFilial("CT1")+CT1->CT1_CONTA)
	EndIf
	
	IF lRet
		IF CT1->CT1_CLASSE == "1"				// Sintetica
			cCtaSup := CT1->CT1_CONTA
			dbSkip( )       
			IF !Eof() .and. CT1->CT1_FILIAL == xFilial("CT1") .And. ALLTRIM(CT1->CT1_CTASUP) == ALLTRIM(cCtaSup)
				If !lCTB020AUT
					Help(" ",1,"020SUPERIO" )
				EndIf
				lRet:=.F.
			EndIf
			DbGoTo( nReg )
		EndIf
	EndIf

	If lRet .And. lCT020Exc
	   lRet:= ExecBlock("CT020EXC",.F.,.F.,nOpc)
	Endif

	If lPcoSync
		lPcoExcl := PCOA010ELK()
	EndIf

	IF lRet .And. lPcoExcl 

		BEGIN TRANSACTION
		
			If ExistBlock("CTBA20CT")
				ExecBlock("CTBA20CT",.F.,.F.,nOpc)
			Endif
       
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga Conta no Arquivo de Cadastro						   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea( cAlias )
			MsGoTo( nReg )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a integração com o SIGAPCO                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"
				If PCOVLDSINC("CT1",CT1->CT1_CONTA)
					PcoSincCO("CT1",3)
				Else
					DisarmTransaction()
					MsUnlockAll()
					dbSelectArea(cAlias)
					dbSetOrder(nOrder)
					dbGoTo(nReg)
					Return				
				EndIf
			EndIf
			If !lCTB020AUT
				CTSDel(oGetVis:aCols)
			EndIf
			PlnCtaGrv(3,aRegNo) 
			
			If lCT20ExcD
				ExecBlock("CT20EXCD",.F.,.F.)
			Endif  
			
		END TRANSACTION

		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Integracao SIGAOMS X SIGAGFE	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		MaEnvEAI(/*EMPRESA*/,/*FILIAL*/,nOpc,"CTBA020",{ { "CT1", "CTBA020_CT1", NIL, NIL, NIL, NIL } } )                   
	EndIf
EndIf
      
MsUnlockAll()

dbSelectArea(cAlias)
dbSetOrder(nOrder)
dbGoTo(nReg)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020Prox³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Devolve o proximo numero do codigo reduzido                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb020Prox()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o do SX3 do campo CT1_CLASSE                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020PROX()

Local aSaveAREA := GetArea()
Local aAmbCT1  	:= { CT1->(Indexord()), CT1->(Recno()) }
Local nEndereco , lRet := .T.
Local nEnd1 , nEnd2
Local nTamanho 	:= len(M->CT1_RES)
Local cMemMvs 	:= Sv020Mem()		// Funcao que salva os mv_par??
Local cRes		:= ' '
Local cQuery	:= ""
Local cAliasCT1 := "CT1"

lDefTopCTB := .T.

If ALTERA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se estiver alterando, nao deixa alterar Classe da Conta ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If M->CT1_CLASSE != CT1->CT1_CLASSE
		Help(" ",1,"NALTCLASSE")
		Return .F.
	Endif
Endif

IF M->CT1_CLASSE == "2"						// Analitica
	Pergunte("CTB020",.F.)
	If Empty(M->CT1_RES)
		If mv_par01 != 3					// Automatico / Formula

			If mv_par01 == 1				// Automatico -> Formula Siga
					cQuery := "SELECT MAX(CT1.CT1_RES) CT1RES "
					cQuery += "  FROM " + RetSqlName( "CT1" ) + " CT1 "
					cQuery += " WHERE CT1.CT1_FILIAL = '" + xFilial( "CT1" ) + "'"
					cQuery += "   AND CT1.D_E_L_E_T_ = ' '"
					
					cQuery := ChangeQuery( cQuery )
					
					// gera um novo alias
					cAliasCT1 := GetNextAlias()
					
					dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQuery) , cAliasCT1 )
		
					If Select( cAliasCT1 ) > 0
						cRes := ( cAliasCT1 )->CT1RES
					Endif
					
					(cAliasCT1)->( dbCloseArea() )
					dbSelectArea("CT1")

				If Empty( Alltrim( cRes ) )
					M->CT1_RES	:= StrZero(Val(Soma1(cRes)),nTamanho)
				Else
					M->CT1_RES	:= Soma1(cRes)
				EndIf
			ElseIf mv_par01 == 2			// Formula    -> Do Usuario
				If !Empty(mv_par02)
					M->CT1_RES	:= &(mv_par02)
				EndIf
			EndIf

		EndIf                                      				
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a conta seja sint‚tica, limpa c¢digo reduzido.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->CT1_RES:=Space(nTamanho)	
EndIF
	lRefresh := .T.

Sv020Mem(cMemMvs)

RestArea(aSaveAREA)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020NoRe³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o codigo reduzido foi preenchido com Analiticas!³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB020NoRe()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o no SX3 do campo CT1_RES (Cod. Reduzido)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020NoRe()

Local lRet := .T.

If M->CT1_CLASSE == "2"						// Analitica
	If Empty(M->CT1_RES)
		Help(" ",1,"CA020NORES")
		lRet:=.F.
	EndIf
Else
	IF !empty(M->CT1_RES)
		Help(" ",1,"CA020SINT")
		lRet:=.F.
	EndIf
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb020DC  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.11.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se usuario tentou mudar digito na Enchoice        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb020DC()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FuncTion Ctb020DC()
Local lRet:=.T.
IF M->CT1_DC != CT1->CT1_DC
	Help(" ",1,"ALT-DIGIT")
	lRet:=.F.
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctb020cust³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche CT1_CC de acordo com o numero de bytes para C Custo³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb020cust()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb020Cust()
Local lRet := .T.
If M->CT1_NCUSTO >= Len(alltrim(M->CT1_CONTA))
	Help(" ",1,"DIGCCINVAL")
	lRet := .F.
Else
	M->CT1_CC := If(M->CT1_NCUSTO > 0 ,;
			Right(Alltrim(M->CT1_CONTA),M->CT1_NCUSTO),"")
	lRefresh:=.T.
Endif
Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Ctb020Sup ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 08/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera o c¢digo da conta superior a partir da conta atual.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctb020Sup(cCodigo)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Valida‡„o do SX3 do Campo CT1_Conta                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Conta                   				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb020Sup(cCodigo)
Local nEndereco
Local nEnd1,nEnd2
Local cMemMvs := Sv020Mem()		// Funcao que salva os mv_par??

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada a funcao que gera o cta superior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Pergunte("CTB020",.F.)

If mv_par03 != 3					// Automatico / Formula
	If mv_par03 == 1				// Automatico -> Formula Siga
		M->CT1_CTASUP	:= CtbCtaSup(cCodigo)
	ElseIf mv_par03 == 2			// Formula -> do usuario
		If !Empty(mv_par04)
			M->CT1_CTASUP:= &(mv_par04)
		EndIf
	EndIf
EndIf

lRefresh := .T.

Sv020Mem(cMemMvs)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020Dig ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04.11.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Calcula d¡gito de controle da conta cont bil passada como  ³±±
±±³          ³ parƒmetro.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb020Dig(cCodigo)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o do SX3 do campo CT1_CONTA                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Conta                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FuncTion Ctb020Dig(cCodigo)
	M->CT1_DC:= CtbDigCont(cCodigo)
	lRefresh := .T.
Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTBA020Inc³ Autor ³ J£lio Wittwer         ³ Data ³ 14/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de inclus„o de Contas Cont beis                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba020Inc(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Ctba020Inc(cAlias,nReg,nOpc)

Local aTam		:= TamSX3("CTT_CUSTO")
Local nOpca 	:= 0
Local nCont		:= 0
Local nQuantas 	:= 0
Local lCtb020Vld := ExistBlock("CTB020VLD")
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local oDlg
Local nUsado    := 0
Local nX        := 0
Local cGetD     := ".T."
Local l020VlGrv	:= ExistBlock("CTB020VG")  
Local aButtons	:= {}
Local lCT020BUT := ExistBlock("CT020BUT")  
Local lCT20GRA  := ExistBlock("CT20GRA") // P.E. executado antes da inclusao da conta  
Local lCT20GRD  := ExistBlock("CT20GRD") // P.E. executado depois da inclusao da conta

Local aHeadCTS:={}
Local aColsCTS:={}
Local aColsOr := {}

Local aEaiRet	:= {} 

Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]

Private oGetVis


//*****************************
// P.E. validação da gravação *
//*****************************
If l020VlGrv

	cGetD	:= "ExecBlock('CTB020VG',.F.,.F.,{3})"

EndIf           

If lCT20GRA
	ExecBlock("CT20GRA",.F.,.F.)
Endif

nQuantas := CtbMoedas()
cSuf	 := ""

Pergunte("CTB020",.F.)

If lCtb020Vld
	If !ExecBlock("CTB020VLD", .F., .F.,nOpc)
		Return
    EndIf
EndIf  
       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os dados da Enchoice                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "CT1", .T., .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aheader                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("CVD")
While !Eof() .And. SX3->X3_ARQUIVO=="CVD"
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		nUsado++
		Aadd(aHeader,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE ,;
			SX3->X3_TAMANHO ,;
			SX3->X3_DECIMAL ,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO ,;
			SX3->X3_CONTEXT } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do acols                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aCOLS,Array(nUsado+1))
For nX := 1 To nUsado
	aCols[1][nX] := CriaVar(aHeader[nX][2])
Next nX
aCOLS[1][nUsado+1] := .F.



LlenaCTS(@aHeadCTS,@aColsCTS,@aColsOr) //Monta aCols y aheader de CTS (Vision Gerencial)



If lCT020BUT
	aButtons := ExecBlock("CT020BUT",.F.,.F.,aButtons)
Endif

If !lCTB020AUT		// SE FOR ROTINA AUTOMATICA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do tamanho dos objetos                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .f. } ) //Para los getdados inferiores
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	EnChoice( "CT1", nReg, nOpc, , , , , aPosObj[1],NaoAltera(cAlias,{"CT1_DC"}),3)

	If !(cPaisLoc $ "DOM|MEX")
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {'',''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	Else
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	EndIf	

	oGetVis:=MsNewGetDados():New(0,0,90,aPosObj[2,4]-7,7,"Ctba20LOk()" ,"VisionesOk()" ,nil, nil, 0, 999,"AllwaysTrue" ,"","CTBA20Del()", oFold020:aDialogs[1], aHeadCTS, aColsCTS) //Visiones Gerenciales

	If !(cPaisLoc $ "DOM|MEX")
		oGetD:=MsGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba020LOk","Ctba020TOk","",.T.,,1,,999,"Ctba020FOk",,,,oFold020:aDialogs[2])
		
		cGetD:= cGetD + " .and. oGetD:TudoOk()"
	EndIf

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(CTB020Val(),If( !Ctb020Vl() .Or. !Obrigatorio(aGets,aTela) .Or. !(&(cGetD)),nOpcA:=0,oDlg:End()),nOpcA:=0)},{||oDlg:End()},,aButtons)

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas pela rotina de inclusao automatica     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCvdCodPla := IIf(Type("M->CVD_CODPLA") = "U","",M->CVD_CODPLA)
	If EnchAuto(cAlias,aAutoCab,{|| Obrigatorio(aGets,aTela)},aRotina[nOpc][4]) .and. MsGetDAuto(aAutoItens,"Ctba020LOk",{|| .T.},aAutoCab)
		nOpcA := 1
	EndIf
EndIf

If nOpcA == 1
	BEGIN TRANSACTION  

	
	PlnCtaGrv(1)
	If !lCTB020AUT
		NuevoCTS(1, oGetVis:aCols)
	EndIf
	If Empty(CT1->CT1_CTASUP) .and. !lCTB020AUT
		// Aviso de que a conta superior nao foi preenchida
		Help(" ",1,"NOCTASUP")
	EndiF

	Reclock("CT1")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Criterios de convers„o de moedas    ³
	//³ caso estejam em branco.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCont := 2 To nQuantas
		cSuf := StrZero(nCont,2)
		IF Empty(CT1_CVD&cSuf)
			Replace CT1_CVD&cSuf With "D"
		EndIF
		IF Empty(CT1_CVC&cSuf)
			Replace CT1_CVC&cSuf With "D"
		EndIF
	Next nCont

	// Grava Campo de C.Custo Contabil
	If CT1_NCUSTO > 0
		Replace CT1_CC With RIGHT(ALLTRIM(CT1_CONTA),CT1_NCUSTO)
	Else
		Replace CT1_CC With Space(aTam[1])
	EndIF

	MsUnlock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o plano de contas esta sincroni- ³
	//³ zado com o plano de contas orcamentario      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"
		PcoSincCO("CT1",1)
	EndIf
	If !lCTB020AUT .And. FWHasEAI("CTBA020",.T.,,.T.)
		//Informado o quinto parâmetro "cFunName" para que o ResponseMessage retorne para o adapter correto,
		//no caso da integração ser chamada por outra rotina
		aEaiRet:= FwIntegDef( 'CTBA020', , , , 'CTBA020' )
		
		If !aEaiRet[1]
			Help(" ",1,"HELP","Erro EAI",STR0080,3,1)//"Problemas na integração EAI, Transação não executada."
			DisarmTransaction()
		EndIf	
	EndIf
	END TRANSACTION
	
	If ExistBlock("CTBA20CT")
		ExecBlock("CTBA20CT",.F.,.F.,nOpc)
	Endif
	
	If lCT20GRD
		ExecBlock("CT20GRD",.F.,.F.)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Integracao SIGAOMS X SIGAGFE	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ  
	MaEnvEAI(/*EMPRESA*/,/*FILIAL*/,nOpc,"CTBA020",{ { "CT1", "CTBA020_CT1", NIL, NIL, NIL, NIL } } ) 
EndIF 


Return
                        
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctba020Alt³ Autor ³ Julio Wittwer         ³ Data ³ 14.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Alteracao de Contas Cont beis                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba020alt(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Ctba020Alt(cAlias,nReg,nOpc)
Local nOpcA := 0
Local lCtb020Vld := ExistBlock("CTB020VLD")
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aRegNo    := {}
Local oDlg
Local nUsado    := 0
Local nX        := 0
Local cGetD     := ".T."
Local l020VlGrv	:= ExistBlock("CTB020VG")   
Local lCT020BUT := ExistBlock("CT020BUT")     
Local lCT20ALTA := ExistBlock("CT20ALTA") // P.E. executado antes da alteracao da conta    
Local lCT20ALTD := ExistBlock("CT20ALTD") // P.E. executado depois da alteracao da conta    
local aButtons  := {}
Local aEaiRet	:= {}

Local aHeadCTS:={}
Local aColsCTS:={}
Local aColsOr := {}
Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]

//*****************************
// P.E. validação da gravação *
//*****************************
If l020VlGrv

	cGetD	:= "ExecBlock('CTB020VG',.F.,.F.,{4})"

EndIf      

If lCT20ALTA
	ExecBlock("CT20ALTA",.F.,.F.)
Endif

dbSelectArea(cAlias)
dbSetOrder(1)
If !SoftLock(cAlias)
	Return
EndIf
If lCtb020Vld
	If !ExecBlock("CTB020VLD", .F., .F.,nOpc)
		Return
    EndIf
EndIf         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os dados da Enchoice                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RegToMemory( "CT1", .F., .T. )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aheader                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("CVD")
While !Eof() .And. SX3->X3_ARQUIVO=="CVD"
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		nUsado++
		Aadd(aHeader,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE ,;
			SX3->X3_TAMANHO ,;
			SX3->X3_DECIMAL ,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO ,;
			SX3->X3_CONTEXT } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do acols                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CVD")
dbSetOrder(1)
MsSeek(xFilial("CVD")+M->CT1_CONTA)
While !Eof() .And. xFilial("CVD") == CVD->CVD_FILIAL .And. M->CT1_CONTA == CVD->CVD_CONTA
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		If aHeader[nX][10]=="V"
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
		Else
			aCols[Len(aCols)][nX] := CVD->(FieldGet(FieldPos(aHeader[nX][2])))
		EndIf
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
	aadd(aRegNo,CVD->(RecNo()))
	dbSelectArea("CVD")
	dbSkip()
EndDo
If Empty(aCols)
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
EndIf

LlenaCTS(@aHeadCTS,@aColsCTS,@aColsOr) //Monta aCols y aheader de CTS (Vision Gerencial)
If lCT020BUT
	aButtons := ExecBlock("CT020BUT",.F.,.F.,aButtons)
Endif

If !lCTB020AUT		// SE FOR ROTINA AUTOMATICA
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo do tamanho dos objetos                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSize := MsAdvSize()
	aObjects := {}
	AAdd( aObjects, { 100, 100, .t., .t. } )
	AAdd( aObjects, { 100, 100, .t., .f. } )
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )

	DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	EnChoice( "CT1", nReg, nOpc, , , , , aPosObj[1],NaoAltera(cAlias,{"CT1_DC"}),3)

	If !(cPaisLoc $ "DOM|MEX")
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {'',''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	Else
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	EndIf

	oGetVis:=MsNewGetDados():New(0,0,90,aPosObj[2,4]-7,7,"Ctba20LOk()" ,"VisionesOk()" ,nil, NIL, 0, 999,"AllwaysTrue" ,"","CTBA20Del()" ,  oFold020:aDialogs[1], aHeadCTS, aColsCTS) //Visiones Gerenciales

	If !(cPaisLoc $ "DOM|MEX")
		oGetD:=MsGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba020LOk","Ctba020TOk","",.T.,,1,,999,"Ctba020FOk",,,,oFold020:aDialogs[2])
		cGetD:= cGetD + " .and. oGetD:TudoOk()"
	EndIf

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(CTB020Val() .and. VisionesOk(),If(!Obrigatorio(aGets,aTela) .Or. !(&(cGetD)),nOpcA:=0,oDlg:End()),nOpcA:=0)},{||oDlg:End()},,aButtons)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas pela rotina de inclusao automatica     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If EnchAuto(cAlias,aAutoCab,{|| Obrigatorio(aGets,aTela)},aRotina[nOpc][4]) .and. MsGetDAuto(aAutoItens,"Ctba020LOk",{|| .T.},aAutoCab)
		nOpcA := 1
	EndIf
EndIf  

If nOpcA == 1
	
	BEGIN TRANSACTION
		PlnCtaGrv(2,aRegNo)
		If !lCTB020AUT
			CTSAlt(oGetVis:aCols, aColsOr)
		EndIf
		
		If Empty(CT1->CT1_CTASUP).and. !lCTB020AUT
			// Aviso de que a conta superior nao foi preenchida
			Help(" ",1,"NOCTASUP")
		EndiF
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o plano de contas esta sincroni- ³
		//³ zado com o plano de contas orcamentario      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"
			PcoSincCO("CT1",2)
		EndIf
		
		
		Reclock("CT1")
		
		If ExistBlock("CTBA20CT")
			ExecBlock("CTBA20CT",.F.,.F.,nOpc)
		Endif
		
		MsUnlock()
		
		If lCT20ALTD
			ExecBlock("CT20ALTD",.F.,.F.)
		Endif
		If !lCTB020AUT .And. FWHasEAI("CTBA020",.T.,,.T.)
			//Informado o quinto parâmetro "cFunName" para que o ResponseMessage retorne para o adapter correto,
			//no caso da integração ser chamada por outra rotina
			aEaiRet:= FwIntegDef( 'CTBA020', , , , 'CTBA020' )
			
			If !aEaiRet[1]
				Help(" ",1,"HELP","Erro EAI",STR0080,3,1)//"Problemas na integração EAI, Transação não executada.Por favor verificar no Monitor EAI"
				DisarmTransaction()
			EndIf
		EndIf
		
	END TRANSACTION
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³Integracao SIGAOMS X SIGAGFE	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	MaEnvEAI(/*EMPRESA*/,/*FILIAL*/,nOpc,"CTBA020",{ { "CT1", "CTBA020_CT1", NIL, NIL, NIL, NIL } } )
EndIF


MsUnlockAll()  

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctba020Vis³ Autor ³ Eduardo Riera         ³ Data ³19.09.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de Visualizacao do Plano de Contas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctba020Vis(cAlias,nReg,nOpc)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Ctba020Vis(cAlias,nReg,nOpc)
Local nOpcA := 0
Local aSize     := {}
Local aObjects  := {}
Local aInfo     := {}
Local aPosObj   := {}
Local aRegNo    := {}
Local oDlg
Local nUsado    := 0
Local nX        := 0
Local cGetD     := ".T."  
Local lCT020BUT := ExistBlock("CT020BUT")
Local aButtons  := {}

Local aHeadCTS:={}
Local aColsCTS:={}
Local aColsOr:={}

Private aHeader := {}
Private aCols   := {}
Private aTELA[0][0]
Private aGETS[0]

dbSelectArea(cAlias)
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os dados da Enchoice                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lCT020BUT
	aButtons := ExecBlock("CT020BUT",.F.,.F.,aButtons)
Endif
	
RegToMemory( "CT1", .F., .T. ) 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aheader                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("CVD")
While !Eof() .And. SX3->X3_ARQUIVO=="CVD"
	If ( X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL )
		nUsado++
		Aadd(aHeader,{ AllTrim(X3Titulo()),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE ,;
			SX3->X3_TAMANHO ,;
			SX3->X3_DECIMAL ,;
			SX3->X3_VALID	,;
			SX3->X3_USADO	,;
			SX3->X3_TIPO	,;
			SX3->X3_ARQUIVO ,;
			SX3->X3_CONTEXT } )
	EndIf
	dbSelectArea("SX3")
	dbSkip()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do acols                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("CVD")
dbSetOrder(1)
MsSeek(xFilial("CVD")+M->CT1_CONTA)
While !Eof() .And. xFilial("CVD") == CVD->CVD_FILIAL .And. M->CT1_CONTA == CVD->CVD_CONTA
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		If aHeader[nX][10]=="V"
			aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
		Else
			aCols[Len(aCols)][nX] := CVD->(FieldGet(FieldPos(aHeader[nX][2])))
		EndIf
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
	aadd(aRegNo,CVD->(RecNo()))
	dbSelectArea("CVD")
	dbSkip()
EndDo
If Empty(aCols)
	aadd(aCOLS,Array(nUsado+1))
	For nX := 1 To nUsado
		aCols[Len(aCols)][nX] := CriaVar(aHeader[nX][2])
	Next nX
	aCOLS[Len(aCols)][nUsado+1] := .F.
EndIf

LlenaCTS(@aHeadCTS,@aColsCTS,@aColsOr) //Monta aCols y aheader de CTS (Vision Gerencial)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calculo do tamanho dos objetos                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize()
aObjects := {}
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 100, .t., .f. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlg TITLE cCadastro From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

	If !(cPaisLoc $ "DOM|MEX")
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {'',''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	else
		oFold020 := TFolder():New( aPosObj[2,1],aPosObj[2,2], aFolder, {''}, oDlg,,,, .T., , aPosObj[2,4]-5, aPosObj[2,3] ) //gsa
	endif	

	EnChoice( "CT1", nReg, nOpc, , , , , aPosObj[1],NaoAltera(cAlias,{"CT1_DC"}),3)
	oGetVis:=MsNewGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba20LOk()" ,"VisionesOk()" ,nil,{}, 0, 999,"AllwaysTrue" ,"",nil ,  oFold020:aDialogs[1], aHeadCTS, aColsCTS) //Visiones Gerenciales
	
	If !(cPaisLoc $ "DOM|MEX")
		oGetD:=MsGetDados():New(0,0,90,aPosObj[2,4]-7,nOpc,"Ctba020LOk","Ctba020TOk","",.T.,,1,,999,"Ctba020FOk",,,,oFold020:aDialogs[2])

		cGetD:="oGetD:TudoOk()"
	EndIf
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(.T.,If(!Obrigatorio(aGets,aTela) .Or. !(&(cGetD)),nOpcA:=0,oDlg:End()),nOpcA:=0)},{||oDlg:End()},,aButtons)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020LP  ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Sugere conta de Lucros e Perdas                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb020LP()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o do SX3 do campo CT1_CLASSE                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020LP()

Local aSaveAREA := GetArea()

LOCAL  lRet := .T.
Local aTamConta	:= TamSX3("CT1_CONTA")
Local nTamanho 	:= aTamConta[1]
Local cMemMvs 	:= Sv020Mem()		// Funcao que salva os mv_par??

IF m->ct1_classe=="2"						// Analitica
	Pergunte("CTB020",.F.)
	If Empty(M->CT1_CTALP)
		M->CT1_CTALP := mv_par07			// Conta de Apuracao de Lucros e Perdas
	EndIf
	If Empty(M->CT1_CTAPON)	
		M->CT1_CTAPON:= mv_par08			// Conta Ponte de Apuracao de Lucros e Perdas
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a conta seja sint‚tica, limpa                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->CT1_CTALP	:= Space(nTamanho)	
	M->CT1_CTAPON 	:= Space(nTamanho)
EndIF

Sv020Mem(cMemMvs)

RestArea(aSaveAREA)

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020Var ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 04/11/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Sugere conta de Variacao Monetaria                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb020Var()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o do SX3 do campo CT1_CLASSE                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020Var()

Local aSaveAREA := GetArea()

LOCAL  lRet := .T.
Local aTamConta	:= TamSX3("CT1_CONTA")
Local nTamanho 	:= aTamConta[1]
Local cMemMvs 	:= Sv020Mem()		// Funcao que salva os mv_par??

IF m->ct1_classe=="2"						// Analitica
	Pergunte("CTB020",.F.)
	If Empty(M->CT1_CTAVM)
		M->CT1_CTAVM := mv_par05			// Conta de Variacao Monetaria
	EndIf	
	If Empty(M->CT1_CTARED)
		M->CT1_CTARED:= mv_par06			// Conta Redutora da Variacao Monetaria
	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a conta seja sint‚tica, limpa                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	M->CT1_CTAVM	:= Space(nTamanho)	
	M->CT1_CTARED 	:= Space(nTamanho)
EndIF

lRefresh := .T.
Sv020Mem(cMemMvs)

RestArea(aSaveAREA)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Sv020Mem ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 12/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Salva as variaveis mv_par?? caso seja via chamada externa   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Sv020Mem(ParC1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ParC1 = Nome do arquivo com as variaveis de memoria        ³±±
±±³          ³         Caso nao for passado indica a gravacao dos MV_PAR??³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Sv020Mem(cMemMvs)

If cMemMvs = Nil
//	If FunName() # "CTBA020"	// Somente se for Chamada externa

/*		Restore from AP6 Nao esta funcionando - Substituido ate ser corrigido

		cMemMvs := CriaTrab(, .F.) + ".Mem"
		SAVE ALL LIKE MV_PAR* TO (cMemMvs)	// Salvo e restauro caso seja chamado externamente
											// Via F3 - Tratamento deveria estar na chamada do F3
											// Pois pode ocorrer em outras situacoes, caso tipos
											// dos mv_par?? da rotina que chamou for diferente
		                                    // da existente do grupo CTB020
*/

		cMemMvs := { 	MV_PAR01, MV_PAR02, MV_PAR03, MV_PAR04, MV_PAR05,;
						MV_PAR06, MV_PAR07, MV_PAR08 }

//	Endif

// ElseIf File(cMemMvs)

ElseIf cMemMvs <> Nil

//	RESTORE From (cMemMvs) ADDITIVE
//	Ferase(cMemMvs)

	MV_PAR01 := cMemMvs[1]		// Restauro o conteudo anterior
	MV_PAR02 := cMemMvs[2]
	MV_PAR03 := cMemMvs[3]
	MV_PAR04 := cMemMvs[4]
	MV_PAR05 := cMemMvs[5]
	MV_PAR06 := cMemMvs[6]
	MV_PAR07 := cMemMvs[7]
	MV_PAR08 := cMemMvs[8]

Endif

Return cMemMvs     

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ctb020Cta ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 27/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao da Conta digitada -> SX3                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ctb020Cta()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctb020cta()

Local aSaveArea := GetArea()
Local lRet 		:= .T.

lRet := Iif((ExistChav("CT1",,1) .And. Ctb020Sup(m->ct1_conta) .And. ;
		Ctb020Dig(m->ct1_conta) .And. Ctb020Prox(.t.) .And.;
		FreeForUse("CT1",m->ct1_conta)),.T.,.F.)
		
RestArea(aSaveArea)                                                         
  
// Verifica se conta que esta sendo incluida consta no cache como conta invalida e atualiza o cache.
//
AtuVldEnt("CT1", M->CT1_CONTA)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PlnCtaGrv ³ Autor ³ Eduardo Riera         ³ Data ³19.09.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de gravacao do plano de contas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Sempre .T.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: 1 - Inclusao                                         ³±±
±±³          ³       2 - Alteracao                                        ³±±
±±³          ³       3 - Exclusao                                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function	PlnCtaGrv(nOpcA,aRegNo)

Local aArea    := GetArea("CT1")
Local nX       := 0
Local nY       := 0
Local nMaxFor  := Len(aCols)
Local nDeleted := Len(aHeader)+1
Local nPEnt    := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_ENTREF"})
Local bCampo   := {|nCPO| Field(nCPO) }
Local lTravou  := .F.
Local nOpc      := 0  
Local aCposHistor := {}
Local aEaiRet		:= {}

DEFAULT aRegNo := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a operacao                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcA <> 3
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o cabecalho                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("CT1")
	dbSetOrder(1)
	If MsSeek(xFilial("CT1")+M->CT1_CONTA)
		RecLock("CT1")
	Else
		RecLock("CT1",.T.)
	EndIf
	For nY := 1 To FCount()
		AADD(aCposHistor,{CT1->(FieldName(nY)),CT1->&(EVAL(bCampo,nY)),""})
	Next nY	
	
	For nY := 1 TO FCount()
		FieldPut(nY,M->&(EVAL(bCampo,nY)))
	Next nY
	CT1->CT1_FILIAL := xFilial("CT1")
	CT1->( FKCommit() ) 	



	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Histórico de Alterações na tabela CW4.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpc := If(nOpcA == 1,3,If(nOpcA==2,4,5))               
	If nOpc == 3
		CTBGrvHist(xFilial("CT1"),"CT1"		,CT1->CT1_CONTA,      ,ValType(CT1->CT1_CONTA),"CT1_CONTA",""       ,CT1->CT1_CONTA,nOpc)
		//		   cFilTabela	 ,cEntidade ,cCodigo       ,cGrupo,cTipoCampo             ,cCampo,cValorAnt,cValorNovo    ,nOpc)
	Else	  
		For nY := 1 To Len(aCposHistor)
			aCposHistor[nY][3] := CT1->&(EVAL(bCampo,nY))	  
			If aCposHistor[nY][2] <> aCposHistor[nY][3]
				CTBGrvHist(xFilial("CT1"),"CT1"     ,CT1->CT1_CONTA,      ,ValType(aCposHistor[nY][1]),aCposHistor[nY][1],aCposHistor[nY][2],aCposHistor[nY][3],nOpc)
				//           cFilTabela	 ,cEntidade ,cCodigo       ,cGrupo,cTipoCampo                 ,cCampo            ,cValorAnt         ,cValorNovo        ,nOpc)
        	EndIf
    	Next nY
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava os itens                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To nMaxFor // Exclui primeiro os registros deletados para nao violação de chave primaria 
		If ( aCols[nX][nDeleted] )     
			If ( Len(aRegNo) >= nX )
				dbSelectArea("CVD")
				MsGoto(aRegNo[nX])
				RecLock("CVD")
				dbDelete()
				MsUnLock()
			EndIf
		EndIf		
	Next nX			
	For nX := 1 To nMaxFor        
		If ( aCols[nX][nDeleted] )
			loop // Nao considerado os itens deletado pois ja foram excluidos da base no laco de cima 
		Endif
		If ( Len(aRegNo) >= nX )
			dbSelectArea("CVD")
			MsGoto(aRegNo[nX])
			RecLock("CVD")
			lTravou := .T.
		Else
			If ( !aCols[nX][nDeleted] .And. !Empty(aCols[nX][nPEnt]) )
				RecLock("CVD",.T.)
				lTravou := .T.
			Else
				lTravou := .F.
			EndIf
		EndIf
		If lTravou
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os itens                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nY := 1 to Len(aHeader)
				If aHeader[nY][10] <> "V"
					CVD->(FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY]))
				EndIf
			Next nY
			CVD->CVD_FILIAL := xFilial("CVD")
			CVD->CVD_CONTA  := M->CT1_CONTA
		EndIf
	Next nX	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclucao dos itens                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To nMaxFor
		If ( Len(aRegNo) >= nX )
			dbSelectArea("CVD")
			MsGoto(aRegNo[nX])
			RecLock("CVD")
			dbDelete()
			MsUnlock()
		EndIf
	Next nX
		
	CVD->( FKCommit() ) 

	dbSelectArea("CT1")
	dbSetOrder(1)
	If MsSeek(xFilial("CT1")+M->CT1_CONTA)
	
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui o Registro do De-Para                                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
			
			lEaiRet := .T.
			If !lCTB020AUT .And. FWHasEAI("CTBA020",.T.,,.T.)
				//Informado o quinto parâmetro "cFunName" para que o ResponseMessage retorne para o adapter correto,
				//no caso da integração ser chamada por outra rotina
				aEaiRet:= FwIntegDef( 'CTBA020', , , , 'CTBA020' )
			
				If !aEaiRet[1]
					Help(" ",1,"HELP","Erro EAI",STR0080,3,1)//"Problemas na integração EAI, Transação não executada."
					DisarmTransaction()
					lEaiRet := .F.
				EndIf
			EndIf
			
			If lEaiRet
				RecLock("CT1")
				dbDelete()
				MsUnLock()
			EndIf
		
		End Transaction
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Histórico de Alterações na tabela CW4.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpc := If(nOpcA == 1,3,If(nOpcA==2,4,5))
	CTBGrvHist(xFilial("CT1"),"CT1"     ,CT1->CT1_CONTA,      ,ValType(CT1->CT1_CONTA),"CT1_CONTA",M->CT1_CONTA,""        ,nOpc)
	//		   cFilTabela	 ,cEntidade ,cCodigo       ,cGrupo,cTipoCampo             ,cCampo          ,cValorAnt   ,cValorNovo,nOpc)
	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a integridade da rotina                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctba020LOk³ Autor ³ Eduardo Riera         ³ Data ³19.09.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao da linhaOk da Getdados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Expl1: Indica se a linha é valida                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba020LOk()

Local nX        :=  1
Local nUsado    := Len(aHeader)
Local nPEnt     := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_ENTREF"})
Local nPPla     := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_CODPLA"})
Local nPCta     := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_CTAREF"})
Local nPCc      := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_CUSTO" })
Local nPVersao  := aScan(aHeader,{|x| AllTrim(x[2])=="CVD_VERSAO" })
Local lRetorno  := .T.
Local lCT020LOK := ExistBlock("CT020LOK")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica os campo obrigatorios                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCols) == 1   					// se tem soh uma linha criada da getdaos verifica se codigo plano referencial esta preenchido 
	If !aCols[1][nUsado+1] .And. Empty(aCols[1][nPEnt]) .And. IIf(lExstCdPla,Empty(aCols[1][nPPla]),.T.) .And. Empty(aCols[1][nPCta])
		aCols[1, nUsado+1 ] := .T.  		//caso nao esteja preenchido exclui a linha para nao validar obrigatoriedade do campo CVD_TPUTIL
	EndIf
EndIf
lRetorno := MaCheckCols(aHeader,aCols,N)
If !aCols[n][nUsado+1] .And. (!Empty(aCols[n][nPEnt]) .Or. IIf(lExstCdPla,!Empty(aCols[n][nPPla]),.F.) .Or. !Empty(aCols[n][nPCta]))
	If Empty(aCols[n][nPEnt]) .Or. IIf(lExstCdPla,Empty(aCols[n][nPPla]),.F.) .Or. Empty(aCols[n][nPCta]) .Or. Empty(aCols[n][nPVersao])
		Help(" ",1,"HELP","OBRIGATORIO",STR0053+Chr(10)+Chr(13)+STR0054+IIf(lExstCdPla,STR0055,"")+STR0056,3,1)  //"Favor preencher todos os campos da grade abaixo:"##"'Entidade'"##", 'Plano Ref.'"##" e a 'Conta Ref' pois um ou mais deles está vazio."
		lRetorno := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a duplicidade de registros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno
	For nX := 1 To Len(aCols)
		If !aCols[nX][nUsado+1]  .And. !aCols[n][nUsado+1] 
			If nX <> N
				// Valida se existe outro plano, conta e centro de custo iguais
				If (aCols[n][nPEnt] == aCols[nX][nPEnt] .and. aCols[n][nPPla] == aCols[nX][nPPla] .AND. aCols[n][nPCta] == aCols[nX][nPCta] .and. aCols[n][nPCc] == aCols[nX][nPCc];
					.And. aCols[n][nPVersao] == aCols[nX][nPVersao])
					Help(" ",1,"JAEXISTINF")
					lRetorno := .F.
				EndIf
			EndIf
		EndIf
	Next nX
EndIf

//Limpa variavel para nova linha ficar travada para consulta
//F3 antes de escolher o plano e a conta referencial
If lRetorno .And. lExstCdPla .And. !lCTB020AUT
	cCvdCodPla := ""
EndIf

If lCT020LOK
	If !ExecBlock("CT020LOK",.F.,.F.)
		lRetorno := .F.	
    Endif 
Endif    
     

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctba020FOk³ Autor ³ Felipe Aurelio de Melo³ Data ³10.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao do campoOk da Getdados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Expl1: Indica se o campo e valido                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ctba020FOk()

Local nColPosNow := oGetD:oBrowse:nColPos
Local nLinPosNow := oGetD:oBrowse:nAt
Local nCodPlaPos := aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CODPLA" })
Local lRetorno   := .T.

If lExstCdPla .And. nColPosNow = nCodPlaPos
	cCvdCodPla := IIf(Type("M->CVD_CODPLA") = "U","",M->CVD_CODPLA)
Else
	If !lExstCdPla
		cCvdCodPla := "*" //Para não proibir alteração do campo
	EndIf
EndIf    
 
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Ctba020TOk³ Autor ³ Felipe Aurelio de Melo³ Data ³15.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao do cTudoOk da Getdados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Expl1: Indica se o o conteúdo dos campos são válidos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Ctba020TOk()

Local nColEnt  := aScan(aHeader,{|x|Alltrim(x[2])=="CVD_ENTREF" })
Local nColPla  := aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CODPLA" })
Local nColCta  := aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CTAREF" })
Local nUsado   := Len(aHeader)
Local nLinPos  := 1      
Local lCT020TOK := ExistBlock("CT020TOK")
Local lRetorno := .T.
		

If !(cPaisLoc $ "DOM|MEX")
If Len(aCols) == 1   					// se tem soh uma linha criada da getdaos verifica se codigo plano referencial esta preenchido 
	If !aCols[1][nUsado+1] .And. Empty(aCols[1][nColEnt]) .And. IIf(lExstCdPla,Empty(aCols[1][nColPla]),.T.) .And. Empty(aCols[1][nColCta])
		aCols[1, nUsado+1 ] := .T.  		//caso nao esteja preenchido exclui a linha para nao validar obrigatoriedade do campo CVD_TPUTIL
	EndIf
EndIf		
	If ( !Empty(aCols[n][nColEnt]) .Or. IIf(lExstCdPla,!Empty(aCols[n][nColPla]),.F.) .Or. !Empty(aCols[n][nColCta]) ) .And. !aCols[n][nUsado+1] 
		If Empty(aCols[n][nColEnt]) .Or. IIf(lExstCdPla, Empty(aCols[n][nColPla]),.F.) .Or.  Empty(aCols[n][nColCta])
			lRetorno := .F.
			Help(" ",1,"HELP","OBRIGATORIO","Favor preencher todos os campos da grade abaixo:"+Chr(10)+Chr(13)+"'Entidade'"+IIf(lExstCdPla,", 'Plano Ref.'","")+" e a 'Conta Ref' pois um ou mais deles está vazio.",3,1)
		Else
			If lExstCdPla
				CVN->(DbSetOrder(2))
				For nLinPos:=1 To Len(aCols)
					If CVN->(!DbSeek(xFilial("CVN")+aCols[nLinPos,nColPla]+aCols[nLinPos,nColCta]))
						lRetorno := .F.
						nLinPos:=Len(aCols)
						Help(" ",1,"HELP","CORRIGIR","Favor corrigir 'Plano Ref.' e a 'Conta Ref' pois estão inconsistentes.",3,1)
					EndIf
				Next nLinPos
			EndIf
		EndIf
	EndIf    
EndIf
If lCT020TOK
	If !ExecBlock("CT020TOK",.F.,.F.)
		lRetorno := .F.	
    Endif 
Endif

//Integração Protheus com SIGAGFE  T
If lRetorno
	If !IntProtGfe( IIF(INCLUI,3, IIF(ALTERA,4,5) ) )
		lRetorno := .F.
	EndIf
EndIf

Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CTBA020LEGEN ³ Autor ³ Renato F. Campos  ³ Data ³ 29/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda referente ao status                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CTBA020LEGEN()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ CTBA020                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba020leg()

BrwLegenda(STR0011,STR0012,{	{ "BR_VERDE"    , STR0013},;  //"Legenda"###"Conta Contabil"###"Sem Restrição"
								{ "BR_VERMELHO" , STR0014},;  //"Bloqueado"
								{ "BR_AMARELO"	, STR0015},;  //"Exercicio Não Inciado"
								{ "BR_CINZA"	, STR0016},;  //"Exercicio Finalizado"
								{ "BR_LARANJA"	, STR0017}})   //"Bloqueado no Periodo"
									

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Paulo Carnelossi      ³ Data ³07/03/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados         ³±±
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

Local aRotina := {	{ OemToAnsi(STR0001),"AxPesqui"	  ,0 , 1,,.F.},;  //"Pesquisar"
					{ OemToAnsi(STR0002),"Ctba020Vis",0 , 2},;  //"Visualizar"
					{ OemToAnsi(STR0003),"Ctba020Inc",0 , 3},;  //"Incluir"
					{ OemToAnsi(STR0004),"Ctba020Alt",0 , 4},;  //"Alterar"
					{ OemToAnsi(STR0005),"Ctba020Del",0 , 5},;  //"Excluir"
					{ OemToAnsi(STR0034),"Ctba020Imp",0 , 3},;  //"Importar"
					{ OemToAnsi(STR0035),"Ctba020Exp",0 , 4},;  //"Exportar"
					{ OemToAnsi(STR0011),"Ctba020leg",0 , 6,,.F.},; //"Legenda"
					{ OemToAnsi(STR0045),"MSDOCUMENT", 0 , 4} }		// "Conhecimento" 

If cPaisLoc <> "BRA" .And. __lCtrCtb
	Aadd (	aRotina, {OemToAnsi(STR0067),"CTBA001", 0 , 4 })		//"Controles Contábeis"				
EndIf				

Return(aRotina)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTB020DTIN  ³Autor ³ Eduardo Lima         ³ Data ³ 27/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data de inicio de bloqueio						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTB020DTIN()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o no SX3 do campo CT1_DTBLIN (Data de Bloqueio)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020DTIN()

Local lRet := .T.

If !empty(M->CT1_DTBLIN) .and. !empty(M->CT1_DTEXIS) .and. M->CT1_DTBLIN < M->CT1_DTEXIS
	Help(" ",1,"HELP","DTBLIN",STR0058,3,1)  //A data de inicio bloqueio não pode ser menor que a data de inicio de existencia.
	lRet:=.F.
Endif                                                                                                                    

IF	lRet .and. !empty(M->CT1_DTBLFI) .and. !empty(M->CT1_DTBLIN) .and. M->CT1_DTBLFI < M->CT1_DTBLIN
	Help(" ",1,"HELP","DTBLIN",STR0059,3,1)  //A data de inicio bloqueio não pode ser maior que a data de final de bloqueio.
	lRet:=.F.
Endif

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTB020DTFI  ³Autor ³ Eduardo Lima         ³ Data ³ 27/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data de fim de bloqueio	    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   CTB020DTFI()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o no SX3 do campo CT1_DTBLFI (Data de Bloqueio)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB020DTFI()

Local lRet := .T.

If !empty(M->CT1_DTBLFI) .and. !empty(M->CT1_DTEXIS) .and. M->CT1_DTBLFI < M->CT1_DTEXIS
	Help(" ",1,"HELP","DTBLFI",STR0060,3,1)//A data de final de bloqueio não pode ser menor que a data de inicio de existencia.
	lRet:=.F.
Endif

If lRet .and. !empty(M->CT1_DTBLFI) .and. !empty(M->CT1_DTBLIN) .and. M->CT1_DTBLFI < M->CT1_DTBLIN
	Help(" ",1,"HELP","DTBLFI",STR0061,3,1)  //A data de final de bloqueio não pode ser menor que a data de inicio de bloqueio
	lRet:=.F.
Endif

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CTB20DEXIN  ³Autor ³ Eduardo Lima         ³ Data ³ 27/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a data de inicio de existencia    					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   CTB20DEXIN()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T./.F.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Valida‡„o no SX3 do campo CT1_DTEXIS (Data de Ini Existecia)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum.                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION CTB20DEXIN()

Local lRet := .T.

If !empty(M->CT1_DTEXIS) .and. !empty(M->CT1_DTEXSF) .and. M->CT1_DTEXSF < M->CT1_DTEXIS
	Help(" ",1,"HELP","DTEXIN",STR0062,3,1)  //A data de inicio de existencia não pode ser maior que a data de fim de existencia 
	lRet:=.F.
Endif

If lRet .and. !empty(M->CT1_DTEXIS) .and. !empty(M->CT1_DTBLFI) .and.  M->CT1_DTBLFI < M->CT1_DTEXIS
	Help(" ",1,"HELP","DTEXIN",STR0063,3,1)//A data de inicio de existencia não pode ser maior que a data de final de bloqueio     
	lRet:=.F.
Endif


If lRet .and. !empty(M->CT1_DTEXIS) .and. !empty(M->CT1_DTBLIN) .and.  M->CT1_DTBLIN < M->CT1_DTEXIS
	Help(" ",1,"HELP","DTEXIN",STR0064,3,1)    //A data de inicio de existencia não pode ser maior que a data de inicio de bloqueio
	lRet:=.F.
Endif


Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTB020VAL ºAutor  ³Marcello            ºFecha ³ 27/04/2010  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica os dados digitados para a gravação.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ctba020 - lancamento complementar                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTB020Val()
Local lRet		:= .T.
Local cFilCT1	:= ""
Local aCT1	:= {}
Local aArea		:= {}

If CTBLCUso()
	If M->CT1_LCCMPL == "1"
		If Empty(M->CT1_CTPART) .Or. Empty(M->CT1_CTCPAR)
			Help(" ",1,"CT1CRIA",,STR0046 + "." + STR0047 + ".",1,0)//"Para o uso de lançamentos complementares, são necessárias as contas de partida e contra-partida"###"Informe-as nos campos correspondetes"
			lRet := .F.
		Else
			aArea := GetArea()
			DbSelectArea("CT1")
			aCT1 := GetArea()
			CT1->(DbSetOrder(1))
			cFilCT1 := xFilial("CT1")
			/* verificando a conta de partida para o lancamento complementar */
			If DbSeek(cFilCT1 + M->CT1_CTPART)
				If CT1->CT1_CLASSE == "1"	/* conta sintetica */
					Help(" ",1,"CT1CRIA2",,STR0048 + "." + STR0049 + ".",1,0)//"As contas para lançamentos complementares devem ser de classe analítica"###"Informe uma conta válida"
					lRet := .F.
				Else
					If CT1->CT1_LCCMPL == "1"
						Help(" ",1,"CT1CRIA3",,STR0050 + "." + STR0049 + ".",1,0)//"As conta para lançamentos complementares não podem exigir lançamento complementar"
						lRet := .F.
					Endif
				Endif
			Else
				Help(" ",1,"CT1CRIA4",,STR0051 + "." + STR0049 + ".",1,0)//"A conta de partida para o lançamento complementar não foi encontrada"
				lRet := .F.
			Endif
			/* verificando a conta de partida para o lancamento complementar */
			If lRet
				If DbSeek(cFilCT1 + M->CT1_CTCPAR)
					If CT1->CT1_CLASSE == "1"	/* conta sintetica */
						Help(" ",1,"CT1CRIA5",,STR0048 + "." + STR0049 + ".",1,0)
						lRet := .F.
					Else
						If CT1->CT1_LCCMPL == "1"
							Help(" ",1,"CT1CRIA6",,STR0050 + "." + STR0049 + ".",1,0)
							lRet := .F.
						Endif
					Endif
				Else
					Help(" ",1,"CT1CRIA7",,STR0052 + "." + STR0049 + ".",1,0) //"A conta de contra-partida para o lançamento complementar não foi encontrada"
					lRet := .F.
				Endif
			Endif
			RestArea(aCT1)
			RestArea(aArea)
		Endif
	Else
		M->CT1_CTPART := ""
		M->CT1_CTCPAR := ""
	Endif
Endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Ctb020Vl  ºAutor  ³Marcelo Celi Marques   º Data ³  21/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite no ponto de entrada a validacao dos campos de memoria  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Verdadeiro ou Falso                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ SIGACTB                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ Nenhum                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ctb020Vl()
	Local lRet:=.T.     
	If ExistBlock("AT020VCA")
	   lRet:=ExecBlock("AT020VCA",.F.,.F.,)
	EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA020ExpºAutor  ³Marcelo Akama       º Data ³  11/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exporta o plano de contas para arquivo .CSV                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBA020Exp()
Local aRet		:=	{}   

SaveInter()

If ParamBox({	{6,STR0021,padr("",150),"",,"",90 ,.T.,STR0022,"",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE}},; //"Estrut. de plano de contas"###"Arquivo .CSV |*.CSV"
		STR0023,@aRet)  //"Exportar para estrutura de plano de contas"

	oProcess:= MsNewProcess():New( {|lEnd| CTBExpCSV( lEnd, oProcess, aRet[1], { {"CT1",1}, {"CVD",1} } )} )
	oProcess:Activate()

EndIf

RestInter()

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBA020ImpºAutor  ³Marcelo Akama       º Data ³  11/08/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importa plano de contas de arquivo .CSV                     º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBA020Imp()
Local aRet		:= {}
Local aArea		:= CT1->(GetArea())
Local aAreaCVD	:= CVD->(GetArea())
Local aCfg
Local cCampos

CT1->(dbGoTop())
CVD->(dbGoTop())
If CT1->(dbSeek(xFilial("CT1"))) .or. CVD->(dbSeek(xFilial("CVD")) )
	Aviso(STR0034,STR0036+CRLF+STR0037,{STR0033}) //"Importar"###"A importacao do plano de contas so pode ser"##"feita com o plano de contas vazio" //"Fechar"
	RestArea(aAreaCVD)
	RestArea(aArea)
	Return .F.
EndIf

SaveInter()
Pergunte("CTB020",.F.)
cCampos:="CT1_CONTA,CT1_DESC01,CT1_DESC02,CT1_DESC03,CT1_DESC04,CT1_DESC05,CT1_CLASSE,CT1_NORMAL"
If mv_par01 == 3 // Cod reduzido digitado
	cCampos += ",CT1_RES"
EndIf
cCampos += ",CT1_BLOQ,CT1_DTBLIN,CT1_DTBLFI,CT1_CVD02,CT1_CVD03,CT1_CVD04,CT1_CVD05,CT1_CVC02,CT1_CVC03,CT1_CVC04,CT1_CVC05,CT1_CTASUP,CT1_HP,CT1_ACITEM,CT1_ACCUST,CT1_ACCLVL,CT1_DTEXIS,CT1_DTEXSF,CT1_CTAVM,CT1_CTARED,CT1_CTALP,CT1_CTAPON,CT1_BOOK,CT1_GRUPO,CT1_RGNV1,CT1_RGNV2,CT1_RGNV3,CT1_CCOBRG,CT1_ITOBRG,CT1_CLOBRG,CT1_TRNSEF,CT1_LALUR,CT1_CTLALU,CT1_TPLALU,CT1_LALHIR,CT1_RATEIO,CT1_ACATIV,CT1_ATOBRG,CT1_ACET05,CT1_05OBRG"
aCfg := { { "CT1", cCampos, {||MsExecAuto({|x,y,z| CTBA020(x,y,z)}, xAutoCab, 3)} }, {"CVD",,} }

If ParamBox({	{6,STR0021,padr("",150),"",,"", 90 ,.T.,STR0022,"",GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE}},;	 //"Estrut. plano de contas"###"Arquivo .CVE |*.CVE" 
		STR0028,@aRet)  //"Importar estrutura de plano de contas"

	oProcess:= MsNewProcess():New( {|lEnd| CTBImpCSV( lEnd, oProcess, aRet[1], aCfg )} )
	oProcess:Activate()
	lCTB020AUT := .F.

EndIf

RestInter()
RestArea(aAreaCVD)
RestArea(aArea)

Return .T.

//-------------------------------------
/*	Modelo do Browser
@author  	Leandro Ferreira Paulino
@version 	P10 R1.4
@build		7.00.101202A
@since 		17/08/2011
@return 	oModel Objeto do Modelo	 */
//-------------------------------------
Static Function ModelDef()
Local oModel 	:= Nil
Local oStruCT1	:= Nil

oStruCT1 := FwFormStruct(1,"CT1")        

// Tira validação da estrutura
oStruCT1:SetProperty( '*'         , MODEL_FIELD_VALID, { || .T. } )
oStruCT1:SetProperty( '*'         , MODEL_FIELD_WHEN,  NIL )             

oModel:= MpFormModel():New("CTBA020",/*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields("CTBA020_CT1",Nil,oStruCT1,/*Pre-Validacao*/,/*Pos-Validacao*/,/*Carga*/)
oModel:SetDescription(STR0006) // Metodo XML
oModel:GetModel("CTBA020_CT1"):SetDescription(STR0006)
oModel:SetPrimaryKey({"CT1_CONTA"})

Return ( oModel )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson.Godoi         º Data ³ 23/01/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±º          ³Cod.Conta       ( CT1_CONTA)                                º±±
±±º          ³Descr.Moeda     ( CT1_DESC01)                               º±±
±±º          ³Classe da Conta ( CT1_CLASSE)                               º±±
±±º          ³Cond.Normal     ( CT1_NORMAL)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function IntegDef( cXml, nType, cTypeMsg )  
	Local aRet := {}
	aRet:= CTBI020( cXml, nType, cTypeMsg )
Return aRet 

//-----------------------------------------------------
/*/	Valid após a confirmação de inclusão/alteração/exclusão
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Static Function IntProtGfe(nOperation)
Local lRet := .T.
Local lIntGFE := SuperGetMv("MV_INTGFE",.F.,.F.)
Local cIntGFE2 := SuperGetMv("MV_INTGFE2",.F.,"2")

If lIntGFE == .T. .And. cIntGFE2 $ "1"
	If !InterGUE(nOperation)
		lRet := .F.
	EndIf
EndIf
	
Return lRet
//-----------------------------------------------------
/*/	Integra a tabela CT1(Protheus) com GUE(SIGAGFE) a cada registro novo
@author Felipe Machado de Oliveira
@version P11
@since 18/04/2013
/*/
//------------------------------------------------------
Static Function InterGUE(nOperation)
	Local aAreaGUE := GUE->( GetArea() )
	Local lRet :=  .T.
	Local oModelGUE := FWLoadModel("GFEA090")
	Local nTpOpSetad
	Local cMsg
	
	dbSelectArea("GUE")
	GUE->( dbSetOrder(1) )
	GUE->( dbSeek( xFilial("GUE")+M->CT1_CONTA ) )
	If !GUE->( Eof() ) .And. GUE->GUE_FILIAL == xFilial("GUE");
						 .And. AllTrim(GUE->GUE_CTACTB) == AllTrim(M->CT1_CONTA)

		oModelGUE:SetOperation( MODEL_OPERATION_UPDATE )
		nTpOpSetad := MODEL_OPERATION_UPDATE
		
	Else	
		oModelGUE:SetOperation( MODEL_OPERATION_INSERT )
		nTpOpSetad := MODEL_OPERATION_INSERT
		
	EndIf
	
	oModelGUE:Activate()
	
	If nOperation <> MODEL_OPERATION_DELETE
		oModelGUE:SetValue( 'GFEA090_GUE', 'GUE_TITULO'  , M->CT1_DESC01 )
		
		If nTpOpSetad == MODEL_OPERATION_UPDATE
			If nOperation == MODEL_OPERATION_INSERT
				oModelGUE:LoadValue( 'GFEA090_GUE', 'GUE_SIT', "1" )
			Endif
		Else
			oModelGUE:SetValue( 'GFEA090_GUE', 'GUE_FILIAL', xFilial("CT1") )
			oModelGUE:SetValue( 'GFEA090_GUE', 'GUE_CTACTB', M->CT1_CONTA )
		EndIf
		
	Else
		If nTpOpSetad <> MODEL_OPERATION_INSERT
			oModelGUE:LoadValue( "GFEA090_GUE", "GUE_SIT", "2" )
		EndIf
	Endif
	
	If nOperation != MODEL_OPERATION_DELETE .Or. nTpOpSetad != MODEL_OPERATION_INSERT
		If oModelGUE:VldData()
			oModelGUE:CommitData()
		Else
			lRet := .F.
			cMsg := STR0066+CRLF+CRLF+oModelGUE:GetErrorMessage()[6]
		EndIf
	EndIf
	
	oModelGUE:Deactivate()
	
	If !lRet
		Help( ,, STR0057,,cMsg, 1, 0 ) //"Atenção"
	EndIf
	
	RestArea( aAreaGUE )
	
Return lRet

///---------------------------Funciones para getdados de visiones
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³LlenaCTS   ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Llena el aCols que se mostrará para las Visiones de gestion ³±±
±±³          ³con las visiones que esten en los rangos de las cuentas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp1: aHeader a utilizar para las visiones de gestion     ³±±
±±³          ³ aExp2: aCols a utilizar para las visiones de gestion       ³±±
±±³          ³ aExp3: aCols que mantendra los valores originales          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LlenaCTS(aHeadCTS,aColsCTS,aColsOr)
Local nUsado:=0
Local nx:=0      
Local cAli:="CTS"
Local aHeadFijo:={"CTS_CODPLA","CTS_NOME","CTS_CONTAG","CTS_ORDEM","CTS_LINHA","CTS_FORMUL","CTS_IDENTI","CTS_TPSALD","CTS_CTTINI", "CTS_CTTFIM", "CTS_CTDINI", "CTS_CTDFIM",  "CTS_CTHINI", "CTS_CTHFIM" } //Solo los campos que presentara el getdados
Local cQuery := ""
Local cTempF := ""
dbselectarea("CTS")
aColsCTS:={}

DbSelectArea("SX3")
DbSetOrder(2)
FOR NX:=1 TO LEN(aHeadFijo)
	IF SX3->(dbSeek(aHeadFijo[NX]))
		nUsado++
		AADD(aHeadCTS,{ TRIM( X3Titulo()), x3_campo, x3_picture,x3_tamanho,;
				x3_decimal,SX3->X3_VALID ,x3_usado, x3_tipo, x3_f3, x3_context,X3Cbox(),SX3->X3_RELACAO } )
	ENDIF
NEXT

If !Inclui
	cTempF := CriaTrab(Nil, .F.)
	cQuery := "SELECT CTS_CODPLA, CTS_NOME,CTS_DESCCG, CTS_CONTAG, CTS_ORDEM, CTS_LINHA, CTS_FORMUL, CTS_IDENT, CTS_TPSALD, CTS_CTTINI, CTS_CTTFIM, CTS_CTDINI, CTS_CTDFIM,  CTS_CTHINI, CTS_CTHFIM "
	cQuery += "FROM "+RetsqlName("CTS") + " CTS "
	cQuery += "WHERE '"+CT1->CT1_CONTA+"' BETWEEN CTS_CT1INI AND CTS_CT1FIM "
	cQuery += "AND CTS_FILIAL = '" + xFilial("CTS", cFilAnt) + "' "
	cQuery += "AND D_E_L_E_T_ = '' "
	cQuery += "ORDER BY CTS_CODPLA" 
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTempF,.T.,.T.)
	(cTempF)->(dbGoTop())
	While (!(cTempF)->(EOF()))
		aAdd(aColsCTS, {(cTempF)->CTS_CODPLA, (cTempF)->CTS_NOME, (cTempF)->CTS_CONTAG, (cTempF)->CTS_ORDEM, (cTempF)->CTS_LINHA, (cTempF)->CTS_FORMUL, (cTempF)->CTS_IDENT, (cTempF)->CTS_TPSALD,(cTempF)->CTS_CTTINI,(cTempF)->CTS_CTTFIM,(cTempF)->CTS_CTDINI,(cTempF)->CTS_CTDFIM,(cTempF)->CTS_CTHINI,(cTempF)->CTS_CTHFIM, .F.})
		aAdd(aColsOr, {(cTempF)->CTS_CODPLA, (cTempF)->CTS_NOME, (cTempF)->CTS_CONTAG, (cTempF)->CTS_ORDEM, (cTempF)->CTS_LINHA, (cTempF)->CTS_FORMUL, (cTempF)->CTS_IDENT, (cTempF)->CTS_TPSALD,(cTempF)->CTS_CTTINI,(cTempF)->CTS_CTTFIM,(cTempF)->CTS_CTDINI,(cTempF)->CTS_CTDFIM,(cTempF)->CTS_CTHINI,(cTempF)->CTS_CTHFIM, .F.})
		(cTempF)->(dbSkip())
	EndDo
	(cTempF)->(dbCloseArea())
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CTBA020DIC³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida el contenido del campo especificado en el parametro  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1: Nombre del campo de tabla CTS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA020DIC(cCampo)
Local lRet := .F.
If cCampo == "CTS_CODPLA"
	lRet := ValidCodPl()
ElseIf cCampo == "CTS_CONTAG"
	lRet := ValidaGest()
Else
	lRet := .T.
EndIf
Return lRet

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ValidCodPl ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida que exista el código del plan ingresado              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet1: indica si es correcto el cídigo ingresado           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidCodPl()
Local lRet := .F.
Local nPos := 0
Local nPosVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosDes := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_NOME" })
dbSelectArea("CVE")
CVE->(dbSetOrder(1))
If !CVE->(dbSeek(xFilial("CVE")+M->CTS_CODPLA))
	Help( , ,'Help', ,STR0070,1,0) //"Ingresa un codigo de plan existente"
Else
	nPos := aScan(oGetVis:aCols, {|x| x[nPosVis] == M->CTS_CODPLA .AND. oGetVis:nat<>n })
	If nPos > 0
		Help( , ,'Help', ,STR0071,1,0) //"Código de plan ya existe para esta cuenta"
	Else
		oGetVis:aCols[n,nPosDes] := CVE->CVE_DESCRI
		lRet := .T.
	EndIf
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ValidaGest ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida que el codigo de entidad gerencial ingresada exista  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet1: Indica si es correcto o no el codigo ingresado      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValidaGest()
Local lRet := .F.
Local cLinha := ''
Local nPosVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosOrd := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_ORDEM" })
Local nPosli  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_LINHA" })
Local nPossld  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_TPSALD" })
Local nPosFrm  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_FORMUL" })
Local nPosID := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_IDENTI" })//7


dbSelectArea("CVF")
dbSelectArea("CTS")
CVF->(dbSetOrder(1))
CTS->(dbSetOrder(1))
If CVF->(dbSeek(xFilial("CVF")+GdFieldGet("CTS_CODPLA")+M->CTS_CONTAG))
	If CVF->CVF_CLASSE != "2"
		Help( , ,'Help', ,STR0072,1,0) //"Vision Gerencial inexistente o no es Analitica"
	Else
		lRet := .T.
		oGetVis:aCols[n,nPosOrd] := CVF->CVF_ORDEM
		If CTS->(dbSeek(xFilial("CTS")+oGetVis:aCols[n,nPosVis]+CVF->CVF_ORDEM))
			If !Empty(CTS->CTS_CT1INI) .OR. !Empty(CTS->CTS_CT1FIM)
				cLinha := SigLinea(oGetVis:aCols[n,nPosVis],CVF->CVF_ORDEM)
			
			Else
				cLinha := CTS->CTS_LINHA
			EndIf

		Else
		
			cLinha := soma1("000")
			
		EndIf
		oGetVis:aCols[n,nPosli] := cLinha
		oGetVis:aCols[n][nPossld]:=CTS->CTS_TPSALD
		oGetVis:aCols[n][nPosFrm]:=CTS->CTS_FORMUL 
		oGetVis:aCols[n][nPosID]:=CTS->CTS_IDENT 
		
		
	EndIf
Else
	Help( , ,'Help', ,STR0072,1,0) //"Vision Gerencial inexistente o no es Analitica"
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NuevoCTS   ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ingresa un nuevo item en la tabla CTS                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1: Numero de linea de aHeader                          ³±±
±±³          ³ aExp2: aCols del cual se tomará el item a ingresar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NuevoCTS(nLin, aColsCTS)
Local cFilCVF  := xFilial("CVF")
Local nX := 0
Local nPosVis  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosOrd  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_ORDEM" })
Local nPosli   := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_LINHA" })
Local nPosCtg  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CONTAG" })
Local nPossld  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_TPSALD" })
Local nPosFrm  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_FORMUL" })
Local nPosID   := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_IDENTI" })//7
Local nPosCtti := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTINI" })
Local nPosCttf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTFIM" })
Local nPosCtdi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDINI" })
Local nPosCtdf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDFIM" })
Local nPosCthi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHINI" })
Local nPosCthf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHFIM" })
Local cDesc    :=''

dbSelectArea("CTS")
CTS->(DBSETORDER(1))
dbSelectArea("CVE")
CVE->(dbSetOrder(1))
dbSelectArea("CVF")
CVF->(dbSetOrder(4))
For nX := nLin to len(aColsCTS)
	If !aColsCTS[nX][len(aColsCTS[nX])] .and. !Empty(aColsCTS[nX,nPosVis]) .and. !Empty(aColsCTS[nX,nPosCtg]) .and. !Empty(aColsCTS[nX,nPosOrd]) .and. !Empty(aColsCTS[nX,nPosli])
		If CVF->(dbSeek(cFilCVF+aColsCTS[nX,nPosVis]+aColsCTS[nX,nPosOrd]))
		    If CVE->(dbSeek(xFilial("CVE")+aColsCTS[nX,nPosVis]))
				cDesc   := CVE->CVE_DESCRI
			EndIf
			IF CTS->(DBSEEK(xFILIAL("CTS")+aColsCTS[nX,nPosVis]+aColsCTS[nX,nPosOrd]+aColsCTS[nX,nPosli]))
				RecLock("CTS", .F.)
			ELSE	
				RecLock("CTS", .T.)
				CTS->CTS_FILIAL := CVF->CVF_FILIAL
				CTS->CTS_CODPLA := CVF->CVF_CODIGO
				CTS->CTS_ORDEM  := CVF->CVF_ORDEM
				CTS->CTS_LINHA  := aColsCTS[nX,nPosli]
				
				CTS->CTS_CONTAG := CVF->CVF_CONTAG
				CTS->CTS_CTASUP := CVF->CVF_CTASUP
				CTS->CTS_NORMAL := CVF->CVF_NORMAL
				CTS->CTS_COLUNA := VAL(CVF->CVF_COLUNA)
				CTS->CTS_CLASSE := CVF->CVF_CLASSE
				CTS->CTS_NOME   := cDesc
			ENDIF	
			CTS->CTS_NOME   := cDesc
			CTS->CTS_CT1INI := M->CT1_CONTA
			CTS->CTS_CT1FIM := M->CT1_CONTA
			CTS->CTS_TPSALD := aColsCTS[nX,nPossld]
			CTS->CTS_IDENT  := aColsCTS[nX][nPosID]
			CTS->CTS_FORMUL := aColsCTS[nX,nPosFrm]
			CTS->CTS_CTTINI := aColsCTS[nX,nPosCtti]
			CTS->CTS_CTTFIM := aColsCTS[nX,nPosCttf]
			CTS->CTS_CTDINI := aColsCTS[nX,nPosCtdi]
			CTS->CTS_CTDFIM := aColsCTS[nX,nPosCtdf]
			CTS->CTS_CTHINI := aColsCTS[nX,nPosCthi]
			CTS->CTS_CTHFIM := aColsCTS[nX,nPosCthf]
			
			CTS->(MsUnlock())
		EndIf
	EndIf
Next nX
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTSAlt     ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Compara aCols original con aCols actual, y solo los items   ³±±
±±³          ³que tengan diferencias sufriran alteraciones                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp1: aCols que contiene los valores modificados          ³±±
±±³          ³ aExp2: aCols que contiene los valores originales           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTSAlt(aColsCTS, aColsOr)
Local nX   := 0
Local nLen := len(aColsOr)
Local nPos := 0
Local nPosVis  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosOrd  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_ORDEM" })//4
Local nPosli   := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_LINHA" })//5
Local nPosCtg  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CONTAG" })//3
Local nPossld  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_TPSALD" })//8
Local nPosFrm  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_FORMUL" })//6
Local nPosDes  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_NOME" })
Local nPosID   := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_IDENTI" })//7
Local nPosCtti := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTINI" })
Local nPosCttf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTFIM" })
Local nPosCtdi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDINI" })
Local nPosCtdf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDFIM" })
Local nPosCthi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHINI" })
Local nPosCthf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHFIM" })

For nX := 1 to len(aColsCTS)
	If nX <= nLen
		If aColsCTS[nX,len(aColsCTS[nX])] //si esta borrado
			CtsArreItem(aColsCTS[nX,nPosVis], aColsCTS[nX,nPosOrd], aColsCTS[nX,nPosli])
		Else
			nPos := aScan(aColsCTS, {|x| x[nPosVis]+x[nPosDes]+x[nPosCtg]+x[nPosOrd]+x[nPosli]+x[nPosFrm]+x[nPosID]+x[nPossld] == aColsOr[nX][nPosVis]+aColsOr[nX][nPosDes]+aColsOr[nX][nPosCtg]+aColsOr[nX][nPosOrd]+aColsOr[nX][nPosli]+aColsOr[nX][nPosFrm]+aColsOr[nX][nPosID]+aColsOr[nX][nPossld]+;
											 x[nPosCtti]+x[nPosCttf]+x[nPosCtdi]+x[nPosCtdf]+x[nPosCthi]+x[nPosFrm]})
			If nPos == 0
				nPosLlav :=0
				//si hubo cambios en la llave 
			   nPosLlav := aScan(aColsCTS, {|x| x[nPosVis]+x[nPosDes]+x[nPosCtg]+x[nPosOrd] == aColsOr[nX][nPosVis]+aColsOr[nX][nPosDes]+aColsOr[nX][nPosCtg]+aColsOr[nX][nPosOrd]})
			  	CTSMod(aColsOr[nX][nPosVis],aColsOr[nX][nPosOrd],aColsOr[nX][nPosli],nX,nPosLlav,aColsCTS)
			EndIf
		EndIf
	Else
		NuevoCTS(nX, aColsCTS)
	EndIf
Next nX
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTSMod     ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Modifica la visión de gestión en CTS                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1: Codigo del plan                                     ³±±
±±³          ³ cExp2: Orden de la vision                                  ³±±
±±³          ³ cExp3: Linea de la vision                                  ³±±
±±³          ³ nExp4: Numero de linea de aCols del cual se tomaran los    ³±±
±±³          ³        nuevos valores                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTSMod(cCodpla, cOrdem, cLinha, nX,nIncl,aColsCTS)
Local nPossld  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_TPSALD" })//8
Local nPosFrm  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_FORMUL" })//6
Local nPosID   := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_IDENTI" })//7
Local nPosCtti := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTINI" })
Local nPosCttf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTFIM" })
Local nPosCtdi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDINI" })
Local nPosCtdf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDFIM" })
Local nPosCthi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHINI" })
Local nPosCthf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHFIM" })

dbSelectArea("CTS")
CTS->(dbSetOrder(1))
if nIncl <> 0
	If CTS->(dbSeek(xFilial("CTS")+cCodpla+cOrdem+cLinha))
		RecLock("CTS", .F.)
		CTS->CTS_TPSALD := oGetVis:aCols[nX][nPossld]
		CTS->CTS_FORMUL := oGetVis:aCols[nX][nPosFrm]
		CTS->CTS_IDENT  := oGetVis:aCols[nX][nPosID]
		CTS->CTS_CTTINI := oGetVis:aCols[nX][nPosCtti]
		CTS->CTS_CTTFIM := oGetVis:aCols[nX][nPosCttf]
		CTS->CTS_CTDINI := oGetVis:aCols[nX][nPosCtdi]
		CTS->CTS_CTDFIM := oGetVis:aCols[nX][nPosCtdf]
		CTS->CTS_CTHINI := oGetVis:aCols[nX][nPosCthi]
		CTS->CTS_CTHFIM := oGetVis:aCols[nX][nPosCthf]
			
		CTS->(MsUnlock())
	EndIf
else
	CtsArreItem(cCodpla, cOrdem, cLinha) //borra al que se modifico la llave
	NuevoCTS(nX, aColsCTS) //se incluye el nuevo
endif
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTSDel     ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Al borrar una cuenta CT1, verifica los campos CTS_CT1INI    ³±±
±±³          ³y CTS_CT1FIM de la tabla CTS en todas las visiones asociadas³±±
±±³          ³a la cuenta que se va a borrar, si la cuenta es la cuenta   ³±±
±±³          ³de inicio de la vision, se reemplaza el campo CTS_CT1INI    ³±±
±±³          ³de la vision por la siguiente cuenta. Si es la cuenta de fin³±±
±±³          ³entonces se reemplaza el campo CTS_CT1FIM por la cuenta     ³±±
±±³          ³anterior. Si es igual a la cuenta de inicio e igual a la    ³±±
±±³          ³cuenta de fin entonces se elimina la vision. Si es una cuenta±±
±±³          ³intermedia se actualiza el campo CTS_CT1FIM por la cuenta   ³±±
±±³          ³anterior, y crea un nuevo registro con campo CTS_CT1INI     ³±±
±±³          ³igual a la cuenta siguiente.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aExp1: aCols que contiene el rango de visiones asociadas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTSDel(aColsCTS)
Local lNuevo := .F.
Local cContaFin := ''
Local cContaSig := ''
Local cFilCTS := xFilial("CTS")
Local cFilCT1 := xFilial("CT1")
Local nX := 0
Local nPosVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosOrd := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_ORDEM" })//4
Local nPosli  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_LINHA" })//5

For nX := 1 to len(aColsCTS)
	
	CtsArreItem(aColsCTS[nX,nPosVis], aColsCTS[nX,nPosOrd], aColsCTS[nX,nPosli])
Next nX
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SigLinea   ³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Obtiene la linea siguiente de la vision en base al codigo   ³±±
±±³          ³de plan y al orden de la vision                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1: Codigo del plan                                     ³±±
±±³          ³ cExp2: Orden de la vision                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cExp1: Siguiente linea de la vision                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SigLinea(cCodPla, cOrdem)
Local aAREA := GetArea()
Local cTempF := CriaTrab(Nil, .F.)
Local cQuery := ""
Local cLinha := ""
Local nCount := 0
cQuery := "SELECT CTS_LINHA FROM "+RetSqlName("CTS")
cQuery += " WHERE CTS_FILIAL = '"+xFilial("CTS")+"'"
cQuery += " AND CTS_CODPLA = '"+cCodPla+"'"
cQuery += " AND CTS_ORDEM = '"+cOrdem+"'"
cQuery += " AND D_E_L_E_T_ = '' "
cQuery += " ORDER BY CTS_LINHA DESC"
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cTempF,.T.,.T.)
count to nCount
If nCount > 0
	(cTempF)->(dbGoTop())
	cLinha := (cTempF)->(CTS_LINHA)
	cLinha := soma1(cLinha)
Else
	cLinha := soma1("000")
EndIf
(cTempF)->(dbCloseArea())
RestArea(aAREA)
Return cLinha

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTBA20Lok  ³Autor  ³Gsantacruz            ³ Data ³30/04/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica si la linea contiene datos correctos               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp1: Si la linea fue correcta o no                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ctba20LOk()
Local nx:=0 
Local nPosDel:=Len(oGetVis:aHeader)+1
Local nPosAct:=oGetVis:Nat
Local nPosVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosCtg := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CONTAG" })

Local nPosCtti := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTINI" })
Local nPosCttf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTFIM" })

Local nPosCtdi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDINI" })
Local nPosCtdf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDFIM" })

Local nPosCthi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHINI" })
Local nPosCthf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHFIM" })

Local lRet:= .T.

For nx:=1 to len(oGetVis:aCols)
    
    If !oGetVis:aCols[nx,nPosdel] .And. nx<>nPosAct
       If  oGetVis:aCols[nx,nPosVis]==oGetVis:aCols[nPosAct,nPosVis] .And.  oGetVis:aCols[nx,nPosCtg]==oGetVis:aCols[nPosAct,nPosCtg];
      	.And. oGetVis:aCols[nx,nPosCtti]==oGetVis:aCols[nPosAct,nPosCtti] .And. oGetVis:aCols[nx,nPosCttf]==oGetVis:aCols[nPosAct,nPosCttf];
       .And. oGetVis:aCols[nx,nPosCtdi]==oGetVis:aCols[nPosAct,nPosCtdi] .And. oGetVis:aCols[nx,nPosCtdf]==oGetVis:aCols[nPosAct,nPosCtdf];
       .And. oGetVis:aCols[nx,nPosCthi]==oGetVis:aCols[nPosAct,nPosCthi] .And. oGetVis:aCols[nx,nPosCthf]==oGetVis:aCols[nPosAct,nPosCthf] 
       	Help( , ,'Help', ,STR0071,1,0) //"Código de plan ya existe para esta cuenta"
      		lRet:= .F. 
      		Exit
       EndIf 
    EndIf


NEXT
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTBA20Tok  ³Autor  ³gSantacruz            ³ Data ³30/04/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica todo el aCols                                      ³±±
±±³          ³un codigo de plan que ya exista para la cuenta contable     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp1: Indica si se puede guardar aCols de visiones        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function VisionesOk()

Local nx       := 0
Local ny       := 0 
Local nPosDel  := Len(oGetVis:aHeader)+1
Local nPosVis  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
Local nPosCtg  := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CONTAG" })
Local nPosCtti := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTINI" })
Local nPosCttf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTTFIM" })
Local nPosCtdi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDINI" })
Local nPosCtdf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTDFIM" })
Local nPosCthi := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHINI" })
Local nPosCthf := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CTHFIM" })

Local lRet    := .t.
Local nPosAct :=0

For ny:=1 to Len(oGetVis:aCols)
	nPosAct:=ny
    For nx:=1 to Len(oGetVis:aCols)
	    If !oGetVis:aCols[nx,nPosdel] .and. nx<>nPosAct .and.  !oGetVis:aCols[nPosact,nPosdel]
	       If  oGetVis:aCols[nx,nPosVis]==oGetVis:aCols[nPosAct,nPosVis] .And.  oGetVis:aCols[nx,nPosCtg]==oGetVis:aCols[nPosAct,nPosCtg];
      		.And. oGetVis:aCols[nx,nPosCtti]==oGetVis:aCols[nPosAct,nPosCtti] .And. oGetVis:aCols[nx,nPosCttf]==oGetVis:aCols[nPosAct,nPosCttf];
       	.And. oGetVis:aCols[nx,nPosCtdi]==oGetVis:aCols[nPosAct,nPosCtdi] .And. oGetVis:aCols[nx,nPosCtdf]==oGetVis:aCols[nPosAct,nPosCtdf];
       	.And. oGetVis:aCols[nx,nPosCthi]==oGetVis:aCols[nPosAct,nPosCthi] .And. oGetVis:aCols[nx,nPosCthf]==oGetVis:aCols[nPosAct,nPosCthf]
	       	Help( , ,'Help', ,STR0071,1,0) //"Código de plan ya existe para esta cuenta"
	      		lRet:= .F.
	      		Exit 
	       EndIf 
	    EndIf
    Next
Next

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTBA20Del  ³Autor  ³Jesus Peñaloza        ³ Data ³21/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica que la linea que se trata de recuperar no tenga    ³±±
±±³          ³un codigo de plan que ya exista para la cuenta contable     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lExp1: Indica si se puede o no recuperar la linea          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA20Del()
Local lRet := .T.

Local nPosVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })

Local nPos := aScan(oGetVis:aCols, {|x| x[nPosVis] == oGetVis:aCols[n,nPosVis] .AND. !x[len(oGetVis:aCols[n])]})
IF oGetVis:ACols[n][len(oGetVis:aCols[n])]
	If nPos > 0
		Help( , ,'Help', ,STR0071,1,0) //"Código de plan ya existe para esta cuenta"
		lRet := .F.
	EndIf
EndIf
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CtsArreItem³Autor  ³Jesus Peñaloza        ³ Data ³20/01/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Elimina Vision de Gestion                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1: Codigo del plan                                     ³±±
±±³          ³ cExp2: Orden de la vision                                  ³±±
±±³          ³ cExp3: Linea de la vision                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//reordena los items de la CTS

Static Function CtsArreItem(cCodpla, cOrdem,cLinha)
Local cFilCTS := xFilial("CTS")
Local lBan := .F.
Local cConta := ""
Local cContaSup := ""
Local cDescCgc := ""
Local cNormal := ""
Local cColuna := ""
Local cClasse := ""
Local cIdent := ""
Local cNome := ""
Local cTpsald := ""
Local cFormul := ""
Local cCtaIni	:= ""
Local cCtaFim	:= ""

dbSelectArea("CTS")
CTS->(dbSetOrder(1))

dbSelectArea("CT1")
CT1->(dbSetOrder(1))

If CTS->(dbSeek(cFilCTS+cCodpla+cOrdem+cLinha))

    //Resguarda datos del registro que se esta analizando
    cCtaIni	:=CTS->CTS_CT1INI
    cCtaFim	:=CTS->CTS_CT1FIM
    cConta    := CTS->CTS_CONTAG
	 cContaSup := CTS->CTS_CTASUP
	 cNormal   := CTS->CTS_NORMAL
	 cColuna   := CTS->CTS_COLUNA
	 cClasse   := CTS->CTS_CLASSE
	 cIdent    := CTS->CTS_IDENT
	 cNome     := CTS->CTS_NOME
	 cTpsald   := CTS->CTS_TPSALD
	 cFormul   := CTS->CTS_FORMUL
     cDescCgc:=	CTS->CTS_NOME
     
      
	If M->CT1_CONTA == CTS->CTS_CT1INI .AND. M->CT1_CONTA != CTS->CTS_CT1FIM //Si cuenta de inicio y no de fin
		CT1->(dbSkip())
		RecLock("CTS", .F.)
		CTS->CTS_CT1INI := CT1->CT1_CONTA
		CTS->(MsUnlock())
	ElseIf M->CT1_CONTA == CTS->CTS_CT1FIM .AND. M->CT1_CONTA != CTS->CTS_CT1INI //Si cuenta de fin y no de inicio 
		CT1->(dbSkip(-1))
		RecLock("CTS", .F.)
		CTS->CTS_CT1FIM := CT1->CT1_CONTA
		CTS->(MsUnlock())
	ElseIf M->CT1_CONTA > CTS->CTS_CT1INI .and. M->CT1_CONTA < CTS->CTS_CT1FIM //Si es intermedia

		
		if CT1->(DBSEEK(XFILIAL("CT1")+cCtaIni ))
			DO WHILE !CT1->(EOF()) .AND. CT1->CT1_CONTA<=cCtaFim
		 
			   if  CT1->CT1_CONTA >= M->CT1_CONTA //Si es la cuenta a borrar
			       
			       CT1->(dbSkip(-1)) //Regreso un registro antes
			    	
			    	Reclock("CTS",.F.)
					CTS->CTS_CT1FIM := CT1->CT1_CONTA
					CTS->(MSUNLOCK())
					
					CT1->(DBSKIP()) //Apunto en el que estaba
					CT1->(DBSKIP()) //avanzo uno mas
					if !CT1->(EOF())
					
				       RecLock("CTS", .T.)
						CTS->CTS_FILIAL := cFilCTS
						CTS->CTS_CODPLA := cCodpla
						CTS->CTS_ORDEM  := cOrdem
						CTS->CTS_CONTAG := cConta
						CTS->CTS_CTASUP := cContaSup
						CTS->CTS_NOME := cDescCgc
						CTS->CTS_NORMAL := cNormal
						CTS->CTS_COLUNA := cColuna
						CTS->CTS_CLASSE := cClasse
						CTS->CTS_IDENT  := cIdent
						CTS->CTS_NOME   := cNome
						CTS->CTS_LINHA  := SigLinea(cCodpla, cOrdem)
						CTS->CTS_CT1INI := CT1->CT1_CONTA
						CTS->CTS_CT1FIM := cCtaFim
						
						CTS->CTS_TPSALD := cTpsald
						CTS->CTS_FORMUL := cFormul
						CTS->(MsUnlock())
					endif
					exit 
			   endif
			   CT1->(DBSKIP())
			ENDDO
		endif
		
		
	ElseIf M->CT1_CONTA == CTS->CTS_CT1INI .AND. M->CT1_CONTA == CTS->CTS_CT1FIM //Si es cuenta de inicio y fin
		RecLock("CTS", .F.)
		CTS->(dbDelete())
		CTS->(MsUnlock())
	EndIf
	
EndIf

If CVE->(dbSeek(xFilial("CVE")+cCodpla))
	cDescCgc   := CVE->CVE_DESCRI
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³CTBA020F3cvf³Autor ³G Santacruz           ³ Data ³06/05/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Filtro de la consuta CVF                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Ninguno                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ cExp1.- string del filtro                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Function CTBA020F3cvf
Local cRet:= "@#.T.@#"//.t.

If FunName() == "CTBA020"
	nPVis := aScan(oGetVis:aHeader,{|x|Alltrim(x[2])=="CTS_CODPLA" })
   cRet:="@#CVF->CVF_CODIGO==oGetVis:aCols[oGetVis:NAT,nPVis] .AND. CVF->CVF_CLASSE=='2'@#"
ENDIF   
return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} Ctb020Filt 
Função para filtro de código e versão no plano referencial na consulta
padrão da conta referencial (CVN3) 
@author Simone Mie Sato Kakinoana
   
@version P12
@since   17/03/2015
@return  Nil
@obs	 
*/
//-------------------------------------------------------------------
Function Ctb020Filt

Local cRet	:= ""

Local nColCodPla:= aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CODPLA"})
Local nColVersao:= aScan(aHeader,{|x|Alltrim(x[2])=="CVD_VERSAO"})

cRet	:= CVN->CVN_CODPLA == aCols[n][nColCodPla] .And. CVN->CVN_VERSAO == aCols[n][nColVersao]

Return(cRet)

//-------------------------------------------------------------------
/*{Protheus.doc} Ctb020Vers
Função para verificar se a versão escolhida existe no plano referencial escolhido.
@author Simone Mie Sato Kakinoana
   
@version P12
@since   17/03/2015
@return  Nil
@obs	 
*/
//-------------------------------------------------------------------
Function Ctb020Vers

Local aSaveArea	:= GetArea()
Local aSaveCVN	:= CVN->(GetArea())

Local lRet	:= .T.

Local nColCodPla:= aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CODPLA"})

If !Empty(aCols[n][nColCodPla]) .And. !Empty(M->CVD_VERSAO)
	DbSelectArea("CVN")
	DbSetOrder(4)	//CVN_FILIAL+CVN_CODPLA+CVN_VERSAO+CVN_CTAREF
	If DbSeek(xFilial("CVN")+aCols[n][nColCodPla]+M->CVD_VERSAO)
		lRet	:= .T.
	Else
		lRet	:= .F.	
		MsgAlert(STR0073)//"Versão não cadastrada no plano referencial."
	EndIf

Else
	lRet	:= .T.
EndIf

RestArea(aSaveCVN)
RestArea(aSaveArea)
Return(lRet)

//-------------------------------------------------------------------
/*{Protheus.doc} Ctb020CRef
Função para verificar se a conta referencial escolhida existe no plano
e versão escolhidos.
@author Simone Mie Sato Kakinoana
   
@version P12
@since   17/03/2015
@return  Nil
@obs	 
*/
//-------------------------------------------------------------------
Function Ctb020CRef

Local aSaveArea	:= GetArea()
Local aSaveCVN	:= CVN->(GetArea())

Local lRet	:= .T.

Local nColCodPla:= aScan(aHeader,{|x|Alltrim(x[2])=="CVD_CODPLA"})
Local nColVersao:= aScan(aHeader,{|x|Alltrim(x[2])=="CVD_VERSAO"})

If !Empty(aCols[n][nColCodPla]) .And. !Empty(aCols[n][nColVersao]) .And.!Empty(M->CVD_CTAREF)
	DbSelectArea("CVN")
	DbSetOrder(4)	//CVN_FILIAL+CVN_CODPLA+CVN_VERSAO+CVN_CTAREF
	If DbSeek(xFilial("CVN")+aCols[n][nColCodPla]+aCols[n][nColVersao]+M->CVD_CTAREF)
		lRet	:= .T.
	Else
		lRet	:= .F.	
		MsgAlert(STR0074)//"Conta referencial não cadastrada na versão desse plano referencial."
	EndIf

Else
	lRet	:= .T.
EndIf

RestArea(aSaveCVN)
RestArea(aSaveArea)
Return(lRet)


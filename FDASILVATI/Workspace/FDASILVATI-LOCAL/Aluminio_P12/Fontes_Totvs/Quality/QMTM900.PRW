#INCLUDE "QMTM900.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ QMTM900	³ Autor ³ Wanderley Gon‡alves Jr³ Data ³ 9/24/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base dados do GQCAL para o SIGAQMT			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SigaQmt													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³String	 ³ Ultimo utilizado ->										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QMTM900()

Local cDirOri	:= Upper(GetSrvProfString("ROOTPATH",""))
Local lRet		:= .T.
Local cDirExe	:= GetModuleFileName( GetInstance() ) // Retorna diretorio do executavel
Private lExist  := .T.
Private oArialBo	:= TFont():New("Arial",5.5,14,,.T.)
Private lExTpMSA:= .T.
Private lExTpAtr:= .T.
Private lExRefer:= .T.
Private lExCodig:= .T.
Private lExVlrRe:= .T.
Private nRefere := 0
Private nCodig	:= 0
Private nVlrRef	:= 0
Private aUseRef := {}            
Private nVlRef := 0
cDirExe	:= Substr(cDirExe,1,Rat("\",cDirExe))

//Verifica se esta com integridade...
If !QaCheckFK()

	If GetPvProfString("SIGAQMT","CONVERSOR","N",cDirExe+"QUALITY.INI") == "S"
		MessageDlg(STR0042) //"O sistema detectou que esta rotina já foi executada. Para maior segurança na integridade da Base de Dados é necessário entrar em contato com o suporte Microsiga."
		lRet := .F.
	EndIf

	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta tela de conversao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		M900Tela(@cDirOri)
	EndIf
Endif
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900Proc ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/15/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a conversao 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMTM900													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Proc(cDirOri,nAtual,nAtual2,oMeter,oMeter2,cNomeArq,;
	oSayMeter2,oBtn1,oBtn2,oBtn3,lJafez,lNoExec,oSayMeter1,nCont,oSayMeter,;
	nCont2)

Local nTotArq	:= 0
Local lRet		:= .T.

If M900NoArq(@nTotArq,@cDirOri)
	
	M900ShwHid(.T.,oMeter,oMeter2,oSayMeter1,oSayMeter2,oSayMeter)

	oBtn1:Disable()
	oBtn2:Disable()
	oBtn3:Disable()
	oBtn1:Refresh()
	oBtn2:Refresh()
	oBtn3:Refresh()
	lNoExec := .F.
	
	// Executa conversao
	M900Conv(@cDirOri,@nAtual,@nAtual2,@oMeter,@oMeter2,@cNomeArq,;
		@oSayMeter2,@oSayMeter1,@nCont,@nCont2,nTotArq)

	lNoExec := .T.
	oBtn1:Enable()
	oBtn1:cCaption := STR0043 //"C&oncluir"
	oBtn1:Refresh()
	lJafez := .T.

Else
	lRet := .F.
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900CONV ³ Autor ³ Wanderley Gon‡alves   ³ Data ³ 9/23/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base de dados do GQCAL.EXE para o SIGAQMT.EXE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Diretorio onde estao os arquivos do GQCAL		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMTM900													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Conv(cDir,nAtual,nAtual2,oMeter,oMeter2,cNomeArq,;
	oSayMeter2,oSayMeter1,nCont,nCont2,nTotArq)

Local cCod		:= ""
Local nReg		:= 0
Local nSeq		:= 0
Local cSeq		:= ""
Local cChave	:= " "
Local nI		:= 0
Local nTamSEQ	:= 3    //TamSx3("QA2_SEQ")[1]
Local aVetSRJ	:= {}
Local aVetSRA	:= {}
Local aVetSAH   := {}
Local nPos		:= 0
Local nCntFor
Local nCntRR	:= 0		// Contador de registros para ensaios de R&R
Local nCntFor2  := 0		// Contador de numero de medicoes para gravar QM8
Local lRet		:= .f.	// Usado na gravacao de instrumento utilizado/pad.secund.
Local nRec		:= 0		// Guarda posicao de registro
Local cIncert	:= ""    // Retorna o valor da incerteza do padrao sec/instr.util.
Local nEspec    := 0		// Usado pelo QM7
Local nDec		:= 0 		// Usado pelo QM7
Local aExt 		:= {} 	// Usado para gravar medicoes externas
Local cCond		:= ''  	// Condicao para satisfazer while
Local cVar		:= ""
Local lAtrib    := .F.
Local cInstr	:= ""
Local oBtn1
Local oBtn2

Local nTotCol
Local nLoop
Local cEscs
Local aTotPad		:= {}

Private aMedicoes	:={}
Private cMtInstr	:= "" 
Private cMtRevIns	:= ""
Private cMtRespQM2	:= ""
Private cSeql       := "00"
Private dMtData		 
Private Inclui		:= .F. 
Private nPosEsc	:= 0 //Posicao nas Escalas
Private nPosPad	:= 0 //Posicao nos Padroes
Private nPosEsp	:= 0 //Posicao do Especificado
Private nPosMed	:= 0 //Posicao no Array com medicoes
Private nPosObs	:= 0 //Posicao na Observacao
Private nPosSec	:= 0 //Posicao no Array com padrao secundario
Private nPosIns	:= 0 //Posicao no Array com instrumento utilizado
Private nPosNco	:= 0 //Posicao no Array com as nao conformidades
Private nPosITB	:= 0 //Posicao na Incerteza tipo B
Private nPosCar	:= 0 //Posicao na String para referencia no Folder
Private nPosExt	:= 0 //Posicao na String para referencia no Folder
Private nPosGer	:= 0 //Posicao na String para referencia no Folder
Private cMtRepRepr := ""
Private lConf		:= .F.
Private lFecha		:= .F.
Private aArq	:= {}	// Array de arquivos para carregar medicoes
						// Tem que ser private para funcionar a macro

// Variaveis privadas para calculo de R&R
Private aFim	 := {}
Private bCampo  := { |nField| Field(nField) } 
Private aTabela := {}
Private nPosEns := 0
Private nPosCic := 0
Private nPosPec := 0
Private cQM5Tmp := ""
Private cQM5ATP := ""
Private cNomeA	:= "M900.INC"
Private nPosAtr := 0
Private nRegQM7 := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Diretorio Fonte com Alltrim para a procura, pois e necessario³
//³ definir o tamanho do get antes no Clipper						  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDir := Alltrim(cDir)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre SX2 exclusivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QMTSx2Excl()


DEFINE MSDIALOG oDlg FROM 60,1 TO 220,320 TITLE OemToAnsi(STR0052) PIXEL Of GetWndDefault() //Atencao

@ 003, 009 TO 060, 150 OF oDlg PIXEL

@ 008, 055 SAY OemToAnsi(STR0052) FONT oArialBo COLOR CLR_HRED SIZE 130, 30 OF oDlg PIXEL //*** Atencao ***

@ 016, 018 SAY OemToAnsi(STR0059)+;
				OemToAnsi(STR0060);
			    SIZE 130, 30 OF oDlg PIXEL 

@ 045, 018 SAY 	OemToAnsi(STR0061) SIZE 130, 30 OF oDlg PIXEL 

@ 67, 33 BUTTON oBtn1 PROMPT OemToAnsi(STR0057) SIZE 44, 11 OF oDlg PIXEL ACTION (lFecha := .T.,cAtMeter := "N",oDlg:End())//Sim
@ 67, 83 BUTTON oBtn2 PROMPT OemToAnsi(STR0058) SIZE 44, 11 OF oDlg PIXEL ACTION (lFecha := .T.,cAtMeter := "S",oDlg:End())//Nao

ACTIVATE MSDIALOG oDlg CENTERED VALID lFecha

lFecha := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Departamentos (Centro Custo) - SI3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+"GQCGDEPA",,.F.,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot            	
	M900ATU(.t.,@nCont,@nAtual,oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0004 // "Departamentos: "
oSayMeter2:Refresh()
GQCGDEPA->(dbGoTop())

While !GQCGDEPA->(Eof())
    dbSelectArea("QAD") 
	If !QAD->(dbSeek(xFilial("QAD")+Left(GQCGDEPA->DEPA,13)))
		QAD->(RecLock("QAD",.T.))
		QAD->QAD_FILIAL	:= xFilial("QAD")
		QAD->QAD_CUSTO	:= Left(GQCGDEPA->DEPA,13)
		QAD->QAD_DESC	:= GQCGDEPA->DESCRI
		MsUnlock()
	EndIf
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,oMeter,nTot,oSayMeter1)
    Endif
	GQCGDEPA->(dbSkip())
EndDo
GQCGDEPA->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Cargos (Funcoes) - QAC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCARG',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	
// Verifica o ultimo codigo de Funcao utilizado
QAC->(dbSetOrder(1))
QAC->(dbGoBottom())
nSeq := Val(QAC->QAC_FUNCAO)
QAC->(dbSetOrder(2))

cNomeArq := STR0005	// "Fun‡”es: "
oSayMeter2:Refresh()

GQCGCARG->(dbGoTop())
While !GQCGCARG->(Eof())
	dbSelectArea("QAC")
	If !QAC->(dbSeek(xFilial("QAC")+Left(GQCGCARG->DESCRI,20)))
		nSeq++
		// Guarda o codigo antigo e o novo do Cargo
		Aadd(aVetSRJ, { GQCGCARG->CARGO, StrZero(nSeq,4) })
		RecLock("QAC",.T.)

		QAC->QAC_FILIAL 	:= xFilial("QAC")
		QAC->QAC_FUNCAO 	:= StrZero(nSeq,4)
		QAC->QAC_DESC	:= GQCGCARG->DESCRI
		MsUnLock()
	Else
		// Guarda o codigo antigo e o novo do Cargo
		Aadd(aVetSRJ, { GQCGCARG->CARGO, QAC->QAC_FUNCAO })
	EndIf
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif	
	GQCGCARG->(dbSkip())
EndDo
GQCGCARG->(dbCloseArea())
QAC->(dbSetOrder(1))

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Responsaveis (Funcionarios) - QAA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGUSUA',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	
// Verifica o ultimo codigo de Funcionario utilizado
QAA->(dbSetOrder(1))
QAA->(dbGoBottom())
nSeq := Val(QAA->QAA_MAT)
QAA->(dbSetOrder(3))

cNomeArq := STR0006	// "Respons veis: "
oSayMeter2:Refresh()

GQCGUSUA->(dbGoTop())
While !GQCGUSUA->(Eof())
	dbSelectArea("QAA")
	If !QAA->(dbSeek(xFilial("QAA")+Left(GQCGUSUA->USUARIO,30)))
		nSeq++
		
		// Guarda o codigo antigo e o novo do Responsavel
		Aadd(aVetSRA, { GQCGUSUA->NOMEGUERRA, StrZero(nSeq,10) })
		
		RecLock("QAA",.T.)
		QAA->QAA_FILIAL		:= xFilial("QAA")
		QAA->QAA_MAT    	:= StrZero(nSeq,10)
		QAA->QAA_CC     	:= GQCGUSUA->DEPTO
		QAA->QAA_NOME   	:= GQCGUSUA->USUARIO
		// Identifica o novo codigo do Cargo/Funcao
		nI := Ascan(aVetSRJ, { |x| x[1] == GQCGUSUA->CARGO })
		If nI <> 0
			QAA->QAA_CODFUN	:= aVetSRJ[nI,2]
		Else
			QAA->QAA_CODFUN	:= "    "
		EndIf
		QAA->QAA_STATUS	:= " "
		QAA->QAA_NIVEL  	:= " 9"
		QAA->QAA_APELID		:= GQCGUSUA->NOMEGUERRA
		QAA->QAA_LOGIN		:= GQCGUSUA->NOMEGUERRA
		MsUnLock()
	Else
		// Guarda o codigo antigo e o novo do Responsavel
		Aadd(aVetSRA, { GQCGUSUA->NOMEGUERRA, QAA->QAA_MAT })
	EndIf

	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif	
	
	GQCGUSUA->(dbSkip())
EndDo
GQCGUSUA->(dbCloseArea())
QAA->(dbSetOrder(1))

// Atualiza total de arquivos convertidos
M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela de Codigos Internos - QA4 			   ³
//³ unico codigo interno a ser criado - numero do certificado  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsgRun(STR0029,,{ || M900NCert(cDir) }) // "Rertornando n£mero do £ltimo certificado. Aguarde um momento..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Cadastro de Procedimentos - QA5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGPROC',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count for GQCGPROC->CODTAB == "C1 " .or. GQCGPROC->CODTAB == "C5 "to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	

cNomeArq := STR0040	// "Procedimentos de Calibra‡„o e Utiliza‡„o
oSayMeter2:Refresh()

GQCGPROC->(DbGoTop())

While !GQCGPROC->(Eof()) 

	If GQCGPROC->CODTAB $ "C1 |C5 "
        dbSelectArea("QA5")
		If !QA5->(dbSeek(xFilial("QA5")+;
							  If(GQCGPROC->CODTAB="C1 ","C","U")+;
							  GQCGPROC->NORMA+;
							  Inverte(GQCGPROC->REV_PROC)))
			QA5->(RecLock("QA5",.T.))

			QA5->QA5_FILIAL  	:= xFilial("QA5")
			QA5->QA5_CODTAB  	:= If(GQCGPROC->CODTAB="C1 ","C","U")
			QA5->QA5_NORMA   	:= GQCGPROC->NORMA 
			QA5->QA5_REVPRO  	:= GQCGPROC->REV_PROC
			QA5->QA5_DESCRI		:= GQCGPROC->DESCRI
			QA5->QA5_EMIT		:= GQCGPROC->EMIT
			QA5->QA5_CADR		:= GQCGPROC->CADR
			QA5->QA5_DATA		:= StoD(GQCGPROC->DATA)
			QA5->QA5_REVINV		:= Inverte(GQCGPROC->REV_PROC)
			QA5->QA5_CHAVE		:= QA_CvKey(xFilial("QA5")+;
													If(GQCGPROC->CODTAB="C1 ","C","U")+;
							  						GQCGPROC->NORMA+;
							  						Inverte(GQCGPROC->REV_PROC),"QA5",2)
			QA5->(MsUnLock())							  						
		EndIf
	EndIf
	GQCGPROC->(dbSkip())
EndDo

// Atualiza total de arquivos convertidos
M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de textos de procedimentos de  ³
//³ calibracao e utilizacao (GQCGTEXT)   - QA2         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGTEXT',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count for GQCGTEXT->CODTEX == "C1 " .or. GQCGTEXT->CODTEX == "C5 " to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif

cNomeArq := STR0041	// "Textos de procedimentos de calibração e utilização" 
oSayMeter2:Refresh()

GQCGTEXT->(DbGoTop())

While !GQCGTEXT->(Eof()) 

	If GQCGTEXT->CODTEX $ "C1 |C5 "
			
		If QA5->(dbSeek(xFilial("QA5")+;
				  If(GQCGTEXT->CODTEX="C1 ","C","U")+;
					  GQCGTEXT->CODIGO+;
					  Inverte(GQCGTEXT->REVISAO)))
			cChave := QA5->QA5_CHAVE
		Else
			cChave := ""
		EndIf
				
		nI := 0
		cCond := GQCGTEXT->CODTEX + GQCGTEXT->CODIGO + GQCGTEXT->REVISAO
		While cCond == GQCGTEXT->CODTEX + GQCGTEXT->CODIGO + GQCGTEXT->REVISAO;
							 .and. !GQCGTEXT->(Eof())
			
			QA2->(RecLock("QA2",.T.))
					
			QA2->QA2_FILIAL	:= xFilial("QA2")
			QA2->QA2_CHAVE		:= cChave
			QA2->QA2_ESPEC		:= "QMTA050"
			QA2->QA2_SEQ 		:= StrZero(++nI,nTamSeq)
			QA2->QA2_TEXTO		:= GQCGTEXT->TEXTO
			
			QA2->(MsUnLock())
			GQCGTEXT->(DbSkip())
		EndDo
	Else
		GQCGTEXT->(DbSkip())
	EndIf	
EndDo

// Atualiza total de arquivos convertidos
M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Nao Conformidades - SAG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQUTTABE',,.F.)
dbCreateIndex('GQUTTABE','CODTAB+ITEM+CONT', {|| CODTAB+ITEM+CONT })
If Alltrim(cAtMeter) <> "N" 
	Count for GQUTTABE->CODTAB == "304" to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0007	// "N„o Conformidade: "
oSayMeter2:Refresh()

GQUTTABE->(dbSeek("304"))
While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "304"

	If !SAG->(dbSeek(xFilial("SAG")+Left(GQUTTABE->ITEM,TamSx3("AG_NAOCON")[1])))
		SAG->(RecLock("SAG",.T.))

		SAG->AG_FILIAL := xFilial("SAG")
		SAG->AG_NAOCON := GQUTTABE->ITEM
		SAG->AG_DESCPO := GQUTTABE->DESCRI
		SAG->AG_CLASSE := Left(GQUTTABE->CONT,1)
		// Verifica se existe descricao em ingles
		nReg	:= GQUTTABE->(Recno())
		cCod	:= GQUTTABE->ITEM
		// Verifica se existe descricao em Ingles
		If GQUTTABE->(dbSeek("304"+cCod))
			SAG->AG_DESCIN := GQUTTABE->DESCRI
		EndIf
		SAG->(MsUnLock())
		GQUTTABE->(dbGoTo(nReg))
	EndIf
	GQUTTABE->(dbSkip())
EndDo


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Unidades de Medida - SAH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Aqui pode ser Reccount pq. este arq. foi criado agora, nao existia no Siga
// Será atualiz. pelo QIE ou pelo QMT


DEFINE MSDIALOG oDlg FROM 60,1 TO 220,320 TITLE OemToAnsi(STR0052) PIXEL Of GetWndDefault() //Atencao

@ 003, 009 TO 060, 150 OF oDlg PIXEL

@ 008, 055 SAY OemToAnsi(STR0052) FONT oArialBo COLOR CLR_HRED SIZE 130, 30 OF oDlg PIXEL //*** Atencao ***

@ 016, 018 SAY OemToAnsi(STR0053)+OemToAnsi(STR0054)+OemToAnsi(STR0055);
			    SIZE 130, 30 OF oDlg PIXEL 

@ 048, 018 SAY OemToAnsi(STR0056) SIZE 130, 30 OF oDlg PIXEL //" Confirma a Exclusao ?"

@ 67, 33 BUTTON oBtn1 PROMPT OemToAnsi(STR0057) SIZE 44, 11 OF oDlg PIXEL ACTION (lFecha := .T.,lConf := .T.,oDlg:End())//Sim
@ 67, 83 BUTTON oBtn2 PROMPT OemToAnsi(STR0058) SIZE 44, 11 OF oDlg PIXEL ACTION (lFecha := .T.,lConf := .F.,oDlg:End())//Nao

ACTIVATE MSDIALOG oDlg CENTERED VALID lFecha

Release Objects oArialBo

If lConf
	dbSelectArea("SAH")
	dbGoTop()
	While SAH->(!Eof())
		RecLock("SAH",.F.)
		dbDelete()	
		dbSelectArea("SAH")
		dbSkip()
	Enddo         
Endif	

If SAH->(RecCount()) <= 100 

	If Alltrim(cAtMeter) <> "N"
		Count for GQUTTABE->CODTAB == "910" to nTot
		M900Atu(.t.,@nCont,@nAtual,oMeter,nTot,oSayMeter1)
	Endif	
	
	cSeq := CriaVar("AH_UNIMED",.F.)
	
	cNomeArq := OemToAnsi(STR0008)	// "Unidade de Medida: "
	oSayMeter2:Refresh()
	
	GQUTTABE->(dbSeek("910"))
	While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "910"
	
		// Guarda em vetor os dados da Unidade de Medida
		nPos := Ascan(aVetSAH, {|x| x[1] == Left(GQUTTABE->ITEM,9)})
		If nPos == 0
			// Gera proximo numero sequencial (caracter)
			cSeq := QA_GRCOD(cSeq,TamSX3("AH_UNIMED")[1],"A",.T.) // Gera codigo alfanumerico sequencial

			If GQUTTABE->CONT $ "PO.  "	// Portugues
				Aadd(aVetSAH, {Left(GQUTTABE->ITEM,9), cSeq,;
							GQUTTABE->DESCRI, "", ""})
			ElseIf GQUTTABE->CONT == "IN"	// Ingles
				Aadd(aVetSAH, {Left(GQUTTABE->ITEM,9), cSeq,;
							"", GQUTTABE->DESCRI, ""})
			ElseIf GQUTTABE->CONT == "ES"	// Espanhol
				Aadd(aVetSAH, {Left(GQUTTABE->ITEM,9), cSeq,;
							"", "", GQUTTABE->DESCRI})
			EndIf
		Else
			If GQUTTABE->CONT $ "PO.  "	// Portugues
				aVetSAH[nPos,3] := GQUTTABE->DESCRI
			ElseIf GQUTTABE->CONT == "IN"	// Ingles
				aVetSAH[nPos,4] := GQUTTABE->DESCRI
			ElseIf GQUTTABE->CONT == "ES"	// Espanhol
				aVetSAH[nPos,5] := GQUTTABE->DESCRI
			EndIf
		EndIf
		If Alltrim(cAtMeter) <> "N"	
			M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
		Endif
		GQUTTABE->(dbSkip())
	EndDo
	
	dbSelectArea("SAH")
	dbSetOrder(1)
	
	For nLoop := 1 to Len(aVetSAH)
		If !dbSeek(xFilial("SAH")+aVetSAH[nLoop,2]) //Evitar duplicacao
			SAH->(RecLock("SAH",.T.))
			SAH->AH_FILIAL	:= xFilial("SAH")
			SAH->AH_UNIMED	:= aVetSAH[nLoop,2]
			SAH->AH_UMRES	:= aVetSAH[nLoop,1]
			SAH->AH_DESCPO	:= aVetSAH[nLoop,3]
			SAH->AH_DESCIN	:= aVetSAH[nLoop,4]
			SAH->AH_DESCES	:= aVetSAH[nLoop,5]
			SAH->(MsUnLock())
		Endif	
	Next nLoop
Else
	dbSelectArea("SAH")
	dbSetOrder(1)
	SAH->(DbSeek(xFilial("SAH")))
	While !SAH->(Eof()) .And. SAH->AH_FILIAL == xFilial("SAH")
		Aadd(aVetSAH, {SAH->AH_UMRES,SAH->AH_UNIMED,;
				SAH->AH_DESCPO,SAH->AH_DESCIN,SAH->AH_DESCES})
		SAH->(dbSkip())
	EndDo			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Familias de Instrumentos - QM1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGTIPO',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
GQCGTIPO->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GQUTTABE usado para verificar se opcao instrumento  ³
//³ utilizado esta ativo na gravacao do QM9			    ³
//³ Esta indexado na opcao anterior 					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Do While !GQCGTIPO->(Eof())

	If Subs(GQCGTIPO->CODTIPO,1,1) == "C"
		dbSelectArea("QM1")
		dbSetOrder(1)
		If !dbSeek(xFilial("QM1")+GQCGTIPO->TIPO)
			QM1->(RecLock("QM1",.T.))
			
			QM1->QM1_FILIAL	:= xFilial("QM1")
			QM1->QM1_TIPO	:= GQCGTIPO->TIPO
			QM1->QM1_REVTIP	:= "00"
			QM1->QM1_REVINV	:= Inverte("00")
			QM1->QM1_DESCR	:= GQCGTIPO->DESCRI
			QM1->QM1_DATREV	:= dDataBase
			QM1->QM1_PROCAL	:= GQCGTIPO->NORMA
			QM1->QM1_PROUTI	:= GQCGTIPO->NORMAUT
			QM1->QM1_LOCAL 	:= Iif(GQCGTIPO->LOCALIZA == "1","S","N")
			QM1->QM1_VALID 	:= Iif(GQCGTIPO->VALID <> "1","2","1")
			QM1->QM1_DISTR 	:= GQCGTIPO->DISTRIB
			QM1->QM1_FILRES := cFilAnt
			If Alltrim(QM1->QM1_LOCAL) == "S"
				QM1->QM1_RDISTR	:= M900RetR(aVetSRA,GQCGTIPO->RESP)
			Endif	
			QM1->(MsUnLock())			
		Endif	
 
 		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de Tipos Secundarios - QMH ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		cCod := ""  
		If !empty(GQCGTIPO->TIPSEC)  .or.;
			!empty(GQCGTIPO->TIPSEC1) .or.;
			!empty(GQCGTIPO->TIPSEC2) .or.;
			!empty(GQCGTIPO->TIPSEC3) .or.;
			!empty(GQCGTIPO->TIPSEC4) 

			For nCntFor := 0 To 4
				If nCntFor == 0
					cCod := "TIPSEC"
				Else
					cCod := "TIPSEC"+Str(nCntFor,1)
				EndIf

				If !empty(GQCGTIPO->&cCod)
						
					QMH->(RecLock("QMH",.T.))
					
					QMH->QMH_FILIAL	:= xFilial("QMH")
					QMH->QMH_ESCALA	:= GQCGTIPO->TIPO
					QMH->QMH_PADSEC	:= GQCGTIPO->&cCOD
					
					QMH->(MsUnLock())
				EndIf
			Next nCntFor
		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de faixas de aceitacao - QMQ ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If GQCGTIPO->TABELA == "1"  // Significa que usa tabela

			QMQ->(RecLock("QMQ",.T.))
								
			QMQ->QMQ_FILIAL	:= xFilial("QMQ")
			QMQ->QMQ_ESCALA	:= GQCGTIPO->TIPO 
			QMQ->QMQ_REVESC	:= "00"
			QMQ->QMQ_REPINI	:= Val(GQCGTIPO->REPR_INI)
			QMQ->QMQ_REPFIM	:= Val(GQCGTIPO->REPR_FIM)
			QMQ->QMQ_RESINI	:= Val(GQCGTIPO->REST_INI)
			QMQ->QMQ_RESFIM	:= Val(GQCGTIPO->REST_FIM)
			QMQ->QMQ_ACEINI	:= Val(GQCGTIPO->ACEI_INI)
			QMQ->QMQ_ACEFIM	:= Val(GQCGTIPO->ACEI_FIM)
			
			QMQ->(MsUnLock())
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de escalas	- QM9.		   ³
		//³ A descricao da escala e a mesma da familia.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		QM9->(DbSetOrder(1))
		QM9->(RecLock("QM9",.T.))
						
		QM9->QM9_FILIAL	:= xFilial("QM9")
		QM9->QM9_ESCALA	:= GQCGTIPO->TIPO
		QM9->QM9_REVESC	:= "00"
		QM9->QM9_REVINV	:= Inverte("00")
		QM9->QM9_DATREV	:= dDataBase
		QM9->QM9_ORGAFE	:= Iif(GQCGTIPO->ORGAFER=="1","I","E")
		QM9->QM9_DEPTO 	:= Iif(GQCGTIPO->ORGAFER=="1",Alltrim(GQCGTIPO->LABOR),"")
		QM9->QM9_LABOR 	:= Iif(GQCGTIPO->ORGAFER=="2",AllTrim(GQCGTIPO->LABOR),"")
		QM9->QM9_TIPAFE	:= Iif(GQCGTIPO->TIPAFER<>"0" .and. GQCGTIPO->NROMED>0 ,GQCGTIPO->TIPAFER," ")
		If Alltrim(GQCGTIPO->VALESPEC) $ "1|2"
			QM9->QM9_VALESP	:= GQCGTIPO->VALESPEC 	// 1=Fixo, 2=Variavel
		Else
			QM9->QM9_VALESP	:= "1" 	
		Endif	
		QM9->QM9_LAUDO	:= GQCGTIPO->LAUDO
		QM9->QM9_NROMED	:= GQCGTIPO->NROMED
		QM9->QM9_TABELA	:= Iif(GQCGTIPO->TABELA == "1","S","N")
		If !(GQCGTIPO->PERCERRO $ "1|2|3")
			QM9->QM9_PERRO 	:= "" // No caso de zero - versao DOS
		Else
			QM9->QM9_PERRO 	:= GQCGTIPO->PERCERRO
		Endif			
		QM9->QM9_COLETA	:= If(GQCGTIPO->COLETA=="1","S","N")
		QM9->QM9_NCONF 	:= "95"
		// A unidade de medida nao sera colocada, pois anteriormente, era aceito mais
		// de uma unidade de medida. Isso significa que nao e possivel determinal a uni-
		// dade de medida da escala. Em caso de alteração, e necessario gerar revisao.
		// Vale o mesmo para Escalas inicial e final

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de escalas	- QM9.		   ³
		//³ A descricao da escala e a mesma da familia.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If GQUTTABE->(DbSeek('300CAPARAM_40'))
			If GQUTTABE->DESCRI == "1"
				QM9->QM9_INSUTI	:= "S"
			Else
				QM9->QM9_INSUTI	:= "N"
			EndIf
		Else
			QM9->QM9_INSUTI	:= "N"
		EndIf 	

    	QM9->(MsUnLock())
	 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de associacao ³
		//³ de escalas por familia (QMK) 	  ³
		//³ (Na conversao, familia == escala) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	
		QMK->(DbSetOrder(1))

		QMK->(RecLock("QMK",.T.))
			
		QMK->QMK_FILIAL	:= xFilial("QMK")
		QMK->QMK_TIPO	:= GQCGTIPO->TIPO
		QMK->QMK_REVTIP	:= "00"
		QMK->QMK_REVINV	:= Inverte("00")
		QMK->QMK_ESCALA	:= GQCGTIPO->TIPO
		
		QMK->(MsUnLock())
	EndIf
	
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	
	GQCGTIPO->(DbSkip())

EndDo

GQCGTIPO->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a tabela de Status de Instrumentos - QMP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("GQUTTABE")
If Alltrim(cAtMeter) <> "N"
	Count for GQUTTABE->CODTAB == "305" to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0021	// "Status de Instrumento"
oSayMeter2:Refresh()

GQUTTABE->(dbSeek("305"))
Do While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "305"
	
	QMP->(RecLock("QMP",.T.))

	QMP->QMP_FILIAL	:= xFilial("QMP")
	QMP->QMP_STATUS	:= Left(GQUTTABE->ITEM,TamSx3("QMP_STATUS")[1])
	QMP->QMP_DESCR 	:= GQUTTABE->DESCRI
	QMP->QMP_ATUAL 	:= If(Val(GQUTTABE->CONT)==1,"S","N")
	
	QMP->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"
		M900ATU(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQUTTABE->(dbSkip())
EndDo

GQUTTABE->(dbCloseArea())
Ferase("GQUTTABE"+OrdBagExt())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Instrumentos - QM2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAINST',,.F.)
Count to nTot

// Abre arquivo de textos complementares e historico
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCATEXT',,.F.)
dbCreateIndex('GQCATEXT','INSTR+FLAG', {|| INSTR+FLAG })
If Alltrim(cAtMeter) <> "N"
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
GQCAINST->(dbGoTop())
cNomeArq := STR0010	// "Instrumentos:"

Do While !GQCAINST->(Eof())

	QM2->(RecLock("QM2",.T.))
	QM2->QM2_FILIAL	:= xFilial("QM2")
	QM2->QM2_INSTR 	:= GQCAINST->INSTR
	QM2->QM2_REVINS	:= "00"
	QM2->QM2_TIPO	:= GQCAINST->TIPO
	QM2->QM2_DATREV	:= dDataBase
	QM2->QM2_FILRES	:= cFilAnt
	QM2->QM2_RESP	:= M900RetR(aVetSRA,GQCAINST->RESP)
	QM2->QM2_USOINI	:= StoD(GQCAINST->USOINICIAL)
	QM2->QM2_FREQAF	:= GQCAINST->FREQAFER
	QM2->QM2_FREQAN	:= GQCAINST->FREQAFER
	QM2->QM2_VALDAF	:= StoD(GQCAINST->VALDAFER)
	QM2->QM2_VALDAN	:= StoD(GQCAINST->VALDAFER)
	QM2->QM2_FABR	:= GQCAINST->FABR
	QM2->QM2_NUMFAB	:= GQCAINST->NUMFAB
	QM2->QM2_NSEFAB	:= GQCAINST->NUMSERFAB
	QM2->QM2_TALIM 	:= GQCAINST->TENSALIM
	QM2->QM2_RESOL 	:= GQCAINST->RESOLUC
	QM2->QM2_LEIT	:= GQCAINST->LEITURA
	QM2->QM2_POT	:= GQCAINST->POTENCIA
	QM2->QM2_DEPTO 	:= GQCAINST->DEPA
	QM2->QM2_LOCAL 	:= GQCAINST->LOCALIZ
	QM2->QM2_CUSTO 	:= GQCAINST->CUSTO
	QM2->QM2_NHORDI	:= GQCAINST->NHORDIA
	QM2->QM2_ESPMAX	:= Qmt_RetNum(GQCAINST->ESP_MAX)
	QM2->QM2_ESPMIN	:= Qmt_RetNum(GQCAINST->ESP_MIN)
	QM2->QM2_FREREP	:= GQCAINST->FREQREPE
	QM2->QM2_VALREP	:= StoD(GQCAINST->VALREPE)
	QM2->QM2_LAUDO 	:= GQCAINST->LAUDO
	QM2->QM2_SGUARD	:= ;
	Iif(Subs(GQCAINST->SGUARDA,1,1) == "1", "L",Iif(Subs(GQCAINST->SGUARDA,1,1) == "2","C",Iif(Subs(GQCAINST->SGUARDA,1,1) == "3","T"," ")))+;
	Iif(Subs(GQCAINST->SGUARDA,2,1) == "1", "L",Iif(Subs(GQCAINST->SGUARDA,2,1) == "2","C",Iif(Subs(GQCAINST->SGUARDA,2,1) == "3","T"," ")))
	QM2->QM2_DIAM	:= Qmt_RetNum(GQCAINST->DIAMETRO)
	QM2->QM2_DESG	:= Qmt_RetNum(GQCAINST->DESGATE)
	QM2->QM2_OVAL	:= Qmt_RetNum(GQCAINST->OVALIZA)
	QM2->QM2_STATUS	:= GQCAINST->STATUS
	QM2->QM2_REVINV	:= Inverte("00")
	
	QM2->(MsUnLock())
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica tolerancia/redutor, considerando como uma	  ³
	//³ escala, com o mesmo nome da familia - QMR			  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("QMR")

	QMR->(RecLock("QMR",.T.))
	
//	QMR->(dbAppend())

	QMR->QMR_FILIAL	:= xFilial("QMR")
	QMR->QMR_INSTR 	:= GQCAINST->INSTR
	QMR->QMR_REVINS	:= "00"
	QMR->QMR_ESCALA	:= GQCAINST->TIPO
	QMR->QMR_TOLPRO	:= Qmt_RetNum(GQCAINST->ESP_PRO)
	QMR->QMR_REDUT 	:= Qmt_RetNum(GQCAINST->REDUTOR)
	QMR->QMR_INPERM	:= Qmt_RetNum(GQCAINST->INCERTEZA)
	QMR->QMR_CAOBRI	:= "S"
  	QMR->QMR_PREC	:= Qmt_RetNum(GQCAINST->PRECISAO)
	QMR->QMR_ACEITA	:= "75"  	
  	
  	QMR->(MsUnLock())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cadastro de textos Informacoes Comple-  ³
	//³ mentares e Historico de Instrumentos - QA2         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	QA2->(DbSetOrder(1))

	If GQCATEXT->(DbSeek(GQCAINST->INSTR))
			
		If !empty(QM2->QM2_CHAVE)
			cChave := QM2->QM2_CHAVE
		Else
			cChave := QA_CvKey(xFilial("QM2")+GQCAINST->INSTR+"00","QM2",6)
			QM2->(RecLock("QM2",.F.))
			QM2->QM2_CHAVE := cChave
			QM2->(MsUnLock())
		EndIf
			
		nI := 0

		Do While GQCATEXT->INSTR == GQCAINST->INSTR .and. !GQCATEXT->(Eof())
					
			QA2->(RecLock("QA2",.T.))
					
			QA2->QA2_FILIAL		:= xFilial("QA2")
			QA2->QA2_CHAVE		:= cChave
			QA2->QA2_ESPEC		:= If(GQCATEXT->FLAG="1","QMTA010H","QMTA010I")
			QA2->QA2_SEQ 		:= StrZero(++nI,nTamSeq)
			QA2->QA2_TEXTO		:= GQCATEXT->TEXTO
			
			QA2->(MsUnLock())

			GQCATEXT->(DbSkip())
			If !GQCATEXT->(Eof())
				// Zera sequencia quando muda de historico para complementar
				If QA2->QA2_ESPEC <> If(GQCATEXT->FLAG="1","QMTA010H","QMTA010I")
					nI := 0
				EndIf
			EndIf
		EndDo
	EndIf	
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAINST->(DbSkip())

EndDo

GQCAINST->(dbCloseArea())
GQCATEXT->(dbCloseArea())
Ferase("GQCATEXT"+OrdBagExt())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq) // QM2

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq) // QA2

//Atualiza Flag do QM2
dbSelectArea("QM2")
dbSetOrder(01)
dbGoTop()
While !Eof()
	If Alltrim(QM2->QM2_FILIAL+QM2->QM2_INSTR) <> cInstr
		QM2->(RecLock("QM2",.F.))		      
		Replace QM2->QM2_FLAG With "1"
		QM2->(MsUnlock())
	Else
		QM2->(RecLock("QM2",.F.))		      
		Replace QM2->QM2_FLAG With "2"
		QM2->(MsUnlock())
	Endif
	cInstr := Alltrim(QM2->QM2_FILIAL+QM2->QM2_INSTR) 
	dbSkip()
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Padroes - QM3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAPADR',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0009 // "Padroes: "
oSayMeter2:Refresh()

GQCAPADR->(dbGoTop())
Do While !GQCAPADR->(Eof())

	QM3->(RecLock("QM3",.T.))
		
	QM3->QM3_FILIAL	:= xFilial("QM3")
	QM3->QM3_PADRAO	:= GQCAPADR->PADRAO
	QM3->QM3_REVPAD	:= GQCAPADR->REV
	QM3->QM3_INVRPD	:= Inverte(GQCAPADR->REV)
	QM3->QM3_DATREV	:= dDataBase
	QM3->QM3_DESCRI	:= GQCAPADR->DESCRI
	QM3->QM3_ESPEC 	:= Qmt_RetNum(GQCAPADR->ESPEC)
	QM3->QM3_TOLER 	:= Qmt_RetNum(GQCAPADR->TOLER)
	QM3->QM3_TOLMIN	:= Qmt_RetNum(GQCAPADR->TOLER)	
	QM3->QM3_CERTIF	:= GQCAPADR->CERTIFIC
	QM3->QM3_DATAF 	:= StoD(GQCAPADR->DTAFER)
	QM3->QM3_FREQAF	:= GQCAPADR->FREQAFER
	QM3->QM3_VALDAF	:= StoD(GQCAPADR->DTAFER) + GQCAPADR->FREQAFER
	QM3->QM3_PADUT 	:= GQCAPADR->PADRUTIL
	QM3->QM3_TIPTOL	:= "1"
	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQCAPADR->UNIMED+" "})	
	If nI <> 0
		QM3->QM3_UNIMED	:= aVetSAH[nI,2]
	Else
		QM3->QM3_UNIMED	:= "  "
	EndIf

	QM3->QM3_TIPPAD	:= Iif(GQCAPADR->TIPPAD=="1","O", Iif(GQCAPADR->TIPPAD=="2","S","A"))
	QM3->QM3_INCERT	:= Qmt_RetNum(GQCAPADR->INCERTEZA)
	
	QM3->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAPADR->(DbSkip())

EndDo

GQCAPADR->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Medicoes de Ensaios de Repe/Repro - QM5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAREPM',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
QAA->(DbSetOrder(6)) // Apelido

GQCAREPM->(dbGoTop())

cNomeArq := STR0013	// "Medicoes de Ensaios de Repe/Repro" 

oSayMeter2:Refresh()

Do While !GQCAREPM->(Eof())

    dbSelectArea("QAA")
	dbSetOrder(01)
	If QAA->(DbSeek(GQCAREPM->ENSR)) 		
        dbSelectArea("QM5")
		RecLock("QM5",.T.)
			
		QM5->QM5_FILIAL	:= xFilial("QM5")
		QM5->QM5_INSTR 	:= GQCAREPM->INSTR
		QM5->QM5_REVINS	:= "00"
		QM5->QM5_DATA	:= StoD(GQCAREPM->DATA)
		QM5->QM5_FILRES	:= cFilAnt
		QM5->QM5_ENSR	:= QAA->QAA_MAT
		QM5->QM5_CICLO 	:= GQCAREPM->CICLO
		QM5->QM5_PECA	:= GQCAREPM->PECA
		QM5->QM5_MEDIC 	:= Alltrim(GQCAREPM->MEDICAO)
		QM5->QM5_HORA	:= "12:00" 
		QM5->(MsUnLock())
	EndIf
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAREPM->(DbSkip())
EndDo

GQCAREPM->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Ensaios de Repe/Repro - QM4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAREPE',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0012	// "Ensaios de Repe/Repro" 

oSayMeter2:Refresh()

GQCAREPE->(dbGoTop())

Do While !GQCAREPE->(Eof())
	If !QM4->(dbSeek(xFilial("QM4")+GQCAREPE->INSTR+"00"+GQCAREPE->DATA))
		QM4->(RecLock("QM4",.T.))
		QM4->QM4_FILIAL	:= xFilial("QM4")
		QM4->QM4_INSTR 	:= GQCAREPE->INSTR
		QM4->QM4_REVINS	:= "00"
		QM4->QM4_DATA	:= StoD(GQCAREPE->DATA)
		QM4->QM4_TIPO	:= If(!empty(GQCAREPE->TIPO),GQCAREPE->TIPO,"E")
		QM4->QM4_LIE	:= Qmt_RetNum(GQCAREPE->LIE)
		QM4->QM4_LSE	:= Qmt_RetNum(GQCAREPE->LSE)
		QM4->QM4_UM 	:= GQCAREPE->UM
		QM4->QM4_NENSR 	:= GQCAREPE->NENSR
		QM4->QM4_NPECAS	:= GQCAREPE->NPECAS
		QM4->QM4_NCICLO	:= GQCAREPE->NCICLOS
		QM4->QM4_PECA	:= GQCAREPE->PECA
		QM4->QM4_CARACT	:= GQCAREPE->CARACT
		QM4->QM4_NUMERO	:= GQCAREPE->NUMERO
		QM4->QM4_DTPREV	:= StoD(GQCAREPE->DTPREV)
		QM4->QM4_HORA	:= "12:00" 
		QM4->QM4_FLGEXP	:= "*" 
		QM4->(MsUnLock())
	EndIf 
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAREPE->(DbSkip())

EndDo

GQCAREPE->(dbCloseArea())


MsgRun(STR0028,,{ || M900Calc() }) // "Calculando e gravando ensaios de R&R. Aguarde um momento..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Elimina ensaios que nao estejam completos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

QM4->(DbGoTop())
Do While !QM4->(Eof())
	dbSelectArea("QM5")
	dbSetOrder(01)
	QM5->(dbSeek(QM4->QM4_FILIAL+QM4->QM4_INSTR+QM4->QM4_REVINS+DtoS(QM4->QM4_DATA)))
	Count to nCntRR While QM4->QM4_FILIAL+QM4->QM4_INSTR+QM4->QM4_REVINS+DtoS(QM4->QM4_DATA) ==;
							  QM5->QM5_FILIAL+QM5->QM5_INSTR+QM5->QM5_REVINS+DtoS(QM5->QM5_DATA)
	If !(QM4->QM4_NENSR * QM4->QM4_NPECAS * QM4->QM4_NCICLO == nCntRR)
		QM5->(DbSeek(xFilial("QM5")+QM4->QM4_INSTR+QM4->QM4_REVINS+Dtos(QM4->QM4_DATA)))
		While  xFilial("QM4")+QM4->QM4_INSTR+QM4->QM4_REVINS+Dtos(QM4->QM4_DATA) ==;
				 xFilial("QM5")+QM5->QM5_INSTR+QM5->QM5_REVINS+Dtos(QM5->QM5_DATA)
			RecLock("QM5",.F.)
			QM5->(DbDelete())
			QM5->(MsUnlock())
			QM5->(DbSkip())
		EndDo
		dbSelectArea("QM4")
		RecLock("QM4",.F.)
		QM4->(DbDelete())
		QM4->(MsUnlock())
	Else
		dbSelectArea("QM4")
		aFim := {}

		R210CalRR() 
		
		RecLock("QM4",.F.)
		QM4->QM4_PVE		:= aFim[1,1]
		QM4->QM4_PVA		:= aFim[1,2]
		QM4->QM4_PRR		:= aFim[1,3]
		QM4->QM4_PVP		:= aFim[1,4]
		QM4->QM4_RESULT	:= Iif(alltrim(aFim[1,5])==alltrim(GetMv("MV_QRRTAPR")),"A",;     // "BOM"
									Iif(alltrim(aFim[1,5])==alltrim(GetMv("MV_QRRTCON")),"C","R")) // "ACEITAVEL" / "REPROVADO"
		QM4->(MsUnlock())
	EndIf
	QM4->(DbSkip())
EndDo

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de associacao de pontos de calibracao	  ³
//³ com instrumentos para tipo calibrador - QMG 					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAINPO',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0018	// "Pontos de Calibraçäo por Instr. Tipo Calibrador"
oSayMeter2:Refresh()

GQCAINPO->(dbGoTop())
Do While !GQCAINPO->(Eof())
		
	QMG->(RecLock("QMG",.T.))

	QMG->QMG_FILIAL	:= xFilial("QMG")
	QMG->QMG_INSTR 	:= GQCAINPO->INSTR			
	QMG->QMG_REVINS	:= "00"                    
	QMG->QMG_PONTO 	:= GQCAINPO->PONTO	 
	QMG->QMG_TIPCAL	:= If(GQCAINPO->TIPCAL='1',"M","A")
	QMG->QMG_NOMIN 	:= Qmt_RetNum(GQCAINPO->NOMINAL)
	QMG->QMG_LIE	:= Qmt_RetNum(GQCAINPO->LIE)
	QMG->QMG_LSE	:= Qmt_RetNum(GQCAINPO->LSE)
	QMG->QMG_TIPTOL := "1"
	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQCAINPO->UNIMED+" "})
	If nI <> 0
		QMG->QMG_UNIMED   	:= aVetSAH[nI,2]
	Else
		QMG->QMG_UNIMED   	:= "  "
	EndIf		

	QMG->QMG_ESCALI	:= Qmt_RetNum(GQCAINPO->ESCALAI)
	QMG->QMG_ESCALF	:= Qmt_RetNum(GQCAINPO->ESCALAF)

	QMG->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAINPO->(DbSkip())

EndDo

GQCAINPO->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Cabecalho de calibracoes - QM6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAMLAB',,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciono no QM9 para saber se medicao ‚ externa   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QM9->(DbsetOrder(1))
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0022 // "Cabecalho de Calibracoes"
oSayMeter2:Refresh()

// Abre arquivo de observacoes de medicao           
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAMTXT',,.F.)
dbCreateIndex('GQCAMTXT','INSTR+DATA', {|| INSTR+DATA })

GQCAMLAB->(dbGoTop())
Do While !GQCAMLAB->(Eof())

	QM6->(RecLock("QM6",.T.))
		
	QM6->QM6_FILIAL	:= xFilial("QM6")
	QM6->QM6_INSTR 	:= GQCAMLAB->INSTR
	QM6->QM6_REVINS	:= "00"
	QM6->QM6_DATA	:= StoD(GQCAMLAB->DATA)
	QM6->QM6_DATINV	:= Inverte(StoD(GQCAMLAB->DATA))
	QM6->QM6_LAUDO 	:= Iif(GQCAMLAB->LAUDO=="1","R",Iif(GQCAMLAB->LAUDO=="2","C","A"))
	QM6->QM6_FILRES	:= cFilAnt
	QM6->QM6_RESP	:= M900RETR(aVetSRA,GQCAMLAB->RESP)
	QM6->QM6_DTPREV	:= StoD(GQCAMLAB->DTPREV)
	QM6->QM6_TOTHOR	:= GQCAMLAB->TOTHOR
	QM6->QM6_VALDAF	:= StoD(GQCAMLAB->VALDAFER)
	QM6->QM6_COND	:= Iif(GQCAMLAB->CONDRECEB=="1","A",;
						   Iif(GQCAMLAB->CONDRECEB=="2","C",;
						   Iif(GQCAMLAB->CONDRECEB=="3","N"," ")))
	QM6->QM6_REPEPR	:= Qmt_RetNum(GQCAMLAB->REPEPRO)
	QM6->QM6_INCERT	:= Qmt_RetNum(GQCAMLAB->INCERTEZA)
	QM6->QM6_ERSIST	:= Qmt_RetNum(GQCAMLAB->ERROSIST)
	QM6->QM6_FLGEXP	:= GQCAMLAB->FLGEXP
//	QM6->QM6_FLGCER	:= GQCAMLAB->FLG_CERT

	If QM2->(DbSeek(xFilial("QM2")+QM6->QM6_INSTR+Inverte("00")))
		QM6->QM6_TIPO		:= QM2->QM2_TIPO
	EndIf
  	QM6->(MsUnLock())
  	
  	If QM9->(DbSeek(xFilial("QM9")+QM2->QM2_TIPO+Inverte("00"))) // Usado familia como escala
		If QM9->QM9_TIPAFE==" " .and. QM9->QM9_ORGAFE=="E"
			aadd(aExt,{	GQCAMLAB->INSTR,;           				// 1 - Instrumento
							"00",;											// 2 - Rev.Inst.
							StoD(GQCAMLAB->DATA),;						// 3 - Data
							QM2->QM2_TIPO,;								// 4 - Escala
							"00",;											// 5 - Rev.Escala
							Qmt_RetNum(GQCAMLAB->INCERTEZA),;		// 6 - Incerteza
							Iif(GQCAMLAB->LAUDO=="1","R",;
							Iif(GQCAMLAB->LAUDO=="2","C","A")),; 	// 7 - Laudo	
							AllTrim(GQCAMLAB->LABOR),;					// 8 - Laboratorio
							GQCAMLAB->NROCERT,;							// 9 - Num.Certificado
							Qmt_RetNum(GQCAMLAB->MAIORDESV),;		//10 - Erro Sist.
							GQCAMLAB->ADEQUACAO,;						//11 - Adequacao
							GQCAMLAB->ACEITABIL,;						//12 - Aceitab.
							GQCAMLAB->EXATIDAO,;							//13 - Exatidao
							"01" } )											//14 - Num.Medicao

		// Inicio gravacao aext
			QM7->(RecLock("QM7",.T.))
			QM7->QM7_FILIAL	:= xFilial("QM7")
			QM7->QM7_INSTR	:= aExt[1, 1]	 
			QM7->QM7_REVINS	:= aExt[1, 2]             
			QM7->QM7_DATA	:= aExt[1, 3]
			QM7->QM7_ESCALA	:= aExt[1, 4]
			QM7->QM7_REVESC	:= aExt[1, 5]
			QM7->QM7_PONTO	:= "PADRAOEXT"
			QM7->QM7_REVPAD	:= "  "
			QM7->QM7_INCERT	:= aExt[1, 6]
			QM7->QM7_RESULT	:= aExt[1, 7]
	  		QM7->QM7_LABOR	:= aExt[1, 8]
			QM7->QM7_NRCERT	:= aExt[1, 9]
			QM7->QM7_ERSIST	:= aExt[1,10]
			QM7->QM7_ADEQ	:= aExt[1,11]
			QM7->QM7_ACEIT	:= aExt[1,12]
			QM7->QM7_EXAT	:= aExt[1,13]
			QM7->(MsUnLock())

			QM8->(RecLock("QM8",.T.))
			QM8->QM8_FILIAL := xFilial("QM8")
			QM8->QM8_INSTR  := aExt[1, 1]
			QM8->QM8_REVINS := aExt[1, 2]
			QM8->QM8_DATA	:= aExt[1, 3]
			QM8->QM8_ESCALA := aExt[1, 4]
			QM8->QM8_REVESC := aExt[1, 5]
			QM8->QM8_PADRAO := "PADRAOEXT"
			QM8->QM8_REVPAD := "  "
			QM8->QM8_ATRIB  := If(aExt[1, 7]=="C","A",aExt[1, 7])
			QM8->QM8_NUMMED := aExt[1,14]
			QM8->(MsUnLock())

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o cadastro de textos com as observacoes   ³
			//³ das medicoes (GQCAMTXT para QA2)                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			QA2->(DbSetOrder(1))

			If GQCAMTXT->(DbSeek(aExt[1, 1]+DtoS(aExt[1, 3])))
	
				If !empty(QM7->QM7_CHAVE)
					cChave := QM7->QM7_CHAVE
				Else
					cChave := QA_CvKey(xFilial("QM7")+;
					aExt[1,01]+;
					aExt[1,02]+;
					DtoS(aExt[1,03])+;
					aExt[1,04]+;
					"PADRAOEXT","QM7",4)
					QM7->(RecLock("QM7",.F.))
					QM7->QM7_CHAVE := cChave
					QM7->(MsUnLock())
				EndIf
	
				If !QA2->(dbSeek(xFilial("QA2")+"QMTA140O"+cChave))
		
					nI := 0
					Do While GQCAMTXT->INSTR + GQCAMTXT->DATA == ;
						aExt[1,01] + DtoS(aExt[1,03]) .and. !GQCAMTXT->(Eof())
			
						QA2->(RecLock("QA2",.T.))
			
						QA2->QA2_FILIAL	:= xFilial("QA2")
						QA2->QA2_CHAVE		:= cChave
						QA2->QA2_ESPEC		:= "QMTA140O"
						nI++
						QA2->QA2_SEQ 		:= StrZero(nI,nTamSeq)
						QA2->QA2_TEXTO		:= GQCAMTXT->TEXTO
			
						QA2->(MsUnLock())
						GQCAMTXT->(DbSkip())
			
					EndDo
				EndIf
			EndIf
			aExt := {}
			// Fim gravacao aext

		EndIf
	EndIf
	QM6->(RecLock("QM6",.F.))
	QM6->QM6_REVTIP	:= "00"
	QM6->QM6_ADEQ	:= GQCAMLAB->ADEQUACAO
	QM6->QM6_ACEIT	:= GQCAMLAB->ACEITABIL
	QM6->QM6_EXAT	:= GQCAMLAB->EXATIDAO

	cChave := xFilial("QM6")+GQCAMLAB->INSTR+"00"+GQCAMLAB->DATA
	cChave := QA_CvKey(cChave,"QM6",3)
	QM6->QM6_CHAVE	:= cChave
	QM6->(MsUnLock())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cadastro de justificativas - QA3  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	// Justificativa de mudanca de laudo
	If !empty(GQCAMLAB->JUSTLAU)
							
		QA3->(RecLock("QA3",.T.))

		QA3->QA3_FILIAL	:=	xFilial("QA3") 
		QA3->QA3_CHAVE	:= cChave
		QA3->QA3_ESPEC	:= "QMTA140L"
		QA3->QA3_TEXTO	:= GQCAMLAB->JUSTLAU
		QA3->QA3_DATA	:= StoD(GQCAMLAB->DATA)
		QA3->QA3_DATINV	:= Inverte(QA3->QA3_DATA)
		QA3->(MsUnLock())
	EndIf

	// Justificativa de mudanca de status
	If !empty(GQCAMLAB->JUSTSTA)
		QA3->(RecLock("QA3",.T.))
				
		QA3->QA3_FILIAL	:=	xFilial("QA3") 
		QA3->QA3_CHAVE	:= cChave
		QA3->QA3_ESPEC	:= "QMTA140L"
		QA3->QA3_TEXTO	:= GQCAMLAB->JUSTSTA
		QA3->QA3_DATA	:= StoD(GQCAMLAB->DATA)
		QA3->QA3_DATINV	:= Inverte(QA3->QA3_DATA)
		
		QA3->(MsUnLock())
	EndIf

	// Justificativa de falta de medicoes
	If !empty(GQCAMLAB->JUSTCOL)
		QA3->(RecLock("QA3",.T.))

		QA3->QA3_FILIAL	:=	xFilial("QA3") 
		QA3->QA3_CHAVE	:= cChave
		QA3->QA3_ESPEC	:= "QMTA140M"
		QA3->QA3_TEXTO	:= GQCAMLAB->JUSTCOL
		QA3->QA3_DATA	:= StoD(GQCAMLAB->DATA)
		QA3->QA3_DATINV	:= Inverte(QA3->QA3_DATA)
		
		QA3->(MsUnLock())
	EndIf
	If Alltrim(cAtMeter) <> "N"		
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAMLAB->(DbSkip())

EndDo

GQCAMLAB->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os cadastros de resultado de medicoes por escala - QM7 ³
//³ Atualiza os cadastros de resultado de medicoes por ponto  - QM8 ³
//³ Atualiza os cadastros de Instrumentos Utilizados por med. - QMI ³
//³ Atualiza os cadastros de Padrao Secundario por medicao	  - QMS ³
//³ Atualiza os cadastros de Textos de Observacoes            - QA2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aArq := {{"GQCAMCAL",STR0023},; // "Mediçöes p/ Instrumentos Tipo Calibrador"
			{"GQCAMEDI",STR0024},; // "Mediçöes p/ Instrumentos Tipo Simples"
			{"GQCAMCOM",STR0025},; // "Mediçöes p/ Instrumentos Tipo Completo"
			{"GQCAMPRE",STR0026} } // "Mediçöes p/ Instrumentos Tipo Pressäo"


QM2->(DbSetOrder(1))

dbUseArea(.T.,"DBFCDXADS",cDir+'GQUTTABE',,.F.)
dbCreateIndex('GQUTTABE','CODTAB+ITEM+CONT', {|| CODTAB+ITEM+CONT })
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAMLAB',,.F.)
dbCreateIndex('GQCAMLAB','INSTR+DATA', {|| INSTR+DATA })

For nCntFor := 1 to Len(aArq)
	
	dbUseArea(.T.,"DBFCDXADS",cDir+aArq[nCntFor,1]+".DBF",,.F.)
	If Alltrim(cAtMeter) <> "N"
		Count to nTot
		M900Atu(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	&(aArq[nCntFor,1])->(dbGoTop())

	cNomeArq := aArq[nCntFor,2]
	oSayMeter2:Refresh()
	
	Do While !&(aArq[nCntFor,1])->(Eof())
	
		QM2->(DbSeek(xFilial("QM2")+&(aArq[nCntFor,1])->(INSTR)+Inverte("00")))

		//ÚÄÄÄÄÄ¿
		//³ QM8 ³
		//ÀÄÄÄÄÄÙ

		lAtrib := .F.
		For nCntFor2 := 1 To 4
			lRet := .f.
			If nCntFor == 1 // "GQCAMCAL"
				If nCntFor2 == 1 .and. (!empty(GQCAMCAL->OBTIDOI) .or.;
										!empty(GQCAMCAL->OBTIDO))
					lRet := .t.
				ElseIf nCntFor2 == 2 .and. (!empty(GQCAMCAL->OBTIDOI1) .or.;
											!empty(GQCAMCAL->OBTIDO1))
					 lRet := .t.
				ElseIf nCntFor2 == 3 .and. (!empty(GQCAMCAL->OBTIDOI2) .or.;
											!empty(GQCAMCAL->OBTIDO2))
					 lRet := .t.
				Elseif nCntFor2 == 4 .and. (!empty(GQCAMCAL->OBTIDOI3) .or.;
											!empty(GQCAMCAL->OBTIDO3))
					lRet := .t. 												
				ElseIf empty(GQCAMCAL->OBTIDO) .and.;
               empty(GQCAMCAL->OBTIDO1) .and.;
               empty(GQCAMCAL->OBTIDO2) 
					lRet   := .T.
					lAtrib := .T.
				EndIf
			Elseif nCntFor == 2 // "GQCAMEDI"
				If nCntFor2 == 1 .and. (!empty(GQCAMEDI->ENCONTR)) // 1a.passada
					lRet := .t.
				Elseif nCntFor2 == 2 .and. (!empty(GQCAMEDI->ENCONTR1)) // 2a.passada
					lRet := .t.
				Elseif nCntFor2 == 3 .and. (!empty(GQCAMEDI->ENCONTR2)) // 3a.passada
					lRet := .t.
				Elseif nCntFor2 == 4 .and. (!empty(GQCAMEDI->ENCONTR3)) // 4a.passada
					lRet := .t.
				ElseIf empty(GQCAMEDI->ENCONTR) .and.;
               empty(GQCAMEDI->ENCONTR1) .and.;
               empty(GQCAMEDI->ENCONTR2) .and.;
               empty(GQCAMEDI->ENCONTR3)
					lRet := .T.
					lAtrib := .T.
				EndIf
			Elseif nCntFor == 3 // "GQCAMCOM"
				If nCntFor2 == 1 .and. (!empty(GQCAMCOM->VINICIAL);
								  .or.	!empty(GQCAMCOM->VFINAL)) // 1a.passada
					lRet := .t.
				Elseif nCntFor2 == 2 .and. (!empty(GQCAMCOM->VINICIAL1);
									.or. !empty(GQCAMCOM->VFINAL1)) // 2a.passada
					lRet := .t.
				Elseif nCntFor2 == 3 .and. (!empty(GQCAMCOM->VINICIAL2);
									.or. !empty(GQCAMCOM->VFINAL2)) // 3a.passada
					lRet := .t.
				Elseif nCntFor2 == 4 .and. (!empty(GQCAMCOM->VINICIAL3);
									.or. !empty(GQCAMCOM->VFINAL3)) // 4a.passada
					lRet := .t.
				ElseIf empty(GQCAMCOM->VFINAL) .and.;
               empty(GQCAMCOM->VFINAL1) .and.;
               empty(GQCAMCOM->VFINAL2) .and.;
               empty(GQCAMCOM->VFINAL3)
					lRet := .T.
					lAtrib := .T.
				EndIf
			Elseif nCntFor == 4 // "GQCAMPRE"
				If nCntFor2 == 1 .and. (!empty(GQCAMPRE->INI_SUB);
								  .or.	!empty(GQCAMPRE->INI_DESC);
								  .or.	!empty(GQCAMPRE->FIM_SUB);
								  .or.	!empty(GQCAMPRE->FIM_DESC)) // 1a.passada
					lRet := .t.
				Elseif nCntFor2 == 2 .and. (!empty(GQCAMPRE->INI_SUB1);
											.or. !empty(GQCAMPRE->INI_DESC1);
											.or. !empty(GQCAMPRE->FIM_SUB1);
											.or. !empty(GQCAMPRE->FIM_DESC1)) // 2a.passada
					lRet := .t.
				Elseif nCntFor2 == 3 .and. (!empty(GQCAMPRE->INI_SUB2);
											.or. !empty(GQCAMPRE->INI_DESC2);
											.or. !empty(GQCAMPRE->FIM_SUB2);
											.or. !empty(GQCAMPRE->FIM_DESC2)) // 3a.passada
					lRet := .t.
				Elseif nCntFor2 == 4 .and. (!empty(GQCAMPRE->INI_SUB3);
											.or. !empty(GQCAMPRE->INI_DESC3);
											.or. !empty(GQCAMPRE->FIM_SUB3);
											.or. !empty(GQCAMPRE->FIM_DESC3)) // 3a.passada
					lRet := .t.
				ElseIf empty(GQCAMPRE->FIM_SUB) .and.;
               empty(GQCAMPRE->FIM_DESC) .and.; 
               empty(GQCAMPRE->FIM_SUB1) .and.;
               empty(GQCAMPRE->FIM_DESC1) .and.; 
               empty(GQCAMPRE->FIM_SUB2) .and.;
               empty(GQCAMPRE->FIM_DESC2) .and.;
               empty(GQCAMPRE->FIM_SUB3) .and.;
               empty(GQCAMPRE->FIM_DESC3) 
					lRet := .T.
					lAtrib := .T.
				EndIf
			EndIf 	
				
			If lRet
				QM8->(RecLock("QM8",.T.))
				QM8->QM8_FILIAL	:= xFilial("QM8")
				QM8->QM8_INSTR	:= &(aArq[nCntFor,1])->(INSTR)
				QM8->QM8_REVINS	:= "00"                        
				QM8->QM8_DATA	:= StoD(&(aArq[nCntFor,1])->(DATA))
				QM8->QM8_ESCALA	:= QM2->QM2_TIPO 				  
				QM8->QM8_REVESC	:= "00"                        
				QM8->QM8_PADRAO	:= Iif(nCntFor==1,&(aArq[nCntFor,1])->(PONTO),; 
										 &(aArq[nCntFor,1])->(PADRAO))					  
				QM8->QM8_REVPAD	:= Iif(nCntFor>1,&(aArq[nCntFor,1])->(REV),"  ")

				If lAtrib
					cVar := aArq[nCntFor,1]+"->RESULT"
					QM8->QM8_ATRIB  := Iif( &(cVar) == "3","A",;
                                  Iif(&(cVar) == "2","C","R"))
					QM8->QM8_NUMMED := "01"
					nCntFor2 := 4 // For‡o a sa¡da.
				Else
					If nCntFor == 1 // "GQCAMCAL"
						If nCntFor2 == 1 .and. lRet  // 1a.passada
							If !empty(GQCAMCAL->OBTIDOI)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCAL->OBTIDOI)
							EndIf
							If !empty(GQCAMCAL->OBTIDO)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCAL->OBTIDO)
							EndIf
							QM8->QM8_NUMMED := "01"
						Elseif nCntFor2 == 2 .and. lRet	// 2a.passada
							If !empty(GQCAMCAL->OBTIDOI1)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCAL->OBTIDOI1)
							EndIf
							If !empty(GQCAMCAL->OBTIDO1)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCAL->OBTIDO1)
							EndIf
							QM8->QM8_NUMMED := "02"
						Elseif nCntFor2 == 3 .and. lRet	// 3a.passada
							If !empty(GQCAMCAL->OBTIDOI2)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCAL->OBTIDOI2)
							EndIf
							If !empty(GQCAMCAL->OBTIDO2)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCAL->OBTIDO2)
							EndIf
							QM8->QM8_NUMMED := "03"
						Elseif nCntFor2 == 4 .and. lRet	// 4a.passada
							If !empty(GQCAMCAL->OBTIDOI3)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCAL->OBTIDOI3)
							EndIf
							If !empty(GQCAMCAL->OBTIDO3)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCAL->OBTIDO3)
							EndIf
							QM8->QM8_NUMMED := "04"
						EndIf
					ElseIf nCntFor == 2 // "GQCAMEDI"
						If nCntFor2 == 1 .and. lRet // 1a.passada
							QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMEDI->ENCONTR)
							QM8->QM8_NUMMED := "01"
						Elseif nCntFor2 == 2 .and. lRet // 2a.passada
							QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMEDI->ENCONTR1)
							QM8->QM8_NUMMED := "02"
						Elseif nCntFor2 == 3 .and. lRet // 3a.passada
							QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMEDI->ENCONTR2)
							QM8->QM8_NUMMED := "03"
						Elseif nCntFor2 == 4 .and. lRet // 4a.passada
							QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMEDI->ENCONTR3)
							QM8->QM8_NUMMED := "04"
						EndIf
					Elseif nCntFor == 3 // "GQCAMCOM"
						If nCntFor2 == 1 .and. lRet // 1a.passada
							If !empty(GQCAMCOM->VINICIAL)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCOM->VINICIAL)
							EndIf
							If !empty(GQCAMCOM->VFINAL)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCOM->VFINAL)
							EndIf
							QM8->QM8_NUMMED := "01"
						Elseif nCntFor2 == 2 .and. lRet // 2a.passada
							If !empty(GQCAMCOM->VINICIAL1)							
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCOM->VINICIAL1)
							Endif
							If !empty(GQCAMCOM->VFINAL1)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCOM->VFINAL1)
							EndIf
							QM8->QM8_NUMMED := "02"
						Elseif nCntFor2 == 3 .and. lRet // 3a.passada
							If !empty(GQCAMCOM->VINICIAL2)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCOM->VINICIAL2)
							EndIf
							If !empty(GQCAMCOM->VFINAL2)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCOM->VFINAL2)
							EndIf
							QM8->QM8_NUMMED := "03"
						Elseif nCntFor2 == 4 .and. lRet // 4a.passada
							If !empty(GQCAMCOM->VINICIAL3)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMCOM->VINICIAL3)
							EndIf
							If !empty(GQCAMCOM->VFINAL3)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMCOM->VFINAL3)
							EndIf
							QM8->QM8_NUMMED := "04"
						EndIf
					Elseif nCntFor == 4 // "GQCAMPRE"
						If nCntFor2 == 1 .and. lRet // 1a.passada
							If !empty(GQCAMPRE->INI_SUB)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMPRE->INI_SUB)
							EndIf 
							If !empty(GQCAMPRE->FIM_SUB)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMPRE->FIM_SUB)
							EndIf
							If !empty(GQCAMPRE->INI_DESC)
								QM8->QM8_VLRIND := Qmt_RetNum(GQCAMPRE->INI_DESC)
							EndIF
							If !empty(GQCAMPRE->FIM_DESC)
								QM8->QM8_VLRFID := Qmt_RetNum(GQCAMPRE->FIM_DESC)
							EndIf
							QM8->QM8_NUMMED := "01"
						Elseif nCntFor2 == 2 .and. lRet // 2a.passada
							If !empty(GQCAMPRE->INI_SUB1)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMPRE->INI_SUB1)
							EndIf
							If !empty(GQCAMPRE->FIM_SUB1)
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMPRE->FIM_SUB1)
							EndIf
							If !empty(GQCAMPRE->INI_DESC1)	
								QM8->QM8_VLRIND := Qmt_RetNum(GQCAMPRE->INI_DESC1)
							EndIf
							If !empty(GQCAMPRE->FIM_DESC1)	
								QM8->QM8_VLRFID := Qmt_RetNum(GQCAMPRE->FIM_DESC1)
							EndIf
							QM8->QM8_NUMMED := "02"
						Elseif nCntFor2 == 3 .and. lRet // 3a.passada
							If !empty(GQCAMPRE->INI_SUB2)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMPRE->INI_SUB2)
							EndIf
							If !empty(GQCAMPRE->FIM_SUB2) 
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMPRE->FIM_SUB2)
							EndIf
							If !empty(GQCAMPRE->INI_DESC2)
								QM8->QM8_VLRIND := Qmt_RetNum(GQCAMPRE->INI_DESC2)
							EndIf
							If !empty(GQCAMPRE->FIM_DESC2)	
								QM8->QM8_VLRFID := Qmt_RetNum(GQCAMPRE->FIM_DESC2)
							EndIf
							QM8->QM8_NUMMED := "03"
						Elseif nCntFor2 == 4 .and. lRet // 4a.passada
							If !empty(GQCAMPRE->INI_SUB3)
								QM8->QM8_VLRINI := Qmt_RetNum(GQCAMPRE->INI_SUB3)
							EndIf
							If !empty(GQCAMPRE->FIM_SUB3) 
								QM8->QM8_VLRFIM := Qmt_RetNum(GQCAMPRE->FIM_SUB3)
							EndIf
							If !empty(GQCAMPRE->INI_DESC3)	
								QM8->QM8_VLRIND := Qmt_RetNum(GQCAMPRE->INI_DESC3)
							EndIF
							If !empty(GQCAMPRE->FIM_DESC3)	
								QM8->QM8_VLRFID := Qmt_RetNum(GQCAMPRE->FIM_DESC3)
							EndIf
							QM8->QM8_NUMMED := "04"
						EndIf
					EndIf
				EndIf
			EndIf
			QM8->(MsUnLock())
		Next nCntFor2

		//ÚÄÄÄÄÄ¿
		//³ QM7 ³
		//ÀÄÄÄÄÄÙ
		
		QM7->(RecLock("QM7",.T.))

		QM7->QM7_FILIAL	:= xFilial("QM7")
		QM7->QM7_INSTR 	:= &(aArq[nCntFor,1])->(INSTR)
		QM7->QM7_REVINS	:= "00"
		QM7->QM7_DATA	:= StoD(&(aArq[nCntFor,1])->(DATA))
		QM7->QM7_ESCALA	:= QM2->QM2_TIPO
		QM7->QM7_REVESC	:= "00"
		QM7->QM7_PONTO 	:= Iif(nCntFor==1,&(aArq[nCntFor,1])->(PONTO),;
									&(aArq[nCntFor,1])->(PADRAO))
		QM7->QM7_REVPAD	:= QM8->QM8_REVPAD

		If !empty(&(aArq[nCntFor,1])->(ESPEC))

			QM7->QM7_ESPEC 	:= Qmt_RetNum(&(aArq[nCntFor,1])->(ESPEC))

		Else
			If nCntFor == 1 // Tipo Calibrador
				QMG->(DbSetOrder(1))
                                QMG->(DbSeek(xFilial("QMG")+GQCAMCAL->INSTR+"00"+QM7->QM7_PONTO))
  	      		If val(QMG->QMG_NOMIN) >= val(QMG->QMG_LIE) .and. ;
           			val(QMG->QMG_NOMIN) <= val(QMG->QMG_LSE)
        	  	   	QM7->QM7_ESPEC := QMG->QMG_NOMIN
         	 	Else
         	    	nEspec  := (val(QMG->QMG_LSE)+val(QMG->QMG_LIE)) / 2
					nDec := QA_NumDec(QMG->QMG_LIE)
					QM7->QM7_ESPEC := Str(nEspec,nDec)	
  	         	EndIf
			EndIf				
		EndIf

		QM7->QM7_INCERT	:= Iif(!(nCntFor==1),Qmt_RetNum(&(aArq[nCntFor,1])->(INCERTEZA)),"")
		QM7->QM7_RESI		:= Iif(nCntFor==1,&(aArq[nCntFor,1])->(RESULTI),'')
		QM7->QM7_RESULT	:= &(aArq[nCntFor,1])->(RESULT)
	
		If GQCAMLAB->(dbSeek(&(aArq[nCntFor,1])->(INSTR)+&(aArq[nCntFor,1])->(DATA)))
			QM7->QM7_LABOR 	:= Alltrim(GQCAMLAB->LABOR)
			If Val(right(GQCAMLAB->NROCERT,2)) > 75
				QM7->QM7_NRCERT	:= "0"+left(GQCAMLAB->NROCERT,6)+"/19"+right(GQCAMLAB->NROCERT,2)
	    	Else
				QM7->QM7_NRCERT	:= "0"+left(GQCAMLAB->NROCERT,6)+"/20"+right(GQCAMLAB->NROCERT,2)	    	
	    	Endif
			QM7->QM7_ERSIST	:= Qmt_RetNum(GQCAMLAB->ERROSIST)
			QM7->QM7_ADEQ		:= If(GQCAMLAB->ADEQUACAO=="S","A","R")
			QM7->QM7_ACEIT 	:= If(GQCAMLAB->ACEITABIL=="S","A","R")
			QM7->QM7_EXAT		:= If(GQCAMLAB->EXATIDAO =="S","A","R")
		EndIf


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o cadastro de textos com as observacoes   ³
		//³ das medicoes (GQCAMTXT para QA2)                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
		QA2->(DbSetOrder(1))
	
		If GQCAMTXT->(DbSeek(GQCAMLAB->INSTR+GQCAMLAB->DATA))
		
			If !empty(QM7->QM7_CHAVE)
				cChave := QM7->QM7_CHAVE	
			Else	
				cChave := QA_CvKey(xFilial("QM7")+GQCAMLAB->INSTR+"00"+;
										 GQCAMLAB->DATA+QM2->QM2_TIPO+;
										Iif(nCntFor==1,&(aArq[nCntFor,1])->(PONTO),;
											&(aArq[nCntFor,1])->(PADRAO)),"QM7",4)
				QM7->QM7_CHAVE := cChave
			EndIf
			
			QM7->(MsUnLock())
				
			If !QA2->(dbSeek(xFilial("QA2")+"QMTA140O"+cChave))  
				
				nI := 0
				While GQCAMTXT->INSTR + GQCAMTXT->DATA == ;
					GQCAMLAB->INSTR + GQCAMLAB->DATA .and. !GQCAMTXT->(Eof())
					QA2->(RecLock("QA2",.T.))
						
					QA2->QA2_FILIAL	:= xFilial("QA2")
					QA2->QA2_CHAVE		:= cChave
					QA2->QA2_ESPEC		:= "QMTA140O"
					QA2->QA2_SEQ 		:= StrZero(++nI,nTamSeq)
					QA2->QA2_TEXTO		:= GQCAMTXT->TEXTO
					QA2->(MsUnLock())
					GQCAMTXT->(DbSkip())
				EndDo
			EndIf
		EndIf	
		
		MsUnLockAll()
		
		If GQUTTABE->(DbSeek('300CA_PARAM40'))
			
			If GQUTTABE->DESCRI == "1"  // Usa instrumento utilizado
		
				//ÚÄÄÄÄÄ¿
				//³ QMI ³
				//ÀÄÄÄÄÄÙ
				
				For nCntFor2 := 1 To 5
				
					lRet := .f.
					Do Case
					Case nCntFor2 == 1 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT))
						lRet := .t.
					Case nCntFor2 == 2 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT1))
						lRet := .t.
					Case nCntFor2 == 3 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT2))
						lRet := .t.
					Case nCntFor2 == 4 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT3))
						lRet := .t.
					Case nCntFor2 == 5 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT4))
						lRet := .t.
					EndCase

   					If lRet
							
						QMI->(RecLock("QMI",.T.))
						
						QMI->QMI_FILIAL	:= xFilial("QMI")
						QMI->QMI_INSTR 	:= &(aArq[nCntFor,1])->(INSTR)
						QMI->QMI_REVINS	:= "00"
						QMI->QMI_DATA		:= StoD(&(aArq[nCntFor,1])->(DATA))
						QMI->QMI_ESCALA	:= QM2->QM2_TIPO
						QMI->QMI_PONTO 	:= If(nCntFor==1,&(aArq[nCntFor,1])->(PONTO),; 
													&(aArq[nCntFor,1])->(PADRAO))		  
						QMI->QMI_INSUT 	:= Iif(nCntFor2==1,&(aArq[nCntFor,1])->(INSTRUT),;
													Iif(nCntFor2==2,&(aArq[nCntFor,1])->(INSTRUT1),;
													Iif(nCntFor2==3,&(aArq[nCntFor,1])->(INSTRUT2),;
													Iif(nCntFor2==4,&(aArq[nCntFor,1])->(INSTRUT3),;
													Iif(nCntFor2==5,&(aArq[nCntFor,1])->(INSTRUT4),'')))))
						nRec := QM2->(recno())
						QM2->(DbSeek(xFilial("QM2")+QMI->QMI_INSUT+Inverte("00")))
						QMI->QMI_ESCPAD	:= QM2->QM2_TIPO
						QM2->(DbGoto(nRec))
						nRec := GQCAMLAB->(recno())
						cIncert := ''
						If GQCAMLAB->(DbSeek(QMI->QMI_INSUT))
							While QMI->QMI_INSUT = GQCAMLAB->INSTR
								If StoD(GQCAMLAB->DATA) <= QMI->QMI_DATA
									cIncert := GQCAMLAB->INCERTEZA	
									GQCAMLAB->(DbSkip())
								Else
									exit
								EndIf
							EndDo
						EndIf
						QMI->QMI_INCERT	:= Qmt_RetNum(cIncert)
						QMI->(MsUnLock())
						GQCAMLAB->(DbGoto(nRec))
					EndIf
				Next nCntFor
			
			Else

  				//ÚÄÄÄÄÄ¿																 
				//³ QMS ³
				//ÀÄÄÄÄÄÙ
					
				For nCntFor2 := 1 To 5
					
					lRet := .f.
					Do Case
					Case nCntFor2 == 1 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT))
						lRet := .t.
					Case nCntFor2 == 2 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT1))
						lRet := .t.
					Case nCntFor2 == 3 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT2))
						lRet := .t.
					Case nCntFor2 == 4 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT3))
						lRet := .t.
					Case nCntFor2 == 5 .and. !empty(&(aArq[nCntFor,1])->(INSTRUT4))
						lRet := .t.
					EndCase
   	
					If lRet
						dbSelectArea("QMS")
						QMS->(RecLock("QMS",.T.))
								
						QMS->QMS_FILIAL	:= xFilial("QMS")													  
						QMS->QMS_INSTR 	:= &(aArq[nCntFor,1])->(INSTR)	
						QMS->QMS_REVINS	:= "00"                                           
						QMS->QMS_DATA		:= StoD(&(aArq[nCntFor,1])->(DATA))						 
						QMS->QMS_ESCALA	:= QM2->QM2_TIPO											  
						QMS->QMS_PONTO 	:= If(nCntFor==1,&(aArq[nCntFor,1])->(PONTO),; 		
														&(aArq[nCntFor,1])->(PADRAO))
						QMS->QMS_PADSEC	:= Iif(nCntFor2==1,&(aArq[nCntFor,1])->(INSTRUT),;	  
													Iif(nCntFor2==2,&(aArq[nCntFor,1])->(INSTRUT1),;	  
													Iif(nCntFor2==3,&(aArq[nCntFor,1])->(INSTRUT2),;	  
													Iif(nCntFor2==4,&(aArq[nCntFor,1])->(INSTRUT3),;	  
													Iif(nCntFor2==5,&(aArq[nCntFor,1])->(INSTRUT4),''))))) 
					    QMS->(MsUnLock())

						nRec := QM2->(recno())
						QM2->(DbSeek(xFilial("QM2")+QMS->QMS_PADSEC+Inverte("00")))

						dbSelectArea("QMS")
						QMS->(RecLock("QMS",.F.))
						QMS->QMS_ESCPAD	:= QM2->QM2_TIPO
						QMS->(MsUnLock())

						QM2->(DbGoto(nRec))
						nRec := GQCAMLAB->(recno())
						cIncert := ''
						If GQCAMLAB->(DbSeek(QMS->QMS_PADSEC))
							While QMS->QMS_PADSEC = GQCAMLAB->INSTR
								If StoD(GQCAMLAB->DATA) <= QMS->QMS_DATA
									cIncert := GQCAMLAB->INCERTEZA	
									GQCAMLAB->(DbSkip())
								Else
									exit
								EndIf
							EndDo
						EndIf

						dbSelectArea("QMS")
						QMS->(RecLock("QMS",.F.))
						QMS->QMS_INCERT	:= Qmt_RetNum(cIncert)
						QMS->(MsUnLock())
						GQCAMLAB->(DbGoto(nRec))
					EndIf
				Next nCntFor2
			EndIf
		EndIf
		If Alltrim(cAtMeter) <> "N"
			M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
		Endif	
		&(aArq[nCntFor,1])->(DbSkip())
	EndDo
	&(aArq[nCntFor,1])->(dbCloseArea())
Next nCntFor

GQUTTABE->(dbCloseArea())
GQCAMLAB->(dbCloseArea())
GQCAMTXT->(dbCloseArea())
Ferase("GQCAMLAB"+OrdBagExt())
Ferase("GQUTTABE"+OrdBagExt())
Ferase("GQCAMTXT"+OrdBagExt())


M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq) // GQCAMLAB

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq) // GQCAMTXT


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de registros de Nao Conformidade p/medicao	- QMJ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAOCNC',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	
cNomeArq := STR0027 // "Registros de Näo Conformidade por Mediçäo"
oSayMeter2:Refresh()

GQCAOCNC->(dbGoTop())
Do While !GQCAOCNC->(Eof())

	cChave := xFilial("QMJ")+GQCAOCNC->INSTR+"00"+GQCAOCNC->DATA
		
	Do While cChave == xFilial("QMJ")+GQCAOCNC->INSTR+"00"+GQCAOCNC->DATA .or.;
	!GQCAOCNC->(Eof())
			
		QMJ->(RecLock("QMJ",.T.))
			
		QMJ->QMJ_FILIAL	:= xFilial("QMJ") 
		QMJ->QMJ_INSTR 	:= GQCAOCNC->INSTR
		QMJ->QMJ_REVINS	:= "00"
		QMJ->QMJ_DATA		:= StoD(GQCAOCNC->DATA)
		QMJ->QMJ_ESCALA	:= QM2->QM2_TIPO
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Procura ponto no QMG(tipo calibrador). Se nao encontrar procura	³
		//³ no QMC (demais tipos - associacao de padroes por escala)			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QMG->(DbSetOrder(1))
		If QMG->(DbSeek(xFilial("QMG")+GQCAOCNC->INSTR+"00"))
			QMJ->QMJ_PONTO 	:= QMG->QMG_PONTO
		Else
			QMC->(DbSetOrder(1))
			QMJ->QMJ_PONTO 	:= QMC->QMC_PADRAO
		EndIf
		QMJ->QMJ_NAOCON	:= GQCAOCNC->NAOCON

		// Classes de Nao Conformidade (de acordo com o QEE) 
		If GQCAOCNC->CLASSIF=="1"
			QMJ->QMJ_CLASS 	:= "A" // Muito Grave (Muito Serio)
		ElseIf GQCAOCNC->CLASSIF=="2"
			QMJ->QMJ_CLASS 	:= "B" // Grave (Serio)
		Else
			QMJ->QMJ_CLASS 	:= "C" // Nao grave (Moderadamente Serio)
		EndIf

		QMJ->QMJ_FLGEXP	:= GQCAOCNC->FLGEXP

		QMJ->(MsUnLock())
		If Alltrim(cAtMeter) <> "N"		
			M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
		Endif
		GQCAOCNC->(DbSkip())
		
	EndDo
	GQCAOCNC->(DbSkip())
EndDo

GQCAOCNC->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de amarracao de padroes para tipo soma - QMA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAPAFA',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	
cNomeArq := STR0014 // "Associacao de Padroes para Tipo Soma"
oSayMeter2:Refresh()

GQCAPAFA->(dbGoTop())
Do While !GQCAPAFA->(Eof())

	QMA->(RecLock("QMA",.T.))
		
	QMA->QMA_FILIAL	:= xFilial("QMA")
	QMA->QMA_ESCALA	:= GQCAPAFA->TIPO
	QMA->QMA_REVESC	:= "00"
	QMA->QMA_FAIXA 	:= GQCAPAFA->FAIXA
	QMA->QMA_PADRAO	:= GQCAPAFA->PADRAO
	QMA->QMA_TOLER 	:= Qmt_RetNum(GQCAPAFA->TOLER)

	QMA->(MsUnLock())	
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAPAFA->(DbSkip())

EndDo

GQCAPAFA->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de amarracao de padroes por escala - QMC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAPATI',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif	
cNomeArq := STR0015	// "Associacao de Padroes por Escala"
oSayMeter2:Refresh()

GQCAPATI->(dbGoTop())
Do While !GQCAPATI->(Eof())
	
	QMC->(RecLock("QMC",.T.))
		
	QMC->QMC_FILIAL	:= xFilial("QMC")
	QMC->QMC_ESCALA	:= GQCAPATI->TIPO
	QMC->QMC_REVESC	:= "00"
	QMC->QMC_REVINV	:= Inverte("00")
	QMC->QMC_PADRAO	:= GQCAPATI->PADRAO
	QMC->QMC_TOLER 	:= Qmt_RetNum(GQCAPATI->TOLER)
	QMC->QMC_TOLMIN	:= Qmt_RetNum(GQCAPATI->TOLER)	
	QMC->QMC_TIPTOL	:= "1"
	QMC->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAPATI->(DbSkip())

EndDo

GQCAPATI->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de reprogramacao de calibracao-QMD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAREPR',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0016	// "Cadastro de Reprogramacao de Calibraçöes"
oSayMeter2:Refresh()

GQCAREPR->(dbGoTop())
Do While !GQCAREPR->(Eof())

	QMD->(RecLock("QMD",.T.))

	QMD->QMD_FILIAL	:= xFilial("QMD")
	QMD->QMD_INSTR 	:= GQCAREPR->INSTR
	QMD->QMD_REVINS	:= "00"
	QMD->QMD_VALDAF	:= StoD(GQCAREPR->VALDAFER)
	QMD->QMD_VALREP	:= StoD(GQCAREPR->VALREPRO)
	QMD->QMD_DATA	:= StoD(GQCAREPR->DATA)
	QMD->QMD_JUSTIF	:= GQCAREPR->JUSTIF
	
	QMD->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAREPR->(DbSkip())

EndDo

GQCAREPR->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de manutencoes realizadas - QME ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAMARE',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
GQCAMARE->(dbGoTop())
Do While !GQCAMARE->(Eof())
	cNomeArq := STR0017	// "Manutençöes Realizadas"
	oSayMeter2:Refresh()

	QME->(RecLock("QME",.T.))
      
	QME->QME_FILIAL	:= xFilial("QME")
	QME->QME_INSTR 	:= GQCAMARE->INSTR
	QME->QME_REVINS	:= "00"
	QME->QME_DATA		:= StoD(GQCAMARE->DATA)
	QME->QME_RESP		:= M900RetR(aVetSRA,GQCAMARE->RESP)
	QME->QME_QTDHOR	:= GQCAMARE->QTDHOR
	QME->QME_LABOR 	:= Alltrim(GQCAMARE->LABOR)
	QME->QME_NRCERT	:= GQCAMARE->NROCERT
	
	QME->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"	
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCAMARE->(DbSkip())

EndDo

GQCAMARE->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)


// QMF -> Tabela de Schumacher - Nao sofre conversao

		  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de localizacoes - QML ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCALOIN',,.F.)
If Alltrim(cAtMeter) <> "N"
	Count to nTot
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0019	// "Registro de Localizacao de Instrumentos"
oSayMeter2:Refresh()

QML->(DbSetOrder(2))
GQCALOIN->(dbGoTop())
Do While !GQCALOIN->(Eof())

	QML->(RecLock("QML",.T.))
		
	QML->QML_FILIAL	:= xFilial("QML")
	QML->QML_INSTR 	:= GQCALOIN->INSTR
	QML->QML_REVINS	:= "00"
	QML->QML_DTRET 	:= StoD(GQCALOIN->DTCOLOCA)    //StoD(GQCALOIN->DTRETIRA)
	QML->QML_HRRET 	:= GQCALOIN->HRCOLOCA          //GQCALOIN->HRRETIRA
	QML->QML_DTCOL 	:= StoD(GQCALOIN->DTRETIRA)    //StoD(GQCALOIN->DTCOLOCA)
	QML->QML_HRCOL 	:= GQCALOIN->HRRETIRA          //GQCALOIN->HRCOLOCA
	QML->QML_DTLIM 	:= StoD(GQCALOIN->DTLIMITE)
	QML->QML_FREQ		:= GQCALOIN->FREQ
	QML->QML_DEPTO 	:= GQCALOIN->DEPA
	QML->QML_LOCAL 	:= GQCALOIN->LOCALIZA
	QML->QML_FILRET	:= cFilAnt
	QML->QML_FILREL	:= cFilAnt	
	QML->QML_RESCOL	:= M900RETR(aVetSRA,GQCALOIN->RESP_COL)
	QML->QML_TIPO		:= GQCALOIN->TIPO
	QML->QML_REVTIP	:= "00"
	QML->QML_RESRET	:= M900RETR(aVetSRA,GQCALOIN->RESP_RET)
	QML->QML_FLAGB 	:= If(EMPTY(GQCALOIN->DTRETIRA),"A","B")

	QML->(MsUnLock())
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
    Endif
	GQCALOIN->(DbSkip())

EndDo

GQCALOIN->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Laboratorios Externos - QMO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCLFO',,.F.)
Count For GQCGCLFO->CODTAB == "L" to nTot
If Alltrim(cAtMeter) <> "N"
	M900ATU(.t.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
Endif
cNomeArq := STR0020 // "Laboratórios Externos"
oSayMeter2:Refresh()

GQCGCLFO->(dbGoTop())
Do While !GQCGCLFO->(Eof())

	If GQCGCLFO->CODTAB == "L" // Identifica Laboratorio

		QMO->(RecLock("QMO",.T.))

		QMO->QMO_FILIAL	:= xFilial("QMO")
		QMO->QMO_COD	:= Alltrim(GQCGCLFO->CODCLFO)
		QMO->QMO_EMPR	:= GQCGCLFO->EMPRESA
		QMO->QMO_FANT	:= GQCGCLFO->FANTASIA
		QMO->QMO_CONT	:= space(40)	
		QMO->QMO_ENDER 	:= GQCGCLFO->ENDER
		QMO->QMO_BAIRRO	:= GQCGCLFO->BAIRRO	 
		QMO->QMO_CEP	:= GQCGCLFO->CEP		 
		QMO->QMO_CIDADE	:= GQCGCLFO->CIDADE	 
		QMO->QMO_ESTADO	:= GQCGCLFO->ESTADO	 
		QMO->QMO_PAIS	:= GQCGCLFO->PAIS 	 
		QMO->QMO_FONE1 	:= GQCGCLFO->FONE 	 
		QMO->QMO_FONE2 	:= GQCGCLFO->FONE1	 
		QMO->QMO_CGC	:= GQCGCLFO->CGC		 
		QMO->QMO_INSCR 	:= GQCGCLFO->INSCR	 
		QMO->QMO_TELEX 	:= GQCGCLFO->TELEX	 
		QMO->QMO_FAX	:= GQCGCLFO->FAC		 
		QMO->QMO_KM 	:= GQCGCLFO->KM		 
		QMO->QMO_TEMPO 	:= GQCGCLFO->TEMPO	 
		QMO->QMO_DTINC 	:= StoD(GQCGCLFO->INCLUSAO)
		QMO->QMO_ULTALT	:= GQCGCLFO->ULTALT
		QMO->QMO_FLGEXP	:= If(GQCGCLFO->FLGEXP=="2","*"," ")

		QMO->(MsUnLock())
	
	EndIf
	If Alltrim(cAtMeter) <> "N"
		M900Atu(.f.,@nCont,@nAtual,@oMeter,nTot,oSayMeter1)
	Endif
	GQCGCLFO->(DbSkip())

EndDo

GQCGCLFO->(dbCloseArea())

M900Arq(@nCont2,@nAtual2,@oMeter2,nTotArq)

Processa({|| m900UniMed() },STR0050,STR0051) // "Atualizando unid. de medidas", "Atualizando unidade de medidas para escalas."


//Atualiza QM7_RESULT,qdo aos laudos forem diferentes de A|R

If File(cNomeA)
	nHdl := FOpen( cNomeA, FO_READWRITE+FO_SHARED ) 
Else	
	nHdl := FCreate( cNomeA, FC_NORMAL ) 
Endif		

dbSelectArea("QM7")
dbSetOrder(1) 
dbGoTop()
While !Eof()
	//Procura por resultados de escalas diferente de A-Aprovado / R-Reprovado
	nRegQM7 := QM7->(Recno())
	If !(QM7->QM7_RESULT) $ "A|R"
		cMtInstr	:= QM7->QM7_INSTR
		cMtRevIns	:= QM7->QM7_REVINS
		dMtData		:= QM7->QM7_DATA
        
		aMedicoes := {}
		
		dbSelectArea("QM9")
		dbSetOrder(1)
		If dbSeek(xFilial("QM9")+QM7->QM7_ESCALA)		
			If QM9->QM9_TIPAFE == "5"
				Inclui := .T. //Buscar do QMA
			Else
				Inclui := .F.	 
			Endif
		Else 
			Inclui := .F.
		Endif
		//Monta aMedicoes
		a140carmed()
		For nLoop := 1 To Len(aMedicoes)
			If Len(aMedicoes[nLoop][4]) == aMedicoes[nLoop][12][1][1] .or. Alltrim(aMedicoes[nLoop][12][1][3]) == "A"
				If Empty(aMedicoes[nLoop][nPosCar])
					cEscs := aMedicoes[nLoop][nPosEsc]		
				Else
					cEscs := aMedicoes[nLoop][nPosCar]			
				Endif
            
				//Verifica numero de colunas - tipos de escalas
				nTotCol	:= Iif(!Empty(aMedicoes[nLoop,nPosMed]),(Len(aMedicoes[nLoop,nPosMed,1]) - 1),0)
		    
				Aadd( aTotPad , A140Calc(nLoop) )	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gravacao dos resultados das escalas/pontos ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("QM7")
				dbSetOrder(1)
				If dbSeek(xFilial("QM7")+cMtInstr+cMtRevIns+Dtos(dMtData)+cEscs+aMedicoes[nLoop,nPosGer,1,11]+aMedicoes[nLoop,nPosPad]+aMedicoes[nLoop,nPosGer,1,12])
					RecLock("QM7",.F.)
					QM7->QM7_RESULT	:= aTotPad[nLoop,nTotCol,10]		
					MsUnlock()
				Endif
			Else
				FWrite( nHdl, QM7->QM7_INSTR+" "+QM7->QM7_REVINS+" "+DTOS(QM7->QM7_DATA)) //Emprestimos		
				FWrite( nHdl, Chr(13)+Chr(10))
				cEscs := aMedicoes[nLoop][nPosEsc]		
				dbSelectArea("QM7")
				dbSetOrder(1)
				If dbSeek(xFilial("QM7")+cMtInstr+cMtRevIns+Dtos(dMtData))
					While !QM7->(Eof()) .and. QM7->QM7_FILIAL+QM7->QM7_INSTR+QM7->QM7_REVINS+DtoS(QM7->QM7_DATA) ==;
		 		    xFilial("QM7")+cMtInstr+cMtRevIns+Dtos(dMtData)
						nRegQM7 := QM7->(RecNo())
						dbSelectArea("QM6")
						dbSetOrder(1)
						If dbSeek(xFilial("QM6")+cMtInstr+cMtRevIns+DtoS(dMtData))			
							RecLock("QM6",.f.)
							QM6->(dbDelete())
							MsUnLock()				
						Endif
						dbSelectArea("QM8")
						dbSetOrder(1)
						If dbSeek(xFilial("QM8")+cMtInstr+cMtRevIns+DtoS(dMtData))
							While !QM8->(Eof()) .And. QM8->QM8_FILIAL+QM8->QM8_INSTR+QM8->QM8_REVINS+DtoS(QM8->QM8_DATA) ==;
								xFilial("QM8")+cMtInstr+cMtRevIns+DtoS(dMtData)						
								RecLock("QM8",.F.)
								QM8->(dbDelete())
								MsUnLock()
								dbSelectArea("QM8")
								dbSkip()
							Enddo	
						Endif	
						RecLock("QM7",.f.)
						QM7->(dbDelete())
						MsUnLock()
						dbSelectArea("QM7")
						dbSkip()
					Enddo
				Endif	
			Endif
		Next
	Endif
    aTotPad := {}
	dbSelectArea("QM7")
	If nRegQM7 <> QM7->(RECNO())
		dbGoto(nRegQM7)
	Endif
	dbSkip()                  
Enddo 

If nHdl > 0
	FClose(nHdl)
Endif	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900RetR ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/13/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna codigo do responsavel 							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array de pesquisa								  ³±±
±±³			 ³ ExpC1 = Responsavel a ser pesquisado						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpC2 = Codigo novo do responsavel						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMTM900													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900RetR(aVetSRA,cResp)

Local nI := 0
Local cRet := ""

nI := Ascan(aVetSRA, { |x| x[1] == cResp })
If nI <> 0
	cRet := aVetSRA[nI,2]
Else
	cRet := "      "
EndIf

Return(cRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900Tela ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/13/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tela principal do programa 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMTM900													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Tela(cDirOri)

Local oDlg
Local oMeter							 
Local oMeter2
Local oSayMeter
Local oSayMeter1
Local oSayMeter2
Local oSay1
Local cNomeArq := ""
Local oBtn1
Local oBtn2
Local oBtn3
Local lJafez	:= .F.
Local lNoExec	:= .T.
Local nAtual	:= 0
Local nAtual2	:= 0
Local nCont 	:= 0
Local nCont2	:= 0
Local cDirExe	:= GetModuleFileName( GetInstance() ) // Retorna Diretorio do executavel
Local oSays		
Local cTexto	:= STR0046 +Chr(13)+; //"Escolha abaixo o diretorio de origem, onde estao localizados"
		  		   STR0047    		  //"os arquivos antigos do Celerina."


cDirExe	:= Substr(cDirExe,1,Rat("\",cDirExe)) 

DEFINE MSDIALOG oDlg FROM	157,1 TO 480,453 TITLE STR0044 PIXEL Of GetWndDefault() //"Conversão"

@ 038, 082 TO 073, 222 OF oDlg PIXEL
@ 076, 083 TO 144, 222 LABEL "Status" OF oDlg PIXEL
@ 005, 004 BITMAP RESOURCE "IMPORT" OF oDlg SIZE 72,138 PIXEL NOBORDER 

@ 008, 086 SAY STR0001 SIZE 130, 30 OF oDlg PIXEL //"Esta rotina permite a importação dos dados do GQCAL V.3.51 do Siga Quality Celerina compatibilizando todos os campos com a versão Windows."

@ 043, 086 SAY oSays	  PROMPT cTexto 	 SIZE 150,15 OF oDlg PIXEL
@ 060, 150 SAY oSay1	  PROMPT cDirOri	 SIZE 070,15 OF oDlg PIXEL
@ 090, 095 SAY oSayMeter  PROMPT STR0030	 SIZE 053,10 OF oDlg PIXEL // "Os arquivos do GQCAL dever„o estar no diret¢rio "
@ 090, 150 SAY oSayMeter1 PROMPT nCont 		 SIZE 053,10 OF oDlg PIXEL  // estava nAtuaç
@ 115, 095 SAY oSayMeter2 PROMPT cNomeArq 	 SIZE 125,10 OF oDlg PIXEL 

@ 100, 095 METER oMeter  VAR nAtual  TOTAL 100 SIZE 120,11 OF oDlg PIXEL BARCOLOR Getsyscolor(13),Getsyscolor()
@ 125, 095 METER oMeter2 VAR nAtual2 TOTAL 100 SIZE 120,11 OF oDlg PIXEL BARCOLOR Getsyscolor(13),Getsyscolor()

@ 148, 178 BUTTON oBtn1 PROMPT STR0031 SIZE 44, 11 OF oDlg PIXEL ACTION (Iif(lJaFez,oDlg:End(),(M900Proc(@cDirOri,@nAtual,@nAtual2,@oMeter,@oMeter2,@cNomeArq,@oSayMeter2,oBtn1,oBtn2,oBtn3,@lJafez,@lNoExec,@oSayMeter1,@nCont,oSayMeter,@nCont2))) )
@ 148, 134 BUTTON oBtn2 PROMPT STR0032 SIZE 44, 11 OF oDlg PIXEL ACTION oDlg:End()
@ 060, 086 BUTTON oBtn3 PROMPT STR0033 SIZE 52, 11 OF oDlg PIXEL ACTION (cDirOri := M900DIR(cDirOri),oSay1:Refresh())

ACTIVATE MSDIALOG oDlg CENTERED VALID lNoExec ;
	ON INIT M900ShwHid(.F.,oMeter,oMeter2,oSayMeter1,oSayMeter2,oSayMeter)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenho completado a conversao grava no Ini ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lJaFez
	WritePPros("SIGAQMT","CONVERSOR","S",cDirExe+"QUALITY.INI")
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900DIR	³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/13/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Escolha de arquivos										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QMTM900													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Dir(cDirect)
Local cRetorno   := cDirect

cRetorno := cGetFile("*.dbf",,0,,.t.,128)

Return cRetorno

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900NOARQ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/14/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Informa numero total de arquivos 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ M900Tela 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900NoArq(nTotArq,cDir)
Local lRet := .t.
Local nI := 0
Local nPosPt := 0
Local aArq := {	'GQCGDEPA',;
						'GQCGCARG',;
						'GQCGUSUA',;
						'GQCGCODI',;
						'GQUTTABE',;
						'GQCGTIPO',;
						'GQCAINST',;
						'GQCAPADR',;
						'GQCAREPM',;
						'GQCAREPE',;
						'GQCAPAFA',;
						'GQCAPATI',;
						'GQCAREPR',;
						'GQCAMARE',;
						'GQCAINPO',;
						'GQCALOIN',;
						'GQCGCLFO',;
						'GQCAMLAB',;
						'GQCAMEDI',;
						'GQCATEXT',;
						'GQCAMTXT',;
						'GQCGPROC',;
						'GQCGTEXT'}
						
cDir		:= Alltrim(cDir)
If Right(cDir,1) <> "\"
	cDir := cDir + "\"
EndIf


nTotArq	:= Len(aArq)

For nI := 1 To Len(aArq)
	If File(cDir+aArq[nI]+".DBF")
 		nPosPt := At(":",cDir)
		If nPosPt <= 0
	 		dbUseArea(.T.,"DBFCDXADS",cDir+aArq[nI],,.F.,.F.)
			&(aArq[nI])->(dbCloseArea())
		Else
		    MessageDlg(STR0062,,3) //"Informe somente o diretorio abaixo do Root Path"
		    lRet := .F.
		    Exit
		Endif	
	Else
		Messagedlg(STR0049) //"Nao foram encontrados todos os arquivos necessários para a conversão da base de dados no diretório origem. Verifique e volte a executar esta rotina.")
		lRet := .f.
		Exit
	EndIf
Next

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900Atu	³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/14/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Zera ou atualiza valores para exibicao do Meter 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 := .T. para zerar, .F. para atualizar				  ³±±
±±³			 ³ ExpN1 := Contador 										  ³±±
±±³			 ³ ExpN1 := Valor para Meter								  ³±±
±±³			 ³ ExpO1 := Objeto de atualizacao							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ M900Conv 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Atu(lZera,nCont,nAtual,oMeter,nTot,oSayMeter1)

If lZera
	nCont  := 0
	nAtual := 0
Else
	nCont++
	nAtual := nCont/nTot*100
EndIf

If Int(nCont/1000) == nCont/1000 
	oMeter:Set(nAtual)
	oSayMeter1:Refresh()
	SysRefresh()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ M900Arq	³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/14/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza valores para exibicao do Meter2					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±³			 ³ 															  ³±±
±±³			 ³ 															  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ M900Conv 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Arq(nCont2,nAtual2,oMeter2,nTotArq)

nCont2++
nAtual2 := nCont2/nTotArq*100

oMeter2:Set(nAtual2)

SysRefresh()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M900ShwHid³ Autor ³ Fernando Godoy		³ Data ³10/16/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Mostra ou esconde objetos na tela 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - Se .T. mostrar os objetos 						  ³±±
±±³			 ³ExpO1 - Handle do primeiro meter							  ³±±
±±³			 ³ExpO2 - Handle do segundo meter							  ³±±
±±³			 ³ExpO3 - Handle do say do primeiro meter 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nil 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³Generico no QMTM900.PRW									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900ShwHid(lShow,oMeter,oMeter2,oSayMeter1,oSayMeter2,oSayMeter)

Default lShow := .T.

If lShow
	oMeter:Show()
	oMeter2:Show()
	oSayMeter:Show()
	oSayMeter1:Show()
	oSayMeter2:Show()
Else
	oMeter:Hide()
	oMeter2:Hide()
	oSayMeter:Hide()
	oSayMeter1:Hide()
	oSayMeter2:Hide()
EndIf

oMeter:Refresh()
oMeter2:Refresh()
oSayMeter:Refresh()
oSayMeter1:Refresh()
oSayMeter2:Refresh()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M900Calc	³ Autor ³ Fernando Godoy		³ Data ³10/23/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua calculo de RR para gravar o resultado				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum 													  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nil 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M900CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900Calc( )

QM4->(DbGoTop())
Do While !QM4->(Eof())
	DbSelectArea("QM5")
	dbSetOrder(1)
	QM5->(dbSeek(QM4->QM4_FILIAL+QM4->QM4_INSTR+QM4->QM4_REVINS+DtoS(QM4->QM4_DATA)))
	Count to nCntRR While QM4->QM4_FILIAL+QM4->QM4_INSTR+QM4->QM4_REVINS+DtoS(QM4->QM4_DATA) ==;
						  QM5->QM5_FILIAL+QM5->QM5_INSTR+QM5->QM5_REVINS+DtoS(QM5->QM5_DATA)
	If !(QM4->QM4_NENSR * QM4->QM4_NPECAS * QM4->QM4_NCICLO == nCntRR)
		QM5->(DbSeek(xFilial("QM5")+QM4->QM4_INSTR+QM4->QM4_REVINS+Dtos(QM4->QM4_DATA)))
		While	xFilial("QM4")+QM4->QM4_INSTR+QM4->QM4_REVINS+Dtos(QM4->QM4_DATA) ==;
				xFilial("QM5")+QM5->QM5_INSTR+QM5->QM5_REVINS+Dtos(QM5->QM5_DATA)
			RecLock("QM5",.F.)
			QM5->(DbDelete())
			QM5->(MsUnlock())
			QM5->(DbSkip())
		EndDo
		DbSelectArea("QM4")
		RecLock("QM4",.F.)
		QM4->(DbDelete())
		QM4->(MsUnlock())
	Else
		DbSelectArea("QM4")
		aFim := {}

		R210CalRR() 

		RecLock("QM4",.F.)
		QM4->QM4_PVE		:= aFim[1,1]
		QM4->QM4_PVA		:= aFim[1,2]
		QM4->QM4_PRR		:= aFim[1,3]
		QM4->QM4_PVP		:= aFim[1,4]
		QM4->QM4_RESULT	:= Iif(alltrim(aFim[1,5])==alltrim(GetMv("MV_QRRTAPR")),"A",;     // "BOM"
									Iif(alltrim(aFim[1,5])==alltrim(GetMv("MV_QRRTCON")),"C","R")) // "ACEITAVEL" / "REPROVADO"
		QM4->(MsUnlock())
	EndIf
	QM4->(DbSkip())

EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M900NCert ³ Autor ³ Wanderley Goncalves   ³ Data ³11/09/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Procura numero do ultimo certificado						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum 													  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nil 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M900CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M900NCert(cDir)

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAMLAB',,.F.)
dbCreateIndex('GQCAMLAB','FLG_CERT+SUBS(NROCERT,8,2)+SUBS(NROCERT,1,6)',;
				 {|| FLG_CERT+SUBS(NROCERT,8,2)+SUBS(NROCERT,1,6) })

// Numero do Certificado 
GQCAMLAB->(DbSeek('2',.T.))
GQCAMLAB->(DbSkip(-1))

If !QA4->(dbSeek(xFilial("QA4")+"QMT_CERT"))
//	RecLock("QA4",.T.)
	
	QA4->(RecLock("QA4",.T.))

	QA4->QA4_FILIAL	:= xFilial("QA4")
	QA4->QA4_CODTAB	:= "QMT_CERT"
	QA4->QA4_CHAVE 	:= "0"+Subs(GQCAMLAB->NROCERT,1,6)+"/19"+Subs(GQCAMLAB->NROCERT,8,2) // Passou de 9 para 12
	QA4->QA4_LIGDES	:= "0"
	QA4->(MsUnLock())
EndIf
GQCAMLAB->(dbCloseArea())
Ferase("GQCAMLAB"+OrdBagExt())

Return(Nil)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QmtSx2Excl³ Autor ³ Wanderley Goncalves   ³ Data ³11/10/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre SX2 exclusivo                  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum 													  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nil 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M900CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QmtSx2Excl()

Local lCdxAxs := .F.
#IFNDEF TOP
	Local cIndSx2 := ""
	Local cArqSx2 := ""
#ENDIF

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP

	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dBSelectArea("SX2")
	dBCloseArea()

	cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"

	cIndSx2 := cArqSx2

	If !lCdxAxs                           
		cIndSx2 += "1"
	ENDIF
	dbUseArea( .T.,"",cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	While !Used()
		dbUseArea( .T.,"",cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
		If Used()
			Exit
		EndIf
		dbUseArea( .T.,"",("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )

		MsgAlert(STR0034 +; // "A  T  E  N  C  A  O "
					STR0035 +; // "Para Atualizar a  Base de Dados , o sistema n„o poder "
					STR0036 +; // "estar em uso por outras esta‡”es. Neste momento est "
					STR0037 +; // "sendo aguardada a libera‡†o dos arquivos. Tecle <Enter>"
					STR0038 +; // "quando todas as esta‡”es j  estiverem fora do sis-"
					STR0039)   // "tema para prosseguir com a atualiza‡†o."

		dBSelectArea("SX2")
		dBCloseArea()

	EndDo

	dbSetIndex( cIndSx2 )

#ENDIF

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CompSX2   ³ Autor ³ Wanderley Goncalves   ³ Data ³11/10/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre SX2 compartilhado (retorno da fun‡ao anterior)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum 													  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nil 														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M900CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CompSX2()

Local lCdxAxs := .F.
#IFNDEF TOP
	Local cIndSx2 := ""
#ENDIF

#IFDEF CDX
	lCdxAxs := .T.
#ELSE
	#IFDEF CDXAXS
		lCdxAxs := .T.
	#ENDIF
#ENDIF

#IFNDEF TOP
	dbSelectArea("SX2")  // Fecha Arquivo Em Modo Exclusivo
	dbCloseArea()
	cIndSx2 := "SX2"+SM0->M0_CODIGO+"0"
	IF !lCdxAxs
		cIndSx2 := cIndSx2+"1"
	ENDIF
	// Abre Arquivo em Modo Compartilhado
	dbUseArea( .T.,"",("SX2"+SM0->M0_CODIGO+"0"), "SX2", If(.F. .OR. .T., !.F., NIL), .F. )
	dbSetIndex( cIndSx2	)
#ENDIF

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³m900UniMed³ Autor ³ Antonio Aurelio       ³ Data ³16/02/1900³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza unid. de medida para escalas.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QMTM900.  	 											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function m900UniMed()
Local nQM9Old := QM9->(IndexOrd())
Local nQMCOld := QMC->(IndexOrd())

lAbortPrint := .F.

QM9->(dbSetOrder(1))
QMC->(dbSetOrder(1))

ProcRegua(QM9->(RecCount()))  

QM9->(dbGoTop())

Do While QM9->(!Eof())

	IncProc()
	If lAbortPrint  // Isto nÆo funciona com o botÆo de cancelar desabilitado...
		Exit
	EndIf

	If Empty(QM9->QM9_UNIMED)
		If !(QM9->QM9_TIPAFE$"48") // s¢ atualiza vazios, teoricamente TODOS.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ todos os registros em QMC correspondentes a esta chave tˆm a    ³
		//³ mesma unid. de medida (apesar de poderem ser padroes diferentes)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("QMC")
			dbSetOrder(01)
			If QMC->(dbSeek(xFilial("QMC")+QM9->QM9_ESCALA+QM9->QM9_REVINV))
				dbSelectArea("QM3")
				dbSetOrder(01)
				If QM3->(dbSeek(xFilial("QM3")+QMC->QMC_PADRAO))
					dbSelectArea("QM9")
					QM9->(RecLock("QM9",.F.))
					Replace QM9->QM9_UNIMED With QM3->QM3_UNIMED
					QM9->(MsUnLock())
				EndIf
			EndIf
		Else
			//No caso da Versao DOS, nao existia familia, portanto a familia gravada
			//era o mesmo nome da escala.
			dbSelectArea("QM2")
			dbSetOrder(02)
			If QM2->(dbSeek(xFilial("QM2")+QM9->QM9_ESCALA))
				dbSelectArea("QMG")
				dbSetOrder(01)
				If dbSeek(xFilial("QMG")+QM2->QM2_INSTR)
					While QMG->(!Eof()) .and. QMG->QMG_INSTR == QM2->QM2_INSTR
						If QMG->QMG_TIPCAL == "M"// Considerar a unidade de medida do mensuravel
							dbSelectArea("QM9")
							QM9->(RecLock("QM9",.F.))
							Replace QM9->QM9_UNIMED With QMG->QMG_UNIMED
							QM9->(MsUnLock())
						Endif
						QMG->(dbSkip())
					Enddo		
				Endif
			Endif
		Endif
	EndIf
	
	QM9->(dbSkip())

EndDo

QM9->(dbSetOrder(nQM9Old))
QMC->(dbSetOrder(nQMCOld))

Return .T.

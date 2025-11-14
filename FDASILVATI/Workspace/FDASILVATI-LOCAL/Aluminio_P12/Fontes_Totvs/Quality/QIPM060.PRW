#INCLUDE "QIPM060.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QIPM060  ³ Autor ³ Marcelo Pimentel      ³ Data ³18/6/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base dados do GQFIN para o SIGAQIP              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaQip                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIPM060()
Local oDlg
Local nOpcA   := 0
Local lRet	  := .T.
Local cDirExe := GetModuleFileName(GetInstance()) // Retorna diretorio do executavel

Private cDatHora    := DtoC(dDataBase)+" "+Time()
Private Inclui	    := .F.
Private __UpDate101 := .T.                        //Variavel utilizada no Atualizador da versao 10

cDirExe	:= Substr(cDirExe,1,Rat("\",cDirExe)) 

//Verifica se a Integridade esta ligada
If QaCheckFK()
	Return(NIL)
EndIf	

If  GetPvProfString("SIGAQIP_FIN","CONVERSOR","N",cDirExe+"QUALITY.INI") == "S"
	MessageDlg(STR0001) //"A conversão da Base de Dados já foi efetuada."
	lRet := .F.
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 = Laboratorio para Importacao da Base de Dados      ³
	//³ mv_par02 = Diretorio para Importacao dos Dados               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QPM060",.T.)
	DEFINE MSDIALOG oDlg FROM  96,9 TO 310,592 TITLE OemToAnsi(STR0002) PIXEL //"Convers„o"
	@ 18,  6 TO 66, 287 LABEL OemToAnsi(STR0003) OF oDlg  PIXEL //"Status"
	@ 29, 15 SAY OemToAnsi(STR0004) SIZE 268, 30 OF oDlg PIXEL //"Esta rotina permite a importa‡„o dos dados da vers„o DOS do Siga, Quality compatibilizando todos os campos com a vers„o Windows."

	DEFINE SBUTTON FROM 80, 193 TYPE 5 ACTION pergunte("QPM060",.T.)	ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1)	ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 253 TYPE 2 ACTION (oDlg:End())				ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED
	If nOpca == 1
		If QA060NoArq(mv_par02)
			//Importa os dados da Base de Dados Celerina
	        Processa({|lEnd|QA060Proc(@lEnd,mv_par02)},STR0005) //"Importacao dos Dados "

 			//Compatibiliza os dados para a versao 8.11
   			Processa({|lEnd|QipUpDat()},STR0070)//"Compatibilizando os dados para a versao 8.11"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Flag de Importacao dos dados           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			WritePPros("SIGAQIP_FIN ","CONVERSOR","S",cDirExe+"QUALITY.INI")
		EndIf
	EndIf
EndIf
Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QA060DIR  ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Escolha de arquivos           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QIPM060													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA060Dir(cDirect)
Local lRetorno 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao permite especificar drive no Protheus. O Dire-³
//³ torio sera SEMPRE a partir do RAIZ do Servidor.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If IsFileClient(cDirect)
	Help(" ",1,"QPNOCAMIN")
	lRetorno:=.F.
Else
	// Obriga PATH a partir do Raiz do Protheus no Servidor.
	IF left(alltrim(cDirect),1)!="\"
		cNomeDir:=padr("\"+alltrim(cDirect),30)
	Endif
Endif
Return(lRetorno)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QA060NOARQ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Informa numero total de arquivos	   					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ MA060Tela												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA060NoArq(cDir)
Local lRet := .t.
Local nI   := 0
Local aArq	:= { 	'GQUTTABE','GQCGCODI','GQFICLAS','GQCGCOAM','GQFIDEFE',;
					'GQFIDETX','GQFIENCL','GQFIFICL','GQFIENSA','GQFIENTR',;
					'GQFIFATO','GQFIFIEN','GQFIFITI','GQFIFITX','GQCGUSUA',;
					'GQCGDEPA','GQCGCLFO','GQFIMEDI','GQFINTXT','GQFISKTE',;
					'GQFITBIQ','GQCGCARG','GQCGCONT','GQCGPLAM','GQCGTIPO',;
					'GQFISKIP','GQFIFTXT'}
					
cDir 		:= Alltrim(cDir)
If SubStr(cDir,Len(cDir),1) # "\"
	cDir := cDir + "\"
EndIf
For nI := 1 To Len(aArq)
	If File(cDir+aArq[nI]+".DBF")
		dbUseArea(.T.,"DBFCDXADS",cDir+aArq[nI],,.F.,.F.)
		If NetErr()
			MsgStop(OemToAnsi(STR0067)+cDir+aArq[nI]+".DBF"+OemToAnsi(STR0068),OemToAnsi(STR0069)) // "O arquivo " ### " ja esta sendo utilizado, nao sera possivel realizar a conversao." ### "Atencao"
			lRet := .f.
			Exit
		Else
			&(aArq[nI])->(dbCloseArea())
		EndIf
	Else
		Messagedlg(OemToAnsi(STR0006)) //"N„o foram encontrados todos os arquivos necess rios para a convers„o da base de dados no diret¢rio origem. Verifique e volte a executar esta rotina."
		lRet := .f.
		Exit
	EndIf
Next
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QA060PROC³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base de dados do GQFIN.EXE para o SIGAQIP.EXE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Diretorio onde estao os arquivos do GQFIN          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA060Proc(lEnd,cDir)
Local cCod		:= ''
Local nReg		:= 0
Local nSeq		:= 0
Local cSeq		:= ''
Local cChave	:= ' '
Local cEspecie	:= ' '
Local nI		:= 0
Local nLoop		:= 0
Local nQtdMed	:= 0
Local cChvMed	:= ''
Local cChvOP	:= ''
Local cChvCro	:= ''
Local aVetQAC	:= {}
Local aVetQAA	:= {}
Local aVetEns	:= {}
Local aVetSA1	:= {}
Local aVetSAH	:= {}
Local aVetQQB	:= {}
Local aVetSkip  := {}
Local nPos		:= 0
Local cCodFor	:= ''
Local cNum   	:= ''
Local cAux		:= ''
Local cNomeArq	:= ''
Local cHoraMed	:= ''
Local cHoraEnt	:= '00:00'
Local cLabor	:= mv_par01 
Local cChaveQQ7 := ''
Local lFirst	:= .T.
Local cConteudo	:= ''
Local cReviSC2	:= ''
Local cCad1		:= ''
Local cQM1RvInv	:= Inverte("00")
Local cTitNQA	:= TitSX3('QQH_NQA')[1]
Local cTitNivAm	:= TitSX3('QQH_NIVAMO')[1]
Local cTitAmost	:= TitSX3('QQH_AMOST')[1]
Local aTabSkipLt:= {}
Local cCodIns	:= ""
Local lGravaPL	:= .T.
Local cTexto	:= ""
Local lIntGPE	:= If(GetMv("MV_QGINT") == "S",.T.,.F.)
Local nSaveSX8  := GetSX8Len()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Diretorio Fonte com Alltrim para a procura, pois e necessario³
//³ definir o tamanho do get antes, no Clipper                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDir := Alltrim(cDir)
cDir := If(SubStr(cDir,Len(cDir),1)#"\",cDir+"\",cDir)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre SX2 exclusivo ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ExclSX2()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Departamentos (Centro Custo) - SI3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+"GQCGDEPA",,.F.,.F.)
GQCGDEPA->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0007) //"Atualizando Departamentos..."

While !GQCGDEPA->(Eof())
	SI3->(dbSetOrder(1))
	If !SI3->(dbSeek(xFilial("SI3")+Left(GQCGDEPA->DEPA,9)))
		RecLock("SI3",.T.)
		SI3->I3_FILIAL	:= xFilial("SI3")
		SI3->I3_CUSTO  	:= Left(GQCGDEPA->DEPA,9)
		SI3->I3_DESC   	:= GQCGDEPA->DESCRI
		MsUnLock()
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cadastro de Departamentos (Centro Custo) - QAD ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QAD->(dbSetOrder(1))
	If !QAD->(dbSeek(xFilial("QAD")+Left(GQCGDEPA->DEPA,9)))
		RecLock("QAD",.T.)
		QAD->QAD_FILIAL := xFilial("QAD")
		QAD->QAD_CUSTO  := Left(GQCGDEPA->DEPA,9)
		QAD->QAD_DESC   := GQCGDEPA->DESCRI
		MsUnLock()
	EndIf
    GQCGDEPA->(dbSkip())
    IncProc(cNomeArq)
EndDo
GQCGDEPA->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Cargos (Funcoes) - QAC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCARG',,.F.)
GQCGCARG->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0008) //"Atualizando Fun‡”es..."

// Verifica o ultimo codigo de Funcao utilizado
QAC->(dbSetOrder(1))
QAC->(dbGoBottom())
nSeq := Val(QAC->QAC_FUNCAO)
QAC->(dbSetOrder(2))
While !GQCGCARG->(Eof())
	If !QAC->(dbSeek(xFilial("QAC")+Left(GQCGCARG->DESCRI,20)))
		nSeq++

		// Guarda o codigo antigo e o novo do Cargo
		Aadd(aVetQAC, { GQCGCARG->CARGO, StrZero(nSeq,4) })
		RecLock("QAC",.T.)
		QAC->QAC_FILIAL		:= xFilial("QAC")
		QAC->QAC_FUNCAO 	:= StrZero(nSeq,4)
		QAC->QAC_DESC   	:= GQCGCARG->DESCRI
		MsUnLock()
	Else
		// Guarda o codigo antigo e o novo do Cargo
		Aadd(aVetQAC, { GQCGCARG->CARGO, QAC->QAC_FUNCAO })
	EndIf
	GQCGCARG->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGCARG->(dbCloseArea())
QAC->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Responsaveis (Funcionarios) - QAA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGUSUA',,.F.)
GQCGUSUA->(dbGoTop())
Procregua(LastRec())
cNomeArq := OemToAnsi(STR0009) //"Atualizando Respons veis..."

// Verifica o ultimo codigo de Funcionario utilizado
QAA->(dbSetOrder(1))
QAA->(dbGoBottom())
nSeq := Val(QAA->QAA_MAT)
QAA->(dbSetOrder(3))

While !GQCGUSUA->(Eof())
	If !QAA->(dbSeek(xFilial("QAA")+Left(GQCGUSUA->USUARIO,30)))
		nSeq++
		// Guarda o codigo antigo e o novo do Responsavel
		Aadd(aVetQAA, { GQCGUSUA->NOMEGUERRA, StrZero(nSeq,10) })
		RecLock("QAA",.T.)
		QAA->QAA_FILIAL	:= xFilial("QAA")
		QAA->QAA_MAT    	:= StrZero(nSeq,10)
		QAA->QAA_CC     	:= GQCGUSUA->DEPTO
		QAA->QAA_NOME   	:= GQCGUSUA->USUARIO
		// Identifica o novo codigo do Cargo/Funcao
		nI := Ascan(aVetQAC, { |x| x[1] == GQCGUSUA->CARGO })
		If nI <> 0
			QAA->QAA_CODFUNC	:= aVetQAC[nI,2]
		Else
			QAA->QAA_CODFUNC	:= "    "
		EndIf
   		QAA->QAA_INICIO		:= dDataBase
		QAA->QAA_APELIDO	:= GQCGUSUA->NOMEGUERRA
		QAA->QAA_LOGIN		:= GQCGUSUA->NOMEGUERRA
		QAA->QAA_STATUS		:= "1"
		QAA->QAA_NIVEL  	:= " 9"
		QAA->QAA_TPUSR		:= If(!lIntGPE,"1","2")
		MsUnLock()
	Else
		// Guarda o codigo antigo e o novo do Responsavel
		Aadd(aVetQAA, { GQCGUSUA->NOMEGUERRA, QAA->QAA_MAT })
	EndIf
	
	GQCGUSUA->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGUSUA->(dbCloseArea())
QAA->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Clientes - SA1     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCLFO',,.F.)
dbCreateIndex('GQCGCLFO','CODTAB+CODCLFO', {|| CODTAB+CODCLFO })

ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0010	) //"Atualizando Clientes..."
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCONT',,.F.)
dbCreateIndex('GQCGCONT','CODTAB+CODCLFO+HIERA', {|| CODTAB+CODCLFO+HIERA })
GQCGCLFO->(dbSeek("C"))
While !GQCGCLFO->(Eof()) .And.GQCGCLFO->CODTAB == "C"
	//utiliza a Numeracao do SXE e SXF somente para Importacao dos dados
	cCampo  := "A1_COD" //variavel publica que armazena o nome do campo
	cCodFor := GetSx8Num("SA1")
	While ( GetSX8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo
	// Guarda o codigo antigo e o novo do Fornecedor
	Aadd(aVetSA1,{GQCGCLFO->CODCLFO,cCodFor})
	
	RecLock("SA1",.T.)
	SA1->A1_FILIAL		:= xFilial("SA1")
	SA1->A1_COD			:= cCodFor
	SA1->A1_LOJA		:= "01"
	SA1->A1_NOME		:= GQCGCLFO->EMPRESA
	SA1->A1_NREDUZ		:= GQCGCLFO->FANTASIA
	SA1->A1_END			:= GQCGCLFO->ENDER
	SA1->A1_MUN			:= GQCGCLFO->CIDADE
	SA1->A1_EST			:= GQCGCLFO->ESTADO
	SA1->A1_BAIRRO		:= GQCGCLFO->BAIRRO
	SA1->A1_CEP			:= QPM060Num(GQCGCLFO->CEP)
	SA1->A1_CGC			:= QPM060Num(GQCGCLFO->CGC)
	SA1->A1_CXPOSTA	    := " "
	SA1->A1_TEL    	    := GQCGCLFO->FONE
	SA1->A1_TELEX	 	:= QPM060Num(GQCGCLFO->TELEX)
	SA1->A1_FAX  	 	:= GQCGCLFO->FAC
	SA1->A1_INSCR	 	:= GQCGCLFO->INSCR
	SA1->A1_INSCRM 	    := " "
	MsUnLock()
	GQCGCLFO->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGCLFO->(dbCloseArea())
GQCGCONT->(dbCloseArea())
Ferase("GQCGCLFO"+OrdBagExt())
Ferase("GQCGCONT"+OrdBagExt())
SA1->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Amarracao Produto X Cliente - QQ7    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIENCL',,.F.)
dbCreateIndex('GQFIENCL','CODCLFO', {|| CODCLFO })
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFICL',,.F.)

GQFIFICL->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0011) //"Atualizando Amarracao Produto x Cliente..."
QQ7->(dbSetOrder(1))
While !GQFIFICL->(Eof())
	// Identifica o novo codigo do Cliente
	nPos := Ascan(aVetSA1, {|x| x[1] == GQFIFICL->CODCLFO })
	If nPos == 0
		GQFIFICL->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(aVetSA1[nPos,2]),TamSX3("A1_COD")[1])
	EndIf
	
	GQFIENCL->(dbSeek(GQFIFICL->CODCLFO))
	While !GQFIENCL->(Eof()) .And. GQFIENCL->CODCLFO == GQFIFICL->CODCLFO
		If !QQ7->(dbSeek(xFilial("QQ7")+GQFIFICL->FITI+cCodFor))
			RecLock("QQ7",.T.)
			QQ7->QQ7_FILIAL	:= xFilial("QQ7")
			QQ7->QQ7_CLIENT	:= cCodFor
			QQ7->QQ7_PRODUT	:= GQFIFICL->FITI
			QQ7->QQ7_LOJA	:= '01'
			QQ7->QQ7_LABOR	:= cLabor
			QQ7->QQ7_ENSAIO	:= GQFIENCL->ENSAIO
			QQ7->QQ7_CODREC	:= '01'
			QQ7->QQ7_OPERAC	:= '01'

			If cChaveQQ7 <> GQFIFICL->FITI+cCodFor+'01'
				lFirst		:= .T.
				cChaveQQ7	:= GQFIFICL->FITI+cCodFor+'01'
			EndIf

			If lFirst
				cConteudo := "S"
				lFirst := .F.
			Else
				cConteudo := " "
			EndIf
			QQ7->QQ7_MBROWS := cConteudo
			MsUnLock()
		EndIf
	
		GQFIENCL->(dbSkip())
	EndDo

	GQFIFICL->(dbSkip())
	
	IncProc(cNomeArq)
EndDo

GQFIENCL->(dbCloseArea())
Ferase("GQFIENCL"+OrdBagExt())
GQFIFICL->(dbCloseArea())
QQ7->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela de Codigos Internos - QA4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCODI',,.F.)
dbCreateIndex('GQCGCODI','CODTAB', {|| CODTAB })
QA4->(dbSetOrder(1))
// Certificado Qualidade
If GQCGCODI->(dbSeek("FIC"))
	If !QA4->(dbSeek(xFilial("QA4")+"QIP_CEQU"))
		RecLock("QA4",.T.)
		QA4->QA4_FILIAL	:= xFilial("QA4")
		QA4->QA4_CODTAB	:= "QIP_CEQU"
		QA4->QA4_CHAVE	:= "00"+Left(GQCGCODI->CODIGO,6)+"20"+Right(GQCGCODI->CODIGO,2) // Passou de 8 para 12
		QA4->QA4_LIGDES	:= "0"
		MsUnLock()
	EndIf
EndIf
GQCGCODI->(dbCloseArea())
Ferase("GQCGCODI"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Codigos das Amostras - QA6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QA6->(RecCount()) == 0
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCOAM',,.F.)
	dbCreateIndex('GQCGCOAM','PLANO+NIVEL+str(LOTE_SUP,8)', {|| PLANO+NIVEL+str(LOTE_SUP,8) })
	GQCGCOAM->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0012) //"Atualizando C¢digos das Amostras..."
	While !GQCGCOAM->(Eof())
		RecLock("QA6",.T.)
		QA6->QA6_FILIAL	:= xFilial("QA6")
		QA6->QA6_PLANO  := "NB5426"
		QA6->QA6_NIVEL 	:= GQCGCOAM->NIVEL
		QA6->QA6_LOTINF	:= GQCGCOAM->LOTE_INF
		QA6->QA6_LOTSUP	:= GQCGCOAM->LOTE_SUP
		QA6->QA6_CODAMO	:= GQCGCOAM->COD_AMOS
		MsUnLock()
		GQCGCOAM->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQCGCOAM->(dbCloseArea())    
	Ferase("GQCGCOAM"+OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Tamanho das Amostras - QA7 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QA7->(RecCount()) == 0
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGPLAM',,.F.)
	dbCreateIndex('GQCGPLAM','PLANO+NQA+COD_AMOS+SEQUE', {|| PLANO+NQA+COD_AMOS+SEQUE })
	GQCGPLAM->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0013) //"Atualizando Tamanhos das Amostras..."
	While !GQCGPLAM->(Eof())
		RecLock("QA7",.T.)
		QA7->QA7_FILIAL	:= xFilial("QA7")
		QA7->QA7_PLANO  := "NB5426"
		QA7->QA7_NQA	:= GQCGPLAM->NQA
		QA7->QA7_CODAMO	:= GQCGPLAM->COD_AMOS
		QA7->QA7_SEQUE 	:= GQCGPLAM->SEQUE
		QA7->QA7_AT_ACE	:= GQCGPLAM->AT_ACEITE
		QA7->QA7_AT_REJ	:= GQCGPLAM->AT_REJEITE
		QA7->QA7_AT_AMO	:= GQCGPLAM->AT_AMOSTRA
		QA7->QA7_NO_ACE	:= GQCGPLAM->NO_ACEITE
		QA7->QA7_NO_REJ	:= GQCGPLAM->NO_REJEITE
		QA7->QA7_NO_AMO	:= GQCGPLAM->NO_AMOSTRA
		QA7->QA7_SE_ACE	:= GQCGPLAM->SE_ACEITE
		QA7->QA7_SE_REJ	:= GQCGPLAM->SE_REJEITE
		QA7->QA7_SE_AMO	:= GQCGPLAM->SE_AMOSTRA
		MsUnLock()
		GQCGPLAM->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQCGPLAM->(dbCloseArea())
	Ferase("GQCGPLAM"+OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tipo de Plano - QQB            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QQB->(RecCount()) == 0
	aVetQQB := {}
	Aadd(aVetQQB, {"S1", "NBR5426 - S1"})
	Aadd(aVetQQB, {"S2", "NBR5426 - S2"})
	Aadd(aVetQQB, {"S3", "NBR5426 - S3"})
	Aadd(aVetQQB, {"S4", "NBR5426 - S4"})
	Aadd(aVetQQB, {"01", "NBR5426 - 01"})
	Aadd(aVetQQB, {"02", "NBR5426 - 02"})
	Aadd(aVetQQB, {"03", "NBR5426 - 03"})

	For nLoop := 1 To Len(aVetQQB)
		RecLock("QQB",.T.)
		QQB->QQB_FILIAL	:= xFilial("QQB")
		QQB->QQB_PLANO  := "NB5426"
		QQB->QQB_CODIGO	:= aVetQQB[nLoop,1]
		QQB->QQB_DESCRI	:= aVetQQB[nLoop,2]
		MsUnLock()
	Next nLoop
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Nao Conformidades - SAG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQUTTABE',,.F.)
dbCreateIndex('GQUTTABE','CODTAB+ITEM+CONT', {|| CODTAB+ITEM+CONT })
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0014) //"Atualizando N„o Conformidades..."
SAG->(dbSetOrder(1))
GQUTTABE->(dbSeek("102"))
While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "102"
	If !SAG->(dbSeek(xFilial("SAG")+Left(GQUTTABE->ITEM,TamSx3("AG_NAOCON")[1])))
		RecLock("SAG",.T.)
		SAG->AG_FILIAL	:= xFilial("SAG")
		SAG->AG_NAOCON	:= GQUTTABE->ITEM
		SAG->AG_DESCPO	:= GQUTTABE->DESCRI
		SAG->AG_CLASSE	:= Left(GQUTTABE->CONT,1)
		// Verifica se existe descricao em ingles
		nReg	:= GQUTTABE->(Recno())
		cCod	:= GQUTTABE->ITEM
		// Verifica se existe descricao em Ingles
		If GQUTTABE->(dbSeek("103"+cCod))
			SAG->AG_DESCIN	:= GQUTTABE->DESCRI
		EndIf
		MsUnLock()
		GQUTTABE->(dbGoTo(nReg))
	EndIf
	GQUTTABE->(dbSkip())
	IncProc(cNomeArq)
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Unidades de Medida - SAH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SAH->(RecCount()) == 0                                                   
	cNomeArq := OemToAnsi(STR0015) //"Atualizando Unidades de Medidas..."
	cSeq     := CriaVar("AH_UNIMED",.F.)
	GQUTTABE->(dbSeek("910"))
	While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "910"
		// Guarda em vetor os dados da Unidade de Medida
		nPos := Ascan(aVetSAH, {|x| x[1] == Left(GQUTTABE->ITEM,9)})
		If nPos == 0
			// Gera proximo numero sequencial (caracter)
			cSeq := QA_GRCOD(cSeq,TamSX3("AH_UNIMED")[1],"A",.T.)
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
		GQUTTABE->(dbSkip())
	EndDo

	ProcRegua(Len(aVetSAH))
	For nLoop := 1 to Len(aVetSAH)
		RecLock("SAH",.T.)
		SAH->AH_FILIAL	:= xFilial("SAH")
		SAH->AH_UNIMED	:= aVetSAH[nLoop,2]
		SAH->AH_UMRES	:= aVetSAH[nLoop,1]
		SAH->AH_DESCPO	:= aVetSAH[nLoop,3]
		SAH->AH_DESCIN	:= aVetSAH[nLoop,4]
		SAH->AH_DESCES	:= aVetSAH[nLoop,5]
		MsUnLock()
		IncProc(cNomeArq)
	Next nLoop
Else
	SAH->(DbSeek(xFilial("SAH")))
	While !SAH->(Eof()) .And. SAH->AH_FILIAL == xFilial("SAH")
		Aadd(aVetSAH, {SAH->AH_UMRES,SAH->AH_UNIMED,;
				SAH->AH_DESCPO,SAH->AH_DESCIN,SAH->AH_DESCES})
		SAH->(dbSkip())
	EndDo			
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Ensaios - QP1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFINTXT',,.F.)
dbCreateIndex('GQFINTXT','ENSAIO', {|| ENSAIO })
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIENSA',,.F.)
GQFIENSA->(dbGoTop())
ProcRegua(LastRec())		
cNomeArq := OemToAnsi(STR0016) //"Atualizando Ensaios..."
While !GQFIENSA->(Eof())
	QP1->(dbSetOrder(1))
	If !QP1->(DbSeek(xFilial("QP1")+GQFIENSA->ENSAIO))
		RecLock("QP1",.T.)
		QP1->QP1_FILIAL	:= xFilial("QP1")
		QP1->QP1_ENSAIO	:= GQFIENSA->ENSAIO
		QP1->QP1_DESCPO	:= GQFIENSA->DESCRI
		QP1->QP1_DESCIN	:= ''
		QP1->QP1_DESCES	:= ''
		QP1->QP1_DTCAD	:= StoD(GQFIENSA->DTCAD)
		QP1->QP1_CARTA	:= GQFIENSA->CARTA
		QP1->QP1_QTDE	:= GQFIENSA->QTDE
		QP1->QP1_NIENSR	:= " 1"
		QP1->QP1_METODO	:= GQFIENSA->METODO
		QP1->QP1_TPCART	:= Iif(GQFIENSA->CARTA== 'TXT','X','D')
		QP1->QP1_TIPO	:= 'D'
		MsUnLock()
	
		// Grava o texto do Ensaio - QA2
		If GQFINTXT->(dbSeek(GQFIENSA->ENSAIO))
			// Monta codigo para o Texto do Ensaio
			cChave := GetSxeNum("QP1","QP1_CHAVE",,2)
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSX8()
			EndDo
			// Grava a chave gerada
			RecLock("QP1",.F.)
			QP1->QP1_CHAVE := cChave
			MsUnLock()
			cEspecie	:= "QIPA020 "
			nSeq		:= 0
			While !GQFINTXT->(Eof()) .And. GQFINTXT->ENSAIO == GQFIENSA->ENSAIO
				nSeq++
				RecLock("QA2",.T.)
				QA2->QA2_FILIAL	:= xFilial("QA2")
				QA2->QA2_CHAVE	:= cChave
				QA2->QA2_ESPEC	:= cEspecie
				QA2->QA2_SEQ	:= StrZero(nSeq,3)
				QA2->QA2_TEXTO	:= GQFINTXT->TEXTO
				MsUnLock()
				GQFINTXT->(dbSkip())
			EndDo
		EndIf
	EndIf
	GQFIENSA->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQFIENSA->(dbCloseArea())
GQFINTXT->(dbCloseArea())
Ferase("GQFINTXT"+OrdBagExt())
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Recurso - SH1         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SH1->(dbSetOrder(1))
If !SH1->(dbSeek(xFilial("SH1")+'MS0001'))
	RecLock("SH1",.T.)
	SH1->H1_FILIAL := '01'
	SH1->H1_CODIGO := 'MS0001'
	SH1->H1_DESCRI := 'MS0001'
	SH1->H1_CCUSTO := 'MSCC001'
	SH1->H1_CALEND := 'MS1'
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Calendarios - SH7        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SH7->(dbSetOrder(1))
If !SH7->(dbSeek(xFilial("SH7")+'MS1'))
	RecLock("SH7",.T.)
	SH7->H7_FILIAL := xFilial("SH7")
	SH7->H7_CODIGO := 'MS1'
	SH7->H7_DESCRI := 'MS1'
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Familias de Instrumentos - QM1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGTIPO',,.F.)
GQCGTIPO->(dbGoTop())
ProcRegua(LastRec())		
cNomeArq := OemToAnsi(STR0063) //"Atualizando Fam. Instrumentos..."
While !GQCGTIPO->(Eof())
	If Subs(GQCGTIPO->CODTIPO,1,1) == "C"
		QM1->(dbSetOrder(1))
		If !QM1->(dbSeek(xFilial("QM1")+GQCGTIPO->TIPO+cQM1RvInv))
			RecLock("QM1",.T.)
			QM1->QM1_FILIAL		:= xFilial("QM1")
			QM1->QM1_TIPO		:= GQCGTIPO->TIPO
			QM1->QM1_REVTIP		:= "00"
			QM1->QM1_REVINV		:= cQM1RvInv
			QM1->QM1_DESCR		:= GQCGTIPO->DESCRI
			QM1->QM1_DATREV		:= dDataBase
			QM1->QM1_PROCAL		:= GQCGTIPO->NORMA
			QM1->QM1_PROUTI		:= GQCGTIPO->NORMAUT
			QM1->QM1_LOCAL		:= Iif(GQCGTIPO->LOCALIZA == "1","S","N")
			QM1->QM1_VALID		:= Iif(GQCGTIPO->VALID == "1","S","N")
			QM1->QM1_DISTR		:= GQCGTIPO->DISTRIB
			nI := Ascan(aVetQAA, { |x| x[1] == GQCGTIPO->RESP })
			If nI > 0
				QM1->QM1_RDISTR	:= aVetQAA[nI,2]
			EndIf
			MsUnlock()
		EndIf
	EndIf
	GQCGTIPO->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGTIPO->(dbCloseArea())

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFITI',,.F.)
dbCreateIndex('GQFIFITI','FITI+REVISAO', {|| FITI+REVISAO })
		                                        
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFIEN',,.F.)
dbCreateIndex('GQFIFIEN','FITI+REVISAO+ENSAIO', {|| FITI+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFITX',,.F.)
dbCreateIndex('GQFIFITX','FITI+REVISAO+ENSAIO', {|| FITI+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFISKIP',,.F.)
dbCreateIndex('GQFISKIP','MATERIAL', {|| MATERIAL })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFTXT',,.F.)
dbCreateIndex('GQFIFTXT','FITI+REVISAO', {|| FITI+REVISAO })

cNomeArq := OemToAnsi(STR0018) //"Atualizando Produtos..."
// Verifica a ordem definida para os ensaios: ensaio ou nivel
nPos := 0
If GQUTTABE->(dbSeek("100"+"RE_PARAM05"))
	nPos := Val(GQUTTABE->DESCRI)
EndIf

//Tabela de equivalencia do SKIPLOTE (GQFIN)
Aadd(aTabSkipLt,{"A","01",STR0021})	//"Cont.Todas"
Aadd(aTabSkipLt,{"B","02",STR0023})	//"Controla  1 a cada  2 Ord.Prod.    "
Aadd(aTabSkipLt,{"C","03",STR0024})	//"Controla  1 a cada  3 Ord.Prod.    "
Aadd(aTabSkipLt,{"D","04",STR0025})	//"Controla  1 a cada  4 Ord.Prod.    "
Aadd(aTabSkipLt,{"E","05",STR0026})	//"Controla  1 a cada  5 Ord.Prod.    "
Aadd(aTabSkipLt,{"F","06",STR0027})	//"Controla  1 a cada  7 Ord.Prod.    "
Aadd(aTabSkipLt,{"G","07",STR0028})	//"Controla  1 a cada 10 Ord.Prod.    "
Aadd(aTabSkipLt,{"H","09",STR0030})	//"Controla  1 a cada 20 Ord.Prod.    "
Aadd(aTabSkipLt,{"I","18",STR0039})	//"Controla  1 Ord.Prod. por dia      "
Aadd(aTabSkipLt,{"J","19",STR0041})	//"Controla  1 Ord.Producao por semana"
Aadd(aTabSkipLt,{"K","20",STR0043})	//"Controla  1 Ord.Producao por mes   "
Aadd(aTabSkipLt,{"L","21",STR0045})	//"Controla  1 Ord.Producao por 2 meses"
Aadd(aTabSkipLt,{"M","22",STR0047})	//"Controla  1 Ord.Producao por 3 meses"
Aadd(aTabSkipLt,{"N","23",STR0049})	//"Controla  1 Ord.Producao por 4 meses"
Aadd(aTabSkipLt,{"O","24",STR0051})	//"Controla  1 Ord.Producao por 5 meses"
Aadd(aTabSkipLt,{"P","25",STR0053})	//"Controla  1 Ord.Producao por 6 meses"
Aadd(aTabSkipLt,{"Q","27","FREE-PASS"})

GQFIFITI->(dbGoTop())
ProcRegua(LastRec())
While !GQFIFITI->(Eof())
	// Zera vetor com os ensaios do Produto/Revisao
	aVetEns := {}
	RecLock("QP6",.T.)
	QP6->QP6_FILIAL	:= xFilial("QP6")
	QP6->QP6_PRODUT	:= GQFIFITI->FITI
	QP6->QP6_REVI  	:= GQFIFITI->REVISAO
	QP6->QP6_REVINV	:= Inverte(GQFIFITI->REVISAO)
	QP6->QP6_DESCPO	:= GQFIFITI->DESCRI
	QP6->QP6_DESCIN	:= ""
	QP6->QP6_DESCES	:= ""
	QP6->QP6_TIPO	:= "PA"
	QP6->QP6_DTCAD 	:= StoD(GQFIFITI->DTCAD)
	QP6->QP6_DTINI 	:= StoD(GQFIFITI->DATAINI)
	QP6->QP6_DTDES	:= StoD(GQFIFITI->DT_DES)
	QP6->QP6_RVDES	:= GQFIFITI->REV_DES
	QP6->QP6_PTOLER	:= GQFIFITI->P_TOLER
	QP6->QP6_DOCOBR	:= GQFIFITI->DOCOBR
	QP6->QP6_CODREC	:= '01'
	If GQFISKIP->(dbSeek(GQFIFITI->FITI))
		QP6->QP6_SITPRD	:= GQFISKIP->SITUACAO
		QP6->QP6_DESSTP	:= A010DSSTP(GQFISKIP->SITUACAO)
		QP6->QP6_TMPLIM	:= GQFISKIP->TEMPOLIM
		nPos := Ascan(aTabSkipLt,{|x| x[1] == GQFISKIP->SKIPLOTE })
		If nPos <> 0
			QP6->QP6_SKPLOT	:= aTabSkipLt[nPos,2]
			QP6->QP6_DESCLT	:= aTabSkipLt[nPos,3]
		EndIf
	Else
		QP6->QP6_SITPRD	:= "C"
		QP6->QP6_DESSTP	:= STR0065 //"PRE-QUALIFICADO"
		QP6->QP6_TMPLIM	:= 1
	EndIf

	QP6->QP6_CODANT	:= GQFIFITI->CODIANT
	QP6->QP6_SHLF	:= GQFIFITI->SHELF_LIFE
	QP6->QP6_CROQUI	:= GQFIFITI->CROQUI
	
	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQFIFITI->UNIMED+" " })
	If nI > 0
		QP6->QP6_UNMED1   	:= aVetSAH[nI,2]
		QP6->QP6_DUNME1		:= QA_DESUM(aVetSAH[nI,2],.T.)
	EndIf
	
	nI := Ascan(aVetSAH, { |x| x[1] == GQFIFITI->UNIAMO+" " })
	If nI > 0
		QP6->QP6_UNAMO1   	:= aVetSAH[nI,2]
		QP6->QP6_DUNAM1		:= QA_DESUM(aVetSAH[nI,2],.T.)
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cadastro Textos do Produto		³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GQFIFTXT->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO))
		cTexto := GQFIFTXT->TEXTO
		MSMM(QP6->QP6_HISTOR,,,cTexto,1,,,"QP6","QP6_HISTOR")
	Endif
	
	MsUnLock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza no SB1							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("SB1",.T.)
	SB1->B1_FILIAL	:= xFilial("SB1")
	SB1->B1_COD		:= GQFIFITI->FITI
	SB1->B1_DESC	:= GQFIFITI->DESCRI
	SB1->B1_UM		:= QP6->QP6_UNMED1
	SB1->B1_LOCPAD	:= "01" 
	SB1->B1_TIPO	:= "PA"
	MsUnLock()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Roteiro das Operacoes QQK  	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("QQK",.T.)
	QQK->QQK_FILIAL	:= xFilial("QQK")
	QQK->QQK_CODIGO	:= '01'
	QQK->QQK_OPERAC	:= '01'
	QQK->QQK_PRODUT	:= GQFIFITI->FITI
	QQK->QQK_DESCRI	:= STR0062 //'Inspecao Final'
	QQK->QQK_TEMPAD	:=	1.00
	QQK->QQK_TPOPER	:= "1"
	QQK->QQK_OPE_OB	:= 'S'
	QQK->QQK_SEQ_OB	:= 'S'
	QQK->QQK_LAU_OB	:= 'S'
	QQK->QQK_RECURS	:= 'MS0001'
	QQK->QQK_REVIPR	:= GQFIFITI->REVISAO
	MsUnlock()

	// Identifica os ensaios do Produto/Revisao
	GQFIFIEN->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO))
	While GQFIFIEN->FITI+GQFIFIEN->REVISAO == GQFIFITI->FITI+GQFIFITI->REVISAO;
		.And. !GQFIFIEN->(Eof())
		Aadd(aVetEns, { GQFIFIEN->ENSAIO, "M" } )
		GQFIFIEN->(dbSkip())
	EndDo
	GQFIFITX->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO))
	While GQFIFITX->FITI+GQFIFITX->REVISAO == GQFIFITI->FITI+GQFIFITI->REVISAO;
		.And. !GQFIFITX->(Eof())
		Aadd(aVetEns, { GQFIFITX->ENSAIO, "T" })
		GQFIFITX->(dbSkip())
	EndDo

	aSort( aVetEns,,, {|x,y| x[1] < y[1] } )	// Ordem de ensaio

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se irah utilizar o Plano de Amostragem atraves do cadastro de Skip-Lote³
	//³ ou da especificacao de produtos                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 to Len(aVetEns)
		lGravaPL := .T.
		If aVetEns[nLoop,2] == "M"	// Ensaio Mensuravel
			If GQFIFIEN->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO+aVetEns[nLoop,1]))
				If !Empty(GQFIFIEN->PLANO)
					lGravaPL := .F.
					Exit
				EndIf
			EndIf
		Else
			If GQFIFITX->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO+aVetEns[nLoop,1]))
				If !Empty(GQFIFITX->PLANO)
					lGravaPL := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next nLoop
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os Ensaios Mensuraveis e Textos do Produto - QP7 e QP8 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 To Len(aVetEns)
		If aVetEns[nLoop,2] == "M"	// Ensaio Mensuravel
			GQFIFIEN->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO+aVetEns[nLoop,1]))
			RecLock("QP7",.T.)
			QP7->QP7_FILIAL	:= xFilial("QP7")
			QP7->QP7_PRODUT	:= GQFIFIEN->FITI
			QP7->QP7_REVI  	:= GQFIFIEN->REVISAO
			QP7->QP7_ENSAIO	:= GQFIFIEN->ENSAIO
			QP7->QP7_LABOR 	:= cLabor
			QP7->QP7_SEQLAB	:= StrZero(nLoop,2)
			QP7->QP7_CODREC	:= '01'
			QP7->QP7_OPERAC	:= '01'
			QP7->QP7_ENSOBR	:= 'S'
			QP7->QP7_CERTIF	:= 'S'
			
			// Identifica o codigo da Unidade de Medida
			nI := Ascan(aVetSAH, { |x| x[1] == GQFIFIEN->UNIMED+" " })
			QP7->QP7_UNIMED   	:= Iif(nI <> 0,aVetSAH[nI,2], "  ")

			QP7->QP7_MINMAX	:=	Iif(Val(GQFIFIEN->LIE)==999,"3",;
								Iif(Val(GQFIFIEN->LSE)==999,"2","1"))
			// Se tiver decimais com ".", passa para ","
			cNum := GQFIFIEN->NOMINAL
			QA_VerNum(@cNum)
			QP7->QP7_NOMINA	:= cNum

			cNum := GQFIFIEN->LIE
			QA_VerNum(@cNum)
			QP7->QP7_LIE   	:= cNum

			cNum := GQFIFIEN->LSE
			QA_VerNum(@cNum)
			QP7->QP7_LSE   	:= cNum

			cNum := GQFIFIEN->LIC
			QA_VerNum(@cNum)
			QP7->QP7_LIC   	:= cNum
			cNum := GQFIFIEN->LSC
			QA_VerNum(@cNum)
			QP7->QP7_LSC  	:= cNum
			QP7->QP7_METODO	:= GQFIFIEN->METODO
			MsUnlock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe plano de amostragem associado ao ensaio      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(GQFIFIEN->PLANO) .Or.lGravaPL
				If GQFISKIP->(dbSeek(GQFIFIEN->FITI))
					If !Empty(GQFISKIP->PLANOAM_1+GQFISKIP->PLANOAM_2) 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Atualiza o plano de amostragem no arquivo QQH                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock("QQH",.T.)
						QQH->QQH_FILIAL		:= xFilial("QQH")
						QQH->QQH_PRODUT		:= GQFIFIEN->FITI
						QQH->QQH_REVI		:= GQFIFIEN->REVISAO
						QQH->QQH_CODREC		:= '01'
						QQH->QQH_OPERAC		:= '01'
						QQH->QQH_ENSAIO		:= GQFIFIEN->ENSAIO
						If GQFIFIEN->PLANO == "a" .Or. (Empty(GQFIFIEN->PLANO) .And.lGravaPL)
							QQH->QQH_AMOST	:= GQFISKIP->PLANOAM_1
							QQH->QQH_NIVAMO	:= GQFISKIP->NIVEL_1
							QQH->QQH_NQA	:= GQFISKIP->NQA_1
							QQH->QQH_PLANO  := "NB5426"
							MsUnLock()
							Reclock("QP7",.F.)
							QP7->QP7_PLAMO	:= "N"
							QP7->QP7_DESPLA	:=	cTitNQA	+' '+GQFISKIP->NQA_1 		+' '+;
												cTitNivAm+' '+GQFISKIP->NIVEL_1	+' '+;
												cTitAmost+' '+GQFISKIP->PLANOAM_1
							MsUnlock()
						Else
							QQH->QQH_AMOST	:= GQFISKIP->PLANOAM_2
							QQH->QQH_NIVAMO	:= GQFISKIP->NIVEL_2
							QQH->QQH_NQA	:= GQFISKIP->NQA_2
							QQH->QQH_PLANO  := "NB5426"
							MsUnLock()
							Reclock("QP7",.F.)
							QP7->QP7_PLAMO	:= "N"
							QP7->QP7_DESPLA	:=	cTitNQA	+' '+GQFISKIP->NQA_2 		+' '+;
												cTitNivAm+' '+GQFISKIP->NIVEL_2	+' '+;
												cTitAmost+' '+GQFISKIP->PLANOAM_2
							MsUnlock()
						EndIf
					EndIf
				EndIf
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza do arquivo Familia de Instrumentos - QQ1               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(GQFIFIEN->EQUI)
				RecLock("QQ1",.T.)
				QQ1->QQ1_FILIAL		:=	xFilial("QQ1")
				QQ1->QQ1_PRODUT		:=	GQFIFIEN->FITI
				QQ1->QQ1_REVI		:=	GQFIFIEN->REVISAO
				QQ1->QQ1_OPERAC		:=	'01'
				QQ1->QQ1_ENSAIO		:=	GQFIFIEN->ENSAIO
				QQ1->QQ1_INSTR		:=	GQFIFIEN->EQUI
				QQ1->QQ1_ROTEIR		:=	'01'
				
				QM1->(dbSetOrder(1))
				If QM1->(dbSeek(xFilial("QM1")+GQFIFIEN->EQUI))
					QQ1->QQ1_DESCR		:=	QM1->QM1_DESCR
				EndIf
				MsUnlock()
			EndIf
		Else	// Ensaio Texto
			If GQFIFITX->(dbSeek(GQFIFITI->FITI+GQFIFITI->REVISAO+aVetEns[nLoop,1]))
				RecLock("QP8",.T.)
				QP8->QP8_FILIAL	:= xFilial("QP8")
				QP8->QP8_PRODUT	:= GQFIFITX->FITI
				QP8->QP8_REVI  	:= GQFIFITX->REVISAO
				QP8->QP8_ENSAIO	:= GQFIFITX->ENSAIO
				QP8->QP8_LABOR 	:= cLabor
				QP8->QP8_SEQLAB	:= StrZero(nLoop,2)
				If !Empty(GQFIFITX->TEXTO)
					QP8->QP8_TEXTO 	:= GQFIFITX->TEXTO
				Else
					QP8->QP8_TEXTO 	:= STR0066 //"Informacao gerada pelo Conversor DOS."
				EndIf
				QP8->QP8_NIVEL 	:= "  "
				QP8->QP8_METODO	:= GQFIFITX->METODO
				QP8->QP8_AM_INS	:= '2'
				QP8->QP8_CODREC	:= '01'
				QP8->QP8_OPERAC	:= '01'
				QP8->QP8_ENSOBR	:= 'S'
				QP8->QP8_CERTIF	:= 'S'
				MsUnLock()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe plano de amostragem associado ao ensaio      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(GQFIFITX->PLANO) .Or. lGravaPL
					If GQFISKIP->(dbSeek(GQFIFITX->FITI))
						If !Empty(GQFISKIP->PLANOAM_1+GQFISKIP->PLANOAM_2) 
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Atualiza o plano de amostragem no arquivo QQH                   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("QQH",.T.)
							QQH->QQH_FILIAL		:= xFilial("QQH")
							QQH->QQH_PRODUT		:= GQFIFITX->FITI
							QQH->QQH_REVI		:= GQFIFITX->REVISAO
							QQH->QQH_CODREC		:= '01'
							QQH->QQH_OPERAC		:= '01'
							QQH->QQH_ENSAIO		:= GQFIFITX->ENSAIO
							If GQFIFITX->PLANO == "a".Or. (Empty(GQFIFITX->PLANO) .And.lGravaPL)
								QQH->QQH_AMOST	:= GQFISKIP->PLANOAM_1
								QQH->QQH_NIVAMO	:= GQFISKIP->NIVEL_1
								QQH->QQH_NQA	:= GQFISKIP->NQA_1
								QQH->QQH_PLANO  := "NB5426"
								MsUnLock()
								Reclock("QP8",.F.)
								QP8->QP8_PLAMO	:= "N"
								QP8->QP8_DESPLA	:=	cTitNQA	+' '+GQFISKIP->NQA_1 		+' '+;
													cTitNivAm+' '+GQFISKIP->NIVEL_1	+' '+;
													cTitAmost+' '+GQFISKIP->PLANOAM_1
								MsUnlock()
							Else
								QQH->QQH_AMOST	:= GQFISKIP->PLANOAM_2
								QQH->QQH_NIVAMO	:= GQFISKIP->NIVEL_2
								QQH->QQH_NQA	:= GQFISKIP->NQA_2
								QQH->QQH_PLANO  := "NB5426"
								MsUnLock()
								Reclock("QP8",.F.)
								QP8->QP8_PLAMO	:= "N"
								QP8->QP8_DESPLA	:=	cTitNQA	+' '+GQFISKIP->NQA_2 		+' '+;
													cTitNivAm+' '+GQFISKIP->NIVEL_2	+' '+;
													cTitAmost+' '+GQFISKIP->PLANOAM_2
								MsUnlock()
							EndIf
						EndIf
					EndIf
				EndIf				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza do arquivo Familia de Instrumentos - QQ1               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(GQFIFITX->EQUI)
				RecLock("QQ1",.T.)
				QQ1->QQ1_FILIAL		:=	xFilial("QQ1")
				QQ1->QQ1_OPERAC		:=	'01'
				QQ1->QQ1_PRODUT		:=	GQFIFITX->FITI
				QQ1->QQ1_REVI		:=	GQFIFITX->REVISAO
				QQ1->QQ1_ENSAIO		:=	GQFIFITX->ENSAIO
				QQ1->QQ1_INSTR		:=	GQFIFITX->EQUI
				QQ1->QQ1_ROTEIR		:=	'01'
				QM1->(dbSetOrder(1))
				If QM1->(dbSeek(xFilial("QM1")+GQFIFITX->EQUI))
					QQ1->QQ1_DESCR		:=	QM1->QM1_DESCR
				EndIf
				MsUnlock()
			EndIf
		EndIf
	Next nLoop
	GQFIFITI->(dbSkip())
	Incproc(cNomeArq)
EndDo
GQFIFIEN->(dbCloseArea())
GQFIFITX->(dbCloseArea())
GQFISKIP->(dbCloseArea())
Ferase("GQFIFIEN"+OrdBagExt())
Ferase("GQFIFITX"+OrdBagExt())
Ferase("GQFISKIP"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Fatores do IQP - QPD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QPD->(RecCount()) == 0
	cCod := " "
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIFATO',,.F.)
	GQFIFATO->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0020) //"Atualizando Fatores IQP..."
	While !GQFIFATO->(Eof())
		RecLock("QPD",.T.)
		QPD->QPD_FILIAL	:= xFilial("QPD")
		QPD->QPD_CODFAT	:= GQFIFATO->CODFAT
		QPD->QPD_DESCPO	:= GQFIFATO->DESCRI
		QPD->QPD_DESCIN	:= ''
		QPD->QPD_DESCES	:= ''
		QPD->QPD_FATOR 	:= StrTran(Str(GQFIFATO->FATOR,6,2),".",",")
		If GQFIFATO->FATOR	== 1.00
			QPD->QPD_CATEG	:= "1"
			QPD->QPD_ENTINS	:= 0
		Elseif GQFIFATO->FATOR == 0.00
			QPD->QPD_CATEG	:= "3"
			
			// No. entregas a inspecionar apos laudo Reprovacao (E)
			GQUTTABE->(dbSeek("100"+"RE_PARAM86"))
			QPD->QPD_ENTINS	:= Val(GQUTTABE->DESCRI)
			
			// Guarda o codigo do ultimo fator
			cCod := GQFIFATO->CODFAT
		Else
			QPD->QPD_CATEG	:= "2"
		EndIf
		MsUnLock()
		GQFIFATO->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQFIFATO->(dbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Classes de Nao Conformidades - QEE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFITBIQ',,.F.)
dbCreateIndex('GQFITBIQ','CODTAB+SUP', {|| CODTAB+SUP })
// Classe A
If GQUTTABE->(dbSeek("100"+"RE_PARAM07"))
	QEE->(dbSetOrder(1))
	If !QEE->(dbSeek(xFilial("QEE")+"A"))
		RecLock("QEE",.T.)
		QEE->QEE_FILIAL	:= xFilial("QEE")
		QEE->QEE_CLASSE	:= "A"
		QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
		// Descricao em Ingles
		GQUTTABE->(dbSeek("100"+"RE_PARAM98"))
		QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
		// No. pontos para demerito
		GQFITBIQ->(dbSeek("3"+"A     "))
		QEE->QEE_PONTOS := Val(GQFITBIQ->FATOR)
		MsUnLock()
	EndIf
EndIf

// Classe B
If GQUTTABE->(dbSeek("100"+"RE_PARAM08"))
	QEE->(dbSetOrder(1))
	If !QEE->(dbSeek(xFilial("QEE")+"B"))
		RecLock("QEE",.T.)
		QEE->QEE_FILIAL	:= xFilial("QEE")
		QEE->QEE_CLASSE	:= "B"
		QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
		// Descricao em Ingles
		GQUTTABE->(dbSeek("100"+"RE_PARAM99"))
		QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
		// No. pontos para demerito
		GQFITBIQ->(dbSeek("3"+"B     "))
		QEE->QEE_PONTOS := Val(GQFITBIQ->FATOR)
		MsUnLock()
	EndIf
EndIf

// Classe C
If GQUTTABE->(dbSeek("100"+"RE_PARAM09"))
	QEE->(dbSetOrder(1))
	If !QEE->(dbSeek(xFilial("QEE")+"C"))
		RecLock("QEE",.T.)
		QEE->QEE_FILIAL	:= xFilial("QEE")
		QEE->QEE_CLASSE	:= "C"
		QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
		// Descricao em Ingles
		GQUTTABE->(dbSeek("100"+"RE_PARA100"))
		QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
		// No. pontos para demerito
		GQFITBIQ->(dbSeek("3"+"C     "))
		QEE->QEE_PONTOS := Val(GQFITBIQ->FATOR)
		MsUnLock()
	EndIf
EndIf

// Classe D
If GQUTTABE->(dbSeek("100"+"RE_PARAM10"))
	QEE->(dbSetOrder(1))
	If !QEE->(dbSeek(xFilial("QEE")+"D"))
		RecLock("QEE",.T.)
		QEE->QEE_FILIAL	:= xFilial("QEE")
		QEE->QEE_CLASSE	:= "D"
		QEE->QEE_DESCPO	:= GQUTTABE->DESCRI

		// Descricao em Ingles
		GQUTTABE->(dbSeek("100"+"RE_PARA101"))
		QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
		// No. pontos para demerito
		GQFITBIQ->(dbSeek("3"+"D     "))
		QEE->QEE_PONTOS := Val(GQFITBIQ->FATOR)
		MsUnLock()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a tabela de Skip-Lote - QPF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QPF->(RecCount()) == 0
	aVetSkip := {}
	Aadd(aVetSkip, {STR0021,STR0022,"1", 1    }) //"Controlar todas as Ord. de Prod.   "###"Cont.Todas"
	Aadd(aVetSkip, {STR0023,"1/2 O.P. ","1", 2    }) //"Controla  1 a cada  2 Ord.Prod.    "
	Aadd(aVetSkip, {STR0024,"1/3 O.P. ","1", 3    }) //"Controla  1 a cada  3 Ord.Prod.    "
	Aadd(aVetSkip, {STR0025,"1/4 O.P. ","1", 4    }) //"Controla  1 a cada  4 Ord.Prod.    "
	Aadd(aVetSkip, {STR0026,"1/5 O.P. ","1", 5    }) //"Controla  1 a cada  5 Ord.Prod.    "
	Aadd(aVetSkip, {STR0027,"1/7 O.P. ","1", 7    }) //"Controla  1 a cada  7 Ord.Prod.    "
	Aadd(aVetSkip, {STR0028,"1/10 O.P.","1", 10   }) //"Controla  1 a cada 10 Ord.Prod.    "
	Aadd(aVetSkip, {STR0029,"1/15 O.P.","1", 15   }) //"Controla  1 a cada 15 Ord.Prod.    "
	Aadd(aVetSkip, {STR0030,"1/20 O.P.","1", 20   }) //"Controla  1 a cada 20 Ord.Prod.    "
	Aadd(aVetSkip, {STR0031,"1/30 O.P.","1", 30   }) //"Controla  1 a cada 30 Ord.Prod.    "
	Aadd(aVetSkip, {STR0032,"1/40 O.P.","1", 40   }) //"Controla  1 a cada 40 Ord.Prod.    "
	Aadd(aVetSkip, {STR0033,"1/50 O.P.","1", 50   }) //"Controla  1 a cada 50 Ord.Prod.    "
	Aadd(aVetSkip, {STR0034,"1/60 O.P.","1", 60   }) //"Controla  1 a cada 60 Ord.Prod.    "
	Aadd(aVetSkip, {STR0035,"1/70 O.P.","1", 70   }) //"Controla  1 a cada 70 Ord.Prod.    "
	Aadd(aVetSkip, {STR0036,"1/80 O.P.","1", 80   }) //"Controla  1 a cada 80 Ord.Prod.    "
	Aadd(aVetSkip, {STR0037,"1/90 O.P.","1", 90   }) //"Controla  1 a cada 90 Ord.Prod.    "
	Aadd(aVetSkip, {STR0038,"1/100 O.P.","1", 100  }) //"Controla  1 a cada 100 Ord.Prod.   "
	Aadd(aVetSkip, {STR0039,STR0040,"2", 1    }) //"Controla  1 Ord.Prod. por dia      "###"1 / dia   "
	Aadd(aVetSkip, {STR0041,STR0042,"2", 7    }) //"Controla  1 Ord.Producao por semana"###"1 / semana"
	Aadd(aVetSkip, {STR0043,STR0044,"2", 30   }) //"Controla  1 Ord.Producao por mes   "###"1 / mes   "
	Aadd(aVetSkip, {STR0045,STR0046,"2", 60   }) //"Controla  1 Ord.Producao por 2 meses"###"1/2 meses "
	Aadd(aVetSkip, {STR0047,STR0048,"2", 90   }) //"Controla  1 Ord.Producao por 3 meses"###"1/3 meses "
	Aadd(aVetSkip, {STR0049,STR0050,"2", 120  }) //"Controla  1 Ord.Producao por 4 meses"###"1/4 meses "
	Aadd(aVetSkip, {STR0051,STR0052,"2", 150  }) //"Controla  1 Ord.Producao por 5 meses"###"1/5 meses "
	Aadd(aVetSkip, {STR0053,STR0054,"2", 180  }) //"Controla  1 Ord.Producao por 6 meses"###"1/6 meses "
	Aadd(aVetSkip, {STR0055,STR0056,"2", 365  }) //"Controla  1 Ord.Producao por ano    "###"1 / ano   "
	Aadd(aVetSkip, {"FREE-PASS                         	  ","FREE-PASS ","1", 9999 })

	For nLoop := 1 To Len(aVetSkip)
		RecLock("QPF",.T.)
		QPF->QPF_FILIAL	:= xFilial("QPF")
		QPF->QPF_SKPLOT	:= StrZero(nLoop,2)
		QPF->QPF_DESCRI	:= aVetSkip[nLoop,1]
		QPF->QPF_DESRES	:= aVetSkip[nLoop,2]
		QPF->QPF_UNSKLT	:= aVetSkip[nLoop,3]
		QPF->QPF_QTDE  	:= aVetSkip[nLoop,4]
		QPF->QPF_QTDINV	:= Inverte(StrZero(QPF->QPF_QTDE,4))
		MsUnLock()
	Next nLoop
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Classes Situacao - QPG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifica se a Situacao e' vinculada ao skip-lote 
If QPG->(RecCount()) == 0
	GQUTTABE->(dbSeek("100"+"RE_PARAM62"))
	cCod := AllTrim(GQUTTABE->DESCRI)
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQFICLAS',,.F.)
	GQFICLAS->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0057) //"Atualizando Classes Situa‡„o..."
	While !GQFICLAS->(Eof())
		RecLock("QPG",.T.)
		QPG->QPG_FILIAL	:= xFilial("QPG")
		QPG->QPG_SITU  	:= GQFICLAS->CLASSE
		QPG->QPG_NIVEL 	:= GQFICLAS->NIVEL
		QPG->QPG_NIVING	:= ''
		QPG->QPG_NIVESP	:= ''
		QPG->QPG_IQP_I 	:= GQFICLAS->IQI_I
		QPG->QPG_IQP_S 	:= GQFICLAS->IQI_S
		QPG->QPG_OBS   	:= GQFICLAS->OBS
		If cCod == "1"	// Situacao vinculada ao Skip-Lote
			QPG->QPG_CATEG := If(GQFICLAS->CLASSE == "A","1",;	// Skip-lote total
			   	   		       If(GQFICLAS->CLASSE == "B","2",;	// Skip-lote 25%
		    	    	       If(GQFICLAS->CLASSE == "C","3",;	// Sem skip-lote
														   "4")))	// Nao recebe
		Else
			QPG->QPG_CATEG := "1"	// Skip-lote total
		EndIf
		MsUnLock()
		GQFICLAS->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQFICLAS->(dbCloseArea())
EndIf
GQUTTABE->(dbCloseArea())
Ferase("GQUTTABE"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Skip-Teste Individual - QPH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFISKTE',,.F.)
GQFISKTE->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0058) //"Atualizando Skip-Teste Individual..."
While !GQFISKTE->(Eof())
	RecLock("QPH",.T.)
	QPH->QPH_FILIAL	:= xFilial("QPH")
	QPH->QPH_PRODUT	:= GQFISKTE->MATERIAL
	QPH->QPH_ENSAIO	:= GQFISKTE->ENSAIO
	QPH->QPH_SKPTES	:= GQFISKTE->SKIPTEST
	QPH->QPH_CODREC	:= '01'
	QPH->QPH_OPERAC	:= '01'
	MsUnLock()
	GQFISKTE->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQFISKTE->(dbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Ordem de Producao SC2                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cHoraMed := "00:00"
dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIENTR',,.F.)
dbCreateIndex('GQFIENTR','LOTE', {|| LOTE })
GQFIENTR->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0059) //"Atualizando Ordem de Producao..."
While !GQFIENTR->(Eof())

	If GQFIFITI->(dbSeek(GQFIENTR->MATERIAL))
		cReviSC2 := QA_UltRevEsp(GQFIENTR->MATERIAL,,.F.,,"QIP")
	EndIf           

	// Soma 1 minuto p/ nao gerar o mesmo codigo p/ as medicoes
	If Substr(cHoraMed,1,2) > "23"
		cHoraMed := "00:00"
	ElseIf Val(Right(cHoraMed,2)) == 59
		cHoraMed := StrZero(Val(Left(cHoraMed,2))+1,2)+":00"
	Else
		cHoraMed := Left(cHoraMed,3)+StrZero(Val(Right(cHoraMed,2))+1,2)
	EndIf
	// Cria chave de ligacao da Ordem de Producao
	cChvOP := GetSx8Num("SC2","C2_NUM")
	While ( GetSX8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo

	RecLock("SC2",.T.)
	SC2->C2_FILIAL	:= xFilial("SC2")
	SC2->C2_PRODUTO	:= GQFIENTR->MATERIAL
	SC2->C2_NUM		:= cChvOP
	SC2->C2_ITEM	:= '01'
	SC2->C2_SEQUEN	:= '001'
	SC2->C2_LOCAL	:= '01'
	SC2->C2_QUANT	:= Val(GQFIENTR->TAM_LOTE)
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+GQFIENTR->MATERIAL))
		SC2->C2_UM		:= SB1->B1_UM
	EndIf
	SC2->C2_DATPRI	:= StOD(GQFIENTR->DATAENTR)
	SC2->C2_DATPRF	:= StOD(GQFIENTR->DATAENTR)
	SC2->C2_EMISSAO	:= StOD(GQFIENTR->DATAENTR)
	SC2->C2_ROTEIRO	:= '01'
	SC2->C2_TPOP	:= "F" //Firme
	SC2->C2_REVI	:= cReviSC2
	SC2->C2_IDEINV	:= INVERTE(cChvOp)
	SC2->C2_VERIFI	:= 1
	SC2->C2_CHVQIP	:= GQFIENTR->LOTE+GQFIENTR->DATAENTR+GQFIENTR->MATERIAL //Serah utilizado no Cadastro de Resultados***
	MsUnLock() 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Relacionamento OP x Lote                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QPK")
	RecLock("QPK",.T.)
	QPK->QPK_FILIAL  := xFilial("QPK")
	QPK->QPK_PRODUT  := GQFIENTR->MATERIAL
	QPK->QPK_REVI    := cReviSC2
	QPK->QPK_UM      := SB1->B1_UM
	QPK->QPK_LOCAL   := '01' 
	QPK->QPK_TAMLOT  := Val(GQFIENTR->TAM_LOTE) 
	QPK->QPK_EMISSA  := StOD(GQFIENTR->DATAENTR)
	QPK->QPK_DTPROD  := StOD(GQFIENTR->DATAENTR) 
	QPK->QPK_OP      := cChvOp+"01001"
	MsUnlock()

	If !Empty(GQFIENTR->CODFAT)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo do Laboratorio                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPL",.T.)
		QPL->QPL_FILIAL	:= xFilial("QPL")
		QPL->QPL_PRODUT	:= GQFIENTR->MATERIAL
		QPL->QPL_DTENTR	:= StOD(GQFIENTR->DATAENTR)
		QPL->QPL_LABOR	:= cLabor
		QPL->QPL_OP 	:= cChvOP+"01001"
		QPL->QPL_LOTE	:= GQFIENTR->LOTE
		QPL->QPL_OPERAC	:= '01'
		QPL->QPL_DTENLA	:= Iif(!Empty(GQFIENTR->DTENTLAB),StOD(GQFIENTR->DTENTLAB),;
										StOD(GQFIENTR->DATARES))
		QPL->QPL_HRENLA	:= "00:01"
		QPL->QPL_LAUDO 	:= GQFIENTR->CODFAT
		QPL->QPL_DTLAUD	:= StOD(GQFIENTR->DATARES)
		QPL->QPL_HRLAUD	:= "23:59"
		QPL->QPL_DTVAL 	:= StOD(GQFIENTR->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQFIENTR->TAM_LOTE
		QA_VerNum(@cNum)
		QPL->QPL_TAMLOT	:= cNum
		
		cNum := GQFIENTR->QTDEREJ
		QA_VerNum(@cNum)
		QPL->QPL_QTREJ 	:= cNum
		
		QPL->QPL_JUSTLA	:= GQFIENTR->JUSTIF
		MsUnLock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo da Operacao                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPM",.T.)
		QPM->QPM_FILIAL	:= xFilial("QPM")
		QPM->QPM_PRODUT	:= GQFIENTR->MATERIAL
		QPM->QPM_DTPROD	:= StOD(GQFIENTR->DATAENTR)
		QPM->QPM_LABOR	:= cLabor
		QPM->QPM_OP 	:= cChvOP+"01001"
		QPM->QPM_LOTE	:= GQFIENTR->LOTE
		QPM->QPM_OPERAC	:= '01'
		QPM->QPM_DTENLA	:= Iif(!Empty(GQFIENTR->DTENTLAB),StOD(GQFIENTR->DTENTLAB),;
										StOD(GQFIENTR->DATARES))
		QPM->QPM_HRENLA	:= "00:01"
		QPM->QPM_LAUDO 	:= GQFIENTR->CODFAT
		QPM->QPM_DTLAUD	:= StOD(GQFIENTR->DATARES)
		QPM->QPM_HRLAUD	:= "23:59"
		
		// Se tiver decimais com ".", passa para ","
		cNum := GQFIENTR->TAM_LOTE
		QA_VerNum(@cNum)
		QPM->QPM_TAMLOT	:= cNum

		cNum := GQFIENTR->QTDEREJ
		QA_VerNum(@cNum)
		QPM->QPM_QTREJ 	:= cNum
		QPM->QPM_JUSTLA	:= GQFIENTR->JUSTIF
		MsUnLock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo Geral                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPL",.T.)
		QPL->QPL_FILIAL	:= xFilial("QPL")
		QPL->QPL_PRODUT	:= GQFIENTR->MATERIAL
		QPL->QPL_DTENTR	:= StOD(GQFIENTR->DATAENTR)
		QPL->QPL_LABOR	:= Space(06)
		QPL->QPL_OP 	:= cChvOP+"01001"
		QPL->QPL_LOTE	:= GQFIENTR->LOTE
		QPL->QPL_DTENLA	:= Iif(!Empty(GQFIENTR->DTENTLAB),StOD(GQFIENTR->DTENTLAB),;
										StOD(GQFIENTR->DATARES))
		QPL->QPL_HRENLA	:= "00:01"
		QPL->QPL_LAUDO 	:= GQFIENTR->CODFAT
		QPL->QPL_DTLAUD	:= StOD(GQFIENTR->DATARES)
		QPL->QPL_HRLAUD	:= "23:59"
		QPL->QPL_DTVAL 	:= StOD(GQFIENTR->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQFIENTR->TAM_LOTE
		QA_VerNum(@cNum)
		QPL->QPL_TAMLOT	:= cNum
		
		cNum := GQFIENTR->QTDEREJ
		QA_VerNum(@cNum)
		QPL->QPL_QTREJ 	:= cNum
		QPL->QPL_JUSTLA	:= GQFIENTR->JUSTIF
		MsUnLock()
	EndIf
	
	GQFIENTR->(dbSkip())
	IncProc(cNomeArq)
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Medicoes - QPR, QPQ, QPS, QPT e QPU ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCad1	:= CriaTrab(Nil,.F.)
IndRegua( "SC2",cCad1,"C2_FILIAL+C2_CHVQIP",,,STR0064) //"Selecionando Registros..."
dbClearIndex()

dbSelectArea("SC2")
dbSetIndex(cCad1+OrdBagExt())
dbSetOrder(1)

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIDEFE',,.F.)
dbCreateIndex('GQFIDEFE','DEFEITO', {|| DEFEITO})

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIDETX',,.F.)
dbCreateIndex('GQFIDETX','CODTXT', {|| CODTXT })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQFIMEDI',,.F.)
dbCreateIndex('GQFIMEDI','LOTE+FITI+REVISAO+DATAENTR+ENSAIO+DATAMED',;
				{|| LOTE+FITI+REVISAO+DATAENTR+ENSAIO+DATAMED })

GQFIMEDI->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0060) //"Atualizando Resultados..."
cAux     := " "
cHoraMed := "00:00"
cHoraEnt := "00:00"
While !GQFIMEDI->(Eof())
	If SC2->(dbSeek(xFilial("SC2")+GQFIMEDI->LOTE+GQFIMEDI->DATAENTR+GQFIMEDI->FITI))
		cCod := " "
		QPR->(dbSetOrder(1))
		If !QPR->(dbSeek(xFilial("QPR")+SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN))
			cCod := "S"
		EndIf
		
		// Guarda chave de medicoes p/ checar se a data se repete
		If GQFIMEDI->LOTE <> cAux
			cAux := GQFIMEDI->LOTE
			cHoraMed := cHoraEnt
		Else
			// Soma 1 minuto p/ nao gerar o mesmo codigo p/ as medicoes
			If Substr(cHoraMed,1,2) > "23"
				cHoraMed := "00:00"
			ElseIf Val(Right(cHoraMed,2)) == 59
				cHoraMed := StrZero(Val(Left(cHoraMed,2))+1,2)+":00"
			Else
				cHoraMed := Left(cHoraMed,3)+StrZero(Val(Right(cHoraMed,2))+1,2)
			EndIf
		EndIf
		
		RecLock("QPR",.T.)
		QPR->QPR_FILIAL	:= xFilial("QPR")
		QPR->QPR_PRODUT	:= GQFIMEDI->FITI
		QPR->QPR_REVI  	:= GQFIMEDI->REVISAO
		QPR->QPR_OP		:= SC2->C2_NUM+SC2->C2_ITEM+SC2->C2_SEQUEN
		QPR->QPR_LOTE	:= GQFIMEDI->LOTE
		QPR->QPR_DTENTR	:= StOD(GQFIMEDI->DATAENTR)
		QPR->QPR_LABOR 	:= cLabor
		QPR->QPR_OPERAC	:= '01'
		QPR->QPR_ENSAIO	:= GQFIMEDI->ENSAIO
		QPR->QPR_DTMEDI	:= StOD(GQFIMEDI->DATAMED)
		QPR->QPR_HRMEDI	:= cHoraMed
		QPR->QPR_AMOSTR	:= 1
		QPR->QPR_FILMAT	:= cFilAnt
		
		// Identifica o novo codigo do Ensaiador
		QAA->(dbSetOrder(6))
		If QAA->(dbSeek(Left(GQFIMEDI->ENSR,15)))
			QPR->QPR_ENSR   	:= QAA->QAA_MAT
		Else
			QPR->QPR_ENSR  	:= Space(6)
		EndIf
		QPR->QPR_RESULT	:= GQFIMEDI->RESULTADO
		QPR->QPR_MBROWS	:= cCod
		// Cria chave de ligacao da medicao com os outros arquivos
		cChvMed	:= GetSx8Num("QPR","QPR_CHAVE")
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo
		QPR->QPR_CHAVE := cChvMed
		MsUnLock()
		// Verifica a Carta do Ensaio
		QP1->(dbSetOrder(1))
		If QP1->(dbSeek(xFilial("QP1")+GQFIMEDI->ENSAIO))
			// Define a qtde. de medicoes
			If QP1->QP1_CARTA $ "XBR.XBS.XMR.HIS"
				nQtdMed	:= QP1->QP1_QTDE
			ElseIf QP1->QP1_CARTA $ "IND.NP .C  "
				nQtdMed	:= 1
			ElseIf QP1->QP1_CARTA == "U  "
				nQtdMed	:= 2
			ElseIf QP1->QP1_CARTA == "P  "
				nQtdMed	:= 3
			EndIf
			
			If QP1->QP1_CARTA <> "TXT"
				// Grava as medicoes de ensaios mensuraveis
				nSeq := 1
				For nLoop := 1 to nQtdMed
					RecLock("QPS",.T.)
					QPS->QPS_FILIAL	:= xFilial("QPS")
					QPS->QPS_CODMED	:= cChvMed
					If QP1->QP1_CARTA <> "P  "
						// Se tiver decimais com ".", passa para ","
						cNum := Subs(GQFIMEDI->MEDICOES,nSeq,7)
						QA_VerNum(@cNum)
						QPS->QPS_MEDICA := cNum
					Else
						If nLoop == 1
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQFIMEDI->MEDICOES,1,7)
							QA_VerNum(@cNum)
							QPS->QPS_MEDICA := cNum
							QPS->QPS_INDMED := "A"
						ElseIf nLoop == 2
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQFIMEDI->MEDICOES,8,7)
							QA_VerNum(@cNum)
							QPS->QPS_MEDICA := cNum
							QPS->QPS_INDMED := "P"
							If Val(Subs(GQFIMEDI->MEDICOES,15,7)) == 0
								Exit
							EndIf
						ElseIf nLoop == 3
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQFIMEDI->MEDICOES,15,7)
							QA_VerNum(@cNum)
							QPS->QPS_MEDICA := cNum
							QPS->QPS_INDMED := "N"
						EndIf
					EndIf
					MsUnLock()
					nSeq+= 7
				Next nLoop
			Else
				// Grava os valores das medicoes no QPQ (Ens. Texto)
				RecLock("QPQ",.T.)
				QPQ->QPQ_FILIAL	:= xFilial("QPQ")
				QPQ->QPQ_CODMED	:= cChvMed
				QPQ->QPQ_MEDICA	:= Left(GQFIMEDI->MEDICOES,50)
				MsUnLock()
			EndIf
		EndIf
		// Grava as Nao Conformidades
		If !Empty(GQFIMEDI->CODDEF)
			If GQFIDEFE->(dbSeek(GQFIMEDI->CODDEF))
				While GQFIDEFE->CODDEF == GQFIMEDI->CODDEF .And. !GQFIDEFE->(Eof())
					RecLock("QPU",.T.)
					QPU->QPU_FILIAL	:= xFilial("QPU")
					QPU->QPU_CODMED	:= cChvMed
					QPU->QPU_NAOCON	:= GQFIDEFE->DEFEITO
					QPU->QPU_NUMNC 	:= GQFIDEFE->NUMDEF
					QPU->QPU_CLASSE	:= GQFIDEFE->CLASSE
					QPU->QPU_DEMIQI	:= GQFIDEFE->DEMERITO
					MsUnLock()
					
					// Grava as Cronicas das Nao Conformidades
					If !Empty(GQFIDEFE->CODTXT)
						If GQFIDETX->(dbSeek(GQFIDEFE->CODTXT))
							cEspecie:= "QIPA210C"
							cChvCro := GetSxeNum("QPU","QPU_CHAVE",,3)
							While ( GetSX8Len() > nSaveSx8 )
								ConfirmSX8()
							EndDo
							// Grava a chave gerada
							RecLock("QPU",.F.)
							QPU->QPU_CHAVE := cChvCro
							MsUnLock()
							
							nSeq		:= 0
							While GQFIDETX->CODTXT == GQFIDEFE->CODTXT .And. !GQFIDETX->(Eof())
								nSeq++
								RecLock("QA2",.T.)
								QA2->QA2_FILIAL	:= xFilial("QA2")
								QA2->QA2_CHAVE 	:= cChvCro
								QA2->QA2_ESPEC 	:= cEspecie
								QA2->QA2_SEQ   	:= StrZero(nSeq,3)
								QA2->QA2_TEXTO 	:= GQFIDETX->TEXTO
								MsUnLock()
								GQFIDETX->(dbSkip())
							EndDo
						EndIf
					EndIf
					GQFIDEFE->(dbSkip())
				EndDo
			EndIf
		EndIf
		
		// Grava os Instrumentos - QPT
		For nLoop := 1 To 3
			cCodIns := "GQFIMEDI->EQUI"
			If nLoop > 1
				cCodIns+= Str(nLoop,1)
			EndIf
			If !Empty(&cCodIns)
				RecLock("QPT",.T.)
				QPT->QPT_FILIAL   := xFilial("QPT")
				QPT->QPT_CODMED   := cChvMed
				QPT->QPT_INSTR    := &cCodIns
				MsUnLock()
			EndIf
		Next nLoop
	EndIf
	GQFIMEDI->(dbSkip())
	IncProc(cNomeArq)
EndDo
QAA->(dbSetOrder(1))
GQFIMEDI->(dbCloseArea())
GQFIDEFE->(dbCloseArea())
GQFIDETX->(dbCloseArea())
Ferase("GQFIMEDI"+OrdBagExt())
Ferase("GQFIDEFE"+OrdBagExt())
Ferase("GQFIDETX"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo referente a Ordem de Producao                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GQFIENTR->(dbCloseArea())
Ferase("GQFIENTR"+OrdBagExt())
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ExclSX2   ³ Autor ³ Wanderley Goncalves   ³ Data ³11/10/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Abre SX2 exclusivo           								  ³±±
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
Static Function ExclSX2()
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
	dbUseArea( .T.,,cArqSX2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
	While !Used()
		dbUseArea( .T.,,cArqSx2, "SX2", If(.F. .OR. .T., !.T., NIL), .F. )
		If Used()
			Exit
		EndIf
		dbUseArea(.T.,,("SX2"+SM0->M0_CODIGO+"0"),"SX2",If(.F. .OR. .T., !.F., NIL), .F. )
		MessageDlg(STR0061 ,,3) //"A convers†o da base de dever  ser executada em modo exclusivo"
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
±±³Fun‡„o	 ³QPM060Num ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tira pontos, barra e tracos do numero passado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero a ser editado   						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpC2: Numero sem a picture     							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M060CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QPM060Num(cValor)
Local cRet	:= ""
Local nI		:= 0

For nI := 1 To Len(cValor)
	If Asc(Subs(cValor,nI,1)) >= 48 .And. Asc(Subs(cValor,nI,1)) <= 57
		cRet := cRet + Subs(cValor,nI,1)
	EndIf
Next
Return(cRet)
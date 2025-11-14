#INCLUDE "QIPM040.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QIPM040  ³ Autor ³ Marcelo Pimentel      ³ Data ³18/6/2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base dados do GQPRO para o SIGAQIP              ³±±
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
Function QIPM040()
Local oDlg
Local nOpcA   := 0
Local lRet	  := .T.
Local cDirExe := GetModuleFileName(GetInstance()) // Retorna diretorio do executavel

Private cDatHora    := DtoC(dDataBase)+" "+Time()
Private __UpDate101 := .T.                        //Variavel utilizada no Atualizador da versao 10

cDirExe	:= Substr(cDirExe,1,Rat("\",cDirExe)) 

//Verifica se a Integridade esta ligada
If QaCheckFK()
	Return(NIL)
EndIf	

If  GetPvProfString("SIGAQIP_PRO","CONVERSOR","N",cDirExe+"QUALITY.INI") == "S"
	MessageDlg(STR0001) //"A conversão da Base de Dados já foi efetuada."
	lRet := .F.
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 = Laboratorio para Importacao da Base de Dados      ³
	//³ mv_par02 = Diretorio para Importacao dos Dados               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QPM040",.T.)
	DEFINE MSDIALOG oDlg FROM  96,9 TO 310,592 TITLE OemToAnsi(STR0002) PIXEL //"Convers„o"
	@ 18,  6 TO 66, 287 LABEL OemToAnsi(STR0003) OF oDlg  PIXEL //"Status"
	@ 29, 15 SAY OemToAnsi(STR0004) SIZE 268, 30 OF oDlg PIXEL //"Esta rotina permite a importa‡„o dos dados da vers„o DOS do Siga, Quality compatibilizando todos os campos com a vers„o Windows."
	DEFINE SBUTTON FROM 80, 193 TYPE 5 ACTION pergunte("QPM040",.T.)	ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1)	ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 253 TYPE 2 ACTION (oDlg:End())				ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTERED
	If nOpca == 1
		If QA040NoArq(mv_par02)
			//Importa os dados da Base de Dados Celerina
	        Processa({|lEnd|QA040Proc(@lEnd,mv_par02)},STR0005) //"Importacao dos Dados "
	        
 			//Compatibiliza os dados para a versao 8.11
   			Processa({|lEnd|QipUpDat()},STR0067) //"Compatibilizando os dados para a versao 8.11"
	        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Flag de Importacao dos dados           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			WritePPros("SIGAQIP_PRO","CONVERSOR","S",cDirExe+"QUALITY.INI")
		EndIf
	EndIf
EndIf
Return(Nil)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QA040DIR  ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Escolha de arquivos           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QIPM040													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA040Dir(cDirect)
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
±±³Fun‡„o	 ³QA040NOARQ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Informa numero total de arquivos	   					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ MA040Tela												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA040NoArq(cDir)
Local lRet := .t.
Local nI   := 0
Local aArq	:= {	'GQPRFITE','GQPREQUI','GQCGDEPA','GQPRSKTE','GQPRGRFI',;
					'GQPRENSA','GQPRENNC','GQPRENTX','GQCGPROC','GQUTTABE',;
					'GQPRFIEN','GQPRFIET','GQCGCLFO','GQPRENCL','GQPRLOTE',;
					'GQPRTBIQ','GQCGUSUA','GQCGCARG','GQPRDEFE','GQPRCDLT',;
					'GQPRCOAM','GQPRPLAM','GQPRMEDI','GQPRCLAS','GQPRFATO',;
					'GQPRTABE','GQCAINST','GQPRSKIP','GQPRNORM','GQPRCDLT' }
					
cDir 		:= Alltrim(cDir)
If SubStr(cDir,Len(cDir),1) # "\"
	cDir := cDir + "\"
EndIf
For nI := 1 To Len(aArq)
	If File(cDir+aArq[nI]+".DBF")
		dbUseArea(.T.,"DBFCDXADS",cDir+aArq[nI],,.F.,.F.)
		If NetErr()
			MsgStop(OemToAnsi(STR0062)+cDir+aArq[nI]+".DBF"+OemToAnsi(STR0063),OemToAnsi(STR0064)) // "O arquivo " ### " ja esta sendo utilizado, nao sera possivel realizar a conversao." ### "Atencao"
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
±±³Fun‡„o    ³ QA040PROC³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base de dados do GQPRO.EXE para o SIGAQIP.EXE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Diretorio onde estao os arquivos do GQPRO          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIPM040                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA040Proc(lEnd,cDir)
Local cCod		:= ''
Local nReg		:= 0
Local nSeq		:= 0
Local cSeq		:= ''
Local cChave	:= ' '
Local cEspecie	:= ' '
Local nI		:= 0
Local nCount	:= 0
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
Local aVetQPK	:= {}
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
Local lIntGPE	:= If(GetMv("MV_QGINT",.F.,"N") == "S",.T.,.F.)
Local nSaveSX8 := GetSX8Len()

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
		QAA->QAA_NOME   	:= GQCGUSUA->USUARIO
		QAA->QAA_CC     	:= GQCGUSUA->DEPTO
		
		// Identifica o novo codigo do Cargo/Funcao
		nI := Ascan(aVetQAC, { |x| x[1] == GQCGUSUA->CARGO })
		If nI <> 0
			QAA->QAA_CODFUNC	:= aVetQAC[nI,2]
		Else
			QAA->QAA_CODFUNC	:= "    "
		EndIf
		QAA->QAA_INICIO		:= dDataBase
		QAA->QAA_APELID		:= GQCGUSUA->NOMEGUERRA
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
	SA1->A1_CEP			:= QPM040Num(GQCGCLFO->CEP)
	SA1->A1_CGC			:= QPM040Num(GQCGCLFO->CGC)
	SA1->A1_CXPOSTA	    := " "
	SA1->A1_TEL    	    := GQCGCLFO->FONE
	SA1->A1_TELEX	 	:= QPM040Num(GQCGCLFO->TELEX)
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
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRENCL',,.F.)
GQPRENCL->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0011) //"Atualizando Amarracao Produto x Cliente..."
QQ7->(dbSetOrder(1))
While !GQPRENCL->(Eof())
	// Identifica o novo codigo do Cliente
	nPos := Ascan(aVetSA1, {|x| x[1] == GQPRENCL->CLIENTE })
	If nPos == 0       
		GQPRENCL->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(aVetSA1[nPos,2]),TamSX3("A1_COD")[1])
	EndIf

	If !QQ7->(dbSeek(xFilial("QQ7")+GQPRENCL->FITEQ+cCodFor))
		RecLock("QQ7",.T.)
		QQ7->QQ7_FILIAL	:= xFilial("QQ7")
		QQ7->QQ7_CLIENT	:= cCodFor
		QQ7->QQ7_PRODUT	:= GQPRENCL->FITEQ
		QQ7->QQ7_LOJA	:= '01'
		QQ7->QQ7_LABOR	:= cLabor
		QQ7->QQ7_ENSAIO	:= GQPRENCL->ENSAIO
		QQ7->QQ7_CODREC	:= '01'
		QQ7->QQ7_OPERAC	:= '01'

		If cChaveQQ7 <> GQPRENCL->FITEQ+cCodFor+'01'
			lFirst		:= .T.
			cChaveQQ7	:= GQPRENCL->FITEQ+cCodFor+'01'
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
	GQPRENCL->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRENCL->(dbCloseArea())
Ferase("GQPRENCL"+OrdBagExt())
QQ7->(dbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela de Codigos Internos - QA4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCODI',,.F.)
dbCreateIndex('GQCGCODI','CODTAB', {|| CODTAB })
QA4->(dbSetOrder(1))
// Certificado Qualidade
If GQCGCODI->(dbSeek("PRC"))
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Procedimentos - QA5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRNORM',,.F.)
dbCreateIndex('GQPRNORM','NORMA', {|| NORMA })
GQPRNORM->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0065) //"Atualizando Procedimentos..."
While !GQPRNORM->(Eof())
	RecLock("QA5",.T.)
	QA5->QA5_FILIAL     := xFilial("QA5")
	QA5->QA5_CODTAB     := "P"
	QA5->QA5_NORMA      := GQPRNORM->NORMA
	QA5->QA5_REVPRO     := "00"
	QA5->QA5_REVINV     := Inverte("00")
	QA5->QA5_DESCRI     := GQPRNORM->NOTA
	QA5->QA5_EMIT       := GQPRNORM->EMIT
	QA5->QA5_CADR       := GQPRNORM->EMIT
	QA5->QA5_DATA       := CTOD(GQPRNORM->DATA)
	MsUnLock()
	GQPRNORM->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRNORM->(dbCloseArea())
Ferase("GQPRNORM"+OrdBagExt())
QA5->(dbSetOrder(1))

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
//³ Atualiza o cadastro de Lead-Time - QQA    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRCDLT',,.F.)
dbCreateIndex('GQPRCDLT','COD_LEAD', {|| COD_LEAD })
GQPRCDLT->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0066) //"Atualizando Lead-Time..."
While !GQPRCDLT->(Eof())
	RecLock("QQA",.T.)
	QQA->QQA_FILIAL		:= xFilial("QQA")
	QQA->QQA_CODIGO     := GQPRCDLT->COD_LEAD
	QQA->QQA_DESCRI     := GQPRCDLT->DESCRI
	MsUnLock()
	GQPRCDLT->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRCDLT->(dbCloseArea())
Ferase("GQPRCDLT"+OrdBagExt())
QQA->(dbSetOrder(1))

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
GQUTTABE->(dbSeek("202"))
While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "202"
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
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRENTX',,.F.)
dbCreateIndex('GQPRENTX','ENSAIO', {|| ENSAIO })
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRENSA',,.F.)
GQPRENSA->(dbGoTop())
ProcRegua(LastRec())		
cNomeArq := OemToAnsi(STR0016) //"Atualizando Ensaios..."
While !GQPRENSA->(Eof())
	QP1->(dbSetOrder(1))
	If !QP1->(DbSeek(xFilial("QP1")+GQPRENSA->ENSAIO))
		RecLock("QP1",.T.)
		QP1->QP1_FILIAL	:= xFilial("QP1")
		QP1->QP1_ENSAIO	:= GQPRENSA->ENSAIO
		QP1->QP1_DESCPO	:= GQPRENSA->DESCRI
		QP1->QP1_DESCIN	:= GQPRENSA->DESING
		QP1->QP1_DESCES	:= GQPRENSA->DESESP
		QP1->QP1_DTCAD	:= CtoD(GQPRENSA->DATA)
		QP1->QP1_CARTA	:= GQPRENSA->CARTA
		QP1->QP1_QTDE	:= GQPRENSA->QTDE
		QP1->QP1_NIENSR	:= " 1"
		QP1->QP1_METODO	:= GQPRENSA->METODO
		QP1->QP1_TPCART	:= Iif(GQPRENSA->CARTA== 'TXT','X','D')
		QP1->QP1_TIPO	:= 'D'
		MsUnLock()

		// Grava o texto do Ensaio - QA2
		If GQPRENTX->(dbSeek(GQPRENSA->ENSAIO))
			// Monta codigo para o Texto do Ensaio
			cChave	:= QA_CvKey(xFilial("QP1")+GQPRENSA->ENSAIO,"QP1",2)
			// Grava a chave gerada
			RecLock("QP1",.F.)
			QP1->QP1_CHAVE := cChave
			MsUnLock()
	
			cEspecie	:= "QIPA020 "
			nSeq		:= 0
			While !GQPRENTX->(Eof()) .And. GQPRENTX->ENSAIO == GQPRENSA->ENSAIO
				nSeq++
				RecLock("QA2",.T.)
				QA2->QA2_FILIAL	:= xFilial("QA2")
				QA2->QA2_CHAVE	:= cChave
				QA2->QA2_ESPEC	:= cEspecie
				QA2->QA2_SEQ	:= StrZero(nSeq,3)
				QA2->QA2_TEXTO	:= GQPRENTX->TEXTO
				MsUnLock()
				GQPRENTX->(dbSkip())
			EndDo
		EndIf
	EndIf
	GQPRENSA->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRENSA->(dbCloseArea())
GQPRENTX->(dbCloseArea())
Ferase("GQPRENTX"+OrdBagExt())
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de NCs dos Ensaios - QP2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRENNC',,.F.)
GQPRENNC->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0017) //"Atualizando NC's dos Ensaios..."
While !GQPRENNC->(Eof())
	RecLock("QP2",.T.)
	QP2->QP2_FILIAL := xFilial("QP2")
	QP2->QP2_ENSAIO := GQPRENNC->ENSAIO
	QP2->QP2_NAOCON := GQPRENNC->NC
	QP2->QP2_CLASSE := GQPRENNC->CLASSE
	MsUnLock()
	GQPRENNC->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRENNC->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Equipes Follow-up - QP4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QP4->(dbSetOrder(1))
GQUTTABE->(dbSeek("110"))
While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "110"
	If !QP4->(dbSeek(xFilial("QP4")+Left(GQUTTABE->ITEM,TamSX3("QP4_EQUIPE")[1])))
		RecLock("QP4",.T.)
		QP4->QP4_FILIAL	:= xFilial("QP4")
		QP4->QP4_EQUIPE	:= GQUTTABE->ITEM
		QP4->QP4_DESCRI	:= GQUTTABE->DESCRI
		MsUnLock()
	EndIf
	GQUTTABE->(dbSkip())
EndDo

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Especif. Produtos  - QP6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRFITE',,.F.)
dbCreateIndex('GQPRFITE','FITEQ+REVISAO', {|| FITEQ+REVISAO })
		                                        
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRFLGE',,.F.)
dbCreateIndex('GQPRFLGE','CODI', {|| CODI })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRTABE',,.F.)
dbCreateIndex('GQPRTABE','CODEL', {|| CODEL })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRFIEN',,.F.)
dbCreateIndex('GQPRFIEN','FITEQ+REVISAO+ENSAIO', {|| FITEQ+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRFIET',,.F.)
dbCreateIndex('GQPRFIET','FITEQ+REVISAO+ENSAIO', {|| FITEQ+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCAINST',,.F.)
dbCreateIndex('GQCAINST','INSTR+TIPO', {|| INSTR+TIPO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRSKIP',,.F.)
dbCreateIndex('GQPRSKIP','FITEQ', {|| FITEQ })

cNomeArq := OemToAnsi(STR0018) //"Atualizando Produtos..."
// Verifica a ordem definida para os ensaios: ensaio ou nivel
nPos := 0
If GQUTTABE->(dbSeek("100"+"RE_PARAM05"))
	nPos := Val(GQUTTABE->DESCRI)
EndIf

GQPRFITE->(dbGoTop())
ProcRegua(LastRec())
While !GQPRFITE->(Eof())
	// Zera vetor com os ensaios do Produto/Revisao
	aVetEns := {}
	RecLock("QP6",.T.)
	QP6->QP6_FILIAL	:= xFilial("QP6")
	QP6->QP6_PRODUT	:= GQPRFITE->FITEQ
	QP6->QP6_REVI  	:= GQPRFITE->REVISAO
	QP6->QP6_REVINV	:= Inverte(GQPRFITE->REVISAO)
	QP6->QP6_DESCPO	:= GQPRFITE->DESCRI
	QP6->QP6_DESCIN	:= ""
	QP6->QP6_DESCES	:= ""
	QP6->QP6_TIPO	:= "PA"
	QP6->QP6_DTCAD 	:= GQPRFITE->DT_CAD
	QP6->QP6_DTINI 	:= StoD(GQPRFITE->DATAINI)
	QP6->QP6_DTDES	:= StoD(GQPRFITE->DATADES)
	QP6->QP6_RVDES	:= GQPRFITE->REVIDES
	QP6->QP6_PTOLER	:= GQPRFITE->P_TOLER
	QP6->QP6_CODREC	:= '01'
	
	If GQPRSKIP->(dbSeek(GQPRFITE->FITEQ))
		QP6->QP6_UNMED1	:= GQPRSKIP->UNIMED
		QP6->QP6_UNAMO1	:= GQPRSKIP->UNIAMO
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Roteiro das Operacoes QQK  	   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	GQPRFLGE->(dbSeek(GQPRFITE->FLUXOFAM))
	While GQPRFLGE->CODI == GQPRFITE->FLUXOFAM .And. !GQPRFLGE->(Eof())
		RecLock("QQK",.T.)
		QQK->QQK_FILIAL	:= xFilial("QQK")
		QQK->QQK_CODIGO	:= '01'
		QQK->QQK_OPERAC	:= Substr(GQPRFLGE->SEQU,2,2)
		QQK->QQK_PRODUTO	:= GQPRFITE->FITEQ
		If GQPRTABE->(dbSeek(GQPRFLGE->PONC))
			QQK->QQK_DESCRI := GQPRTABE->DESCRI
		EndIf
		QQK->QQK_TEMPAD	 := 1.00
		QQK->QQK_TPOPER	 := "1"
		QQK->QQK_OPE_OB	 := 'S'
		QQK->QQK_SEQ_OB	 := 'S'
		QQK->QQK_LAU_OBR := 'S'
		QQK->QQK_RECURSO := 'MS0001'
		QQK->QQK_REVIPRD := GQPRFITE->REVISAO
		MsUnlock()
		GQPRFLGE->(dbSkip())
	EndDo

	// Identifica os ensaios do Produto/Revisao
	GQPRFIEN->(dbSeek(GQPRFITE->FITEQ+GQPRFITE->REVISAO))
	While GQPRFIEN->FITEQ+GQPRFIEN->REVISAO == GQPRFITE->FITEQ+GQPRFITE->REVISAO;
		.And. !GQPRFIEN->(Eof())
		Aadd(aVetEns, { GQPRFIEN->ENSAIO, "M" } )
		GQPRFIEN->(dbSkip())
	EndDo
	GQPRFIET->(dbSeek(GQPRFITE->FITEQ+GQPRFITE->REVISAO))
	While GQPRFIET->FITEQ+GQPRFIET->REVISAO == GQPRFITE->FITEQ+GQPRFITE->REVISAO;
		.And. !GQPRFIET->(Eof())
		Aadd(aVetEns, { GQPRFIET->ENSAIO, "T" })
		GQPRFIET->(dbSkip())
	EndDo

	aSort( aVetEns,,, {|x,y| x[1] < y[1] } )	// Ordem de ensaio
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os Ensaios Mensuraveis e Textos do Produto - QP7 e QP8 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 To Len(aVetEns)
		If aVetEns[nLoop,2] == "M"	// Ensaio Mensuravel
			GQPRFIEN->(dbSeek(GQPRFITE->FITEQ+GQPRFITE->REVISAO+aVetEns[nLoop,1]))
			RecLock("QP7",.T.)
			QP7->QP7_FILIAL	:= xFilial("QP7")
			QP7->QP7_PRODUT	:= GQPRFIEN->FITEQ
			QP7->QP7_REVI  	:= GQPRFIEN->REVISAO
			QP7->QP7_ENSAIO	:= GQPRFIEN->ENSAIO
			QP7->QP7_LABOR 	:= cLabor
			QP7->QP7_SEQLAB	:= StrZero(nLoop,2)
			QP7->QP7_CODREC	:= '01'
			QP7->QP7_OPERAC	:= Substr(GQPRFIEN->SEQU,2,2)
			QP7->QP7_ENSOBR	:= 'S'
			QP7->QP7_CERTIF	:= 'S'

			// Identifica o codigo da Unidade de Medida
			nI := Ascan(aVetSAH, { |x| x[1] == GQPRFIEN->UNIMED+" " })
			QP7->QP7_UNIMED   	:= Iif(nI <> 0,aVetSAH[nI,2], "  ")

			QP7->QP7_MINMAX	:=	Iif(Val(GQPRFIEN->LIE)==999,"3",;
								Iif(Val(GQPRFIEN->LSE)==999,"2","1"))
			// Se tiver decimais com ".", passa para ","
			cNum := GQPRFIEN->NOMINAL
			QA_VerNum(@cNum)
			QP7->QP7_NOMINA	:= cNum

			cNum := GQPRFIEN->LIE
			QA_VerNum(@cNum)
			QP7->QP7_LIE   	:= cNum

			cNum := GQPRFIEN->LSE
			QA_VerNum(@cNum)
			QP7->QP7_LSE   	:= cNum

			cNum := GQPRFIEN->LIC
			QA_VerNum(@cNum)
			QP7->QP7_LIC   	:= cNum

			cNum := GQPRFIEN->LSC
			QA_VerNum(@cNum)
			QP7->QP7_LSC  	:= cNum
			QP7->QP7_NIVEL 	:= "  "
			QP7->QP7_METODO	:= GQPRFIEN->METODO
			MsUnLock()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza do arquivo Familia de Instrumentos - QQ1               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("QQ1",.T.)
			QQ1->QQ1_FILIAL		:=	xFilial("QQ1")
			QQ1->QQ1_PRODUT		:=	GQPRFIEN->FITEQ
			QQ1->QQ1_REVI		:= GQPRFIEN->REVISAO
			QQ1->QQ1_OPERAC		:= Substr(GQPRFIEN->SEQU,2,2)
			QQ1->QQ1_ENSAIO		:= GQPRFIEN->ENSAIO
			If GQCAINST->(dbSeek(GQPRFIEN->TIPO_INS))
				QQ1->QQ1_INSTR		:= GQCAINST->TIPO
			EndIf
			MsUnlock()			
		Else	// Ensaio Texto
			If GQPRFIET->(dbSeek(GQPRFITE->FITEQ+GQPRFITE->REVISAO+aVetEns[nLoop,1]))
				RecLock("QP8",.T.)
				QP8->QP8_FILIAL	:= xFilial("QP8")
				QP8->QP8_PRODUT	:= GQPRFIET->FITEQ
				QP8->QP8_REVI  	:= GQPRFIET->REVISAO
				QP8->QP8_ENSAIO	:= GQPRFIET->ENSAIO
				QP8->QP8_LABOR 	:= cLabor
				QP8->QP8_SEQLAB	:= StrZero(nLoop,2)
				QP8->QP8_TEXTO 	:= GQPRFIET->TEXTO
				QP8->QP8_NIVEL 	:= "  "
				QP8->QP8_METODO	:= GQPRFIET->METODO
				QP8->QP8_AM_INS	:= '2'
				QP8->QP8_CODREC	:= '01'
				QP8->QP8_OPERAC	:= Substr(GQPRFIET->SEQU,2,2)
				QP8->QP8_ENSOBR	:= 'S'
				QP8->QP8_CERTIF	:= 'S'
				MsUnLock()
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza do arquivo Familia de Instrumentos - QQ1               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("QQ1",.T.)
			QQ1->QQ1_FILIAL		:=	xFilial("QQ1")
			QQ1->QQ1_PRODUT		:=	GQPRFIET->FITEQ
			QQ1->QQ1_REVI		:= GQPRFIET->REVISAO
			QQ1->QQ1_OPERAC		:= Substr(GQPRFIET->SEQU,2,2)
			QQ1->QQ1_ENSAIO		:= GQPRFIET->ENSAIO
			If GQCAINST->(dbSeek(GQPRFIET->TIPO_INS))
				QQ1->QQ1_INSTR		:= GQCAINST->TIPO
			EndIf
			MsUnlock()
		EndIf
	Next nLoop
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza no SB1							   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB1->(dbSetOrder(1))
	If !SB1->(dbSeek(xFilial("SB1")+QP6->QP6_PRODUT))
		// Inclui no SB1 os campos obrigatorios
		RecLock("SB1",.T.)
		SB1->B1_FILIAL	:= xFilial("SB1")
		SB1->B1_COD		:= QP6->QP6_PRODUT
		SB1->B1_DESC	:= Left(QP6->QP6_DESCPO,TamSX3("B1_DESC")[1])
		SB1->B1_UM		:= QP6->QP6_UNMED1
		SB1->B1_LOCPAD	:= "01" 
		SB1->B1_TIPO	:= "PA"
	Else
		// Verifica se alterou a Unidade de Medida e se já é vigente
		If SB1->B1_UM <> QP6->QP6_UNMED1 .And. QP6->QP6_DTINI >= dDataBase
			RecLock("SB1",.F.)
			SB1->B1_UM		:= QP6->QP6_UNMED1
			MsUnlock()
		EndIf
	EndIf
	
	MsUnLock()
	GQPRFITE->(dbSkip())
	Incproc(cNomeArq)
EndDo
GQPRFIEN->(dbCloseArea())
GQPRFIET->(dbCloseArea())
GQPRFLGE->(dbCloseArea())
Ferase("GQPRFIEN"+OrdBagExt())
Ferase("GQPRFIET"+OrdBagExt())
Ferase("GQPRFLGE"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Amarr. Grupo Produtos X Produto - QPA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRGRFI',,.F.)
GQPRGRFI->(dbGoTop())
procRegua(LastRec())
cNomeArq := OemToAnsi(STR0019) //"Atualizando Amarra‡„o Grupo X Produto..."
While !GQPRGRFI->(Eof())

	If !QP3->(DbSeek(xFilial("QP3")+GQPRGRFI->GRUPOFIT))
		RecLock("QP3",.T.)
		QP3->QP3_FILIAL := xFilial("QP3")
		QP3->QP3_GRUPO  := GQPRGRFI->GRUPOFIT
		MsUnlock()
	EndIf

	RecLock("QPA",.T.)
	QPA->QPA_FILIAL	:= xFilial("QPA")
	QPA->QPA_GRUPO 	:= GQPRGRFI->GRUPOFIT
	QPA->QPA_PRODUT	:= GQPRGRFI->FITEQ
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+GQPRGRFI->FITEQ))
		QPA->QPA_TIPO	:= SB1->B1_TIPO
	EndIf
	MsUnLock()
	GQPRGRFI->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRGRFI->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Fatores do IQP - QPD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QPD->(RecCount()) == 0
	cCod := " "
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRFATO',,.F.)
	GQPRFATO->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0020) //"Atualizando Fatores IQP..."
	While !GQPRFATO->(Eof())
		RecLock("QPD",.T.)
		QPD->QPD_FILIAL	:= xFilial("QPD")
		QPD->QPD_CODFAT	:= GQPRFATO->CODFAT
		QPD->QPD_DESCPO	:= GQPRFATO->DESCRI
		QPD->QPD_DESCIN	:= ''
		QPD->QPD_DESCES	:= ''
		QPD->QPD_FATOR 	:= StrTran(Str(GQPRFATO->FATOR,6,2),".",",")
		If GQPRFATO->FATOR	== 1.00
			QPD->QPD_CATEG	:= "1"
			QPD->QPD_ENTINS	:= 0
		Elseif GQPRFATO->FATOR == 0.00
			QPD->QPD_CATEG	:= "3"
			
			// No. entregas a inspecionar apos laudo Reprovacao (E)
			GQUTTABE->(dbSeek("100"+"RE_PARAM86"))
			QPD->QPD_ENTINS	:= Val(GQUTTABE->DESCRI)
			
			// Guarda o codigo do ultimo fator
			cCod := GQPRFATO->CODFAT
		Else
			QPD->QPD_CATEG	:= "2"
		EndIf
		MsUnLock()
		GQPRFATO->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQPRFATO->(dbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Classes de Nao Conformidades - QEE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRTBIQ',,.F.)
dbCreateIndex('GQPRTBIQ','CODTAB+SUP', {|| CODTAB+SUP })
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
		GQPRTBIQ->(dbSeek("3"+"A     "))
		QEE->QEE_PONTOS := Val(GQPRTBIQ->FATOR)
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
		GQPRTBIQ->(dbSeek("3"+"B     "))
		QEE->QEE_PONTOS := Val(GQPRTBIQ->FATOR)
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
		GQPRTBIQ->(dbSeek("3"+"C     "))
		QEE->QEE_PONTOS := Val(GQPRTBIQ->FATOR)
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
		GQPRTBIQ->(dbSeek("3"+"D     "))
		QEE->QEE_PONTOS := Val(GQPRTBIQ->FATOR)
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
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRCLAS',,.F.)
	GQPRCLAS->(dbGoTop())
	ProcRegua(LastRec())
	cNomeArq := OemToAnsi(STR0057) //"Atualizando Classes Situa‡„o..."
	While !GQPRCLAS->(Eof())
		RecLock("QPG",.T.)
		QPG->QPG_FILIAL	:= xFilial("QPG")
		QPG->QPG_SITU  	:= GQPRCLAS->CLASSE
		QPG->QPG_NIVEL 	:= GQPRCLAS->NIVEL
		QPG->QPG_NIVING	:= ''
		QPG->QPG_NIVESP	:= ''
		QPG->QPG_IQP_I 	:= GQPRCLAS->IND_INF
		QPG->QPG_IQP_S 	:= GQPRCLAS->IND_SUP
		QPG->QPG_OBS   	:= GQPRCLAS->OBS
		If cCod == "1"	// Situacao vinculada ao Skip-Lote
			QPG->QPG_CATEG := If(GQPRCLAS->CLASSE == "A","1",;	// Skip-lote total
			   	   		       If(GQPRCLAS->CLASSE == "B","2",;	// Skip-lote 25%
		    	    	       If(GQPRCLAS->CLASSE == "C","3",;	// Sem skip-lote
														   "4")))	// Nao recebe
		Else
			QPG->QPG_CATEG := "1"	// Skip-lote total
		EndIf
		MsUnLock()
		GQPRCLAS->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQPRCLAS->(dbCloseArea())
EndIf
GQUTTABE->(dbCloseArea())
Ferase("GQUTTABE"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Skip-Teste Individual - QPH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRSKTE',,.F.)
GQPRSKTE->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0058) //"Atualizando Skip-Teste Individual..."
While !GQPRSKTE->(Eof())
	RecLock("QPH",.T.)
	QPH->QPH_FILIAL	:= xFilial("QPH")
	QPH->QPH_PRODUT	:= GQPRSKTE->FITEQ
	QPH->QPH_ENSAIO	:= GQPRSKTE->ENSAIO
	QPH->QPH_SKPTES	:= GQPRSKTE->SKIPTEST
	QPH->QPH_CODREC	:= '01'
	QPH->QPH_OPERAC	:= '01'
	MsUnLock()
	GQPRSKTE->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRSKTE->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Ordem de Producao QPK                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRLOTE',,.F.)
dbCreateIndex('GQPRLOTE','LOTE', {|| LOTE })
GQPRLOTE->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0059) //"Atualizando Ordem de Producao..."
While !GQPRLOTE->(Eof())
	// Cria chave de ligacao da Ordem de Producao
	cChvOP := GetSx8Num("SC2","C2_NUM")
	While ( GetSX8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo
	cReviSC2 := QA_UltRevEsp(GQPRLOTE->FITEQ,,.F.,,"QIP")
	RecLock("SC2",.T.)
	Aadd(aVetSC2,{GQPRLOTE->LOTE,cChvOP+"01001",GQPRLOTE->HRPROD})
	SC2->C2_FILIAL	:= xFilial("SC2")
	SC2->C2_PRODUTO	:= GQPRLOTE->FITEQ
	SC2->C2_NUM		:= cChvOp
	SC2->C2_ITEM	:= '01'
	SC2->C2_SEQUEN	:= '001'
	SC2->C2_LOCAL	:= '01'
	SC2->C2_QUANT	:= Val(GQPRLOTE->TAM_LOTE)
	SB1->(dbSetOrder(1))
	If SB1->(dbSeek(xFilial("SB1")+GQPRLOTE->FITEQ))
		SC2->C2_UM		:= SB1->B1_UM
	EndIf
	SC2->C2_DATPRI	:= StoD(GQPRLOTE->DATAPROD)
	SC2->C2_DATPRF	:= StOD(GQPRLOTE->DATAPROD)
	SC2->C2_EMISSAO	:= StOD(GQPRLOTE->DATAPROD)
	SC2->C2_ROTEIRO	:= '01'
	SC2->C2_TPOP	:= "F" //Firme
	SC2->C2_REVI	:= cReviSC2
	SC2->C2_IDEINV	:= INVERTE(cChvOp)
	SC2->C2_VERIFI	:= 1
	MsUnLock()   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza Relacionamento OP x Lote                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QPK")
	RecLock("QPK",.T.)
	QPK->QPK_FILIAL  := xFilial("QPK")
	QPK->QPK_PRODUT  := GQPRLOTE->FITEQ
	QPK->QPK_REVI    := cReviSC2
	QPK->QPK_UM      := SB1->B1_UM
	QPK->QPK_LOCAL   := '01' 
	QPK->QPK_TAMLOT  := Val(GQPRLOTE->TAM_LOTE) 
	QPK->QPK_EMISSA  := StOD(GQPRLOTE->DATAPROD)
	QPK->QPK_DTPROD  := StOD(GQPRLOTE->DATAPROD) 
	QPK->QPK_OP      := cChvOp+"01001"
	MsUnlock()

	If !Empty(GQPRLOTE->FITEQ)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo do Laboratorio                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPL",.T.)
		QPL->QPL_FILIAL	:= xFilial("QPL")
		QPL->QPL_PRODUT	:= GQPRLOTE->FITEQ
		QPL->QPL_DTENTR	:= StOD(GQPRLOTE->DATAPROD)
		QPL->QPL_LABOR	:= cLabor
		QPL->QPL_OP 	:= cChvOP+"01001"
		QPL->QPL_LOTE	:= GQPRLOTE->LOTE
		QPL->QPL_OPERAC	:= '01'
		QPL->QPL_DTENLA	:= Iif(!Empty(GQPRLOTE->DTENTLAB),StOD(GQPRLOTE->DTENTLAB),;
										StOD(GQPRLOTE->DATARES))
		QPL->QPL_HRENLA	:= GQPRLOTE->HRLAB
		QPL->QPL_LAUDO 	:= GQPRLOTE->CODFAT
		QPL->QPL_DTLAUD	:= StOD(GQPRLOTE->DATARES)
		QPL->QPL_HRLAUD	:= GQPRLOTE->HRRES
		QPL->QPL_DTVAL 	:= StOD(GQPRLOTE->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQPRLOTE->TAM_LOTE
		QA_VerNum(@cNum)
		QPL->QPL_TAMLOT	:= cNum
		
		cNum := GQPRLOTE->QTDEREJ
		QA_VerNum(@cNum)
		QPL->QPL_QTREJ 	:= cNum
		
		QPL->QPL_JUSTLA	:= GQPRLOTE->JUSTIF
		MsUnLock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo da Operacao                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPM",.T.)
		QPM->QPM_FILIAL	:= xFilial("QPM")
		QPM->QPM_PRODUT	:= GQPRLOTE->FITEQ
		QPM->QPM_DTPROD	:= StOD(GQPRLOTE->DATAPROD)
		QPM->QPM_LABOR	:= cLabor
		QPM->QPM_OP 	:= cChvOP+"01001"
		QPM->QPM_LOTE	:= GQPRLOTE->LOTE
		QPM->QPM_OPERAC	:= '01'
		QPM->QPM_DTENLA	:= Iif(!Empty(GQPRLOTE->DTENTLAB),StOD(GQPRLOTE->DTENTLAB),;
										StOD(GQPRLOTE->DATARES))
		QPM->QPM_HRENLA	:= GQPRLOTE->HRLAB
		QPM->QPM_LAUDO 	:= GQPRLOTE->CODFAT
		QPM->QPM_DTLAUD	:= StOD(GQPRLOTE->DATARES)
		QPM->QPM_HRLAUD	:= GQPRLOTE->HRRES
		
		// Se tiver decimais com ".", passa para ","
		cNum := GQPRLOTE->TAM_LOTE
		QA_VerNum(@cNum)
		QPM->QPM_TAMLOT	:= cNum

		cNum := GQPRLOTE->QTDEREJ
		QA_VerNum(@cNum)
		QPM->QPM_QTREJ 	:= cNum
		QPM->QPM_JUSTLA	:= GQPRLOTE->JUSTIF
		MsUnLock()
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Laudo Geral                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("QPL",.T.)
		QPL->QPL_FILIAL	:= xFilial("QPL")
		QPL->QPL_PRODUT	:= GQPRLOTE->FITEQ
		QPL->QPL_DTENTR	:= StOD(GQPRLOTE->DATAPROD)
		QPL->QPL_LABOR	:= Space(06)
		QPL->QPL_OP 	:= cChvOP+"01001"
		QPL->QPL_LOTE	:= GQPRLOTE->LOTE
		QPL->QPL_DTENLA	:= Iif(!Empty(GQPRLOTE->DTENTLAB),StOD(GQPRLOTE->DTENTLAB),;
										StOD(GQPRLOTE->DATARES))
		QPL->QPL_HRENLA	:= GQPRLOTE->HRLAB
		QPL->QPL_LAUDO 	:= GQPRLOTE->CODFAT
		QPL->QPL_DTLAUD	:= StOD(GQPRLOTE->DATARES)
		QPL->QPL_HRLAUD	:= GQPRLOTE->HRRES
		QPL->QPL_DTVAL 	:= StOD(GQPRLOTE->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQPRLOTE->TAM_LOTE
		QA_VerNum(@cNum)
		QPL->QPL_TAMLOT	:= cNum
		
		cNum := GQPRLOTE->QTDEREJ
		QA_VerNum(@cNum)
		QPL->QPL_QTREJ 	:= cNum
		QPL->QPL_JUSTLA	:= GQPRLOTE->JUSTIF
		MsUnLock()
	EndIf

	GQPRLOTE->(dbSkip())
	IncProc(cNomeArq)
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Medicoes - QPR, QPQ, QPS, QPT e QPU ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRDEFE',,.F.)
dbCreateIndex('GQPRDEFE','DEFEITO', {|| DEFEITO})

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRDETX',,.F.)
dbCreateIndex('GQPRDETX','CODTXT', {|| CODTXT })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQPRMEDI',,.F.)
dbCreateIndex('GQPRMEDI','LOTE+FITEQ+REVISAO+DATAPROD+ENSAIO+DATAMED',;
{|| LOTE+FITEQ+REVISAO+DATAPROD+ENSAIO+DATAMED })

GQPRMEDI->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0060) //"Atualizando Resultados..."
cAux     := " "
cHoraMed := "00:00"
cHoraEnt := "00:00"
While !GQPRMEDI->(Eof())
	nI := Ascan(aVetSC2, { |x| x[1] == GQPRMEDI->LOTE })
	If nI > 0
		cCod := " "
		QPR->(dbSetOrder(1))
		If !QPR->(dbSeek(xFilial("QPR")+aVetSC2[nI,2]))
			cCod := "S"
		EndIf
		
		cHoraEnt := aVetSC2[nI,3]
		// Guarda chave de medicoes p/ checar se a data se repete
		If GQPRMEDI->LOTE <> cAux
			cAux := GQPRMEDI->LOTE
			cHoraMed := cHoraEnt
		Else
			// Soma 1 minuto p/ nao gerar o mesmo codigo p/ as medicoes
			If Val(Right(cHoraMed,2)) == 59
				cHoraMed := StrZero(Val(Left(cHoraMed,2))+1,2)+":00"
			Else
				cHoraMed := Left(cHoraMed,3)+StrZero(Val(Right(cHoraMed,2))+1,2)
			EndIf
		EndIf
		RecLock("QPR",.T.)
		QPR->QPR_FILIAL	:= xFilial("QPR")
		QPR->QPR_PRODUT	:= GQPRMEDI->FITEQ
		QPR->QPR_REVI  	:= GQPRMEDI->REVISAO
		QPR->QPR_OP		:= aVetSC2[nI,2]
		QPR->QPR_LOTE	:= aVetSC2[nI,1]
		QPR->QPR_DTENTR	:= StOD(GQPRMEDI->DATAPROD)
		QPR->QPR_LABOR 	:= cLabor
		QPR->QPR_OPERAC	:= '01'
		QPR->QPR_ENSAIO	:= GQPRMEDI->ENSAIO
		QPR->QPR_DTMEDI	:= StOD(GQPRMEDI->DATAMED)
		QPR->QPR_HRMEDI	:= cHoraMed
		QPR->QPR_AMOSTR	:= Iif(Val(GQPRMEDI->AMOSTRA)<>0,Val(GQPRMEDI->AMOSTRA),1)
		QPR->QPR_FILMAT	:= cFilAnt
		
		// Identifica o novo codigo do Ensaiador
		nCount := Ascan(aVetQAA, { |x| x[1] == GQPRMEDI->ENSR })
		If nCount <> 0
			QPR->QPR_ENSR   	:= aVetQAA[nCount,2]
		Else
			QPR->QPR_ENSR  	:= Space(6)
		EndIf
		QPR->QPR_RESULT	:= GQPRMEDI->RESULTADO
		QPR->QPR_MBROWS	:= cCod
		
		cChvMed	:= GetSx8Num("QPR","QPR_CHAVE")
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo
		
		QPR->QPR_CHAVE := cChvMed
		MsUnLock()
		// Verifica a Carta do Ensaio
		QP1->(dbSetOrder(1))
		If QP1->(dbSeek(xFilial("QP1")+GQPRMEDI->ENSAIO))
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
						cNum := Subs(GQPRMEDI->MEDICOES,nSeq,7)
						QA_VerNum(@cNum)
						QPS->QPS_MEDICA := cNum
					Else
						If nLoop == 1
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQPRMEDI->MEDICOES,1,7)
							QA_VerNum(@cNum)
							QPS->QPS_MEDICA := cNum
							QPS->QPS_INDMED := "A"
						ElseIf nLoop == 2
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQPRMEDI->MEDICOES,8,7)
							QA_VerNum(@cNum)
							QPS->QPS_MEDICA := cNum
							QPS->QPS_INDMED := "P"
							If Val(Subs(GQPRMEDI->MEDICOES,15,7)) == 0
								Exit
							EndIf
						ElseIf nLoop == 3
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQPRMEDI->MEDICOES,15,7)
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
				QPQ->QPQ_MEDICA	:= Left(GQPRMEDI->MEDICOES,50)
				MsUnLock()
			EndIf
		EndIf
		
		// Grava as Nao Conformidades
		If !Empty(GQPRMEDI->CODDEF)
			If GQPRDEFE->(dbSeek(GQPRMEDI->CODDEF))
				While GQPRDEFE->CODDEF == GQPRMEDI->CODDEF .And. !GQPRDEFE->(Eof())
					RecLock("QPU",.T.)
					QPU->QPU_FILIAL	:= xFilial("QPU")
					QPU->QPU_CODMED	:= cChvMed
					QPU->QPU_NAOCON	:= GQPRDEFE->DEFEITO
					QPU->QPU_NUMNC 	:= GQPRDEFE->NUMDEF
					QPU->QPU_CLASSE	:= GQPRDEFE->CLASSE
					QPU->QPU_DEMIQI	:= GQPRDEFE->DEMERITO
					MsUnLock()
					
					// Grava as Cronicas das Nao Conformidades
					If !Empty(GQPRDEFE->CODTXT)
						If GQPRDETX->(dbSeek(GQPRDEFE->CODTXT))
							cEspecie	:= "QIPA210C"
							cChvCro	:= QA_CvKey(xFilial("QPU")+cChvMed+GQPRDEFE->DEFEITO,"QPU",3)
							
							// Grava a chave gerada
							RecLock("QPU",.F.)
							QPU->QPU_CHAVE := cChvCro
							MsUnLock()
							
							nSeq		:= 0
							While GQPRDETX->CODTXT == GQPRDEFE->CODTXT .And. !GQPRDETX->(Eof())
								nSeq++
								RecLock("QA2",.T.)
								QA2->QA2_FILIAL	:= xFilial("QA2")
								QA2->QA2_CHAVE 	:= cChvCro
								QA2->QA2_ESPEC 	:= cEspecie
								QA2->QA2_SEQ   	:= StrZero(nSeq,3)
								QA2->QA2_TEXTO 	:= GQPRDETX->TEXTO
								MsUnLock()
								GQPRDETX->(dbSkip())
							EndDo
						EndIf
					EndIf
					GQPRDEFE->(dbSkip())
				EndDo
			EndIf
		EndIf
		
		// Grava os Instrumentos - QPT
		RecLock("QPT",.T.)
		QPT->QPT_FILIAL	:= xFilial("QPT")
		QPT->QPT_CODMED	:= cChvMed
		QPT->QPT_INSTR 	:= GQPRMEDI->EQUI
		MsUnLock()
	EndIf
	
	GQPRMEDI->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQPRMEDI->(dbCloseArea())
GQPRDEFE->(dbCloseArea())
GQPRDETX->(dbCloseArea())
Ferase("GQPRMEDI"+OrdBagExt())
Ferase("GQPRDEFE"+OrdBagExt())
Ferase("GQPRDETX"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo referente a Ordem de Producao                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GQPRLOTE->(dbCloseArea())
Ferase("GQPRLOTE"+OrdBagExt())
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
±±³Fun‡„o	 ³QPM040Num ³ Autor ³ Marcelo Pimentel      ³ Data ³18/06/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tira pontos, barra e tracos do numero passado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero a ser editado   						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpC2: Numero sem a picture     							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M040CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QPM040Num(cValor)
Local cRet	:= ""
Local nI		:= 0

For nI := 1 To Len(cValor)
	If Asc(Subs(cValor,nI,1)) >= 48 .And. Asc(Subs(cValor,nI,1)) <= 57
		cRet := cRet + Subs(cValor,nI,1)
	EndIf
Next
Return(cRet)
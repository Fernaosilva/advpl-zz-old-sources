#INCLUDE "QIEM500.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QIEM500  ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 9/9/1998 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base dados do GQREC para o SIGAQIE              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaQie                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³String    ³ Ultimo utilizado -> 0041                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³14/04/99³------³ Inclusao da Loja do Fornecedor           ³±±
±±³Paulo Emidio³01/08/00³003334³ Alteracao para que o campo A5_SKPLOT seja³±±
±±³            ³        ³      ³ gravado com 2 posicoes.                  ³±±
±±³Paulo Emidio³09/08/00³Melhor³ Alteracao do layout de Tela da Rotina e  ³±±
±±³            ³        ³      ³ melhorias na performance da Rotina.      ³±±
±±³Paulo Emidio³10/08/00³003439³ Foi realizada alteracao para permitir que³±±
±±³            ³        ³      ³ sejam importados os dados para o Laborato³±±
±±³            ³        ³      ³ definido pelo usuario. Sendo este informa³±±
±±³            ³        ³      ³ do na Tabela Q2.						  ³±±
±±³Paulo Emidio³21/09/00³------³ implementacao do novo tratamento no Plano³±±
±±³            ³        ³      ³ de Amostragem.                           ³±±
±±³Paulo Emidio³17/10/00³------³ Correcao na passagem de parametros para a³±±
±±³            ³        ³      ³ funcao qa_cvkey()                        ³±±
±±³Paulo Emidio³01/03/01³------³ Alterado programa para considerar o codi-³±±
±±³            ³        ³      ³ go do fornecedor com 14 posicoes.		  ³±±
±±³Robson Ramir³04/05/01³META  ³ Alterado programa para nao armazenar os  ³±±
±±³			   ³        ³ 	   ³ dados em arrays e sim em arquivos tempora³±±
±±³			   ³        ³ 	   ³ rios.									  ³±±
±±³Aldo Marini ³01/03/02³------³ Alterado a funcao Qa_CvKey() p/GetSX8Num ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIEM500()
Local oDlg
Local nOpcA   := 0
Local lRet	  := .T.
Local cDirExe := GetModuleFileName(GetInstance()) // Retorna diretorio do executavel

Private __UpDate101 := .T. //Variavel utilizada no Atualizador da versao 10

cDirExe	:= Substr(cDirExe,1,Rat("\",cDirExe)) 

//Verifica se a Integridade esta ligada
If QaCheckFK()
	Return(NIL)
EndIf	

If  GetPvProfString("SIGAQIE","CONVERSOR","N",cDirExe+"QUALITY.INI") == "S"
	MessageDlg(STR0001)	// "A convers„o da Base de Dados j  foi efetuada"
	lRet := .F.
EndIf

If lRet

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 = Laboratorio para Importacao da Base de Dados      ³
	//³ mv_par02 = Diretorio para Importacao dos Dados               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QEM500",.T.)

	DEFINE MSDIALOG oDlg FROM  96,9 TO 310,592 TITLE OemToAnsi(STR0002) PIXEL // "Convers„o" 
	@ 18,  6 TO 66, 287 LABEL OemToAnsi(STR0003) OF oDlg  PIXEL 			   // "Status"
	@ 29, 15 SAY OemToAnsi(STR0004) SIZE 268, 30 OF oDlg PIXEL	 			   // "Esta rotina permite a importa‡„o dos dados da vers„o DOS do Siga, Quality compatibilizando todos os campos com a vers„o Windows."					

	DEFINE SBUTTON FROM 80, 193 TYPE 5 ACTION pergunte("QEM500",.T.) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 223 TYPE 1 ACTION (oDlg:End(),nOpca:=1) ENABLE OF oDlg
	DEFINE SBUTTON FROM 80, 253 TYPE 2 ACTION (oDlg:End())			  ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg
	If nOpca == 1

		If QA500NoArq(mv_par02)

			//Importa os dados da Base de Dados Celerina
	        Processa({|lEnd|QA500Proc(@lEnd,mv_par02)},STR0005) //"Importacao dos Dados "

	        //Compatibilizacao do Plano de Amostragem
	        Processa({|lEnd|QA500NewPl(@lEnd)},STR0007)//"Compatibilizando os dados do Plano de Amostragem"

			Processa({|lEnd|Q500Upd609(),;  //compatibiliza a versao 6.09                      
				 			 Q500Upd710(),; //Compatibiliza a versao 7.10       
				 			 QieUpDat()},;  //Compatibiliza a versao 8.11
							 STR0046)		 //"Compatibilizando os dados para a versao 8.11"	
							 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Flag de Importacao dos dados           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			WritePPros("SIGAQIE","CONVERSOR","S",cDirExe+"QUALITY.INI")

		EndIf
    
	EndIf

EndIf    

Return(Nil)                                                          


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QA500DIR  ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/13/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Escolha de arquivos           							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QIEM500													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA500Dir(cDirect)
Local lRetorno 

lRetorno := If(!lIsDir(Alltrim(cDirect)),.F.,.T.)

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QA500NOARQ³ Autor ³ Wanderley Gon‡alves   ³ Data ³10/14/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Informa numero total de arquivos	   					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ MA500Tela												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA500NoArq(cDir)
Local lRet := .t.
Local nI   := 0
Local aArq 

aArq := {	'GQCGAVAL',	'GQCGCARG',	'GQCGCLFO',	'GQCGCOAM',	'GQCGCODI',;
			'GQCGCONT',	'GQCGDEPA',	'GQCGPLAM',	'GQCGUSUA',	'GQUTTABE',;
			'GQRECLAS',	'GQREDEFE',	'GQREDETX',	'GQREEGST',	'GQREENIM',;
			'GQREENMS',	'GQREENNC',	'GQREENOB',	'GQREENSA',	'GQREENST',;
			'GQREENTR',	'GQREFATO',	'GQREFIEN',	'GQREFINC',	'GQREFITI',;
			'GQREFITX', 'GQREFTXT',	'GQREGRFI',	'GQREGRST',	'GQREGRUP',;
			'GQREHISL',	'GQREINFO',	'GQREINTX',	'GQREMEDI',	'GQRENNCO',;
			'GQRENTXT',	'GQRERIQF',	'GQRESKIP',	'GQRESKTE',	'GQRETBIQ',;
			'GQREUSEQ' 	}

cDir := Alltrim(cDir)

If SubStr(cDir,Len(cDir),1) # "\"
	cDir := cDir + "\"
EndIf
For nI := 1 To Len(aArq)
	If File(cDir+aArq[nI]+".DBF")
		dbUseArea(.T.,"DBFCDXADS",cDir+aArq[nI],,.F.,.F.)
		If NetErr()
			MsgStop(OemToAnsi(STR0043)+cDir+aArq[nI]+".DBF"+OemToAnsi(STR0044),OemToAnsi(STR0045)) // "O arquivo " ### " ja esta sendo utilizado, nao sera possivel realizar a conversao." ### "Atencao"
			lRet := .f.
			Exit
		Else
			&(aArq[nI])->(dbCloseArea())
		EndIf
	Else
		Messagedlg(OemToAnsi(STR0008)) // "N„o foram encontrados todos os arquivos necess rios para a convers„o da base de dados no diret¢rio origem. Verifique e volte a executar esta rotina."
		lRet := .f.
		Exit
	EndIf
Next
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QA500PROC³ Autor ³ Vera Lucia S. Simoes  ³ Data ³ 9/22/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Converte a base de dados do GQREC.EXE para o SIGAQIE.EXE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Diretorio onde estao os arquivos do GQREC          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QIEM500                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA500Proc(lEnd,cDir)
Local cCod		:= ""
Local nReg		:= 0
Local nSeq		:= 0
Local cSeq		:= ""
Local cChave	:= " "
Local cEspecie	:= " "
Local aVetSkip  := {}
Local nI
Local nLoop
Local aVetQAC	:= {}
Local aVetEns	:= {}
Local aVetSAH	:= {}
Local nPos		:= 0
Local cCodFor	:= ""
Local cNum   	:= ""
Local TrabSA2 := "", TrabQAA := ""
Local aCamSA2 := {}, aCamQAA := {}
Local cInd1   := "", cInd2   := ""
Local nSaveSX8 := GetSX8Len()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arq's de Trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cInd1 := CriaTrab("",.F.)
cInd2 := Subs(cInd1,1,7) + "2"
cInd1 := Subs(cInd1,1,7) + "1"

// TrabSA2
aAdd(aCamSA2,{"TA2_COD1","C",14,0})
aAdd(aCamSA2,{"TA2_COD2","C",14,0})

TrabSA2 := CriaTrab(aCamSA2)
DbUseArea(.T.,"DBFCDXADS",TrabSA2,"TA2",.T.,.F.)

DbSelectArea("TA2")
IndRegua("TA2",cInd1,"TA2_COD1",,,"Criando Indice TA2... ")

#IFNDEF TOP
	DbSetIndex(cInd1+OrdBagExt())
#ENDIF
DbSetOrder(1)


// TrabQAA
aAdd(aCamQAA,{"TRA_NOME","C",8,0})
aAdd(aCamQAA,{"TRA_MAT" ,"C",6,0})

TrabQAA := CriaTrab(aCamQAA)
DbUseArea(.T.,"DBFCDXADS",TrabQAA,"TRA",.T.,.F.)

DbSelectArea("TRA")
IndRegua("TRA",cInd2,"TRA_NOME",,,"Criando Indice TRA... ")

#IFNDEF TOP
	DbSetIndex(cInd2+OrdBagExt())
#ENDIF
DbSetOrder(1)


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
//³ Atualiza o cadastro de Departamentos (Centro Custo) - QAD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+"GQCGDEPA",,.F.,.F.)
GQCGDEPA->(dbGoTop())
ProcRegua(LastRec())                      

cNomeArq := OemToAnsi(STR0009) // "Atualizando Departamentos..."

While !GQCGDEPA->(Eof())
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

cNomeArq := OemToAnsi(STR0010)  // "Atualizando Fun‡”es..."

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
		Aadd(aVetQAC,{GQCGCARG->CARGO, QAC->QAC_FUNCAO})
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
cNomeArq := OemToAnsi(STR0011)  // "Atualizando Respons veis..."

// Verifica o ultimo codigo de Funcionario utilizado
QAA->(dbSetOrder(1))
QAA->(dbGoBottom())
nSeq := Val(QAA->QAA_MAT)
QAA->(dbSetOrder(3))

While !GQCGUSUA->(Eof())
	If !QAA->(dbSeek(xFilial("QAA")+Left(GQCGUSUA->USUARIO,30)))
		nSeq++
		
		// Guarda o codigo antigo e o novo do Responsavel
		RecLock("TRA",.T.)
		TRA->TRA_NOME := GQCGUSUA->NOMEGUERRA
		TRA->TRA_MAT  := StrZero(nSeq,6)
    	TRA->(MsUnlock())
					
		RecLock("QAA",.T.)
		QAA->QAA_FILIAL	:= xFilial("QAA")
		QAA->QAA_MAT    	:= StrZero(nSeq,6)
		QAA->QAA_CC     	:= GQCGUSUA->DEPTO
		QAA->QAA_NOME   	:= GQCGUSUA->USUARIO
		
		// Identifica o novo codigo do Cargo/Funcao
		nI := Ascan(aVetQAC,{|x|x[1]==GQCGUSUA->CARGO})
		If nI <> 0
			QAA->QAA_CODFUN	 := aVetQAC[nI,2]
		Else
			QAA->QAA_CODFUN	:= "    "
		EndIf
		QAA->QAA_STATUS := " "
		QAA->QAA_NIVEL  := " 9"
		QAA->QAA_APELID := GQCGUSUA->NOMEGUERRA
		QAA->QAA_LOGIN  := GQCGUSUA->NOMEGUERRA
		QAA->QAA_TPUSR  := "1"
		MsUnLock()
	Else
		// Guarda o codigo antigo e o novo do Responsavel
		RecLock("TRA",.T.)
		TRA->TRA_NOME := GQCGUSUA->NOMEGUERRA
		TRA->TRA_MAT  := QAA->QAA_MAT
    	TRA->(MsUnlock())		
	EndIf
	
	GQCGUSUA->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGUSUA->(dbCloseArea())
QAA->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Fornecedores - SA2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCLFO',,.F.)
dbCreateIndex('GQCGCLFO','CODTAB+CODCLFO', {|| CODTAB+CODCLFO })
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0012)  // "Atualizando Fornecedores..."	

dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCONT',,.F.)
dbCreateIndex('GQCGCONT','CODTAB+CODCLFO+HIERA', {|| CODTAB+CODCLFO+HIERA })

GQCGCLFO->(dbSeek("F"))
While !GQCGCLFO->(Eof()) .And. GQCGCLFO->CODTAB == "F"
    
	RecLock("TA2",.T.)
	
	If mv_par03 == 1	// Utiliza cod. antigo
		// Guarda o codigo antigo e o novo do Fornecedor
		TA2->TA2_COD1 := GQCGCLFO->CODCLFO
		TA2->TA2_COD2 := AllTrim(GQCGCLFO->CODCLFO)
		
		cCodFor := Padr(AllTrim(GQCGCLFO->CODCLFO),TamSX3("A2_COD")[1])
	Else			                
		//utiliza a Numeracao do SXE e SXF somente para Importacao dos dados
		cCodFor := GetSx8Num("SA2","A2_COD",,1)
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo

		// Guarda o codigo antigo e o novo do Fornecedor
		TA2->TA2_COD1 := GQCGCLFO->CODCLFO
		TA2->TA2_COD2 := cCodFor
	EndIf

	TA2->(MsUnlock())
		
	RecLock("SA2",.T.)
	SA2->A2_FILIAL		:= xFilial("SA2")
	SA2->A2_COD			:= cCodFor	
	SA2->A2_LOJA		:= "01"
	SA2->A2_NOME		:= Upper(GQCGCLFO->EMPRESA)
	SA2->A2_NREDUZ		:= Upper(GQCGCLFO->FANTASIA)
	SA2->A2_END			:= GQCGCLFO->ENDER
	SA2->A2_MUN			:= GQCGCLFO->CIDADE
	SA2->A2_EST			:= GQCGCLFO->ESTADO
	SA2->A2_BAIRRO		:= GQCGCLFO->BAIRRO
	SA2->A2_CEP			:= QEM500Num(GQCGCLFO->CEP)
	SA2->A2_CGC			:= QEM500Num(GQCGCLFO->CGC)
	SA2->A2_CX_POST	    := " "
	SA2->A2_TEL    	    := GQCGCLFO->FONE
	SA2->A2_TELEX	 	:= QEM500Num(GQCGCLFO->TELEX)
	SA2->A2_FAX  	 	:= GQCGCLFO->FAC
	SA2->A2_INSCR	 	:= GQCGCLFO->INSCR
	SA2->A2_INSCRM 	    := " "
	SA2->A2_FATAVA 	    := GQCGCLFO->FAT_AVAL
	SA2->A2_DTAVA    	:= StoD(GQCGCLFO->DT_AVAL)
	SA2->A2_DTVAL  	    := StoD(GQCGCLFO->DT_VALID)

	// Grava um contato do Fornecedor
	GQCGCONT->(dbSeek("F"+GQCGCLFO->CODCLFO))
	SA2->A2_CONTCOM	:= GQCGCONT->GUERRA
	MsUnLock()

	// Ponto de Entrada para poder gravar outras informações sobre o Fornecedor
	// por ex.: codigo antigo do fornecedor p/ clientes que utilizavam o
	// CGC como codigo, e que vão utiliza-lo na importação Entradas.
	If ExistBlock("QIEM500F")
		Execblock("QIEM500F",.f.,.f.)
	EndIf
			
	GQCGCLFO->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQCGCLFO->(dbCloseArea())
GQCGCONT->(dbCloseArea())
Ferase("GQCGCLFO"+OrdBagExt())
Ferase("GQCGCONT"+OrdBagExt())
SA2->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Amarracao Produto X Fornecedor - SA5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQRESKIP',,.F.)
GQRESKIP->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0013)  //"Atualizando Skip-Lote..."

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREHISL',,.F.)
dbCreateIndex('GQREHISL','CODCLFO+ITEM+CODHIS', {|| CODCLFO+ITEM+CODHIS })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFITI',,.F.)
dbCreateIndex('GQREFITI','FITI+REVISAO', {|| FITI+REVISAO })

SA5->(dbSetOrder(2))

dBSelectArea("GQRESKIP")
While !GQRESKIP->(Eof())

	// Identifica o novo codigo do Fornecedor

    If !TA2->(DbSeek(GQRESKIP->CODCLFO))
		GQRESKIP->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	// Busca nome do Fornecedor
	SA2->(dbSeek(xFilial("SA2")+cCodFor))

	// Busca nome do Produto
	GQREFITI->(dbSeek(GQRESKIP->MATERIAL))
	
	If !SA5->(dbSeek(xFilial("SA5")+GQRESKIP->MATERIAL+cCodFor))
		RecLock("SA5",.T.)
		SA5->A5_FILIAL	:= xFilial("SA5")
		SA5->A5_FORNECE	:= cCodFor
		SA5->A5_LOJA   	:= "01"
		SA5->A5_NOMEFOR	:= SA2->A2_NOME
		SA5->A5_PRODUTO	:= GQRESKIP->MATERIAL
		SA5->A5_NOMPROD	:= Left(GQREFITI->DESCRI,30)
		SA5->A5_CODPRF  := GQRESKIP->REFER
		SA5->A5_SITU   	:= GQRESKIP->SITUACAO
		SA5->A5_SKPLOT 	:= StrZero(Val(GQRESKIP->SKIPLOTE),2)
		SA5->A5_RIAI   	:= GQRESKIP->RIAI
		SA5->A5_DTRIAI 	:= StoD(GQRESKIP->DT_RIAI)
		SA5->A5_VALRIAI	:= StoD(GQRESKIP->VAL_RIAI)
		SA5->A5_TEMPLIM	:= GQRESKIP->TEMPOLIM
		SA5->A5_PLAM1  	:= GQRESKIP->PLANOAM_1
		SA5->A5_NIVEL1 	:= GQRESKIP->NIVEL_1
		SA5->A5_NQA1   	:= GQRESKIP->NQA_1
		SA5->A5_PLAM2  	:= GQRESKIP->PLANOAM_2
		SA5->A5_NIVEL2 	:= GQRESKIP->NIVEL_2
		SA5->A5_NQA2   	:= GQRESKIP->NQA_2
		SA5->A5_FABREV 	:= GQRESKIP->FABREV
		SA5->A5_ATUAL  	:= If(Empty(GQRESKIP->ATUALIZA),"S",GQRESKIP->ATUALIZA)
		MsUnLock()
		
		// Grava os historicos do Produto/Fornecedor
		If GQREHISL->(dbSeek(GQRESKIP->CODCLFO+GQRESKIP->MATERIAL))
		
			// Monta chave para o Historico/Justificativa
			cChave := GetSx8Num("SA5","A5_CHAVE",,6) 
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSX8()
			EndDo
			
			// Grava a chave gerada
			RecLock("SA5",.F.)
			SA5->A5_CHAVE := cChave
			MsUnLock()
		
			While GQREHISL->CODCLFO+GQREHISL->ITEM == GQRESKIP->CODCLFO+GQRESKIP->MATERIAL;
					.And. !GQREHISL->(Eof())
				If GQREHISL->CODHIS == "1"		// Situacao
					cEspecie := "MATA060T"
				ElseIf GQREHISL->CODHIS == "2"		// Plano Amostr. a
					cEspecie := "MATA060A"
				ElseIf GQREHISL->CODHIS == "3"		// Plano Amostr. b
					cEspecie := "MATA060B"
				ElseIf GQREHISL->CODHIS == "4"		// Skip-Lote
					cEspecie := "MATA060L"
				EndIf
			
				RecLock("QA3",.T.)
				QA3->QA3_FILIAL		:= xFilial("QA3")
				QA3->QA3_CHAVE 		:= cChave
				QA3->QA3_ESPEC  	:= cEspecie
				QA3->QA3_ANT    	:= GQREHISL->ANTERIOR
				QA3->QA3_TEXTO  	:= GQREHISL->JUSTIF
				QA3->QA3_DATA   	:= StoD(GQREHISL->DTCAD)
				QA3->QA3_DATINV		:= Inverte(QA3->QA3_DATA)
				MsUnLock()
				GQREHISL->(dbSkip())
			EndDo
		EndIf
	EndIf

	dBSelectArea("GQRESKIP")
	GQRESKIP->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQRESKIP->(dbCloseArea())
GQREHISL->(dbCloseArea())
GQREFITI->(dbCloseArea())
Ferase("GQREHISL"+OrdBagExt())
Ferase("GQREFITI"+OrdBagExt())
SA5->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela de Codigos Internos - QA4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCODI',,.F.)
dbCreateIndex('GQCGCODI','CODTAB', {|| CODTAB })

QA4->(dbSetOrder(1))

// Certificado Qualidade
If GQCGCODI->(dbSeek("REC"))
	If !QA4->(dbSeek(xFilial("QA4")+"QIE_CEQU"))
		RecLock("QA4",.T.)
		QA4->QA4_FILIAL	:= xFilial("QA4")
		QA4->QA4_CODTAB	:= "QIE_CEQU"
		If Val(Right(GQCGCODI->CODIGO,2)) > 75
			QA4->QA4_CHAVE	:= "00"+Left(GQCGCODI->CODIGO,6)+"19"+Right(GQCGCODI->CODIGO,2) // Passou de 8 para 12
		Else
			QA4->QA4_CHAVE	:= "00"+Left(GQCGCODI->CODIGO,6)+"20"+Right(GQCGCODI->CODIGO,2) // Passou de 8 para 12
		EndIf
		QA4->QA4_LIGDES	:= "0"
		MsUnLock()
	EndIf
EndIf

// Identificador da Entrada
If GQCGCODI->(dbSeek("REE"))
	If !QA4->(dbSeek(xFilial("QA4")+"QIE_IDEN"))
		RecLock("QA4",.T.)
		QA4->QA4_FILIAL	:= xFilial("QA4")
		QA4->QA4_CODTAB	:= "QIE_IDEN"
		QA4->QA4_CHAVE	:= GQCGCODI->CODIGO
		QA4->QA4_LIGDES	:= "0"
		MsUnLock()
	EndIf
EndIf
GQCGCODI->(dbCloseArea())
Ferase("GQCGCODI"+OrdBagExt())

// No. do Lote sequencial
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENTR',,.F.)
dbCreateIndex('GQREENTR','LOTE', {|| LOTE })
GQREENTR->(dbGoBottom())
If !GQREENTR->(Eof())
	If !QA4->(dbSeek(xFilial("QA4")+"QIE_LOSE"))
		RecLock("QA4",.T.)
		QA4->QA4_FILIAL	:= xFilial("QA4")
		QA4->QA4_CODTAB	:= "QIE_LOSE"
		QA4->QA4_CHAVE		:= GQREENTR->LOTE
		QA4->QA4_LIGDES	:= "0"
		MsUnLock()
	EndIf
EndIf

// No. da Notif. Nao Conformidades
dbSelectArea("GQREENTR")
dbCreateIndex('GQREENT1','subs(CARTA,7,2)+subs(CARTA,1,5)', {|| subs(CARTA,7,2)+subs(CARTA,1,5) })
GQREENTR->(dbGoBottom())
If !GQREENTR->(Eof())
	If !QA4->(dbSeek(xFilial("QA4")+"QIE_NNCO"))
		RecLock("QA4",.T.)
		QA4->QA4_FILIAL	:= xFilial("QA4")
		QA4->QA4_CODTAB	:= "QIE_NNCO"
		
		If Val(Right(GQREENTR->CARTA,2)) > 75
			QA4->QA4_CHAVE	:= "00"+Left(GQREENTR->CARTA,6)+"19"+Right(GQREENTR->CARTA,2) // Passou de 8 para 12
		Else
			QA4->QA4_CHAVE	:= "00"+Left(GQREENTR->CARTA,6)+"20"+Right(GQREENTR->CARTA,2) // Passou de 8 para 12
		EndIf
		QA4->QA4_LIGDES	:= "0"
		MsUnLock()
	EndIf
EndIf
GQREENTR->(dbCloseArea())
Ferase("GQREENTR"+OrdBagExt())
Ferase("GQREENT1"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Codigos das Amostras - QA6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QA6->(RecCount()) == 0
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGCOAM',,.F.)
	dbCreateIndex('GQCGCOAM','PLANO+NIVEL+str(LOTE_SUP,8)', {|| PLANO+NIVEL+str(LOTE_SUP,8) })
	GQCGCOAM->(dbGoTop())
	ProcRegua(LastRec())

	cNomeArq := OemToAnsi(STR0014)  // "Atualizando C¢digos das Amostras..."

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

	cNomeArq := OemToAnsi(STR0015)  // "Atualizando Tamanhos das Amostras..."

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Avaliacao Fornecedores - QA8 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QA8->(RecCount()) == 0
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQCGAVAL',,.F.)
	GQCGAVAL->(dbGoTop())
	ProcRegua(LastRec())		

	cNomeArq := OemToAnsi(STR0016)	// "Atualizando Avalia‡”es de Fornecedores..."

	While !GQCGAVAL->(Eof())
		RecLock("QA8",.T.)
		QA8->QA8_FILIAL	:= xFilial("QA8")
		QA8->QA8_AVALIA	:= GQCGAVAL->CODAVAL
		QA8->QA8_DESCPO	:= GQCGAVAL->DESCRI
		QA8->QA8_DESCIN	:= GQCGAVAL->DESCRI_ING
		QA8->QA8_DESCES	:= ""
		QA8->QA8_FATINF	:= GQCGAVAL->FAT_INF
		QA8->QA8_FATSUP	:= GQCGAVAL->FAT_SUP
		MsUnLock()

		GQCGAVAL->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQCGAVAL->(dbCloseArea())

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela Nao Conformidades - SAG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQUTTABE',,.F.)
dbCreateIndex('GQUTTABE','CODTAB+ITEM+CONT', {|| CODTAB+ITEM+CONT })
ProcRegua(LastRec())
	
cNomeArq := OemToAnsi(STR0017)	// "Atualizando N„o Conformidades..."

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
	cNomeArq := OemToAnsi(STR0018)	// "Atualizando Unidades de Medidas..."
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
//³ Atualiza o cadastro de Ensaios - QE1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQRENTXT',,.F.)
dbCreateIndex('GQRENTXT','ENSAIO', {|| ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENSA',,.F.)
GQREENSA->(dbGoTop())
ProcRegua(LastRec())		
cNomeArq := OemToAnsi(STR0019)	// "Atualizando Ensaios..."

While !GQREENSA->(Eof())

	RecLock("QE1",.T.)
	QE1->QE1_FILIAL	:= xFilial("QE1")
	QE1->QE1_ENSAIO	:= GQREENSA->ENSAIO
	QE1->QE1_DESCPO	:= GQREENSA->DESCRI
	QE1->QE1_DESCIN := GQREENSA->DESCRING
	QE1->QE1_DESCES	:= ""
	QE1->QE1_DTCAD 	:= StoD(GQREENSA->DTCAD)
	QE1->QE1_CARTA 	:= GQREENSA->CARTA
	QE1->QE1_QTDE  	:= GQREENSA->QTDE
	QE1->QE1_NIENSR	:= " 1"
	QE1->QE1_METODO	:= GQREENSA->METODO
	MsUnLock()

	// Grava o texto do Ensaio - QA2
	If GQRENTXT->(dbSeek(GQREENSA->ENSAIO))

		// Monta codigo para o Texto do Ensaio
		cChave := GetSx8Num("QE1","QE1_CHAVE",,2) 
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo

		// Grava a chave gerada
		RecLock("QE1",.F.)
		QE1->QE1_CHAVE := cChave
		MsUnLock()

		cEspecie := "QIEA020 "
		nSeq		:= 0
		While !GQRENTXT->(Eof()) .And. GQRENTXT->ENSAIO == GQREENSA->ENSAIO
			nSeq++

			RecLock("QA2",.T.)
			QA2->QA2_FILIAL	:= xFilial("QA2")
			QA2->QA2_CHAVE 	:= cChave
			QA2->QA2_ESPEC 	:= cEspecie
			QA2->QA2_SEQ   	:= StrZero(nSeq,3)
			QA2->QA2_TEXTO 	:= GQRENTXT->TEXTO
			MsUnLock()
			GQRENTXT->(dbSkip())
		EndDo
	EndIf
	GQREENSA->(dbSkip())
	IncProc(cNomeArq)
	
EndDo
GQREENSA->(dbCloseArea())
GQRENTXT->(dbCloseArea())
Ferase("GQRENTXT"+OrdBagExt())
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de NCs dos Ensaios - QE2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENNC',,.F.)
GQREENNC->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0020)	// "Atualizando NC's dos Ensaios..."

While !GQREENNC->(Eof())
	RecLock("QE2",.T.)
	QE2->QE2_FILIAL := xFilial("QE2")
	QE2->QE2_ENSAIO := GQREENNC->ENSAIO
	QE2->QE2_NAOCON := GQREENNC->NC
	QE2->QE2_CLASSE := GQREENNC->CLASSE
	MsUnLock()
	GQREENNC->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREENNC->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Grupos Produtos - QE3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREGRUP',,.F.)
GQREGRUP->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0021)	// "Atualizando Grupos de Produtos..."

While !GQREGRUP->(Eof())
	RecLock("QE3",.T.)
	QE3->QE3_FILIAL	:= xFilial("QE3")
	QE3->QE3_GRUPO 	:= GQREGRUP->COD_GRUPO
	QE3->QE3_DESCRI	:= GQREGRUP->DESCRI
	QE3->QE3_EQUIPE := GQREGRUP->COD_EQUIPE
	MsUnLock()
	GQREGRUP->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREGRUP->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Equipes Follow-up - QE4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QE4->(dbSetOrder(1))

GQUTTABE->(dbSeek("110"))
While !GQUTTABE->(Eof()) .And. GQUTTABE->CODTAB == "110"
	If !QE4->(dbSeek(xFilial("QE4")+Left(GQUTTABE->ITEM,TamSX3("QE4_EQUIPE")[1])))
		RecLock("QE4",.T.)
		QE4->QE4_FILIAL	:= xFilial("QE4")
		QE4->QE4_EQUIPE	:= GQUTTABE->ITEM
		QE4->QE4_DESCRI	:= GQUTTABE->DESCRI
		MsUnLock()
	EndIf
	GQUTTABE->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Respons. p/ Equipe - QE5 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREUSEQ',,.F.)		
GQREUSEQ->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0022)	// "Atualizando Respons veis por Equipe..."

While !GQREUSEQ->(Eof())

	// Identifica o novo codigo do usuario
	If !TRA->(DbSeek(GQREUSEQ->USUARIO))
		GQREUSEQ->(dbSkip())
		Loop
	EndIf

	RecLock("QE5",.T.)
	QE5->QE5_FILIAL	:= xFilial("QE5")
	QE5->QE5_EQUIPE	:= GQREUSEQ->COD_EQUIPE
	QE5->QE5_RESPON	:= TRA->TRA_MAT
	MsUnLock()
		
	GQREUSEQ->(dbSkip())
	IncProc(cNomeArq)
	
EndDo
GQREUSEQ->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Especif. Produtos  - QE6 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFITI',,.F.)
dbCreateIndex('GQREFITI','FITI+REVISAO', {|| FITI+REVISAO })
		
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFIEN',,.F.)
dbCreateIndex('GQREFIEN','FITI+REVISAO+ENSAIO', {|| FITI+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFITX',,.F.)
dbCreateIndex('GQREFITX','FITI+REVISAO+ENSAIO', {|| FITI+REVISAO+ENSAIO })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFTXT',,.F.)
dbCreateIndex('GQREFTXT','FITI+REVISAO', {|| FITI+REVISAO })

cNomeArq := OemToAnsi(STR0023)	// "Atualizando Produtos..."

// Verifica a ordem definida para os ensaios: ensaio ou nivel
nPos := 0
If GQUTTABE->(dbSeek("100"+"RE_PARAM05"))
	nPos := Val(GQUTTABE->DESCRI)
EndIf

GQREFITI->(dbGoTop())
ProcRegua(LastRec())
While !GQREFITI->(Eof())
	
	// Zera vetor com os ensaios do Produto/Revisao
	aVetEns := {}

	RecLock("QE6",.T.)
	QE6->QE6_FILIAL	:= xFilial("QE6")
	QE6->QE6_PRODUT	:= GQREFITI->FITI
	QE6->QE6_REVI  	:= GQREFITI->REVISAO
	QE6->QE6_REVINV	:= Inverte(GQREFITI->REVISAO)
	QE6->QE6_DESCPO	:= GQREFITI->DESCRI
	QE6->QE6_DESCIN	:= ""
	QE6->QE6_DESCES	:= ""
	QE6->QE6_TIPO	:= "MP"
	QE6->QE6_APLIC 	:= GQREFITI->CODIANT
	QE6->QE6_CROQUI	:= GQREFITI->CROQUI
	QE6->QE6_DTCAD 	:= StoD(GQREFITI->DTCAD)
	QE6->QE6_DTINI 	:= StoD(GQREFITI->DATAINI)
	QE6->QE6_DTDES	:= StoD(GQREFITI->DT_DES)
	QE6->QE6_RVDES	:= GQREFITI->REV_DES
	QE6->QE6_PTOLER	:= GQREFITI->P_TOLER
	QE6->QE6_DOCOBR	:= GQREFITI->DOCOBR
	QE6->QE6_SHLF  	:= GQREFITI->SHELF_LIFE
	QE6->QE6_UNSHEL := "1"	// "Dias"

	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQREFITI->UNIMED+" " })	// No QAA, descr. resumida tem 9 posicoes
	If nI <> 0
		QE6->QE6_UNMED1   	:= aVetSAH[nI,2]
	Else
		QE6->QE6_UNMED1   	:= "  "
	EndIf		

	// Identifica o codigo da Unidade de Amostragem
	nI := Ascan(aVetSAH, { |x| x[1] == GQREFITI->UNIAMO+" " })
	If nI <> 0
		QE6->QE6_UNAMO1   	:= aVetSAH[nI,2]
	Else
		QE6->QE6_UNAMO1   	:= "  "
	EndIf		
	QE6->QE6_FATCO1	:= GQREFITI->FAT_LAM
	QE6->QE6_TIPCO1	:= Iif(!Empty(GQREFITI->FAT_LAM),"D"," ")

	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQREFITI->UNIMED2+" " })
	If nI <> 0
		QE6->QE6_UNMED2   	:= aVetSAH[nI,2]
	Else
		QE6->QE6_UNMED2   	:= "  "
	EndIf		

	// Identifica o codigo da Unidade de Amostragem
	nI := Ascan(aVetSAH, { |x| x[1] == GQREFITI->UNIAMO2+" " })
	If nI <> 0
		QE6->QE6_UNAMO2   	:= aVetSAH[nI,2]
	Else
		QE6->QE6_UNAMO2   	:= "  "
	EndIf		
	QE6->QE6_FATCO2	:= GQREFITI->FAT_LAM2
	QE6->QE6_TIPCO2	:= Iif(!Empty(GQREFITI->FAT_LAM2),"D"," ")
	MsUnLock()

	// Identifica os ensaios do Produto/Revisao
	GQREFIEN->(dbSeek(GQREFITI->FITI+GQREFITI->REVISAO))
	While GQREFIEN->FITI+GQREFIEN->REVISAO == GQREFITI->FITI+GQREFITI->REVISAO;
		.And. !GQREFIEN->(Eof())
		Aadd(aVetEns, { GQREFIEN->ENSAIO, GQREFIEN->NIVEL, "M" } )
		
		GQREFIEN->(dbSkip())
	EndDo

	GQREFITX->(dbSeek(GQREFITI->FITI+GQREFITI->REVISAO))
	While GQREFITX->FITI+GQREFITX->REVISAO == GQREFITI->FITI+GQREFITI->REVISAO;
		.And. !GQREFITX->(Eof())
		Aadd(aVetEns, { GQREFITX->ENSAIO, GQREFITX->NIVEL, "T" } )
		
		GQREFITX->(dbSkip())
	EndDo

	// Ordena conforme parametro
	If nPos == 1
		aSort( aVetEns,,, {|x,y| x[2] < y[2] } )	// Ordem de nivel
	Else
		aSort( aVetEns,,, {|x,y| x[1] < y[1] } )	// Ordem de ensaio
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os Ensaios Mensuraveis e Textos do Produto - QE7 e QE8 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 To Len(aVetEns)
		If aVetEns[nLoop,3] == "M"	// Ensaio Mensuravel
			GQREFIEN->(dbSeek(GQREFITI->FITI+GQREFITI->REVISAO+aVetEns[nLoop,1]))
			RecLock("QE7",.T.)
			QE7->QE7_FILIAL	:= xFilial("QE7")
			QE7->QE7_PRODUT	:= GQREFIEN->FITI
			QE7->QE7_REVI  	:= GQREFIEN->REVISAO
			QE7->QE7_ENSAIO	:= GQREFIEN->ENSAIO
			QE7->QE7_LABOR 	:= mv_par01 
			QE7->QE7_SEQLAB	:= StrZero(nLoop,2)

			// Identifica o codigo da Unidade de Medida
			nI := Ascan(aVetSAH, { |x| x[1] == GQREFIEN->UNIMED+" " })
			If nI <> 0
				QE7->QE7_UNIMED   	:= aVetSAH[nI,2]
			Else
				QE7->QE7_UNIMED   	:= "  "
			EndIf		
			QE7->QE7_MINMAX	:= Iif(Val(GQREFIEN->LIE)==999,"3",;
											Iif(Val(GQREFIEN->LSE)==999,"2","1"))
			// Se tiver decimais com ".", passa para ","
			cNum := GQREFIEN->NOMINAL
			QA_VerNum(@cNum)
			QE7->QE7_NOMINA	:= cNum

			cNum := GQREFIEN->LIE
			QA_VerNum(@cNum)
			QE7->QE7_LIE   	:= cNum

			cNum := GQREFIEN->LSE
			QA_VerNum(@cNum)
			QE7->QE7_LSE   	:= cNum

			cNum := GQREFIEN->LIC
			QA_VerNum(@cNum)
			QE7->QE7_LIC   	:= cNum

			cNum := GQREFIEN->LSC
			QA_VerNum(@cNum)
			QE7->QE7_LSC  	:= cNum
			QE7->QE7_TIPO 	:= GQREFIEN->EQUI
			QE7->QE7_PLAMO	:= GQREFIEN->PLANO
			QE7->QE7_METODO	:= GQREFIEN->METODO
			QE7->QE7_AM_INS	:= "2"
			MsUnLock()
	
		Else	// Ensaio Texto
			GQREFITX->(dbSeek(GQREFITI->FITI+GQREFITI->REVISAO+aVetEns[nLoop,1]))
			RecLock("QE8",.T.)
			QE8->QE8_FILIAL	:= xFilial("QE8")
			QE8->QE8_PRODUT	:= GQREFITX->FITI
			QE8->QE8_REVI  	:= GQREFITX->REVISAO
			QE8->QE8_ENSAIO	:= GQREFITX->ENSAIO
			QE8->QE8_LABOR 	:= mv_par01 
			QE8->QE8_SEQLAB	:= StrZero(nLoop,2)
			QE8->QE8_TEXTO 	:= GQREFITX->TEXTO
			QE8->QE8_TIPO 	:= GQREFITX->EQUI
			QE8->QE8_PLAMO	:= GQREFITX->PLANO
			QE8->QE8_METODO	:= GQREFITX->METODO
			QE8->QE8_AM_INS	:= "2"
			MsUnLock()
		EndIf
	Next nLoop

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cadastro Textos do Produto - QA2 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GQREFTXT->(dbSeek(GQREFITI->FITI+GQREFITI->REVISAO))

		// Monta codigo para o Texto do Produto
		cChave := GetSx8Num("QE6","QE6_CHAVE",,2) 
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo

		// Grava a chave gerada
		RecLock("QE6",.F.)
		QE6->QE6_CHAVE := cChave
		MsUnLock()
	
		cEspecie := "QIEA010 "
		nSeq	 := 0
	
		While GQREFTXT->FITI+GQREFTXT->REVISAO == GQREFITI->FITI+GQREFITI->REVISAO;
			.And. !GQREFTXT->(Eof())
			nSeq++
			RecLock("QA2",.T.)
			QA2->QA2_FILIAL	:= xFilial("QA2")
			QA2->QA2_CHAVE 	:= cChave
			QA2->QA2_ESPEC 	:= cEspecie
			QA2->QA2_SEQ   	:= StrZero(nSeq,3)
			QA2->QA2_TEXTO 	:= GQREFTXT->TEXTO
			MsUnLock()
			GQREFTXT->(dbSkip())
		EndDo
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza no SB1									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB1->(dbSetOrder(1))
	If !SB1->(dbSeek(xFilial("SB1")+QE6->QE6_PRODUT))
		// Inclui no SB1 os campos obrigatorios
		RecLock("SB1",.T.)
		SB1->B1_FILIAL := xFilial("SB1")
		SB1->B1_COD 	:= QE6->QE6_PRODUT
		SB1->B1_DESC	:= Left(QE6->QE6_DESCPO,TamSX3("B1_DESC")[1])
		SB1->B1_UM		:= QE6->QE6_UNMED1
		SB1->B1_LOCPAD := "01" 
	Else
		// Verifica se alterou a Unidade de Medida e se já é vigente
		If SB1->B1_UM <> QE6->QE6_UNMED1 .And. QE6->QE6_DTINI >= dDataBase
			RecLock("SB1",.F.)
			SB1->B1_UM		:= QE6->QE6_UNMED1
		EndIf
	EndIf
	MsUnLock()
	GQREFITI->(dbSkip())
	Incproc(cNomeArq)
EndDo
GQREFIEN->(dbCloseArea())
GQREFITX->(dbCloseArea())
GQREFTXT->(dbCloseArea())
Ferase("GQREFIEN"+OrdBagExt())
Ferase("GQREFITX"+OrdBagExt())
Ferase("GQREFTXT"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro NCs assoc. Ensaios do Produto - QE9 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFINC',,.F.)
GQREFINC->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0024)	// "Atualizando NC's dos Produtos..."
While !GQREFINC->(Eof())
	RecLock("QE9",.T.)
	QE9->QE9_FILIAL	:= xFilial("QE9")
	QE9->QE9_PRODUT	:= GQREFINC->FITI
	QE9->QE9_REVI  	:= GQREFINC->REVISAO
	QE9->QE9_ENSAIO	:= GQREFINC->ENSAIO
	QE9->QE9_NAOCON	:= GQREFINC->NC
	QE9->QE9_CLASSE	:= GQREFINC->CLASSE
	MsUnLock()
	GQREFINC->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREFINC->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Amarr. Grupo Produtos X Produto - QEA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREGRFI',,.F.)
GQREGRFI->(dbGoTop())
procRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0025)	// "Atualizando Amarra‡„o Grupo X Produto..."
While !GQREGRFI->(Eof())
	RecLock("QEA",.T.)
	QEA->QEA_FILIAL	:= xFilial("QEA")
	QEA->QEA_GRUPO 	:= GQREGRFI->COD_GRUPO
	QEA->QEA_PRODUT	:= GQREGRFI->FITI
	MsUnLock()
	GQREGRFI->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREGRFI->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Informativo sobre Produtos - QEB ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREINFO',,.F.)
GQREINFO->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0026)	// "Atualizando Informativos..."

While !GQREINFO->(Eof())
	RecLock("QEB",.T.)
	QEB->QEB_FILIAL	:= xFilial("QEB")
	QEB->QEB_PRODUT	:= GQREINFO->ITEM
	QEB->QEB_DESCRI	:= GQREINFO->CAMPO1
	QEB->QEB_DTATU 	:= MsDate()
	MsUnLock()
	GQREINFO->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREINFO->(dbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Textos Topicos Informativos - QEC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREINTX',,.F.)
GQREINTX->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0027)	// "Atualizando T¢picos Informativos..."

cEspecie := "QIEA080 "
While !GQREINTX->(Eof())
	cCod	:= GQREINTX->ITEM+GQREINTX->CODTEX

	// Monta codigo para o  Texto do Topico
	cChave := GetSx8Num("QEC","QEC_CHAVE",,2) 
	While ( GetSX8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo

	RecLock("QEC",.T.)
	QEC->QEC_FILIAL	:= xFilial("QEC")
	QEC->QEC_PRODUT	:= GQREINTX->ITEM
	QEC->QEC_TOPICO	:= StrZero(Val(GQREINTX->CODTEX),2)
	QEC->QEC_CHAVE  := cChave
	MsUnLock()

	nSeq := 0
	While GQREINTX->ITEM+GQREINTX->CODTEX == cCod .And. !GQREINTX->(Eof())
		nSeq++
		RecLock("QA2",.T.)
		QA2->QA2_FILIAL	:= xFilial("QA2")
		QA2->QA2_CHAVE 	:= cChave
		QA2->QA2_ESPEC 	:= cEspecie
		QA2->QA2_SEQ   	:= StrZero(nSeq,3)
		QA2->QA2_TEXTO 	:= GQREINTX->TEXTO
		MsUnLock()
		GQREINTX->(dbSkip())
		IncProc(cNomeArq)
	EndDo
EndDo
GQREINTX->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Fatores do IQP - QED ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCod := " "
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREFATO',,.F.)
GQREFATO->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0028)	// "Atualizando Fatores IQP..."

While !GQREFATO->(Eof())
	RecLock("QED",.T.)
	QED->QED_FILIAL	:= xFilial("QED")
	QED->QED_CODFAT	:= GQREFATO->CODFAT
	QED->QED_DESCPO	:= GQREFATO->DESCRI
	QED->QED_DESCIN	:= GQREFATO->DESCRING
	QED->QED_DESCES	:= ""
	QED->QED_FATOR 	:= StrTran(Str(GQREFATO->FATOR,6,2),".",",")
	If GQREFATO->FATOR == 1.00
		QED->QED_CATEG		:= "1"
		QED->QED_ENTINS	:= 0
	Elseif GQREFATO->FATOR == 0.00
		QED->QED_CATEG	:= "3"

		// No. Entradas a inspecionar apos laudo Reprovacao (E)
		GQUTTABE->(dbSeek("100"+"RE_PARAM86"))
		QED->QED_ENTINS	:= Val(GQUTTABE->DESCRI)

		// Guarda o codigo do ultimo fator
		cCod := GQREFATO->CODFAT
	Else
		QED->QED_CATEG	:= "2"
	EndIf
	MsUnLock()
		
	GQREFATO->(dbSkip())
	IncProc(cNomeArq)
EndDo                

// Localiza o penultimo laudo e o no. de Entradas a inspecionar
If !Empty(cCod)
	QED->(dbSetOrder(1))
	QED->(dbSeek(xFilial("QED")+cCod))
	QED->(dbSkip(-1))
	GQUTTABE->(dbSeek("100"+"RE_PARAM85"))
	RecLock("QED",.F.)
	QED->QED_ENTINS	:= Val(GQUTTABE->DESCRI)
	MsUnLock()
EndIf
GQREFATO->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Classes de Nao Conformidades - QEE ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQRETBIQ',,.F.)
dbCreateIndex('GQRETBIQ','CODTAB+SUP', {|| CODTAB+SUP })

// Classe A
If GQUTTABE->(dbSeek("100"+"RE_PARAM07"))
	RecLock("QEE",.T.)
	QEE->QEE_FILIAL	:= xFilial("QEE")
	QEE->QEE_CLASSE	:= "A"
	QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
	// Descricao em Ingles
	GQUTTABE->(dbSeek("100"+"RE_PARAM98"))
	QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
	// No. pontos para demerito
	GQRETBIQ->(dbSeek("3"+"A     "))
	QEE->QEE_PONTOS := Val(GQRETBIQ->FATOR)
	MsUnLock()

EndIf

// Classe B
If GQUTTABE->(dbSeek("100"+"RE_PARAM08"))
	RecLock("QEE",.T.)
	QEE->QEE_FILIAL	:= xFilial("QEE")
	QEE->QEE_CLASSE	:= "B"
	QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
	// Descricao em Ingles
	GQUTTABE->(dbSeek("100"+"RE_PARAM99"))
	QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
	// No. pontos para demerito
	GQRETBIQ->(dbSeek("3"+"B     "))
	QEE->QEE_PONTOS := Val(GQRETBIQ->FATOR)
	MsUnLock()
EndIf

// Classe C
If GQUTTABE->(dbSeek("100"+"RE_PARAM09"))
	RecLock("QEE",.T.)
	QEE->QEE_FILIAL	:= xFilial("QEE")
	QEE->QEE_CLASSE	:= "C"
	QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
	// Descricao em Ingles
	GQUTTABE->(dbSeek("100"+"RE_PARA100"))
	QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
	// No. pontos para demerito
	GQRETBIQ->(dbSeek("3"+"C     "))
	QEE->QEE_PONTOS := Val(GQRETBIQ->FATOR)
	MsUnLock()
EndIf

// Classe D
If GQUTTABE->(dbSeek("100"+"RE_PARAM10"))
	RecLock("QEE",.T.)
	QEE->QEE_FILIAL	:= xFilial("QEE")
	QEE->QEE_CLASSE	:= "D"
	QEE->QEE_DESCPO	:= GQUTTABE->DESCRI
	
	// Descricao em Ingles
	GQUTTABE->(dbSeek("100"+"RE_PARA101"))
	QEE->QEE_DESCIN	:= GQUTTABE->DESCRI
	
	// No. pontos para demerito
	GQRETBIQ->(dbSeek("3"+"D     "))
	QEE->QEE_PONTOS := Val(GQRETBIQ->FATOR)
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a tabela de Skip-Lote - QEF ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QEF->(RecCount()) == 0
	// Atualiza a partir do vetor wvetskip, definido no SGQREC.PRG
	aVetSkip := {}
	Aadd(aVetSkip, {"Controlar todas as Entradas        ","Cont.Todas","E", 1    })
	Aadd(aVetSkip, {"Controla  1 a cada  2 Entradas     ","1/2 entr. ","E", 2    })
	Aadd(aVetSkip, {"Controla  1 a cada  3 Entradas     ","1/3 entr. ","E", 3    })
	Aadd(aVetSkip, {"Controla  1 a cada  4 Entradas     ","1/4 entr. ","E", 4    })
	Aadd(aVetSkip, {"Controla  1 a cada  5 Entradas     ","1/5 entr. ","E", 5    })
	Aadd(aVetSkip, {"Controla  1 a cada  7 Entradas     ","1/7 entr. ","E", 7    })
	Aadd(aVetSkip, {"Controla  1 a cada 10 Entradas     ","1/10 entr.","E", 10   })
	Aadd(aVetSkip, {"Controla  1 a cada 15 Entradas     ","1/15 entr.","E", 15   })
	Aadd(aVetSkip, {"Controla  1 a cada 20 Entradas     ","1/20 entr.","E", 20   })
	Aadd(aVetSkip, {"Controla  1 a cada 30 Entradas     ","1/30 entr.","E", 30   })
	Aadd(aVetSkip, {"Controla  1 a cada 40 Entradas     ","1/40 entr.","E", 40   })
	Aadd(aVetSkip, {"Controla  1 a cada 50 Entradas     ","1/50 entr.","E", 50   })
	Aadd(aVetSkip, {"Controla  1 a cada 60 Entradas     ","1/60 entr.","E", 60   })
	Aadd(aVetSkip, {"Controla  1 a cada 70 Entradas     ","1/70 entr.","E", 70   })
	Aadd(aVetSkip, {"Controla  1 a cada 80 Entradas     ","1/80 entr.","E", 80   })
	Aadd(aVetSkip, {"Controla  1 a cada 90 Entradas     ","1/90 entr.","E", 90   })
	Aadd(aVetSkip, {"Controla  1 a cada 100 Entradas    ","1/100 ent.","E", 100  })
	Aadd(aVetSkip, {"Controla  1 Entrada por dia        ","1 / dia   ","D", 1    })
	Aadd(aVetSkip, {"Controla  1 Entrada por semana     ","1 / semana","D", 7    })
	Aadd(aVetSkip, {"Controla  1 Entrada por mes        ","1 / mes   ","D", 30   })
	Aadd(aVetSkip, {"Controla  1 Entrada por 2 meses    ","1/2 meses ","D", 60   })
	Aadd(aVetSkip, {"Controla  1 Entrada por 3 meses    ","1/3 meses ","D", 90   })
	Aadd(aVetSkip, {"Controla  1 Entrada por 4 meses    ","1/4 meses ","D", 120  })
	Aadd(aVetSkip, {"Controla  1 Entrada por 5 meses    ","1/5 meses ","D", 150  })
	Aadd(aVetSkip, {"Controla  1 Entrada por 6 meses    ","1/6 meses ","D", 180  })
	Aadd(aVetSkip, {"Controla  1 Entrada por ano        ","1 / ano   ","D", 365  })
	Aadd(aVetSkip, {"Controla  1 Entrada p/ Doc. Entrada","1/Doc. Ent","L", 9999 })
	Aadd(aVetSkip, {"FREE-PASS                          ","FREE-PASS ","E", 9999 })

	For nLoop := 1 To Len(aVetSkip)
		RecLock("QEF",.T.)
		QEF->QEF_FILIAL	:= xFilial("QEF")
		QEF->QEF_SKPLOT	:= StrZero(nLoop,2)
		QEF->QEF_DESCRI	:= aVetSkip[nLoop,1]
		QEF->QEF_DESRES	:= aVetSkip[nLoop,2]
		QEF->QEF_UNSKLT	:= aVetSkip[nLoop,3]
		QEF->QEF_QTDE  	:= aVetSkip[nLoop,4]
		QEF->QEF_QTDINV	:= Inverte(StrZero(QEF->QEF_QTDE,4))
		MsUnLock()
	Next nLoop
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Classes Situacao - QEG ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Verifica se a Situacao e' vinculada ao skip-lote 
GQUTTABE->(dbSeek("100"+"RE_PARAM62"))
cCod := AllTrim(GQUTTABE->DESCRI)

dbUseArea(.T.,"DBFCDXADS",cDir+'GQRECLAS',,.F.)
GQRECLAS->(dbGoTop())
ProcRegua(LastRec())
	
cNomeArq := OemToAnsi(STR0029)	// "Atualizando Classes Situa‡„o..."
While !GQRECLAS->(Eof())
	RecLock("QEG",.T.)
	QEG->QEG_FILIAL	:= xFilial("QEG")
	QEG->QEG_SITU  	:= GQRECLAS->CLASSE
	QEG->QEG_NIVEL 	:= GQRECLAS->NIVEL
	QEG->QEG_NIVING	:= GQRECLAS->NIVEL_ING
	QEG->QEG_NIVESP	:= " "
	QEG->QEG_IQI_I 	:= GQRECLAS->IQI_I
	QEG->QEG_IQI_S 	:= GQRECLAS->IQI_S
	QEG->QEG_OBS   	:= GQRECLAS->OBS
	If cCod == "1"	// Situacao vinculada ao Skip-Lote
		QEG->QEG_CATEG := If(GQRECLAS->CLASSE == "A","1",;	// Skip-lote total
			   	   		       If(GQRECLAS->CLASSE == "B","2",;	// Skip-lote 25%
				        	       If(GQRECLAS->CLASSE == "C","3",;	// Sem skip-lote
									   "4")))	// Nao recebe
	Else
		QEG->QEG_CATEG := "1"	// Skip-lote total		
	EndIf
	MsUnLock()
	GQRECLAS->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQRECLAS->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Skip-Teste Individual - QEH ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQRESKTE',,.F.)
GQRESKTE->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0030)	// "Atualizando Skip-Teste Individual..."

While !GQRESKTE->(Eof())

	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQRESKTE->CODCLFO))
		GQRESKTE->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock("QEH",.T.)
	QEH->QEH_FILIAL	:= xFilial("QEH")
	QEH->QEH_FORNEC	:= cCodFor
	QEH->QEH_LOJFOR	:= "01"
	QEH->QEH_PRODUT	:= GQRESKTE->MATERIAL
	QEH->QEH_ENSAIO	:= GQRESKTE->ENSAIO
	QEH->QEH_SKPTES	:= GQRESKTE->SKIPTEST
	MsUnLock()
	GQRESKTE->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQRESKTE->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Skip-Teste por Grupo - QEI ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREGRST',,.F.)
GQREGRST->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0031)	// "Atualizando Skip-Teste Grupo..."

While !GQREGRST->(Eof())
	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQREGRST->CODCLFO))
		GQREGRST->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock("QEI",.T.)
	QEI->QEI_FILIAL	:= xFilial("QEI")
	QEI->QEI_FORNEC	:= cCodFor
	QEI->QEI_LOJFOR	:= "01"
	QEI->QEI_GRUPO 	:= GQREGRST->COD_GRUPO
	QEI->QEI_ENSAIO	:= GQREGRST->ENSAIO
	QEI->QEI_SKPTES	:= GQREGRST->SKIPTEST
	MsUnLock()
		
	GQREGRST->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREGRST->(dbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Tabela do IA e do IQS - QEJ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QEJ->(RecCount()) == 0
	GQRETBIQ->(dbSeek("1"))
	While !GQRETBIQ->(Eof()) .And. GQRETBIQ->CODTAB $ "12"
		RecLock("QEJ",.T.)
		QEJ->QEJ_FILIAL	:= xFilial("QEJ")
		QEJ->QEJ_CODTAB	:= GQRETBIQ->CODTAB
		QEJ->QEJ_VLINF 	:= Val(GQRETBIQ->INF)
		QEJ->QEJ_VLSUP 	:= Val(GQRETBIQ->SUP)
		QEJ->QEJ_FATOR 	:= StrTran(GQRETBIQ->FATOR,".",",")
		MsUnLock()
		GQRETBIQ->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama a funcao que converte os demais arquivos.  ³
//³ Foi quebrada em duas porque excedeu o numero de  ³
//³ linhas por funcao, apresentando o erro:          ³
//³ Memory overbooked, na compilacao.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QA500PROC2(lEnd,cDir,aVetSAH)

GQREFITI->(dbCloseArea())
GQUTTABE->(dbCloseArea())
Ferase("GQREFITI"+OrdBagExt())
Ferase("GQUTTABE"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga arquivos de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TA2->(DbCloseArea())
fErase(cInd1+OrdBagExt())
fErase(TrabSA2+GetDbExtension())

TRA->(DbCloseArea())
fErase(cInd2+OrdBagExt())
fErase(TrabQAA+GetDbExtension())

Return
       

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QA500PROC2³ Autor ³ Vera Lucia S. Simoes  ³ Data ³10/19/1998³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Continuacao da conversao do GQREC.EXE para o SIGAQIE.EXE   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ QA500PROC2                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QA500Proc2(lEnd,cDir,aVetSAH)
Local cNomeArq
Local cCod		:= ""
Local nReg		:= 0
Local cChave	:= " "
Local cEspecie	:= " "
Local nI
Local nLoop
Local nQtdMed	:= 0
Local cChvMed	:= ""
Local cChvCro	:= ""
Local cCodFor	:= ""
Local cCodEnt	:= ""
Local cAux		:= " "
Local cHoraMed	:= "00:00"
Local cHoraEnt	:= "00:00"
Local cLabor	:= mv_par01 
Local nSaveSX8 := GetSX8Len()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Entradas, Laudos e NNCs - QEK, QEL e QEM ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENOB',,.F.)
dbCreateIndex('GQREENOB','CODTXT', {|| CODTXT })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENMS',,.F.)
dbCreateIndex('GQREENMS','CODCLFO+MATERIAL+DATAENTR+LOTE', {|| CODCLFO+MATERIAL+DATAENTR+LOTE })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENTR',,.F.)
dbCreateIndex('GQREENTR','CODCLFO+MATERIAL+DATAENTR+LOTE', {|| CODCLFO+MATERIAL+DATAENTR+LOTE })
GQREENTR->(dbGoTop())
ProcRegua(LastRec())
	
cNomeArq := OemToAnsi(STR0032)	// "Atualizando Entradas..."

dbUseArea(.T.,"DBFCDXADS",cDir+'GQRENNCO',,.F.)
dbCreateIndex('GQRENNCO','CODCLFO+MATERIAL+DATAENTR+LOTE', {|| CODCLFO+MATERIAL+DATAENTR+LOTE })

cNNC := ""

While !GQREENTR->(Eof())
	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQREENTR->CODCLFO))
		GQREENTR->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	// Posiciona no Produto/Revisao da Entrada
	GQREFITI->(dbSeek(GQREENTR->MATERIAL+GQREENTR->REVISAO))

	RecLock("QEK",.T.)
	QEK->QEK_FILIAL	:= xFilial("QEK")
	QEK->QEK_FORNEC	:= cCodFor
	QEK->QEK_LOJFOR	:= "01"
	QEK->QEK_PRODUT	:= GQREENTR->MATERIAL
	QEK->QEK_REVI  	:= GQREENTR->REVISAO
	QEK->QEK_DTENTR	:= StoD(GQREENTR->DATAENTR)
	QEK->QEK_ENTINV	:= Inverte(QEK->QEK_DTENTR)
	QEK->QEK_LOTE  	:= GQREENTR->LOTE
	QEK->QEK_LOTINV	:= Inverte(QEK->QEK_LOTE)
	QEK->QEK_HRENTR	:= GQREENTR->HRENTR

	// Identifica o codigo da Unidade de Medida
	nI := Ascan(aVetSAH, { |x| x[1] == GQREENTR->UNIMED+" " })
	If nI <> 0
		QEK->QEK_UNIMED   	:= aVetSAH[nI,2]
	Else
		QEK->QEK_UNIMED   	:= "  "
	EndIf			

	// Se tiver decimais com ".", passa para ","
	cNum := Alltrim(GQREENTR->TAM_LOTE)
	QA_VerNum(@cNum)
	QEK->QEK_TAMLOT	:= cNum

	cNum := Alltrim(GQREENTR->TAMAMO)
	QA_VerNum(@cNum)
	QEK->QEK_TAMAMO	:= cNum
	QEK->QEK_DIASAT	:= GQREENTR->DIAS_ATR
	QEK->QEK_PEDIDO	:= GQREENTR->PEDIDO
	QEK->QEK_DOCENT	:= GQREENTR->DOCENT
	QEK->QEK_NTFISC	:= QIEM500NF(GQREENTR->NF)
	QEK->QEK_SERINF	:= "   "
	QEK->QEK_DTNFIS	:= StoD(GQREENTR->DATANF)
	QEK->QEK_TIPDOC	:= "NF "   
	QEK->QEK_TIPONF := "N"
	QEK->QEK_CERFOR	:= GQREENTR->CERTIF
	If !Empty(GQREENTR->SOLICIT)
		// Identifica o novo codigo do Solicitante
		If TRA->(DbSeek(GQREENTR->SOLICIT))
			QEK->QEK_SOLIC := TRA->TRA_MAT
		Else
			QEK->QEK_SOLIC := Space(TamSX3("QEK_SOLIC")[1])
		EndIf
	EndIf
	
	QEK->QEK_VERIFI	:= Iif(GQREENTR->VERIFICA=="N",2,1)
	
	If !Empty(GQREENTR->CARTA)
		If Val(Right(GQREENTR->CARTA,2)) > 75
			cNnc	:= "00"+Left(GQREENTR->CARTA,6)+"19"+Right(GQREENTR->CARTA,2)
		Else
			cNnc	:= "00"+Left(GQREENTR->CARTA,6)+"20"+Right(GQREENTR->CARTA,2)
		EndIf
		QEK->QEK_NNC   	:= cNnc
		QEK->QEK_NNCINV	:= Subs(cNNC,9,4) + Subs(cNNC,1,7)
	EndIf
	QEK->QEK_PLAMO1	:= GQREENTR->PLANOAM_1
	QEK->QEK_TAMA11	:= GQREENTR->TAMAM_1
	QEK->QEK_ACEI11	:= GQREENTR->ACEITE_1
	QEK->QEK_REJE11	:= GQREENTR->REJEITE_1
	QEK->QEK_TAMA12	:= GQREENTR->TAMAM_12
	QEK->QEK_ACEI12	:= GQREENTR->ACEITE_12
	QEK->QEK_REJE12	:= GQREENTR->REJEITE_12
	QEK->QEK_PLAMO2	:= GQREENTR->PLANOAM_2
	QEK->QEK_TAMA21	:= GQREENTR->TAMAM_2
	QEK->QEK_ACEI21	:= GQREENTR->ACEITE_2
	QEK->QEK_REJE21	:= GQREENTR->REJEITE_2
	QEK->QEK_TAMA22	:= GQREENTR->TAMAM_22
	QEK->QEK_ACEI22	:= GQREENTR->ACEITE_22
	QEK->QEK_REJE22	:= GQREENTR->REJEITE_22
	If !Empty(GQREENTR->CODCERT)
		If Val(Right(GQREENTR->CODCERT,2)) > 75
			QEK->QEK_CERQUA	:= "00"+Left(GQREENTR->CODCERT,6)+"19"+Right(GQREENTR->CODCERT,2)
		Else
			QEK->QEK_CERQUA	:= "00"+Left(GQREENTR->CODCERT,6)+"20"+Right(GQREENTR->CODCERT,2)
		EndIf
	EndIf
	QEK->QEK_OPCION	:= GQREENTR->OPCIONAL
	QEK->QEK_GRUPO 	:= GQREENTR->COD_GRUPO
	QEK->QEK_DTCAEN	:= StoD(GQREENTR->DATAENT)
	QEK->QEK_CODENT	:= GQREENTR->CODENT
	QEK->QEK_SKLDOC	:= Iif(GQREENTR->SKL_DOC == "S",.T.,.F.)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o Cod. Seq. Identificador da Entrada                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodEnt := QA_SEQU("QIE_IDEN",TamSX3("QEK_IDENTE")[1],"A","Identificador Entrada")

	QEK->QEK_IDENTE	:= cCodEnt
	QEK->QEK_IDEINV	:= Inverte(cCodEnt)
	
	// Verifica se e' a 1a. Entrada apos alteracao especificacao
	nReg := GQREENTR->(Recno())
	GQREENTR->(dbSkip(-1))	// Entrada anterior
	If StoD(GQREENTR->DATAENTR) < StoD(GQREFITI->DATAINI) .Or.;
			GQREENTR->REVISAO <> GQREFITI->REVISAO
		lAltEsp := .T.
	Else
		lAltEsp := .F.
	EndIf
	QEK->QEK_ALTESP := lAltEsp             
	QEK->QEK_ORIGEM := FunName() //grava programa origem 
	MsUnLock()
	GQREENTR->(dbGoTo(nReg))

	// Se a Entrada tiver laudo, grava seus dados
	If !Empty(GQREENTR->CODFAT)
		// Grava o Laudo antigo como Laudo do Laboratorio
		RecLock("QEL",.T.)
		QEL->QEL_FILIAL	:= xFilial("QEL")
		QEL->QEL_FORNEC	:= cCodFor
		QEL->QEL_LOJFOR	:= "01"
		QEL->QEL_PRODUT	:= GQREENTR->MATERIAL
		QEL->QEL_DTENTR	:= StoD(GQREENTR->DATAENTR)
		QEL->QEL_LOTE  	:= GQREENTR->LOTE
		QEL->QEL_LABOR 	:= mv_par01 
		QEL->QEL_DTENLA	:= Iif(!Empty(GQREENTR->DTENTLAB),StoD(GQREENTR->DTENTLAB),;
										StoD(GQREENTR->DATARES))
		QEL->QEL_HRENLA	:= Iif(!Empty(GQREENTR->HRLAB),GQREENTR->HRLAB,GQREENTR->HRRES)
		QEL->QEL_LAUDO 	:= GQREENTR->CODFAT
		QEL->QEL_DTLAUD	:= StoD(GQREENTR->DATARES)
		QEL->QEL_HRLAUD	:= GQREENTR->HRRES
		QEL->QEL_DTVAL 	:= StoD(GQREENTR->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQREENTR->TAM_LOTE
		QA_VerNum(@cNum)
		QEL->QEL_TAMLOT	:= cNum

		cNum := GQREENTR->QTDEREJ
		QA_VerNum(@cNum)
		QEL->QEL_QTREJ 	:= cNum
		QEL->QEL_DTDILA	:= StoD(GQREENTR->DT_DISPLAU)
		QEL->QEL_HRDILA	:= GQREENTR->HR_DISPLAU
		QEL->QEL_JUSTLA	:= GQREENTR->JUSTIF
		MsUnLock()
	
		// Grava o Laudo antigo como Laudo final da Entrada
		RecLock("QEL",.T.)
		QEL->QEL_FILIAL	:= xFilial("QEL")
		QEL->QEL_FORNEC	:= cCodFor
		QEL->QEL_LOJFOR	:= "01"
		QEL->QEL_PRODUT	:= GQREENTR->MATERIAL
		QEL->QEL_DTENTR	:= StoD(GQREENTR->DATAENTR)
		QEL->QEL_LOTE  	:= GQREENTR->LOTE
		QEL->QEL_LABOR 	:= Space(6)
		QEL->QEL_DTENLA	:= Iif(!Empty(GQREENTR->DTENTLAB),StoD(GQREENTR->DTENTLAB),;
										StoD(GQREENTR->DATARES))
		QEL->QEL_HRENLA	:= Iif(!Empty(GQREENTR->HRLAB),GQREENTR->HRLAB,GQREENTR->HRRES)
		QEL->QEL_LAUDO 	:= GQREENTR->CODFAT
		QEL->QEL_DTLAUD	:= StoD(GQREENTR->DATARES)
		QEL->QEL_HRLAUD	:= GQREENTR->HRRES
		QEL->QEL_DTVAL 	:= StoD(GQREENTR->DATAVAL)

		// Se tiver decimais com ".", passa para ","
		cNum := GQREENTR->TAM_LOTE
		QA_VerNum(@cNum)
		QEL->QEL_TAMLOT	:= cNum

		cNum := GQREENTR->QTDEREJ
		QA_VerNum(@cNum)
		QEL->QEL_QTREJ 	:= cNum

		QEL->QEL_DTDILA	:= StoD(GQREENTR->DT_DISPLAU)
		QEL->QEL_HRDILA	:= GQREENTR->HR_DISPLAU
		QEL->QEL_JUSTLA	:= GQREENTR->JUSTIF
		MsUnLock()
	EndIf

	// Se emitiu a NNC, grava seus dados
	If !Empty(GQREENTR->DT_CARTA)
		RecLock("QEM",.T.)
		QEM->QEM_FILIAL	:= xFilial("QEM")
		If Val(Right(GQREENTR->CARTA,2)) > 75
			QEM->QEM_NNC	:= "00"+Left(GQREENTR->CARTA,6)+"19"+Right(GQREENTR->CARTA,2)
		Else
			QEM->QEM_NNC	:= "00"+Left(GQREENTR->CARTA,6)+"20"+Right(GQREENTR->CARTA,2)
		EndIf
		QEM->QEM_DTNNC 	:= StoD(GQREENTR->DT_CARTA)
		QEM->QEM_DTRESP	:= StoD(GQREENTR->DT_RESPOST)
		QEM->QEM_DTFECH	:= StoD(GQREENTR->DT_FECNNC)
		MsUnLock()

		// Grava as Observacoes da NNC
		If GQRENNCO->(dbSeek(GQREENTR->CODCLFO+GQREENTR->MATERIAL+;
				GQREENTR->DATAENTR+GQREENTR->LOTE))
			// Monta chave de ligacao
			cChave := GetSx8Num("QEM","QEM_CHAVE",,2) 
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSX8()
			EndDo

			cEspecie := "QIEA220 "

			// Grava a chave gerada
			RecLock("QEM",.F.)
			QEM->QEM_CHAVE := cChave
			MsUnLock()

			nSeq := 0
			While GQRENNCO->CODCLFO+GQRENNCO->MATERIAL+GQRENNCO->DATAENTR+GQRENNCO->LOTE == ;
				GQREENTR->CODCLFO+GQREENTR->MATERIAL+GQREENTR->DATAENTR+;
				GQREENTR->LOTE	.And. !GQRENNCO->(Eof())
				nSeq++
				RecLock("QA2",.T.)
				QA2->QA2_FILIAL	:= xFilial("QA2")
				QA2->QA2_CHAVE 	:= cChave
				QA2->QA2_ESPEC 	:= cEspecie
				QA2->QA2_SEQ   	:= StrZero(nSeq,3)
				QA2->QA2_TEXTO 	:= GQRENNCO->TEXTO
				MsUnLock()
				GQRENNCO->(dbSkip())
			EndDo			
		EndIf
	EndIf

	// Grava as Observacoes da Entrada
	If !Empty(GQREENTR->CODTXT)
		// Monta chave de ligacao
		cChave := GetSx8Num("QEK","QEK_CHAVE",,7) 
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo

		cEspecie	:= "QIEA200 "

		// Grava a chave gerada
		RecLock("QEK",.F.)
		QEK->QEK_CHAVE := cChave
		MsUnLock()

		If GQREENOB->(dbSeek(GQREENTR->CODTXT))
			nSeq		:= 0
			While GQREENOB->CODTXT == GQREENTR->CODTXT .And. !GQREENOB->(Eof())
				nSeq++
				RecLock("QA2",.T.)
				QA2->QA2_FILIAL	:= xFilial("QA2")
				QA2->QA2_CHAVE 	:= cChave
				QA2->QA2_ESPEC 	:= cEspecie
				QA2->QA2_SEQ   	:= StrZero(nSeq,3)
				QA2->QA2_TEXTO 	:= GQREENOB->TEXTO
				MsUnLock()
				GQREENOB->(dbSkip())
			EndDo			
		EndIf
	EndIf

	// Grava a mensagem para a proxima Entrada
	If GQREENMS->(dbSeek(GQREENTR->CODCLFO+GQREENTR->MATERIAL+GQREENTR->DATAENTR+GQREENTR->LOTE))
		cEspecie	:= "QIEA210M"
	
		RecLock("QA2",.T.)
		QA2->QA2_FILIAL	:= xFilial("QA2")
		QA2->QA2_CHAVE 	:= cChave
		QA2->QA2_ESPEC 	:= cEspecie
		QA2->QA2_SEQ   	:= "001"
		QA2->QA2_TEXTO 	:= GQREENMS->MENSAGEM
		MsUnLock()
	EndIf
		
	GQREENTR->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREENTR->(dbCloseArea())
GQREENOB->(dbCloseArea())
GQREENMS->(dbCloseArea())
GQRENNCO->(dbCloseArea())
Ferase("GQREENTR"+OrdBagExt())
Ferase("GQREENOB"+OrdBagExt())
Ferase("GQREENMS"+OrdBagExt())
Ferase("GQRENNCO"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o controle de Entradas importadas - QEP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENIM',,.F.)
GQREENIM->(dbGoTop())
ProcRegua(LastRec())
cNomeArq := OemToAnsi(STR0032)	// "Atualizando Entradas..."

While !GQREENIM->(Eof())
	// Identifica o novo codigo do Fornecedor
    If !TA2->(DbSeek(GQREENIM->CODCLFO))
		GQREENIM->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock("QEP",.T.)
	QEP->QEP_FILIAL	:= xFilial("QEP")
	QEP->QEP_CODTAB	:= GQREENIM->CODTAB
	QEP->QEP_FORNEC	:= cCodFor
	QEP->QEP_LOJFOR	:= "01"
	QEP->QEP_PRODUT	:= GQREENIM->MATERIAL
	QEP->QEP_DTENTR	:= StoD(GQREENIM->DATAENTR)
	QEP->QEP_LOTE  	:= GQREENIM->LOTE
	QEP->QEP_REVI  	:= GQREENIM->REVISAO
	
	// Se tiver decimais com ".", passa para ","
	cNum := GQREENIM->TAM_LOTE
	QA_VerNum(@cNum)
	QEP->QEP_TAMLOT	:= cNum
	QEP->QEP_DIASAT	:= Val(GQREENIM->DIAS_ATR)
	QEP->QEP_PEDIDO	:= GQREENIM->PEDIDO
	QEP->QEP_DOCENT	:= GQREENIM->DOCENT
	QEP->QEP_NTFISC	:= QIEM500NF(GQREENIM->NF)
	QEP->QEP_DTNFIS	:= StoD(GQREENIM->DATANF)
	QEP->QEP_CERFOR	:= GQREENIM->CERTIF
	
	cNum := GQREENIM->TAMAMO
	QA_VerNum(@cNum)
	QEP->QEP_TAMAMO	:= cNum
	QEP->QEP_ERRO  	:= GQREENIM->ERRO
	QEP->QEP_DTIMP 	:= StoD(GQREENIM->DATAIMP)
	QEP->QEP_IMPFIC	:= GQREENIM->IMPFITI
	QEP->QEP_QTDETQ := GQREENIM->QTDETQ
	QEP->QEP_LAUDO 	:= GQREENIM->CODFAT
	QEP->QEP_DTLAUD	:= StoD(GQREENIM->DATARES)
	QEP->QEP_INSPOB	:= GQREENIM->INSP_OBR
	MsUnLock()
		
	GQREENIM->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREENIM->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro de Medicoes - QER, QEQ, QES, QET e QEU ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QER->(RecCount()) == 0
	dbUseArea(.T.,"DBFCDXADS",cDir+'GQREDEFE',,.F.)
	dbCreateIndex('GQREDEFE','CODDEF', {|| CODDEF })

	dbUseArea(.T.,"DBFCDXADS",cDir+'GQREDETX',,.F.)
	dbCreateIndex('GQREDETX','CODTXT', {|| CODTXT })

	dbUseArea(.T.,"DBFCDXADS",cDir+'GQREMEDI',,.F.)
	dbCreateIndex('GQREMEDI','FITI+REVISAO+CODCLFO+DATAENTR+LOTE+ENSAIO+DATAMED',;
					 {|| FITI+REVISAO+CODCLFO+DATAENTR+LOTE+ENSAIO+DATAMED })
	GQREMEDI->(dbGoTop())
	ProcRegua(LastRec())
		
	cNomeArq := OemToAnsi(STR0033)	// "Atualizando Resultados..."

	cAux     := " "
	cHoraMed := "00:00"
	cHoraEnt := "00:00"

	While !GQREMEDI->(Eof())
		// Identifica o novo codigo do Fornecedor
		If !TA2->(DbSeek(GQREMEDI->CODCLFO))
			GQREMEDI->(dbSkip())
			Loop
		Else
			cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
		EndIf

		// Verifica se ‚ o 1. resultado da Entrada
		cChave := GQREMEDI->FITI+GQREMEDI->REVISAO+cCodFor+"01"+GQREMEDI->DATAENTR+GQREMEDI->LOTE
		cCod := " "
		QER->(dbSetOrder(1))
		If !QER->(dbSeek(xFilial("QER")+cChave))
			cCod := "S"
		EndIf

		// Localiza a Entrada para assumir a hora da Entrada como da medicao
		QEK->(dbSetOrder(1))
		If QEK->(dbSeek(xFilial("QEK")+cCodFor+"01"+GQREMEDI->FITI+;
				Inverte(GQREMEDI->DATAENTR)+Inverte(GQREMEDI->LOTE)))
			cHoraEnt := QEK->QEK_HRENTR
		EndIf

		// Guarda chave de medicoes p/ checar se a data se repete
		If GQREMEDI->FITI+GQREMEDI->REVISAO+cCodFor+GQREMEDI->DATAENTR+;
			GQREMEDI->LOTE+GQREMEDI->ENSAIO+GQREMEDI->DATAMED+;
			Str(GQREMEDI->AMOSTRA,1) <> cAux
			cAux := GQREMEDI->FITI+GQREMEDI->REVISAO+cCodFor+GQREMEDI->DATAENTR+;
					GQREMEDI->LOTE+GQREMEDI->ENSAIO+GQREMEDI->DATAMED+Str(GQREMEDI->AMOSTRA,1)
			cHoraMed := cHoraEnt
		Else
			// Soma 1 minuto p/ nao gerar o mesmo codigo p/ as medicoes
			If Val(Right(cHoraMed,2)) == 59
				cHoraMed := StrZero(Val(Left(cHoraMed,2))+1,2)+":00"
			Else
				cHoraMed := Left(cHoraMed,3)+StrZero(Val(Right(cHoraMed,2))+1,2)
			EndIf
		EndIf

		RecLock("QER",.T.)
		QER->QER_FILIAL	:= xFilial("QER")
		QER->QER_PRODUT	:= GQREMEDI->FITI
		QER->QER_REVI  	:= GQREMEDI->REVISAO
		QER->QER_FORNEC	:= cCodFor
		QER->QER_LOJFOR	:= "01"
		QER->QER_DTENTR	:= StoD(GQREMEDI->DATAENTR)
		QER->QER_LOTE  	:= GQREMEDI->LOTE
		QER->QER_RASTRE	:= GQREMEDI->RASTRE
		QER->QER_LABOR 	:= cLabor
		QER->QER_ENSAIO	:= GQREMEDI->ENSAIO
		QER->QER_DTMEDI	:= StoD(GQREMEDI->DATAMED)
		QER->QER_HRMEDI	:= cHoraMed
		QER->QER_AMOSTR	:= Iif(GQREMEDI->AMOSTRA<>0,GQREMEDI->AMOSTRA,1)
		
		// Identifica o novo codigo do Ensaiador
		If TRA->(DbSeek(GQREMEDI->ENSR))
			QER->QER_ENSR := TRA->TRA_MAT
		Else
			QER->QER_ENSR := Space(6)
		EndIf
		QER->QER_RESULT	:= GQREMEDI->RESULTADO
		QER->QER_MBROWS	:= cCod
		MsUnLock()

		// Verifica a Carta do Ensaio
		QE1->(dbSetOrder(1))
		If QE1->(dbSeek(xFilial("QE1")+GQREMEDI->ENSAIO))
			// Define a qtde. de medicoes
			If QE1->QE1_CARTA $ "XBR.XBS.XMR.HIS"
				nQtdMed	:= QE1->QE1_QTDE
			ElseIf QE1->QE1_CARTA $ "IND.NP .C  "
				nQtdMed	:= 1
			ElseIf QE1->QE1_CARTA == "U  "
				nQtdMed	:= 2
			ElseIf QE1->QE1_CARTA == "P  "
				nQtdMed	:= 3
			EndIf
		
			// Cria chave de ligacao da medicao com os outros arquivos
			cChvMed := GetSx8Num("QER","QER_CHAVE",,4) 
			While ( GetSX8Len() > nSaveSx8 )
				ConfirmSX8()
			EndDo

			// Grava a chave gerada
			RecLock("QER",.F.)
			QER->QER_CHAVE := cChvMed
			MsUnLock()
		
			If QE1->QE1_CARTA <> "TXT"
				// Grava as medicoes de ensaios mensuraveis
				nSeq := 1
				For nLoop := 1 to nQtdMed
					RecLock("QES",.T.)
					QES->QES_FILIAL	:= xFilial("QES")
					QES->QES_CODMED	:= cChvMed
					If QE1->QE1_CARTA <> "P  "
						// Se tiver decimais com ".", passa para ","
						cNum := Subs(GQREMEDI->MEDICOES,nSeq,7)
						QA_VerNum(@cNum)
						QES->QES_MEDICA := cNum
					Else
						If nLoop == 1
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQREMEDI->MEDICOES,1,7)
							QA_VerNum(@cNum)
							QES->QES_MEDICA := cNum
							QES->QES_INDMED := "A"
						ElseIf nLoop == 2
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQREMEDI->MEDICOES,8,7)
							QA_VerNum(@cNum)
							QES->QES_MEDICA := cNum
							QES->QES_INDMED := "P"
							If Val(Subs(GQREMEDI->MEDICOES,15,7)) == 0
								Exit
							EndIf
						ElseIf nLoop == 3
							// Se tiver decimais com ".", passa para ","
							cNum := Subs(GQREMEDI->MEDICOES,15,7)
							QA_VerNum(@cNum)
							QES->QES_MEDICA := cNum
							QES->QES_INDMED := "N"
						EndIf
					EndIf
					MsUnLock()
					nSeq+= 7
				Next nLoop
			Else
				// Grava os valores das medicoes no QEQ (Ens. Texto)
				RecLock("QEQ",.T.)
				QEQ->QEQ_FILIAL	:= xFilial("QEQ")
				QEQ->QEQ_CODMED	:= cChvMed
				QEQ->QEQ_MEDICA	:= Left(GQREMEDI->MEDICOES,50)
				MsUnLock()
			EndIf
		EndIf
	
		// Grava as Nao Conformidades
		If !Empty(GQREMEDI->CODDEF)
			If GQREDEFE->(dbSeek(GQREMEDI->CODDEF))
				While GQREDEFE->CODDEF == GQREMEDI->CODDEF .And. !GQREDEFE->(Eof())
					RecLock("QEU",.T.)
					QEU->QEU_FILIAL	:= xFilial("QEU")
					QEU->QEU_CODMED	:= cChvMed
					QEU->QEU_NAOCON	:= GQREDEFE->DEFEITO
					QEU->QEU_NUMNC 	:= GQREDEFE->NUMDEF
					QEU->QEU_CLASSE	:= GQREDEFE->CLASSE
					QEU->QEU_DEMIQI	:= GQREDEFE->DEMERITO
					MsUnLock()
				
					// Grava as Cronicas das Nao Conformidades
					If !Empty(GQREDEFE->CODTXT)
						If GQREDETX->(dbSeek(GQREDEFE->CODTXT))
							cEspecie	:= "QIEA210C"
							cChvCro := GetSx8Num("QEU","QEU_CHAVE",,3) 
							While ( GetSX8Len() > nSaveSx8 )
								ConfirmSX8()
							EndDo

							// Grava a chave gerada
							RecLock("QEU",.F.)
							QEU->QEU_CHAVE := cChvCro
							MsUnLock()

							nSeq		:= 0
							While GQREDETX->CODTXT == GQREDEFE->CODTXT .And. !GQREDETX->(Eof())
								nSeq++
								RecLock("QA2",.T.)
								QA2->QA2_FILIAL	:= xFilial("QA2")
								QA2->QA2_CHAVE 	:= cChvCro
								QA2->QA2_ESPEC 	:= cEspecie
								QA2->QA2_SEQ   	:= StrZero(nSeq,3)
								QA2->QA2_TEXTO 	:= GQREDETX->TEXTO
								MsUnLock()
								GQREDETX->(dbSkip())
							EndDo
						EndIf
					EndIf
					GQREDEFE->(dbSkip())
				EndDo
			EndIf
		EndIf
	
		// Grava os Instrumentos - QET
		For nLoop := 1 To 6
			cCod := "GQREMEDI->EQUI"
			If nLoop > 1
				cCod+= Str(nLoop,1)			
			EndIf
			If !Empty(&cCod)
				RecLock("QET",.T.)
				QET->QET_FILIAL	:= xFilial("QET")
				QET->QET_CODMED	:= cChvMed
				QET->QET_INSTR 	:= &cCod
				MsUnLock()
			EndIf
		Next nLoop
	
		GQREMEDI->(dbSkip())
		IncProc(cNomeArq)
	EndDo
	GQREMEDI->(dbCloseArea())
	GQREDEFE->(dbCloseArea())
	GQREDETX->(dbCloseArea())
	Ferase("GQREMEDI"+OrdBagExt())
	Ferase("GQREDEFE"+OrdBagExt())
	Ferase("GQREDETX"+OrdBagExt())

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro dos Relatorios Indice Qualidade - QEV e QEW ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQRERIQF',,.F.)
GQRERIQF->(dbGoTop())
ProcRegua(LastRec())

cNomeArq := OemToAnsi(STR0034)	// "Atualizando Relat¢rios de Indices da Qualidade..."

While !GQRERIQF->(Eof())

	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQRERIQF->CODCLFO))
		GQRERIQF->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock( "QEV",.T.)
	QEV->QEV_FILIAL	:= xFilial("QEV")
	QEV->QEV_ANO   	:= GQRERIQF->ANO
	QEV->QEV_MES	:= GQRERIQF->MES
	QEV->QEV_FORNEC	:= cCodFor
	QEV->QEV_PRODUT	:= GQRERIQF->MATERIAL
	QEV->QEV_LOTENT	:= GQRERIQF->LOTE_ENT
	QEV->QEV_LOTDEM	:= GQRERIQF->LOTE_DEM
	QEV->QEV_LOTINS	:= GQRERIQF->LOTE_INSP
	QEV->QEV_LOTSKP	:= GQRERIQF->LOTE_SKIP
	QEV->QEV_QTDREJ	:= GQRERIQF->QTDEREJ
	QEV->QEV_QTDINS	:= GQRERIQF->QTDE_INSP
	QEV->QEV_QTDSKP	:= GQRERIQF->QTDE_SKIP
	QEV->QEV_IQP   	:= GQRERIQF->IQP
	QEV->QEV_IQD   	:= GQRERIQF->IQD
	QEV->QEV_IQS   	:= GQRERIQF->IQS
	QEV->QEV_IQI   	:= GQRERIQF->IQI
	QEV->QEV_IPO   	:= GQRERIQF->IPO
	QEV->QEV_ITR   	:= GQRERIQF->ITR
	QEV->QEV_IES   	:= GQRERIQF->IES
	QEV->QEV_IPR   	:= GQRERIQF->IPR
	QEV->QEV_IQF   	:= GQRERIQF->IQF
	QEV->QEV_IQPA  	:= GQRERIQF->IQP_A
	QEV->QEV_IQDA  	:= GQRERIQF->IQD_A
	QEV->QEV_IQIA  	:= GQRERIQF->IQI_A
	QEV->QEV_IPOA  	:= GQRERIQF->IPO_A
	QEV->QEV_IQFA  	:= GQRERIQF->IQF_A
	QEV->QEV_DTGER 	:= StoD(GQRERIQF->DT_GER)
	MsUnLock()
	
	// Grava a ocorrencia de cada laudo
	cCod := "ABCDE"
	For nLoop := 1 To 5
		cChave := "QTDE"+Subs(cCod,nLoop,1)
		If GQRERIQF->&(cChave) <> 0
			RecLock("QEW",.T.)
			QEW->QEW_FILIAL	:= xFilial("QEW")
			QEW->QEW_ANO   	:= GQRERIQF->ANO
			QEW->QEW_MES	:= GQRERIQF->MES
			QEW->QEW_FORNEC	:= cCodFor
			QEW->QEW_PRODUT	:= GQRERIQF->MATERIAL
			QEW->QEW_LAUDO 	:= Subs(cCod,nLoop,1)
			QEW->QEW_QTDLAU	:= GQRERIQF->&(cChave)
			MsUnLock()
		EndIf
	Next nLoop
	
	GQRERIQF->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQRERIQF->(dbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o cadastro Criterios Skip-Lote - QEX ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QEX->(RecCount()) == 0
	GQRETBIQ->(dbSeek("4"))
	While !GQRETBIQ->(Eof()) .And. GQRETBIQ->CODTAB == "4"
		RecLock("QEX",.T.)
		QEX->QEX_FILIAL	:= xFilial("QEX")
		QEX->QEX_VLINF 	:= Val(GQRETBIQ->INF)
		QEX->QEX_VLSUP 	:= Val(GQRETBIQ->SUP)
		QEX->QEX_SKPLOT	:= StrZero(Val(GQRETBIQ->FATOR),2)
		MsUnLock()
		GQRETBIQ->(dbSkip())
	EndDo
EndIf
GQRETBIQ->(dbCloseArea())
Ferase("GQRETBIQ"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Historico Skip-Teste Individual - QEY ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENST',,.F.)             
GQREENST->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0035)	// "Atualizando Hist¢ricos Skip-Teste Individual..."

While !GQREENST->(Eof())
	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQREENST->CODCLFO))
		GQREENST->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock("QEY",.T.)
	QEY->QEY_FILIAL	:= xFilial("QEY")
	QEY->QEY_FORNEC	:= cCodFor
	QEY->QEY_LOJFOR	:= "01"
	QEY->QEY_PRODUT	:= GQREENST->MATERIAL
	QEY->QEY_DTENTR	:= StoD(GQREENST->DATAENTR)
	QEY->QEY_LOTE  	:= GQREENST->LOTE
	QEY->QEY_ENSAIO	:= GQREENST->ENSAIO
	MsUnLock()
	
	GQREENST->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREENST->(dbCloseArea())


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Historico Skip-Teste por Grupo - QEZ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDXADS",cDir+'GQREENTR',,.F.)
dbCreateIndex('GQREENTR','IDENT_ENT', {|| IDENT_ENT })

dbUseArea(.T.,"DBFCDXADS",cDir+'GQREEGST',,.F.)
GQREEGST->(dbGoTop())
ProcRegua(LastRec())
		
cNomeArq := OemToAnsi(STR0036)	// "Atualizando Hist¢ricos Skip-Teste Grupo..."

While !GQREEGST->(Eof())
	// Identifica o novo codigo do Fornecedor
	If !TA2->(DbSeek(GQREEGST->CODCLFO))
		GQREEGST->(dbSkip())
		Loop
	Else
		cCodFor := Padr(Alltrim(TA2->TA2_COD2),TamSX3("A2_COD")[1])
	EndIf

	RecLock("QEZ",.T.)
	QEZ->QEZ_FILIAL	:= xFilial("QEZ")
	QEZ->QEZ_FORNEC	:= cCodFor
	QEZ->QEZ_LOJFOR	:= "01"
	QEZ->QEZ_GRUPO 	:= GQREEGST->COD_GRUPO
	QEZ->QEZ_DTENTR	:= StoD(GQREEGST->DATAENTR)
	QEZ->QEZ_LOTE  	:= GQREEGST->LOTE
	QEZ->QEZ_ENSAIO	:= GQREEGST->ENSAIO
	
	// Identifica o Produto pelo IDENT_ENT
	GQREENTR->(dbSeek(GQREEGST->IDENT_ENT))
	QEZ->QEZ_PRODUT	:= GQREENTR->MATERIAL
	MsUnLock()
		
	GQREEGST->(dbSkip())
	IncProc(cNomeArq)
EndDo
GQREEGST->(dbCloseArea())
GQREENTR->(dbCloseArea())
Ferase("GQREENTR"+OrdBagExt())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os Indices do IQF - QF1 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If QF1->(RecCount()) == 0

	// IQI
	If GQUTTABE->(dbSeek("101"+"WFAT_IQI"))

		RecLock("QF1",.T.)
		QF1->QF1_FILIAL	:= xFilial("QF1")
		QF1->QF1_INDICE	:= "IQI"
		QF1->QF1_DESCRI	:= "Indice de Qualidade do Item"
		QF1->QF1_CALC  	:= "C"
		QF1->QF1_FATIQF	:= Val(GQUTTABE->DESCRI)
		MsUnLock()
	EndIf

	// IPR
	If GQUTTABE->(dbSeek("101"+"WFAT_IPR"))
		RecLock("QF1",.T.)
		QF1->QF1_FILIAL	:= xFilial("QF1")
		QF1->QF1_INDICE	:= "IPR"
		QF1->QF1_DESCRI	:= "Indice de Precos"
		QF1->QF1_CALC  	:= "C"
		QF1->QF1_FATIQF	:= Val(GQUTTABE->DESCRI)
		MsUnLock()
	EndIf

	// IES
	If GQUTTABE->(dbSeek("101"+"WFAT_IES"))
		RecLock("QF1",.T.)
		QF1->QF1_FILIAL	:= xFilial("QF1")
		QF1->QF1_INDICE	:= "IES"
		QF1->QF1_DESCRI	:= "Indice de Entradas e Servicos"
		QF1->QF1_CALC  	:= "C"
		QF1->QF1_FATIQF	:= Val(GQUTTABE->DESCRI)
		MsUnLock()
	EndIf

	// ICT
	If GQUTTABE->(dbSeek("101"+"WFAT_ICT"))
		RecLock("QF1",.T.)
		QF1->QF1_FILIAL	:= xFilial("QF1")
		QF1->QF1_INDICE	:= "ICT"
		QF1->QF1_DESCRI	:= "Indice de Capacitacao Tecnica"
		QF1->QF1_CALC  	:= "I"
		QF1->QF1_FATIQF	:= Val(GQUTTABE->DESCRI)
		MsUnLock()
	EndIf
EndIf
MsUnLockAll()
Return Nil 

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
Function ExclSX2()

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Aguarda Liberacao de Arquivos por outras estacoes para abrir SX2 Exclusivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	MessageDlg(STR0037,,3) // "A convers†o da base de dever  ser executada em modo exclusivo" 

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
±±³Fun‡„o	 ³QEM500Num ³ Autor ³ Vera Lucia S. Simoes  ³ Data ³19/08/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tira pontos, barra e tracos do numero passado               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero a ser editado   						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpC2: Numero sem a picture     							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³M500CONV													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QEM500Num(cValor)
Local cRet	:= ""
Local nI	:= 0

For nI := 1 To Len(cValor)
	If Asc(Subs(cValor,nI,1)) >= 48 .And. Asc(Subs(cValor,nI,1)) <= 57
		cRet := cRet + Subs(cValor,nI,1)
	EndIf
Next
Return(cRet)               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Q500NewPln³ Autor ³ Paulo Emidio de Barros³ Data ³21/09/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Compatibiliza o Plano de Amostragem na Versao 5.08          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                        						 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³Nenhum                          							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QIEM500 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function QA500NewPl()
Local cKeyQEK := ""
Local lPlAmo1  
Local lPlAmo2
Local nSaveSX8 := GetSX8Len()

ProcRegua(SA5->(LastRec()))

SA5->(dbSetOrder(1))                               
SA5->(dbGoTop())           
SA5->(dbSeek(xFilial('SA5')))

ProcRegua(SA5->(LastRec()))
While SA5->(!Eof()) .And. SA5->A5_FILIAL == xFilial('SA5')
    
    IncProc(STR0038)//"Compatibilizando o SA5"                     
            
    lPlAmo1 := .F.
    lPlAmo2 := .F.
    	
    If !Empty(SA5->A5_PLAM1) .And. !Empty(SA5->A5_NQA1)
    	lPlAmo1 := .T.
	EndIf
	
	If !Empty(SA5->A5_PLAM2) .And. !Empty(SA5->A5_NQA2) 
		lPlAmo2 := .T.		
	EndIf
   		
	If lPlAmo1 .Or. lPlAmo2	
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pesquisa a ultima revisao no QE7 para atualizar o QF4 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QE7->(dbSetOrder(1))
		QE7->(dbSeek(xFilial("QE7")+SA5->A5_PRODUTO,.T.))
		While QE7->(!Eof()) .And. (xFilial("QE7")==QE7->QE7_FILIAL) .And. (QE7->QE7_PRODUT==SA5->A5_PRODUTO) 
				  
			If Empty(QE7->QE7_PLAMO)          
				If lPlAmo1				
					RecLock("QE7",.F.) 
					QE7->QE7_PLAMO := 'a'
					MsUnLock()
				ElseIf lPlAmo2
					RecLock("QE7",.F.) 
					QE7->QE7_PLAMO := 'b'
					MsUnLock()
				EndIf   
			EndIf	
				
			If !((QE7->QE7_PLAMO == "a" .And. lPlAmo1) .Or. (QE7->QE7_PLAMO == "b" .And. lPlAmo2))             
				QE7->(dbSkip())
				Loop
			EndIf
							  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os Planos x Ensaios no QF4               		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 		RecLock("QF4",.T.) 
			QF4->QF4_FILIAL := xFilial("QF4")
			QF4->QF4_FORNEC := SA5->A5_FORNECE
			QF4->QF4_LOJFOR := SA5->A5_LOJA
			QF4->QF4_PRODUT := SA5->A5_PRODUTO   
			QF4->QF4_REVI   := QE7->QE7_REVI
			QF4->QF4_ENSAIO := QE7->QE7_ENSAIO
			If QE7->QE7_PLAMO == "a"              
				QF4->QF4_PLAMO := SA5->A5_PLAM1
				QF4->QF4_NIVEL := SA5->A5_NIVEL1 
				QF4->QF4_NQA   := SA5->A5_NQA1 
			ElseIf QE7->QE7_PLAMO == "b"
				QF4->QF4_PLAMO := SA5->A5_PLAM2
				QF4->QF4_NIVEL := SA5->A5_NIVEL2 
				QF4->QF4_NQA   := SA5->A5_NQA2
			EndIf	
			QF4->QF4_TIPAMO := "1" //1-NBR5426 2-Zero Defeito
			MsUnLock()
			
		    RecLock("QE7",.F.)
			QE7->QE7_PLAMO := ' '
			MsUnLock()
		    QE7->(dbSkip()) 
	        
		EndDo	  

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pesquisa a ultima revisao no QE7 para atualizar o QF4 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QE8->(dbSetOrder(1))
		QE8->(dbSeek(xFilial("QE8")+SA5->A5_PRODUTO,.T.))
		While QE8->(!Eof()) .And. (xFilial("QE8")==QE8->QE8_FILIAL) .And.;
			  (QE8->QE8_PRODUT==SA5->A5_PRODUTO) 
			  
			If Empty(QE8->QE8_PLAMO)          
				If lPlAmo1				
					RecLock("QE8",.F.) 
					QE8->QE8_PLAMO := 'a'
					MsUnLock()
				ElseIf lPlAmo2
					RecLock("QE8",.F.) 
					QE8->QE8_PLAMO := 'b'
					MsUnLock()
				EndIf   
			EndIf	

			If !((QE8->QE8_PLAMO == "a" .And. lPlAmo1) .Or. (QE8->QE8_PLAMO == "b" .And. lPlAmo2))             
				QE8->(dbSkip())
				Loop
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os Planos x Ensaios no QF4               		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 			RecLock("QF4",.T.) 
			QF4->QF4_FILIAL := xFilial("QF4")
			QF4->QF4_FORNEC := SA5->A5_FORNECE
			QF4->QF4_LOJFOR := SA5->A5_LOJA
			QF4->QF4_PRODUT := SA5->A5_PRODUTO
			QF4->QF4_REVI   := QE8->QE8_REVI
			QF4->QF4_ENSAIO := QE8->QE8_ENSAIO
			If QE8->QE8_PLAMO == "a"              
				QF4->QF4_PLAMO := SA5->A5_PLAM1
				QF4->QF4_NIVEL := SA5->A5_NIVEL1 
				QF4->QF4_NQA   := SA5->A5_NQA1
			ElseIf QE8->QE8_PLAMO == "b"
				QF4->QF4_PLAMO := SA5->A5_PLAM2
				QF4->QF4_NIVEL := SA5->A5_NIVEL2 
				QF4->QF4_NQA   := SA5->A5_NQA2
			EndIf	
			QF4->QF4_TIPAMO := "1" //1-NBR5426 2-Zero Defeito
			MsUnLock()
			   
		    RecLock("QE8",.F.)
			QE8->QE8_PLAMO := ' '
			MsUnLock()

	        QE8->(dbSkip()) 
		        
		EndDo	    
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Remove no SA5, as informacoes abaixo         		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("SA5",.F.)
		SA5->A5_PLAM1  := ' '
		SA5->A5_NIVEL1 := ' '
		SA5->A5_NQA1   := ' '
		SA5->A5_PLAM2  := ' '
		SA5->A5_NIVEL2 := ' '
		SA5->A5_NQA2   := ' '
		MsUnLock()

	EndIf

	SA5->(dbSkip())

EndDo           
             
QEK->(dbSetOrder(1))
QEK->(dbGoTop())  
QEK->(dbSeek(xFilial('QEK')))
ProcRegua(QEK->(LastRec()))                               

While QEK->(!Eof()) .And. QEK->QEK_FILIAL == xFilial('QEK')
                    
    IncProc(STR0039)//"Compatibilizando o QEK"
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso a chave nao exista, a mesma sera gravada		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty(QEK->QEK_CHAVE)
		cKeyQEK := GetSx8Num("QEK","QEK_CHAVE",,7) 
		While ( GetSX8Len() > nSaveSx8 )
			ConfirmSX8()
		EndDo

	    RecLock("QEK",.F.)					     
		QEK->QEK_CHAVE := cKeyQEK
		MsUnLock()
	EndIf	
	//
    
    If Empty(QEK->QEK_PLAMO1) .And. Empty(QEK->QEK_PLAMO2)
    	QEK->(dbSkip())
    	Loop
    EndIf
   
	QF4->(dbSetOrder(1))
	QF4->(dbSeek(xFilial("QF4")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUT,.T.))
	While QF4->(!Eof()) .And. xFilial("QF4") == QF4->QF4_FILIAL .And.;
		(QF4->QF4_FORNEC+QF4->QF4_LOJFOR+QF4->QF4_PRODUT0) ==;		
		(QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO)
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o QF5 a partir do QE7                		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QE7->(dbSetOrder(1))
		QE7->(dbSeek(xFilial("QE7")+QEK->QEK_PRODUTO+QEK->QEK_REVI+QF4->QF4_ENSAIO))
		If QE7->(!Eof()) .And. !Empty(QE7->QE7_PLAMO)
		                 
   			RecLock("QF5",.T.)
			QF5->QF5_FILIAL := xFilial("QF5")
			QF5->QF5_FORNEC := QEK->QEK_FORNECE
			QF5->QF5_LOJFOR := QEK->QEK_LOJFOR
			QF5->QF5_PRODUT := QEK->QEK_PRODUT
			QF5->QF5_REVI   := QEK->QEK_REVI
			QF5->QF5_ENSAIO := QF4->QF4_ENSAIO
			QF5->QF5_CHAVE  := QEK->QEK_CHAVE
			QF5->QF5_CHAVE  := QEK->QEK_CHAVE
			QF5->QF5_TIPAMO := "1" //1-NBR5426 2-Zero Defeito
			
			If 	   QE7->QE7_PLAMO == "a"				
				QF5->QF5_TAMA1  := QEK->QEK_TAMA11
				QF5->QF5_ACEI1  := QEK->QEK_ACEI11
				QF5->QF5_REJEI1 := QEK->QEK_REJE11
				QF5->QF5_TAMA2  := QEK->QEK_TAMA12 
				QF5->QF5_ACEI2  := QEK->QEK_ACEI12
				QF5->QF5_REJEI2 := QEK->QEK_REJE12
			ElseIf   QE7->QE7_PLAMO == "b"				
				QF5->QF5_TAMA1  := QEK->QEK_TAMA21
				QF5->QF5_ACEI1  := QEK->QEK_ACEI21
				QF5->QF5_REJEI1 := QEK->QEK_REJE21
				QF5->QF5_TAMA2  := QEK->QEK_TAMA22 
				QF5->QF5_ACEI2  := QEK->QEK_ACEI22
				QF5->QF5_REJEI2 := QEK->QEK_REJE22
   			EndIf	     
   			QF5->QF5_TIPO := "N" //Origem NF do Tipo Normal
			MsUnLock()
			
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o QF5 a partir do QE8                		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QE8->(dbSetOrder(1))
		QE8->(dbSeek(xFilial("QE8")+QEK->QEK_PRODUTO+QEK->QEK_REVI+QF4->QF4_ENSAIO))
		If QE8->(!Eof()) .And. !Empty(QE8->QE8_PLAMO)
		                 
			RecLock("QF5",.T.)
			QF5->QF5_FILIAL := xFilial("QF5")
			QF5->QF5_FORNEC := QEK->QEK_FORNEC
			QF5->QF5_LOJFOR := QEK->QEK_LOJFOR
			QF5->QF5_PRODUT := QEK->QEK_PRODUT
			QF5->QF5_REVI   := QEK->QEK_REVI
			QF5->QF5_ENSAIO := QE8->QE8_ENSAIO
			QF5->QF5_CHAVE  := QEK->QEK_CHAVE
			QF5->QF5_TIPAMO := "1" //1-NBR5426 2-Zero Defeito
			
			If 	   QE8->QE8_PLAMO == "a"				
				QF5->QF5_TAMA1  := QEK->QEK_TAMA11
				QF5->QF5_ACEI1  := QEK->QEK_ACEI11
				QF5->QF5_REJEI1 := QEK->QEK_REJE11
				QF5->QF5_TAMA2  := QEK->QEK_TAMA12 
				QF5->QF5_ACEI2  := QEK->QEK_ACEI12
				QF5->QF5_REJEI2 := QEK->QEK_REJE12
			ElseIf   QE8->QE8_PLAMO == "b"				
				QF5->QF5_TAMA1  := QEK->QEK_TAMA21
				QF5->QF5_ACEI1  := QEK->QEK_ACEI21
				QF5->QF5_REJEI1 := QEK->QEK_REJE21
				QF5->QF5_TAMA2  := QEK->QEK_TAMA22 
				QF5->QF5_ACEI2  := QEK->QEK_ACEI22
				QF5->QF5_REJEI2 := QEK->QEK_REJE22
   			EndIf	
   			QF5->QF5_TIPO := "N" //Origem NF do Tipo Normal
			MsUnLock()
			
		EndIf
		QF4->(dbSkip())
		
	EndDo	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Remove no QEK, as informacoes abaixo         		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RecLock("QEK",.F.)
	QEK->QEK_PLAMO1 := Space(2)
	QEK->QEK_TAMA11 := 0
	QEK->QEK_ACEI11 := 0
	QEK->QEK_REJE11 := 0
	QEK->QEK_TAMA12 := 0
	QEK->QEK_ACEI12 := 0
	QEK->QEK_REJE12 := 0
	QEK->QEK_PLAMO2 := Space(2)
	QEK->QEK_TAMA21 := 0
	QEK->QEK_ACEI21 := 0
	QEK->QEK_REJE21 := 0
	QEK->QEK_TAMA22 := 0
	QEK->QEK_ACEI22 := 0
	QEK->QEK_REJE22 := 0
	MsUnLock()
	//
	
	QEK->(dbSkip())

EndDo

Return(NIL)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Q500Upd609³ Autor ³ Paulo Emidio de Barros³ Data ³05/09/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibiliza a versao 6.09								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIEM500                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Q500Upd609()
Local cSeek  := ""
Local cLabor := "" 
Local cText  := STR0042 //"Atualizando registro no "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o Tipo do Ensaio 							 ³
//³ 1 = Calculado										 ³
//³ 2 = Digitado 										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QE1")
dbSetOrder(1)
dbGoTop()
ProcRegua(QE1->(LastRec()))      
While QE1->(!Eof())
    
    If Empty(QE1->QE1_TIPO)
    	RecLock("QE1",.F.)
    	QE1->QE1_TIPO := "2"
		MsUnLock()    
    EndIf
    IncProc(cText+"QE1")
	QE1->(dbSkip())

EndDo           

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a compatibilizacao dos novos campos criado na versao 6.09³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEK") 
dbSetOrder(1)         
ProcRegua(QEK->(LastRec()))      
dbSeek(xFilial("QEK"))
While !Eof() .And. QEK_FILIAL == xFilial("QEK")

    IncProc(cText+"QEK")   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a situacao da Entrada QEK_SITENT					    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeek  := QEK->(QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+dTos(QEK_DTENTR)+QEK_LOTE)
	cLabor := Space(TamSX3("QEL_LABOR")[1])      
	
	dbSelectArea("QEL")
	dbSetOrder(1)
	If dbSeek(xFilial("QEL")+cSeek+cLabor,.F.)

		dbSelectArea("QED")
		dbSetorder(1)
		If dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
		
			If QED->QED_CATEG == "1"
				If QEL->QEL_LAUDO == QED->QED_CODFAT //Aprovado
					RecLock("QEK",.F.)
					QEK->QEK_SITENT := "2"
					MsUnLock()
				EndIf
			ElseIf QED->QED_CATEG == "2"
				If QEL->QEL_LAUDO == QED->QED_CODFAT //Aprovado condicional
					RecLock("QEK",.F.)
					QEK->QEK_SITENT := "5"
					MsUnLock()
				EndIf
			ElseIf QED->QED_CATEG == "3"
				If QEL->QEL_LAUDO == QED->QED_CODFAT  //Reprovado
					RecLock("QEK",.F.)
					QEK->QEK_SITENT := "3"
					MsUnLock()
				EndIf
			ElseIf QED->QED_CATEG == "4"
				If QEL->QEL_LAUDO == QED->QED_CODFAT  //Liberacao Urgente
					RecLock("QEK",.F.)
					QEK->QEK_SITENT := "4"
					MsUnLock()
				EndIf 
			EndIf                          
		EndIf
	Else
		RecLock("QEK",.F.)
		QEK->QEK_SITENT := "1" //pendente
		MsUnLock()
	EndIf
	
	dbSelectArea("QEK")
	dbSetorder(1)
	dbSkip()
	
EndDo

Return(NIL)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³QIEM500NF ³ Autor ³ Aldo Marini Junior    ³ Data ³27/02/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Compatibiliza o numero da Nota Fiscall de 8 para 6 caracter ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Caracter contendo numero da Nota Fiscal             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpC1 = Caracter contendo numero da Nota Fiscal (6 caracter)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QIEM500 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function QIEM500NF(cNota)
Local cNF    := Space(6)
Local cNFAux := ""
Local nT     := 1

cNF := AllTrim(cNota)
For nT:=1 to Len(cNF)
	If Type(SubStr(cNF,nT,1)) == "N"
		cNFAux += SubStr(cNF,nT,1)
	Endif
Next

cNF := SubStr(AllTrim(Str(Val(cNFAux))),1,6)

Return cNF

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Q500Upd710³ Autor ³ Aldo Marini Junior    ³ Data ³17/09/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao para a Versao 710							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ NIL														  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³QIEM500 													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Q500Upd710()
Local cText   := STR0042 //"Atualizando registro no "
Local lIntGPE := If(GetMV("MV_QGINT")=="S",.T.,.F.) //Integracao com o GPE

//Atualizacao da Filial+Codigo do responsavel no controle de Permissao de Uso
If lIntGPE  
	
	dbSelectArea('QF2') 
	dbSetorder(1)
	dbGoTop()
	ProcRegua(LastRec())
	dbSeek(xFilial('QF2'))
	While !Eof() .And. QF2_FILIAL == xFilial('QF2')
	
	    IncProc(cText+" QF2")   
		IF Empty(QF2->QF2_FILMAT)
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QF2->QF2_MAT)
				RecLock('QF2',.F.)
				QF2->QF2_FILMAT := xFilial("SRA")
				If lIntGPE
					QF2->QF2_MAT := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QF2->QF2_MAT)
				Endif
				MsUnLock()		
		    EndIf
		Endif
		
		IF Empty(QF2->QF2_FILQLD)
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QF2->QF2_MATQLD)
				RecLock('QF2',.F.)
				QF2->QF2_FILQLD := xFilial("SRA")
				If lIntGPE
					QF2->QF2_MATQLD := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QF2->QF2_MATQLD)
				Endif
				MsUnLock()		
		    EndIf
		Endif
		
		dbSelectArea('QF2') 
		dbSetorder(1)
		dbSkip()
		
	EndDo
	
	dbSelectArea('QF3')  
	dbSetorder(1)
	dbGoTop()       
	ProcRegua(LastRec())
	dbSeek(xFilial('QF3'))
	While !Eof() .And. QF3_FILIAL == xFilial('QF3')
	
	    IncProc(cText+" QF3")   
		IF Empty(QF3->QF3_FILMAT)
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QF3->QF3_MAT)
				RecLock('QF3',.F.)
				QF3->QF3_FILMAT := xFilial("SRA")
				If lIntGPE
					QF3->QF3_MAT := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QF3->QF3_MAT)
				Endif
				MsUnLock()		
		    EndIf
		Endif
		dbSelectArea('QF3') 
		dbSetorder(1)
		dbSkip()
		
	EndDo
	
EndIf	

//Atualizacao das quantidades do Lote Inspecionado no arquivo de Laudos
dbSelectArea('QEL')
dbSetorder(1)      
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QEL'))
While !Eof() .And. QEL_FILIAL==xFilial('QEL')

    IncProc(cText+" QEL")   
	QEK->(dbSetOrder(6))
	If QEK->(dbSeek(xFilial('QEK')+QEL->QEL_LOTE))
		RecLock('QEL',.F.)
		QEL->QEL_REVI   := QEK->QEK_REVI
	   	QEL->QEL_QTDAPR := Str(SuperVal(QEL->QEL_TAMLOT)-(SuperVal(QEL->QEL_QTREJ)+SuperVal(QEL->QEL_QTDEST)),TamSx3("QEL_TAMLOT")[1])
		QEL->QEL_QTDEST	:= Str(SuperVal(QEL->QEL_QTDEST),TamSx3("QEL_TAMLOT")[1])
    	MsUnLock()
	EndIf	                        
	dbSelectArea('QEL')
	dbSetorder(1)
	dbSkip()
	
EndDo	
 
//Atualizacao da situacao do Ensaio Destrutivo
dbSelectArea('QE7')
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QE7'))
While !Eof() .And. QE7_FILIAL == xFilial('QE7')

    IncProc(cText+" QE7")   
	RecLock('QE7',.F.)
	QE7->QE7_ENSDES := "2"
	MsUnLock()
	dbSkip()
	
EndDo

//Atualizacao da situacao do Ensaio Destrutivo
dbSelectArea('QE8')
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())      
dbSeek(xFilial('QE8'))
While !Eof() .And. QE8_FILIAL == xFilial('QE8')

    IncProc(cText+" QE8")   
	RecLock('QE8',.F.)
	QE8->QE8_ENSDES := "2"
	MsUnLock()
	dbSkip()
	
EndDo

dbSelectArea('QEK')
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QEK'))
While !Eof() .And. (QEK_FILIAL == xFilial('QEK'))

	//Atualizacao Filial+Codigo do responsavel referente as Entradas
    IncProc(cText+" QEK")   
	If !Empty(QEK->QEK_SOLIC) .And. Empty(QEK->QEK_FILMAT)
		If lIntGPE
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QEK->QEK_SOLIC)
				RecLock('QEK',.F.)
				QEK->QEK_SOLIC  := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QEK->QEK_SOLIC)
				QEK->QEK_FILMAT := xFilial('SRA')
				MsUnLock()		
		    EndIf   
		Else
			RecLock('QEK',.F.)
			QEK->QEK_FILMAT := xFilial('QAA')
			MsUnLock()		
		EndIf
	EndIf
	                              
	//Atualizacao da Situacao das Entradas com medicoes e sem laudos definidos
	If QEK->QEK_SITENT == "1" 
		dbSelectArea('QER')
		dbSetOrder(1)
		If dbSeek(xFilial('QER')+QEK->(QEK_PRODUT+QEK_REVI+QEK_FORNEC+QEK_LOJFOR+dTos(QEK_DTENTR)+QEK_LOTE))
			RecLock("QEK",.F.)
			QEK->QEK_SITENT := "7"
			MsUnlock()
		EndIf	
	EndIf		

	//Atualizacao do controle de NNCs	
	If !Empty(QEK->QEK_NNC)
		dbSelectArea('QEM')
		dbSetOrder(1)
		If dbSeek(xFilial('QEM')+QEK->QEK_NNC)	
			RecLock('QEM',.F.)
			QEM->QEM_FORNEC := QEK->QEK_FORNEC
			QEM->QEM_LOJFOR := QEK->QEK_LOJFOR
			QEM->QEM_PRODUT := QEK->QEK_PRODUT
			QEM->QEM_LOTE   := QEK->QEK_LOTE
			QEM->QEM_DTENTR := QEK->QEK_DTENTR
			QEM->QEM_GRUPO  := QEK->QEK_GRUPO
			MsUnLock()			
		EndIf	
	EndIf

	dbSelectArea('QEK')
	dbSetorder(1)      
	dbSkip()
	
EndDo	          

//Atualizacao da Filial+Codigo do responsavel referente as medicoes
dbSelectArea('QER') 
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QER'))
While !Eof() .And. QER_FILIAL == xFilial('QER')
	
    IncProc(cText+" QER")    
	If Empty(QER->QER_FILMAT)
		If lIntGPE  
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QER->QER_ENSR)
				RecLock('QER',.F.)
				QER->QER_ENSR   := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QER->QER_ENSR)
				QER->QER_FILMAT := xFilial('SRA')
				MsUnLock()		
		    EndIf
	    Else
			RecLock('QER',.F.)
			QER->QER_FILMAT := xFilial('QAA')
			MsUnLock()		
	    EndIf             
    EndIf
	dbSelectArea('QER') 
	dbSetorder(1)
	dbSkip()            
		
EndDo

//Atualizacao da Filial+Codigo do responsavel pela Equipe de Follow-Up
dbSelectArea('QE5') 
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QE5'))
While !Eof() .And. QE5_FILIAL == xFilial('QE5')
	
    IncProc(cText+" QE5")   
	If Empty(QE5->QE5_FILRES)
		If lIntGPE
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QE5->QE5_RESPON)
				RecLock('QE5',.F.)
				QE5->QE5_FILRES := SRA->RA_FILIAL
				QE5->QE5_RESPON := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QE5->QE5_RESPON)
				MsUnLock()		
		    EndIf               
		Else
			dbSelectArea('QAA')
			dbSetorder(1)
			If dbSeek(xFilial('QAA')+QE5->QE5_RESPON)
				RecLock('QE5')
				QE5->QE5_FILRES := QAA->QAA_FILIAL
				MsUnLock()
			EndIf		
		EndIf
	Endif
	dbSelectArea('QE5')
	dbSetorder(1)
	dbSkip()

EndDo

//Atualizacao Filial+Codigo do responsavel referente as Entradas Inconsistentes
dbSelectArea('QEP') 
dbSetorder(1)
dbGoTop()
ProcRegua(LastRec())
dbSeek(xFilial('QEP'))
While !Eof() .And. QEP_FILIAL == xFilial('QEP')
    
    IncProc(cText+" QEP")   
	If !Empty(QEP->QEP_SOLIC) .And. Empty(QEP->QEP_FILMAT)
		If lIntGPE
			dbSelectArea('SRA')
			dbSetorder(1)
			If dbSeek(xFilial('SRA')+QEP->QEP_SOLIC)
				RecLock('QEP',.F.)
				QEP->QEP_SOLIC  := SM0->M0_CODIGO+xFilial('SRA')+AllTrim(QEP->QEP_SOLIC)
				QEP->QEP_FILMAT := xFilial('SRA')
				MsUnLock()		
		    EndIf
		Else    
			RecLock('QEP',.F.)
			QEP->QEP_FILMAT := xFilial('QAA')
			MsUnLock()		
		EndIf          
	EndIf

	dbSelectArea('QEP') 
	dbSetorder(1)
	dbSkip()
	
EndDo
           
Return(NIL)
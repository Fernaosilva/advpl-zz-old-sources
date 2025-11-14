#INCLUDE "QIEM020.CH"
#INCLUDE "PROTHEUS.CH"


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o	 Ё QIEM020	Ё Autor Ё Vera Lucia S.Simoes   Ё Data Ё 28/05/98 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Programa Atualizacao de Situacao e Skip-Lote 			  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso		 Ё Generico 												  Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё			ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.			  Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data	Ё BOPS Ё  Motivo da Alteracao 					  Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁPaulo EmidioЁ04/05/01ЁMETA  ЁAlterado programa para que os indices se- Ё╠╠
╠╠Ё			   Ё	    Ё 	   Ёpela rotina padrao do sistema.			  Ё╠╠
╠╠ЁPaulo EmidioЁ15/05/01Ё003568ЁAlterado programa para que nao seja reali-Ё╠╠
╠╠Ё			   Ё	    Ё 	   Ёzada a media dos ultimos 12 meses no IQFA,Ё╠╠
╠╠Ё			   Ё	    Ё 	   Ёpois o mesmo se mantem atualizado no mes  Ё╠╠
╠╠Ё			   Ё	    Ё 	   Ёselecionado.							  Ё╠╠
╠╠юддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Function QIEM020()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Variaveis 										     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local lCont     := .F.
Local oDlg 
Local oGet_1
Local oGet_2
Local cTit      := OemToAnsi(STR0001) //"Atualiza┤└o Situacao e Skip-Lote"
Local lQiem021  := ExistBlock("QIEM021") 

Private cIE020Mes := StrZero(Month(MsDate()),2)
Private cIE020Ano := Str(Year(MsDate()),4)

DEFINE MSDIALOG oDlg TITLE cTit FROM 150,3 TO 300,400 OF oMainWnd PIXEL

@ 020, 003 Say TitSX3("QEV_ANO")[1] SIZE 35,7 OF oDlg PIXEL   
@ 035, 003 Say TitSX3("QEV_MES")[1] SIZE 25,7 OF oDlg PIXEL   

@ 019, 040 MSGET oGet_1 VAR cIE020Ano PICTURE PesqPict("QEV","QEV_ANO") F3 "QEV" ;
	Valid ExistCpo("QEV",cIE020Ano,1)  SIZE 32,10 OF oDlg PIXEL
	
@ 034,40 MSGET oGet_2 VAR cIE020Mes PICTURE PesqPict("QEV","QEV_MES") ;
	Valid Val(cIE020Mes) > 0 .And. Val(cIE020Mes) < 13 .And.;
		Eval({|| cIE020Mes:=StrZero(Val(cIE020Mes),2),oGet_2:Refresh(),.T. }) .And.;
		ExistCpo("QEV",cIE020Ano+cIE020Mes,1) SIZE 32,10 OF oDlg PIXEL

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| lCont := .T.,oDlg:End()},{|| lCont:=.f.,oDlg:End()})

If lCont

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Executa a Atualizacao Automatica Situacao e Skip-Lote via RDMAKE 	Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  lQiem021

		Begin Transaction
			ProcQDO({|| ExecBlock("QIEM021",.F.,.F.)},,,.T.,)
		End Transaction

	Else

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Executa a Atualizacao Automatica Situacao e Skip-Lote via padrao 	Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		Processa({||Qiem021Atu(cIE020Mes,cIE020Ano)})	

	EndIf           
	
EndIf                               

Return(NIL)    


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁQIEM021ATUЁ Autor ЁPaulo Emidio de Barros ЁData  Ё03/05/2001Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Atualizacao Automatica Situacao e Skip-Lote para os        Ё╠╠
╠╠Ё          Ё Produtos/Fornecedores marcados para atualizacao ("S")      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё QIEM020                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function Qiem021Atu(cIE020Mes,cIE020Ano)	

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define as variaveis utilizadas na Rotina								Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local lAtual   := .F.
Local nNotaMin
Local nI
Local cMvAssIQS 
Local nMvIQSQua 
Local mMvIQSAss 
Local cMvUtSk25 
Local lVerIQSQua 
Local cMvSklIQS 
Local aQEX 
Local aTamSkl
Local lAtualiza 
Local nIQS
Local cFor	 
Local cProd	 
Local lAtuSit 
Local nIndice 
Local cSitu := ' '   // inicializar para nЦo dar error.log quando nЦo existir cadastro de classes situaГЦo.
Local cCateg
Local cSituAnt
Local cSkipAnt
Local cSkip	 
Local cUnidAnt 
Local cEspec	
Local cCodAnt	
Local lAtuSkip
Local nMedia 
Local nNota 
Local nPos

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva as areas correntes				 								Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local aSaveSA5 := SA5->(GetArea())
Local aSaveQEF := QEF->(GetArea())
Local aSaveQEG := QEG->(GetArea())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se existe o Indice Qualidade gerado para este mes/ano          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEV")
dbSetOrder(1)
If !dbSeek(xFilial("QEV")+cIE020Ano+cIE020Mes)
	Help(" ",1,"QE_NAOINQU")	// Indice de Qualidade nao foi gerado para este mes ano
	Return(.F.)
Endif

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a Tabela de Criterios do Skip-Lote est═ cadastrada          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEX")
dbSetOrder(1)
If !dbSeek(xFilial("QEX"))
	Help(" ",1,"M020CSLVAZ")	// Favor cadastrar os Criterios do Skip-Lote
	Return(.F.)
EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define a nota minima do Skip-Lote 										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nNotaMin := QEX_VLSUP

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Situacao pode ser Assegurado sem IQS									Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMvAssIQS := GetMv("MV_QASSIQS")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IQS minimo para Situacao Qualificado									Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nMvIQSQua := GetMv("MV_QIQSQUA")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё IQS minimo para Situacao Assegurado										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
mMvIQSAss := GetMv("MV_QIQSASS")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define se sera utilizado o Skip-Lote de 25% 							Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMvUtSk25 := GetMv("MV_QUTSK25")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica o IQS qualificado se existir a categoria igual a 3				Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lVerIQSQua := .F.

dbSelectArea("QEG")
dbSetOrder(1)
dbSeek(xFilial("QEG"))
While QEG_FILIAL == xFilial("QEG") .And. !Eof()
	If QEG_CATEG == "3"
		lVerIQSQua := .T.
		Exit
	EndIf
	dbSkip()
EndDo

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Skip-Lote vinculado ao IQS												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cMvSklIQS := GetMv("MV_QSKLIQS")

If cMvSklIQS == "S"

	// Guarda o arquivo em vetor para simular o dbskip(-1)
	aQEX := {}
	dbselectArea("QEX")
	dbSetOrder(1)
	dbSeek(xFilial("QEX"))
	While QEX_FILIAL == xFilial("QEX") .And. !Eof()
		Aadd(aQEX, QEX_VLSUP)
		dbSkip()
	EndDo
EndIf

dbSelectArea("SA5")
dbSetOrder(2)

// Define o tamanho do campo Skip-Lote
aTamSkl := TamSX3("A5_SKPLOT")

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona os Indices gerados no mes/ano determinado                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("QEV")
dbSetOrder(1)
dbSeek(xFilial("QEV")+cIE020Ano+cIE020Mes)

//Inicia a regua de processamento                   
ProcRegua(LastRec())

While !Eof() .And. (QEV_FILIAL+QEV_ANO+QEV_MES) ==;
	xFilial("QEV")+cIE020Ano+cIE020Mes  

	IncProc()

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Fornecedor/Produto est═ marcado para atualizacao 			Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lAtualiza := .F.
	
	dbSelectArea("SA5")
	dbSetOrder(2)
	If dbSeek(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC)
		While !Eof() .And. (A5_FILIAL+A5_PRODUTO+A5_FORNECE) ==;
			(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC) 
			If A5_ATUAL == "S" 
				lAtualiza := .T.
				Exit
			EndIf
			dbSkip()
		EndDo		
	EndIf  
	
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica o numero de entradas necessarios para alterar a situaГЦo do Fornecedor	   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If lAtualiza          
		If SA5->(FieldPos("A5_DIASSIT")) > 0
			If SA5->A5_DIASSIT > QEV->QEV_LOTENT
				lAtualiza := .F.
			EndIf
		EndIf	
	EndIf	
	
	If !lAtualiza
		dbSelectArea("QEV")
		dbSkip()
		Loop
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Obtem a nota de IQS do Fornecedor										Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("SA2")
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+QEV->QEV_FORNEC)
		If A2_FATAVA == 0 .And. Empty(A2_DTAVA)
			nIQS := 999.99
		Else
			nIQS := A2_FATAVA
		EndIf
	Else
		dbSelectArea("QEV")
		dbSkip()
		Loop
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Guarda registro que est═ posicionado no QEV								Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("QEV")
	cFor	:= QEV_FORNEC
	cProd	:= QEV_PRODUT

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Define a atualizacao automatica da Situacao								Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	lAtuSit := .f.
	nIndice := QEV_IQFA	// Atualizacao pelo IQF Acumulado

	If nIndice <> 999.99
		// Identifica a Classe da Situacao
		dbSelectArea("QEG")
		dbSetOrder(2)
		dbSeek(xFilial("QEG")+Str(nIndice,6,2), .T.)
		If !Eof() .And. QEG_FILIAL == xFilial("QEG")
			lAtuSit := .t.
		EndIf
		
	EndIf

	If lAtuSit
		cSitu  := QEG_SITU
		cCateg := QEG_CATEG

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//ЁSe for assegurado (Categoria 1-> Skip-Lote Total), verifica o IQS		Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If QEG_CATEG == "1" 
			If cMvAssIQS == "N" .And. nIQS <> 999.99 .And. nIQS < mMvIQSAss 
				// Muda Situacao p/ Qualificado (Categ. 2-> Skip-Lote 25%)
				dbSetOrder(1)
				dbSeek(xFilial("QEG"))
				While QEG_FILIAL == xFilial("QEG") .And. !Eof()
					If QEG_CATEG == "2"
						cSitu  := QEG_SITU
						cCateg := QEG_CATEG
						Exit
					EndIf
					dbSkip()
				EndDo
			EndIf

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se Sit. for Asseg. ou Qualif. (Categoria  2 -> Skip-Lote Total ou 25%)  Ё
		//Ё Verifica se o IQS ┌ >= a Nota minima p/ Qualificado  					Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		ElseIf QEG_CATEG $ "2"	// Skip-Lote Total ou 25%  ( Asseg. ou Qualif. )
			If lVerIQSQua .And. nIQS <> 999.99 .And. nIQS < nMvIQSQua
				// Muda Situacao p/ Pre-Qualificado (Categ. 3-> Sem Skip-Lote)
				dbSetOrder(1)
				dbSeek(xFilial("QEG"))
				While QEG_FILIAL == xFilial("QEG") .And. !Eof()
					If QEG_CATEG == "3"
						cSitu  := QEG_SITU
						cCateg := QEG_CATEG
						Exit
					EndIf
					dbSkip()
				EndDo
			EndIf
		EndIf

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualiza Situacao para todas as lojas do Fornecedor						Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SA5")
		dbSetOrder(2)
		dbSeek(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC)
		While !Eof() .And. (A5_FILIAL+A5_PRODUTO+A5_FORNECE) ==;
			(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC)

			If A5_ATUAL == "S"
				If cSitu <> A5_SITU
				
					// Guarda a Situacao e Skip-Lote anteriores
					cSituAnt := A5_SITU
					cSkipAnt := A5_SKPLOT
					cSkip	 := A5_SKPLOT

					// Guarda a Unidade do Skip-Lote anterior
					dbSelectArea("QEF")
					dbSetOrder(1)
					dbSeek(xFilial("QEF")+cSkipAnt)
					cUnidAnt := QEF_UNSKLT
                    
					lContSA5 := .F.
					
					dbSelectArea("SA5")  
					If FieldPos("A5_TIPATU") > 0
						lContSA5 := If(A5_TIPATU $ "0/2 ",.T.,.F.)     
					Else               
						lContSA5 := .T.
					EndIf            
					
					If lContSA5
						RecLock("SA5",.F.)
						lAtual       := .T.
						SA5->A5_SITU := cSitu
						MsUnLock()

						//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Gera historico da Situacao												Ё
						//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						cEspec	:= "MATA060T"
						cCodAnt	:= cSituAnt
						
						Qiem021His(cEspec,cCodAnt)
				
                    EndIf
					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Atualiza o Skip-Lote de acordo com a Situacao							Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

					// Se a nova categoria nao tem skip-lote associado
					If cCateg $ "3.4"		// Sem Skip-Lote e Nao Recebe
						cSkip := Space(aTamSkl[1])
					EndIf

					// Se a categoria ┌ skip-lote 25%, verifica o skip-lote:               
					If cMvUtSk25 == "S"
						If cCateg == "2" .And. (cUnidAnt == "D" .Or.;
							(cUnidAnt == "E" .And. QEF->QEF_QTDE > 4))
								
							// Assume o Skip-Lote "Controla 1 a cada 4 Entradas"
							dbSelectArea("QEF")
							dbSetOrder(2)
							For nI := 4 to 1 Step-1
								If dbSeek(xFilial("QEF")+"E"+Str(nI,4))
									cSkip := QEF->QEF_SKPLOT
									Exit
								EndIf
							Next nI
								
						EndIf              
							
					Else        
						
						If cCateg == "2" .And. (cUnidAnt == "D" .Or. cUnidAnt == "E")
								
							// Assume o Skip-Lote 
							dbSelectArea("QEF")
							dbSetOrder(2)
							If dbSeek(xFilial("QEF")+"E"+Str(QEF->QEF_QTDE,4),.T.)
								cSkip := QEF->QEF_SKPLOT
							EndIf
						EndIf              
							
					EndIf

					lContSA5 := .F.

					//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Se houve alteracao, grava o novo skip-lote								Ё
					//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If SA5->(FieldPos("A5_TIPATU")) > 0
						lContSA5 := If(SA5->A5_TIPATU $ "0/1 ",.T.,.F.)     
					Else               
						lContSA5 := .T.
					EndIf            
					
					If lContSA5
						If cSkip <> cSkipAnt 
							RecLock("SA5", .F.)
							SA5->A5_SKPLOT	:= cSkip
							MsUnLock()

							// Gera historico do Skip-Lote
							cEspec	:= "MATA060L"
							cCodAnt	:= cSkipAnt  
							Qiem021His(cEspec,cCodAnt)							
						EndIf                
					EndIf
				EndIf
				
			EndIf	
			dbSelectArea("SA5")
			dbSkip()
			
		EndDo
		
	EndIf

	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizacao Automatica do Skip-Lote  									Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("QEV")
	
	// Flag que controla se atualiza o Skip-Lote
	lAtuSkip := .F.
                            
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualizacao pelo QIF Acumulado											Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nMedia := QEV_IQFA	
	If QEV_IQFA <> 999.99

		dbSelectArea("QEX")
		
		// Verifica se o Skip-Lote est═ vinculado ao IQS
		If cMvSklIQS == "S"
		
			// Calcula nova media com o IQS
			nNota := Iif(nIQS<>999.99,(nMedia+nIQS)/2, nMedia)

			// Verifica em que faixa do Criterio Skip-Lote se encontra
			dbSeek(xFilial("QEX")+Str(nNota,6,2), .T.)
			If !Eof() .And. QEX_FILIAL == xFilial("QEX")
				lAtuSkip := .T.
			EndIf

			If nIQS == 999.99
			
				// Sem IQS, utiliza 2 faixas anteriores
				nPos := Ascan(aQEX,QEX_VLSUP)
				nPos := If(nPos>2,nPos-2,1)

				// Posiciona no arquivo a faixa correspondente
				dbSeek(xFilial("QEX")+Str(aQEX[nPos],6,2))

			ElseIf nIQS < nNotaMin
			
				// Posiciona na 1a. faixa
				dbSeek(xFilial("QEX"))
			
			EndIf
			
		Else

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica em que faixa do Criterio Skip-Lote se encontra					Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSeek(xFilial("QEX")+Str(nMedia,6,2), .T.)
			If !Eof() .And. QEX_FILIAL == xFilial("QEX")
				lAtuSkip := .T.
			EndIf
			
		EndIf

		If lAtuSkip

			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Atualiza Skip-Lote para todas as lojas do Fornecedor						Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SA5")  
			dbSetOrder(2)			
			dbSeek(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC)
			While !Eof() .And. (A5_FILIAL+A5_PRODUTO+A5_FORNECE) ==;
				(xFilial("SA5")+QEV->QEV_PRODUT+QEV->QEV_FORNEC)

				cSkip := QEX->QEX_SKPLOT

				// Grava novo Skip-Lote para todas as lojas do fornecedor
				If A5_ATUAL == "S"

					// Identifica a Classe da Situacao do Prod/Fornec/Loja
					dbSelectArea("QEG")
					dbSetOrder(1)
					dbSeek(xFilial("QEG")+cSitu)

					If QEG_CATEG $ "3.4"		// Sem Skip-Lote e Nao Recebe
						cSkip := Space(aTamSkl[1])

					ElseIf QEG_CATEG == "2"	// Skip-Lote 25%
					
						// Verifica a Unidade do novo Skip-Lote
						dbSelectArea("QEF")
						dbSetOrder(1)
						dbSeek(xFilial("QEF")+cSkip)

						// Se nao for Controla 1/Doc. Entrada, passa p/ 1/4
						If cMvUtSk25 == "S"
							If (QEF_UNSKLT == "D" .Or. (QEF_UNSKLT == "E" .And. QEF_QTDE > 4))
							
								// Assume o Skip-Lote "Controla 1 a cada 4 Entradas"
								dbSetOrder(2)
								For nI := 4 to 1 Step-1
									If dbSeek(xFilial("QEF")+"E"+Str(nI,4))
										cSkip := QEF_SKPLOT
										Exit
									EndIf
								Next nI

							EndIf
						Else 
							cSkip := QEF_SKPLOT
						EndIf	
					EndIf
					
					lContSA5 := .F.
					
					dbSelectArea("SA5")
					If FieldPos("A5_TIPATU") > 0
						lContSA5 := If(A5_TIPATU $ "0/1 ",.T.,.F.)     
					Else               
						lContSA5 := .T.
					EndIf            
					
					If lContSA5
						If cSkip <> A5_SKPLOT 
					
							//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Atualiza o Skip-Lote 													Ё
							//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							cSkipAnt := A5_SKPLOT

							RecLock("SA5", .F.)
							SA5->A5_SKPLOT	:= cSkip
							MsUnLock()           
						
							lAtual := .T.

							// Gera historico do Skip-Lote
							cEspec	:=      "MATA060L"
							cCodAnt	:= cSkipAnt
						
							Qiem021His(cEspec,cCodAnt)

						EndIf
					EndIf
				EndIf
				dbSelectArea("SA5")
				dbSkip()

			EndDo
		EndIf
	EndIf

	dbSelectArea("QEV")
	dbSkip()                        
	
EndDo

If lAtual
	MsgInfo(OemToAnsi(STR0005),OemToAnsi(STR0006)) //"Atualizacao realizada com sucesso"###"Atencao"

Else
	MsgInfo(OemToAnsi(STR0007),OemToAnsi(STR0008)) //"Atualizacao nao foi necessaria"###"Atencao"

EndIf

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё restaura as areas correntes				 								Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RestArea(aSaveSA5)
RestArea(aSaveQEF)
RestArea(aSaveQEG)

Return(NIL)                                                              


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    ЁQIEM021HISЁ Autor ЁPaulo Emidio de Barros ЁData  Ё03/05/2001Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Grava Historico                                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё QIEM020                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
Static Function Qiem021His(cEspec,cCodAnt)
Local cChvHis
Local nSaveSX8 := GetSX8Len()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta chave para o Historico											Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

DbSelectArea("QA3")
QA3->(DbSetOrder(1))
If cEspec == "MATA060T"
	If QA3->(dbSeek(xFilial("SA5")+"MATA060T"+SA5->A5_CHAVE,.T.))
		cChvHis := SA5->A5_CHAVE
		RecLock("QA3",.F.)
	Else 
		DbSelectArea("SA5")
		SA5->(DbSetOrder(1))
		If DbSeek(xFilial("SA5")+SA5->A5_FORNECE+SA5->A5_LOJA+SA5->A5_PRODUTO)		
			cChvHis := SA5->A5_CHAVE
			RecLock("QA3",.T.)
		Endif
	Endif
Else	     
	cChvHis := QA_SXESXF("SA5","A5_CHAVE",,6)
	While ( GetSX8Len() > nSaveSx8 )
		ConfirmSX8()
	EndDo
	RecLock("QA3",.T.)
EndIf 
		
QA3->QA3_FILIAL := xFilial("QA3")
QA3->QA3_ESPEC  := cEspec
QA3->QA3_CHAVE  := cChvHis
QA3->QA3_TEXTO  := OemToAnsi(STR0009) //"Atualizado automaticamente pelo sistema."
QA3->QA3_DATA   := dDataBase
QA3->QA3_DATINV := Inverte(dDataBase)
QA3->QA3_ANT    := cCodAnt
MsUnLock()

Return(NIL)

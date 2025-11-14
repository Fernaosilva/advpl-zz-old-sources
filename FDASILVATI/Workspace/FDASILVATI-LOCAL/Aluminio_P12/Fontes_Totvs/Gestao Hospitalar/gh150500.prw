#INCLUDE "protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ-ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³GH150500  ³ Autor ³ MICROSIGA             ³ Data ³ 18/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄ-ÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Funcao Principal                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Hospitalar                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GH150500()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH150500]","Aguarde , processando preparação dos arquivos")

Return()


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcATU   ³ Autor ³                       ³ Data ³  /  /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)

			Begin Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de perguntas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Perguntas...")
			cTexto += GeraSX1()

			End Transaction
	
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH150500] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao FIS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit	
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ GeraSX1  ³ Autor ³ MICROSIGA             ³ Data ³   /  /   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Verifica as perguntas incluindo-as caso nao existam        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Uso Generico.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSX1()
	Local aArea 			:= GetArea()
	Local aRegs 			:= {}
	Local i	  					:= 0
	Local j     			:= 0
	Local lInclui		:= .F.
	Local aHelpPor	:= {}
	Local aHelpSpa	:= {}
	Local aHelpEng	:= {}
	Local cTexto   := ''
	Local aPerg 			:= {"HSPR29","HSPR31", "HSPR34"} //Conjuntos de perguntas a serem criados
	Local nPerg 			:= 0

	// Cria grupo de perguntas identicas para os fontes definidos no vetor aPerg
	For nPerg:=1 to Len(aPerg)
	 DbSelectArea("SX1")
	 DbSetOrder(1)
	 DbSeek(aPerg[nPerg])
	 While !SX1->(Eof()) .And. SX1->X1_GRUPO == PADR(aPerg[nPerg], Len(SX1->X1_GRUPO))
	  RecLock("SX1", .F.)
	   DbDelete()
	  MsUnlock()
	  SX1->(DbSkip())
	 End
	 
		aRegs:= {}
		AADD(aRegs,{aPerg[nPerg],"01","Do setor ?                    ","Do setor                      ","Do setor                      ","MV_CH1","C",02,00,00,"G","                                                            ","MV_PAR01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"02","Até o setor ?                 ","Ate o setor                   ","Ate o setor                   ","MV_CH2","C",02,00,00,"G","                                                            ","MV_PAR02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"03","Do profissional ?             ","Do medico                     ","Do medico                     ","MV_CH3","C",06,00,00,"G","                                                            ","MV_PAR03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"04","Até o profissional ?          ","Ate o medico                  ","Ate o medico                  ","MV_CH4","C",06,00,00,"G","                                                            ","MV_PAR04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"05","Do plano ?                    ","Do plano                      ","Do plano                      ","MV_CH5","C",06,00,00,"G","                                                            ","MV_PAR05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"06","Até o plano ?                 ","Ate o plano                   ","Ate o plano                   ","MV_CH6","C",06,00,00,"G","                                                            ","MV_PAR06       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","@!                                      "})
		AADD(aRegs,{aPerg[nPerg],"07","Referência (MM/AAAA) ?        ","Mes/Ano referencia            ","Mes/Ano referencia            ","MV_CH7","C",07,00,00,"G","                                                            ","MV_PAR07       ","               ","               ","               ","05/2007                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99/9999                                 "})
		AADD(aRegs,{aPerg[nPerg],"08","Nro meses média ?             ","Nro Ret Meses                 ","Nro Ret Meses                 ","MV_CH8","N",02,00,00,"G","                                                            ","MV_PAR08       ","               ","               ","               "," 5                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","99                                      "})
		AADD(aRegs,{aPerg[nPerg],"09","Ordenar por ?                 ","Ordem de impressao            ","Ordem de impressao            ","MV_CH9","N",01,00,01,"C","                                                            ","MV_PAR09       ","Mes Ref.       ","               ","               ","                                                            ","               ","Total          ","               ","               ","                                                            ","               ","Média          ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
		AADD(aRegs,{aPerg[nPerg],"10","Gráfico ?                     ","Emite grafico                 ","Emite grafico                 ","MV_CHA","N",01,00,01,"C","                                                            ","MV_PAR10       ","Nenhum         ","               ","               ","                                                            ","               ","Mês Ref.       ","               ","               ","                                                            ","               ","Total          ","               ","               ","                                                            ","               ","Média          ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
		AADD(aRegs,{aPerg[nPerg],"11","Impressora ?                  ","Impressora                    ","Impressora                    ","MV_CHB","C",06,00,00,"G","HS_ValidaImp()                                              ","MV_PAR11       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})
		 
		dbSelectArea("SX1")
		dbSetOrder(1)
		For i := 1 To Len(aRegs)
		 lInclui := !dbSeek(PADR(aPerg[nPerg], Len(SX1->X1_GRUPO)) + aRegs[i,2])
		 RecLock("SX1", lInclui)
		  For j := 1 to FCount()
		   If j <= Len(aRegs[i])
		    FieldPut(j,aRegs[i,j])
		   Endif
		  Next
		 MsUnlock()
		
		 aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
		 IF i == 1
		 	AADD(aHelpPor,"Informe o código inicial do intervalo  ")
				AADD(aHelpPor,"de setores a serem considerados na     ")
				AADD(aHelpPor,"geração do relatório.                  ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Setores.                   ")
		 ELSEIF i==2
		 	AADD(aHelpPor,"Informe o código final do intervalo de ")
				AADD(aHelpPor,"setores a serem considerados na geração")
				AADD(aHelpPor," do relatório.                         ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Setores.                   ")
		 ELSEIF i==3
		 	AADD(aHelpPor,"Informe o código inicial do intervalo  ")
				AADD(aHelpPor,"de profissionais a serem considerados  ")
				AADD(aHelpPor,"na geração do relatório.               ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Profissionais.             ")
		 ELSEIF i==4
		 	AADD(aHelpPor,"Informe o código final do intervalo de ")
				AADD(aHelpPor,"profissionais a serem considerados na  ")
				AADD(aHelpPor,"geração do relatório.                  ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Profissionais.             ")
		 ELSEIF i==5
		 	AADD(aHelpPor,"Informe o código inicial do intervalo  ")
				AADD(aHelpPor,"de planos a serem considerados na      ")
				AADD(aHelpPor,"geração do relatório.                  ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Convênio X Planos.         ")
		 ELSEIF i==6
		 	AADD(aHelpPor,"Informe o código final do intervalo de ")
				AADD(aHelpPor,"de planos a serem considerados na      ")
				AADD(aHelpPor,"geração do relatório.                  ")
				AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
				AADD(aHelpPor,"Cadastro de Convênio X Planos.         ")
		 ELSEIF i==7
		  AADD(aHelpPor,"Informe o mês/ano de referência, a ser ")
		  AADD(aHelpPor,"considerado na geração do relatório.   ")
		 ELSEIF i==8
		  AADD(aHelpPor,"Informe a quantidade de meses          ")
		  AADD(aHelpPor,"retroativos, baseando-se no mês de     ")
		  AADD(aHelpPor,"referência informado anteriormente.    ")
		  AADD(aHelpPor,"Os meses informados neste campo serão  ")
		  AADD(aHelpPor,"utilizados para o cálculo da média de  ")
		  AADD(aHelpPor,"Agendamentos.                          ")
		 ELSEIF i==9
		  AADD(aHelpPor,"Informe a ordem para a apresentação das")
		  AADD(aHelpPor,"informações. Se por 'Mês', 'Total' ou  ")
		  AADD(aHelpPor,"'Media'.                               ")
		 ELSEIF i==10
		  AADD(aHelpPor,"Selecione o item a ser considerado no  ")
		  AADD(aHelpPor,"gráfico cartesiano.                    ")
		  AADD(aHelpPor,"Se por 'Mês de Referência', 'Total'    ")
		  AADD(aHelpPor,"'Media'  ou 'Nenhum', caso não haja    ")
		  AADD(aHelpPor,"interesse na emissão do gráfico.       ")
		 ELSEIF i==11
		  AADD(aHelpPor,"Informe a impressora que fará a emissão")
		  AADD(aHelpPor,"do relatório. Esta informação é        ")
		  AADD(aHelpPor,"somente para a verificação da          ")
		  AADD(aHelpPor,"quantidade de linhas e a escolha da    ")
		  AADD(aHelpPor,"impressora mais adequada.              ")
		  AADD(aHelpPor,"As configurações de impressão serão    ")
		  AADD(aHelpPor,"feitas a seguir, na aba 'Impressão'.   ")
		  AADD(aHelpPor,"Tecla <F3> disponível para consulta ao ")
		  AADD(aHelpPor,"Cadastro de Impressoras.               ")
		 ENDIF
		 PutSX1Help("P." + aPerg[nPerg] + strzero(i,2) + ".",aHelpPor,aHelpEng,aHelpSpa)
		 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")
	
		Next
	
	Next
	RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))
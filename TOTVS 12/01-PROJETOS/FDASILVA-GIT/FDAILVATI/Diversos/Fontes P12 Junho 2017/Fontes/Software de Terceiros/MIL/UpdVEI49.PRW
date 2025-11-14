#INCLUDE "Protheus.ch"
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdVEI49  ³ Autor ³ Rafael / Andre        ³ Data ³ 25/09/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Tarefas do atendimento de veiculo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Veiculos                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdVEI49() // Para maiores detalhes sobre a utlizacao deste fonte leia o boletim
						 // "Inclusao de SubFaixas na Tabela de Frete, Tarifa e Ajuste de Tabelas".
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFICINA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
If ( lOpen := MyOpenSm0Ex() )

	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
		
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 14 //SIGAOFI
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(11)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			OFIAtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Perguntes...")
//			OFIAtuSX1()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Parametros...")
//			OFIAtuSX6()   
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//			IncProc("Analisando Help...")		
//			AjustaHelp()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			OFIAtuSXB()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Indices...")
			VEIAtuSIX()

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
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return(.T.)

/*/ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function OFIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO','X2_DISPLAY'}

Aadd(aSX2,{'VAX','','VAX990','CADASTRO DE TAREFAS','CADASTRO DE TAREFAS','CADASTRO DE TAREFAS','','E',0,'','','S',14,''})
Aadd(aSX2,{'VAY','','VAY990','MOVIMENTACAO DE TAREFAS','MOVIMENTACAO DE TAREFAS','MOVIMENTACAO DE TAREFAS','','E',0,'','','S',14,''})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
DbSetOrder(1)
DbSeek("VV1")

cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !MsSeek(aSX2[i,1])
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/


Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  :=1

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO' ,'X3_TITSPA' ,'X3_TITENG'   ,'X3_DESCRIC'             ,'X3_DESCSPA'           ,'X3_DESCENG'          ,'X3_PICTURE','X3_VALID'      ,'X3_USADO'                                                                                                                                  ,'X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV'      ,'X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

Aadd(aSX3,{'VAI','41','VAI_TAREXE','C',70,0,'Tarefas Exec','Tarefas Exec','Tarefas Exec','Tarefas a Executar','Tarefas a Executar','Tarefas a Executar','!!!!!!/!!!!!!/!!!!!!/!!!!!!/!!!!!!/!!!!!!/',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','A','R',,,,,,,,,,'1','S',,,,'N','N',})
aHelpPor := {"Informe as tarefas que o","usuario pode executar."}
aHelpEng := {"Informe as tarefas que o","usuario pode executar."}
aHelpSpa := {"Informe as tarefas que o","usuario pode executar."}
PutHelp("PVAI_TAREXE",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VS9','21','VS9_SEQTAR','C',6,0,'Seq Tarefas','Seq Tarefas','Seq Tarefas','Sequencia Tarefas','Sequencia Tarefas','Sequencia Tarefas','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'N','V','R',,,,,,,,,,,,,,,'N','N',})
aHelpPor := {"Informe as tarefas que o","usuario pode executar."}
aHelpEng := {"Informe as tarefas que o","usuario pode executar."}
aHelpSpa := {"Informe as tarefas que o","usuario pode executar."}
PutHelp("PVS9_SEQTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','01','VAX_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Filial."}
aHelpEng := {"Informe a Filial."}
aHelpSpa := {"Informe a Filial."}
PutHelp("PVAX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','02','VAX_CODTAR','C',6,0,'Cod Tarefa','Cod Tarefa','Cod Tarefa','Codigo da Tarefa','Codigo da Tarefa','Codigo da Tarefa','@!S6','EXISTCHAV("VAX",M->VAX_CODTAR,1)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S','A',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Codigo da Tarefa."}
aHelpEng := {"Informe o Codigo da Tarefa."}
aHelpSpa := {"Informe o Codigo da Tarefa."}
PutHelp("PVAX_CODTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','03','VAX_DESTAR','C',30,0,'Desc Tarefa','Desc Tarefa','Desc Tarefa','Descricao da Tarefa','Descricao da Tarefa','Descricao da Tarefa','@!S30',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao da Tarefa."}
aHelpEng := {"Informe a Descricao da Tarefa."}
aHelpSpa := {"Informe a Descricao da Tarefa."}
PutHelp("PVAX_DESTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','04','VAX_TIPPAG','C',2,0,'Tipo Pagto','Tipo Pagto','Tipo Pagto','Tipo Pagto Relacionado','Tipo Pagto Relacionado','Tipo Pagto Relacionado','@!','Vazio() .or. ExistCpo("VSA",M->VAX_TIPPAG)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SAV',1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Tipo de Pagamento","relacionado a Tarefa."}
aHelpEng := {"Informe o Tipo de Pagamento","relacionado a Tarefa."}
aHelpSpa := {"Informe o Tipo de Pagamento","relacionado a Tarefa."}
PutHelp("PVAX_TIPPAG",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','05','VAX_DESPAG','C',20,0,'Desc Pagto','Desc Pagto','Desc Pagto','Desc Tipo Pagto','Desc Tipo Pagto','Desc Tipo Pagto','@!','',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(!Inclui,Posicione("VSA",1,xFilial("VSA")+VAX->VAX_TIPPAG,"VSA_DESPAG"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'Posicione("VSA",1,xFilial("VSA")+VAX->VAX_TIPPAG,"VSA_DESPAG")',,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Descricao do Tipo de","Pagamento relacionado a Tarefa."}
aHelpEng := {"Informe a Descricao do Tipo de","Pagamento relacionado a Tarefa."}
aHelpSpa := {"Informe a Descricao do Tipo de","Pagamento relacionado a Tarefa."}
PutHelp("PVAX_DESPAG",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','06','VAX_REQTAR','C',70,0,'Pre-Requis.','Pre-Requis.','Pre-Requis.','Pre-Requisitos','Pre-Requisitos','Pre-Requisitos','!!!!!!/!!!!!!/!!!!!!/!!!!!!/!!!!!!/!!!!!!/',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe as Tarefas pre-requisitos a","essa Tarefa."}
aHelpEng := {"Informe as Tarefas pre-requisitos a","essa Tarefa."}
aHelpSpa := {"Informe as Tarefas pre-requisitos a","essa Tarefa."}
PutHelp("PVAX_REQTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)     

Aadd(aSX3,{'VAX','07','VAX_CHAMAD','C',1,0,'Mom. Geracao','Mom. Geracao','Mom. Geracao','Momento da Geracao','Momento da Geracao','Momento da Geracao','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(133)+Chr(128),,,,'S',,,,,'1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;8=Cancel.Atend.','1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;8=Cancel.Atend.','1=Gravacao;2=Finalizacao;3=Pelo Usuario;4=Pendente Aprovacao;5=PreAprovado;6=Aprovado;7=Reserva;8=Cancel.Reserva;8=Cancel.Atend.',,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o momento da geracao da Tarefa."}
aHelpEng := {"Informe o momento da geracao da Tarefa."}
aHelpSpa := {"Informe o momento da geracao da Tarefa."}
PutHelp("PVAX_CHAMAD",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','08','VAX_FUNCAO','C',30,0,'Funcao Exec','Funcao Exec','Funcao Exec','Funcao a Executar','Funcao a Executar','Funcao a Executar','@!','(Empty(M->VAX_FUNCAO).or.FindFunction(Alltrim(M->VAX_FUNCAO))).and.If(Empty(M->VAX_FUNCAO),M->VAX_EXEPAD:="1",.t.)',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a funcao a ser executada no","momento da execucao da Tarefa."}
aHelpEng := {"Informe a funcao a ser executada no","momento da execucao da Tarefa."}
aHelpSpa := {"Informe a funcao a ser executada no","momento da execucao da Tarefa."}
PutHelp("PVAX_FUNCAO",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','09','VAX_EXEPAD','C',1,0,'Exec Padrao','Exec Padrao','Exec Padrao','Executa Tela Padrao','Executa Tela Padrao','Executa Tela Padrao','@!','PERTENCE("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'"1"',,1,Chr(146)+Chr(65),,,,'S',,,,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,'!Empty(M->VAX_FUNCAO)',,,,'S',,,'N','N','N',})
aHelpPor := {"Informe se a Tela Padrao e' executada","momento da execucao da Tarefa."}
aHelpEng := {"Informe se a Tela Padrao e' executada","momento da execucao da Tarefa."}
aHelpSpa := {"Informe se a Tela Padrao e' executada","momento da execucao da Tarefa."}
PutHelp("PVAX_EXEPAD",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','10','VAX_TARBLQ','C',1,0,'Bloq Operac','Bloq Operac','Bloq Operac','Tarefa Bloqueia Operacao?','Tarefa Bloqueia Operacao?','Tarefa Bloqueia Operacao?','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'S','A','R',,,'0=Nao;1=Sim',,,,,,,,,,,,'N','N',})
aHelpPor := {"Informe se a Tarefa bloqueia","a Operacao."}
aHelpEng := {"Informe se a Tarefa bloqueia","a Operacao."}
aHelpSpa := {"Informe se a Tarefa bloqueia","a Operacao."}
PutHelp("PVAX_TARBLQ",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','11','VAX_OBRIGA','C',1,0,'Obrigatoria','Obrigatoria','Obrigatoria','Tarefa Obrigatoria?','Tarefa Obrigatoria?','Tarefa Obrigatoria?','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'S','A','R',,,'0=Nao;1=Sim',,,,,,,,,,,,'N','N',})
aHelpPor := {"Informe se a Tarefa e' obrigatoria."}
aHelpEng := {"Informe se a Tarefa e' obrigatoria."}
aHelpSpa := {"Informe se a Tarefa e' obrigatoria."}
PutHelp("PVAX_OBRIGA",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','12','VAX_CONDCH','C',30,0,'Cond.Geracao','Cond.Geracao','Cond.Geracao','Condic chamada p/ Geracao','Condic chamada p/ Geracao','Condic chamada p/ Geracao','@!','(Empty(M->VAX_CONDCH).or.FindFunction(Alltrim(M->VAX_CONDCH)))',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Condicao de Chamada para","geracao da Tarefa."}
aHelpEng := {"Informe a Condicao de Chamada para","geracao da Tarefa."}
aHelpSpa := {"Informe a Condicao de Chamada para","geracao da Tarefa."}
PutHelp("PVAX_CONDCH",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAX','13','VAX_BLQENT','C',1,0,'Bloq Entreg','Bloq Entreg','Bloq Entreg','Bloqueia Entrega Veiculo?','Bloqueia Entrega Veiculo?','Bloqueia Entrega Veiculo?','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,0,Chr(254)+Chr(65),,,,'S','A','R',,,'0=Nao;1=Sim',,,,,,,,,,,,'N','N',})
aHelpPor := {"Informe se a Tarefa bloqueia a","entrega do Veiculo."}
aHelpEng := {"Informe se a Tarefa bloqueia a","entrega do Veiculo."}
aHelpSpa := {"Informe se a Tarefa bloqueia a","entrega do Veiculo."}
PutHelp("PVAX_BLQENT",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','01','VAY_FILIAL','C',2,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(132)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Filial."}
aHelpEng := {"Informe a Filial."}
aHelpSpa := {"Informe a Filial."}
PutHelp("PVAY_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','02','VAY_SEQTAR','C',6,0,'Seq. Tarefa','Seq. Tarefa','Seq. Tarefa','Sequencia Tarefa','Sequencia Tarefa','Sequencia Tarefa','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'If(Inclui,GetSXENum("VAY","VAY_SEQTAR"),VAY->VAY_SEQTAR)',,1,Chr(146)+Chr(65),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Sequencia da Tarefa."}
aHelpEng := {"Informe a Sequencia da Tarefa."}
aHelpSpa := {"Informe a Sequencia da Tarefa."}
PutHelp("PVAY_SEQTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','03','VAY_CODTAR','C',6,0,'Cod. Tarefa','Cod. Tarefa','Cod. Tarefa','Codigo Tarefa','Codigo Tarefa','Codigo Tarefa','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Codigo da Tarefa."}
aHelpEng := {"Informe o Codigo da Tarefa."}
aHelpSpa := {"Informe o Codigo da Tarefa."}
PutHelp("PVAY_CODTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','04','VAY_NUMIDE','C',10,0,'Identifica.','Identifica.','Identifica.','Identificacao - Nro Atend','Identificacao - Nro Atend','Identificacao - Nro Atend','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Identificacao da Tarefa","Ex: Nro. do Atendimento."}
aHelpEng := {"Informe a Identificacao da Tarefa","Ex: Nro. do Atendimento."}
aHelpSpa := {"Informe a Identificacao da Tarefa","Ex: Nro. do Atendimento."}
PutHelp("PVAY_NUMIDE",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','05','VAY_STATUS','C',1,0,'Status','Status','Status','Status','Status','Status','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,'0=Pendente;1=OK;2=OK com Restricao;3=Rejeitado;4=Deletado pelo Usuario','0=Pendente;1=OK;2=OK com Restricao;3=Rejeitado;4=Deletado pelo Usuario','0=Pendente;1=OK;2=OK com Restricao;3=Rejeitado;4=Deletado pelo Usuario',,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Status da Tarefa."}
aHelpEng := {"Informe o Status da Tarefa."}
aHelpSpa := {"Informe o Status da Tarefa."}
PutHelp("PVAY_STATUS",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','06','VAY_OBSTAR','C',80,0,'Obs Tarefa','Obs Tarefa','Obs Tarefa','Observacao da Tarefa','Observacao da Tarefa','Observacao da Tarefa','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Observacao da Tarefa."}
aHelpEng := {"Informe a Observacao da Tarefa."}
aHelpSpa := {"Informe a Observacao da Tarefa."}
PutHelp("PVAY_OBSTAR",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','07','VAY_USUSOL','C',6,0,'Usuario Sol.','Usuario Sol.','Usuario Sol.','Usuario Solicitante','Usuario Solicitante','Usuario Solicitante','@!S6',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'N','V',,,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor := {"Informe o Usuario Solicitante","da Tarefa."}
aHelpEng := {"Informe o Usuario Solicitante","da Tarefa."}
aHelpSpa := {"Informe o Usuario Solicitante","da Tarefa."}
PutHelp("PVAY_USUSOL",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','08','VAY_DATSOL','D',8,0,'Data Solicit','Data Solicit','Data Solicit','Data Solicitacao','Data Solicitacao','Data Solicitacao','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Data da Solicitacao","da Tarefa."}
aHelpEng := {"Informe a Data da Solicitacao","da Tarefa."}
aHelpSpa := {"Informe a Data da Solicitacao","da Tarefa."}
PutHelp("PVAY_DATSOL",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','09','VAY_HORSOL','N',4,0,'Hora Solicit','Hora Solicit','Hora Solicit','Hora Solicitacao','Hora Solicitacao','Hora Solicitacao','@R 99:99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Hora da Solicitacao","da Tarefa."}
aHelpEng := {"Informe a Hora da Solicitacao","da Tarefa."}
aHelpSpa := {"Informe a Hora da Solicitacao","da Tarefa."}
PutHelp("PVAY_HORSOL",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','10','VAY_VALSOL','N',12,2,'Vlr Solicit','Vlr Solicit','Vlr Solicit','Valor Solicitado','Valor Solicitado','Valor Solicitado','@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Valor da Solicitacao."}
aHelpEng := {"Informe o Valor da Solicitacao."}
aHelpSpa := {"Informe o Valor da Solicitacao."}
PutHelp("PVAY_VALSOL",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','11','VAY_VALLIB','N',12,2,'Vlr Liberado','Vlr Liberado','Vlr Liberado','Valor Liberado','Valor Liberado','Valor Liberado','@E 999,999,999.99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe o Valor Liberado."}
aHelpEng := {"Informe o Valor Liberado."}
aHelpSpa := {"Informe o Valor Liberado."}
PutHelp("PVAY_VALLIB",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','12','VAY_USUEXE','C',6,0,'Usuario Exec','Usuario Exec','Usuario Exec','Usuario Executor','Usuario Executor','Usuario Executor','@!S6',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'N','V',,,,,,,,,,,,'S',,,'S','N','N',})
aHelpPor := {"Informe o Usuario Executor da Tarefa."}
aHelpEng := {"Informe o Usuario Executor da Tarefa."}
aHelpSpa := {"Informe o Usuario Executor da Tarefa."}
PutHelp("PVAY_USUEXE",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','13','VAY_DATEXE','D',8,0,'Data Exec','Data Exec','Data Exec','Data Execucao','Data Execucao','Data Execucao','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Data da Execucao da Tarefa."}
aHelpEng := {"Informe a Data da Execucao da Tarefa."}
aHelpSpa := {"Informe a Data da Execucao da Tarefa."}
PutHelp("PVAY_DATEXE",aHelpPor,aHelpEng,aHelpSpa,.t.)

Aadd(aSX3,{'VAY','14','VAY_HOREXE','N',4,0,'Hora Exec','Hora Exec','Hora Exec','Hora Execucao','Hora Execucao','Hora Execucao','@R 99:99',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(154)+Chr(65),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor := {"Informe a Hora da Execucao da Tarefa."}
aHelpEng := {"Informe a Hora da Execucao da Tarefa."}
aHelpSpa := {"Informe a Hora da Execucao da Tarefa."}
PutHelp("PVAY_HOREXE",aHelpPor,aHelpEng,aHelpSpa,.t.)

ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		lSX3	:= .T.
		If !(aSX3[ni,1]$cAlias)
			cAlias += aSX3[ni,1]+"/"
			aAdd(aArqUpd,aSX3[ni,1])
		EndIf
		RecLock("SX3",!Found())
		For j:=1 To Len(aSX3[ni])
			If ( FieldPos(aEstrut[j])>0 ;
				.And. aSX3[ni,j] # NIL )
				
				FieldPut(FieldPos(aEstrut[j]),aSX3[ni,j])
				
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Dicionario de Dados...") //
	EndIf
Next i
DbSetOrder(1)
FS_ALTORDX3(cAlias)
If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto 
               
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VEIAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut := {'INDICE','ORDEM','CHAVE','DESCRICAO','DESCSPA','DESCENG','PROPRI','F3','NICKNAME','SHOWPESQ'}

Aadd(aSIX,{'VAX','1','VAX_FILIAL+VAX_CODTAR','Cod Tarefa','Codigo da Filial + Codigo da Tarefa','Codigo da Filial + Codigo da Tarefa','S','','','S'})
Aadd(aSIX,{'VAY','1','VAY_FILIAL+VAY_SEQTAR','Sequencia','Filial + Sequencia','Filial + Sequencia','S','','','S'})
Aadd(aSIX,{'VAY','2','VAY_FILIAL+VAY_CODTAR+VAY_NUMIDE','Cod Tarefa + Identificacao','Filial + Cod Tarefa + Identificacao','Filial + Cod Tarefa + Identificacao','S','','','S'})
Aadd(aSIX,{'VAY','3','VAY_FILIAL+VAY_NUMIDE+VAY_CODTAR','Identificacao + Cod Tarefa','Filial + Identificacao + Cod Tarefa','Filial + Identificacao + Cod Tarefa','S','','','S'})

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

                                                 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6 - Parametros    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	If !DbSeek(xFilial("SX6")+"MV_VTITVEI")
  		RecLock("SX6",.t.)
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_VTITVEI"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Valida divergencias nas datas dos titulos dos veiculos."
			SX6->X6_DSCSPA	 := "Valida divergencias nas datas dos titulos dos veiculos."
			SX6->X6_DSCENG	 := "Valida divergencias nas datas dos titulos dos veiculos."
			SX6->X6_DESC1   := ""
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	 := ""
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			SX6->X6_CONTEUD := "S"
			SX6->X6_CONTSPA := SX6->X6_CONTEUD
			SX6->X6_CONTENG := SX6->X6_CONTEUD
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME    := "N"
		MsUnLock()
	EndIf   
Return
/*/
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±   
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
  /*
Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 

Aadd(aSX1,{'OFIG00','01','Marca ?','¿Marca ?','Brand ?','mv_ch1','C',3,0,0,'G','FG_SEEK("VE1","MV_PAR01",1,.F.)','mv_par01',,,,'SC',,,,,,,,,,,,,,,,,,,,,'VE1','S',,,,})
Aadd(aSX1,{'OFIG00','02','Nro Ordem de Servic ?','¿Num. Orden de Servic ?','Serv. Order No. ?','mv_ch2','C',8,0,0,'G','FG_STRZERO("MV_PAR02",8)','mv_par02',,,,'00000480',,,,,,,,,,,,,,,,,,,,,'VGA','S',,,,})
//ANTERAR DE NUMERO PARA CARACTERE ATUSX
Aadd(aSX1,{'OFIG00','03','Nro Campanha ?','¿Num. Campana ?','Campaign No. ?','mv_ch3','C',6,0,0,'G','','mv_par03',,,,'0',,,,,,,,,,,,,,,,,,,,,'VOP','S',,,,})

dbSelectArea("SX1")
DbSetOrder(1)
For ni:= 1 To Len(aSX1)
	DbSeek(Left(aSX1[ni,1]+SPACE(20),LEN(X1_GRUPO))+aSX1[ni,2])
	RecLock("SX1",!Found())
	For nj:=1 To Len(aSX1[ni])
		If ( FieldPos(aEstrSX1[nj])>0 .and. aSX1[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSX1[nj]),aSX1[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni 
Return
      /*

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB - Consultas     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/ 

Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0

aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}

Aadd(aSXB,{'VV0ATE','1','01','DB','Atendimentos','Atendimentos','Atendimentos','VV0',''})
Aadd(aSXB,{'VV0ATE','2','01','01','Atendimentos','Atendimentos','Atendimentos','',''})
Aadd(aSXB,{'VV0ATE','4','01','01','Nro Atendimento','Nro Atendimento','Nro Atendimento','VV0_NUMTRA',''})
Aadd(aSXB,{'VV0ATE','4','01','02','Data','Data','Data','VV0_DATMOV',''})
Aadd(aSXB,{'VV0ATE','4','01','03','Cliente','Cliente','Cliente','VV0_CODCLI+"-"+VV0_LOJA+" "+Posicione("SA1",1,xFilial("SA1")+VV0->VV0_CODCLI+VV0->VV0_LOJA,"A1_NOME")',''})
Aadd(aSXB,{'VV0ATE','5','01','','Nro Atendimento','Nro Atendimento','Nro Atendimento','VV0->VV0_NUMTRA',''})


dbSelectArea("SXB")
dbSetOrder(1)
For ni:= 1 To Len(aSXB)
	DbSeek(Left(aSXB[ni,1]+SPACE(6),6)+aSXB[ni,2]+aSXB[ni,3]+Left(aSXB[ni,4]+SPACE(2),2))
	RecLock("SXB",!Found())
	For nj:=1 To Len(aSXB[ni])
		If ( FieldPos(aEstrSXB[nj])>0 .and. aSXB[ni,nj] # NIL )
			FieldPut(FieldPos(aEstrSXB[nj]),aSXB[ni,nj])
		EndIf
	Next nj
	dbCommit()
	MsUnLock()
Next ni
Return
*/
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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ALTORDX3³ Autor ³ Andre Luis Almeida   ³ Data ³25/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera a Ordem de todos os campos no SX3 referente a tabela³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*
Static Function FS_ALTORDX3(_cTab)
Local cAliasTab := ""
Local nT := (len(_cTab)/4)
Local ny := 0
Local nx := 0
Local cABC := "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
Local aOrd := {}
Local aCpo := {}
For nx := 1 to 99 // 01 a 99
	aadd(aOrd,strzero(nx,2))
Next
For nx := 1 to len(cABC) // A0 a Z9
	For ny := 0 to 9
		aadd(aOrd,substr(cABC,nx,1)+strzero(ny,1))
	Next
Next
For nx := 1 to nT
	cAliasTab := substr(_cTab,(nx*4)-3,3)
	aCpo := {}
	DbSelectArea("SX3")
	DbSetOrder(1)
	DbSeek( cAliasTab	)	
	While !Eof() .and. SX3->X3_ARQUIVO == cAliasTab
		aadd(aCpo,SX3->X3_CAMPO)
		dbSkip()
	EndDo
	nOrd := 0
	For ny := 1 to len(aCpo)
		DbSelectArea("SX3")
		DbSetOrder(2)
		If DbSeek( aCpo[ny] )	
			nOrd++
			RecLock("SX3",.f.)
				SX3->X3_ORDEM := aOrd[nOrd]		
			MsUnLock()
		EndIf	
	Next
Next
DbSelectArea("SX3")
DbSetOrder(1)
Return /*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaHelp    ³ Autor ³Andre Luis Almeida    ³ Data ³29/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta os helps                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±± 

Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  

aHelpPor :=	{"Informe a Filial "}
aHelpSpa :=	{"Informe a Filial "}
aHelpEng :=	{"Informe a Filial "}
PutHelp("PVZ0_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o nome da tabela "}
aHelpSpa :=	{"Informe o nome da tabela "}
aHelpEng :=	{"Informe o nome da tabela "}
PutHelp("PVZ0_NOMTAB",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a Formula ou a expressao usada","para formacao do preco do veiculo","(Se for Formula informar \F e depois","a Formula)"}
aHelpSpa :=	{"Informe a Formula ou a expressao usada para","formacao do preco do veiculo","(Se for Formula informar \F e depois","a Formula)"}
aHelpEng :=	{"Informe a Formula ou a expressao usada para","formacao do preco do veiculo","(Se for Formula informar \F e depois","a Formula)"}
PutHelp("PVZ0_FORMUL",aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe os itens da ação de venda que","será incorporado na tabela"}
aHelpSpa :=	{"Informe os itens da ação de venda que","será incorporado na tabela"}
aHelpEng :=	{"Informe os itens da ação de venda que","será incorporado na tabela"}
PutHelp("PVZ0_ACAOVD",aHelpPor,aHelpEng,aHelpSpa,.T.) 


///////////////////////////////////////////////
// Exemplo de HELP de Programa               //
///////////////////////////////////////////////
//aHelpPor :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpSpa :=	{"Rotina de Inventario de Estoque.","",""}
//aHelpEng :=	{"Rotina de Inventario de Estoque.","",""}
//PutHelp("OFIPM040",aHelpPor,aHelpEng,aHelpSpa,.t.) 
/////////////////////////////////////////////////
// Exemplo de HELP de Parametros da Pergunte   //
// Passar o P antes do nome do campo entre . . //
/////////////////////////////////////////////////
//aHelpPor :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Inicial para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04001.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
//aHelpPor :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpSpa :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//aHelpEng :=	{"Informe a Armazem Final para o ","Inventario de Estoque.",""}
//PutHelp("P.OPM04002.",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
// Exemplo de HELP de Campo                  //
// Passar o P antes do nome do campo         //
///////////////////////////////////////////////
//aHelpPor :=	{"Informe o Chassi do Veiculo","",""}
//aHelpSpa :=	{"Informe o Chassi do Veiculo","",""}
//aHelpEng :=	{"Informe o Chassi do Veiculo","",""}
//PutHelp("VV1_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.t.) 
///////////////////////////////////////////////
RestArea(aArea)
Return
*/
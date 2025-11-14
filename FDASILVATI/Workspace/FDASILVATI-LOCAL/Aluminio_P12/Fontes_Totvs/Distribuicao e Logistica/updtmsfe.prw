#INCLUDE "Protheus.ch"

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTMSFE  ³ Autor ³Eduardo Vicente        ³ Data ³ 29.05.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do TMS                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaTMS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdTMSFE() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário"

ACTIVATE MSDIALOG oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| TMSProc(@lEnd)},"Processando","Aguarde , processando preparação dos arquivos",.F.) , Final("Atualização efetuada!")),oMainWnd:End())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSProc   ³ Autor ³Eduardo Vicente        ³ Data ³29/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsProc(lEnd)

Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}
Local lOpen     := .F. 

ProcRegua(1)
IncProc("Verificando integridade dos dicionários....")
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
			nModulo := 43 //SIGAOMS
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ProcRegua(8)
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += TMSAtuSX2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += TMSAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando arquivos de índices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += TMSAtuSIX()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ---Ù
			IncProc("Analisando arquivos de parâmetros. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += TMSAtuSX6()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----------¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ----------Ù
			IncProc("Analisando arquivos de consultas padrões. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += TMSAtuSXB()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-Ù
			IncProc("Analisando arquivos de gatilhos. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME) 
			cTexto += TMSAtuSX7()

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

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX2 ³ Autor ³Eduardo Vicente        ³ Data ³29/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
SX2->(DbSetOrder(1))
MsSeek("DAK")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

aadd(aSX2,{	"DAS",; 									//Chave
		cPath,;											//Path
		"DAS"+cNome,;									//Nome do Arquivo
		"COMPOSICAO DO FRETE DA CARGA",;				//Nome Port
		"COMPOSICAO DO FRETE DA CARGA",;				//Nome Esp
		"COMPOSICAO DO FRETE DA CARGA",;				//Nome Ing
		0,;												//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DAT",;										//Chave
		cPath,;											//Path
		"DAT"+cNome,;									//Nome do Arquivo
		"ITENS COMPOSICAO DO FRETE DA CARGA" ,;			//Nome Port
		"ITENS COMPOSICAO DO FRETE DA CARGA" ,;			//Nome Esp
		"ITENS COMPOSICAO DO FRETE DA CARGA" ,;			//Nome Ing
		0,;												//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFI",; 						//Chave
		cPath,;								//Path
		"DFI"+cNome,;						//Nome do Arquivo
		"TOTAIS DA VIAGEM/CARGA" ,;			//Nome Port
		"TOTAIS DA VIAGEM/CARGA" ,;			//Nome Esp
		"TOTAIS DA VIAGEM/CARGA" ,;			//Nome Ing
		0,;									//Delete
		"E",;								//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;								//TTS
		"",;								//Rotina
		"N"})								//Pyme

aadd(aSX2,{	"DFU",; 									//Chave
		cPath,;											//Path
		"DFU"+cNome,;									//Nome do Arquivo
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Port
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Esp
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Ing
		0,;												//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFO",; 									//Chave
		cPath,;											//Path
		"DFO"+cNome,;									//Nome do Arquivo
		"ITENS MOVIMENTO DE MOTORISTAS",;				//Nome Port
		"ITENS MOVIMENTO DE MOTORISTAS",;				//Nome Esp
		"ITENS MOVIMENTO DE MOTORISTAS",;				//Nome Ing
		0,;												//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFP",; 								//Chave
		cPath,;										//Path
		"DFP"+cNome,;								//Nome do Arquivo
		"ITENS DOC.TRANSP.X DOC.SAIDA" ,;	//Nome Port
		"ITENS DOC.TRANSP.X DOC.SAIDA" ,;	//Nome Esp
		"ITENS DOC.TRANSP.X DOC.SAIDA" ,;	//Nome Ing
		0,;											//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFQ",; 								//Chave
		cPath,;										//Path
		"DFQ"+cNome,;								//Nome do Arquivo
		"FATURA DE TRANSPORTE" ,;		      //Nome Port
		"FATURA DE TRANSPORTE" ,;		      //Nome Esp
		"FATURA DE TRANSPORTE" ,;	         //Nome Ing
		0,;											//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFR",; 								//Chave
		cPath,;										//Path
		"DFR"+cNome,;								//Nome do Arquivo
		"ITENS FATURA DE TRANSPORTE" ,;		//Nome Port
		"ITENS FATURA DE TRANSPORTE" ,;		//Nome Esp
		"ITENS FATURA DE TRANSPORTE" ,;	   //Nome Ing
		0,;											//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFS",; 								//Chave
		cPath,;										//Path
		"DFS"+cNome,;								//Nome do Arquivo
		"DOC.TRANSPORTE X DOC.SAIDA" ,;		//Nome Port
		"DOC.TRANSPORTE X DOC.SAIDA" ,;		//Nome Esp
		"DOC.TRANSPORTE X DOC.SAIDA" ,;	   //Nome Ing
		0,;											//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

aadd(aSX2,{	"DFU",; 								//Chave
		cPath,;											//Path
		"DFU"+cNome,;									//Nome do Arquivo
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Port
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Esp
		"ITENS MOVIMENTOS DE VEICULOS",;				//Nome Ing
		0,;												//Delete
		"E",;											//Modo - (C)Compartilhado ou (E)Exclusivo
		"",;											//TTS
		"",;											//Rotina
		"N"})											//Pyme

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
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

//-- Colocando campo DUV como Exclusivo
SX2->(DbSetOrder(1))	
If MsSeek("DUV")
   RecLock("SX2",.F.)
   SX2->X2_MODO := "E"
   dbCommit()
   MsUnLock()		
EndIf	  

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX3 ³ Autor ³Eduardo Vicente        ³ Data ³29/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuSX3()

Local aSX3           := {}
Local aEstrut        := {}
Local aAlterTb       := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local cReserv        := ''
Local cReservObrig   := ''
Local cUsado         := ''
Local cUsadoObrig    := ''
Local cNaoUsado      := ''
Local cNaoReserv     := ''
Local cUsadoAlter    := ''
Local cReservAlter   := ''
Local aCpoNaoUsado   := {}
Local aCpoAlter      := {}

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
	"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
	"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
	"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

aCpoNaoUsado := { "DTU_DATENT","DTU_HORENT","DTU_FILORI","DTU_VIAGEM","DTU_DATLIB","DTU_HORLIB","DTU_FILVGS",;
                  "DTU_NUMVGS","DTU_DATSAI","DTU_HORSAI","DTU_FILVGE","DTU_NUMVGE","DTO_DATENT","DTO_HORENT",;
                  "DTO_FILORI","DTO_VIAGEM","DTO_DATLIB","DTO_HORLIB","DTO_DATSAI","DTO_HORSAI","DTO_FILVGE","DTO_NUMVGE",;
                  "DTO_FILVGS","DTO_NUMVGS","DUV_FILSAI","DUV_FILENT","DUV_ODOSAI","DUV_DATSAI","DUV_ODOENT","DUV_DATENT",;
                  "DUV_HORENT","DUV_HORSAI","DUV_ODOSR1","DUV_ODOSR2","DUV_ODOER1","DUV_ODOER2","DTY_VIAGEM"}

aCpoAlter := {"DA3_FROVEI","DA3_CODFOR","DA3_LOJFOR","DA3_DESCFO","DA3_TIPVEI","DA3_QTDEIX","DA3_VEIRAS",;
					"DUT_TIPVEI","DUT_DESCRI","DUT_CATVEI","DUT_PESOMA"}

SX3->(dbSetOrder(1))
If !SX3->(dbSeek("DFS"))
	If SX3->(dbSeek("DFP"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DFP"
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			SX3->(dbSkip())
		EndDo
	EndIf
	If SX3->(dbSeek("DFQ"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DFQ"
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			SX3->(dbSkip())
		EndDo
	EndIf
	If SX3->(dbSeek("DFR"))
		While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DFR"
			RecLock("SX3",.F.)
			dbDelete()
			MsUnLock()
			SX3->(dbSkip())
		EndDo
	EndIf
EndIf

SX3->(dbSetOrder(2))
If SX3->(dbSeek("DA3_COD")) //Este campo e obrigatorio e permite alterar
	cUsadoObrig  := SX3->X3_USADO
	cReservObrig := SX3->X3_RESERV
EndIf

If SX3->(dbSeek("DA3_STATUS"))
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := "'1'"
	MsUnLock()
EndIf

If SX3->(dbSeek("DA3_DESC"))
	cUsadoAlter  := SX3->X3_USADO
	cReservAlter := SX3->X3_RESERV
EndIf

If SX3->(dbSeek("DA3_PLACA")) //Este campo e somente visualizacao
	cUsado  := SX3->X3_USADO
	cReserv := SX3->X3_RESERV
EndIf

If SX3->(dbSeek("DUV_FILIAL")) //Este campo nao e usado
	cNaoUsado  := SX3->X3_USADO
	cNaoReserv := SX3->X3_RESERV
EndIf

If SX3->(dbSeek("A1_CDRDES")) //Este campo nao e usado
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsadoAlter
	MsUnLock()
EndIf

//-- Alterar os campos do padrao para usado=nao
For i := 1 To Len(aCpoNaoUsado)
   If SX3->(dbSeek(aCpoNaoUsado[i]))
      RecLock("SX3",.F.)
      SX3->X3_USADO  := cNaoUsado
      SX3->X3_RESERV := cNaoReserv
      SX3->X3_BROWSE := "N"
	   MsUnLock()
   EndIf
Next i

//--Permitir o acesso a estes campos pelo OMS
For i := 1 To Len(aCpoAlter)
   If SX3->(dbSeek(aCpoAlter[i]))
      RecLock("SX3",.F.)
      SX3->X3_USADO  := cUsadoAlter
		MsUnLock()
   EndIf
Next i

//--Os campos do DTY precisam receber permissao para o modulo OMS
SX3->(dbSetOrder(1))
SX3->(dbSeek("DTY"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTY"
	If !(SX3->X3_CAMPO == "DTY_FILIAL") .And. !(SX3->X3_CAMPO == "DTY_VIAGEM")
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		MsUnLock()
	EndIf
	SX3->(dbSkip())
EndDo

//--Os campos do DVW precisam receber permissao para o modulo OMS
SX3->(dbSetOrder(1))
SX3->(dbSeek("DVW"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVW"
	If !(SX3->X3_CAMPO == "DVW_FILIAL")
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		MsUnLock()
	EndIf
	SX3->(dbSkip())
EndDo

//--Os campos do DT2 precisam receber permissao para o modulo OMS
SX3->(dbSetOrder(1))
SX3->(dbSeek("DT2"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT2"
	If !(SX3->X3_CAMPO == "DT2_FILIAL")
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		MsUnlock()
	EndIf
	SX3->(dbSkip())
EndDo

SX3->(dbSetOrder(1))
SX3->(dbSeek("DUA"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUA"
	If !(SX3->X3_CAMPO == "DUA_FILIAL")
		RecLock("SX3",.F.)
		SX3->X3_USADO  := cUsado
		MsUnlock()
	EndIf
	SX3->(dbSkip())
EndDo

SX3->(dbSetOrder(2))
If SX3->(dbSeek("DFP_FORNEC"))
	RecLock("SX3",.F.)
	SX3->X3_CONTEXT := "R"
	MsUnLock()
EndIf

SX3->(dbSetOrder(2))
If SX3->(dbSeek("DFP_LOJFOR"))
	RecLock("SX3",.F.)
	SX3->X3_CONTEXT := "R"
	MsUnLock()
EndIf

//-- Tabela DAS
Aadd(aSX3,{"DAS",;			//Arquivo
			"01",;						//Ordem
			"DAS_FILIAL",;				//Campo
			"C",;							//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME
			
Aadd(aSX3,{"DAS",;				//Arquivo
			"02",;						//Ordem
			"DAS_COD"   ,;				//Campo
			"C",;						//Tipo
			6,;						   	//Tamanho
			0,;							//Decimal
			"Cod.Carga",;					//Titulo
			"Cod.Carga",;   				//Titulo SPA
			"Cod.Carga",;      			//Titulo ENG
			"Codigo da Carga",;			//Descricao
			"Codigo da Carga",;			//Descricao SPA
			"Codigo da Carga",;			//Descricao ENG
			"@!",;						//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"03",;						//Ordem
			"DAS_SEQCAR",;				//Campo
			"C",;					   	//Tipo
			2,;						   	//Tamanho
			0,;							//Decimal
			"Seq.Carga",;				//Titulo
			"Seq.Carga",;	   			//Titulo SPA
			"Seq.Carga",;	      		//Titulo ENG
			"Sequencia da Carga",;		//Descricao
			"Sequencia da Carga",;		//Descricao SPA
			"Sequencia da Carga",;		//Descricao ENG
			"@!",;						//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"04",;						//Ordem
			"DAS_VALFRE",;				//Campo
			"N",;					   	//Tipo
			14,;					   	//Tamanho
			2,;							//Decimal
			"Frete",;					//Titulo
			"Frete",;	  				//Titulo SPA
			"Frete",;	     			//Titulo ENG
			"Valor do Frete",;			//Descricao
			"Valor do Frete",;			//Descricao SPA
			"Valor do Frete",;			//Descricao ENG
			"@E 999,999,999.99",;		//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"05",;						//Ordem
			"DAS_INSRET",;				//Campo
			"N",;					   	//Tipo
			06,;						//Tamanho
			2,;							//Decimal
			"INSS Retido",;				//Titulo
			"INSS Retido",;				//Titulo SPA
			"INSS Retido",;				//Titulo ENG
			"Valor do INSS Retido",;	//Descricao
			"Valor do INSS Retido",;	//Descricao SPA
			"Valor do INSS Retido",;	//Descricao ENG
			"@E 999.99",;				//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"06",;						//Ordem
			"DAS_VALPDG",;				//Campo
			"N",;					   	//Tipo
			14,;						//Tamanho
			2,;							//Decimal
			"Pedagio",;					//Titulo
			"Pedagio",;  				//Titulo SPA
			"Pedagio",;     			//Titulo ENG
			"Valor do Pedagio",;		//Descricao
			"Valor do Pedagio",;		//Descricao SPA
			"Valor do Pedagio",;		//Descricao ENG
			"@E 999,999,999.99",;		//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"07",;						//Ordem
			"DAS_ADIFRE",;				//Campo
			"N",;					   	//Tipo
			14,;						//Tamanho
			2,;							//Decimal
			"Adiantamento",;			//Titulo
			"Adiantamento",;			//Titulo SPA
			"Adiantamento",;   			//Titulo ENG
			"Valor do Adiantamento",;	//Descricao
			"Valor do Adiantamento",;	//Descricao SPA
			"Valor do Adiantamento",;	//Descricao ENG
			"@E 999,999,999.99",;		//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;				//Arquivo
			"08",;						//Ordem
			"DAS_RATFRE",;				//Campo
			"C",;					   	//Tipo
			1,;					   	//Tamanho
			0,;							//Decimal
			"Rateio Frete",;			//Titulo
			"Rateio Frete",;			//Titulo SPA
			"Rateio Frete",;			//Titulo ENG
			"Rateio do Frete",;		//Descricao
			"Rateio do Frete",;		//Descricao SPA
			"Rateio do Frete",;		//Descricao ENG
			"@!",;						//Picture
			"Pertence('123')",;		//VALID
			cUsado,;						//USADO
			"'1'",;						//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"1=Item;2=Peso;3=Volume",;		//CBOX
			"1=Item;2=Peso;3=Volume",;		//CBOX SPA
			"1=Item;2=Peso;3=Volume",;		//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;					    //Arquivo
			"09",;						//Ordem
			"DAS_FREAUT",;				//Campo
			"N",;						//Tipo
			12,;				   		//Tamanho
			2,;							//Decimal
			"Frete Auton.",;			//Titulo
			"Frete Auton.",;			//Titulo SPA
			"Frete Auton.",;			//Titulo ENG
			"Frete Autonomo",;			//Descricao
			"Frete Autonomo",;			//Descricao SPA
			"Frete Autonomo",;			//Descricao ENG
			"@E 999,999,999.99",;		//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;					//Arquivo
			"10",;						//Ordem
			"DAS_TABFRE",;				//Campo
			"C",;					   	//Tipo
			4,;					   	//Tamanho
			0,;							//Decimal
			"Tab.Frete",;				//Titulo
			"Tab.Frete",;				//Titulo SPA
			"Tab.Frete",;				//Titulo ENG
			"Tabela de Frete",;		//Descricao
			"Tabela de Frete",;		//Descricao SPA
			"Tabela de Frete",;		//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAS",;					//Arquivo
			"11",;						//Ordem
			"DAS_TIPTAB",;				//Campo
			"C",;					   	//Tipo
			2,;					   	//Tamanho
			0,;							//Decimal
			"Tipo Tabela",;			//Titulo
			"Tipo Tabela",;			//Titulo SPA
			"Tipo Tabela",;			//Titulo ENG
			"Tipo Tabela de Frete",;//Descricao
			"Tipo Tabela de Frete",;//Descricao SPA
			"Tipo Tabela de Frete",;//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

//-- Tabela DAT
Aadd(aSX3,{"DAT",;				//Arquivo
			"01",;						//Ordem
			"DAT_FILIAL",;				//Campo
			"C",;						//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAT",;				//Arquivo
			"02",;						//Ordem
			"DAT_COD",;					//Campo
			"C",;						//Tipo
			6,;							//Tamanho
			0,;							//Decimal
			"Cod.Carga",;				    //Titulo
			"Cod.Carga",;					//Titulo SPA
			"Cod.Carga",;			    	//Titulo ENG
			"Codigo da Carga",;			//Descricao
			"Codigo da Carga",;			//Descricao SPA
			"Codigo da Carga",;			//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAT",;				//Arquivo
			"03",;						//Ordem
			"DAT_SEQCAR",;				//Campo
			"C",;						//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Seq.Carga",;			    //Titulo
			"Seq.Carga",;				//Titulo SPA
			"Seq.Carga",;		    	//Titulo ENG
			"Sequencia da Carga",;		//Descricao
			"Sequencia da Carga",;		//Descricao SPA
			"Sequencia da Carga",;		//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAT",;				//Arquivo
			"04",;						//Ordem
			"DAT_CODPAS",;				//Campo
			"C",;						//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Componente",;			    //Titulo
			"Componente",;				//Titulo SPA
			"Componente",;		    	//Titulo ENG
			"Codigo do Componente",;	//Descricao
			"Codigo do Componente",;	//Descricao SPA
			"Codigo do Componente",;	//Descricao ENG
			"@!",;					   	//Picture
			"ExistCpo('DT3')",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"DT3",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"S",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAT",;				//Arquivo
			"05",;						//Ordem
			"DAT_DESCRI",;				//Campo
			"C",;						//Tipo
			20,;						//Tamanho
			0,;							//Decimal
			"Descricao",;			    //Titulo
			"Descricao",;				//Titulo SPA
			"Descricao",;		    	//Titulo ENG
			"Descricao do Componente",;	//Descricao
			"Descricao do Componente",;	//Descricao SPA
			"Descricao do Componente",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"Iif(Inclui,'',Posicione('DT3',1,xFilial('DT3')+DAT->DAT_CODPAS,'DT3_DESCRI'))",;//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DAT",;				//Arquivo
			"06",;						//Ordem
			"DAT_VALPAS",;				//Campo
			"N",;						//Tipo
			14,;						//Tamanho
			2,;							//Decimal
			"Vlr.Compone",;			    //Titulo
			"Vlr.Compone",;				//Titulo SPA
			"Vlr.Compone",;		    	//Titulo ENG
			"Valor do Componente",;		//Descricao
			"Valor do Componente",;		//Descricao SPA
			"Valor do Componente",;		//Descricao ENG
			"@E 999,999,999.99",;	   	//Picture
			"Positivo()",;				//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

//-- Tabela DFI
Aadd(aSX3,{"DFI",;				//Arquivo
			"01",;						//Ordem
			"DFI_FILIAL",;				//Campo
			"C",;						//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"02",;						//Ordem
			"DFI_TIPUSO",;				//Campo
			"C",;							//Tipo
			1,;							//Tamanho
			0,;							//Decimal
			"Utiliza em",;				    //Titulo
			"Utiliza em",;					//Titulo SPA
			"Utiliza em",;			//Titulo ENG
			"Utilizado em",;		//Descricao
			"Utilizado em",;		//Descricao SPA
			"Utilizado em",;		//Descricao ENG
			"@!",;					   	//Picture
			"Pertence('12')",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"1=Viagem;2=Carga",;		//CBOX
			"1=Viagem;2=Carga",;		//CBOX SPA
			"1=Viagem;2=Carga",;		//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"03",;						//Ordem
			"DFI_IDENT",;				//Campo
			"C",;							//Tipo
			9,;							//Tamanho
			0,;							//Decimal
			"Id.Vge/Carga",;				    //Titulo
			"Id.Vge/Carga",;					//Titulo SPA
			"Id.Vge/Carga",;			//Titulo ENG
			"Identificador de Viagem/Carga",;		//Descricao
			"Identificador de Viagem/Carga",;		//Descricao SPA
			"Identificador de Viagem/Carga",;		//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

SX3->(dbSetOrder(2))
If dbSeek("DFI_QTDVOL") .And. SX3->X3_TAMANHO==5
	RecLock("SX3")
	SX3->X3_TAMANHO	:= 9
	SX3->X3_DECIMAL	:= 2
	SX3->X3_PICTURE	:= "#E 999999.99"
	MsUnLock()
	aAdd(aAlterTb,"DFI")
Else
	Aadd(aSX3,{"DFI",;					//Arquivo
				"04",;					//Ordem
				"DFI_QTDVOL",;			//Campo
				"N",;					//Tipo
				9,;						//Tamanho
				2,;						//Decimal
				"Qtd.Volumes",;		    //Titulo
				"Qtd.Volumes",;			//Titulo SPA
				"Qtd.Volumes",;			//Titulo ENG
				"Qtd.Volumes",;			//Descricao
				"Qtd.Volumes",;			//Descricao SPA
				"Qtd.Volumes",;			//Descricao ENG
				"99999",;				//Picture
				"Positivo()",;			//VALID
				cUsado,;				//USADO
				"",;					//RELACAO
				"",;					//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;					//CHECK
				"",;					//TRIGGER
				"S",;					//PROPRI
				"N",;					//BROWSE
				"A",;					//VISUAL
				"R",;					//CONTEXT
				"",;					//OBRIGAT
				"",;					//VLDUSER
				"",;					//CBOX
				"",;					//CBOX SPA
				"",;					//CBOX ENG
				"",;					//PICTVAR
				"",;					//WHEN
				"",;					//INIBRW
				"",;					//SXG
				"",;					//FOLDER
				"N"})					//PYME
EndIf
Aadd(aSX3,{"DFI",;			//Arquivo
			"05",;						//Ordem
			"DFI_PESO",;				//Campo
			"N",;							//Tipo
			11,;							//Tamanho
			4,;							//Decimal
			"Peso",;				    //Titulo
			"Peso",;					//Titulo SPA
			"Peso",;					//Titulo ENG
			"Peso",;					//Descricao
			"Peso",;					//Descricao SPA
			"Peso",;					//Descricao ENG
			"@E 999,999.9999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"06",;						//Ordem
			"DFI_PESOM3",;				//Campo
			"N",;							//Tipo
			11,;							//Tamanho
			4,;							//Decimal
			"Peso Cubado",;		    //Titulo
			"Peso Cubado",;			//Titulo SPA
			"Peso Cubado",;			//Titulo ENG
			"Peso Cubado",;			//Descricao
			"Peso Cubado",;			//Descricao SPA
			"Peso Cubado",;			//Descricao ENG
			"@E 999,999.9999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"07",;						//Ordem
			"DFI_VALMER",;				//Campo
			"N",;							//Tipo
			14,;							//Tamanho
			2,;							//Decimal
			"Vlr.Mercad.",;		    //Titulo
			"Vlr.Mercad.",;			//Titulo SPA
			"Vlr.Mercad.",;			//Titulo ENG
			"Valor da Mercadoria",;			//Descricao
			"Valor da Mercadoria",;			//Descricao SPA
			"Valor da Mercadoria",;			//Descricao ENG
			"@E 99,999,999,999.99",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"08",;						//Ordem
			"DFI_VALFRE",;				//Campo
			"N",;							//Tipo
			14,;							//Tamanho
			2,;							//Decimal
			"Vlr.Frete",;		    //Titulo
			"Vlr.Frete",;			//Titulo SPA
			"Vlr.Frete",;			//Titulo ENG
			"Valor do Frete",;			//Descricao
			"Valor do Frete",;			//Descricao SPA
			"Valor do Frete",;			//Descricao ENG
			"@E 99,999,999,999.99",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"09",;						//Ordem
			"DFI_VALTOT",;				//Campo
			"N",;							//Tipo
			14,;							//Tamanho
			2,;							//Decimal
			"Vlr.Total",;		    //Titulo
			"Vlr.Total",;			//Titulo SPA
			"Vlr.Total",;			//Titulo ENG
			"Valor Total do Frete",;			//Descricao
			"Valor Total do Frete",;			//Descricao SPA
			"Valor Total do Frete",;			//Descricao ENG
			"@E 99,999,999,999.99",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"10",;						//Ordem
			"DFI_QTDUNI",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Qtde Unitiz.",;		    //Titulo
			"Qtde Unitiz.",;			//Titulo SPA
			"Qtde Unitiz.",;			//Titulo ENG
			"Quantidade Unitizador",;			//Descricao
			"Quantidade Unitizador",;			//Descricao SPA
			"Quantidade Unitizador",;			//Descricao ENG
			"99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"11",;						//Ordem
			"DFI_QTDDOC",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Qtd.Doc.",;		    //Titulo
			"Qtd.Doc.",;			//Titulo SPA
			"Qtd.Doc.",;			//Titulo ENG
			"Quantidade de Documentos",;			//Descricao
			"Quantidade de Documentos",;			//Descricao SPA
			"Quantidade de Documentos",;			//Descricao ENG
			"99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"12",;						//Ordem
			"DFI_QTDKM",;				//Campo
			"N",;							//Tipo
			7,;							//Tamanho
			1,;							//Decimal
			"Km",;		    //Titulo
			"Km",;			//Titulo SPA
			"Km",;			//Titulo ENG
			"Km",;			//Descricao
			"Km",;			//Descricao SPA
			"Km",;			//Descricao ENG
			"@E 99,999.9",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"13",;						//Ordem
			"DFI_QTDENT",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Qtd.Entr.",;		    //Titulo
			"Qtd.Entr.",;			//Titulo SPA
			"Qtd.Entr.",;			//Titulo ENG
			"Quantidade de Entregas",;			//Descricao
			"Quantidade de Entregas",;			//Descricao SPA
			"Quantidade de Entregas",;			//Descricao ENG
			"99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"14",;						//Ordem
			"DFI_QTDOCO",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Vol.Ocorre.",;		    //Titulo
			"Vol.Ocorre.",;			//Titulo SPA
			"Vol.Ocorre.",;			//Titulo ENG
			"Qtd.Volumes da Ocorrencia",;			//Descricao
			"Qtd.Volumes da Ocorrencia",;			//Descricao SPA
			"Qtd.Volumes da Ocorrencia",;			//Descricao ENG
			"@E 99,999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"15",;						//Ordem
			"DFI_VOLOCO",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Vol.Ocorre.",;		    //Titulo
			"Vol.Ocorre.",;			//Titulo SPA
			"Vol.Ocorre.",;			//Titulo ENG
			"Volumes da Ocorrencia",;			//Descricao
			"Volumes da Ocorrencia",;			//Descricao SPA
			"Volumes da Ocorrencia",;			//Descricao ENG
			"99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"16",;						//Ordem
			"DFI_PESOCO",;				//Campo
			"N",;							//Tipo
			11,;							//Tamanho
			4,;							//Decimal
			"Peso Ocorre.",;		    //Titulo
			"Peso Ocorre.",;			//Titulo SPA
			"Peso Ocorre.",;			//Titulo ENG
			"Peso Real da Ocorrencia",;			//Descricao
			"Peso Real da Ocorrencia",;			//Descricao SPA
			"Peso Real da Ocorrencia",;			//Descricao ENG
			"@E 999,999.9999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"17",;						//Ordem
			"DFI_QTDIAS",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Diaria Sem.",;		    //Titulo
			"Diaria Sem.",;			//Titulo SPA
			"Diaria Sem.",;			//Titulo ENG
			"No de diarias semana",;			//Descricao
			"No de diarias semana",;			//Descricao SPA
			"No de diarias semana",;			//Descricao ENG
			"@E 99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"18",;						//Ordem
			"DFI_QTFIMS",;				//Campo
			"N",;							//Tipo
			5,;							//Tamanho
			0,;							//Decimal
			"Dias Fim S",;		    //Titulo
			"Dias Fim S",;			//Titulo SPA
			"Dias Fim S",;			//Titulo ENG
			"No diarias fim de semana",;			//Descricao
			"No diarias fim de semana",;			//Descricao SPA
			"No diarias fim de semana",;			//Descricao ENG
			"@E 99999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"19",;						//Ordem
			"DFI_QTDPER",;				//Campo
			"N",;							//Tipo
			3,;							//Tamanho
			0,;							//Decimal
			"Qtd.Pernoite",;		    //Titulo
			"Qtd.Pernoite",;			//Titulo SPA
			"Qtd.Pernoite",;			//Titulo ENG
			"Qtd de pernoite a pagar",;			//Descricao
			"Qtd de pernoite a pagar",;			//Descricao SPA
			"Qtd de pernoite a pagar",;			//Descricao ENG
			"@E 999",;	//Picture
			"Positivo()",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"20",;						//Ordem
			"DFI_CDRORI",;				//Campo
			"C",;							//Tipo
			6,;							//Tamanho
			0,;							//Decimal
			"Cod.Reg.Ori",;		    //Titulo
			"Cod.Reg.Ori",;			//Titulo SPA
			"Cod.Reg.Ori",;			//Titulo ENG
			"Cod.Regiao Origem",;			//Descricao
			"Cod.Regiao Origem",;			//Descricao SPA
			"Cod.Regiao Origem",;			//Descricao ENG
			"@!",;					//Picture
			"",;			//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"21",;						//Ordem
			"DFI_CDRDES",;				//Campo
			"C",;							//Tipo
			6,;							//Tamanho
			0,;							//Decimal
			"Cod.Reg.Des",;		    //Titulo
			"Cod.Reg.Des",;			//Titulo SPA
			"Cod.Reg.Des",;			//Titulo ENG
			"Cod.Regiao Destino",;	//Descricao
			"Cod.Regiao Destino",;	//Descricao SPA
			"Cod.Regiao Destino",;	//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"22",;						//Ordem
			"DFI_TIPTRA",;				//Campo
			"C",;							//Tipo
			1,;							//Tamanho
			0,;							//Decimal
			"Tipo Transp.",;		    //Titulo
			"Tipo Transp.",;			//Titulo SPA
			"Tipo Transp.",;			//Titulo ENG
			"Tipo Transporte",;	//Descricao
			"Tipo Transporte",;	//Descricao SPA
			"Tipo Transporte",;	//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"23",;						//Ordem
			"DFI_SERTMS",;				//Campo
			"C",;							//Tipo
			1,;							//Tamanho
			0,;							//Decimal
			"Serv.Transp.",;		    //Titulo
			"Serv.Transp.",;			//Titulo SPA
			"Serv.Transp.",;			//Titulo ENG
			"Servico de Transporte",;	//Descricao
			"Servico de Transporte",;	//Descricao SPA
			"Servico de Transporte",;	//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"24",;						//Ordem
			"DFI_DATENC",;				//Campo
			"D",;							//Tipo
			8,;							//Tamanho
			0,;							//Decimal
			"Data Encerra",;		    //Titulo
			"Data Encerra",;			//Titulo SPA
			"Data Encerra",;			//Titulo ENG
			"Data de Encerramento",;	//Descricao
			"Data de Encerramento",;	//Descricao SPA
			"Data de Encerramento",;	//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFI",;			//Arquivo
			"25",;						//Ordem
			"DFI_STATUS",;				//Campo
			"C",;							//Tipo
			1,;							//Tamanho
			0,;							//Decimal
			"Status",;		    //Titulo
			"Status",;			//Titulo SPA
			"Status",;			//Titulo ENG
			"Status",;	//Descricao
			"Status",;	//Descricao SPA
			"Status",;	//Descricao ENG
			"@!",;						//Picture
			"",;							//VALID
			cUsado,;						//USADO
			"",;							//RELACAO
			"",;							//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"1=Em Aberto;2=Liberado;3=Contrato Gerado;4=Nao Gera Contrato",; //CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

//-- Tabela DTY
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DTY"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTY"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DTY",;				//Arquivo
				cOrdem,;					//Ordem
				"DTY_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DTY",;			//Arquivo
				cOrdem,;						//Ordem
				"DTY_TIPUSO",;				//Campo
				"C",;							//Tipo
				01,;							//Tamanho
				0,;							//Decimal
				"Utiliza em",;			   //Titulo
				"Utiliza em",;				//Titulo SPA
				"Utiliza em",;		    	//Titulo ENG
				"Utilizado em Viagem ou Carga",;	//Descricao
				"Utilizado em Viagem ou Carga",;	//Descricao SPA
				"Utilizado em Viagem ou Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;	//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DTY",;			//Arquivo
				cOrdem,;						//Ordem
				"DTY_CARGA",;				//Campo
				"C",;							//Tipo
				06,;							//Tamanho
				0,;							//Decimal
				"Cod.Carga",;			   //Titulo
				"Cod.Carga",;				//Titulo SPA
				"Cod.Carga",;		    	//Titulo ENG
				"Codigo da Carga",;		//Descricao
				"Codigo da Carga",;	//Descricao SPA
				"Codigo da Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"V",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DTY",;			//Arquivo
				cOrdem,;						//Ordem
				"DTY_SEQCAR",;				//Campo
				"C",;							//Tipo
				02,;							//Tamanho
				0,;							//Decimal
				"Seq.Carga",;			   //Titulo
				"Seq.Carga",;				//Titulo SPA
				"Seq.Carga",;		    	//Titulo ENG
				"Seq. da Carga",;			//Descricao
				"Seq. da Carga",;	//Descricao SPA
				"Seq. da Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"V",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DVG
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DVG"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVG"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DVG",;				//Arquivo
				cOrdem,;					//Ordem
				"DVG_GERTIT",;				//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;							//Decimal
				"Ger.Tit.Con.",;			    //Titulo
				"Ger.Tit.Con.",;				//Titulo SPA
				"Ger.Tit.Con.",;		    	//Titulo ENG
				"Gera Titulo do Contrato?",;	//Descricao
				"Gera Titulo do Contrato?",;	//Descricao SPA
				"Gera Titulo do Contrato?",;	//Descricao ENG
				"@!",;	   					//Picture
				"Pertence('12')",;			//VALID
				cUsado,;					//USADO
				"'1'",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Sim;2=Nao",;		//CBOX
				"1=Si;2=No",;			//CBOX SPA
				"1=Yes;2=No",;			//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DUA
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DUA"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUA"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DUA",;			//Arquivo
				cOrdem,;						//Ordem
				"DUA_TIPUSO",;				//Campo
				"C",;							//Tipo
				1,;							//Tamanho
				0,;							//Decimal
				"Utiliza em",;			   //Titulo
				"Utiliza em",;				//Titulo SPA
				"Utiliza em",;		    	//Titulo ENG
				"Utilizado em Viagem ou Carga",;	//Descricao
				"Utilizado em Viagem ou Carga",;	//Descricao SPA
				"Utilizado em Viagem ou Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"Pertence('12')",;	//VALID
				cUsado,;					//USADO
				"Iif(nModulo==43,'1','2')",;	//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;	//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME


	cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"DUA",;				//Arquivo
				cOrdem,;							//Ordem
				"DUA_IDENT",;					//Campo
				"C",;								//Tipo
				09,;								//Tamanho
				0,;								//Decimal
				"Id.Vge/Carga",;			 	//Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"CVC",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"S",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUA",;		//Arquivo
				cOrdem,;					//Ordem
				"DUA_CODCAR",;			//Campo
				"C",;						//Tipo
				06,;						//Tamanho
				0,;						//Decimal
				"Cod.Carga",;			    				//Titulo
				"Cod.Carga",;								//Titulo SPA
				"Cod.Carga",;		    					//Titulo ENG
				"Codigo Carga",;	//Descricao
				"Codigo Carga",;	//Descricao SPA
				"Codigo Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"CVC",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUA",;		//Arquivo
				cOrdem,;					//Ordem
				"DUA_SEQCAR",;			//Campo
				"C",;						//Tipo
				02,;						//Tamanho
				0,;						//Decimal
				"Seq.Carga",;			//Titulo
				"Seq.Carga",;			//Titulo SPA
				"Seq.Carga",;		   //Titulo ENG
				"Sequencia Carga",;	//Descricao
				"Sequencia Carga",;	//Descricao SPA
				"Sequencia Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUA",;				//Arquivo
				cOrdem,;					//Ordem
				"DUA_IDENTR",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vg/Cg.Trf",;			    //Titulo
				"Id.Vg/Cg.Trf",;				//Titulo SPA
				"Id.Vg/Cg.Trf",;		    	//Titulo ENG
				"Identifica de Viagem/Carga Transf.",;	//Descricao
				"Identifica de Viagem/Carga Transf.",;	//Descricao SPA
				"Identifica de Viagem/Carga Transf.",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DVP
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DVP"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVP"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DVP",;			//Arquivo
				cOrdem,;						//Ordem
				"DVP_TIPUSO",;				//Campo
				"C",;							//Tipo
				01,;							//Tamanho
				0,;							//Decimal
				"Utiliza em",;			   //Titulo
				"Utiliza em",;				//Titulo SPA
				"Utiliza em",;		    	//Titulo ENG
				"Utilizado em Viagem ou Carga",;	//Descricao
				"Utilizado em Viagem ou Carga",;	//Descricao SPA
				"Utilizado em Viagem ou Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;	//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DVP",;				//Arquivo
				cOrdem,;					//Ordem
				"DVP_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DVW
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DVW"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DVW"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DVW",;			//Arquivo
				cOrdem,;						//Ordem
				"DVW_TIPUSO",;				//Campo
				"C",;							//Tipo
				1,;							//Tamanho
				0,;							//Decimal
				"Utiliza em",;			   //Titulo
				"Utiliza em",;				//Titulo SPA
				"Utiliza em",;		    	//Titulo ENG
				"Utilizado em Viagem ou Carga",;	//Descricao
				"Utilizado em Viagem ou Carga",;	//Descricao SPA
				"Utilizado em Viagem ou Carga",;	//Descricao ENG
				"@!",;	   			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;	//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

   cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DVW",;				//Arquivo
				cOrdem,;					//Ordem
				"DVW_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DAK
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DAK"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DAK"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DAK",;				//Arquivo
				cOrdem,;					//Ordem
				"DAK_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;					   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	/*
	cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"DAK",;				//Arquivo
				cOrdem,;					//Ordem
				"DAK_CODOPE",;				//Campo
				"C",;						//Tipo
				02,;						//Tamanho
				0,;							//Decimal
				"Cod. Operad.",;		    //Titulo
				"Cod. Operad.",;			//Titulo SPA
				"Cod. Operad.",;	    	//Titulo ENG
				"Codigo da Operadora",;		//Descricao
				"Codigo da Operadora",;		//Descricao SPA
				"Codigo da Operadora",;		//Descricao ENG
				"@!",;					   	//Picture
				"VAZIO().Or.TMSVALFIELD('M->DAK_CODOPE',.T.,'DAK_NOMOPE')",;//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"DEG",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"DAK",;				//Arquivo
				cOrdem,;					//Ordem
				"DAK_NOMOPE",;				//Campo
				"C",;						//Tipo
				30,;						//Tamanho
				0,;							//Decimal
				"Nome Operad.",;		    //Titulo
				"Nome Operad.",;			//Titulo SPA
				"Nome Operad.",;	    	//Titulo ENG
				"Nome da Operadora",;		//Descricao
				"Nome da Operadora",;		//Descricao SPA
				"Nome da Operadora",;		//Descricao ENG
				"@!",;					   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"If(!Inclui,TMSVALFIELD('M->DAK_CODOPE',.F.,'DAK_NOMOPE'),'')",;//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"TMSVALFIELD('DAK->DAK_CODOPE',.F.,'DAK_NOMOPE')",;//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"DAK",;				//Arquivo
				cOrdem,;					//Ordem
				"DAK_PRCTRA",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"N.o Proc. Tr",;		    //Titulo
				"N.o Proc. Tr",;			//Titulo SPA
				"N.o Proc. Tr",;	    	//Titulo ENG
				"N.o. Processo Transporte",;//Descricao
				"N.o. Processo Transporte",;//Descricao SPA
				"N.o. Processo Transporte",;//Descricao ENG
				"@!",;					   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)	
	Aadd(aSX3,{"DAK",;				//Arquivo
				cOrdem,;					//Ordem
				"DAK_OPERPC",;				//Campo
				"C",;						//Tipo
				06,;						//Tamanho
				0,;							//Decimal
				"Ped.Com.Oper",;		    //Titulo
				"Ped.Com.Oper",;			//Titulo SPA
				"Ped.Com.Oper",;	    	//Titulo ENG
				"Ped. de Compra Operadora",;//Descricao
				"Ped. de Compra Operadora",;//Descricao SPA
				"Ped. de Compra Operadora",;//Descricao ENG
				"@!",;					   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
			*/
EndIf

//-- Tabela DAI
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(MsSeek("DAI"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DAI"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DAI",;				//Arquivo
				cOrdem,;					//Ordem
				"DAI_VALFRE",;				//Campo
				"N",;						//Tipo
				14,;						//Tamanho
				2,;							//Decimal
				"Valor Frete",;			    //Titulo
				"Valor Frete",;				//Titulo SPA
				"Valor Frete",;		    	//Titulo ENG
				"Valor do Frete por Item",;	//Descricao
				"Valor do Frete por Item",;	//Descricao SPA
				"Valor do Frete por Item",;	//Descricao ENG
				"@E 999,999,999.99",;	   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

		cOrdem := Soma1(cOrdem)

	Aadd(aSX3,{"DAI",;						//Arquivo
				cOrdem,;					//Ordem
				"DAI_FREAUT",;				//Campo
				"N",;						//Tipo
				14,;						//Tamanho
				2,;							//Decimal
				"Frete Auton.",;		    //Titulo
				"Frete Auton.",;			//Titulo SPA
				"Frete Auton.",;		    //Titulo ENG
				"Frete Autonomo",;			//Descricao
				"Frete Autonomo",;			//Descricao SPA
				"Frete Autonomo",;			//Descricao ENG
				"@E 999,999,999.99",;	   	//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

EndIf	

//-- Tabela SDG
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("SDG"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SDG"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"SDG",;				//Arquivo
				cOrdem,;					//Ordem
				"DG_CODCAR",;				//Campo
				"C",;						//Tipo
				06,;						//Tamanho
				0,;							//Decimal
				"Cod.Carga",;			    //Titulo
				"Cod.Carga",;				//Titulo SPA
				"Cod.Carga",;		    	//Titulo ENG
				"Codigo da Carga",;			//Descricao
				"Codigo da Carga",;			//Descricao SPA
				"Codigo da Carga",;			//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SDG",;				//Arquivo
				cOrdem,;					//Ordem
				"DG_SEQCAR",;				//Campo
				"C",;						//Tipo
				02,;						//Tamanho
				0,;							//Decimal
				"Seq.Carga",;			    //Titulo
				"Seq.Carga",;				//Titulo SPA
				"Seq.Carga",;		    	//Titulo ENG
				"Sequencia da Carga",;		//Descricao
				"Sequencia da Carga",;		//Descricao SPA
				"Sequencia da Carga",;		//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SDG",;				//Arquivo
				cOrdem,;					//Ordem
				"DG_TIPUSO",;				//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;							//Decimal
				"Utiliza em",;			    //Titulo
				"Utiliza em",;				//Titulo SPA
				"Utiliza em",;		    	//Titulo ENG
				"Utilizado em",;			//Descricao
				"Utilizado em",;			//Descricao SPA
				"Utilizado em",;			//Descricao ENG
				"@!",;	   					//Picture
				"Pertence('12')",;			//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;		//CBOX
				"1=Viagem;2=Carga",;		//CBOX SPA
				"1=Viagem;2=Carga",;		//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"Iif(nModulo == 43,'1','2')",;//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SDG",;				//Arquivo
				cOrdem,;					//Ordem
				"DG_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"CVC",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DTQ
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DTQ"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTQ"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DTQ",;				//Arquivo
				cOrdem,;					//Ordem
				"DTQ_IDENT",;				//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;							//Decimal
				"Id.Vge/Carga",;			    //Titulo
				"Id.Vge/Carga",;				//Titulo SPA
				"Id.Vge/Carga",;		    	//Titulo ENG
				"Identificador de Viagem/Carga",;	//Descricao
				"Identificador de Viagem/Carga",;	//Descricao SPA
				"Identificador de Viagem/Carga",;	//Descricao ENG
				"@!",;	   					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER			
				"N"})						//PYME

EndIf

//-- Tabela DTU
lRet := .F.
SX3->(DbSetOrder(1))
SX3->(MsSeek("DTU"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTU"
	lRet    := .T.
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DTU",;		//Arquivo
				cOrdem,;					//Ordem
				"DTU_DATA",;			//Campo
				"D",;						//Tipo
				8,;						//Tamanho
				0,;						//Decimal
				"Data",;				   //Titulo
				"Fecha",;				//Titulo SPA
				"Date",;			    	//Titulo ENG
				"Data",;		         //Descricao
				"Fecha",;				//Descricao SPA
				"Date",;	            //Descricao ENG
				"@!",;					//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"dDataBase",;			//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DTU",;		//Arquivo
				cOrdem,;					//Ordem
				"DTU_HORA",;			//Campo
				"C",;						//Tipo
				4,;						//Tamanho
				0,;						//Decimal
				"Hora",;				   //Titulo
				"Hora",;				   //Titulo SPA
				"Time",;			    	//Titulo ENG
				"Hora",;		         //Descricao
				"Hora",;				   //Descricao SPA
				"Time",;	            //Descricao ENG
				"@R 99:99",;			//Picture
				"",;						//VALID
				cUsado,;						//USADO
				"Left(StrTran(Time(),':',''),4)",;			//RELACAO
				"",;						//F3
				1,;							//NIVEL
				cReserv,;						//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

EndIf

//-- Tabela DFU
Aadd(aSX3,{"DFU",;				//Arquivo
			"01",;						//Ordem
			"DFU_FILIAL",;				//Campo
			"C",;						//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFU",;				//Arquivo
			"02",;						//Ordem
			"DFU_NUMENT"   ,;				//Campo
			"C",;						//Tipo
			6,;						   	//Tamanho
			0,;							//Decimal
			"No.Entrada",;					//Titulo
			"No.Entrada",;   				//Titulo SPA
			"No.Entrada",;      			//Titulo ENG
			"No.Entrada",;			//Descricao
			"No.Entrada",;			//Descricao SPA
			"No.Entrada",;			//Descricao ENG
			"@!",;						//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"TMSA430NET()",;			//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFU",;		//Arquivo
				"03",;					//Ordem
				"DFU_TIPUSO",;			//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;						//Decimal
				"Utiliza em",;		   //Titulo
				"Utiliza em",;			//Titulo SPA
				"Utiliza em",;	    	//Titulo ENG
				"Utilizado em",;		//Descricao
				"Utilizado em",;		//Descricao SPA
				"Utilizado em",;		//Descricao ENG
				"@!",;					//Picture
				"Pertence('12')",;   //VALID
				cUsado,;					//USADO
				"IIf(nModulo==43,'1','2')",;	//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Viagem;2=Carga",;		//CBOX
				"1=Viagem;2=Carga",;		//CBOX SPA
				"1=Viagem;2=Carga",;		//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFU",;		//Arquivo
				"04",;					//Ordem
				"DFU_IDENT",;			//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;						//Decimal
				"Id.Vge/Carga",;		   //Titulo
				"Id.Vge/Carga",;			//Titulo SPA
				"Id.Vge/Carga",;	    	//Titulo ENG
				"Identifica Viagem/Carga",;		//Descricao
				"Identifica Viagem/Carga",;		//Descricao SPA
				"Identifica Viagem/Carga",;		//Descricao ENG
				"@!",;						//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"CVC",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFU",;		//Arquivo
				"06",;					//Ordem
				"DFU_TIPMOV",;			//Campo
				"C",;						//Tipo
				1,;						//Tamanho
				0,;						//Decimal
				"Tipo Movto.",;       //Titulo
				"Tipo Movto.",;     //Titulo SPA
				"Tipo Movto.",;   	//Titulo ENG
				"Tipo Movimentacao",;		//Descricao
				"Tipo Movimentacao",;		//Descricao SPA
				"Tipo Movimentacao",;		//Descricao ENG
				"@!",;						//Picture
				"Pertence('1234')",; 		//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX SPA
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFU",;		//Arquivo
				"07",;					//Ordem
				"DFU_DATMOV",;			//Campo
				"D",;						//Tipo
				08,;						//Tamanho
				0,;						//Decimal
				"Data",;		   //Titulo
				"Data",;			//Titulo SPA
				"Data",;	    	//Titulo ENG
				"Data do Movimento",;	//Descricao
				"Data do Movimento",;	//Descricao SPA
				"Data do Movimento",;	//Descricao ENG
				"",;		   				//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFU",;		//Arquivo
				"08",;					//Ordem
				"DFU_HORMOV",;			//Campo
				"C",;						//Tipo
				04,;						//Tamanho
				0,;						//Decimal
				"Hora",;		   //Titulo
				"Hora",;			//Titulo SPA
				"Hora",;	    	//Titulo ENG
				"Hora do Movimento",;	//Descricao
				"Hora do Movimento",;	//Descricao SPA
				"Hora do Movimento",;	//Descricao ENG
				"@R 99:99",;				//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

//-- Tabela DTO
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DTO"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTO"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DTO",;		//Arquivo
				cOrdem,;					//Ordem
				"DTO_DATA",;			//Campo
				"D",;						//Tipo
				08,;						//Tamanho
				0,;						//Decimal
				"Data",;			   	//Titulo
				"Data",;					//Titulo SPA
				"Data",;	   			//Titulo ENG
				"Data",;					//Descricao
				"Data",;					//Descricao SPA
				"Data",;					//Descricao ENG
				"",;	   				//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)		
	Aadd(aSX3,{"DTO",;		//Arquivo
				cOrdem,;					//Ordem
				"DTO_HORA",;			//Campo
				"C",;						//Tipo
				04,;						//Tamanho
				0,;						//Decimal
				"Hora",;			   	//Titulo
				"Hora",;					//Titulo SPA
				"Hora",;	   			//Titulo ENG
				"Hora",;					//Descricao
				"Hora",;					//Descricao SPA
				"Hora",;					//Descricao ENG
				"@R 99:99",;			//Picture
				"",;						//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DFO
Aadd(aSX3,{"DFO",;				//Arquivo
			"01",;						//Ordem
			"DFO_FILIAL",;				//Campo
			"C",;						   //Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFO",;				//Arquivo
			"02",;						//Ordem
			"DFO_NUMENT"   ,;				//Campo
			"C",;						//Tipo
			6,;						   	//Tamanho
			0,;							//Decimal
			"No.Entrada",;					//Titulo
			"No.Entrada",;   				//Titulo SPA
			"No.Entrada",;      			//Titulo ENG
			"No.Entrada",;			//Descricao
			"No.Entrada",;			//Descricao SPA
			"No.Entrada",;			//Descricao ENG
			"@!",;						//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"TMSA430NET()",;			//RELACAO
			"",;						//F3
			1,;							//NIVEL
			cReserv,;					//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

Aadd(aSX3,{"DFO",;		//Arquivo
				"03",;					//Ordem
				"DFO_TIPUSO",;			//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;						//Decimal
				"Utiliza em",;		   //Titulo
				"Utiliza em",;			//Titulo SPA
				"Utiliza em",;	    	//Titulo ENG
				"Utilizado em",;		//Descricao
				"Utilizado em",;		//Descricao SPA
				"Utilizado em",;		//Descricao ENG
				"@!",;					//Picture
				"Pertence('12')",;   //VALID
				cUsado,;					//USADO
				"IIf(nModulo==43,'1','2')",;	//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Viagem;2=Carga",;		//CBOX
				"1=Viagem;2=Carga",;		//CBOX SPA
				"1=Viagem;2=Carga",;		//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFO",;		//Arquivo
				"04",;					//Ordem
				"DFO_IDENT",;			//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;						//Decimal
				"Id.Vge/Carga",;		   //Titulo
				"Id.Vge/Carga",;			//Titulo SPA
				"Id.Vge/Carga",;	    	//Titulo ENG
				"Identifica Viagem/Carga",;		//Descricao
				"Identifica Viagem/Carga",;		//Descricao SPA
				"Identifica Viagem/Carga",;		//Descricao ENG
				"@!",;						//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"CVC",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFO",;		            //Arquivo
				"06",;					   //Ordem
				"DFO_TIPMOV",;			   //Campo
				"C",;						   //Tipo
				1,;						   //Tamanho
				0,;						   //Decimal
				"Tipo Movto.",;		   //Titulo
				"Tipo Movto.",;			//Titulo SPA
				"Tipo Movto.",;	    	//Titulo ENG
				"Tipo Movimentacao",;	//Descricao
				"Tipo Movimentacao",;	//Descricao SPA
				"Tipo Movimentacao",;	//Descricao ENG
				"@!",;						//Picture
				"Pertence('1234')",; 	//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX SPA
				"1=Entrada;2=Liberacao;3=Reserva;4=Saida",;	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFO",;		//Arquivo
				"07",;					//Ordem
				"DFO_DATMOV",;			//Campo
				"D",;						//Tipo
				08,;						//Tamanho
				0,;						//Decimal
				"Data",;		   //Titulo
				"Data",;			//Titulo SPA
				"Data",;	    	//Titulo ENG
				"Data do Movimento",;	//Descricao
				"Data do Movimento",;	//Descricao SPA
				"Data do Movimento",;	//Descricao ENG
				"",;		   				//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

Aadd(aSX3,{"DFO",;		//Arquivo
				"08",;					//Ordem
				"DFO_HORMOV",;			//Campo
				"C",;						//Tipo
				04,;						//Tamanho
				0,;						//Decimal
				"Hora",;		   //Titulo
				"Hora",;			//Titulo SPA
				"Hora",;	    	//Titulo ENG
				"Hora do Movimento",;	//Descricao
				"Hora do Movimento",;	//Descricao SPA
				"Hora do Movimento",;	//Descricao ENG
				"@R 99:99",;				//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

//-- Tabela DUV
lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("DUV"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUV"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_TIPUSO",;			//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;						//Decimal
				"Utiliza em",;			//Titulo
				"Utiliza em",;			//Titulo SPA
				"Utiliza em",;	      //Titulo ENG
				"Utilizado em",;		//Descricao
				"Utilizado em",;		//Descricao SPA
				"Utilizado em",;		//Descricao ENG
				"@!",;	   			//Picture
				"Pertence('12')",;	//VALID
				cUsado,;					//USADO
				"IIf(nModulo==43,'1','2')",;	//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Viagem;2=Carga",;	//CBOX
				"1=Viagem;2=Carga",;	//CBOX SPA
				"1=Viagem;2=Carga",;	//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;		            //INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_IDENT",;			//Campo
				"C",;						//Tipo
				09,;						//Tamanho
				0,;						//Decimal
				"Id.Vge/Carga",;		   //Titulo
				"Id.Vge/Carga",;			//Titulo SPA
				"Id.Vge/Carga",;	    	//Titulo ENG
				"Identifica Viagem/Carga",;		//Descricao
				"Identifica Viagem/Carga",;		//Descricao SPA
				"Identifica Viagem/Carga",;		//Descricao ENG
				"@!",;						//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"CVC",;						//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_TIPMOV",;			//Campo
				"C",;						//Tipo
				1,;						//Tamanho
				0,;						//Decimal
				"Movimento",;		   //Titulo
				"Movimento",;			//Titulo SPA
				"Movimento",;	    	//Titulo ENG
				"Movimentacao",;		//Descricao
				"Movimentacao",;		//Descricao SPA
				"Movimentacao",;		//Descricao ENG
				"@!",;						//Picture
				"Pertence('12')",; 		//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Entrada;2=Saida",;	//CBOX
				"1=Entrada;2=Saida",;	//CBOX SPA
				"1=Entrada;2=Saida",;	//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_ODOVEI",;			//Campo
				"N",;						//Tipo
				06,;						//Tamanho
				0,;						//Decimal
				"Km",;		   //Titulo
				"Km",;			//Titulo SPA
				"Km",;	    	//Titulo ENG
				"Km do Movimento",;	//Descricao
				"Km do Movimento",;	//Descricao SPA
				"Km do Movimento",;	//Descricao ENG
				"!",;	    			//Picture
				"",; 							//VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER
				"N"})							//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUV",;		 //Arquivo
				cOrdem,;					 //Ordem
				"DUV_DATA",;			 //Campo
				"D",;						 //Tipo
				8,;						 //Tamanho
				0,;						 //Decimal
				"Data",;				    //Titulo
				"Data",;				    //Titulo SPA
				"Data",;			    	 //Titulo ENG
				"Data do Movimento",; //Descricao
				"Data do Movimento",; //Descricao SPA
				"Data do Movimento",; //Descricao ENG
				"",;   					 //Picture
				"",;						 //VALID
				cUsado,;					 //USADO
				"dDataBase",;			 //RELACAO
				"",;						 //F3
				1,;						 //NIVEL
				cReserv,;				 //RESERV
				"",;						 //CHECK
				"",;						 //TRIGGER
				"",;						 //PROPRI
				"N",;						 //BROWSE
				"A",;						 //VISUAL
				"R",;						 //CONTEXT
				"",;						 //OBRIGAT
				"",;						 //VLDUSER
				"",;						 //CBOX
				"",;						 //CBOX SPA
				"",;						 //CBOX ENG
				"",;						 //PICTVAR
				"",;						 //WHEN
				"",;						 //INIBRW
				"",;						 //SXG
				"",;						 //FOLDER
				"N"})						 //PYME

		cOrdem := Soma1(cOrdem)
		Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_HORA",;			//Campo
				"C",;						//Tipo
				4,;						//Tamanho
				0,;						//Decimal
				"Hora",;				   //Titulo
				"Hora",;				   //Titulo SPA
				"Hora",;			    	//Titulo ENG
				"Hora do Movimento",;      //Descricao
				"Hora do Movimento",;	   //Descricao SPA
				"Hora do Movimento",;     //Descricao ENG
				"@R 99:99",;			//Picture
				"",;						//VALID
				cUsado,;	    			//USADO
				"",;	         		//RELACAO
				"",;						//F3
				1,;				   	//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

		cOrdem := Soma1(cOrdem)
		Aadd(aSX3,{"DUV",;			//Arquivo
				cOrdem,;						//Ordem
				"DUV_ODORB1",;				//Campo
				"N",;						   //Tipo
				6,;							//Tamanho
				0,;							//Decimal
				"Km 1o.Reboq",;				      //Titulo
				"Km 1o.Reboq",;						//Titulo SPA
				"Km 1o.Reboq",;			    	   //Titulo ENG
				"Km do 1o.Reboq",;	            //Descricao
				"Km do 1o.Reboq",;	  			   //Descricao SPA
				"Km do 1o.Reboq",;	            //Descricao ENG
				"",;				      //Picture
				"",;			   //VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;			         //WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

		cOrdem := Soma1(cOrdem)		
		Aadd(aSX3,{"DUV",;			//Arquivo
				cOrdem,;						//Ordem
				"DUV_ODORB2",;				//Campo
				"N",;						   //Tipo
				6,;							//Tamanho
				0,;							//Decimal
				"Km 2o.Reboq",;				      //Titulo
				"Km 2o.Reboq",;						//Titulo SPA
				"Km 2o.Reboq",;			    	   //Titulo ENG
				"Km do 2o.Reboq",;	            //Descricao
				"Km do 2o.Reboq",;	  			   //Descricao SPA
				"Km do 2o.Reboq",;	            //Descricao ENG
				"",;				      //Picture
				"",;			            //VALID
				cUsado,;						//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				cReserv,;					//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"N",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;			         //WHEN
				"",;						//INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME

	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DUV",;			//Arquivo
			cOrdem,;				//Ordem
			"DUV_FILANT",;				//Campo
			"C",;							//Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Fil.Anterior",;    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial Anterior"  ,;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			"",;						//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;							//NIVEL
			"",;						//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"",;						//VISUAL
			"",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

		cOrdem := Soma1(cOrdem)
		Aadd(aSX3,{"DUV",;		//Arquivo
				cOrdem,;					//Ordem
				"DUV_STATUS",;			//Campo
				"C",;						//Tipo
				01,;						//Tamanho
				0,;						//Decimal
				"Status",;			//Titulo
				"Status",;			//Titulo SPA
				"Status",;	      //Titulo ENG
				"Status da Pendencia",;		//Descricao
				"Status da Pendencia",;		//Descricao SPA
				"Status da Pendencia",;		//Descricao ENG
				"@!",;	   			//Picture
				"Pertence('12')",;	//VALID
				cUsado,;					//USADO
				"",;						//RELACAO
				"",;						//F3
				1,;						//NIVEL
				cReserv,;				//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"",;						//PROPRI
				"",;						//BROWSE
				"A",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=Em Aberto;2=Baixado",;	//CBOX
				"1=Em Aberto;2=Baixado",;	//CBOX SPA
				"1=Em Aberto;2=Baixado",;	//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",;		            //INIBRW
				"",;						//SXG
				"",;						//FOLDER
				"N"})						//PYME
EndIf

//-- Tabela DFP
cOrdem := '01'
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_FILIAL",;			//Campo
			"C",;						//Tipo
			2,;						//Tamanho
			0,;						//Decimal
			"Filial",;				//Titulo
			"Sucursal",;			//Titulo SPA
			"Branch",;			   //Titulo ENG
			"Filial do Sistema",;//Descricao
			"Sucursal",;			//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					//Picture
			"",;						//VALID
			cNaoUsado,;				//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cNaoReserv,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_DOCDCT"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Doc.Transp."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		            //VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_SERDCT"  ,; 		//Campo
			"C",;						//Tipo
			3,;                  //Tamanho
			0,;						//Decimal
			"Ser.Dc.Tran."    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Serie Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		            //VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_ITEM"  ,;   		//Campo
			"C",;						//Tipo
			2,;		  				//Tamanho
			0,;						//Decimal
			"Item"          ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Item"             ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_FILDCS"  ,; 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Fil.Dc.Saida"   ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Filial Documento Saida",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"cFilAnt",;          //RELACAO
			"DLB",;	  		      //F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_DOCDCS"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Doc.Saida"       ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.Documento Saida",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			"SF202"     ,;	 		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME
			
cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_SERDCS"   ,; 		//Campo
			"C",;						//Tipo
			3,;                  //Tamanho
			0,;						//Decimal
			"Ser.Dc.Saida"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Serie Documento Saida"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_CODCLI"   ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Cod.Cliente"     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Código do Cliente"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		//VALID
			cUsado,;			     //USADO
			"OmA360Ini('M->DFP_CODCLI')",;     //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"001",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_LOJCLI"   ,; 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Loja Cliente"     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Loja do Cliente"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		//VALID
			cUsado,;			//USADO
			"OmA360Ini('M->DFP_LOJCLI')",;     //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"002",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_NOMCLI"   ,; 		//Campo
			"C",;						//Tipo
			40,;                  //Tamanho
			0,;						//Decimal
			"Nome Cliente"     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Nome do Cliente"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		            //VALID
			cUsado,;			      //USADO
			"OmA360Ini('M->DFP_NOMCLI')",;     //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_FORNEC",;		 	//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Fornecedor",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Codigo do Fornecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;						//VALID
			cUsado,;			     	//USADO
			"",;						//RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"001",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_LOJFOR",;	 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Loja",;					//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Loja do Fornecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;						//VALID
			cUsado,;					//USADO
			"",;						//RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"002",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFP",;				//Arquivo
			cOrdem,;					//Ordem
			"DFP_VALFRE",;    	//Campo
			"N",;			         //Tipo
			14,;             		//Tamanho
			2,;						//Decimal
			"Vl.Frete",;	      //Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor do Frete",;	//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",;//Picture
			"",;						//VALID
			cUsadoObrig,;	     	//USADO
			"",;     				//RELACAO
			""         ,;	   	//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

//-- Tabela DFQ
cOrdem := '01'
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;						//Ordem
			"DFQ_FILIAL",;				//Campo
			"C",;						   //Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cNaoUsado,;				//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cNaoReserv,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_NUMFAT"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"No.Fatura"       ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.da Fatura de Transporte",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""          ,;	 		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_CODFOR"   ,; 	//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Cod.Fornec."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Código do Fornecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			"SA2"      ,;	   	//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"001",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_LOJFOR"   ,; 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Loja Fornec."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Loja do Fornecedor"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;     //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"002",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_NOMFOR"   ,; 	//Campo
			"C",;						//Tipo
			40,;                 //Tamanho
			0,;						//Decimal
			"Nome Fornec."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Nome do Fornecedor" ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		            //VALID
			cUsado,;			      //USADO
			"Iif(Inclui,'',Posicione('SA2',1,xFilial('SA2')+DFQ->(DFQ_CODFOR+DFQ_LOJFOR),'A2_NOME'))",;     //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"Posicione('SA2',1,xFilial('SA2')+DFQ->(DFQ_CODFOR+DFQ_LOJFOR),'A2_NOME')",;	//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_DATEMI"   ,; 		//Campo
			"D",;						//Tipo
			8,;                  //Tamanho
			0,;						//Decimal
			"Data Emissão"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Data de Emissao"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_DATVEN"   ,; 		//Campo
			"D",;						//Tipo
			8,;                  //Tamanho
			0,;						//Decimal
			"Data Vencto."    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Data de Vencimento"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_VALFAT"   ,; 		//Campo
			"N",;						//Tipo
			14,;                  //Tamanho
			2,;						//Decimal
			"Val.Fatura"      ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor da Fatura"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_ACRESC"   ,; 		//Campo
			"N",;						//Tipo
			14,;                  //Tamanho
			2,;						//Decimal
			"Val.Acresc."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor de Acrescimo"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsado,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_DECRES"   ,; 		//Campo
			"N",;						//Tipo
			14,;                  //Tamanho
			2,;						//Decimal
			"Val.Decresc."    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor de Decrescimo"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsado,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_QTDDCT"   ,; 		//Campo
			"N",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Qt.Dc.Transp"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Qtde.Documentos de Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999",; 					//Picture
			"",;		//VALID
			cUsado,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_VALDCT"   ,; 		//Campo
			"N",;						//Tipo
			14,;                  //Tamanho
			2,;						//Decimal
			"Vl.Dc.Transp"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor Documentos de Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",; 					//Picture
			"",;		//VALID
			cUsado,;			     //USADO
			"",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFQ",;				//Arquivo
			cOrdem,;					//Ordem
			"DFQ_STATUS"   ,; 		//Campo
			"C",;						//Tipo
			1,;                  //Tamanho
			0,;						//Decimal
			"Status"          ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Status da Fatura"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"Pertence('1234')",;		//VALID
			cUsado,;			     //USADO
			"'1'",;     //RELACAO
			""         ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"1=Em Aberto;2=Liberada p/ Pagto;3=Pagto Autorizado;4=Pagto Autorizado c/ Diferença",;	//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

//-- Tabela DFR
cOrdem := '01'
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;						//Ordem
			"DFR_FILIAL",;				//Campo
			"C",;						   //Tipo
			2,;							//Tamanho
			0,;							//Decimal
			"Filial",;				    //Titulo
			"Sucursal",;				//Titulo SPA
			"Branch",;			    	//Titulo ENG
			"Filial do Sistema",;		//Descricao
			"Sucursal",;				//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					   	//Picture
			"",;						//VALID
			cNaoUsado,;				//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cNaoReserv,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_NUMFAT"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"No.Fatura"       ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.da Fatura de Transporte",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cNaoUsado,;			//USADO
			"",;                 //RELACAO
			""          ,;	 		//F3
			1,;						//NIVEL
			cNaoReserv,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_ITEM"    ,; 		//Campo
			"C",;						//Tipo
			4,;                  //Tamanho
			0,;						//Decimal
			"Item"            ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Item da Fatura"            ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""          ,;	 		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_FILDCT"  ,; 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Fil.Dc.Tran."   ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Filial Documento Transporte",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"cFilAnt",;          //RELACAO
			"DLB",;	  		      //F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_DOCDCT"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Doc.Transp."       ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.Documento Transporte",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			"DFS",;			 		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_SERDCT"   ,; 		//Campo
			"C",;						//Tipo
			3,;                  //Tamanho
			0,;						//Decimal
			"Ser.Dc.Tran."    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Serie Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA365Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFR",;				//Arquivo
			cOrdem,;					//Ordem
			"DFR_VALDCT"   ,; 		//Campo
			"N",;						//Tipo
			14,;                  //Tamanho
			2,;						//Decimal
			"Val.Dc.Trans"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",;//Picture
			"",;		//VALID
			cUsadoObrig,;			//USADO
			"Iif(Inclui,'',Posicione('DFS',1,DFR->(DFR_FILDCT+DFR_DOCDCT+DFR_SERDCT),'DFS_VALOR'))",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME


//-- Tabela DFS
cOrdem := '01'
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_FILIAL",;			//Campo
			"C",;						//Tipo
			2,;						//Tamanho
			0,;						//Decimal
			"Filial",;				//Titulo
			"Sucursal",;			//Titulo SPA
			"Branch",;			   //Titulo ENG
			"Filial do Sistema",;//Descricao
			"Sucursal",;			//Descricao SPA
			"Branch of the system.",;	//Descricao ENG
			"@!",;					//Picture
			"",;						//VALID
			cNaoUsado,;				//USADO
			"",;						//RELACAO
			"",;						//F3
			1,;						//NIVEL
			cNaoReserv,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_DOCDCT"  ,; 		//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Doc.Transp."     ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"No.Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			"SF102",;   	 		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_SERDCT"  ,; 		//Campo
			"C",;						//Tipo
			3,;                  //Tamanho
			0,;						//Decimal
			"Ser.Dc.Tran."    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Serie Documento Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;                 //RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_FORNEC",;		 	//Campo
			"C",;						//Tipo
			6,;                  //Tamanho
			0,;						//Decimal
			"Fornecedor",;			//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Codigo do Fornecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"ExistCpo('SA2',,,,,.F.) .And. OmA360Vld()",;		//VALID
			cUsadoObrig,;	     	//USADO
			"",;						//RELACAO
			"FOR",;		   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"001",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_LOJFOR",;	 		//Campo
			"C",;						//Tipo
			2,;                  //Tamanho
			0,;						//Decimal
			"Loja",;					//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Loja do Fornecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"ExistCpo('SA2',M->DFS_FORNEC+M->DFS_LOJFOR) .And. OmA360Vld()",;		//VALID
			cUsadoObrig,;			//USADO
			"",;						//RELACAO
			"",;			   		//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"002",;					//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_NOMFOR",; 		//Campo
			"C",;				  		//Tipo
			40,;                 //Tamanho
			0,;						//Decimal
			"Nome Fornecedor",;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Nome do Fronecedor",;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@!",; 					//Picture
			"",;		            //VALID
			cUsado,;			      //USADO
			"OmA360Ini('M->DFS_NOMFOR')",;//RELACAO
			""      ,;	   		//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"S",;						//BROWSE
			"V",;						//VISUAL
			"V",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;						//SXG
			"",;						//FOLDER
			"N"})						//PYME

cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_VALOR",; 			//Campo
			"N",;						//Tipo
			14,;                 //Tamanho
			2,;						//Decimal
			"Vl.Dc.Transp"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor Documentos de Transporte"  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",;//Picture
			"",;						//VALID
			cUsadoObrig,;	     	//USADO
			"",;     				//RELACAO
			""         ,;	   	//F3
			1,;						//NIVEL
			cReservObrig,;			//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"A",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME
			
cOrdem := Soma1(cOrdem)
Aadd(aSX3,{"DFS",;				//Arquivo
			cOrdem,;					//Ordem
			"DFS_VALDIF",; 		//Campo
			"N",;						//Tipo
			14,;                 //Tamanho
			2,;						//Decimal
			"Vl.Diferenca"    ,;	//Titulo
			"",;			   		//Titulo SPA
			"",;			      	//Titulo ENG
			"Valor Diferenca do Dc.Transp."  ,;//Descricao
			"",;						//Descricao SPA
			"",;						//Descricao ENG
			"@E 999,999,999.99",;//Picture
			"",;						//VALID
			cUsado,;			     	//USADO
			"",;     				//RELACAO
			""         ,;	   	//F3
			1,;						//NIVEL
			cReserv,;				//RESERV
			"",;						//CHECK
			"",;						//TRIGGER
			"S",;						//PROPRI
			"N",;						//BROWSE
			"V",;						//VISUAL
			"R",;						//CONTEXT
			"",;						//OBRIGAT
			"",;						//VLDUSER
			"",;						//CBOX
			"",;						//CBOX SPA
			"",;						//CBOX ENG
			"",;						//PICTVAR
			"",;						//WHEN
			"",;						//INIBRW
			"",;    				   //SXG
			"",;						//FOLDER
			"N"})						//PYME

lRet := .F.
SX3->(dbSetOrder(1))
SX3->(dbSeek("SA4"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA4"
	lRet   := .T.
	cOrdem := Soma1(SX3->X3_ORDEM)
EndIf
If lRet
	Aadd(aSX3,{"SA4",;						//Arquivo
				cOrdem,;							//Ordem
				"A4_RATFRE",;					//Campo
				"C",;					   		//Tipo
				1,;					   		//Tamanho
				0,;								//Decimal
				"Rateio Frete",;				//Titulo
				"Rateio Frete",;				//Titulo SPA
				"Rateio Frete",;				//Titulo ENG
				"Rateio do Frete",;			//Descricao
				"Rateio do Frete",;			//Descricao SPA
				"Rateio do Frete",;			//Descricao ENG
				"@!",;							//Picture
				"Pertence('1234')",;			//VALID
				cUsado,;							//USADO
				"'1'",;							//RELACAO
				"",;								//F3
				1,;								//NIVEL
				cReserv,;						//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Peso;2=Quantidade;3=Volume;4=Item",;	//CBOX
				"1=Peso;2=Quantidade;3=Volume;4=Item",;	//CBOX SPA
				"1=Peso;2=Quantidade;3=Volume;4=Item",;	//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"",;								//FOLDER
				"N"})								//PYME
EndIf

ProcRegua(Len(aSX3))
SX3->(dbSetOrder(2))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") //
		Endif
	EndIf
Next i

//-- Alterando posicação dos campos da tabela DTU
SX3->(dbSetOrder(2)) 
If SX3->(dbSeek("DTU_NUMENT"))
	RecLock('SX3',.F.)
	SX3->X3_USADO   := cUsado
	MsUnLock()
EndIf
If SX3->(dbSeek("DTU_DATA"))
	RecLock('SX3',.F.)
	SX3->X3_USADO   := cUsado
	MsUnLock()
EndIf
If SX3->(dbSeek("DTU_HORA"))
	RecLock('SX3',.F.)
	SX3->X3_USADO   := cUsado
	MsUnLock()
EndIf
If SX3->(dbSeek("DTU_ODOVEI"))
	RecLock('SX3',.F.)
	SX3->X3_USADO   := cUsado
	MsUnLock()
EndIf
If SX3->(dbSeek("DTU_PLACA"))
	RecLock("SX3",.F.)
	SX3->X3_ORDEM   := "03"
	SX3->X3_VISUAL  := "A"
	SX3->X3_TAMANHO := 8
	SX3->X3_F3      := "DA302"
	SX3->X3_VALID   := "ExistCpo('DA3',M->DTU_PLACA,3) .And. TmsA430Vld() .And. TmsA430St(1)"
	SX3->X3_TRIGGER := "S"
	MsUnLock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao são novos, quais tiveram alteração de tamanho         ³
//³O parâmetro passado em aAlterTb eh o nome da tabela que contém o campo que foi alterado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i:= 1 to len(aAlterTb)
	If !(aAlterTb[i]$cAlias)
		lSX3 := .T.
		cAlias += aAlterTb[i]+"/"
		aAdd(aArqUpd,aAlterTb[i])
	EndIf
Next i

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSIX ³ Autor ³Eduardo Vicente        ³ Data ³29/05/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//-- Excluir este indice, pois foi alterado.	(Tabela DFQ)
SIX->(DbSetOrder(1))
If SIX->(MsSeek("DFQ1"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DFQ") + "|" + RetSqlName("DFQ") + "1") //Exclui sem precisar baixar o TOP
EndIf

//-- Excluir este indice, pois foi alterado.	(Tabela DFP)
SIX->(DbSetOrder(1))
If SIX->(MsSeek("DFP1"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DFP") + "|" + RetSqlName("DFP") + "1") //Exclui sem precisar baixar o TOP
EndIf

//-- Excluir este indice, pois foi alterado.	(Tabela DFP)
SIX->(DbSetOrder(1))
If SIX->(MsSeek("DFP2"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DFP") + "|" + RetSqlName("DFP") + "2") //Exclui sem precisar baixar o TOP
EndIf

	aadd(aSIX,{"DAS",;   							//Indice
		"1",;               						//Ordem
		"DAS_FILIAL+DAS_COD+DAS_SEQCAR",;			//Chave
		"Filial+Codigo+Seq.Carga",;    			//Descicao Port.
		"Filial+Codigo+Seq.Carga",;				//Descicao Spa.
		"Filial+Codigo+Seq.Carga",;				//Descicao Eng.
		"S",; 										//Proprietario
		"",;  										//F3
		"",;  										//NickName
		"S"}) 										//ShowPesq
		
	aadd(aSIX,{"DAT",;   							//Indice
		"1",;               						//Ordem
		"DAT_FILIAL+DAT_COD+DAT_SEQCAR+DAT_CODPAS",;//Chave
		"Filial+Codigo+Seq.Carga+Componente",;		//Descicao Port.
		"Filial+Codigo+Seq.Carga+Componente",;		//Descicao Spa.
		"Filial+Codigo+Seq.Carga+Componente",;		//Descicao Eng.
		"S",; 										//Proprietario
		"",;  										//F3
		"",;  										//NickName
		"S"}) 										//ShowPesq

	aadd(aSIX,{"DAK",;   						//Indice
		"4",;               					//Ordem
		"DAK_FILIAL+DAK_IDENT",;				//Chave
		"Filial+Identificador",;	 			//Descicao Port.
		"Filial+Identificador",;				//Descicao Spa.
		"Filial+Identificador",;				//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"SDG",;   						//Indice
		"5",;               					//Ordem
		"DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI",;//Chave
		"Filial+Utiliza em+Identificador+Veiculo",;//Descicao Port.
		"Filial+Utiliza em+Identificador+Veiculo",;//Descicao Spa.
		"Filial+Utiliza em+Identificador+Veiculo",;//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	/*
	aadd(aSIX,{"DEQ",;   						//Indice
		"1",;               					//Ordem
		"DEQ_FILIAL+DEQ_TIPUSO+DEQ_IDENT+DEQ_CODFOR+DEQ_LOJFOR",;//Chave
		"Filial+Utiliza em+Identificador+Fornecedor+Loja",;//Descicao Port.
		"Filial+Utiliza em+Identificador+Fornecedor+Loja",;//Descicao Spa.
		"Filial+Utiliza em+Identificador+Fornecedor+Loja",;//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DER",;   						//Indice
		"1",;               					//Ordem
		"DER_FILIAL+DER_TIPUSO+DER_IDENT",;		//Chave
		"Filial+Utiliza em+Identificador",;		//Descicao Port.
		"Filial+Utiliza em+Identificador",;		//Descicao Spa.
		"Filial+Utiliza em+Identificador",;		//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DES",;   						//Indice
		"1",;               					//Ordem
		"DES_FILIAL+DES_TIPUSO+DES_IDENT",;		//Chave
		"Filial+Utiliza em+Identificador",;		//Descicao Port.
		"Filial+Utiliza em+Identificador",;		//Descicao Spa.
		"Filial+Utiliza em+Identificador",;		//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq
	*/

	aadd(aSIX,{"DTQ",;   						//Indice
		"6",;               					//Ordem
		"DTQ_FILIAL+DTQ_IDENT",;				//Chave
		"Filial+Identificador",;				//Descicao Port.
		"Filial+Identificador",;				//Descicao Spa.
		"Filial+Identificador",;				//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DFI",;   						//Indice
		"1",;               					//Ordem
		"DFI_FILIAL+DFI_TIPUSO+DFI_IDENT",;		//Chave
		"Filial+Utiliza em+Id.Vge/Carga",;			//Descicao Port.
		"Filial+Utiliza em+Id.Vge/Carga",;			//Descicao Spa.
		"Filial+Utiliza em+Id.Vge/Carga",;			//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DTY",;   						//Indice
		"2",;               					//Ordem
		"DTY_FILIAL+DTY_TIPUSO+DTY_IDENT+DTY_NUMCTC",;		//Chave
		"Filial+Utiliza em+Id.Vge/Carga+No Contrato",;		//Descicao Port.
		"Filial+Utiliza em+Id.Vge/Carga+No Contrato",;		//Descicao Spa.
		"Filial+Utiliza em+Id.Vge/Carga+No Contrato",;		//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DVW",;   						//Indice
		"1",;               					//Ordem
		"DVW_FILIAL+DVW_IDENT+DVW_CODPAS",;		//Chave
		"Filial+Id.Vge/Carga+Cod.Componente",;	//Descicao Port.
		"Filial+Id.Vge/Carga+Cod.Componente",;	//Descicao Spa.
		"Filial+Id.Vge/Carga+Cod.Componente",;	//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DVP",;   														//Indice
		"1",;               														//Ordem
		"DVP_FILIAL+DVP_FILORI+DVP_NUMCTC+DVP_TIPUSO+DVP_IDENT",;	//Chave
		"Filial+Fil.Ori+No Contrato+Utiliza em+Id.Vge/Carga",;			//Descicao Port.
		"Filial+Fil.Ori+No Contrato+Utiliza em+Id.Vge/Carga",;			//Descicao Spa.
		"Filial+Fil.Ori+No Contrato+Utiliza em+Id.Vge/Carga",;			//Descicao Eng.
		"S",; 																		//Proprietario
		"",;  																		//F3
		"",;  																		//NickName
		"S"}) 																		//ShowPesq
	
	aadd(aSIX,{"DFU",;   							//Indice
		"1",;               						   //Ordem
		"DFU_FILIAL+DFU_NUMENT+DFU_TIPMOV",;			//Chave
		"Filial+No.Entrada+Tipo Movto.",;    		//Descicao Port.
		"Filial+No.Entrada+Tipo Movto.",;			//Descicao Spa.
		"Filial+No.Entrada+Tipo Movto.",;			//Descicao Eng.
		"S",; 										//Proprietario
		"",;  										//F3
		"",;  										//NickName
		"S"}) 										//ShowPesq


	aadd(aSIX,{"DFO",;   							//Indice
		"1",;               						   //Ordem
		"DFO_FILIAL+DFO_NUMENT+DFO_TIPMOV",;			//Chave
		"Filial+No.Entrada+Tipo Movto.",;    	//Descicao Port.
		"Filial+No.Entrada+Tipo Movto.",;		//Descicao Spa.
		"Filial+No.Entrada+Tipo Movto.",;	   //Descicao Eng.
		"S",; 										//Proprietario
		"",;  										//F3
		"",;  										//NickName
		"S"}) 										//ShowPesq

	aadd(aSIX,{"DUV",;   						//Indice
		"1",;               					//Ordem
		"DUV_FILIAL+DUV_TIPUSO+DUV_IDENT+DUV_CODVEI+DUV_TIPMOV",;//Chave
		"Filial+Utiliza em+Identificador+Veiculo+Tipo Movto.",;//Descicao Port.
		"Filial+Utiliza em+Identificador+Veiculo+Tipo Movto.",;//Descicao Spa.
		"Filial+Utiliza em+Identificador+Veiculo+Tipo Movto.",;//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"S"}) 									//ShowPesq

	aadd(aSIX,{"DUV",;   					//Indice
		"2",;               					//Ordem
		"DUV_TIPUSO+DUV_IDENT+DTOS(DUV_DATA)+DUV_HORA",;//Chave
		"Utiliza em+Identificador+Data+Hora",;//Descicao Port.
		"Utiliza em+Identificador+Data+Hora",;//Descicao Spa.
		"Utiliza em+Identificador+Data+Hora",;//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"N"}) 									//ShowPesq

	aadd(aSIX,{"DUV",;   					//Indice
		"3",;               					//Ordem
		"DUV_STATUS+DUV_CODVEI",;        //Chave
		"Status+Veiculo",;					//Descicao Port.
		"Status+Veiculo",;					//Descicao Spa.
		"Status+Veiculo",;					//Descicao Eng.
		"S",; 									//Proprietario
		"",;  									//F3
		"",;  									//NickName
		"N"}) 									//ShowPesq

//-- Tabela DFP
aadd(aSIX,{"DFP",;   			//Indice
		"1",;                 	//Ordem
		"DFP_FILIAL+DFP_DOCDCT+DFP_SERDCT+DFP_FORNEC+DFP_LOJFOR+DFP_ITEM",;//Chave
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Item",;//Descicao Port.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Item",;//Descicao Spa.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Item",;//Descicao Eng.
		"S",; 						//Proprietario
		"",;                    //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

aadd(aSIX,{"DFP",;   			//Indice
		"2",;                 	//Ordem
		"DFP_FILIAL+DFP_DOCDCT+DFP_SERDCT+DFP_FORNEC+DFP_LOJFOR+DFP_FILDCS+DFP_DOCDCS+DFP_SERDCS",;//Chave
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Fil.Dc.Saida+Doc.Saida+Ser.Dc.Saida",;//Descicao Port.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Fil.Dc.Saida+Doc.Saida+Ser.Dc.Saida",;//Descicao Spa.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja Fornec.+Fil.Dc.Saida+Doc.Saida+Ser.Dc.Saida",;//Descicao Eng.
		"S",; 						//Proprietario
		"",;                    //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

//-- Tabela DFQ
aadd(aSIX,{"DFQ",;   			//Indice
		"1",;                 	//Ordem
		"DFQ_FILIAL+DFQ_NUMFAT+DFQ_CODFOR+DFQ_LOJFOR",;	//Chave
		"No.Fatura+Cod.Fornec+Loja Fornec.",;				//Descicao Port.
		"No.Fatura+Cod.Fornec+Loja Fornec.",;				//Descicao Spa.
		"No.Fatura+Cod.Fornec+Loja Fornec.",;				//Descicao Eng.
		"S",; 						//Proprietario
		"XXX",;                 //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

aadd(aSIX,{"DFQ",;   			//Indice
		"2",;                 	//Ordem
		"DFQ_FILIAL+DFQ_CODFOR+DFQ_LOJFOR+DFQ_NUMFAT",;//Chave
		"Cod.Fornec+Loja Fornec.+No.Fatura",;//Descicao Port.
		"Cod.Fornec+Loja Fornec.+No.Fatura",;//Descicao Spa.
		"Cod.Fornec+Loja Fornec.+No.Fatura",;//Descicao Eng.
		"S",; 						//Proprietario
		"SA2+XXX+XXX",;         //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

aadd(aSIX,{"DFQ",;   			//Indice
		"3",;                 	//Ordem
		"DFQ_FILIAL+DTOS(DFQ_DATEMI)+DFQ_NUMFAT",;//Chave
		"Data Emissão+No.Fatura",;//Descicao Port.
		"Data Emissão+No.Fatura",;//Descicao Spa.
		"Data Emissão+No.Fatura",;//Descicao Eng.
		"S",; 						//Proprietario
		"XXX+XXX",;             //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

//-- Tabela DFR
aadd(aSIX,{"DFR",;   			//Indice
		"1",;                 	//Ordem
		"DFR_FILIAL+DFR_NUMFAT+DFR_ITEM",;//Chave
		"No.Fatura+Item",;//Descicao Port.
		"No.Fatura+Item",;//Descicao Spa.
		"No.Fatura+Item",;//Descicao Eng.
		"S",; 						//Proprietario
		"",;                 //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq

aadd(aSIX,{"DFR",;   			//Indice
		"2",;                 	//Ordem
		"DFR_FILIAL+DFR_FILDCT+DFR_DOCDCT+DFR_SERDCT+DFR_NUMFAT",;//Chave
		"Fil.Dc.Tran.+Doc.Transp+Ser.Dc.Tran.+No.Fatura",;//Descicao Port.
		"Fil.Dc.Tran.+Doc.Transp+Ser.Dc.Tran.+No.Fatura",;//Descicao Spa.
		"Fil.Dc.Tran.+Doc.Transp+Ser.Dc.Tran.+No.Fatura",;//Descicao Eng.
		"S",; 						//Proprietario
		"",;                    //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq


aadd(aSIX,{"DFS",;   			//Indice
		"S",;                 	//Ordem
		"DFS_FILIAL+DFS_DOCDCT+DFS_SERDCT+DFS_FORNEC+DFS_LOJFOR",;//Chave
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja",;//Descicao Port.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja",;//Descicao Spa.
		"Doc.Transp+Ser.Dc.Tran.+Fornecedor+Loja",;//Descicao Eng.
		"S",; 						//Proprietario
		"",;                    //F3
		"",;  						//NickName
		"S"}) 						//ShowPesq
				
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
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			Endif
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

//-- Excluir estes indices, nao serao mais utilizados	(Tabela DUV)
If SIX->(MsSeek("DUV4"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DUV") + "|" + RetSqlName("DUV") + "4") //Exclui sem precisar baixar o TOP
EndIf
If SIX->(MsSeek("DUV5"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DUV") + "|" + RetSqlName("DUV") + "5") //Exclui sem precisar baixar o TOP
EndIf
//-- Excluir estes indices, nao serao mais utilizados	(Tabela DTU)
If SIX->(MsSeek("DTU5"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DTU") + "|" + RetSqlName("DTU") + "5") //Exclui sem precisar baixar o TOP
EndIf
If SIX->(MsSeek("DTU6"))
	lSix := .T.
	RecLock("SIX",.F.)
	dbDelete()
	MsUnlock()
	TcInternal(60,RetSqlName("DTU") + "|" + RetSqlName("DTU") + "6") //Exclui sem precisar baixar o TOP
EndIf

If lSix
	cTexto += "Índices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX6 ³ Autor ³Eduardo Vicente        ³ Data ³21/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{	"  ",;
			"MV_IDENTVC",;
			"C",;
			"Ultimo numero sequencial utilizado pra Carga/Viagem.",;
			"Ultimo numero sequencial utilizado pra Carga/Viagem.",;
			"Ultimo numero sequencial utilizado pra Carga/Viagem.",;
			"Este valor nao deve ser alterado pelos usuarios.",;
			"Este valor nao deve ser alterado pelos usuarios.",;
			"Este valor nao deve ser alterado pelos usuarios.",;
			"",;
			"",;
			"",;
			"000000001",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_FRETEPV",;
			"L",;
			"Define se frete calculado na carga sera gravado no  ",;
			"Define se frete calculado na carga sera gravado no  ",;
			"Define se frete calculado na carga sera gravado no  ",;
			"pedido de venda.                                ",;
			"pedido de venda.                                ",;
			"pedido de venda.                                ",;
			"",;
			"",;
			"",;
			".T.",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_OSDESCF",;
			"L",;
			"Desconta o Valor FOB dos Pedidos",;
			"Desconta o Valor FOB dos Pedidos",;
			"Desconta o Valor FOB dos Pedidos",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			".T.",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_OSEXPDF",;
			"C",;
			"Expressao para Desconto dos Pedidos FOB",;
			"Expressao para Desconto dos Pedidos FOB",;
			"Expressao para Desconto dos Pedidos FOB",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_DESDEV",;
			"C",;
			"Informe o Codigo de Despesa para Devolucao",;
			"Informe o Codigo de Despesa para Devolucao",;
			"Informe o Codigo de Despesa para Devolucao",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_PREFDCT",;
			"C",;
			"Informe o Prefixo do Titulo da Conferencia",;
			"Informe o Prefixo do Titulo da Conferencia",;
			"Informe o Prefixo do Titulo da Conferencia",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})

AADD(aSx6,{	"  ",;
			"MV_NATDCT",;
			"C",;
			"Informe a Natureza do Titulo da Conferencia",;
			"Informe o Natureza do Titulo da Conferencia",;
			"Informe o Natureza do Titulo da Conferencia",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"",;
			"S",;
			"S"})

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			lSX6	:= .T.
			If !(aSX6[i,2]$cAlias)
				cAlias += aSX6[i,2]+"/"
			EndIf
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Parametros...")
		EndIf
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX7 ³ Autor ³Eduardo Vicente        ³ Data ³21/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Atualizacao TMS                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuSX7()

Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX7   := .F.
Local cTexto := ''

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

aAdd(aSX7,{	"DAT_CODPAS",;					//Campo
			"001",;							//Sequencia
			"DT3->DT3_DESCRI",;				//Regra
			"DAT_DESCRI",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"DT3",;							//Alias
			1,;								//Ordem do Indice
			"xFilial('DT3')+M->DAT_CODPAS",;//Chave
			"S",;							//Proprietario
			"!Empty(M->DAT_CODPAS)"})		//Condicao
			
aAdd(aSX7,{	"DUA_IDENT",;					//Campo
			"001",;							//Sequencia
			"DAK->DAK_COD",;				//Regra
			"DUA_CODCAR",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"DAK",;							//Alias
			4,;								//Ordem do Indice
			"xFilial()+M->DUA_IDENT",;//Chave
			"S",;							//Proprietario
			"M->DUA_TIPUSO =='2'"})		//Condicao

aAdd(aSX7,{	"DUA_IDENT",;					//Campo
			"002",;							//Sequencia
			"DAK->DAK_SEQCAR",;				//Regra
			"DUA_SEQCAR",;	      			//Campo Dominio
			"P",;              				//Tipo
			"S",;  							//Posiciona?
			"DAK",;							//Alias
			4,;								//Ordem do Indice
			"xFilial()+M->DUA_IDENT",;//Chave
			"S",;							//Proprietario
			"M->DUA_TIPUSO =='2'"})		//Condicao
			
aAdd(aSX7,{	"DTU_PLACA",;			//Campo
			"001",;						//Sequencia
			"DA3->DA3_DESC",;       //Regra
			"DTU_MODVEI",;	      	//Campo Dominio
			"P",;              		//Tipo
			"S",;  						//Posiciona?
			"DA3",;		   			//Alias
			3,;							//Ordem do Indice
			"xFilial('DA3')+M->DTU_PLACA",; //Chave
			"",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"DTU_PLACA",;			//Campo
			"002",;						//Sequencia
			"Posicione('DA3',3,xFilial('DA3')+M->DTU_PLACA,'DA3_COD')",; //Regra
			"DTU_CODVEI",;	      	//Campo Dominio
			"P",;              		//Tipo
			"N",;  						//Posiciona?
			"",;		   				//Alias
			0,;							//Ordem do Indice
			"",;                    //Chave
			"",;							//Proprietario
			""})							//Condicao

aAdd(aSX7,{	"DTU_PLACA",;			//Campo
			"003",;						//Sequencia
			"TMSTipoVei(Posicione('DA3',3,xFilial('DA3')+M->DTU_PLACA,'DA3_COD'))",; //Regra
			"DTU_TIPVEI",;	      	//Campo Dominio
			"P",;              		//Tipo
			"N",;  						//Posiciona?
			"",;		   				//Alias
			0,;							//Ordem do Indice
			"",;                    //Chave
			"",;							//Proprietario
			""})							//Condicao
			
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
SX7->(DbSetOrder(1))
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+ Space(Len(SX7->X7_CAMPO) - Len(aSX7[i,1])) + aSX7[i,2])
			RecLock("SX7",.T.)
		Else	
			RecLock("SX7",.F.)
		Endif
		lSX7 := .T.
		For j:=1 To Len(aSX7[i])
			If !Empty(FieldName(FieldPos(aEstrut[j])))
				FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock()
		IncProc("Atualizando Gatilhos...")
	EndIf
Next i

If lSX7
	cTexto += "Gatilhos Atualizados"+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSXB ³ Autor ³Eduardo Vicente       ³ Data ³21/06/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= ""
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

dbSelectArea("SXB")
dbSetOrder(1)
If SXB->(dbSeek("DL4   501"))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "Iif(nModulo==43,DUD->DUD_FILDOC,SF2->F2_FILIAL)"
	SXB->(MsUnLock())
EndIf
If SXB->(dbSeek("DL4   502"))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "Iif(nModulo==43,DUD->DUD_DOC,SF2->F2_DOC)"
	SXB->(MsUnLock())
EndIf
If SXB->(dbSeek("DL4   503"))
	RecLock("SXB",.F.)
	SXB->XB_CONTEM := "Iif(nModulo==43,DUD->DUD_SERIE,SF2->F2_SERIE)"
	SXB->(MsUnLock())
EndIf

AAdd(aSXB,{	Padr('CVC',Len(SXB->XB_ALIAS)),;				//Alias
			'1',;					//Tipo
			'01',;					//Sequencia
			'RE',;					//Coluna
			'Consulta Viagem/Carga',;//Descricao
			'',;					//Descricao - Espanhol
			'',;					//Descricao - Ingles
			'SXB'} )				//Contem

AAdd(aSXB,{	Padr('CVC',Len(SXB->XB_ALIAS)),;				//Alias
			'2',;					//Tipo
			'01',;					//Sequencia
			'01',;					//Coluna
			'',;					//Descricao
			'',;					//Descricao - Espanhol
			'',;					//Descricao - Ingles
			'TmsConsVC()'} )		//Contem

AAdd(aSXB,{	Padr('CVC',Len(SXB->XB_ALIAS)),;				//Alias
			'5',;					//Tipo
			'01',;					//Sequencia
			'',;					//Coluna
			'',;					//Descricao
			'',;					//Descricao - Espanhol
			'',;					//Descricao - Ingles
			'VAR_IXB' } )			//Contem


AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'1',;					//Tipo
			'01',;				//Sequencia
			'DB',;				//Coluna
			'Veículos',;		//Descricao
			'Veículos',;		//Descricao - Espanhol
			'Veículos',;		//Descricao - Ingles
			'DA3' } )			//Contem

AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'2',;					//Tipo
			'01',;				//Sequencia
			'03',;				//Coluna
			'Placa',;		   //Descricao
			'Matricula',;		//Descricao - Espanhol
			'Numberplate',;	//Descricao - Ingles
			'' } )			   //Contem				
			
AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'3',;					//Tipo
			'01',;				//Sequencia
			'01',;				//Coluna
			'Cadastra Novo',;	//Descricao
			'Incluye Nuevo',;	//Descricao - Espanhol
			'Add New',;	      //Descricao - Ingles
			'01' } )			   //Contem

AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'4',;					//Tipo
			'01',;				//Sequencia
			'01',;				//Coluna
			'Placa',;	      //Descricao
			'Matricula',;	   //Descricao - Espanhol
			'Numberplate',;	//Descricao - Ingles
			'DA3_PLACA' } )	//Contem

AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'4',;					//Tipo
			'01',;				//Sequencia
			'02',;				//Coluna
			'Modelo',;	      //Descricao
			'Modelo',;	      //Descricao - Espanhol
			'Model',;	      //Descricao - Ingles
			'DA3_DESC' } )	   //Contem

AAdd(aSXB,{	Padr('DA302',Len(SXB->XB_ALIAS)),;		//Alias
			'5',;					//Tipo
			'01',;				//Sequencia
			'',;				   //Coluna
			'',;	            //Descricao
			'',;	            //Descricao - Espanhol
			'',;	            //Descricao - Ingles
			'DA3->DA3_PLACA' } )	//Contem

//-- Consulta SF101
AAdd(aSXB,{	Padr('SF102',Len(SXB->XB_ALIAS)),;		//Alias
		"1",;
		"01",;
		"RE",;
		"Doctos. de Entrada",;
		"Doctos. de Entrada",;
		"Doctos. de Entrada",;
		"SF1"})

AAdd(aSXB,{	Padr('SF102',Len(SXB->XB_ALIAS)),;		//Alias
		"2",;
		"01",;
		"01",;
		"",;
		"",;
		"",;
		"OmsDcEntra()"})

AAdd(aSXB,{	Padr('SF102',Len(SXB->XB_ALIAS)),;		//Alias
		"5",;
		"01",;
		"",;
		"",;
		"",;
		"",;
		"SF1->F1_DOC"})

AAdd(aSXB,{	Padr('SF102',Len(SXB->XB_ALIAS)),;		//Alias
		"5",;
		"02",;
		"",;
		"",;
		"",;
		"",;
		"SF1->F1_SERIE"})

//-- Consulta SF202
AAdd(aSXB,{	Padr('SF202',Len(SXB->XB_ALIAS)),;		//Alias
		"1",;
		"01",;
		"RE",;
		"Doctos. de Saída",;
		"Doctos. de Saída",;
		"Doctos. de Saída",;
		"SF2"})

AAdd(aSXB,{	Padr('SF202',Len(SXB->XB_ALIAS)),;		//Alias
		"2",;
		"01",;
		"01",;
		"",;
		"",;
		"",;
		"OmsDcSaida()"})

AAdd(aSXB,{	Padr('SF202',Len(SXB->XB_ALIAS)),;		//Alias
		"5",;
		"01",;
		"",;
		"",;
		"",;
		"",;
		"SF2->F2_DOC"})

AAdd(aSXB,{	Padr('SF202',Len(SXB->XB_ALIAS)),;		//Alias
		"5",;
		"02",;
		"",;
		"",;
		"",;
		"",;
		"SF2->F2_SERIE"})

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'1',;											//Tipo
			'01',;										//Sequencia
			'DB',;										//Coluna
			'Doc.TranspxDoc.Saida',;				//Descricao
			'Doc.TranspxDoc.Saida',;				//Descricao - Espanhol
			'Doc.TranspxDoc.Saida',;				//Descricao - Ingles
			'DFS'} )										//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'2',;											//Tipo
			'01',;										//Sequencia
			'01',;										//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS'} )										//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'01',;										//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS->DFS_DOCDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'02',;										//Coluna
			'Serie',;		 							//Descricao
			'Serie',;									//Descricao - Espanhol
			'Serie',;									//Descricao - Ingles
			'DFS->DFS_SERDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'03',;										//Coluna
			'Fornecedor',;		 						//Descricao
			'Fornecedor',;								//Descricao - Espanhol
			'Fornecedor',;								//Descricao - Ingles
			'DFS->DFS_FORNEC'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'4',;											//Tipo
			'01',;										//Sequencia
			'04',;										//Coluna
			'Loja',;		 				  				//Descricao
			'Loja',;						 				//Descricao - Espanhol
			'Loja',;						 				//Descricao - Ingles
			'DFS->DFS_LOJFOR'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'01',;										//Sequencia
			'',;											//Coluna
			'Documento',;								//Descricao
			'Documento',;								//Descricao - Espanhol
			'Documento',;								//Descricao - Ingles
			'DFS->DFS_DOCDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'02',;										//Sequencia
			'',;											//Coluna
			'Serie',;		 							//Descricao
			'Serie',;									//Descricao - Espanhol
			'Serie',;									//Descricao - Ingles
			'DFS->DFS_SERDCT'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'5',;											//Tipo
			'03',;										//Sequencia
			'',;											//Coluna
			'Valor',;		 							//Descricao
			'Valor',;									//Descricao - Espanhol
			'Valor',;									//Descricao - Ingles
			'DFS->DFS_VALOR'} )						//Contem

AAdd(aSXB,{	Padr('DFS',Len(SXB->XB_ALIAS)),;//Alias
			'6',;											//Tipo
			'01',;										//Sequencia
			'',;											//Coluna
			'',;				 							//Descricao
			'',;											//Descricao - Espanhol
			'',;											//Descricao - Ingles
			'DFS->DFS_FORNEC == M->DFQ_CODFOR .AND. DFS->DFS_LOJFOR == M->DFQ_LOJFOR'} )						//Contem

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Atualizando Consultas Padroes...")
		EndIf
	EndIf
Next i

If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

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

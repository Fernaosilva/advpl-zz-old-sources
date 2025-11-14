#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO106.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdLo106  ³ Autor ³Microsiga S/A		    ³ Data ³19/09/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas para PAF-ECF -Oficina de Conserto  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLo106() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
PRIVATE lSIX	 := .F.

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi("Habilitar Uso de DAV-OS")) //"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Habilitar Uso de DAV-OS"
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) //"Atualizacao do Dicionario"

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())//"Processando","Aguarde , processando preparacao dos arquivos","Atualizacao efetuada!"
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcDic   ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcDic(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 

ProcRegua(1)
IncProc(OemToAnsi(STR0007))//"Verificando integridade dos dicionários...."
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
			RpcSetType(3) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,'FRT')
			nModulo := 12 //SIGALOJA
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3()
			cTexto += AtuSX6()
						
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0010)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... "
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0011,STR0012 + aArqUpd[nx] + STR0013,{STR0014},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0015 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0016 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0017 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³18/09/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local aSX3		:= {}
Local cAlias	:= ""
Local cTexto	:= ""
Local cOrdem	:= ""
Local cNaoUsado	:= ""
Local cUsadoObr	:= ""
Local cUsadoOpc	:= ""
Local cNaoReserv:= ""
Local cReservObr:= ""
Local cReservOpc:= ""
Local i			:= 0
Local j			:= 0
Local lSX3		:= .F.

DbSelectArea("SX3")
SX3->(DbSetOrder(2))

If SX3->( DbSeek("A1_NOME") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( DbSeek("A1_DDI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( DbSeek("A1_FILIAL") ) //Este campo nao eh usado
	cNaoUsado	:= SX3->X3_USADO
	cNaoReserv	:= SX3->X3_RESERV
EndIf

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

SX3->(DbSetOrder(1))
SX3->(MsSeek("SLQ"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLQ"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 
   
SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("LQ_MARCVEI",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_MARCVEI",;
				'C',;
				30,;
				0,;
				STR0024,;//"Marca"
				STR0024,;//"Marca"
				STR0024,;//"Marca"
				STR0025,;//"Marca do Veiculo"
				STR0025,;//"Marca do Veiculo"
				STR0025,;//"Marca do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_MODEVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_MODEVEI",;
				"C",;
				30,;
				0,;
				STR0026,;//"Modelo"
				STR0026,;//"Modelo"
				STR0026,;//"Modelo"
				STR0027,;//"Modelo do Veiculo"
				STR0027,;//"Modelo do Veiculo"
				STR0027,;//"Modelo do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_ANOFVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_ANOFVEI",;
				'N',;
				4,;
				0,;
				STR0028,;//"Ano"
				STR0028,;//"Ano"
				STR0028,;//"Ano"
				STR0029,;//"Ano Fabricacao Veiculo"
				STR0029,;//"Ano Fabricacao Veiculo"
				STR0029,;//"Ano Fabricacao Veiculo"
				'@E 9999',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_PLACVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_PLACVEI",;
				'C',;
				15,;
				0,;
				STR0030,;//"Placa"
				STR0030,;//"Placa"
				STR0030,;//"Placa"
				STR0031,;//"Placa do Veiculo"
				STR0031,;//"Placa do Veiculo"
				STR0031,;//"Placa do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_RNVMVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_RNVMVEI",;
				'C',;
				15,;
				0,;
				STR0032,;//"RENAVAM"
				STR0032,;//"RENAVAM"
				STR0032,;//"RENAVAM"
				STR0033,;//"RENAVAM do Veiculo"
				STR0033,;//"RENAVAM do Veiculo"
				STR0033,;//"RENAVAM do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_NUMFAB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_NUMFAB",;
				'C',;
				30,;
				0,;
				STR0034,;//"Num. Fab."
				STR0034,;//"Num. Fab."
				STR0034,;//"Num. Fab."
				STR0035,;//"Num Fabricacao Veiculo"
				STR0035,;//"Num Fabricacao Veiculo"
				STR0035,;//"Num Fabricacao Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("LQ_DVOSORI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SLQ",;
				cOrdem,;
				"LQ_DVOSORI",;
				'C',;
				10,; //O mesmo tamanho do campo L1_NUMORC
				0,;
				STR0036,;//"DAV-OS Ori"
				STR0036,;//"DAV-OS Ori"
				STR0036,;//"DAV-OS Ori"
				STR0037,;//"DAV-OS de Origem"
				STR0037,;//"DAV-OS de Origem"
				STR0037,;//"DAV-OS de Origem"
				'@!',;
				'',;
				cNaoUsado,;
				'',;
				'',;
				1,;
				cNaoReserv,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("SL1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SL1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf

SX3->(DbSetOrder(2))

If !(SX3->(DbSeek(PadR("L1_MARCVEI",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'SL1',;
				cOrdem,;
				"L1_MARCVEI",;
				'C',;
				30,;
				0,;
				STR0024,;//"Marca"
				STR0024,;//"Marca"
				STR0024,;//"Marca"
				STR0025,;//"Marca do Veiculo"
				STR0025,;//"Marca do Veiculo"
				STR0025,;//"Marca do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_MODEVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_MODEVEI",;
				"C",;
				30,;
				0,;
				STR0026,;//"Modelo"
				STR0026,;//"Modelo"
				STR0026,;//"Modelo"
				STR0027,;//"Modelo do Veiculo"
				STR0027,;//"Modelo do Veiculo"
				STR0027,;//"Modelo do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_ANOFVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_ANOFVEI",;
				'N',;
				4,;
				0,;
				STR0028,;//"Ano"
				STR0028,;//"Ano"
				STR0028,;//"Ano"
				STR0029,;//"Ano Fabricacao Veiculo"
				STR0029,;//"Ano Fabricacao Veiculo"
				STR0029,;//"Ano Fabricacao Veiculo"
				'@E 9999',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_PLACVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_PLACVEI",;
				'C',;
				15,;
				0,;
				STR0030,;//"Placa"
				STR0030,;//"Placa"
				STR0030,;//"Placa"
				STR0031,;//"Placa do Veiculo"
				STR0031,;//"Placa do Veiculo"
				STR0031,;//"Placa do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_RNVMVEI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_RNVMVEI",;
				'C',;
				15,;
				0,;
				STR0032,;//"RENAVAM"
				STR0032,;//"RENAVAM"
				STR0032,;//"RENAVAM"
				STR0033,;//"RENAVAM do Veiculo"
				STR0033,;//"RENAVAM do Veiculo"
				STR0033,;//"RENAVAM do Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_NUMFAB",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_NUMFAB",;
				'C',;
				30,;
				0,;
				STR0034,;//"Num. Fab."
				STR0034,;//"Num. Fab."
				STR0034,;//"Num. Fab."
				STR0035,;//"Num Fabricacao Veiculo"
				STR0035,;//"Num Fabricacao Veiculo"
				STR0035,;//"Num Fabricacao Veiculo"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If !(SX3->(DbSeek(PadR("L1_DVOSORI",Len(SX3->X3_CAMPO)))))
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				"SL1",;
				cOrdem,;
				"L1_DVOSORI",;
				'C',;
				10,; //O mesmo tamanho do campo L1_NUMORC
				0,;
				STR0036,;//"DAV-OS Ori"
				STR0036,;//"DAV-OS Ori"
				STR0036,;//"DAV-OS Ori"
				STR0037,;//"DAV-OS de Origem"
				STR0037,;//"DAV-OS de Origem"
				STR0037,;//"DAV-OS de Origem"
				'@!',;
				'',;
				cUsadoOpc,;
				'',;
				'',;
				1,;
				cReservOpc,;
				'',;
				'',;
				'S',;
				'S',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf


ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(DbSeek(PadR(aSX3[i,3],Len(SX3->X3_CAMPO))))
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
			IncProc(STR0018) //"Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0019 + cAlias + CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 18/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Parametros SX6                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL"	,"X6_VAR"		,"X6_TIPO"		,"X6_DESCRIC","X6_DSCSPA"	,"X6_DSCENG"	,"X6_DESC1"		,"X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2"	,"X6_DSCSPA2"	,"X6_DSCENG2"	,"X6_CONTEUD","X6_CONTSPA"	,"X6_CONTENG"	,"X6_PROPRI"	,"X6_PYME"}

AADD(aSx6,{'  ','MV_LJDAVOS','L',STR0038,'','','','','','','','','.F.','.F.','.F.','S','S'}) //'Habilita DAV-OS para Oficina de Conserto'

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !DbSeek(aSX6[i,1]+aSX6[i,2])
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
			IncProc(STR0020) //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0021 + CHR(13)+CHR(10) // "Foram criados os seguintes parâmetros : "
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Microsiga S/A         ³ Data ³06/09/2007³±±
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
	Aviso( STR0011, STR0022, { STR0023 }, 2 ) //"Atencao","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !" , "Ok"
EndIf                                 

Return( lOpen )
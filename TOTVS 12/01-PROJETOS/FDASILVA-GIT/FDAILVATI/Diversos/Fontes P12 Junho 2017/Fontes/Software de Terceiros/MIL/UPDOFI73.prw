#INCLUDE "Protheus.ch"
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"
#DEFINE X3_USADO_NAOALTERA "€€€€€€€€€€€€€€°"
#DEFINE X3_OBRIGATR "Á€"
#DEFINE X3_RESER "şÀ"
#DEFINE X3_RESER_NUMERICO "øÇ"
#DEFINE X3_RES	"€€"
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Updofi73  ³ Autor ³ Rafael Goncalves      ³ Data ³26/10/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³                  ³Contato ³ rafael.goncalves@itmil.com.br  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Update Inconvenientes - Solicitado pelo Andre LAP          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function Updofi73() 
//
cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
//
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 
//
Set Dele On
//
lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao!", "Atencao")
lEmpenho	:= .F.
lAtuMnu		:= .F.
//
DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"
//
ACTIVATE WINDOW oMainWnd ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) , Final("Atualizacao efetuada!")),oMainWnd:End())
//
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFICINA                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function OFIProc(lEnd)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    := 0
Local nI        := 0
Local nX        :=0
Local aRecnoSM0 := {}     
Local lOpen     := .F. 
//
ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")
//
If ( lOpen := MyOpenSm0Ex() )
//
	dbSelectArea("SM0")
	dbGotop()
	While !Eof() 
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0 //--So adiciona no aRecnoSM0 se a empresa for diferente
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	
	//	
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
			IncProc("Analisando Parametros...")
			OFIAtuSX6()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o help.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			IncProc("Analisando Help...")		
			AjustaHelp()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas...")
			OFIAtuSXB()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Indices...")
			cTexto += OFIAtuSIX()
			//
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
		//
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
//
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Arquivos      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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

aEstrut := {'X2_CHAVE','X2_PATH','X2_ARQUIVO','X2_NOME','X2_NOMESPA','X2_NOMEENG','X2_ROTINA','X2_MODO','X2_DELET','X2_TTS','X2_UNICO','X2_PYME','X2_MODULO'}

Aadd(aSX2,{'VST','','VST020','Inconvenientes Utilizados','Inconvenientes Utilizados','Inconvenientes Utilizados','','E',0,'','','S',14})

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aEstrut := {}
Local ni      := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := '' 
Local j		  :=1
//
aEstrut := {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO'  ,'X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC'     ,'X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
//

/*
01 - X3_ARQUIVO		02 - X3_ORDEM		03 - X3_CAMPO		04 - X3_TIPO		05 - X3_TAMANHO
06 - X3_DECIMAL		07 - X3_TITULO		08 - X3_TITSPA		09 - X3_TITENG		10 - X3_DESCRIC
11 - X3_DESCSPA		12 - X3_DESCENG		13 - X3_PICTURE		14 - X3_VALID		15 - X3_USADO
16 - X3_RELACAO		17 - X3_F3			18 - X3_NIVEL		19 - X3_RESERV		20 - X3_CHECK
21 - X3_TRIGGER		22 - X3_PROPRI		23 - X3_BROWSE		24 - X3_VISUAL		25 - X3_CONTEXT
26 - X3_OBRIGAT		27 - X3_VLDUSER		28 - X3_CBOX		29 - X3_CBOXSPA		30 - X3_CBOXENG
31 - X3_PICTVAR		32 - X3_WHEN		33 - X3_INIBRW		34 - X3_GRPSXG		35 - X3_FOLDER
36 - X3_PYME		37 - X3_CONDSQL		38 - X3_CHKSQL		39 - X3_IDXSRV		40 - X3_ORTOGRA
41 - X3_IDXFLD		42 - X3_TELA
*/


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ O R C A M E N T O ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VS1',,'VS1_TIPORC',,,,,,,,,,,'Pertence("12").AND.IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001TPTPO() .AND. OX001VLDENC(),OM110TPTPO())'      ,,,,,,,,,,,,,,,,,,'Empty(M->VS1_TIPORC) .or. FUNNAME()$"OFIXA011,OFIOM350"',,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_CLIFAT',,,,,,,,,,,'EMPTY(M->VS1_CLIFAT) .or. IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),FS_PREFAT() .and. FS_VALINTE())',,,,,,,,,,,,,'IF(FUNNAME()$"OFIXA011,OFIOM350",.T.,FG_CKCLINI(M->VS1_CLIFAT+M->VS1_LOJA,.t.))',,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_LOJA',,,,,,,,,,,'EMPTY(M->VS1_LOJA) .or. IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),FS_PREFAT() .and. FS_VALINTE())'    ,,,,,,,,,,,,,'IF(FUNNAME()$"OFIXA011,OFIOM350",.T.,FG_CKCLINI(M->VS1_CLIFAT+M->VS1_LOJA,.t.))',,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_NCLIFT',,,,,,,,,,,,,,,,,,,,,,,,,,,,,'!(FUNNAME()$"OFIXA011,OFIOM350")',,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_DESACE',,,,,,,,,,,'MaFisRef("NF_DESPESA","VS100",M->VS1_DESACE).and.FS_CALCVAL("N",.F.).and.IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_VALFRE',,,,,,,,,,,'FS_CALCVAL("N",.F.).and.IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_VALSEG',,,,,,,,,,,'FS_CALCVAL("N",.F.).and.IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),.t.)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VS1',,'VS1_TIPVEN',,,,,,,,,,,'IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001VLDENC(),.T.)',,'IIF(FUNNAME()$"OFIXA011,OFIOM350",OX001PRETIP(),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³R E Q U I S I C A O    D E    P E C A S³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VO3','02','VO3_GRUINC','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','',;
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"2"+VO3->VO3_NUMOSV+VO3->VO3_SEQINC,"VST_GRUINC"),"")',;
				'VSK',1,Chr(146)+Chr(128),,,'S','N','V','V',,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VO3','03','VO3_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!S30','',;
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"2"+VO3->VO3_NUMOSV+VO3->VO3_SEQINC,"VST_CODINC"),"")',;
				'VSL',1,Chr(146)+Chr(65),,,'S','N','V','V',,,,,,,,,,,'S',,,'S','N','N',})
			  
Aadd(aSX3,{'VO3','03','VO3_SEQINC','C',3,0,;
				'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.',;
				'Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,;
				,,1,Chr(254)+Chr(65),,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})

Aadd(aSX3,{'VO3','04','VO3_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr del Inconveniente','Descr. of inconvenient',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"2"+VO3->VO3_NUMOSV+VO3->VO3_SEQINC,"VST_DESINC"),"")',;
				,1,Chr(146)+Chr(128),,,,'N','V','V',,,,,,,,;
				,;
				,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VO3',,'VO3_QTDREQ',,,,,,,,,,,'VALREQ020()'}) // Retirada Validacao do Campo e Colocada na Funcao ... 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³R E Q U I S I C A O    D E    S E R V I C O³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VO4','02','VO4_GRUINC','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','',;
				X3_USADO_EMUSO,;
				'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->VO4_NUMOSV+VO4->VO4_SEQINC,"VST_GRUINC")',;
				'',1,Chr(146)+Chr(128),,,'S','N','V','V',,,,,,,,,,,'S',,,'S','N','N',})
								
Aadd(aSX3,{'VO4','03','VO4_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!S8','',;
				X3_USADO_EMUSO,;
				'POSICIONE("VST",1,xFilial("VST")+"2"+VO4->VO4_NUMOSV+VO4->VO4_SEQINC,"VST_CODINC")',;
				'',1,Chr(146)+Chr(128),,,'S','N','V','V',,,,,,,,,,,'S',,,'S','N','N',})

	Aadd(aSX3,{'VO4','03','VO4_SEQINC','C',3,0,;
				'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.',;
				'Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,;
				,,1,Chr(254)+Chr(65),,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})

Aadd(aSX3,{'VO4','04','VO4_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr del Inconveniente','Descr. of inconvenient',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'Posicione("VST",1,xFilial("VST")+"2"+VO4->VO4_NUMOSV+VO4->VO4_SEQINC,"VST_DESINC")',;
				,1,Chr(146)+Chr(128),,,'S','N','V','V',,,,,,,,'',,,'S',,,'N','N','N',})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³I T E N S    DO    O R C A M E N T O    -    P E C A S³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Aadd(aSX3,{'VS3','02','VS3_GRUINC','C',3,0 ,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3',;
				'FG_Seek("VSK","VV1->VV1_CODMAR+M->VS3_GRUINC",1,.f.)',;  //  X3_VALID  
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"1"+VS3->VS3_NUMORC+VS3->VS3_SEQINC,"VST_GRUINC"),"")',;	//  X3_RELACAO
				'VSK',1,Chr(146)+Chr(128),,,'S','S','A','V',,,,,,,,,,,'S',,,'S','N','N',})
			  
Aadd(aSX3,{'VS3','03','VS3_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!',;
				'FG_Seek("VSL","VV1->VV1_CODMAR+M->VS3_GRUINC+M->VS3_CODINC",1,.f.)',;  //  X3_VALID  
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"1"+VS3->VS3_NUMORC+VS3->VS3_SEQINC,"VST_CODINC"),"")',;	//  X3_RELACAO
				'VSL',1,Chr(146)+Chr(65),,,'S','S','A','V',,,,,,,,,,,'S',,,'S','N','N',})
				
Aadd(aSX3,{'VS3','03','VS3_SEQINC','C',3,0,;
				'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.',;
				'Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,;
				,,1,Chr(254)+Chr(65),,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})

Aadd(aSX3,{'VS3','04','VS3_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr del Inconveniente','Descr. of inconvenient',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"1"+VS3->VS3_NUMORC+VS3->VS3_SEQINC,"VST_DESINC"),"")',;   //  X3_RELACAO
				,1,Chr(146)+Chr(128),,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VS3','05','VS3_SEQUEN'})
Aadd(aSX3,{'VS3','05','VS3_NUMORC'})
Aadd(aSX3,{'VS3','05','VS3_KEYALT'})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³I T E N S    DO    O R C A M E N T O    -    S E R V I C O³
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
Aadd(aSX3,{'VS4','02','VS4_GRUINC','C',3,0 ,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','FG_Seek("VSK","VV1->VV1_CODMAR+M->VS4_GRUINC",1,.f.)',;  //  X3_VALID  
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"1"+VS4->VS4_NUMORC+VS4->VS4_SEQINC,"VST_GRUINC"),"")',;	//  X3_RELACAO
				'VSK',1,Chr(146)+Chr(128),,,'S','S','A','V',,,,,,,,,,,'S',,,'S','N','N',})
			  
Aadd(aSX3,{'VS4','03','VS4_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!','FG_Seek("VSL","VV1->VV1_CODMAR+M->VS4_GRUINC+M->VS4_CODINC",1,.f.)',;  //  X3_VALID  
				X3_USADO_EMUSO,;                                                        //  X3_USADO  
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"1"+VS4->VS4_NUMORC+VS4->VS4_SEQINC,"VST_CODINC"),"")',;	//  X3_RELACAO
				'VSL',1,Chr(146)+Chr(65),,,,'S','A','V',,,,,,,,,,,'S',,,'S','N','N',})


Aadd(aSX3,{'VS4','03','VS4_SEQINC','C',3,0,;
				'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.',;
				'Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,;
				,,1,Chr(254)+Chr(65),,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})
				
Aadd(aSX3,{'VS4','04','VS4_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr del Inconveniente','Descr. of inconvenient',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'If(!Inclui,Posicione("VST",1,xFilial("VST")+"1"+VS4->VS4_NUMORC+VS4->VS4_SEQINC,"VST_DESINC"),"")',;
				,1,Chr(146)+Chr(128),,,,'S','V','V',,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VS4','05','VS4_NUMORC'})
Aadd(aSX3,{'VS4','05','VS4_SEQUEN'})
Aadd(aSX3,{'VS4','05','VS4_GRUSER'})
 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³P E Ç A S    E M    E S P E R A    P A R A    A P L I C A Ç Ã O³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VSJ','02','VSJ_GRUINC','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','',;  //  X3_VALID  
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"2"+VSJ->VSJ_NUMOSV+VSJ->VSJ_SEQINC,"VST_GRUINC"),"")',;	//  X3_RELACAO
				'VSK',1,Chr(146)+Chr(128),,,'S','S','A','V',,,,,,,,,,,'S',,,'S','N','N',})
			  
Aadd(aSX3,{'VSJ','03','VSJ_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!S30',;
				'FG_Seek("VSL","VO1->VO1_CODMAR+M->VSJ_GRUINC+M->VSJ_CODINC",1,.f.,"VSJ_DESINC","VSL_DESINC")',;
				X3_USADO_EMUSO,;
				'IF(!INCLUI,POSICIONE("VST",1,xFilial("VST")+"2"+VSJ->VSJ_NUMOSV+VSJ->VSJ_SEQINC,"VST_CODINC"),"")',;	//  X3_RELACAO
				'VSL',1,Chr(146)+Chr(65),,,'S','S','A','V',,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VSJ','03','VSJ_SEQINC','C',3,0,;
				'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.',;
				'Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,;
				,,1,Chr(254)+Chr(65),,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})
				
Aadd(aSX3,{'VSJ','04','VSJ_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr del Inconveniente','Descr. of inconvenient',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'If(!Inclui,Posicione("VST",1,xFilial("VST")+"1"+VSJ->VSJ_NUMORC+VSJ->VSJ_SEQINC,"VST_DESINC"),"")',;
				,1,Chr(146)+Chr(128),,,,'S','V','V',,,,,,,,;
				'Posicione("VST",1,xFilial("VST")+"1"+VSJ->VSJ_NUMORC+VSJ->VSJ_SEQINC,"VST_DESINC")',,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSJ','05','VSJ_NUMORC'})
Aadd(aSX3,{'VSJ','05','VSJ_NUMOSV'})
Aadd(aSX3,{'VSJ','05','VSJ_GRUITE'})  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³G R U P O   D E   I N C O N V E N I E N T E³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VSK',,'VSK_CODGRU',,,,,,,,,,,'FG_EK("VSK")',,,,,,,,,,,,,,,,,,'INCLUI',,,,,,,,,,})
//FG_STRZERO("M->VSK_CODGRU",3).and.FG_EK("VSK")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³I N C O N V E N I E N T E³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VSL','02','VSL_CODMAR'})
Aadd(aSX3,{'VSL','03','VSL_DESMAR'})

Aadd(aSX3,{'VSL','04','VSL_CODGRU','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','FG_Seek("VSK","M->VSL_CODMAR+M->VSL_CODGRU",1,.f.,"VSL_DESGRU","VSK_DESGRU") .and. FG_EK("VSL")',;
				X3_USADO_EMUSO,;
				,'VSK',1,Chr(147)+Chr(128),,,,'S',,,,,,,,,'Inclui',,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','05','VSL_DESGRU','C',30,0,;
				'Descricao','Descripcion','Description',;
				'Descricao do Grupo','Descripcion del Grupo','Group description',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				'if(!Inclui,Posicione("VSK",1,xFilial("VSK")+VSL->VSL_CODMAR+VSL->VSL_CODGRU,"VSK_DESGRU"),"")',;
				,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'Posicione("VSK",1,xFilial("VSK")+VSL->VSL_CODMAR+VSL->VSL_CODGRU,"VSK_DESGRU")',,,'S',,,'N','N','N',})

Aadd(aSX3,{'VSL','06','VSL_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!S8','Existchav("VSL",M->VSL_CODMAR+M->VSL_CODGRU+M->VSL_CODINC) .and. FG_EK("VSL") .and. FS_GETINCON()',;
				X3_USADO_EMUSO,;
				,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,'Inclui .or. lAltGruInc',,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VSL','07','VSL_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr do Inconveniente','Descr do Inconveniente',;
				'@!S30','NaoVazio()',;
				X3_USADO_EMUSO,;
				,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VSL','08','VSL_TIPO','C',1,0,;
				'Tipo Incon.','Tipo Incon.','Tipo Incon.',;
				'Tipo do Inconveniente','Tipo do Inconveniente','Tipo do Inconveniente',;
				'@!','Pertence("123")',;
				X3_USADO_EMUSO,;
				'"1"',,1,X3_OBRIGATR,,,,'S','A','R',,,'1=Normal;2=Prim. Revisão;3=Demais Revisões','1=Normal;2=Prim. Revisão;3=Demais Revisões','1=Normal;2=Prim. Revisão;3=Demais Revisões',,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','09','VSL_TIPTEM',,,,;
				'TpTempo Peca','TpTempo Peca','TpTempo Peca',;
				,,,,,,,,,,,,,,,,,,,,,,'  ',,,,,,,,,,})

Aadd(aSX3,{'VSL','10','VSL_DESTEM'})
				
Aadd(aSX3,{'VSL','11','VSL_TIPTSV','C',4,0,;
				'TpTempo Serv','TpTempo Serv','TpTempo Serv',;
				'Tipo de Tempo de Servico','Tipo de Tempo de Servicos','Tipo de Tempo de Servicos',;
				'@!','ExistCPO("VOI",M->VSL_TIPTSV)',;
				X3_USADO_EMUSO,;
				,'VOI',1,X3_OBRIGATR,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VSL','12','VSL_TEMPAD',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})

Aadd(aSX3,{'VSL','12','VSL_KILOME','N',8,0,;
				'Km Inicial','Km Inicial','Km Inicial',;
				'Km Inicial','Km Inicial','Km Inicial',;
				'@E 99,999,999','M->VSL_KILOME >= 0',;
				X3_USADO_EMUSO,;
				,,1,X3_RESER,,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','13','VSL_KILFIN','N',8,0,;
				'Km Final','Km Final','Km Final',;
				'Km Final','Km Final','Km Final',;
				'@E 99,999,999','M->VSL_KILFIN >= 0',;
				X3_USADO_EMUSO,;
				,,1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','14','VSL_PERINI','N',5,0,;
				'Dias Inicial','Dias Inicial','Dias Inicial',;
				'Dias Inicial valid Dt Vda','Dias Inicial valid Dt Vda','Dias Inicial valid Dt Vda',;
				'99999','M->VSL_PERINI >= 0',;
				X3_USADO_EMUSO,;
				,,1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','15','VSL_PERFIN','N',5,0,;
				'Dias Final','Dias Final','Dias Final',;
				'Dias Final valid Dt Venda','Dias Final valid Dt Venda','Dias Final valid Dt Venda',;
				'99999','M->VSL_PERFIN >= 0',;
				X3_USADO_EMUSO,;
				,,1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VSL','16','VSL_TPCONC','C',4,0,;
				'TpTempo Conc','TpTempo Conc','TpTempo Conc',;
				'Tipo Tempo Concessionaria','Tipo Tempo Concessionaria','Tipo Tempo Concessionaria',;
				'@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPCONC",1,.f.)',;
				X3_USADO_EMUSO,;
				,'VOI',1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VSL','17','VSL_TPFABR','C',4,0,;
				'TpTempo Fabr','TpTempo Fabr','TpTempo Fabr',;
				'Tipo Tempo Fabrica','Tipo Tempo Fabrica','Tipo Tempo Fabrica',;
				'@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPFABR",1,.f.)',;
				X3_USADO_EMUSO,;
				,'VOI',1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VSL','18','VSL_TPOUTR','C',4,0,;
				'TpTempo Outr','TpTempo Outr','TpTempo Outr',;
				'Tipo Tempo Outros','Tipo Tempo Outros','Tipo Tempo Outros',;
				'@!','vazio() .or. FG_SEEK("VOI","M->VSL_TPOUTR",1,.f.)',;
				X3_USADO_EMUSO,;
				,'VOI',1,X3_RESER,,,,,'A','R',,,,,,,,,,,'S',,,'N','N','N',})

Aadd(aSX3,{'VSL','18','VSL_APROVA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
/*Aadd(aSX3,{'VSL','20','VSL_FATPAR','C',1,0,;
				'Fat. Para','Fat. Para','Fat. Para',;
				'Faturar Para','Faturar Para','Faturar Para',;
				'@!','Pertence("123")',;
				X3_USADO_EMUSO,;
				'"1"',,1,X3_OBRIGATR,,,,'S','A','R',,,'1=Cliente;2=Montadora;3=Conces/Revenda','1=Cliente;2=Montadora;3=Conces/Revenda','1=Cliente;2=Montadora;3=Conces/Revenda',,,,,,'S',,,'N','N','N',})*/
dbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("VSL_FATPAR")
	RecLock("SX3",.F.,.T.)
	dbdelete()
	MsUnlock()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³S E R V I C O S / P E C A S    P O R    I N C O N V E N I E N T E³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VAJ','03','VAJ_CODGRU','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3',,;
				X3_USADO_EMUSO,;
				,,1,Chr(147)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VAJ','04','VAJ_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!S30',,;
				X3_USADO_EMUSO,;
				,,1,Chr(147)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
				
Aadd(aSX3,{'VAJ','06','VAJ_CODMOD',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,,,,,,,,,,,,,,,,,})
				
Aadd(aSX3,{'VAJ','09','VAJ_GRUSER','C',2,0,;
				'Grupo Serv.','Grupo Serv.','Grupo Serv.',;
				'Grupo de Servico','Grupo de Servico','Grupo de Servico',;
				'@!','ExistCPO("VOS",M->VSL_CODMAR+M->VAJ_GRUSER)',;
				X3_USADO_EMUSO,;
				,'VAC',1,Chr(254)+Chr(65),,,'S','S','A','R',,,,,,,,,,,,,,,'N','N',})

Aadd(aSX3,{'VAJ','08','VAJ_TIPSER','C',3,0,;
				'Tipo Servico','Tip.Servicio','Type Service',;
				'Tipo de Servico','Tipo de Servicio','Type of Service',;
				'@!S3','FG_Seek("VOK","M->VAJ_TIPSER",1,.f.,"VAJ_DESSER","VOK_DESSER").And.FS_TPSTPT(M->VSL_TIPTEM,M->VAJ_TIPSER)',;
				X3_USADO_EMUSO,;
				,'VK1',1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VAJ','08','VAJ_TSCONC','C',3,0,;
				'Tp Serv Conc','Tp Serv Conc','Tp Serv Conc',;
				'Tipo Serv. Concessionaria','Tipo Serv. Concessionaria','Tipo Serv. Concessionaria',;
				'@!S3','Vazio().or.(ExistCPO("VOK",M->VAJ_TSCONC,1).And.FS_TPSTPT(M->VSL_TPCONC,M->VAJ_TSCONC))',;
				X3_USADO_EMUSO,;
				,'VK1',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
				
Aadd(aSX3,{'VAJ','08','VAJ_TSFABR','C',3,0,;
				'Tp Serv Fabr','Tp Serv Fabr','Tp Serv Fabr',;
				'Tipo Serv. Fabrica','Tipo Serv. Fabrica','Tipo Serv. Fabrica',;
				'@!S3','Vazio().or.(ExistCPO("VOK",M->VAJ_TSFABR,1).And.FS_TPSTPT(M->VSL_TPFABR,M->VAJ_TSFABR))',;
				X3_USADO_EMUSO,;
				,'VK1',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VAJ','08','VAJ_TSOUTR','C',3,0,;
				'Tp Serv Outr','Tp Serv Outr','Tp Serv Outr',;
				'Tipo Serv. Outros','Tipo Serv. Outros','Tipo Serv. Outros',;
				'@!S3','Vazio().or.(ExistCPO("VOK",M->VAJ_TSOUTR,1).And.FS_TPSTPT(M->VSL_TPOUTR,M->VAJ_TSOUTR))',;
				X3_USADO_EMUSO,;
				,'VK1',1,X3_RESER,,,,'S',,,,,,,,,,,,,'S',,,'S','N','N',})
				
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³I N C O N V E N I E N T E S    U T I L I Z A D O S³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aSX3,{'VST','01','VST_FILIAL','C',2,0,'Filial','Sucursal','Branch','Filial do Sistema','Sucursal','Branch of the System','@!',,;
			X3_USADO_NAOUSADO,,,1,Chr(254)+Chr(65),,,'S','N',,,,,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VST','02','VST_TIPO','C',1,0,'Tp. Registro','Tp. Registro','Tp. Registro','Tipo do Registro','Tipo do Registro','Tipo do Registro','','Pertence("123")',;
			X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,'S','N','V','R',' ',,'1=Orcamento;2=OS;3=Agendamento','1=Orcamento;2=OS;3=Agendamento','1=Orcamento;2=OS;3=Agendamento',,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','03','VST_CODIGO','C',8,0,'Codigo','Codigo','Codigo','Codigo','Codigo','Codigo','@E 99999999',,;
			X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,'S','N','V','R',' ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','04','VST_CODMAR','C',3,0,;
				'Marca','Marca','Marca',;
				'Codigo da Marca','Codigo da Marca','Codigo da Marca',;
				'@!S3','Vazio().or.ExistCpo("VE1",M->VST_CODMAR)',;
				X3_USADO_EMUSO,,'VE1',1,X3_RESER,,,'S','N','A','R',' ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','05','VST_SEQINC','C',3,0,'Seq. Inconv.','Seq. Inconv.','Seq. Inconv.','Sequencia Inconveniente','Sequencia Inconveniente','Sequencia Inconveniente','@!',,;
			X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','06','VST_GRUINC','C',3,0,;
				'Grupo Incon.','Grupo Incon.','Grupo Incon.',;
				'Grupo do Inconveniente','Grupo do Inconveniente','Grupo do Inconveniente',;
				'@!S3','Vazio().or.ExistCpo("VSK",M->VST_CODMAR+M->VST_GRUINC)',;
				X3_USADO_EMUSO,,'VSK',1,X3_RESER,,,'S','N','A','R',' ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','07','VST_CODINC','C',8,0,;
				'Cod. Incon.','Cod. Incon.','Cod. Incon.',;
				'Codigo do Inconveniente','Codigo do Inconveniente','Codigo do Inconveniente',;
				'@!','Vazio().or.ExistCpo("VSL",M->VST_CODMAR+M->VST_GRUINC+M->VST_CODINC)',;
				X3_USADO_EMUSO,,'VSL',1,X3_RESER,,,'S','N','A','R',' ',,,,,,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','08','VST_DESINC','C',120,0,;
				'Descr Inconv','Descr Inconv','Descr Inconv',;
				'Descr do Inconveniente','Descr do Inconveniente','Descr do Inconveniente',;
				'@!',,;
				X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,'S','N','A','R',' ',,,,,,;
				'Empty(M->VST_GRUINC).AND.Empty(M->VST_CODINC)',,,,,,,,'N','N',})
Aadd(aSX3,{'VST','09','VST_EXPSRV','C',1,0,'Exp. Servico','Exp. Servico','Exp. Servico','Servico exp. para OS','Servico exp. para OS','Servico exp. para OS','','Pertence("01")',;
			X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
Aadd(aSX3,{'VST','10','VST_EXPPEC','C',1,0,'Exp. Peca','Exp. Peca','Exp. Peca','Peca exp. para OS','Peca exp. para OS','Peca exp. para OS','','Pertence("01")',;
			X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})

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

			If ( FieldPos(aEstrut[j]) > 0 .And. aSX3[ni,j] # NIL )
				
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
±±³Fun‡…o    ³OFIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSIX()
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

Aadd(aSIX,{'VSJ','1','VSJ_FILIAL+VSJ_NUMOSV+VSJ_GRUITE+VSJ_CODITE', 'Nro da OS + Grupo Item + Cod Item', 'Nro da OS + Grupo Item + Cod Item', 'Nro da OS + Grupo Item + Cod Item','S','','','S'})
Aadd(aSIX,{'VSJ','2','VSJ_FILIAL+VSJ_NUMORC+VSJ_GRUITE+VSJ_CODITE','Nro Orcamento + Grupo Item + Cod Item', 'Nro Orcamento + Grupo Item + Cod Item', 'Nro Orcamento + Grupo Item + Cod Item','S','','','S'})
Aadd(aSIX,{'VST','1','VST_FILIAL+VST_TIPO+VST_CODIGO+VST_SEQINC','Tp. Registro+Codigo+Seq. Inconv.','Tp. Registro+Codigo+Seq. Inconv.','Tp. Registro+Codigo+Seq. Inconv.','S','','','S'})
Aadd(aSIX,{'VST','2','VST_FILIAL+VST_CODMAR+VST_GRUINC+VST_CODINC','Marca+Grupo Incon.+Cod. Incon.','Marca+Grupo Incon.+Cod. Incon.','Marca+Grupo Incon.+Cod. Incon.','S','','','S'})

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
		
		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[i,3]))+"]"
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
		IncProc("Atualizando indices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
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
Static Function OFIAtuSX6()
	DbSelectArea("SX6")
	DbSetOrder(1)
	DbSeek(xFilial("SX6")+"MV_INCORC")
	If !Found() .or. AllTrim(SX6->X6_DESCRIC) == "UTILIZA INCONVENIENTE NO ORCAMENTO"	
  		RecLock("SX6",!Found())
			SX6->X6_FIL     := xFilial("SX6")
			SX6->X6_VAR     := "MV_INCORC"
			SX6->X6_TIPO    := "C"
			SX6->X6_DESCRIC := "Utiliza conceito de inconveniente no modulo de"
			SX6->X6_DSCSPA	:= SX6->X6_DESCRIC 
			SX6->X6_DSCENG	:= SX6->X6_DESCRIC 
			SX6->X6_DESC1   := "Oficina."
			SX6->X6_DSCSPA1 := SX6->X6_DESC1
			SX6->X6_DSCENG1 := SX6->X6_DESC1
			SX6->X6_DESC2	:= ""
			SX6->X6_DSCSPA2 := SX6->X6_DESC2
			SX6->X6_DSCENG2 := SX6->X6_DESC2
			if Empty(SX6->X6_CONTEUD)
				SX6->X6_CONTEUD := "N"
				SX6->X6_CONTSPA := SX6->X6_CONTEUD
				SX6->X6_CONTENG := SX6->X6_CONTEUD
			endif
			SX6->X6_PROPRI  := "S"
			SX6->X6_PYME    := "N"
		MsUnLock()
	EndIf   
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX1 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX1 - Perguntes     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±d
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 

Static Function OFIAtuSX1()
Local aSX1 := {}
Local ni   := 0
Local nj   := 0
Local aEstrSX1 := { "X1_GRUPO","X1_ORDEM","X1_PERGUNT","X1_PERSPA","X1_PERENG","X1_VARIAVL","X1_TIPO","X1_TAMANHO","X1_DECIMAL","X1_PRESEL","X1_GSC","X1_VALID","X1_VAR01","X1_DEF01","X1_DEFSPA1","X1_DEFENG1","X1_CNT01","X1_VAR02","X1_DEF02","X1_DEFSPA2","X1_DEFENG2","X1_CNT02","X1_VAR03","X1_DEF03","X1_DEFSPA3","X1_DEFENG3","X1_CNT03","X1_VAR04","X1_DEF04","X1_DEFSPA4","X1_DEFENG4","X1_CNT04","X1_VAR05","X1_DEF05","X1_DEFSPA5","X1_DEFENG5","X1_CNT05","X1_F3","X1_PYME","X1_GRPSXG","X1_HELP","X1_PICTURE","X1_IDFIL" } 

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
*/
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/
Static Function OFIAtuSXB()
Local aEstrSXB := { "XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM" } 
Local aSXB := {}
Local ni := 0
Local nj := 0

aEstrut := {'XB_ALIAS','XB_TIPO','XB_SEQ','XB_COLUNA','XB_DESCRI','XB_DESCSPA','XB_DESCENG','XB_CONTEM','XB_WCONTEM'}
   
Aadd(aSXB,{'VSK','3','01','01','Cadastra Novo','Inclui Novo','New Add','01',''})
Aadd(aSXB,{'VSL','6','01','01','','','','VSL->VSL_CODMAR == VE1->VE1_CODMAR .AND. VSL->VSL_CODGRU == VSK->VSK_CODGRU',''})

Aadd(aSXB,{'VK1','6','01','01','','','','FS_TPSTPT(M->VSL_TIPTSV,VOK->VOK_TIPSER)',''})

Aadd(aSXB,{'E11','1','01','DB','Grupo de Itens','Grupo de Itemes','Item Group','SBM',''})
Aadd(aSXB,{'E11','2','01','01','Item','Item','Item','',''})
Aadd(aSXB,{'E11','4','01','01','Item','Item','Item','BM_GRUPO',''})
Aadd(aSXB,{'E11','4','01','02','Descricao','Descripcion','Description','BM_DESC',''})
Aadd(aSXB,{'E11','4','01','03','Marca','Marca','Trademark','BM_CODMAR',''})
Aadd(aSXB,{'E11','5','01','','','','','SBM->BM_GRUPO',''})
Aadd(aSXB,{'E11','6','01','01','','','','SBM->BM_CODMAR == M->VSL_CODMAR.And.FG_GRUTEM(M->VSL_TIPTEM,SBM->BM_GRUPO,.f.)',''})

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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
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
Return 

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
*/
Static Function AjustaHelp()
Local aArea 	:= GetArea()
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}  


aHelpPor :=	{"Informe o grupo de            ","Inconveniente"}
aHelpSpa :=	{"Informe o grupo de            ","Inconveniente"}
aHelpEng := {"Informe o grupo de            ","Inconveniente"}
PutHelp('PVS3_GRUINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpSpa :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpEng := {"Informe o Codigo do           ","Inconveniente"}
PutHelp('PVS3_CODINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpSpa :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpEng :=	{"Informe a Descricao do        ","Inconveniente"}
PutHelp('PVS3_DESINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o grupo de            ","Inconveniente"}
aHelpSpa :=	{"Informe o grupo de            ","Inconveniente"}
aHelpEng := {"Informe o grupo de            ","Inconveniente"}
PutHelp('PVS4_GRUINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpSpa :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpEng := {"Informe o Codigo do           ","Inconveniente"}
PutHelp('PVS4_CODINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpSpa :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpEng :=	{"Informe a Descricao do        ","Inconveniente"}
PutHelp('PVS4_DESINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o grupo de            ","Inconveniente"}
aHelpSpa :=	{"Informe o grupo de            ","Inconveniente"}
aHelpEng := {"Informe o grupo de            ","Inconveniente"}
PutHelp('PVSJ_GRUINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpSpa :=	{"Informe o Codigo do           ","Inconveniente"}
aHelpEng := {"Informe o Codigo do           ","Inconveniente"}
PutHelp('PVSJ_CODINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpSpa :=	{"Informe a Descricao do        ","Inconveniente"}
aHelpEng :=	{"Informe a Descricao do        ","Inconveniente"}
PutHelp('PVSJ_DESINC',aHelpPor,aHelpEng,aHelpSpa,.T.) 

aHelpPor := {"Define o tipo de inconveniente.", ;
			 "Opções", ;
			 "1=Normal",;
			 "2=Prim. Revisão",;
			 "3=Demais Revisões"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVSL_TIPO',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define o tipo de tempo para serviços."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVSL_TIPTSV',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Tempo quando faturar o servico",;
			 "para a Concessionaria.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVSL_TPCONC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Tempo quando faturar o servico",;
			 "para a Fabrica.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVSL_TPFABR',aHelpPor,aHelpEng,aHelpSpa,.T.)
				
aHelpPor := {"Tipo de Tempo quando faturar o servico",;
			 "para Outros.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVSL_TPOUTR',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Servico quando faturar o ser-",;
			 "vico para a Concessionaria.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVAJ_TSCONC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Servico quando faturar o ser-",;
			 "vico para a Fabrica.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVAJ_TSFABR',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Tipo de Servico quando faturar o ser-",;
			 "vico para Outros.",;
			 "Somente sera considerado quando o inc-",;
			 "onveniente for de primeira revisão."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVAJ_TSOUTR',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Define o tipo de registro de inconv.", ;
			 "Opções", ;
			 "1=Orçamento", ;
			 "2=Ordem de Serviço", ;
			 "3=Agendamento"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_TIPO',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo do orcamento/ordem de servico/", "agendamento"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_CODIGO',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo da marca do veiculo"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_CODMAR',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Sequencial do inconveniente no orcam./", "ordem de servico/agendamento."}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_SEQINC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Grupo do inconveniente"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_GRUINC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Codigo do inconveniente"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_CODINC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Descrição do inconveniente"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_DESINC',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Indica se os servicos do inconveniente", "foram exportados para um orcamento/", "ordem de servico"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_EXPSRV',aHelpPor,aHelpEng,aHelpSpa,.T.)

aHelpPor := {"Indica se as pecas do inconveniente", "foram exportados para um orcamento/", "ordem de servico"}
aHelpEng := aHelpPor
aHelpSpa := aHelpPor
PutHelp('PVST_EXPPEC',aHelpPor,aHelpEng,aHelpSpa,.T.)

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

#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ87.CH"

#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdLoj35  ³ Autor ³Microsiga S/A		    ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do processo de integracao		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLoj87() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

Set Dele On

//"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !"
//"Atenção"
lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0003) //"Atualização do Dicionário"

//"Processando"
//"Aguarde , processando preparação dos arquivos"
//"Atualização efetuada!"
ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ProcDic(@lEnd)},OemToAnsi(STR0004),OemToAnsi(STR0005),.F.) , Final(OemToAnsi(STR0006))),oMainWnd:End())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ProcDic   ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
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
IncProc(OemToAnsi(STR0007)) //"Verificando integridade dos dicionários...."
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008 + SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta o dicionario de dados (SX2)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AjuSX2()     // diego

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //'Analisando Dicionario de Dados...'
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Ajusta o dicionario de dados (SX3)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AjuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0010) + STR0008 + SM0->M0_CODIGO + STR0011 + SM0->M0_CODFIL + "-" + SM0->M0_NOME)
			cTexto += AtuSIX()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria Consultas Padroes (SXB)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012) //"Criando Consultas Padroes..."
			cTexto += ComAtuSXB() + CHR(13)+ CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX6         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Criando Parametros do Sistema...")
			cTexto += AtuSX6()+ CHR(13)+ CHR(10)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionário SX7         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0013)//"Criando Parametros..."
			cTexto += FSAtuSX7()


			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o Help			         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0122)//"Criando Help"
			cTexto += AjusHelp()



			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0014 + " [")+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde...
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					//"Atencao"
					//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
					//". Verifique a integridade do dicionario e da tabela."
					Aviso(STR0002,STR0015 + aArqUpd[nx] + STR0016 ,{"Continuar"},2)
					cTexto += STR0015 +aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
			Next nX
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
			EndIf
		Next nI

		If lOpen

			cTexto := STR0018 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0019 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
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
±±³Fun‡…o    ³AjuSX2    ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AjuSX2()

Local cTexto := Replicate("-",128)+CHR(13)+CHR(10)

DbSelectArea('SX2')
DbSetOrder(1)

//"Inicia Ajuste Tabela SX2 do Dicionário de Dados"
cTexto += STR0017 + CHR(13) +CHR(10) //

If DbSeek('MBT')
	RecLock('SX2',.F.)
	SX2->X2_UNICO := "MBT_FILIAL+MBT_CODIGO+MBT_FORMPG+MBT_ADM+STR(MBT_MINPAR)+STR(MBT_PARCEL)"
	DbCommit()
	MsUnLock()
//"		Arquivo MBT ajustado"
cTexto += STR0026 + CHR(13)+CHR(10)
EndIf
//"Finalizado ajuste na Tabela SX2 do Dicionário de Dados"
cTexto += STR0027 + CHR(13)+ CHR(10)

Return(cTexto)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX2    ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2 - Tabelas       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local n1Cnt  := 0
Local n2Cnt  := 0
Local cTexto := Replicate("-",128)+CHR(13)+CHR(10)
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome



aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_UNICO","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

DbSelectArea('SX2')
DbSetOrder(1)
DbSeek('SD8')
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)


//Colar aqui todas as tabela------------------------------------------------------------------------------
//"Inicia Atualização da Tabela SX2 do Dicionário de Dados"
cTexto += STR0028 + CHR(13) +CHR(10)

Aadd(aSX2,{;
			'MEK',;
			'',;
			'MEK' + cNome,;
			STR0029,; //'PRODUTOS MULTI NEGOCIAÇÃO'
			'MEK_FILIAL+MEK_CODIGO+MEK_PRODUT+MEK_GRPROD',;
			STR0029,; //'PRODUTOS MULTI NEGOCIAÇÃO'
			STR0029,; //'PRODUTOS MULTI NEGOCIAÇÃO'
			0,;
			'E',;
			'',;
			'',;
			''})
//"		Tabela MEK criana na SX2"
cTexto += STR0030 + CHR(13)+CHR(10)
//----------------------------------------------------------------------------------------------------------

For n1Cnt := 1 To Len(aSX2)
	If	!Empty(aSX2[n1Cnt,1])
		If !DbSeek(aSX2[n1Cnt,1])
			lSX2	:= .T.
			If	!(aSX2[n1Cnt,1]$cAlias)
				cAlias += aSX2[n1Cnt,1]+'/'
			EndIf
			RecLock('SX2',.T.)
			For n2Cnt := 1 To Len(aSX2[n1Cnt])
				If FieldPos(aEstrut[n2Cnt]) > 0
					FieldPut(FieldPos(aEstrut[n2Cnt]),aSX2[n1Cnt,n2Cnt])
				EndIf
			Next
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[n1Cnt,1]+cNome
			DbCommit()
			MsUnLock()
			IncProc(STR0020) //"Atualizando Dicionario de Arquivos..."
		EndIf
	EndIf
Next

//"Finalizado Atualização da Tabela SX2 do Dicionário de Dados"
cTexto += STR0031 + CHR(13) +CHR(10)

Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjuSX3()

Local cTexto := Replicate("-",128)+CHR(13)+CHR(10)

DbSelectArea("SX3")
DbSetOrder(2)
// "Inicia Ajustes da Tabela SX3 do Dicionário de Dados"
cTexto += STR0032 + CHR(13) +CHR(10)

If DbSeek("MBS_EST")
	RecLock('SX3',.F.)
	SX3->X3_F3 := "12"
	DbCommit()
	MsUnLock()
	// "		Campo: MBS_EST"
	cTexto += STR0033 + CHR(13) +CHR(10)
EndIf

If DbSeek('MBS_PRODUT')
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= 'LJ76WenCProd("MBS")'
	SX3->X3_VALID 	:= 'LJ760VlCPr("MBS")'
	DbCommit()
	MsUnLock()
	// "		Campo: MBS_PRODUT"
	cTexto += STR0034 + CHR(13) +CHR(10)
EndIf

If DbSeek("MBS_GRPROD")
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= 'LJ76WenGProd("MBS")'
	SX3->X3_VALID 	:= 'LJ760VlGPr("MBS")'
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBS_GRPROD" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_CODIGO")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "02"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_CODIGO" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_FORMPG")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "03"
	SX3->X3_TAMANHO	:= 25
	SX3->X3_F3	 	:= "LOJ003"
	SX3->X3_VALID   := ""
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_FORMPG" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_ADM")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "04"
	SX3->X3_TRIGGER := "S"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_ADM" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_ADMDES")
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= 'Iif( Inclui,"",Posicione("SAE",1,xFilial("SAE")+MBT->MBT_ADM,"AE_DESC"))'
	DbCommit()
	MsUnLock()
	//"		Campo: MBT_ADMDES"
	cTexto += STR0035+ "MBT_ADMDES" + CHR(13) + CHR(10)
EndIf

If DbSeek("MBT_PARCEL")
	RecLock('SX3',.F.)
	//"N. Max. Parc"
	SX3->X3_TITULO 	:= STR0036
	//"Num Maximo de Parcelas"
	SX3->X3_DESCRIC := STR0037
	SX3->X3_ORDEM 	:= "09"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_PARCEL" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_MINPAR")
	RecLock('SX3',.F.)
	SX3->X3_RELACAO := '1'
	DbCommit()
	MsUnLock()
EndIf

If DbSeek("MBT_TXJURO")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "10"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_TXJURO" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_TPJURO")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "11"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_TPJURO" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_PERENT")
	RecLock('SX3',.F.)
	SX3->X3_ORDEM 	:= "14"
	SX3->X3_USADO 	:= '€€€€€€€€€€€€€€ '
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_PERENT" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_PARCEL")
	RecLock('SX3',.F.)
	//"N. Max. Parc"
	SX3->X3_TITULO 	:= STR0038
	//"Num Maximo de Parcelas"
	SX3->X3_DESCRIC := STR0039
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_PARCEL" + CHR(13) +CHR(10)
EndIf

If DbSeek("MBT_VENCIM")
	RecLock('SX3',.F.)
	//"Dias 1ª Parc"
	SX3->X3_TITULO 	:= STR0040
	//"Dias para Venc 1ª Parc"
	SX3->X3_DESCRIC := STR0041
	SX3->X3_ORDEM 	:= "15"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_VENCIM" + CHR(13) +CHR(10)
EndIf


If DbSeek("MBT_INTERV")
	RecLock('SX3',.F.)
	SX3->X3_WHEN 	:= "LJ76WenInDia()"
	SX3->X3_ORDEM 	:= "07"
	DbCommit()
	MsUnLock()
	//"		Campo: "
	cTexto += STR0035+ "MBT_INTERV" + CHR(13) +CHR(10)
EndIf

If DbSeek("MEK_GRPROD")
	RecLock('SX3',.F.)
	SX3->X3_F3 := "SBM"
	DbCommit()
	MsUnLock()
	//"		Campo: MEK_GRPROD"
	cTexto += STR0035 + "MEK_GRPROD" + CHR(13) + CHR(10)
EndIf

If DbSeek("MEK_DESGRU")
	RecLock('SX3',.F.)
	SX3->X3_RELACAO	:= 'Iif( Inclui,"",Posicione("SBM",1,xFilial("SBM")+MEK->MEK_GRPROD,"BM_DESC"))'
	DbCommit()
	MsUnLock()
	//"		Campo: MEK_DESGRU"
	cTexto += STR0035 + "MEK_DESGRU" + CHR(13) + CHR(10)
EndIf

X31UpdTable('MBT')

//"Finalizados os Ajustes da Tabela SX3 do Dicionário de Dados"
cTexto += STR0042 + CHR(13) +CHR(10)

Return(cTexto)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto 		 := Replicate("-",128)+CHR(13)+CHR(10)
Local cAlias         := ''
Local cOrdem		 := "00"

//"Inicia Ataulização da Tabela SX3 do Dicionário de Dados"
cTexto += STR0043 + CHR(13) + CHR(10)

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

Aadd(aSX3,{;
			'MBS',;
			'10',;
			'MBS_CODFIL',;
			'C',;
			8,;
			0,;
			STR0044,; //"Cod Filial"
			STR0044,;
			STR0044,;
			STR0045,; //"Codigo Filial"
			STR0045,;
			STR0045,;
			'@!',;
			'LJ760VldFil()',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SM0',;
			1,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'LJ76WenCFil()',;
			'',;
			'',;
			'',;
			''})

Aadd(aSX3,{;
			'MBS',;
			'60',;
			'MBS_ATIVAR',;
			'C',;
			1,;
			0,;
			STR0046,; // "Ativa"
			STR0046,;
			STR0046,;
			STR0047,; //"Negociacao Ativa"
			STR0047,;
			STR0047,;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'"1"',;
			'',;
			1,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'',;
			'',;
			'',;
			STR0048,; //"1=SIM;2=NAO"
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})
Aadd(aSX3,{;
			'MBS',;
			'61',;
			'MBS_PADRAO',;
			'C',;
			1,;
			0,;
			STR0049,; //"Padrao"
			STR0049,;
			STR0049,;
			STR0050,; //"Negociação Padrao"
			STR0050,;
			STR0050,;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'"1"',;
			'',;
			1,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'',;
			'',;
			'',;
			'1=SIM;2=NAO',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})



Aadd(aSX3,{;
			'MBS',;
			'11',;
			'MBS_GRPFIL',;
			'C',;
			3,;
			0,;
			STR0051,; // "Grp. Filial"
			STR0051,;
			STR0051,;
			STR0052,; // "Grupo de Filial"
			STR0052,;
			STR0052,;
			'@!',;
			'LJ760VlGFil()',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SAU',;
			1,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'LJ76WenGFil()',;
			'',;
			'',;
			'',;
			''})

Aadd(aSX3,{;
			'MBT',;
			'08',;
			'MBT_MINPAR',;
			'N',;
			2,;
			0,;
			STR0053,; // "N. MÍn. Parc"
			STR0053,;
			STR0053,;
			STR0054,; //"Num Mínimo de Parcelas   "
			STR0054,;
			STR0054,;
			'99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'1',;
			'',;
			1,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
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


Aadd(aSX3,{	'MBT',;																				// X3_ARQUIVO
			'05',;                                                                          	// X3_ORDEM
			'MBT_ADMDES',;                                                                  	// X3_CAMPO
			'C',;                                                                           	// X3_TIPO
			30,;                                                                            	// X3_TAMANHO
			0,;                                                                             	// X3_DECIMAL
			STR0055,;				                                                        	// X3_TITULO - "Des Adm"
			STR0055,;                                                                       	// X3_TITSPA - "Des Adm"
			STR0055,;                                                                       	// X3_TITENG - "Des Adm"
			STR0056,;							                                            	// X3_DESCRIC - "Descrição Adm Fin"
			STR0056,;                                                                      		// X3_DESCSPA - "Descrição Adm Fin"
			STR0056,;                                                                       	// X3_DESCENG - "Descrição Adm Fin"
			'@!',;                                                                          	// X3_PICTURE
			'',;                                                                            	// X3_VALID
			'€€€€€€€€€€€€€€ ',;                                                             	// X3_USADO
			'Iif( Inclui,"",Posicione("SAE",1,xFilial("SAE")+MBT->MBT_ADM,"AE_DESC"))',;		// X3_RELACAO
			'',;                                                                            	// X3_F3
			1,;                                                                             	// X3_NIVEL
			'şÀ',;                                                                          	// X3_RESERV
			'',;                                                                            	// X3_CHECK
			'',;                                                                            	// X3_TRIGGER
			'U',;                                                                           	// X3_PROPRI
			'S',;                                                                           	// X3_BROWSE
			'V',;                                                                           	// X3_VISUAL
			'',;                                                                            	// X3_CONTEXT
			'',;                                                                           	 	// X3_OBRIGAT
			'',;                                                                            	// X3_VLDUSER
			'',;                                                                            	// X3_CBOX
			'',;                                                                            	// X3_CBOXSPA
			'',;                                                                            	// X3_CBOXENG
			'',;                                                                            	// X3_PICTVAR
			'',;                                                                            	// X3_WHEN
			'',;                                                                            	// X3_INIBRW
			'',;                                                                            	// X3_GRPSXG
			'',;                                                                            	// X3_FOLDER
			''})                                                                            	// PYME

Aadd(aSX3,{;
			'MBT',;
			'13',;
			'MBT_VALENT',;
			'N',;
			16,;
			2,;
			STR0057,; // 'Vr Entrada"
			STR0057,;
			STR0057,;
			STR0058,; //"Valor Minimo Entrada"
			STR0058,;
			STR0058,;
			'@E 9,999,999,999,999.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MBT',;
			'12',;
			'MBT_FPENT',;
			'C',;
			25,;
			0,;
			STR0059,; // "Form.Pag Ent"
			STR0059,;
			STR0059,;
			STR0060,;// "Forma de Pag Entrada"
			STR0060,;
			STR0060,;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'LOJ003',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MBT',;
			'17',;
			'MBT_CAR1PA',;
			'N',;
			2,;
			0,;
			STR0061,; // "Caren. 1 Pac"
			STR0061,;
			STR0061,;
			STR0062,;		//"Carência 1 Pac"
			STR0062,;
			STR0062,;
			'99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MBT',;
			'18',;
			'MBT_LIM1PA',;
			'N',;
			2,;
			0,;
			STR0063,; //"Lim 1º Pac"
			STR0063,;
			STR0063,;
			STR0064,; //"Lim. 1º Parcela"
			STR0064,;
			STR0064,;
			'99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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


Aadd(aSX3,{;
			'MBT',;
			'16',;
			'MBT_JUR1PA',;
			'N',;
			5,;
			2,;
			STR0065,; // "Jur 1 Par %"
			STR0065,;
			STR0065,;
			STR0066,; //"Juros 1 Parcela"
			STR0066,;
			STR0066,;
			'@E 99.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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


Aadd(aSX3,{;
			'MBT',;
			'16',;
			'MBT_PERENT',;
			'N',;
			5,;
			2,;
			STR0067,; // 'Per Entrada '
			STR0067,;
			STR0067,;
			STR0068,;	// "Percentual De entrada"
			STR0068,;
			STR0068,;
			'@E 99.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MBT',;
			'06',;
			'MBT_VDFIXO',;
			'C',;
			1,;
			0,;
			STR0069,; // "Dia Fixo Ven"
			STR0069,;
			STR0069,;
			STR0070,; // "Dia Fixo Vencimento"
			STR0070,;
			STR0070,;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'"1"',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'',;
			'',;
			'1=SIM;2=NAO',;
			'',;
			'',;
			'',;
			'LJ76WenDiF()',;
			'',;
			'',;
			'',;
			''})

Aadd(aSX3,{;
			'MEK',;
			'01',;
			'MEK_FILIAL',;
			'C',;
			FWGETTAMFILIAL,;
			0,;
			STR0071,; // "Filial"
			STR0071,;
			STR0071,;
			STR0072,; // "Código Filial"
			STR0072,;
			STR0072,;
			'@!',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MEK',;
			'02',;
			'MEK_CODIGO',;
			'C',;
			3,;
			0,;
			STR0073,; // "Códdigo"
			STR0073,;
			STR0073,;
			STR0074,; // "Código Multi Negociação"
			STR0074,;
			STR0074,;
			'@!',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

Aadd(aSX3,{;
			'MEK',;
			'03',;
			'MEK_PRODUT',;
			'C',;
			15,;
			0,;
			STR0075,; // "Cód Produto"
			STR0075,;
			STR0075,;
			STR0076,;	// "Código de Produto"
			STR0076,;
			STR0076,;
			'@!',;
			'LJ760VlCPr("MEK")',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SL2',;
			0,;
			'şÀ',;
			'',;
			'S',;
			'U',;
			'S',;
			'A',;
			'R',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'LJ76WenCProd("MEK")',;
			'',;
			'',;
			'',;
			''})

Aadd(aSX3,{;
			'MEK',;
			'04',;
			'MEK_DESPRO',;
			'C',;
			30,;
			0,;
			STR0077,;	//"Desc Produto"
			STR0077,;
			STR0077,;
			STR0078,; //"Descrição do Produto"
			STR0078,;
			STR0078,;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'V',;
			'R',;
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

Aadd(aSX3,{	'MEK',;																			// X3_ARQUIVO
			'05',;                                                                          // X3_ORDEM
			'MEK_GRPROD',;                                                                  // X3_CAMPO
			'C',;                                                                           // X3_TIPO
			04,;                                                                            // X3_TAMANHO
			0,;                                                                             // X3_DECIMAL
			STR0079,;				                                                        // X3_TITULO - "Grupo Prod"
			STR0079,;                                                                       // X3_TITSPA - "Grupo Prod"
			STR0079,;                                                                       // X3_TITENG - "Grupo Prod"
			STR0080,;						                                                // X3_DESCRIC - "Grupo de Produto"
			STR0080,;                                                                       // X3_DESCSPA - "Grupo de Produto"
			STR0080,;                                                                       // X3_DESCENG - "Grupo de Produto"
			'@!',;                                                                          // X3_PICTURE
			'LJ760VlGPr("MEK")',;                                                           // X3_VALID
			'€€€€€€€€€€€€€€ ',;                                                             // X3_USADO
			'',;                                                                            // X3_RELACAO
			'SBM',;                                                                         // X3_F3
			0,;                                                                             // X3_NIVEL
			'şÀ',;                                                                          // X3_RESERV
			'',;                                                                            // X3_CHECK
			'S',;                                                                           // X3_TRIGGER
			'U',;                                                                           // X3_PROPRI
			'S',;                                                                           // X3_BROWSE
			'A',;                                                                           // X3_VISUAL
			'R',;                                                                           // X3_CONTEXT
			'',;                                                                            // X3_OBRIGAT
			'',;                                                                            // X3_VLDUSER
			'',;                                                                            // X3_CBOX
			'',;                                                                            // X3_CBOXSPA
			'',;                                                                            // X3_CBOXENG
			'',;                                                                            // X3_PICTVAR
			'LJ76WenGProd("MEK")',;                                                         // X3_WHEN
			'',;                                                                            // X3_INIBRW
			'',;                                                                            // X3_GRPSXG
			'',;                                                                            // X3_FOLDER
			''})                                                                            // PYME

Aadd(aSX3,{	'MEK',;																			// X3_ARQUIVO
			'06',;																			// X3_ORDEM
			'MEK_DESGRU',;																	// X3_CAMPO
			'C',;																			// X3_TIPO
			30,;																			// X3_TAMANHO
			0,;																				// X3_DECIMAL
			STR0081,; 																		// X3_TITULO - "Desc.Gr Prod"
			STR0081,;																		// X3_TITSPA - "Desc.Gr Prod"
			STR0081,;																		// X3_TITENG - "Desc.Gr Prod"
			STR0082,; 																		// X3_DESCRIC - "Desc Grupo de Produto"
			STR0082,;																		// X3_DESCSPA - "Desc Grupo de Produto"
			STR0082,;																		// X3_DESCENG - "Desc Grupo de Produto"
			'@!',;																			// X3_PICTURE
			'',;																			// X3_VALID
			'€€€€€€€€€€€€€€ ',;																// X3_USADO
			'Iif( Inclui,"",Posicione("SBM",1,xFilial("SBM")+MEK->MEK_GRPROD,"BM_DESC"))',;	// X3_RELACAO
			'SBM',;																			// X3_F3
			0,;																				// X3_NIVEL
			'şÀ',;																			// X3_RESERV
			'',;																			// X3_CHECK
			'',;																			// X3_TRIGGER
			'U',;																			// X3_PROPRI
			'S',;																			// X3_BROWSE
			'V',;																			// X3_VISUAL
			'R',;																			// X3_CONTEXT
			'',;																			// X3_OBRIGAT
			'',;																			// X3_VLDUSER
			'',;																			// X3_CBOX
			'',;																			// X3_CBOXSPA
			'',;																			// X3_CBOXENG
			'',;																			// X3_PICTVAR
			'',;																			// X3_WHEN
			'',;																			// X3_INIBRW
			'',;																			// X3_GRPSXG
			'',;																			// X3_FOLDER
			''})																			// PYME

Aadd(aSX3,{;
			'MEN',;
			'13',;
			'MEN_TAXADM',;
			'N',;
			5,;
			2,;
			STR0100,; 	// "Taxa Adminis"
			STR0100,;
			STR0100,;
			STR0101,;	// "Taxa Administradora Finan"
			STR0101,;
			STR0101,;
			'@E 99.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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


SX3->(DbSetOrder(1))
If MsSeek("SL4")
	Do While SX3->X3_ARQUIVO == "SL4" .And. !SX3->(Eof())
            cOrdem := SX3->X3_ORDEM
            SX3->(dbSkip())
    End
    cOrdem := Soma1(cOrdem)
Else
	cOrdem := "00"
EndIf
SX3->(DbSetOrder(2))

Aadd(aSX3,{;
			'SL4',;
			cOrdem,;
			'L4_DESCMN',;
			'N',;
			16,;
			2,;
			'Desc MuntNeg',; 	// "Desconto de NultiNegociacao"
			'Desc MuntNeg',;
			'Desc MuntNeg',;
			'Desconto MultNegociacao',;
			'Desconto MultNegociacao',;
			'Desconto MultNegociacao',;
			'@E 9,999,999,999,999.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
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

SX3->(DbSetOrder(2))
If !SX3->(DbSeek("SAE_FIXADIA"))
	SX3->(DbSetOrder(1))
	If MsSeek("SAE")
		Do While SX3->X3_ARQUIVO == "SAE" .And. !SX3->(Eof())
	   		cOrdem := SX3->X3_ORDEM
	       SX3->(dbSkip())
	    End
	    cOrdem := Soma1(cOrdem)
	Else
		cOrdem := "00"
	EndIf

	Aadd(aSX3,{;
			'SAE',;
			cOrdem,;
			'AE_FIXADIA',;
			'C',;
			1,;
			0,;
			'DATA FIXA',; 	// "Desconto de NultiNegociacao"
			'DATA FIXA',;
			'DATA FIXA',;
			'Data para Fixar no pgto.',;
			'Data para Fixar no pgto.',;
			'Data para Fixar no pgto.',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'şÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'',;
			'',;
			'1=NAO;2=SIM',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'',;
			''})

EndIf
//------------------------------------------------------------------------------------------

ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !SX3->(DbSeek(aSX3[i,3]))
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
			IncProc(STR0020) //"Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0021 + cAlias+CHR(13)+CHR(10) //"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

//"Finalizada Atualização da Tabela SX3 do Dicionário de Dados"
cTexto += STR0083+ CHR(13) +CHR(10)

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSIX    ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME SHOWPESQ
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cTexto 		 := Replicate("-",128)+CHR(13)+CHR(10)

//"Inicia Ataulização da Tabela SIX do Dicionário de Dados"
cTexto += STR0084 + CHR(13) +CHR(10)


aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//Colar aqui todos os indices------------------------------------------------------------------------------

Aadd(aSIX,{;
			'MEK',;
			'1',;
			'MEK_FILIAL+MEK_CODIGO+MEK_PRODUT',;
			STR0085,; // "Código Produto"
			STR0085,;
			STR0085,;
			'U',;
			'',;
			''})

Aadd(aSIX,{;
			'MEK',;
			'2',;
			'MEK_FILIAL+MEK_CODIGO+MEK_GRPROD',;
			STR0086,; //"Código do Grupo"
			STR0086,;
			STR0086,;
			'U',;
			'',;
			''})

Aadd(aSIX,{;
			'MEK',;
			'3',;
			'MEK_FILIAL+MEK_PRODUT',;
			STR0087,; // "Código do Produto"
			STR0087,;
			STR0087,;
			'U',;
			'',;
			''})

Aadd(aSIX,{;
			'MEK',;
			'4',;
			'MEK_FILIAL+MEK_GRPROD',;
			STR0086,;
			STR0086,;
			STR0086,;
			'U',;
			'',;
			''})

Aadd(aSIX,{;
			'MBS',;
			'4',;
			'MBS_FILIAL+MBS_PADRAO',;
			STR0088,; // "Padrao"
			STR0088,;
			STR0088,;
			'U',;
			'',;
			''})


//------------------------------------------------------------------------------------------------------------------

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
		IncProc(STR0022) //"Atualizando índices..."
	EndIf
Next i

If lSix
	cTexto += STR0023 +cAlias+CHR(13)+CHR(10) //"Índices atualizados  : "
EndIf

			//"Finalizada Atualização da Tabela SX3 do Dicionário de Dados"
cTexto += STR0089 + CHR(13) +CHR(10)

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSXB ³ Autor ³Microsiga S/A          ³ Data ³27/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de gravacao do SXB - Consulta Padrao				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSXB()

Local cTexto := ""
Local cAlias := 'LOJ003'

DbSelectArea('SXB')
DbSetOrder(1)

If !DbSeek(cAlias)

	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With 'LOJ003'
	Replace XB_TIPO		With '1'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With 'RE'
	Replace XB_DESCRI	With STR0090 // "Gera Forma Pag Ent"
	Replace XB_DESCSPA	With STR0090
	Replace XB_DESCENG	With STR0090
	Replace XB_CONTEM	With 'MBT'
	MsUnLock()

	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With 'LOJ003'
	Replace XB_TIPO		With '2'
	Replace XB_SEQ		With '01'
	Replace XB_COLUNA	With '01'
	Replace XB_DESCRI	With STR0090
	Replace XB_CONTEM	With '.T.'
	MsUnLock()

	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With 'LOJ003'
	Replace XB_TIPO		With '5'
	Replace XB_SEQ		With '01'
	Replace XB_DESCRI	With STR0090
	Replace XB_CONTEM	With 'LJ760FmEnt()'
	MsUnLock()

EndIf

cTexto += STR0024 + " LOJ003" +CHR(13)+CHR(10)




Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Vendas e CRM    		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ83				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function AtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cAlias := ''
Local cTexto := "Finalizada Atualização da Tabela SX6 do Dicionário de Dados" +CHR(13)+CHR(10)

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO",;
			"X6_DESCRIC","X6_DSCSPA","X6_DSCENG",;
			"X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2",;
			"X6_CONTEUD","X6_CONTSPA","X6_CONTENG",;
			"X6_PROPRI","X6_PYME"}

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJMNACR","L",;
			"Como verdadeiro apresenta a coluna de acrescimo na",; //"Parametro para priorizar os orçamentos"
			"Como verdadeiro apresenta a coluna de acrescimo na",;
			"Como verdadeiro apresenta a coluna de acrescimo na",;
			"tela de multi-Negociacao.",;
			"tela de multi-Negociacao.",;
			"tela de multi-Negociacao.",;
			"","","",;
			".T.",".T.",".T.","S","S"}) //"com reservas na integração de pedidos"

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJALTPG","L",;
			"Caso verdadeiro permite a alteracao da codicao de",; //"Parametro para priorizar os orçamentos"
			"Caso verdadeiro permite a alteracao da codicao de",;
			"Caso verdadeiro permite a alteracao da codicao de",;
			"pagamento pelo Get na parte inferior na venda.",;
			"pagamento pelo Get na parte inferior na venda.",;
			"pagamento pelo Get na parte inferior na venda.",;
			"","","",;
			".T.",".T.",".T.","S","S"}) //"com reservas na integração de pedidos"

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJMNFPG","C",;
			"Suprime a condicao de pagamento adicionada no para",; //"Parametro para priorizar os orçamentos"
			"Suprime a condicao de pagamento adicionada no para",;
			"Suprime a condicao de pagamento adicionada no para",;
			"metro para que nao seja no momento da venda.",;
			"metro para que nao seja no momento da venda.",;
			"metro para que nao seja no momento da venda.",;
			"","","",;
			"","","","S","S"})

AADD(aSx6,{	Space(FWGETTAMFILIAL),"MV_LJMNTPG","C",;
			"Dias de Tolerancia concedido para as ",; //"Parametro para priorizar os orçamentos"
			"Dias de Tolerancia concedido para as ",;
			"Dias de Tolerancia concedido para as ",;
			"parcelas geradas pela Muli-Negociacao. Desconto ",;
			"parcelas geradas pela Muli-Negociacao. Desconto ",;
			"parcelas geradas pela Muli-Negociacao. Desconto ",;
			"Regrecivo conforme a quantidade de dias aumenta",;
			"Regrecivo conforme a quantidade de dias aumenta",;
			"Regrecivo conforme a quantidade de dias aumenta",;
			"","","","S","S"})


DbSelectArea("SX6")
DbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !(aSX6[i,2]$cAlias)
				If lSx6
					cAlias += " / "
				EndIf
				cAlias += aSX6[i,2]
			EndIf
			lSX6	:= .T.
			RecLock("SX6",.T.)
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
		EndIf
	EndIf
Next i


Return (cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  25/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FSAtuSX7( cTexto )
Local aEstrut   := {}
Local aSX7      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX7->X7_CAMPO )

cTexto := ""
//"Inicio da Atualizacao"
cTexto  += STR0091 + " SX7" + CRLF + CRLF

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo MEK_GRPROD
//
aAdd( aSX7, { ;
	'MEK_GRPROD'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'LJ76GeDGPr()'															, ; //X7_REGRA
	'MEK_DESGRU'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MEK_PRODUT
//
aAdd( aSX7, { ;
	'MEK_PRODUT'															, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'LJ76GEDPRO()'															, ; //X7_REGRA
	'MEK_DESPRO'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC

//
// Campo MEK_PRODUT
//
aAdd( aSX7, { ;
	'MBT_ADM'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'Lj76GatAdm()'															, ; //X7_REGRA
	'MBT_ADMDES'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'U'																		, ; //X7_PROPRI
	''																		} ) //X7_CONDIC



dbSelectArea( "SX7" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX7 )

	If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			// "Foi incluído o gatilho "
			cTexto += STR0092 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .T. )
	Else

		If !( aSX7[nI][1] $ cAlias )
			cAlias += aSX7[nI][1] + "/"
			// "Foi alterado o gatilho "
			cTexto += STR0093 + aSX7[nI][1] + "/" + aSX7[nI][2] + CRLF
		EndIf

		RecLock( "SX7", .F. )
	EndIf

	For nJ := 1 To Len( aSX7[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSX7[nI][nJ] )
		EndIf
	Next nJ

	dbCommit()
	MsUnLock()


Next nI

//"Final da Atualizacao"
cTexto += CRLF + STR0094 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF

Return cTexto



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ FSAtuSX7 º Autor ³ TOTVS Protheus     º Data ³  25/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao³ Funcao de processamento da gravacao do SX7 - Gatilhos      ³±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ FSAtuSX7   - Gerado por EXPORDIC / Upd. V.4.7.3 EFS        ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjusHelp()

Local aPHelpPor := {}
Local cTexto	:= ""

//"Inicio da Atualizacao"
cTexto  += STR0091 + " Help" + CRLF + CRLF

//1////////////////////////////////////////////////////////////

aPHelpPor := {STR0102} //"Informar o número da filial"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//2////////////////////////////////////////////////////////////

aPHelpPor := {STR0103} // "Informar o código da multi negociação"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_CODIGO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//3////////////////////////////////////////////////////////////
aPHelpPor := {STR0104} // "Informar o código do Produto"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_PRODUT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//4////////////////////////////////////////////////////////////
aPHelpPor := {STR0105} // "Informar o Descrição do Produto"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_DESPRO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


//5////////////////////////////////////////////////////////////
aPHelpPor := {STR0106} // "Informar o Grupo de Produto"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_GRPROD",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//6////////////////////////////////////////////////////////////
aPHelpPor := {STR0107} //"Informar a Desrição  Grupo de Produto"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEK_DESGRU",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//7////////////////////////////////////////////////////////////
aPHelpPor := {STR0108} // "Código Filial"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBS_CODFIL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//8////////////////////////////////////////////////////////////
aPHelpPor := {STR0109} // "Negociação Ativa "
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBS_ATIVAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//9////////////////////////////////////////////////////////////
aPHelpPor := {STR0110} // "Tipo de Negociação Padrão"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBS_PADRAO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//10////////////////////////////////////////////////////////////
aPHelpPor := {STR0111} // "Informe o grupo de filial para essa negociação"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBS_GRPFIL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//11////////////////////////////////////////////////////////////
aPHelpPor := {STR0112} // "Informar Número Mínimo de Parcelas"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_ MINPAR",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//12////////////////////////////////////////////////////////////
aPHelpPor := {STR0113} // "Informar Descrição da Administradora Financeira"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_ ADMDES",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//13////////////////////////////////////////////////////////////
aPHelpPor := {STR0114} // "Valor Mínimo Entrada"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_VALENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//14////////////////////////////////////////////////////////////
aPHelpPor := {STR0115 } // "Forma de Pag Entrada"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_FPENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//15////////////////////////////////////////////////////////////
aPHelpPor := {STR0116} // "Dias de carência para não cobrar juros do vencimento da parcela"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_CAR1PA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//16////////////////////////////////////////////////////////////
aPHelpPor := {STR0117} // "Lim. 1ª Parcela"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_LIM1PA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//17////////////////////////////////////////////////////////////
//"Informe Juros a ser cobrado de acordo com o prazo da 1ª Parcela"
aPHelpPor := {STR0118}
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_JUR1PA",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//18////////////////////////////////////////////////////////////
aPHelpPor := {STR0119} // "Informe o percentual da entrada em cima daquele item"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_PERENT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//19////////////////////////////////////////////////////////////
aPHelpPor := {STR0120} // "Dia Fixo Vencimento"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMBT_VDFIXO",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//20////////////////////////////////////////////////////////////
aPHelpPor := {STR0121} // "Taxa de Administradora Financeira"
aPHelpEng := aPHelpPor
aPHelpSpa := aPHelpPor

PutHelp("PMEN_TAXADM",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

//"Final da Atualizacao"
cTexto += CRLF + STR0094 + " Help" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF


Return(cTexto)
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
	//"Atencao"
	//"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	Aviso( STR0002, STR0025, { "Ok" }, 2 )
EndIf

Return( lOpen )

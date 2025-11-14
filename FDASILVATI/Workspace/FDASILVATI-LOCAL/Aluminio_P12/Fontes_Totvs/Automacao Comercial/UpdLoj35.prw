#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ35.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "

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
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLoj35() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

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
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //'Analisando Dicionario de Dados...'
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//"Analisando arquivos de índices. "
			//" Filial : "
			IncProc(OemToAnsi(STR0010) + STR0008 + SM0->M0_CODIGO + STR0011 + SM0->M0_CODFIL + "-" + SM0->M0_NOME) 
			cTexto += AtuSIX()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria Consultas Padroes (SXB)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012) //"Criando Consultas Padroes..."
			cTexto += CHR(13)+ CHR(10) + STR0013 + CHR(13)+ CHR(10) //'CONSULTAS CRIADAS COM SUCESSO: '
			cTexto += ComAtuSXB() + CHR(13)+ CHR(10)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria Parametros (SX6)      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0030)//"Criando Parametros..."
			cTexto += CHR(13)+ CHR(10) + STR0029 + CHR(13)+ CHR(10) //"PARAMETROS CRIADOS COM SUCESSO: "
			cTexto += ModAtuSX6() + CHR(13)+ CHR(10)
			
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
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome
Local cOrdem

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

DbSelectArea('SX2')
DbSetOrder(1)
DbSeek('SD8')
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

//Colar aqui todas as tabela------------------------------------------------------------------------------
 
 
Aadd(aSX2,{;
			'MDO',;
			'',;
			'MDO' + cNome,;
			'CADASTRO PROCESSO INTEGRACAO',;
			'CADASTRO PROCESSO INTEGRACAO',;
			'CADASTRO PROCESSO INTEGRACAO',;
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MDP',;
			'',;
			'MDP' + cNome,;
			'PROCESSOS X TABELAS',;
			'PROCESSOS X TABELAS',;
			'PROCESSOS X TABELAS',;
			0,;
			'C',;
			'',;
			'',;
			''})
			
Aadd(aSX2,{;
			'MDQ',;
			'',;
			'MDQ' + cNome,;
			'CONFIGURACAO PADRAO INTEGRACAO',;
			'CONFIGURACAO PADRAO INTEGRACAO',;
			'CONFIGURACAO PADRAO INTEGRACAO',;
			0,;
			'C',;
			'',;
			'',;
			''})
			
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
			IncProc(STR0020) //'Atualizando Dicionario de Arquivos...'
		EndIf
	EndIf
Next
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
Static Function AtuSX3()
Local aSX3           := {}
Local aEstrut        := {}
Local i              := 0
Local j              := 0
Local lSX3	         := .F.
Local cTexto         := ''
Local cAlias         := ''
Local nI             := 0
Local lRet			 := .T.

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

//Colar aqui os campos de todas as tabelas--------------------------------------------------
 
Aadd(aSX3,{;
			'MDO',;
			'01',;
			'MDO_FILIAL',;
			'C',;
			2,;
			0,;
			'Filial',;
			'Sucursal',;
			'Branch',;
			'Filial do Sistema',;
			'Sucursal',;
			'Branch of the System',;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€€',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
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
 
Aadd(aSX3,{;
			'MDO',;
			'02',;
			'MDO_CODIGO',;
			'C',;
			3,;
			0,;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'€',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'INCLUI',;
			'',;
			'',;
			'',;
			''})
 
Aadd(aSX3,{;
			'MDO',;
			'03',;
			'MDO_DESCRI',;
			'C',;
			15,;
			0,;
			'Descricao',;
			'Descricao',;
			'Descricao',;
			'Descricao',;
			'Descricao',;
			'Descricao',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'€',;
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
			'MDO',;
			'04',;
			'MDO_HABINC',;
			'L',;
			1,;
			0,;
			'Hab. Incluir',;
			'Hab. Incluir',;
			'Hab. Incluir',;
			'Habilita Inclusao',;
			'Habilita Inclusao',;
			'Habilita Inclusao',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDO',;
			'05',;
			'MDO_HABALT',;
			'L',;
			1,;
			0,;
			'Hab. Alterar',;
			'Hab. Alterar',;
			'Hab. Alterar',;
			'Habilita Alteracao',;
			'Habilita Alteracao',;
			'Habilita Alteracao',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDO',;
			'06',;
			'MDO_HABEXC',;
			'L',;
			1,;
			0,;
			'Hab. Excluir',;
			'Hab. Excluir',;
			'Hab. Excluir',;
			'Habilita Exclusao',;
			'Habilita Exclusao',;
			'Habilita Exclusao',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDO',;
			'07',;
			'MDO_HABCAR',;
			'L',;
			1,;
			0,;
			'Hab. Carga Inicial',;
			'Hab. Carga Inicial',;
			'Hab. Carga Inicial',;
			'Habilita carga inicial',;
			'Habilita carga inicial',;
			'Habilita carga inicial',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDP',;
			'01',;
			'MDP_FILIAL',;
			'C',;
			2,;
			0,;
			'Filial',;
			'Sucursal',;
			'Branch',;
			'Filial do Sistema',;
			'Sucursal',;
			'Branch of the System',;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€€',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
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
 
Aadd(aSX3,{;
			'MDP',;
			'02',;
			'MDP_PROCES',;
			'C',;
			3,;
			0,;
			'Cod.Processo',;
			'Cod.Processo',;
			'Cod.Processo',;
			'Cod.Processo',;
			'Cod.Processo',;
			'Cod.Processo',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'MDO',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'€',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'INCLUI',;
			'',;
			'',;
			'',;
			''})
 
Aadd(aSX3,{;
			'MDP',;
			'03',;
			'MDP_TABELA',;
			'C',;
			3,;
			0,;
			'Tabela',;
			'Tabela',;
			'Tabela',;
			'Tabela',;
			'Tabela',;
			'Tabela',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SX2',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'€',;
			'',;
			'',;
			'',;
			'',;
			'',;
			'INCLUI',;
			'',;
			'',;
			'',;
			''})
 
Aadd(aSX3,{;
			'MDP',;
			'06',;
			'MDP_HABILI',;
			'L',;
			1,;
			0,;
			'Habilitado',;
			'Habilitado',;
			'Habilitado',;
			'Habilitado',;
			'Habilitado',;
			'Habilitado',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'A',;
			'R',;
			'€',;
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
			'MDP',;
			'07',;
			'MDP_HABCAR',;
			'L',;
			1,;
			0,;
			'Hab. Carga Inicial',;
			'Hab. Carga Inicial',;
			'Hab. Carga Inicial',;
			'Habilita carga inicial',;
			'Habilita carga inicial',;
			'Habilita carga inicial',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'A',;
			'R',;
			' ',;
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
			'MDQ',;
			'01',;
			'MDQ_FILIAL',;
			'C',;
			2,;
			0,;
			'Filial',;
			'Sucursal',;
			'Branch',;
			'Filial do Sistema',;
			'Sucursal',;
			'Branch of the System',;
			'@!',;
			'',;
			'€€€€€€€€€€€€€€€',;
			'',;
			'',;
			1,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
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
 
Aadd(aSX3,{;
			'MDQ',;
			'02',;
			'MDQ_CODIGO',;
			'C',;
			3,;
			0,;
			'Codigo',;
			'Codigo',;
			'Codigo',;
			'Codigo dos parametros',;
			'Codigo dos parametros',;
			'Codigo dos parametros',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			'€',;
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
			'MDQ',;
			'03',;
			'MDQ_TSISEN',;
			'C',;
			3,;
			0,;
			'B1 TS ISENTO',;
			'B1 TS ISENTO',;
			'B1 TS ISENTO',;
			'TES do produto isento',;
			'TES do produto isento',;
			'TES do produto isento',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SF4',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDQ',;
			'04',;
			'MDQ_TSTRIB',;
			'C',;
			3,;
			0,;
			'B1 TS TRIBUT',;
			'B1 TS TRIBUT',;
			'B1 TS TRIBUT',;
			'TES do produto tributado',;
			'TES do produto tributado',;
			'TES do produto tributado',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SF4',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDQ',;
			'05',;
			'MDQ_TSNTRI',;
			'C',;
			3,;
			0,;
			'B1 TS NTRIB',;
			'B1 TS NTRIB',;
			'B1 TS NTRIB',;
			'TES do produto nao tribut',;
			'TES do produto nao tribut',;
			'TES do produto nao tribut',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SF4',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDQ',;
			'06',;
			'MDQ_TSSUBS',;
			'C',;
			3,;
			0,;
			'B1 TS SUBST',;
			'B1 TS SUBST',;
			'B1 TS SUBST',;
			'TES produto substituid',;
			'TES produto substituid',;
			'TES produto substituid',;
			'',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'SF4',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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
			'MDQ',;
			'07',;
			'MDQ_TSREDU',;
			'C',;
			3,;
			0,;
			'B1 TS REDUÇ',;
			'B1 TS REDUÇ',;
			'B1 TS REDUÇ',;
			'TES produto Redução ICMS',;
			'TES produto Redução ICMS',;
			'TES produto Redução ICMS',;
			'',;
			'',;
			X3_USADO_EMUSO,;
			'',;
			'SF4',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'S',;
			'A',;
			'R',;
			' ',;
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLX"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SLX"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf
			
Aadd(aSX3,{;
			'SLX',;
			cOrdem,;
			'LX_DESCON',;
			'N',;
			12,;
			2,;
			'Desconto',;
			'Desconto',;
			'Desconto',;
			'Valor do desconto do item',;
			'Valor do desconto do item',;
			'Valor do desconto do item',;
			'@E 999,999,999.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'A',;
			'R',;
			' ',;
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

 
cOrdem  := Soma1(cOrdem)

Aadd(aSX3,{;
			'SLX',;
			cOrdem,;
			'LX_VRUNIT',;
			'N',;
			14,;
			2,;
			'Preco Unit.',;
			'Preco Unit.',;
			'Preco Unit.',;
			'Preco Unitario',;
			'Preco Unitario',;
			'Preco Unitario',;
			'@E 999,999,999.99',;
			'',;
			'€€€€€€€€€€€€€€ ',;
			'',;
			'',;
			0,;
			'þÀ',;
			'',;
			'',;
			'U',;
			'N',;
			'A',;
			'R',;
			' ',;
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

//Ajusta os campos da tabela MDQ, para que aparecam na tela de cadastro
If SX3->(DbSeek("MDQ_CODIGO"))
	RecLock("SX3",.F.)
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_RESERV 	:= 'þÀ'
	SX3->X3_OBRIGAT	:='€' //Obrigatorio
	MsUnLock()
EndIf
If SX3->(DbSeek("MDQ_TSISEN"))
	RecLock("SX3",.F.)
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_RESERV 	:= 'þÀ'
	MsUnLock()
EndIf
If SX3->(DbSeek("MDQ_TSTRIB"))
	RecLock("SX3",.F.)
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_RESERV 	:= 'þÀ'
	MsUnLock()
EndIf
If SX3->(DbSeek("MDQ_TSNTRI"))
	RecLock("SX3",.F.)
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_RESERV 	:= 'þÀ'
	MsUnLock()
EndIf
If SX3->(DbSeek("MDQ_TSSUBS"))
	RecLock("SX3",.F.)
	SX3->X3_USADO 	:= X3_USADO_EMUSO
	SX3->X3_RESERV 	:= 'þÀ'
	MsUnLock()
EndIf

If lSX3
	cTexto := STR0021 + cAlias+CHR(13)+CHR(10) //'Foram alteradas as estruturas das seguintes tabelas : '
EndIf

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
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local i         := 0
Local j         := 0
Local cAlias    := ''
Local lDelInd   := .F.

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//Colar aqui todos os indices------------------------------------------------------------------------------
 
Aadd(aSIX,{;
			'MDO',;
			'1',;
			'MDO_FILIAL+MDO_CODIGO',;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'U',;
			'',;
			''})
 
Aadd(aSIX,{;
			'MDP',;
			'1',;
			'MDP_FILIAL+MDP_PROCES+MDP_TABELA',;
			'Cod.Processo+Tabela',;
			'Cod.Processo+Tabela',;
			'Cod.Processo+Tabela',;
			'U',;
			'',;
			''})
			
Aadd(aSIX,{;
			'MDQ',;
			'1',;
			'MDQ_FILIAL+MDQ_CODIGO',;
			'Codigo',;
			'Codigo',;
			'Codigo',;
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
Local cAlias := 'MDO'

DbSelectArea('SXB')
DbSetOrder(1)

If !DbSeek(cAlias)
	
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With'MDO'
	Replace XB_TIPO		With'1'
	Replace XB_SEQ		With'01'
	Replace XB_COLUNA	With'DB'
	Replace XB_DESCRI	With'PROCESSOS INTEGRACAO'
	Replace XB_CONTEM	With'MDO'
	MsUnLock()
 
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With'MDO'
	Replace XB_TIPO		With'2'
	Replace XB_SEQ		With'01'
	Replace XB_COLUNA	With'01'
	Replace XB_DESCRI	With'Cod Processo'
	Replace XB_CONTEM	With''
	MsUnLock()
 
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With'MDO'
	Replace XB_TIPO		With'4'
	Replace XB_SEQ		With'01'
	Replace XB_COLUNA	With'01'
	Replace XB_DESCRI	With'Cod Processo'
	Replace XB_CONTEM	With'MDO_CODIGO'
	MsUnLock()
 
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With'MDO'
	Replace XB_TIPO		With'4'
	Replace XB_SEQ		With'01'
	Replace XB_COLUNA	With'02'
	Replace XB_DESCRI	With'Descricao'
	Replace XB_CONTEM	With'MDO_DESCRI'
	MsUnLock()
 
	RecLock('SXB', .T.)
	Replace XB_ALIAS 	With'MDO'
	Replace XB_TIPO		With'5'
	Replace XB_SEQ		With'01'
	Replace XB_COLUNA	With''
	Replace XB_DESCRI	With''
	Replace XB_CONTEM	With'MDO->MDO_CODIGO'
	MsUnLock()
	
EndIf

cTexto += STR0024 + " MDO" +CHR(13)+CHR(10)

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
	//"Atencao"
	//"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
	Aviso( STR0002, STR0025, { "Ok" }, 2 ) 
EndIf                                 

Return( lOpen )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ModAtuSX6 ³ Autor ³  Microsiga S/A   		³ Data ³09/06/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ UPDLOJ35				                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ModAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
			"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{'  ',"MV_LJGRINT","L",;
			STR0026,;		//"Define se a integração esta habilitada"
			STR0026,;
			STR0026,;
			"","","","","","","F","F","F","S","S"})
			
			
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
			IncProc(STR0028)//"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0027 + cAlias + CHR(13) + CHR(10) //'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades: '
EndIf

Return cTexto

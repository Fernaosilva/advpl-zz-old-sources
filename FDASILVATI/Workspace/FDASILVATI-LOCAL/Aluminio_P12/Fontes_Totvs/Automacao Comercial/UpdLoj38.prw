#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLOJ38.CH"

#DEFINE X3_USADO_EMUSO 		"€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO 	"€€€€€€€€€€€€€€€"


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdLoj38  ³ Autor ³Microsiga S/A		    ³ Data ³16/04/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das tabelas do processo off-line				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja	                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
User Function UpdLoj38() //Para maiores detalhes sobre a utlizacao deste fonte leia o boletim

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
                                    
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd 

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi(STR0001), OemToAnsi(STR0002)) //"Deseja efetuar a atualizacao do Dicionário? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atencao"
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
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			nModulo := 04 //SIGACOM
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += STR0008+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa : "
			ProcRegua(8)  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX2) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX2()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados (SX3) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0009)) //"Analisando Dicionario de Dados..."
			cTexto += AtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os indices (SIX) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi(STR0010)+ STR0008 +SM0->M0_CODIGO+ STR0011 +SM0->M0_CODFIL+"-"+SM0->M0_NOME) //"Analisando arquivos de Indices. ","Empresa : "," Filial : "	
			cTexto += AtuSIX()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria Consultas Padroes (SXB)   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0012) //"Criando Consultas Padroes..."
			cTexto += CHR(13)+ CHR(10) + STR0013 + CHR(13)+ CHR(10) //"CONSULTAS CRIADAS COM SUCESSO: "
			cTexto += ComAtuSXB() + CHR(13)+ CHR(10)
			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cria Parametros (SX6)      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(STR0014)//"Criando Parametros..."
			cTexto += CHR(13)+ CHR(10) + STR0015 + CHR(13)+ CHR(10) //"PARAMETROS CRIADOS COM SUCESSO: "
			cTexto += AtuSX6() + CHR(13)+ CHR(10)

			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi(STR0016)+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde... ["
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(STR0002,STR0017 + aArqUpd[nx] + STR0018,{STR0019},2) //"Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : ",". Verifique a integridade do dicionario e da tabela.","Continuar"
					cTexto += STR0020 +aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := STR0021 +CHR(13)+CHR(10)+cTexto //"Log da atualizacao "
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
			DEFINE MSDIALOG oDlg TITLE STR0022 From 3,0 to 340,417 PIXEL //"Atualizacao concluida."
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
±±³Fun‡…o    ³AtuSX2    ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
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

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_PYME"}

ProcRegua(Len(aSX2))

DbSelectArea('SX2')
DbSetOrder(1)
DbSeek('SD8')
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)

//Colar aqui todas as tabela------------------------------------------------------------------------------
 
 
Aadd(aSX2,{;
			'MD1',;
			'',;
			'MD1' + cNome,;
			STR0023,;//'PROCESSO DE REPLICACAO'
			STR0023,;//'PROCESSO DE REPLICACAO'
			STR0023,;//'PROCESSO DE REPLICACAO'
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MD2',;
			'',;
			'MD2' + cNome,;
			STR0024,;//'PROCESSOS X TABELAS'
			STR0024,;//'PROCESSOS X TABELAS'
			STR0024,;//'PROCESSOS X TABELAS'
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MD3',;
			'',;
			'MD3' + cNome,;
			STR0025,;//'Configuração comunicação’ '
			STR0025,;//'Configuração comunicação’ '
			STR0025,;//'Configuração comunicação’ '
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MD4',;
			'',;
			'MD4' + cNome,;
			STR0026,;//'AMBIENTES DE REPLICACAO'
			STR0026,;//'AMBIENTES DE REPLICACAO'
			STR0026,;//'AMBIENTES DE REPLICACAO'
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MD5',;
			'',;
			'MD5' + cNome,;
			STR0027,;//'AMBIENTES X PROCESSOS'
			STR0027,;//'AMBIENTES X PROCESSOS'
			STR0027,;//'AMBIENTES X PROCESSOS'
			0,;
			'C',;
			'',;
			'',;
			''})
 
Aadd(aSX2,{;
			'MD6',;
			'',;
			'MD6' + cNome,;
			STR0028,;//'INTEGRACAO DE SAIDA'
			STR0028,;//'INTEGRACAO DE SAIDA'
			STR0028,;//'INTEGRACAO DE SAIDA'
			0,;
			'C',;
			'',;
			'',;
			'S'})

 
Aadd(aSX2,{;
			'MD7',;
			'',;
			'MD7' + cNome,;
			STR0029,;//'INTEGRACAO SAIDA X AMBIENTES'
			STR0029,;//'INTEGRACAO SAIDA X AMBIENTES'
			STR0029,;//'INTEGRACAO SAIDA X AMBIENTES'
			0,;
			'C',;
			'',;
			'',;
			'S'})
 
Aadd(aSX2,{;
			'MD8',;
			'',;
			'MD8' + cNome,;
			STR0030,;//'INTEGRACAO DE ENTRADA'
			STR0030,;//'INTEGRACAO DE ENTRADA'
			STR0030,;//'INTEGRACAO DE ENTRADA'
			0,;
			'C',;
			'',;
			'',;
			'S'})
 
Aadd(aSX2,{;
			'MD9',;
			'',;
			'MD9' + cNome,;
			STR0031,;//'INTEGRACAO SAIDA DICIONARIO'
			STR0031,;//'INTEGRACAO SAIDA DICIONARIO'
			STR0031,;//'INTEGRACAO SAIDA DICIONARIO'
			0,;
			'C',;
			'',;
			'',;
			'S'})
 
Aadd(aSX2,{;
			'MDA',;
			'',;
			'MDA' + cNome,;
			STR0032,;//"INT. SAIDA DIC. X AMBIENTE"
			STR0032,;//"INT. SAIDA DIC. X AMBIENTE"
			STR0032,;//"INT. SAIDA DIC. X AMBIENTE"
			0,;
			'C',;
			'',;
			'',;
			'S'})
 
Aadd(aSX2,{;
			'MDB',;
			'',;
			'MDB' + cNome,;
			STR0033,;//"INTEGRACAO ENTRADA DICIONARIO"
			STR0033,;//"INTEGRACAO ENTRADA DICIONARIO"
			STR0033,;//"INTEGRACAO ENTRADA DICIONARIO"
			0,;
			'C',;
			'',;
			'',;
			'S'})
 
Aadd(aSX2,{;
			'MDC',;
			'',;
			'MDC' + cNome,;
			STR0034,;//'NAO CONFORMIDADES INTEGRACAO'
			STR0034,;//'NAO CONFORMIDADES INTEGRACAO'
			STR0034,;//'NAO CONFORMIDADES INTEGRACAO'
			0,;
			'C',;
			'',;
			'',;
			''})

Aadd(aSX2,{;
			'MDR',;
			'',;
			'MDR' + cNome,;
			STR0094,;//'ROTA DE LIMPEZA'
			STR0094,;//'ROTA DE LIMPEZA'
			STR0094,;//'ROTA DE LIMPEZA'
			0,;
			'E',;
			'',;
			'',;
			'S'})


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
			IncProc(STR0035)
		EndIf
	EndIf
Next
Return cTexto


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSX3    ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AtuSX3()
Local aSX3			:= {}
Local aEstrut		:= {}
Local i				:= 0
Local j				:= 0
Local lSX3			:= .F.
Local cTexto		:= ''
Local cAlias		:= ''   
Local cOrdem		:= ''
Local cCampo		:= ''  //nome do campo que sera utilizado no gatilho
    

aEstrut:= { "X3_ARQUIVO"	,"X3_ORDEM"  	,"X3_CAMPO"  	,"X3_TIPO"   	,"X3_TAMANHO"	,"X3_DECIMAL"	,"X3_TITULO" 	,"X3_TITSPA" 	,"X3_TITENG" 	,;
			"X3_DESCRIC"	,"X3_DESCSPA"	,"X3_DESCENG"	,"X3_PICTURE"	,"X3_VALID"  	,"X3_USADO"  	,"X3_RELACAO"	,"X3_F3"     	,"X3_NIVEL"  	,;
			"X3_RESERV" 	,"X3_CHECK"  	,"X3_TRIGGER"	,"X3_PROPRI" 	,"X3_BROWSE" 	,"X3_VISUAL" 	,"X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,;
			"X3_CBOX"   	,"X3_CBOXSPA"	,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"   	,"X3_INIBRW" 	,"X3_GRPSXG" 	,"X3_FOLDER"	, "X3_PYME"	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sinaliza se irá configurar o SA1->A1_COD para ser gerado com base no CGC/CPF "M030CGCCPF()" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MsgNoYes(STR0132, STR0002) //"Deseja configurar a geração de codigo do cliente atraves do CGC/CPF/Ced.Estr?" //"Atenção"
	SX3->(DbSetOrder(2))
	
	If SX3->(DbSeek("A1_COD"))
		RecLock("SX3",.F.)
		REPLACE SX3->X3_WHEN WITH "Ma030Off()"
		MsUnLock()
	EndIf

	SX7->(DbSetOrder(1)) //X7_CAMPO+X7_SEQUENC
	cCampo := PADR( "A1_CGC", 10 )
	
	If !SX7->(DbSeek(cCampo + "011"))
		RecLock('SX7',.T.)
		REPLACE SX7->X7_CAMPO	WITH cCampo
		REPLACE SX7->X7_SEQUENC	WITH "011"
		REPLACE SX7->X7_REGRA  	WITH "M030CGCCPF()"
		REPLACE SX7->X7_CDOMIN 	WITH "A1_COD"
		REPLACE SX7->X7_TIPO  	WITH "P"
		REPLACE SX7->X7_SEEK 	WITH "N"
		REPLACE SX7->X7_CONDIC	WITH 'SUPERGETMV("MV_LJOFFLN",NIL,.F.)'
		MsUnLock()
	EndIf
	
	//RG Estrangeiro
	
	//Ativa Trigger para o campo
	If SX3->(DbSeek("A1_PFISICA"))
		RecLock("SX3",.F.)
		REPLACE SX3->X3_TRIGGER WITH "S"
		MsUnLock()
	EndIf
	
	SX7->(DbSetOrder(1)) //X7_CAMPO+X7_SEQUENC
	cCampo := PADR( "A1_PFISICA", 10 )
	
	If !SX7->(DbSeek(cCampo + "001"))
		RecLock('SX7',.T.)
		REPLACE SX7->X7_CAMPO	WITH cCampo
		REPLACE SX7->X7_SEQUENC	WITH "001"
		REPLACE SX7->X7_REGRA  	WITH "M030CGCCPF()"
		REPLACE SX7->X7_CDOMIN 	WITH "A1_COD"
		REPLACE SX7->X7_TIPO  	WITH "P"
		REPLACE SX7->X7_SEEK 	WITH "N"
		REPLACE SX7->X7_CONDIC	WITH 'SUPERGETMV("MV_LJOFFLN",NIL,.F.)'
		MsUnLock()
	EndIf
	
EndIf


//Colar aqui os campos de todas as tabelas--------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("MD1"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD1"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

SX3->(DbSetOrder(2))
                                                
If SX3->(DbSeek(PadR("MD1_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD1_CODIGO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT WITH '€'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_CODIGO',;
				'C',;
				3,;
				0,;
				STR0036,;//'Cod Processo'
				STR0036,;//'Cod Processo'
				STR0036,;//'Cod Processo'
				STR0036,;//'Cod Processo'
				STR0036,;//'Cod Processo'
				STR0036,;//'Cod Processo'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
				'€',;
				'',;
				'',;
				'',;
				'',;
				'',;
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})         
EndIf

If SX3->(DbSeek(PadR("MD1_DESCRI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_DESCRI',;
				'C',;
				15,;
				0,;
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
EndIf
	 
If SX3->(DbSeek(PadR("MD1_TIPO",Len(SX3->X3_CAMPO))))	 
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_TIPO',;
				'C',;
				1,;
				0,;
				STR0039,;//'Tipo Replica'
				STR0039,;//'Tipo Replica'
				STR0039,;//'Tipo Replica'
				STR0039,;//'Tipo Replica'
				STR0039,;//'Tipo Replica'
				STR0039,;//'Tipo Replica'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'U',;
				'N',;
				'A',;
				'R',;
				'€',;
				'',;
				STR0040,;//'E=Conexao Especifica;I=Integracao;L=Somente Local'
				STR0040,;//'E=Conexao Especifica;I=Integracao;L=Somente Local'
				STR0040,;//'E=Conexao Especifica;I=Integracao;L=Somente Local'
				'',;
				'',;
				'',;
				'',;
				'',;
				''})
EndIf

If SX3->(DbSeek(PadR("MD1_ENABLE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_ENABLE',;
				'L',;
				1,;
				0,;
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD1_OK",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else
	Aadd(aSX3,{;
				'MD1',;
				cOrdem,;
				'MD1_OK',;
				'C',;
				3,;
				0,;
				'OK',;
				'OK',;
				'OK',;
				'Status',;
				'Status',;
				'Status',;
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MD2"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD2"
	cOrdem := Soma1(SX3->X3_ORDEM) 
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))

If SX3->(DbSeek(PadR("MD2_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else
	Aadd(aSX3,{;
				'MD2',;
				cOrdem,;
				'MD2_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD2_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_VALID	WITH 'ExistCpo("MD1", M->MD2_PROCES)'
	REPLACE SX3->X3_OBRIGAT WITH '€'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem) 
	Aadd(aSX3,{;
				'MD2',;
				cOrdem,;
				'MD2_PROCES',;
				'C',;
				3,;
				0,;
				STR0036,;//'Cod.Processo'
				STR0036,;//'Cod.Processo'
				STR0036,;//'Cod.Processo'
				STR0036,;//'Cod.Processo'
				STR0036,;//'Cod.Processo'
				STR0036,;//'Cod.Processo'
				'',;
				'ExistCpo("MD1", M->MD2_PROCES)',;
				X3_USADO_EMUSO,;
				'',;
				'MD1',;
				0,;
				'şÀ',;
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
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf
	 
If SX3->(DbSeek(PadR("MD2_TABELA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_VALID	WITH 'ExistCpo("SX2", M->MD2_TABELA)' 
	REPLACE SX3->X3_OBRIGAT WITH '€'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem) 
	Aadd(aSX3,{;
				'MD2',;
				cOrdem,;
				'MD2_TABELA',;
				'C',;
				3,;
				0,;
				,;
				STR0042,;//"Tabela"
				STR0042,;//"Tabela"
				STR0042,;//"Tabela"
				STR0042,;//"Tabela"
				STR0042,;//"Tabela"
				'',;
				'ExistCpo("SX2", M->MD2_TABELA)',;
				X3_USADO_EMUSO,;
				'',;
				'SX21',;
				0,;
				'şÀ',;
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
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf

If SX3->(DbSeek(PadR("MD2_ENABLE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)  
	Aadd(aSX3,{;
				'MD2',;
				cOrdem,;
				'MD2_ENABLE',;
				'L',;
				1,;
				0,;
				STR0041,;//"Habilitado"
				STR0041,;//"Habilitado"
				STR0041,;//"Habilitado"
				STR0041,;//"Habilitado"
				STR0041,;//"Habilitado"
				STR0041,;//"Habilitado"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf	 

SX3->(DbSetOrder(1))
SX3->(DbSeek("MD3"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD3"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))
	   
If SX3->(DbSeek(PadR("MD3_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
	 
If SX3->(DbSeek(PadR("MD3_CODAMB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO		WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT 	WITH '€'     
	REPLACE SX3->X3_VALID		WITH 'ExistCpo("MD4", M->MD3_CODAMB)'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_CODAMB',;
				'C',;
				3,;
				0,;
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				'',;
				'ExistCpo("MD4", M->MD3_CODAMB)',;
				X3_USADO_EMUSO,;
				'',;
				'MD4',;
				0,;
				'şÀ',;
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
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf	 

If SX3->(DbSeek(PadR("MD3_IP",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_IP',;
				'C',;
				15,;
				0,;
				STR0045,;//'Endereco IP'
				STR0045,;//'Endereco IP'
				STR0045,;//'Endereco IP'
				STR0045,;//'Endereco IP'
				STR0045,;//'Endereco IP'
				STR0045,;//'Endereco IP'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	 
If SX3->(DbSeek(PadR("MD3_EMP",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT	WITH ' '
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_EMP',;
				'C',;
				2,;
				0,;
				STR0046,;//'Empresa'
				STR0046,;//'Empresa'
				STR0046,;//'Empresa'
				STR0046,;//'Empresa'
				STR0046,;//'Empresa'
				STR0046,;//'Empresa'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD3_FIL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT	WITH ' '
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_FIL',;
				'C',;
				2,;
				0,;
				STR0011,;//'Filial'
				STR0011,;//'Filial'
				STR0011,;//'Filial'
				STR0011,;//'Filial'
				STR0011,;//'Filial'
				STR0011,;//'Filial'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
				'033',;
				'',;
				''})	
EndIf

If SX3->(DbSeek(PadR("MD3_PORTA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_PORTA',;
				'C',;
				5,;
				0,;
				STR0047,;//"Porta"
				STR0047,;//"Porta"
				STR0047,;//"Porta"
				STR0047,;//"Porta"
				STR0047,;//"Porta"
				STR0047,;//"Porta"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD3_DESCRI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_DESCRI',;
				'C',;
				15,;
				0,;
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD3_TIPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT WITH '€' 
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 
	Aadd(aSX3,{;
				'MD3',;
				cOrdem,;
				'MD3_TIPO',;
				'C',;
				1,;
				0,;
				STR0049,;//'Tipo Comunicacao'
				STR0049,;//'Tipo Comunicacao'
				STR0049,;//'Tipo Comunicacao'
				STR0049,;//'Tipo Comunicacao'
				STR0049,;//'Tipo Comunicacao'
				STR0049,;//'Tipo Comunicacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
				'€',;
				'',;
				STR0050,;//"I=Integracao;E=Conexao Especifica;R=RPC"
				STR0050,;//"I=Integracao;E=Conexao Especifica"R=RPC"
				STR0050,;//"I=Integracao;E=Conexao Especifica"R=RPC"
				'',;
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf
	                       
SX3->(DbSetOrder(1))
SX3->(DbSeek("MD4"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD4"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
	  
	  
If SX3->(DbSeek(PadR("MD4_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD4',;
				cOrdem,;
				'MD4_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
				'033',;
				'',;
				''})
EndIf
	  
If SX3->(DbSeek(PadR("MD4_CODIGO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_OBRIGAT WITH '€'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 
	Aadd(aSX3,{;
				'MD4',;
				cOrdem,;
				'MD4_CODIGO',;
				'C',;
				3,;
				0,;
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				STR0044,;//'Cod.Ambiente'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
				'€',;
				'',;
				'',;
				'',;
				'',;
				'',;
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf
	  
If SX3->(DbSeek(PadR("MD4_DESCRI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 
	Aadd(aSX3,{;
				'MD4',;
				cOrdem,;
				'MD4_DESCRI',;
				'C',;
				15,;
				0,;
				STR0038,;//'Descricao'				
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				STR0038,;//'Descricao'
				'',;
				'',;
				X3_USADO_EMUSO,;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MD5"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD5"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))
	  
If SX3->(DbSeek(PadR("MD5_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD5',;
				cOrdem,;
				'MD5_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD5_AMBORI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_VALID	WITH 'ExistCpo("MD4", M->MD5_AMBORI)'
	REPLACE SX3->X3_OBRIGAT WITH '€' 
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 
	Aadd(aSX3,{;
				'MD5',;
				cOrdem,;
				'MD5_AMBORI',;
				'C',;
				3,;
				0,;
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0052,;//'Ambiente de Origem'
				STR0052,;//'Ambiente de Origem'
				STR0053,;//'Ambiente de Origem'
				'',;
				'ExistCpo("MD4", M->MD5_AMBORI)',;
				X3_USADO_EMUSO,;
				'',;
				'MD4',;
				0,;
				'şÀ',;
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
				STR0037,;//"INCLUI"
				'',;
				'',;
				'',;
				''})
EndIf
	  
If SX3->(DbSeek(PadR("MD5_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_VALID 	WITH 'ExistCpo("MD1", M->MD5_PROCES)'
	REPLACE SX3->X3_OBRIGAT WITH '€' 
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 
	Aadd(aSX3,{;
				'MD5',;
				cOrdem,;
				'MD5_PROCES',;
				'C',;
				3,;
				0,;
				STR0053,;//'Proc.Replica'
				STR0053,;//'Proc.Replica'
				STR0053,;//'Proc.Replica'
				STR0054,;//'Processo de Replica'
				STR0054,;//'Processo de Replica'
				STR0054,;//'Processo de Replica'
				'',;
				'ExistCpo("MD1", M->MD5_PROCES)',;
				X3_USADO_EMUSO,;
				'',;
				'MD1',;
				0,;
				'şÀ',;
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
				STR0037,;//'INCLUI'
				'',;
				'',;
				'',;
				''})
EndIf
	  
If SX3->(DbSeek(PadR("MD5_AMBDES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	REPLACE SX3->X3_VALID 	WITH 'ExistCpo("MD4", M->MD5_AMBDES)'
	REPLACE SX3->X3_OBRIGAT WITH '€'
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 
	Aadd(aSX3,{;
				'MD5',;
				cOrdem,;
				'MD5_AMBDES',;
				'C',;
				3,;
				0,;
				STR0055,;//'Amb.Destino'
				STR0055,;//'Amb.Destino'
				STR0055,;//'Amb.Destino'
				STR0056,;//'Ambiente Destino'
				STR0056,;//'Ambiente Destino'
				STR0056,;//'Ambiente Destino'
				'',;
				'ExistCpo("MD4", M->MD5_AMBDES)',;
				X3_USADO_EMUSO,;
				'',;
				'MD4',;
				0,;
				'şÀ',;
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
				STR0037,;//"INCLUI"
				'',;
				'',;
				'',;
				''})
EndIf

If SX3->(DbSeek(PadR("MD5_ENABLE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MD5',;
				cOrdem,;
				'MD5_ENABLE',;
				'L',;
				1,;
				0,;
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				STR0041,;//'Habilitado'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

	                
SX3->(DbSetOrder(1))
SX3->(DbSeek("MD6"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD6"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
	  
If SX3->(DbSeek(PadR("MD6_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 				 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_TRANS',;
				'C',;
				10,;
				0,;
				STR0057,;//Transacao
				STR0057,;//Transacao
				STR0057,;//Transacao
				STR0057,;//Transacao
				STR0057,;//Transacao
				STR0057,;//Transacao
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf

If SX3->(DbSeek(PadR("MD6_REG",Len(SX3->X3_CAMPO))))	  
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_REG',;
				'C',;
				6,;
				0,;
				STR0058,;//"Registro"
				STR0058,;//"Registro"
				STR0058,;//"Registro"
				STR0058,;//"Registro"
				STR0058,;//"Registro"
				STR0058,;//"Registro"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
	  
If SX3->(DbSeek(PadR("MD6_SEQ",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_SEQ',;
				'C',;
				3,;
				0,;
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
	  
If SX3->(DbSeek(PadR("MD6_TPCPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_TPCPO',;
				'C',;
				1,;
				0,;
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_NOME",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_NOME',;
				'C',;
				12,;
				0,;
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0062,;//'Tabela / Campo'
				STR0062,;//'Tabela / Campo'
				STR0062,;//'Tabela / Campo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
	  
If SX3->(DbSeek(PadR("MD6_VALOR",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_VALOR',;
				'C',;
				254,;
				0,;
				STR0063,;//"Conteudo"
				STR0063,;//"Conteudo"
				STR0063,;//"Conteudo"
				STR0063,;//"Conteudo"
				STR0063,;//"Conteudo"
				STR0063,;//"Conteudo"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
	  
If SX3->(DbSeek(PadR("MD6_TIPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_TIPO',;
				'C',;
				6,;
				0,;
				STR0064,;//"Tipo"
				STR0064,;//"Tipo"
				STR0064,;//"Tipo"
				STR0064,;//"Tipo"
				STR0064,;//"Tipo"
				STR0064,;//"Tipo"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
	  
If SX3->(DbSeek(PadR("MD6_ORIGEM",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_ORIGEM',;
				'C',;
				3,;
				0,;
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf

If SX3->(DbSeek(PadR("MD6_SERVWB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_SERVWB',;
				'C',;
				10,;
				0,;
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_MODULO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_MODULO',;
				'C',;
				8,;
				0,;
				STR0065,;//Modulo
				STR0065,;//Modulo
				STR0065,;//Modulo
				STR0065,;//Modulo
				STR0065,;//Modulo
				STR0065,;//Modulo
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_STATUS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_STATUS',;
				'C',;
				1,;
				0,;
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0067,;//"Situacao Transacao"
				STR0067,;//"Situacao Transacao"
				STR0067,;//"Situacao Transacao"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_SITPRO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_SITPRO',;
				'C',;
				1,;
				0,;
				STR0068,;//"Sit. Proced."
				STR0068,;//"Sit. Proced."
				STR0068,;//"Sit. Proced."
				STR0069,;//"Sit. Procedimento"
				STR0069,;//"Sit. Procedimento"
				STR0069,;//"Sit. Procedimento"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_PROCES',;
				'C',;
				3,;
				0,;
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_DATA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_DATA',;
				'D',;
				8,;
				0,;
				STR0071,;//'Data'
				STR0071,;//'Data'
				STR0071,;//'Data'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_TRCNT",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_TRCNT',;
				'C',;
				10,;
				0,;
				STR0072,;//'Total Reg'
				STR0072,;//'Total Reg'
				STR0072,;//'Total Reg'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	  
If SX3->(DbSeek(PadR("MD6_PACOTE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD6',;
				cOrdem,;
				'MD6_PACOTE',;
				'C',;
				3,;
				0,;
				STR0073,;//'Pacote'
				STR0073,;//'Pacote'
				STR0073,;//'Pacote'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
	              
SX3->(DbSetOrder(1))
SX3->(DbSeek("MD7"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD7"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
	  
If SX3->(DbSeek(PadR("MD7_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD7_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD7_DEST",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_DEST',;
				'C',;
				3,;
				0,;
				STR0075,;//'Amb.Destino'
				STR0075,;//'Amb.Destino'
				STR0075,;//'Amb.Destino'
				STR0075,;//'Amb.Destino'
				STR0075,;//'Amb.Destino'
				STR0075,;//'Amb.Destino'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})	 
EndIf
				
If SX3->(DbSeek(PadR("MD7_STATUS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_STATUS',;
				'C',;
				1,;
				0,;
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD7_TRCNT",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_TRCNT',;
				'C',;
				10,;
				0,;
				STR0077,;//'Total Reg'
				STR0077,;//'Total Reg'
				STR0077,;//'Total Reg'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD7_ULTPAC",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 	 
	Aadd(aSX3,{;
				'MD7',;
				cOrdem,;
				'MD7_ULTPAC',;
				'C',;
				3,;
				0,;
				STR0078,;//'Ultimo Pac'
				STR0078,;//'Ultimo Pac'
				STR0078,;//'Ultimo Pac'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MD8"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD8"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
				
If SX3->(DbSeek(PadR("MD8_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 	
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_REG",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_REG',;
				'C',;
				6,;
				0,;
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_SEQ",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_SEQ',;
				'C',;
				3,;
				0,;
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_TPCPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_TPCPO',;
				'C',;
				1,;
				0,;
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_NOME",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_NOME',;
				'C',;
				12,;
				0,;
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_VALOR",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_VALOR',;
				'C',;
				254,;
				0,;
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_TIPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_TIPO',;
				'C',;
				6,;
				0,;
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD8_ORIGEM",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_ORIGEM',;
				'C',;
				3,;
				0,;
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				STR0051,;//'Amb. Origem'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_SERVWB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_SERVWB',;
				'C',;
				10,;
				0,;
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_MODULO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_MODULO',;
				'C',;
				8,;
				0,;
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_STATUS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_STATUS',;
				'C',;
				1,;
				0,;
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_SITPRO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_SITPRO',;
				'C',;
				1,;
				0,;
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_PROCES',;
				'C',;
				3,;
				0,;
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD8_DATA",Len(SX3->X3_CAMPO))))				
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_DATA',;
				'D',;
				8,;
				0,;
				STR0071,;//'Data'
				STR0071,;//'Data'
				STR0071,;//'Data'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_TRCNT",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_TRCNT',;
				'C',;
				10,;
				0,;
				STR0072,;//'Total Reg'
				STR0072,;//'Total Reg'
				STR0072,;//'Total Reg'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_PACOTE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_PACOTE',;
				'C',;
				3,;
				0,;
				STR0073,;//'Pacote'
				STR0073,;//'Pacote'
				STR0073,;//'Pacote'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD8_TRORI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MD8',;
				cOrdem,;
				'MD8_TRORI',;
				'C',;
				10,;
				0,;
				STR0080,;//'Trans Ori'
				STR0080,;//'Trans Ori'
				STR0080,;//'Trans Ori'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MD9"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MD9"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
				                              
If SX3->(DbSeek(PadR("MD9_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_REG",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_REG',;
				'C',;
				6,;
				0,;
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_SEQ",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_SEQ',;
				'C',;
				3,;
				0,;
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_TPCPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_TPCPO',;
				'C',;
				1,;
				0,;
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_NOME",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_NOME',;
				'C',;
				12,;
				0,;
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_VALOR",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_VALOR',;
				'C',;
				254,;
				0,;
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_TIPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_TIPO',;
				'C',;
				6,;
				0,;
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_ORIGEM",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_ORIGEM',;
				'C',;
				3,;
				0,;
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				STR0051,;//'Amb.Origem'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MD9_SERVWB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_SERVWB',;
				'C',;
				10,;
				0,;
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_MODULO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_MODULO',;
				'C',;
				8,;
				0,;
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

If SX3->(DbSeek(PadR("MD9_STATUS",Len(SX3->X3_CAMPO))))				
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_STATUS',;
				'C',;
				1,;
				0,;
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_SITPRO",Len(SX3->X3_CAMPO))))				
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_SITPRO',;
				'C',;
				1,;
				0,;
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_PROCES',;
				'C',;
				3,;
				0,;
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MD9_DATA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MD9',;
				cOrdem,;
				'MD9_DATA',;
				'D',;
				8,;
				0,;
				STR0071,;//'Data'
				STR0071,;//'Data'
				STR0071,;//'Data'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MDA"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDA"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  

If SX3->(DbSeek(PadR("MDA_FILIAL",Len(SX3->X3_CAMPO))))			
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MDA',;
				cOrdem,;
				'MDA_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDA_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 
	Aadd(aSX3,{;
				'MDA',;
				cOrdem,;
				'MDA_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDA_DEST",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 
	Aadd(aSX3,{;
				'MDA',;
				cOrdem,;
				'MDA_DEST',;
				'C',;
				3,;
				0,;
				STR0075,;//'Amb. Destino'
				STR0075,;//'Amb. Destino'
				STR0075,;//'Amb. Destino'
				STR0075,;//'Amb. Destino'
				STR0075,;//'Amb. Destino'
				STR0075,;//'Amb. Destino'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDA_STATUS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 
	Aadd(aSX3,{;
				'MDA',;
				cOrdem,;
				'MDA_STATUS',;
				'C',;
				1,;
				0,;
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				STR0076,;//'Status'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf                                          

SX3->(DbSetOrder(1))
SX3->(DbSeek("MDB"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDB"
	cOrdem  := Soma1(SX3->X3_ORDEM)
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  
				
If SX3->(DbSeek(PadR("MDB_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_REG",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_REG',;
				'C',;
				6,;
				0,;
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				STR0058,;//'Registro'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_SEQ",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_SEQ',;
				'C',;
				3,;
				0,;
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				STR0059,;//'Sequencia'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_TPCPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_TPCPO',;
				'C',;
				1,;
				0,;
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				STR0060,;//'Tipo Campo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_NOME",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_NOME',;
				'C',;
				12,;
				0,;
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				STR0061,;//'Nome'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_VALOR",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_VALOR',;
				'C',;
				254,;
				0,;
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				STR0079,;//'Valor'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_TIPO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_TIPO',;
				'C',;
				6,;
				0,;
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				STR0064,;//'Tipo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
				
If SX3->(DbSeek(PadR("MDB_ORIGEM",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_ORIGEM',;
				'C',;
				3,;
				0,;
				STR0081,;//'Origem'
				STR0081,;//'Origem'
				STR0081,;//'Origem'
				STR0081,;//'Origem'
				STR0081,;//'Origem'
				STR0081,;//'Origem'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_SERVWB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_SERVWB',;
				'C',;
				10,;
				0,;
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				STR0043,;//'Servico Web'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'U',;
				'N',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_MODULO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_MODULO',;
				'C',;
				8,;
				0,;
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				STR0065,;//'Modulo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'U',;
				'N',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_STATUS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_STATUS',;
				'C',;
				1,;
				0,;
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				STR0066,;//'Sit. Trans.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_SITPRO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_SITPRO',;
				'C',;
				1,;
				0,;
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				STR0068,;//'Sit. Proced.'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_PROCES",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_PROCES',;
				'C',;
				3,;
				0,;
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				STR0070,;//'Processo'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDB_DATA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDB',;
				cOrdem,;
				'MDB_DATA',;
				'D',;
				8,;
				0,;
				STR0071,;//Data'
				STR0071,;//Data'
				STR0071,;//Data'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				                               
SX3->(DbSetOrder(1))
SX3->(DbSeek("MDC"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDC"
	cOrdem  := Soma1(SX3->X3_ORDEM)   
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  			
				
If SX3->(DbSeek(PadR("MDC_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
				'MDC',;
				cOrdem,;
				'MDC_FILIAL',;
				'C',;
				2,;
				0,;
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0091,;//"Filial"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				STR0092,;//"Filial do Sistema"
				'@!',;
				'',;
				X3_USADO_NAOUSADO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDC_TRANS",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 
	Aadd(aSX3,{;
				'MDC',;
				cOrdem,;
				'MDC_TRANS',;
				'C',;
				10,;
				0,;
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				STR0074,;//'Transacao'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDC_TPTAB",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 	 
	Aadd(aSX3,{;
				'MDC',;
				cOrdem,;
				'MDC_TPTAB',;
				'C',;
				2,;
				0,;
				STR0082,;//"Tipo Tabela"
				STR0082,;//"Tipo Tabela"
				STR0082,;//"Tipo Tabela"
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDC_DESC",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 			 	 	 	 	 
	Aadd(aSX3,{;
				'MDC',;
				cOrdem,;
				'MDC_DESC',;
				'C',;
				254,;
				0,;
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				STR0048,;//'Descricao'
				'',;
				'',;
				'',;
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("MDR"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "MDR"
	cOrdem  := Soma1(SX3->X3_ORDEM) 
Else
	cOrdem := "01"
EndIf 

SX3->(DbSetOrder(2))  

If SX3->(DbSeek(PadR("MDR_FILIAL",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	Aadd(aSX3,{;
			'MDR',;
			cOrdem,;
			'MDR_FILIAL',;
			'C',;
			2,;
			0,;
			STR0091,;//"Filial"
			STR0091,;//"Filial"
			STR0091,;//"Filial"
			STR0092,;//"Filial do Sistema"
			STR0092,;//"Filial do Sistema"
			STR0092,;//"Filial do Sistema"
			'@!',;
			'',;
			X3_USADO_NAOUSADO,;
			'',;
			'',;
			1,;
			'şÀ',;
			'',;
			'',;
			'S',;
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
EndIf

If SX3->(DbSeek(PadR("MDR_COD",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO WITH X3_USADO_NAOUSADO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_COD',;
				'C',;
				3,;
				0,;
				STR0098,;//"Codigo"
				STR0098,;//"Codigo"
				STR0098,;//"Codigo"
				STR0099,;//"Codigo da Rota"
				STR0099,;//"Codigo da Rota"
				STR0099,;//"Codigo da Rota"
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;//RELACAO
				'',;//F3
				0,; //NIVEL
				'şÀ',;//RESERV
				'',;//CHECK
				'',;//TRIGGER
				'S',;
				'S',;//BROWSE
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
EndIf
				
If SX3->(DbSeek(PadR("MDR_TABELA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_NAOUSADO
	MsUnLock()	
Else	
	cOrdem  := Soma1(cOrdem)
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_TABELA',;
				'C',;
				3,;
				0,;
				STR0100,;//"Tabela"
				STR0100,;//"Tabela"
				STR0100,;//"Tabela"
				STR0101,;//"Tabela que tera os registros excluidos"
				STR0101,;//"Tabela que tera os registros excluidos"
				STR0101,;//"Tabela que tera os registros excluidos"
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,; 
				'şÀ',;
				'',;
				'',;
				'S',;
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
EndIf
				
If SX3->(DbSeek(PadR("MDR_HABILI",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_HABILI',;
				'L',;
				1,;
				0,;
				STR0102,;//'Habilitado'
				STR0102,;//'Habilitado'
				STR0102,;//'Habilitado'
				STR0103,;//'Rota Habilitada'
				STR0103,;//'Rota Habilitada'
				STR0103,;//'Rota Habilitada'
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
				'S'})
EndIf
			
If SX3->(DbSeek(PadR("MDR_COND1",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_COND1',;
				'C',;
				200,;
				0,;
				STR0105,;//'Condicao 1'
				STR0105,;//'Condicao 1'
				STR0105,;//'Condicao 1'
				STR0105,;//'Condicao 1'
				STR0105,;//'Condicao 1'
				STR0105,;//'Condicao 1'
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
EndIf
	
If SX3->(DbSeek(PadR("MDR_COND2",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_COND2',;
				'C',;
				200,;
				0,;
				STR0106,;//'Condicao 2'
				STR0106,;//'Condicao 2'
				STR0106,;//'Condicao 2'
				STR0106,;//'Condicao 2'
				STR0106,;//'Condicao 2'
				STR0106,;//'Condicao 2'
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
EndIf

If SX3->(DbSeek(PadR("MDR_COND3",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_COND3',;
				'C',;
				200,;
				0,;
				STR0107,;//'Condicao 3'
				STR0107,;//'Condicao 3'
				STR0107,;//'Condicao 3'
				STR0107,;//'Condicao 3'
				STR0107,;//'Condicao 3'
				STR0107,;//'Condicao 3'
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
EndIf

If SX3->(DbSeek(PadR("MDR_HORA",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_HORA',;
				'C',;
				5,;
				0,;
				STR0114,;//'Horario'
				STR0114,;//'Horario'
				STR0114,;//'Horario'
				STR0113,;//'Horario de Execução'
				STR0113,;//'Horario de Execução'
				STR0113,;//'Horario de Execução'
				'99:99',;
				'AtVldHora(M->MDR_HORA,.T.) .AND. (Val(Substr(M->MDR_HORA,1,2))< 24)',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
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
EndIf

If SX3->(DbSeek(PadR("MDR_ULTEXE",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_ULTEXE',;
				'C',;
				18,;
				0,;
				STR0112,;//'última Exec.'
				STR0112,;//'última Exec.'
				STR0112,;//'última Exec.'
				STR0112,;//'última Exec.'
				STR0112,;//'última Exec.'
				STR0112,;//'última Exec.'
				'@!',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
				'N',;
				'V',;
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

EndIf

If SX3->(DbSeek(PadR("MDR_MODO",Len(SX3->X3_CAMPO))))
	RecLock("SX3",.F.)
	REPLACE SX3->X3_USADO	WITH X3_USADO_EMUSO
	MsUnLock()
Else	
	cOrdem  := Soma1(cOrdem)   	 	 	 	 	 	 	 	 		 
	Aadd(aSX3,{;
				'MDR',;
				cOrdem,;
				'MDR_MODO',;
				'C',;
				1,;
				0,;
				STR0115,;//'Modo Exec.'
				STR0115,;//'Modo Exec.'
				STR0115,;//'Modo Exec.'
				STR0116,;//'Modo de Execução'
				STR0116,;//'Modo de Execução'
				STR0116,;//'Modo de Execução'
				'@!',;
				'PERTENCE("J,M,T")',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				0,;
				'şÀ',;
				'',;
				'',;
				'S',;
				'N',;
				'A',;
				'R',;
				'€',;
				'',;
				'J=JOB;M=MANUAL;T=JOB E MANUAL',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				'',;
				''})

EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtendo a Proxima Ordem disponivel na tabela  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->(DbSetOrder(1))
SX3->(DbSeek("SL4"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SL4"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf  

SX3->(DbSetOrder(2))  

If !(SX3->(DbSeek(PadR("L4_ITEM",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'SL4',;
				cOrdem,;
				'L4_ITEM',;
				'C',;
				2,;
				0,;
				STR0093,;//"Numero do Lanc."
				STR0093,;//"Numero do Lanc."
				STR0093,;//"Numero do Lanc."
				'',;
				'',;
				'',;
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
EndIf

SX3->(DbSetOrder(1))
SX3->(DbSeek("SLG"+"Z",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLG"
	cOrdem  := Soma1(SX3->X3_ORDEM)
EndIf 

SX3->(DbSetOrder(2))  
				                              				                              
If !(SX3->(DbSeek(PadR("LG_WSSRVMT",Len(SX3->X3_CAMPO)))))
	Aadd(aSX3,{;
				'SLG',;
				cOrdem,;
				'LG_WSSRVMT',;
				'C',;
				20,;
				0,;
				STR0108,;//"IP WebService"
				STR0108,;//"IP WebService"
				STR0108,;//"IP WebService"
				STR0109,;//"IP:Porta do WebService"
				STR0109,;//"IP:Porta do WebService"
				STR0109,;//"IP:Porta do WebService"
				'',;
				'',;
				X3_USADO_EMUSO,;
				'',;
				'',;
				1,;
				'şÀ',;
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
			IncProc(STR0083) //"Atualizando Dicionario de Dados..."
		Endif
	EndIf
Next i

If lSX3
	cTexto := STR0084 +cAlias+CHR(13)+CHR(10)//"Foram alteradas as estruturas das seguintes tabelas : "
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuSIX    ³ Autor ³Microsiga S/A          ³ Data ³16/04/2008³±±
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
			'MD1',;
			'1',;
			'MD1_FILIAL+MD1_CODIGO',;
			'Cod Processo',;
			'Cod Processo',;
			'Cod Processo',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD2',;
			'1',;
			'MD2_FILIAL+MD2_PROCES+MD2_TABELA',;
			'Cod.Processo+Tabela',;
			'Cod.Processo+Tabela',;
			'Cod.Processo+Tabela',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD3',;
			'1',;
			'MD3_FILIAL+MD3_CODAMB+MD3_TIPO',;
			'Cod.Ambiente+Tipo WS',;
			'Cod.Ambiente+Tipo WS',;
			'Cod.Ambiente+Tipo WS',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD4',;
			'1',;
			'MD4_FILIAL+MD4_CODIGO',;
			'Cod.Ambiente',;
			'Cod.Ambiente',;
			'Cod.Ambiente',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD5',;
			'1',;
			'MD5_FILIAL+MD5_AMBORI+MD5_PROCES+MD5_AMBDES',;
			'Amb. Origem+Proc.Replica+Amb.Destino',;
			'Amb. Origem+Proc.Replica+Amb.Destino',;
			'Amb. Origem+Proc.Replica+Amb.Destino',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD5',;
			'2',;
			'MD5_FILIAL+MD5_PROCES',;
			'Proc.Replica',;
			'Proc.Replica',;
			'Proc.Replica',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD5',;
			'3',;
			'MD5_FILIAL+MD5_AMBDES+MD5_PROCES+MD5_AMBORI',;
			'Amb.Destino+Proc.Replica+Amb. Origem',;
			'Amb.Destino+Proc.Replica+Amb. Origem',;
			'Amb.Destino+Proc.Replica+Amb. Origem',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD6',;
			'1',;
			'MD6_FILIAL+MD6_TRANS+MD6_REG+MD6_SEQ',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD6',;
			'2',;
			'MD6_FILIAL+MD6_TRANS+MD6_PACOTE+MD6_REG+MD6_SEQ',;
			'Transacao+Pacote+Registro+Sequencia',;
			'Transacao+Pacote+Registro+Sequencia',;
			'Transacao+Pacote+Registro+Sequencia',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD7',;
			'1',;
			'MD7_FILIAL+MD7_TRANS+MD7_DEST',;
			'Transacao+Amb.Destino',;
			'Transacao+Amb.Destino',;
			'Transacao+Amb.Destino',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD7',;
			'2',;
			'MD7_FILIAL+MD7_STATUS+MD7_TRANS+MD7_DEST',;
			'Status+Transacao+Amb.Destino',;
			'Status+Transacao+Amb.Destino',;
			'Status+Transacao+Amb.Destino',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD7',;
			'3',;
			'MD7_FILIAL+MD7_STATUS+MD7_DEST',;
			'Status+Amb.Destino',;
			'Status+Amb.Destino',;
			'Status+Amb.Destino',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD8',;
			'1',;
			'MD8_FILIAL+MD8_TRANS+MD8_REG+MD8_SEQ',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD8',;
			'2',;
			'MD8_FILIAL+MD8_ORIGEM+MD8_TRORI+MD8_PACOTE',;
			'Amb.Origem+Trans.Orig+Pacote',;
			'Amb.Origem+Trans.Orig+Pacote',;
			'Amb.Origem+Trans.Orig+Pacote',;
			'S',;
			'',;
			'',;
			'S'})

Aadd(aSIX,{;
			'MD8',;
			'3',;
			'MD8_FILIAL+MD8_TRANS+MD8_PROCES+MD8_STATUS+MD8_ORIGEM',;
			'Transacao+Processo+Status+Origem',;
			'Transacao+Processo+Status+Origem',;
			'Transacao+Processo+Status+Origem',;
			'S',;
			'',;
			'',;
			'S'})

Aadd(aSIX,{;
			'MD8',;
			'4',;
			'MD8_FILIAL+MD8_STATUS+MD8_TRANS+MD8_REG+MD8_SEQ',;
			'Status+Transacao+Registro+Sequencia',;
			'Status+Transacao+Registro+Sequencia',;
			'Status+Transacao+Registro+Sequencia',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MD9',;
			'1',;
			'MD9_FILIAL+MD9_TRANS+MD9_REG+MD9_SEQ',;
			'Transacao+Registro+Registro',;
			'Transacao+Registro+Registro',;
			'Transacao+Registro+Registro',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MDA',;
			'1',;
			'MDA_FILIAL+MDA_TRANS+MDA_DEST',;
			'Transacao+Amb. Destino',;
			'Transacao+Amb. Destino',;
			'Transacao+Amb. Destino',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MDB',;
			'1',;
			'MDB_FILIAL+MDB_TRANS+MDB_REG+MDB_SEQ',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'Transacao+Registro+Sequencia',;
			'S',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MDC',;
			'1',;
			'MDC_FILIAL+MDC_TRANS+MDC_TPTAB',;
			'Transacao+Tipo Tabela',;
			'Transacao+Tipo Tabela',;
			'Transacao+Tipo Tabela',;
			'U',;
			'',;
			'',;
			'S'})
 
Aadd(aSIX,{;
			'MDC',;
			'2',;
			'MDC_FILIAL+MDC_TPTAB',;
			'Tipo Tabela',;
			'Tipo Tabela',;
			'Tipo Tabela',;
			'U',;
			'',;
			'',;
			'S'})

Aadd(aSIX,{;
			'MDR',;
			'1',;
			'MDR_FILIAL+MDR_COD',;
			'Codigo da Rota',;
			'Codigo da Rota',;
			'Codigo da Rota',;
			'U',;
			'',;
			'',;
			'S'})

Aadd(aSIX,{;
			'MDR',;
			'2',;
			'MDR_FILIAL+MDR_TABELA',;
			'Tabela de limpeza',;
			'Tabela de limpeza',;
			'Tabela de limpeza',;
			'U',;
			'',;
			'',;
			'S'})

//------------------------------------------------------------------------------------------------------------------

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera indice 7 da tabela SE5 para incluir um novo campo na chave ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Aadd(aSIX,{;
			'SE5',;
			'7',;
			'E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ+E5_RECPAG',;
			'Prefixo + Titulo + Parcela + TipoTitulo + Cli/For + Loja + Sequencia + Rec/Pag',;
			'Prefijo + Titulo + Cuota + TipoTitulo + Clien/Provee + Tienda + Secuencia + Recibe/Paga',;
			'Prefix + Bill + Installment + BillType + Cust./Sup. + Unit + Sequence + Receipt/Paym',;
			'S',;
			'XXX+XXX+XXX+05',;
			'',;
			'S'})      
			
Aadd(aSIX,{;
			'SE5',;
			'G' ,;
			'E5_FILIAL+E5_SITUA+E5_NATUREZ',;
			'Situacao Frt+Natureza',;
			'Situac.Frt+Modalidad' ,;
			'POS Status+Modalidad' ,;
			'S',;
			'' ,;
			'' ,;
			'S'})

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
    		#IFDEF Top
				If lDelInd
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				Endif	
			#ENDIF
		EndIf
		IncProc(STR0085)//"Atualizando Indices..."
	EndIf
Next i

If lSix
	cTexto += "Dicionário atualizado: "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComAtuSXB ³ Autor ³Microsiga S/A          ³ Data ³06/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX - Indices       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao COM                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ComAtuSXB()

Local cTexto	:= ""
Local cAlias	:= ""  
Local cTipo     := "3"                    
Local cSeq      := "01"
                                  
dbSelectArea("SXB")
dbSetOrder(1)
                    
cAlias		:= "SA1" + Space(3)

If SXB->(dbSeek(cAlias + cTipo + cSeq))
	RecLock('SXB', .F.)
	Replace SXB->XB_CONTEM With "#ma030IncTrn()"
	MsUnLock()
EndIf

cAlias		:= "CLI" + Space(3)

If SXB->(dbSeek(cAlias + cTipo + cSeq))
	RecLock('SXB', .F.)
	Replace SXB->XB_CONTEM With "#ma030IncTrn()"
	MsUnLock()
EndIf

cAlias		:= "SB1" + Space(3)

If SXB->(dbSeek(cAlias + cTipo + cSeq))
	RecLock('SXB', .F.)
	Replace SXB->XB_CONTEM With "#Lj110IncTrn()"
	MsUnLock()
EndIf

cAlias		:= "SF4" + Space(3)

If SXB->(dbSeek(cAlias + cTipo + cSeq))
	RecLock('SXB', .F.)
	Replace SXB->XB_CONTEM With "#ma080IncTrn()"
	MsUnLock()
EndIf

cTexto += STR0086 + CHR(13)+CHR(10)// "Consultas atualizadas  : SA1, CLI, SB1 e SF4"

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
	Aviso( STR0002, STR0087, { "Ok" }, 2 ) //"Atencao !","Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf                                 

Return( lOpen )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuSX6    ³Autor  ³ Vendas Cliente       ³ Data ³ 10/12/09 ³±±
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

AADD(aSx6,{'  ','MV_LJTMPAC','N',STR0088,'','','','','','','','','500','500','500','S','S'})//'Numero maximo de registros no pacote off-line'
AADD(aSx6,{'  ','MV_LJRPAUT','L',STR0117,'','',STR0118,'','','','','','.T.','.T.','.T.','S','S'})//'Determina se a replicacao dos dados para os demais"  "ambientes será automática"                  
AADD(aSx6,{'  ','MV_LJOFFLN','L',STR0119,'','','','','','','','','.T.','.T.','.T.','S','S'})//Determina se o ambiente esta trabalhando Off Line
AADD(aSx6,{'  ','MV_LJIMAUT','L',STR0120,'','',STR0121,'','','','','','.T.','.T.','.T.','S','S'})//Determina se a importacao dos dados vai ser //automática.
AADD(aSx6,{'  ','MV_LJRPAUT','L',STR0122,'','',STR0123,'','','','','','.T.','.T.','.T.','S','S'})//Determina se a replicacao dos dados para os demais //ambientes sera automática.
AADD(aSx6,{'  ','MV_LJAMBIE','C',STR0124,'','',STR0125,'','','','','','','','','S','S'})//Determina o codigo de cada ambiente, nao pode se //repetir para a mesma empresa e mesma filial.
AADD(aSx6,{'  ','MV_LJCTINT','C',STR0126,'','',STR0127,'','','','','','','','','S','S'})//Dertermina a conta do destinatario para envio de //email quando ocorrer nao conformidade no proces.
AADD(aSx6,{'  ','MV_RELSERV','C',STR0128,'','',STR0129,'','','','','','','','','S','S'})//Nome do Servidor de Envio de E-mail utilizado nos //relatórios.
AADD(aSx6,{'  ','MV_RELACNT','C',STR0130,'','',STR0129,'','','','','','','','','S','S'})//Conta a ser utilizada no envio de E-Mail para os  //relatórios.
AADD(aSx6,{'  ','MV_RELPSW' ,'C',STR0131,'','','','','','','','','','','','S','S'})//Senha da Conta de E-Mail para envio de relatórios
AADD(aSx6,{'  ','MV_LJDAVEC','L',STR0133,'','','','','','','','','.F.','.F.','.F.','S','S'})//Determina a impressão de DAV no ECF
AADD(aSx6,{'  ','MV_LJPAFEC','L',STR0134,'','','','','','','','','.F.','.F.','.F.','S','S'})//Habilita PAF-ECF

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
			IncProc(STR0089) //"Atualizando Parametros..."
		EndIf
	EndIf
Next i

If lSX6
	cTexto := STR0090 +cAlias+CHR(13)+CHR(10)//'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '
EndIf

Return cTexto

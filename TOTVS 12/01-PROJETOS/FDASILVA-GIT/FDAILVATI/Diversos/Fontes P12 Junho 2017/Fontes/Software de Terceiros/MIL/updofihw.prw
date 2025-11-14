// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 1      º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"		// o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"	// nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"			// deixa alterar a ordem
#DEFINE X3_RES	"€€"			// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³Updofihw  ³ Autor ³ Luis  Delorme         ³ Data ³ 30.04.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC / INT ³  MIT 00008 - Criação da Base (SX3,SX2,SIX,SX7,SXB)         ³±±
±±³Descricao ³  DEF - Demonstrativo Economico Financeiro                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³                                                            ³±±
±±³Descricao ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDOFIHW()
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil

PRIVATE cMessage
PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}
PRIVATE oMainWnd 
PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo("Deseja efetuar a atualização do Dicionário V.2012? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionários e da Base de Dados antes da atualização para eventuais falhas de atualização !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualização do Dicionário V.2012"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) ,If(lOpen,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIProc(lEnd,lOpen)
Local cTexto    := ''
Local cFile     :=""
Local cMask     := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo   := "DM"
Local nRecno    := 0
Local nI        := 0
Local aRecnoSM0 := {}     
Local nX		:= 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

If MyOpenSm0Ex()
	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		Aadd(aRecnoSM0,SM0->(RECNO()))
		dbSkip()
	EndDo
		
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI
	         
	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)
			ProcRegua(8)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Arquivos...")
			cTexto += OFIAtuSX2()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
			cTexto += OFIAtuSX3()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += OFIAtuSIX()			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Gatilhos...")
		    cTexto += OFIAtuSX7()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...") //
		    cTexto += OFIAtuSXB()				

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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSIX()
Local cTexto    := ''
Local lSix      := .F.
Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}
Local nOld      := 0
Local nI         := 0
Local nJ         := 0
Local cAlias    := ''
Local lDelInd   := .F.
Local cDelInd   := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

Aadd(aSIX,{'VD7','1','VD7_FILIAL+VD7_CODDEF','Cod.DEF','Cod.DEF','Cod.DEF','S','','','S'})
Aadd(aSIX,{'VD8','1','VD8_FILIAL+VD8_CODDEF+VD8_CODEMP+VD8_CODFIL','Cod.DEF+Empresa+Filial DEF','Cod.DEF+Empresa+Filial DEF','Cod.DEF+Empresa+Filial DEF','S','','','S'})
Aadd(aSIX,{'VD9','1','VD9_FILIAL+VD9_CODDEF+VD9_CODCON','Cod.DEF+Conta','Cod.DEF+Conta','Cod.DEF+Conta','S','','','S'})
Aadd(aSIX,{'VD9','2','VD9_FILIAL+VD9_CODDEF+VD9_CPODEF','Cod.DEF+Conta DEF','Cod.DEF+Conta DEF','Cod.DEF+Conta DEF','S','','','S'})
Aadd(aSIX,{'VDA','1','VDA_FILIAL+VDA_CODDEF+VDA_CODCON+VDA_CODEMP+VDA_CODFIL','Cod.DEF+Conta+Empresa+Filial DEF','Cod.DEF+Conta+Empresa+Filial DEF','Cod.DEF+Conta+Filial DEF','S','','','S'})
Aadd(aSIX,{'VDB','1','VDB_FILIAL+VDB_CODDEF+DTOS(VDB_DATA)','Cod.DEF+Data','Cod.DEF+Data','Cod.DEF+Data','S','','','S'})
Aadd(aSIX,{'VDC','1','VDC_FILIAL+VDC_CODDEF+DTOS(VDC_DATA)+VDC_CODCON','Cod.DEF+Data+Conta','Cod.DEF+Data+Conta','Cod.DEF+Data+Conta','S','','','S'})
Aadd(aSIX,{'VDE','1','VDE_FILIAL+VDE_CODDEF+VDE_CODCON+VDE_CCTERP','Cod.DEF+Conta+CCTERP','Cod.DEF+Conta+CCTERP','Cod.DEF+Conta+CCTERP','S','','','S'})

If Len(aSIX) == 0
	Return ""
Endif
 
ProcRegua(Len(aSIX))  

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	
For nI := 1 To Len(aSIX)
	If !Empty(aSIX[nI,1])
		If MsSeek(aSIX[nI,1]+aSIX[nI,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[nI,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[nI,1]+aSIX[nI,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If "["+UPPER(AllTrim(CHAVE))+"]" != "["+UPPER(Alltrim(aSIX[nI,3]))+"]"
			aAdd(aArqUpd,aSIX[nI,1])
			lSix := .T.
			If !(aSIX[nI,1]$cAlias)
				cAlias += aSIX[nI,1]+"/"
			EndIf
			For nJ:=1 To Len(aSIX[nI])
				If FieldPos(aEstrut[nJ])>0
					FieldPut(FieldPos(aEstrut[nJ]),aSIX[nI,nJ])
				EndIf
			Next nJ
			dbCommit()        
			MsUnLock()
			cTexto  += (aSix[nI][1] + " - " + aSix[nI][3] + Chr(13) + Chr(10))
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[nI,1]) + "|" + RetSqlName(aSix[nI,1]) + aSix[nI,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[nI,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Atualizando índices...")
	EndIf
Next i

If lSix
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

If !Empty(cDelInd)
	cTexto += "Apague os indices das tabelas: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto
/*    
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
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
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cNome := cEmpAnt+"0"

Aadd(aSX2,{'VD7','\DATA\','VD7020','Cabeçalho do DEF','Cabeçalho do DEF','Cabeçalho do DEF',' ','C','C','C',0,' ','VD7_FILIAL+VD7_CODDEF','S',14,'N'})
Aadd(aSX2,{'VD8','\DATA\','VD8020','Filial DEF','Filial DEF','Filial DEF',' ','C','C','C',0,' ','VD8_FILIAL+VD8_CODDEF+VD8_CODEMP+VD8_CODFIL','S',14,'N'})
Aadd(aSX2,{'VD9','\DATA\','VD9020','Conta do DEF','Conta do DEF','Conta do DEF',' ','C','C','C',0,' ','VD9_FILIAL+VD9_CODDEF+VD9_CODCON','S',14,'N'})
Aadd(aSX2,{'VDA','\DATA\','VDA020','Filial Conta DEF','Filial Conta DEF','Filial Conta DEF',' ','C','C','C',0,' ','VDA_FILIAL+VDA_CODDEF+VDA_CODCON+VDA_CODEMP+VDA_CODFIL','S',14,'N'})
Aadd(aSX2,{'VDB','\DATA\','VDB020','Histórico DEF','Histórico DEF','Histórico DEF',' ','E','E','E',0,' ','VDB_FILIAL+VDB_CODDEF+VDB_DATA','S',14,'N'})
Aadd(aSX2,{'VDC','\DATA\','VDC020','Histórico Conta DEF','Histórico Conta DEF','Histórico Conta DEF',' ','E','E','E',0,' ','VDC_FILIAL+VDC_CODDEF+VDC_CODCON+VDC_DATA','S',14,'N'})
Aadd(aSX2,{'VDE','\DATA\','VDE020','Grupos de Contas DEF','Grupos de Contas DEF','Grupos de Contas DEF',' ','C','C','C',0,' ','VDE_FILIAL+VDE_CODDEF+VDE_CODCON+VDE_CCTERP','S',14,'N'})

If Len(aSX2) == 0
	Return ""
Endif

ProcRegua(Len(aSX2))

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])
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
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX3()
Local aSX3    := {}
Local aHelpPor:= {}
Local aHelpEng:= {}
Local aHelpSpa:= {}
Local j       := 0
Local lSX3	  := .F.
Local cTexto  := ''
Local cAlias  := ''
Local ni      := 0

aHelpPor:= {}
aHelpEng:= {}
aHelpSpa:= {}

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help

//	Aadd(aSX3,{'XXX','01','XXX_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
//	aHelpPor :=	{"Informe aqui a Filial."}
//	aHelpSpa :=	{"Informe aqui a Filial."}
//	aHelpEng :=	{"Informe aqui a Filial "}
//	PutHelp("PXXX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

nTamEmp := FWSizeFilial()

Aadd(aSX3,{'VD7','01','VD7_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVD7_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD7','02','VD7_CODDEF','C',6,0,'Código','Código','Código','Código','Código','Código','@!','ExistChav("VD7",M->VD7_CODDEF,1)',X3_USADO_EMUSO,'If(Inclui,GetSXENum("VD7","VD7_CODDEF"),VD7->VD7_CODDEF)',,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código do DEF"}
aHelpSpa :=	{"Digite o código do DEF"}
aHelpEng :=	{"Digite o código do DEF"}
PutHelp("PVD7_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD7','03','VD7_DESDEF','C',50,0,'Descrição','Descrição','Descrição','Descrição','Descrição','Descrição','@!','NaoVazio()',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite a descrição do DEF"}
aHelpSpa :=	{"Digite a descrição do DEF"}
aHelpEng :=	{"Digite a descrição do DEF"}
PutHelp("PVD7_DESDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD7','04','VD7_FREQUE','C',1,0,'Frequência','Frequência','Frequência','Frequência','Frequência','Frequência','@!','Pertence("123")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'1=Mensal;2=Bimestral;3=Trimestral','1=Mensal;2=Bimestral;3=Trimestral','1=Mensal;2=Bimestral;3=Trimestral',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Frequencia de Envio"}
aHelpSpa :=	{"Frequencia de Envio"}
aHelpEng :=	{"Frequencia de Envio"}
PutHelp("PVD7_FREQUE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD7','05','VD7_ATIVO','C',1,0,'Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Preencha se o DEF está ativo."}
aHelpSpa :=	{"Preencha se o DEF está ativo."}
aHelpEng :=	{"Preencha se o DEF está ativo."}
PutHelp("PVD7_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','01','VD8_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVD8_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','02','VD8_ATIVO','C',1,0,'Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Preencha se o DEF está ativo."}
aHelpSpa :=	{"Preencha se o DEF está ativo."}
aHelpEng :=	{"Preencha se o DEF está ativo."}
PutHelp("PVD8_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VD8','03','VD8_CODEMP','C',2,0,'Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','@!',' ',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,'S',,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código da", "empresa."}
aHelpSpa :=	{"Digite o código da", "empresa."}
aHelpEng :=	{"Digite o código da", "empresa."}
PutHelp("PVD8_CODEMP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','04','VD8_CODFIL','C',nTamEmp,0,'Filial DEF','Filial DEF','Filial DEF','Filial DEF','Filial DEF','Filial DEF','@!',' ',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,'S',,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código da", "filial."}
aHelpSpa :=	{"Digite o código da", "filial."}
aHelpEng :=	{"Digite o código da", "filial."}
PutHelp("PVD8_CODFIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','05','VD8_DESFIL','C',15,0,'Nome','Nome','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,' ',,1,X3_RESER,,,,'S','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Descrição da Filial"}
aHelpSpa :=	{"Descrição da Filial"}
aHelpEng :=	{"Descrição da Filial"}
PutHelp("PVD8_DESFIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','06','VD8_CODDEF','C',6,0,'Código','Código','Código','Código','Código','Código','@!','ExistCpo("VD7",M->VD8_CODDEF,1)',X3_USADO_EMUSO,,'VD7',1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código do DEF"}
aHelpSpa := {"Digite o código do DEF"}
aHelpEng := {"Digite o código do DEF"}
PutHelp("PVD8_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD8','07','VD8_FUNGER','C',10,0,'Fun.Geração','Fun.Geração','Fun.Geração','Fun.Geração','Fun.Geração','Fun.Geração','@!','!Empty(M->VD8_FUNGER).or.M->VD8_ATIVO=="0"',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o nome da função","de geração do DEF."}
aHelpSpa := {"Digite o nome da função","de geração do DEF."}
aHelpEng := {"Digite o nome da função","de geração do DEF."}
PutHelp("PVD8_FUNGER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','01','VD9_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVD9_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','02','VD9_CODCON','C',6,0,'Id.Conta','Id.Conta','Id.Conta','Id.Conta','Id.Conta','Id.Conta','@!','ExistChav("VD9",M->VD9_CODDEF+M->VD9_CODCON,1)',X3_USADO_EMUSO,'If(Inclui,GetSXENum("VD7","VD7_CODDEF"),VD7->VD7_CODDEF)',,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,'Empty(M->VD9_CODCON)',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Identificador","da conta"}
aHelpSpa :=	{"Identificador","da conta"}
aHelpEng :=	{"Identificador","da conta"}
PutHelp("PVD9_CODCON",aHelpPor,aHelpEng,aHelpSpa,.T.)


Aadd(aSX3,{'VD9','03','VD9_CODDEF','C',6,0,'Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','@!','ExistCpo("VD7",M->VD9_CODDEF,1).and.OA051VLDE()',X3_USADO_EMUSO,,'VD7',1,X3_OBRIGATR,,'S',,'S','A','R','S',,,,,,'Empty(M->VD9_CODDEF)',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código do DEF"}
aHelpSpa :=	{"Digite o código do DEF"}
aHelpEng :=	{"Digite o código do DEF"}
PutHelp("PVD9_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','04','VD9_DESDEF','C',50,0,'Desc. DEF','Desc. DEF','Desc. DEF','Desc. DEF','Desc. DEF','Desc. DEF','@!',,X3_USADO_EMUSO,'If(!INCLUI,Posicione("VD7",1,xFilial("VD7")+VD9->VD9_CODDEF,"VD7_DESDEF"),"")',,1,X3_RESER,,,,'S','V','V','N',,,,,,,'Posicione("VD7",1,xFilial("VD7")+VD9->VD9_CODDEF,"VD7_DESDEF")',,,'S',,,'N','N','N',})
aHelpPor :=	{"Descrição do DEF"}
aHelpSpa :=	{"Descrição do DEF"}
aHelpEng :=	{"Descrição do DEF"}
PutHelp("PVD9_DESDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','05','VD9_CONCTA','C',50,0,'Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código Contábil","da Conta"}
aHelpSpa :=	{"Código Contábil","da Conta"}
aHelpEng :=	{"Código Contábil","da Conta"}
PutHelp("PVD9_CONCTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','06','VD9_DESCRI','C',150,0,'Desc.Conta','Desc.Conta','Desc.Conta','Desc.Conta','Desc.Conta','Desc.Conta','@!',,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite a descrição","da conta"}
aHelpSpa :=	{"Digite a descrição","da conta"}
aHelpEng :=	{"Digite a descrição","da conta"}
PutHelp("PVD9_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','07','VD9_CPODEF','C',6,0,'Campo DEF','Campo DEF','Campo DEF','Campo DEF','Campo DEF','Campo DEF','@!','Empty(M->VD9_CPODEF).or.ExistChav("VD9",M->VD9_CODDEF+M->VD9_CPODEF,2)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código","do campo DEF"}
aHelpSpa :=	{"Digite o código","do campo DEF"}
aHelpEng :=	{"Digite o código","do campo DEF"}
PutHelp("PVD9_CPODEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','08','VD9_TIPO','C',1,0,'Tipo?','Tipo?','Tipo?','Tipo?','Tipo?','Tipo?','@!','Pertence("012346789")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'0=Sintetico;1=Calculado;2=Expressao;3=CCTERP;4=Acumulado;6=Zerado;7=Extra Cont.;8=Bloqueado;9=Sem Definicao','0=Sintetico;1=Calculado;2=Expressao;3=CCTERP;4=Acumulado;6=Zerado;7=Extra Cont.;8=Bloqueado;9=Sem Definicao','0=Sintetico;1=Calculado;2=Expressao;3=CCTERP;4=Acumulado;6=Zerado;7=Extra Cont.;8=Bloqueado;9=Sem Definicao',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o tipo da conta.","Sintético:Apenas Cabeçalho", "Calculado:Cálculo sobre dados","Expressão:Cálculo sobre contas DEF","CCTERP:Saldo de Conta Contábil"}
aHelpSpa :=	{"Digite o tipo da conta.","Sintético:Apenas Cabeçalho", "Fórmula:Cálculo sobre dados","Expressão:Cálculo sobre contas DEF","CCTERP:Saldo de Conta Contábil"}
aHelpEng :=	{"Digite o tipo da conta.","Sintético:Apenas Cabeçalho", "Fórmula:Cálculo sobre dados","Expressão:Cálculo sobre contas DEF","CCTERP:Saldo de Conta Contábil"}
PutHelp("PVD9_TIPO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','09','VD9_CODFOR','C',6,0,'Ind.Valor','Ind.Valor','Ind.Valor','Ind.Valor','Ind.Valor','Ind.Valor','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A','R','N',,,,,,'M->VD9_TIPO=="1"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o índice corres-", "pondente ao valor","na tabela da função."}
aHelpSpa :=	{"Digite o índice corres-", "pondente ao valor","na tabela da função."}
aHelpEng :=	{"Digite o índice corres-", "pondente ao valor","na tabela da função."}
PutHelp("PVD9_CODFOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','10','VD9_EXPRES','C',254,0,'Expressão','Expressão','Expressão','Expressão','Expressão','Expressão','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,'M->VD9_TIPO=="2"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVD9_EXPRES",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','11','VD9_ACUMUL','C',6,0,'Acumulador','Acumulador','Acumulador','Acumulador','Acumulador','Acumulador','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,'M->VD9_TIPO=="4"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Campo DEF para Acumular"}
aHelpSpa :=	{"Campo DEF para Acumular"}
aHelpEng :=	{"Campo DEF para Acumular"}
PutHelp("PVD9_ACUMUL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','12','VD9_ATIVO','C',1,0,'Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Preencha se a conta", "está ativa."}
aHelpSpa :=	{"Preencha se a conta", "está ativa."}
aHelpEng :=	{"Preencha se a conta", "está ativa."}
PutHelp("PVD9_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VD9','13','VD9_CCUSTS','C',150,0,'Cent.Custos?','Cent.Custos?','Cent.Custos?','Cent.Custos?','Cent.Custos?','Cent.Custos?','@!',' ',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,'M->VD9_TIPO=="3"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Centros de Custo ", "separados por vírgula."}
aHelpSpa :=	{"Centros de Custo ", "separados por vírgula."}
aHelpEng :=	{"Centros de Custo ", "separados por vírgula."}
PutHelp("PVD9_CCUSTS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','01','VDA_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVDA_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','02','VDA_CODEMP','C',2,0,'Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','Empresa DEF','@!',' ',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,'S',,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código da", "empresa."}
aHelpSpa :=	{"Digite o código da", "empresa."}
aHelpEng :=	{"Digite o código da", "empresa."}
PutHelp("PVDA_CODEMP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','03','VDA_CODFIL','C',nTamEmp,0,'Filial DEF','Filial DEF','Filial DEF','Filial DEF','Filial DEF','Filial DEF','@!',' ',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,'S',,'S','V','R','S',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Filial de aplicação","do DEF"} 
aHelpSpa :=	{"Filial de aplicação","do DEF"} 
aHelpEng :=	{"Filial de aplicação","do DEF"} 
PutHelp("PVDA_CODFIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','04','VDA_DESFIL','C',15,0,'Nome','Nome','Nome','Nome','Nome','Nome','@!',,X3_USADO_EMUSO,'FWFilialName(VDA->VDA_CODEMP,VDA->VDA_CODFIL)',,1,X3_RESER,,,,'S','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Descrição da Filial"}
aHelpSpa :=	{"Descrição da Filial"}
aHelpEng :=	{"Descrição da Filial"}
PutHelp("PVDA_DESFIL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','05','VDA_CODDEF','C',6,0,'Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','@!','ExistCpo("VD7",M->VDA_CODDEF,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código do DEF"}
aHelpSpa :=	{"Código do DEF"}
aHelpEng :=	{"Código do DEF"}
PutHelp("PVDA_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','06','VDA_CODCON','C',6,0,'Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','@!','ExistCpo("VD9",M->VDA_CODDEF+M->VDA_CODCON,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Conta"}
aHelpSpa :=	{"Código da Conta"}
aHelpEng :=	{"Código da Conta"}
PutHelp("PVDA_CODCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','07','VDA_ATIVO','C',1,0,'Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','Ativo?','@!','Pertence("01")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Indique se o DEF está","ativo para a filial"}
aHelpSpa :=	{"Indique se o DEF está","ativo para a filial"}
aHelpEng :=	{"Indique se o DEF está","ativo para a filial"}
PutHelp("PVDA_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDA','08','VDA_ACUMEM','C',2+nTamEmp,0,'Acumula Em','Acumula Em','Acumula Em','Acumula Em','Acumula Em','Acumula Em','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Indique se a conta","deve ser acumulada em","outra empresa"}
aHelpSpa :=	{"Indique se a conta","deve ser acumulada em","outra empresa"}
aHelpEng :=	{"Indique se a conta","deve ser acumulada em","outra empresa"}
PutHelp("PVDA_ACUMEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDB','01','VDB_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Filial do DEF"} 
aHelpSpa :=	{"Filial do DEF"} 
aHelpEng :=	{"Filial do DEF"} 
PutHelp("PVDB_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDB','02','VDB_CODDEF','C',6,0,'Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','@!','ExistCpo("VD7",M->VDB_CODDEF,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código do DEF"}
aHelpSpa :=	{"Código do DEF"}
aHelpEng :=	{"Código do DEF"}
PutHelp("PVDB_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDB','03','VDB_DATA','D',8,0,'Data Fecto','Data Fecto','Data Fecto','Data Fecto','Data Fecto','Data Fecto',,,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data de Fecto. DEF"}
aHelpSpa :=	{"Data de Fecto. DEF"}
aHelpEng :=	{"Data de Fecto. DEF"}
PutHelp("PVDB_DATA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDB','04','VDB_FREQUE','C',1,0,'Frequência','Frequência','Frequência','Frequência','Frequência','Frequência','@!','Pertence("123")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'1=Mensal;2=Bimestral;3=Trimestral','1=Mensal;2=Bimestral;3=Trimestral','1=Mensal;2=Bimestral;3=Trimestral',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Frequencia de Envio"}
aHelpSpa :=	{"Frequencia de Envio"}
aHelpEng :=	{"Frequencia de Envio"}
PutHelp("PVDB_FREQUE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','01','VDC_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Filial do DEF"} 
aHelpSpa :=	{"Filial do DEF"}
aHelpEng :=	{"Filial do DEF"}
PutHelp("PVDC_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','02','VDC_CODDEF','C',6,0,'Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','@!','ExistCpo("VD7",M->VDC_CODDEF,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código do DEF"}
aHelpSpa :=	{"Código do DEF"}
aHelpEng :=	{"Código do DEF"}
PutHelp("PVDC_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','03','VDC_CODCON','C',6,0,'Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','@!','ExistCpo("VD9",M->VDC_CODDEF+M->VDC_CODCON,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Conta"}
aHelpSpa :=	{"Código da Conta"}
aHelpEng :=	{"Código da Conta"}
PutHelp("PVDC_CODCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','04','VDC_CONCTA','C',20,0,'Codigo CC','Codigo CC','Codigo CC','Codigo CC','Codigo CC','Codigo CC','@!',,X3_USADO_EMUSO,'If(!INCLUI,Posicione("VD9",1,xFilial("VD9")+VDC->VDC_CODDEF+VDC->VDC_CODCON,"VD9_CONCTA"),"")',,1,X3_RESER,,,,'S','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código Contábil","da Conta"}
aHelpSpa :=	{"Código Contábil","da Conta"}
aHelpEng :=	{"Código Contábil","da Conta"}
PutHelp("PVDC_CONCTA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','05','VDC_DESCRI','C',50,0,'Desc. CC','Desc. CC','Desc. CC','Desc. CC','Desc. CC','Desc. CC','@!',,X3_USADO_EMUSO,'If(!INCLUI,Posicione("VD9",1,xFilial("VD9")+VDC->VDC_CODDEF+VDC->VDC_CODCON,"VD9_DESCRI"),"")',,1,X3_RESER,,,,'S','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Descrição Contábil","da Conta"}
aHelpSpa :=	{"Descrição Contábil","da Conta"}
aHelpEng :=	{"Descrição Contábil","da Conta"}
PutHelp("PVDC_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','06','VDC_DATA','D',8,0,'Data Fecto','Data Fecto','Data Fecto','Data Fecto','Data Fecto','Data Fecto',,,X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data de Fecto. DEF"}
aHelpSpa :=	{"Data de Fecto. DEF"}
aHelpEng :=	{"Data de Fecto. DEF"}
PutHelp("PVDC_DATA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDC','07','VDC_VALOR','N',14,2,'Valor','Valor','Valor','Valor','Valor','Valor','@E 99,999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Resultado da Conta"}
aHelpSpa :=	{"Resultado da Conta"}
aHelpEng :=	{"Resultado da Conta"}
PutHelp("PVDC_VALOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','01','VDE_FILIAL','C',nTamEmp,0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,'N',,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	{"Código da Filial"}
aHelpEng :=	{"Código da Filial"}
PutHelp("PVDE_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','02','VDE_CODDEF','C',6,0,'Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','Código DEF','@!','ExistCpo("VD7",M->VDC_CODDEF,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código do DEF"}
aHelpSpa :=	{"Código do DEF"}
aHelpEng :=	{"Código do DEF"}
PutHelp("PVDE_CODDEF",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','03','VDE_CODCON','C',6,0,'Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','Cód.Conta','@!','ExistCpo("VD9",M->VDC_CODDEF+M->VDC_CODCON,1)',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','V','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Conta"}
aHelpSpa :=	{"Código da Conta"}
aHelpEng :=	{"Código da Conta"}
PutHelp("PVDE_CODCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','04','VDE_CCTERP','C',20,0,'Codigo CC','Codigo CC','Codigo CC','Codigo CC','Codigo CC','Codigo CC','@!','Vazio() .Or. ExistCpo("CT1")',X3_USADO_EMUSO,,'CT1',1,X3_OBRIGATR,,'S',,'S','A','R','S',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código Cta.Ctb."}
aHelpSpa :=	{"Código Cta.Ctb."}
aHelpEng :=	{"Código Cta.Ctb."}
PutHelp("PVDE_CCTERP",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','05','VDE_DESCCT','C',40,0,'Desc. CCT','Desc. CCT','Desc. CCT','Desc. CCT','Desc. CCT','Desc. CCT','@!',,X3_USADO_EMUSO,'If(!INCLUI,Posicione("CT1",1,xFilial("CT1")+VDE->VDE_CCTERP,"CT1_DESC01"),"")',,1,X3_RESER,,,,'S','V','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Descrição da Conta"}
aHelpSpa :=	{"Descrição da Conta"}
aHelpEng :=	{"Descrição da Conta"}
PutHelp("PVDE_DESCCT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','06','VDE_OPER','C',1,0,'Operação','Operação','Operação','Operação','Operação','Operação','@!','Pertence("12")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'1=Soma;2=Subtracao','1=Soma;2=Subtracao','1=Soma;2=Subtracao',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Escolha a operação."}
aHelpSpa :=	{"Escolha a operação."}
aHelpEng :=	{"Escolha a operação."}
PutHelp("PVDE_OPER",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','07','VDE_TIPSAL','C',1,0,'Tipo de Saldo','Tipo de Saldo','Tipo de Saldo','Tipo de Saldo','Tipo de Saldo','Tipo de Saldo','@!','Pertence("12345678")',X3_USADO_EMUSO,,,1,X3_OBRIGATR,,,,'S','A','R','S',,'1=Sld.Atu.;2=Dbt.Data;3=Cred.Data;4=Sld.Atu.Dev.;5=Sld.Atu.Cred.;6=Sld.Ant;7=Sld.Ant.Devedor;8=Sld.Ant.Cred.','1=Sld.Atu.;2=Dbt.Data;3=Cred.Data;4=Sld.Atu.Dev.;5=Sld.Atu.Cred.;6=Sld.Ant;7=Sld.Ant.Devedor;8=Sld.Ant.Cred.','1=Sld.Atu.;2=Dbt.Data;3=Cred.Data;4=Sld.Atu.Dev.;5=Sld.Atu.Cred.;6=Sld.Ant;7=Sld.Ant.Devedor;8=Sld.Ant.Cred.',,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Informe o Tipo de Saldo."}
aHelpSpa :=	{"Informe o Tipo de Saldo."}
aHelpEng :=	{"Informe o Tipo de Saldo."}
PutHelp("PVDE_TIPSAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDE','08','VDE_CCUSTO','C',9,0,'Cent.Custo','Cent.Custo','Cent.Custo','Cent.Custo','Cent.Custo','Cent.Custo','@!','Vazio() .Or. Ctb105CC()',X3_USADO_EMUSO,,"CTT",1,X3_RESER,,,,'S','A','R','S',,,,,,'M->VD9_TIPO=="3"',,,,'S',,,'N','N','N',})
aHelpPor :=	{"Centro de Custo ", "separados por vírgula."}
aHelpSpa :=	{"Centro de Custo ", "separados por vírgula."}
aHelpEng :=	{"Centro de Custo ", "separados por vírgula."}
PutHelp("PVDE_CCUSTO",aHelpPor,aHelpEng,aHelpSpa,.T.)


	
If Len(aSX3) == 0
	Return ""
Endif
cCpoErr := ""	
ProcRegua(Len(aSX3))
DbSelectArea("SX3")
DbSetOrder(2)
For ni:= 1 To Len(aSX3)
	If !Empty(aSX3[ni,1])
		DbSeek(aSX3[ni,3])
		If !Found()
			If Empty(aSX3[ni,1]) .or. Empty(aSX3[ni,2]) .or. Empty(aSX3[ni,3]) .or. Empty(aSX3[ni,4]) .or. Empty(aSX3[ni,5]) .or. Empty(aSX3[ni,7])
			   cCpoErr += aSx3[ni,3]+" / "
			Endif
		Endif
	Endif
Next
If !Empty(cCpoErr)
	MsgStop("Atencao! Ocorreu um erro na criação dos seguintes campos no SX3!"+Chr(13)+chr(10)+cCpoErr)
	return ""
Endif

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica entre os campos que nao sao novos, quais tiveram alteracao de tamanho         ³
//³O parametro passado em aAlterTb é o nome da tabela que contem o campo que foi alterado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
FS_ALTORDX3(cAlias)

If lSX3
	cTexto := 'Foram alteradas as estruturas das seguintes tabelas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSX7 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
"±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"} 

Aadd(aSX7,{'VD9_CODDEF','001','VD7->VD7_DESDEF','VD9_DESDEF','P','S','VD7',1,'xFilial("VD7")+M->VD9_CODDEF','S',' '})
Aadd(aSX7,{'VDE_CCTERP','001','CT1->CT1_DESC01','VDE_DESCCT','P','S','VD7',1,'xFilial("CT1")+M->VDE_CCTERP','S',' '})

if Len(aSX7) == 0
	Return ""
endif

ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)

			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[i,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"          				
				dbCommit()
			    MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)			
			IncProc("Atualizando Gatilhos...") //
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i
Return("")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³OFIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIAtuSXB()
Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.                                                                                  
  
// Para deletar consulta
Local aSXBDEL    := {} 
//Local aSXBDEL    := {"CC2SA1502","CC2SA2502","CC2SA4502"}  

 aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

// Aadd(aSXB,{'CGFIL1','1','01','DB','Filiais do Sistema','Filiais do Sistema','Filiais do Sistema','SM0'})
// Aadd(aSXB,{'GCFIL1','2','01','01','Tipo','Tipo','Type','FW_PESQSM0("M0_CODIGO")'})
// Aadd(aSXB,{'GCFIL1','5','01','','','','','M0_CODIGO'})

Aadd(aSXB,{'VD7   ','1','01','DB','Dem.Econom.Financ.','Dem.Econom.Financ.','Dem.Econom.Financ.','VD7'})
Aadd(aSXB,{'VD7   ','2','01','01','Codigo','Codigo','Codigo',''})
Aadd(aSXB,{'VD7   ','4','01','01','Codigo','Codigo','Codigo','VD7_CODDEF'})
Aadd(aSXB,{'VD7   ','4','01','02','Descricao','Descricao','Descricao','VD7_DESDEF'})
Aadd(aSXB,{'VD7   ','5','01','','','','','VD7->VD7_CODDEF'})
Aadd(aSXB,{'VD7   ','6','01','','','','','VD7->VD7_ATIVO=="1"'})


if Len(aSXB) != 0

	ProcRegua(Len(aSXB))
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(Left(aSXB[i,1]+SPACE(6),6)+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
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
	
Endif	

// Posiciona SXB nas consultas que deverao ser excluidas

if Len(aSXBDEL) != 0
	dbselectarea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXBDEL)
	
		If (SXB->(DbSeek(aSXBDEL[I])))
			RecLock("SXB",.F.)
	  		SXB->(dbDelete())		
		 	MsUnLock()				                                                					 
		endif
	                  
	Next
Endif
		
If lSXB
	cTexto := 'Foram incluídas as seguintes consultas padrão : '+cAlias+CHR(13)+CHR(10)
EndIf
Return(cTexto) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyOpenSM0Ex³ Autor ³Sergio Silveira       ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MyOpenSM0Ex()
                  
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
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/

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
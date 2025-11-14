#INCLUDE "Protheus.ch"

// X3_USADO
#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "			
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"

// X3_RESERV
#DEFINE X3_OBRIGATR "Á€"                       // o campo fica obrigatorio
#DEFINE X3_RESER_NUMERICO "øÇ"					// nao deixa alterar a ordem
#DEFINE X3_RESER "þÀ"                          // deixa alterar a ordem
#DEFINE X3_RES	"€€"							// nao usado  -  nao deve ser usado junto com o X3_USADO_EMUSO
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdveiCZ  ³ Autor ³Thiago/Otavio          ³ Data ³ 08.04.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC       ³ FNC:00000007373/2011                                       ³±±
±±³Descri‡„o ³ REPLICA P11 - FNC 5184/2011 - Custo Variavel de Veiculos   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Modulo Veiculos											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDVEICZ()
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

lHistorico 	:= MsgYesNo("Deseja efetuar a atualizacao do Dicionario? Esta rotina deve ser utilizada em modo exclusivo ! Faca um backup dos dicionarios e da Base de Dados antes da atualizacao para eventuais falhas de atualizacao !", "Atenção")
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE "Atualizacao do Dicionario"
ACTIVATE 	WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| OFIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparacao dos arquivos",.F.) ,If(lOpen,Final("Atualizacao efetuada!"),oMainWnd:End())),oMainWnd:End())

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

Aadd(aSIX,{'VRF','1','VRF_FILIAL+VRF_CODDES','Codigo Despesa','Codigo Despesa','Codigo Despesa','S','','',''})
Aadd(aSIX,{'VRH','1','VRH_FILIAL+VRH_CODDES+VRH_NUMATE','Codigo Despesa+ Numero Atendimento','Codigo Despesa+ Numero Atendimento','Codigo Despesa+ Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRH','2','VRH_FILIAL+VRH_NUMATE','Numero Atendimento','Numero Atendimento','Numero Atendimento','S','','',''})
Aadd(aSIX,{'VRG','1','VRG_FILIAL+VRG_CODDES','Codigo Despesa','Codigo Despesa','Codigo Despesa','S','','',''})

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
Local cPath
Local cNome


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("VV1")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

Aadd(aSX2,{'VRF',cPath,'VRF990','Despesa Veiculo','Despesa Veiculo','Despesa Veiculo','','C','C','C',0,'','','S',11,''})
Aadd(aSX2,{'VRH',cPath,'VRH990','Utiliz. Despesa Atendimento','Utiliz. Despesa Atendimento','Utiliz. Despesa Atendimento','','C','C','C',0,'','','S',11,''})
Aadd(aSX2,{'VRG',cPath,'VRG990','Itens Despesa - marca, grupo modelo, modelo','Itens Despesa - marca, grupo modelo, modelo','Itens Despesa - marca, grupo modelo, modelo','','C','C','C',0,'','','S',11,''})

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
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao OFI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
Static Function OFIAtuSX3()
Local aSX3   := {}
Local aHelpPor	:={}
Local aHelpEng	:={}
Local aHelpSpa	:={}
//Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''
//Local cOrdem := ""  
Local ni := 0

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicoes a serem consideradas na definicao dos campos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Titulo 		= 12 caracteres
// Descricao 	= 25 caracteres
// Help			= 40 caracteres por linha de help


//	Aadd(aSX3,{'XXX','01','XXX_FILIAL','C',2,,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!S2',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
//	aHelpPor :=	{"Informe aqui a Filial."}
//	aHelpSpa :=	{"Informe aqui a Filial."}
//	aHelpEng :=	{"Informe aqui a Filial "}
//	PutHelp("PXXX_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VRF','01','VRF_FILIAL','C',FwSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,'033',,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe Codigo da Filial."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','02','VRF_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(Inclui,GetSXENum("VRF","VRF_CODDES"),VRF->VRF_CODDES)',,1,Chr(132)+Chr(128),,,,'S','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa","com Veículo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','03','VRF_VALDES','N',12,2,'Val. Despesa','Val. Despesa','Val. Despesa','Valor do Despesa','Valor do Despesa','Valor do Despesa','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Valor da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_VALDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','04','VRF_CODIGO','C',20,0,'Cod Despesa','Cod Despesa','Cod Despesa','Codigo da Despesa','Codigo de Gasto','Expense Code','@!S20',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'VV5A',1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVRF_CODDES",aHelpPor,aHelpEng,aHelpSpa,.T.)
Aadd(aSX3,{'VRF','05','VRF_DESCRI','C',40,0,'Desc Despesa','Desc Despesa','Desc Despesa','Descricao do Despesa','Descricao do Despesa','Descricao do Despesa','@!S40',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe a Descricao da Despesa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_DESCRI",aHelpPor,aHelpEng,aHelpSpa,.T.) 
Aadd(aSX3,{'VRF','06','VRF_ATIVO','C',1,0,'Ativo','Ativo','Ativo','Ativo','Ativo','Ativo','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
		aHelpPor :=	{"Informe se a Despesa esta ativa."}
		aHelpSpa :=	aHelpPor
		aHelpEng :=	aHelpPor
		PutHelp("PVRF_ATIVO",aHelpPor,aHelpEng,aHelpSpa,.T.) 

Aadd(aSX3,{'VRF','07','VRF_DATEMI','D',8,0,'Data Emissao','Fc.Emision','Issue Date','Data da Emissao','Fecha de Emision','Date of Issue','@D',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'DDataBase',,1,Chr(147)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','08','VRF_CODFOR','C',6,0,'Fornecedor','Proveedor','Supplier','Codigo do Fornecedor','Codigo de Proveedor','Code of Supplier','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(144),,'VV6A',1,Chr(147)+Chr(128),,,,'S','A','R',,,,,,,,,'001',,'S',,,'S','N','N',})
Aadd(aSX3,{'VRF','09','VRF_LOJA','C',2,0,'Loja','Tienda','Unit','Loja do Fornecedor','Neg. de Proveedor','Supplier Unit','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,'002',,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','10','VRF_NOMFOR','C',20,0,'Nome do Forn','Nomb de Prov','Suppl. Name','Nome do Fornecedor','Nombre de Proveedor','Supplier Name','@!S20',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("SA2",1,xFilial("SA2")+VRF->VRF_CODFOR,"A2_NREDUZ")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','11','VRF_FORPAG','C',3,0,'Forma Pagto','Forma Pago','Mode of Paym','Forma de Pagamento','Forma de Pago','Method of PAyment','!!!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SE4',1,Chr(147)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','12','VRF_DESFPG','C',15,0,'Descricao','Descripcion','Description','Desc da Forma de Pagto','Desc de Forma de Pago','Descr.Method of Payment','@!S15',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),'if(!Inclui,POSICIONE("SE4",1,xFilial("SE4")+VRF->VRF_FORPAG,"E4_DESCRI"),"")',,1,Chr(146)+Chr(65),,,,'S','V','V',,,,,,,,'POSICIONE("SE4",1,xFilial("SE4")+VRF->VRF_FORPAG,"E4_DESCRI")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','13','VRF_NATURE','C',10,0,'Natureza','Modalidad','Class','Natureza','Tipo de Entrada y Salida','Class','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SED',1,Chr(65)+Chr(65),,,,'N','A','R',,'existcpo("SED")',,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','14','VRF_TESDES','C',3,0,'T.E.S.','T.E.S.','TIO','Tipo de Entrada e Saida','Tipo de Entrada y Salida','Inbound and Outbound Type','@!S3',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'SF4',1,Chr(147)+Chr(128),,,,'N',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','15','VRF_NUMNFI','C',9,0,'Nro NFiscal','N. Factura','Invoice Nr.','Numero da Nota Fiscal','Numero de Factura','Invoice Number','@9',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,'M->VRF_FORPRO=="0"',,'018',,'S',,,'S','N','N',})
Aadd(aSX3,{'VRF','16','VRF_SERNFI','C',3,0,'Serie NF','Serie Fact.','Inv. Series','Serie da Nota Fiscal','Serie de Factura','Invoice Serial Number','@!S3',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(146)+Chr(65),,,,'S',,,,,,,,,'M->VRF_FORPRO=="0"',,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','17','VRF_CODBCO','C',3,0,'Banco','Banco','Bank','Codigo do Banco','Codigo de Banco','Bank Code','@!',,Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,'A61',1,Chr(146)+Chr(65),,,,'S',,,,,,,,,,,'007',,'S',,,'N','N','N',})
Aadd(aSX3,{'VRF','18','VRF_FORPRO','C',1,0,'Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','Form. Proprio','@!','Pertence("01")',Chr(128)+Chr(137)+Chr(128)+Chr(128)+Chr(128)+Chr(130)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(147)+Chr(128),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,,,,,,'N','N',})
aHelpPor :=	{"Informe se nf formulario proprio"}
aHelpSpa :=	aHelpPor
aHelpEng :=	aHelpPor
PutHelp("PVRF_FORPRO",aHelpPor,aHelpEng,aHelpSpa,.T.) 

//Itens Despesa//
Aadd(aSX3,{'VRG','01','VRG_FILIAL','C',FwSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,'033',,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','02','VRG_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','03','VRG_SEQUEN','C',10,0,'Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','Sequencia','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','04','VRG_CODMAR','C',3,0,'Marca','Marca','Brand','Marca','Marca','Brand','@!S3','FG_Seek("VE1","M->VRG_CODMAR",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VE1',1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','05','VRG_GRUMOD','C',6,0,'Grupo Modelo','Grupo Modelo','Model Group','Grupo de Modelo','Grupo de Modelo','Grupo de Modelo','@S6','FG_Seek("VVR","M->VRG_CODMAR+M->VRG_GRUMOD",2,.f.,"VRG_DESGRU","VVR_DESCRI")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VVR',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','06','VRG_DESGRU','C',20,0,'Desc Grupo','Desc Grupo','Grupo Descr.','Descricao do Grupo','Descripcion del Grupo','Group description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VVR",2,xFilial("VVR")+VRG->VRG_CODMAR+VRG->VRG_GRUMOD,"VVR_DESCRI"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VVR",2,xFilial("VVR")+VRG->VRG_CODMAR+VRG->VRG_GRUMOD,"VVR_DESCRI")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','07','VRG_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo','Modelo','Modelo','@!','FG_Seek("VV2","M->VRG_CODMAR+M->VRG_MODVEI",1,.f.,"VRG_DESMOD","VV2_DESMOD")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,'VV2',1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','08','VRG_DESMOD','C',30,0,'Desc Modelo','Desc Modelo','Model Descr.','Descricao do modelo','Descripcion del modelo','Model description','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'if(!Inclui,Posicione("VV2",1,xFilial("VV2")+VRG->VRG_CODMAR+VRG->VRG_MODVEI,"VV2_DESMOD"),"")',,1,Chr(132)+Chr(128),,,,'S','V','V',,,,,,,,'Posicione("VV2",1,xFilial("VV2")+VRG->VRG_CODMAR+VRG->VRG_MODVEI,"VV2_DESMOD")',,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','09','VRG_ESTVEI','C',1,0,'Estado Veic','Estado Veic','Estado Veic','Estado do Veiculo','Estado do Veiculo','Estado do Veiculo','@!','PERTENCE("012")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),'"2"',,1,Chr(132)+Chr(128),,,,'S',,,,,'0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos','0=Novos;1=Usados;2=Ambos',,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','10','VRG_OPCION','C',20,0,'Opcionais','Opcionales','Optionals','Opcionais do modelo','Opcionales del modelo','Model optionals','@R !!!/!!!/!!!/!!!/!!!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRG','11','VRG_FABMOD','C',9,0,'Ano Fab/Mod.','Ano Fab/Mod.','Man.Yr./Mod.','Ano Fabricacao / Modelo','Ano Fabricacion / Modelo','Manufact. Year / Model','@R 9999/9999','NaoVazio()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})

//Utiliz. Despesa//
Aadd(aSX3,{'VRH','01','VRH_FILIAL','C',FwSizeFilial(),0,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),,,1,Chr(128)+Chr(128),,,,,,,,,,,,,,,'033',,'S',,,'N','N','N',})
Aadd(aSX3,{'VRH','02','VRH_CODDES','C',10,0,'Cod. Despesa','Cod. Despesa','Cod. Despesa','Codigo do Despesa','Codigo do Despesa','Codigo do Despesa','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S','A','R',,,,,,,,,,,'S',,,'N','N','N',})
Aadd(aSX3,{'VRH','03','VRH_NUMATE','C',10,0,'Atendimento','Atencion','Service','Atendimento','Atencion','Service','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(176),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'N',,,'N','N','N',})
Aadd(aSX3,{'VRH','04','VRH_VALDES','N',12,2,'Val. Despesa','Val. Despesa','Val. Despesa','Valor do Despesa','Valor do Despesa','Valor do Despesa','@E 999,999,999.99','Positivo()',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'S',,,,,,,,,,,,,'S',,,'N','N','N',})

//Custo Veiculo//
Aadd(aSX3,{'VAI','ZZ','VAI_MANDES','C',1,0,'Man. Despesa','Man. Despesa','Man. Despesa','Manipula Despesa com o Veiculo','Manipula Despesa com o Veiculo','Manipula Despesa com o Veiculo','@!','Pertence("01")',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(254)+Chr(65),,,,'N','A','R',,,'0=Nao;1=Sim','0=Nao;1=Sim','0=Nao;1=Sim',,,,,'4','N',,,'N','N','N',})
		aHelpPor :=	{"Informe se o usuario manipula ","despesa com veiculo com    ","proposta aprovada."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVAI_MANDES",aHelpPor,aHelpEng,aHelpSpa,.T.)  

Aadd(aSX3,{'VVD','ZZ','VVD_CODVRE','C',10,0,'Desp Veiculo','Desp Veiculo','Desp Veiculo','Despesa com Veiculo VRF','Despesa com Veiculo VRF','Despesa com Veiculo VRF','@!',,Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(160),,,1,Chr(132)+Chr(128),,,,'N','V',,,,,,,,,,,,'S',,,'N','N','N',})
		aHelpPor :=	{"Informe o Codigo da Despesa","com Veículo."}
		aHelpSpa :=	aHelpPor
		aHelpEng := aHelpPor
		PutHelp("PVVD_CODVRE",aHelpPor,aHelpEng,aHelpSpa,.T.) 
		
Aadd(aSX3,{'VV5'       ,'05'      ,'VV5_PECINT','C'      ,15          ,0           ,'Codigo item','Codigo item','Codigo item','Codigo do item','Codigo del Producto','Product Code','@!'        ,'FG_Seek("SB1","M->VV5_PECINT",1,.f.)',Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128)+Chr(128),            ,"SB1" ,1         ,Chr(135)+Chr(128),          ,'S'         ,           ,'S'        ,           ,            ,            ,            ,         ,            ,            ,            ,'Empty(M->VV5_PECINT)',,,,'S',,,'S','N','N',})

Aadd(aSX3,{'VVD',,'VVD_NUMTIT',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,'',,,,,,,,,,,,,,,,})
Aadd(aSX3,{'VVD',,'VVD_TIPTIT',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,,,'',,,,,,,,,,,,,,,,})

If Len(aSX3) == 0
	Return ""
Endif
	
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

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

Aadd(aSXB,{'VRF1','1','01','DB','Banco','Banco','Bank','SA6'})
Aadd(aSXB,{'VRF1','2','01','01','Codigo','Codigo','Code',''})
Aadd(aSXB,{'VRF1','3','01','01','Cadastra Novo','Incluye Nuevo','Add New','01'})
Aadd(aSXB,{'VRF1','4','01','01','Codigo','Codigo','Code','A6_COD'})
Aadd(aSXB,{'VRF1','4','01','02','Nome','Nombre','Name','A6_NOME'})
Aadd(aSXB,{'VRF1','4','01','03','Agencia','Agencia','Branch','A6_AGENCIA'})
Aadd(aSXB,{'VRF1','4','01','04','Nome da Agencia','Nombre de Sucursal','Branch Name','A6_NOMEAGE'})
Aadd(aSXB,{'VRF1','4','01','05','Conta','Cuenta','Account','A6_NUMCON'})
Aadd(aSXB,{'VRF1','5','01','01','','','','SA6->A6_COD'})

Aadd(aSXB,{'VV5A','1','01','DB','Cadastro Rec/Desp','Archivo Ingr/Gastos','Rev./Exp. File','VV5',''})
Aadd(aSXB,{'VV5A','2','02','01','Codigo','Codigo','Code','',''})
Aadd(aSXB,{'VV5A','3','01','01','Cadastra Novo','Registra Nuevo','Add New','01',''})
Aadd(aSXB,{'VV5A','4','01','01','Codigo','Codigo','Code','VV5_CODIGO',''})
Aadd(aSXB,{'VV5A','4','01','02','Descricao','Descripcion','Description','VV5_DESCRI',''})
Aadd(aSXB,{'VV5A','5','01','','','','','VV5->VV5_CODIGO',''})
Aadd(aSXB,{'VV5A','6','01','01','','','','VV5->VV5_TIPOPE == "0"',''})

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

*/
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

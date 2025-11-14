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
±±³Funcao    ³UPDOFIK7  ³ Autor ³ Thiago                ³ Data ³ 25/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC / INT ³ 001438                                                     ³±±
±±³Descricao ³ GARANTIA MUTUA											  ³±±
±±³          ³ SXI, SX2, SX3 e Help da tabela                       	  ³±±
±±³          ³ Replica do UPDOFIJ9.                                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDOFIK7()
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
±±³Fun‡…o    ³OFIATUSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIATUSX2()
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

Aadd(aSX2,{'VDF','','VDF990','Garantia Mutua','Garantia Mutua','Garantia Mutua','','E','E','E',0,'','VDF_FILIAL+VDF_ANOPED+VDF_NUMPED','S',14,''})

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
±±³Fun‡…o    ³OFIATUSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function OFIATUSIX()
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
Aadd(aSIX,{'VDF','1','VDF_FILIAL+VDF_ANOPED+VDF_NUMPED','Ano-Pedido + Num Pedido','Ano-Pedido + Num Pedido','Ano-Pedido + Num Pedido','S','','','S'})
Aadd(aSIX,{'VDF','2','VDF_FILIAL+VDF_NUMOSV','Nro da OS','Nro da OS','Nro da OS','S','','','S'})
Aadd(aSIX,{'VDF','3','VDF_FILIAL+VDF_NUMORC','Nro do Orcam.','Nro do Orcam.','Nro do Orcam.','S','','','S'})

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

nTamEmp := FWSizeFilial()

aEstrut:= {'X3_ARQUIVO','X3_ORDEM','X3_CAMPO','X3_TIPO','X3_TAMANHO','X3_DECIMAL','X3_TITULO','X3_TITSPA','X3_TITENG','X3_DESCRIC','X3_DESCSPA','X3_DESCENG','X3_PICTURE','X3_VALID','X3_USADO','X3_RELACAO','X3_F3','X3_NIVEL','X3_RESERV','X3_CHECK','X3_TRIGGER','X3_PROPRI','X3_BROWSE','X3_VISUAL','X3_CONTEXT','X3_OBRIGAT','X3_VLDUSER','X3_CBOX','X3_CBOXSPA','X3_CBOXENG','X3_PICTVAR','X3_WHEN','X3_INIBRW','X3_GRPSXG','X3_FOLDER','X3_PYME','X3_CONDSQL','X3_CHKSQL','X3_IDXSRV','X3_ORTOGRA','X3_IDXFLD','X3_TELA'}
Aadd(aSX3,{'VDF','01','VDF_FILIAL','C',FWSizeFilial(),0,'Filial','Filial','Filial','Filial','Filial','Filial','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Filial"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','02','VDF_ANOPED','C',4,0,'Ano Pedido','Ano Pedido','Ano Pedido','Ano do Pedido','Ano do Pedido','Ano do Pedido','@!S4','',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Ano do Pedido da Garantia Mutua"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_ANOPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','03','VDF_NUMPED','C',7,0,'Nro Pedido','Nro Pedido','Nro Pedido','Numero do Pedido','Numero do Pedido','Numero do Pedido','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Número do Pedido da Garantia Mutua"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','04','VDF_STATUS','C',1,0,'Status','Status','Status','Status do Pedido','Status do Pedido','Status do Pedido','@!','Pertence("PLRC")',X3_USADO_EMUSO,,,1,X3_RESER,,,'S','N','V','R','N',,'P=Pendente Liberação;L=Liberado;R=Rejeitado;C=Cancelado',,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Status do Pedido."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_STATUS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','05','VDF_CHAINT','C',25,0,'Chassi Int','Chassi Int','Chassi Int','Chassi Int','Chassi Int','Chassi Int','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Chassi Interno do Veículo"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','06','VDF_NUMOSV','C',8,0,'Nro da OS','Nro da OS','Nro da OS','Numero da OS','Numero da OS','Numero da OS','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Número da OS de Garantia Mutua."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_NUMOSV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','07','VDF_NUMORC','C',8,0,'Nro do Orcam.','Nro do Orcam.','Nro do Orcam.','Numero do Orçamento','Numero do Orçamento','Numero do Orçamento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Número do Orçamento de Garantia","Mutua."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_NUMORC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','08','VDF_CODCLI','C',6,0,'Cliente','Cliente','Cliente','Codigo do Cliente','Codigo do Cliente','Codigo do Cliente','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,'001',,'S',,,'N','N','N',})
aHelpPor :=	{"Digite o código do Cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_CODCLI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','09','VDF_LOJA','C',2,0,'Loja','Loja','Loja','Loja do Cliente','Loja do Cliente','Loja do Cliente','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'S','V','R',,,,,,,,,'002',,'S',,,'N','N','N',})
aHelpPor :=	{"Digite a loja do Cliente."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_LOJA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','10','VDF_VLREST','N',12,2,'Vlr. Estimado','Vlr. Estimado','Vlr. Estimado','Valor Estimado da Garantia','Valor Estimado da Garantia','Valor Estimado da Garantia','@E 999,999,999.99',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Valor estimado da garantia."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_VLREST",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','11','VDF_CODCON','C',6,0,'Cod Concess','Cod Concess','Cod Concess','Codigo da Concessionária da Venda','Codigo da Concessionária da Venda','Codigo da Concessionária da Venda','@!','',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Código da Concessionária que vendeu o","veículo."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_CODCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','12','VDF_DATLIB','D',8,0,'Dt Liberação','Dt Liberação','Dt Liberação','Data da Liberação','Data da Liberação','Data da Liberação',,,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data da Liberação."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_DATLIB",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','13','VDF_HORLIB','C',5,0,'Hr Liberação','Hr Liberação','Hr Liberação','Hora da Liberação','Hora da Liberação','Hora da Liberação',,,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hora da Liberação"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_HORLIB",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','14','VDF_DATCAN','D',8,0,'Dt Cancelam.','Dt Cancelam.','Dt Cancelam.','Data do Cancelamento','Data do Cancelamento','Data do Cancelamento',,,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data do Cancelamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_DATCAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','15','VDF_HORCAN','C',5,0,'Hr Cancelam.','Hr Cancelam.','Hr Cancelam.','Hora do Cancelamento','Hora do Cancelamento','Hora do Cancelamento',,,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hora do Cancelamento."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_HORCAN",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','16','VDF_DATREJ','D',8,0,'Dt Rejeiçao','Dt Rejeiçao','Dt Rejeiçao','Data da Rejeição','Data da Rejeição','Data da Rejeição',,,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Data da Rejeição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_DATREJ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','17','VDF_HORREJ','C',5,0,'Hr Rejeiçao','Hr Rejeiçao','Hr Rejeiçao','Hora da Rejeição','Hora da Rejeição','Hora da Rejeição','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,'S','S','V','R',,,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Hora da Rejeição"}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_HORREJ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','18','VDF_OBSMEM','C',6,0,'Oco-MEMO','Oco-MEMO','Oco-MEMO','Oco-MEMO','Oco-MEMO','Oco-MEMO','@!',,X3_USADO_NAOUSADO,,,1,X3_RES,,,'S','N','V','R','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Motivo da Rejeição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_OBSMEM",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VDF','19','VDF_OBSERV','M',80,0,'Observação','Observação','Observação','Observação','Observação','Observação','@!',,X3_USADO_EMUSO,'E_MSMM(VDF->VDF_OBSMEM,80)',,1,X3_RESER,,,'S','N','A','V','N',,,,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Motivo da Rejeição."}
aHelpSpa :=	aHelpEng := aHelpPor
PutHelp("PVDF_OBSERV",aHelpPor,aHelpEng,aHelpSpa,.T.)
	

Aadd(aSX3,{'VO1','ZZ','VO1_GARMUT','C',1,0,'Gar. Mutua','Gar. Mutua','Gar. Mutua','Garantia Mútua','Garantia Mútua','Garantia Mútua',,'Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,'S','N','A','R','N',,'0=Não;1=Sim;2=Rejeitada',,,,,,,,'S',,,'N','N','N',})
aHelpPor :=	{"Indica se a OS é de Garantia Mutua.","A opção 2=Rejeitada é restrita para ","utilização interna do sistema."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("PVO1_GARMUT",aHelpPor,aHelpEng,aHelpSpa,.T.)
aHelpPor :=	{"Escolha outra opção."}
aHelpSpa :=	aHelpEng :=	aHelpPor
PutHelp("SVO1_GARMUT",aHelpPor,aHelpEng,aHelpSpa,.T.)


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
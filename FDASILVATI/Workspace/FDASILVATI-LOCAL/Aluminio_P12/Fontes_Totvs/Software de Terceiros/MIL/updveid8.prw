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
±±³Funcao    ³ UPDVEID8 ³ Autor ³ Andre Luis Almeida    ³ Data ³ 15/06/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³FNC / INT ³ Atendimento para N veiculos                                ³±±
±±³Descricao ³ Chamado: 001084 - ATENDIMENTO DE N VEICULOS ( PROJETO JD ) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ FNC / INT                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Siga Concessionarias                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UPDVEID8()
cArqEmp := "SigaMat.Emp"
nModulo		:= 11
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
	ON INIT If(lHistorico,(Processa({|lEnd| VEIProc(@lEnd,@lOpen)},"Processando","Aguarde , processando preparação dos arquivos",.F.) ,If(lOpen,Final("Atualização efetuada!"),oMainWnd:End())),oMainWnd:End())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIProc   ³ Autor ³Eduardo Riera          ³ Data ³01/12/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIProc(lEnd,lOpen)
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
			cTexto += VEIAtuSX2()   

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Dicionario de Dados...")
// Quando usar a funcao VEIAtuSX3, descomentar funcao FS_ALTORDX3 que esta no final do arquivo 
			cTexto += VEIAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando indices...")
			cTexto += VEIAtuSIX()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os parametros.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Parametros...")
			cTexto += VEIAtuSX6()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Analisando Consultas Padroes...") //
		    cTexto += VEIAtuSXB()				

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
±±³Fun‡…o    ³VEIAtuSIX ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSIX()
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

Aadd(aSIX,{'VVA','4','VVA_FILIAL+VVA_NUMTRA+VVA_ITETRA','Atendimento+Item','Atendimento+Item','Atendimento+Item','S','','','N'})
Aadd(aSIX,{'VZ7','1','VZ7_FILIAL+VZ7_NUMTRA+VZ7_CODACV+VZ7_ITECAM+VZ7_ITETRA','Atendimento + Cod.Acao + Item Camp + Item Atendimento','Atendimento + Cod.Acao + Item Camp + Item Atendimento','Atendimento + Cod.Acao + Item Camp + Item Atendimento','S','','','S'})

Aadd(aSIX,{'VQ0','1','VQ0_FILIAL+VQ0_CODIGO+VQ0_CHAINT','Código + Chassi Interno','Código + Chassi Interno','Código + Chassi Interno','S','','','N'})
Aadd(aSIX,{'VQ0','2','VQ0_FILIAL+VQ0_NUMPED+VQ0_CHAINT','Nro Pedido + Chassi Interno','Nro Pedido + Chassi Interno','Nro Pedido + Chassi Interno','S','','','S'})
Aadd(aSIX,{'VQ0','3','VQ0_FILIAL+VQ0_CHAINT','Chassi Interno','Chassi Interno','Chassi Interno','S','','','S'})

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
±±³Fun‡…o    ³VEIAtuSX2 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX2()
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cNome

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_ROTINA","X2_MODO","X2_MODOUN","X2_MODOEMP","X2_DELET","X2_TTS","X2_UNICO","X2_PYME","X2_MODULO","X2_DISPLAY"}

////////////////////////////////////////
// Nova tabela VQ0 - Pedido Veiculo   //
////////////////////////////////////////
cVV1Mod1 := "E"
cVV1Mod2 := "E"
cVV1Mod3 := "E"
dbSelectArea("SX2")
dbSetOrder(1)
If dbSeek("VV1") // Utilizar o mesmo MODO do VV1
	cVV1Mod1 := SX2->X2_MODO
	cVV1Mod2 := SX2->X2_MODOUN
	cVV1Mod3 := SX2->X2_MODOEMP
EndIf
Aadd(aSX2,{'VQ0','','VQ0990','Pedido de Veiculos','Pedido de Veiculos','Pedido de Veiculos','',cVV1Mod1,cVV1Mod2,cVV1Mod3,0,'','VQ0_FILIAL+VQ0_CODIGO+VQ0_CHAINT','S',11,''})
////////////////////////////////////////

cNome := cEmpAnt+"0"

////////////////////////////////////////
// Alterar X2_UNICO da Tabela VZ7     //
////////////////////////////////////////
dbSelectArea("SX2")
If dbSeek("VZ7")
	RecLock("SX2",.f.)
		SX2->X2_UNICO := 'VZ7_FILIAL+VZ7_NUMTRA+VZ7_CODACV+VZ7_ITECAM+VZ7_ITETRA'
	MsUnLock()
EndIf
////////////////////////////////////////

////////////////////////////////////////
// Alterar X2_UNICO da Tabela VZS     //
////////////////////////////////////////
dbSelectArea("SX2")
If dbSeek("VZS")
	RecLock("SX2",.f.)
		SX2->X2_UNICO := 'VZS_FILIAL+VZS_CODBON+VZS_NUMATE+VZS_ITETRA'
	MsUnLock()
EndIf
////////////////////////////////////////

////////////////////////////////////////
// Alterar X2_UNICO da Tabela VRC     //
////////////////////////////////////////
dbSelectArea("SX2")
If dbSeek("VRC")
	RecLock("SX2",.f.)
		SX2->X2_UNICO := 'VRC_FILIAL+VRC_CODCUS+VRC_NUMATE+VRC_CHAINT'
	MsUnLock()
EndIf
////////////////////////////////////////

////////////////////////////////////////
// Retirar X2_UNICO da Tabela VRE     //
////////////////////////////////////////
dbSelectArea("SX2")
If dbSeek("VRE")
	RecLock("SX2",.f.)
		SX2->X2_UNICO := ''
	MsUnLock()
EndIf
////////////////////////////////////////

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
±±³Fun‡…o    ³VEIAtuSX3 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX3()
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

DbSelectArea("SX3")
DbSetOrder(2)

/////////////////////////
// Alteracoes no VALID //
/////////////////////////
Aadd(aSX3,{'VV0',,'VV0_NUMTRA',,,,,,,,,,,' ',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
If DbSeek("VV0_TIPFAT")
	Aadd(aSX3,{'VV0',,'VV0_TIPFAT',,,,,,,,,,,'PERTENCE("01")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_CODCLI")
	Aadd(aSX3,{'VV0',,'VV0_CODCLI',,,,,,,,,,,'VX001VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_LOJA  ")
	Aadd(aSX3,{'VV0',,'VV0_LOJA  ',,,,,,,,,,,'VX001VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_RESERV")
	Aadd(aSX3,{'VV0',,'VV0_RESERV',,,,,,,,,,,'PERTENCE("01")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_DATVAL")
	Aadd(aSX3,{'VV0',,'VV0_DATVAL',,,,,,,,,,,'M->VV0_DATVAL >= dDataBase',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_HORVAL")
	Aadd(aSX3,{'VV0',,'VV0_HORVAL',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_PTXRET")
	Aadd(aSX3,{'VV0',,'VV0_PTXRET',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VTXRET")
	Aadd(aSX3,{'VV0',,'VV0_VTXRET',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_PCUSFN")
	Aadd(aSX3,{'VV0',,'VV0_PCUSFN',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VCUSFN")
	Aadd(aSX3,{'VV0',,'VV0_VCUSFN',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_PCOMFN")
	Aadd(aSX3,{'VV0',,'VV0_PCOMFN',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VCOMFN")
	Aadd(aSX3,{'VV0',,'VV0_VCOMFN',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_DESACE")
	Aadd(aSX3,{'VV0',,'VV0_DESACE',,,,,,,,,,,'MaFisRef("NF_DESPESA","VX001",M->VV0_DESACE).AND.VX002VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_CHASSI")
	Aadd(aSX3,{'VV0',,'VV0_CHASSI',,,,,,,,,,,'FG_POSVEI("M->VV0_CHASSI") .AND. VX002VEIC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VALTOT")
	Aadd(aSX3,{'VV0',,'VV0_VALTOT',,,,,,,,,,,'MaFisRef("NF_TOTAL","VX001",M->VV0_VALMOV)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_CODVEN")
	Aadd(aSX3,{'VV0',,'VV0_CODVEN',,,,,,,,,,,'FG_Seek("SA3","M->VV0_CODVEN")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VALMOV")
	Aadd(aSX3,{'VV0',,'VV0_VALMOV',,,,,,,,,,,'MaFisRef("NF_VALMERC","VX001",M->VV0_VALMOV)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_PERDES")
	Aadd(aSX3,{'VV0',,'VV0_PERDES',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VALDES")
	Aadd(aSX3,{'VV0',,'VV0_VALDES',,,,,,,,,,,'MaFisRef("NF_DESCONTO","VX001",M->VV0_VALDES)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_FORPAG")
	Aadd(aSX3,{'VV0',,'VV0_FORPAG',,,,,,,,,,,'FG_Seek("SE4","M->VV0_FORPAG",1,.f.,"VV0_DESFPG","E4_DESCRI") .and. VX001VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_ALIICM")
	Aadd(aSX3,{'VV0',,'VV0_ALIICM',,,,,,,,,,,'',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VBAICM")
	Aadd(aSX3,{'VV0',,'VV0_VBAICM',,,,,,,,,,,'MaFisRef("NF_BASEICM","VX001",M->VV0_VBAICM)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_TABFAI")
	Aadd(aSX3,{'VV0',,'VV0_TABFAI',,,,,,,,,,,'Vazio().or.FG_SEEK("VAR","M->VV0_CODBCO+M->VV0_TABFAI",1,.F.,"VV0_DESFAI","VAR_DESCOD")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_TOTICM")
	Aadd(aSX3,{'VV0',,'VV0_TOTICM',,,,,,,,,,,'MaFisRef("NF_VALICM","VX001",M->VV0_TOTICM)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_CODTES")
	Aadd(aSX3,{'VV0',,'VV0_CODTES',,,,,,,,,,,'FG_Seek("SF4","M->VV0_CODTES",1,.f.).and.VX002VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_VALFRE")
	Aadd(aSX3,{'VV0',,'VV0_VALFRE',,,,,,,,,,,'MaFisRef("NF_FRETE","VX001",M->VV0_VALFRE).and.VX002VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek("VV0_OPER  ")
	Aadd(aSX3,{'VV0',,'VV0_OPER  ',,,,,,,,,,,'(Vazio().or.ExistCpo("SX5","DJ"+M->VV0_OPER)).and.VX002VLDENC()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_CHASSI')
	Aadd(aSX3,{'VVA',,'VVA_CHASSI',,,,,,,,,,,'VX001CHASSI().and.VX001VNFE()',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_CODTES')
	Aadd(aSX3,{'VVA',,'VVA_CODTES',,,,,,,,,,,'FG_Seek("SF4","VVA_CODTES",1,.f.).and.MaAvalTes("S",M->VVA_CODTES).and.MaFisRef("IT_TES","VX001",M->VVA_CODTES)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_VALDES')
	Aadd(aSX3,{'VVA',,'VVA_VALDES',,,,,,,,,,,'MaFisRef("IT_DESCONTO","VX001",M->VVA_VALDES)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_VALMOV')
	Aadd(aSX3,{'VVA',,'VVA_VALMOV',,,,,,,,,,,'MaFisRef("IT_VALMERC","VX001",M->VVA_VALMOV)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_VBAICM')
	Aadd(aSX3,{'VVA',,'VVA_VBAICM',,,,,,,,,,,'MaFisRef("IT_BASEICM","VX001",M->VVA_VBAICM)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_ALIICM')
	Aadd(aSX3,{'VVA',,'VVA_ALIICM',,,,,,,,,,,'MaFisRef("IT_ALIQICM","VX001",M->VVA_ALIICM)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_VALVDA')
	Aadd(aSX3,{'VVA',,'VVA_VALVDA',,,,,,,,,,,'MaFisRef("IT_TOTAL","VX001",M->VVA_VALVDA)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_INPCRT')
	Aadd(aSX3,{'VVA',,'VVA_INPCRT',,,,,,,,,,,'PERTENCE("10")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_INPCBF')
	Aadd(aSX3,{'VVA',,'VVA_INPCBF',,,,,,,,,,,'PERTENCE("10")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_INISRT')
	Aadd(aSX3,{'VVA',,'VVA_INISRT',,,,,,,,,,,'PERTENCE("10")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_INISBF')
	Aadd(aSX3,{'VVA',,'VVA_INISBF',,,,,,,,,,,'PERTENCE("10")',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_ICMVEN')
	Aadd(aSX3,{'VVA',,'VVA_ICMVEN',,,,,,,,,,,'MaFisRef("IT_VALICM","VX001",M->VVA_ICMVEN)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_ISSCVD')
	Aadd(aSX3,{'VVA',,'VVA_ISSCVD',,,,,,,,,,,'MaFisRef("IT_VALISS","VX001",M->VVA_ISSCVD)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf	
If DbSeek('VVA_PISVEN')
	Aadd(aSX3,{'VVA',,'VVA_PISVEN',,,,,,,,,,,'MaFisRef("IT_VALPS3","VX001",M->VVA_PISVEN)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_COFVEN')
	Aadd(aSX3,{'VVA',,'VVA_COFVEN',,,,,,,,,,,'MaFisRef("IT_VALCF3","VX001",M->VVA_COFVEN)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_VALFRE')
	Aadd(aSX3,{'VVA',,'VVA_VALFRE',,,,,,,,,,,'MaFisRef("IT_FRETE","VX001",M->VVA_VALFRE)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_SEGVIA')
	Aadd(aSX3,{'VVA',,'VVA_SEGVIA',,,,,,,,,,,'MaFisRef("IT_SEGURO","VX001",M->VVA_SEGVIA)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_VALIRF')
	Aadd(aSX3,{'VVA',,'VVA_VALIRF',,,,,,,,,,,'MaFisRef("IT_VALIRR","VX001",M->VVA_VALIRF)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_ALIIPI')
	Aadd(aSX3,{'VVA',,'VVA_ALIIPI',,,,,,,,,,,'MaFisRef("IT_ALIQIPI","VX001",M->VVA_ALIIPI)',,,,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

/////////////////////////
// F3                  //
/////////////////////////
If DbSeek('VVA_CODIND')
	Aadd(aSX3,{'VVA',,'VVA_CODIND',,,,,,,,,,,,,,'VVH',,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

/////////////////////////
// VALID e COMBOBOX    //
/////////////////////////
If DbSeek('VV1_SITVEI')
	Aadd(aSX3,{'VV1',,'VV1_SITVEI',,,,,,,,,,,'Pertence("012345678")',,,,,,,,,,,,,,'0=Estoque;1=Vendido;2=Em Transito;3=Remessa;4=Consignado;5=Transferido;6=Reservado;7=Progresso;8=Pedido','0=Estoque;1=Vendido;2=Em Transito;3=Remessa;4=Consignado;5=Transferido;6=Reservado;7=Progresso;8=Pedido','0=Estoque;1=Vendido;2=Em Transito;3=Remessa;4=Consignado;5=Transferido;6=Reservado;7=Progresso;8=Pedido',,,,,,,,,,,,})
EndIf

/////////////////////////
// INIBRW Inic.Browse  //
/////////////////////////
If DbSeek('VV9_TIPATD')
	Aadd(aSX3,{'VV9',,'VV9_TIPATD',,,,,,,,,,,,,,,,,,,,,,,,,,,,,,'FGX_STAVV0(VV9->VV9_FILIAL,VV9->VV9_NUMATE)',,,,,,,,,})
EndIf
                       
/////////////////////////
// Relacao dos Campos  //
/////////////////////////
If DbSeek('VVA_DESMAR')
	Aadd(aSX3,{'VVA',,'VVA_DESMAR',,,,,,,,,,,,,'if(!Inclui,POSICIONE("VE1",1,xFilial("VE1")+VVA->VVA_CODMAR,"VE1_DESMAR"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_DESMOD')
	Aadd(aSX3,{'VVA',,'VVA_DESMOD',,,,,,,,,,,,,'if(!Inclui,POSICIONE("VV2",1,xFilial("VV2")+VVA->VVA_CODMAR+VVA->VVA_MODVEI,"VV2_DESMOD"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_DESCOR ')
	Aadd(aSX3,{'VVA',,'VVA_DESCOR ',,,,,,,,,,,,,'if(!Inclui,POSICIONE("VVC",1,xFilial("VVC")+VVA->VVA_CODMAR+VVA->VVA_CORVEI,"VVC_DESCRI"),"")',,,,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

/////////////////////////
// Campos NAO USADO    //
/////////////////////////
If DbSeek('VV9_CODMAR')
	Aadd(aSX3,{'VV9',,'VV9_CODMAR',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV9_DESMAR')
	Aadd(aSX3,{'VV9',,'VV9_DESMAR',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV9_MODVEI')
	Aadd(aSX3,{'VV9',,'VV9_MODVEI',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV9_DESMOD')
	Aadd(aSX3,{'VV9',,'VV9_DESMOD',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

If DbSeek('VV0_DIAFIX')
	Aadd(aSX3,{'VV0',,'VV0_DIAFIX',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_PERCOM')
	Aadd(aSX3,{'VV0',,'VV0_PERCOM',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_PERREP')
	Aadd(aSX3,{'VV0',,'VV0_PERREP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_REPFTD')
	Aadd(aSX3,{'VV0',,'VV0_REPFTD',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_TXAFIN')
	Aadd(aSX3,{'VV0',,'VV0_TXAFIN',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_TIPFIN')
	Aadd(aSX3,{'VV0',,'VV0_TIPFIN',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CBCOAA')
	Aadd(aSX3,{'VV0',,'VV0_CBCOAA',,,,,,,,,,,'',X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_ABCOAA')
	Aadd(aSX3,{'VV0',,'VV0_ABCOAA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_NUMOSV')
	Aadd(aSX3,{'VV0',,'VV0_NUMOSV',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CARTEI')
	Aadd(aSX3,{'VV0',,'VV0_CARTEI',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_ESTCLI')
	Aadd(aSX3,{'VV0',,'VV0_ESTCLI',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_SIMULA')
	Aadd(aSX3,{'VV0',,'VV0_SIMULA',,,,,,,,,,,'PERTENCE("01")',X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_EMPCON')
	Aadd(aSX3,{'VV0',,'VV0_EMPCON',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_NOMCON')
	Aadd(aSX3,{'VV0',,'VV0_NOMCON',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CODGRU')
	Aadd(aSX3,{'VV0',,'VV0_CODGRU',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_NUMCOT')
	Aadd(aSX3,{'VV0',,'VV0_NUMCOT',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_ACESSO')
	Aadd(aSX3,{'VV0',,'VV0_ACESSO',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_OPCION')
	Aadd(aSX3,{'VV0',,'VV0_OPCION',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_VALCOR')
	Aadd(aSX3,{'VV0',,'VV0_VALCOR',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_AGEFIN')
	Aadd(aSX3,{'VV0',,'VV0_AGEFIN',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_NUMLIB')
	Aadd(aSX3,{'VV0',,'VV0_NUMLIB',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_VALPAR')
	Aadd(aSX3,{'VV0',,'VV0_VALPAR',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_DATUSU')
	Aadd(aSX3,{'VV0',,'VV0_DATUSU',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_FIXDIA')
	Aadd(aSX3,{'VV0',,'VV0_FIXDIA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CRMOK1')
	Aadd(aSX3,{'VV0',,'VV0_CRMOK1',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_TRADEV')
	Aadd(aSX3,{'VV0',,'VV0_TRADEV',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CRMOK2')
	Aadd(aSX3,{'VV0',,'VV0_CRMOK2',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_DEVTRA')
	Aadd(aSX3,{'VV0',,'VV0_DEVTRA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_AGREGA')
	Aadd(aSX3,{'VV0',,'VV0_AGREGA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_BXAFUT')
	Aadd(aSX3,{'VV0',,'VV0_BXAFUT',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CODAVA')
	Aadd(aSX3,{'VV0',,'VV0_CODAVA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_LOJAAV')
	Aadd(aSX3,{'VV0',,'VV0_LOJAAV',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_NOMAVA')
	Aadd(aSX3,{'VV0',,'VV0_NOMAVA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_CRECON')
	Aadd(aSX3,{'VV0',,'VV0_CRECON',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_SEQVIS')
	Aadd(aSX3,{'VV0',,'VV0_SEQVIS',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_DATINI')
	Aadd(aSX3,{'VV0',,'VV0_DATINI',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_VALRES')
	Aadd(aSX3,{'VV0',,'VV0_VALRES',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_FILCHA')
	Aadd(aSX3,{'VV0',,'VV0_FILCHA',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_CMFPGC')
	Aadd(aSX3,{'VVA',,'VVA_CMFPGC',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_COMPGC')
	Aadd(aSX3,{'VVA',,'VVA_COMPGC',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_COMCOT')
	Aadd(aSX3,{'VVA',,'VVA_COMCOT',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_CMFCOT')
	Aadd(aSX3,{'VVA',,'VVA_CMFCOT',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_COMCTP')
	Aadd(aSX3,{'VVA',,'VVA_COMCTP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_CMFCTP')
	Aadd(aSX3,{'VVA',,'VVA_CMFCTP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_USUARI')
	Aadd(aSX3,{'VVA',,'VVA_USUARI',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_TITBON')
	Aadd(aSX3,{'VVA',,'VVA_TITBON',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_BONUS')
	Aadd(aSX3,{'VVA',,'VVA_BONUS',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VVA_REBATE')
	Aadd(aSX3,{'VVA',,'VVA_REBATE',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV1_BITMAP')
	Aadd(aSX3,{'VV1',,'VV1_BITMAP',,,,,,,,,,,,X3_USADO_NAOUSADO,,,,X3_RES,,,,,,,,,,,,,,,,,,,,,,,})
EndIf

/////////////////////////
// Alterar WHEN campos //
/////////////////////////
If DbSeek('VV1_CHASSI')
	Aadd(aSX3,{'VV1',,'VV1_CHASSI',,,,,,,,,,,,,,,,,,,,,,,,,,,,,'Inclui',,,,,,,,,,})
EndIf

///////////////////////////////////////////
// Alterar tamanho/titulo/nivel/usado    //
///////////////////////////////////////////
If DbSeek('VV0_PESQLJ')
	Aadd(aSX3,{'VV0',,'VV0_PESQLJ',,,,,,,,,,,,X3_USADO_EMUSO,,,,X3_RESER,,,,,'V',,,,,,,,,,,,,,,,,,})
EndIf
If DbSeek('VV0_VALSOL')
	Aadd(aSX3,{'VV0',,'VV0_VALSOL','N',12,2,'Vlr Solidar','Vlr Solidar','Vlr Solidar','Vlr Solidário','Vlr Solidário','Vlr Solidário','@E 999,999,999.99','MaFisRef("NF_VALSOL","VX001",M->VV0_VALSOL)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
EndIf
If DbSeek('VV0_BASSOL')
	Aadd(aSX3,{'VV0',,'VV0_BASSOL','N',12,2,'Base Solidar','Base Solidar','Base Solidar','Base Solidário','Base Solidário','Base Solidário','@E 999,999,999.99','MaFisRef("NF_BASESOL","VX001",M->VV0_BASSOL)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
EndIf

///////////////////////////////////////////
// Alterar Help de Campo                 //
///////////////////////////////////////////
If DbSeek('VVA_CODTRA') 
	aHelpPor :=	{"Informe o Código da Transportadora."}
	aHelpSpa :=	{"Informe o Código da Transportadora."}
	aHelpEng :=	{"Informe o Código da Transportadora."}
	PutHelp("PVVA_CODTRA",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf
If DbSeek('VAI_ESTNEG') 
	aHelpPor :=	{"Informe se usuário poderá vender","Veículos sem possuir estoque."}
	aHelpSpa :=	{"Informe se usuário poderá vender","Veículos sem possuir estoque."}
	aHelpEng :=	{"Informe se usuário poderá vender","Veículos sem possuir estoque."}
	PutHelp("PVAI_ESTNEG",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf
If DbSeek('VAI_MNCOMV')
	aHelpPor :=	{"Informe se o Minimo Comercial será","considerado para este usuário no","momento da Aprovação do Atendimento."}
	aHelpSpa :=	{"Informe se o Minimo Comercial será","considerado para este usuário no","momento da Aprovação do Atendimento."}
	aHelpEng :=	{"Informe se o Minimo Comercial será","considerado para este usuário no","momento da Aprovação do Atendimento."}
	PutHelp("PVAI_MNCOMV",aHelpPor,aHelpEng,aHelpSpa,.T.)
EndIf

/////////////////////////
// Ordem Campos        //
/////////////////////////
// Coloca o 'Numero do Atendimento' apos a FILIAL
If DbSeek('VVA_NUMTRA') 
	Aadd(aSX3,{'VVA','01','VVA_NUMTRA',,,,,,,,,,'@!',,,,,,,,,,,,,,,,,,,,,,,,,,,,,}) // Mudar Ordem do VVA_NUMTRA, apos o VVA_FILIAL
EndIf

/////////////////////////
// Novos Campos        //
/////////////////////////
// Novo campo VVA_ITETRA, apos o VVA_NUMTRA
Aadd(aSX3,{'VVA','01','VVA_ITETRA','C',2,,'Item','Item','Item','Item do Atendimento','Item do Atendimento','Item do Atendimento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Item do Atendimento."}
aHelpSpa :=	{"Informe o Item do Atendimento."}
aHelpEng :=	{"Informe o Item do Atendimento."}
PutHelp("PVVA_ITETRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

cOrdem := "ZZ"
// Posiciona na 'Data de validade da reserva' para inserir o campo de 'Hora de validade' logo abaixo
If DbSeek('VVA_DATVAL') 
	cOrdem := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VVA',cOrdem,'VVA_HORVAL','C',4,,'Hora validad','Hora validad','Hora validad','Hora de validade reserva','Hora de validade reserva','Hora de validade reserva','@R 99:99',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Hora de validade da reserva."}
aHelpSpa :=	{"Informe a Hora de validade da reserva."}
aHelpEng :=	{"Informe a Hora de validade da reserva."}
PutHelp("PVVA_HORVAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

cOrdem := "ZZ"
// Posiciona na 'Descricao da MARCA' para inserir ANTES o campo da 'MARCA'
If DbSeek('VVA_DESMAR') 
	cOrdem := strzero(val(SX3->X3_ORDEM)-1,2)
EndIf
Aadd(aSX3,{'VVA',cOrdem,'VVA_CODMAR','C',3,,'Código Marca','Código Marca','Código Marca','Código da Marca','Código da Marca','Código da Marca','@!',,X3_USADO_EMUSO,,'VE1',1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Marca do Veiculo."}
aHelpSpa :=	{"Informe o Código da Marca do Veiculo."}
aHelpEng :=	{"Informe o Código da Marca do Veiculo."}
PutHelp("PVVA_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Posiciona na 'Descricao do Modelo' para inserir ANTES o campo de 'Grupo de Modelo' e 'Modelo do Veiculo'
If DbSeek('VVA_DESMOD') 
	cOrdem := strzero(val(SX3->X3_ORDEM)-1,2)
EndIf
Aadd(aSX3,{'VVA',cOrdem,'VVA_GRUMOD','C',30,,'Grupo Modelo','Grupo Modelo','Grupo Modelo','Grupo do Modelo','Grupo do Modelo','Grupo do Modelo','@!',,X3_USADO_EMUSO,,'VVR',1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Grupo do Modelo do Veiculo."}
aHelpSpa :=	{"Informe o Grupo do Modelo do Veiculo."}
aHelpEng :=	{"Informe o Grupo do Modelo do Veiculo."}
PutHelp("PVVA_GRUMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA',cOrdem,'VVA_MODVEI','C',30,,'Modelo','Modelo','Modelo','Modelo do Veiculo','Modelo do Veiculo','Modelo do Veiculo','@!',,X3_USADO_EMUSO,,'VV2',1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Modelo do Veiculo."}
aHelpSpa :=	{"Informe o Modelo do Veiculo."}
aHelpEng :=	{"Informe o Modelo do Veiculo."}
PutHelp("PVVA_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Posiciona na 'Descricao da Cor' para inserir ANTES o campo de 'Cor'
If DbSeek('VVA_DESCOR') 
	cOrdem := strzero(val(SX3->X3_ORDEM)-1,2)
EndIf
Aadd(aSX3,{'VVA',cOrdem,'VVA_CORVEI','C',6,,'Código Cor','Código Cor','Código Cor','Código da Cor','Código da Cor','Código da Cor','@!',,X3_USADO_EMUSO,,'VVC',1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Cor do Veiculo."}
aHelpSpa :=	{"Informe o Código da Cor do Veiculo."}
aHelpEng :=	{"Informe o Código da Cor do Veiculo."}
PutHelp("PVVA_CORVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_DATENT','D',8,,'Data Entrega','Data Entrega','Data Entrega','Data de Entrega','Data de Entrega','Data de Entrega','',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data de Entrega do Veiculo."}
aHelpSpa :=	{"Informe a Data de Entrega do Veiculo."}
aHelpEng :=	{"Informe a Data de Entrega do Veiculo."}
PutHelp("PVVA_DATENT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_VALSOL','N',12,2,'Vlr Solidar','Vlr Solidar','Vlr Solidar','Vlr Solidário','Vlr Solidário','Vlr Solidário','@E 999,999,999.99','MaFisRef("IT_VALSOL","VX001",M->VVA_VALSOL)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})

aHelpPor :=	{"Informe o Valor do Solidário."}
aHelpSpa :=	{"Informe o Valor do Solidário."}
aHelpEng :=	{"Informe o Valor do Solidário."}
PutHelp("PVVA_VALSOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_DESACE','N',12,2,'Outras Desps','Outras Desps','Outras Desps','Outras Desps Acessorias','Outras Desps Acessorias','Outras Desps Acessorias','@E 999,999,999.99','MaFisRef("IT_DESPESA","VX001",M->VVA_DESACE).AND.VX002VLDENC()',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor das Outras Despesas","Acessorias."}
aHelpSpa :=	{"Informe o Valor das Outras Despesas","Acessorias."}
aHelpEng :=	{"Informe o Valor das Outras Despesas","Acessorias."}
PutHelp("PVVA_DESACE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_BASSOL','N',12,2,'Base Solidar','Base Solidar','Base Solidar','Base Solidário','Base Solidário','Base Solidário','@E 999,999,999.99','MaFisRef("IT_BASESOL","VX001",M->VVA_BASSOL)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Base do Solidário."}
aHelpSpa :=	{"Informe a Base do Solidário."}
aHelpEng :=	{"Informe a Base do Solidário."}
PutHelp("PVVA_BASSOL",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Posiciona no 'Valor do Movimento' para inserir ANTES o campo de 'Valor de Tabela'
cOrdem := "ZZ"
If DbSeek('VVA_VALMOV') 
	cOrdem := strzero(val(SX3->X3_ORDEM)-1,2)
EndIf
Aadd(aSX3,{'VVA',cOrdem,'VVA_VALTAB','N',12,2,'Vlr Tabela','Vlr Tabela','Vlr Tabela','Vlr Tabela Veiculo','Vlr Tabela Veiculo','Vlr Tabela Veiculo','@E 999,999,999.99','MaFisRef("IT_PRCUNI","VX001",M->VVA_VALTAB)',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','A',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Valor de Tabela do","Veiculo."}
aHelpSpa :=	{"Informe o Valor de Tabela do","Veiculo."}
aHelpEng :=	{"Informe o Valor de Tabela do","Veiculo."}
PutHelp("PVVA_VALTAB",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VVA','ZZ','VVA_SIMVDA','C',1,,'Simul./Venda','Simul./Venda','Simul./Venda','Simulação ou Venda','Simulação ou Venda','Simulação ou Venda','@!','PERTENCE("SV")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe se é uma Simulação ou Venda."}
aHelpSpa :=	{"Informe se é uma Simulação ou Venda."}
aHelpEng :=	{"Informe se é uma Simulação ou Venda."}
PutHelp("PVVA_SIMVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VV0','ZZ','VV0_SIMVDA','C',1,,'Simul./Venda','Simul./Venda','Simul./Venda','Simulação ou Venda','Simulação ou Venda','Simulação ou Venda','@!','PERTENCE("SV")',X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe se é uma Simulação ou Venda."}
aHelpSpa :=	{"Informe se é uma Simulação ou Venda."}
aHelpEng :=	{"Informe se é uma Simulação ou Venda."}
PutHelp("PVV0_SIMVDA",aHelpPor,aHelpEng,aHelpSpa,.T.)

cOrdem := "ZZ"
// Posiciona no ultimo campo do Financiamento Proprio para inserir o campo 'Meses a considerar' logo abaixo
If DbSeek('VV0_JURFPR')
	cOrdem := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VV0',cOrdem,'VV0_MESFPR','C',13,,'Meses consid','Meses consid','Meses consid','Meses a considerar','Meses a considerar','Meses a considerar','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe quais meses serão considerados","na geração das parcelas do","Financiamento Próprio."}
aHelpSpa :=	{"Informe quais meses serão considerados","na geração das parcelas do","Financiamento Próprio."}
aHelpEng :=	{"Informe quais meses serão considerados","na geração das parcelas do","Financiamento Próprio."}
PutHelp("PVV0_MESFPR",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Ordem: apos o VZ7_NUMTRA
Aadd(aSX3,{'VZ7','02','VZ7_ITETRA','C',2,,'Item','Item','Item','Item do Atendimento','Item do Atendimento','Item do Atendimento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Item do Atendimento."}
aHelpSpa :=	{"Informe o Item do Atendimento."}
aHelpEng :=	{"Informe o Item do Atendimento."}
PutHelp("PVZ7_ITETRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Ordem: apos o VZS_NUMATE
Aadd(aSX3,{'VZS','03','VZS_ITETRA','C',2,,'Item','Item','Item','Item do Atendimento','Item do Atendimento','Item do Atendimento','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','V',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Item do Atendimento."}
aHelpSpa :=	{"Informe o Item do Atendimento."}
aHelpEng :=	{"Informe o Item do Atendimento."}
PutHelp("PVZS_ITETRA",aHelpPor,aHelpEng,aHelpSpa,.T.)

// Ordem: apos o VRC_NUMATE
Aadd(aSX3,{'VRC','03','VRC_CHAINT','C',6,,'ChaInt Veic','ChaInt Veic','ChaInt Veic','ChaInt do Veiculo','ChaInt do Veiculo','ChaInt do Veiculo','@!',,X3_USADO_EMUSO,,,1,X3_RESER,,,,'N','',,,,,,,,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o ChaInt do Veiculo."}
aHelpSpa :=	{"Informe o ChaInt do Veiculo."}
aHelpEng :=	{"Informe o ChaInt do Veiculo."}
PutHelp("PVRC_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VV1','ZZ','VV1_FOTOS ','C',1,,'Possui Fotos','Possui Fotos','Possui Fotos','Veiculo possui Fotos','Veiculo possui Fotos','Veiculo possui Fotos','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,,'N','',,,,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,'',,'N',,,'N','N','N',})
aHelpPor :=	{"Informe se o Veiculo possui Fotos.","A(s) foto(s) deve(m) estar gravada(s)","no caminho informado no parametro","MV_DIRFTGC. Nome da(s) foto(s):","'V'+CHAINT+'_*.PNG'"}
aHelpSpa :=	{"Informe se o Veiculo possui Fotos.","A(s) foto(s) deve(m) estar gravada(s)","no caminho informado no parametro","MV_DIRFTGC. Nome da(s) foto(s):","'V'+CHAINT+'_*.PNG'"}
aHelpEng :=	{"Informe se o Veiculo possui Fotos.","A(s) foto(s) deve(m) estar gravada(s)","no caminho informado no parametro","MV_DIRFTGC. Nome da(s) foto(s):","'V'+CHAINT+'_*.PNG'"}
PutHelp("PVV1_FOTOS ",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','57','VAI_DESREC','C',1,0,'Des/Rec Veic','Des/Rec Veic','Des/Rec Veic','Despes/Receit com Veiculo','Despes/Receit com Veiculo','Despes/Receit com Veiculo','@!','Pertence("012")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,,'N','A','R','  ',,'0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza','0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza','0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza',,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe se o usuário pode lançar","despesas e receitas do veículo."}
aHelpSpa :=	{"Informe se o usuário pode lançar","despesas e receitas do veículo."}
aHelpEng :=	{"Informe se o usuário pode lançar","despesas e receitas do veículo."}
PutHelp("PVAI_DESREC",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','57','VAI_BONUSV','C',1,0,'Bonus Veicul','Bonus Veicul','Bonus Veicul','Bonus do Veiculo','Bonus do Veiculo','Bonus do Veiculo','@!','Pertence("012")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,,'N','A','R','  ',,'0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza','0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza','0=Visualiza e não lança;1=Visualiza e lança;2=Não visualiza',,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe se o usuário pode lançar","bonus do veículo."}
aHelpSpa :=	{"Informe se o usuário pode lançar","bonus do veículo."}
aHelpEng :=	{"Informe se o usuário pode lançar","bonus do veículo."}
PutHelp("PVAI_BONUSV",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','10','VAI_ATEOUT','C',1,0,'Ver Out.Vend','Ver Out.Vend','Ver Out.Vend','Ver Atend. de outros vend','Ver Atend. de outros vend','Ver Atend. de outros vend','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,,'N','A','R','  ',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe se o vendedor tem permissão","para visualizar os Atendimentos","de outros vendedores."}
aHelpSpa :=	{"Informe se o vendedor tem permissão","para visualizar os Atendimentos","de outros vendedores."}
aHelpEng :=	{"Informe se o vendedor tem permissão","para visualizar os Atendimentos","de outros vendedores."}
PutHelp("PVAI_ATEOUT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VAI','60','VAI_VLRFTD','C',1,0,'Alt.Vlr.FTD','Alt.Vlr.FTD','Alt.Vlr.FTD','Altera Valores Fat.Direto','Altera Valores Fat.Direto','Altera Valores Fat.Direto','@!','Pertence("01")',X3_USADO_EMUSO,'"0"',,1,X3_RESER,,,,'N','A','R','  ',,'0=Não;1=Sim','0=Não;1=Sim','0=Não;1=Sim',,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe se o usuário tem permissão","para alterar os Valores do","Faturamento Direto."}
aHelpSpa :=	{"Informe se o usuário tem permissão","para alterar os Valores do","Faturamento Direto."}
aHelpEng :=	{"Informe se o usuário tem permissão","para alterar os Valores do","Faturamento Direto."}
PutHelp("PVAI_VLRFTD",aHelpPor,aHelpEng,aHelpSpa,.T.)

cOrdem := "ZZ"
// Posiciona no campo do Estado do Veiculo para inserir o campo 'Meses a considerar' logo abaixo
If DbSeek('VAI_ESTVEI')
	cOrdem := SX3->X3_ORDEM
EndIf
Aadd(aSX3,{'VAI',cOrdem,'VAI_SITVIS','C',8,0,'Sit.Visual.','Sit.Visual.','Sit.Visual.','Situação Visual.Cons.Veic','Situação Visual.Cons.Veic','Situação Visual.Cons.Veic','@!','',X3_USADO_EMUSO,'"22111211"',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,,,,'4','N',,,'N','N','N',})
aHelpPor :=	{"Informe quais situações de veiculos o","usuário tem permissão para visualizar","na Consulta de Veiculos do Atendimento.","Conteudo:",	"1a.posição = Fisico Estoque","2a.posição = Fisico Em Transito","3a.posição = Fisico Remessa","4a.posição = Fisico Consignado","5a.posição = Fisico Pedido","6a.posição = Comercial Normal","7a.posição = Comercial Reservados","8a.posição = Comercial Bloqueados","Preencher com o seguinte criterio:","0 = Não Visualiza","1 = Visualiza e não traz selecionado","2 = Visualiza e traz selecionado"}
aHelpSpa :=	{"Informe quais situações de veiculos o","usuário tem permissão para visualizar","na Consulta de Veiculos do Atendimento.","Conteudo:",	"1a.posição = Fisico Estoque","2a.posição = Fisico Em Transito","3a.posição = Fisico Remessa","4a.posição = Fisico Consignado","5a.posição = Fisico Pedido","6a.posição = Comercial Normal","7a.posição = Comercial Reservados","8a.posição = Comercial Bloqueados","Preencher com o seguinte criterio:","0 = Não Visualiza","1 = Visualiza e não traz selecionado","2 = Visualiza e traz selecionado"}
aHelpEng :=	{"Informe quais situações de veiculos o","usuário tem permissão para visualizar","na Consulta de Veiculos do Atendimento.","Conteudo:",	"1a.posição = Fisico Estoque","2a.posição = Fisico Em Transito","3a.posição = Fisico Remessa","4a.posição = Fisico Consignado","5a.posição = Fisico Pedido","6a.posição = Comercial Normal","7a.posição = Comercial Reservados","8a.posição = Comercial Bloqueados","Preencher com o seguinte criterio:","0 = Não Visualiza","1 = Visualiza e não traz selecionado","2 = Visualiza e traz selecionado"}
PutHelp("PVAI_SITVIS",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VZQ','03','VZQ_COMVEN','C',1,0,'Compra/Venda','Compra/Venda','Compra/Venda','Bonus de Compra/Venda','Bonus de Compra/Venda','Bonus de Compra/Venda','@!','Pertence("01")',X3_USADO_EMUSO,'"1"',,1,X3_RESER,,,,'N','A','R','  ',,'0=Compra;1=Venda','0=Compra;1=Venda','0=Compra;1=Venda',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe se o Bonus é de Compra ou","Venda."}
aHelpSpa :=	{"Informe se o Bonus é de Compra ou","Venda."}
aHelpEng :=	{"Informe se o Bonus é de Compra ou","Venda."}
PutHelp("PVZQ_COMVEN",aHelpPor,aHelpEng,aHelpSpa,.T.)

// VQ0 - Pedido de Veiculo
Aadd(aSX3,{'VQ0','01','VQ0_FILIAL','C',FWSizeFilial(),,'Filial','Sucursal','Branch','Filial','Sucursal','Branch','@!',,X3_USADO_NAOUSADO,,,1,X3_RESER,,,,'N',,,,,,,,,,,'033',,'S',,,'N','N','N',})
aHelpPor :=	{"Informe aqui a Filial."}
aHelpSpa :=	{"Informe aqui a Filial."}
aHelpEng :=	{"Informe aqui a Filial "}
PutHelp("PVQ0_FILIAL",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','02','VQ0_CODIGO','C',8,0,'Código','Código','Código','Código','Código','Código','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','V','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código."}
aHelpSpa :=	{"Informe o Código."}
aHelpEng :=	{"Informe o Código."}
PutHelp("PVQ0_CODIGO",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','03','VQ0_NUMPED','C',10,0,'Nro.Pedido','Nro.Pedido','Nro.Pedido','Nro. do Pedido','Nro. do Pedido','Nro. do Pedido','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','A','R','  ',,'','','',,'Inclui',,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Número do Pedido."}
aHelpSpa :=	{"Informe o Número do Pedido."}
aHelpEng :=	{"Informe o Número do Pedido."}
PutHelp("PVQ0_NUMPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','04','VQ0_DATPED','D',8,0,'Dt.Pedido','Dt.Pedido','Dt.Pedido','Data do Pedido','Data do Pedido','Data do Pedido','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,'Inclui',,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data do Pedido."}
aHelpSpa :=	{"Informe a Data do Pedido."}
aHelpEng :=	{"Informe a Data do Pedido."}
PutHelp("PVQ0_DATPED",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','05','VQ0_DATCON','D',8,0,'Dt.Confirmac','Dt.Confirmac','Dt.Confirmac','Data confirmação Pedido','Data confirmação Pedido','Data confirmação Pedido','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data de confirmação do Pedido."}
aHelpSpa :=	{"Informe a Data de confirmação do Pedido."}
aHelpEng :=	{"Informe a Data de confirmação do Pedido."}
PutHelp("PVQ0_DATCON",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','06','VQ0_DATPRE','D',8,0,'Dt.Previsão','Dt.Previsão','Dt.Previsão','Data de Previsão','Data de Previsão','Data de Previsão','','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Data de previsão."}
aHelpSpa :=	{"Informe a Data de previsão."}
aHelpEng :=	{"Informe a Data de previsão."}
PutHelp("PVQ0_DATPRE",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','07','VQ0_CHAINT','C',6,0,'ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','ChaInt','@!','',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'S','V','R','  ',,'','','',,,,,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o CHAINT do Veiculo."}
aHelpSpa :=	{"Informe o CHAINT do Veiculo."}
aHelpEng :=	{"Informe o CHAINT do Veiculo."}
PutHelp("PVQ0_CHAINT",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','08','VQ0_CHASSI','C',25,0,'Chassi','Chassi','Chassi','Chassi','Chassi','Chassi','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CHASSI")',,1,X3_RESER,,,,'S','A','V',,,'','','',,'VX050ALTCHA()','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CHASSI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o CHASSI do Veiculo."}
aHelpSpa :=	{"Informe o CHASSI do Veiculo."}
aHelpEng :=	{"Informe o CHASSI do Veiculo."}
PutHelp("PVQ0_CHASSI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','09','VQ0_CODMAR','C',3,0,'Marca','Marca','Marca','Marca','Marca','Marca','@!','VX050MARCA()',X3_USADO_EMUSO,'','VE1',1,X3_RESER,,,,'S','A','R',,,'','','',,'Inclui','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Código da Marca do Veiculo."}
aHelpSpa :=	{"Informe o Código da Marca do Veiculo."}
aHelpEng :=	{"Informe o Código da Marca do Veiculo."}
PutHelp("PVQ0_CODMAR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','10','VQ0_MODVEI','C',30,0,'Modelo','Modelo','Modelo','Modelo do Veiculo','Modelo do Veiculo','Modelo do Veiculo','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_MODVEI")','MCV',1,X3_RESER,,,,'S','A','V',,,'','','',,'Inclui','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_MODVEI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe o Modelo do Veiculo."}
aHelpSpa :=	{"Informe o Modelo do Veiculo."}
aHelpEng :=	{"Informe o Modelo do Veiculo."}
PutHelp("PVQ0_MODVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','11','VQ0_DESMOD','C',30,0,'Descr.Modelo','Descr.Modelo','Descr.Modelo','Descrição do Modelo','Descrição do Modelo','Descrição do Modelo','@!','',X3_USADO_EMUSO,'Posicione("VV2",1,xFilial("VV2")+M->VQ0_CODMAR+M->VQ0_MODVEI,"VV2_DESMOD")','',1,X3_RESER,,,,'N','V','V',,,'','','',,'','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Descrição do Modelo do","Veiculo."}
aHelpSpa :=	{"Informe a Descrição do Modelo do","Veiculo."}
aHelpEng :=	{"Informe a Descrição do Modelo do","Veiculo."}
PutHelp("PVQ0_DESMOD",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','12','VQ0_CORVEI','C',6,0,'Cor','Cor','Cor','Cor do Veiculo','Cor do Veiculo','Cor do Veiculo','@!','',X3_USADO_EMUSO,'Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CORVEI")','VVC',1,X3_RESER,,,,'S','A','V',,,'','','',,'Inclui','Posicione("VV1",1,xFilial("VV1")+VQ0->VQ0_CHAINT,"VV1_CORVEI")',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Cor do Veiculo."}
aHelpSpa :=	{"Informe a Cor do Veiculo."}
aHelpEng :=	{"Informe a Cor do Veiculo."}
PutHelp("PVQ0_CORVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','13','VQ0_DESCOR','C',20,0,'Descr.Cor','Descr.Cor','Descr.Cor','Descrição da Cor','Descrição da Cor','Descrição da Cor','@!','',X3_USADO_EMUSO,'Posicione("VVC",1,xFilial("VVC")+M->VQ0_CODMAR+M->VQ0_CORVEI,"VVC_DESCRI")','',1,X3_RESER,,,,'N','V','V',,,'','','',,'','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Descrição da Cor do","Veiculo."}
aHelpSpa :=	{"Informe a Descrição da Cor do","Veiculo."}
aHelpEng :=	{"Informe a Descrição da Cor do","Veiculo."}
PutHelp("PVQ0_DESCOR",aHelpPor,aHelpEng,aHelpSpa,.T.)

Aadd(aSX3,{'VQ0','14','VQ0_QTDVEI','N',4,0,'Qtde','Qtde','Qtde','Qtde','Qtde','Qtde','@E 9999','M->VQ0_QTDVEI > 0',X3_USADO_EMUSO,'',,1,X3_RESER,,,,'N','A','V',,,'','','',,'Inclui','',,,'N',,,'N','N','N',})
aHelpPor :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
aHelpSpa :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
aHelpEng :=	{"Informe a Qtde de Veiculos da","mesma Marca/Modelo/Cor."}
PutHelp("PVQ0_QTDVEI",aHelpPor,aHelpEng,aHelpSpa,.T.)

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
±±³Fun‡…o    ³VEIAtuSX6 ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX6                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSX6()
Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
	"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

AADD(aSx6,{space(FWSizeFilial()),"MV_DIRFTGC","C",;           // X6_FIL // X6_VAR // X6_TIPO
		"Caminho/Diretório onde estão gravadas as Fotos dos",; // X6_DESCRIC
		"",;                                                   // X6_DSCSPA
		"",;                                                   // X6_DSCENG
		"Modulos de Veículos, Oficina e Auto-Peças.        ",; // X6_DESC1
		"",;                                                   // X6_DSCSPA1
		"",;                                                   // X6_DSCENG1
		"Tipos de arquivos suportados: PNG e JPG           ",; // X6_DESC2
		"",;                                                   // X6_DSCSPA2
		"",;                                                   // X6_DSCENG2
		"",;                                                   // X6_CONTEUD
		"",;                                                   // X6_CONTSPA
		"",;                                                   // X6_CONTENG
		"S","S"})                                              // X6_PROPRI // X6_PYME

AADD(aSx6,{space(FWSizeFilial()),"MV_AVEIMAX","N",;           // X6_FIL // X6_VAR // X6_TIPO
		"Atendimento de Veiculos - Informe a qtde máxima   ",; // X6_DESCRIC
		"",;                                                   // X6_DSCSPA
		"",;                                                   // X6_DSCENG
		"de Veiculos permitida por Atendimento.            ",; // X6_DESC1
		"",;                                                   // X6_DSCSPA1
		"",;                                                   // X6_DSCENG1
		"                                                  ",; // X6_DESC2
		"",;                                                   // X6_DSCSPA2
		"",;                                                   // X6_DSCENG2
		"1",;                                                   // X6_CONTEUD
		"1",;                                                   // X6_CONTSPA
		"1",;                                                   // X6_CONTENG
		"S","S"})                                              // X6_PROPRI // X6_PYME

AADD(aSx6,{space(FWSizeFilial()),"MV_NATVZ7N","C",; 			// Natureza do Titulo da Venda Agregada (VZ7) para Veiculos Novos
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Veiculos Novos.",;
		"Veiculos Novos.",;
		"Veiculos Novos.",;
        "",;
        "",;
        "",;
        "",;
        "",;
        "",;
        "S","S"})  

AADD(aSx6,{space(FWSizeFilial()),"MV_NATVZ7U","C",;			 // Natureza do Titulo da Venda Agregada (VZ7) para Veiculos Usados
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Natureza do Titulo da Venda Agregada (VZ7) para   ",;
		"Veiculos Usados.",;
		"Veiculos Usados.",;
		"Veiculos Usados.",;
        "",;
        "",;
        "",;
        "",;
        "",;
        "",;
        "S","S"})  

AADD(aSx6,{space(FWSizeFilial()),"MV_LOGALTV","C",;			 // Gera LOG do Atendimento de Veiculos
		"Indica se gera LOG nas alterações do Atendimento. ",;
		"Indica se gera LOG nas alterações do Atendimento. ",;
		"Indica se gera LOG nas alterações do Atendimento. ",;
		"(F10 - Histórico de Manutenção do Atendimento)    ",;
		"(F10 - Histórico de Manutenção do Atendimento)    ",;
		"(F10 - Histórico de Manutenção do Atendimento)    ",;
        "",;
        "",;
        "",;
        "N",;
        "N",;
        "N",;
        "S","S"})  

/////////////////////////////////////////////////
// Apagar PARAMETRO antes de cria-lo novamente //
/////////////////////////////////////////////////
dbSelectArea("SX6")
dbSetOrder(1)
If dbSeek(space(FWSizeFilial())+"MV_CEVENTR") .and. Alltrim(SX6->X6_DESCRIC) <> "Critérios para Geração de Agenda CEV no momento da"
	RecLock("SX6",.F.,.T.)
	SX6->(dbDelete())
	MsUnLock()
EndIf
AADD(aSx6,{space(FWSizeFilial()),"MV_CEVENTR","C",; // Geracao do CEV no momento da Entrega do Veiculo                 
		"Critérios para Geração de Agenda CEV no momento da",;
		"Critérios para Geração de Agenda CEV no momento da",;
		"Critérios para Geração de Agenda CEV no momento da",;
		"Entrega de Veiculos. XNNNVVVVVV, onde: X=Tp.Agenda",;
		"Entrega de Veiculos. XNNNVVVVVV, onde: X=Tp.Agenda",;
		"Entrega de Veiculos. XNNNVVVVVV, onde: X=Tp.Agenda",;
        "N=Dias p/Contato, V-Vendedor Agenda",;
        "N=Dias p/Contato, V-Vendedor Agenda",;
        "N=Dias p/Contato, V-Vendedor Agenda",;
        "",;
        "",;
        "",;
        "S","S"})  
/////////////////////////////////////////////////
/////////////////////////////////////////////////

AADD(aSx6,{space(FWSizeFilial()),"MV_BLQVEIU","C",;
		"Bloqueia Entrada por Compra de Veículos Usados",;
		"Bloqueia Entrada por Compra de Veículos Usados",;
		"Bloqueia Entrada por Compra de Veículos Usados",;
		"com Avaliação utilizados em Atendimentos e o ",;
		"com Avaliação utilizados em Atendimentos e o ",;
		"com Avaliação utilizados em Atendimentos e o ",;
        "Atendimento não está aprovado.",;
        "Atendimento não está aprovado.",;
        "Atendimento não está aprovado.",;
        "S",;
        "S",;
        "S",;
        "S","S"})
AADD(aSx6,{space(FWSizeFilial()),"MV_BCRVEIU","C",;
		"Na entrada de veiculo usado com avaliação para ",;
		"Na entrada de veiculo usado com avaliação para ",;
		"Na entrada de veiculo usado com avaliação para ",;
		"troca, baixa o titulo a receber gerado no atendi-",;
		"troca, baixa o titulo a receber gerado no atendi-",;
		"troca, baixa o titulo a receber gerado no atendi-",;
		"mento (venda) referente ao mesmo.",;
		"mento (venda) referente ao mesmo.",;
		"mento (venda) referente ao mesmo.",;
        "S",;
        "S",;
        "S",;
        "S","S"})		
if Len(aSX6) == 0
	Return ""
Endif

ProcRegua(Len(aSX6))

dbSelectArea("SX6")
dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		If !dbSeek(aSX6[i,1]+aSX6[i,2])
			If !Found()
				lSX6 := .T.
				If !(aSX6[i,2]$cAlias)
					cAlias += aSX6[i,2]+"/"
				EndIf
			EndIf
			RecLock("SX6",!Found())
			For j:=1 To Len(aSX6[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
		EndIf
		IncProc("Atualizando Parametros...") //
	EndIf
Next i

If lSX6
	cTexto := 'Incluidos novos parametros. Verifique as suas configuracoes e funcionalidades : '+cAlias+CHR(13)+CHR(10)
EndIf
Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VEIAtuSXB ³ Autor ³Eduardo Riera          ³ Data ³02/12/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao VEI                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VEIAtuSXB()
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

dbSelectArea("SXB")
dbSetOrder(1)
If dbSeek(Left("V11"+SPACE(6),6)+"6"+"01")
	RecLock("SXB",.f.)
		SXB->XB_CONTEM := 'IIf(Type("cSitVei")!="U",VV1->VV1_SITVEI $ cSitVei,.T.) .and. !Empty(VV1->VV1_CHASSI)'
	MsUnLock()
EndIf
// Inserir FILTRO (necessario existir VV1_CHASSI) na consulta VV1
Aadd(aSXB,{Left("VV1"+SPACE(6),6),'6','01','','','','','!Empty(VV1->VV1_CHASSI)'})

//Aadd(aSXB,{'XXXX  ','1','01','DB','Tipos de Pagtos','Tipos de Pagos','Payment Types','VSA'})
//Aadd(aSXB,{'XXXX  ','2','01','01','Tipo','Tipo','Type',''})
//Aadd(aSXB,{'XXXX  ','4','01','01','Tipo','Tipo','Type','VSA_TIPPAG'})
//Aadd(aSXB,{'XXXX  ','4','01','02','','','','VSA_DESPAG'})
//Aadd(aSXB,{'XXXX  ','5','01','','','','','VSA->VSA_TIPPAG'})
//Aadd(aSXB,{'XXXX  ','5','02','','','','','VSA->VSA_DESPAG'})
//Aadd(aSXB,{'XXXX  ','6','01','','','','','VSA_TIPO == "5"'})

if Len(aSXB) != 0

	ProcRegua(Len(aSXB))
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	For i:= 1 To Len(aSXB)
		If !Empty(aSXB[i][1])
			If !dbSeek(Left(aSXB[i,1]+SPACE(10),len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
				lSXB := .T.
				RecLock("SXB",.T.)
	
				If !(aSXB[i,1]$cAlias)
					cAlias += aSXB[i,1]+"/"
				Endif
	
				For j:=1 To Len(aSXB[i])
					If ( FieldPos(aEstrut[j]) > 0 .and. aSXB[i,j] # NIL )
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
±±³ Uso      ³ Atualizacao VEI                                            ³±±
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
